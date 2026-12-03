#!/bin/bash
# runs every case with the ORIGINAL and the PATCHED engine (plus an 'original2' control repeat for 3 cheap cases); <= 14 parallel R processes, nice 19, 1 BLAS thread
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine/verify
E=/home/fb31/Bayesian-Variable-Selection/_local/engineering
jobs=jobs.txt; : > $jobs
tail -n +2 cases.tsv | while IFS=$'\t' read g s r rest; do
  echo "original $s $r" >> $jobs; echo "patched $s $r" >> $jobs
done
for c in "S2_081 93" "S2_001 90" "S2_091 74"; do echo "original2 $c" >> $jobs; done
run1() { l=$1; s=$2; r=$3; f=fits/$l/$(printf "%s_rep%03d.rds" $s $r); [ -f $f ] && exit 0; E=/home/fb31/Bayesian-Variable-Selection/_local/engineering
  case $l in original|original2) core=$E/ext/smcbvs_core@7100bb3b;; patched) core=$E/perf_engine/smcbvs_core_export;; esac
  /usr/bin/time -f "%e s wall %U s user %S s sys %M KB" nice -n 19 Rscript driver.R $core $l $s $r fits > logs/${l}_${s}_rep${r}.log 2>&1; }
export -f run1
cat $jobs | xargs -P 14 -L 1 bash -c 'run1 $0 $1 $2'
echo ALL_DONE > logs/ALL_DONE
