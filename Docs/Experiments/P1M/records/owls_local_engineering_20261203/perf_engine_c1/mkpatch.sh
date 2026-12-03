#!/bin/bash
# regenerates c1.patch: diff -ruN export copy vs C1 copy (sources only, .cpp_cache excluded); apply with `patch -p1` inside a copy of smcbvs_core_export
E=/home/fb31/Bayesian-Variable-Selection/_local/engineering
T=$(mktemp -d); ln -s $E/perf_engine/smcbvs_core_export $T/a; ln -s $E/perf_engine_c1/smcbvs_core_c1 $T/b
(cd $T && diff -ruN -x .cpp_cache a/ b/ | sed 's/^\(---\|+++\) \([^\t]*\)\t.*/\1 \2/') > $E/perf_engine_c1/c1.patch
rm -rf $T; wc -l $E/perf_engine_c1/c1.patch
