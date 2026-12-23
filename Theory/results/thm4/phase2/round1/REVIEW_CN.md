Overall: The proof is mathematically sound and self-contained, keeps §1.2 and all twelve ledger rows word-for-word identical to the approved Phase 1 text, and requires no return to Phase 1—(M4) is a valid reading of I1–I2 and O5 needs no new citations—with only one important closing item (updating citation V1 to match `phase2/round1/CITE_VERIFY.md` and tightening Lemma 1(b)) plus two minor technical polishes.

## Summary of brief checks

1. **Statement and assumptions unchanged:** Verified character-for-character against `phase1/round2/MERGED.md` and `Theory_work/LEDGER.md` (`ae50b15d`). §1.2 and all twelve ledger rows (`L-11`–`L-15`, `L-17`, `L-22`–`L-27`) in §2.1 are verbatim identical. §1.1 changes only the two pointers to §1.3. §1.3 faithfully supplies the explicit formulas from `THM4.md` §1.1 without altering any assumption or claim.
2. **Correctness:** Checked every step of Lemmas P and 0–12, Parts 1–5 (including Lemma 9, the pooled evidence tails, Lemma 10, the Slutsky-at-CF-level step, and Lemma 11), random calibration (§3.12), guarded delivery (§3.13), and the worst-case claims (§3.14). No mathematical error or counterexample was found. Lemma 11 cleanly establishes the Gaussian limit (including singular and zero $\Sigma$) without invoking Lévy's continuity theorem or dominated convergence.
3. **Boundary cases:** Verified $N=1$, $T=1$, $R=1$, $M_n=1$, $p=1$ (with $n=3$), $L=0$, $\varepsilon_B=1$, $\Sigma=0$, tied HPM, and $\mathrm{PIP}_j=1/2$; all hold (one trivial $M=1$ note for Claim 2 in CN-3).
4. **Open point O1 (is (M4) a reading of I1–I2 or a new assumption?):** **A reading of rows I1–I2, not a new assumption** (no return to Phase 1 needed). Row I1 already specifies exact "cumulative sums and comparisons" on the uniform stream of I2, which is the standard inverse-CDF / threshold-comparison realization of discrete draws (and matches the v3 code). Because the probabilities in S1 and S3 are continuous in the grid $\xi\in\mathsf G_T$ and those of Lemma 0 do not depend on $\xi$, Borel dependence of each draw on $(\xi,u)$ follows immediately from that realization. See CN-2 for a minor technical tightening of how (M2)/(M4) state Borel measurability in the uniforms and entry counts.
5. **Open point O5 (do any listed standard facts need a citation?):** **No.** Markov's and Cauchy–Schwarz inequalities, countable additivity / union bound, Taylor's formula with remainder, convexity of the exponential, the definition of conditional expectation, elementary integrals of continuous functions with Gaussian decay, and the basic multivariate normal properties (g1)–(g2) (including orthogonal diagonalisation of symmetric positive semidefinite matrices) are standard undergraduate/foundational facts and need no external citation. The sole external citation required by the proof is V1 (Durrett Theorems 1.7.1–1.7.2 for Lemma 1(b), addressed in CN-1).

---

## CN-1 `[important]` — Update V1 (Fubini) to match `phase2/round1/CITE_VERIFY.md`, cite Theorem 1.7.1 for the product law, and restrict Lemma 1(b) to bounded $g$

- **Location:** `MERGED.md` §3.3 Lemma 1(b) (lines 186, 193), §5 O4 (line 519), §6 V1 (lines 525–529).
- **Problem:** Three discrepancies remain between `MERGED.md` and `phase2/round1/CITE_VERIFY.md`:
  1. §5 O4 and §6 still mark V1 unverified ("not usable until verified", "from memory") and cite `pp. 36–38` of Durrett (5th ed.). `phase2/round1/CITE_VERIFY.md` verified V1 in Durrett's open author PDF (Version 5, Jan. 11, 2019; Cambridge print pagination not checked) and corrected the location to **Theorem 1.7.2, p. 38 (statement) and pp. 39–40 (proof)** (Section 1.7 opens on p. 37).
  2. Lemma 1(b) is stated for $g$ "nonnegative or bounded" and concludes $\mathbb E[g(X,Y)\mid X]=\bar g(X)$ a.s., whereas Durrett defines conditional expectation for integrable variables (Example 4.1.7, pp. 209–210, flagged in `CITE_VERIFY.md` limit (1)). Every application of Lemma 1(b) in §3.12 uses a **bounded** integrand $g$ (indicators, $W_\ast\in(0,M_n]$, $W_r\widehat{\mathrm{PIP}}_{r,j}\in[0,M_n]$, $(W_\ast-1)^2\le M_n^2$, and $\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\in[-1,1]$, where $M_n$ depends only on the data and not on the calibration).
  3. Lemma 1(b)'s proof invokes "the product of the laws $P_X\otimes P_Y$ of the independent pair" on general measurable spaces without justifying it. (`CITE_VERIFY.md` V1b cites Theorem 2.1.11, which is stated only for real-valued variables, whereas in §3.12 the streams $U=(U^1,\dots,U^R)$ lie in the infinite product $([0,1)^{\mathbb N})^R$.) On general measurable spaces, $P_{(X,Y)}=P_X\otimes P_Y$ follows in one line from **Theorem 1.7.1** (p. 38, uniqueness of product measure, already quoted in `CITE_VERIFY.md` line 19), since $\mathbb P((X,Y)\in A\times B)=P_X(A)P_Y(B)$ on measurable rectangles.
