#!/bin/bash
# t5_neutral_split.sbatch -- fallback for the p = 1e4 output-neutrality hedge: case main_n200_p1e4_r42 (grid task 192
# seeds) split into one fit per array task (1=ref, 2=ref2, 3=off, 4=on), each with the grid footprint
# (cpus-per-task=1 -> AllocCPUS 2), 16G (manager 12-09: OOM margin). Comparator afterwards on the login node:
#   Rscript code_hedge/t5_neutral_compare.R neutral/main_n200_p1e4_r42_split main_n200_p1e4_r42
# Submit: sbatch --array=1-4 t5_neutral_split.sbatch   (from code_hedge/slurm)
#SBATCH --job-name=t5neutralS
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --ntasks=1
#SBATCH --mem=16G
#SBATCH --time=1-00:00:00
#SBATCH --output=/scratch/fb31/t5_exp/logs/t5neutralS_%A_%a.out
set -euo pipefail
ROOT=/scratch/fb31/t5_exp
module purge
module load GCC/14.3.0 R/4.5.2
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
MODES=(ref ref2 off on); m=${MODES[$((SLURM_ARRAY_TASK_ID - 1))]}
core=$ROOT/core; [[ $m == ref* ]] && core=$ROOT/ref_core
OUT=$ROOT/neutral/main_n200_p1e4_r42_split; mkdir -p "$OUT"
echo "split task $SLURM_ARRAY_TASK_ID mode $m core $core host $(hostname) start $(date -u +%FT%TZ)"
Rscript "$ROOT/code_hedge/t5_neutral_worker.R" "$core" "$m" main_n200_p1e4_r42 "$OUT" > "$OUT/main_n200_p1e4_r42__${m}.log" 2>&1
echo "end $(date -u +%FT%TZ)"
