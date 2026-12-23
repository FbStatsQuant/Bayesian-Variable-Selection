#!/bin/bash
# run_tests.sh -- all tests, on made-up data with seeds outside the study; at most 3 threads; 3 to 5 minutes.
#   run_tests.sh WORKDIR [PYTHON]       WORKDIR: a scratch folder outside git. PYTHON needs numpy, scipy and mpmath.
set -uo pipefail
T=$(cd "$(dirname "$0")" && pwd); mkdir -p "$1"; W=$(cd "$1" && pwd); PY=${2:-python3}
export TMPDIR="$W/tmp" OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1 LOWP_ENUM_CACHE="$W/e2e/cache/enum"
rm -rf "$W/bundle" "$W/logs"; mkdir -p "$TMPDIR" "$W/logs"
nice -n 19 "$T/../deploy.sh" WORKTREE "$W/bundle"
B="$W/bundle"; bad=0; pids=(); names=()
start() { local n=$1; shift; nice -n 19 "$@" > "$W/logs/$n.log" 2>&1 & pids+=($!); names+=("$n"); }
collect() { for i in "${!pids[@]}"; do if wait "${pids[$i]}"; then echo "PASS  ${names[$i]}"; else echo "FAIL  ${names[$i]} (see $W/logs/${names[$i]}.log)"; bad=1; fi; done; pids=(); names=(); }
start end_to_end bash "$T/test_end_to_end.sh" "$B" "$W/e2e" "$PY"            # uses up to 2 threads
start small bash -c "code=0; for x in verdict tables generator search cost; do echo \"== \$x\"; Rscript '$T/test_'\$x.R || code=1; done; echo '== rules'; '$PY' '$T/test_rules.py' || code=1; echo '== submit'; bash '$T/test_submit.sh' '$W/submit' || code=1; exit \$code"
collect
start exact env EXACT_V311_MODE=test Rscript "$T/test_exact.R" "$B" "$W/exact" "$PY"     # after the build of the first test
start states bash "$T/test_states.sh" "$B" "$W/e2e" "$W/states"
collect
grep -hE "^(FAILED|Error)" "$W"/logs/*.log
echo "checks passed: $(cat "$W"/logs/*.log | grep -c '^ok ')"
[ "$bad" = 0 ] && echo "ALL TESTS PASS" || echo "SOME TESTS FAIL"
exit "$bad"
