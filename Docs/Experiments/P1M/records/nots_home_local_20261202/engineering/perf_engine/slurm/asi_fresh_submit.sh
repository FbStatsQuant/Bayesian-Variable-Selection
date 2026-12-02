#!/usr/bin/env bash
# asi_fresh_submit.sh -- run on NOTS login. SMC-PERF ASI_fresh: ASI (author's code, campaign settings) on the X1 S1 p=500 cells, reps 141-160.
# 80 tasks, ONE rep per task (S1 ASI block = 1), exactly as s1bm_asi_b1 was submitted: commons, 1 CPU, 2G, 02:10:00, --constraint=cascadelake,
# S1S2_SUITE=1 S1S2_METHOD=asi (fit limit 7200 s, ctrl {"timeout_sec":6900} from the campaign bench_budget.tsv); only the task list and output root differ.
#   asi_fresh_submit.sh [--throttle N] [--test-only|--go]
set -euo pipefail
PE=/home/fb31/SMC-BVS/_local/engineering/perf_engine; SL=$PE/slurm; ROOT=/scratch/fb31/SMC-BVS/perf/ASI_fresh
thr=20; mode=print
while (($#)); do case "$1" in --throttle) thr="$2"; shift 2;; --test-only) mode=test; shift;; --go) mode=go; shift;; *) echo "unknown arg $1" >&2; exit 64;; esac; done
TASKS=$SL/tasks_ASI_fresh.tsv; [[ $(wc -l < "$TASKS") -eq 81 ]] || { echo "bad task list" >&2; exit 65; }
exist=0; while read -r id s lo hi b; do [[ -f "$ROOT/records/asi/$s/$(printf 'rep_%03d.json' "$lo")" ]] && exist=$((exist+1)); done < <(tail -n +2 "$TASKS")
(( exist == 0 )) || { echo "REFUSED: $exist ASI_fresh records already exist" >&2; exit 67; }
(( $(squeue -u fb31 -h -o %j | grep -c '^asifresh') == 0 )) || { echo "REFUSED: asifresh jobs queued" >&2; exit 67; }
c=(sbatch --parsable --job-name=asifresh_s1 --partition=commons --cpus-per-task=1 --mem=2G --time=02:10:00 --array="1-80%$thr" --constraint=cascadelake
   --chdir="$ROOT/logs" --output="$ROOT/logs/%x_%A_%a.out" --error="$ROOT/logs/%x_%A_%a.err"
   --export="ALL,S1S2_SUITE=1,S1S2_METHOD=asi,S1S2_RUNS=$ROOT/records,S1S2_TMPBASE=/scratch/fb31/SMC-BVS/tmp/X1,ASI_FRESH_TASKS=$TASKS" "$SL/asi_fresh_array.sbatch")
cmd=$(printf '%q ' "${c[@]}")
case $mode in print) echo "$cmd";; test) eval "${cmd/sbatch --parsable/sbatch --test-only}" 2>&1;;
  go) mkdir -p "$ROOT/logs" "$ROOT/records" /scratch/fb31/SMC-BVS/tmp/X1 "$PE/logs"; jid=$(eval "$cmd"); echo "SUBMITTED $jid"
      printf '%s\t%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "ASI_fresh" "$jid" "$cmd" >> "$PE/logs/submissions.tsv";; esac
