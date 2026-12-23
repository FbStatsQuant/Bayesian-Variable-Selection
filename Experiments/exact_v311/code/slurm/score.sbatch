#!/bin/bash
# score.sbatch -- one task: the models of all finished fits, scored by the reference program. Run it after each fit wave.
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --ntasks=1
#SBATCH --no-requeue
set -euo pipefail
source "$BUNDLE/code/slurm/env.sh"
"$PYTHON" "$CODE/exact_ref.py" fits --root "$ROOT" --bundle "$BUNDLE"
echo "end $(date -u +%FT%TZ)"
