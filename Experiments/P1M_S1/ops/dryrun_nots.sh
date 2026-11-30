#!/usr/bin/env bash
# dryrun_nots.sh [TREE_DIR] -- `sbatch --test-only` of EVERY p1m_s1 stage through ONE ssh stream: the tree is shipped as a tar on stdin into a temp dir on NOTS SCRATCH (nothing in home),
# each stage is tested with its profile's resources (p1e6 all stages, p1e5 and p5000 the engine stages), merge with --exclude=<GPU nodes>, the island array held with %8. No job is created.
# The temp dir is removed at the end (full literal path). Dependencies are not tested (sbatch --test-only cannot see a job that does not exist yet): every stage is tested alone.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); . "$HERE/common.sh"
T=${1:-$(ls -d $OPSTMP/tree_* | tail -1)}
R=$NOTS_SCRATCH/tmp/p1m_s1_testonly_$(date -u +%Y%m%dT%H%M%SZ)
tar -C "$T" -c . | ssh $NOTS "set -u; mkdir -p $R && tar -x -C $R && cd $R
sinfo -N -h -p commons -o '%N %G' | awk '\$2 ~ /gpu/ {print \$1}' | sort -u > gpu_nodes.txt
GPU=\$(paste -sd, gpu_nodes.txt); echo \"gpu nodes: \$(wc -l < gpu_nodes.txt)\"
t() { local rid=\$1 st=\$2; shift 2; printf '%-30s %-10s ' \"\$rid\" \"\$st\"; sbatch --test-only --job-name=p1m_s1_\${st}_\$rid \$(python3 -I fit_profile.py fits.json \$rid \$st) \"\$@\" 2>&1 | head -2 | tr '\n' ' '; echo; sleep 1; }
for rid in L_p1e6_c901_snr3_r01; do
  t \$rid datagen stage_datagen.sbatch \$rid; t \$rid setup stage_setup.sbatch \$rid; t \$rid calibrate stage_calibrate.sbatch \$rid
  t \$rid islands --hold --array=1-16%8 stage_islands.sbatch \$rid; t \$rid merge --exclude=\$GPU stage_merge.sbatch \$rid; t \$rid eval stage_eval.sbatch \$rid
  t \$rid evalonly stage_evalonly.sbatch \$rid R0; t \$rid r0score stage_r0score.sbatch \$rid R0
done
for rid in R1b_p1e5_c907_snr2_r01; do t \$rid setup stage_setup.sbatch \$rid; t \$rid calibrate stage_calibrate.sbatch \$rid; t \$rid islands --hold --array=1-16%8 stage_islands.sbatch \$rid; t \$rid merge --exclude=\$GPU stage_merge.sbatch \$rid; done
for rid in R1a_p5000_S1_07_r01; do t \$rid datagen stage_datagen.sbatch \$rid; t \$rid setup stage_setup.sbatch \$rid; t \$rid islands --hold --array=1-16%8 stage_islands.sbatch \$rid; t \$rid r0score stage_r0score.sbatch \$rid R0; done
cd /; rm -rf $R; echo \"temp dir removed: $R\""
