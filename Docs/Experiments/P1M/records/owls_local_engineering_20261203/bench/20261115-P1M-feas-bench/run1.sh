#!/bin/bash
# Run set 1 (Owls, nice 19, <= 8 threads). Output: run1.log
cd /home/fb31/p1m_feas_bench
B="nice -n 19 ./feas_bench"
{ date; uptime; echo "flags: g++ 11.5 -O3 -march=native -ffp-contract=off -fno-math-errno -fopenmp"; 
for T in 1 2 4 8; do echo "\$ OMP_PROC_BIND=spread feas_bench bw 4 $T"; OMP_PROC_BIND=spread $B bw 4 $T; done
echo "\$ feas_bench perm 1000000 5"; $B perm 1000000 5
for p in 100000 1000000; do for T in 1 8; do echo "\$ feas_bench direct $p $T 1000000 1"; $B direct $p $T 1000000 1; done; done
for p in 100000 1000000; do for v in 0 1 2; do for T in 1 8; do
  echo "\$ CHECK=$([ $T = 1 ] && echo 1 || echo 0) feas_bench batch $p $T 64 1 0 $v 128"
  if [ $T = 1 ]; then CHECK=1 $B batch $p $T 64 1 0 $v 128 $([ $p = 1000000 ] && echo 0.25); else $B batch $p $T 64 1 0 $v 128; fi
done; done; done
date; uptime; } > run1.log 2>&1
