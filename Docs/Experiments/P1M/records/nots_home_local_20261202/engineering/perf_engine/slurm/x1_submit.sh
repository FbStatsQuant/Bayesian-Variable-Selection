#!/usr/bin/env bash
# x1_submit.sh -- run on NOTS login. Submits one SMC-PERF X1 tranche (a|b|c|d|s), one fit per array task, via x1_array.sbatch.
#   x1_submit.sh --tranche a|b|c|d|s [--throttle N] [--test-only|--go]       (default: print only)
# S2 settings: commons, --constraint=cascadelake, 1G (as the S2 campaign); S1 p=500: commons, unpinned, 2G (as the S1 campaign).
# Time limit 24:00:00 for every task (owner order), harness wall guard = time - 300 s. 1 CPU per task.
# Partition commons only. Concurrency (array throttle %N) is then kept under the 100-slot total by x1_throttle.sh.
set -euo pipefail
PE=/home/fb31/SMC-BVS/_local/engineering/perf_engine; SL=$PE/slurm
OUT=/scratch/fb31/SMC-BVS/perf/X1; SUBLOG=$PE/logs/submissions.tsv
tr=""; thr=10; mode=print
while (($#)); do case "$1" in --tranche) tr="$2"; shift 2;; --throttle) thr="$2"; shift 2;; --test-only) mode=test; shift;; --go) mode=go; shift;; *) echo "unknown arg $1" >&2; exit 64;; esac; done
[[ "$tr" =~ ^[abcds]$ && "$thr" =~ ^[0-9]+$ ]] || { echo "usage: --tranche a|b|c|d|s [--throttle N] [--go]" >&2; exit 64; }
HARN=harness_pilot; [[ "$tr" == c || "$tr" == d ]] && HARN=harness_pilot_r2   # r2 keeps the top store in the rds
TASKS=$SL/tasks_X1${tr}.tsv; [[ -f "$TASKS" ]] || { echo "no $TASKS" >&2; exit 65; }
# split the task list into S2 (cascadelake, 1G) and S1 (unpinned, 2G) id ranges
rng() { awk -F'\t' -v pre="$1" 'NR > 1 && index($2, pre) == 1 { if (!n) lo = $1; hi = $1; n++ } END { if (n) printf "%d-%d %d\n", lo, hi, n }' "$TASKS"; }
read -r r2 n2 < <(rng S2_) || true; read -r r1 n1 < <(rng S1_) || true
total=$(( ${n2:-0} + ${n1:-0} )); [[ $total -eq $(( $(wc -l < "$TASKS") - 1 )) ]] || { echo "FATAL: task list has settings other than S1_/S2_ or non-contiguous ids" >&2; exit 65; }
# fresh seeds: refuse if any record already exists for the tranche's (setting, rep)
exist=0; while read -r id s r; do [[ -f "$OUT/records/smcbvs/$s/$(printf 'rep_%03d.json' "$r")" ]] && exist=$((exist+1)); done < <(tail -n +2 "$TASKS")
(( exist == 0 )) || { echo "REFUSED: $exist records of tranche $tr already exist under $OUT/records (re-run only after review)" >&2; exit 67; }
live=$(squeue -u fb31 -h -o %j | grep -c "^x1${tr}_" || true); (( live == 0 )) || { echo "REFUSED: $live x1${tr}_ jobs queued/running" >&2; exit 67; }
cmds=()
mk() { # name range mem constraint throttle
  local c=(sbatch --parsable --job-name="x1${tr}_$1" --partition=commons --cpus-per-task=1 --mem="$3" --time=24:00:00 --array="$2%$5"
           --chdir="$OUT/logs" --output="$OUT/logs/%x_%A_%a.out" --error="$OUT/logs/%x_%A_%a.err"
           --export="ALL,X1_TASKS=$TASKS,X1_OUT=$OUT,X1_WALL_SEC=86400,X1_HARNESS=$HARN")
  [[ -n "$4" ]] && c+=(--constraint="$4"); c+=("$SL/x1_array.sbatch"); cmds+=("$(printf '%q ' "${c[@]}")"); }
if [[ -n "${r2:-}" ]]; then mk s2 "$r2" 1G cascadelake "$thr"; echo "# harness: $HARN"; echo "# x1${tr}_s2: tasks $r2 ($n2 fits), 1G, cascadelake, %$thr"; fi
if [[ -n "${r1:-}" ]]; then mk s1 "$r1" 2G "" "$thr"; echo "# x1${tr}_s1: tasks $r1 ($n1 fits), 2G, unpinned, %$thr"; fi
for c in "${cmds[@]}"; do case $mode in
  print) echo "$c";;
  test) eval "${c/sbatch --parsable/sbatch --test-only}" 2>&1 || true;;
  go) mkdir -p "$OUT/logs" "$OUT/records" /scratch/fb31/SMC-BVS/tmp/X1 "$(dirname "$SUBLOG")"; jid=$(eval "$c"); echo "SUBMITTED $jid"
      printf '%s\t%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "X1.$tr" "$jid" "$c" >> "$SUBLOG";; esac; done
