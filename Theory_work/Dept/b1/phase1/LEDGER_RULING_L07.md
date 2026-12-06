# B1: ledger ruling on the users cells (L-07 and the "(B1, proposed)" label)

Judge, 2026-12-06. Checked against `Theory_work/LEDGER.md` on main `7eb13d69` and `PROPOSAL_FINAL.md` (dept/theory-b1 `a3de4ee1`). Both changes are in the "Theorems using it" column only. No "Exact statement", Test, Evidence or Status changes, so no theorem is marked REVISIT.

## 1. L-07, "Theorems using it": ACCEPT WITH TEXT, write now

The advisers are right. The present cell says "(b) in Part I" and omits that Part I(ii) uses A7′(a) itself when $\varkappa=1$ (statement, §3: "A7′$^\varkappa$(a) for the candidate problem (A7′(a) itself when $\varkappa=1$)"; §5.4, row "cand. A7′"). With $\varkappa>1$ the floor of Part I is L-31.

The content is that of §6.2 (my D-5). Inside the cell I use commas, not a semicolon, because the cell separates theorems by semicolons.

**L-07, Theorems using it** (whole cell; only the Corollary 2G entry changes):

> Thm S(a) (inclusion) ✓ for (a), per strong $j$ for (b); Thm S(b), Cor S1 ✓ (both parts); Cor M1 (many candidates) cand. (selection) for (a) and (b); Theorem 5 (phase 1, proposed); Corollary 3 (phase 1, proposed): (II-b), cand., (a) and (b); Corollary 2G (B1, proposed): cand., (a) and (b) in Part II, (b) in Part I, and (a) in Part I when $\varkappa=1$ (L-31 when $\varkappa>1$)

`PROPOSAL_FINAL.md` §6.2 needs no edit: it already says the same thing.

## 2. "(B1, proposed)" in the users cells: STAYS until phase 2 ends

Rows concerned: L-03 … L-07, L-10, L-28 … L-33, L-43. (L-01, L-02, L-08 and L-09 do not list Corollary 2G; nothing is added there.)

Reasons:

- **The ledger's own usage.** In this column "✓" marks a theorem that is proved and checked, and "proposed" marks a statement that is not yet proved. Theorem 5's phase 1 was signed on 2026-12-06 and its 28 cells still read "Theorem 5 (phase 1, proposed)". A different label for B1 alone would make the column inconsistent.
- **What the signature fixes.** The phase-1 signature approves the statement and its assumptions. It does not make the corollary proved, and a reader of the cell should not take it as proved.
- **Where the signature is recorded.** In the change log (line below) and in the Status cells, which are already plain "passed".

**At the end of phase 2** (proof checked and signed), by the phase-2 ruling, each entry "Corollary 2G … (B1, proposed)" becomes:

> Corollary 2G … ✓

with the part and use qualifiers unchanged (for example "Corollary 2G Part II ✓"; in L-07, "Corollary 2G ✓: cand., (a) and (b) in Part II, (b) in Part I, and (a) in Part I when $\varkappa=1$ (L-31 when $\varkappa>1$)").

If the manager wants the signature visible in the column for every theorem, that is a ledger-wide convention to set once for Theorem 5, Corollary 3 and Corollary 2G together; it is not a B1 ruling.

## Change-log line

> 2026-12-06: B1 judge, ledger ruling after the phase-1 signature (dept/theory-b1 ‹commit›): L-07 users cell, Corollary 2G entry completed ("(a) in Part I when ϰ=1 (L-31 when ϰ>1)"; users column only, no row text change, no REVISIT). B1 phase 1 signed by HQ under owner delegation (dept/theory-b1 a3de4ee1); the label "(B1, proposed)" stays in the users cells until phase 2 is signed, as for Theorem 5.

‹commit› is the commit that adds this file.
