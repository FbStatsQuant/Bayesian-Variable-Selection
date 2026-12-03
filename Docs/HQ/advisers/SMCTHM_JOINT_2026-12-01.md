# What the sampler guarantees: joint memo (HQ Fable and HQ Astra advisers, 2026-12-01)

Drafted by Fable from the two independent reports (`SMCTHM_REVIEW_FABLE_2026-12-01.md`, `SMCTHM_REVIEW_ASTRA_2026-12-01.md`, same folder; references with file and line are there). Read-only, at `origin/dept/theory` 9744e97b. **UNVERIFIED** marks anything not checked against reviewed proof text, the code or the literature.

Symbols. $N$: particles per island. $R$: islands. $T$: steps of the frozen temperature grid. $\pi_0$: the block start law. $\Pi(\cdot\mid D_n)$: the exact posterior. $S_0$: the true model. $\hat Z_r$, $\hat Z$: an island's and the pooled evidence estimate. $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$: the reported inclusion estimates and median model. One new quantity, the largest factor by which the start law under-weights any model:
$$M_n:=\max_S\frac{\Pi(S\mid D_n)}{\pi_0(S)}\ \ge1 .$$

## Plain verdict

1. **Two sampler theorems can be had in about two weeks, at low risk.** One bounds the Monte Carlo error for any data set. The other says when Theorem 2(b) carries over to what the algorithm reports.
2. **Part of each is already proved** (rows A1 and B1 below): unbiased evidence for any $N$, and consistency of the reported quantities for any $N$ when the start law concentrates on the true model.
3. **The new part is short.** For fixed data and a frozen grid the algorithm is a standard particle system on a finite space. Astra derived two explicit bounds by martingale arguments; Fable checked both by hand and sharpened a constant to $M_n$ (row A2). Neither needs an assumption on how well the moves mix. Both are **UNVERIFIED** until a third party line-checks them.
4. **The adaptive schedule is not an obstacle.** The grid and the block map are fixed before the final run draws its random numbers, so no adaptive-SMC theory is needed, in production or in the 1M variant.
5. **The inheritance theorem needs a condition on the start law, and Theorem 2's assumptions do not supply it.** Either the start law concentrates on the true model, or $M_nT$ is small next to $N$. Example (Astra's; our calculation, **UNVERIFIED**): $p=n$ equally correlated Gaussian predictors and one true predictor. Every assumption of Theorem 2(b) holds. A block has at most 16 members, so some predictor correlated with the response lies outside the true predictor's block, and its own block scores it as a strong signal. Then $\pi_0(S_0)\le(p-1)e^{-cn}$ with probability tending to one, and $M_n$ grows exponentially. So these two bounds do not establish performance there at any polynomial $N$. That does not show that the sampler fails there. A theorem for such designs (row G) is a research project.
6. **The bounds are worst-case rates, not error bars.** $M_n$ cannot be computed from a run. At $N=2{,}500$, $R=16$, $T=60$, $p=10^6$ and 95% confidence, the variance bound is $0.024\,M_n$, and the simultaneous bound on the inclusion estimates is about one even when $M_n=1$: it cannot certify a selection. Plain importance sampling from the start law has a comparable worst-case guarantee. The spread of the island estimates is a diagnostic of Monte Carlo noise, not a guaranteed error bar: it cannot see an error common to all islands.
7. **Theorem 1 (density) has no sampler counterpart.** The algorithm reports no density.

## Candidate theorems

All statements are for the run that is not interrupted, with exact arithmetic and ideal random numbers, given the frozen calibration. For the actual run the form that transfers is "the run completes and is wrong, with probability at most …". $o_1$: the posterior odds against $S_0$; under Theorem 2(b), $o_1=O_P(\sqrt{\log n/n})$.

