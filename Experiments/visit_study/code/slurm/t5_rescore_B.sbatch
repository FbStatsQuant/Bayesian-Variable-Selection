#!/bin/bash
# t5_rescore_B.sbatch -- deterministic post-fit target scores for every DONE batch-B attempt (same shape as batch A's
# job 3115123): regenerates data (md5-checked), reads fit.rds, writes rescore.tsv next to row.tsv. No sampler rerun.
# Memory: 12G for any future rerun (HQ 2026-12-09): job 3171720 hit MaxRSS 8.0 GiB on an 8G request.
#SBATCH --job-name=t5resB
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --ntasks=1
#SBATCH --mem=12G
#SBATCH --time=04:00:00
#SBATCH --output=/scratch/fb31/t5_exp/logs/t5resB_%j.out
set -euo pipefail
cd /scratch/fb31/t5_exp
module purge
module load GCC/14.3.0 R/4.5.2
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
Rscript code_post/t5_rescore.R core runs main_n0200_p10000_snr2 main_n0500_p10000_snr2 main_n1000_p10000_snr2 snr1_n0500_p10000_snr1
