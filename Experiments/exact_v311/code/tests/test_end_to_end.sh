#!/bin/bash
# Build job, then one D3 data set at p = 18: search, both exact programs, 2 fits, score check, tables. One forced tier-1
# fit at p = 20. All with the job scripts themselves and test seeds.   test_end_to_end.sh BUNDLE WORKDIR PYTHON
set -euo pipefail
export BUNDLE=$1 ROOT=$2 PYTHON=$3 EXACT_V311_MODE=test EXACT_NO_MODULES=1
J="$BUNDLE/code/slurm"; C="$BUNDLE/code"; rm -rf "$ROOT"; mkdir -p "$ROOT/lists"
printf 'task\tg\tp\tk_from\tk_to\n1\t3\t18\t1\t1\n1\t1\t20\t1\t1\n' > "$ROOT/lists/t.data.tsv"
printf 'task\tid\n1\ttest_g3_p18_k01\n' > "$ROOT/lists/t.ref.tsv"
printf 'task\tarm\tid\ts\tseed\n1\tmain\ttest_g3_p18_k01\t1\t600000811\n1\tmain\ttest_g3_p18_k01\t2\t600000812\n2\tT\ttest_g1_p20_k01\t1\t600000211\n' > "$ROOT/lists/t.fit.tsv"
bash "$J/build.sbatch"
LIST="$ROOT/lists/t.data.tsv" bash "$J/data.sbatch"
h1=$(sha256sum "$ROOT"/data/test_g3_p18_k01/*.bin)
LIST="$ROOT/lists/t.ref.tsv" bash "$J/ref.sbatch" & ref=$!
LIST="$ROOT/lists/t.fit.tsv" SLURM_ARRAY_TASK_ID=1 bash "$J/fit.sbatch"
LIST="$ROOT/lists/t.fit.tsv" SLURM_ARRAY_TASK_ID=2 bash "$J/fit.sbatch"
wait "$ref"
bash "$J/score.sbatch"
echo "--- second data job, one more slot: slot 1 must stay as it is"
sed 's/1\t1$/1\t2/; $d' "$ROOT/lists/t.data.tsv" > "$ROOT/lists/u.data.tsv"
LIST="$ROOT/lists/u.data.tsv" bash "$J/data.sbatch"
[ "$h1" = "$(sha256sum "$ROOT"/data/test_g3_p18_k01/*.bin)" ]
echo "--- gate check (the other cells are missing here, so it must end with exit code 1)"
code=0; Rscript "$C/gate_check.R" --root "$ROOT" > "$ROOT/gate.txt" || code=$?
grep -E "g3_p18_k01( s[12])?: (programs|status)|T test_g1" "$ROOT/gate.txt"; [ "$code" = 1 ]
if grep -iE "hpm|mpm|pip|evidence|regret|mass" "$ROOT/gate.txt"; then echo "the gate check shows results"; exit 1; fi
Rscript "$C/project_cost.R" --root "$ROOT" --spent 1 > /dev/null
Rscript "$C/summarise.R" --root "$ROOT" --out "$ROOT/tables"
Rscript -e 'f <- read.csv(file.path(commandArgs(TRUE)[1], "tables/fits.csv")); f <- f[f$outcome == "delivered", ]; print(f[, c("arm", "id", "s", "tier", "hpm_wrong", "pip_max", "ev_rel", "mass_found", "elapsed_s", "peak_memory_mb")], row.names = FALSE)
  stopifnot(nrow(f) == 3, f$tier[f$arm == "T"] == 1, f$score_check[f$arm == "main"])' "$ROOT"
echo "end to end: OK"
