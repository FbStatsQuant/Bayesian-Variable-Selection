#!/bin/bash
# Run set 2: sensitivity (diverse supports, larger k, tile size). Output: run2.log
cd /home/fb31/p1m_feas_bench
B="nice -n 19 ./feas_bench"
run() { echo "\$ feas_bench $*"; $B "$@" | grep -v "^data"; }
{ date; uptime;
run batch 1000000 8 256 0 1 2 128      # 256 fully distinct random supports of size 5: |A| = 1280
run batch 1000000 8 256 0 1 0 128
run batch 1000000 8 256 0 1 2 64
run batch 1000000 8 256 1 0 2 128      # 256 supports = S0 + 1 null: |A| = 261
run batch 1000000 8 64 3 0 0 128       # k = 8
run batch 1000000 8 64 3 0 1 128
run batch 1000000 8 64 3 0 2 128
run batch 1000000 8 64 0 0 0 128       # k = 5 (S0 alone, 64 copies)
run batch 1000000 8 64 0 0 2 128
run direct 1000000 8 1000000 3         # direct, k = 8
run direct 1000000 8 1000000 0         # direct, k = 5
run batch 100000 8 256 0 1 2 128
date; uptime; } > run2.log 2>&1
