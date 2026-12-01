# THM5 — Proof plan for Theorem 5 (THM5-Fable; rev 2, 2026-12-01, aligned with STATEMENT.tex rev 2)

Phase 1 document: for each part of the theorem, the lemmas, the hypotheses, the dependencies and the Lean needs.
It contains no full proof and no Lean code, and it changes no locked statement.

**Statement this plan follows.** `Theory_work/Dept/thm5/STATEMENT.tex`, rev 3, on `origin/dept/theory-thm5` (rev 2 as checked by HQ at 90d15fa3; rev 3 is prose only, see `REVISION_R3.md`)
(draft for owner approval; not locked). Parts: **(a)** band certificate (deterministic), **(b)** occupancy at one
time, **(c)** asymptotics under Thm 2(b) and (H-visit). Supplement: propositions O1–O3.

**Why rev 2.** HQ's API check of phase 1 (three reports, read in full; local copies
`_local/hq/thm5_api1/{thm5_ab_shell,thm5_c_inherit,thm5_obstructions}.md`, outside the repository): (a) and (b) correct
with minor points; (c) two gaps (quantifier scope; undefined cases); one error (the meta-claim about O1–O3). §12 lists
what changed here.

**Sources.** Astra's files in `Theory_work/Dept/thm5/astra/`: `SHELL.md` (parts (a), (b)), `OBSTRUCTIONS.md` (O1–O3),
`DERIVATION.md` (D1–D3), `HARD_STEPS.md` (H1–H3, H9), `FIXEDQ.md`, `LOCAL.md`, `HIGHDIM.md`. Engine facts:
`fable/ENGINE_MAP.md`. Data: `fable/EVIDENCE.md`. Citation checks: `citecheck/RESULTS.md`. Requests to Engineering:
`ENG_REQUEST.md` (E1–E4, Addenda A and B).

**Claim labels.** PROVED-SKETCH = a short argument exists and no gap is known; it is not a full proof.
CHECKED-ON-DATA = read from a stored record. CODE = read in the engine source. CONJECTURE = not established.
OPEN = not known either way. "Mine" marks an argument I derived; otherwise the sketch is Astra's or the Lead's.

**Contents.** §1 setting and potential run. §2 kernel facts. §3 implementation clause. §4 part (a). §5 part (b).
§6 part (c). §7 supplement O1–O3 and what they show. §8 data check. §9 Lean summary. §10 dependencies. §11 open items
and flags. §12 changes in rev 2.

---

## 1. Setting (as in the statement)

- **Data.** Any data set D_n with at least two retained non-constant columns and a non-constant response. z = S₀;
  Ω = {S ⊆ [p_ret] : |S| ≤ K}; z ∈ Ω assumed. **Parts (a) and (b) need nothing else about the data: no proof-domain
  hypothesis.** (The non-vacuity example of SHELL.md is outside the locked theorem's domain.) Part (c) works in the
  proof domain of Thm 2.
- π(S) = Π(S | D_n), the exact capped posterior as coded (`Theory_work/Dept/wave2/shared/L-SCORE.md` lines 13–21,
  item (1)(a); ENGINE_MAP §1.3–1.5). π(S) > 0 on Ω. F = log π + const.
- π_j = π{S : j ∈ S}. Signed margin m_z = min_j (2·1{j ∈ z} − 1)(π_j − 1/2). **m_z > 0 implies that the exact MPM is z.**
  The converse is false (if π_j = 1/2 for some j ∉ z, the MPM can be z with m_z = 0); only the stated direction is used.
- Mark: o_j(S) = π(j ∈ T | T∖{j} = S∖{j}) = π(S ∪ j)/[π(S ∪ j) + π(S ∖ j)], and o_j(S) = 0 when j ∉ S and |S| = K.
  E_π o_j = π_j.
- **Settings 𝔰:** start law, tempering grid, N, R′, L, H, the neighbour graph with B neighbour labels, and the
  independence proposal q on Ω. They may depend on the data and on the calibration; they are fixed before the final
  islands' random numbers are drawn (CODE: v3 separate streams for calibration and final islands; v4 the address
  field `role`; ENGINE_MAP §7.1–7.3).
- **Terminal phase:** M = N·R′ particles at endpoints x₁..x_M; L ≥ 0 burn-in rounds and H ≥ 1 measured rounds at
  temperature one; no resampling. A round = a fresh uniform order of p_ret Gibbs flips, one uniform swap, B neighbour
  swaps, one independence step with proposal q (ENGINE_MAP §2, §4.1).
- **Outputs:** PIP-hat_j = (1/(MH)) Σ_i Σ_h o_j(X^{(i)}_{h,j−}), where X_{h,j−} is the state just before the Gibbs draw
  of j in measured round h (the pre-draw state); MPM-hat = {j : PIP-hat_j > 1/2}; HPM-hat = argmax F over the scored
  models (ENGINE_MAP §4.2–4.3, §5).

**The potential run (statement, "The sampler and its potential run").**
- Every quantity in the theorem and in every lemma below is for the **potential run**: the uninterrupted run computed
  from the same random numbers.
- On the event that the fit completes, the reported quantities equal the potential ones. Locked **Lemma PC**,
  `Theory_work/Wave3/W3-SAMP/STATEMENT.md` line 90 (blob f3a2ac23; line checked): on {completed}, each final island's
  record and the set of models it evaluated equal the potential ones; the reported PIP and MPM are functions of these
  records; the reported HPM is the maximum over the final ledger's offered set, which contains every island's evaluated
  set, the tables, inherited models, the final local search and LS0.
- **Rule for reported outputs:** a bound P(E) ≤ ε for the potential run becomes P(completed ∩ E) ≤ ε for the reported
  outputs. Nothing is conditional on completion, and P(completed) → 1 is neither assumed nor claimed (same convention
  as W3-SAMP, STATEMENT.md lines 33–35 and 181).
- **Branches.** The exact-enumeration branch has no particles: its outputs are exact, and Thm 2(b) applies to them
  directly (§6, C12). If the calibration fails, no final island runs and the fit is not completed
  ({completed} ⊆ calibration success, W3-SAMP STATEMENT.md lines 33–34, 41).
- Limit of the lock: Lemma PC is stated for the production core (v3) under its hypothesis EX-A. For the 1M engine the
  same comparison is not a locked statement (§11, item 4).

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

## 3. Implementation clause (IC-1..IC-4, numbered as in the statement)

| id | clause | what backs it | status |
|---|---|---|---|
| IC-1 | **Exact arithmetic.** Scores, marks and acceptance decisions use exact arithmetic. | v4 class-A arithmetic for Gibbs additions equals the coded score in exact arithmetic (ENGINE_MAP §8.1, by reading); floating-point gap tested ≤ 1e-9 relative on one fixture. | assumption; the gap is measured, not bounded |
| IC-2 | **Ideal uniforms.** The random numbers are ideal independent uniforms, independent of the data. | Philox4x32-10 (v4), xoshiro256** (v3) (ENGINE_MAP §7). | assumption |
| IC-3 | **Product law.** Given the data, the settings and the endpoints, the M terminal paths are independent: each particle uses its own round orders and its own uniforms, and nothing in the terminal phase is shared between particles. | Code reading, both engines: a fresh order per particle and per round (ENGINE_MAP §2.5); v4 per-particle addresses for the order and every uniform (ENGINE_MAP §7.1–7.3); v3 one serial stream per island, each step using fresh draws and its own particle's state; no resampling in the terminal phase. | hypothesis, supported by CODE reading; not tested as such |
| IC-4 | **1M kernel.** The 1M label-major kernel has the same **joint** law of the M terminal paths as the reference kernel. | Label-major code read in full: same function of the same addressed uniforms (ENGINE_MAP §7.4.2). Stored tests against the reference only at p ≤ 300; at 2·10⁴ to 10⁶ only thread, restart and instruction-set invariance (ENGINE_MAP §7.4.3–7.4.4). | CODE + tested at small p |
| IC-5 | **Completed = potential (rev 3).** On a completed fit the reported quantities equal those of the potential run. | Locked Lemma PC (`Theory_work/Wave3/W3-SAMP/STATEMENT.md` l.90) for the v3 core; for the 1M engine code reading only (ENGINE_MAP). Both limits of (c) for reported 1M outputs depend on it. | LOCKED (v3) / CODE (1M) |

