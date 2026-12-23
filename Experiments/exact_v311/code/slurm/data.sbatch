#!/bin/bash
# data.sbatch -- data sets (with the D3 search) and the C++ exact answers. One line of the list = one cell.
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --ntasks=1
#SBATCH --no-requeue
set -euo pipefail
source "$BUNDLE/code/slurm/env.sh"
T="${SLURM_CPUS_PER_TASK:-1}"
export OMP_NUM_THREADS="$T"
while IFS=$'\t' read -r _ g p k_from k_to; do
  Rscript "$CODE/make_data.R" --root "$ROOT" --bundle "$BUNDLE" --g "$g" --p "$p" --k_from "$k_from" --k_to "$k_to" --threads "$T" < /dev/null
  ids=""
  for k in $(seq "$k_from" "$k_to"); do
    id=$(printf 'g%d_p%d_k%02d' "$g" "$p" "$k"); [ "$EXACT_V311_MODE" = test ] && id="test_$id"
    if [ -d "$ROOT/data/$id" ]; then ids="$ids,$id"; fi       # a short D3 cell has fewer
  done
  if [ -n "$ids" ]; then Rscript "$CODE/exact_cpp.R" --root "$ROOT" --bundle "$BUNDLE" --ids "${ids#,}" --threads "$T" < /dev/null; fi
done < <(rows)
echo "end $(date -u +%FT%TZ)"
