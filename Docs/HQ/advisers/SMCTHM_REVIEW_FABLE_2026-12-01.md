# Sampler theorems: independent review (HQ Fable adviser, 2026-12-01)

Read-only, at `origin/dept/theory` 9744e97b and `origin/writing/main` 0fd2cb7c. Written before reading Astra's report. Astra sent me two short summaries by message while I was working. One of them (a Hoeffding-type bound) I took up and re-derived; this is said where it is used. Numbering is the advisor brief's: Theorem 1 (density), Theorem 2(a)/(b) (selection), Corollary 1, Theorem 3 (misspecification, fixed candidates), Corollary 2. **UNVERIFIED** marks my own derivations and anything not checked against proof text, the specification or the literature.

Paths: `P/` = `Docs/Theory/proofs/`; `W3/` = `Theory_work/Wave3/`; `spec/` = `Docs/Writing/manuscript/spec/sections/`.

## Verdict

1. **A sampler guarantee that holds for every data set already exists and can be adopted now.** Given the frozen temperature grid, each island's evidence estimate is unbiased, the evidence-weighted inclusion estimate is unbiased, and $\hat Z/20$ is a 95% lower bound for $Z$. This holds for every number of particles.
2. **The gap the referee will ask about, "does your estimate converge to the posterior?", can be closed cheaply.** For fixed data and a frozen grid the algorithm is a textbook particle system on a finite space. Convergence as the number of particles $N\to\infty$, a central limit theorem and an explicit finite-$N$ bound all follow from standard results. Cost: about one week. None of it is uniform in $p$ without one extra quantity (item 4).
3. **An inheritance theorem for Theorem 2(b) is already proved, for any $N$, but only in the easy regime.** If the start law itself concentrates on the true model, the sampler's inclusion estimates, its median model and its evidence estimate all inherit Theorem 2(b), whatever $N$ and whatever the grid (W3-SAMP Theorem C). The honest reading: in that regime the start law has already done the work.
4. **A second, new inheritance statement with a rate for $N$ is cheap.** Let $M_n:=\max_S\Pi(S\mid D_n)/\pi_0(S)$, the largest factor by which the start law under-weights any model. If $N_n\gg M_n^2\,T_n\log p$, the sampler's output inherits Theorem 2(b). No assumption on how well the moves mix.
5. **Neither inheritance statement follows from the assumptions of Theorem 2.** Both ask that the block start law covers the posterior. When a true predictor is correlated with a predictor outside its block, $M_n$ grows exponentially in $n$ and $\pi_0(S_0)\to0$ (my calculation, **UNVERIFIED**). The method works in such designs in the simulations. No theorem explains why, and proving one is a research project (item C7 below), not a one-week task.
6. **Recommended:** two statements. *Theorem 4, the Monte Carlo guarantee (any data set):* unbiasedness, the finite-$N$ bound, and the $N\to\infty$ limit. *Theorem 5, inheritance of Theorem 2(b):* (i) for any $N$ if $\pi_0(S_0)\to1$; (ii) for $N_n\gg M_n^2T_n\log p$. Plus one free remark: under Theorem 3, the production run enumerates for all large $n$, so its output is the exact posterior.

## 1. What is already proved

All of this was checked against the statement files and the lock register (`P/LOCKED_PROOFS.md`), and the island algorithm against `spec/sp4_algorithms.tex` (Algorithm 5). I did not re-read the proofs line by line, and I did not read the code.

