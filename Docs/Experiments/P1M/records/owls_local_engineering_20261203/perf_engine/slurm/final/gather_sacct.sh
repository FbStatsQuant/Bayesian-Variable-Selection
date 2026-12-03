#!/usr/bin/env bash
# gathers JobID|JobName|State|CPUTimeRAW per task for every SMC-PERF job id (by job id, NOT by -S window: a -S window pull misses tasks that
# completed before the 2026-11-27 board stop: 32 of x1c and 2 of x1d). Writes the pull time to final/sacct.pulltime.
ids=2961448,2961449,2961651,2961758,2961759,2965280,2961621,2965317,2965326,2965327,2965328,2965329,2965330,2965346,2965347,2966111,2967111
D=$(dirname "$0"); date -u +%FT%TZ > "$D/sacct.pulltime"
ssh nots "sacct -X -n -P -j $ids --format=JobID,JobName,State,CPUTimeRAW" > "$D/sacct.tsv"
