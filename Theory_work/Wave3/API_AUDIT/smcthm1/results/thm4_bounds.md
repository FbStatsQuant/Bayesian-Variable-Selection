stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=48482, output_tokens=20314, output_tokens_details=OutputTokensDetails(thinking_tokens=17036), server_tool_use=None, service_tier='batch', speed='standard')

# Line check of A2_DERIVATION.md: T4a, T4b, T4c

All three claims hold as stated for the sampler defined in T12 §§0–2; I found no GAP or ERROR. Tagged code lines, `D_theorem.md`, `PC_completed.md` and erratum E1 were not supplied, so I checked against the T12 and W3-SAMP statements only.

## Shared setup (A2:9–16), used by all three claims

**Scaling (A2:9–11).** 
- Because π/π₀ = e^d / E_{π₀}e^d, the maximum is M = e^b / E_{π₀}e^d, so c = E_{π₀}e^{d−b} = 1/M. 
- Ẑ_T = Z₀e^b z_T and Z = Z₀E_{π₀}e^d give W = z_T/c. 
- Each η_{t−1}(G_t) lies in [e^{−Δ_t D}, 1], so e^{−D} ≤ z_T ≤ 1, and likewise for c. 
- The scaling is constant per stage, so ancestor probabilities are unchanged.

**Marks (A2:12).** 
- T12 §2 item 3 has no resampling after stage T, so η_T h_j = p̂_{rj} with h_j ∈ [0,1]. 
- The mean under π is PIP_j, including the cap case (o_j = 0 where S∪{j} ∉ Ω contributes nothing). This matches MR Step 1 and T12 (ii).

**Backward recursion (A2:13).** 
- γ(f) = π₀G₁K₁⋯G_TK_T f. With q_{t−1}G_t = c_t q_t, q_tK_t = q_t and ∏c_t = c, this gives γ(1) = c and γ(h_j − a) = c(m_j − a). 
- Only invariance is used. I checked it for each T12 §1 elementary kernel:
  - capped Gibbs is exact Gibbs on Ω;
  - the uniform swap is symmetric;
  - the neighbour-swap Hastings ratio is correct, since (j,l) is determined by (S,S′) and N is symmetric;
  - the independence proposal has ratio e^{φ(d′−d)}.
- The order is independent of the state, so the round kernel is a mixture of invariant kernels. 
- No irreducibility, positivity or mixing rate enters. The identities also agree with T12 (i.a) and (ii).

**Martingale over T+1 generations (A2:14–16).** 
- z_t = z_{t−1}η_{t−1}(G_t) is 𝓕_{t−1}-measurable. 
- By (R2) and (R3), the N stage-t outputs are conditionally iid with law Φ_t = η_{t−1}(G_tK_t·)/η_{t−1}(G_t). 
- At t = T the output is the whole augmented path over L+5 rounds. Conditional independence across particles follows by applying (R3) round by round, since each particle's path law depends only on its own entering state. 
- z_tΦ_tH_t = z_{t−1}η_{t−1}H_{t−1} is correct, and z₀Φ₀H₀ = γ(f). The telescoping sum, E[U_t | 𝓕_{t−1}] = 0, the nested filtration, and the 𝓕_{T−1}-measurability of U_s for s < T all hold. 
- The count is right: one initialization plus T multinomial generations. The terminal rounds belong to generation T.

**Sampler facts this relies on.** All are in T12 for "the method": 
- multinomial resampling at every stage; 
- flag unset, so η₀ is the raw π₀ draws; 
- frozen 𝓒-measurable grid, N and L; 
- final streams independent of 𝓒. 

The transfer from fixed c to "given 𝓒" is the standard freezing step (bounded, jointly measurable integrands). It is not written out, but it is immediate.

## T4a: Var(Ẑ_r/Z) ≤ T(M−1)/N