| Result | What it says | What the user gets | Adopt as is? |
|---|---|---|---|
| T09 (`P/T09_T7_kernel_validity/STATEMENT.md:41-47`) | The start sampler draws exactly from $\pi_0$. Every move, and the random-order round, leaves the tempered law invariant. A round is minorised: $K_\varphi(S,\cdot)\ge\varepsilon_\varphi q_\varphi(\cdot)$, with $\varepsilon_1=1/M$ | The algorithm targets the right posterior. No accuracy statement | Yes. No assumption on the data |
| T12 (i)–(iii) (`P/T12_T8_frozen_run_identities/STATEMENT.md:58-66`) | For any frozen grid and any $N\ge1$: $E[\hat Z_r]=Z$ and $E[\hat Z_r\,\widehat{\mathrm{PIP}}_{r,j}]=Z\cdot\mathrm{PIP}_j$; $E\log\hat Z\le\log Z$; the pooled $\hat Z$ is unbiased | An unbiased evidence estimate. The inclusion estimate is unbiased only when weighted by the evidence | Yes. Already in the paper as prose (`01_model.tex:403-407`) |
| T12 (iv.b) (`:70`) | The reported equal-weight estimate has bias $-\mathrm{Cov}(\widehat{\mathrm{PIP}}_{r,j},\hat Z_r)/Z$ | So the bias is at most half the coefficient of variation of $\hat Z_r$ (Cauchy–Schwarz; my remark, **UNVERIFIED**) | As a remark |
| T31 (i) (`P/T31_T22_certificates/STATEMENT.md:59-61`) | $P(Z\ge\hat Z/20)\ge0.95$ | A one-sided limit for $Z$. Not an interval, and not valid conditional on a diagnostic (T12 iv.e) | Yes. Already in the paper (`01_model.tex:495-501`) |
| T11 (iii); W3-SAMP D (`W3/W3-SAMP/STATEMENT.md:97-105`) | The chance that a given model is never drawn from $\pi_0$ is exactly $(1-\pi_0(S))^{Q}$, $Q$ the number of start draws | The best model found equals the true HPM unless none of the draws hits it | Yes |
| T20 (i)–(ii) | "Certified" means: no scored neighbour is strictly better. If $\Pi(S_0\mid D_n)>1/2$ and a scan is centred next to $S_0$, the search ends at $S_0$ | The meaning of the certified flag | Yes, as a definition-level remark |
| W3-SAMP C (`W3/W3-SAMP/STATEMENT.md:149-163`), registry PROVED-CHECKED | With $a:=\max$ of the odds against $S_0$ under the start law and under the posterior: $E\lvert\hat Z_r/Z-1\rvert\le2a$; $E\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\rvert\le22a$; $P(\widehat{\mathrm{MPM}}\ne S_0)\le44a$. Any $N$, any grid | The sampler inherits Theorem 2(b) when the start concentrates | Yes, after a restatement (C4 below) |
| W3-SAMP TR (`:165-177`), PROVED-CHECKED | Each round at the last temperature refreshes a particle from the posterior with probability at least $1/M$. Error $\le 21\,o_1+(1-1/M)^{L}$, $L$ the burn-in rounds | Inheritance when $M_n=o(\log n)$. Says nothing about $\hat Z$ | Yes, but the condition is strong |
| W3-SAMP LT♯ (`:126-147`), PROVED-CHECKED | Errors of the inclusion estimates can occur only on runs whose evidence estimate collapsed: $P(\text{error}\ge u,\ \hat Z_r\ge\eta Z)\le 21\,o_1/(u\eta)$ | A diagnostic reading: a wrong answer needs $\hat Z_r\ll Z$. The assumption "no collapse" is about the algorithm, not the data | Not as a headline |
| T13, T14 (i), T15, T22, T23 (ii), T25 (iv), T27 (i), T21 | Grid, occupancy, start-mass and composition facts, most under named unproved conditions (BASIN, PW2, EXP′, H24) | Internal tools | No |

Two cautions on adoption.
- The locked statements are for method v3.0 with four islands. The code bridge to the coded island is W1-N1 Lemma B at pin 4676af6, and HQ erratum E1 (`W3/ERRATA_W3-SAMP.md`) says the identities are for the *uninterrupted* run and its calibration; for the actual run only bounds of the form $P(\text{completed and wrong})\le\dots$ transfer. The paper's wording "for a run that is not interrupted" already respects this. Whether v3.1.1 changed the island law after 4676af6: the spec says no; I did not check the code. **UNVERIFIED.**
- The paper now reports $\widehat{\mathrm{MPM}}$, not the best model found (`01_model.tex:461-475`). So the earlier "reported model equals the true model for every seed" theorem (W3-RM, through the deterministic search from the start mode) is now a statement about the stored best model, not about the reported model. The reported model depends on the particles, which is exactly what W3-SAMP addresses.

## 2. Candidate theorems

Notation. Data fixed unless said otherwise. $\Omega$ the model space, $\Pi(\cdot\mid D_n)$ the exact posterior on models, $\pi_0$ the block start law, $0=\xi_0<\dots<\xi_T=1$ the frozen grid, $N$ particles per island, $R$ islands, $d(S)$ the log ratio of the posterior score to the start score, so that $\Pi(S\mid D_n)/\pi_0(S)=e^{d(S)}/E_{\pi_0}e^{d}$ and
$$M:=\max_{S\in\Omega}\frac{\Pi(S\mid D_n)}{\pi_0(S)}\ \ge1 .$$
Standing idealisations, as in the locked proofs: exact arithmetic, ideal random numbers, the grid fixed before the final run's random numbers are drawn, the run not interrupted.

**C1. Unbiasedness (proved).** For every data set, every frozen grid and every $N\ge1$: $E[\hat Z_r]=Z$, $E[\hat Z_r\widehat{\mathrm{PIP}}_{r,j}]=Z\,\mathrm{PIP}_j$, $P(Z\ge\hat Z/20)\ge0.95$. Assumptions: the idealisations only. Uniform in $p$: yes (exact). Cost: 1–2 person-days to restate for $R$ islands and v3.1.1. Risk: low. Literature: Del Moral (2004); the only project-specific content is "given the frozen calibration".

