#!/usr/bin/env bash
# SMC-BVS Lean statement guard (proof-shortening campaign, 2026-12-08).
#
# Checks that the six signed mains (MAINS of check.sh) keep the statements of the frozen tag lean-thm2-original
# (cbcc3a41; signed CP1 d8d681e3 for Thm 1 and 6d60bb7c for Thm 2), against the baseline stored as text in
# Lean/tasks/SHORT/guard/:
#   1. files   byte-identical (sha256): the build pins (lean-toolchain, lakefile.toml, lake-manifest.json) and the
#              two statement files ThmD/Statement.lean, ThmS/Statement.lean -> FAIL on any change.
#              The other modules that host a definition/structure the mains' types unfold to (list fixed at
#              baseline time, files.sha256) -> WARN when the elaborated check (3) runs (it is authoritative for
#              them); FAIL in --text-only mode.
#   2. headers the source text of each main's signature (`theorem <name>` up to its `:=`), wherever the main now
#              lives under SmcBvs/ -> FAIL on any change.
#   3. elab    the elaborated statement closure: every SmcBvs.* constant reachable from the mains' types (types of
#              all of them, bodies of definitions, constructors of structures), with its kind, defining module,
#              Expr hash and pretty-printed type (and value for definitions) -> FAIL on any change, except that
#              the defining module of a constant may move (reported as INFO).
# Every difference is printed (file diff against the baseline tag when git has it, unified diff of the dump).
#
# Usage: Lean/scripts/statement_guard.sh [--text-only] [--no-build] [--write-baseline]
#   --text-only       steps 1-2 only (no Lean needed; seconds)
#   --no-build        step 3 without `lake build` first (the oleans must already be current)
#   --write-baseline  (Lean Dept only, at lean-thm2-original) regenerate Lean/tasks/SHORT/guard/ and exit
# Builds use the same CPU policy as check.sh (nice; taskset 0-7 off Slurm; SMC_LEAN_CPUSET overrides, set by
# owls_build.sh only). Exit 0 = PASS, 1 = FAIL, 2 = usage/setup error.
set -uo pipefail

TEXT_ONLY=0; NO_BUILD=0; WRITE=0
for a in "$@"; do
  case "$a" in
    --text-only) TEXT_ONLY=1 ;;
    --no-build) NO_BUILD=1 ;;
    --write-baseline) WRITE=1 ;;
    *) echo "usage: $0 [--text-only] [--no-build] [--write-baseline]"; exit 2 ;;
  esac
done

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
BASE="tasks/SHORT/guard"
BASE_TAG="lean-thm2-original"
MAINS=(thm_th_dist thm_th_dist_window thm_th_dist_density thm_th_dist_window_density thm_th_select cor_fixed_effects)
STRICT=(lean-toolchain lakefile.toml lake-manifest.json SmcBvs/ThmD/Statement.lean SmcBvs/ThmS/Statement.lean)
[[ "${OSTYPE:-}" == msys* || "${OSTYPE:-}" == cygwin* ]] && export LC_ALL=C.UTF-8

NCPU="$(nproc 2>/dev/null || echo 2)"; MAXCPU=$(( NCPU < 8 ? NCPU - 1 : 7 ))
RUN=(nice -n 10 taskset -c "0-${MAXCPU}")
command -v taskset > /dev/null 2>&1 || RUN=(nice -n 10)
[[ -n "${SLURM_JOB_ID:-}" ]] && RUN=(nice -n 10)
[[ -n "${SMC_LEAN_CPUSET:-}" ]] && RUN=(nice -n 10 taskset -c "$SMC_LEAN_CPUSET")

FAIL=0; WARN=0
fail() { echo "FAIL: $*"; FAIL=1; }
warn() { echo "WARN: $*"; WARN=1; }
sha() { sha256sum "$1" | cut -d' ' -f1; }

