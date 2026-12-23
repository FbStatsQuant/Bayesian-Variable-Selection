#!/usr/bin/env bash
# stage_datagen.sbatch -- OPS stage (not a frozen-driver stage), batch @BATCH@, tree @TREE_ID@: S1 data for ONE fit, in a Slurm job on NOTS:
#   R generator (S1 harness gen_data, unchanged) -> raw.bin writer -> data card + data diagnostics (gate every fit) -> delete the flat X.f64.
#   Every step is wrapped in peak.py: wall time and peak RSS per step go to $RUN/log/datagen_peaks.jsonl (4 GB read paths and the 1M permuted write are untested at scale).
# usage: sbatch stage_datagen.sbatch <run_id>.  Writes $RUN/{gen/,raw.bin,raw.bin.json,truth.json,card.json,diag.json,data_hashes.json,DATA_OK|DATA_FAIL}.
# Resources (p1e6 profile; submit_fit.sh overrides per fit): 4 CPUs / 24 G / 1:00 (ADVISER_B m5).
#SBATCH --job-name=p1m_s1_datagen
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --qos=nots_commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=24G
#SBATCH --time=01:00:00
#SBATCH --constraint=sapphirerapids
#SBATCH --export=NONE
#SBATCH --no-requeue
#SBATCH --kill-on-invalid-dep=yes
#SBATCH --output=@SCRATCH@/slurm_out/%x_%A_%a.out
#SBATCH --error=@SCRATCH@/slurm_out/%x_%A_%a.err
set -euo pipefail
SCRATCH=@SCRATCH@; SCR=@SCR@; BATCH=@BATCH@; BIN=$SCR/bin/smcbvs4
RUN_ID=${1:?run_id}
[[ $RUN_ID =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || { echo "bad run_id $RUN_ID" >&2; exit 64; }
RUNS_DIR=$SCRATCH/runs/$BATCH; RUN=$RUNS_DIR/$RUN_ID
export TMPDIR=$SCRATCH/tmp/${SLURM_JOB_ID}
mkdir -p "$TMPDIR" "$RUN/log"
trap 'rc=$?; printf "{\"stage\":\"datagen\",\"run_id\":\"%s\",\"job\":\"%s\",\"task\":\"%s\",\"rc\":%s,\"exit\":\"%s\"}\n" "$RUN_ID" "${SLURM_JOB_ID:-}" "${SLURM_ARRAY_TASK_ID:-}" "$rc" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/exits.jsonl"; rm -rf "$TMPDIR"' EXIT
printf '{"stage":"datagen","run_id":"%s","job":"%s","task":"%s","host":"%s","start":"%s"}\n' "$RUN_ID" "${SLURM_JOB_ID}" "${SLURM_ARRAY_TASK_ID:-}" "$(hostname -s)" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/starts.jsonl"
if [[ -e $RUN/DATA_OK ]]; then echo "DATA_OK exists for $RUN_ID: nothing to do"; printf '{"stage":"datagen","run_id":"%s","skipped":"DATA_OK"}\n' "$RUN_ID" >> "$RUNS_DIR/ends.jsonl"; exit 0; fi
# the fit's data parameters (fits.json is part of the hashed tree)
eval "$(python3 -I - "$SCR/fits.json" "$RUN_ID" <<'PY'
import json, shlex, sys
fj = json.load(open(sys.argv[1])); f = next(x for x in fj["fits"] if x["run_id"] == sys.argv[2])
kv = {"N": f["n"], "P": f["p"], "SNR": f["snr"], "CELL": f["cell"], "REP": f["rep"], "SUITE": f["suite"], "FROM_SETTINGS": f["from_settings"] or "",
      "PERM": "" if f["permute"] is None else f["permute"], "KEEP_FLAT": 1 if f["keep_flat"] else 0, "DATA_SEED": f["data_seed"]}
print("\n".join("%s=%s" % (k, shlex.quote(str(v))) for k, v in kv.items()))
PY
)"
set +u; source "$SCR/env_r.sh"; set -u            # R 4.5.2 + GCC 14.3.0 (the S1S2 environment: no user profile / library, 1 thread)
S1C=$SCR/s1code/P1M_S1
PK() { local nm=$1; shift; python3 -I "$SCR/peak.py" "$RUN/log/datagen_peaks.jsonl" "$nm" -- "$@"; }   # PK <name> <cmd...>   (the "--" separator is added here)
[[ -s $S1C/gen_s1_1m.R && -s $SCR/s1code/S1S2/harness/generate.R ]] || { echo "FATAL: s1code missing under $SCR" >&2; exit 66; }
mkdir -p "$RUN/gen"; rm -f "$RUN/DATA_FAIL"
echo "R: $(Rscript --version 2>&1 | head -1); python $(python3 --version 2>&1)"
echo "datagen $RUN_ID: n=$N p=$P snr=$SNR cell=$CELL rep=$REP from_settings=${FROM_SETTINGS:-none} permute=${PERM:-none} data_seed=$DATA_SEED host=$(hostname -s) $(date -u +%FT%TZ)"
if [[ -n $FROM_SETTINGS ]]; then
  PK gen_r Rscript "$S1C/gen_s1_1m.R" --out "$RUN/gen" --from-settings "$FROM_SETTINGS" --rep "$REP" > "$RUN/log/gen_r.log" 2>&1
else
  PK gen_r Rscript "$S1C/gen_s1_1m.R" --out "$RUN/gen" --n "$N" --p "$P" --snr "$SNR" --cell "$CELL" --rep "$REP" --suite "$SUITE" --setting-id "P1M_S1_c$CELL" > "$RUN/log/gen_r.log" 2>&1
fi
echo "R generator done $(date -u +%FT%TZ)"
WARGS=(); [[ -n $PERM ]] && WARGS=(--permute "$PERM")
FIN=0; python3 -I -c "import numpy" 2>/dev/null && FIN=1; echo "writer --check-finite $FIN (numpy $([[ $FIN == 1 ]] && echo present || echo absent))"
PK writer python3 -I "$S1C/s1_raw_writer.py" --dir "$RUN/gen" --out "$RUN/raw.bin" --truth "$RUN/truth.json" --check-finite "$FIN" "${WARGS[@]}" > "$RUN/log/writer.log" 2>&1
echo "raw.bin written and self-checked $(date -u +%FT%TZ)"
rc=0
PK card python3 -I "$S1C/s1_data_card.py" --raw "$RUN/raw.bin" --truth "$RUN/truth.json" --engine "$BIN" --out "$RUN/card.json" > "$RUN/log/card.log" 2>&1 || rc=$?
tail -25 "$RUN/log/card.log"
if [[ $rc != 0 ]]; then echo "DATA CARD FAILED rc=$rc: $RUN/card.json" >&2; date -u +%FT%TZ > "$RUN/DATA_FAIL"; exit "$rc"; fi
rc=0
PK diag Rscript "$S1C/s1_data_diag.R" --raw "$RUN/raw.bin" --truth "$RUN/truth.json" --out "$RUN/diag.json" > "$RUN/log/diag.log" 2>&1 || rc=$?
tail -5 "$RUN/log/diag.log"
if [[ $rc != 0 ]]; then echo "DATA DIAG FAILED rc=$rc" >&2; date -u +%FT%TZ > "$RUN/DATA_FAIL"; exit "$rc"; fi
# hashes for Owls (X / y / raw content, data md5, seed): one small file
python3 -I - "$RUN" "$RUN_ID" <<'PY'
import json, os, sys
run, rid = sys.argv[1:]
t = json.load(open(run + "/truth.json")); g = json.load(open(run + "/gen/gen.json")); r = json.load(open(run + "/raw.bin.json")); c = json.load(open(run + "/card.json"))
out = {"run_id": rid, "data_seed": g.get("data_seed"), "n": g.get("n"), "p": g.get("p"), "snr": g.get("snr"), "X_sha256": t.get("X_sha256"), "y_sha256": t.get("y_sha256"),
       "raw_content_sha256": t.get("raw_content_sha256") or r.get("raw_content_sha256"), "data_md5": g.get("data_md5"), "card_pass": c.get("pass"),
       "raw_bytes": os.path.getsize(run + "/raw.bin"), "S0": t.get("S0"), "permuted": (t.get("generator_info") or {}).get("permuted")}
json.dump(out, open(run + "/data_hashes.json", "w"), indent=1, sort_keys=True); open(run + "/data_hashes.json", "a").write("\n")
print(json.dumps({k: out[k] for k in ("run_id", "X_sha256", "y_sha256", "raw_content_sha256", "card_pass")}))
PY
# the flat files: X.f64 is 4 GB at 1M (deleted after the card and the diagnostics, ADVISER_B m5; y.f64 and gen.json stay; the scorer and the result script read raw.bin)
if [[ $KEEP_FLAT == 1 ]]; then echo "keeping the flat files (fits.json keep_flat)"; else rm -f "$RUN/gen/X.f64" "$RUN/gen/X_perm.f64"; echo "flat X.f64 deleted"; fi
date -u +%FT%TZ > "$RUN/DATA_OK"
printf '{"stage":"datagen","run_id":"%s","job":"%s","task":"%s","end":"%s"}\n' "$RUN_ID" "${SLURM_JOB_ID}" "${SLURM_ARRAY_TASK_ID:-}" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/ends.jsonl"
