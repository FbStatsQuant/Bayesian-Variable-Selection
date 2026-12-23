#!/usr/bin/env bash
# SMC-BVS Lean check: build + axiom audit + source audit.
#
# Usage (from anywhere):  Lean/scripts/check.sh [--allow-sorry]
#   default        final mode: FAIL on any sorry/admit/native_decide/`axiom` keyword, any build error,
#                  or any axiom of the main theorem outside {propext, Classical.choice, Quot.sound}.
#   --allow-sorry  checkpoint mode: same audits, but `sorry` (and sorryAx) are REPORTED with their count
#                  instead of failing. admit / native_decide / `axiom` still fail.
# Builds use `nice -n 10` and at most 8 cores (taskset; lake has no -j flag); in a Slurm job, the allocation.
# `archive/` (read-only frozen snapshots, e.g. archive/thm1-original/) is outside the Lake library and is
# excluded from every audit below; only SmcBvs/ and SmcBvs.lean are checked.
set -uo pipefail

ALLOW_SORRY=0
[[ "${1:-}" == "--allow-sorry" ]] && ALLOW_SORRY=1

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
# Theorems whose axioms are audited: Thm 1 at the signed statement (size clause) and its n0(M) companion, the
# density-only forms kept by THM1_SIZE (THM1.md L-Δ3; the statements of tag lean-thm1-v1-presize), Thm 2
# (`thm:select`) with Corollary 1 (THM2, CP1 signed at 6d60bb7c), Corollary 2G (`cor:manyG`, 8 mains),
# Corollary 2 (`cor:many`, 3 mains), Theorem 3 (`thm:mis`), Corollary 3 (`cor:coef`, 6 mains), Theorem 4 (`thm:smc`, 9 mains)
# and Theorem 5 + Corollary 4 (`thm:bridge`, `cor:visit`, 17 mains).
MAINS=("SmcBvs.thm_th_dist" "SmcBvs.thm_th_dist_window" "SmcBvs.thm_th_dist_density" "SmcBvs.thm_th_dist_window_density" "SmcBvs.thm_th_select" "SmcBvs.cor_fixed_effects" "SmcBvs.cor2g_part1_dist" "SmcBvs.cor2g_part1_select" "SmcBvs.cor2g_part2_dist_fg0" "SmcBvs.cor2g_part2_dist_fgh" "SmcBvs.cor2g_part2_dist_fj" "SmcBvs.cor2g_part2_select_fg0" "SmcBvs.cor2g_part2_select_fgh" "SmcBvs.cor2g_part2_select_fj" "SmcBvs.cor_many_dist" "SmcBvs.cor_many_dist_window" "SmcBvs.cor_many_select" "SmcBvs.thm_mis" "SmcBvs.cor_coef_Ia" "SmcBvs.cor_coef_Ib" "SmcBvs.cor_coef_IIa_transfer" "SmcBvs.cor_coef_IIa" "SmcBvs.cor_coef_IIa_window" "SmcBvs.cor_coef_IIb" "SmcBvs.thm_smc_part1" "SmcBvs.thm_smc_part2" "SmcBvs.thm_smc_part3" "SmcBvs.thm_smc_part4" "SmcBvs.thm_smc_part5" "SmcBvs.thm_smc_random_calib_fixedN" "SmcBvs.thm_smc_random_calib_asymp" "SmcBvs.thm_smc_guarded" "SmcBvs.thm_smc_worst_case" "SmcBvs.thm_bridge_T1" "SmcBvs.thm_bridge_T2" "SmcBvs.thm_bridge_T3" "SmcBvs.thm_bridge_T4" "SmcBvs.thm_bridge_T5" "SmcBvs.thm_bridge_T_large" "SmcBvs.thm_bridge_S0" "SmcBvs.thm_bridge_C1a" "SmcBvs.thm_bridge_C2i" "SmcBvs.thm_bridge_C2i_search" "SmcBvs.thm_bridge_C2ii" "SmcBvs.thm_bridge_guarded" "SmcBvs.cor_visit" "SmcBvs.rem_search" "SmcBvs.rem_search_P2" "SmcBvs.thm_bridge_retained" "SmcBvs.rem_search_SP")
# Examples that the hypotheses hold together, audited in the same way (Cor2G/NonVacuity.lean, Thm5/NonVacuity.lean,
# Thm5/NonVacuityOutput.lean).
# They are not main theorems, so statement_guard.sh does not freeze them.
WITNESSES=("SmcBvs.Cor2GNV.part1_witness" "SmcBvs.Cor2GNV.fg0_witness" "SmcBvs.Cor2GNV.fgh_witness" "SmcBvs.Cor2GNV.fj_witness" "SmcBvs.Cor2GNV.part1_dist_applies" "SmcBvs.Cor2GNV.part1_select_applies" "SmcBvs.Cor2GNV.fg0_dist_applies" "SmcBvs.Cor2GNV.fg0_select_applies" "SmcBvs.Cor2GNV.fgh_dist_applies" "SmcBvs.Cor2GNV.fgh_select_applies" "SmcBvs.Cor2GNV.fj_dist_applies" "SmcBvs.Cor2GNV.fj_select_applies" "SmcBvs.Cor2GNV.isFJResidualLaw_unif" "SmcBvs.Cor2GNV.fj_dist_unif" "SmcBvs.Cor2GNV.fj_select_unif" "SmcBvs.T5.NV.outRel_spec" "SmcBvs.T5.NV.outAug_spec" "SmcBvs.T5.NV.thm5_outputs_nonvacuous" "SmcBvs.T5.NV.launch_compl_tendsto" "SmcBvs.T5.NV.noPassH_tendsto" "SmcBvs.T5.NV.T_large_applies" "SmcBvs.T5.NV.cor_visit_applies" "SmcBvs.T5.NV.C2ii_applies" "SmcBvs.T5.NV.C2i_search_applies" "SmcBvs.T5.NV.rem_search_applies" "SmcBvs.T5.NV.one_block_closed" "SmcBvs.T5.NV.thm5_sequence_nonvacuous" "SmcBvs.T5.NV.hyps_retained" "SmcBvs.T5.NV.validData_D3" "SmcBvs.T5.NV.half_lt_piPost_D3")
ALLOWED="Classical.choice Quot.sound propext"
NCPU="$(nproc)"; MAXCPU=$(( NCPU < 8 ? NCPU - 1 : 7 ))
RUN=(nice -n 10 taskset -c "0-${MAXCPU}")
# Windows / Git Bash (owner's desktop, v3): no taskset, and `grep -P` needs a UTF-8 locale. Linux is unchanged.
if ! command -v taskset > /dev/null 2>&1; then RUN=(nice -n 10); fi
# NOTS (v3): inside a Slurm job the allocation's cgroup already caps the cores, and `taskset -c 0-7` may name CPUs
# outside it; use the allocation as is.
[[ -n "${SLURM_JOB_ID:-}" ]] && RUN=(nice -n 10)
# Owls (2026-12-08): Lean/scripts/owls_build.sh sets SMC_LEAN_CPUSET to its fixed core range; nothing else sets it.
[[ -n "${SMC_LEAN_CPUSET:-}" ]] && RUN=(nice -n 10 taskset -c "$SMC_LEAN_CPUSET")
[[ "${OSTYPE:-}" == msys* || "${OSTYPE:-}" == cygwin* ]] && export LC_ALL=C.UTF-8
FAIL=0
fail() { echo "FAIL: $*"; FAIL=1; }

