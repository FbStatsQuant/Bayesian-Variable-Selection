# THM5 F4 — Proof plan for Theorem 5 (THM5-Fable, 2026-12-01; reworked to match STATEMENT.tex)

Phase 1 document: for each part of the theorem, the lemmas, the hypotheses, the dependencies and the Lean needs.
It contains no full proof and no Lean code, and it changes no locked statement.

**Statement this plan follows.** `Theory_work/Dept/thm5/STATEMENT.tex` on `origin/dept/theory-thm5` @ f5d854a4
(draft for owner approval; not locked). Parts: **(a)** shell certificate (deterministic), **(b)** occupancy at one
time, **(c)** asymptotics under Thm 2(b) and (H-visit). Supplement: obstruction propositions O1–O3.

**Sources.** Astra's files on `origin/dept/theory-thm5-astra` @ 816ecec1: `SHELL.md` (parts (a), (b)),
`OBSTRUCTIONS.md` (O1–O3, assembly for (c); same file as at 22d0d0b8), `DERIVATION.md` (D1–D3), `HARD_STEPS.md` (H1–H3, H9), `FIXEDQ.md`,
`LOCAL.md`, `HIGHDIM.md`. Engine facts: `ENGINE_MAP.md`. Data: `EVIDENCE.md`. Citation checks:
`Theory_work/Dept/thm5/citecheck/RESULTS.md` (f5d854a4). Requests to Engineering: `Theory_work/Dept/thm5/ENG_REQUEST.md`
(E1–E4 and Addendum A).

**Claim labels.** PROVED-SKETCH = a short argument exists and no gap is known; it is not a full proof.
CHECKED-ON-DATA = read from a stored record. CODE = read in the engine source. CONJECTURE = not established.
"Mine" marks an argument I re-derived; otherwise the sketch is Astra's or the Lead's.

**Contents.** §1 setting. §2 kernel facts. §3 implementation clause. §4 part (a). §5 part (b). §6 part (c).
§7 supplement O1–O3. §8 data check. §9 Lean summary. §10 dependencies. §11 open items and flags.

---

## 1. Setting (as in the statement)

- Data D_n in the proof domain of Thm 2; z = S₀; Ω = {S ⊆ [p_ret] : |S| ≤ K}; z ∈ Ω assumed.
- π(S) = Π(S | D_n), the exact capped posterior as coded (`Theory_work/Dept/wave2/shared/L-SCORE.md` lines 13–21,
  item (1)(a); ENGINE_MAP §1.3–1.5). π(S) > 0 on Ω. F = log π + const.
- π_j = π{S : j ∈ S}. Signed margin m_z = min_j (2·1{j ∈ z} − 1)(π_j − 1/2). m_z > 0 iff the exact MPM is z.
- Mark: o_j(S) = π(S ∪ j)/[π(S ∪ j) + π(S ∖ j)], and o_j(S) = 0 when j ∉ S and |S| = K.
- Terminal phase: M = N·R′ particles at endpoints x₁..x_M; L burn-in rounds and H ≥ 1 measured rounds at φ = 1; no
  resampling. A round = a fresh uniform order of p_ret Gibbs flips, one uniform swap, B neighbour swaps, one
  independence step with a fixed proposal q (ENGINE_MAP §2, §4.1).
- Outputs: PIP-hat_j = (1/(MH)) Σ_i Σ_h o_j(X^{(i)}_{h,j−}), where X_{h,j−} is the state just before the Gibbs draw
  of j in measured round h; MPM-hat = {j : PIP-hat_j > 1/2}; HPM-hat = argmax F over the scored models
  (ENGINE_MAP §4.2–4.3, §5).

Code references for the outputs (CODE): the mark is recorded before the draw (v4 `src/island/island_pm.h:141`, then
the uniform at `:142`; label-major `island_lm.h:468-469`); the island PIP is the accumulated sum divided by N·Hm
(v3 `cpp/v3_engine.h:363-365`); pooling over islands with equal weights (ENGINE_MAP §4.3); the HPM is a running best
over every score offered to the ledger (v3 `cpp/v3_ledger.h:82-92`).

---

## 2. Kernel facts (used by (b) and (c); not by (a))

All for a fixed data set and exact scores. Each is a finite-sum statement. PROVED-SKETCH (ENGINE_MAP §2; Astra H1).

| id | fact |
|---|---|
| K-G | Gibbs kernel G_j (with the cap: stay if the addition is infeasible) is π-reversible. |
| K-U | Uniform swap (symmetric proposal, Metropolis ratio) is π-reversible. |
| K-N | Neighbour swap with the factor \|N(j)∖S\|/\|N(l)∖S′\| on a symmetric graph is π-reversible. |
| K-I | Independence step with any law q fixed before the round is π-reversible. |
| K-P | **Prefix invariance.** For every fixed order and every position, the product of the kernels before that position preserves π. So a stationary start is stationary at the position where a mark is read. |
| K-M | **Mark identity.** Σ_S π(S)·o_j(S) = π_j, with the cap convention. |
| K-D | **Domination.** If μ ≤ c·π pointwise and P preserves π, then μP ≤ c·π. In particular δ_x ≤ π/π(x), and this survives every later kernel and every fixed order. |
| K-E | **Exit from z.** For a π-reversible kernel, Σ_{y≠z} P(z, y) ≤ (1 − π(z))/π(z). For all Gibbs labels of a round together the sum of the flip probabilities at z is at most the same number (the one-bit neighbours of z are distinct). |

