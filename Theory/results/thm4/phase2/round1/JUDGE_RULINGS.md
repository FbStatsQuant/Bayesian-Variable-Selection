IMPORTANT: 4  NITPICK: 6

# Theorem 4, phase 2, round 1: judge rulings (Judge4)

Counts are after merging duplicates: 4 required fixes (J2P-1 … J2P-4) and 6 nitpicks (N1 … N6). The 14 council remarks are ruled one by one in the table.

Read: `phase2/round1/MERGED.md` (statement, §2.2, §3.3, §3.8, §3.11–§3.14, §4–§6), `phase2/round1/CITE_VERIFY.md`, the three reviews, the approved `phase1/round2/MERGED.md`, the ledger at `ae50b15d`, and THM4.md §1.1 at `7eda85a2`. Each ruling below was checked in the text.

**Statement and assumptions.** §1.2 is identical to the approved text and the twelve rows of §2.1 are identical to the ledger at `ae50b15d` (both by script). §1.1 differs in the two pointers only. No council member found a false step, and neither did I in what I read. The four required fixes complete the proof; none changes a claim.

## Remark table

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CF-1 | important | **IMPORTANT** | J2P-1 | Correct, checked. (3.9) is stated for $u<2/k$, $k=T+1$; Lemma 9(c) uses it at $j=T$ for $u<2/T$. The upper tail takes $u=(2/T)(1-1/\sqrt{1+\delta})$, which is $\ge2/(T+1)$ exactly when $\delta\ge T(T+2)$. So the second tail of part 2 is not proved there as written. The induction already proves the wider range. |
| CA-1 | important | **IMPORTANT** | J2P-2 | Correct. Lemma 12 says "so is the number of entries it reads", and (M4) speaks of the result only; the abstract counterexample is valid. The fix is in the reading, not in a new row (see the O1 ruling). |
| CN-2 (2), (3) | minor | **IMPORTANT** | J2P-2 | Same gap as CA-1: (M2) does not say that the result and the number of entries read are Borel in the entries, and Lemma 12 cites (M4) for the count. |
| CF-5 | minor | **IMPORTANT** | J2P-2 | Correct that "It adds nothing to the rows" is inexact for (M2) and (M4). The rows fix laws; the reading fixes how a draw is made. Merged with CA-1. |
| CN-1 | important | **IMPORTANT** | J2P-3 | Correct on all three points. The file still calls V1 unverified with the wrong pages; Lemma 1(b) covers a case the cited book does not define; the product law of the pair is used on a sequence space, which the verified Theorem 2.1.11 does not cover as stated. |
| CF-3, CF-4 | minor | **IMPORTANT** | J2P-3 | Same as CN-1. CF-4 is a real gap in the one lemma that the citation exists for, so it is not minor. |
| CA-5 (V1 part) | minor | **IMPORTANT** | J2P-3 | Same as CN-1. |
| CF-2 | minor | **IMPORTANT** | J2P-4 | Correct. See the O5 ruling below. |
| CA-5 (Gaussian part) | minor | **IMPORTANT** | J2P-4 | Same as CF-2. Its proof sketch is sound, but "differentiation under the integral with an integrable envelope" is itself a theorem to prove or cite. |
| CN, summary item 5 ("O5: no citation needed") | — | not sustained for (g1), (g2) | J2P-4 | Right for the elementary facts. Not right for the Gaussian Fourier integral: the file's own justification, "the one-dimensional Gaussian integral in each coordinate", does not prove it. |
| CA-4 | minor | NITPICK | N1 | Correct, checked ($k=2$, $u=0.9$: the second iterate is about $3.3$). The proof only needs the argument of each step below 2; the checks row is worded too strongly. Edit it with J2P-1. |
| CA-2, CN-3 (1) | minor | NITPICK | N2 | Correct: the scored set can contain inherited models, so "every statement of parts 1–4 has the form $\mathbb Eg(c,U)$" is too broad. The paragraph's last sentence already treats the part 4 event correctly. Recommended: say so in the first sentence, name the two-sided bias bound as $\pm\mathbb Eg\le\beta$, and write "of an island (of any island, for independent islands)". |
| CA-3 | minor | NITPICK | N3 | The last paragraph of §3.14 claims the class only for the evidence, and part 3 for the method. Recommended: "part 3 gives all errors of the method's sampler at most $s$ …; for the evidence the same holds over the class". |
| CF-6 | minor | NITPICK | N4 | (i) Correct: a call of the backward sampler makes up to $1+2J$ draws; reword with J2P-2. (ii) Ruling given below: the two pointer replacements are editorial. |
| CN-2 (1) | minor | NITPICK | N5 | Correct: in Lemma 1(c) the number of draws $\kappa$ is random. Pad to the fixed bound, as Lemma 12 does. |
| CN-3 (2) | minor | NITPICK | N6 | Correct: Claim 2 is stated for $M>1$; the case $M=1$ is only in the checks table. Add one line to §3.14 (the right side is $1-N\le0$). |