echo "== 1. build"
mkdir -p .lake
"${RUN[@]}" lake build > .lake/check_build.log 2>&1
grep -E "^error|declaration uses .sorry.|Build completed" .lake/check_build.log | sed 's/^/   /'
if grep -q "^error" .lake/check_build.log || ! grep -q "Build completed successfully" .lake/check_build.log; then
  fail "lake build did not complete successfully (see Lean/.lake/check_build.log)"
fi

echo "== 2. source audit (comments stripped)"
mapfile -t FILES < <(find SmcBvs SmcBvs.lean -name '*.lean' -not -path 'archive/*' | sort)
strip() { perl -0777 -pe 's{/-.*?-/}{}gs; s{--[^\n]*}{}g' "$1"; }
count_kw() { # $1 = perl regex
  local total=0
  for f in "${FILES[@]}"; do
    local c; c=$(strip "$f" | grep -cP "$1" || true)
    if (( c > 0 )); then echo "   $f: $c"; total=$((total + c)); fi
  done
  echo "$total"
}
for kw in sorry admit native_decide; do
  echo "-- $kw"
  out=$(count_kw "\\b${kw}\\b"); n=$(echo "$out" | tail -1); echo "$out" | sed '$d'
  echo "   total: $n"
  if (( n > 0 )); then
    if [[ "$kw" == "sorry" && $ALLOW_SORRY -eq 1 ]]; then echo "   (reported: checkpoint mode)"; else fail "$kw found"; fi
  fi
done
echo "-- axiom keyword"
out=$(count_kw '^\s*(@\[[^\]]*\]\s*)?((private|protected|noncomputable|unsafe)\s+)*axiom\s'); n=$(echo "$out" | tail -1)
echo "$out" | sed '$d'; echo "   total: $n"
(( n > 0 )) && fail "axiom keyword found"

echo "== 3. axiom audit: #print axioms ${MAINS[*]}"
echo "   and the examples: ${WITNESSES[*]}"
mkdir -p .lake/check
{ echo "import SmcBvs"; for m in "${MAINS[@]}" "${WITNESSES[@]}"; do echo "#print axioms $m"; done; } > .lake/check/AxiomAudit.lean
AX=$("${RUN[@]}" lake env lean .lake/check/AxiomAudit.lean 2>&1)
echo "$AX"
NREP=$(echo "$AX" | grep -cE "depends on axioms|does not depend on any axioms" || true)
(( NREP == ${#MAINS[@]} + ${#WITNESSES[@]} )) || fail "could not read #print axioms output for every audited theorem"
LIST=$(echo "$AX" | tr '\n' ' ' | grep -oE 'depends on axioms: \[[^]]*\]' | sed 's/.*\[\(.*\)\]/\1/' | tr -d ' ' | tr ',' '\n' | sort -u)
for a in $LIST; do
  if [[ " $ALLOWED " == *" $a "* ]]; then continue; fi
  if [[ "$a" == "sorryAx" && $ALLOW_SORRY -eq 1 ]]; then echo "   sorryAx present (reported: checkpoint mode)"; continue; fi
  fail "non-standard axiom: $a"
done

echo "== result"
if (( FAIL )); then echo "CHECK FAILED"; exit 1; fi
if (( ALLOW_SORRY )); then echo "CHECK PASSED (checkpoint mode: sorries reported above)"; else echo "CHECK PASSED (final mode)"; fi
