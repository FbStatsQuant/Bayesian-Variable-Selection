#!/bin/bash
# run_tests.sh SCRATCH_DIR /path/to/smcbvs4 -- all local tiny checks (n <= 100, p <= 2000, nice -n 19, <= 4 threads); exit 1 on any failure.
set -u
S=${1:?scratch dir}; ENG=${2:?engine binary}; HERE=$(cd "$(dirname "$0")" && pwd)
export OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=2 S1_ENGINE=$ENG; N="nice -n 19"; rc=0
mkdir -p "$S"
$N Rscript "$HERE/test_gen_equiv.R" "$S/t_gen" || rc=1
$N python3 -I "$HERE/test_writer.py" "$S/t_writer" "$S/t_gen/args" || rc=1
$N Rscript "$HERE/test_score_identity.R" "$S/t_score" || rc=1
$N python3 -I "$HERE/test_result.py" "$S/t_result" || rc=1
OMP_NUM_THREADS=4 bash "$HERE/run_tiny_pipeline.sh" "$S" "$ENG" || rc=1
echo "run_tests: $([ $rc = 0 ] && echo ALL PASS || echo FAILURES)"; exit $rc
