#!/bin/bash
# ref.sbatch -- reference program, comparison and 80-digit scores. One line of the list = one data set.
# A failed check gives exit code 4 and stops the task: no sampler result may be read then (section 3.2).
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --ntasks=1
#SBATCH --no-requeue
set -euo pipefail
source "$BUNDLE/code/slurm/env.sh"
while IFS=$'\t' read -r _ id; do
  "$PYTHON" "$CODE/exact_ref.py" enum --root "$ROOT" --bundle "$BUNDLE" --id "$id" < /dev/null
done < <(rows)
echo "end $(date -u +%FT%TZ)"