Checked at A2:22–31.
- With f = 1: H_T = 1, so U_T = 0. For t < T, H_t ∈ (0,1] by induction, since H_{t−1} = G_t K_t H_t.
- N·E[U_t² | 𝓕_{t−1}] = z_t²Φ_t(H_t²) − m_t². Since z_t ≤ 1 and 0 ≤ H_t ≤ 1, this is at most m_t − m_t².
- E m_t = γ(1) = c and E m_t² ≥ c² (Jensen), so N·E U_t² ≤ c(1−c).
- Orthogonality over t = 0,…,T−1 gives Var(z_T) ≤ Tc(1−c)/N. Dividing by c² gives T(M−1)/N.
- The cap Var(W) ≤ M−1 (from 0 < W ≤ M, EW = 1), the exact T = 1 formula, and the two-point sharpness example (mean one, variance → M−1) are all correct.
- Spot check with perfectly mixing kernels, T = 2, N = 1: Var(W) ≤ M₁M₂ − 1 = M − 1 ≤ 2(M−1), consistent.
- The 1/R factor for pooling uses conditional independence of islands given 𝓒 (T12 (iv.c)). The per-island bound needs none.

No findings. The bound holds for every N ≥ 1 and T ≥ 1, conditional on 𝓒, with no mixing premise.

## T4b: simultaneous errors ≤ Mε with probability ≥ 1−α

Checked at A2:35–45.
- **Range preservation.** If f ∈ [l,u] with l ≤ 0 ≤ u and u−l = 1, then K_tH_t ∈ [l,u], and multiplying by G_t ∈ (0,1] stays in [l,u] because the interval contains 0. This holds for f = 1, f = h_j − m_j, and f = h_j − a with a ∈ (0,1).
- **Hoeffding.** Each of the N conditionally independent summands of U_t has range z_t/N, so the conditional mgf is at most exp(λ²z_t²/(8N)) ≤ exp(λ²/(8N)). Iterating over T+1 increments and optimizing at λ = 4Nv/(T+1) gives exp(−2Nv²/(T+1)).
- **Memo form.** There are 2 + 2p tails per island and R islands, so the 2R(p+1) tails each cost α/(2R(p+1)) at v = ε. The union bound needs no cross-island independence. The denominators Mε/(1−Mε) and e^Dε follow as stated.
- **Stronger statement.** For the upper tail take a = m_j + s. The event is empty unless a < 1, since p̂ ≤ 1, and a > 0, so the range contains 0. Then γ(h_j − a) = −cs, and z_T > 0 gives {p̂_{rj} − m_j > s} ⊆ {z_Tη_T f − γ(f) > cs}. The lower tail with a = m_j − s is symmetric and empty when a ≤ 0. Each tail is at most exp(−2N(s/M)²/(T+1)), which equals α/(2R(p+1)) at s = Mε.
- **Determinism.** The thresholds a and s are fixed given data and 𝓒, so there is no data-dependent choice of test function.
- **Conclusion.** Together with |z_T − c| ≤ ε ⇒ |W − 1| ≤ Mε, the same 2R(p+1) tails give the display at A2:43. No lower bound on z_T and no Mε < 1 condition is needed. Averaging over islands preserves the bound.

No findings. One remark that does not affect correctness: for f = 1 the exponent could use T instead of T+1, since U_T = 0.

## T4c: HPM discovery

Checked at A2:49–55.
- **Count.** N initial draws plus one independence proposal per particle per round. With the flag unset there are T + L + 4 rounds, and T12 §1 has exactly one independence label per round. So D_r = N(T+L+5), matching W3-SAMP's D_r, and D_* = R·D_r.
- **Law of the draws.** They are iid π₀ within an island by (R1), (R3) and START, as in the first clause of W3-SAMP (D-i). That clause is model-free, so applying it to S† rather than S₀ is legitimate: S† is a deterministic function of the data.
- **Factor R.** This needs IND-T (T12 CAL: streams 10–13 independent) and identical (N,T,L) across islands. The file states the independence requirement and the one-island fallback.
- **Scored set.** By Lemma PC (i) and (iii), rejected proposals are in 𝓜_r, and the ledger maximum is over the offered set ⊇ ∪_r𝓜_r. So "scored once" implies Ŝ = S† on delivery, with the same tie order.
- **Inequalities.** (1−x)^D ≤ e^{−Dx}, and π₀(S†) ≥ π(S†)/M by the definition of M.
- **Actual runs.** The statement is for the potential run given 𝓒. Transfer to P(completed ∩ miss) is by Lemma PC, as stated at A2:7.

No findings.

CHECK T4a VERDICT=OK FINDINGS=0
CHECK T4b VERDICT=OK FINDINGS=0
CHECK T4c VERDICT=OK FINDINGS=0