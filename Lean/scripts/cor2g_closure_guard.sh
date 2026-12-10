#!/usr/bin/env bash
# SMC-BVS Lean, Phase 1B Cor 2G: statement-closure guard for the eight Cor 2G mains.
#
# The eight mains live in SmcBvs/Cor2G/Proof.lean, which must stay byte-identical to the tag lean-cor2g-original.
# This script checks the rest of the lock ("everything they unfold to"): it computes, in the built environment,
# every SmcBvs.* constant reachable from the TYPES of the eight mains (types of all of them, bodies of
# definitions, constructors of structures; theorem proofs are never followed, as in statement_guard.sh), maps
# each constant to its defining module, and compares the source file of each such module with
#   (a) the tag lean-cor2g-original, and
#   (b) the merge base with origin/main (the verified main this branch started from).
# PASS: no module of the closure differs from (b) other than files this script lists as identical, i.e. the
# branch changed no file that hosts a constant of the closure; modules differing from (a) are listed (they
# changed on main after the tag, in gates that were verified separately).
#
# Usage: Lean/scripts/cor2g_closure_guard.sh     (after a successful `lake build`; oleans must be current)
# Exit 0 = PASS, 1 = FAIL, 2 = setup error. Output: the report on stdout, the closure in .lake/check/.
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
TAG="lean-cor2g-original"
MAINS=(cor2g_part1_dist cor2g_part1_select cor2g_part2_dist_fg0 cor2g_part2_dist_fgh cor2g_part2_dist_fj
       cor2g_part2_select_fg0 cor2g_part2_select_fgh cor2g_part2_select_fj)
[[ "${OSTYPE:-}" == msys* || "${OSTYPE:-}" == cygwin* ]] && export LC_ALL=C.UTF-8
git rev-parse -q --verify "$TAG" > /dev/null || { echo "SETUP: tag $TAG missing"; exit 2; }
BASE="$(git merge-base HEAD origin/main 2> /dev/null || true)"
[[ -n "$BASE" ]] || { echo "SETUP: no merge base with origin/main"; exit 2; }
mkdir -p .lake/check
OUT=.lake/check/cor2g_closure.txt
roots=$(printf '`SmcBvs.%s, ' "${MAINS[@]}"); roots="[${roots%, }]"
cat > .lake/check/Cor2GClosure.lean <<EOF
import SmcBvs
open Lean Meta Elab Command

namespace Cor2GGuard
def roots : List Name := ${roots}

def succs : ConstantInfo → Array Name
  | .defnInfo d => d.type.getUsedConstants ++ d.value.getUsedConstants
  | .opaqueInfo d => d.type.getUsedConstants ++ d.value.getUsedConstants
  | .inductInfo d => d.type.getUsedConstants ++ d.ctors.toArray
  | .ctorInfo d => d.type.getUsedConstants.push d.induct
  | ci => ci.type.getUsedConstants
end Cor2GGuard

open Cor2GGuard in
#eval show CommandElabM Unit from do
  let env ← getEnv
  for r in roots do
    unless env.contains r do throwError "main {r} not found"
  let mut todo := roots
  let mut seen : NameSet := {}
  for _ in [0:10000000] do
    match todo with
    | [] => break
    | n :: rest =>
      todo := rest
      if seen.contains n || !(\`SmcBvs).isPrefixOf n then continue
      seen := seen.insert n
      if let some ci := env.find? n then todo := (succs ci).toList ++ todo
  let names := seen.toList.toArray.qsort (fun a b => a.toString < b.toString)
  let mut out := ""
  for n in names do
    let some ci := env.find? n | continue
    let mod := match env.getModuleIdxFor? n with
      | some i => (env.header.moduleNames[i.toNat]?.map toString).getD "?"
      | none => "?"
    let vh := match ci with
      | .defnInfo d => toString d.value.hash
      | _ => "-"
    out := out ++ s!"{mod}\t{n}\t{ci.type.hash}\t{vh}\n"
  IO.FS.writeFile "${OUT}" out
EOF
rm -f "$OUT"
if ! nice -n 10 lake env lean .lake/check/Cor2GClosure.lean > .lake/check/cor2g_closure_lean.log 2>&1 || [[ ! -s "$OUT" ]]; then
  echo "FAIL: lean failed on the closure program:"; sed 's/^/   /' .lake/check/cor2g_closure_lean.log | head -30; exit 1
fi
NCONST=$(wc -l < "$OUT")
mapfile -t MODS < <(cut -f1 "$OUT" | sort -u)
echo "cor2g_closure_guard: HEAD $(git rev-parse --short HEAD), tag $TAG $(git rev-parse --short "$TAG"), merge base $(git rev-parse --short "$BASE")"
echo "closure of the 8 Cor 2G mains: $NCONST SmcBvs.* constants in ${#MODS[@]} modules"
FAIL=0; NTAG=0
for m in "${MODS[@]}"; do
  f="Lean/${m//.//}.lean"
  if git -C "$ROOT/.." diff --quiet "$BASE" HEAD -- "$f"; then b="same-as-base"; else b="CHANGED-ON-BRANCH"; FAIL=1; fi
  if git -C "$ROOT/.." diff --quiet "$TAG" HEAD -- "$f"; then t="same-as-tag"; else t="differs-from-tag"; NTAG=$((NTAG + 1)); fi
  printf '   %-44s %s  %s  (%s constants)\n' "$m" "$b" "$t" "$(grep -c "^${m}	" "$OUT")"
done
PART1=$(grep -c "^SmcBvs\.Cor2G\.Part1\." "$OUT" || true)
echo "constants of the closure defined in Cor2G/Part1: $PART1"
(( PART1 == 0 )) || FAIL=1
echo "modules of the closure whose file differs from the tag: $NTAG"
if (( FAIL == 0 )); then echo "COR2G_CLOSURE PASS"; else echo "COR2G_CLOSURE FAIL"; fi
exit $FAIL
