#!/bin/bash
#SBATCH --job-name=smclean-p1bt3c2-clean
#SBATCH --partition=commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=03:00:00
#SBATCH --nodelist=bc12u33n4
#SBATCH --output=/scratch/fb31/smc_lean/logs/p1bt3c2-clean-%j.out
# P1B Thm 3 + Cor 2 pod: remove the /tmp tree left on bc12u33n4 by the cancelled cold job 3167780 (its script
# predated the TERM trap). Removes only that one tree. As cor3_clean_job.sh. 3 h limit: the first run (3168218,
# 45 min) timed out mid-rm on the slow /tmp of this node.
trap 'exit 143' TERM INT
echo "host $(hostname) $(date -Is)"; ls -d /tmp/smclean-p1bt3c2-3167780 2>&1; du -sh /tmp/smclean-p1bt3c2-3167780 2>/dev/null
rm -rf /tmp/smclean-p1bt3c2-3167780
echo "removed: $([ -e /tmp/smclean-p1bt3c2-3167780 ] && echo NO || echo yes)"; ls -d /tmp/smclean-* 2>/dev/null
