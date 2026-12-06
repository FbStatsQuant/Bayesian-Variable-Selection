Overall: the proof is correct and complete at every step I checked, the frozen text matches the signed statement up to the four owner substitutions only, and the one item that needs a ruling is an unrecorded reading in Lemma M (independence of the final streams from the data), next to five minor points.

# Theorem 5, phase 2, round 1: review by Council-Fable (CF)

Reviewed: `phase2/round1/MERGED.md` at `dept/theory-t5` 9b98d325. Read: the brief; `phase1b/PROPOSAL_FINAL.md`;
`phase1b/round2/JUDGE_RULINGS.md` (scope); `phase1b/round1/CITE_VERIFY.md`; `Theory_work/Dept/t4/THM4.md` (§1, §2,
§3.3–§3.6); Theorem 2 `PROPOSAL_FINAL.md` (§1); `Theory_work/LEDGER.md` at main e6f6ef91. Not read: the phase-2 drafts,
other reviews.

## 1. Frozen text

- **Statement and notes.** I compared §1–§2 of the proof with §1–§2 of the signed `PROPOSAL_FINAL.md` sentence by
  sentence (exact match after white-space normalisation). They differ in five places, and each is one of the four
  listed substitutions:
  1. §1, "Sampler": the row list is now L-34 to L-37 and L-39 to L-41 (substitution 2).
  2. §1, "Augmented method": PathSearch is removed; "applied as post-processing of the completed fit (the sampler
     outputs are unchanged)" is added; the sentence on candidates no longer mentions the other search
     (substitutions 2 and 4).
  3. §1, "Which result is about which": the sentence on SP-1 is deleted (substitutions 1 and 2).
  4. §2.2: "for a fixed cap $u\ge1$" is now "with the cap $u=16$" (substitution 3).
  5. §2.4: case SP-1 is deleted with its label, window and constant (substitution 1).
  Nothing else differs. Theorem T, C1, C2 (i), (i′), (ii), the converse, notes (i), (iii)–(v), Corollary G,
  Corollary S with SP-0 and Corollary V are word for word as signed.
- **Ledger texts.** The statement cells of all 26 rows in §3 (L-01 to L-07, L-11 to L-15, L-17, L-22 to L-27, L-34
  to L-37, L-39 to L-41) equal the ledger at main e6f6ef91, by exact match. The statuses agree. L-38 and L-42 are
  WITHDRAWN in the ledger and are not used anywhere in the file.
- **The Borel reading (§9 item 1): a reading, not a change.** The signed text defines $P^*$ as "the joint law of
  data, calibration and streams" and $\mathbb E_0$ as a mean "given the data and the frozen calibration". A joint law
  exists only if the calibration is a random element and the run's outputs are measurable in the data. So the
  signed statement already presupposes it. It adds no condition on the law of the data, on the algorithm or on the
  randomness. It is of the same kind as reading (M2) of Theorem 4, which that judge ruled a reading. One more
  reading of the same kind is used and is not recorded: see CF-1.

## 2. Remarks

**CF-1 [important]. Lemma M uses the independence of the final streams from the data; no row states it, and the
reason given does not give it.** *Location:* §4.0, proof of Lemma M; §9 item 1.
*Problem.* The proof says the final streams are independent of the pair (data, calibration) because of L-12
(independent of the calibration), L-14, and "the data are generated before any stream". Being generated earlier is
not independence. Independence from the calibration and independence from the data, taken separately, do not give
independence from the pair. L-14 lists the grid, $N$, $L$, the blocks, the tables and the graph, not the data, and
the run depends on the data through every score.
*Why it matters.* Lemma M is the only bridge from Theorem 4 (fixed data) to every $P^*$ statement of Theorem 5. As
written, that step does not follow from the rows cited.
*Fix.* No new assumption is needed, only a recorded reading, next to the Borel one in §9 item 1: "Rows L-11 to L-27
are statements at fixed data (L-17). With random data they are read at every valid data set, that is, conditionally
on the data: given the data, the final streams are iid $U[0,1)$ and independent of the calibration." Then the pair
is covered in two lines. For measurable sets $A$ (streams), $B$ (calibration), $C$ (data),
$$P(\text{streams}\in A,\ \text{cal}\in B,\ \text{data}\in C)=\int_C\lambda(A)\,P(\text{cal}\in B\mid d)\,P_{\rm data}(dd)=\lambda(A)\,P(\text{cal}\in B,\ \text{data}\in C),$$
with $\lambda$ the iid uniform law. So the streams are independent of (data, calibration), and Lemma 1(b) of
`THM4.md` applies as the proof says. Replace the parenthesis in the proof of Lemma M by this. The judge should rule
it a reading or a change together with the Borel item; I read it as a reading, for the reason given in §1.

