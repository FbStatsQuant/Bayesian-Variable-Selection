#!/usr/bin/env bash
# Mechanised lock check for Pod 6 (Theorem 5 / Corollary 4: appendix/A7_thm5.tex).
# Usage (anywhere in the repo): bash Theory_work/Dept/p1b/thm5/tools/lockcheck.sh [REV]
#   REV = a git revision (e.g. HEAD, a branch, a sha) or WORKTREE (default: the working tree incl. uncommitted edits).
#   Base = $BASE (default 8701b940 = main; A7 at that commit is the base). Extra allowed paths: ALLOW_EXTRA="path1 path2".
# PASS iff
#  (e) the only files changed w.r.t. the base are A7_thm5.tex and the pod folder: sections/ (the whole main text),
#      appendix/B_assumptions.tex and appendix/B2_result_remarks.tex are byte-identical to the base, Lean/ is untouched,
#      and no other appendix file (A6 especially) or manuscript file changed;
#  (a)-(d),(f) tools/stepstable.py passes: labels and their order, theorem-like environments and their statements,
#      labelled displays, locked anchors/constants (tools/lockspans.txt), cited A6 labels still cited and defined.
# Exit status 1 on any failure, with a report.
set -uo pipefail
rev=${1:-WORKTREE}; base=${BASE:-8701b940}
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$(git rev-parse --show-toplevel)" || exit 2
base=$(git rev-parse --verify "$base^{commit}") || { echo "FAIL: base commit not found"; exit 2; }
a7=Manuscript/jrssb_draft/appendix/A7_thm5.tex; pod=Theory_work/Dept/p1b/thm5/
fail=0
# Scope (e) is measured against the merge-base with origin/main (the pod's own changes, after rebases);
# content locks below still compare against the fixed base.
sbase=$(git merge-base origin/main "${rev/WORKTREE/HEAD}" 2>/dev/null || echo "$base")
if [ "$rev" = WORKTREE ]; then
  changed=$( { git diff --name-only "$sbase" --; git ls-files -o --exclude-standard; } | sort -u)
else
  changed=$(git diff --name-only "$sbase" "$rev" -- | sort -u)
fi
echo "(e) files changed by the pod (vs merge-base ${sbase:0:10}) ($rev):"
[ -z "$changed" ] && echo "    (none)"
while IFS= read -r f; do
  [ -z "$f" ] && continue
  case "$f" in
    "$a7") echo "    ok       $f";;
    "$pod"*) echo "    ok       $f (pod folder)";;
    Manuscript/jrssb_draft/sections/*) if grep -q "^$f"$'	' "$here/approved_hunks.txt"; then echo "    ok?      $f (HQ-approved hunk; verified below)"; else echo "    FAIL     $f  (sections/ must be byte-identical: all locked, THEORY_LOCKS 1.1/1.2)"; fail=1; fi;;
    Manuscript/jrssb_draft/appendix/B_assumptions.tex) echo "    FAIL     $f  (must be byte-identical to base: THEORY_LOCKS 1.2)"; fail=1;;
    Manuscript/jrssb_draft/appendix/B2_result_remarks.tex) echo "    FAIL     $f  (must be byte-identical to base: THEORY_LOCKS 1.1)"; fail=1;;
    Manuscript/jrssb_draft/appendix/A6_thm4.tex) echo "    FAIL     $f  (A6 is cited by A7 and frozen)"; fail=1;;
    Manuscript/jrssb_draft/appendix/*) echo "    FAIL     $f  (no other appendix file may change)"; fail=1;;
    Lean/*) echo "    FAIL     $f  (Lean/ must be untouched)"; fail=1;;
    *) ok=0; for x in ${ALLOW_EXTRA:-}; do case "$f" in "$x"*) ok=1;; esac; done
       if [ $ok = 1 ]; then echo "    ok       $f (ALLOW_EXTRA)"; else echo "    FAIL     $f  (outside the scope of Pod 6)"; fail=1; fi;;
  esac
done <<< "$changed"
# belt and braces: byte-identity of the fully locked files vs the merge-base with main (catches CRLF/whitespace edits);
# the only allowed differences are the HQ-approved hunks in approved_hunks.txt (each applied exactly once).
python "$here/approved_hunks.py" "$sbase" "$rev" Manuscript/jrssb_draft/sections Manuscript/jrssb_draft/appendix/B_assumptions.tex Manuscript/jrssb_draft/appendix/B2_result_remarks.tex || fail=1
if [ "$rev" = WORKTREE ]; then git diff --quiet "$sbase" -- Lean || { echo "    FAIL     Lean/ differs from merge-base"; fail=1; }
else git diff --quiet "$sbase" "$rev" -- Lean || { echo "    FAIL     Lean/ differs from merge-base"; fail=1; }; fi
python "$here/stepstable.py" "$rev" --base "$base" || fail=1
[ $fail = 0 ] && { echo "LOCKCHECK PASS (rev $rev, base ${base:0:10})"; exit 0; } || { echo "LOCKCHECK FAIL"; exit 1; }