Remarks ruled wrong: none. One council answer is overruled in part (CN on O5).

## Required fixes

**J2P-1. Lemma 9: state (3.9) with its natural range.** (CF-1)
1. Replace the first half of (3.9) by: for every integer $j\ge0$, $\psi_+^{(j)}(u)\le u/(1-ju/2)$ for all $0\le u<2/j$ (all $u\ge0$ if $j=0$).
2. Induction step, as already written but with this range: if the bound holds at level $j$ and $0\le u<2/(j+1)$, then $w:=u/(1-ju/2)<2$, so $\psi_+^{(j+1)}(u)\le\psi_+(w)\le w/(1-w/2)=u/(1-(j+1)u/2)$.
3. (b) uses $j=T+1$ and $u<2/(T+1)$; (c) uses $j=T$ and $u<2/T$. Say so in each.
4. §4, row "$u<2/k$ in Lemma 9": "Needed so that the argument of each application of $\psi_+$ is below 2 (the last iterate itself may exceed 2). In Lemma 10 (B) $ku<1/2$; in the upper evidence tail $u<2/T$ with $j=T$." (This also settles N1.)

**J2P-2. The reading (M2)/(M4) states how a draw is made, and Lemma 12 is proved from it.** (CA-1, CN-2, CF-5)
1. §2.2, opening paragraph: replace "It adds nothing to the rows: each item names the rows it restates. Open point O1 asks the council to confirm this." by: "It adds no condition on the data, on the laws of the algorithm or on the randomness. (M1) and (M3) restate rows. (M2) fixes how a draw with stated probabilities is made from the stream, in the terms of I1 (cumulative sums and comparisons) and I2 (the stream). The rows leave this implicit, and the paragraph 'Random calibration' presupposes it. The judge ruled it a reading (phase 2, round 1)."
2. (M2) must state, for each kind of elementary draw and each input: (i) the number of entries it reads is a function of the kind and the input only, not of the grid or of the values read; (ii) the result is obtained by comparing the entries read with cumulative sums of the stated probabilities. Acceptable wording: "Every elementary draw is categorical. It reads one entry $u$, the first unread one, and returns the outcome $y$ with $C_{y-1}(x,c)\le u<C_y(x,c)$, where the outcomes are taken in a fixed order and $C_y(x,c)$ are the cumulative sums of the stated probabilities at input $x$ and calibration $c$. A draw with one possible outcome reads no entry. The order of a round is drawn by $m_\ast-1$ such draws, each uniform among the labels not yet placed. A call of the backward sampler makes at most $1+2J$ such draws." The provers may keep a more general form if (i) and (ii) are stated and both the result and the count are shown Borel.
3. From item 2 the file derives, in one or two lines each: the result has exactly the stated probabilities ($C_y-C_{y-1}$); for fixed calibration the result is a Borel function of the entry; and (M4): the cumulative sums of S1 and S3 are continuous in the grid and those of Lemma 0 do not depend on it, so $\{(\xi,u):C_{y-1}(x,\xi)\le u<C_y(x,\xi)\}$ is a Borel set. (M4) is then a derived statement, not a separate reading.
4. Lemma 12, proof: the number of entries read by draw $i$ is constant on each set where the kind and the input are fixed (item 2 (i)); delete "by (M4); so is the number of entries it reads" and cite item 3.
5. Lemma 1(c): cite item 3 for the Borel sets to which Lemma 1(a) is applied. (N4 (i) and N5 are best done in the same pass.)

**J2P-3. Lemma 1(b) and its citation record.** (CN-1, CF-3, CF-4, CA-5)
1. §6: the heading becomes "Verified citation". V1 reads: "Fubini's theorem. R. Durrett (2019), *Probability: Theory and Examples*, 5th edition, Cambridge University Press, DOI 10.1017/9781108591034. Read: the author's Version 5 of 11 January 2019 (its page numbers; the Cambridge pagination was not checked). Theorem 1.7.2, statement p. 38, proof pp. 39–40. Example 4.1.7, pp. 209–210, for the form of Lemma 1(b). VERIFIED (`phase2/round1/CITE_VERIFY.md`)." Delete the "from memory" caveat and the Billingsley line. O4 is closed.
2. Lemma 1(b) is stated for bounded jointly measurable $g$. §3.12 "Parts 1–4" says "with $g$ bounded and Borel" and notes that $M_n$ depends on the data only, so every integrand is bounded.
3. The product law of the pair. Add to the proof of (b): "By independence $\mathbb P(X\in A,Y\in B)=P_X(A)P_Y(B)$ for measurable $A,B$; so the law of $(X,Y)$ on the product $\sigma$-field is the product measure, by the uniqueness in Durrett's Theorem 1.7.1 (p. 38)." `CITE_VERIFY.md` mentions Theorem 1.7.1 only in passing. For the manager: have the verifier add its statement as a quoted record (one line); until then this sentence is not a verified citation. Permitted alternative with no new record: for fixed $(T,N,L)$ an island reads at most a fixed number of entries, so split on the countably many values of $(T,N,L)$ and apply (b) to Euclidean vectors, where Theorem 2.1.11 is already verified.

