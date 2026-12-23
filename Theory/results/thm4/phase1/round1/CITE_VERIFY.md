# Theorem 4, phase 1, round 1: citation verification (Lit-1, Lit-2)

Verifier: Sonnet (not a prover), under `Docs/HQ/THEORY_PROTOCOL.md`, credibility rule 1. Date 2026-12-05. Claims checked: the "Literature items" of `MERGED.md` §2.4, which support S1 and S2 and give a comparison for S3 (exact text of S1–S3 in `MERGED.md` §2.3).

**How the papers were read.** I fetched the open arXiv PDFs and extracted their text myself (`pdftotext`, outside the repo). A Haiku-class fetch helper could not extract PDF text, so no claim below rests on a helper's summary. No PDF is stored in the repo. Quotes are verbatim; the extraction drops Greek letters, so I restore symbols only inside formulas and mark nothing else as changed. Page numbers are PDF page numbers, which equal the printed page numbers of the arXiv document. Crossref confirms both DOIs and the volume, issue and page ranges of the two references.

---

## Lit-1. Chopin (2004)

N. Chopin, "Central limit theorem for sequential Monte Carlo methods and its application to Bayesian inference", *Annals of Statistics* 32(6), 2385–2411, DOI 10.1214/009053604000000698 (Crossref: matches).

**Version read.** https://arxiv.org/pdf/math/0508594, arXiv:math/0508594v1, 30 Aug 2005, 28 PDF pages. This is the IMS electronic reprint; its first page says: "This reprint differs from the original in pagination and typographic detail." So all page numbers below are those of the arXiv reprint, not of the journal pages 2385–2411 (journal pagination not checked).

**Setting of the paper, for the comparison.** Each iteration $t$ has three steps, "mutation, correction and selection" (p. 4). Ours is "reweight, resample, move", so the cycle is the same with the index shifted: our stage-$t$ resample-then-move is Chopin's selection of iteration $t-1$ followed by his mutation of iteration $t$. His mutation kernels $k_t$ are arbitrary probability kernels (p. 5, item 1); no invariance or mixing is assumed in Theorem 1.

### Lit-1a. Selection step of §2.1 (pp. 4–5)

- **Quote (p. 5).** "Multinomial resampling [Gordon, Salmond and Smith (1993)] amounts to drawing independently the $H$ new particles from the multinomial distribution which produces $\theta_t^{(j,H)}$ with probability $\omega_j$."
- **Quote (p. 4).** "Finally, the selection step consists in replacing the current vector of particles by a new, uniformly weighted vector $(\hat\theta_t^{(j,H)},1)_{j\le H}$, which contains a number $n_t^{(j,H)}$ of replicates of particle $\theta_t^{(j,H)}$". The $n_t^{(j,H)}$ satisfy $\sum_jn_t^{(j,H)}=H$ and $E(n_t^{(j,H)})=H\omega_j$, with normalised weights $\omega_j=w_t^{(j,H)}/\sum_jw_t^{(j,H)}$.
- **Quote (p. 5, summary of the algorithm, one pass per iteration $t$).** "3. Selection: Resample, according to a given selection scheme, $(\theta_t^{(j,H)},w_t^{(j,H)})_{j\le H}\to(\hat\theta_t^{(j,H)},1)_{j\le H}$."
- **What it shows for S1.** (b) of the brief is confirmed: selection is a step of every iteration $t$, there is no trigger, and the multinomial scheme draws the $H$ offspring independently, with replacement, with probabilities proportional to the weights. His resampled system $\hat\theta_t$ is also the object of the second limit of Theorem 1, so resampling at the last iteration is included.
- **Match: match (form).** Same ancestor law as S1 (independent, with replacement, probability $G_t(X^k)/\sum_lG_t(X^l)$, normalised weights). Two differences that do not affect the form: (i) the paper does not take an evidence factor, since its weights are "defined up to a multiplicative constant, which has no bearing anyway on the estimates" (p. 4), so the sentence "the evidence factor is taken before the draw" of S1 has no counterpart here and is not backed by Lit-1; (ii) the statement "no resampling after stage $T$" is a feature of our run, not addressed in the paper.

