#!/bin/bash
# t5_grid.sbatch -- Theorem 5 evidence grid, one fit per array task (array index = grid task id 1..550, t5_tasks()).
# Submit one array per batch with explicit resources (see README "Batches"), e.g.
#   sbatch --array=1-150%150 --partition=commons --time=04:00:00 --mem=3G \
#          --export=ALL,T5_ALLOC_HOURS=3.5,T5_ALLOC_MEM_GB=8 t5_grid.sbatch
# The v3_fit allocation (operational guard, not a statistical setting) is T5_ALLOC_HOURS below the Slurm limit, so a
# fit that cannot finish stops itself with status resource_limit (recorded, never dropped) before Slurm kills it.
#SBATCH --job-name=t5exp
#SBATCH --account=commons
#SBATCH --cpus-per-task=1
#SBATCH --ntasks=1
#SBATCH --output=/scratch/fb31/t5_exp/logs/%x_%A_%a.out
set -euo pipefail
ROOT=/scratch/fb31/t5_exp
module purge   # the login profile loads foss/2023b, which conflicts with GCC/14.3.0
module load GCC/14.3.0 R/4.5.2   # R 4.5.2 ships Rcpp 1.1.0 and digest 0.6.37 as extensions
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
cd "$ROOT"
echo "task ${SLURM_ARRAY_TASK_ID} job ${SLURM_ARRAY_JOB_ID}_${SLURM_ARRAY_TASK_ID} host $(hostname) start $(date -u +%FT%TZ)"
Rscript "$ROOT/code/t5_fit_one.R" --task "${SLURM_ARRAY_TASK_ID}" --out "$ROOT/runs" --core "$ROOT/core" \
  --hours "${T5_ALLOC_HOURS:?}" --mem_gb "${T5_ALLOC_MEM_GB:?}" --visit on
echo "end $(date -u +%FT%TZ)"
