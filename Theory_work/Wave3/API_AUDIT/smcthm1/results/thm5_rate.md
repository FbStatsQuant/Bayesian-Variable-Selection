stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=48457, output_tokens=24776, output_tokens_details=OutputTokensDetails(thinking_tokens=21623), server_tool_use=None, service_tier='batch', speed='standard')

## T5r — particle-rate form (T5_CHECK.md l.33, resting on A2_DERIVATION.md (a))

**Checked**

- **A2 set-up (A2 l.9–16).**
  - π/π₀ = e^d / E_{π₀}e^d, so max π/π₀ = e^b / E_{π₀}e^d and c = E_{π₀}e^{d−b} = 1/M.
  - Ẑ_T = Z₀e^b z_T and Z = Z₀e^b c, so W = z_T/c.
  - z_tΦ_tH_t = z_{t−1}η_{t−1}(G_t)·η_{t−1}(Q_tH_t)/η_{t−1}(G_t) = z_{t−1}η_{t−1}H_{t−1}, with z_t being 𝓕_{t−1}-measurable; the telescoping sum is correct.
  - γ(1) = ∏_t q_{t−1}(G_t) = c uses only invariance of each K_t for q_t (no mixing).
  - Conditional iid offspring follows from T12 (R2)+(R3); t = 0 uses (R1).
- **Variance step (A2 l.22–28).**
  - For f = 1, H_T = 1 so U_T = 0, leaving T terms (t = 0..T−1).
  - N·E[U_t² | 𝓕_{t−1}] = z_t²Φ_t(H_t²) − m_t² ≤ m_t − m_t², because 0 ≤ z_t, H_t ≤ 1.
  - E m_t = c and E m_t² ≥ c² give N·E U_t² ≤ c(1−c).
  - Orthogonality gives Var(z_T) ≤ T c(1−c)/N, hence Var(W) ≤ T(M−1)/N ≤ M(T+1)/N.
- **Evidence.** E[|W−1| | data, 𝓒] ≤ √Var(W) ≤ √(M(T+1)/N) by Jensen. The pooled version follows by convexity with no island independence.
- **PIP/MPM.** E E_r ≤ E[W E_r] + E(1−W)⁺ ≤ 21·o₁ + ½√(M(T+1)/N), using LT-b′ (hypotheses as in step 3) and EW = 1. The MPM error probability is at most twice this.
- **Discovery.** (1−π₀(s))^N ≤ e^{−Nπ₀(s)} ≤ e^{−Nπ(s)/M}, since M ≥ π(s)/π₀(s). This tends to 0 under the stated hypothesis because T ≥ 1 gives N/M ≥ 2N/(M(T+1)) → ∞ and π(s) → 1. With π(s) > ½ and the ledger (Lemma PC iii), the HPM follows.
- **Integration to the joint law.** E[1_𝒜 min(1, ·)] → 0 by bounded convergence; M is data-measurable, T and N are 𝓒-measurable, and the final streams are independent.

**Findings**

- **MINOR (T5_CHECK.md:33).** "M(T+1)/N → 0 in probability" must be read in localised form, 1_𝒜·min(1, M(T+1)/N) → 0, because T and N exist only on launches. The argument uses and gives only that form.
- **MINOR (T5_CHECK.md:33).** The TR example ("prescribe L with L/M → ∞ on the equicorrelated sequence") is an existence statement only.
  - L must be a data-measurable function dominating M = max_Ω π/π₀. That is admissible under CAL, but M is not computable without enumerating Ω.
  - By EXAMPLES step 4, L must be at least of order e^{cn}/(2(p−1)).
  - It also needs P-CONC on that sequence, i.e. the Theorem 2(b) hypothesis table in EXAMPLES.md, which cannot be verified from the supplied files.

No GAP or ERROR: the two displayed bounds and the inherited evidence/PIP/MPM/HPM consistency follow.

## T5c — one-stage converse (T5_CHECK.md l.25–31)

**Checked**

