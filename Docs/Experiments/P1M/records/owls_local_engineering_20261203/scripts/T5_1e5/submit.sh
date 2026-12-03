#!/usr/bin/env bash
# submit.sh -- P1M batch T5_1e5: 1 fits, 21 tasks, worst case 382.0 billed core-h. GENERATED (dry run).
# Run ON NOTS by the Engineering manager after HQ's go; helpers never run it. Admission check (LEDGER.md) first.
# Job graph: setup[1-1] -> calibrate[1-1] (aftercorr) -> per fit i: islands[1-Rp] (afterok calibrate_i) -> merge -> eval.
# sbatch calls: 2 arrays + 3 per fit = 5. No polling here (POLICIES §12: at most one squeue/sacct per 5 minutes).
set -euo pipefail
DEPT=$(realpath -m "${P1M_DEPT:-/home/fb31/SMC_Engineering_Department}")
# department guard (PR12 MINOR-8): resolved path inside $HOME/SMC_Engineering_Department, or inside P1M_TEST_ROOT (tests)
in_dir() { local r; r=$(realpath -m "$2"); [[ $1 == "$r" || $1 == "$r"/* ]]; }
if ! in_dir "$DEPT" "$HOME/SMC_Engineering_Department"; then
  [[ -n ${P1M_TEST_ROOT:-} ]] && in_dir "$DEPT" "$P1M_TEST_ROOT" || { echo "refusing: $DEPT is outside the department folder" >&2; exit 64; }
fi
SB=${SBATCH:-sbatch}   # PR12 MINOR-9: tests point SBATCH at a stub by absolute path
SCR=$DEPT/scripts/T5_1e5
[[ ${CONFIRM:-} == yes ]] || { echo "refusing: set CONFIRM=yes (the manager's submission, after HQ's go)" >&2; exit 64; }
cd "$SCR"
sha256sum --quiet -c SHA256SUMS || { echo "FATAL: scripts differ from SHA256SUMS" >&2; exit 66; }
[[ -x $SCR/bin/smcbvs4 ]] || { echo "FATAL: binary $SCR/bin/smcbvs4 missing" >&2; exit 66; }
[[ -x $SCR/bin/smcbvs4_isa_check ]] || { echo "FATAL: binary $SCR/bin/smcbvs4_isa_check missing (build.sh, D-32 isa_check)" >&2; exit 66; }
[[ -d $DEPT/scratch/slurm_out && -d $DEPT/scratch/tmp ]] || { echo "FATAL: scratch/slurm_out or scratch/tmp missing" >&2; exit 66; }
mkdir -p "$DEPT/scratch/runs/T5_1e5"
LOG=$DEPT/scratch/runs/T5_1e5/submissions.jsonl
log() { printf '{"stage":"%s","fit":"%s","job":"%s","submitted_utc":"%s"}\n' "$1" "$2" "$3" "$(date -u +%FT%TZ)" | tee -a "$LOG"; }
RUNS=(5-AR-n200-r01-V-s1)
js=$("$SB" --parsable --array=1-1 stage_setup.sbatch); log setup all "$js"
jc=$("$SB" --parsable --array=1-1 --dependency=aftercorr:$js stage_calibrate.sbatch); log calibrate all "$jc"
for i in $(seq 1 1); do
  rp=$(sed -n "${i}p" fit_rp.txt)
  ji=$("$SB" --parsable --array=1-$rp --dependency=afterok:${jc}_$i stage_islands.sbatch $i); log islands "${RUNS[$((i-1))]}" "$ji"
  jx=$("$SB" --parsable --dependency=afterok:$ji stage_isa_check.sbatch $i); log isa_check "${RUNS[$((i-1))]}" "$jx"
  jm=$("$SB" --parsable --dependency=afterok:$ji stage_merge.sbatch $i); log merge "${RUNS[$((i-1))]}" "$jm"
  je=$("$SB" --parsable --dependency=afterok:$jm stage_eval.sbatch $i); log eval "${RUNS[$((i-1))]}" "$je"
done
echo "submitted; ledger row: see ledger_row.md (fill job ids from $LOG)"