| # | Statement | Assumptions | Uniform in $p$? | Cost (person-days) | Risk |
|---|---|---|---|---|---|
| A1 | $E\hat Z_r=Z$; $E[\hat Z_r\widehat{\mathrm{PIP}}_{r,j}]=Z\,\mathrm{PIP}_j$; $P(Z\ge\hat Z/20)\ge0.95$; any $N\ge1$ | none on the data | yes (exact) | 1–2, restatement. **Proved** | low |
| A2 | (a) $\operatorname{Var}(\hat Z_r/Z)\le M_n(T+1)/N$. (b) With probability $\ge1-\alpha$: $\lvert\hat Z/Z-1\rvert\le M_n\varepsilon$ and $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathrm{PIP}_j\rvert\le M_n\varepsilon/(1-M_n\varepsilon)$ (if $M_n\varepsilon<1$), $\varepsilon=\sqrt{(T+1)\log\{2R(p+1)/\alpha\}/(2N)}$. (c) The exact best model is among the models scored, except with probability at most $\exp\{-RN(T+L+5)\,\Pi(\mathrm{HPM}\mid D_n)/M_n\}$ ($L$: burn-in rounds) | none on the data; no mixing condition; independent islands | over data sets with given $M_n$, $T$ | 3–5. **New, UNVERIFIED** | low |
| A3 | As $N\to\infty$, data and grid fixed: $\widehat{\mathrm{PIP}}_j\to\mathrm{PIP}_j$, $\hat Z\to Z$; $\sqrt N$ central limit theorem; $\widehat{\mathrm{MPM}}$ is the exact one for large $N$ if no $\mathrm{PIP}_j=1/2$ | none on the data | no (fixed data) | 2–4. Classical (Chopin 2004; Del Moral 2004), to be written out | low |
| B1 | For **any** $N$ and grid, with $a$ the larger of the odds against $S_0$ under $\pi_0$ and under the posterior: the expected largest error $\max_j\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\rvert$ is at most $22a$; $E\lvert\hat Z/Z-1\rvert\le2a$; $P(\widehat{\mathrm{MPM}}\ne S_0)\le44a$. Hence all three vanish, and the best model scored is $S_0$ with probability tending to one | Theorem 2(b)'s, plus $\pi_0(S_0)\to1$ in probability | yes | 3–6, reader version and re-check. **Proved** (W3-SAMP Theorem C) | low–medium |
| B2 | Same limits when $M_n(T_n+1)=o_P(N_n)$. Finite form: $E\max_j\lvert\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in S_0\}\rvert\le21\,o_1+\tfrac12\sqrt{M_n(T+1)/N}$. Under Theorem 2(a) alone: every strong true predictor keeps its estimate near one | Theorem 2(b)'s (or 2(a)'s), plus the displayed rate | yes, through $M_n$ | 1–3 after A2. **New, UNVERIFIED**; uses A2(a) and a proved transfer lemma (W3-SAMP LT♯) | low |
| B3 | Under Theorem 3 the production run enumerates all models for all large $n$ (since $N\ge n$). A completed run then reports the exact inclusion probabilities, median model and evidence, so Theorem 3's inclusion and selection conclusions hold for the output. Its density conclusion has no output counterpart | Theorem 3's | — | under 1 | low |
| G | Theorem 2(b)'s conclusions for the output under Theorem 2(b)'s assumptions alone, $N$ polynomial | would need control of the moves along the path | — | 15–60. Open | high |

Notes. In A2(b), $M_n$ may be replaced by $e^{D}$, $D$ the range over models of the log ratio of posterior score to start score; the inclusion bound is then $e^{D}\varepsilon$ with no side condition. $M_n\le e^{D}$ always. A2(b) is the form for a posterior spread over many models; B1 and B2 need it concentrated, and B1 cannot be used under Theorem 2(a) alone. B1 and B2 are bounds in expectation or probability, not guarantees for every run.

Not recommended as headlines: the "no evidence collapse" transfer on its own (it assumes something about the algorithm, not the data); the terminal-repair bound (needs $M_n=o(\log n)$); a sufficient $N$ in terms of $n$ and $p$ only (it exists but is astronomically large).

## Coverage

- **Production engine v3.1.1.** All rows apply. Astra compared the audited core with the v3.1.1 tag: the island code is identical; only list fields were added. Astra also confirmed the enumeration rule behind B3 in the code.
- **1M variant** (16 islands of 2,500; 512-particle pilot; grid from the pilot alone; block map from the larger correlations; no restart on warnings). The mathematics of A1–A3, B1 and B2 covers it: nothing depends on $N$, on the number of islands, or on how the blocks and the grid were chosen, as long as they are fixed before the final run. "No restart" helps: nothing is selected on a diagnostic. Three caveats. (i) No source-level check ties this engine to the proofs; its specification says no theorem covers it. Cost: 3–5 person-days. (ii) It records each Gibbs probability rounded down to a multiple of $2^{-63}$ (Astra, read at the frozen tag). From this step alone the evidence-weighted inclusion identity holds up to $2^{-63}$; the evidence identity is unaffected. Other floating-point error is not covered. (iii) With $N$ fixed, B2 is a finite bound, not a limit statement, and B3 does not apply: this engine has no enumeration branch (Astra, same tag). B1 is the result that speaks to this variant.

## Recommendation

1. **Theorem 4 (Monte Carlo guarantee, any data set):** A1 + A2; A3 as a remark, proved in the appendix.
2. **Theorem 5 (the output inherits Theorem 2(b)):** B1 and B2 as two cases of one statement, with the start-law condition in its first sentence; B3 as a remark; one plain sentence on what is not covered (verdict item 5).
3. Do not open G now. Do not change the method or the prior: nothing here calls for it.
4. **What the paper can claim today, from existing proofs alone:** exact start sampler and invariant moves; A1; the meaning of "certified"; the exact probability that a given model is never drawn; and B1 with its explicit extra assumption.

## Points on which we differ