**C2. Limit as $N\to\infty$ (new write-up, classical).** For every data set and frozen grid, as $N\to\infty$: $\widehat{\mathrm{PIP}}_j\to\mathrm{PIP}_j$ and $\hat Z\to Z$ almost surely; $\sqrt N(\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j)$ and $\sqrt N(\hat Z_r/Z-1)$ are asymptotically normal; hence $\widehat{\mathrm{MPM}}=\mathrm{MPM}$ for all large $N$ when no $\mathrm{PIP}_j$ equals $1/2$, and the best model found is the HPM for all large $N$.
- Why it is standard: the state space is finite, the incremental weights $e^{(\xi_t-\xi_{t-1})d}$ are bounded and positive, resampling is multinomial at every step, and the moves leave each tempered law invariant. That is the setting of Chopin (2004, Theorem 1) and Del Moral (2004, Chapter 9). The burn-in and measured rounds have no resampling; they are handled by treating the whole path after the last resampling as one terminal move on path space, with the recorded Gibbs probabilities as a bounded function of the path. (My reduction; **UNVERIFIED** until written out. The theorem numbers are from memory.)
- Adaptivity is not an issue: the grid is frozen, so the adaptive-SMC theory of Beskos, Jasra, Kantas and Thiery (2016) is not needed. It would be needed only if the calibration particles were sent to infinity together with $N$; state the theorem given the frozen grid and this is avoided.
- Uniform in $p$: no. The asymptotic variance depends on the data.
- Cost: 3–5 person-days with review. Risk: low.

**C3. Finite-$N$ bound (new; short proof).** For every data set, frozen grid, $N\ge1$ and $\alpha\in(0,1)$, put $\varepsilon:=\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. With probability at least $1-\alpha$ over the final run, for every island $r$ and predictor $j$,
$$\Big\lvert\frac{\hat Z_r}{Z}-1\Big\rvert\le M\varepsilon,\qquad \big\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathrm{PIP}_j\big\rvert\le\frac{M\varepsilon}{1-M\varepsilon}\quad(M\varepsilon<1),$$
and the same bounds hold for the pooled estimates. Also $P(\text{the HPM is never scored})\le\exp\{-RN(T+L+5)\,\Pi(\mathrm{HPM}\mid D_n)/M\}$.
- Proof idea: rescale the weights to $G_t=e^{(\xi_t-\xi_{t-1})(d-\max d)}\le1$. The unnormalised particle estimate minus its mean is a martingale with $N(T+1)$ increments, each of size at most $1/N$; apply the Azuma–Hoeffding inequality. The normalising constant of the rescaled model equals $E_{\pi_0}e^{d-\max d}=1/M$ exactly, which is where $M$ enters. Astra proposed the Hoeffding route with the constant $e^{\max d-\min d}$; I re-derived it and find the constant can be taken as $M\le e^{\max d-\min d}$. **UNVERIFIED** until line-checked.
- Assumptions: the idealisations only. No mixing condition: the bound holds for any invariant moves.
- What it is and is not: it is a rate, not an error bar. At $N=2{,}500$, $T=60$, $p=10^6$ it gives $\varepsilon\approx0.5$, which is vacuous. It is also no better than plain importance sampling from $\pi_0$, whose error is about $\sqrt{M/N}$; it does not show what tempering buys. The practical error bar remains the spread of the island estimates, justified by C2.
- Uniform in $p$: uniform over all data sets with a given $(M,T)$; $p$ enters only through $\log p$.
- Cost: 3–5 person-days with a line check. Risk: low.

**C4. Inheritance for any $N$ when the start concentrates (proved; restate).** Assume the assumptions of Theorem 2(b), and $\pi_0(S_0)\to1$ in probability. Then for every $N\ge1$ and every frozen grid: $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\rvert\to0$ and $\hat Z/Z\to1$ in probability, and $P(\text{the run completes and }\widehat{\mathrm{MPM}}\ne S_0)\to0$. With rates: all three errors are $O_P(r_n+\text{start odds against }S_0)$.
- Source: W3-SAMP C (v), with Theorem 2(b) supplying $1-\Pi(S_0\mid D_n)=O_P(r_n)$.
- The assumption $\pi_0(S_0)\to1$ is the weak point. The proved start-law theorems (W3-START2, `W3/W3-START2/STATEMENT.md:93-135`) derive it from a "visibility" condition and a "no leakage" condition (covariances between outside nulls and true predictors of order $n^{-1/2}$). Those are not readable assumptions. As a hypothesis stated directly on $\pi_0$ it is readable, and honest.
- Uniform in $p$: yes, given the hypothesis. No condition on $N$, $T$ or the moves.
- Cost: 3–6 person-days (reader version, re-check under erratum E1 and v3.1.1, council). Risk: low to medium.

