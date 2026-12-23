#!/usr/bin/env bash
# SMC-BVS Lean statement guard (proof-shortening campaign, 2026-12-08; all mains since the revision of 2026-12-22).
#
# Checks two sets of mains, each against a baseline stored as text:
#   six    the signed mains of Thm 1, Thm 2 and Cor 1, frozen at the tag lean-thm2-original (cbcc3a41; signed CP1
#          d8d681e3 for Thm 1 and 6d60bb7c for Thm 2); baseline Lean/tasks/SHORT/guard/.
#   all    every main audited by check.sh (its MAINS line is read, never copied), frozen at the commit named in
#          Lean/tasks/REVISION_2026-12/guard_all/BASELINE_INFO; baseline in that folder.
# For each set:
#   1. files   byte-identical (sha256): the build pins (lean-toolchain, lakefile.toml, lake-manifest.json) and, for
#              `six`, the statement files ThmD/Statement.lean, ThmS/Statement.lean -> FAIL on any change.
#              The other modules that host a definition/structure the mains' types unfold to (list fixed at
#              baseline time, files.sha256) -> WARN when the elaborated check (3) runs (it is authoritative for
#              them); FAIL in --text-only mode.
#   2. headers the source text of each main's signature (`theorem <name>` up to its `:=`), wherever the main now
#              lives under SmcBvs/ (for `all`, if helper modules restate it, the copy in a Proof.lean) -> FAIL on any change.
#   3. elab    the elaborated statement closure: every constant of this library reachable from the mains' types
#              (types of all of them, bodies of definitions, constructors of structures), with its kind, defining
#              module, Expr hash and pretty-printed type (for definitions also the hash of the body and the library
#              constants it uses) -> FAIL on any change, except that the defining module of a constant may move
#              (reported as INFO; a private name contains its module, so moving a private constant is a FAIL).
#              "Of this library" means: name under SmcBvs.* for `six` (its original rule);
#              declared in a module of SmcBvs for `all`, so private names and other namespaces are included.
# Last, 4. agree: every entry of the baseline `six` occurs, unchanged, in the baseline `all`.
# Every difference is printed (file diff against the baseline tag when git has it, unified diff of the dump).
#
# Usage: Lean/scripts/statement_guard.sh [--text-only] [--no-build] [--record-all <commit>]
#   --text-only            steps 1, 2 and 4 only (no Lean needed; seconds)
#   --no-build             step 3 without `lake build` first (the oleans must already be current)
#   --record-all <commit>  (Lean Dept only; no Lean needed) write the baseline `all` from the dump of the last full run
#                          and exit. Refuses if a baseline exists, if the sources or check.sh differ from <commit>, if
#                          the dump was not made from these sources right after a successful build, if a main is
#                          not found exactly once, or if the baseline `six` does not occur unchanged in the dump.
# The baseline `six` is never rewritten (at 88e6d501 only its lakefile.toml hash was refreshed: a comment changed).
# Builds use the same CPU policy as check.sh (nice; taskset 0-7 off Slurm; SMC_LEAN_CPUSET overrides, set by
# owls_build.sh only). Exit 0 = PASS, 1 = FAIL, 2 = usage/setup error.
set -uo pipefail

usage() { echo "usage: $0 [--text-only] [--no-build] [--record-all <commit>]"; exit 2; }
TEXT_ONLY=0; NO_BUILD=0; RECORD=""
while (( $# )); do
  case "$1" in
    --text-only) TEXT_ONLY=1 ;;
    --no-build) NO_BUILD=1 ;;
    --record-all) [[ -n "${2:-}" ]] || usage; RECORD="$2"; shift ;;
    *) usage ;;
  esac
  shift