Nothing uses π₀(S₀), full support of q, irreducibility or aperiodicity.

---

## 3. Implementation clause

Statement: "Scores are exact; the uniforms are ideal and independent; the 1M label-major kernel has the same path law
as the reference kernel."

| id | clause | what backs it | status | needed by |
|---|---|---|---|---|
| IC-1 | **Ideal uniforms.** The pseudo-random numbers behave as independent U(0,1) draws. | Philox4x32-10 (v4), xoshiro256** (v3) (ENGINE_MAP §7). | assumption | (b), (c) |
| IC-2 | **Exact scores.** Every recorded mark, every acceptance and every comparison of F uses the exact value of the coded score. | v4 class-A arithmetic for Gibbs additions equals the coded score in exact arithmetic (ENGINE_MAP §8.1, by reading); floating-point gap tested ≤ 1e-9 relative on one fixture. | assumption; the gap is measured, not bounded | (a), (b), (c) |
| IC-3 | **Conformance.** Each particle's terminal update is the reference round of §1 applied to its own state with its own uniforms. | v3: coded particle by particle. v4 label-major: read in full, same function of the same addressed uniforms (ENGINE_MAP §7.4.2); stored tests against the reference only at p ≤ 300; at 2·10⁴ to 10⁶ only thread, restart and instruction-set invariance (ENGINE_MAP §7.4.3–7.4.4). | CODE + tested at small p | (b), (c) |
| IC-4 | **Settings frozen.** Grid, tier, start-law tables, neighbour graph and budgets are fixed before any final-island uniform is used. | v3: separate streams for calibration and final islands. v4: the address field `role` (ENGINE_MAP §7.1–7.3). | CODE | (b), (c) |
| IC-5 | **Completed fit.** The statement concerns a fit that runs to completion; the probability of a numerical failure or a resource stop is not in the bounds. | convention | convention | all |

**Product law (from IC-1, IC-3, IC-4).** PROVED-SKETCH (Astra H2; ENGINE_MAP §7.4).
- Mathematical object: for x ∈ Ω let P_x be the law of one terminal path from x. The terminal law given the endpoints is
  ⊗_i P_{x_i}. The joint law of bridge and terminal phase is the bridge law composed with x ↦ ⊗_i P_{x_i}. Every bound
  is proved pointwise in x and then integrated; no regular conditional probability is needed.
- v4: the terminal path of particle i in island r is a function of x_i and of the uniforms at addresses (island r;
  phase burn-in or measured; particle i). These address sets are disjoint across particles and islands and from all
  bridge, resampling and calibration addresses.
