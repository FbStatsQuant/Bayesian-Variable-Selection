#!/bin/bash
# regenerates particle_export.patch: diff -ruN original copy (sources only, .cpp_cache excluded); apply with `patch -p1` inside a copy of the original
E=/home/fb31/Bayesian-Variable-Selection/_local/engineering
T=$(mktemp -d); ln -s $E/ext/smcbvs_core@7100bb3b $T/a; ln -s $E/perf_engine/smcbvs_core_export $T/b
(cd $T && diff -ruN -x .cpp_cache a/ b/ | sed 's/^\(---\|+++\) \([^\t]*\)\t.*/\1 \2/') > $E/perf_engine/particle_export.patch
rm -rf $T; wc -l $E/perf_engine/particle_export.patch
