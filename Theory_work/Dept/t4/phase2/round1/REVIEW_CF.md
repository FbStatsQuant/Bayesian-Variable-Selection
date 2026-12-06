Overall: The theorem and the twelve assumption rows are unchanged and I found no false step in parts 1–5, the random-calibration argument or guarded delivery, but the proof is not yet complete as written: Lemma 9(c) uses the bound (3.9) outside the range in which it is stated, and five smaller points (the normal-law facts, the Fubini record, the product law on a sequence space, the reading (M4), one wording) need a line each.

# Theorem 4, phase 2, round 1: review CF (Council-Fable4)

Read: `phase2/round1/MERGED.md` in full, `phase2/round1/CITE_VERIFY.md`, `phase1/round2/MERGED.md`, the ledger at `ae50b15d`. Not read: the drafts, other reviews.

## Check 1: statement and assumptions

- §1.2 (the theorem, with "Random calibration", "Guarded delivery", "Worst case", "Scope") is identical to the approved text, compared by script.
- §2.1: the twelve row texts are identical to `Theory_work/LEDGER.md` at `ae50b15d`, compared by script.
- §1.1 differs from the approved setting in exactly two places, both pointers: "(formulas: THM4.md §1.1, unchanged)" is now "(formulas: §1.3)", and "(THM4.md §1.1; the label is kept)" is now "(§1.3)". No claim changes. I flag it only because the brief asks for every change; see CF-6.

## Remarks

### CF-1 [important] Lemma 9(c) uses (3.9) outside its stated range, so the second tail of part 2 is not covered for large $\delta$

- **Location.** §3.8, Lemma 9, display (3.9) and the proof of (c); "Second and third tails of part 2", upper tail.
- **Problem.** (3.9) is stated and proved for $0\le u<2/k$ with $k=T+1$ and $j\le k$. The proof of (c) then says "(3.9) with $j=T$ and $u<2/T$". For $u\in[2/(T+1),2/T)$ this is outside the stated range. That range is used: the upper tail takes $\sigma=Tu/2=1-1/\sqrt{1+\delta}$, so $u\ge2/(T+1)$ exactly when $\delta\ge T(T+2)$.
- **Why it matters.** As written, the bound $\mathbb P(W_r\ge1+\delta)\le\exp\{-(2N/(TM_n))(\sqrt{1+\delta}-1)^2\}$ is proved only for $\delta<T(T+2)$, and so is its pooled form. The result is true; the gap is in the statement of (3.9), not in the mathematics.
- **Fix.** State (3.9) with its natural range: for every integer $j\ge1$, $\psi_+^{(j)}(u)\le u/(1-ju/2)$ for $0\le u<2/j$. The induction already written proves this: if the bound holds at level $j$ and $u<2/(j+1)$, then $w=u/(1-ju/2)<2$ and the step goes through. Then (b) uses $j=T+1$, $u<2/(T+1)$ and (c) uses $j=T$, $u<2/T$. Update the row "$u<2/k$ in Lemma 9" of §4 to match.

### CF-2 [minor] Open point O5: one standard fact needs a citation or a proof, the characteristic function of the normal law

- **Location.** §3.11, "(g1)", "(g2)", Lemma 11 Steps A, C, E; §5 O5; §6 "Standard facts used without citation".
- **Problem.** The elementary inequalities, Taylor's formula, convexity and the definition of conditional expectation need nothing. Two items in the list are not of that kind. (i) The third identity of (g1), $\sigma^{-d}\phi_d(x/\sigma)=(2\pi)^{-d}\int e^{-it\cdot x}e^{-\sigma^2\lvert t\rvert^2/2}dt$, is the Gaussian Fourier integral; "the one-dimensional Gaussian integral in each coordinate" does not prove it (it needs a contour shift or differentiation under the integral). (ii) (g2) asserts that $Y+\sigma G'$ has the density $u_\sigma$ and that $\mathbb Ee^{it\cdot Y}=e^{-t^\top\Gamma t/2}$; both rest on the same integral.
- **Why it matters.** The safe-stop rule asks that every lemma be proved, an input, or a verified citation. Lemma 11 was written to avoid citing Lévy's theorem, and now rests on an uncited fact of the same weight.
- **Fix.** One citation suffices: the characteristic function of the standard normal law, $\int e^{itx}\phi_1(x)\,dx=e^{-t^2/2}$ (from memory: Durrett, 5th edition, Section 3.3, the normal example; the verifier already has this book open and should confirm the number). Everything else follows inside the proof: (g1) by symmetry of the roles of $x$ and $t$ and scaling; $\mathbb Ee^{it\cdot Y}$ by applying it to $t^\top\Gamma^{1/2}G$; and the density of $Y+\sigma G'$ by writing $u_\sigma(y)=\mathbb E[\sigma^{-d}\phi_d((y-Y)/\sigma)]$ and exchanging the expectation with the $t$-integral by Fubini (V1, already verified). Say this in two lines after (g2). If the judge reads the safe-stop rule strictly, this item is required.

