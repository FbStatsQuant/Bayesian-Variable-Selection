#!/usr/bin/env bash
# submit_fit.sh -- batch @BATCH@, tree @TREE_ID@: submit ONE fit's chain on NOTS (ops; only on the lead's explicit GO).  Run ON NOTS from the batch folder.
#   CONFIRM=yes bash submit_fit.sh <run_id>             datagen -> setup -> calibrate -> islands (HELD, array 1-Rp %8) -> merge -> eval, afterok chain
#   ONLY=datagen CONFIRM=yes bash submit_fit.sh <rid>   the datagen job alone (the 1M data job during R1); a later full submit skips datagen once DATA_OK exists
#   ONLY=evalonly|r0score [AFTER=<jobid>] CONFIRM=yes bash submit_fit.sh <rid> <tag> [models.json [only]]     the OPS stages of the R0 identity rung
#   DRY=1 bash submit_fit.sh <rid>                      print the partition picks and `sbatch --test-only` each stage (no job is created)
# PARTITIONS (HQ queue ruling 11-30): this cluster REFUSES a multi-partition request (`-p commons,long`: "Multiple partition job request not supported when a partition is set in the
#   association"), so each job goes to ONE partition: the one with the earliest `sbatch --test-only` start estimate among commons, long and (rehearsal group R1 only, stages with a
#   limit <= 1:00, submitted with --requeue) scavenge. NEVER scavenge for a 1M (group L) fit. FORCE_PART=<p> overrides. The stage scripts carry no --partition / --qos line: the association
#   gives the QOS of the chosen partition (commons -> nots_commons, long -> nots_long (384 CPUs per user), scavenge -> nots_scavenge). Later: `scontrol update JobId=<id> Partition=<p>` by hand.
# Guards: SHA256SUMS of the tree, bin/smcbvs4 sha256 == F2, no earlier submission of the fit, home guard only if the scripts live in home, merge off the GPU nodes (--exclude=gpu_nodes.txt),
#   our queue small, account commons, Sapphire Rapids constraint in every stage header.  Job ids + partition -> $SCRATCH/runs/@BATCH@/submissions.jsonl.
# The island array is submitted with --hold: the WATCHER releases it (T gate) or `bash fit_ctl.sh release <run_id>` by hand.
set -euo pipefail
SCR=@SCR@; SCRATCH=@SCRATCH@; BATCH=@BATCH@; F2SHA=@F2SHA@
RID=${1:?run_id}; THROTTLE=${THROTTLE:-8}; HOME_LIMIT_MB=${HOME_LIMIT_MB:-7900}; ONLY=${ONLY:-}
cd "$SCR"
[[ $RID =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || { echo "bad run_id" >&2; exit 64; }
if [[ ${DRY:-} != 1 ]]; then [[ ${CONFIRM:-} == yes ]] || { echo "refusing: CONFIRM=yes not set (ops submits only on the lead's GO)" >&2; exit 64; }; fi
sha256sum --quiet -c SHA256SUMS || { echo "FATAL: the tree differs from SHA256SUMS" >&2; exit 66; }
[[ $(sha256sum bin/smcbvs4 | cut -d' ' -f1) == $F2SHA ]] || { echo "FATAL: bin/smcbvs4 sha256 != F2 $F2SHA" >&2; exit 67; }
[[ -d manifests/$RID ]] || { echo "FATAL: unknown fit $RID (no manifests)" >&2; exit 66; }
LOG=$SCRATCH/runs/$BATCH/submissions.jsonl; mkdir -p "$SCRATCH/runs/$BATCH"
case $ONLY in
  "") if [[ ${DRY:-} != 1 ]] && grep "\"fit\":\"$RID\"" "$LOG" 2>/dev/null | grep -qv '"stage":"datagen"'; then echo "REFUSING: $RID was already submitted ($LOG)" >&2; exit 65; fi;;
  datagen) if [[ ${DRY:-} != 1 ]] && grep -q "\"stage\":\"datagen\",\"fit\":\"$RID\"" "$LOG" 2>/dev/null; then echo "REFUSING: datagen of $RID was already submitted" >&2; exit 65; fi;;
  evalonly|r0score) : ;;
  *) echo "bad ONLY=$ONLY" >&2; exit 64;;