### Lit-1b. Theorem 1 (pp. 7–8)

- **Quote (p. 7).** "Theorem 1. If the selection step consists of multinomial resampling, and provided that the unit function $\theta_t\mapsto1$ belongs to $\Phi_t^{(1)}$ for every $t$, then for any $\varphi\in\Phi_t^{(d)}$, $E_{\pi_t}(\varphi)$, $V_t(\varphi)$ and $\hat V_t(\varphi)$ are finite quantities, and the following convergences in distribution hold as $H\to+\infty$:" followed (pp. 7–8) by $H^{1/2}\{\sum_jw_t^{(j,H)}\varphi(\theta_t^{(j,H)})/\sum_jw_t^{(j,H)}-E_{\pi_t}(\varphi)\}\to_D N\{0,V_t(\varphi)\}$ and $H^{1/2}\{H^{-1}\sum_j\varphi(\hat\theta_t^{(j,H)})-E_{\pi_t}(\varphi)\}\to_D N\{0,\hat V_t(\varphi)\}$.
- **Condition on the weights (p. 8).** "[The condition] implies that the weight function $\upsilon_t$ has finite moment of order $2+\delta$ with respect to $\tilde\pi_t$ … In practice this assumption will be fulfilled, for instance, whenever each weight function $\upsilon_t$ is bounded from above". It "also implies that $\Phi_t^{(d)}$ contains all bounded functions".
- **Opening phrase (a of the brief).** Confirmed: Theorem 1 opens with "If the selection step consists of multinomial resampling", i.e. the paper uses multinomial resampling as a hypothesis on the algorithm, as S1 does.
- **Independence structure, in the paper's own words (p. 8).** "The proofs of Theorems 1 and 2 … rely on an induction argument: conditional on past iterations, each step generates independent (but not identically distributed) particles, which follow some (conditional) central limit theorem." On systematic resampling, where the new system is "entirely determined by a single draw from a uniform distribution", the author says the extension "seems not straightforward" (p. 8; also p. 5: "We failed, however, to extend our results to this third selection scheme").
- **Match: match (form), weaker in conclusion.** S1 is the same algorithmic property. Theorem 1 asks nothing of the kernels, and on a finite model space our weights $G_t=e^{(\xi_t-\xi_{t-1})d}$ are bounded, so its weight condition holds. The theorem gives an asymptotic normal limit as $H\to\infty$; it gives no finite-$N$ bound, so it supports S1 as a standard hypothesis and the CLT cross-check of part 5(d), not any finite-$N$ claim. Part 5(d) is an extra use that `MERGED.md` says is not a credibility route; I did not check that our $\Sigma$ equals his recursion (3)–(5), which is outside this task.

### Lit-1c. Lemma A.3 (p. 19, proof continues on p. 20)

- **Quote (p. 19).** "Lemma A.3 (Selection, multinomial resampling). Let $\hat V_t(\varphi)=V_t(\varphi)+\operatorname{Var}_{\pi_t}(\varphi)$ and assume the particle system is resampled according to the multinomial scheme. Then, under the same conditions as in Lemma A.2, $H^{1/2}\{H^{-1}\sum_j\varphi(\hat\theta_t^{(j,H)})-E_{\pi_t}(\varphi)\}\to_DN\{0,\hat V_t(\varphi)\}$."
- **Quote from its proof (p. 19).** "Conditional on $\mathcal S_t$, $T_H$ is, up to a factor $H^{-1/2}$, a sum of independent draws from the multinomial distribution which produces $\bar\varphi(\theta_t^{(j,H)})$ with probability $w_t^{(j,H)}/\sum_jw_t^{(j,H)}$." Here $\mathcal S_t$ is the sigma-field generated by $(\theta_t^{(j,H)},w_t^{(j,H)})_{j\le H}$.
- **Correction to the brief, item (c).** `MERGED.md` expects Lemma A.3 to state "the condition on the independent weighted offspring used in the proof". It does not. Lemma A.3 is the selection-step half of the central limit theorem (it states a limit, "under the same conditions as in Lemma A.2", where the condition is $\theta_t\mapsto1\in\Phi_t^{(1)}$ and $\varphi\in\Phi_t^{(d)}$). The conditional independence of the offspring appears in its proof, quoted above, and in the general remark on p. 8. So the location supports the property "given the weighted population, the offspring are iid multinomial", but as proof text, not as a stated hypothesis.
- **Match: match (form) for the content used (conditionally iid multinomial offspring); the stated location is the proof, not the lemma's statement.**