### CF-3 [minor] The Fubini record: §6 and O4 must be brought in line with `CITE_VERIFY.md`, and Lemma 1(b) should claim only what was verified

- **Location.** §3.3 Lemma 1(b); §5 O4; §6 V1; `phase2/round1/CITE_VERIFY.md`.
- **Problem.** (i) §6 still says "to verify; not usable until verified", gives pages 36–38 "from memory", and O4 says the paragraph is not closed. The verifier found Theorem 1.7.2 with the statement on p. 38 and the proof on pp. 39–40 of the author's Version 5 (11 January 2019), and marked it VERIFIED. (ii) Lemma 1(b) is stated for "nonnegative or bounded" $g$. The verifier notes that for a nonnegative $g$ with infinite mean the book's conditional expectation is not defined, and that the book's own statement of our lemma (Example 4.1.7) is for integrable $g$. Every use in §3.12 has a bounded $g$ (indicators, $W_\ast\le M_n$, $(W_\ast-1)^2\le M_n^2$, inclusion errors in $[-1,1]$).
- **Why it matters.** The citation record in the proof file must be the verified one.
- **Fix.** §6: "V1 VERIFIED (`phase2/round1/CITE_VERIFY.md`): Durrett (2019), author's Version 5, Theorem 1.7.2, statement p. 38, proof pp. 39–40; Theorem 1.7.1 for the product measure; Example 4.1.7 for the form of Lemma 1(b)". Delete the "from memory" caveat and the Billingsley line (not read). Close O4. State Lemma 1(b) for bounded $g$.

### CF-4 [minor] Lemma 1(b) is applied to streams in a sequence space; the product law of the pair was verified only for real-valued variables

- **Location.** §3.3 Lemma 1(b), first sentence of its proof; §3.12 Lemma 12 and "Parts 1–4"; `CITE_VERIFY.md` V1b.
- **Problem.** The proof says "the product of the laws $P_X\otimes P_Y$ of the independent pair" without argument. The verifier matched this to Theorem 2.1.11, which is for finitely many real-valued variables, and wrote that our streams live in $[0,1)^k$. In §3.12 the second element is $U\in([0,1)^{\mathbb N})^R$, and the number of entries read is not bounded over the calibrations.
- **Why it matters.** A small gap between the proof and its one citation, in the paragraph that the citation exists for.
- **Fix.** Either add one sentence to the proof of (b): "By independence $\mathbb P(X\in A,Y\in B)=P_X(A)P_Y(B)$ on rectangles, so the law of $(X,Y)$ is the product measure, which is unique (Durrett, Theorem 1.7.1)"; this holds on any measurable spaces. Or note in §3.12 that for fixed $(T,N,L)$ an island reads at most a fixed finite number of entries, and split on the countably many values of $(T,N,L)$ before applying (b), so that both elements are Euclidean.

### CF-5 [minor] Open point O1: (M4) is a reading, but §2.2 should say exactly what kind

