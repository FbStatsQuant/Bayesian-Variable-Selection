#!/usr/bin/env bash
# submit_pilot.sh -- P1M batch P7_pilot_1e6: setup -> calibration pilot island only (WP7 O5; H-11 gate (2)), 1 fit(s), worst case 144.0 billed core-h. GENERATED (dry run). Never submits calibrate, islands, merge or eval.
# Run ON NOTS by the Engineering manager after HQ's go; helpers never run it. Admission check (LEDGER.md) first.
set -euo pipefail
DEPT=$(realpath -m "${P1M_DEPT:-/home/fb31/SMC_Engineering_Department}")
# department guard (PR12 MINOR-8): resolved path inside $HOME/SMC_Engineering_Department, or inside P1M_TEST_ROOT (tests)
in_dir() { local r; r=$(realpath -m "$2"); [[ $1 == "$r" || $1 == "$r"/* ]]; }
if ! in_dir "$DEPT" "$HOME/SMC_Engineering_Department"; then
  [[ -n ${P1M_TEST_ROOT:-} ]] && in_dir "$DEPT" "$P1M_TEST_ROOT" || { echo "refusing: $DEPT is outside the department folder" >&2; exit 64; }
fi
SB=${SBATCH:-sbatch}   # PR12 MINOR-9: tests point SBATCH at a stub by absolute path
SCR=$DEPT/scripts/P7_pilot_1e6
[[ ${CONFIRM:-} == yes ]] || { echo "refusing: set CONFIRM=yes (the manager's submission, after HQ's go)" >&2; exit 64; }
cd "$SCR"
sha256sum --quiet -c SHA256SUMS || { echo "FATAL: scripts differ from SHA256SUMS" >&2; exit 66; }
[[ -x $SCR/bin/smcbvs4 ]] || { echo "FATAL: binary $SCR/bin/smcbvs4 missing" >&2; exit 66; }
[[ -d $DEPT/scratch/slurm_out && -d $DEPT/scratch/tmp ]] || { echo "FATAL: scratch/slurm_out or scratch/tmp missing" >&2; exit 66; }
mkdir -p "$DEPT/scratch/runs/P7_pilot_1e6"
LOG=$DEPT/scratch/runs/P7_pilot_1e6/submissions.jsonl
log() { printf '{"stage":"%s","fit":"%s","job":"%s","submitted_utc":"%s"}\n' "$1" "$2" "$3" "$(date -u +%FT%TZ)" | tee -a "$LOG"; }
RUNS=(6-AR-n200-r01-V-s1)
[[ -x $SCR/bin/v4_pilot_island ]] || { echo "FATAL: binary $SCR/bin/v4_pilot_island missing (build.sh)" >&2; exit 66; }
js=$("$SB" --parsable --array=1-1 stage_setup.sbatch); log setup all "$js"
jp=$("$SB" --parsable --array=1-1 --dependency=aftercorr:$js stage_pilot.sbatch); log pilot all "$jp"
echo "submitted setup + pilot; worst case 144.0 core-h (ledger: fill job ids from $LOG)"