**Which part uses which.**

| part | IC-1 | IC-2 | IC-3 (product law) | IC-4 (1M fits only) |
|---|---|---|---|---|
| (a) | yes | no | no | no |
| (b) | yes | yes | **yes** (B5, B6) | yes, the joint law |
| (c), limits and the display in endpoint form | yes | yes | **no** | yes, but only each path's own law |
| (c), indicator form of the display, and the bound Π_i d_i | yes | yes | **yes** | yes, the joint law |

- **(a)** is a statement about recorded numbers. It uses IC-1 and the definition of the marks only, and it holds for
  any procedure that reports averaged pre-draw marks.
- **Single-path law (what (c) needs).** Given the data, the settings and the endpoints, path i has the law P_{x_i} of
  the reference chain started at x_i. This is the one-particle margin of the product law. It follows from the
  description of the round, IC-1, IC-2 and the freezing of the settings; it says nothing about dependence between
  particles. PROVED-SKETCH.
- **Why (b) needs IC-3 itself** (API check, (b) item 1). A kernel with the right single-path law but a sweep order
  shared by the particles would satisfy "same path law" and break Hoeffding: the path averages would be independent
  only given the orders. So the statement now assumes the product law, and IC-4 asks for the joint law.

**Product law as a mathematical object.** PROVED-SKETCH (Astra H2; ENGINE_MAP §7.4).
- For x ∈ Ω let P_x be the law of one terminal path from x. The terminal law given the endpoints is ⊗_i P_{x_i}. The
  joint law of bridge and terminal phase is the bridge law composed with x ↦ ⊗_i P_{x_i}. Every bound is proved
  pointwise in x and then integrated; no regular conditional probability is needed.
- v4: the terminal path of particle i in island r is a function of x_i and of the uniforms at addresses (island r;
  phase burn-in or measured; particle i). These address sets are disjoint across particles and islands and from all
  bridge, resampling and calibration addresses.
- v3: induction over the elementary steps in order of execution.
- Shared buffers and stores in the label-major kernel are functions of the data or pure outputs; they do not enter
  an acceptance decision.

**Where the first version's clauses went.** Old IC-1 (ideal uniforms) = IC-2. Old IC-2 (exact scores) = IC-1. Old IC-3
(each engine applies the reference round) = the statement's description of the round, plus IC-4 for the 1M kernel.
Old IC-4 (settings frozen) = part of the definition of the settings (§1). Old IC-5 (completed fit, by convention) is
**withdrawn**: it is replaced by the potential run and Lemma PC (§1).

---

## 4. Part (a): the band certificate

**Statement (STATEMENT.tex (a)).** W ⊆ Ω any set of models; **it may be chosen after the run.** For each j every mark
on W lies in [a_j, c_j] ⊆ [0, 1]; ω_j = c_j − a_j; τ = π(Ω∖W); β_j = the share of the MH pre-draw states of j outside W,
or any upper bound on it. Then, deterministically, for every j

    |PIP-hat_j − π_j| ≤ ω_j + (1 − ω_j)·max(β_j, τ),

and MPM-hat = z whenever max_j {ω_j + (1 − ω_j)·max(β_j, τ)} < m_z.
*Margin-free form.* With ε_j = max(β_j, τ): if c_j + (1 − c_j)ε_j < 1/2 for every j ∉ z and a_j(1 − ε_j) > 1/2 for
every j ∈ z, then MPM-hat = MPM = z. No value of m_z is needed.

**Hypotheses.** IC-1 and the definition of the marks. **No proof-domain hypothesis**, no probability, no
independence, no kernel property, no assumption on how the states were produced, no condition on π(z). For the
reported outputs: on a completed fit the recorded numbers are those of the potential run (Lemma PC), so the bound
holds for them.

**Lemma list.** All PROVED-SKETCH; each is a few lines. (Astra SHELL.md, "Loc-M"; the Lead's proof line in the
statement; A3–A6 checked or derived by me. The API check confirmed A1–A5.)

| id | lemma | proof idea |
|---|---|---|
| A1 | Mark identity: Σ_S π(S) o_j(S) = π_j (K-M). | Pair S∖j with S∪j when both are in Ω; a state with j ∉ S, \|S\| = K has mark 0 and no partner. |
| A2 | Mixed average. If y₁..y_n ∈ [0, 1] and a share at most β of them is outside [a, c], the mean lies in [(1−β)a, (1−β)c + β]. Same for a π-weighted mean with outside weight τ. | Split the sum; outside terms are in [0, 1]. The bounds are monotone in β, so an upper bound on the share is enough. |
| A3 | Interval distance. If x ∈ [(1−β)a, (1−β)c + β] and y ∈ [(1−τ)a, (1−τ)c + τ] with 0 ≤ a ≤ c ≤ 1 and β, τ ∈ [0, 1], then \|x − y\| ≤ ω + (1 − ω)·max(β, τ), ω = c − a. | x − y ≤ ω + β(1 − c) + τa and y − x ≤ ω + τ(1 − c) + βa; both are at most ω + γ(1 − c) + γa with γ = max(β, τ). |
| A4 | Decision. If \|PIP-hat_j − π_j\| < m_z for every j, then MPM-hat = z. | For j ∈ z, π_j − 1/2 ≥ m_z, so PIP-hat_j > 1/2. For j ∉ z, 1/2 − π_j ≥ m_z, so PIP-hat_j < 1/2. |
| A5 | Margin-free decision (in the statement). | By A2, PIP-hat_j and π_j lie in the same kind of interval. For j ∉ z both are at most c_j + (1 − c_j)ε_j < 1/2; for j ∈ z both are at least a_j(1 − ε_j) > 1/2. |
| A6 | **Necessary sign condition** (mine; not in the statement). If some truth has a mark ≤ 1/2 somewhere on W, or some null has a mark ≥ 1/2 somewhere on W, then neither form of (a) can certify with this W. | Margin-free form: a_j ≤ 1/2 gives a_j(1 − ε_j) ≤ 1/2. Uniform form, truth with a_j ≤ 1/2: the radius is at least (1 − τ)ω_j + τ = [(1 − τ)c_j + τ] − (1 − τ)a_j ≥ π_j − a_j ≥ m_z. The null case is symmetric. Also τ < 1/2, that is π(W) > 1/2, is necessary for both forms (the radius is at least τ, and m_z ≤ 1/2). |

Assembly: A2 with the recorded states gives the interval for PIP-hat_j; A1 and A2 with π give the interval for π_j;
A3 gives the bound; A4 or A5 gives the MPM.

**Two ways to use (a), and a third (statement, Remark 3).** PROVED-SKETCH (each is (a) with a particular W).

| choice of W | condition on the posterior | condition on the run |
|---|---|---|
| **Near the truth:** G_R = {z ∪ V : \|V\| ≤ R} ∩ Ω | narrow band of marks on the supersets of z with at most R extras; mass outside small. Mild. | the recorded states must be near the truth: β_j counts every pre-draw state that misses a truth or holds more than R extras |
| **Truth lattice plus a shell:** Λ_R = {A ∪ V : A ⊆ z, V ∩ z = ∅, \|V\| ≤ R} ∩ Ω, with the margin-free form | stronger: every truth's marks above 1/2 and every null's marks below 1/2 on all of Λ_R, **including the partial models** | weaker: sparsity only. β_j counts the pre-draw states with more than R extras, whether or not they contain the truth |
| **Everything:** W = Ω | all marks of each j within a band ω_j < m_z of each other, over all models | **none when K ≥ p_ret** (β_j = 0, τ = 0): \|PIP-hat_j − π_j\| ≤ ω_j for every run; when K < p_ret only nearly so (cap detail below) |

- The third row shows that a condition on the posterior alone can be sufficient, exactly so only when K ≥ p_ret (for
  K < p_ret no deterministic posterior-only certificate exists: records of a truth j taken only at cap models missing
  j give PIP-hat_j = 0). It is not implied by the locked assumptions; it fails in the design of O3 (§7).
