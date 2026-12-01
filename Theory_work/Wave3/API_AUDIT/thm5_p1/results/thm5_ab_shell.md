stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=47773, output_tokens=43859, output_tokens_details=OutputTokensDetails(thinking_tokens=40817), server_tool_use=None, service_tier='batch', speed='standard')

**Verdict:** parts (a) and (b) are correct as stated for the sampler as defined, and the non-vacuity example reproduces. I found no ERROR or GAP, only minor slips and assumptions to make explicit. The one that matters is that (b) needs the joint product law across particles, which the statement's implementation clause does not literally say.

## Part (a): the bound

- **Mark identity (STATEMENT.tex:19, PROOF_PLAN.md:111) — OK.** Pairing S∖j with S∪j gives Σπ·o_j = π_j. A state with j∉S, |S|=K has mark 0 and no partner; a state with j∈S, |S|=K has partner of size K−1 in Ω.
- **Intervals (STATEMENT.tex:49–50, PROOF_PLAN.md:112) — OK.** Outside terms lie in [0,1]; (1−β)a is decreasing and c+β(1−c) is increasing in β, so an upper bound on the share suffices.
- **Interval distance (PROOF_PLAN.md:113) — OK.** x−y ≤ ω+β(1−c)+τa and y−x ≤ ω+τ(1−c)+βa; both are at most ω+γ(1−c+a) = ω+(1−ω)γ with γ=max(β,τ).
- **Unstated 0≤a_j≤c_j≤1 (STATEMENT.tex:42) — harmless.** Clipping to [0,1] only lowers ω, and ω↦ω+(1−ω)γ is nondecreasing. For W=∅ the bound is 1.
- **Scope of "deterministically" (STATEMENT.tex:44) — OK.** Nothing about kernels, grid, independence or how the states arose is used. It does rest on the recorded marks being exactly o_j of π (IC-2, PROOF_PLAN.md:73); that is declared, with the floating-point gap measured rather than bounded.

## Part (a): MPM conclusion

- **Decision step (STATEMENT.tex:48, PROOF_PLAN.md:114) — OK.** For j∈z, PIP-hat_j > π_j−m_z ≥ ½; for j∉z, PIP-hat_j < π_j+m_z ≤ ½.
- **Margin-free form (STATEMENT.tex:51–53) — OK.** PIP-hat_j ≤ c+(1−c)β ≤ c+(1−c)ε and π_j ≤ c+(1−c)τ; likewise for the lower ends.
- **MINOR (STATEMENT.tex:14, PROOF_PLAN.md:30).** "m_z>0 iff MPM=z" is false in the tie case. If π_j=½ for some j∉z, then MPM={π_j>½}=z but m_z=0. Only "m_z>0 ⇒ MPM=z" holds, and only that direction is used.
- **Worked thresholds (PROOF_PLAN.md:389–407) — OK.** I recomputed t=0.014792, t=0.0592 for one island, and both tables. Using the empirical margin 0.3031 in place of m_z at :399 is valid by the same-side argument, but it certifies MPM=MPM-hat rather than the literal "<m_z" clause.

## Part (b): Hoeffding step

- **Bias (PROOF_PLAN.md:167–169) — OK.** For x∈G_r, E_x o_j(X_{h,j−}) lies in [(1−ℓ)a,(1−ℓ)c+ℓ], so |E_xY_j−π_j| ≤ u; other paths are charged 1. This gives b+(1−b)u.
- **Hoeffding (STATEMENT.tex:62, PROOF_PLAN.md:171, 187–189, 203–206) — OK.** The M path averages lie in [0,1] and need not be identically distributed. Theorem 2 gives exp(−2M²t²/M)=exp(−2Mt²) per side; two sides and a union over p_ret coordinates give the stated bound. No H in the exponent is correct. The label "(2.6)" matches my recollection of the paper; I cannot check the page here.
- **Static ℓ (STATEMENT.tex:58, SHELL.md:15) — OK.** δ_x ≤ π/π(x) survives every π-invariant kernel for each fixed order sequence, so it holds at the order-dependent read position, for any fixed q.

