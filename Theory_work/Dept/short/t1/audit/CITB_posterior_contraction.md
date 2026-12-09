# CIT-B audit: citations for the Bayesian / posterior results of §A.1 (Team T1, CP-A)

Agent CIT-B, 2026-12-08, branch `dept/theory-t1-short` (worktree file only; nothing else touched).
Written under TEAM_BRIEF §9 (owner rule: same proof, only shorter). The lead's narrowing message arrived before the
report was written, so this is the first and only version, organised by the three verdicts:
**EXACT-STEP** (a published result states exactly a step the proof already takes, with the skeleton unchanged: cite it
and delete our proof of that step), **KEEP** (nothing covers the step exactly), and **OWNER OPTION** (replacing an
argument with a general published theorem is a route change; listed only, not developed).
For each item there is also a **same-proof shortening without citation**, tagged DUPLICATE / INLINE / BOOKKEEPING /
WRITING. Line numbers are in `Manuscript/jrssb_draft/appendix/` at `dc193bf0`. Page conversion: §A.1 is 3,438 tex lines
over 56 pp, so about 61 lines per page.

## 0. Plain answer: is `A0i_cited_proofs.tex` re-proving literature results?

**No.** The file name is misleading. "Cited" means *stated in §A.1.3* (`A0d_cited.tex`, "Results used in the proofs")
and proved in `A0i`. It does not mean taken from the literature. These results are our own propositions, pinned from
earlier waves. The cutoff, the design concentration, the contraction bound, fixed-design selection, the expectation bound
and the lower bound are all specific to our prior (weights $\propto1/\binom{2p-1}{|S|}$) and our ridge slab
$N(0,n\tau^2(G_S+I)^{-1})$. None of them is a published theorem.

The file itself says what it takes from the literature (`A0i` lines 7–10): the chi-square bounds of Laurent–Massart
(2000), Sauer's lemma, and a Vapnik–Chervonenkis relative-deviation inequality. Those are already cited, not re-proved.
I checked every published candidate in §3 against its full text, and none states our contraction result or any of the
listed propositions. What `A0i` and `A0c` do re-prove are a few **textbook facts used as single steps**:
- Cauchy interlacing, inside Lemma B-score(d);
- the Gaussian Hellinger affinity, inside Lemma B-hell(a);
- the normal–inverse-gamma conjugate marginal, inside Lemma B-score(g);
- Woodbury/Schur determinant identities, inside Lemma B-aux-det.

Together these are about 25–30 tex lines (about 0.45 pp). They are the only EXACT-STEP candidates. The larger safe
savings in this block (about 50 lines) come from duplicates *inside* §A.1, not from citations.

## 1. Sources: what was read, and what could not be checked

Read in full text (arXiv PDFs, fetched and grepped locally):
- Song & Liang, *Sci. China Math.* 66 (2023), arXiv:1712.08964v2, the journal version: Thm 2.1, Thm A.5, Lemma A.4,
  conditions A1–A2.
- Castillo, Schmidt-Hieber & van der Vaart, *Ann. Statist.* 43 (2015) 1986–2018: Assumption (2.2), Thms 1–2.
- Yang, Wainwright & Jordan, *Ann. Statist.* 44 (2016), arXiv:1505.07925: model (5a)–(5d), Assumptions A–D, Thm 1.
- Jeong & Ghosal, *Electron. J. Stat.* 15 (2021) 3040–3111: prior (2)–(4), (C1)–(C5), Thms 1–2.
- Gao, van der Vaart & Zhou, *Ann. Statist.* 48 (2020) 2848–2878, arXiv:1506.02174v2: prior §3, Thm 4.1, Cor 4.1,
  Cor 5.3.
- Martin, Mess & Walker, *Bernoulli* 23 (2017), arXiv:1406.7718: §2, (11), Thms 1–2.
- Jiang, *Ann. Statist.* 35 (2007) 1487–1511: Thms 1 and 4, Conditions (N) and (O). This one was not in the task list,
  but it is the closest random-design, joint-density Hellinger result.