None remains. Settled in the exchange: the constant in A2(b) is $M_n$, with $e^{D}$ as a note (Fable); the rate in B2 is $M_nT$, not $M_n^2T\log p$ (Astra); the island spread is a diagnostic, not an error bar (Astra); a fixed-$N$ enumeration rule for the 1M variant was dropped, since that engine has no enumeration branch (Astra).

## Signatures

- Fable: AGREE.
- Astra: AGREE, 1 December 2026. I read the final text. The 1M rounding tolerance is in PIP units, after dividing the evidence-weighted identity by $Z$. Rows A2 and B2 await independent proof review, and row G remains open for both engines.

## Theorem 5 follow-up (owner's questions, 2026-12-01)

Each of us answered alone first (sections "Theorem 5 follow-up" of the two reports). "(i)": $\pi_0(S_0)\to1$ in probability. "(ii)": $M_n(T_n+1)=o_P(N_n)$.

**1. Is (i) the right extra assumption? Yes; both of us recommend (i) alone.**
- **Readable and strong enough:** one line, no new symbol. Neither (i) nor (ii) implies the other, but only (i) is proved, works for any $N$ (so also for the 1M variant) and covers the evidence estimate. (ii) goes in a remark, once reviewed.
- **Can a user judge it?** In part. $\pi_0(S)$ is exactly computable for any model. With known truth, evaluate $\log\pi_0(S_0)$. With real data, the mass of the start mode is an upper bound for $\pi_0(S_0)$: a small value speaks against (i) on that data set; a large one proves nothing, since the start can favour a wrong model.
- **Referee:** will read it as "the start law already finds the model". The paper should say so itself: the run preserves a correct start, evidence included; the theorem does not explain how tempering repairs a poor one.
- **Alternatives:** one condition covering both (i) and (ii) is that each island's evidence estimate is accurate in mean; this already asks for accuracy of an output, so we do not recommend it. A proved, readable design that gives (i) is independent Gaussian predictors with effects bounded away from zero.

**2. The weak point.**
- **The example stands.** Each of us re-derived it from the score formula: with equally correlated predictors and one true predictor, $\pi_0(S_0)\le(p-1)e^{-cn}$ with probability tending to one. It bounds the start mass only; it does not show that the sampler fails. Fable's numerical check agrees ($\log\pi_0(S_0)$ about $-54$ at $n=100$, $-850$ at $n=800$). A formal line check is still due.
- **How to handle it:** option (b), with one positive example. A remark after the theorem gives the independent-predictor case, where (i) is proved, and the equicorrelated case, where it fails. No new proposition for S1 or S2.
- **S1 and S2.** In a few S1- and S2-like data sets that Fable simulated and scored with its own re-implementation of the start law (**UNVERIFIED** against the engine), $\log\pi_0(S_0)$ was between $-7$ and $-50$ when the true predictors lay in several blocks. A finite sample cannot refute a limit statement, but the paper should not suggest that its simulations rely on (i). Proposal, not started: Engineering evaluates $\log\pi_0(S_0)$ with the real engine on a few stored data sets (about one person-day) before the remark is worded.
- **The 1M fits** are consistent with (i) failing while the sampler works: the moves could have repaired a poor start, though the true model can also enter through start draws, rejected proposals, the block tables or the local search. This points to an assumption about the moves at the last temperatures, not about the start law. Such a theorem might explain the selection but would give no assurance for the evidence estimate. It is row G: unproved, 15–30 person-days, high risk. Heuristic, **UNVERIFIED**.

**3. Recommended Theorem 5.**
- **Statement.** Assume the hypotheses of Theorem 2(b), and that the block start law concentrates on the true model, $\pi_0(S_0)\to1$ in probability. Then, for any number of islands, any number $N\ge1$ of particles per island and any frozen temperature grid, the run that is not interrupted satisfies
$$\max_j\big\lvert\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big\rvert\to0\ \text{ and }\ \hat Z/Z\to1\ \text{ in probability},\qquad P\big(\widehat{\mathrm{MPM}}=S_0\text{ and the best model found is }S_0\big)\to1 .$$
  For the actual run: for every $\epsilon>0$, the probability that it completes and violates one of these at tolerance $\epsilon$ tends to zero.
- **Plain English.** If the start law already concentrates on the true model, the inclusion probabilities, the selected model and the evidence that the sampler reports are consistent, whatever the number of particles and the temperature grid.
- **Extra assumptions beyond Theorem 2(b):** one.
- **Proved or new.** The statement is proved (W3-SAMP Theorem C with the HQ erratum, and Theorem 2(b)). New: the reader version, any number of islands (by averaging), and the remark.
- **Cost and risk.** 3–6 person-days in all, plus 1–2 if the example becomes a proposition. Mathematical risk low; the risk is reception, which the remark addresses.

**Signatures (follow-up).**
- Fable: AGREE.
- Astra: AGREE, 1 December 2026. I independently re-derived the counterexample and re-read the final section. Theorem 5 uses form (i) as its sole additional statistical assumption, with the ideal-arithmetic and run-completion scope stated above.
