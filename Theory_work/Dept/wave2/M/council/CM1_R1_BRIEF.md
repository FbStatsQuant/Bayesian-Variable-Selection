# Proof Council: round CM1-R1 brief (Wave 2 Lead-M: Thm M and Cor M1), 2026-11-28

You are one of the same three council seats as in round R1: Opus 5.5, Sol 6.2 and Gemini 4 Neon, all at effort high.
**You review and score only. You never edit any file except your own review file.** Do not commit; Lead-M commits your
file. Do not check out, switch or reset branches; read other revisions with `git show <rev>:<path>` and
`git diff <a> <b> -- <path>`.

**POLICIES §14 (mandatory, every seat):** NEVER delete files; NEVER write or redirect outside the worktree
`/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-37d3aa6e-1e1fe82fc836ac9d`; scratch goes in
`<worktree>/.rc_tmp/leadM/`. No `/tmp`, no TMPDIR changes.

## Why this round exists
Owner's rule (2026-11-28): every change to proof text is scored by a council; no exceptions. Round R1 reviewed
PROOF.md v0.3 at `2b76d181`. Three later changes were merged without a council score:

| Step | Range | What changed |
|---|---|---|
| R1 fixes (v1.0) | `2b76d181` → `5a0890e4` | the adopted R1 findings and R1 housekeeping (`council/RESPONSE_R1.md`, `FIX_LOG.md` rows R1) |
| Pin update (v1.1) | `5a0890e4` → `268c0355` | Thm D v1.0, Thm S PROOF@0.3, L-HELL@1.0, L-POST@1.0 pinned; status split |
| Cor M1(ii) update (v1.2) | `268c0355` → `<HEAD>` | Thm S is now DEFINITIVE (PROOF@0.4 at `dept/theory` `6d130fde`): Thm S re-pinned, L-POST@1.0 re-pinned and L-RAND@1.0 (U) pinned; Thm D v1.0 re-pinned at `dept/theory` `a5349603` (Lead-D's D-R3 merge); status taken from a final status line (§11 item 5); §10 Cor M1 row; one addendum line in `council/RESPONSE_R1.md`. Drafted jointly by Lead-M, Fable and Astra (`FIX_LOG.md` row CM1) |

`<HEAD>` is the commit named in your dispatch message (the commit that adds this brief). The item under review is the diff `2b76d181` → `<HEAD>` on branch `dept/theory-w2-M`, restricted to
`Theory_work/Dept/wave2/M/`:
`git diff 2b76d181 <HEAD> -- Theory_work/Dept/wave2/M/PROOF.md` (and `FIX_LOG.md`, `council/RESPONSE_R1.md`).
The statements are **locked** (`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`, LOCK v1.0.1 = f47c99eb) and are not
under review.

## Part (A): FIX-ONLY verification of the R1 fixes
For each item below, say whether the fix in `2b76d181` → `5a0890e4` resolves the R1 finding as the Manager adopted it
(`council/R1_TRIAGE.md`, `council/RESPONSE_R1.md`; the findings are in `council/R1_OPUS.md`, `R1_SOL.md`, `R1_NEON.md`):
**RESOLVED**, **PARTIAL** or **NOT RESOLVED**, with one line of evidence (file:line).

| # | R1 item | Where fixed |
|---|---|---|
| A1 | SOL-1 (T-24 route wording; Manager's S-4 ruling: "N/A on this route (A-2 not needed)") | §9 T-24; §11 item 1 |
| A2 | SOL-2 = NEON-2 (IG moments are not axiom G1) | §6 Lean note; §10 row §6 |
| A3 | SOL-2 = NEON-1 (P6 registered in O-form) | §4 Lean note; §10 row Lemma L; §0a LIL cell |
| A4 | SOL-3 (registry rows 11 vs 483) | §0a L-SCORE(1) status cell |
| A5 | OPUS-1 (L-POST was a draft: SL0 primary, L-POST restatement) | §0a L-POST row; §7 Step 3; §11 item 3 |
| A6 | OPUS-3 ($P^*$ vs the candidate law) | §8.1 R-M1(d) |
| A7 | NEON-3 (`lem:spec`(a) missing from the quote) | §0a L-SCORE(1) row |
| A8 | R1 housekeeping H1–H3 and status words (Lead-D interface confirmation in §8.3 and (I-3); L-HELL citation; FB-3 wording in §5 after (5.2); T-18) | as listed in `council/RESPONSE_R1.md` |

OPUS-2 was DECLINED by the Manager and is out of scope. This part is fix-only: raise a new issue only if a fix
introduced a regression, or if you see a fatal error.

## Part (B): review of the pin update v1.1 and the Cor M1(ii) update v1.2
These two steps change no proof step; they change pins, status words and the check record. Check:
1. **Pins.** Every file, commit and LF sha16 cited in §0a rows L-HELL, L-POST, Thm D, Thm S, in §9 T-24, and in §11
   items 1, 3, 4 matches `origin/dept/theory` (LF sha16 = first 16 hex of sha-256 after CRLF→LF:
   `git show <rev>:<path> | python3 -c "import sys,hashlib;print(hashlib.sha256(sys.stdin.buffer.read().replace(b'\r\n',b'\n')).hexdigest()[:16])"`).
2. **Status words (T-18).** Is each status claim supported by its check record? Thm S DEFINITIVE: final status line of
   `Theory_work/Dept/wave2/S/PROOF.md` §8. Thm D DEFINITIVE: header and the check-record line (l.478) of `Theory_work/Dept/wave2/D/PROOF.md` at `a5349603`. Is the "PROMISING until … DEFINITIVE thereafter" form right, with every sentence true both before and after a PASS (after a PASS the only edit allowed is the final status line of §11 item 5)? Is the
   header's "check coverage, by commit" accurate? Is it right that Cor M1(i) and (ii) are capped by Thm D and Thm S and
   become DEFINITIVE with them?
3. **Interfaces.** Does Cor M1(ii) still consume Thm S(a), (b) exactly as locked (note 5 thresholds), with (I-1)–(I-3)
   of §8.3 unchanged by Thm S PROOF@0.4 (which adds Step 6, the note (7) expectation form, not used by Cor M1)? Is the
   T-24 row right that the route is L-RAND (U)? Is the §10 Cor M1 row right?
4. **No silent proof change.** Confirm that `5a0890e4` → `<HEAD>` changes no mathematical step of Thm M or Cor M1.

## Output (required format)
Write exactly one file, `Theory_work/Dept/wave2/M/council/CM1_R1_<SEAT>.md`, `<SEAT>` = `OPUS`, `SOL` or `NEON`:

```
# Proof Council CM1-R1 — <SEAT> (<model>, high)
Commit reviewed: <hash>
SCORE_THM_M:  x.x / 10   (bar 8.5)
SCORE_COR_M1: x.x / 10   (bar 8.5)
DEFINITIVE-ready (Thm M / Cor M1(i) / Cor M1(ii)): yes / no, each
BLOCKING findings: <count>      Regressions: <count>

## Part (A): R1 fixes
| # | R1 item | RESOLVED / PARTIAL / NOT RESOLVED | Evidence (file:line) |
|---|---|---|---|

## Part (B): findings
| ID | Severity | Location (file:line or §) | Finding | Exact old → new text |
|---|---|---|---|---|
| <SEAT>-CM1-1 | BLOCKING / NON-BLOCKING | ... | ... | ... |

## What would raise each score to the bar (if below it)
```

Use BLOCKING only for a mathematical error or gap, a wrong pin or sha that a step relies on, a status word its check
record does not support, a regression, or an inconsistent check record. Everything else is NON-BLOCKING. The owner's
rule is practical: no nitpicking and no added generality or machinery without a real need. For every finding give the
exact old → new text. Your final chat message gives only the two scores, the three DEFINITIVE-ready verdicts, the
blocking and regression counts, and the file path.
