# Corollary 3: REVISIT after the signature of Theorem 3 + Corollary 2 (citations only; lock v1.3): record of the edits

Applied 2026-12-07 by Prover-F of Theorem 3, on the order of the Theory Department manager. Ruling:
`Dept/t3/phase2/LS_V13_RULING.md`, §5 (`dept/theory-t3` `7ebb9c85`; judge of Theorem 3). The rule in the header of
`COR3.md` fires because the lock v1.3 changes Thm M and Cor M1. Paths are relative to `Theory_work/`.

**No statement, assumption or mathematics changes.** Four edits, all in the header or in the list of inputs, none
inside Part A. What Corollary 3 consumes did not change: Thm M(i)–(iii) is word for word the same, and the bound
$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$ of Cor M1(ii)(b) is the same sentence with the same starting
indices.

File: `Dept/cor3/COR3.md`. LF-normalised sha256, first 16 hex digits: `28735f034c7b0bff` before (main `b25e6f15`),
`1d03682126eda713` after. Line numbers are those of the file before the edits; the edits move no line.

## The four edits (old → new; nothing else)

**1. Status line (l.3).** After the sentence "**REVISIT after the signature of Theorem 1 (citations and pins only)
applied 2026-12-06: `Dept/cor3/REVISIT_T1.md`.**", added:

> **REVISIT after the signature of Theorem 3 + Corollary 2 (citations only; lock v1.3) applied 2026-12-07: `Dept/cor3/REVISIT_T3.md`.**

**2. l.11, the parenthesis after the path of [LS].**

Old:
> (v1.2; it differs from v1.1 only in Thm D and Cor M1(i), which gain the signed model-size clause)

New:
> (v1.3. v1.2 changed Thm D and Cor M1(i), which gained the signed model-size clause. v1.3 aligns Thm S, Thm M and Cor M1 with the signed Theorem 2 and the signed Theorem 3 + Corollary 2, `Dept/t3/THM3.md`. The parts this file consumes did not change: see "Inputs")

**3. l.19, "Inputs".**

Old:
> as locked at [LS] v1.2 (both unchanged from v1.1);

New:
> as locked at [LS] v1.3 and signed in `Dept/t3/THM3.md`. What this file consumes from them is unchanged from v1.1: Thm M(i)–(iii), word for word, and from Cor M1(ii)(b) the bound $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$ with its starting indices. Cor M1(ii)(b) now also has an expectation bound and a rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$, which this file does not use;

In the same sentence, old:
> and locked as Cor M1(i) in [LS] v1.2.

New:
> and locked as Cor M1(i) in [LS] v1.2, unchanged in v1.3.

**4. l.1152, "Inputs from other theorems".**

Old:
> As locked at [LS] v1.2 (unchanged from v1.1):

New:
> As locked at [LS] v1.3 and signed in `Dept/t3/THM3.md` (the parts consumed are unchanged from v1.1):

## Not edited

- Part A (the signed statement of Corollary 3).
- The pointers "[LS] Thm S note 5" and "the example of [LS] Cor M1(ii)". Both stay valid at the lock v1.3: Thm S
  keeps the label "(5)" on its paragraph "Meaning of $O_P$", and the $\sqrt2$ example stays under Cor M1, as note
  (12) (ruling, §4).

## Script check

- Each old text occurred exactly once in the file before its replacement (five replacements: edit 3 has two).
- The line diff of `COR3.md` against the committed file has exactly four hunks, at lines 3, 11, 19 and 1152, each
  of one line.
- Part A, from the heading "## A. Signed statement" to the heading "## B. Assumptions", is character-identical
  before and after.
- The numbers of occurrences of "[LS] Thm S note 5" and of "the example of [LS] Cor M1(ii)" are unchanged.