- Cap detail for the third row (mine; not in the statement): when K < p_ret, a state at the cap has mark 0 for every
  absent j, so with W = Ω every a_j is 0. The usable set is Ω without the cap layer; then τ = π{|S| = K} and β_j is
  the share of pre-draw states at the cap. §11, item 6.

**Other remarks (not in the statement).**
- R-a1. The first display does not involve z. With W built around a reported model it bounds |PIP-hat_j − π_j| on
  real data, where S₀ is unknown.
- R-a3. SHELL.md has sharper variants (coordinate-specific buffers; charging only the excess marks outside W).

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
- A3–A6: linear inequalities and one bilinear inequality in a few real variables (`nlinarith`-size).
- No gap in the library. The only care point is the cap case of A1.
- This part does not depend on Thm 2, on (H-visit), or on IC-2 to IC-4. It can be formalised first.

---

## 5. Part (b): from occupancy at one time

**Statement (STATEMENT.tex (b)).** Fix in advance (not depending on the terminal phase) r ≥ 0 and t > 0.
b = share of endpoints outside G_r = {z ∪ V : V ∩ z = ∅, |V| ≤ r} **∩ Ω**. W ⊇ G_r with a_j, c_j, ω_j, τ as in (a).
ℓ bounds, for every start x ∈ G_r, every measured round h and every j, the probability that the pre-draw state of j in
round h is outside W. u = max_j {ω_j + (1 − ω_j)·max(ℓ, τ)}. Then, under (IC), conditionally on the data, the settings
and the endpoints, the potential run satisfies

    P{ max_j |PIP-hat_j − π_j| > b + (1 − b)u + t } ≤ 2·p_ret·exp(−2Mt²),

so MPM-hat = z off that event whenever b + (1 − b)u + t < m_z. For the reported outputs the same bound holds for the
event {fit completed and the inequality fails}.

**Hypotheses.** Those of (a) on W; IC-1 to IC-4 (IC-3 is essential); the kernels of §1 (through §2).
**No proof-domain hypothesis**; no condition on π(z), on the start law, on the bridge beyond b, or on q.

**What must be fixed in advance, and what need not be.**
- **t and the time** (the round boundary at which b is read) must not depend on the terminal phase. t enters the
  probability; a time chosen by looking at the terminal paths would break the conditioning.
- **W, a_j, c_j, τ and ℓ may be chosen after the run.** PROVED-SKETCH (mine): the only random event is
  E_t = {max_j |PIP-hat_j − E[PIP-hat_j | data, settings, endpoints]| > t}, which does not involve W. Off E_t the
  inequality holds for every valid choice of (W, a, c, τ, ℓ) at once, because B4 is deterministic given the endpoints.
- r: the statement fixes it. By the same argument a choice after the run would also be valid (B4 holds for every r
  given the endpoints); fixing it is harmless.
- **ℓ.** The static choice ℓ = min{1, τ/min_{x ∈ G_r} π(x)} depends on the posterior only and is valid for every q,
  graph, L and H. Any other valid ℓ (first-exit sums, the exact independence exit of SHELL.md) depends on q, the
  graph, L and H. With G_r ∩ Ω and π > 0 on Ω the minimum is over a non-empty set of positive numbers.

**Lemma list.** PROVED-SKETCH (Astra SHELL.md "V and Loc", "Loc-M", "margin and constants"; HARD_STEPS H1, H2).
The API check confirmed B1–B6.

| id | lemma | uses |
|---|---|---|
| B1 | For a fixed sequence of orders, the state of a path from x at any fixed elementary time has law ≤ π/π(x). Hence P_x(state ∉ W) ≤ τ/π(x) at every position, and after averaging over the orders. This gives the static ℓ, for every q. | K-G..K-I, K-D |
| B2 | For x ∈ G_r, every h and j: E_x o_j(X_{h,j−}) ∈ [(1 − λ)a_j, (1 − λ)c_j + λ] with λ = P_x(X_{h,j−} ∉ W) ≤ ℓ. | A2 |
| B3 | For x ∈ G_r: \|E_x Y_j − π_j\| ≤ ω_j + (1 − ω_j)max(ℓ, τ) ≤ u, where Y_j is the path's average of its H marks of j. | B2, A1, A2, A3 |
| B4 | Pooled mean: \|E[PIP-hat_j \| D, settings, x] − π_j\| ≤ b + (1 − b)u. A path that starts outside G_r is charged 1. Needs the single-path law only. | B3 |
| B5 | Product law: given (D, settings, x) the M path averages (Y_ij)_j are independent across i. | IC-3 (IC-4 for 1M) |
| B6 | Hoeffding: for each j, P(\|PIP-hat_j − E PIP-hat_j\| ≥ t) ≤ 2exp(−2Mt²); union over the p_ret coordinates. This is the event E_t. | B5, citation below |
| B7 | Decision: A4 (or A5, see R-b2). | A4 |
| B8 | Reported outputs: P(completed ∩ {inequality fails}) ≤ the same bound. | Lemma PC (§1) |

Notes.
- The H marks of one path may be dependent, and so may the coordinates; the bound uses one bounded average per
  path. There is no H in the exponent. The path averages need not be identically distributed.
- **The time can be any round boundary fixed in advance,** from the bridge end to the end of burn-in: take the
  states there as the endpoints and the remaining rounds as the terminal phase. PROVED-SKETCH (Markov property;
  SHELL.md "V and Loc").
- R-b1 (not in the statement). Off E_t, if the radius b + (1 − b)u + t is below the **empirical** signed margin of
  PIP-hat, then the exact MPM equals MPM-hat. This certifies MPM = MPM-hat, not the literal clause "< m_z".
  PROVED-SKETCH (SHELL.md "margin and constants"; confirmed by the API check).
- R-b2 (not in the statement; mine). Margin-free form of (b): off E_t, MPM-hat = MPM = z if, for every null,
  (1 − b)[c_j + (1 − c_j)ℓ] + b + t < 1/2 and c_j + (1 − c_j)τ < 1/2, and for every truth,
  (1 − b)(1 − ℓ)a_j − t > 1/2 and (1 − τ)a_j > 1/2. PROVED-SKETCH (B2, B4 one-sided).

**Dependencies.**
- External: **Hoeffding (1963), Theorem 2, inequality (2.6), p. 16** (independent X_i with a_i ≤ X_i ≤ b_i, all
  t > 0), applied to both signs. Confirmed by the independent checker (`citecheck/RESULTS.md`, row 1).
- Internal: ENGINE_MAP §2 (kernels), §7.4 (conformance), §8.1 (scores). Locked: Lemma PC, for B8 only.

**Lean needs.**
- B1–B4: tier 1. Kernels as row-stochastic matrices on Ω (`Matrix.rowStochastic`,
  `Mathlib/LinearAlgebra/Matrix/Stochastic.lean`, found) or the kernel API (`ProbabilityTheory.Kernel.Invariant`,
  `Kernel.IsReversible`, `IsReversible.invariant`, `Invariant.comp`, `Mathlib/Probability/Kernel/Invariance.lean`,
  found). **No Metropolis–Hastings or Gibbs kernel exists in Mathlib**: the four kernels and their detailed
  balance are built in-house. Prefix invariance: induction on a list of kernels. Average over orders: a finite
  convex combination (`PMF.uniformOfFintype` on `Equiv.Perm`).
- B5: the model **is** the product measure: `Measure.pi` over the particles; `ProbabilityTheory.iIndepFun_pi`
  (`Mathlib/Probability/Independence/Basic.lean:888`, found). Integration against the bridge law with
  `Measure.compProd` (`Mathlib/Probability/Kernel/Composition/`, found). IC-3 is then the modelling hypothesis.
- B6: tier 2, **no axiom**. `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`
  (`Mathlib/Probability/Moments/SubGaussian.lean:857`) and `ProbabilityTheory.measure_sum_ge_le_of_iIndepFun`
  (`:778`): found, signatures read. With range [0, 1] the parameter is 1/4 per term; for the sum of M terms at
  level Mt the bound is exp(−(Mt)²/(2·M/4)) = exp(−2Mt²). Union bound: `MeasureTheory.measure_biUnion_finset_le`.
  Subject to a compile check.