**J2P-4. The normal-law facts behind Lemma 11 are proved or cited (ruling on O5).** (CF-2, CA-5)
The facts to cover are the third identity of (g1) and all of (g2). Either route A or route B.
- **Route A (one citation).** Cite the characteristic function of the standard normal law, $\int e^{itx}\phi_1(x)\,dx=e^{-t^2/2}$, from Durrett (Section 3.3, the normal example; the number and page are to be recorded by the Sonnet verifier, and the citation is not usable until then). Then write out, in the file:
  1. (g1), third identity, $d=1$: substitute $t=s/\sigma$ and apply the cited identity at the point $x/\sigma$; for general $d$ the integrand is a product over coordinates.
  2. $\mathbb Ee^{it\cdot Y}$ for $Y=\Gamma^{1/2}G$: $t\cdot Y=(\Gamma^{1/2}t)\cdot G$, and the density of $G$ is a product, so the expectation is $\prod_ke^{-s_k^2/2}$ with $s=\Gamma^{1/2}t$. $\mathbb E\lvert Y\rvert^2=\operatorname{tr}\Gamma$ from $\mathbb EG_kG_l=\mathbf 1\{k=l\}$.
  3. The density of $Y+\sigma G'$: it is $u_\sigma(y)=\mathbb E[\sigma^{-d}\phi_d((y-Y)/\sigma)]$ (Fubini, V1, for the independent pair); insert (g1) and exchange the expectation with the $t$-integral (V1 again; the integrand is bounded by $e^{-\sigma^2\lvert t\rvert^2/2}$). This gives the displayed formula for $u_\sigma$. The sentence "$Y+\sigma G'\sim\mathcal N_d(0,\Gamma+\sigma^2I)$" and the diagonalisation are then not needed and are deleted.
- **Route B (no citation).** Prove the identity in the file, with every exchange of limit and integral justified by V1 or by an explicit elementary bound. One complete way: expand $e^{itx}$ in its power series, exchange the sum and the integral by V1 on $\mathbb N\times\mathbb R$ (the absolute series integrates to $\int e^{\lvert t\rvert\lvert x\rvert}\phi_1<\infty$), and use $\int x^{2m}\phi_1=(2m-1)!!$ (integration by parts). Then items 1–3 above.

Not required: $\int\phi_d=1$, $\int\lvert x\rvert^2\phi_d=d$, Markov, Cauchy–Schwarz, the union bound, Taylor's formula, convexity of the exponential and the definition of conditional expectation need no citation. §6 "Standard facts used without citation" is edited to this list, and O5 is closed.

Nitpicks N1–N6 are optional; all six are one-line edits and should be made in the same pass.

## Ruling on O1

**(M4) is a reading of the rows, not a new assumption. Nothing goes back to phase 1.**

- The rows fix the law of every draw. They do not say in words how a draw is produced from the stream, so (M4) is not a logical consequence of the rows read as statements about laws only (CA-1's example shows this).
- Row I1 names the mechanism: probabilities, cumulative sums and comparisons, on the stream of I2. Read that way (J2P-2, item 2), (M4) is a two-line consequence: the cumulative sums are continuous in the grid.
- It restricts nothing: not the data, not the laws of the algorithm, not the randomness. It is what makes the outputs random variables when the grid is random, which the approved paragraph "Random calibration" already presupposes. There is no credibility question to test, so no ledger row is needed.
- The engine makes every draw in this way (phase-1 conformance read; all three council members agree on the ruling).

Condition: J2P-2. The reading stays in §2.2 of the theorem file, in plain view. For the manager: point the owner to §2.2 at signature, in one line.

## Ruling on the §1.1 pointers

**Editorial; accepted.** The two replacements, "(formulas: THM4.md §1.1, unchanged)" → "(formulas: §1.3)" and "(THM4.md §1.1; the label is kept)" → "(§1.3)", change no claim. The phase-1 safe-stop ruling listed the write-out of these formulas as phase-2 work. I compared §1.3 with THM4.md §1.1 at `7eda85a2`: the score, $Q_S$, the prior, $B$, the graph and Lemma 0 are the same. The end-of-phase word-for-word check should compare §1.2 and the twelve rows, and treat these two pointers as ruled here.

## Pause conditions

**None holds.**
- Dispute about the truth of the statement: none. The council found no false step; the gaps above are in the write-up.
- Needed change to the statement or the assumptions: none. §1.2 and the rows are unchanged, and O1 is ruled a reading.
- Cap: round 1 of at most 4.
- Empirical threshold: no assumption is routed Empirical.

Round 2 is a fix-check of J2P-1 … J2P-4. Two items may need the verifier first: the record for Theorem 1.7.1 (J2P-3, item 3) and, on route A, the normal characteristic function (J2P-4).
