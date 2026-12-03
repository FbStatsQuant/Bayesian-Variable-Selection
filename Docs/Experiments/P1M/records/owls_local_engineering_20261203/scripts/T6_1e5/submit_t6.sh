#!/usr/bin/env bash
# submit_t6.sh -- P1M batch T6_1e5: T6 by real kills (WP7 O4), 1 fit(s), worst case 40.0 billed core-h. GENERATED (dry run).
# Run ON NOTS by the Engineering manager after HQ's go; helpers never run it. Admission check (LEDGER.md) first.
set -euo pipefail
DEPT=$(realpath -m "${P1M_DEPT:-/home/fb31/SMC_Engineering_Department}")
# department guard (PR12 MINOR-8): resolved path inside $HOME/SMC_Engineering_Department, or inside P1M_TEST_ROOT (tests)
in_dir() { local r; r=$(realpath -m "$2"); [[ $1 == "$r" || $1 == "$r"/* ]]; }
if ! in_dir "$DEPT" "$HOME/SMC_Engineering_Department"; then
  [[ -n ${P1M_TEST_ROOT:-} ]] && in_dir "$DEPT" "$P1M_TEST_ROOT" || { echo "refusing: $DEPT is outside the department folder" >&2; exit 64; }
fi
SB=${SBATCH:-sbatch}   # PR12 MINOR-9: tests point SBATCH at a stub by absolute path
SCR=$DEPT/scripts/T6_1e5
[[ ${CONFIRM:-} == yes ]] || { echo "refusing: set CONFIRM=yes (the manager's submission, after HQ's go)" >&2; exit 64; }
cd "$SCR"
sha256sum --quiet -c SHA256SUMS || { echo "FATAL: scripts differ from SHA256SUMS" >&2; exit 66; }
[[ -x $SCR/bin/smcbvs4 ]] || { echo "FATAL: binary $SCR/bin/smcbvs4 missing" >&2; exit 66; }
[[ -d $DEPT/scratch/slurm_out && -d $DEPT/scratch/tmp ]] || { echo "FATAL: scratch/slurm_out or scratch/tmp missing" >&2; exit 66; }
mkdir -p "$DEPT/scratch/runs/T6_1e5"
LOG=$DEPT/scratch/runs/T6_1e5/submissions.jsonl
log() { printf '{"stage":"%s","fit":"%s","job":"%s","submitted_utc":"%s"}\n' "$1" "$2" "$3" "$(date -u +%FT%TZ)" | tee -a "$LOG"; }
RUNS=(5-AR-n200-r01-V-s1)
jt=$("$SB" --parsable --array=1-1 stage_t6.sbatch); log t6 all "$jt"
echo "submitted T6; worst case 40.0 core-h (ledger: fill job ids from $LOG)"