esac
hm=$(quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{v=$1; if (v ~ /G$/) {sub(/G/,"",v); v*=1024} else sub(/M/,"",v); printf "%d", v}') || true     # quota exits non-zero near the limit: under pipefail that would end the script
case $SCR in /home/*) HOMEWRITE=1;; *) HOMEWRITE=0;; esac   # scripts on scratch: nothing of ours is written to home (the jobs write to scratch only)
echo "NOTS home: ${hm:-?} MB (guard $HOME_LIMIT_MB; applies only when the scripts live in home: $HOMEWRITE)"
if [[ ${DRY:-} != 1 && $HOMEWRITE == 1 ]]; then [[ $hm =~ ^[0-9]+$ ]] || { echo "REFUSING: home quota unreadable" >&2; exit 65; }
  [[ $hm -le $HOME_LIMIT_MB || ${HOME_GUARD_OVERRIDE:-} == "$hm" ]] || { echo "REFUSING: home $hm MB > $HOME_LIMIT_MB" >&2; exit 65; }; fi
nq=$(squeue -u fb31 -h | wc -l); echo "my queue: $nq jobs"; [[ ${DRY:-} == 1 || $nq -le 12 ]] || { echo "REFUSING: $nq jobs already queued (our cap is 20)" >&2; exit 65; }
GPU=""; [[ -s gpu_nodes.txt ]] && GPU=$(paste -sd, gpu_nodes.txt)
RP=$(python3 -I fit_profile.py fits.json "$RID" rp); GROUP=$(python3 -I fit_profile.py fits.json "$RID" group)
ov() { python3 -I fit_profile.py fits.json "$RID" "$1"; }
secs() { local t=${1##*=}; IFS=: read -r h m s <<<"$t"; echo $((10#$h*3600+10#$m*60+10#$s)); }
est() { # partition, then the sbatch args of the job: prints the estimated start (ISO) or nothing
  local part=$1; shift; local rq=(); [[ $part == scavenge ]] && rq=(--requeue)
  sbatch --test-only -p "$part" "${rq[@]}" "$@" 2>&1 | sed -n 's/.*to start at \([0-9T:-]*\).*/\1/p' | head -1
}
pick() { # stage, then the sbatch args (without --partition): prints the chosen partition
  local st=$1; shift
  if [[ -n ${FORCE_PART:-} ]]; then echo "$FORCE_PART"; return; fi
  local cand=(commons long) tl; tl=$(ov "$st" | sed -n 's/.*--time=\([0-9:]*\).*/\1/p')
  [[ $GROUP == R1 && $(secs "$tl") -le 3600 ]] && cand+=(scavenge)     # rehearsal only, stage limit fits scavenge's 1:00; never a 1M (L) fit
  local best="" bt="" t p
  for p in "${cand[@]}"; do t=$(est "$p" "$@"); sleep 1; echo "   $st: $p -> ${t:-no estimate}" >&2; [[ -n $t ]] || continue; if [[ -z $bt || $t < $bt ]]; then bt=$t; best=$p; fi; done
  echo "${best:-commons}"
}
logj() { printf '{"stage":"%s","fit":"%s","job":"%s","submitted_utc":"%s","held":%s,"partition":"%s"}\n' "$1" "$RID" "$2" "$(date -u +%FT%TZ)" "${3:-false}" "$4" >> "$LOG"; }
# (logging helper wrapper: the stage name is the first argument of run)
run() { local st=$1 held=$2; shift 2
  local H=(); [[ $held == true ]] && H=(--hold)
  local base=("--job-name=p1m_s1_${st}_${RID}" $(ov "$st") "${H[@]}" "$@")
  local part; part=$(pick "$st" "${base[@]}"); local rq=(); [[ $part == scavenge ]] && rq=(--requeue)
  if [[ $st == islands && $GROUP == L ]]; then part=${ISLANDS_PART:-commons}; echo "   islands (1M): partition $part (commons preferred, 8 wide; the watcher moves the held array to long at release only if long's estimate is >= 2 h earlier)" >&2; fi
  if [[ ${DRY:-} == 1 ]]; then echo "-- $st -> partition $part ${rq[*]}: sbatch -p $part ${base[*]}" >&2; echo "DRY_$st"; return 0; fi
  local j; j=$(sbatch --parsable -p "$part" "${rq[@]}" "${base[@]}"); logj "$st" "$j" "$held" "$part"
  echo "$st $j ($part)" >&2; echo "$j"
}
EXCL=(); [[ -n $GPU ]] && EXCL=(--exclude="$GPU")
if [[ ${DRY:-} == 1 ]]; then   # sbatch --test-only cannot validate a dependency on a job that does not exist: every stage is picked / tested WITHOUT its dependency
  for st in datagen setup calibrate; do run $st false stage_$st.sbatch "$RID" >/dev/null; done
  run islands true --array=1-$RP%$THROTTLE stage_islands.sbatch "$RID" >/dev/null; run merge false "${EXCL[@]}" stage_merge.sbatch "$RID" >/dev/null; run eval false stage_eval.sbatch "$RID" >/dev/null
  echo "dry run: nothing was submitted"; exit 0
fi
if [[ $ONLY == datagen ]]; then jd=$(run datagen false stage_datagen.sbatch "$RID"); echo "submitted datagen of $RID only: $jd"; exit 0; fi
if [[ $ONLY == evalonly || $ONLY == r0score ]]; then
  TAG=${2:?tag}; shift 2; DEP=(); [[ -n ${AFTER:-} ]] && DEP=("--dependency=afterok:$AFTER")
  j=$(run "$ONLY" false "${DEP[@]}" stage_$ONLY.sbatch "$RID" "$TAG" "$@"); echo "submitted $ONLY $TAG of $RID: $j"; exit 0
fi
if grep -q "\"stage\":\"datagen\",\"fit\":\"$RID\"" "$LOG" 2>/dev/null; then
  [[ -s $SCRATCH/runs/$BATCH/$RID/DATA_OK ]] || { echo "REFUSING: datagen of $RID was submitted earlier but DATA_OK is missing (still running or failed)" >&2; exit 65; }
  echo "datagen of $RID done earlier (DATA_OK): skipped"; jd=earlier; js=$(run setup false stage_setup.sbatch "$RID")
else
  jd=$(run datagen false stage_datagen.sbatch "$RID"); js=$(run setup false "--dependency=afterok:$jd" stage_setup.sbatch "$RID")
fi
jc=$(run calibrate false "--dependency=afterok:$js" stage_calibrate.sbatch "$RID")
ji=$(run islands true "--array=1-$RP%$THROTTLE" "--dependency=afterok:$jc" stage_islands.sbatch "$RID")
jm=$(run merge false "--dependency=afterok:$ji" "${EXCL[@]}" stage_merge.sbatch "$RID")
je=$(run eval false "--dependency=afterok:$jm" stage_eval.sbatch "$RID")
echo "submitted $RID: datagen $jd setup $js calibrate $jc islands $ji (HELD) merge $jm eval $je"