**Not verified against the source (no saving counted on them):**
- Narisetty & He (2014); Ning, Jeong & Ghosal (2020); Jeong & Ghosal (*Biometrika* 2021, sparse GLMs).
- Ghosal, Ghosh & van der Vaart (2000) Thm 2.1, and Ghosal & van der Vaart (2017) Thms 8.9, 8.11, 8.23 and
  Appendix B. These are described from memory where used.
- Horn & Johnson (2013) theorem numbers.
- Pardo (2006); Kailath (1967).
- The conjugate-marginal textbooks: Bernardo & Smith (1994), O'Hagan & Forster (2004), Raftery–Madigan–Hoeting (1997).
- Liang–Paulo–Molina–Clyde–Berger (2008), Fernández–Ley–Steel (2001), Smith–Kohn (1996), Bayarri et al. (2012).

Horn & Johnson Thm 4.3.17 is quoted as the Cauchy interlacing theorem for a *bordered* Hermitian matrix by two
secondary sources (Leite–Tomei, arXiv:2108.06285; arXiv:1910.02627). The number is therefore corroborated, but the book
must be checked before CP-B.

## 2. Ledger and verdicts, item by item

Path labels follow TEAM_BRIEF §8. "Uses" are from a grep of `\ref`s across `appendix/*.tex`.

### 2.1 `A0c_tools.tex`

**Lemma B-post (posterior summaries), lines 7–33 (27 lines).**
- *Path:* **ON-T2 / LATER**, not ON-T1. It is used in `A0g_proof_S` (Thm 2), `A0h_proof_M`, `A3`, `A4`; Theorem 1 and
  Cor 2(i) never cite it.
- *Verdict:* **KEEP.** This is three-line algebra on a probability measure. No citation would be shorter than the proof.
- *Same-proof cut:* none worth making. T2 owns it.
- *Lean:* no change.

**Lemma B-score (closed-form score and conditional posterior), lines 35–126 (92 lines: setting 35–47, statement 48–71,
proof 77–126).**
- *Path:* **ON-T1, SHARED**.
  - Items (a), (b), (e), (f), (h) are used by Lemma B-aux-core and its assembly.
  - Item (d) is used by Prop B-conc(f) (A0i:376), which turns A5 into (ND).
  - Item (g) is the source of (a) and (h).
  - Item (c) is used only by T1 commentary (A1 §slack, line 484) and by Thm 2 / Prop B-lb.
  - LATER uses: `A0h`, `A4`, `A5`.
