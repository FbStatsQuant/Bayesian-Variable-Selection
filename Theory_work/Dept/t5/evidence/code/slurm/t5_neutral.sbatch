#!/bin/bash
# t5_neutral.sbatch -- output-neutrality test on NOTS (the production platform). One array task per case; each runs
# ref, ref2 (unmodified core in $ROOT/ref_core) and off, on (instrumented core in $ROOT/core) concurrently on 4 CPUs.
#   sbatch --array=0-1 --time=04:00:00 --mem=8G t5_neutral.sbatch      (cases listed in CASES below)
#SBATCH --job-name=t5neutral
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --cpus-per-task=4
#SBATCH --ntasks=1
#SBATCH --output=/scratch/fb31/t5_exp/logs/%x_%A_%a.out
set -euo pipefail
ROOT=/scratch/fb31/t5_exp
CASES=(main_n200_p1e3 equi_n200 snr1_n500_p1e3 main_n200_p1e4)
module purge
module load GCC/14.3.0 R/4.5.2
c=${CASES[$SLURM_ARRAY_TASK_ID]}
bash "$ROOT/code/t5_neutral_run.sh" "$ROOT/ref_core" "$ROOT/core" "$ROOT/neutral/$c" "$c"
