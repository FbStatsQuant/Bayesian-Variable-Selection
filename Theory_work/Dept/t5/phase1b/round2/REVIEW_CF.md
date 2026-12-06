Overall: all five approved items J1-1 to J1-5 are fixed as ruled, the texts of rows L-34 to L-42 are verbatim, and I found no new issue that breaks a theorem.

# Theorem 5, phase 1 restart, round 2: fix-check by Council-Fable (CF)

Checked: `round2/MERGED.md` at `dept/theory-t5` d14f7faa, against `round1/JUDGE_RULINGS.md` ("Required fixes", "N5-d",
"Ledger rulings") and `Theory_work/LEDGER.md` at main 94038817. Not read: the round-2 drafts, other reviews.

## Fix-check

| J1 item | Result | Reason (location) |
|---|---|---|
| **J1-1** N5-d: two definition rows, label, release gate | **FIXED** | Row N5-d is gone; N5-d1 (L-37) and N5-d2 (L-38) carry the ruled texts, the tag "NEW, Route F, definition of the augmented method" and the conformance cell "No: not implemented at `method-v3.1.1-listpip`." (§3.2). Shipped and augmented method defined, with the sentence on which result is about which (§1). The label is printed verbatim with C2(ii) and with SP-1 (§2.2, §2.4). RG-5 is its own section, outside the ledger, with the six items, the four checks and all six additions (§7). The carrying options and the pending-status wording are deleted (§6.1; no occurrence left in the file). Use maps say N5-d1 for C2(ii) and N5-d2 for SP-1 (§3.1, §4.6, §4.7, closing list of §4.8). |
| **J1-2** definitions exact and total | **FIXED** | Candidates: the list $\mathcal C_H$ of N5-d1, fixed before any score of check (H); "of the data and of the run's outputs at the time it runs" (§2.2, L-37). Path length $K=\min(p,\lfloor n/2\rfloor)$, at most $K(K+1)/2$ models, and SP-1 states that it needs $K\ge\min(p,k'_{\rm fix})$ (§2.4). $\tau_j(F)$ replaces the $\lvert t\rvert$-statistic in the definition, in §4.7 and in RG-5; the $\lvert t\rvert$-statistic is mentioned only to say that $\tau_j$ gives its order. Prefixes of lengths $1,\dots,k$. Eligibility exact under (I1), numerical rule in RG-5. I checked the totality paragraph: eligibility gives a positive definite $G_F$, the two forms of $\tau_j$ agree, and on $y=x_1$ every step and every order is defined. |
| **J1-3** Theorem C2 split over tested candidates | **FIXED** | Check (H) and Theorem C2 (i), (i′), (ii) and the converse are the ruled texts, word for word (§2.2). Only (ii) carries the label. Old note (ii) is deleted, notes (iii) to (v) attach to (ii). §4.6 is split the same way, and the use map says that Lemma C and C2(i) use no A5, no (IN) and no engine row, C2(i′) adds N5-f, C2(ii) adds N5-d1, (IN), L-26 (§3.1). |
| **J1-4** probability forms | **FIXED** | The two sentences are in the launch convention (§1). The display of Corollary S and its $K_\varepsilon r_n$ form are the ruled text (§2.4), and §4.7 proves that form. The reading of T(1) is the ruled sentence (§2.1). No sentence of the form "with probability tending to one, a run output is right" is left: the remaining uses of the phrase are data events (Lemma D, Lemma C, the good event, the counterexample, retention of one column). |
| **J1-5** sharpness claims | **FIXED** | §0(a), note (i) of C2 (verbatim), the last row of the reconciliation table (§4.5) and the paragraph after the counterexample (§5) carry the ruled texts. "Cannot be lowered", "cannot be dropped" and "the term $\sqrt2$ is exact" no longer occur. The constant of the statement is $\sqrt{2u}+\sqrt2$. |

FIXED: 5. NOT FIXED: 0.

## Ledger texts L-34 to L-42

**Verbatim: confirmed for all nine rows.** I compared the "Exact statement" and the "Test" cell of each row in the
ledger at main 94038817 with §3.2 and §3.3 of `MERGED.md` by exact string match (white space and the table escape of
"|" aside). All eighteen texts match. The statuses printed in the file are those of the ledger (L-34, L-35, L-36,
L-39, L-41 passed; L-42 passed, removed if PathSearch is dropped; L-37, L-38 accepted, pending J1-1, J1-2 and D-1;
L-40 accepted, pending J1-3). The ledger texts also equal the texts of the rulings; the Test of L-38 differs from
that of N5-d1 only by the ruled substitution "Corollary S, case SP-1".

## L-40 code lines

CONFIRMED / NOT CONFIRMED is for seats CA and CN. For the record, my round-1 read stands and I re-checked it at
d14f7faa (no diff in `Scripts/SMC_BVS/core` from the tag): `cpp/v3_engine.h:394–399`, `:407–415`, `:97`;
`cpp/v3_core.cpp:456, 476`.

## Additions beyond the rulings

The merge adds a few sentences that the rulings did not dictate: check (H) fixes its candidates after the applicable
searches; duplicate entries are one candidate; the test adds no newly scored model to the list; data-only events keep
their data-law meaning under the launch convention; the reading of T(2) as error events; in (i′), no claim for a
search that stops at its move limit. I checked each. None changes a statement and none conflicts with a row text.

## Remarks

None. No NOT FIXED item and no new theorem-breaking issue.
