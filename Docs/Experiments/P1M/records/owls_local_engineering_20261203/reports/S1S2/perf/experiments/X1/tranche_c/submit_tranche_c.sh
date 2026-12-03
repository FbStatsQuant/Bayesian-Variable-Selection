#!/usr/bin/env bash
# submit_tranche_c.sh -- SMC-PERF X1 tranche c (12 S2 nu=3.52 settings x reps 141-160 = 240 fits; 52.06 core-h, 104.12 billed).
# Run on NOTS AFTER HQ approval of the Recommended package. Prints the sbatch command by default; submits ONLY with --go.
# Uses the approved export harness (perf_engine/slurm/x1_array.sbatch -> perf_engine/harness_pilot + smcbvs_core_export).
#
# Aligned with perf/experiments/X1/STATUS.md and perf_engine/slurm/x1_submit.sh (same output root, harness_pilot_r2,
# 1G / 24:00:00 / cascadelake, job name x1c_s2, SUBLOG=$PE/logs/submissions.tsv, total <= 100 running across X1).
set -euo pipefail

ENG=${X1_ENG:-/home/fb31/SMC-BVS/_local/engineering}
PE=$ENG/perf_engine
SBATCH_FILE=$PE/slurm/x1_array.sbatch
HERE=$(cd "$(dirname "$0")" && pwd)
TASKS=${X1_TASKS:-$([ -f "$PE/slurm/tasks_X1c.tsv" ] && echo "$PE/slurm/tasks_X1c.tsv" || echo "$HERE/tasks_X1c.tsv")}

OUT=${X1_OUT:-/scratch/fb31/SMC-BVS/perf/X1}
HARN=${X1_HARNESS:-harness_pilot_r2}
JOB_NAME=${X1_JOB_NAME:-x1c_s2}
X1_JOB_RE=${X1_JOB_RE:-^(x1|asifresh)}
PART=${X1_PART:-commons}
MEM=${X1_MEM:-1G}
TIME=${X1_TIME:-24:00:00}
CONS=${X1_CONSTRAINT-cascadelake}
MAX_X1_RUNNING=${X1_MAX_RUNNING:-100}                 # JOINT_PLAN §3 & STATUS.md: total <= 100 running across X1
SUBMIT_CAP=5000
THROTTLE=""
DEP=""
MODE=print

while (($#)); do
  case "$1" in
    --out) OUT="$2"; shift 2;;
    --tasks) TASKS="$2"; shift 2;;
    --job-name) JOB_NAME="$2"; shift 2;;
    --mem) MEM="$2"; shift 2;;
    --time) TIME="$2"; shift 2;;
    --partition) PART="$2"; shift 2;;
    --constraint) CONS="$2"; shift 2;;
    --max-running) MAX_X1_RUNNING="$2"; shift 2;;
    --throttle) THROTTLE="$2"; shift 2;;
    --dependency) DEP="$2"; shift 2;;
    --test-only) MODE=test; shift;;
    --go) MODE=go; shift;;
    -h|--help) sed -n '2,15p' "$0"; exit 0;;
    *) echo "unknown arg: $1" >&2; exit 64;;
  esac
done