- **N = T = R = 1.**
  - Ẑ = Z₀e^{d(X)} and Z = Z₀E_{π₀}e^d, so W = π(X)/π₀(X) exactly. Terminal rounds do not change Ẑ.
  - E(1−W)⁺ = Σ(π₀−π)⁺ = TV ≥ |π(s)−π₀(s)|.
  - (1−W)⁺ ∈ [0,1], so W → 1 in probability gives E(1−W)⁺ → 0. Then E|π(s)−π₀(s)| → 0, and with π(s) → 1 this gives π₀(s) → 1.
  - Localised version: 1_𝒜 is σ(data, 𝓒)-measurable and the final stream is independent, so E[1_𝒜(1−W)⁺] = E[1_𝒜·TV]. This yields 1_𝒜(1−π₀(s)) → 0, which matches the localised premise that C uses (1_𝒜o₀ → 0).
- **Fixed N.**
  - At T = 1, W = N⁻¹Σπ(X_i)/π₀(X_i).
  - P(B) = (1−q)^N, and by exchangeability E[W1_B] = (1−u)(1−q)^{N−1}.
  - E[(1−W)1_B] = (1−q)^{N−1}(u−q), and (1−W)⁺ ≥ (1−W)1_B pointwise.
  - On {q ≤ 1−η, u ≥ 1−η/2} this is at least η^{N−1}·η/2 = η^N/2. Off that set the conditional mean of (1−W)⁺ is still ≥ 0, so negative values of u−q do no harm.
  - The subsequence argument is correct: P(q ≤ 1−η) ≥ ε infinitely often and P(u ≥ 1−η/2) → 1.
  - For R islands with T = 1, the pooled Ẑ/Z is the mean of RN iid ratios (islands independent given 𝓒, T12 iv.c), so RN replaces N.
- **Quantifiers.** The argument proves that a guarantee including a bounded-N one-stage configuration implies start concentration. That is exactly "necessary for the guarantee over every N, R, grid". It gives nothing for N → ∞ (η^N/2 → 0), consistent with T5r, and the file says so. N = 1, T = 1 are admissible in T12 §2.

**Findings:** none.

## EX1 — equicorrelated start mass (EXAMPLES.md l.7–33)

**Checked**

- **Correlation.** Corr(x_j, y) = ρβ/√(β²+σ²) = r for j ≠ 1, with 0 < r² < 1.
- **Step 1.** A block of size ≤ 16 containing column 1 holds at most 15 of columns 2..17, so some ℓ in 2..17 lies outside it. Joint convergence of the 16 sample correlations covers a data-dependent ℓ. K ≥ 2 eventually, so s∪{ℓ} ∈ Ω.
- **Step 2.**
  - G = n−1, H = (n+1)(n−1)+1 = n², D = n²/n = n, z = (n−1)r̂.
  - Q = (n−1) − (n−1)²r̂²/n = (n−1)[1−(1−1/n)r̂²].
  - BF = n^{−1/2}[(0.02+n−1)/(0.02+Q)]^{0.01+n/2}, so n⁻¹log BF → −½log(1−r²) > 0.
- **Step 3.**
  - γ₀ factorises over blocks with BF(∅) = 1.
  - w(2)/w(1) = C(2p−1,1)/C(2p−1,2) = 1/(p−1).
  - W_K and Z̄₀ cancel, so π₀(s) = π₀(s∪ℓ)(p−1)/BF({ℓ}) ≤ (p−1)e^{−cn} with probability → 1.
- **Conclusion.** With p = n, log π₀(s) ≤ log(n−1) − cn → −∞ in probability. Step 4's M ≥ e^{cn}/(2(p−1)) then follows once π(s) ≥ ½.

**Findings:** none on the start-mass claim. One part could not be checked: the Theorem 2(b) hypothesis table (A1–A7′) cites LOCKED_STATEMENTS, which is not supplied. A4 "with L = 1 on the full set" and A5 hold only if those hypotheses are variance-normalised and sparse-window conditions, because λ_max(Σ) ≈ ρn here. This affects only "π(s) → 1" in step 4 and the TR example in T5r, not the start-mass bound.

CHECK T5r VERDICT=MINOR FINDINGS=0
CHECK T5c VERDICT=OK FINDINGS=0
CHECK EX1 VERDICT=OK FINDINGS=0