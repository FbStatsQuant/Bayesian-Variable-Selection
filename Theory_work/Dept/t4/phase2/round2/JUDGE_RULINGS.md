IMPORTANT: 0  NITPICK: 0

# Theorem 4, phase 2, round 2: judge rulings (Judge4)

All four approved issues are resolved. The council made no remark, and I found nothing that breaks the theorem.

Read in `phase2/round2/MERGED.md`: every section that changed since round 1 (§2.2, §3.3, §3.8 Lemma 9, §3.11 Lemma G and Lemma 11, §3.12, §3.14, §4–§6), and the unchanged sections I had not read in round 1 (§3.5, §3.6, §3.9, §3.10). Also `phase2/round2/CITE_VERIFY.md` and the three fix-checks. With round 1, I have now read the whole proof. Verbatim claims were checked by script.

## J2P table

| Item | Ruling | What I checked in `phase2/round2/MERGED.md` |
|---|---|---|
| J2P-1 Lemma 9, range of (3.9) | **RESOLVED** | (3.9) is stated for every $j\ge0$ and $0\le u<2/j$. The induction takes $0<u<2/(j+1)$, gets $w=u/(1-ju/2)<2$ and closes. Lemma 9(b) uses $j=T+1$, $u<2/(T+1)$; Lemma 9(c) uses $j=T$, $0\le u<2/T$. So the upper evidence tail of part 2 is proved for every $\delta>0$. The checks row has the ruled wording. |
| J2P-2 Reading (M2); Lemma 12 | **RESOLVED** | §2.2 opens with the ruled paragraph. (M2) says how a draw is made: categorical, one fresh entry, outcome $y$ with $C_{y-1}\le u<C_y$; none read if there is one outcome; the list of outcomes is fixed by kind and input and does not change with the calibration. So the count is a function of kind and input only (item (i)). (C1) law, (C2) Borel at a fixed calibration and (C3) Borel in the grid are derived; the continuity argument for (C3) is correct for S1, S3 and Lemma 0. (C4) bounds the number of draws. Lemma 12 is proved by induction from (M2)(i) and (C3); the sentence "by (M4); so is the number of entries it reads" is gone. Lemma 1(c) pads to $\bar\kappa$ and applies Lemma 1(a) to the Borel set $[C_{y-1},C_y)$. |
| J2P-3 Lemma 1(b) and its record | **RESOLVED** | Lemma 1(b) is stated for bounded $g$. The product law of the pair is obtained from the uniqueness in Durrett's Theorem 1.7.1, cited as V2; `phase2/round2/CITE_VERIFY.md` quotes the theorem (p. 38) and confirms it holds for arbitrary measurable spaces, so the sequence space is covered. Theorem 2.1.11 is no longer used. §3.12 states why every integrand is bounded. §6 has V1 as ruled; "from memory" and the Billingsley line are gone; O4 is closed. |
| J2P-4 Normal-law facts | **RESOLVED** | Route A. (G1) is cited as V3 (Durrett, Example 3.3.5, p. 126; quoted and VERIFIED in `phase2/round2/CITE_VERIFY.md`). I rechecked (G2) (substitution $t=s/\sigma$, then a product over coordinates), (G3) (characteristic function, $\operatorname{tr}\Gamma$, the Lipschitz bound) and (G4) (density of the smoothed limit and its Fourier formula); each exchange of integrals is by V1 with an explicit integrable bound. Lemma 11 Steps A–E use (G2)–(G4) only. The sentence on $\mathcal N_d(0,\Gamma+\sigma^2I)$ and the diagonalisation are deleted. §6 "Standard facts" is the ruled list; O5 is closed. |

**Nitpicks N1–N6 of round 1** were all made (checks row; "Parts 1–4" wording and the event of part 4; last paragraph of §3.14; $1+2J$ draws; padding; $M=1$ in Claim 2). None changes a claim.

**Theorem-breaking issues:** none. No remark needs a ruling.

One observation, no edit needed: Lemma G also uses $\int x_k\phi_d=0$ and $\int x_kx_l\phi_d=\mathbf 1\{k=l\}$. These are the first and second moments of the standard normal density and fall under the round-1 ruling on standard facts.

