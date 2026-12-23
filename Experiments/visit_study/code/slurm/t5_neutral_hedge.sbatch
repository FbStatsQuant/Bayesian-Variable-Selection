#!/bin/bash
# t5_neutral_hedge.sbatch -- p = 1e4 output-neutrality hedge (case main_n200_p1e4_r42 = grid task 192 seeds).
# Runs from code_hedge/ (a copy of code/ plus the one-line case) so code/ used by running jobs stays untouched.
#SBATCH --job-name=t5neutralH
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --cpus-per-task=4
#SBATCH --ntasks=1
#SBATCH --mem=24G
#SBATCH --time=1-00:00:00
#SBATCH --output=/scratch/fb31/t5_exp/logs/t5neutralH_%j.out
set -euo pipefail
ROOT=/scratch/fb31/t5_exp
module purge
module load GCC/14.3.0 R/4.5.2
bash "$ROOT/code_hedge/t5_neutral_run.sh" "$ROOT/ref_core" "$ROOT/core" "$ROOT/neutral/main_n200_p1e4_r42" main_n200_p1e4_r42