secs() {
  local t=$1 d=0
  [[ $t == *-* ]] && { d=${t%%-*}; t=${t#*-}; }
  IFS=: read -r h m s <<< "$t"
  echo $(( d*86400 + 10#$h*3600 + 10#$m*60 + 10#$s ))
}

[[ "$OUT" == /scratch/fb31/SMC-BVS/perf/X1* ]] || { echo "FATAL: --out must start with /scratch/fb31/SMC-BVS/perf/X1 (got $OUT)" >&2; exit 65; }
[[ -f "$SBATCH_FILE" ]] || { echo "FATAL: missing $SBATCH_FILE (run on NOTS after perf_engine deploy)" >&2; exit 65; }
[[ -f "$TASKS" ]] || { echo "FATAL: missing tasks file $TASKS" >&2; exit 65; }
ntasks=$(( $(wc -l < "$TASKS") - 1 ))
(( ntasks == 240 )) || { echo "FATAL: $TASKS has $ntasks tasks, expected 240 (12 nu=3.52 settings x 20 reps)" >&2; exit 65; }
(( MAX_X1_RUNNING >= 1 && MAX_X1_RUNNING <= 100 )) || { echo "FATAL: --max-running must be 1..100 (got $MAX_X1_RUNNING)" >&2; exit 64; }

WALL_SEC=$(secs "$TIME")
LOGDIR="$OUT/logs"
SUBLOG="$PE/logs/submissions.tsv"

# Query current NOTS queue (if squeue exists) to enforce total <= 100 running X1 tasks and MaxSubmitPU 5000
x1_running=0; queued=0
if command -v squeue >/dev/null 2>&1; then
  x1_running=$(squeue -u "$USER" -h -r -t R -o '%j' | grep -Ec "$X1_JOB_RE" || true)
  queued=$(squeue -u "$USER" -h -r | wc -l)
fi

if [[ -n "$THROTTLE" ]]; then
  K=$THROTTLE
  (( K >= 1 && K <= MAX_X1_RUNNING )) || { echo "FATAL: --throttle must be 1..$MAX_X1_RUNNING" >&2; exit 64; }
  if [[ -z "$DEP" ]] && (( x1_running + K > MAX_X1_RUNNING )); then
    echo "FATAL: x1_running=$x1_running + throttle=$K exceeds cap $MAX_X1_RUNNING (wait, lower --throttle, or pass --dependency)" >&2
    exit 65
  fi
else
  if [[ -n "$DEP" ]]; then
    K=$MAX_X1_RUNNING
  else
    K=$(( MAX_X1_RUNNING - x1_running ))
    if (( K < 1 )); then
      echo "FATAL: $x1_running X1 tasks already running (cap $MAX_X1_RUNNING); wait for room or pass --dependency afterany:<JOBID>" >&2
      exit 65
    fi
  fi
  (( K > ntasks )) && K=$ntasks
fi

if command -v squeue >/dev/null 2>&1; then
  (( queued + ntasks <= SUBMIT_CAP )) || { echo "FATAL: $queued queued + $ntasks tasks exceeds MaxSubmitPU $SUBMIT_CAP" >&2; exit 65; }
fi

cmd=(sbatch --parsable
  --job-name="$JOB_NAME"
  --partition="$PART"
  --cpus-per-task=1
  --mem="$MEM"
  --time="$TIME"
  --array="1-${ntasks}%${K}"
  --chdir="$LOGDIR"
  --output="$LOGDIR/%x_%A_%a.out"
  --error="$LOGDIR/%x_%A_%a.err"
  --export="ALL,X1_TASKS=$TASKS,X1_OUT=$OUT,X1_WALL_SEC=$WALL_SEC,X1_HARNESS=$HARN")
[[ -n "$CONS" ]] && cmd+=(--constraint="$CONS")
[[ -n "$DEP" ]] && cmd+=(--dependency="$DEP")
cmd+=("$SBATCH_FILE")

echo "# X1 tranche c: 12 S2 nu=3.52 settings (S2_009..S2_119), reps 141-160 -> $ntasks fits (est. 52.06 core-h, 104.12 billed)"
echo "# engine=$PE/smcbvs_core_export  harness=$PE/harness_pilot  out=$OUT"
echo "# running X1 tasks now: $x1_running (cap $MAX_X1_RUNNING) -> array throttle %$K; total user queued=$queued (cap $SUBMIT_CAP)"

case "$MODE" in
  print)
    printf '%q ' "${cmd[@]}"; echo
    echo "# (dry run only; nothing submitted. Use --test-only to validate or --go to submit)"
    ;;
  test)
    mkdir -p "$LOGDIR"
    tcmd=("${cmd[@]/--parsable/--test-only}")
    printf '$ '; printf '%q ' "${tcmd[@]}"; echo
    "${tcmd[@]}"
    ;;
  go)
    if command -v squeue >/dev/null 2>&1; then
      live=$(squeue -u "$USER" -h -o '%j' | grep -Fx -c "$JOB_NAME" || true)
      (( live == 0 )) || { echo "REFUSED: $live job(s) named $JOB_NAME already queued/running" >&2; exit 67; }
    fi
    mkdir -p "$LOGDIR" "$OUT/records" /scratch/fb31/SMC-BVS/tmp/X1
    jid=$("${cmd[@]}")
    echo "SUBMITTED $jid  $(printf '%q ' "${cmd[@]}")"
    printf '%s\t%s\t%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "X1.c" "$jid" "$TASKS" "$(printf '%q ' "${cmd[@]}")" >> "$SUBLOG"
    ;;
esac