## The O1 reading

**It stands.** The condition I set (J2P-2) is met as made: (M2) fixes the mechanism in the terms of I1 and I2, and the former (M4) is now the derived statement (C3). It puts no condition on the data, on the laws of the algorithm or on the randomness, and it needs no ledger row. Nothing goes back to phase 1.

## Safe-stop checklist (phase 2)

| Condition (protocol "Safe stop", phase 2) | Holds? | Basis |
|---|---|---|
| The judge rules every approved issue resolved | **Yes** | J2P-1 … J2P-4 resolved (table above). |
| Every step is complete | **Yes** | I read the whole proof over the two rounds and checked the algebra of each bound of parts 1–4, the limit argument of part 5, the random-calibration argument, guarded delivery and the worst-case construction. I found no gap after the four fixes. |
| Every lemma is proved, an input from another theorem, or a verified citation | **Yes** | Proved in the file: Lemmas P, 0, 1(a), 1(c), 2–10, G (G2–G4), 11, 12. Verified citations, all Durrett (2019), author's Version 5: V1 Fubini (Theorem 1.7.2; `phase2/round1/CITE_VERIFY.md`), used in Lemma 1(b) and Lemma G; V2 product measure (Theorem 1.7.1; `phase2/round2/CITE_VERIFY.md`), used in Lemma 1(b); V3 normal characteristic function (Example 3.3.5; same record), used for (G1). Inputs from other theorems: none. "Citations to verify: None." |
| The statement is unchanged from phase 1 | **Yes** | §1.2 is identical to the approved text of `phase1/round2/MERGED.md` (script). §1.1 and §1.3 are identical to phase 2 round 1; §1.1 differs from the approved setting only in the two pointers ruled editorial in round 1. |
| The twelve ledger texts are verbatim | **Yes** | The twelve rows of §2.1 are identical to `Theory_work/LEDGER.md` at `ae50b15d` (script, 12 of 12). These rows are also unchanged between `ae50b15d` and the current main (`b30c0bd4`). |
| The Haiku ledger check is clean | Not yet run | After this ruling. |
| The owner signs | Pending | — |
| Pause conditions (cap; dispute on truth; failed empirical threshold) | **None holds** | Round 2 of at most 4; no dispute; no Empirical route. |

**Verdict.** The judge's conditions for a phase-2 safe stop hold. What remains is the Haiku ledger check and the owner's signature.

## For the owner at signature

1. **The reading in §2.2.** The proof reads rows I1–I2 as: every draw compares one fresh uniform with the cumulative sums of its stated probabilities. I ruled this a reading, not a new assumption (phase 2, round 1). It is used for the fixed-calibration product structure and, through (C3), for the paragraph "Random calibration".
2. **What the theorem is about.** The ideal algorithm: exact arithmetic (I1) and ideal random numbers (I2) are idealisations that the engine does not meet literally. This was approved in phase 1 and is unchanged.
3. **New mathematics.** Lemma 9 and the bounds that rest on it ($\varepsilon_B$, the two one-sided evidence tails, $E_2$, the bias bound) are proved in full in §3.8–§3.9. The numerical check at small sizes is not part of the proof.
4. **Citations.** The proof cites three results, all from Durrett's textbook, read in the author's open Version 5 of 11 January 2019; the Cambridge print pagination was not checked. Parts 1–4, part 5(a)–(c) at a fixed calibration, guarded delivery and the worst-case paragraph use no citation.
5. **Not read, not used.** The journal version of Marion, Mathews and Schmidler (DOI 10.1214/23-AOS2295). It supports rows S1 and S2 only, which stand on route F; no step of the proof uses it.
6. **Editorial change to approved text.** Two pointers in §1.1 now point to §1.3, which writes out the formulas that the approved text took from THM4.md. Ruled editorial in round 1.
7. **Outside the theorem.** The 1M engine, a run that enumerates $\Omega$, the list-renormalised inclusion probabilities and finite-precision error.