**Lit-1 final line: VERIFIED** (for S1: Theorem 1 hypothesis, §2.1 selection step, and Lemma A.3 proof; correct item (c) as above; the evidence-factor sentence of S1 is not covered by this source).

---

## Lit-2. Marion, Mathews and Schmidler (2023)

J. Marion, J. Mathews and S. C. Schmidler, "Finite-sample complexity of sequential Monte Carlo estimators", *Annals of Statistics* 51(3), 1357–1375, DOI 10.1214/23-AOS2295 (Crossref: title, journal, volume 51, issue 3, pages 1357–1375, published 2023-06-01, authors Marion, Mathews, Schmidler: matches).

**Version read.** https://arxiv.org/pdf/1803.09365 is arXiv:1803.09365v3 [stat.CO], 18 Aug 2022, 19 PDF pages, headed "Submitted to the Annals of Statistics" (arXiv abstract page: v1 25 Mar 2018, v2 20 Nov 2018 withdrawn, v3 18 Aug 2022, comment "Revisions to the proof."). **This is the submitted manuscript, not the journal reprint.** I did not read the published version, so the journal's pages, numbering of conditions and any later edits are not checked. Page numbers below are those of arXiv v3. The task's page numbers (algorithm p. 3, AS2 p. 5) match v3.

### Lit-2a. Algorithm, steps (ii) and (iii) (§2.2, p. 3; probability space §2.3, p. 4)

- **Quote (p. 3, step (ii)).** "Sample a new set of particles with replacement according to the weights (multinomial resampling):" with law $\Pr(\tilde X_s^n=x\mid X_{s-1}^{1:N}=x_{s-1}^{1:N})\propto\sum_{n=1}^Nw_s(x_{s-1}^n)\,\delta_{x_{s-1}^n}(x)$. Step (i) is "Assign each particle an importance sampling weight equal to the unnormalized density ratio", $w_s=q_s/q_{s-1}$.
- **Quote (p. 3, step (iii)).** "Apply $t$ steps of the kernel $K_s$ to each re-sampled particle, producing $X_s^{1:N}$:" with $\Pr(X_s^n\in dx\mid\tilde X_s^n=\tilde x_s^n)=K_s^t(\tilde x_s^n,dx)$.
- **Joint law (p. 4, §2.3).** The three displayed equations make the $N$ resampled particles a product over $n$ given the previous population, and the moves a product over $n$ given the resampled population: $\Pr(X_s^{1:N}\in dx^{1:N}\mid\tilde X_s^{1:N})=\prod_{n=1}^NK_s^t(\tilde X_s^n,dx^n)$. The average weight $\hat w_s=N^{-1}\sum_nw_s(x_{s-1}^n)$ is defined on p. 4 ("The average weight at each step is …"). Proof section (p. 8): "t steps of $K_s$ are applied to each sample $\tilde X_s^n$ independently".
- **What it shows.** (a) Step (ii) text confirmed exactly. (b) Step (iii) confirmed: each resampled particle is moved on its own, with the same stage kernel for all particles, and the displayed joint law is a product. Resampling is done at every stage $s=1,\dots,S$, with no trigger, and there is no resampling after the last move, because the estimate is $\hat f=N^{-1}\sum_nf(x_S^n)$ (p. 4). The order within a stage is weights, resample, move, the order of S1–S2. The evidence factor is the average of the weights taken before the resampling, as in S1; the paper uses $\hat w_s$ only in its definition and not as an estimator of $Z$ in the theorem.
- **Match for S1: match.** Same: multinomial, every stage, independent draws given the previous population, weights are the ratio of consecutive unnormalised densities (our $G_t=e^{(\xi_t-\xi_{t-1})d}$ is such a ratio), no resampling after the last stage.
- **Match for S2: match (form).** Given the resampled population each slot is moved by a kernel depending only on its own state and the stage, with independent randomness. Our round is a kernel of the same type: a uniformly random order drawn afresh per slot and the single steps. The paper applies the fixed power $K_s^t$; we apply one round, which is also a kernel of the slot's state.

