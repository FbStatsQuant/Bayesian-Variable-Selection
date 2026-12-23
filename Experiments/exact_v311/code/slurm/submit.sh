#!/bin/bash
# submit.sh -- the only way to submit a job of this study. It applies the cap of section 3.8 first and refuses otherwise.
#   submit.sh KIND LIST HH:MM:SS [--max-running N] [--after JOBID] [--explained TEXT] [--dry-run]
#     KIND  build | data | ref | fit | score      LIST  a file of make_lists.R, or - for build and score
#   submit.sh status
# --explained passes the stop rule on technical failures (3.8) once their cause is known; TEXT goes to ROOT/stops.log.
# Needs ROOT; BUNDLE defaults to ROOT/bundle. --dry-run prints the arithmetic and the command, and submits nothing.
set -euo pipefail
ROOT="${ROOT:-/scratch/$USER/SMC-BVS/runs/exact_v311}"; BUNDLE="${BUNDLE:-$ROOT/bundle}"
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
PY=/usr/bin/python3
if [ "${1:-}" = status ]; then exec "$PY" "$HERE/budget.py" status --root "$ROOT"; fi
[ $# -ge 3 ] || { sed -n '2,8p' "$0"; exit 2; }
KIND=$1; LIST=$2; LIMIT=$3; shift 3
MAXRUN=50; AFTER=""; DRY=0; EXPLAINED=""
while [ $# -gt 0 ]; do
  case $1 in
    --max-running) MAXRUN=$2; shift 2 ;;
    --after) AFTER=$2; shift 2 ;;
    --explained) EXPLAINED=$2; shift 2 ;;
    --dry-run) DRY=1; shift ;;
    *) echo "unknown option $1"; exit 2 ;;
  esac
done
[[ $LIMIT =~ ^[0-9]{2}:[0-9]{2}:[0-9]{2}$ ]] || { echo "time limit must be HH:MM:SS"; exit 2; }
SECONDS_LIMIT=$((10#${LIMIT:0:2} * 3600 + 10#${LIMIT:3:2} * 60 + 10#${LIMIT:6:2}))
SECONDS_LIMIT=$(((SECONDS_LIMIT + 59) / 60 * 60))          # Slurm counts whole minutes
[ "$SECONDS_LIMIT" -ge 60 ] || { echo "a time limit of 0 would mean no limit"; exit 2; }
[[ $MAXRUN =~ ^[0-9]+$ ]] && [ "$MAXRUN" -ge 1 ] && [ "$MAXRUN" -le 50 ] || { echo "--max-running must be 1 to 50"; exit 2; }
[[ $AFTER =~ ^[0-9]*$ ]] || { echo "--after needs a job number"; exit 2; }

# CPUs, memory, and output per unit in MB (generous). Two hardware threads are allocated for one CPU.
case $KIND in
  build) CPUS=1; MEM=4G; MB=50 ;;
  data)  CPUS=4; MEM=4G; MB=2 ;;
  ref)   CPUS=1; MEM=4G; MB=1 ;;
  fit)   CPUS=1; MEM=3G; MB=1 ;;
  score) CPUS=1; MEM=4G; MB=5 ;;
  *) echo "unknown kind $KIND"; exit 2 ;;
esac
THREADS=$(((CPUS + 1) / 2 * 2))
if [ "$LIST" = - ]; then
  case $KIND in build|score) ;; *) echo "$KIND needs a list"; exit 2 ;; esac
  TASKS=1; UNITS=1
else
  LIST=$(readlink -f "$LIST")
  TASKS=$(awk -F'\t' 'NR > 1 && $1 > m {m = $1} END {print m + 0}' "$LIST")
  UNITS=$(awk -F'\t' -v kind="$KIND" 'NR > 1 {n += (kind == "data") ? $5 - $4 + 1 : 1} END {print n + 0}' "$LIST")
fi
[ "$TASKS" -ge 1 ] || { echo "empty list"; exit 2; }
NEW_GB=$(awk -v u="$UNITS" -v m="$MB" 'BEGIN {print u * m / 1000}')

# Fits need their data. With --after they may still be on their way; fit_one.R checks again and uses up no attempt.
if [ "$KIND" = fit ] && [ -z "$AFTER" ]; then
  missing=$(tail -n +2 "$LIST" | cut -f3 | sort -u | while read -r id; do
    p=${id#*_p}; p=${p%%_*}
    [ -e "$ROOT/data/$id/meta.json" ] || { [[ $id == g3_* ]] && grep -qE '"exhausted": *true' "$ROOT/data/search_g3_p$p.json" 2> /dev/null; } || echo "$id"
  done)
  [ -z "$missing" ] || { echo "NOT SUBMITTED: no data yet for" $missing; exit 1; }
fi

mkdir -p "$ROOT/logs"
exec 9> "$ROOT/ledger.lock"; flock 9            # two submissions at once cannot both pass the check
echo "$KIND $(basename "$LIST"): $UNITS units in $TASKS tasks, limit $LIMIT, $THREADS threads each"
if ! "$PY" "$HERE/budget.py" check --root "$ROOT" --kind "$KIND" --list "$LIST" --tasks "$TASKS" --threads "$THREADS" \
     --seconds "$SECONDS_LIMIT" --max-running "$MAXRUN" --new-gb "$NEW_GB" --explained "$([ -n "$EXPLAINED" ] && echo 1 || echo 0)"; then
  echo "NOT SUBMITTED"; exit 1
fi
cmd=(sbatch --parsable --job-name="exv311_$KIND" --array="1-$TASKS%$MAXRUN" --cpus-per-task="$CPUS" --mem="$MEM" --time="$LIMIT"
     --output="$ROOT/logs/%x_%A_%a.out" --export="ALL,ROOT=$ROOT,BUNDLE=$BUNDLE,LIST=$LIST,EXACT_V311_MODE=study")
[ -z "$AFTER" ] || cmd+=(--dependency="afterok:$AFTER" --kill-on-invalid-dep=yes)
cmd+=("$BUNDLE/code/slurm/$KIND.sbatch")
if [ "$DRY" = 1 ]; then echo "DRY RUN, would run: ${cmd[*]}"; exit 0; fi
# keep the manifest of every version of the scripts that ran (summarise.R compares them)
mkdir -p "$ROOT/manifests"; cp "$BUNDLE/SHA256SUMS" "$ROOT/manifests/$(sha256sum < "$BUNDLE/SHA256SUMS" | cut -d' ' -f1)"
[ -z "$EXPLAINED" ] || printf '%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "$KIND $LIST" "$EXPLAINED" >> "$ROOT/stops.log"
[ -s "$ROOT/ledger.tsv" ] || printf 'jobid\tkind\tlist\ttasks\tthreads\tseconds\tmax_running\tsubmitted\n' > "$ROOT/ledger.tsv"
[ -w "$ROOT/ledger.tsv" ] || { echo "NOT SUBMITTED: cannot write the ledger"; exit 1; }
JOB=$("${cmd[@]}"); JOB=${JOB%%;*}
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$JOB" "$KIND" "$LIST" "$TASKS" "$THREADS" "$SECONDS_LIMIT" "$MAXRUN" "$(date -u +%FT%TZ)" >> "$ROOT/ledger.tsv" ||
  { scancel "$JOB"; echo "the ledger could not be written: job $JOB cancelled"; exit 1; }
echo "submitted job $JOB"
