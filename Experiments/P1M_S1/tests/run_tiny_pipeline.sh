#!/bin/bash
# run_tiny_pipeline.sh -- (d) a full tiny engine fit on S1-like data written by our tools (n = 50, p = 200, R' = 4, <= 4 threads, ~1 min).
#   run_tiny_pipeline.sh SCRATCH_DIR /path/to/smcbvs4        (the UNMODIFIED engine built from tag p1m-freeze-F2)
# gen_s1_1m.R -> s1_raw_writer.py -> s1_data_card.py -> s1_data_diag.R -> prep -> setup -> calibrate -> 4 islands -> merge -> eval ->
# s1_result.py (--make-models, eval-only re-runs via s1_truth_variants.py: explicit-form eval, no manifest, separate --out) -> s1_score.R identity
# at p = 200 -> result.json / result.md. Also: the engine's own data.bin `z` section equals s1_data_diag.R's engine z.
set -u
S=$1; ENG=$2; HERE=$(cd "$(dirname "$0")" && pwd); P1=$(dirname "$HERE")
export OMP_NUM_THREADS=4 OPENBLAS_NUM_THREADS=4 MKL_NUM_THREADS=4
N="nice -n 19"; T=4; fail=0
chk() { if [ "$2" = 0 ]; then echo "[PASS] $1"; else echo "[FAIL] $1 (rc $2)"; fail=$((fail+1)); fi; }
rm -rf "$S/pipe"; mkdir -p "$S/pipe"; cd "$S/pipe" || exit 2
t0=$(date +%s)
$N Rscript "$P1/gen_s1_1m.R" --out g --n 50 --p 200 --snr 2 --cell 901 --rep 1 > gen.log 2>&1; chk "gen_s1_1m.R" $?
$N python3 -I "$P1/s1_raw_writer.py" --dir g --out raw.bin --truth truth.json --check-finite 1 > writer.log 2>&1; chk "s1_raw_writer.py" $?
$N python3 -I "$P1/s1_data_card.py" --raw raw.bin --truth truth.json --engine "$ENG" --pairs 150 --out card.json > /dev/null; chk "s1_data_card.py (info --verify 1, lag-1, OLS, residual variance)" $?
$N Rscript "$P1/s1_data_diag.R" --raw raw.bin --truth truth.json --out diag.json > diag.log 2>&1; chk "s1_data_diag.R" $?
$N "$ENG" prep --in raw.bin --out data.bin --threads $T > prep.out 2>&1; chk "prep" $?
python3 -I - <<PY
import json, struct, sys, array
sys.dont_write_bytecode = True
sys.path.insert(0, "$P1")
import importlib.util
sp = importlib.util.spec_from_file_location("r", "$P1/s1_result.py"); r = importlib.util.module_from_spec(sp); sp.loader.exec_module(r)
s = r.read_sections("data.bin", ["z", "kept"]); z = list(s["z"]); kept = list(s["kept"])
d = json.load(open("diag.json")); S0 = set(json.load(open("truth.json"))["S0"])
mx = max(abs(z[i]) for i in range(len(z)) if kept[i] not in S0)
print("engine data.bin z: max null |z_eng| = %.10g ; s1_data_diag.R = %.10g" % (mx, d["max_null_abs_z_engine"]))
sys.exit(0 if abs(mx - d["max_null_abs_z_engine"]) < 1e-9 * mx else 1)
PY
chk "data.bin z section == s1_data_diag.R engine z (max null)" $?
$N "$ENG" setup --data data.bin --out setup.bin --threads $T > setup.out 2>&1; chk "setup" $?
$N "$ENG" calibrate --mode V --data data.bin --setup setup.bin --seed 1 --out calib.bin --threads $T > calib.out 2>&1; chk "calibrate" $?
for r in 1 2 3 4; do $N "$ENG" island --mode V --island $r --Rp 4 --seed 1 --data data.bin --setup setup.bin --calib calib.bin --out island_$r.bin --threads $T > island_$r.out 2>&1; chk "island $r" $?; done
$N "$ENG" merge --mode V --Rp 4 --data data.bin --setup setup.bin --calib calib.bin --islands island_1.bin,island_2.bin,island_3.bin,island_4.bin --out fit.bin --threads $T > merge.out 2>&1; chk "merge" $?
$N "$ENG" eval --fit fit.bin --data data.bin --truth truth.json --out eval.bin --threads $T --n-draws 200 --n-x 100 --n-test 200 > eval.out 2>&1; chk "eval (with our truth.json: no spec; design AR; 10 truths)" $?
python3 -I "$P1/s1_result.py" --make-models --eval eval.bin.json --truth truth.json --out models.json > /dev/null; chk "s1_result.py --make-models" $?
python3 -c "import json; m=json.load(open('models.json')); json.dump({'MPM': m['MPM']}, open('mpm.json','w'))"
python3 -I "$P1/s1_truth_variants.py" make --truth truth.json --out-dir RESCORE --p 200 --models models.json --bin "$ENG" --fit fit.bin --data data.bin --threads $T --mc "--n-draws 200 --n-x 100 --n-test 200" > variants.log 2>&1; chk "s1_truth_variants.py make" $?
$N bash RESCORE/eval_commands.sh > rescore.log 2>&1; chk "eval-only re-runs (explicit form, no --manifest, separate --out), 6 models" $?
$N Rscript "$P1/s1_score.R" --raw raw.bin --models RESCORE/models.json --out score_variants.json > score.log 2>&1; chk "s1_score.R on raw.bin (p = 200)" $?
python3 -I "$P1/s1_truth_variants.py" compare --variants RESCORE/variants.json --score score_variants.json --tol 1e-8 | tail -8; chk "score identity engine vs v3.1.1 core, 6 models, |dF| <= 1e-8, S0_dropped_columns == 0" ${PIPESTATUS[0]}
printf '{"run_id":"tiny","billed_core_h":0.5,"stages":{"setup":{"wall_s_max":3,"billed_core_h":0.01,"max_rss_bytes":1000000,"states":["COMPLETED"]},"islands":{"wall_s_max":10,"billed_core_h":0.2,"max_rss_bytes":2000000,"states":["COMPLETED"]}}}' > cost_tiny.json
python3 -I "$P1/s1_result.py" --eval eval.bin.json --truth truth.json --score score_variants.json --fit fit.bin --fit-json fit.bin.json --islands island_?.bin \
  --data-diag diag.json --gen g/gen.json --cost cost_tiny.json --eval-mpm RESCORE/MPM/eval.bin.json --truth-mpm RESCORE/MPM/truth.json --out-dir result > result.log 2>&1; chk "s1_result.py (full inputs)" $?
python3 -I - <<PY
import json
r = json.load(open("result/result.json"))
print("failure_type", r["failure_type"], "| MPM", r["mpm"]["set"], "| HPM = S0:", r["hpm"]["eq_S0"], "| F(S0)-F(HPM)", r["log_posterior"]["F_S0_minus_F_HPM"], "| F(S0)-F(MPM)", r["log_posterior"]["F_S0_minus_F_MPM"])
print("min ESS/N", r["ess"]["min_ess_over_N"], "island", r["ess"]["island"], "stage", r["ess"]["stage"], "| billed", r["cost"]["billed_core_h_total"], "| missing", r["missing"])
assert r["pip"]["crosscheck_vs_eval"]["max_null_abs_diff"] == 0 and r["log_posterior"]["engine_vs_core_identity_1e-8"] is True
PY
chk "result.json: PIP cross-check eval vs fit.bin, engine vs core identity" $?
echo "wall $(( $(date +%s) - t0 )) s; failures: $fail"; exit $((fail>0))