- **Why it matters:** Under `Docs/HQ/THEORY_PROTOCOL.md` (Phase 2 Safe stop), every imported result must be a verified citation with accurate theorem/page references and matching hypotheses. Leaving V1 marked unverified with wrong page numbers, an unstated uniqueness step for $P_X\otimes P_Y$ on infinite product spaces, and an unused non-integrable case blocks Phase 2 sign-off.
- **Concrete fix:**
  1. In §5 O4 and §6, mark V1 **VERIFIED (`phase2/round1/CITE_VERIFY.md`)**, citing Durrett, *Probability: Theory and Examples*, 5th edition (author's open PDF, Version 5, Jan. 11, 2019; Cambridge pagination not checked), **Theorems 1.7.1 and 1.7.2 (pp. 38–40)** (and optionally **Example 4.1.7, pp. 209–210**), and drop the "from memory" caveat and the unverified Billingsley alternative.
  2. Restrict Lemma 1(b) to **bounded** jointly measurable $g$ (and note in §3.12 line 453 that $M_n$ depends on the data only, so every integrand in Parts 1–4 is uniformly bounded).
  3. Add one sentence in Lemma 1(b)'s proof justifying $P_{(X,Y)}=P_X\otimes P_Y$ for independent $(X,Y)$ on general measurable spaces via uniqueness of product measure (Theorem 1.7.1) applied to rectangles $A\times B$.

---

## CN-2 `[minor]` — Minor measurability and padding gaps in (M2), (M4), Lemma 1(c), and Lemma 12

- **Location:** `MERGED.md` §2.2 (M2), (M4) (lines 149, 151); §3.3 Lemma 1(c) (lines 187, 195–197); §3.12 Lemma 12 (line 451).
- **Problem:** Three small formal gaps appear between §2.2 and Lemmas 1(c) and 12:
  1. Lemma 1(c) writes $Y_1,\dots,Y_\kappa$ as though the number of elementary draws $\kappa$ were fixed, although $\kappa$ is random (e.g., uniform/neighbour swaps skip draws when $|S|\in\{0,p\}$, $S=\emptyset$, or $N(j)\setminus S=\emptyset$), and the kind of draw $i$ (selecting which $\varrho$ applies) also depends on $Y_1,\dots,Y_{i-1}$. Lemma 12 (line 451) already fixes the random-count point by padding up to a deterministic bound with a dummy value, whereas Lemma 1(c) does not.
  2. Applying Lemma 1(a) in Lemma 1(c) (line 196) requires $\{u\in[0,1)^{\bar\nu}:\varrho(x,c,u)=y\}$ to be a **Borel** set, and $\{\tau_i=n\}\in\mathcal G_n$ requires the entry count of draw $i-1$ to be Borel in the entries read so far. Yet (M2) omits Borel measurability in $u$, while (M4) claims "This is used only in §3.12."
  3. Lemma 12 (line 451) concludes that the number of entries read by draw $i$ is a Borel function of $(\xi,U)$ "by (M4)", although (M4) mentions only $\varrho$ and not the entry count.
- **Why it matters:** These are routine technicalities, and every elementary draw of Lemma 0, S1, and S3 in fact reads a fixed number of uniforms determined by its kind and input (1 per categorical/choice/acceptance draw, $m_\ast-1$ for Fisher–Yates), independent of $\xi$. Making them explicit closes the proof of Lemmas 1(c) and 12 cleanly with no new assumption.
- **Concrete fix:**
  1. In (M2), state that for each draw kind and input $x$, $\varrho(x,c,\cdot)$ and the number of entries read are Borel in the uniform entries (noting that each elementary draw of Lemma 0, S1, and S3 reads a fixed number of entries given its kind and input, at most $\bar\nu$).
  2. In (M4), note that the entry count is also Borel in $(\xi,u)$ (indeed independent of $\xi$).
  3. In Lemma 1(c), pad $Y_1,\dots,Y_\kappa$ up to the deterministic bound $\bar\kappa$ with a fixed dummy outcome of probability $1$ (matching Lemma 12), and bundle the draw kind into $x_i$ (or sum over both kind and input).

---

## CN-3 `[minor]` — Completeness polishes in §3.12 (bias bound and $R$-island event) and §3.14 (Claim 2 at $M=1$)

- **Location:** `MERGED.md` §3.12 **Parts 1–4** (line 453) and §3.14 **Claim 2** (line 485).
- **Problem:**
  1. §3.12 **Parts 1–4** summarizes every fixed-calibration statement as $\mathbb E\,g(c,U)=\beta(c)$ or $\mathbb E\,g(c,U)\le\beta(c)$ and illustrates probabilities and variances, but does not mention the two-sided bias bound $\lvert\mathbb E[\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j]\rvert\le\beta(c)$ (and its pooled version) or the $R$-island intersection event ("no draw from $\pi_0$ of *any* island equals $S$") for Part 4 with independent islands.
  2. §3.14 **Claim 2** states and proves $\mathbb P(W\le a)\ge1-N(1-a)/(M-a)$ for $M>1$, whereas §1.2 **Worst case** allows $M_n\ge1$ (unlike Claim 1, which explicitly handles $M=1$ on line 483).
- **Why it matters:** Minor completeness polishes so every clause of Parts 1–4 and every boundary value of $M_n$ is explicitly covered.
- **Concrete fix:**
  1. In §3.12 line 453, note that the bias bound is the pair of bounded-integrand inequalities $\pm\mathbb E\,g(c,U)\le\beta(c)$ for $g=\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j$ (and pooled), and write "of an island (or of any island, for independent islands)" for Part 4.
  2. In §3.14 line 485, add: "For $M=1$, constant weights $w\equiv1$ give $\mathbb P(W\le a)=0\ge1-N=1-N(1-a)/(1-a)$."
