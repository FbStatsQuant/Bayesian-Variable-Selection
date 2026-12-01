stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=53879, output_tokens=61595, output_tokens_details=OutputTokensDetails(thinking_tokens=57960), server_tool_use=None, service_tier='batch', speed='standard')

**Summary.** The three constructions hold up at sketch level and satisfy A1–A7′, but the meta-claim built on them in STATEMENT.tex:92–99 does not follow, and as a universal statement it is false. Retention of all columns, the L-SCORE formulas and the engine's graph rule are taken as stated; they are not in the supplied files.

## Findings

**F1 — ERROR — STATEMENT.tex:92–93, 98–99 (meta-claim: no design/posterior condition can replace discovery).**
O1–O3 prove non-implication from A1–A7′; the remark needs insufficiency of every design/posterior condition. These are different statements.
- **O3 points the wrong way.** It shows the global mark condition is not implied by A1–A7′ (OBSTRUCTIONS.md:62). It does not show that the condition, where it holds, fails to replace discovery.
- **Part (a) contradicts the claim.** Take W = Ω (or Ω minus the cap layer when K < p_ret) in STATEMENT.tex:41–48. Then β_j = 0 for every run, τ = 0 (or tiny), and |PIP̂_j − π_j| ≤ ω_j deterministically. So "all marks within ω < m_z of each other" is a posterior-only condition that gives MPM̂ = z with no discovery hypothesis.
- **The project's own files give further non-run sufficient conditions.** OBSTRUCTIONS.md:50 (q = π removes the O2 trap); FIXEDQ.md:85 (q ≥ ε_n π with Lε_n → ∞); LOCAL.md:38 (posterior-only conditions (i)–(ii) for the terminal part).
- **What is actually proved.** A1–A7′ do not imply (i) a worst-endpoint, sup-over-q terminal guarantee (O1), (ii) a G_2-launch guarantee for pre-data q (O2), or (iii) the global mark condition (O3). Because O1 lives in the i.i.d. Gaussian design, any design-only condition admitting that design with p = n^α, α > 1, also fails to give (i).
- **Repair.** Reword the remark to this non-implication statement. Theorem 5 itself is unaffected.

**F2 — GAP — STATEMENT.tex:98–99 ("the occupancy is a genuine restriction on the run"); OBSTRUCTIONS.md:23, 48; FIXEDQ.md:3, 87.**
No proposition estimates occupancy. O1 and O2 are conditional on launching in 𝓑 or at Y, and both say bridge delivery is unspecified. O1 needs an adversarial point-mass q and O2 a pre-data q, while the method's q is its data-fitted block start law (not covered, as OBSTRUCTIONS.md:50 admits). So even the weak claim "(H-visit) is not implied by A1–A7′ for the method as shipped" is unproved. Two readings:
- With the quantifier of (c) ("every start law, L ≥ 0"), a run condition is trivially needed: take L = 0 with a start law off z, or start law δ_Y in O2. O1–O3 are not needed for that.
- For the shipped start law, grid, L and q, it is open.

Repair: state which reading is meant, and mark the shipped case open.

**F3 — MINOR — STATEMENT.tex:98 ("O2 violates [the shell condition]").**
True only for W ⊇ G_1. From OBSTRUCTIONS.md:54, o_j(z) = n^{−2+o_P(1)} while o_j(z∪{k}) = 1 − n^{−1+o_P(1)}, so ω_j → 1 for every W containing z and z∪{k}. With W = {z} (r = 0) the shell condition holds in O2 (ω = 0, τ = 1 − π(z) → 0). Side note: the marks already disagree on G_1, so the obstruction is not specific to G_2.

**F4 — MINOR — STATEMENT.tex:95–96 ("through the whole terminal phase, for every pre-data proposal").**
O2 is proved for T_n ≤ C_0 log n (OBSTRUCTIONS.md:44), whereas Theorem 5 allows arbitrary L and H. The bounds would extend to T_n ≤ n^c for small c, but not to arbitrary budgets. The supremum over q is outside the data probability (OBSTRUCTIONS.md:58), which should be said.

## What I verified

**Assumptions (OBSTRUCTIONS.md:9–19) — OK.**
- **O1/O3.** A3: ⌈n^α⌉ ≤ n^{α+1}. A4: Gaussian mgf with equality, L = 1. A5 and A7′(a): Corr = I. A6: Var(x^⊤β*) = Σβ_j² with σ_* = 1.
- **O2.** Unit variances; in-block correlation 13/16, cross-block 3/4; λ_min = (1−ρ)(1−λ) = 3/16 for the bulk and 3/4 for the distinguished block, independent of each other. So the floor holds on all subsets, φ² = 3/16, and j_0 = ⌈5⌉ + 1 = 6. A6: Var = 1. A3: p ≤ n².
- **A7′(b).** log(p√n) ≤ (A+½) log n and log n/n ≤ n^{−1/2} give the stated threshold ⌈[C_β√(A+½)/(φ b_min)]⁴⌉. C_β = C_sel + 1 is strict.