- B8, the engine, the uniforms and the address layout are not modelled; IC-1 to IC-4 and Lemma PC stay in words.

---

## 6. Part (c): asymptotics

**Statement (STATEMENT.tex (c), rev 2).**
- Hypotheses of Thm 2(b): A1–A6 with 1 ≤ s₀ ≤ s, A7′(a), A7′(b) with C_β > C_sel(s, A).
- **A settings sequence 𝔰_n**, possibly data- or calibration-dependent, fixed before the final islands' random numbers,
  with **B_n ≤ B̄** for a fixed B̄ (the method has B ≤ 16).
- **Visit.** Particle i visits z if its potential terminal path is at z at some **elementary step** from its bridge
  endpoint (**included**) to the end of burn-in. With L = 0 this reads "the endpoint is z".
- **b_n** = share of the M_n final particles that do not visit z, on the sampler branch;
  **b_n := 1 when the calibration fails** and no final island runs; **b_n := 0 on the exact-enumeration branch.**
  So b_n is defined on the whole probability space.
- **(H-visit):** b_n → 0 in probability under the joint law of the data and the sampler. Equivalently d̄_n → 0 in
  probability, d̄ = the mean over particles of the conditional non-visit probabilities.
- **Conclusion,** under (IC), for every ε > 0:

      P{fit completed, max_j |PIP-hat_j − 1{j ∈ z}| > ε} → 0,
      P{fit completed, MPM-hat ≠ z or HPM-hat ≠ z} → 0.

- **Display (endpoint form; no independence between particles).** On the sampler branch,

      E[ max_j |PIP-hat_j − 1{j ∈ z}| | data, settings, endpoints ] ≤ d̄ + (1 − d̄)·min{1, (B + 5)(1 − π(z))/π(z)}.

- On the event that z is the unique posterior mode, HPM-hat = z as soon as one particle visits z or the pilot or the
  local search scores z.
- **Uniform version.** If sup over a class 𝒞_n of settings of E b_n(𝔰) → 0, the two probabilities tend to 0 uniformly
  over 𝒞_n.
- **Scope of the claim.** The conclusions are claimed only for the settings sequence on which (H-visit) is assumed.
  The phrase "for every start law, grid, N, R′, L, H" of the first version is withdrawn: b_n depends on all of these
  except H.

**Hypotheses, with locked references.**
- Thm 2(b) (locked Thm S(b)): `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` lines 77–110 (A1–A6), 125–133 (A7′),
  256–267 (Thm S; part (b) at 265–267). Lines checked (blob 9bd71d40).
- (H-visit): a hypothesis on the joint law of data and run, for one settings sequence. It is of the same kind as the
  computational premise NC_r of the locked sampler statement (W3-SAMP STATEMENT.md).
- IC-1, IC-2 and the single-path law (§3). **IC-3 is not needed** for the two limits or for the display above.

