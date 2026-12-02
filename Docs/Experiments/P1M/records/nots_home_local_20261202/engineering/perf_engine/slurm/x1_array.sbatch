#!/bin/bash
# x1_array.sbatch -- SMC-PERF X1 (frozen v3.1.1 baseline on fresh seeds, particle-export engine copy): ONE fit (setting x rep)
# per array task. Mirrors Experiments/S1S2/slurm/s1_smcbvs_array.sbatch (same env.sh = GCC 14.3.0 + R 4.5.2, idempotent skip,
# harness wall guard = time - 300 s, failed-stub json); only the engine/harness copy and the output root differ.
# Submitted only through x1_submit.sh, which passes on the command line:
#   --array --partition --mem --time --constraint --job-name --chdir --output --error
#   --export=ALL,X1_TASKS=<tasks tsv>,X1_OUT=<output root>,X1_WALL_SEC=<secs>
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
set -euo pipefail
ENG=/home/fb31/SMC-BVS/_local/engineering
PE=$ENG/perf_engine
HARN=${X1_HARNESS:-harness_pilot}      # a, b: harness_pilot; c, d, X4: harness_pilot_r2 (adds extra$top_store to the rds)
OUT=${X1_OUT:?X1_OUT not set}
TASKS=${X1_TASKS:?X1_TASKS not set}
[[ "$OUT" == /scratch/fb31/SMC-BVS/perf/X1* && -f "$TASKS" ]] || { echo "FATAL: bad X1_OUT/X1_TASKS ($OUT, $TASKS)" >&2; exit 2; }
WALL=${X1_WALL_SEC:-0}
source "$ENG/envs/S1S2/env.sh"
tid=${SLURM_ARRAY_TASK_ID:?not an array task}
read -r setting rep < <(awk -F'\t' -v t="$tid" 'NR > 1 && $1 == t { print $2, $3 }' "$TASKS") || true
[[ -n "${setting:-}" && -n "${rep:-}" ]] || { echo "FATAL: task $tid not in $TASKS" >&2; exit 2; }
RUNS=$OUT/records
json=$RUNS/smcbvs/$setting/$(printf 'rep_%03d.json' "$rep")
echo "task=$tid setting=$setting rep=$rep job=${SLURM_ARRAY_JOB_ID}_${tid} node=$(hostname) cpu=\"$(lscpu | sed -n 's/^Model name: *//p')\" start=$(date -u +%FT%TZ)"
echo "engine=$PE/smcbvs_core_export harness=$PE/$HARN R=$(Rscript --version 2>&1 | head -1)"
if [[ -f "$json" ]] && grep -Eq '^ {2}"status": "ok",?$' "$json"; then echo "SKIP: $json already ok"; exit 0; fi
export TMPDIR=/scratch/fb31/SMC-BVS/tmp/X1/${SLURM_ARRAY_JOB_ID}_${tid}
mkdir -p "$TMPDIR"; trap 'rm -rf "$TMPDIR"' EXIT
export SMCBVS_CORE_DIR=$PE/smcbvs_core_export
cmd=(Rscript "$PE/$HARN/harness/run_one.R" --method smcbvs --setting "$setting" --rep "$rep" --out "$RUNS")
rc=0
if (( WALL > 600 )); then timeout --signal=TERM --kill-after=60 $(( WALL - 300 )) "${cmd[@]}" || rc=$?; else "${cmd[@]}" || rc=$?; fi
if (( rc == 124 || rc == 137 )) && [[ ! -f "$json" ]]; then
  mkdir -p "$(dirname "$json")"
  printf '{"setting_id":"%s","method":"smcbvs","rep":%d,"status":"failed: harness wall timeout %ss","host":"%s","slurm_job":"%s"}\n' \
    "$setting" "$rep" "$(( WALL - 300 ))" "$(hostname)" "${SLURM_ARRAY_JOB_ID}_${tid}" > "$json.tmp" && mv "$json.tmp" "$json"
fi
echo "rc=$rc end=$(date -u +%FT%TZ) json_status=$(grep -Eo '^ {2}"status": "[^"]*"|^\{"setting_id".*"status":"[^"]*"' "$json" 2>/dev/null | head -1 | sed 's/.*"status": *//')"
exit "$rc"
