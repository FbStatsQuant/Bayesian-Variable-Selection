# Bridge problem: brief for an independent theorist (HQ, 2026-12-05)

You are one of several theorists. Each works alone; do not look for or contact the others.

## 1. The question
SMC-BVS is a sequential Monte Carlo sampler for Bayesian variable selection in the Gaussian linear model with $p\le n^A$ predictors. Theorem 2 (below) proves that the **exact** posterior concentrates on the true model:
$$\Pi(S_0\mid D_n)\to1 .$$
Nobody computes the exact posterior at large $p$. The sampler reports estimates instead: inclusion probabilities $\widehat{\mathrm{PIP}}_j$, the median model $\widehat{\mathrm{MPM}}=\{j:\widehat{\mathrm{PIP}}_j>1/2\}$, and the best scored model $\widehat{\mathrm{HPM}}$.

**Task: propose the strongest theorem(s) connecting Theorem 2 to what the sampler reports.** That is, statements of the form "under these assumptions, $\widehat{\mathrm{PIP}}_j\to\mathbf 1\{j\in S_0\}$ and/or $\widehat{\mathrm{MPM}}=S_0$ and/or $\widehat{\mathrm{HPM}}=S_0$ with probability tending to one", with assumptions and a proof sketch. You choose the form, the regime and the route. New ideas are especially welcome.

One existing approach relies on an **empirically measured condition on the run**. We want alternatives, ideally with **no empirical premise**.

## 2. The credibility rule (owner, binding)
An assumption is acceptable only if one of these holds:
1. **Literature.** A published paper uses it. Give the exact reference, and the theorem or condition number. Mark it "unverified"; a verifier will read the paper later.
2. **Fundamental.** It is already accepted and fundamental to the model, e.g. normal noise, $p\le n^A$, or a design choice of the algorithm we control.
3. **Empirical.** It has strong empirical support. Avoid this if you can.

**Owner preferences:**
- Design-agnostic assumptions on $X$ (designs are only examples).
- The polynomial high-dimensional regime $p\le n^A$; never call it "ultrahigh".
- Readable statements.
- Asymptotic results are fine.

## 3. You MAY propose small changes to the algorithm
For example an extra kernel, restarts, a burn-in schedule, a different start law, or more particles. Allowed if such a change would make a strong theorem provable. **Flag every such change separately**, with its likely computational cost.

## 4. What you are given (attached files, same folder)
- `p_setting.md` — notation (from the locked statements).
- `p_assump.md` — assumptions A1–A7′ (exact text).
- `p_thmS.md` — Theorem 2 ("Thm S") and Corollary 1 ("Cor S1"), exact text. You may use their conclusions as given.
- `p_thm4.md` — Theorem 4 (final): the full description of the algorithm (§1) and the statement (§2). Theorem 4 bounds the Monte Carlo error at fixed data as the number of particles $N$ grows. You may use it as a tool.
- `NUMBERING`: "Thm S" = Theorem 2, "Cor S1" = Corollary 1, "Thm D" = Theorem 1, "Thm M" = Theorem 3, "Cor M1" = Corollary 2.

## 5. Hard facts (do not contradict them)
**Obstructions.** Proved constructions, each satisfying A1–A7′:
- **O1.** Independent Gaussian columns with $p=n^\alpha$, $\alpha>1$. With probability tending to one there is a set of order $n/\log n$ null predictors around which local moves, with a point-mass independence proposal, miss $S_0$ from some starting point for any subexponential number of rounds. So A1–A7′ alone do not imply that local moves reach $S_0$ uniformly over starting points and proposals.
- **O2.** Two correlated nulls fitting opposite noise extremes hold a particle at $S_0\cup\{j,k\}$ for up to $C_0\log n$ rounds, for every proposal fixed before the data. (The claim fails if the proposal is the posterior itself.)
- **O3.** At a superset of $S_0$ of size $n^{2/3}$, some null predictor's conditional inclusion probability tends to one. So "every conditional inclusion probability points the right way at every model" is not implied by A1–A7′.

**Measured in our runs:**
- **Start mass of the truth.** With shuffled columns, $\pi_0(S_0)$ ranges from $e^{-7}$ to $e^{-50}$. On the same data with columns in index order it is 0.37. The block start law depends on the column order.
- **$M_n=\max_S\Pi(S\mid D_n)/\pi_0(S)$.** A plug-in value is about $2.5\times10^9$ on a $p=10^6$ run.
- **Posterior mass of the truth** at our sample sizes: $\Pi(S_0\mid D_n)\approx0.06$–$0.6$.
- **Recovery.** In simulations (S1: AR(1) design with $\rho=0.6$, $s_0=10$, coefficients $u\sqrt{\log p/n}\cdot(2,-3,2,2,-3,3,-2,3,-2,3)$) the sampler recovers $S_0$ exactly in 92–98% of fits at $u\in\{2,3\}$, $n\in\{500,1000\}$, $p\in\{500,5000\}$. At $p=10^6$, $n=500$ it is exact at $u=1.5,2,3$ and fails at $u=1$.
- **Beta-min.** These simulated signals lie far below the proved beta-min constant of Theorem 2(b): the multiplier is under 6 against at least 106.
- **Settings.** At $p=10^6$: $N=2{,}500$, $R=16$ islands, $T\approx34$–$60$ tempering steps, $L=9$ burn-in rounds, 4 measured rounds, block size at most 16, $B\le16$ neighbour swaps.

## 6. Rules
- Read only the files in this folder, plus the published literature (web allowed).
- Do NOT read these repo paths: `dept/theory-t5`, `dept/theory-thm5`, `dept/theory-t5-exp`, `Theory_work/Wave3/ADVISORS/thm5_assumptions`, `Theory_work/Dept/thm5`, `Theory_work/Dept/t5`.
- No compute on NOTS or Owls, and no repo edits. Small local symbolic or numeric checks are fine.
- Math in LaTeX. Be thorough: think the problem through and try routes that may not be obvious.

## 7. Output (write to your own file, named in your task)
Up to **3 candidate theorems**, ranked. For each:
1. the statement, in LaTeX;
2. each assumption, with the credibility route it could pass (and the exact reference if literature);
3. any algorithm change, flagged, with its cost;
4. a proof sketch: the key lemmas and where each assumption is used;
5. whether it is consistent with O1–O3 and the measured facts;
6. difficulty (days), the main risk, and what is genuinely new;
7. what it buys compared with a purely empirical run condition.

End with a 10-line summary.
