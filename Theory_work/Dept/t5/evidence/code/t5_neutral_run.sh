#!/usr/bin/env bash
# t5_neutral_run.sh REF_CORE NEW_CORE OUT_DIR CASE [CASE ...]
# For each case, runs four separate R processes concurrently (ref, ref2 on REF_CORE; off, on on NEW_CORE), then the
# comparator. Single-threaded BLAS. Compile caches are built once per core before the cases start.
set -euo pipefail
REF=$1; NEW=$2; OUT=$3; shift 3
HERE=$(cd "$(dirname "$0")" && pwd)
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
mkdir -p "$OUT"
for core in "$REF" "$NEW"; do Rscript -e "suppressMessages(source(file.path('$core','v3.R'))); cat(V3_CPP_KEY, '\n')" >> "$OUT/compile.log" 2>&1; done
for c in "$@"; do
  for m in ref ref2 off on; do
    core=$NEW; [[ $m == ref* ]] && core=$REF
    Rscript "$HERE/t5_neutral_worker.R" "$core" "$m" "$c" "$OUT" > "$OUT/${c}__${m}.log" 2>&1 &
  done
  wait
  cat "$OUT/${c}__"*.log
done
Rscript "$HERE/t5_neutral_compare.R" "$OUT" "$@"