**Lemma list.** PROVED-SKETCH (Astra DERIVATION D2–D3, HARD_STEPS H3, H9(i), OBSTRUCTIONS.md "Assembly under
(H-visit)"; C0, C1, C4, C11, C12 in this form are mine). The API check found no false inequality in C1–C10.

| id | lemma | uses |
|---|---|---|
| C0 | **Whole-space definitions.** Three disjoint cases: exact enumeration (no particles; b_n := 0; outputs exact); calibration failure (no final island; b_n := 1; the fit is not completed); sampler branch with final islands (b_n, d̄ and the outputs are those of the potential run). Rev 3 (HQ R2 MINORs): also b_n := 1 when the data are outside the proof domain or z ∉ Ω (vanishing probability under the lock's convention, as C6 uses), and d̄ := b_n in every case other than the sampler branch with final islands. Every event in (c) is then defined everywhere. | §1 |
| C1 | **Hit decomposition, without conditioning.** For a fixed sequence of orders write the law at elementary time t as ν_t + η_t, with ν_t the part on "z not visited up to t" (time 0, the endpoint, included). Then η_t ≤ P(visited up to t)·π/π(z), by induction on t. The end of burn-in is a deterministic time, so the bound persists through the measured rounds. | K-D |
| C2 | From z, the probability of leaving z during one round is at most (B + 3)ρ, ρ = (1 − π(z))/π(z): at most ρ for all Gibbs labels together and ρ for each of the B + 2 other labels. | K-E |
| C3 | At z every mark is within ρ of the right bit: \|o_j(z) − 1{j ∈ z}\| ≤ π(z △ j)/π(z) ≤ ρ, and it is 0 when the addition is infeasible. | definition |
| C4 | **One path.** For path i with non-visit probability d_i: its expected sup-mark error per measured round is at most d_i + (1 − d_i)·min{1, (B + 5)ρ}. The visited part starts a round off z with weight ≤ (1 − d_i)ρ, leaves z with weight ≤ (1 − d_i)(B + 3)ρ, and otherwise has error ≤ ρ; the non-visited part is charged 1. | C1–C3; single-path law |
| C5 | **Display, endpoint form.** Average C4 over rounds and particles (convexity of the sup norm; linear in d_i): E[sup error \| D, 𝔰, x] ≤ d̄ + (1 − d̄)·min{1, (B + 5)ρ}. **No independence is used.** Also E[b \| D, 𝔰, x] = d̄ and b ∈ [0, 1], so b_n → 0 in probability ⟺ E b_n → 0 ⟺ d̄_n → 0 in probability. | C4; boundedness |
| C6 | Thm S(b): 1 − π_n(z) = O_P(√(log n / n)), including the event where the proof domain fails; so ρ_n → 0 in probability, hence E min{1, (B̄ + 5)ρ_n} → 0, and z ∈ Ω with probability → 1. | locked: `Theory_work/Dept/wave2/S/PROOF.md` lines 167–171 (blob b907afae) |
| C7 | **First limit.** P{completed, sup error > ε} ≤ P{exact branch, exact error > ε} + ε⁻¹·E[1{sampler branch}·(d̄ + min{1, (B̄ + 5)ρ})] ≤ o(1) + ε⁻¹·(E b_n + E min{1, (B̄ + 5)ρ_n}) → 0. | C0, C5, C6, C12, Lemma PC, Markov |
| C8 | On {sup error < 1/2}, MPM-hat = z. | definition |
| C9 | On {π_n(z) > 1/2}, z is the unique maximiser of F. | locked: PROOF.md lines 175–178 |
| C10 | **HPM.** If z is the unique maximiser, HPM-hat = z whenever z was scored at any time in the fit (running best). A visit by one particle scores z (an endpoint visit included: the particle is at z); so does a pilot or local-search evaluation. **On {b_n < 1} at least one particle visits z**, because b_n is a share of M_n particles. (H-visit) gives P(b_n = 1) ≤ P(b_n > 1/2) → 0. So P{completed, HPM-hat ≠ z} ≤ P(π_n(z) ≤ 1/2) + P(b_n = 1) → 0. Nothing here uses a uniform bound on the single-particle non-visit probabilities. | ENGINE_MAP §5.2, §5.5 D-a; v3 `cpp/v3_ledger.h:82-92`; label-major `island_lm.h:479`; Lemma PC (the evaluated sets and the ledger maximum) |
| C11 | **Uniform version.** The right side of C7 is E b_n(𝔰) plus terms that depend on the data only (ρ_n, B̄). So sup over 𝒞_n of E b_n(𝔰) → 0 gives both limits uniformly over 𝒞_n. | C7, C10 |
| C12 | **Exact branch.** The outputs are exact: max_j \|π_j − 1{j ∈ z}\| ≤ 1 − π(z), and MPM = HPM = z when π(z) > 1/2. Thm 2(b) gives the conclusions directly. | Thm S(b) |

Remarks on the lemmas.
- **C10 replaces an earlier route.** HARD_STEPS.md H9 obtains the HPM "via the first particle" from a uniform bound d
  on the non-visit probabilities. (H-visit) does not give such a bound, and C10 does not need it.
- **Indicator form (not in the statement).** Conditionally on the data, the settings and the visit indicators of all
  particles: E[sup error] ≤ b + (1 − b)·min{1, (B + 5)ρ}. This needs **IC-3**: conditioning on the other particles'
  indicators must not change a particle's path after its visit. PROVED-SKETCH.
- **Side bound (not needed for the limit).** Given the endpoints, P(no particle visits) ≤ Π_i d_i. Needs **IC-3**.
- **Value of b_n on calibration failure.** The conclusion is intersected with {completed}, which excludes this
  case, so any value would do for the proof. The value 1 is the safe convention; with it (H-visit) also says that
  the calibration fails with probability → 0 (§11, item 5).

Assembly: C0 defines everything; C5 + C6 + C7 give the first limit; C8 the MPM; C9 + C10 the HPM; C11 the uniform
version; C12 the exact branch. No rate is claimed.

**What (c) does not use.** Start concentration, evidence consistency, N → ∞, the value of L, mixing, irreducibility,
a repair lemma, the band condition, the calibration rule, π₀(S₀), independence between particles.

**Scope (statement, Remark 5).** The bound in (c) is 1 whenever (B + 5)ρ ≥ 1. On every stored success
Π(S₀|D) ≤ 0.62, so ρ ≥ 0.6 and the bound is 1 (CHECKED-ON-DATA, EVIDENCE §8.3). Part (c) is for the limit only.

**Dependencies.** Locked: LOCKED_STATEMENTS.md 77–110, 125–133, 256–267; PROOF.md 167–178; W3-SAMP STATEMENT.md
line 90 (Lemma PC). External: none (Hoeffding is not used in (c)). Internal: ENGINE_MAP §5 (HPM ledger).
Not checkable from this plan alone (API check, (c) item 6): that π on Ω (retained columns) is the lock's Π, and the
unique-mode step, both rest on PROOF.md 167–178; "a visit scores z" rests on ENGINE_MAP §5 and the code lines above.

**Lean needs.**
- C1–C4: tier 1. Sub-probability vectors on Ω and induction over elementary time; do **not** use stopping times
  (`MeasureTheory.hitting` exists but is built for filtrations). Write C2–C4 for a fixed order, then average.
- C5, C7: tier 2, Markov's inequality (`mul_meas_ge_le_integral_of_nonneg`, found).
- The conclusion is about a **sequence of probability spaces**. `MeasureTheory.TendstoInMeasure` is for one space.
  Recommendation: explicit ε–n statements, in the form of C7 and C10 (they are already inequalities for each n).
- C6, C9, C12: Thm S(b) is not in Lean today (the repository has the `BVSCert` stub and archived snapshots only). It
  enters as an imported interface (department LEAN_PLAN.md, module 4 `BVSCert.Selection`, tier 3). Part (c) adds no
  axiom of its own.
- (H-visit): a hypothesis of the theorem. State it as E b_n → 0, or in the endpoint form d̄_n.
- C0, C10 and the transfer to reported outputs: the three branches, the ledger and Lemma PC are not modelled (words).
  The Lean statement is about the potential run of the ideal model.

---

## 7. Supplement: propositions O1–O3 (Astra `astra/OBSTRUCTIONS.md`) and what they show

They are not steps of the proof of Theorem 5. All PROVED-SKETCH by Astra; **I did not re-derive them.** The API check
verified the three constructions at sketch level, including that each satisfies A1–A7′.

**What they show (statement, Remark 4): non-implication from A1–A7′, nothing more.**
The locked assumptions A1–A7′ do **not** imply:
1. **(O1)** a guarantee that holds uniformly over endpoints and independence proposals. Independent Gaussian columns,
   p = n^α, α > 1: with probability tending to one there is a set of order n/log n nulls around which local moves,
   with a point-mass independence proposal, miss z from some endpoint for any subexponential number of rounds.
2. **(O2)** a guarantee from launches in G_2, for proposals fixed before the data. Two correlated nulls fitting
   opposite noise extremes hold a particle at z ∪ {j, k}. Scope, all four points belong to the proposition:
   - it is proved for **T_n ≤ C₀·log n** rounds, not for arbitrary L and H;
   - it holds for every proposal fixed before the data, with the **supremum over such proposals outside the data
     probability**;
   - **it fails for q = π** (OBSTRUCTIONS.md line 50, "Proposal scope");
   - the marks of j at z and at z ∪ {k} tend to 0 and 1, so the band condition fails **for every W ⊇ G_1**; it
     **holds for W = {z}**.
3. **(O3)** the band condition with W = Ω ("every mark points the right way at every model"): at a superset of size
   n^{2/3} some null's mark tends to one.

**What they do not show.** They do not show that no condition on the design or the posterior can replace the run
condition. The first version of this plan said so ("why discovery cannot be replaced by a condition on the design and
the posterior"); **that sentence was wrong and is withdrawn** (API check, obstructions, finding F1). Reasons:
- Part (a) with W = Ω is itself a posterior-only sufficient condition (§4, third row).
- Other sufficient conditions that do not involve the run exist in the team's own files: q = π removes the O2 trap
  (OBSTRUCTIONS.md line 50, "Proposal scope"); q ≥ ε_n·π with L·ε_n → ∞ (FIXEDQ.md line 85); the posterior-only
  conditions (i)–(ii) of LOCAL.md (line 38, "What a valid assembly requires").
- O3 only says that one such condition is not implied by A1–A7′; where the condition holds, it does replace the run
  condition.
- O1 lives in the independent Gaussian design, so a design-only condition that admits that design with p = n^α,
  α > 1, also fails to give the uniform guarantee of item 1. That is all O1 says about design conditions.

**OPEN: the shipped method.** Whether A1–A7′ imply (H-visit) for the method as shipped, with its data-fitted block
start law, its grid and its budgets, is not known. Neither O1 nor O2 bounds the shipped bridge's occupancy: O1 needs
an adverse point-mass proposal and O2 a proposal fixed before the data, while the method's proposal is fitted to the
data; both are conditional on a launch point and leave the bridge's delivery unspecified.

**The propositions, their limits and their inputs.**

| item | proposition (as in OBSTRUCTIONS.md) | scope limits stated there | external input | internal references it cites |
|---|---|---|---|---|
| **O1** barrier | Independent N(0,1) columns, p = ⌈n^α⌉, α > 1, fixed nonzero effects. For every budget L with log L = o(n) and any point-mass proposal, the largest miss probability over endpoints tends to 1 in probability. A data-selected set of k = ⌊cn/log n⌋ nulls gives a basin whose outer boundary has mass ≤ e^{−ξn} relative to one model in it; exit probability ≤ L(p + B + 2)e^{−ξn}. | Says nothing about the occupancy by the actual bridge, escape under the actual block proposal, or the reported HPM. | **Boucheron, Lugosi and Massart (2013), Theorem 5.6**: f L-Lipschitz (Euclidean norm, from Theorem 5.5) of independent standard normals, P{f − Ef ≥ t} ≤ exp(−t²/(2L²)). Used twice, for f and −f, as in the book's Example 5.7. Checker: CONFIRMED-WITH-CORRECTION in a 2012 pre-publication copy; **numbering and page of the printed 2013 edition unchecked; owner fetch requested** (`citecheck/RESULTS.md`, row 2). | L-SCORE.md 13–24, 29–43; FIXEDQ.md 15–77 |
| **O2** two-null trap | Gaussian block design (blocks of 17; ρ = 3/4, λ = 1/4; every population eigenvalue ≥ 3/16), one true predictor. A data-selected Y = z ∪ {j, k} ∈ G_2 is not left within T_n ≤ C₀·log n rounds, with probability → 1, for every proposal chosen before the data (identity included). If all endpoints are Y, both nulls enter MPM-hat. | The four points above. It does not establish trapping under the fitted block proposal. The bridge probability of delivering Y is not specified. | none cited | v3_blocks.h 146–172; L-SCORE.md 15–24; W1-T03R PROOF.md 178–185, 194–201; LOCAL.md |
| **O3** wrong mark | Independent Gaussian columns, α > 1: for any fixed superset T of z of size ⌊n^{2/3}⌋, some feasible null addition has log-odds ≥ (1/6 − o(1))·log n. | No bound on the time to leave T or on its occupancy. It refutes only the global mark condition; on supersets of polylogarithmic size the marks point the right way in the same design (HIGHDIM.md). | none cited | L-SCORE.md 15–25; HIGHDIM.md 5–13 |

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

**Candidate hypotheses considered, and their status.** Each would be a sufficient condition where it holds. None is
in the statement. "Not implied" means: not implied by A1–A7′.

| candidate | status |
|---|---|
| favourable marks on all capped supports (the band condition with W = Ω) | valid sufficient condition, posterior-only when K ≥ p_ret; not implied (fails in the O3 design) |
| the burn-in miss probability → 0, uniformly over proposals fixed before the round and over all capped starts | not implied (O1) |
| proposal dominates the posterior, q ≥ ε_n·π with L·ε_n → ∞ | valid sufficient condition; not supported by the recorded start masses (log π₀(S₀) down to −51.6 in successes; EVIDENCE §8.2 item 3) |
| a share → 1 of endpoints in G_m, m ≥ 2, with nothing else | not sufficient under A1–A7′ for proposals fixed before the data (O2, within its scope: O2's launch point Y lies in G_2; for m = 1 the LOCAL.md argument needs a data-chosen q) |
| the same plus the posterior-only conditions (i)–(ii) of LOCAL.md | valid sufficient condition (LOCAL.md); not implied |

---

## 8. Data check: what must be delivered to certify (a) or (b) on a stored run

"Certify" means: every input of the bound is a proved number for that data set and that run, not an estimate.
S₀ is known (simulation). Requests are those of `ENG_REQUEST.md`: the static scan E1 (items 1–4; Addendum A item 5;
Addendum B item 6) and the logged re-run E3 (items 1–5; Addendum A item 6; Addendum B item 7).

### 8.1 Inputs of a certificate

| input | what it is | kind | part |
|---|---|---|---|
| W | a declared set of models: G_R (near the truth) or Λ_R (truth lattice plus a shell), §4 | choice; may be made after the run | (a), (b) |
| a_j, c_j for **every** j | bounds on the mark o_j over **all** of W | posterior only (static) | (a), (b) |
| τ, upper bound | π(Ω∖W) | posterior only (static) | (a), (b) |
| β_j | share of the recorded pre-draw states of j outside W, over the M·H states of the run; any upper bound will do | the run (logged) | (a) |
| b | share of particles outside G_r at one round boundary fixed in advance | the run (logged) | (b) |
| ℓ | bound on the probability that a path from G_r is outside W where a mark is read | static ℓ: posterior only; any other ℓ depends on q, graph, L, H | (b) |
| decision | the margin-free form (A5); or m_z; or the stored empirical margin through R-b1 | static or stored | (a), (b) |

Two necessary conditions, from A6, are cheap to test first: every truth's marks above 1/2 and every null's marks below
1/2 on all of W; and π(W) > 1/2.

### 8.2 The static scan, near-truth route (W = G_R)

Requested: scores on the 1024 subsets of S₀ with add and delete log-odds of the truths (items 1–2); the 20 strongest
nulls at each subset (item 3); deletion odds at S₀ and at S₀ ∪ {k} for those nulls (item 4); at base S₀, for the 200
strongest nulls k, the single-null log-odds d_k and the pair interactions I(k, l) for l in the same 200 or among the
neighbours of k, and the 20 largest interactions again at S₀ ∪ {m} for the 5 strongest m (item 5); at S₀ and at
S₀ ∪ {k} for the 20 strongest k, the **total** addition odds over all nulls, the largest single term, and every
truth's deletion odds (item 6).

- **Delivers (exact numbers).**
  - At S₀: every truth's mark; the largest null mark over **all** nulls (item 6, largest term); the exact ratio
    π(G_1∖z)/π(z) (item 6, total).
  - At S₀ ∪ {k} for the 20 strongest k: the same three things.
  - For the inspected pairs: o_k(S₀ ∪ {l}) = σ(d_k + I(k, l)).
- **So the scan can refute, and it gives plug-in values.** By A6, one inspected mark on the wrong side of 1/2 on the
  intended W rules that W out. A large positive I(k, l) between two nulls is the signature of O2.
- **R = 0 is decided by the mass alone.** W = {z} needs τ = 1 − π(z) < 1/2. The stored upper bounds on Π(S₀|D) are
  below 1/2 in 12 of the 17 successes (0.294 for 903), so R = 0 fails there. CHECKED-ON-DATA (EVIDENCE §2).
- **Does not deliver for R ≥ 1** (each is needed for a certificate):
  1. **Null marks at the other bases.** For a base S₀ ∪ {l} with l outside the 20 strongest: the largest mark of
     another null there. Item 5 covers pairs among the 200 strongest and their neighbours; the rest (about 5·10¹¹
     pairs at p = 10⁶) needs a proved screening bound (SHELL.md, formula (3) and "a stopping rule for the scan"), not
     a longer list.
  2. **Truth marks on all of W**: each truth's deletion odds at S₀ ∪ {l} for every l (10⁷ scores for R = 1 at
     p = 10⁶; requested for 20 bases).
  3. **An upper bound on τ.** Two pieces. Supersets with more than R extras: a layer recursion needs the largest total
     addition odds over **all** bases of layer R (item 6 gives 21 bases). Models missing a truth, with any extras:
     nothing requested bounds their total mass; the deletion odds at 21 bases bound 21·s₀ models only.
  4. **For (b): ℓ.** The static ℓ = τ/min_{x∈G_r} π(x) needs the smallest posterior mass in G_r. The crude lower
     bound in SHELL.md is a factor (|S|+1)/[(2p − 1 − |S|)·√(n+1)] per added null, about 2.5·10⁻⁷ at n = 500,
     p = 10⁶, |S| = 10. So for r ≥ 1 this ℓ is 1 unless τ is far below 10⁻⁷. A first-exit bound for the actual
     proposal (SHELL.md "two ways to bound excursions") would be needed instead; nothing requested supplies it.
  5. For R ≥ 2: all of the above at bases with up to R − 1 extras (SHELL.md "scope of the pairs").

### 8.3 The static scan, truth-lattice-plus-shell route (W = Λ_R, margin-free form)

Here W = Λ_R = {A ∪ V : A ⊆ S₀, V ∩ S₀ = ∅, |V| ≤ R} ∩ Ω. The mark o_j(S) depends on S∖{j} only, so the marks on W are
addition odds at **bases** A ∪ V. What the static scan must give:

| needed | definition | from the current requests |
|---|---|---|
| **truth floor** a = min over truths j of a_j | a_j = min over A ⊆ S₀∖{j} and null sets V, \|V\| ≤ R, of σ(F(A ∪ V ∪ j) − F(A ∪ V)): the smallest mark of a missing truth | V = ∅: **complete**, item 2 on all 1024 subsets (512 bases per truth). \|V\| ≥ 1: not requested |
| **null ceiling** c = max over nulls k of c_k | c_k = max over A ⊆ S₀ and null sets V ∌ k, \|V\| ≤ R, of σ(F(A ∪ V ∪ k) − F(A ∪ V)): the largest mark of a null | V = ∅: the first entry of item 3's list is the maximum over all nulls, so it is **complete if item 3 is run on all 1024 subsets**; at 1M the request allows a restriction to \|A\| ≥ s₀ − 3 and the chains, which is then not enough. \|V\| ≥ 1: only at A = S₀ (items 5, 6) |
| **the shell** (R ≥ 1) | the two quantities above at the bases A ∪ V with 1 ≤ \|V\| ≤ R, for **every** null set V and every A | not requested for partial A. Needs a proved screening bound on how much a set of nulls can lower a truth's addition odds or raise another null's, uniformly over A ⊆ S₀ |
| **mass** τ | π{models with more than R extras}, any truth content | layer recursion as in §8.2 item 3, with the largest total addition odds over all bases A ∪ V of layer R, partial A included. Item 6 gives it at S₀ and 20 other bases |
| **the margin-free test** | with ε_j = max(β_j, τ): c_k + (1 − c_k)ε_k < 1/2 for every null and a_j(1 − ε_j) > 1/2 for every truth | β_j here is the share of pre-draw states with more than R extras: a sparsity count only (§8.4) |

- With R = 0 the posterior side is **fully delivered** by items 1–3 on all 1024 subsets. But τ is then the mass of every
  model with at least one extra, and the test needs π(Λ_0) > 1/2. For 903 the stored bound is Π(S₀|D) ≤ 0.294, so the
  proper subsets of S₀ would have to hold more than 0.206; item 1 settles this exactly (Σ_{A⊆S₀} e^{F(A)} against the
  stored list's lower bound on the normalising constant). CONJECTURE: it fails.
- The posterior condition of this route is the "cascade" hypothesis of ENG_REQUEST §1: from every partial model in
  Λ_R, every missing truth is favourable. A certified local maximum inside Λ_R that misses a truth refutes it.

**903 fails this route for R ≥ 2, already from stored data.** CHECKED-ON-DATA for the inputs; PROVED-SKETCH for the
step. I checked the Lead's argument against the record, ENGINE_MAP §5.3–5.5 and EVIDENCE §4; **it is right, with
three qualifications.**
- Record (`records/p1m_s1/L_p1e6_c903_snr1p5_perm_r01/eval.bin.json`, `fit.meta`): `mode_size` 4; `ls0`: `moves` 2,
  `termination` "no_improvement", `local_certified` true, `centre_F` −713.49, `returned_F` −696.60,
  `n_evaluated` 15,999,943; `selection.F_S0` −681.43.
- The search scores every flip and every swap of the centre and moves only to a strictly better neighbour
  (ENGINE_MAP §5.3). So at the returned model T*, for every missing truth j, F(T* ∪ j) ≤ F(T*), that is
  o_j(T*) ≤ 1/2 (the addition is feasible: |T*| ≤ 6 < K = 250).
- T* has at most 6 columns, so it misses at least 4 of the 10 truths. If T* ∈ Λ_R, then a_j ≤ 1/2 for a truth and
  A6 rules out both forms of (a).
- **Qualification 1: "at most 2 nulls" is not in the 903 record.** The record stores the size of the start mode, not
  its content, and not T*. It follows from START_MASS (`origin/dept/theory-smcthm` @ 159dc36d,
  `Theory_work/Dept/smcthm/inputs/START_MASS_2026-12-01.md`, table row for 903, line 19): the start mode has 4
  columns, misses 6 truths and adds 0 nulls. Each move adds at most one column, so T* holds at most 2 nulls and
  T* ∈ Λ_R for every R ≥ 2. Without START_MASS the record alone gives only R ≥ 6 (R ≥ 5 with qualification 3).
- **Qualification 2: the mark is ≤ 1/2, not < 1/2.** The certificate excludes a strictly better neighbour, not a
  tie. "≤ 1/2" is enough (A6).
- **Qualification 3, a sharpening.** A scan of a centre of size s scores (s + 1)p − s² neighbours (check: the final
  search at S₀, size 10, 0 moves, has `n_evaluated` 10,999,900 = 11p − 100). Then
  15,999,943 = 2·(5p − 16) + (6p − 25): three scans at sizes 4, 4, 5 or 4, 5, 4. So |T*| is 4 or 5 and T* misses
  **at least 5** truths. This reading of `n_evaluated` is my inference from the two counts.
- **Not decided by stored data:** R = 1 (it fails too if T* holds at most one null; the stored path would tell,
  request E2(a)) and R = 0 (by mass, above).
- The near-truth route is not touched by this: T* ∉ G_R for every R.

### 8.4 The logged re-run: what it delivers and what it does not

Requested (E3 items 1–7): one island (island 1) per data set; counts by (truths missed, nulls added) after every
round; ancestry; first entries; a sample of 200 particles' recorded marks; **item 6**: for every particle a flag "at
S₀ at some elementary step between the end of the bridge and the end of burn-in", and at the bridge end and at each
burn-in round end whether it holds every truth and how many nulls; **item 7** (Addendum B): for every particle and
every measured round, the largest number of nulls held and whether a truth was ever missing, over the elementary
steps of the round; for 903, all 16 islands.

- **Delivers.**
  - **β_j for part (a), both routes** (item 7). The share of (particle, round) pairs that left the region at any
    step is an upper bound on β_j for every j at once; the statement allows an upper bound. This holds only if the
    log of measured round h includes the state at the round's start: the first-drawn label's pre-draw state is the
    previous round's end state (the end of burn-in for h = 1). ENG_REQUEST item 7 now says so. Near-truth route: "more
    than R nulls, or a truth missing". Lattice route: "more than R nulls" only.
  - b for part (b), on the logged island, at the bridge end or at any burn-in round end, for r = 0..3 (item 6).
  - The visit share of part (c) (item 6), which the bound of (c) cannot use at these posterior masses (§6, scope).
- **Does not deliver.**
  1. **All islands, except for 903.** PIP-hat pools R′ islands (16 at 1M, 4 in S1/S2). A log of island 1 certifies
     island 1's own PIP vector only.
  2. The certificate is about the stored run only if the re-run reproduces it (`init_hash`, log Ẑ_r, and for 1M
     `output_hash`; ENG_REQUEST §0). With a fresh seed it is about the re-run.
  3. Item 7 names R = 2, 3, 5. The recorded maximum gives every R; if only three indicators are stored, R = 1 is lost.

### 8.5 Worked thresholds for 903 (p = 10⁶, n = 500, 16 islands × 2,500 particles, H = 4)

CHECKED-ON-DATA for the stored numbers (`L_p1e6_c903_snr1p5_perm_r01/eval.bin.json`, `pip.eq`; SHELL.md "decision
threshold"); the arithmetic was recomputed here and again by the API check.
- Stored: min true PIP 0.99697, max null PIP 0.19686. **Empirical signed margin 0.3031** (= 0.5 − 0.19686).
- **M = 40,000.** At 95%: t = √(log(2p/0.05)/(2M)) = **0.0148** (0.014792). For one island alone (2,500 particles):
  t = 0.0592.
- **Part (b), pooled, with R-b1:** needs b + (1 − b)u + 0.0148 < 0.3031, that is b + (1 − b)u < 0.2883. This
  certifies MPM = MPM-hat.

  | b | 0 | 0.02 | 0.05 | 0.10 | 0.20 |
  |---|---|---|---|---|---|
  | u must be below | 0.288 | 0.274 | 0.251 | 0.209 | 0.110 |

  SHELL's example: with a certified margin of only 0.28 and b = 0.05, u < 0.2265; max ω_j ≤ 0.16 and max(ℓ, τ) ≤ 0.04
  give u ≤ 0.1936 and radius 0.2487.
- **Part (a), uniform form with the empirical margin:** needs ω_j + (1 − ω_j)·max(β_j, τ) < 0.3031 for every j (no t).

  | max ω_j | 0.05 | 0.10 | 0.16 | 0.20 | 0.25 | 0.30 |
  |---|---|---|---|---|---|---|
  | max(β_j, τ) must be below | 0.266 | 0.226 | 0.170 | 0.129 | 0.071 | 0.004 |

- **Part (a), margin-free form:** for every null, c_j + (1 − c_j)·max(β_j, τ) < 1/2; for every truth,
  a_j·(1 − max(β_j, τ)) > 1/2. Example: nulls with marks at most 0.35 on W and max(β, τ) ≤ 0.23; truths with marks at
  least 0.90 and max(β, τ) < 0.44.
- **What the record has.** None of τ, ω_j, a_j, c_j, ℓ, β_j, b is stored. The stored upper bound on Π(S₀|D) is 0.294,
  and the stored list puts between 0.26% and 2.6% of its weight on models missing a truth (EVIDENCE §2, §5, row 3).
  So W must go well beyond S₀ itself (at least 70% of the posterior mass is on other models), and τ is at least the
  true mass of the models missing a truth. Whether the marks of the strongest nulls stay below 1/2 on such a W is
  what the scan has to show.

### 8.6 Order of the check and its three outcomes

1. Necessary conditions first (A6): any mark on the wrong side of 1/2 on the intended W, or π(W) ≤ 1/2 → **refuted**
   for that W. For 903 this already removes Λ_R with R ≥ 2 and G_0.
2. Static scan as requested → **refuted** (step 1 on the delivered marks, or a strong null pair), or plug-in values of
   a, c, ω that look compatible with §8.5.
3. If compatible: the extra static bounds (§8.2 items 1–3, or the shell and mass rows of §8.3) → proved a_j, c_j, τ.
4. Logged re-run with item 7 → β_j (and b).
5. Apply the margin-free form. Outcomes: **certified** (all inputs proved and the test holds); **refuted** (steps 1,
   2); **undecided** (plug-in values compatible, bounds for the omitted columns or for τ not available).
   With the requests as they stand, including Addenda A and B, a certificate is possible only where the screening
   and mass bounds of step 3 can be proved from the delivered numbers; otherwise the best outcome is "undecided".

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
| (a), A1–A6 | 1 | none | none | nothing else |
| (b) | 1 (B1–B4), 2 (B5–B7) | none (Hoeffding is in Mathlib) | MH and Gibbs kernels in-house | (a)'s lemmas; §2; the product measure as the model (IC-3) |
| (c) | 1 (C1–C4), 2 (C5, C7, C11), 3 inherited (C6, C9, C12) | none of its own | sequences of probability spaces: use ε–n statements | §2; Thm S(b) as an imported interface; no product measure needed |
| O1–O3 | — | — | no Gaussian concentration inequality in Mathlib | paper-only (recommended) |

Stays in words in every part: IC-1 to IC-4, the three branches (C0), the ledger (C10), and the transfer from the
potential run to the reported outputs (Lemma PC; B8). The Lean statements are about the potential run of the ideal
model.

Proposed order after GO (not now): (i) part (a); (ii) the four kernels, detailed balance, prefix invariance,
domination; (iii) B1–B4; (iv) product law and Hoeffding, B5–B7; (v) C1–C5; (vi) the assembly of (c), parametric in
(H-visit) and Thm S(b). Steps (i)–(iii) and (v) are tier 1 or need Markov's inequality only.

A total-variation distance for probability measures on a finite type was not found in Mathlib. The statement does
not need it.

---

## 10. Dependencies, in one picture

    (a):  A1 mark identity ─┐
          A2 mixed average ─┼─► A3 interval distance ─► bound ─► A4 / A5 decision     [IC-1 only]
                            └─► A6 necessary sign condition (data check)

    (b):  §2 kernels ─► B1 domination ─► B2, B3 ─► B4 pooled mean ─────┐
          IC-3 product law ─► B5 ─► B6 Hoeffding (2.6) ───────────────┴─► bound ─► B7   [IC-1..IC-4]
                                                         Lemma PC ─► B8 (reported outputs)

    (c):  C0 whole-space definitions (three branches; potential run)
          §2 kernels ─► C1 hit decomposition, C2 exit, C3 marks at z ─► C4 one path ─► C5 display ─┐
          (H-visit): E b_n → 0 ───────────────────────────────────────────────────────────────────┼─► C7 ─► C8 (MPM)
          Thm S(b), locked ─► C6 (ρ_n → 0), C9 (unique mode), C12 (exact branch) ─────────────────┘   C10 (HPM, on {b_n < 1})
          Lemma PC ─► transfer to {completed}                C11 uniform version      [IC-1, IC-2; no IC-3]

    Not on any proof path: O1–O3 (supplement; non-implication from A1–A7′).

---

## 11. Open items and flags for the Lead

1. **Resolved by the Lead (rev 2):** PHASE1.md no longer carries the withdrawn meta-claim.
2. **Resolved by the Lead (rev 2):** the STATEMENT header now points to the API results on origin/main and to
   `REVISION_R2.md` on this branch.
3. **903 and the lattice route** (§8.3): the argument holds for R ≥ 2, with the three qualifications there. The
   "at most 2 nulls" step rests on START_MASS, not on the 903 record.
4. **Lemma PC covers the production core (v3).** For the 1M engine the statement "completed implies reported =
   potential" is not locked. ENGINE_MAP has the pieces (the merge refuses to pool a subset of islands, §4.3; thread
   and restart invariance, §7.4), but no one has written the comparison. Until then the transfer to reported
   outputs at 1M is CODE-supported, not locked.
5. **b_n := 1 on calibration failure** makes (H-visit) slightly stronger than the proof needs (it then also asserts
   that the calibration fails with probability → 0). The proof works with any value there, since {completed}
   excludes the case. A matter of presentation.
6. **Remark 3, W = Ω:** when K < p_ret the cap convention gives a_j = 0 for every j on W = Ω, so the posterior-only
   form needs W = Ω without the cap layer (§4). One clause in the remark would fix it.
7. **(b): W can be chosen after the run** (§5). The statement says so for (a) only.
8. **The requests after Addenda A and B.** Still missing for a certificate: screening bounds for the omitted columns
   and bases, a bound on the mass of the models missing a truth (§8.2 items 1–3), the shell and mass at partial
   models for the lattice route (§8.3), and the other islands for every data set except 903 (§8.4).
9. **The static ℓ of (b) is vacuous at p = 10⁶ for r ≥ 1** unless τ is far below 10⁻⁷ (§8.2 item 4). Part (a) is the
   practical route for stored runs.
10. **Not every stored success can be certified by a region around the truth.** S2_070 rep 1 (a success) has min true
    PIP 0.564, so margin 0.064, and at most 59% of its stored list weight is on supersets of S₀ (EVIDENCE §2, §5,
    row 18). CHECKED-ON-DATA for the numbers; the conclusion assumes the list weights are close to the posterior.
    S1_07 rep 1 has a null with PIP 0.301 (margin 0.199).
11. **Part (c) is vacuous at finite n on all stored data** (§6, scope); the statement says so in Remark 5.
12. **Implementation clause.** IC-3 rests on code reading; IC-4 on reading plus tests at p ≤ 300; IC-1 on one tested
    fixture.
13. **Boucheron–Lugosi–Massart, Theorem 5.6**: printed-edition numbering unchecked (owner fetch requested). Needed
    only for O1.
14. **O1–O3 use several Gaussian facts without a source** (§7).
15. What I derived or re-derived: A3–A6; the bound of (b) from B1–B6 and the note on what may be chosen after the run;
    R-b2; C0, C1, C4, C5, C7, C10–C12; the arithmetic of §8.5; the 903 check of §8.3. I did not re-derive O1–O3 or the
    non-vacuity example of SHELL.md (the API check recomputed that example).
16. Resolved since the first version: the margin-free rule is in the statement; in-round occupancy and the 903
    islands are requested (Addendum B); the Hoeffding reference in `astra/OBSTRUCTIONS.md` and `astra/HARD_STEPS.md`
    was corrected by the Lead.

---

## 12. Changes in rev 2 (by item of the Lead's request)

1. **IC.** Renumbered to IC-1..IC-4 as in the statement; the product law is now a clause (IC-3) and IC-4 asks for the
   joint law; table of which part uses which (§3). Old IC-5 withdrawn.
2. **Potential run.** New paragraph in §1 with Lemma PC and the rule P(completed ∩ event); B8 in (b); the exact
   branch as C12.
3. **(c).** Settings sequence with B_n ≤ B̄; visit at elementary-step resolution, endpoint included; b_n on the whole
   space (C0); conclusion as P(completed ∩ wrong) → 0 (C7, C10); display in endpoint form (C5), indicator form as a
   remark that needs IC-3; uniform version (C11); claim restricted to the assumed sequence; C10 now uses {b_n < 1}.
4. **(a)/(b).** "m_z > 0 implies MPM = z"; G_r ∩ Ω; what is fixed in advance and what may be chosen after the run; the
   general ℓ depends on q, graph, L, H; no proof-domain hypothesis; margin-free form as A5.
5. **Meta-claim.** Withdrawn and replaced by the non-implication statement with the O2 scope and the open item for
   the shipped method (§7); Remark 3's three ways to use (a) (§4); the table of candidates reworded.
6. **Data check.** New §8.3 for the lattice route (truth floor, null ceiling, shell, mass, margin-free test) and the
   903 check; A6 as the first step of the check; §8.2 and §8.4 updated for Addendum B.