**CF-2 [minor]. The large-sample readings apply Theorem T at $z_n=S_0$ on data sets where $S_0\notin\Omega$.**
*Location:* §4.0 "Target"; §4.2 "Large-sample readings"; §4.8; §8.
*Problem.* Theorem T is for $z\in\Omega$, and "Target" says $z$ is a model of $\Omega$. But $S_0\notin\Omega$ when a
true column is not retained or $s_0>K$. There $\delta_z$, $\rho_z$, $e$ and $b$ are not defined, and Lemma M is
invoked "for all valid $d$". The case is not in §8.
*Why it matters.* Completeness only: the event has vanishing probability.
*Fix.* Add one line to "Target" and one item to §8: "If $z\notin\Omega$ put $\pi(z)=0$, $\delta_z=1$, $\rho_z=\infty$,
$e\equiv1$, $b\equiv1$, $U\equiv0$. Then every capped bound of parts 1 and 3 holds trivially (for part 1:
$\mathbb E[W_r\bar e_r]=\mathbb EW_r=1\le(B+5)\delta_z$), and parts 4 and 5 are empty. $\{z_n\notin\Omega\}\subseteq\{\Pi(z_n\mid D_n)\le\tfrac12\}$,
of vanishing probability." The bounds "$\le2C_Er_n$" are not affected: their events contain $\{S_0\in\mathcal S\}$,
which forces $S_0\in\Omega$.

**CF-3 [minor]. Proposition X proves note (i) for $s\ge2$ only, and at $s=1$ the note's sentence does not apply.**
*Location:* §5, Proposition X; note (i) of C2.
*Problem.* (a) The proposition is stated "with $s=2$, $A=1$" and $C_\beta>C_{\rm sel}(2,1)$. For a class $(s,A)$ with
$s\ge2$ it should fix $C_\beta>C_{\rm sel}(s,A)$; the same design then satisfies Theorem 2(b) for that class
($s_0=2\le s$, $p\le n^A$, and $C_{\rm sel}$ is non-decreasing). (b) At $s=1$ no such design exists for $u=16$. With
one true predictor, $M=\{j\}$ in (C.7) and $|\alpha_j|=d_j|t_j|\ge\sqrt{(n-1)\lambda_n}\,|t_j|\ge(1-o(1))\,C_\beta\sqrt{\ell_n}$:
the factor is $\varphi\,b_{\min}$, not $\varphi^2b_{\min}$. So Lemma C holds as soon as $C_\beta>\sqrt{2u}+\sqrt2$,
which $C_\beta>C_{\rm sel}\ge45.25$ already gives.
*Why it matters.* No theorem breaks: C2 stays true at $s=1$, it only asks more than it needs. But "some extra
condition is needed", read for the class $s=1$, is not what the proof shows.
*Fix.* State Proposition X "for every $s\ge2$, $A\ge1$ and $C_\beta>C_{\rm sel}(s,A)$". Add to §9: "At $s=1$ the
factor $1/\varphi$ is not needed (one missing predictor); the statement is unchanged." Whether note (i) should say
"for $s\ge2$" is a wording change of signed text and belongs to the judge.

**CF-4 [minor]. Lemma C: four bookkeeping points.** *Location:* §4.5, statement, (C.4)(d), (C.8), (C.10).
1. (C.10) says $n_C$ depends on the constants and "the onset of A4". Step (A1) uses A7′(b) at $n$, which holds only
   from $n_\beta$ on (row L-07). Add $n_\beta$ to the list ($n_C\ge\max\{n_D,n_\beta,2(s+u)\}$). §9 item 6 already
   names it.
