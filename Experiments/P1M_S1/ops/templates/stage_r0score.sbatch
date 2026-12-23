#!/usr/bin/env bash
# stage_r0score.sbatch -- OPS stage, batch @BATCH@: R0 scorer = the frozen v3.1.1 core (smcbvs_core@7100bb3b) scoring the SAME models as the engine eval-only rescoring,
# at p = 5000 ONLY (the core builds a dense p x p Gram: 80 GB at 1e5, 8 TB at 1e6; ADVISER_B M1). Then the engine-vs-core comparison (|dF| <= 1e-8).
# usage: sbatch --dependency=afterok:<evalonly job> stage_r0score.sbatch <run_id> <tag>     (tag = the evalonly tag, e.g. R0)
# reads raw.bin (s1_score.R --raw) and needs $SCR/core (copied by deploy.sh from the S1S2 deploy). Resources 2 CPUs / 8 G / 0:30.
#SBATCH --job-name=p1m_s1_r0score
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --qos=nots_commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=8G
#SBATCH --time=00:30:00
#SBATCH --constraint=sapphirerapids
#SBATCH --export=NONE
#SBATCH --no-requeue
#SBATCH --kill-on-invalid-dep=yes
#SBATCH --output=@SCRATCH@/slurm_out/%x_%A_%a.out
#SBATCH --error=@SCRATCH@/slurm_out/%x_%A_%a.err
set -euo pipefail
SCRATCH=@SCRATCH@; SCR=@SCR@; BATCH=@BATCH@
RUN_ID=${1:?run_id}; TAG=${2:?tag}
[[ $RUN_ID =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ && $TAG =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || { echo "bad run_id / tag" >&2; exit 64; }
RUNS_DIR=$SCRATCH/runs/$BATCH; RUN=$RUNS_DIR/$RUN_ID; OUT=$RUN/rescore/$TAG
export TMPDIR=$SCRATCH/tmp/${SLURM_JOB_ID}
mkdir -p "$TMPDIR" "$RUN/log"
trap 'rc=$?; printf "{\"stage\":\"r0score\",\"run_id\":\"%s\",\"job\":\"%s\",\"task\":\"%s\",\"rc\":%s,\"exit\":\"%s\"}\n" "$RUN_ID" "${SLURM_JOB_ID:-}" "${SLURM_ARRAY_TASK_ID:-}" "$rc" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/exits.jsonl"; rm -rf "$TMPDIR"' EXIT
printf '{"stage":"r0score","run_id":"%s","tag":"%s","job":"%s","task":"%s","host":"%s","start":"%s"}\n' "$RUN_ID" "$TAG" "${SLURM_JOB_ID}" "${SLURM_ARRAY_TASK_ID:-}" "$(hostname -s)" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/starts.jsonl"
set +u; source "$SCR/env_r.sh"; set -u
P=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["generator_info"]["p"])' "$RUN/truth.json")
[[ $P -le 5000 ]] || { echo "REFUSED: the core scorer is for p <= 5000 only (p = $P): dense p x p Gram" >&2; exit 64; }
for f in $RUN/raw.bin $OUT/models.json $OUT/variants.json; do [[ -s $f ]] || { echo "FATAL: $f missing" >&2; exit 66; }; done
CORE=$SCR/core/smcbvs_core@7100bb3b
[[ -d $CORE/.cpp_cache ]] || { echo "FATAL: core cache missing under $CORE (deploy.sh copies it from the S1S2 deploy)" >&2; exit 66; }
export SMCBVS_CORE_DIR=$CORE OMP_NUM_THREADS=1
Rscript "$SCR/s1code/P1M_S1/s1_score.R" --raw "$RUN/raw.bin" --models "$OUT/models.json" --out "$OUT/score_variants.json" --core "$CORE" > "$RUN/log/r0score_$TAG.log" 2>&1
tail -5 "$RUN/log/r0score_$TAG.log"
python3 -I "$SCR/s1code/P1M_S1/s1_truth_variants.py" compare --variants "$OUT/variants.json" --score "$OUT/score_variants.json" --tol 1e-8 | tee "$RUN/log/r0compare_$TAG.log"
printf '{"stage":"r0score","run_id":"%s","tag":"%s","job":"%s","task":"%s","end":"%s"}\n' "$RUN_ID" "$TAG" "${SLURM_JOB_ID}" "${SLURM_ARRAY_TASK_ID:-}" "$(date -u +%FT%TZ)" >> "$RUNS_DIR/ends.jsonl"
