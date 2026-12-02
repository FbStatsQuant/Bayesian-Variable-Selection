#!/usr/bin/env bash
# x4_submit.sh -- run on NOTS login. Submits one SMC-PERF X3/X4 batch (arm, task list) via x4_array.sbatch; one fit per task.
#   x4_submit.sh --arm X4a|X3|X3chk|X4b|X4c|X4d --tasks FILE --name JOBSTEM [--throttle N] [--s1-mem M] [--s1-constraint C] [--s1-time T] [--test-only|--go]
# Arms: X4a, X4b, X4c, X4d = C1 engine (perf_engine_c1/smcbvs_core_c1) on harness_pilot_r2, method seed = X1's (offset 0);
#       X3 = frozen export engine on harness_pilot_r2_rs with X4_SEED_OFFSET = 5,000,000.
# Records /scratch/fb31/SMC-BVS/perf/X4/records/<arm>/smcbvs/<setting>/rep_RRR.{json,rds}; logs .../X4/logs/<arm>/.
# Task list = task_id, setting_id, rep; S2 tasks first (contiguous), then S1. S2: commons, 1G, cascadelake. S1: commons, 2G, unpinned (override with --s1-*).
# JOBSTEM must start with x4 (so that x1_throttle.sh manages the arrays); the arrays are <JOBSTEM>_s2 and <JOBSTEM>_s1.
set -euo pipefail
PE=/home/fb31/SMC-BVS/_local/engineering/perf_engine; SL=$PE/slurm; X4=/scratch/fb31/SMC-BVS/perf/X4; SUBLOG=$PE/logs/submissions.tsv
arm=""; tasks=""; name=""; thr=1; mode=print; s1mem=2G; s1con=""; s1time=24:00:00
while (($#)); do case "$1" in --arm) arm="$2"; shift 2;; --tasks) tasks="$2"; shift 2;; --name) name="$2"; shift 2;; --throttle) thr="$2"; shift 2;;
  --s1-mem) s1mem="$2"; shift 2;; --s1-constraint) s1con="$2"; shift 2;; --s1-time) s1time="$2"; shift 2;; --test-only) mode=test; shift;; --go) mode=go; shift;; *) echo "unknown arg $1" >&2; exit 64;; esac; done
[[ "$name" =~ ^x4[a-z0-9]*$ && -f "$tasks" ]] || { echo "usage: --arm A --tasks FILE --name x4..." >&2; exit 64; }
case "$arm" in
  X3) ENGD=perf_engine/smcbvs_core_export; HARN=harness_pilot_r2_rs; OFF=5000000;;
  X3chk) ENGD=perf_engine/smcbvs_core_export; HARN=harness_pilot_r2_rs; OFF=0;;   # seed-offset-0 identity check vs an X1 r2 record
  X4a|X4b|X4c|X4d) ENGD=perf_engine_c1/smcbvs_core_c1; HARN=harness_pilot_r2; OFF=0;;
  *) echo "bad arm $arm" >&2; exit 64;; esac
OUT=$X4/records/$arm; LOGS=$X4/logs/$arm
rng() { awk -F'\t' -v pre="$1" 'NR > 1 && index($2, pre) == 1 { if (!n) lo = $1; if (n && $1 != hi + 1) bad = 1; hi = $1; n++ } END { if (bad) print "BAD 0"; else if (n) printf "%d-%d %d\n", lo, hi, n }' "$tasks"; }
read -r r2 n2 < <(rng S2_) || true; read -r r1 n1 < <(rng S1_) || true
[[ "${r2:-}" != BAD && "${r1:-}" != BAD ]] || { echo "FATAL: non-contiguous ids" >&2; exit 65; }
total=$(( ${n2:-0} + ${n1:-0} )); [[ $total -eq $(( $(wc -l < "$tasks") - 1 )) ]] || { echo "FATAL: task list has settings other than S1_/S2_" >&2; exit 65; }
[[ -z "${n1:-}" || -z "${n2:-}" || "${r2%%-*}" -lt "${r1%%-*}" ]] || { echo "FATAL: S2 tasks must precede S1 tasks" >&2; exit 65; }
# never re-submit a (setting, rep) of this arm that already has a record (re-run only after review)
exist=0; while read -r id s r; do [[ -f "$OUT/smcbvs/$s/$(printf 'rep_%03d.json' "$r")" ]] && exist=$((exist+1)); done < <(tail -n +2 "$tasks")
(( exist == 0 )) || { echo "REFUSED: $exist records of $arm in this task list already exist under $OUT" >&2; exit 67; }
live=$(squeue -u fb31 -h -o %j | grep -c "^${name}_" || true); (( live == 0 )) || { echo "REFUSED: $live ${name}_ jobs queued/running" >&2; exit 67; }
cmds=()
mk() { # suffix range mem constraint time
  local c=(sbatch --parsable --job-name="${name}_$1" --partition=commons --cpus-per-task=1 --mem="$3" --time="$5" --array="$2%$thr"
           --chdir="$LOGS" --output="$LOGS/%x_%A_%a.out" --error="$LOGS/%x_%A_%a.err"
           --export="ALL,X4_TASKS=$tasks,X4_OUT=$OUT,X4_ENGINE=$ENGD,X4_HARNESS=$HARN,X4_SEED_OFFSET=$OFF,X4_WALL_SEC=86400")
  [[ -n "$4" ]] && c+=(--constraint="$4"); c+=("$SL/x4_array.sbatch"); cmds+=("$(printf '%q ' "${c[@]}")"); }
echo "# arm $arm: engine $ENGD, harness $HARN, seed offset $OFF, records $OUT"
if [[ -n "${r2:-}" ]]; then mk s2 "$r2" 1G cascadelake 24:00:00; echo "# ${name}_s2: tasks $r2 ($n2 fits), 1G, cascadelake, %$thr"; fi
if [[ -n "${r1:-}" ]]; then mk s1 "$r1" "$s1mem" "$s1con" "$s1time"; echo "# ${name}_s1: tasks $r1 ($n1 fits), $s1mem, ${s1con:-unpinned}, $s1time, %$thr"; fi
for c in "${cmds[@]}"; do case $mode in
  print) echo "$c";;
  test) eval "${c/sbatch --parsable/sbatch --test-only}" 2>&1 || true;;
  go) mkdir -p "$LOGS" "$OUT" /scratch/fb31/SMC-BVS/tmp/X4 "$(dirname "$SUBLOG")"; jid=$(eval "$c"); echo "SUBMITTED $jid"
      printf '%s\t%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "$arm.$name" "$jid" "$c" >> "$SUBLOG";; esac; done