**O1 (OBSTRUCTIONS.md:25–40; FIXEDQ.md:25–77) — OK.**
- **Second moment.** The per-row factor is (1−c)^{−1} with c = a²J/k (checked by direct integration). Convexity gives ≤ e^{dJ/k}, and the hypergeometric mgf bound gives exponent n^{2−α+(α−1)/2} = n^{(3−α)/2} = o(n) for α > 1.
- **Transfer.** U² = E_g‖r‖² + 2D·KL ≥ E_g‖r‖², so ‖∇U‖² ≤ 1 + a². Jensen gives E_0U² ≤ (1+a²)n. Paley–Zygmund gives P_0(Λ ≥ ½) ≥ 1/(4E_0Λ²). With concentration this forces liminf of the centres ≥ 0, and P_0(E^c) ≤ P_0(Λ < e^{−κn/2}) + e^{−κn/2}.
- **Score comparison.** Woodbury matches V_{n,T}^{-1} with the coded Q_T. The determinant ratio is (n/(1+g_0))^{|T|} up to o(n) in the exponent, and the quadratic-form cost is O(n/g_0). The lower bound at T_0 by integrating v over [D, D+1/n] is valid.
- **Mean-one identity.** m_{g_0,T} is a proper density in the centred response and f_U is the true conditional density, so the ratio has conditional mean one.
- **Prior.** P(T ⊇ fixed h-set) = 1/C(p+h, h). The log ratio to ϖ(T_0) is (εc(α−1) + o(1))n.
- **Exponents.** Class 1: εc(α−½) < d/4 against d/2 + O_ε(1). Class 2: c(ε(α−1) − ½) < 0.
- **Boundary.** The two classes exhaust the one-move exits from 𝓑. T_0 ∈ 𝓑 and z ∉ 𝓑.
- **Miss probability.** The stationary union bound L(p+B+2)e^{−ξn} over elementary steps is correct for a point-mass q, which gives the identity kernel.

**O2 (OBSTRUCTIONS.md:44–58; LOCAL.md:7–32) — OK within its stated scope.**
- **Scores.** Pair gain 2 log p; single-extreme gain (1−ρ) log p. π(Y)/π(z) = n^{−1+o_P(1)}, and each null deletion costs ρ log p − ½ log n = log n.
- **Third null.** Residual variance (1−ρ)(1+2ρ)/(1+ρ), so γ > 0.7. Summed addition odds are n^{−1/2+o_P(1)} by the first-moment bound, which needs no independence.
- **Blockmates.** The regression on the pair subtracts exactly λ√(1−ρ)t (coefficients (ρ+λ)/(1+ρ) and ρ(1−λ)/(1+ρ)).
- **Swaps.** Neighbour swap gain 23/28 < 2; uniform swap gain ≤ 8/7 < 2 outside a p^{−1/4} event.
- **Independence step.** Departure ≤ q(Y)/π(Y), and E q(Y) ≤ 1/C(g,2) = O(n^{−4}) by exchangeability.
- **Consistency.** No conflict with Thm S(b), since π(Y) ≪ √(log n/n).
- **LOCAL.md:30–32.** I_q(X,Y) = ½, I_q(Y,X) = π(X)/(2π(Y)) = n^{−3/2+o_P(1)}, and the order probability is 1/(B+3). All correct.

**O3 (OBSTRUCTIONS.md:62–66; HIGHDIM.md:7–13) — OK.**
- Spherical tail gives max (x_j^⊤v)²/‖v‖² = (2+o_P(1)) log p.
- The Schur reduction h and the determinant bound D_{T+j}/D_T ≤ n+1 (monotone in the ridge parameter) are correct.
- Prior odds (k+1)/(2p−1−k). Total log odds α + 2/3 − α − ½ = 1/6, times log n.
- It refutes only the global mark condition, at supports of size n^{2/3}. By HIGHDIM.md:31–35 the marks point the right way on polylog supersets in the same design.

CHECK assumptions-A1-A7'-all-three VERDICT=OK FINDINGS=0
CHECK O1-gaussian-basin VERDICT=OK FINDINGS=0
CHECK O2-two-null-trap VERDICT=MINOR FINDINGS=0
CHECK O3-wrong-mark VERDICT=OK FINDINGS=0
CHECK meta-claim-no-design/posterior-condition-replaces-H-visit VERDICT=ERROR FINDINGS=2