#!/usr/bin/env bash
# stage_evalonly.sbatch -- OPS stage, batch @BATCH@: EVAL-ONLY rescoring of other models on a finished fit (ADVISER_B M2), EXPLICIT form, NO --manifest,
# a separate --out per model (the fit's eval.bin is never touched; the driver's eval manifest pins truth_sha256 and would refuse a new truth file).
# usage: sbatch stage_evalonly.sbatch <run_id> <tag> [extra_models.json]
#   tag = a folder name under $RUN/rescore/ (e.g. R0, MPM). The default models are S0, S0 minus the largest truth, S0 plus the first null column, a random 10-set
#   (s1_truth_variants.py make); extra_models.json = {"HPM": [...], "MPM": [...]} (1-based) must already be at the given path ON NOTS (e.g. $RUN/rescore/<tag>_models.json).
#   Set NO_DEFAULTS=1 in the file name? no: pass the third argument as "-" to skip it and use `ONLY=<names>` is not supported; for the single MPM re-score pass tag MPM and
#   the models file with ONLY one entry and the fourth argument `only` (names are the keys): sbatch stage_evalonly.sbatch RID MPM $RUN/rescore/MPM_models.json only
# Pass: every selection.S0_dropped_columns == 0; summary.json lists F_S0 per model.  Resources: 8 CPUs / 32 G / 0:30.
#SBATCH --job-name=p1m_s1_evalonly
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --qos=nots_commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=00:30:00
#SBATCH --constraint=sapphirerapids
#SBATCH --export=NONE
#SBATCH --no-requeue
#SBATCH --kill-on-invalid-dep=yes
#SBATCH --output=@SCRATCH@/slurm_out/%x_%A_%a.out
#SBATCH --error=@SCRATCH@/slurm_out/%x_%A_%a.err
set -euo pipefail
SCRATCH=@SCRATCH@; SCR=@SCR@; BATCH=@BATCH@; BIN=$SCR/bin/smcbvs4
RUN_ID=${1:?run_id}; TAG=${2:?tag}; EXTRA=${3:--}; ONLY=${4:-}
[[ $RUN_ID =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ && $TAG =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || { echo "bad run_id / tag" >&2; exit 64; }
RUNS_DIR=$SCRATCH/runs/$BATCH; RUN=$RUNS_DIR/$RUN_ID
export TMPDIR=$SCRATCH/tmp/${SLURM_JOB_ID}
mkdir -p "$TMPDIR" "$RUN/log"
trap 'rc=$?; printf "{\"stage\":\"evalonly\",\"run_id\":\"%s\",\"job\":\"%s\",\"task\":\"%s\",\"rc\":%s,\"exit\":\"%s\"}\n" "$RUN_ID" "${SLURM_JOB_ID:-}" "${SLURM_ARRAY_TASK_ID:-}" "$rc" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/exits.jsonl"; rm -rf "$TMPDIR"' EXIT
printf '{"stage":"evalonly","run_id":"%s","tag":"%s","job":"%s","task":"%s","host":"%s","start":"%s"}\n' "$RUN_ID" "$TAG" "${SLURM_JOB_ID}" "${SLURM_ARRAY_TASK_ID:-}" "$(hostname -s)" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/starts.jsonl"
export OMP_NUM_THREADS=${SLURM_CPUS_PER_TASK}
set +u; source "$SCR/env.sh"; set -u
for f in fit.bin data.bin truth.json; do [[ -s $RUN/$f ]] || { echo "FATAL: $RUN/$f missing (the fit is not finished)" >&2; exit 66; }; done
P=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["generator_info"]["p"])' "$RUN/truth.json")
OUT=$RUN/rescore/$TAG; mkdir -p "$OUT"
MARGS=(); [[ $EXTRA != "-" ]] && MARGS=(--models "$EXTRA")
[[ $ONLY == only ]] && MARGS+=(--no-default-models)
python3 -I "$SCR/s1code/P1M_S1/s1_truth_variants.py" make --truth "$RUN/truth.json" --out-dir "$OUT" --p "$P" --bin "$BIN" --fit "$RUN/fit.bin" --data "$RUN/data.bin" \
  --threads "$OMP_NUM_THREADS" --mc "--n-draws 200 --n-x 100 --n-test 200" "${MARGS[@]}" > "$RUN/log/evalonly_$TAG.make.log" 2>&1
cat "$OUT/eval_commands.sh" | cut -c1-200
bash "$OUT/eval_commands.sh" > "$RUN/log/evalonly_$TAG.log" 2>&1
python3 -I - "$OUT" <<'PY'
import json, os, sys
out = sys.argv[1]; var = json.load(open(out + "/variants.json")); rows = {}; ok = True
for name, v in sorted(var.items()):
    try:
        e = json.load(open(v["out"] + ".json")); s = e["selection"]
        rows[name] = {"F_S0": s["F_S0"], "S0_dropped_columns": s.get("S0_dropped_columns"), "class": s.get("class"), "F_hpm": s.get("F_hpm"), "status": e.get("status"), "model": v["model"]}
        ok = ok and s.get("S0_dropped_columns") == 0 and e.get("status") == "completed"
    except Exception as ex:
        rows[name] = {"error": str(ex)}; ok = False
json.dump({"pass": ok, "rows": rows}, open(out + "/summary.json", "w"), indent=1, sort_keys=True)
for n, r in rows.items(): print("%-24s F_S0 %s dropped %s %s" % (n, r.get("F_S0"), r.get("S0_dropped_columns"), r.get("error", "")))
print("evalonly: %s" % ("PASS (all completed, S0_dropped_columns == 0)" if ok else "PROBLEM (see summary.json)")); sys.exit(0 if ok else 3)
PY
printf '{"stage":"evalonly","run_id":"%s","tag":"%s","job":"%s","task":"%s","end":"%s"}\n' "$RUN_ID" "$TAG" "${SLURM_JOB_ID}" "${SLURM_ARRAY_TASK_ID:-}" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/ends.jsonl"