- **Location.** §2.2 (M2), (M4); §5 O1; §3.12 Lemma 12.
- **My ruling on the question.** A reading, not a new assumption. It does not have to go back to phase 1.
- **Reason.** Rows I1–I5 and S1–S3 fix the law of every draw. Read as statements about laws only, they do not imply that the result is a jointly Borel function of the grid and the uniforms: one can realise the same law at each grid by maps that depend on the grid in a non-measurable way. So (M4) is not a logical consequence of the rows. But without it the outputs of a run with a random grid are not random variables, and the approved paragraph "Random calibration" speaks of their conditional laws. (M4) is therefore the well-posedness condition that this approved paragraph presupposes, not a restriction on the data, the algorithm or the randomness. It holds for every draw made by comparing uniforms with cumulative sums, the mechanism that I1 names, and the phase-1 conformance read found only such draws.
- **Problem with the text.** §2.2 says the reading "adds nothing to the rows". For (M1)–(M3) that is right. For (M4), and for the clause of (M2) that the result is a function $\varrho$ of at most $\bar\nu$ entries, it is more exact to say that they fix how a draw with the stated probabilities is realised.
- **Fix.** In §2.2 replace "It adds nothing to the rows" by "It adds no condition on the data, the algorithm's laws or the randomness. (M2) and (M4) fix the realisation of a draw (a Borel function of the grid and of the uniforms it reads), which the rows leave implicit and which the paragraph 'Random calibration' presupposes." Optional and useful: add to §3.12 that if the calibration takes countably many values, the conditional statements follow by conditioning on each value, with neither (M4) nor Fubini.

### CF-6 [minor] Two small points of wording

- **Location.** §2.2 (M2); header lines 5–7 and §5 O3.
- **Problem.** (i) (M2) lists "the three draws of one call of the backward sampler". Lemma 0 has three stages, but stages (ii) and (iii) make one draw per block, so a call makes up to $1+2J$ draws. Nothing breaks, because Lemma 1(c) needs only a fixed bound $\bar\nu$ and groups the draws of a call. (ii) The two pointer replacements in §1.1 are a change to approved text, even if only editorial.
- **Fix.** (i) "the draws of the three stages of one call of the backward sampler (at most $1+2J$)". (ii) No change to the file; the judge should record that the two replacements are accepted as editorial, so that the end-of-phase word-for-word check has a ruling to point to.

## Check 2 and 3: what I verified and found correct

- **Lemma P, Lemma 0, Lemma 1(a), (c), Lemma 2.** Positivity for rank-deficient $X_S$; the telescoping product; the stopping-index argument; the product over slots, also with interleaved terminal rounds.
- **Lemmas 3–6.** Reversibility of the four steps, including the capped Gibbs step and the zero-proposal case of the neighbour swap; the recording identity; $\zeta_T=1/M_n$; the martingale decomposition.
- **Part 1, part 2.** The variance recursion; Hoeffding tails; the pooled Hoeffding tail (optimum at $\lambda=4RNv/T$); Lemma 9(a), (b) and, with CF-1, (c); the two optimisations giving $(\sqrt{1+\delta}-1)^2$ and $(1-\sqrt a)^2$; the pooled forms with $S_z$ and $Rc$; the bound $(M_n-1)/(M_n-a)$.
- **Part 3.** Lemma 10 (H) and (B), including the empty events and $ku<1/2$; the choice of $\varepsilon_\ast$; the two integrals for $E_2$; both bias bounds and $\sqrt8\le3$; the pooled versions.
- **Part 4, part 5(a)–(c).** Exact miss probability, the product over independent islands, the total order; Borel–Cantelli written out.
- **Part 5(d).** Steps 1–5: the mean-square bounds, the one-stage characteristic-function estimate, the induction, the passage from $V_N$ to $\tilde V_N$ without Slutsky's lemma, the uniform second-moment bound $T(M_n-1)+8p(T+1)M_n$. Lemma 11, Steps A–E, is correct given the normal-law facts of CF-2.
- **Random calibration.** Lemma 12 given (M4); parts 1–4 by Lemma 1(b); part 5 by the countable split on the number of stages; the conditional law in (d). Correct, subject to CF-3 and CF-4.
- **Guarded delivery.** $C\cap E^{\rm g}=C\cap E$ and the three one-sided moment bounds follow from S6 and nonnegativity. Correct.
- **Worst case (§3.14).** The two-point example, the limit $\epsilon\downarrow0$ by continuity over finitely many histories, the coalescence probability $(1-1/N)^T$, $\pi_0(w^2)=M+a-aM$, and Claim 2. Correct.
- **Boundary cases.** $N=1$, $T=1$, $R=1$, $M_n=1$, $p=1$ (one block, $d\equiv0$, $M_n=1$, $\widehat{\mathrm{PIP}}_{r,1}=\mathrm{PIP}_1$ surely), $L=0$, $\varepsilon_B=1$: the table of §4 is right in each row.
- **Citations.** No step uses Lit-1 or Lit-2. The only citation in the proof is V1, verified. No input from another theorem.
