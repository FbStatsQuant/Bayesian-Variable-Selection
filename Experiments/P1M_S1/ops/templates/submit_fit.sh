#!/usr/bin/env bash
# submit_fit.sh -- batch @BATCH@, tree @TREE_ID@: submit ONE fit's chain on NOTS (ops; only on the lead's explicit GO).  Run ON NOTS from the batch folder.
#   CONFIRM=yes bash submit_fit.sh <run_id>             submit datagen -> setup -> calibrate -> islands (HELD, array 1-16 %8) -> merge -> eval, afterok chain
#   DRY=1 bash submit_fit.sh <run_id>                   print the exact sbatch commands, and `sbatch --test-only` each stage (no job is created)
# Guards: SHA256SUMS of the tree, bin/smcbvs4 sha256 == F2, a run dir with no submission of this fit yet, home quota below the guard, Sapphire Rapids constraint
# (in every stage header), merge off the GPU nodes (--exclude=gpu_nodes.txt), our queue <= 20 jobs (a held island array counts as ONE job), account commons.
# The island array is submitted with --hold: the WATCHER releases it (T gate) or `bash fit_ctl.sh release <run_id>` by hand.  Job ids -> $SCRATCH/runs/@BATCH@/submissions.jsonl.
set -euo pipefail
SCR=@SCR@; SCRATCH=@SCRATCH@; BATCH=@BATCH@; F2SHA=@F2SHA@
RID=${1:?run_id}; THROTTLE=${THROTTLE:-8}; HOME_LIMIT_MB=${HOME_LIMIT_MB:-7900}
cd "$SCR"
[[ $RID =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || { echo "bad run_id" >&2; exit 64; }
if [[ ${DRY:-} != 1 ]]; then [[ ${CONFIRM:-} == yes ]] || { echo "refusing: CONFIRM=yes not set (ops submits only on the lead's GO)" >&2; exit 64; }; fi
sha256sum --quiet -c SHA256SUMS || { echo "FATAL: the tree differs from SHA256SUMS" >&2; exit 66; }
[[ $(sha256sum bin/smcbvs4 | cut -d' ' -f1) == $F2SHA ]] || { echo "FATAL: bin/smcbvs4 sha256 != F2 $F2SHA" >&2; exit 67; }
[[ -d manifests/$RID ]] || { echo "FATAL: unknown fit $RID (no manifests)" >&2; exit 66; }
LOG=$SCRATCH/runs/$BATCH/submissions.jsonl; mkdir -p "$SCRATCH/runs/$BATCH"
if [[ ${DRY:-} != 1 ]] && grep -q "\"fit\":\"$RID\"" "$LOG" 2>/dev/null; then echo "REFUSING: $RID was already submitted ($LOG)" >&2; exit 65; fi
hm=$(quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{v=$1; if (v ~ /G$/) {sub(/G/,"",v); v*=1024} else sub(/M/,"",v); printf "%d", v}')
[[ $hm =~ ^[0-9]+$ ]] || { echo "REFUSING: home quota unreadable" >&2; exit 65; }
echo "NOTS home: $hm MB (guard $HOME_LIMIT_MB)"
if [[ ${DRY:-} != 1 && $hm -gt $HOME_LIMIT_MB && ${HOME_GUARD_OVERRIDE:-} != "$hm" ]]; then echo "REFUSING: home $hm MB > $HOME_LIMIT_MB (set HOME_GUARD_OVERRIDE=$hm only on the lead's word)" >&2; exit 65; fi
nq=$(squeue -u fb31 -h | wc -l); echo "my queue: $nq jobs"; [[ ${DRY:-} == 1 || $nq -le 12 ]] || { echo "REFUSING: $nq jobs already queued (our cap is 20)" >&2; exit 65; }
GPU=""; [[ -s gpu_nodes.txt ]] && GPU=$(paste -sd, gpu_nodes.txt)
RP=$(python3 -I fit_profile.py fits.json "$RID" rp)
ov() { python3 -I fit_profile.py fits.json "$RID" "$1"; }
SB=(sbatch --parsable)
logj() { printf '{"stage":"%s","fit":"%s","job":"%s","submitted_utc":"%s","held":%s}\n' "$1" "$RID" "$2" "$(date -u +%FT%TZ)" "${3:-false}" >> "$LOG"; }
run() {   # stage, held, extra sbatch args..., script
  local st=$1 held=$2; shift 2
  local H=(); [[ $held == true ]] && H=(--hold)          # options BEFORE the script name (after it they would be script arguments)
  local args=("${SB[@]}" "--job-name=p1m_s1_${st}_${RID}" $(ov "$st") "${H[@]}" "$@")
  if [[ ${DRY:-} == 1 ]]; then
    echo "-- $st: ${args[*]/--parsable/} $RID" >&2
    local t=("${args[@]}"); t=("${t[@]/--parsable/--test-only}")
    printf '   test-only: '; ( cd "$SCR"; sbatch --test-only "${args[@]:1}" "$RID" 2>&1 | head -2 ) >&2 || true
    echo "DRY_$st"; return 0
  fi
  local j; j=$("${args[@]}" "$RID"); logj "$st" "$j" "$held"; echo "$st $j" >&2; echo "$j"
}
EXCL=(); [[ -n $GPU ]] && EXCL=(--exclude="$GPU")
if [[ ${DRY:-} == 1 ]]; then dep() { echo "--dependency=afterok:0"; }; else dep() { echo "--dependency=afterok:$1"; }; fi
# sbatch --test-only cannot validate a dependency on a job that does not exist: the dry run tests every stage WITHOUT its dependency
if [[ ${DRY:-} == 1 ]]; then
  for st in datagen setup calibrate merge eval; do
    echo "== $st"; extra=(); [[ $st == merge ]] && extra=("${EXCL[@]}")
    sbatch --test-only --job-name=p1m_s1_${st}_${RID} $(ov $st) "${extra[@]}" stage_$st.sbatch "$RID" 2>&1 | head -2
  done
  echo "== islands (held, array 1-$RP%$THROTTLE)"; sbatch --test-only --hold --array=1-$RP%$THROTTLE --job-name=p1m_s1_islands_${RID} $(ov islands) stage_islands.sbatch "$RID" 2>&1 | head -2
  echo "dry run: nothing was submitted"; exit 0
fi
jd=$(run datagen false stage_datagen.sbatch)
js=$(run setup false "--dependency=afterok:$jd" stage_setup.sbatch)
jc=$(run calibrate false "--dependency=afterok:$js" stage_calibrate.sbatch)
ji=$(run islands true "--array=1-$RP%$THROTTLE" "--dependency=afterok:$jc" stage_islands.sbatch)
jm=$(run merge false "--dependency=afterok:$ji" "${EXCL[@]}" stage_merge.sbatch)
je=$(run eval false "--dependency=afterok:$jm" stage_eval.sbatch)
echo "submitted $RID: datagen $jd setup $js calibrate $jc islands $ji (HELD) merge $jm eval $je"
