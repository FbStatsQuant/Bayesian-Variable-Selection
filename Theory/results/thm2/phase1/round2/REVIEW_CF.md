Overall: all five required fixes J1-1 … J1-5 are made as ruled, the statement changes and ledger rulings are carried exactly, §2.2 equals the ledger on main, and I found no theorem-breaking issue.

# Theorem 2 + Corollary 1, phase 1, round 2: fix-check by Council-Fable2 (CF)

Reviewed: `round2/MERGED.md` at dept/theory-t2 `b4bce538`, against `round1/JUDGE_RULINGS.md` (Required fixes, Statement changes, Ledger rulings) and the ledger at main `91f0a385`. Opened again for the new pointers: [PF] Step 6, [T03R] §2 and §4–§6, `W3-POST2/lemmas/C_expectation.md`, `e4_bounded_signal.tsv`, `EXPERIMENT_PLAN.md` §2.1–§2.3, `DECISIONS.md` D-10 and H-1. Not read: the round-2 drafts and the other reviews.

## Required fixes

| J1 item | Result | Reason (location) |
|---|---|---|
| **J1-1** Literature record of L-07(b) by regime; §2.3, §4.2, §6 match `CITE_VERIFY.md` | FIXED | All eight sub-items are in place. Two regimes with the inequality $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$ (§2.3 L-07(b)(i); §4.2, first bullet). Narisetty–He Remark 5 is gone from §2.3 and §4.2, and §6 row 3 says it is an $\ell_2$ statement and not cited. Item 6 is core, and the list reads "L-07(b): 4, 5, 6, 7; item 3 for the two-term rate" (§6). Rossell's (9) is printed with $\gg$ (§4.2). The necessity sentence has its four qualifiers (§2.3). Item 18 is out of §4.2 and its §6 row has the constant $2-\delta$ and $k\to\infty$. Item 14: §2.2.3, and Corollary 2 is moved to "stronger in rate (not of the same form)" with its three conditions. Item 12: *Statistica Sinica*. Item 1(d): "same type, not nested" (§2.3 L-04). Header and §6 say "All 18 items: VERIFIED", and §6 has a "Version read" column |
| **J1-2** Corollary 1 hypothesis: Literature route and ledger note | FIXED | Route Literature, core item 15(b), supporting item 2 (§2.1, last row; §2.3 "Cor 1 hypothesis"). Both precisions are stated: a fact about Song and Liang's proofs, and raw coefficients with fixed $\sigma^*$ against standardised $\underline b$. "Fundamental (it defines the corollary)" is deleted; one plain-English sentence remains. The tag is unchanged and Note 1 on L-07 is cited. §6 rows 2 and 15 carry the new roles |
| **J1-3** Exact use map of §3.1 | FIXED | Row A7′(b) has the judge's sentence and the two added sentences on rivals with more than $j_0$ nulls and models above $m^\sharp_n$. Row A7′(a) limits (B2), (C3), (C6)(b), (C7) to at most $j_0$ nulls and adds the use at $J=\emptyset$ in the size tail ([T03R] l.76–97). A4 is two rows, and "only" covers the sub-Gaussian clause alone. Every row lists [PF] Step 6. I opened the new pointers and they are right: [PF] l.197–205, 206–208, 209–214; [ER] l.17–39, 35–36, 49–53; [T03R] l.176, 190, 192, 201 |
| **J1-4** Statement text of §1.1–§1.5 | FIXED | "Defined posterior" is defined (§1.1). The $J_n=\emptyset$ sentence of (a) and the whole of (b) are the judge's texts word for word (§1.2). The Markov sentence is note 7 with its onset; note 3 is the judge's text with the row condition and the $s_0=p$ or $s_0=K$ sentence; note 5 has the domain phrase; note 8 states what Corollary 1 inherits (§1.4). §1.3 is identical to round 1. §1.5 lists Δ0–Δ3, and §0 says four proposals and "two-sided … at rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$" |
| **J1-5** Exact scope record of §0 and §4.5 | FIXED | "Just above the necessary side $\sqrt2$" is deleted and the Reading sentence is the judge's. The S2 bullet uses the two real pairings $(50,5)$ and $(100,10)$ with 43.2 and 38.3, shortfall at least 39 and 49, $c_{\max}\le2.61$ and $2.56$; I recomputed them from the table (39.5, 49.4, 2.602, 2.552). "Part (a) is not reached either" covers S1, S2 and every cell of the $p\ge10^4$ plan with $c_{\max}\le1/t_{n,p}\le7.99$ (recomputed: 7.983 at $n=800$, $p=10^4$), and the provers cite where the plan states unit variances and $\sigma_*=1$ (`EXPERIMENT_PLAN.md` §2.1, §2.2; confirmed). §0 names S2 |

## Statement changes and ledger rulings

| Ruling | Result | Reason (location) |
|---|---|---|
| Δ0 ACCEPT, with N5 | Carried | §1.1 has "$n\ge3$" and the clause on the $n$-dimensional working likelihood; the rest of the bullet is unchanged |
| Δ1 ACCEPT | Carried | The constants block of §1.1 is identical to round 1 |
| Δ2 ACCEPT WITH TEXT | Carried | (b), note 3 and note 7 as ruled; the phase-2 checks are listed in §1.5 and O-1 |
| Δ3 ACCEPT WITH TEXT | Carried | §1.5, row Δ3, lists the four wording edits |
| Tags; O-4 not adopted; O-5 rejected | Carried | §2.1 has seven rows "uses", no NEW, no CHANGES; O-4 and O-5 record the rulings (§5) |
| Routes of the ledger rulings | Carried | §2.1 and §2.3 give Fundamental for L-01, L-03 and Literature for L-02, L-04, L-05, L-06, L-07(a), L-07(b); the Fundamental labels of L-02 and L-06 are removed (N10) |
| Owner note on Theorem 3 | Carried | §5, O-11 |

## §2.2 against the ledger

Confirmed. The seven texts of §2.2 (L-01 … L-07) equal the "Exact statement" cells of the ledger at main `91f0a385` character for character (compared by script), and §2.2 is identical to round 1. The ledger records L-01 … L-06 as passed and L-07 as pending J1-1 and J1-2, as the header of the proposal says.

## Remarks

None. No item is NOT FIXED and nothing theorem-breaking was found.

Three observations, none of which asks for a change to the proposal:
1. The proposal writes $c_{\max}\le7.71$ for S1 where the judge's text had $7.70$. The proposal is right: the largest value is $7.7038$.
2. The proposal writes $G\ge85$ at $p=10^6$ (the smallest value is $85.7$). Note 2 on ledger row L-07 says "at least … 86 at $p=10^6$"; the manager may want it to read 85.
3. The plan list in §4.5 does not name the optional MIS arm (rung A4, $p=10^4$). The bound holds there too: the effects are at most 1 in absolute value and the omitted variable only adds noise.
