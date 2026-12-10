#!/usr/bin/env bash
# Pod 1 lock check: everything outside the two Cor 2G proof files and this pod folder must be an EMPTY diff vs BASE,
# and the printed constants must still appear in the paper. Usage: lock_check.sh [BASE=aedc6e2a]
set -u
BASE=${1:-aedc6e2a}
cd "$(git rev-parse --show-toplevel)"
fail=0
out=$(git diff --name-only "$BASE" -- . \
  ':(exclude)Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex' \
  ':(exclude)Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex' \
  ':(exclude)Theory_work/Dept/p1b/cor2g' \n  ':(exclude)Manuscript/jrssb_draft/refs.bib')
if [ -n "$out" ]; then echo "FAIL: files outside the pod scope changed vs $BASE:"; echo "$out"; fail=1
else echo "OK: no file outside A4_cor2g_part{1,2}.tex and p1b/cor2g changed vs $BASE (statement, assumptions, remarks, Lean, refs.bib)"; fi
# refs.bib: additions only (Theory manager OK: one entry BobkovChistyakov2014)
del=$(git diff "$BASE" -- Manuscript/jrssb_draft/refs.bib | grep -c '^-[^-]' || true)
add=$(git diff "$BASE" -- Manuscript/jrssb_draft/refs.bib | grep -c '^@\|^+@' || true)
newkeys=$(git diff "$BASE" -- Manuscript/jrssb_draft/refs.bib | grep '^+@' | sed 's/^+@[a-z]*{//;s/,$//' | tr '
' ' ')
if [ "$del" -ne 0 ]; then echo "FAIL: refs.bib has $del deleted/changed lines"; fail=1
else echo "OK: refs.bib additions only; new keys: ${newkeys:-none}"; fi
# printed constants (statement + remark 3) live outside the proof files; verify they are unchanged there and present
for c in '193.9' 'times10^3$ on the window' 'about $240$' ; do
  n=$(grep -c -F "$c" Manuscript/jrssb_draft/appendix/B2_result_remarks.tex || true)
  [ "$n" -gt 0 ] && echo "OK: '$c' present in B2_result_remarks.tex ($n)" || { echo "FAIL: '$c' missing"; fail=1; }
done
# labels defined in the two proof files at BASE that are referenced elsewhere must still be defined
for f in A4_cor2g_part1 A4_cor2g_part2; do
  git show "$BASE:Manuscript/jrssb_draft/appendix/$f.tex" | grep -o '\label{[^}]*}' | sed 's/\label{//;s/}//' ; done | sort -u > /tmp/p1b_old_labels.txt
cat Manuscript/jrssb_draft/appendix/A4_cor2g_part{1,2}.tex | grep -o '\label{[^}]*}' | sed 's/\label{//;s/}//' | sort -u > /tmp/p1b_new_labels.txt
for l in $(comm -23 /tmp/p1b_old_labels.txt /tmp/p1b_new_labels.txt); do
  if grep -rqF "{$l}" --include=*.tex Manuscript/jrssb_draft --exclude=A4_cor2g_part1.tex --exclude=A4_cor2g_part2.tex \
     || grep -rqE "(ref|eqref|cref|Cref)\{[^}]*$l" Manuscript/jrssb_draft/appendix/A4_cor2g_part{1,2}.tex; then
    echo "FAIL: removed label '$l' is still referenced"; fail=1; fi
done
echo "Removed labels: $(comm -23 /tmp/p1b_old_labels.txt /tmp/p1b_new_labels.txt | wc -l)"
[ $fail -eq 0 ] && echo "LOCK CHECK PASS" || echo "LOCK CHECK FAIL"
exit $fail