# Signature text of each main: from `theorem <name>` (column 0, optional modifiers) to the first `:=`, whitespace
# normalised to single spaces. Prints "== <name>" then the text; the defining file goes to stderr-free INFO lines.
headers() {
  for m in "${MAINS[@]}"; do
    local hits; mapfile -t hits < <(grep -rlE "^((private|protected|nonrec) +)*theorem +(SmcBvs\.)?${m}( |$)" SmcBvs --include='*.lean' | sort)
    echo "== ${m}"
    if (( ${#hits[@]} != 1 )); then echo "<not found exactly once: ${hits[*]:-none}>"; continue; fi
    perl -0777 -ne 'if (/^((?:(?:private|protected|nonrec) +)*theorem +(?:SmcBvs\.)?'"$m"'(?: |\n).*?)\s:=/sm) { my $t=$1; $t =~ s/\s+/ /g; print "$t\n" } else { print "<no := found>\n" }' "${hits[0]}"
  done
}
header_files() {
  for m in "${MAINS[@]}"; do
    echo "   $m: $(grep -rlE "^((private|protected|nonrec) +)*theorem +(SmcBvs\.)?${m}( |$)" SmcBvs --include='*.lean' | tr '\n' ' ')"
  done
}

# Elaborated closure dump (meta program generated here; never committed as a .lean file).
dump() { # $1 = output file
  mkdir -p .lake/check
  local roots; roots=$(printf '`SmcBvs.%s, ' "${MAINS[@]}"); roots="[${roots%, }]"
  cat > .lake/check/StatementGuard.lean <<EOF
import SmcBvs
open Lean Meta Elab Command

namespace SmcGuard
def roots : List Name := ${roots}

def kindOf : ConstantInfo → String
  | .axiomInfo _ => "axiom" | .defnInfo _ => "def" | .thmInfo _ => "theorem" | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot" | .inductInfo _ => "inductive" | .ctorInfo _ => "ctor" | .recInfo _ => "rec"

/-- What a declaration's statement depends on: its type; for definitions also the body; for inductive types the
constructors. Theorem bodies (proofs) are never followed. -/
def succs : ConstantInfo → Array Name
  | .defnInfo d => d.type.getUsedConstants ++ d.value.getUsedConstants
  | .opaqueInfo d => d.type.getUsedConstants ++ d.value.getUsedConstants
  | .inductInfo d => d.type.getUsedConstants ++ d.ctors.toArray
  | .ctorInfo d => d.type.getUsedConstants.push d.induct
  | ci => ci.type.getUsedConstants
end SmcGuard

open SmcGuard in
set_option pp.fullNames true in
set_option pp.funBinderTypes true in
set_option format.width 160 in
#eval show CommandElabM Unit from do
  let env ← getEnv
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
  let mut out := s!"# SMC Lean statement closure of the six mains: {names.size} SmcBvs.* constants\n"
  for n in names do
    let some ci := env.find? n | continue
    let mod := match env.getModuleIdxFor? n with
      | some i => (env.header.moduleNames[i.toNat]?.map toString).getD "?"
      | none => "?"
    -- Bodies are never pretty-printed (a definition body is a DAG; printing it as a tree can blow up memory):
    -- their structural hash plus the SmcBvs constants they use. Auxiliary declarations (proof_N, match_N, _-names)
    -- get hashes only.
    let last := match n with | .str _ s => s | _ => ""
    let aux := n.isInternal || last.startsWith "proof_" || last.startsWith "match_" || last.startsWith "eq_"
    let ty ← if aux then pure "(auxiliary: hash only)" else do
      let f ← liftTermElabM (ppExpr ci.type); pure (toString f)
    out := out ++ s!"\n### {n} [{kindOf ci}]\nmodule: {mod}\ntype-hash: {ci.type.hash}\ntype: {ty}\n"
    match ci with
    | .defnInfo d =>
      let cs := (d.value.getUsedConstants.filter (fun c => (\`SmcBvs).isPrefixOf c)).map toString
      let cs := (cs.toList.eraseDups.toArray.qsort (· < ·)).toList
      out := out ++ s!"value-hash: {d.value.hash}\nvalue-uses: {cs}\n"
    | _ => pure ()
  IO.FS.writeFile "$1" out
EOF
  rm -f "$1"
  local log=.lake/check/statement_guard_lean.log
  if ! "${RUN[@]}" lake env lean .lake/check/StatementGuard.lean > "$log" 2>&1 || [[ ! -s "$1" ]]; then
    echo "   lean failed on the guard's dump program; see Lean/$log:"; sed 's/^/   /' "$log" | head -30
    return 1
  fi
}

# ------------------------------------------------------------------------------------------- write baseline
if (( WRITE )); then
  mkdir -p "$BASE"
  if (( ! NO_BUILD )); then "${RUN[@]}" lake build > .lake/guard_build.log 2>&1 || { echo "build failed"; exit 2; }; fi
  dump "$BASE/elab.txt" || exit 2
  headers > "$BASE/headers.txt"
  # modules hosting non-theorem constants of the closure (definitions, structures, constructors)
  mapfile -t DEFMODS < <(awk '/^### /{k=$3} /^module: /{if (k!="[theorem]") print $2}' "$BASE/elab.txt" | sort -u)
  { for f in "${STRICT[@]}"; do echo "$(sha "$f")  $f  strict"; done
    for m in "${DEFMODS[@]}"; do f="${m//.//}.lean"
      [[ " ${STRICT[*]} " == *" $f "* ]] || echo "$(sha "$f")  $f  defhost"; done; } > "$BASE/files.sha256"
  { echo "ref: $BASE_TAG"; echo "commit: $(git rev-parse HEAD 2>/dev/null)"; echo "written: $(date -Is)"
    echo "lean: $(lean --version 2>/dev/null | head -1)"; } > "$BASE/BASELINE_INFO"
  echo "baseline written to Lean/$BASE: $(grep -c '^### ' "$BASE/elab.txt") constants, $(wc -l < "$BASE/files.sha256") files"
  exit 0
fi

for f in files.sha256 headers.txt elab.txt; do
  [[ -s "$BASE/$f" ]] || { echo "statement_guard: missing baseline Lean/$BASE/$f"; exit 2; }
done
HAVE_TAG=0; git rev-parse -q --verify "refs/tags/$BASE_TAG" > /dev/null 2>&1 && HAVE_TAG=1

echo "== guard 1. files (sha256 vs $BASE_TAG)"
while read -r h f kind; do
  if [[ ! -f "$f" ]]; then
    if [[ "$kind" == strict || $TEXT_ONLY -eq 1 ]]; then fail "$f ($kind) missing"; else warn "$f ($kind) missing (elab check decides)"; fi
    continue
  fi
  [[ "$(sha "$f")" == "$h" ]] && { echo "   same  $f"; continue; }
  if [[ "$kind" == strict || $TEXT_ONLY -eq 1 ]]; then fail "$f ($kind) changed"; else warn "$f ($kind) changed (elab check decides)"; fi
  if (( HAVE_TAG )); then git --no-pager diff --no-color "$BASE_TAG" -- "$f" | head -80 | sed 's/^/      /'; fi
done < "$BASE/files.sha256"

echo "== guard 2. main signatures (source text)"
header_files
if diff -u "$BASE/headers.txt" <(headers) > .lake/guard_headers.diff 2>&1; then
  echo "   all ${#MAINS[@]} signatures identical"
else
  fail "main signature text changed:"; sed 's/^/      /' .lake/guard_headers.diff
fi

if (( ! TEXT_ONLY )); then
  echo "== guard 3. elaborated statement closure"
  mkdir -p .lake/check
  ok=1
  if (( ! NO_BUILD )); then
    echo "   lake build ..."
    if ! "${RUN[@]}" lake build > .lake/guard_build.log 2>&1; then
      fail "lake build failed (see Lean/.lake/guard_build.log)"; grep -E "^error" .lake/guard_build.log | head -20 | sed 's/^/      /'; ok=0
    fi
  fi
  if (( ok )) && dump .lake/check/elab_now.txt; then
    strip_mod() { grep -v '^module: ' "$1"; }
    if diff -u <(strip_mod "$BASE/elab.txt") <(strip_mod .lake/check/elab_now.txt) > .lake/check/elab.diff; then
      echo "   $(grep -c '^### ' .lake/check/elab_now.txt) constants: types, definition bodies and hashes identical"
    else
      fail "elaborated statement closure changed:"
      # summary: added / removed / changed constants
      join_names() { grep '^### ' "$1" | sort; }
      comm -23 <(join_names "$BASE/elab.txt") <(join_names .lake/check/elab_now.txt) | sed 's/^###/      removed:/'
      comm -13 <(join_names "$BASE/elab.txt") <(join_names .lake/check/elab_now.txt) | sed 's/^###/      added:  /'
      awk '/^[ +-]### /{n=substr($0,2)} /^[-+](type|value)/{print n}' .lake/check/elab.diff | sort -u | sed 's/^###/      changed:/'
      echo "      full diff: Lean/.lake/check/elab.diff (first 120 lines below)"
      head -120 .lake/check/elab.diff | sed 's/^/      /'
    fi
    mv_rep=$(diff <(grep -E '^(### |module: )' "$BASE/elab.txt") <(grep -E '^(### |module: )' .lake/check/elab_now.txt) | grep -c '^[<>] module' || true)
    (( mv_rep > 0 )) && echo "   INFO: defining module changed for some constants (allowed):" && \
      diff <(awk '/^### /{n=$2} /^module: /{print n, $2}' "$BASE/elab.txt") <(awk '/^### /{n=$2} /^module: /{print n, $2}' .lake/check/elab_now.txt) | grep '^[<>]' | sed 's/^/      /'
  else
    (( ok )) && fail "could not produce the elaborated dump"
  fi
fi

echo "== guard result"
if (( FAIL )); then echo "STATEMENT GUARD FAILED"; exit 1; fi
(( WARN )) && echo "(warnings above are informational: the elaborated closure is identical)"
if (( TEXT_ONLY )); then echo "STATEMENT GUARD PASSED (text only)"; else echo "STATEMENT GUARD PASSED"; fi
exit 0
