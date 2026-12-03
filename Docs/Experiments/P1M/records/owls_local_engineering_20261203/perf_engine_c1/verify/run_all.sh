#!/bin/bash
# Runs every verification case with the EXPORT engine (baseline) and the C1 engine copy.
# Strictly <= 8 parallel R processes, nice -n 19, single-thread BLAS.
set -euo pipefail
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine_c1/verify
mkdir -p logs fits/export fits/c1
jobs=jobs.txt; : > "$jobs"
# Order longest jobs first so 8-way parallelism minimizes wall time
tail -n +2 cases.tsv | while IFS=$'\t' read -r g s r rest; do
  echo "export $s $r" >> "$jobs"
  echo "c1 $s $r" >> "$jobs"
done
run1() {
  l=$1; s=$2; r=$3
  f=fits/$l/$(printf "%s_rep%03d.rds" "$s" "$r")
  [ -f "$f" ] && exit 0
  E=/home/fb31/Bayesian-Variable-Selection/_local/engineering
  case $l in
    export) core=$E/perf_engine/smcbvs_core_export;;
    c1)     core=$E/perf_engine_c1/smcbvs_core_c1;;
  esac
  /usr/bin/time -f "%e s wall %U s user %S s sys %M KB" \
    nice -n 19 Rscript driver.R "$core" "$l" "$s" "$r" fits \
    > "logs/${l}_${s}_rep${r}.log" 2>&1
}
export -f run1
cat "$jobs" | xargs -P 8 -L 1 bash -c 'run1 "$0" "$1" "$2"'
echo ALL_DONE > logs/ALL_DONE
