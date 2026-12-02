#!/bin/bash
#SBATCH --partition=commons
#SBATCH --constraint=cascadelake
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --output=/scratch/fb31/SMC-BVS/slurm_out/benchtest/%x_%j.out
# usage: sbatch -J benchtest_<M>_<S> -t <time> benchtest.sbatch <method> <setting>     (test only; OURS-ops)
set -eo pipefail
M=$1; S=$2
TB=/home/fb31/SMC-BVS/_local/engineering/S1S2/test_bench/S1S2
source /home/fb31/SMC-BVS/_local/engineering/envs/S1S2/env_bench.sh
echo "host $(hostname) $(scontrol show node $(hostname -s) | grep -o 'AvailableFeatures=[^ ]*') TMPDIR=${TMPDIR:-unset}"
echo "R_LIBS=$R_LIBS OCT=$S1S2_ASI_OCTAVE_HOME SAMPLER=$S1S2_ASI_SAMPLER_DIR ASI_TMP=$S1S2_ASI_TMP"
[[ $M == lasso_cv ]] && nice -n 19 Rscript /home/fb31/SMC-BVS/_local/engineering/S1S2/test_bench/rawmd5.R "$TB" S2_016 S2_076
nice -n 19 Rscript "$TB/harness/run_one.R" --method "$M" --setting "$S" --rep 1 --out /scratch/fb31/SMC-BVS/runs/S1S2_benchtest 2>&1
