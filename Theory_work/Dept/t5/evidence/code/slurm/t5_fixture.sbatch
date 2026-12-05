#!/bin/bash
# t5_fixture.sbatch -- reference-trace fixture test (t5_fixture_test.R) on NOTS.  sbatch t5_fixture.sbatch
#SBATCH --job-name=t5fixture
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --cpus-per-task=1
#SBATCH --ntasks=1
#SBATCH --mem=6G
#SBATCH --time=01:00:00
#SBATCH --output=/scratch/fb31/t5_exp/logs/%x_%j.out
set -euo pipefail
ROOT=/scratch/fb31/t5_exp
module purge
module load GCC/14.3.0 R/4.5.2
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
Rscript "$ROOT/code/t5_fixture_test.R" "$ROOT/core" "$ROOT/neutral/fixture"