- v3: one serial stream per island; the product law follows by induction over the elementary steps in order of
  execution (each step uses fresh draws and depends on its own particle's state only).
- Shared buffers and stores in the label-major kernel are functions of the data or pure outputs; they do not enter
  an acceptance decision. There is no resampling in the terminal phase.

**Part (a) needs only IC-2 and IC-5.** It is a statement about the recorded numbers of one completed run.

---

## 4. Part (a): the shell certificate

**Statement (STATEMENT.tex (a)).** W ⊆ Ω any set. For each j every mark on W lies in [a_j, c_j]; ω_j = c_j − a_j;
τ = π(Ω∖W); β_j = share of the MH recorded pre-draw states of j outside W. Then for every j

    |PIP-hat_j − π_j| ≤ ω_j + (1 − ω_j)·max(β_j, τ),

and MPM-hat = z whenever max_j {ω_j + (1 − ω_j)·max(β_j, τ)} < m_z.

**Hypotheses.** 0 ≤ a_j ≤ c_j ≤ 1. IC-2, IC-5. No probability, no independence, no kernel property, no assumption
on how the states were produced, no condition on π(z).

**Lemma list.** All PROVED-SKETCH; each is a few lines. (Astra SHELL.md, "Loc-M"; the Lead's proof line in the
statement; I checked the algebra of A3 and A4.)

| id | lemma | proof idea |
|---|---|---|
| A1 | Mark identity: Σ_S π(S) o_j(S) = π_j (K-M). | Pair S∖j with S∪j when both are in Ω; a state with j ∉ S, \|S\| = K has mark 0 and no partner. |
| A2 | Mixed average. If y₁..y_n ∈ [0, 1] and a share at most β of them is outside [a, c], the mean lies in [(1−β)a, (1−β)c + β]. Same for a π-weighted mean with outside weight τ. | Split the sum; outside terms are in [0, 1]. The bounds are monotone in β, so an upper bound on the share is enough. |
| A3 | Interval distance. If x ∈ [(1−β)a, (1−β)c + β] and y ∈ [(1−τ)a, (1−τ)c + τ] with 0 ≤ a ≤ c ≤ 1 and β, τ ∈ [0, 1], then \|x − y\| ≤ ω + (1 − ω)·max(β, τ), ω = c − a. | x − y ≤ ω + β(1 − c) + τa and y − x ≤ ω + τ(1 − c) + βa; both are at most ω + γ(1 − c) + γa with γ = max(β, τ). |
| A4 | Decision. If \|PIP-hat_j − π_j\| < m_z for every j, then MPM-hat = z. | For j ∈ z, π_j − 1/2 ≥ m_z, so PIP-hat_j > 1/2. For j ∉ z, 1/2 − π_j ≥ m_z, so PIP-hat_j < 1/2. |

Assembly: A2 with the recorded states gives the interval for PIP-hat_j; A1 and A2 with π give the interval for π_j;
A3 gives the bound; A4 gives the MPM.

**Remarks (not in the statement; for the Lead).** PROVED-SKETCH, immediate from A2.
- R-a1. The first display does not involve z. With W built around a reported model it bounds |PIP-hat_j − π_j| on
  real data, where S₀ is unknown.
- R-a2. **One-sided decision rule.** MPM-hat = z **and** the exact MPM = z hold whenever, with γ_j = max(β_j, τ),
  c_j + (1 − c_j)γ_j < 1/2 for every j ∉ z and a_j(1 − γ_j) > 1/2 for every j ∈ z. This needs no value of m_z and
  no small ω_j for coordinates far from 1/2. The condition "< m_z" in the statement needs a lower bound on the exact
  margin, which is itself obtained from these intervals. §8 uses R-a2.
- R-a3. SHELL.md has sharper variants (coordinate-specific buffers; charging only the excess marks outside W). They
  are not in the statement.

**Dependencies.** No locked result. No external citation. Definitions only: L-SCORE.md lines 13–21.

**Lean needs: nearly elementary.** Tier 1 (finite, deterministic, fully checked). No measure theory, no kernels.
- Objects: Ω as a `Finset (Finset (Fin p))` filtered by card ≤ K; π a positive real function on Ω summing to 1; the
  recorded states of coordinate j as a finite family in Ω (a function from `Fin (M*H)`, or a multiset).
- A1: one bijection between {S ∈ Ω : j ∈ S} and {S ∈ Ω : j ∉ S, |S| < K} by `erase`/`insert`. Mathlib at the pinned
  revision has `Finset.prod_bij'`, `Finset.prod_nbij'`, `Finset.prod_involution`
  (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:479`, `:527`; `.../Finset/Basic.lean:673`; the `sum_` forms
  are generated by `to_additive`), `Finset.card_insert_of_notMem`, `Finset.card_erase_of_mem`
  (`Mathlib/Data/Finset/Card.lean:104`, `:152`). Names found by search; signatures not exercised.
- A2: split a finite sum by a predicate and bound termwise; `Finset.sum_div`
  (`Mathlib/Algebra/BigOperators/Field.lean:26`) found. The order lemmas for finite sums are standard; I did not
  confirm their names at the pinned revision.
- A3, A4: linear and one bilinear inequality in six real variables (`nlinarith`-size).
- No gap in the library. The only care point is the cap case of A1.
- This part does not depend on Thm 2, on the slot of (c), or on IC-1/IC-3. It can be formalised first.

---

## 5. Part (b): from occupancy at one time

**Statement (STATEMENT.tex (b)).** Fix r ≥ 0. b = share of endpoints outside G_r = {z ∪ V : V ∩ z = ∅, |V| ≤ r}.
W ⊇ G_r with a_j, c_j, ω_j, τ as in (a). ℓ bounds, for every start x ∈ G_r, every measured round h and every j, the
probability that the pre-draw state of j in round h is outside W. u = max_j {ω_j + (1 − ω_j)·max(ℓ, τ)}. Then,
conditionally on the data, the settings and the endpoints, for every t > 0,

    P{ max_j |PIP-hat_j − π_j| > b + (1 − b)u + t } ≤ 2·p_ret·exp(−2Mt²),

so MPM-hat = z off that event whenever b + (1 − b)u + t < m_z.

**Hypotheses.** Those of (a) on W; the implementation clause IC-1 to IC-5 (through the product law); the kernels of
§1 (through §2). No condition on π(z), on the start law, on the bridge beyond b, or on q.

**Lemma list.** PROVED-SKETCH (Astra SHELL.md "V and Loc", "Loc-M", "margin and constants"; HARD_STEPS H1, H2).

| id | lemma | uses |
|---|---|---|
| B1 | For a fixed sequence of orders, the state of a path from x at any fixed elementary time has law ≤ π/π(x). Hence P_x(state ∉ W) ≤ τ/π(x) at every position, and after averaging over the orders. This gives the example ℓ = min{1, τ/min_{x∈G_r} π(x)}, for every q. | K-G..K-I, K-D |
| B2 | For x ∈ G_r, every h and j: E_x o_j(X_{h,j−}) ∈ [(1 − λ)a_j, (1 − λ)c_j + λ] with λ = P_x(X_{h,j−} ∉ W) ≤ ℓ. | A2 |
| B3 | For x ∈ G_r: \|E_x Y_j − π_j\| ≤ ω_j + (1 − ω_j)max(ℓ, τ) ≤ u, where Y_j is the path's average of its H marks of j. | B2, A1, A2, A3 |
| B4 | Pooled mean: \|E[PIP-hat_j \| D, settings, x] − π_j\| ≤ b + (1 − b)u. A path that starts outside G_r is charged 1. | B3 |
| B5 | Product law: given (D, settings, x) the M path averages (Y_ij)_j are independent across i. | §3 |
| B6 | Hoeffding: for each j, P(\|PIP-hat_j − E PIP-hat_j\| ≥ t) ≤ 2exp(−2Mt²); union over the p_ret coordinates. | B5, citation below |
| B7 | Decision: A4. | A4 |

Notes.
- The H marks of one path may be dependent, and so may the coordinates; the bound uses one bounded average per
  path. There is no H in the exponent.
- **The time can be any round boundary fixed in advance,** from the bridge end to the end of burn-in: take the
  states there as the endpoints and the remaining rounds as the terminal phase (the remaining paths are still a
  product law given those states). PROVED-SKETCH (Markov property; SHELL.md "V and Loc").
- Other ways to obtain ℓ (first-exit sums over the labels; a reflected-kernel total-variation certificate) are in
  SHELL.md. The statement only asks for some valid ℓ.
- R-b1 (not in the statement). On the complement of the event, if the radius b + (1 − b)u + t is below the
  **empirical** signed margin of PIP-hat, then the exact MPM equals MPM-hat. So a stored margin can be used without
  knowing m_z. PROVED-SKETCH (SHELL.md "margin and constants").

**Dependencies.**
- External: **Hoeffding (1963), Theorem 2, inequality (2.6), p. 16** (independent X_i with a_i ≤ X_i ≤ b_i, all
  t > 0), applied to both signs. Confirmed by the independent checker (`citecheck/RESULTS.md`, row 1); the two-sided
  form is by applying the theorem twice (the paper's (1.4), p. 13, is not a numbered statement). "(2.10)" in Astra's
  earlier files is wrong.
- Internal: ENGINE_MAP §2 (kernels), §7.4 (conformance), §8.1 (scores). No locked theorem.

**Lean needs.**
- B1–B4: tier 1. Kernels as row-stochastic matrices on Ω (`Matrix.rowStochastic`,
  `Mathlib/LinearAlgebra/Matrix/Stochastic.lean`, found) or the kernel API (`ProbabilityTheory.Kernel.Invariant`,
  `Kernel.IsReversible`, `IsReversible.invariant`, `Invariant.comp`, `Mathlib/Probability/Kernel/Invariance.lean`,
  found). **No Metropolis–Hastings or Gibbs kernel exists in Mathlib**: the four kernels and their detailed
  balance are built in-house. Prefix invariance: induction on a list of kernels. Average over orders: a finite
  convex combination (`PMF.uniformOfFintype` on `Equiv.Perm`).
- B5: `Measure.pi` over the particles; `ProbabilityTheory.iIndepFun_pi`
  (`Mathlib/Probability/Independence/Basic.lean:888`, found). Integration against the bridge law with
  `Measure.compProd` (`Mathlib/Probability/Kernel/Composition/`, found).
- B6: tier 2, **no axiom**. `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`
  (`Mathlib/Probability/Moments/SubGaussian.lean:857`) and `ProbabilityTheory.measure_sum_ge_le_of_iIndepFun`
  (`:778`): found, signatures read. With range [0, 1] the parameter is 1/4 per term; for the sum of M terms at
  level Mt the bound is exp(−(Mt)²/(2·M/4)) = exp(−2Mt²). Union bound: `MeasureTheory.measure_biUnion_finset_le`.
  Subject to a compile check.
- The engine, the uniforms and the address layout are not modelled; IC-1 to IC-5 are hypotheses in words.

---

## 6. Part (c): asymptotics

**Statement (STATEMENT.tex (c)).** Under the hypotheses of Thm 2(b) and

    (H-visit)   b_n → 0 in probability,

where b_n is the share of the M_n final particles whose path does not visit z between the end of the bridge and the
end of burn-in: for every start law, grid, N ≥ 1, R′ ≥ 1, L ≥ 0, H ≥ 1 and fixed independence proposal,

    max_j |PIP-hat_j − 1{j ∈ z}| → 0 in probability,   P(MPM-hat = HPM-hat = z) → 1.

Conditionally on the data, the settings and the visit indicators,

    E[ max_j |PIP-hat_j − 1{j ∈ z}| ] ≤ b + (1 − b)·min{1, (B + 5)(1 − π(z))/π(z)},

and, when z is the unique posterior mode, HPM-hat = z as soon as one particle visits z or the pilot or the local
search scores it.

**Hypotheses.**
- Thm 2(b) (locked Thm S(b)): A1–A6 with 1 ≤ s₀ ≤ s, A7′(a), A7′(b) with C_β > C_sel(s, A).
  `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` lines 77–110 (A1–A6), 125–133 (A7′), 256–267 (Thm S; part (b) at
  265–267). Lines checked (blob 9bd71d40).
- (H-visit): a hypothesis on the paths of the run, jointly with the data. The endpoint itself counts as a visit.
- Implementation clause; B fixed (the method has B ≤ 16).

**Lemma list.** PROVED-SKETCH (Astra DERIVATION D2–D3, HARD_STEPS H3, H9(i), OBSTRUCTIONS.md "Assembly under
(H-visit)"; C1 and C4 in this form are mine).

| id | lemma | uses |
|---|---|---|
| C1 | **Hit decomposition, without conditioning.** For a fixed sequence of orders write the law at elementary time t as ν_t + η_t, with ν_t the part on "z not visited up to t". Then η_t ≤ P(visited up to t)·π/π(z), by induction on t. | K-D |
| C2 | From z, the probability of leaving z during one round is at most (B + 3)ρ, ρ = (1 − π(z))/π(z): at most ρ for all Gibbs labels together and ρ for each of the B + 2 other labels. | K-E |
| C3 | At z every mark is within ρ of the right bit: \|o_j(z) − 1{j ∈ z}\| ≤ π(z △ j)/π(z) ≤ ρ, and it is 0 when the addition is infeasible. | definition |
| C4 | **Bound given the visits** (the display in (c); Astra D3). A visiting path starts a measured round off z with probability ≤ ρ, leaves z with probability ≤ (B + 3)ρ, and otherwise has sup mark error ≤ ρ: total ≤ min{1, (B + 5)ρ}. A non-visiting path is charged 1. Average over rounds and particles by convexity of the sup norm. No independence is used. | C1–C3 |
| C5 | **(H-visit) in endpoint form.** E[b \| D, settings, x] = d̄, the mean of the exact miss probabilities, and b ∈ [0, 1]. So b_n → 0 in probability ⟺ d̄_n → 0 in probability. Unconditional form of C4: E[sup error \| D, settings, x] ≤ d̄ + (1 − d̄)·min{1, (B + 5)ρ}. | boundedness |
| C6 | Thm S(b): 1 − π_n(z) = O_P(√(log n / n)), including the event where the proof domain fails; so ρ_n → 0 in probability and z ∈ Ω with probability → 1. | locked: `Theory_work/Dept/wave2/S/PROOF.md` lines 167–171 (blob b907afae) |
| C7 | A [0, 1]-valued variable whose conditional mean tends to 0 in probability tends to 0 in probability. | Markov, then integrate |
| C8 | On {sup error < 1/2}, MPM-hat = z. | definition |
| C9 | On {π_n(z) > 1/2}, z is the unique maximiser of F. | locked: PROOF.md lines 175–178 |
| C10 | **HPM.** If z is the unique maximiser, HPM-hat = z whenever z was scored at any time in the fit (running best). A visit by one particle scores z; so does a pilot or local-search evaluation. On {b < 1} some particle visits. Given the endpoints, P(no particle visits) ≤ Π_i d_i. | ENGINE_MAP §5.2, §5.5 D-a; v3 `cpp/v3_ledger.h:82-92`; label-major `island_lm.h:479` (a Gibbs alternative reaches the HPM ledger when its F is at least the running best, always true for the unique maximiser); product law for the last sentence |

Assembly: C4 + C5 + C6 give a conditional mean of the sup error that tends to 0 in probability; C7 gives the first
conclusion; C8 the MPM; C9 + C10 the HPM. No rate is claimed.

**What (c) does not use.** Start concentration, evidence consistency, N → ∞, the value of L, mixing, irreducibility,
a repair lemma, the shell condition, the calibration rule, π₀(S₀).

**Scope (statement, Remark 4).** The bound in (c) is 1 whenever (B + 5)ρ ≥ 1. On every stored success
Π(S₀|D) ≤ 0.62, so ρ ≥ 0.6 and the bound is 1 (CHECKED-ON-DATA, EVIDENCE §8.3). Part (c) is for the limit only.

**Dependencies.** Locked: LOCKED_STATEMENTS.md 77–110, 125–133, 256–267; PROOF.md 167–178. External: none (Hoeffding
is not used in (c)). Internal: ENGINE_MAP §5 (HPM ledger).

**Lean needs.**
- C1–C4: tier 1. Sub-probability vectors on Ω and induction over elementary time; do **not** use stopping times
  (`MeasureTheory.hitting` exists but is built for filtrations). Write C2–C4 for a fixed order, then average.
- C5, C7: tier 2, Markov's inequality (`mul_meas_ge_le_integral_of_nonneg`, found).
- The conclusion is about a **sequence of probability spaces**. `MeasureTheory.TendstoInMeasure` is for one space.
  Recommendation: explicit ε–n statements.
- C6, C9: Thm S(b) is not in Lean today (the repository has the `BVSCert` stub and archived snapshots only). It
  enters as an imported interface (department LEAN_PLAN.md, module 4 `BVSCert.Selection`, tier 3). Part (c) adds no
  axiom of its own.
- (H-visit): a hypothesis of the theorem. State it in the endpoint form of C5.
- C10: deterministic given "z scored"; the ledger is not modelled (words).

---

## 7. Supplement: obstruction propositions O1–O3 (Astra `OBSTRUCTIONS.md` @ 22d0d0b8)

They are not steps of the proof of Theorem 5. They show why discovery cannot be replaced by a condition on the
design and the posterior (statement, Remark 3). All PROVED-SKETCH by Astra; **I did not re-derive them.** Every
construction is checked against A1–A7′ in OBSTRUCTIONS.md (table "Locked assumption", with
LOCKED_STATEMENTS.md 77–110, 125–133, 256–267 and PROOF.md 167–178).

| item | proposition (as in OBSTRUCTIONS.md) | scope limits stated there | external input | internal references it cites |
|---|---|---|---|---|
| **O1** barrier | Independent N(0,1) columns, p = ⌈n^α⌉, α > 1, fixed nonzero effects. For every budget L with log L = o(n) and any point-mass proposal, the largest miss probability over endpoints tends to 1 in probability. A data-selected set of k = ⌊cn/log n⌋ nulls gives a basin whose outer boundary has mass ≤ e^{−ξn} relative to one model in it; exit probability ≤ L(p + B + 2)e^{−ξn}. | Says nothing about the occupancy by the actual bridge, escape under the actual block proposal, or the reported HPM. | **Boucheron, Lugosi and Massart (2013), Theorem 5.6**: f L-Lipschitz (Euclidean norm, from Theorem 5.5) of independent standard normals, P{f − Ef ≥ t} ≤ exp(−t²/(2L²)). Used twice, for f and −f, as in the book's Example 5.7. Checker: CONFIRMED-WITH-CORRECTION in a 2012 pre-publication copy; **numbering and page of the printed 2013 edition unchecked; owner fetch requested** (`citecheck/RESULTS.md`, row 2). | L-SCORE.md 13–24, 29–43; FIXEDQ.md 15–77 |
| **O2** two-null trap | Gaussian block design (blocks of 17; ρ = 3/4, λ = 1/4; every population eigenvalue ≥ 3/16), one true predictor. A data-selected Y = z ∪ {j, k} ∈ G_2 is not left within C₀·log n rounds, with probability → 1, for every proposal chosen before the data (identity included). If all endpoints are Y, both nulls enter MPM-hat. | The supremum over proposals is outside the data probability. With q = π the trap does not hold. It does not establish trapping under the fitted block proposal. The bridge probability of delivering Y is not specified. | none cited | v3_blocks.h 146–172; L-SCORE.md 15–24; W1-T03R PROOF.md 178–185, 194–201; LOCAL.md |
| **O3** R-mark failure | Independent Gaussian columns, α > 1: for any fixed superset T of z of size ⌊n^{2/3}⌋, some feasible null addition has log-odds ≥ (1/6 − o(1))·log n. So "every mark points the right way from every model" fails. | No bound on the time to leave T or on its occupancy. | none cited | L-SCORE.md 15–25; HIGHDIM.md 5–13 |

Line references: I checked that the cited lines hold the content named (CITATIONS §3; L-SCORE.md blob 8626f4e2,
PROOF.md b907afae, W1-T03R PROOF.md 5bfc465f, `method-v3.1.1-listpip` v3_blocks.h 9667333c, v3_engine.h 111–132,
145–216, 342–365 and v3_ledger.h 82–92). I did not check the mathematics built on them.

**Facts used without a source** in O1–O3 (to be proved in the supplement or cited; none has been through the
citation check): Gaussian tail integrals and extremes of independent normals; chi-squared moment generating function
and small-ball bounds; sphere nets for Gram matrices; hypergeometric factorial moments; the density of one coordinate
of a uniform direction on the sphere.

**Recommendation: O1–O3 stay paper-only (supplement), not Lean.** Reasons: they are not on the proof path of
Theorem 5; they would be tier 3 with several cited analytic facts; the pinned Mathlib has no Gaussian concentration
inequality for Lipschitz functions (search for the theorem's names: nothing found; Gaussian measures and Fernique's
theorem exist). Decision for the Lead.

**Candidate hypotheses that were tried and are out** (so that they are not proposed again).

| candidate | why it is out |
|---|---|
| repair from every capped state, with a history-adaptive relaxation; favourable marks on all capped supports | O3 |
| worst case over fixed proposals and all capped starts of the burn-in miss probability → 0 | O1 |
| proposal dominates the posterior, q ≥ ε_n·π | not supported by the recorded start masses (log π₀(S₀) down to −51.6 in successes; EVIDENCE §8.2 item 3) |
| a share → 1 of endpoints in G_m, m ≥ 1, plus repair from G_m under the locked hypotheses | O2 |

---

## 8. Data check: what must be delivered to certify (a) or (b) on a stored run

"Certify" means: every input of the bound is a proved number for that data set and that run, not an estimate.
S₀ is known (simulation). Requests are those of `ENG_REQUEST.md`: the static scan E1 with Addendum A item 5, and the
logged re-run E3 with item 6.

### 8.1 Inputs of a certificate

| input | what it is | kind | part |
|---|---|---|---|
| W | a declared set of models, e.g. G_R = truth plus at most R extra predictors | choice, fixed before looking at the outputs | (a), (b) |
| a_j, c_j for **every** j | bounds on the mark o_j over **all** of W | posterior only (static) | (a), (b) |
| τ, upper bound | π(Ω∖W): all models missing a truth, and all supersets with more than R extras | posterior only (static) | (a), (b) |
| β_j | share of the recorded pre-draw states of j outside W, over the M·H states of the run | the run (logged) | (a) |
| b | share of particles outside G_r at one round boundary fixed in advance | the run (logged) | (b) |
| ℓ | bound on the probability that a path from G_r is outside W where a mark is read | posterior only (static) | (b) |
| margin | m_z, or the one-sided rule R-a2, or the stored empirical margin through R-b1 | static or stored | (a), (b) |

### 8.2 The static scan: what it delivers and what it does not

Requested (E1 items 1–4; Addendum A item 5): scores on the 1024 subsets of S₀ with add and delete log-odds of the
truths; the 20 strongest nulls at each subset; deletion odds at S₀ and at S₀ ∪ {k} for those nulls; at base S₀, for the
200 strongest nulls k, the single-null log-odds d_k and the pair interactions I(k, l) for l in the same 200 or among
the neighbours of k; the 20 largest interactions again at S₀ ∪ {m} for the 5 strongest m.

- **Delivers (exact numbers for the inspected columns).** Marks at S₀: o_k(S₀) = σ(d_k). Marks one step out:
  o_k(S₀ ∪ {l}) = σ(d_k + I(k, l)) for the inspected pairs; truth marks at S₀ and at S₀ ∪ {k} for the 20 strongest k.
  From these: a **lower bound** on ω_k and the largest inspected mark of each inspected null on G_1.
- **So the scan can refute, and it gives plug-in values.** If an inspected null has a mark of 1/2 or more on W, or a
  truth has a mark of 1/2 or less, rule R-a2 cannot hold with that W. A large positive I(k, l) between two nulls is
  the signature of obstruction O2.
- **Does not deliver** (each is needed for a certificate):
  1. **A bound for the omitted columns and pairs.** For every null outside the 200 and every partner: an upper bound
     on its mark over W. For R = 1 this is a bound on F(S₀ ∪ {k, l}) − F(S₀ ∪ {l}) over all pairs, about 5·10¹¹ pairs
     at p = 10⁶; it needs a proved screening bound (SHELL.md, formula (3) and "a stopping rule for the scan"), not a
     larger top list.
  2. **Truth marks on all of W**: the deletion odds of each truth at S₀ ∪ V for every |V| ≤ R (10⁷ scores for R = 1
     at p = 10⁶; the request covers the 20 strongest k only).
  3. **An upper bound on τ.** The weight of every model missing a truth and of every superset with more than R
     extras, relative to the weight inside W (SHELL.md "mass is a separate tail": a layer recursion over the number
     of extras, plus a separate bound for the models missing a truth). A size histogram of the run does not bound it.
  4. **For (b): ℓ.** The example in the statement, ℓ = τ/min_{x∈G_r} π(x), needs the smallest posterior mass in G_r.
     The crude lower bound in SHELL.md is a factor (|S|+1)/[(2p − 1 − |S|)·√(n+1)] per added null, about 2.5·10⁻⁷
     at n = 500, p = 10⁶, |S| = 10. So for r ≥ 1 this ℓ is 1 unless τ is far below 10⁻⁷. A first-exit bound for the
     actual proposal (SHELL.md "two ways to bound excursions") would be needed instead; nothing requested supplies it.
  5. For R ≥ 2: all of the above at bases with up to R − 1 extras (SHELL.md "scope of the pairs").

### 8.3 The logged re-run: what it delivers and what it does not

Requested (E3 items 1–6): one island (island 1) per data set; counts by (truths missed, nulls added) after every
round; ancestry; first entries; a sample of 200 particles' recorded marks; **item 6**: for every particle a flag
"at S₀ at some elementary step between the end of the bridge and the end of burn-in", and at the bridge end and at
each burn-in round end whether it holds every truth and how many nulls.

- **Delivers.** b for part (b), on the logged island, at the bridge end or at any burn-in round end, for
  r = 0, 1, 2, 3 (item 6). The visit share of part (c) (item 6), which the bound of (c) cannot use at these
  posterior masses (§6, scope). The share of particles outside G_R at round **ends** (item 1).
- **Does not deliver.**
  1. **β_j for part (a).** The marks are read inside the rounds, not at round ends, and item 5 is a sample of 200
     particles and 30 columns. Needed: for each particle and each measured round, the largest number of extra
     predictors and whether every truth was present, over all elementary steps of the round. That bounds β_j for
     every j and every R at once. (Exact alternative: one counter per column and per R.) **Not in the request.**
  2. **All islands.** PIP-hat pools R′ islands (16 at 1M, 4 in S1/S2). A log of island 1 certifies island 1's own
     PIP vector, or the pooled output only if the other islands are logged too. **Not in the request.**
  3. The certificate is about the stored run only if the re-run reproduces it (`init_hash`, log Ẑ_r, and for 1M
     `output_hash`; ENG_REQUEST §0). With a fresh seed it is about the re-run.

### 8.4 Worked thresholds for 903 (p = 10⁶, n = 500, 16 islands × 2,500 particles, H = 4)

CHECKED-ON-DATA for the stored numbers (`L_p1e6_c903_snr1p5_perm_r01/eval.bin.json`, `pip.eq`; SHELL.md "decision
threshold"); the arithmetic was recomputed here.
- Stored: min true PIP 0.99697, max null PIP 0.19686. **Empirical signed margin 0.3031** (= 0.5 − 0.19686).
- **M = 40,000.** At 95%: t = √(log(2p/0.05)/(2M)) = **0.0148** (0.014792). For one island alone (2,500 particles):
  t = 0.0592.
- **Part (b), pooled, with R-b1:** needs b + (1 − b)u + 0.0148 < 0.3031, that is b + (1 − b)u < 0.2883.

  | b | 0 | 0.02 | 0.05 | 0.10 | 0.20 |
  |---|---|---|---|---|---|
  | u must be below | 0.288 | 0.274 | 0.251 | 0.209 | 0.110 |

  SHELL's example: with a certified margin of only 0.28 and b = 0.05, u < 0.2265; max ω_j ≤ 0.16 and max(ℓ, τ) ≤ 0.04
  give u ≤ 0.1936 and radius 0.2487.
- **Part (a), uniform form:** needs ω_j + (1 − ω_j)·max(β_j, τ) < 0.3031 for every j (no t).

  | max ω_j | 0.05 | 0.10 | 0.16 | 0.20 | 0.25 | 0.30 |
  |---|---|---|---|---|---|---|
  | max(β_j, τ) must be below | 0.266 | 0.226 | 0.170 | 0.129 | 0.071 | 0.004 |

- **Part (a), one-sided rule R-a2:** for every null, c_j + (1 − c_j)·max(β_j, τ) < 1/2; for every truth,
  a_j·(1 − max(β_j, τ)) > 1/2. Example: nulls with marks at most 0.35 on W and max(β, τ) ≤ 0.23; truths with marks at
  least 0.90 and max(β, τ) < 0.44.
- **What the record has.** None of τ, ω_j, a_j, c_j, ℓ, β_j, b is stored. The stored upper bound on Π(S₀|D) is 0.294,
  and the stored list puts between 0.26% and 2.6% of its weight on models missing a truth (EVIDENCE §2, §5, row 3).
  So W must go well beyond S₀ itself (at least 70% of the posterior mass is on other models), and τ is at least the
  true mass of the models missing a truth. Whether the marks of the strongest nulls stay below 1/2 on such a W is
  what the scan has to show.

### 8.5 Order of the check and its three outcomes

1. Static scan as requested → **refuted** (a mark on the wrong side of 1/2 on the intended W, or a strong null pair),
   or plug-in values of ω, a, c that look compatible with §8.4.
2. If compatible: the extra static bounds of §8.2 items 1–3 → proved a_j, c_j, τ.
3. Logged re-run with the additions of §8.3 items 1–2 → β_j (and b).
4. Apply R-a2 (or the uniform form). Outcomes: **certified** (all inputs proved and the rule holds);
   **refuted** (step 1); **undecided** (plug-in values compatible, bounds for the omitted columns or for τ not
   available). With the present requests the best possible outcome is "undecided" or "refuted".

Part (a) is the cheaper route for a stored run: it needs no ℓ and no probability. Part (b) adds ℓ and gives a
statement before the terminal phase is run.

---

## 9. Lean summary

No Lean was written or compiled. Project `Lean/BVSCert/` (stub), toolchain `leanprover/lean4:v4.35.0-rc2`, Mathlib
revision `065356127b1dc0016f66b7283ce0ce2c4055aa55`. "Found" = the name exists in a local checkout at that revision
(searched read-only, 2026-12-01). Signatures were read for the two Hoeffding lemmas only. Tiers as in the department
LEAN_PLAN.md: 1 = finite and deterministic; 2 = measure theory; 3 = uses a named, cited axiom.

| part | tier | new axioms | library gaps | depends on |
|---|---|---|---|---|
| (a) | 1 | none | none | nothing else |
| (b) | 1 (B1–B4), 2 (B5–B7) | none (Hoeffding is in Mathlib) | MH and Gibbs kernels in-house | (a)'s lemmas A1–A4; §2 |
| (c) | 1 (C1–C4), 2 (C5, C7), 3 inherited (C6, C9) | none of its own | sequences of probability spaces: use ε–n statements | §2; Thm S(b) as an imported interface |
| O1–O3 | — | — | no Gaussian concentration inequality in Mathlib | paper-only (recommended) |

Proposed order after GO (not now): (i) part (a); (ii) the four kernels, detailed balance, prefix invariance,
domination; (iii) B1–B4; (iv) product law and Hoeffding, B5–B7; (v) C1–C4; (vi) the assembly of (c), parametric in
(H-visit) and Thm S(b). Steps (i)–(iii) and (v) are tier 1.

A total-variation distance for probability measures on a finite type was not found in Mathlib. The statement no
longer needs it.

---

## 10. Dependencies, in one picture

    (a):  A1 mark identity ─┐
          A2 mixed average ─┼─► A3 interval distance ─► bound ─► A4 decision          [IC-2 only]
                            │
    (b):  §2 kernels ─► B1 domination ─► B2, B3 ─► B4 pooled mean ─┐
          §3 clause ─► B5 product law ─► B6 Hoeffding (2.6) ───────┴─► bound ─► B7     [uses A1–A4]

    (c):  §2 kernels ─► C1 hit decomposition, C2 exit, C3 marks at z ─► C4 ─┐
          (H-visit) ─► C5 ────────────────────────────────────────────────┼─► C7 ─► C8 (MPM)
          Thm S(b), locked ─► C6 (ρ_n → 0), C9 (unique mode) ──────────────┘         C10 (HPM)

    Not on any proof path: O1–O3 (supplement).

---

## 11. Open items and flags for the Lead

1. **The MPM clause of (a) and (b) needs m_z, which is not observable.** The one-sided rule R-a2 and the
   empirical-margin remark R-b1 give usable forms. Suggest adding one of them to the statement or to a remark.
2. **The requests do not yet allow a certificate.** Missing: bounds for the omitted columns and for τ (§8.2 items
   1–3); the within-round occupancy needed for β_j and the other islands (§8.3 items 1–2).
3. **The static ℓ of (b) is vacuous at p = 10⁶ for r ≥ 1** unless τ is far below 10⁻⁷ (§8.2 item 4). Part (a) is the
   practical route for stored runs.
4. **Not every stored success can be certified by a shell around the truth.** S2_070 rep 1 (a success) has min true
   PIP 0.564, so margin 0.064, and at most 59% of its stored list weight is on supersets of S₀ (EVIDENCE §2, §5,
   row 18). CHECKED-ON-DATA for the numbers; the conclusion assumes the list weights are close to the posterior.
   S1_07 rep 1 has a null with PIP 0.301 (margin 0.199).
5. **Part (c) is vacuous at finite n on all stored data** (§6, scope); the statement says so in Remark 4.
6. **Implementation clause.** IC-3 rests on reading plus tests at p ≤ 300; IC-2 on one tested fixture.
7. **OBSTRUCTIONS.md line 70 still cites Hoeffding "(2.10)".** The checker's result is Theorem 2, (2.6), p. 16.
8. **Boucheron–Lugosi–Massart, Theorem 5.6**: printed-edition numbering unchecked (owner fetch requested). Needed
   only for O1.
9. **O1–O3 use several Gaussian facts without a source** (§7). Not checked by anyone yet.
10. What I re-derived: A3, A4, R-a2; the bound of (b) from B1–B6; C1, C4, C5; the arithmetic of §8.4. I did not
    re-derive O1–O3 or the non-vacuity example of SHELL.md.
11. Earlier versions of this plan (statements F2–F4, the occupancy statements, the slot history) are at commit
    e72d0816. They are superseded by the statement.