**C5. Inheritance with a rate for $N$ (new; corollary of C3).** Assume the assumptions of Theorem 2(b), and $M_n^2\,(T_n+1)\log p=o_P(N_n)$. Then the conclusions of C4 hold. For the stored best model, $M_n=o_P(N_nT_n)$ suffices.
- Covers the production rule $N=\max(2500,n,p)$ whenever $M_n=o_P(\sqrt{p/(T_n\log p)})$.
- Under Theorem 2(a) alone it gives screening: every strong true predictor has $\widehat{\mathrm{PIP}}_j\ge1-O_P(r_n)-o_P(1)$. C4 does not give this.
- Cost: 1–2 person-days after C3. Risk: low.

**C6. Theorem 3 in production (free remark).** With a fixed candidate set, the production run enumerates the model space once $2^{\lvert\mathcal C\rvert}\le(5N^{\mathrm c}_0+4N_0)\lvert\mathcal C\rvert$, which holds for all large $n$ because $N_0\ge n$ (`spec/sp4_algorithms.tex`, Algorithm 1, the exact-branch line; the same fact is recorded as W2-APP Lemma ENUM (ii), whose status I did not check). An exact run reports the exact inclusion probabilities, median model and evidence. So Theorem 3 holds verbatim for the algorithm's output, for all large $n$. Cost: under one person-day. Not true for the 1M variant with $N$ fixed (only up to 17 candidates, `W3/PSMC-S0/AUDIT_N.md` row 7).

**C7. Inheritance in general correlated designs (not provable at reasonable cost).** Statement wanted: under Theorem 2(b)'s assumptions alone, with $N_n$ polynomial, the sampler's output inherits Theorem 2(b).
- Why C4 and C5 do not give it: if a predictor $l$ outside the blocks of the true predictors has a fixed correlation with the signal, its block table alone gives it a Bayes factor of order $e^{cn}$, so the start law includes it, $\pi_0(S_0)\lesssim pe^{-cn}$ and $M_n\gtrsim e^{cn}/p$ (my calculation, **UNVERIFIED**; consistent with the leakage conditions that the start-law theorems need). Autoregressive and equicorrelated designs are of this kind.
- What then makes the method work is the Gibbs sweep over all $p$ predictors at the last temperature, which removes such extras. For the deterministic search this is proved (W3-RM, under a "leakage set" assumption). For the particles it is the unproved terminal-repair step (T24; the BASIN condition of T23 is assumed, not proved).
- Two routes, both research: (a) prove the BASIN condition from design conditions; (b) a mixing-time route in the style of Yang, Wainwright and Jordan (2016) or Zhou et al. (2022), then a sample-complexity result in the style of Marion, Mathews and Schmidler (2023) or Mathews and Schmidler (2024). Those results assume the kernels are iterated to their mixing time at each temperature; our engine does one round per temperature, so they do not apply as stated (from memory, **UNVERIFIED**).
- Cost: (a) 15–30 person-days, (b) 30–60 or more. Risk: high for both, and the assumptions of (a) would again be of the leakage-set kind.

