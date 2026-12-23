#!/usr/bin/env bash
# test_local_pipeline.sh [BIN] -- LOCAL functional test of the p1m_s1 stage scripts on Owls at n = 50, p = 200, R' = 4 (nice 19, 4 threads, ~2 min), with a local F2 build
# (the builder's, from tag p1m-freeze-F2) and local stand-ins for NOTS paths. It runs the REAL generated scripts in order: datagen -> setup (no gen) -> calibrate -> 4 islands -> merge -> eval
# -> eval-only (R0 variants), for the index-order and the permuted tiny fit; env.sh / env_r.sh are stubbed (modules do not exist here). It tests the OPS layer, not science.
set -uo pipefail
HERE=$(cd "$(dirname "$0")/.." && pwd); . "$HERE/common.sh"
BIN=${1:-/home/fb31/SMC_Engineering_Department/tmp/20261130-p1m-s1-build/build/smcbvs4}
W=$OPSTMP/localtest_$(date -u +%Y%m%dT%H%M%SZ); E=$W/eng; S=$W/scratch; export TMPDIR=$OPSTMP
mkdir -p "$W" "$S"/{runs/p1m_s1,tmp,slurm_out}
nice -n 19 python3 -I "$HERE/build_tree.py" --out "$W/tree" --fits-json "$HERE/tests/fits_tiny.json" --eng "$E" --scratch "$S" --scripts-root "$E/scripts" | tail -1
mkdir -p "$E/scripts"; cp -a "$W/tree" "$E/scripts/p1m_s1"; X=$E/scripts/p1m_s1; mkdir -p "$X/bin"; cp "$BIN" "$X/bin/smcbvs4"
echo ': # stub (no modules on Owls)' > "$X/env.sh"; echo ': # stub' > "$X/env_r.sh"
fail=0; chk() { if [ "$2" = 0 ]; then echo "[PASS] $1"; else echo "[FAIL] $1 (rc $2)"; fail=$((fail+1)); fi; }
export SLURM_CPUS_PER_TASK=4 SLURM_MEM_PER_NODE=16384 OMP_NUM_THREADS=4; unset SLURM_ARRAY_TASK_ID
j=9000
for RID in T_tiny_n50_p200 T_tiny_perm; do
  echo "=== $RID"
  for st in datagen setup calibrate; do j=$((j+1)); SLURM_JOB_ID=$j nice -n 19 bash "$X/stage_$st.sbatch" $RID > "$W/$RID.$st.out" 2>&1; chk "$RID $st" $?; done
  for r in 1 2 3 4; do j=$((j+1)); SLURM_JOB_ID=$j SLURM_ARRAY_TASK_ID=$r nice -n 19 bash "$X/stage_islands.sbatch" $RID > "$W/$RID.island$r.out" 2>&1; chk "$RID island $r" $?; done
  for st in merge eval; do j=$((j+1)); SLURM_JOB_ID=$j nice -n 19 bash "$X/stage_$st.sbatch" $RID > "$W/$RID.$st.out" 2>&1; chk "$RID $st" $?; done
  j=$((j+1)); SLURM_JOB_ID=$j nice -n 19 bash "$X/stage_evalonly.sbatch" $RID R0 > "$W/$RID.evalonly.out" 2>&1; chk "$RID evalonly" $?
  R=$S/runs/p1m_s1/$RID
  [[ -s $R/eval.bin.json && -s $R/rescore/R0/summary.json && -s $R/data_hashes.json && -s $R/diag.json && -s $R/log/datagen_peaks.jsonl ]]; chk "$RID outputs present (eval.bin.json, rescore summary, data_hashes, diag, peaks)" $?
  python3 -I - "$R" <<PY
import json, sys
r = sys.argv[1]; e = json.load(open(r + "/eval.bin.json")); s = e["selection"]
print("MPM=S0:", s.get("mpm_eq_S0"), "HPM=S0:", s.get("hpm_eq_S0"), "F_S0:", s.get("F_S0"), "class:", s.get("class"), "| rescore pass:", json.load(open(r + "/rescore/R0/summary.json"))["pass"])
print("peaks:", [ (p["name"], p["wall_s"], p["maxrss_kb"]) for p in map(json.loads, open(r + "/log/datagen_peaks.jsonl")) ])
PY
done
echo "--- starts / ends / exits lines (first 3 + counts)"; wc -l "$S/runs/p1m_s1"/{starts,ends,exits}.jsonl; head -3 "$S/runs/p1m_s1/exits.jsonl"
echo "local test dir: $W ; failures: $fail"; exit $((fail>0))