done

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
PINS=(lean-toolchain lakefile.toml lake-manifest.json)
BASE_six="tasks/SHORT/guard"
BASE_all="tasks/REVISION_2026-12/guard_all"
MAINS_six=(thm_th_dist thm_th_dist_window thm_th_dist_density thm_th_dist_window_density thm_th_select cor_fixed_effects)
mapfile -t MAINS_all < <(grep -E '^MAINS=\(' scripts/check.sh | grep -oE '"SmcBvs\.[^"]+"' | sed 's/^"SmcBvs\.//; s/"$//')
[[ "$(grep -cE '(^|[^A-Za-z_])MAINS\+?=' scripts/check.sh)" == 1 ]] || { echo "statement_guard: scripts/check.sh must set MAINS on exactly one line"; exit 2; }
(( ${#MAINS_all[@]} > 0 )) || { echo "statement_guard: no MAINS line found in scripts/check.sh"; exit 2; }

# Select a set: MAINS (names without SmcBvs.), BASE (baseline folder), BASE_REF (git ref the baseline was taken at),
# NOW (this run's dump).
use_set() { # $1 = six | all
  SET="$1"; BASE="BASE_$1"; BASE="${!BASE}"; NOW=".lake/check/elab_now_$1.txt"
  local -n ms="MAINS_$1"; MAINS=("${ms[@]}")
  BASE_REF="$(sed -n 's/^ref: //p' "$BASE/BASELINE_INFO" 2> /dev/null)"
}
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

# Files with a theorem named like main $1. Set `all`: if helper modules restate it (Thm 5: SmcBvs.T5.<name>), keep the
# copy in a Proof.lean. Set `six`: every copy counts, so a second one is a FAIL.
main_files() {
  local hits proofs
  hits=$(grep -rlE "^((private|protected|nonrec) +)*theorem +(SmcBvs\.)?$1( |$)" SmcBvs --include='*.lean' | sort)
  proofs=$(grep -E '/Proof\.lean$' <<< "$hits")
  if [[ "$SET" == all ]] && (( $(grep -c . <<< "$hits") > 1 )) && [[ -n "$proofs" ]]; then hits="$proofs"; fi
  [[ -n "$hits" ]] && echo "$hits"
}
# Signature text of each main: from `theorem <name>` (column 0, optional modifiers) to the first `:=`, whitespace
# normalised to single spaces. Prints "== <name>" then the text.
headers() {
  local m hits
  for m in "${MAINS[@]}"; do
    mapfile -t hits < <(main_files "$m")
    echo "== ${m}"
    if (( ${#hits[@]} != 1 )); then echo "<not found exactly once: ${hits[*]:-none}>"; continue; fi
    perl -0777 -ne 'if (/^((?:(?:private|protected|nonrec) +)*theorem +(?:SmcBvs\.)?'"$m"'(?: |\n).*?)\s:=/sm) { my $t=$1; $t =~ s/\s+/ /g; print "$t\n" } else { print "<no := found>\n" }' "${hits[0]}"
  done
}
header_files() { local m; for m in "${MAINS[@]}"; do echo "   $m: $(main_files "$m" | tr '\n' ' ')"; done; }

# One hash of everything the dump depends on: the list of mains, pins, root module, all modules (names and bytes).
source_id() {
  { echo "${MAINS_all[*]}"
    { printf '%s\n' "${PINS[@]}" SmcBvs.lean; find SmcBvs -name '*.lean' | LC_ALL=C sort; } | xargs -d '\n' sha256sum
  } | sha256sum | cut -d' ' -f1
}

# Elaborated closure dumps of both sets, in one Lean run (meta program generated here; never committed as a .lean
# file). Writes .lake/check/elab_now_{six,all}.txt, and elab_now.id: source_id, and whether this run built first.
# $1 = source_id taken before the build, so sources edited during the build are never taken for the built ones.
dump() {
  mkdir -p .lake/check
  local six all id="$1"
  [[ "$(source_id)" == "$id" ]] || { echo "   the sources changed during the build"; return 1; }
  six=$(printf '`SmcBvs.%s, ' "${MAINS_six[@]}"); all=$(printf '`SmcBvs.%s, ' "${MAINS_all[@]}")
  cat > .lake/check/StatementGuard.lean <<EOF
import SmcBvs
open Lean Meta Elab Command

namespace SmcGuard
def rootsSix : List Name := [${six%, }]
def rootsAll : List Name := [${all%, }]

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

/-- Rule of the set \`six\`: the name is under \`SmcBvs\`. -/
def byName (n : Name) : Bool := (\`SmcBvs).isPrefixOf n

/-- Rule of the set \`all\`: the declaration is made in a module of the library. -/
def byModule (env : Environment) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | some i => ((env.header.moduleNames[i.toNat]?.map fun m => (\`SmcBvs).isPrefixOf m)).getD false
  | none => false

def dumpSet (title : String) (roots : List Name) (inScope : Name → Bool) (file : String) : CommandElabM Unit := do
  let env ← getEnv
  for r in roots do
    unless inScope r && (env.find? r).isSome do throwError "root {r} not found in the library"
  let mut todo := roots
  let mut seen : NameSet := {}
  for _ in [0:10000000] do
    match todo with
    | [] => break
    | n :: rest =>
      todo := rest
      if seen.contains n || !inScope n then continue
      seen := seen.insert n
      if let some ci := env.find? n then todo := (succs ci).toList ++ todo
  let names := seen.toList.toArray.qsort (fun a b => a.toString < b.toString)
  let mut out := s!"# SMC Lean statement closure of {title}: {names.size} SmcBvs.* constants\n"
  for n in names do
    let some ci := env.find? n | continue
    let mod := match env.getModuleIdxFor? n with
      | some i => (env.header.moduleNames[i.toNat]?.map toString).getD "?"
      | none => "?"
    -- Bodies are never pretty-printed (a definition body is a DAG; printing it as a tree can blow up memory):
    -- their structural hash plus the SmcBvs constants they use. Auxiliary declarations (proof_N, match_N, _-names)
    -- get hashes only.
    let last := match n with | .str _ s => s | _ => ""
    let aux := (privateToUserName n).isInternal || last.startsWith "proof_" || last.startsWith "match_" || last.startsWith "eq_"
    let ty ← if aux then pure "(auxiliary: hash only)" else do
      let f ← liftTermElabM (ppExpr ci.type); pure (toString f)
    out := out ++ s!"\n### {n} [{kindOf ci}]\nmodule: {mod}\ntype-hash: {ci.type.hash}\ntype: {ty}\n"
    match ci with
    | .defnInfo d =>
      let cs := (d.value.getUsedConstants.filter inScope).map toString
      let cs := (cs.toList.eraseDups.toArray.qsort (· < ·)).toList
      out := out ++ s!"value-hash: {d.value.hash}\nvalue-uses: {cs}\n"
    | _ => pure ()
  IO.FS.writeFile file out
end SmcGuard

open SmcGuard in
set_option pp.fullNames true in
set_option pp.funBinderTypes true in
set_option format.width 160 in
#eval show CommandElabM Unit from do
  dumpSet "the six mains" rootsSix byName ".lake/check/elab_now_six.txt"
  dumpSet s!"all {rootsAll.length} mains" rootsAll (byModule (← getEnv)) ".lake/check/elab_now_all.txt"
EOF
  rm -f .lake/check/elab_now_six.txt .lake/check/elab_now_all.txt .lake/check/elab_now.id
  local log=.lake/check/statement_guard_lean.log
  if ! "${RUN[@]}" lake env lean .lake/check/StatementGuard.lean > "$log" 2>&1 ||
      [[ ! -s .lake/check/elab_now_six.txt || ! -s .lake/check/elab_now_all.txt ]]; then
    echo "   lean failed on the guard's dump program; see Lean/$log:"; sed 's/^/   /' "$log" | head -30
    return 1
  fi
  [[ "$(source_id)" == "$id" ]] || { echo "   the sources changed while the dump was made"; return 1; }
  # the hash misses a file edited and restored in between; its change time does not
  local touched; touched="$(find "${PINS[@]}" SmcBvs SmcBvs.lean -cnewer .lake/guard_start)" || return 1
  [[ -z "$touched" ]] || { echo "   touched during the run:" $touched
    echo "   delete Lean/.lake/build before the next run: lake may keep oleans of the edited text"; return 1; }
  echo "$id built=$(( ! NO_BUILD ))" > .lake/check/elab_now.id
}

# One line per constant of a dump: "### <name> [<kind>]", a tab, then the rest of its entry without the module.
entries() { awk '/^#( |$)/{next} /^### /{if (e!="") print e; e=$0 "\t"; next} /^module: /{next} NF{e=e " | " $0} END{if (e!="") print e}' "$1"; }
# Entries of the baseline `six` that are missing or different in the dump $1 and the signatures $2 (none = agreement).
disagree() {
  comm -23 <(entries "$BASE_six/elab.txt" | sort) <(entries "$1" | sort) | cut -f1
  comm -23 <(paste - - < "$BASE_six/headers.txt" | sort) <(paste - - < "$2" | sort) | cut -f1 | sed 's/^==/signature of/'
}

# ------------------------------------------------------------------------------------------- record baseline `all`
if [[ -n "$RECORD" ]]; then
  use_set all
  die() { echo "statement_guard --record-all: $*"; exit 2; }
  [[ -e "$BASE" ]] && die "Lean/$BASE exists; a baseline is not overwritten"
  commit="$(git rev-parse -q --verify "$RECORD^{commit}")" || die "no commit $RECORD"
  git diff --quiet "$commit" -- "${PINS[@]}" SmcBvs SmcBvs.lean scripts/check.sh || die "the Lean sources or scripts/check.sh differ from $commit"
  [[ -z "$(git status --porcelain --untracked-files=all --ignored -- SmcBvs)" ]] || die "SmcBvs/ has uncommitted, untracked or ignored files"
  [[ -s "$NOW" && "$(cat .lake/check/elab_now.id 2> /dev/null)" == "$(source_id) built=1" ]] ||
    die "no dump of these sources made after a build; run the guard (not --no-build, not --text-only) first"
  headers > .lake/check/headers_all.txt
  bad="$(grep -B1 '^<' .lake/check/headers_all.txt)" && die "signature not readable: $bad"
  [[ -s "$BASE_six/elab.txt" && -s "$BASE_six/headers.txt" ]] || die "missing baseline Lean/$BASE_six"
  bad="$(disagree "$NOW" .lake/check/headers_all.txt)"
  [[ -z "$bad" ]] || die "these entries of the baseline \`six\` are missing or different now:"$'\n'"$bad"
  # written to a temporary folder first, so a failed write never leaves a partial baseline
  TMP="$BASE.tmp"; { rm -rf "$TMP" && mkdir -p "$TMP"; } || die "cannot create Lean/$TMP"
  { cp "$NOW" "$TMP/elab.txt" && cp .lake/check/headers_all.txt "$TMP/headers.txt"; } || die "cannot write Lean/$TMP"
  # modules hosting non-theorem constants of the closure (definitions, structures, constructors)
  mapfile -t DEFMODS < <(awk '/^### /{k=$NF} /^module: /{if (k!="[theorem]") print $2}' "$TMP/elab.txt" | sort -u)
  { for f in "${PINS[@]}"; do echo "$(sha "$f")  $f  strict"; done
    for m in "${DEFMODS[@]}"; do f="${m//.//}.lean"; echo "$(sha "$f")  $f  defhost"; done; } > "$TMP/files.sha256" || die "cannot write Lean/$TMP/files.sha256"
  { echo "ref: $commit"; echo "written: $(date -Is)"; echo "mains: ${#MAINS[@]}"
    echo "toolchain: $(cat lean-toolchain)"; } > "$TMP/BASELINE_INFO" || die "cannot write Lean/$TMP/BASELINE_INFO"
  { cmp "$NOW" "$TMP/elab.txt" && ! grep -qvE '^[0-9a-f]{64}  ' "$TMP/files.sha256" &&
    mv "$TMP" "$BASE"; } || die "the baseline was not written completely; see Lean/$TMP"
  echo "baseline written to Lean/$BASE: ${#MAINS[@]} mains, $(grep -c '^### ' "$BASE/elab.txt") constants, $(wc -l < "$BASE/files.sha256") files"
  exit 0
fi

check_text() { # steps 1 and 2 for the selected set
  local h f kind have_ref=0
  git rev-parse -q --verify "$BASE_REF^{commit}" > /dev/null 2>&1 && have_ref=1
  echo "== guard [$SET] 1. files (sha256 vs $BASE_REF)"
  while read -r h f kind; do
    if [[ ! -f "$f" ]]; then
      if [[ "$kind" == strict || $TEXT_ONLY -eq 1 ]]; then fail "$f ($kind) missing"; else warn "$f ($kind) missing (elab check decides)"; fi
      continue
    fi
    [[ "$(sha "$f")" == "$h" ]] && { echo "   same  $f"; continue; }
    if [[ "$kind" == strict || $TEXT_ONLY -eq 1 ]]; then fail "$f ($kind) changed"; else warn "$f ($kind) changed (elab check decides)"; fi
    if (( have_ref )); then git --no-pager diff --no-color "$BASE_REF" -- "$f" | head -80 | sed 's/^/      /'; fi
  done < "$BASE/files.sha256"

  echo "== guard [$SET] 2. main signatures (source text)"
  header_files
  if diff -u "$BASE/headers.txt" <(headers) > ".lake/guard_headers_$SET.diff" 2>&1; then
    echo "   all ${#MAINS[@]} signatures identical"
  else
    fail "main signature text changed:"; sed 's/^/      /' ".lake/guard_headers_$SET.diff"
  fi
}

check_elab() { # step 3 for the selected set; needs $NOW
  echo "== guard [$SET] 3. elaborated statement closure"
  local d=".lake/check/elab_$SET.diff" mv_rep
  strip_mod() { grep -v '^module: ' "$1"; }
  if diff -u <(strip_mod "$BASE/elab.txt") <(strip_mod "$NOW") > "$d"; then
    echo "   $(grep -c '^### ' "$NOW") constants: types, definition bodies and hashes identical"
  else
    fail "elaborated statement closure changed:"
    # summary: added / removed / changed constants
    join_names() { grep '^### ' "$1" | sort; }
    comm -23 <(join_names "$BASE/elab.txt") <(join_names "$NOW") | sed 's/^###/      removed:/'
    comm -13 <(join_names "$BASE/elab.txt") <(join_names "$NOW") | sed 's/^###/      added:  /'
    comm -13 <(entries "$BASE/elab.txt" | sort) <(entries "$NOW" | sort) | cut -f1 | sort -u |
      comm -12 - <(join_names "$BASE/elab.txt") | sed 's/^###/      changed:/'
    echo "      full diff: Lean/$d (first 120 lines below)"
    head -120 "$d" | sed 's/^/      /'
  fi
  mv_rep=$(diff <(grep -E '^(### |module: )' "$BASE/elab.txt") <(grep -E '^(### |module: )' "$NOW") | grep -c '^[<>] module' || true)
  (( mv_rep > 0 )) && echo "   INFO: defining module changed for some constants (allowed):" && \
    diff <(awk '/^### /{n=$2} /^module: /{print n, $2}' "$BASE/elab.txt") <(awk '/^### /{n=$2} /^module: /{print n, $2}' "$NOW") | grep '^[<>]' | sed 's/^/      /'
  return 0
}

for s in six all; do
  use_set "$s"
  for f in BASELINE_INFO files.sha256 headers.txt elab.txt; do
    if [[ ! -s "$BASE/$f" ]]; then
      # before the first --record-all, a full run still makes the dump that --record-all needs
      if [[ $s == all && ! -e "$BASE" && $TEXT_ONLY -eq 0 ]]; then fail "no baseline Lean/$BASE yet (see --record-all)"; break; fi
      echo "statement_guard: missing baseline Lean/$BASE/$f"; exit 2
    fi
  done
done

mkdir -p .lake/check
SETS=(six); [[ -e "$BASE_all" ]] && SETS=(six all)
for s in "${SETS[@]}"; do use_set "$s"; check_text; done

if (( ! TEXT_ONLY )); then
  ok=1; rm -f .lake/check/elab_now.id; touch .lake/guard_start; ID0="$(source_id)"
  if (( ! NO_BUILD )); then
    echo "== guard: lake build ..."
    if ! "${RUN[@]}" lake build > .lake/guard_build.log 2>&1; then
      fail "lake build failed (see Lean/.lake/guard_build.log)"; grep -E "^error" .lake/guard_build.log | head -20 | sed 's/^/      /'; ok=0
    elif ! "${RUN[@]}" lake build --no-build > .lake/guard_nobuild.log 2>&1; then
      # a file edited and restored during the build leaves oleans of the edited text
      fail "the oleans are not current after the build: sources edited meanwhile? (see Lean/.lake/guard_nobuild.log)"; ok=0
    fi
  fi
  if (( ok )); then
    if dump "$ID0"; then for s in "${SETS[@]}"; do use_set "$s"; check_elab; done; else fail "could not produce the elaborated dump"; fi
  fi
fi

if [[ -e "$BASE_all" ]]; then
  echo "== guard 4. the two baselines agree on the six mains"
  miss="$(disagree "$BASE_all/elab.txt" "$BASE_all/headers.txt")"
  if [[ -z "$miss" ]]; then
    echo "   $(grep -c '^### ' "$BASE_six/elab.txt") constants and ${#MAINS_six[@]} signatures occur unchanged in the baseline \`all\`"
  else
    fail "entries of the baseline \`six\` missing or different in the baseline \`all\`:"; sed 's/^/      /' <<< "$miss"
  fi
fi

echo "== guard result"
if (( FAIL )); then echo "STATEMENT GUARD FAILED"; exit 1; fi
(( WARN )) && echo "(warnings above are informational: the elaborated closure is identical)"
if (( TEXT_ONLY )); then echo "STATEMENT GUARD PASSED (text only)"; elif (( NO_BUILD )); then echo "STATEMENT GUARD PASSED (no build: valid only if the oleans are current)"
else echo "STATEMENT GUARD PASSED"; fi
exit 0
