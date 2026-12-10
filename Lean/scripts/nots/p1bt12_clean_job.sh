#!/bin/bash
#SBATCH --job-name=smclean-p1bt12-clean
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=2G
#SBATCH --time=04:00:00
#SBATCH --nodelist=bc12u33n4
#SBATCH --output=/scratch/fb31/smc_lean/logs/p1bt12-clean-%j.slurm.out
# SMC Lean P1B-THM12: remove a staging tree that a cancelled job left in node-local /tmp.
# Submit (login node): nots_submit.sh p1bt12_clean_job.sh <old-jobid>. The node is pinned by the --nodelist header line
# above: EDIT it to the node the cancelled job ran on (sbatch has no SBATCH_NODELIST input variable).
# Only ever removes /tmp/smclean-p1bt12-<old-jobid>. Copy of record: Lean/scripts/nots/p1bt12_clean_job.sh.
OLD="${1:?usage: p1bt12_clean_job.sh <old-jobid>}"
[[ "$OLD" =~ ^[0-9]+$ ]] || { echo "bad job id"; exit 2; }
T=/tmp/smclean-p1bt12-$OLD
echo "host $(hostname) target $T start $(date -Is)"
trap 'echo "interrupted $(date -Is); left: $(du -sh "$T" 2>/dev/null | cut -f1)"; exit 143' TERM INT
if [[ -e "$T" ]]; then
  du -sh "$T" 2>/dev/null
  # Parallel unlink first (the slow-/tmp nodes delete ~1 GB/h with a single rm), then the directory skeleton.
  find "$T" \( -type f -o -type l \) -print0 2>/dev/null | xargs -0 -P 8 -n 400 rm -f 2>/dev/null
  rm -rf "$T"; echo "removed: $([[ -e $T ]] && echo NO || echo yes)"
else echo "nothing to remove"; fi
ls -d /tmp/smclean-* 2>/dev/null
echo "end $(date -Is)"
