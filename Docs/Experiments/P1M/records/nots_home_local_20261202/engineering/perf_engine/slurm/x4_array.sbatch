#!/bin/bash
# x4_array.sbatch -- SMC-PERF X3/X4: ONE fit (setting x rep) per array task. Same structure as x1_array.sbatch (env.sh, idempotent skip, wall guard,
# failed-stub json); the engine copy, harness copy, output root and method-seed offset come from the submit script (x4_submit.sh):
#   --export=ALL,X4_TASKS,X4_OUT (<root>/records/<arm>),X4_ENGINE (dir under ENG, e.g. perf_engine_c1/smcbvs_core_c1),X4_HARNESS (dir under perf_engine),
#            X4_SEED_OFFSET (0 or 5000000; read by harness_pilot_r2_rs only), X4_WALL_SEC
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
set -euo pipefail
ENG=/home/fb31/SMC-BVS/_local/engineering
PE=$ENG/perf_engine
OUT=${X4_OUT:?X4_OUT not set}; TASKS=${X4_TASKS:?X4_TASKS not set}; HARN=${X4_HARNESS:?}; ENGDIR=${X4_ENGINE:?}
[[ "$OUT" == /scratch/fb31/SMC-BVS/perf/X4/records/* && -f "$TASKS" && -d "$PE/$HARN" && -d "$ENG/$ENGDIR" ]] || { echo "FATAL: bad X4 env ($OUT, $TASKS, $HARN, $ENGDIR)" >&2; exit 2; }
WALL=${X4_WALL_SEC:-0}
source "$ENG/envs/S1S2/env.sh"
tid=${SLURM_ARRAY_TASK_ID:?not an array task}
read -r setting rep < <(awk -F'\t' -v t="$tid" 'NR > 1 && $1 == t { print $2, $3 }' "$TASKS") || true
[[ -n "${setting:-}" && -n "${rep:-}" ]] || { echo "FATAL: task $tid not in $TASKS" >&2; exit 2; }
json=$OUT/smcbvs/$setting/$(printf 'rep_%03d.json' "$rep")
echo "task=$tid setting=$setting rep=$rep job=${SLURM_ARRAY_JOB_ID}_${tid} node=$(hostname) cpu=\"$(lscpu | sed -n 's/^Model name: *//p')\" start=$(date -u +%FT%TZ)"
echo "engine=$ENG/$ENGDIR harness=$PE/$HARN seed_offset=${X4_SEED_OFFSET:-0} R=$(Rscript --version 2>&1 | head -1)"
if [[ -f "$json" ]] && grep -Eq '^ {2}"status": "ok",?$' "$json"; then echo "SKIP: $json already ok"; exit 0; fi
export TMPDIR=/scratch/fb31/SMC-BVS/tmp/X4/${SLURM_ARRAY_JOB_ID}_${tid}
mkdir -p "$TMPDIR"; trap 'rm -rf "$TMPDIR"' EXIT
export SMCBVS_CORE_DIR=$ENG/$ENGDIR
export X3_METHOD_SEED_OFFSET=${X4_SEED_OFFSET:-0}
cmd=(Rscript "$PE/$HARN/harness/run_one.R" --method smcbvs --setting "$setting" --rep "$rep" --out "$OUT")
rc=0
if (( WALL > 600 )); then timeout --signal=TERM --kill-after=60 $(( WALL - 300 )) "${cmd[@]}" || rc=$?; else "${cmd[@]}" || rc=$?; fi
if (( rc == 124 || rc == 137 )) && [[ ! -f "$json" ]]; then
  mkdir -p "$(dirname "$json")"
  printf '{"setting_id":"%s","method":"smcbvs","rep":%d,"status":"failed: harness wall timeout %ss","host":"%s","slurm_job":"%s"}\n' \
    "$setting" "$rep" "$(( WALL - 300 ))" "$(hostname)" "${SLURM_ARRAY_JOB_ID}_${tid}" > "$json.tmp" && mv "$json.tmp" "$json"
fi
echo "rc=$rc end=$(date -u +%FT%TZ) json_status=$(grep -Eo '^ {2}"status": "[^"]*"|^\{"setting_id".*"status":"[^"]*"' "$json" 2>/dev/null | head -1 | sed 's/.*"status": *//')"
exit "$rc"
