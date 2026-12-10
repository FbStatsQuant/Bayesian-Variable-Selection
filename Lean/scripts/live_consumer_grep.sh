#!/usr/bin/env bash
# SMC Lean P1B-THM12: live-consumer check before deleting old-route declarations (HQ hard condition).
# Usage: Lean/scripts/live_consumer_grep.sh [--no-fetch] <name> [<name> ...]   (bare names, e.g. mcut NDAvg)
# Greps (whole word) the CURRENT tips of origin/main and EVERY origin/lean/* branch (SHAs printed), in every Lean file EXCEPT
# the files this pod owns (the inherited Thm 1/2 sources: Dist/, ThmD/, ThmS/, Frame/, Design/B2.lean, Design/BR.lean).
# A CODE hit means a live consumer may use the name: do NOT delete it; report it. Mentions that are only inside
# comments or `backticks` are listed as "doc" and do not block. For code on origin/main the full library build is the
# real test; this script exists for the branches' own new code (Thm4/, Cor3/, Thm5/, Cor2G changes, ...).
# Exit 0 = no code hit; 1 = at least one code hit.
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
if [[ "${1:-}" == "--no-fetch" ]]; then shift; else git fetch -q origin 2>/dev/null; fi
(( $# )) || { echo "usage: $0 [--no-fetch] <name>..."; exit 2; }
# ALL remote lean/* branches at their current tips (manager condition 12-09), except this pod's own branch.
REFS=(origin/main)
while read -r r; do [[ "$r" == origin/lean/p1b-thm12 ]] || REFS+=("$r"); done < <(git for-each-ref --format='%(refname:short)' refs/remotes/origin/lean/)
echo "refs checked ($(date -Is)):"; for r in "${REFS[@]}"; do echo "  $r $(git rev-parse --short=12 "$r")"; done
PATS=(); for n in "$@"; do PATS+=(-e "$n"); done
TMP="$(mktemp)"; trap 'rm -f "$TMP"' EXIT
for r in "${REFS[@]}"; do
  git grep -n -w -F "${PATS[@]}" "$r" -- 'Lean/SmcBvs' 'Lean/SmcBvs.lean' ':!Lean/SmcBvs/Dist' ':!Lean/SmcBvs/ThmD' \
    ':!Lean/SmcBvs/ThmS' ':!Lean/SmcBvs/Frame' ':!Lean/SmcBvs/Design/B2.lean' ':!Lean/SmcBvs/Design/BR.lean' 2>/dev/null >> "$TMP"
done
python - "$TMP" "$@" <<'PY'
import re, sys, io
path, names = sys.argv[1], sys.argv[2:]
code, doc = {}, {}
for line in io.open(path, encoding='utf-8', errors='replace'):
    m = re.match(r'([^:]+:[^:]+):(\d+):(.*)$', line.rstrip('\n'))
    if not m: continue
    where, ln, text = m.group(1), m.group(2), m.group(3)
    stripped = re.sub(r'`[^`]*`', '', text)          # drop `backtick` spans
    stripped = re.sub(r'--.*$', '', stripped)        # drop line comments
    is_comment = re.match(r'\s*(/-|\*|>|-/|#|\|)', text) is not None
    for n in names:
        if re.search(r'(?<![\w.\'])' + re.escape(n) + r"(?![\w'])", text) is None and re.search(r'\b' + re.escape(n) + r'\b', text) is None:
            continue
        live = (not is_comment) and re.search(r'(?<![\w\'])' + re.escape(n) + r"(?![\w'])", stripped) is not None
        (code if live else doc).setdefault(n, []).append(f"{where}:{ln}: {text.strip()[:170]}")
for n in names:
    if n in code:
        print(f"CODE HIT {n}: {len(code[n])} line(s)")
        for l in code[n][:6]: print("    " + l)
    elif n in doc:
        print(f"doc-only {n}: {len(doc[n])} mention(s), e.g. {doc[n][0][:150]}")
print("RESULT: " + ("CODE HITS for: " + " ".join(sorted(code)) + "  (keep these names)" if code else "no live-consumer code hit for any of the %d names" % len(names)))
sys.exit(1 if code else 0)
PY