### Lit-2b. Assumption AS2 (p. 5), with the comparison for S3

- **Quote (p. 5).** "AS2. $K_s$ has limiting distribution $\mu_s$ with mixing time $\tau_s(\epsilon,\omega)$." Beside it: "AS1. Let $\sup w_s(x)\le W$ and $z_{s-1}/z_s\le Z$ so that for $s=1,\dots,S$: $\dfrac{q_s(x)/z_s}{q_{s-1}(x)/z_{s-1}}\le W\cdot Z$", and (p. 6) "AS3. $K_s$ is irreducible, aperiodic, and $\mu_s$-invariant with spectral gap $\rho_s$ and $0<\rho_s\le\rho\le1$", offered as a replacement of AS2.
- **Mixing time, §2.1 (p. 3).** $\tau(\epsilon,\omega)=\min\{t:\sup_{\nu\in\mathcal P_\omega(\mu)}\|\nu K^t-\mu\|_{TV}\le\epsilon\}$, defined for "an ergodic Markov kernel" $K$ "with limiting distribution $\mu$", from an $\omega$-warm start. §2.2 (p. 3): "we are given a collection of $\mu_s$ invariant Markov transition kernels $K_1,\dots,K_S$".
- **Where AS2 is used (Theorem 1, pp. 5–6).** "Assume AS1 and AS2. Fix $\epsilon>0$ and sample $X_0^{1:N}$ independently from $\mu_0$. Let 1. $N\ge\frac12\log(128S)\cdot\max\{9W^2Z^2,1/\epsilon^2\}$. 2. $t\ge\max_s\tau_s(1/(8NS),2)$. Then for any $f\in\mathcal F$ with $|f|\le1$: $|\hat f-\pi(f)|\le\epsilon$ with probability at least 3/4." (Page 5 holds the statement up to item 1; item 2 and the conclusion are on p. 6.)
- **Match for S3: stronger (as expected by the brief).** S3 asks only that every elementary step leaves $q_\varphi$ invariant, with the order of the steps drawn without looking at the state; it asks no rate. The paper's setting has invariant kernels (§2.2) and AS2 adds ergodicity with a mixing time from a 2-warm start, and Theorem 1 then runs the kernel for $t\ge\max_s\tau_s(1/(8NS),2)$ steps, a number that grows with $N$ and $S$. Our run uses a fixed single round per stage, so AS2 does not hold in the form of Theorem 1; S3 is strictly weaker and Lit-2 does not back it, it only places it. AS1 (bounded weights and bounded ratio of normalising constants) is a condition on the targets of the same kind as our finite $M_n$, not a condition used for S1, S2 or S3.

**Lit-2 final line: VERIFIED** (S1 and S2: steps (ii), (iii) and the product law, against arXiv v3 only; S3: AS2 is stronger, as the brief says). Caveat for the owner: v3 is the submitted manuscript; the journal reprint (Ann. Statist. 51(3), 1357–1375) was not read, so page numbers and numbering of AS1–AS3 refer to v3.

---

## Summary

| Item | Supports | Source read | Match | Verdict |
|---|---|---|---|---|
| Lit-1, Theorem 1 (pp. 7–8) | S1 | arXiv math/0508594v1 (IMS reprint pagination) | match (form); asymptotic conclusion only | VERIFIED |
| Lit-1, §2.1 selection step (pp. 4–5) | S1 | same | match (form); no evidence factor in the paper | VERIFIED |
| Lit-1, Lemma A.3 (p. 19) | S1 | same | match in content, but conditional independence is in the proof, not the statement (brief's item (c) corrected) | VERIFIED |
| Lit-2, steps (ii), (iii) (pp. 3–4) | S1, S2 | arXiv 1803.09365v3 (submitted manuscript) | match | VERIFIED |
| Lit-2, AS2 (p. 5) | comparison for S3 | same | stronger than S3 (mixing time, $t$ grows with $N$) | VERIFIED as a comparison |
