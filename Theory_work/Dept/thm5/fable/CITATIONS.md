# THM5 F3 — Citations for the independent checker (THM5-Fable, 2026-12-01)

Scope: every external source that a file of the THM5 package names, from Fable, Astra or the Lead, as of
`origin/dept/theory-thm5` @ 5b226990, `origin/dept/theory-thm5-astra` @ 40aadd47 and this branch. Internal locked
results that the package cites by path and line are in §3.

Updated 2026-12-01 after the Lead's answers (sources as of `origin/dept/theory-thm5` @ 2b888424 and
`origin/dept/theory-thm5-astra` @ 719f5150): C5 removed; the Hoeffding equation-number discrepancy recorded for the
independent checker (C4); two internal references of HIGHDIM.md added to §3; PROOF_PLAN.md adds no external source.

Updated again 2026-12-01 for PROOF_PLAN.md (sources as of `origin/dept/theory-thm5` @ a4ada720 and
`origin/dept/theory-thm5-astra` @ c7e9fa4c): C10 added (the one external source of Astra's FIXEDQ.md); internal
references of FIXEDQ.md and LOCAL.md added to §3.

**Checker results, 2026-12-01** (`Theory_work/Dept/thm5/citecheck/RESULTS.md` on `origin/dept/theory-thm5` @ f5d854a4;
independent checkers, one per source). They settle the open points of this file:
- C4 Hoeffding: **CONFIRMED.** Theorem 2 is inequality **(2.6), p. 16**. "(2.10)" is the two-point law of Theorem 3;
  cite "Theorem 2, (2.6), p. 16". The two-sided form is by applying the theorem to both signs.
- C10 Boucheron–Lugosi–Massart: **CONFIRMED-WITH-CORRECTION** in the 2012 pre-publication copy (Theorem 5.6, p. 123;
  Euclidean norm from Theorem 5.5; lower tail by applying it to −f, as in Example 5.7). The numbering and page of
  the printed 2013 edition are unchecked; an owner fetch is requested. DOI 10.1093/acprof:oso/9780199535255.001.0001.
- C6, C7, C8: **CONFIRMED** (C6 and C8 with corrections that do not touch our use: C6 is a comparison only; C8 is
  the S2 design, whose grid is not factorial).
- C1, C2, C3, C5, C9: **retired from the THM5 package** (not used; the theorem idealises the uniforms).

The statement (`STATEMENT.tex` @ f5d854a4) uses one external result, C4, in part (b). Parts (a) and (c) use none.
C10 is used in supplement proposition O1 only. Sources as of `origin/dept/theory-thm5-astra` @ 816ecec1; internal
references of SHELL.md and OBSTRUCTIONS.md are added to §3.

How each entry was checked. I downloaded the open text on 2026-12-01 and read the cited passage. "VERIFIED" means I
read the passage in the version named. "NOT VERIFIED" means I did not read it; the item must not be used until someone
does. DOIs were checked by resolving them at doi.org on 2026-12-01 (the returned reference matched). Formulas are
linearised from the typeset PDF. Page numbers are those of the version read.

## 0. Summary

| key | source | who cites it, where | role in THM5 | status | open access |
|---|---|---|---|---|---|
| C1 | Chatterjee and Diaconis (2018) | COMMON.md (hygiene note) | none so far | carried over; confirmed for its earlier use | yes (arXiv) |
| C2 | Marion, Mathews and Schmidler (2023) | COMMON.md (hygiene note) | none so far | carried over; confirmed for its earlier use | yes (arXiv) |
| C3 | Chopin (2004) | COMMON.md; ENGINE_MAP §3.3 (named as not used) | none | carried over; confirmed for its earlier use | yes (arXiv) |
| C4 | Hoeffding (1963) | Astra, HARD_STEPS H2; used in ROUTE and DERIVATION D1 | **used**: the concentration radius 2p·exp(−2Mt²) | VERIFIED by Fable; **CONFIRMED by the checker: Theorem 2, (2.6), p. 16** (Astra's "(2.10)" is wrong) | journal no; scan read |
| C5 | (retired) | — | removed 2026-12-01 on the Lead's instruction: unbiasedness is Thm 4's business and THM5 does not use it | — | — |
| C6 | Yang, Wainwright and Jordan (2016) | Lead, briefs/ASTRA.md line 27 ("compare") | comparison only; no result is imported | VERIFIED (arXiv v1) | yes (arXiv) |
| C7 | Griffin, Łatuszyński and Steel (2021) | Fable, EVIDENCE §1 | data design S1, 1M, R1 | VERIFIED (arXiv v3) | yes (arXiv) |
| C8 | Hastie, Tibshirani and Tibshirani (2020) | Fable, EVIDENCE §1 | data design S2 | VERIFIED (arXiv v2) | yes (arXiv) |
| C9 | Salmon, Moraes, Dror and Shaw (2011) | Fable, ENGINE_MAP §7.2 (generator name) | none: the theorem idealises the generator | NOT VERIFIED (not read; no claim taken from it) | not checked |
| C10 | Boucheron, Lugosi and Massart (2013) | Astra, FIXEDQ.md (step 1 of the barrier) | **used only in supplement proposition O1** (PROOF_PLAN §7), for f and −f: Gaussian concentration for Lipschitz functions. Not used in any step of Theorem 5 | statement VERIFIED by Fable and CONFIRMED-WITH-CORRECTION by the checker, both in the 2012 draft copy; printed 2013 edition unchecked (owner fetch requested) | not checked (book; the copy read is a third-party upload) |

Only C4 carries mathematical weight in the proof of Theorem 5. C10 carries weight in obstruction O1 only. Astra's files state that no other external result is
used (HARD_STEPS H2: "The only external concentration result used is Hoeffding (1963)").

## 1. New for THM5

### C4. Hoeffding (1963)

W. Hoeffding, "Probability inequalities for sums of bounded random variables", *Journal of the American Statistical
Association* 58(301), 13–30, 1963. DOI: 10.1080/01621459.1963.10500830.

**Open access.** The journal version is behind the publisher's paywall. I read a scan of the journal pages 13–30
(a course copy: https://www.csee.umbc.edu/~lomonaco/f08/643/hwk643/Hoeffding.pdf; not an official location). Astra links
an NC State repository file (https://repository.lib.ncsu.edu/bitstreams/d0e6ed15-3e1c-432f-8419-e55ffb6f3171/download).
I could not open it (the site returned a bot check), so I do not know which version it is. NOT VERIFIED for that file.

**Location.** Theorem 2 and inequality (2.6), p. 16. Notation (1.1)–(1.4), p. 13. Theorem 1 and (2.1)–(2.3), p. 15.

**Exact text.** p. 13: "Let X₁, X₂, …, Xₙ be independent random variables with finite first and second moments,
S = X₁ + ⋯ + Xₙ, X̄ = S/n, (1.1) μ = EX̄ = ES/n, σ² = n var(X̄) = (var S)/n. (1.2)" and
"Pr{|X̄ − μ| ≥ t} = Pr{X̄ − μ ≥ t} + Pr{−X̄ + μ ≥ t}. (1.4)"

p. 16: "Theorem 2. If X₁, X₂, …, Xₙ are independent and aᵢ ≤ Xᵢ ≤ bᵢ (i = 1, 2, …, n), then for t > 0
Pr{X̄ − μ ≥ t} ≤ e^{−2n²t²/Σᵢ₌₁ⁿ(bᵢ−aᵢ)²}. (2.6)"

p. 15: "Theorem 1. If X₁, X₂, …, Xₙ are independent and 0 ≤ Xᵢ ≤ 1 for i = 1, …, n, then for 0 < t < 1 − μ
Pr{X̄ − μ ≥ t} ≤ … ≤ e^{−2nt²}. (2.3)"

**Hypotheses used.** Independence of X₁, …, Xₙ. Deterministic bounds aᵢ ≤ Xᵢ ≤ bᵢ. t > 0. The variables need not be
identically distributed. No other condition.

**Our sentence** (Astra, HARD_STEPS H2; ROUTE; DERIVATION D1). With M path averages Y_ij ∈ [0, 1], independent over i
given the bridge endpoints: Pr(max_{j≤p} |M⁻¹Σᵢ(Y_ij − EY_ij)| ≥ t) ≤ 2p·exp(−2Mt²); one tail: p·exp(−2Mt²).

**How it maps (our own steps, not in the paper).**
1. n = M, aᵢ = 0, bᵢ = 1 in (2.6) gives exp(−2Mt²) for one coordinate and one tail.
2. The other tail: apply (2.6) to −Xᵢ, as the paper notes at (1.4). This gives the factor 2.
3. The factor p is a union bound over coordinates. It is ours.
4. **The independence of the M paths given the endpoints is ours** (HARD_STEPS H2, product law). The paper does not
   give it. It must be proved from the engine's random-number layout (ENGINE_MAP §7).
5. The probability is conditional on the endpoints. Integrating it over the bridge law is ours.

**Recorded discrepancy, for the independent checker to settle (Lead, 2026-12-01).**
- Fable's reading: in the journal version (JASA 58(301), scan read on 2026-12-01 from the UMBC course copy named
  above), Theorem 2 is inequality **(2.6)**, p. 16. Equation (2.10) in that version is a two-point distribution in
  the discussion of Theorem 3.
- Astra's text: HARD_STEPS H2 cites "Theorem 2, equation **(2.10)**", with a link to an NCSU repository copy. I could
  not open that link (it returned a bot-check page), so I did not see the numbering of that copy. NOT VERIFIED.
- Possible explanations: the NCSU copy is the 1962 technical-report version with different equation numbers, or the
  number is a slip. I do not know which.
- What does not depend on the number: the statement used (Theorem 2: independent Xᵢ with aᵢ ≤ Xᵢ ≤ bᵢ, every t > 0,
  bound exp(−2n²t²/Σ(bᵢ−aᵢ)²)) is the one quoted above. PROOF_PLAN.md cites it as "Hoeffding (1963), Theorem 2,
  inequality (2.6), p. 16", as the checker confirmed.

**We do not claim** that the paper covers dependent variables in the form we need. Its Sections 5 and 6 treat some
dependent sums (U-statistics, sampling without replacement). We do not use them. Theorem 1 alone would not be enough
as stated: it has the restriction 0 < t < 1 − μ. Theorem 2 holds for every t > 0.

### C5. (retired)

This entry was "Unbiasedness of the unnormalised particle estimate" (Del Moral 2004, Theorem 7.4.2, NOT VERIFIED;
Naesseth, Lindsten and Schön 2019, Proposition 4.1.1, read). The Lead removed unbiasedness from the THM5 package on
2026-12-01: it belongs to Thm 4 and no step of THM5 uses it. No THM5 file cites these sources any more (ENGINE_MAP
§3.3 was edited). The key C5 is not reused. The earlier text is in this file's history at commit 0dddd675.

### C6. Yang, Wainwright and Jordan (2016)

Y. Yang, M. J. Wainwright and M. I. Jordan, "On the computational complexity of high-dimensional Bayesian variable
selection", *The Annals of Statistics* 44(6), 2497–2532, 2016. DOI: 10.1214/15-AOS1417. Open full text:
arXiv:1505.07925, https://arxiv.org/abs/1505.07925. Read: v1 (29 May 2015), the only arXiv version. The numbering of
the journal version was not compared.

**Location.** Chain (3), p. 5. Model (5a)–(5d), p. 6. Assumptions A–D, pp. 7–8. Theorem 1, p. 9. Theorem 2 and
Corollary 2, p. 10. Appendix A.2, p. 30.

**Exact text.**
- p. 5: "Single flip update: Choose an index j ∈ [p] uniformly at random, and form the new state γ′ by setting
  γ′ⱼ = 1 − γⱼ. Double flip update: … Choose an index pair (k, ℓ) ∈ S(γ) × Sᶜ(γ) uniformly at random, and form the new
  state γ′ by flipping γₖ from 1 to 0 and γ_ℓ from 0 to 1." Each scheme is chosen "with probability 0.5".
- p. 6: "Regression prior (β_γ | γ) ∼ N(0, g φ⁻¹(X_γᵀX_γ)⁻¹) (5c). Sparsity prior π(γ) ∝ (1/p)^{κ|γ|} I[|γ| ≤ s₀]. (5d)"
- p. 8: "Assumption B (Conditions on the design matrix): The design matrix has been normalized so that ‖Xⱼ‖₂² = n for
  all j = 1, …, p; moreover, letting Z ∼ N(0, Iₙ), there exist constants ν > 0 and L < ∞ such that
  Lower restricted eigenvalue (RE(s)): min_{|γ|≤s} λ_min((1/n)X_γᵀX_γ) ≥ ν, and Sparse projection condition (SI(s)):
  E_Z[max_{|γ|≤s} max_{k∈[p]∖γ} (1/√n)|⟨(I − Φ_γ)Xₖ, Z⟩|] ≤ (1/2)√(Lν log p). (7b)"
- p. 8: "Assumption C …: g ≍ p^{2α} for some α > 0, and κ + α ≥ C₁(L + L̃) + 2 for some universal constant C₁ > 0. (7c)"
- p. 8: "Assumption D (Sparsity control): For a constant C₀ > 4, one of the two following conditions holds: …
  Version D(s₀): The sparsity parameter s₀ in the prior (5d) satisfies the sandwich relation
  (2ν⁻²ω(X) + 1)s* ≤ s₀ ≤ (1/(8C₀K)){n/log p − 16L̃σ₀²}, (7d)" with "some constant K ≥ 4 + α + cL̃" (their K is a
  constant, not our cap).
- p. 9: "High SNR: S = {j ∈ [p] | β*ⱼ ≠ 0} and min_{j∈S}|β*ⱼ|² ≥ c₀(α + κ + L)σ₀² (log p)/n. (9a)"
- p. 10: "Theorem 2 (Rapid mixing guarantee). Suppose that Assumption A, Assumption B with s = s₀, Assumption C, and
  Assumption D(s₀) all hold. Then under either the high SNR condition (9a) or the low SNR condition (9b), there are
  universal constants c₁, c₂ such that, for any ε ∈ (0, 1), the ε-mixing time of the Metropolis-Hastings chain (3) is
  upper bounded as τ_ε ≤ c₁ p s₀² (c₂ α (n + s₀) log p + log(1/ε) + 2) (11) with probability at least 1 − 4p^{−c₁}."
- p. 10: "Theorem 2 characterizes the worst case mixing time, meaning the number of iterations when starting from the
  worst possible initialization."
- p. 30, A.2: "Suppose p = n and g = p^{2α} with α > 1. Let Y = w ∼ N(0, Iₙ). We claim that if we use the untruncated
  distribution πₙ(γ) = Cp^{−κ|γ|} as the prior for the variable-selection indicator vector over the entire space
  {0, 1}ᵖ, then the mixing time of the Markov chain with transition probability specified by formula (3) grows
  exponentially in n with probability at least 1/2 with respect to the randomness of w."

**Our sentence** (Lead, briefs/ASTRA.md lines 26–28). A floor on windows up to the cap with a beta-min "may imply"
a no-trap condition; "compare Yang, Wainwright & Jordan 2016, Ann. Statist., which use such conditions for
single-flip MH".

**What the comparison supports.** The paper does use a restricted-eigenvalue floor over all models up to the size
limit (RE(s₀)), a beta-min condition (9a), and proves rapid mixing of a flip-and-swap chain. So the Lead's sentence is
accurate as a comparison. The chain has single flips **and** swaps ("double flip"), not single flips only.

**Why no result can be imported (CHECKED against the text; items 3 and 4 are my arithmetic).**
1. Different prior on coefficients: a g-prior with g ≍ p^{2α}. Ours is the locked score with H_S = (n+1)G_S + I
   (L-SCORE.md lines 15–17).
2. Different prior on models: p^{−κ|γ|} truncated at s₀. Ours is the capped beta-binomial with K = min(p, ⌊n/2⌋).
3. The size limit: (7d) with C₀ > 4 and K ≥ 4 forces s₀ < n/(128 log p). For n = 500 and p = 10⁶ this is s₀ < 0.29.
   Our cap is 250. The floor RE(s₀) is asked only for sizes of order n/log p, never for sizes of order n.
4. The time scale: (11) is of order p·s₀²·n·log p single proposals from the worst start, that is of order s₀²·n·log p
   sweeps of p proposals. Our terminal phase has L = 9 burn-in rounds. A worst-start mixing bound of this type
   cannot cover L = 9, even if its hypotheses held.
5. A.2 shows that posterior consistency does not give fast mixing without a tight size limit.

Items 3–5 agree with EVIDENCE §8.2 item 10 and with Astra's choice to avoid a mixing statement (HARD_STEPS H3:
no mixing after a hit).

**We do not claim** that the paper's Theorem 1 or Theorem 2 applies to our posterior or to our kernel, nor that its
constants are sharp.

### C7. Griffin, Łatuszyński and Steel (2021)

J. E. Griffin, K. G. Łatuszyński and M. F. J. Steel, "In search of lost mixing time: adaptive Markov chain Monte
Carlo schemes for Bayesian variable selection with very large p", *Biometrika* 108(1), 53–69, 2021 (online 2020).
DOI: 10.1093/biomet/asaa055. Open full text: arXiv:1708.05678, https://arxiv.org/abs/1708.05678. Read: v3 (7 May 2019).

**Location.** Section 4.1, p. 13.

**Exact text.** "We consider the simulated data example of Yang et al. (2016). They assume that there are n
observations and p regressors and the data is generated from the model Y = Xβ* + e where e ∼ N(0, σ²I) for σ² = 1. The
first 10 regression coefficients are non-zero and we use β* = SNR √(σ² log p / n) (2, −3, 2, 2, −3, 3, −2, 3, −2, 3, 0, …,
0)ᵀ ∈ ℝᵖ. The i-th vector of regressors is generated as xᵢ ∼ N(0, Σ) where Σ_jk = ρ^|j−k|. In our examples, we use the
value ρ = 0.6 which represents a relative large correlation between the regressors."

**Our sentence** (EVIDENCE §1). The S1, 1M and R1 data follow this design, with n = 500 and p from 500 to 10⁶.

**Our own steps.** p = 10⁵ and 10⁶, SNR 1.5, and the column shuffle are ours; the paper has p ≤ 5000 and
SNR ∈ {0.5, 1, 2, 3}. The generator and its identity checks are Engineering's (harness `generate.R`, SPEC.md §1).

**We do not claim** any result of the paper. It is a design reference only.

### C8. Hastie, Tibshirani and Tibshirani (2020)

T. Hastie, R. Tibshirani and R. Tibshirani, "Best subset, forward stepwise or lasso? Analysis and recommendations
based on extensive comparisons", *Statistical Science* 35(4), 579–592, 2020. DOI: 10.1214/19-STS733. Open full text:
arXiv:1707.08692, https://arxiv.org/abs/1707.08692. Read: v2 (29 Jul 2017), whose title is "Extended comparisons of
best subset selection, forward stepwise selection, and the lasso". The journal version was not compared.

**Location.** Section 3.1 "Setup", pp. 8–9.

**Exact text.** "iii. we draw the response vector Y ∈ ℝⁿ from Nₙ(Xβ₀, σ²I), with σ² defined to meet the desired SNR
level, i.e., σ² = β₀ᵀΣβ₀/ν". "beta-type 1: β₀ has s components equal to 1, occurring at (roughly) equally-spaced indices
between 1 and p, and the rest equal to 0; beta-type 2: β₀ has its first s components equal to 1, and the rest equal
to 0". Step ii (rows of X i.i.d. N_p(0, Σ) with Σ_ij = ρ^|i−j|) is quoted in the harness SPEC.md §1; I checked steps iii
and the beta-types in the text.

**Our sentence** (EVIDENCE §1). The S2 data follow this design (n = 50 or 100, p = 1000, s = 5 or 10).

**We do not claim** any result of the paper. It is a design reference only.

### C9. Salmon, Moraes, Dror and Shaw (2011)

J. K. Salmon, M. A. Moraes, R. O. Dror and D. E. Shaw, "Parallel random numbers: as easy as 1, 2, 3", *Proceedings of
the 2011 International Conference for High Performance Computing, Networking, Storage and Analysis (SC '11)*, 1–12.
DOI: 10.1145/2063384.2063405. **NOT VERIFIED: not read.** Open access not checked.

**Use.** ENGINE_MAP §7.2 names the v4 generator (Philox4x32-10). No property of the generator is taken from the
paper. Any theorem treats the uniforms as ideal independent U(0, 1) variables; that is a modelling assumption, to be
stated as such in F4.

### C10. Boucheron, Lugosi and Massart (2013)

S. Boucheron, G. Lugosi and P. Massart, *Concentration Inequalities: A Nonasymptotic Theory of Independence*,
Oxford University Press, 2013. ISBN and DOI: not checked.

**Copy read.** The PDF that FIXEDQ.md links (a file hosted at hse.ru; 483 pages; title page "Clarendon Press, Oxford,
2012"; sha256 starts 7337ca41f193d7c8). It looks like a pre-publication draft. I read PDF pages 131–132 (printed
pages 122–123). **The theorem number and the page of the published 2013 edition are NOT VERIFIED.** The checker should
use the published book.

**Statement as read (Theorem 5.6, "Gaussian concentration inequality", printed p. 123 of that copy; Section 5.4,
"Gaussian concentration: the Tsirelson–Ibragimov–Sudakov inequality").** Let X = (X₁, …, Xₙ) be a vector of n
independent standard normal random variables. Let f: ℝⁿ → ℝ be an L-Lipschitz function. Then for all t > 0,

    P{ f(X) − E f(X) ≥ t } ≤ exp(−t²/(2L²)).

"L-Lipschitz" is defined in Theorem 5.5 just before it: |f(x) − f(y)| ≤ L‖x − y‖ for all x, y (Euclidean norm).
The book notes that the right-hand side does not depend on n.

**Hypotheses.** Independent standard normal coordinates; a finite dimension n; f Lipschitz for the Euclidean norm.
The lower tail follows by applying the theorem to −f.

**Use in the package.** FIXEDQ.md, step "1. An auxiliary distribution and transfer back to the data law" (line 40): "for a Euclidean Lipschitz function of finitely many
independent standard normals, applied to both signs". That matches the statement. I did **not** check that the
function to which FIXEDQ applies it is Lipschitz with the constant FIXEDQ uses; that belongs to the review of
obstruction O1 (`astra/OBSTRUCTIONS.md`, pending).

**Not used** in the proof of Theorem 5 (PROOF_PLAN §4–§6). Used in supplement proposition O1 (PROOF_PLAN §7).

## 2. Carried over from SMC-THM (C1–C3)

The full entries (reference, location, exact text, hypotheses) are in
`origin/dept/theory-smcthm:Theory_work/Dept/smcthm/CITATIONS.md`. COMMON.md records that C2 and C3 "were confirmed for
their prior uses" and that C1 "needs its concentration condition". I did not re-read them for this file.

- **C1.** S. Chatterjee and P. Diaconis, "The sample size required in importance sampling", *Ann. Appl. Probab.*
  28(2), 1099–1135, 2018. DOI 10.1214/17-AAP1326. arXiv:1511.01437 (v3). Theorem 1.1, p. 3. Hypothesis that matters:
  both bounds contain a tail probability of log ρ(Y); "about e^L draws are needed" follows only if log ρ(Y)
  concentrates around L. **THM5 use: none so far.** It concerns importance sampling from π₀; the THM5 route drops π₀(S₀).
- **C2.** J. Marion, J. Mathews and S. C. Schmidler, "Finite-sample complexity of sequential Monte Carlo
  estimators", *Ann. Statist.* 51(3), 1357–1375, 2023. DOI 10.1214/23-AOS2295. arXiv:1803.09365 (v3). AS1–AS2 and
  Theorem 1, pp. 5–6: N ≥ (1/2)log(128S)·max{9W²Z², 1/ε²} and t ≥ max_s τ_s(1/(8NS), 2) kernel steps per stage.
  **THM5 use: none so far.** If F4 mentions it, the same caution as C6 item 4 applies: it needs mixing times.
- **C3.** N. Chopin, "Central limit theorem for sequential Monte Carlo methods and its application to Bayesian
  inference", *Ann. Statist.* 32(6), 2385–2411, 2004. DOI 10.1214/009053604000000698. arXiv:math/0508594 (v1).
  Theorem 1, pp. 7–8: multinomial resampling, unit function in the class Φ_t^(1) (true for bounded weights), limit as
  the number of particles H → ∞ for a fixed sequence of targets. **THM5 use: none.** ENGINE_MAP §3.3 names it only to
  say that consistency as N → ∞ is not used. The mapping to our terminal rounds ("one last mutation on path space")
  was never written out.

## 3. Internal sources cited by path and line (line references checked)

Checked on `origin/dept/theory-thm5` @ 5b226990 on 2026-12-01. The blob ids fix the file versions.

| cited by | file | lines | content found there | blob |
|---|---|---|---|---|
| Astra H9 | `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` | 256–272 | Thm S: heading 256, statement (math) 261–267 with (b) at 265–267; the plain-English paragraph is 269–273, one line past the cited range | 9bd71d40 |
| Astra H9 | `Theory_work/Dept/wave2/S/PROOF.md` | 167–171 | Step 4(b): 1 − Π(S₀\|D_n) = O_P(r_n) | b907afae |
| Astra H9 | same | 172–174 | PIP bound, with the dropped-column convention | b907afae |
| Astra H9 | same | 175–178 | HPM = MPM = S₀ when Π(S₀\|D_n) > 1/2 | b907afae |
| Astra H5 | `Theory_work/Dept/wave2/shared/L-SCORE.md` | 15–25 | notation (starts at line 13; Ω, H_S, D_S, Q_S, ν at 15–17) and Lemma (1)(a)–(e); (a) line 21, (c) line 23, (d) line 24 | 8626f4e2 |
| Astra HIGHDIM | `Theory_work/Dept/wave2/S/PROOF.md` | 167–178; 197–212 | Step 4(b) as above; Step 6 (heading at line 188) proof parts (1)–(3): fixed-design bound, design event, integration | b907afae |
| Astra HIGHDIM | `Theory_work/Wave3/W3-POST2/lemmas/C_expectation.md` | 31–39 | Lemma C2 (expected size tail), statement and proof | e12fd34f |
| Astra FIXEDQ | `Theory_work/Dept/wave2/S/PROOF.md` | 167–178 | Step 4(b), as above | b907afae |
| Astra FIXEDQ | `Theory_work/Dept/wave2/shared/L-SCORE.md` | 13–21; 29–35 | notation 13–17; (1)(a) at line 21; (2) Conditional posterior (a)–(c) at 29–35 | 8626f4e2 |
| Astra LOCAL | `method-v3.1.1-listpip:Scripts/SMC_BVS/core/cpp/v3_blocks.h` | 146–172 | neighbour graph: threshold r_n = √(2 log p / n), at least the largest, at most B, symmetric union (comment 146–148, function 149–173; line 173 is its closing brace, one line past the cited range) | 9667333c |
| Astra LOCAL | `Theory_work/Dept/wave2/shared/L-SCORE.md` | 15–24 | (1)(a) at line 21, inside the range | 8626f4e2 |
| Astra LOCAL | `Theory_work/Dept/wave2/S/PROOF.md` | 167–178 | Step 4(b), as above | b907afae |
| Astra LOCAL | `Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md` | 178–201 | the list (C3)–(C10); the cited (C5), (C8), (C10) are inside the range | 5bfc465f |
| Astra LOCAL | `Theory_work/Wave3/W3-POST2/lemmas/C_expectation.md` | 31–53 | Lemma C2 and "Proof of the statement" (tail expectations) | e12fd34f |
| Lead STATEMENT; Astra OBSTRUCTIONS | `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` | 77–110; 125–133; 256–267 | A1 (77), A2 (84), A3 (89), A4 (94), A5 (102), A6 (110); A7′ with (a) at 126 and (b) at 130; Thm S heading 256, statement 261–267 | 9bd71d40 |
| Astra SHELL, OBSTRUCTIONS | `Theory_work/Dept/wave2/shared/L-SCORE.md` | 13–24; 29–43; 15–25 | notation and (1)(a)–(e); (2) conditional posterior and the start of its proof (37–43) | 8626f4e2 |
| Astra OBSTRUCTIONS | `Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md` | 178–185; 194–201 | (C3)–(C5); (C8)–(C10) | 5bfc465f |
| Astra OBSTRUCTIONS | `method-v3.1.1-listpip:Scripts/SMC_BVS/core/cpp/v3_engine.h` | 111–132; 145–216; 342–365 | Gibbs step (comment 111–112, function from 113); swap and independence steps, order and `one_round`, `population_round` (215–216); burn-in and measured loops, PIP = sum/(N·Hm) at 364 | not recorded |
| Astra OBSTRUCTIONS | `method-v3.1.1-listpip:Scripts/SMC_BVS/core/cpp/v3_ledger.h` | 82–92 | HPM running best `offer_hpm` (82–88) and `offer_stores` (89–92) | not recorded |
| Astra SHELL, OBSTRUCTIONS | `Theory_work/Dept/thm5/astra/HARD_STEPS.md` 5–20; `DERIVATION.md` 7–27 (816ecec1) | as given | H1 (5–9) and H2 (11–20); D1 (7), D2 (14), D3 (21) | — |
| Lead STATEMENT rev 2; PROOF_PLAN §1, §6 | `Theory_work/Wave3/W3-SAMP/STATEMENT.md` | 90; 33–35; 41; 181 | Lemma PC (completed vs potential records), stated for the production core (v3) under EX-A; the two probability levels and "no claim is conditional on completion" (33–35); {completed} ⊆ calibration success (34, 41); "Not claimed" (181) | f3a2ac23 |
| PROOF_PLAN §8.3 (903 check) | `origin/dept/theory-smcthm` @ 159dc36d: `Theory_work/Dept/smcthm/inputs/START_MASS_2026-12-01.md` | 19 | table row for 903: start mode of size 4, misses 6 truths, adds 0 nulls | — |

The rows from "Astra FIXEDQ" down were checked on `origin/dept/theory-thm5` @ a4ada720 or f5d854a4 (same blobs) (and the tag `method-v3.1.1-listpip`) by reading the lines. I checked that the lines hold the content named; I did not check the mathematical use Astra makes of them.

All of the first seven references point at the stated content (the last two were checked on `origin/dept/theory-thm5` @ 2b888424; same blobs for the first five); the two range remarks above are cosmetic. Engine and test line references behind the theorem's implementation clause are in ENGINE_MAP §7.4 and §8.1 (v4 at `e993ece2`; review records on `origin/main`). Engineering reports used by this branch: START_MASS_2026-12-01.md §1
(EVIDENCE, column log π₀(S₀)); the harness `SPEC.md` §1 (design quotations, C7 and C8).

## 4. Open points for the checker and the Lead

1. C4: settled by the checker: Theorem 2, (2.6), p. 16. Astra's `OBSTRUCTIONS.md` line 70 still says "(2.10)" and should be corrected.
2. C4: the conditional independence of the M terminal paths is the real hypothesis. It is ours to prove.
3. C5: closed. Unbiasedness was removed from the THM5 package (Lead, 2026-12-01).
4. C6: keep it as a comparison only. Do not write that its conditions "imply" anything for our sampler.
5. C9 and the ideal-uniforms assumption: state the assumption in F4.
6. C10: check Theorem 5.6 in the published 2013 edition (number, page, wording). It is needed only if obstruction O1
   goes into the supplement.
7. LOCAL.md (obstruction O2) uses Gaussian maxima and tail facts without naming a source. If O2 goes into the
   supplement, `astra/OBSTRUCTIONS.md` must either prove them or cite them; none is listed here yet.
8. Named mathematical facts used without a citation in Astra's files (Markov's inequality, union bound, detailed
   balance, Schur complements, Gaussian and chi-square tail bounds "from the mgf") are elementary and are proved or
   to be proved in-house. No source is claimed for them, so none is listed.