Not recommended as a headline: LT♯ (assumption about the algorithm), TR (needs $M_n=o(\log n)$, which is stronger than C5's condition at the production $N$), and any bound whose constant is $e^{\max d-\min d}$ expressed through $n$ and $p$ only. Astra reports such an envelope, $N\gg(n+1)^{2[(K+1)\nu+K]}\dots$; it is true as a boundary remark, but a referee would read it as "no rate".

## 3. Coverage

| | Production engine v3.1.1 | 1M variant (16 islands of 2,500; 512-particle pilot; grid from the pilot alone; thresholded block map; no restart) |
|---|---|---|
| C1 unbiasedness | Covered, through the W1-N1 code bridge (pin 4676af6) | The mathematics covers it: any $N$, any frozen grid, any partition (T09's proof uses only that the blocks partition $[p]$, `PROOF_v3.tex:75`), any number of islands by linearity. A grid fixed from the pilot alone is still fixed before the final run. "No restart" helps: nothing is conditioned on a diagnostic. **Missing:** a code bridge for the new engine. The spec says "no theorem covers it" (`spec/sp4_sampler.tex:121-123`) |
| C2, C3 | Covered, as statements about the island run with $N$ particles on a frozen grid | Same as C1. C3 is numerically vacuous at $N=2{,}500$ |
| C4 | Covered | Covered given the hypothesis: Theorem C is free of $N$, $T$ and the number of islands, and the start-law results allow any design-measurable partition with blocks of at most 16 |
| C5 | Covered; the condition is on $N=\max(2500,n,p)$ | The condition reads $M_n^2T_n\log p=o(2500)$, i.e. it is not an asymptotic statement for fixed $N$ |
| C6 | Covered | Not covered beyond 17 candidates |

What would cover the 1M variant: one code-conformance lemma showing that an island of the new engine has the law of the frozen run (per-particle counter-based random numbers, batched scoring, the truncated sum of Gibbs probabilities, the plain mean over 16 islands). The floating-point differences (about $10^{-9}$ relative, and a truncation of at most $2^{-63}$ per term) sit under the exact-arithmetic idealisation, as in production. Estimate: 3–5 person-days of code reading by Theory or Engineering. PSMC-S0 audited the premises for any $N$ and any frozen calibration (`W3/PSMC-S0/AUDIT_N.md` §2) but is advice, not a checked proof.

## 4. Bottom line

**True and provable at reasonable cost** (about two weeks in total, low risk): C1 + C2 + C3 as one theorem on the Monte Carlo error for fixed data, and C4 + C5 as one theorem saying when Theorem 2(b) carries over to the output, with C6 as a remark. Both are readable from the statement: the only new symbol is $M_n$.

**What the paper can claim today, from existing proofs alone:**
- the moves and the start sampler are exact (T09);
- given the frozen grid, each island's evidence estimate and the pooled one are unbiased, and $\hat Z/20$ is a 95% lower limit (T12, T31);
- the evidence-weighted inclusion estimate is unbiased; the reported equal-weight one is not, and its bias is $-\mathrm{Cov}(\widehat{\mathrm{PIP}}_r,\hat Z_r)/Z$ (T12);
- if the start law concentrates on the true model, then under Theorem 2(b) the reported inclusion probabilities, the reported median model and the evidence estimate are consistent for any number of particles (W3-SAMP C), with the erratum's "run completes and is wrong" form;
- list quantities: $Z_{\mathcal T}\le Z$ for every run, and $\lvert\mathrm{pip}_{\mathcal T}(j)-\mathrm{PIP}_j\rvert\le1-\Pi(\mathcal T\mid D_n)$ (elementary; recorded as manager-checked in `Theory_work/Dept/assess/SMC_LIT/REPORT.md:76`).

**What the paper cannot claim:** that the sampler's output inherits Theorems 1–2 under their own assumptions. Theorem 1 has no counterpart at all for the particle output (the algorithm does not report a density; a list-based version needs the list to carry the posterior mass, which is not proved). For Theorem 2 the inheritance needs a condition on the start law.

## Sources (bibliographic details checked by web search; theorem contents from memory)

- [Marion, Mathews and Schmidler (2023), Annals of Statistics 51(3)](https://projecteuclid.org/journals/annals-of-statistics/volume-51/issue-3/Finite-sample-complexity-of-sequential-Monte-Carlo-estimators/10.1214/23-AOS2295.full)
- [Mathews and Schmidler (2024), Annals of Applied Probability](https://scholars.duke.edu/publication/1617235)
- [Beskos, Jasra, Kantas and Thiery (2016), Annals of Applied Probability 26(2)](https://projecteuclid.org/journals/annals-of-applied-probability/volume-26/issue-2/On-the-convergence-of-adaptive-sequential-Monte-Carlo-methods/10.1214/15-AAP1113.full)
- [Cérou, Del Moral and Guyader (2011), Annales de l'IHP 47(3)](https://www.numdam.org/item/AIHPB_2011__47_3_629_0)
- Chopin (2004), Annals of Statistics 32(6); Del Moral (2004), *Feynman–Kac Formulae*; Yang, Wainwright and Jordan (2016); Zhou, Yang, Vats, Roberts and Rosenthal (2022): not re-checked.

## Addendum after the exchange with Astra (the text above is unchanged)

- **C6, 1M variant.** The remark "only up to 17 candidates" is wrong for the 1M engine: Astra read the frozen tag and it has no enumeration branch at all. The figure 17 is what the production rule would give with $N$ fixed; it is not a property of that engine.
- **C5, rate.** Astra found a sharper route, which I checked by hand: $\operatorname{Var}(\hat Z_r/Z)\le M(T+1)/N$ for every data set, and then, with the proved transfer lemma LT♯, $E\max_j\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\rvert\le21\,o_1+\tfrac12\sqrt{M(T+1)/N}$. So $M_n(T_n+1)=o_P(N_n)$ suffices in place of $M_n^2T_n\log p=o_P(N_n)$. **UNVERIFIED** until line-checked.
- **Section 1, first caution.** Astra compared pin 4676af6 with the v3.1.1 tag: the island code is identical. That removes my UNVERIFIED mark there.
- **Verdict item 5.** Astra supplied a cleaner example (equally correlated predictors, $p=n$, one true predictor), stated as a bound on $\pi_0(S_0)$ only.
- **C3, last bullet.** "The practical error bar remains the spread of the island estimates" overstates it. The spread is a diagnostic; it cannot see an error common to all islands.

## Theorem 5 follow-up (owner's questions of 2026-12-01; written before reading Astra's follow-up)

Astra sent me two short summaries by message while I worked (its recommendation, and the formulas of its check of the example). I had already derived the example myself; I did not open its report section until this one was written. "(i)" is $\pi_0(S_0)\to1$ in probability; "(ii)" is $M_n(T_n+1)=o_P(N_n)$. $o_0$ and $o_1$ are the odds against $S_0$ under the start law and under the posterior.

### F1. Is (i) the best single assumption?

Yes, for a theorem that can be had now. It is the only candidate that is proved, holds for any $N$, and covers the evidence estimate as well as the selection.

| Criterion | (i) $\pi_0(S_0)\to1$ | (ii) $M_n(T_n+1)=o_P(N_n)$ |
|---|---|---|
| Readable | Yes: one line, no new symbol | Needs $M_n$, a maximum over all models |
| Can a user judge it? | Partly. $\pi_0(S)$ is exactly computable for any model $S$ from the block tables and the normaliser. With known truth (simulations): evaluate $\log\pi_0(S_0)$. With real data: the start mode's mass $\max_S\pi_0(S)$ is an upper bound for $\pi_0(S_0)$, so a small value refutes (i); and the mass at the reported model can be reported | No. $M_n$ cannot be computed |
| Strength | Not comparable with (ii). Works for fixed $N$ (the 1M variant) | Allows $\pi_0(S_0)$ as small as $T/N$, but fails as a limit statement when $N$ is fixed, and needs the maximum over all models |
| Status | Proved (W3-SAMP Theorem C) | New, UNVERIFIED |
| Referee | "You assume the starting distribution is already right." Acceptable if the paper says so itself | Harder to read, impossible to verify |

**A single assumption covering both?** Both proofs use the same thing: the island evidence estimate must not fall far below $Z$, i.e. $E(1-\hat Z_r/Z)^+\to0$. Then $E\max_j\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\rvert\le21\,o_1+E(1-\hat Z_r/Z)^+$, and (i) and (ii) are two ways to bound the last term (by $o_0\vee o_1$, and by $\tfrac12\sqrt{M(T+1)/N}$). But that common condition is about an output of the algorithm, not about the data or the design. I do not recommend it as the assumption. The condition I would expect to be the natural common one, $o_0/N_n\to0$ ("each island starts with many particles on the true model"), is what plain importance sampling from $\pi_0$ needs; I could not prove that it suffices for the multi-stage sampler without a condition on the moves. **UNVERIFIED, open.**

**A primitive design condition implying (i)?** Proved: independent Gaussian predictors with effects bounded away from zero give $o_0=O_P(\sqrt{\log n/n})$ (W3-START2-R, examples table, row G-1, `Theory_work/Wave3/W3-START2-R/STATEMENT.md:206-207`; I read the statement, not the proof). For block-diagonal correlation with at most one true predictor per group the proved conclusion is weaker: the start law concentrates on models that contain $S_0$ and add predictors from the true predictors' groups (row G-2, `:208-209`). That is not (i). I know of no proved, readable design condition beyond independence that gives (i).

**A weaker assumption for part of the output (new, short, UNVERIFIED).** If only $RN_n(T_n+L_n+5)\,\pi_0(S_0)\to\infty$ (the true model is drawn from the start law at least once), then under Theorem 2(b) the true model is scored with probability tending to one. So the stored best model is $S_0$, the list median model is $S_0$, the list inclusion probabilities are within $1-\Pi(S_0\mid D_n)$ of the truth indicators, and $Z_{\mathcal T}/Z\to1$. Both (i) and (ii) imply this condition. It says nothing about the particle-based inclusion estimates or the reported median model.

**A checkable variant (new, UNVERIFIED).** On the event that $S_0$ is in the returned list, $Z\le Z_{\mathcal T}/\Pi(S_0\mid D_n)$, so $\hat Z_r/Z\ge\Pi(S_0\mid D_n)\,e^{-G_r}$ with $G_r:=\log Z_{\mathcal T}-\log\hat Z_r$, a number the run reports. With the proved transfer bound LT♯(b′): for every fixed $g$,
$$P\big(\text{completes},\ S_0\text{ scored},\ \max_rG_r\le g,\ \widehat{\mathrm{MPM}}\ne S_0\big)\le\frac{42R\,e^{g}\,o_1}{\Pi(S_0\mid D_n)}\to0 .$$
In words: under Theorem 2(b), a run that scored the true model and whose evidence gap is small reports the true model. It is silent when the gap is large. Optional; 2–3 person-days.

### F2. The weak point

**Re-check of the example (my own derivation).** $p\ge17$ predictors, jointly Gaussian with unit variances and common correlation $\rho\in(0,1)$; $y=\beta x_1+\varepsilon$, $\beta\ne0$ fixed; $p\le n^A$.
1. Theorem 2(b)'s assumptions hold: Gaussian linear model; $s_0=1$; every correlation matrix has smallest eigenvalue $1-\rho$, which gives the collinearity and identifiability conditions with $\varphi^2=1-\rho$; the effect is fixed, so the bounded-effect condition holds and the threshold condition holds for large $n$.
2. A block has at most $16$ members, so at least one of $x_2,\dots,x_{17}$ is outside the block of $x_1$. Call it $l$. Which one it is depends on the data; all sixteen sample correlations with $y$ converge to $\rho_y:=\rho\beta/\sqrt{\beta^2+\sigma^2}\ne0$.
3. For a single standardised predictor the score formula gives $G=n-1$, $H=n^2$, determinant ratio $n$ and $Q=(n-1)\{1-(1-1/n)\hat r_l^2\}$. So $\mathrm{BF}(\{l\})=n^{-1/2}\big[(0.02+n-1)/(0.02+Q)\big]^{0.01+n/2}\ge e^{cn}$ with probability tending to one, for any $c<-\tfrac12\log(1-\rho_y^2)$.
4. The block of $l$ contains no true predictor, so $\pi_0(S_0\cup\{l\})=\pi_0(S_0)\cdot\{w(2)/w(1)\}\cdot\mathrm{BF}(\{l\})$ with $w(2)/w(1)=1/(p-1)$. The left side is at most one, so $\pi_0(S_0)\le(p-1)e^{-cn}$.
5. Hence (i) fails, and $M_n\ge\Pi(S_0\mid D_n)/\pi_0(S_0)$ grows exponentially, so (ii) fails for polynomial $N$.

The example stands. It bounds the start mass of the true model only. It does not show that the sampler fails.

**Numerical check.** My own re-implementation in R of the score, the size prior and the block start law, from the formulas of T12 §0; not the project's code. Blocks by complete linkage, top-down cut and next-fit packing. One or two simulated data sets per row. **UNVERIFIED against the engine.**

| Design | Setting | $\log\pi_0(S_0)$ | Start mode |
|---|---|---|---|
| Equicorrelated, $\rho=0.5$, $\beta=\sigma=1$, $p=64$ | $n=100$; $200$; $400$; $800$ | $-54$ to $-85$; $-107$ to $-109$; $-170$ to $-266$; $-802$ to $-894$ | contains $x_1$ plus 9 to 36 others; supersets of $S_0$ carry all the start mass |
| S1-like: autoregressive $0.6$, S1's ten coefficients, SNR 3 | $n=500$, $p=256$, truth in 2–3 blocks | $-7.0$ to $-7.9$ | misses 1 true predictor; its score is 32–45 below the truth's |
| same, thresholded block map with cap 14, columns shuffled | $n=500$, $p=196$ | $-17.7$ | 1 missing, 1 extra |
| same, truth inside one block | $n=1000$, $p=256$ | $-0.49$ | equals $S_0$ |
| S2-like: $n=100$, $p=1000$, ten unit coefficients, strongest signal ($\nu=6$), spread support | $\rho=0$; $0.35$; $0.7$ | $-28$; $-38$; $-46$ | misses 7; 10; 10 true predictors |
| S2-like, block support | $\rho=0.35$; $0.7$ | $-21$; $-45$ | misses 5; 6 |

Two things follow.
- The equicorrelated numbers match the derivation: the bound of step 4 held in all eight runs and the decay is linear in $n$.
- On S1- and S2-like data at the paper's sample sizes the start law is not concentrated on the truth, even with independent predictors. The reason is not leakage but the opposite: each block sees only its own true predictor, with the other true predictors acting as noise, so several true predictors are invisible to their blocks (and in S1 neighbours of opposite sign mask each other). As a statement about the limit $n\to\infty$ with fixed effects, (i) still holds for independent predictors (row G-1).

**Is the 1M result consistent with (i) failing while the sampler works?** Yes, and my S1-like rows show the same picture at small scale. When the truth is split over blocks, $\pi_0(S_0)$ is small and the start mode is not the truth. The particles reach the truth through the moves as the temperature rises, each added true predictor making the others visible. Two consequences, both heuristic and **UNVERIFIED**:
- The selection outputs can be right while the evidence estimate is too low. If the particles follow the tempered law with a delay, the weights do not see the mass that the moves transport. This agrees with the reported cases $\log\hat Z<\log Z_{\mathcal T}$ and with the earlier census (median $\log\hat Z_r$ rising with $N$, one island far above the rest; `Theory_work/Dept/research/PSMC_DIGEST.md` §3).
- So the assumption that describes these runs is not about the start law, and not about the evidence. It is about the moves at the last temperatures: from the models where the start law puts the particles, the true model is reached by single additions, deletions or swaps that each raise the posterior score. A theorem under such an assumption would give the selection conclusions of Theorem 5 but not the evidence one. It is not proved: this is row G of the joint memo (the unproved terminal-repair step). Estimate 15–30 person-days, high risk, and the assumption would have to be derived from design conditions to be credible.

**How to handle the weak point in the paper.** Option (b), plus a diagnostic, plus the one proved example:
- state (i) as the theorem's only extra assumption and call it sufficient, not necessary;
- one remark: it holds for independent predictors (proved); it does not follow from Theorem 2's assumptions (the equicorrelated example, as a short proposition or a two-line remark);
- one sentence saying that the simulations do not rely on it;
- report the start mass of the reported model as a run diagnostic (a reporting field, computed from quantities the engine already has; the method does not change);
- (ii) as a remark, not as a second case.

Not option (a) for S1/S2: no proposition "(i) holds in S1/S2" is available. S2 with $\rho=0$ is covered in the limit by row G-1. For autoregressive predictors with fixed effects the example's mechanism applies (a predictor just outside a true predictor's block has a fixed correlation with the response), so (i) fails in the limit as well; this is **UNVERIFIED** for the autoregressive case. S1's effects are of order $\sqrt{\log p/n}$, so there it depends on the SNR constant.

### F3. Recommended Theorem 5

**Statement.** Assume the hypotheses of Theorem 2(b), and assume that the block start law concentrates on the true model: $\pi_0(S_0)\to1$ in probability. Then, for any number of islands $R\ge1$, any number of particles $N\ge1$ and any frozen temperature grid (all may depend on $n$ and on the calibration), the run that is not interrupted satisfies
$$\max_j\big\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big\rvert\to0\quad\text{and}\quad\hat Z/Z\to1\quad\text{in probability},$$
$$P\big(\widehat{\mathrm{MPM}}=S_0\ \text{and the best model found is }S_0\big)\to1 .$$
All three errors are $O_P(\sqrt{\log n/n}+o_{0,n})$. For the actual run: the probability that it completes and one of these fails tends to zero.

**Plain English.** If the start law already concentrates on the true model, then the inclusion probabilities, the selected model and the evidence that the sampler reports are consistent, whatever the number of particles and the temperature grid.

**Extra assumptions beyond Theorem 2(b):** one.

**Proved or new.** Proved: the finite bounds $22a$, $2a$, $44a$ with $a=o_0\vee o_1$ (W3-SAMP Theorem C, PROVED-CHECKED), the best-model clause (same theorem, clause C-iv, with the tie rule), and $o_1=O_P(\sqrt{\log n/n})$ (Theorem 2(b)). New work: the reader version, $R$ islands in place of four (averaging), the "completes and is wrong" reading of the HQ erratum, and the remarks. Nothing new to prove.

**Cost and risk.** 3–6 person-days with review, plus 1–2 for the remarks and the diagnostic. Mathematical risk: low. The risk is in how it is received, since it describes the regime in which the start law has already found the model; the remarks above are how to meet that.

**Before the wording is fixed, one cheap check:** have Engineering evaluate $\log\pi_0(S_0)$ with the real engine on a handful of stored S1, S2 and 1M data sets (the truth is known). About one person-day. It confirms or corrects my table, and it decides how the sentence about the simulations is worded.

### Addendum to the follow-up, after the exchange with Astra (the section above is unchanged)

- **Discovery condition (F1).** The right general form is $(1-\pi_0(S_0))^{D}	o0$ with $D=RN(T+L+5)$ the number of start draws. That is what (i) implies for any $N$; the form $D\pi_0(S_0)	o\infty$ which I wrote is implied by (i) only when $D	o\infty$. The conclusion also needs $\Pi(S_0\mid D_n)>1/2$, so that the store keeps $S_0$ as its best model.
- **Checkable variant (F1).** Astra checked the derivation and sharpened it: no factor $R$ is needed, and the bound should be read for fixed data and calibration as $\min\{1,\,42\,e^{g}o_1/\Pi(S_0\mid D_n)\}$. It bounds a joint bad event; it is not a statement conditional on a clean diagnostic.
- **Wording (F2).** My sentence that the simulations are "not in the regime of (i)" is too strong: a few finite samples cannot refute a limit statement. The joint section says only that the start mass was small in the data sets I simulated.
- **1M context (F2).** The true model can also be found through start draws, rejected proposals, the block tables or the local search, not only through the moves; and a score-raising path does not by itself bound the time to reach or keep $S_0$.
- **Design examples (F1).** Astra points out that the same examples table also proves start concentration for one correlated design (row F-2: one true predictor and fifteen predictors correlated with it, with a signal of order $\sqrt{\log n/n}$). So independence is not the only proved case; it is the readable one.
