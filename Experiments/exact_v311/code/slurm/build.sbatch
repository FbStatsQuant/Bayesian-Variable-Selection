#!/bin/bash
# build.sbatch -- compile the sampler and the C++ exact program once, and test the column numbers of both exact programs.
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --ntasks=1
#SBATCH --no-requeue
set -euo pipefail
NEEDS_BUILD=0
source "$BUNDLE/code/slurm/env.sh"
Rscript -e 'source(file.path(commandArgs(TRUE)[1], "v3.R")); cat("sampler compiled, key", V3_CPP_KEY, "\n")' "$BUNDLE/core"
Rscript -e 'a <- commandArgs(TRUE); source(file.path(a[1], "lowp_enum.R")); lowp_load(a[2]); cat("C++ exact program compiled, key", .lowp$key, "\n")' "$BUNDLE/enum" "$BUNDLE/core"
K="$ROOT/known_answer"
Rscript "$CODE/known_answer.R" --root "$K" --step make
Rscript "$CODE/exact_cpp.R" --root "$K" --bundle "$BUNDLE" --ids known_answer --threads 1
"$PYTHON" "$CODE/exact_ref.py" enum --root "$K" --bundle "$BUNDLE" --id known_answer
Rscript "$CODE/known_answer.R" --root "$K" --step check
echo "$MANIFEST" > "$ROOT/BUILD_OK"
echo "build end $(date -u +%FT%TZ)"