Hidden assumptions and slips in (b):

1. **MINOR — joint product law (STATEMENT.tex:23–24, 36–37, 88).** Hoeffding needs each particle to use its own orders and uniforms, independent of the bridge. The clause "same path law as the reference kernel" would also be satisfied by a kernel with the right single-path law but a sweep order shared across particles. In that case the path averages are independent only given the orders, and (b) with a general order-averaged ℓ can fail. PROOF_PLAN.md:74, 78–88 asserts per-particle uniforms from code reading, which I cannot check from these files. Repair: state the product law as a hypothesis, or define ℓ per fixed order sequence and condition on the orders (the static ℓ already qualifies).
2. **MINOR — completion (PROOF_PLAN.md:76).** The probability in (b) must be for the potential uninterrupted run, or read as P(completed ∩ event) ≤ bound. If a stop can depend on terminal-phase randomness, conditioning on completion breaks the product law. W3-SAMP STATEMENT.md:34–35 makes this distinction explicitly.
3. **MINOR — G_r not intersected with Ω (STATEMENT.tex:56).** SHELL.md:7 does intersect. If |z|+r>K, no W⊆Ω contains G_r and min_{G_r}π is undefined.
4. **MINOR — Remark 2 (STATEMENT.tex:90).** "Properties of the posterior alone" is true of a_j, c_j, τ and the static ℓ. A general ℓ depends on q, the graph, L and H.
5. **What must be fixed in advance.** t, r and the round boundary (PROOF_PLAN.md:177) must not depend on the terminal phase. W may be chosen freely, even after the run, because the radius for any valid inputs is at least the deterministic minimal radius; the restriction at PROOF_PLAN.md:327 is not needed for validity.
6. **Frozen grid and settings.** (a) and (b) use the grid only through the endpoints. They do need q, the graph, L and H to be functions of data and pre-terminal randomness (IC-4), with no adaptation to the terminal population. "Fixed law q" at STATEMENT.tex:25 covers this.
7. **MINOR — setting (STATEMENT.tex:7).** "D_n in the proof domain of Theorem 2" is not used by (a) or (b). The non-vacuity data set (SHELL.md:64) is explicitly outside the locked theorem, so the hypothesis should be dropped for these parts.

## Non-vacuity example (SHELL.md:64–70)

I recomputed the example from the displayed weight formula. The formula is consistent with equation (3) at SHELL.md:49–55 (prior, determinant and residual terms); I could not check it against L-SCORE.md, which was not supplied.

| quantity | claimed | recomputed |
|---|---|---|
| π(z) | (0.26719, 0.26720) | ≈ 0.267196 |
| τ for W=G_72 | < 3.88e-21 | ≈ 3.87e-21 |
| τ / min_{G_2} π | < 1.06e-8 | ≈ 1.057e-8 |
| max null inclusion odds on W | < 3.701e-5 | < 74/(2p−74) = 3.70014e-5 |
| max truth deletion odds on W | < 2.49e-68 | ≈ 2.48e-68 (at h=0) |
| u from (1) | < 3.71e-5 | < 3.702e-5 |

- The τ bound is tight: it holds only once the O(10⁻³) determinant and size corrections are included, which the claimed directed arithmetic would do.
- The exact margin above 0.4999 and the open-neighbourhood, positive-probability argument (finite maxima of continuous functions, positive density) are fine.
- Trivial: the radius at SHELL.md:32 is 0.248712, printed as 0.24872; it is rounded up, so harmless.

CHECK THM5a-bound VERDICT=OK FINDINGS=0
CHECK THM5a-MPM VERDICT=MINOR FINDINGS=0
CHECK THM5b-Hoeffding VERDICT=MINOR FINDINGS=0
CHECK THM5b-hidden-assumptions VERDICT=MINOR FINDINGS=0
CHECK SHELL-nonvacuity-example VERDICT=OK FINDINGS=0