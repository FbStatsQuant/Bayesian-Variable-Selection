#!/bin/bash
#SBATCH --job-name=smclean-thm4-clean
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:15:00
#SBATCH --output=/scratch/fb31/smc_lean/logs/thm4-clean-%j.out
# Removes ONE leftover Thm 4 staging tree. Before installing on NOTS, add `#SBATCH --nodelist=<node>` for the node of
# the dead job (nots_submit.sh passes no sbatch options). Usage: nots_submit.sh thm4_clean_job.sh <dead-job-id>
D="${1:?usage: $0 <jobid-of-dead-job>}"
[[ "$D" =~ ^[0-9]+$ ]] || { echo "bad id"; exit 2; }
for T in /tmp/smclean-thm4-diag-$D /tmp/smclean-thm4-$D; do
  if [[ -e "$T" ]]; then du -sh "$T" 2>/dev/null; rm -rf "$T"; echo "$T removed: $([[ -e $T ]] && echo NO || echo yes)"; else echo "$T absent"; fi
done
hostname; ls -d /tmp/smclean-* 2>/dev/null
