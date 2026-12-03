#!/usr/bin/env bash
# THM5-DIAG E1 on the 20 S1/S2 datasets (Owls, nice 19, 2 processes x 4 threads). Log: E1/run_v3_all.log
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag
jobs=""
for s in S1_02 S1_03 S1_04 S1_06 S1_07 S2_030 S2_070 S2_089 S2_090 S2_120; do for r in 1 2; do jobs="$jobs $s:$r"; done; done
echo $jobs | tr ' ' '\n' | xargs -P 2 -I{} bash -c 's=${1%%:*}; r=${1#*:}; /usr/bin/time -v nice -n 19 Rscript drv/thm5_e1_v3.R $s $r E1/${s}_rep$r 4 > E1/${s}_rep$r.log 2>&1; echo "$1 exit $? $(tail -1 E1/${s}_rep$r.log | head -c 200)"' _ {}
