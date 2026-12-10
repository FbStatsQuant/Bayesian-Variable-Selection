#!/bin/bash
# t5_neutral_split_compare.sbatch -- comparator for the split fallback (t5neutralS). Reads the four saved fits
# (~70 MB rds each) of case main_n200_p1e4_r42 and writes neutrality_report.md. Not login-node work (CRC rules).
# Submit with: sbatch --dependency=afterok:<t5neutralS job id> t5_neutral_split_compare.sbatch
#SBATCH --job-name=t5neutralC
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --ntasks=1
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=/scratch/fb31/t5_exp/logs/t5neutralC_%j.out
set -euo pipefail
ROOT=/scratch/fb31/t5_exp
module purge
module load GCC/14.3.0 R/4.5.2
cd "$ROOT"
Rscript code_hedge/t5_neutral_compare.R neutral/main_n200_p1e4_r42_split main_n200_p1e4_r42
