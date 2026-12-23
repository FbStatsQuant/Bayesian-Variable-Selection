#!/bin/bash
# What happens to a fit that is damaged, killed, tried twice, or run with a wrong hash.   test_states.sh BUNDLE E2E_ROOT WORKDIR
# E2E_ROOT is the folder left by test_end_to_end.sh (one finished fit of test_g3_p18_k01, seed s = 1, is copied from it).
set -uo pipefail
B=$1; E=$2; W=$3; rm -rf "$W"; mkdir -p "$W/fits/main/test_g3_p18_k01"; cp -r "$E/data" "$W/data"
export EXACT_V311_MODE=test; failed=0; D="$W/fits/main/test_g3_p18_k01/s1"; X="$W/fits/main/test_g3_p18_k01"
one() { local b=$1 s=$2; shift 2; Rscript "$B/code/fit_one.R" --root "$W" --bundle "$b" --arm main --id test_g3_p18_k01 --s "$s" --seed $((600000810 + s)) "$@" 2>&1; }
t() { local name=$1 want=$2 text=$3 out code; shift 3; out=$("$@" 2>&1); code=$?
  if [ "$code" = "$want" ] && grep -qF -- "$text" <<< "$out"; then echo "ok      $name"; else echo "FAILED  $name (exit $code): $out"; failed=$((failed + 1)); fi; }
cp -r "$E/fits/main/test_g3_p18_k01/s1" "$D"
t "a finished fit is skipped" 0 "already done" one "$B" 1
echo x >> "$D/attempt_1/extract.json"
t "a damaged file is a technical failure: the fit runs again" 0 "status completed" one "$B" 1
t "both attempts are kept" 0 "attempt_1 attempt_2" bash -c "echo \$(ls $D)"
t "same seed, same answer" 0 "TRUE" Rscript -e 'a <- commandArgs(TRUE); x <- readRDS(a[1]); y <- readRDS(a[2]); cat(identical(x$pip_primary, y$pip_primary) && identical(x$log_Z, y$log_Z))' "$D/attempt_1/fit.rds" "$D/attempt_2/fit.rds"
mkdir -p "$X/s2/attempt_1" "$X/s2/attempt_2"
t "two failed attempts: no third one, exit code 5" 5 "no rerun left" one "$B" 2
mkdir -p "$X/s3/attempt_1"
t "killed for memory is written down as an outcome" 0 "" one "$B" 3 --killed 1 --message "killed" --peak_mb NA --elapsed 5
t "  and counts as done" 0 "already done" one "$B" 3
t "a seed that is not the assigned one is refused" 1 "not an assigned fit" Rscript "$B/code/fit_one.R" --root "$W" --bundle "$B" --arm main --id test_g3_p18_k01 --s 4 --seed 1
mkdir "$W/b"; cp -r "$B/." "$W/b/"; echo "# changed" >> "$W/b/core/v3_run.R"
t "a changed core file: INVALID, exit code 3" 3 "INVALID TEST: wrong hash: core/v3_run.R" one "$W/b" 4
t "  and the marker stops later runs" 3 "INVALID marker present" one "$B" 4
# a job whose R process is killed, but not for memory: a stand-in for Rscript kills itself (needs a readable kernel counter)
mkdir "$W/bin"; printf '#!/bin/bash\nkill -9 $$\n' > "$W/bin/Rscript"; chmod +x "$W/bin/Rscript"
printf 'task\tarm\tid\ts\tseed\n1\tmain\ttest_g3_p18_k01\t5\t600000815\n' > "$W/k.tsv"; sha256sum < "$B/SHA256SUMS" | cut -d' ' -f1 > "$W/BUILD_OK"
t "killed for another reason: a technical failure" 1 "killed, but not for memory: technical failure" env PATH="$W/bin:$PATH" ROOT="$W" BUNDLE="$B" LIST="$W/k.tsv" EXACT_NO_MODULES=1 bash "$B/code/slurm/fit.sbatch"
# the same with a crash: a stand-in for Rscript that dies of a segmentation fault, before or after the sampler started
export REAL=$(command -v Rscript)
crash() { printf '#!/bin/bash\nfor x; do [ "$x" != --killed ] || exec "$REAL" "$@"; done\nmkdir -p "%s"; %s\nkill -SEGV $$\n' "$X/s$1/attempt_1" "$2" > "$W/bin/Rscript"
  printf 'task\tarm\tid\ts\tseed\n1\tmain\ttest_g3_p18_k01\t%s\t60000081%s\n' "$1" "$1" > "$W/k.tsv"; }
job() { env PATH="$W/bin:$PATH" ROOT="$W" BUNDLE="$B" LIST="$W/k.tsv" EXACT_NO_MODULES=1 "$@" bash "$B/code/slurm/fit.sbatch"; }
rm -rf "$X/s4" "$X/s5"; crash 4 "touch '$X/s4/attempt_1/SAMPLER_STARTED'"
t "a crash inside the sampler: an outcome, the task goes on" 0 "technical failures: 0" job
t "  written down as crashed" 0 '"status": "crashed"' cat "$X/s4/attempt_1/extract.json"
crash 5 true; t "a crash before the sampler started: a technical failure" 1 "crash before the sampler started" job
t "  with one rerun left" 1 "" test -e "$X/s5/attempt_1/DONE"
t "a task without a line in the list fails" 1 "no line for task 7" job SLURM_ARRAY_TASK_ID=7
mv "$W/data/test_g3_p18_k01" "$W/hidden"; rm -rf "$X/s5"
t "no data set yet: exit code 6" 6 "no attempt used" one "$B" 5
t "  and no attempt folder" 1 "" test -e "$X/s5"
mv "$W/hidden" "$W/data/test_g3_p18_k01"
printf '\0' | dd of="$W/data/test_g3_p18_k01/y.bin" bs=1 seek=9 conv=notrunc status=none
t "a changed data file: INVALID, exit code 3" 3 "DATA_HASH" one "$B" 5
[ "$failed" = 0 ] && echo "all checks passed" || echo "$failed checks FAILED"
[ "$failed" = 0 ]