2. The statement gives $P(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ without a range. The term $4/n$ is Lemma D's and
   holds for $n\ge n_D$. Write "for $n\ge n_C$".
3. (C.4)(d) defines $h_{S,j}$ "on $\mathcal E_n$". The norm $\lVert(I-P_S)x_j\rVert$ is positive only when
   $\lambda_n>0$, that is for $n\ge n_C$. Say "when the norm is positive; otherwise the vector is left out". The union
   bound is unchanged.
4. (C.8) puts $\varrho_n$ inside the brace multiplied by $\sqrt{\ell_n}$. That uses $\ell_n\ge1$. Add it to the
   inequalities "for $n\ge n_C$".

**CF-5 [minor]. §4.9: three small additions.** *Location:* §4.9; (C.6), (C.7); §4.2; §5.
1. The step "by bounded convergence" is used in every large-sample reading with convergence in probability. Add
   (E7): for $X_n\ge0$ with $X_n\to0$ in probability, $E\min\{1,X_n\}\le\varepsilon+P(X_n>\varepsilon)$.
2. (C.6) quotes $d_j^2=1/(G_{S\cup\{j\}}^{-1})_{jj}$ and (C.7) quotes "its inverse is a principal block of
   $G_{S\cup S_0}^{-1}$". Neither is in §4.9, and neither is needed: (E2) gives both inequalities directly. Cite (E2)
   there.
3. Proposition X: "$\sqrt n(\hat r_j-\rho_j)=O_P(1)$" is for a law that changes with $n$. Add the line: the three
   sample moments are within $O_P(n^{-1/2})$ of their population values uniformly in $n$ (bounded fourth moments),
   and both population variances are at least 1, so the ratio is too.

**CF-6 [minor]. Slips.** Lemma D: the statement defines $\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}$, the proof sets
$\epsilon_n:=4\epsilon'_n$ and shows it is at most that; say "(i)–(iii) hold with the larger value". (C.2) writes the
price with the retained $p$ and $\ell_n$ with the $p$ of A7′(b); say once that on $\mathcal E_n$ they are equal.

## 3. Checked and found correct

- **§4.1–§4.3, checked independently of the merge.** Lemma 4.1 (the count $B+3$; the mark bound), 4.2, 4.3. Part 1
  ($\bar\pi(m_u)\le(B+5)\delta_z$; the tail and the pooled form). Part 2: the recursion
  $\mathsf D_{t+1}=\mathsf D_t\eta_t(h_{t+1})$ from Lemma 5 of `THM4.md`, the one-stage bound, the telescoping, the
  conclusion. Part 3: the Markov property at the fixed time $s$ given all orders, the domination, the bound on $U$
  with no independence, the second claim. Parts 4, 5. C1(a), C1(b). Corollary G.
- **Inputs.** Lemma 1(b),(c), Lemma 2 (P2), Lemma 3, Lemma 4(a), Lemma 5, Lemma 6(a),(c) of `THM4.md` say what
  (In-1) to (In-4) take from them. (IN) is Theorem 2(b) as signed, with its indices.
- **Lemma D.** Every step; the probabilities $2/n+2/n$; $C_D=4\{2(1+1/\ln2)C_0^2a+8+2\}$; the correlation bound
  $4\epsilon'_n$; step 5 with (E3). Citations V-1, V-2 (Lemma 2.7.7), V-3 are used as verified; centring is proved in
  the file.
- **Lemma C at $C_{\rm cert}(16)=5\sqrt2$.** (C.1) re-derived, including the augmented columns in
  $\mathbb R^{n+n+p}$. (C.2) to (C.9) line by line with the named remainders: $c_y$, $\epsilon_d=4/(n\lambda_n^2)$,
  $\varrho_n$, $\epsilon_1$, $\epsilon_2$, the factor $1/128$. The margin is $\{\eta_0/(2\sqrt2)\}\ell_n-1$ with
  $\eta_0=\varphi C_\beta-\sqrt{2u}-\sqrt2$. Numerical check of my own (R, 300 random cases): (C.1) holds to
  $2\times10^{-13}$, the smallest slack of (C.2) is $0.045$, and the formula of Proposition X at $\emptyset$ agrees
  with the score.
- **C2 (i), (i′), (ii), converse; Corollary S with SP-0; Corollary V** with its three sufficient conditions.
- **Proposition X.** Hypotheses of Theorem 2(b); the exact score at $\emptyset$; the limits
  $\tfrac12(\varphi C_\beta)^2-1$ and $-1$.
- **§5 comparison.** $c_0(1,1)=128$ ($4C_*(1,1)=99.3$), $C_{\rm sel}\ge32\sqrt2$, $14.2<45.25$.
- **§8.** All fourteen cases hold as stated; CF-2 adds one.
- **RG-5 (§6).** No step of §4 uses it. It is the signed gate without PathSearch and without placement (i).