- **(g) conjugacy, proof lines 79–91.** *Verdict:* **EXACT-STEP candidate, not verified.**
  - The step is the normal–inverse-gamma conjugate update and marginal for a *general* prior covariance:
    $y\mid\theta,v\sim N(X\theta,vI)$, $\theta\mid v\sim N(0,vV)$, $v\sim IG(a,b)$. This gives
    $\theta\mid v,y\sim N(V_*X^\top y,vV_*)$ with $V_*=(V^{-1}+X^\top X)^{-1}$, $v\mid y\sim IG(a+n/2,\,b+\tfrac12(y^\top y-y^\top XV_*X^\top y))$,
    and $p(y)\propto\{\det V_*/\det V\}^{1/2}(\cdot)^{-(a+n/2)}$.
  - This is textbook (e.g. Bernardo & Smith 1994; O'Hagan & Forster 2004, Kendall 2B), but I could not see a statement
    with a number.
  - Our case is $V=n(G_S+I)^{-1}$, $V_*^{-1}=H_S/n$. The specialisation and the Sylvester step that turns the
    determinant ratio into $\mathsf D_S$ stay.
  - **The g-prior formulas do NOT cover it.** Liang et al. (2008) and the YWJ model (5c),
    $\beta_\gamma\sim N(0,g\phi^{-1}(X_\gamma^\top X_\gamma)^{-1})$, have prior covariance exactly proportional to
    $(X^\top X)^{-1}$. They give $\mathsf D_S=(1+g)^{|S|}$ and a residual form in $R^2$. Our $+I$ ridge term breaks both.
  - Saving: about 6 lines once a numbered source is found.
- **(d) interlacing, proof lines 108–116.** *Verdict:* **EXACT-STEP.**
  - The proof re-derives Cauchy interlacing for the bordered matrix $G_{S\cup\{j\}}$ of $G_S$, then uses monotonicity of
    $\upsilon_n$.
  - Citation: Horn & Johnson, *Matrix Analysis*, 2nd ed. (2013), Thm 4.3.17 (Cauchy interlacing, bordered Hermitian
    matrix). The number is corroborated by secondary quotations; check the book.
  - The hypotheses are exact: $G_S$ is the leading principal $k\times k$ block of the real symmetric
    $G_{S\cup\{j\}}$, up to a permutation.
  - Saving: 7 lines; the proof becomes 2 lines.
- **(b), (c), (e), (f), (h).** *Verdict:* **KEEP.** They are specific to our model, and each is 2–6 lines.
  - DUPLICATE: (c) is Lemma B-aux-ridge(b), last claim, at $c=1$, and the lower bound of (f), $\mathsf M_S\preceq P_{X_S}$,
    is B-aux-ridge(b) at $c=1$. Prove B-aux-ridge once (it is the general-$c$ version) and state B-score(c) and (f)-lower
    as its case $c=1$. Saving: about 8 lines.
  - The completing-the-square display in (c) is B-aux-ridge(a) verbatim.
- *Lean:* `Posterior/Conjugacy.lean`, `Posterior/ClosedForm.lean`, `LinAlg/SpectralDet.lean` all stay; Lean cannot cite.
  - Mathlib already provides Sylvester (`Matrix.det_one_add_mul_comm`). Whether interlacing is in Mathlib is not
    checked; the Lean Dept's existing proof stays.

**Lemma B-hell (Hellinger bound), lines 213–290 (78 lines).**
- *Path:* **ON-T1** ((a) with $f^\dagger=f^*$, and (b)). LATER uses: `A0h` (Prop M), `A4`, `A5` (a). Not used by Thm 2.
- **Affinity of two normals, lines 236–249 (about 14 lines).** *Verdict:* **EXACT-STEP candidate, not verified.**
  - The closed form is $\int\sqrt{\phi(\cdot;m_1,w_1)\phi(\cdot;m_2,w_2)}=\big(\tfrac{2\sqrt{w_1w_2}}{w_1+w_2}\big)^{1/2}e^{-(m_1-m_2)^2/\{4(w_1+w_2)\}}$.
  - This is the univariate Bhattacharyya coefficient: textbook, and in Pardo (2006) and Kailath (1967).
  - I found no source I could read with a number. Ghosal & van der Vaart (2017) Appendix B is not verified.
  - Saving: about 11 lines (keep the one display and the citation).
- **Pointwise bound and (b).** *Verdict:* **KEEP** (our own inequality $1-\mathsf a_\sigma\le(\mathsf q-1)^2$, our plug-in
  intercept).
  - WRITING: the closing remarks (lines 288–290) are 3 lines of signposting. Saving: about 2 lines.
- *Lean:* `Hellinger/Reduction.lean` (`sqrt_phi_mul_phi` etc.) stays.

### 2.2 `A0i_cited_proofs.tex` (auxiliary lemmas and Prop B-cutoff)

**B-aux-det (determinants and projections), lines 49–85 (37 lines).**
- *Path:* (a) is **ON-T1** (only via B-aux-mix). (b) is **ON-T1, SHARED** (core Step 4; fd lemma; `A1` commentary;
  `A4`). (c) is **ON-T2 / LATER** (fd lemma; `A4`).
- *Verdict:* **KEEP the statement; delete most of the proof as DUPLICATE** (no citation needed).
  - (a): the identity $\det\{I+nX_S(G_S+I)^{-1}X_S^\top\}=\mathsf D_S$ is already proved by Sylvester in B-score(g). The
    product check $(I+nX_SC^{-1}X_S^\top)(I-\mathsf M_S)=I$ is one line. So $\det(I-\mathsf M_S)=1/\mathsf D_S$ needs no
    second computation.
  - (b): $\mathsf D_{S\cup\{j\}}/\mathsf D_S\ge1$ is B-score(d), since $\upsilon_n\ge1$. Interlacing (Horn–Johnson 4.3.17),
    applied the other way ($\lambda_i\ge\lambda'_i$), gives $\mathsf D_S\ge\prod_{i\le k}\upsilon_n(\lambda'_i)$, hence
    ratio $\le\upsilon_n(\lambda'_{k+1})\le n+1$. This replaces the Schur-complement/commuting-resolvent argument
    (lines 72–80) with 2 lines, so **no Schur citation is needed**.
  - Saving: about 14 lines.
- *Lean:* `LinAlg/SpectralDet.lean` keeps its proof. The Lean Dept may reuse the interlacing route if it is shorter there.

**B-aux-prior (prior weights) and B-aux-tail (sums and tails), lines 103–139 (37 lines).**
- *Path:* **ON-T1, SHARED** (core Steps 3–5; fd lemma; `A1` §slack; `A4`).
- *Verdict:* **KEEP** (no citation). The weights are specific to $1/\binom{2p-1}{k}$.
  - Castillo & van der Vaart (2012, Ex. 2.2), as quoted in CSvdV (2015) line after (2.3), cover Beta$(1,p^u)$ for $u>1$
    only. Ours is the boundary $u=1$, and it fails their complexity condition (see §3).
- *Same-proof cut:* DUPLICATE and INLINE.
  - tail(b) is prior(a) at $k=0$; the proof says so.
  - tail(c) for $s_0\ge1$ is prior(b).
  - Merge both into one lemma (a), (b), (c) with one recursion $w(k+1)/w(k)=(k+1)/(2p-1-k)$, stated once.
  - Saving: about 8 lines.
- *Lean:* `Prior/Lemmas.lean` (392 lines). The merge is optional there.

**B-aux-ridge (ridge quadratic forms), lines 141–160 (20 lines).**
- *Path:* **ON-T1** (core Steps 1, 4–6). LATER: `A4`.
- *Verdict:* **KEEP.** Penalised least squares is elementary; a citation would not be shorter.
- It absorbs B-score(c) and (f)-lower (see above).

**B-aux-mix (a probability density), lines 162–188 (27 lines).**
- *Path:* **ON-T1, SHARED** (core Step 3; fd lemma, per A0i:818).
- *Verdict:* **KEEP**, with a DUPLICATE cut.
  - $\mathsf m_c(S;\cdot)$ is exactly the model marginal density of the conjugate model of B-score(g), written on
    $\one^\perp\cong\R^{n-1}$ with $v\sim IG(a_0+\tfrac12,c)$.
  - The shape is $(a_0+\tfrac12)+\tfrac{n-1}2=\bar a_n$, and the determinant is $1/\mathsf D_S$ by B-aux-det(a).
  - "It is a probability density" is then immediate: it is a marginal of a probability model. The Gamma integral is the
    one already done in B-score(g).
  - Saving: about 7 lines (state it as a corollary of (g)).
  - A multivariate-$t$ citation would also do, but it is not verified and not needed.

**Prop B-cutoff, statement in A0d 26–46, proof in A0i 190–201 (about 33 lines).**
- *Path:* **ON-T2 only.** Its users are `A0e` line 94 (Thm 2 design lemma, $m^\sharp_n$) and the fd lemma.
  - Theorem 1 uses the *other* cutoff $m_n(t)$ (A0d after Def B-fd).
  - WRITING bug for T1: `A1_thm1.tex:306` says "the cutoff $m_n(t)$ of Definition~\ref{def:B-msharp}". The definition of
    $m_n(t)$ is the display after Def B-fd, not Def B-msharp. Fix the reference.
- *Verdict:* **KEEP** (prior-specific geometric tail). T2 owns it.

### 2.3 Proposition B-contract with Lemma B-aux-core (A0d 123–158; A0i 402–683 and 732–814)

- *Path:* **ON-T1 only.** It is used by `A0f_proof_D` and `A1_thm1`; Thm 2 does not use it.
- *Lengths:*
  - statement: 36 lines;
  - constants (408–440): 33;
  - core lemma (442–683): 242;
  - transfer (684–730): 47, outside my scope;
  - assembly (732–814): 83.
  - Total: about 440 lines, about 7.2 pp.
- *Lean:* `Dist/LemmaX/*` (about 5,700 lines incl. `Moment` 1,369, `Good` 621), `Dist/Dist1/*`, `Dist/Transfer/*`.
- *Verdict on the skeleton:* **KEEP.** No published theorem states this result or any of its Steps 3–6 (see §3). The only
  EXACT-STEP inside is the chi-square tail, already cited (Laurent–Massart 2000, Lemma 1, through B-aux-chi).
- *Same-proof cuts I noticed* (pointers only; the core lemma's own auditor sizes them):
  - DUPLICATE across T1/T2, SHARED. The notation and set-up paragraphs of the core lemma (459–471) and of the fd lemma
    (821–839) define the same objects: $\mathsf e$, $\mathsf y$, $\hat b$, $\mathsf Q_S$, $\mathsf q(S)$, and
    $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$ with the null-event remark. Hoist them once before both lemmas. Saving:
    about 12 lines.
  - BOOKKEEPING. The constants $C_{X,1..8}$, $M_X$ and $n_X$ (408–440) are a long chain that one uniform constant could
    absorb.
    - The signed statement needs only the dependence on $(\bar s,A,\mathsf B,\mathsf B',\kappa_0,c_D)$.
    - The explicit values $C'_{\rm ct}=33$ and $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$ feed note 4 of THM1, which is
      commentary.
    - Possible saving: about 15–20 lines.
    - Risk: `A1_thm1` lines 93–126 and 161 cite "33" and $C^{(k)}$. Keep $C'_{\rm ct}$ explicit if Prop S stays.
  - WRITING. The measurability paragraph in the assembly (756–772, 17 lines) can be about 8 lines with the same content
    (finitely many Borel pieces, continuity, Tonelli). Saving: about 9 lines.

### 2.4 Theorem 2's propositions (for the manager, two lines each)

- **Prop B-lb (A0d 205–209; A0i 1088–1109).** No published counterpart was verified. It is the one-step Occam-factor ratio
  $\Pi(S_0\cup\{j\})/\Pi(S_0)\ge\frac{s_0+1}{2p-1-s_0}(n+1)^{-1/2}$ for our prior. A0d says no proof uses it (main-text
  remark only), so it is a TANGENT for both proofs.
- **Props B-fd / B-fd-exp.** They resemble Yang–Wainwright–Jordan (2016) Thm 1 (verified: g-prior with $g\asymp p^{2\alpha}$,
  restricted eigenvalue $\lambda_{\min}(X_\gamma^\top X_\gamma/n)\ge\nu$, beta-min, size prior $p^{-\kappa|\gamma|}$,
  fixed design). They also resemble Narisetty–He (2014) (not verified). Neither covers ours: we have a ridge slab, a 2^{-k}
  prior, a floor $\lambda_{\min}(G)\ge g_0$ of order 1 (not $n$), and the rate $r_n$. KEEP.

## 3. OWNER OPTION (not developed): replace the contraction argument by a published general theorem

For each candidate below: what it states, and which of our features it fails to cover.

- **Song & Liang (2023), Thm 2.1 / Thm A.5 (verified).** This is the template for the *form*:
  $P^*\{\Pi(\cdot\mid D_n)\ge e^{-c_2n\epsilon_n^2}\}\le e^{-c_3n\epsilon_n^2}$. Their setting differs:
  - $\epsilon_n^2=Ms\log p/n$, and the target is $\|\beta-\beta^*\|$, not $d_H$ of the joint law;
  - the design is fixed with bounded entries (A1(1));
  - A1(3) asks $\lambda_{\min}(X_\xi^\top X_\xi)\ge n\lambda_0$, a floor of order $n$; ours is order 1, i.e.
    $\lambda_{\min}(G_T)\ge c_\psi/4$;
  - A2(2) bounds the coefficients;
  - the prior is a product of continuous shrinkage densities (no ridge-conjugate slab, no point masses);
  - there is no size clause $s_0+C_1M$.
- **Castillo, Schmidt-Hieber & van der Vaart (2015), Thms 1–2 (verified).** The model is fixed design, known $\sigma=1$,
  product Laplace slabs. The dimension bound is $s_0+\frac{M}{A_4}(1+\frac{16}{\phi(S_0)^2}\frac{\lambda}{\bar\lambda})s_0$,
  multiplicative in $s_0$ and using compatibility, with conclusion $E_0\Pi\to0$. Crucially, it needs (2.2):
  $\pi(s)\le A_2p^{-A_4}\pi(s-1)$ with $A_4>0$.
  - **Ours violates (2.2):** $\pi(s)/\pi(s-1)=(p-s+1)/(2p-s)\approx\tfrac12$.
  - Jeong & Ghosal (2021, EJS) condition (3) is the same (verified). So is the complexity prior (11) of Martin–Mess–Walker
    (2017) (verified; they also take $\sigma^2$ known, a fixed design and an empirical prior, with conclusion
    $E\Pi\to0$).
- **Gao, van der Vaart & Zhou (2020), Thm 4.1 / Cor 5.3 (verified; the number is 4.1, not 2.1).** They have
  exponential bounds $E\,\Pi(\cdot\mid Y)\le\exp\{-Cs\log(ep/s)\}$, but only for *their* prior: a design-dependent
  elliptical Laplace slab with the correction factor $\Gamma(\ell)/\Gamma(\ell/2)$, and known unit variance. The theorem
  is about that prior, not a general condition-checking theorem, so it cannot be applied to ours.
- **Jiang (2007), Thm 4 (verified).** This is the closest in form: random design, Hellinger on the joint density, and
  $P\{\Pi(d>4\epsilon_n\mid D_n)\ge2e^{-n\epsilon_n^2/4}\}\le2e^{-n\epsilon_n^2/4}$. It needs:
  - bounded covariates $|x_j|\le1$;
  - $\sum|\beta_j|$ bounded;
  - known dispersion;
  - Condition (O): $\Pi(|\gamma|>\bar r_n)\le e^{-4n\epsilon_n^2}$ with $\bar r_n\ln K_n\prec n\epsilon_n^2$.
  - **The 2^{-k} prior fails (O) at our rate.** It needs $\bar r_n\gtrsim M\log n$, so $\bar r_n\log p\asymp AM\log^2n\gg n\epsilon_n^2=M\log n$.
- **Ghosal–Ghosh–van der Vaart (2000) Thm 2.1 / Ghosal & van der Vaart (2017) Thm 8.9, 8.11 (i.i.d.), Thm 8.23
  (independent, non-identically distributed; not verified, from memory).** These give $\Pi(d>M\epsilon_n\mid D_n)\to0$ in
  probability. Their denominator lemma holds with probability $1-1/(C^2n\epsilon_n^2)=1-O(1/(M\log n))$, far from
  $1-n^{-c_HM}$. Their prior must not depend on the data, whereas ours uses $b_0s_y^2$, the plug-in intercept and the
  standardisation. That is an empirical-Bayes setting.

**Why no general theorem can be short here.** The size clause $s_0+C_1M$ and the rate $\sqrt{M\log n/n}$ come from the
Occam factor $(\mathsf D_{S_0}/\mathsf D_S)^{1/2}\le\{c_D(n+1)\}^{-j/2}$ (A5 → (ND); core Step 4, Jensen with exponent
$\mathsf c_A$).
- Prior-mass/entropy theorems control dimension through prior decay. With a 2^{-k} prior they lose one logarithm. That
  is exactly the slower DIST-2 form without A5, noted in THM1 note 7.
- A hybrid would keep Steps 1–4 (about 150 lines) and cite a general theorem for Steps 5–6 (about 45 lines). Verifying
  prior mass, tests/entropy with unknown variance, and the empirical-Bayes hyperparameter would take about 40–60 lines,
  and it would still miss the $n^{-c_HM}$ probability level.
- **Estimated saving: ≤ 0 lines.** Not recommended. Listed only because HQ asked.

## 4. Summary table

| ID | Item (file:lines) | Path | Verdict | Kind | Saving (tex lines) | Used elsewhere | Risk | Conf. |
|---|---|---|---|---|---|---|---|---|
| C1 | B-score(d) interlacing (A0c:108–116) | ON-T1 SHARED | EXACT-STEP: Horn–Johnson 2013 Thm 4.3.17 (book check pending) | EXACT-CITATION | 7 | Prop B-conc(f), fd lemma; Lean `LinAlg/SpectralDet` keeps its proof | none | H (number M) |
| C2 | B-hell(a) normal affinity (A0c:236–249) | ON-T1 | EXACT-STEP candidate; source with number not verified | EXACT-CITATION | 11 | A0h, A4, A5 (same lemma) | none | M |
| C3 | B-score(g) NIG conjugacy (A0c:79–91) | ON-T1 SHARED | EXACT-STEP candidate (general-$V$ NIG formula); not verified; the g-prior formulas do NOT cover it | EXACT-CITATION | 6 | everything downstream | none | M |
| D1 | B-aux-det(a),(b) proofs (A0i:61–85) | ON-T1 SHARED | KEEP statement; proof from B-score(g) Sylvester + interlacing | DUPLICATE | 14 | fd lemma, A1 §slack, A4 | low | H |
| D2 | B-score(c), (f)-lower vs B-aux-ridge (A0c:100–106, 118–121) | ON-T1 SHARED | prove once (ridge, general $c$) | DUPLICATE | 8 | A0h, A4, A5, B-lb | low (renumber refs) | H |
| D3 | B-aux-prior + B-aux-tail (A0i:103–139) | ON-T1 SHARED | merge into one lemma | DUPLICATE/INLINE | 8 | fd lemma, A1, A4 (refs to (a)–(c) remap) | low | H |
| D4 | B-aux-mix (A0i:162–188) | ON-T1 SHARED | corollary of B-score(g) | DUPLICATE | 7 | fd lemma | low | M |
| D5 | set-up of core vs fd lemma (A0i:459–471 / 821–839) | ON-T1 + ON-T2 | hoist one notation paragraph | DUPLICATE | 12 | T2 co-sign | low | H |
| B1 | constants $C_{X,\cdot}$, $M_X$, $n_X$ (A0i:408–440) | ON-T1 | one uniform constant (keep 33 if Prop S stays) | BOOKKEEPING | 15–20 | A1:93–161 | medium (note 4 values) | M |
| W1 | measurability paragraph (A0i:756–772) | ON-T1 | compress | WRITING | 9 | none | low | M |
| W2 | `A1_thm1.tex:306` wrong ref (B-msharp for $m_n(t)$) | ON-T1 | fix | WRITING | 0 | none | none | H |
| K1 | B-post, B-cutoff, B-lb, B-fd/fd-exp | T2 / TANGENT | KEEP (T2's) | — | — | T2 | — | H |
| K2 | Prop B-contract / B-aux-core skeleton | ON-T1 only | KEEP; general theorem = OWNER OPTION, saving ≤ 0 | — | 0 | A0f, A1 | — | H |

**Totals.** EXACT-STEP: about 24 lines (0.4 pp).
- Of these, **0 lines are verified against the primary source in the strict sense.** C1 has its number corroborated by
  two secondary quotations of the statement; C2 and C3 need a numbered textbook source before CP-A lists them.
- Same-proof shortenings without citation: about 75–80 lines (about 1.3 pp), of which about 50 are DUPLICATE inside §A.1.
- Lean: unchanged by any citation (Lean cannot cite). The DUPLICATE merges D1–D4 can be mirrored at the Lean Dept's
  discretion.

## 5. Top cuts (safe, in order)
1. D1 + C1: interlacing does both B-score(d) and B-aux-det(b); Sylvester from (g) gives B-aux-det(a). About 21 lines.
2. B1: one uniform constant for the core lemma. About 15–20 lines.
3. D5: one shared set-up for the core and fd lemmas. About 12 lines (needs T2 co-sign).
4. C2: cite the normal affinity. About 11 lines (needs a numbered source).
5. D2 + D3: ridge absorbs B-score(c)/(f); prior and tail merged. About 16 lines.

## 6. Open questions for the lead
- A numbered source for C2 and C3 (a library check of Pardo 2006 / Ghosal–van der Vaart 2017 App. B /
  Bernardo–Smith 1994) before CP-A lists them. If none is found, keep the proofs: they are short.
- D5 and D1–D4 touch SHARED lemmas: they need the manager's coordination with T2.
- Rename `A0i_cited_proofs.tex` / §A.1.3 "Results used" in the CP-B text so HQ's misreading does not recur. For
  example: "Proofs of the propositions of §A.1.3".
