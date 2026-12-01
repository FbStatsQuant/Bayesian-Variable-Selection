# THM5 F4 (partial) — Proof plan for Theorem 5 (THM5-Fable, 2026-12-01)

Phase 1 document: objects, statements to prove, the order of the steps and what each step needs. It contains no full
proof and no Lean code, and it changes no locked statement. PHASE1.md and STATEMENT.tex are not written; the Lead
writes the statement.

**What is fixed and what is not.**
- Fixed (§§1–4, §6, §7): the objects, the finite space and the kernels, the finite-data inheritance (Astra's H1–H3),
  the product law with the implementation clause (H2), the occupancy proposition (D11/H8), the Lean needs.
- **Not fixed (§5): the hypothesis that controls the burn-in miss probability.** It is one named slot. Its current
  filling is **(H-visit)**: the share of particles that never visit S₀ between the bridge end and the end of burn-in
  tends to 0. The exact wording waits for an owner decision. §5.1 gives the interface, so the slot can be replaced
  without touching §§1–4.
- **Referenced as slots (§5.2):** three obstruction propositions O1–O3 that Astra is writing
  (`astra/OBSTRUCTIONS.md`, not on origin yet).
- History of the slot on 2026-12-01: (R*) → (H-bridge) with G_m and a local-repair lemma → (H-visit). The first two
  are refuted inside the locked class (§5.2).

**Sources.** Mathematics: Astra's files on `origin/dept/theory-thm5-astra` @ c7e9fa4c (`DERIVATION.md` D1–D11,
`HARD_STEPS.md` H1–H9, `HIGHDIM.md`, `FIXEDQ.md`, `LOCAL.md`); the Lead's log on `origin/dept/theory-thm5` @ a4ada720. Engine facts: `ENGINE_MAP.md` (this branch). Data: `EVIDENCE.md`.
Citations: `CITATIONS.md`. Locked results: cited by path and line; the lines were checked (CITATIONS §3).

**Claim labels.** PROVED-SKETCH = a short argument exists (Astra's, the Lead's re-derivation, or given here) and no
gap is known; it is not a full proof. CHECKED-ON-DATA = read from a stored record. CODE = read in the engine source.
CONJECTURE = not established. PENDING = waits for a file or a decision.

---

## 1. Objects

**1.1 Data and state space.** Fix a data set D = (X, y) after the engine's preprocessing, with p retained columns.
- Ω = {S ⊆ [p] : |S| ≤ K}, K = min(p, ⌊n/2⌋) (ENGINE_MAP §1.2). Ω is finite.
- π(S) = Π(S | D) ∝ ϖ(|S|) m(S) on Ω, the coded posterior (ENGINE_MAP §1.3–1.5). π(S) > 0 for every S ∈ Ω.
- z = S₀, the true model. The finite statements assume z ∈ Ω (S₀ retained and |S₀| ≤ K). Otherwise they say nothing.
- π_j = Σ_{S∋j} π(S), the exact PIP. ρ = (1 − π(z))/π(z). w = max_j |π_j − 1{j ∈ z}|. Note w ≤ 1 − π(z).

**1.2 The terminal phase.** After the last bridge stage every particle runs L burn-in rounds and H = Hm measured
rounds of the same round kernel at φ = 1, with no reweighting and no resampling (ENGINE_MAP §4.1).
- M = R′·N particles in total (R′ final islands, N particles each). x = (x₁, …, x_M) ∈ Ω^M are the **bridge
  endpoints**: the states at the start of the first burn-in round.
- Shipped values: L = max(4, ⌈log₂(n+1)⌉) (9 at n = 500), H = 4, B ≤ 16 (ENGINE_MAP §6). The finite statements hold for
  every L ≥ 0, H ≥ 1, M ≥ 1, B ≥ 0.

**1.3 Outputs.**
- Mark. When particle i reaches Gibbs label j in measured round h, with state S just before the step, the engine
  records o_j(S) = π(S ∪ j)/[π(S ∪ j) + π(S ∖ j)] if S ∪ {j} ∈ Ω, and 0 otherwise (ENGINE_MAP §2.1, §4.2).
- Y_ij = (1/H) Σ_h o_j(state of particle i before label j in round h) ∈ [0, 1].
- PIP-hat_j = (1/M) Σ_i Y_ij (equal weights). MPM-hat = {j : PIP-hat_j > 1/2}.
- HPM-hat = the maximiser of F over all models scored during the fit, with a fixed tie rule (ENGINE_MAP §5). The
  scored set contains every state a final-island particle occupies and every proposal it evaluates.

**1.4 What the theorem conditions on.** The data D; the settings fixed before the final islands start (grid, tier,
start-law tables, neighbour graph, N, R′, L, H, B); and the endpoints x. The finite statements hold for **every**
x ∈ Ω^M. The start law, the grid, N and the bridge act only through x.

---

## 2. The finite space and the kernels

All statements in this section are for a fixed data set and exact scores. Each is PROVED-SKETCH (ENGINE_MAP §2;
Astra H1). They are finite sums.

| id | object | definition | property to prove |
|---|---|---|---|
| K-G | Gibbs kernel G_j, j ∈ [p] | resample the bit of j given the other bits; if S ∪ {j} ∉ Ω (that is, j ∉ S and \|S\| = K) stay at S | π-reversible; mark identity (G_j 1{j ∈ ·})(S) = o_j(S) |
| K-U | uniform swap U | if 0 < \|S\| < p: j uniform in S, l uniform in [p]∖S, propose S − j + l, accept with min{1, π(S′)/π(S)} | π-reversible (symmetric proposal) |
| K-N | neighbour swap N (used B times per round) | j uniform in S, l uniform in N(j)∖S, accept with min{1, [π(S′)/π(S)]·\|N(j)∖S\|/\|N(l)∖S′\|}; N is a symmetric graph | π-reversible (Hastings ratio) |
| K-I | independence step I_q | S′ ∼ q, accept with min{1, π(S′)q(S)/[π(S)q(S′)]}; q is a law on Ω fixed before the round | π-reversible for every q |
| K-R | round R | a uniformly random order σ of the m = p + B + 2 labels (p Gibbs, 1 U, B copies of N, 1 I), applied in that order | π-invariant; and K-P below |

- **K-P (prefix invariance).** For every fixed order σ and every position t ≤ m, the product of the first t kernels
  preserves π. So if a round starts in π, the state just before any label, at any position, has law π. This is
  what makes the mark unbiased at its random position inside the round. A lemma about the full round only is not
  enough (Astra H1).
- **K-M (mark identity under π).** If the state before label j has law π, the expected mark is π_j. With the cap:
  the mark is 0 where the addition is infeasible, and the identity still holds because G_j is the exact conditional
  of π on Ω.
- **K-D (domination).** If a measure μ on Ω satisfies μ ≤ c·π pointwise and P is π-invariant, then μP ≤ c·π. In
  particular δ_z ≤ π/π(z), and this survives every later kernel.
- **K-E (exit from z).** For a π-reversible kernel P, Σ_{y≠z} P(z, y) ≤ Σ_{y≠z} π(y)/π(z) = ρ. For the p Gibbs
  labels together, the sum of the flip probabilities from z is at most ρ, because the one-bit neighbours of z are
  distinct states.
- In the engine q = π₀, the block start law (ENGINE_MAP §1.6, §2.4). The plan never uses π₀(S₀), full support of q,
  irreducibility or aperiodicity. q enters only as "some law fixed before the round".

Remark on the engine's independence step. The code accepts with min{1, exp(d(S′) − d(S))} at φ = 1, which is the
ratio in K-I with q = π₀ (ENGINE_MAP §2.4). CODE + PROVED-SKETCH.

---

## 3. Finite-data inheritance (architecture part (a); Astra D1–D3, H1, H3)

No assumption beyond z ∈ Ω and the implementation clause of §4. Everything is conditional on (D, settings, x).

**3.1 The miss probabilities.** For particle i let d_i be an upper bound on the probability that its path does not
visit z between the endpoint x_i (included) and the end of the last burn-in round. Let d̄ = (1/M) Σ_i d_i.
d_i = 0 if x_i = z. d_i = 1 is always allowed. This section takes d̄ as given. The hypothesis (H-visit) of §5 says
that d̄ is small; nothing in this plan proves it.

**3.2 Statements.**

- **(F1) Expected sup error, no dimension factor.** PROVED-SKETCH (Astra D3, H3; re-derived by the Lead).

      E[ ‖PIP-hat − 1_z‖_∞ | D, x ] ≤ d̄ + (1 − d̄)·min{1, (B + 5)ρ}.

  It holds for every M ≥ 1 and H ≥ 1. It does not involve p, M or H.
- **(F2) Concentration around the conditional mean.** PROVED-SKETCH (Astra H2). For every t > 0,

      P( max_j |PIP-hat_j − E[PIP-hat_j | D, x]| ≥ t | D, x ) ≤ 2p·exp(−2Mt²).

  One-sided, for the error toward the wrong bit: p·exp(−2Mt²).
- **(F3) Relative to the exact PIPs, through a hit.** PROVED-SKETCH (Astra D2). With v = min{1, w/π(z)},

      P( ‖PIP-hat − PIP‖_∞ > d̄ + (1 − d̄)v + t | D, x ) ≤ 2p·exp(−2Mt²),
      P( ‖PIP-hat − 1_z‖_∞ > d̄ + (1 − d̄)v + t | D, x ) ≤ p·exp(−2Mt²).

- **(F4) Relative to the exact PIPs, through total variation.** PROVED-SKETCH (Astra D1). If at most a share b of
  the endpoints is outside a set G ⊆ Ω and sup_{x∈G} ‖R^L(x, ·) − π‖_TV ≤ u, then

      P( ‖PIP-hat − PIP‖_∞ > b + (1 − b)u + t | D, x ) ≤ 2p·exp(−2Mt²).

  This is the version that fits the stored successes, where Π(S₀|D) is far from 1 (EVIDENCE §8.3). It needs a
  mixing input u that this plan does not supply. It is recorded, not used by §5.
- **(F5) HPM.** PROVED-SKETCH (Astra D2, H3; ENGINE_MAP §5.5 D-a). If z is the unique maximiser of F on Ω, then

      P( HPM-hat ≠ z | D, x ) ≤ Π_i d_i.

  π(z) > 1/2 implies that z is the unique maximiser.

**3.3 Steps for (F1), in order.**

1. Fix the orders of all L + H rounds of one particle. The path is then driven by a fixed sequence of
   (L + H)·m kernels, each π-invariant (K-G to K-I). [§2]
2. **Hit decomposition without conditioning.** Let ν_t be the sub-probability law of the state at elementary time
   t on the event "z not visited up to t" and η_t the law on the complement. Then law_t = ν_t + η_t, the total mass
   of ν_t is P(no visit up to t), and by K-D and induction on t, η_t ≤ P(visit up to t)·π/π(z).
   PROVED-SKETCH (this formulation is mine; it gives the same bound as Astra's conditioning on the first-hit prefix
   and avoids conditional laws, which helps the formalisation).
3. Let h = P(visit by the end of burn-in) for these orders. At the start of a measured round,
   P(state ≠ z) ≤ (1 − h) + hρ. [step 2]
4. From z, the probability of leaving z during one round is at most ρ (all Gibbs labels) + (B + 2)ρ (the U, N and I
   labels) = (B + 3)ρ. [K-E] The event "at z" is inside the event "visited", so this term carries the factor h.
5. If the particle starts the round at z and does not leave, every recorded mark is o_j(z), and
   |o_j(z) − 1{j ∈ z}| ≤ π(z △ j)/π(z) ≤ ρ for every j, with value 0 when the addition is infeasible.
6. So for one measured round, E[sup_j |mark_j − 1{j∈z}|] ≤ (1 − h) + h·min{1, (B + 5)ρ}. The supremum over j is
   inside the expectation: steps 3–5 bound events of the whole round, not one coordinate at a time.
7. Average over the orders (the bound is affine in h), then use 1 − h ≤ d_i and that the bound is increasing in the
   miss probability. Average over the H rounds and the M particles with the convexity of the sup norm.
   No independence between particles is used in (F1).

**3.4 Steps for (F2)–(F4).**
1. Product law of the M terminal paths given (D, settings, x). [§4]
2. Y_ij ∈ [0, 1], so Hoeffding's inequality applies to Σ_i Y_ij for each j (CITATIONS C4: Hoeffding 1963,
   Theorem 2, with aᵢ = 0, bᵢ = 1; equation number (2.6) in the journal version, pending the independent checker).
   Both tails and a union bound over the p coordinates give (F2). The H marks of one path may be dependent, and so
   may the coordinates.
3. (F3): by step 2 of §3.3 and K-M, the expected wrong mark of path i in any measured round is at most
   d_i + (1 − d_i)·w/π(z); it is also at most 1. The exact wrong marginal w is at most v. Both lie in
   [0, d̄ + (1 − d̄)v], so (F2) gives the radius.
4. (F4): K-P and K-M give E_π[Y_ij] = π_j. The map from the state at the end of burn-in to E[Y_ij | that state] is a
   function with values in [0, 1], so |E[Y_ij | x_i] − π_j| ≤ ‖R^L(x_i, ·) − π‖_TV (TV = half the L¹ distance).

**3.5 Steps for (F5).**
1. A visit to z means z was scored: an endpoint was scored when it was drawn or proposed earlier, and a state reached
   by an accepted move was scored as a proposal. In the label-major kernel a Gibbs alternative is passed to the HPM
   ledger when its F is at least the running best (`src/island/island_lm.h:479`), which always holds for the unique
   maximiser. CODE.
2. The M paths are independent given x [§4], so P(no path visits z) ≤ Π_i d_i.
3. F(HPM-hat) ≥ F(S) for every scored S (ENGINE_MAP §5.5 D-a), and z is the unique maximiser.
4. Discoveries outside the final islands (block tables, calibration stores, LS0) can only help: the HPM ledger covers
   the whole fit (ENGINE_MAP §5.2). (F5) does not use them. The HPM clause of §5.1 allows them as an alternative.

**3.6 What (F1) does and does not say on the stored data.** CHECKED-ON-DATA (EVIDENCE §8.3): in all 17 successes
Π(S₀|D) ≤ 0.62, so ρ ≥ 0.6 and min{1, (B+5)ρ} = 1. (F1) is then the trivial bound 1. (F1) is an asymptotic tool for
the regime Π(S₀|D) → 1 of Thm 2(b). It does not explain the finite-n successes; (F4) and §6 are the statements of
that kind, and both need inputs that are not stored.

---

## 4. Product law and the implementation clause (Astra H2)

**4.1 The mathematical object.** For x ∈ Ω let P_x be the law of one terminal path started at x: the L + H
independent uniform orders, and the states at every elementary position, generated by the kernels of §2. Define the
terminal law given the endpoints as the **product** ⊗_i P_{x_i}.

- **(P1)** Under ⊗_i P_{x_i}, the vectors (Y_i1, …, Y_ip), i = 1..M, are independent, each a function of path i.
  Immediate from the definition. Shared ancestors (x_i = x_k) do not matter.
- **(P2)** The joint law of (bridge, terminal paths) is the bridge law of x composed with the kernel x ↦ ⊗_i P_{x_i}.
  Every bound of §3 is proved pointwise in x and then integrated. No regular conditional probability is needed.

**4.2 The implementation clause.** The theorem is about the object of §4.1. It applies to a run of the engine under
the following clause, which the statement must carry in words.

| id | clause | what backs it | status |
|---|---|---|---|
| IC-1 | **Ideal uniforms.** The pseudo-random numbers behave as independent U(0,1) draws. | Convention M-1 (ENGINE_MAP header, §7). Philox4x32-10 (v4), xoshiro256** (v3). | assumption; not provable |
| IC-2 | **Exact scores.** Every acceptance and every comparison of F uses the exact real value of the coded score. | Convention M-2. v4 uses class-A arithmetic for Gibbs additions: equal to the coded score in exact arithmetic (ENGINE_MAP §8.1, by reading); floating-point gap tested ≤ 1e-9 relative on one fixture. | assumption; the gap is measured, not bounded |
| IC-3 | **Conformance.** Each particle's terminal update is the reference round of §2 applied to that particle's state with that particle's own uniforms. | v3: the round is coded particle by particle (ENGINE_MAP §2.5). v4 label-major kernel: read in full; same function of the same addressed uniforms (ENGINE_MAP §7.4.2); T3 tests and golden tests against v3 (§7.4.3). | CODE + tested at p ≤ 300; no stored comparison with the reference above p = 300 (§7.4.4) |
| IC-4 | **Settings frozen.** Grid, tier, start-law tables, neighbour graph and budgets are fixed before any final-island uniform is used. | v3: calibration uses streams 0–9, final islands 10–13. v4: calibration and final islands differ in the address field `role` (ENGINE_MAP §7.1–7.3). | CODE |
| IC-5 | **Completed fit.** The statement concerns a fit that runs to completion. The probability of a numerical failure or a resource stop is not part of the bounds and is not conditioned on. | Astra DERIVATION (scope paragraph). | convention |

**4.3 From the clause to the product law.** PROVED-SKETCH.
- **v4.** Under IC-3 the terminal path of particle i in island r is a function Φ(x_i, U_i) of its endpoint and of the
  uniforms U_i at addresses (island r; phase BURN or MEASURED; particle i). These address sets are disjoint for
  different (r, i), and disjoint from every address used by the bridge, the initial draws, the resampling and the
  calibration (ENGINE_MAP §7.2, §7.4.2). The endpoints are functions of the data and of those other uniforms. Under
  IC-1 the families U_i are independent of each other and of (settings, x). Hence the conditional law of the paths
  given (D, settings, x) is ⊗_i P_{x_i}.
- **v3.** One serial stream per island: the particles of a round are updated one after the other, and each elementary
  step consumes the next draws of the stream. The number of draws a step consumes depends on the state. Under IC-1,
  given everything generated so far, the next step has the law of its kernel. By induction over the steps in the
  order of execution, the joint law of the M paths given (D, settings, x) is ⊗_i P_{x_i}, because the kernel applied
  to particle i depends on particle i's state only. This is the standard construction of a chain from an i.i.d.
  sequence read sequentially.
- For the formal proof the engine layer is not modelled. The object of §4.1 is the definition, and IC-1 to IC-5 are
  the stated link to the code.

**4.4 What can break the product law, and why it does not here.** CODE (ENGINE_MAP §7.4.2).
- Shared score buffers and Gram rows in the label-major kernel: functions of the support and the data.
- Stores, ledgers and their cut-offs: outputs. They do not enter any acceptance decision.
- Resampling: none in the terminal phase.
- A procedure that chooses among several final outputs after looking at their marks would need a simultaneous bound.
  The engines do not do this: the tier is frozen by calibration (IC-4).

---

## 5. Asymptotic assembly (architecture part (b); Astra H9) — with the open slot

**5.1 Interface of the slot.** The assembly uses the burn-in only through two consequences:

- **(S1)** d̄_n → 0 in probability (for PIP-hat and MPM-hat), where d̄_n is the mean over the M particles of the
  exact miss probabilities d_{n,i} = P_{x_i}(the path does not visit z by the end of burn-in);
- **(S2)** P(z is scored during the fit) → 1 (for HPM-hat; implied by (S1), see §5.3 step 5).

Probability is over the data and the algorithm. Any hypothesis that delivers (S1) and (S2) can be put in the slot.
Nothing else in §§1–4 or §5.3 changes.

> ### SLOT (H-visit) — current filling (Lead, 2026-12-01, after Astra's LOCAL.md); exact wording PENDING (owner)
>
> **Definition.** For particle i let V_i = 1 if its path is at z at some elementary time between the bridge end
> (the endpoint x_i itself counts) and the end of burn-in round L, and V_i = 0 otherwise. Let
> b̂ = 1 − (1/M) Σ_i V_i, the **realised share of particles that never visit S₀** in that window.
>
> **(H-visit).** b̂_n → 0 in probability.
>
> **At finite n** b̂ is a number that a logged run can measure (in a simulation, where S₀ is known).
>
> **Two facts that connect the slot to §3.** Both PROVED-SKETCH.
> - **(V1) Realised share and miss probabilities are the same hypothesis.** E[b̂ | D, x] = d̄ with the exact miss
>   probabilities, and b̂ ∈ [0, 1]. For variables in [0, 1], convergence to 0 in probability and convergence of
>   the mean to 0 are the same. So b̂_n → 0 in probability ⟺ E b̂_n → 0 ⟺ d̄_n → 0 in probability. (H-visit) is
>   therefore exactly (S1). No independence is used. The hypothesis can be stated on the realised paths (what a run
>   logs) or on the endpoint law (what the proof uses).
> - **(V2) Bound given the realised visits** (the form in the Lead's message; Astra D3).
>
>       E[ ‖PIP-hat − 1_z‖_∞ | D, x, V ] ≤ b̂ + (1 − b̂)·min{1, (B + 5)ρ}.
>
>   Reason: by §3.3 step 2, on the event V_i = 1 the law of the state at the start of every measured round is at most
>   π/π(z) times P(V_i = 1). So a visiting particle has the bound min{1, (B+5)ρ} of §3.3 steps 3–6, and a
>   non-visiting particle is charged 1. Taking the expectation over V gives (F1) with d̄ = E[b̂ | D, x]. The formal
>   proof should use (F1), which needs no conditioning.
>
> **What the terminal part needs under (H-visit).** Only the locked hypotheses of Thm 2(b), through ρ_n → 0. No
> repair lemma, no mixing, no condition on q, no condition on the endpoints beyond (H-visit) itself.
>
> **HPM clause.** If z is the unique maximiser of F: HPM-hat = z whenever z is scored at any time in the fit
> (ENGINE_MAP §5.5 D-a). A visit by one final-island particle scores z, so P(HPM-hat ≠ z | D, x) ≤ Π_i d_i (F5).
> A score of z in the calibration pilot or on the LS0 path also suffices (ENGINE_MAP §5.2 items 2 and 5). On 903 the
> HPM was first scored in the calibration pilot (CHECKED-ON-DATA, EVIDENCE §4 row 3). A score of z alone does not
> show that z is the mode; that comes from Thm 2(b).
>
> **Status and honest reading.**
> - (H-visit) is a hypothesis on the **algorithm's paths** jointly with the data. It is not a condition on the design
>   or the posterior. As a statement it is invariant under relabelling the columns; whether it holds for a fit can
>   depend on the column order (through π₀), on N and on the grid.
> - It is close to the conclusion: it assumes that almost every particle finds S₀ once before measurement starts. What
>   the theorem adds is that one visit is enough: after it the particle stays or returns (domination, K-D), its marks
>   are right for all p coordinates at once, and the outputs are exact, for any M ≥ 1 and H ≥ 1 and with no factor in
>   p. For the HPM the clause is almost a restatement ("S₀ is scored and is the mode"). The statement and the paper
>   text should present it as "discovery is assumed and measured; retention and reporting are proved".
> - It is **not checked on any stored record.** The per-particle visit flag is not stored. ENG_REQUEST E3 item 1
>   records the count of particles at S₀ at round ends only; the largest such count over the burn-in round ends,
>   divided by N, is a lower bound for 1 − b̂ on that island. To measure b̂ itself the logged run needs one flag per
>   particle: "was at S₀ at some elementary step from the bridge end to the end of burn-in". **Flag for the Lead.**
> - On real data S₀ is unknown, so b̂ cannot be measured there.
> - Sufficient conditions for (H-visit) from design or posterior quantities: **none known** (Astra LOCAL.md, last
>   paragraph: CONJECTURE that a design-based delivery result is possible; no ingredient is available). This is the
>   place where they would go.

**5.2 Obstruction propositions (slots; Astra is writing `astra/OBSTRUCTIONS.md`, not on origin yet).** They are not
steps of the proof of Theorem 5. They say why the hypothesis is on the paths and has the m = 0 form. PENDING: exact
statements and supplement-ready proofs. Naming: these are the Lead's O1–O3; the occupancy statements of §6 are
called (Occ1), (Occ2) to keep the two apart.

| slot | content (from the sources) | where the sketch is | status | external source it needs |
|---|---|---|---|---|
| **O1, barrier** | Independent Gaussian columns, p = ⌈n^α⌉, any α > 1 (inside the locked class): with probability tending to 1 a data-selected set C of about c·n/log n nulls gives a basin around S₀ ∪ C whose one-move boundary has posterior mass ≤ e^{−ξn} relative to π(S₀ ∪ C). With a fixed proposal that is a point mass in the basin, the exit probability over L rounds is ≤ L(p+B+2)e^{−ξn}. So "repair from every capped state, worst case over fixed proposals" (R*) fails. | FIXEDQ.md | PROVED-SKETCH (Astra); not re-derived by me | Boucheron, Lugosi and Massart (2013), Theorem 5.6 (CITATIONS C10; NOT VERIFIED by me) |
| **O2, two-null trap** | A Gaussian block design (blocks of 17, population eigenvalues ≥ 3/16) inside the locked class: two nulls j, k that fit opposite noise extremes make Y = S₀ ∪ {j, k} hold through burn-in and measurement with probability tending to 1, for every fixed proposal including none. From X = S₀ ∪ {a} ∈ G_1 the miss probability is at least 1/[2(B+3)] − o(1) for a data-chosen two-point proposal. So delivery to G_m with m ≥ 1 is not enough; m = 0 needs nothing extra. | LOCAL.md | PROVED-SKETCH (Astra); not re-derived by me | none stated in LOCAL.md (Gaussian maxima and tail facts are used without a source; to be settled in OBSTRUCTIONS.md) |
| **O3, R-mark failure** | Independent Gaussian columns, α > 1, K = ⌊n/2⌋: a superset of S₀ of size about n^{2/3} has a null with inclusion odds ≥ n^{1/6}; and the history-adaptive relaxation (H4) gives q_L → 0 for every locked design with α > e/2. So conditions asking for favourable marks on all capped supports fail. | HIGHDIM.md | PROVED-SKETCH (Astra); not re-derived by me | to be stated in OBSTRUCTIONS.md |

Remark on O2, for the wording. The G_1 failure uses a proposal chosen after seeing the data (a consequence of the
supremum over q). The G_2 failure does not use the independence step at all. With the engine's own π₀ the particle
could still leave Y through the independence step if π₀ proposes S₀ often enough, which is the π₀(S₀) route that is
out. PROVED-SKETCH (LOCAL.md, "First departure from Y").

**Fillings that were tried and are out** (kept so that they are not proposed again).

| candidate | what it asked | why it is out | source |
|---|---|---|---|
| (R) / q_a recursion | repair from every capped state, with a history-adaptive relaxation | O3 | HIGHDIM.md |
| R-mark + LS0 | favourable signed marks on all capped supports | O3; fails on 903 (the LS0 return is a certified local maximum 15.17 below F(S₀)) | HIGHDIM.md; DERIVATION D8 |
| (R*) | worst case over fixed proposals q and all capped starts of the burn-in miss probability → 0 | O1 | FIXEDQ.md |
| minorisation q ≥ ε_n·π | the proposal covers the posterior | not supported by the recorded start masses (log π₀(S₀) down to −51.6 in successes; EVIDENCE §8.2 item 3) | FIXEDQ.md, last section |
| (H-bridge), m ≥ 1, with local repair | a share → 1 of endpoints in G_m = {S₀ ∪ V : \|V\| ≤ m}, then repair from G_m under the locked hypotheses | O2: the repair lemma is false under the locked class for m ≥ 1. It holds for independent Gaussian columns (FIXEDQ.md) and under two extra score/return conditions (LOCAL.md, "Sufficient additional condition"); neither is adopted | LOCAL.md |

Consequence recorded by the Lead: no condition on the posterior or the design alone gives the output guarantee for
every bridge outcome. PROVED-SKETCH (O1, O2).

**5.3 Statement shape (for the Lead; not the statement).** Under the hypotheses of Thm 2(b) (locked Thm S(b):
`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` lines 256–272, part (b) at 265–267), the implementation clause of
§4.2, and (H-visit): for every sequence of budgets with M_n ≥ 1, H_n ≥ 1, B_n ≥ 0 bounded, and any L_n ≥ 0,

    ‖PIP-hat − 1_{S₀}‖_∞ → 0 in probability,   P(MPM-hat = S₀) → 1,   P(HPM-hat = S₀) → 1.

For the HPM alone, (H-visit) can be replaced by (S2). The start law, the grid, N, R′ and L enter only through
(H-visit). π₀(S₀) does not appear.

**Steps of the assembly.** PROVED-SKETCH given the slot (Astra H9(i); LOCAL.md "Outputs", case m = 0).
1. Thm S(b) gives 1 − π_n(z) = O_P(√(log n / n)), including the event where the proof domain fails
   (`Theory_work/Dept/wave2/S/PROOF.md` Step 4(b), lines 167–171). Hence ρ_n → 0 in probability, and z ∈ Ω with
   probability tending to 1.
2. (F1), (V1) and (H-visit): the conditional expectation of the sup error given (D, x) is at most
   d̄_n + (B + 5)ρ_n → 0 in probability.
3. The sup error lies in [0, 1]. A bounded conditional mean that tends to 0 in probability gives convergence in
   probability of the variable: split at a threshold, use Markov's inequality conditionally, then integrate.
   Add the probability of the domain failure and of z ∉ Ω before removing the conditioning.
4. On {‖PIP-hat − 1_z‖_∞ < 1/2}, MPM-hat = z. (The strict inequality in the definition of MPM-hat is harmless.)
5. On {π_n(z) > 1/2}, z is the unique maximiser of F (PROOF.md lines 175–178). On {b̂ < 1} at least one particle
   visits z, so z is scored. P(b̂_n < 1) → 1 under (H-visit). Then D-a gives P(HPM-hat ≠ z) → 0.
6. No rate is claimed. With a rate for b̂_n the rate would be max(√(log n/n), that rate).

**5.4 What the assembly does not use.** Start concentration, evidence consistency, N → ∞, the value of L, mixing of
the terminal kernel, irreducibility, a repair lemma, the calibration rule, the list outputs, unbiasedness of Ẑ.

---

## 6. Bridge-occupancy proposition (architecture part (c); Astra D11, H8)

Finite data. No asymptotics and no Thm 2(b). It is the finite-n statement for fits like 903.

**6.0 (Occ0) The visit form at finite n.** PROVED-SKETCH (Astra D2 with the realised flags; LOCAL.md "Outputs").
With V and b̂ as in §5.1 and v = min{1, w/π(z)}, for every t > 0,

    P( ‖PIP-hat − 1_z‖_∞ > b̂ + (1 − b̂)v + t | D, x, V ) ≤ p·exp(−2Mt²).

Steps: given V the paths are still independent, because V_i is a function of path i alone (§4). For a visiting path
the law of the state before any measured label is at most π/π(z) (§3.3 step 2, K-D), so by K-M its expected wrong mark
at coordinate j is at most |π_j − 1{j∈z}|/π(z) ≤ w/π(z). One-sided Hoeffding, union over p.
MPM-hat = S₀ follows when b̂ + (1 − b̂)v + t < 1/2.

**(Occ0) does not cover 903.** CHECKED-ON-DATA for the stored numbers; the ratio is a plug-in, not an exact value.
The largest estimated null PIP is 0.197. For Π(S₀|D) the record gives the estimate 0.212 (terminal occupancy of S₀)
and the upper bound 0.294 (from the stored list sum) (EVIDENCE, row 3 of the posterior-mass table and of the list
table). So w/π(z) is about 0.197/0.294 = 0.67 or more, above 1/2 even with b̂ = 0. The posterior mass of 903 sits on supersets of S₀, and a bound through visits to S₀ alone is too weak there.
(Occ1) below is the statement of the right kind for 903; it needs an envelope e on a declared set.

**6.1 (Occ1) Terminal part.** PROVED-SKETCH. Let G ⊆ Ω be a set **declared before the outputs are seen**. Let b be
the share of endpoints outside G. Let e be a number such that, for every x ∈ G and every j, the expected wrong mark
of a path started at x is at most e in every measured round (wrong mark: o_j if j ∉ z, 1 − o_j if j ∈ z). If
η = 1/2 − b − (1 − b)e > 0, then

    P( MPM-hat ≠ S₀ | D, x ) ≤ p·exp(−2Mη²).

Variant against the exact MPM: with the exact margin m* = min_j |π_j − 1/2| and (F4)'s u, η = m* − b − (1 − b)u > 0
gives P(MPM-hat ≠ exact MPM | D, x) ≤ 2p·exp(−2Mη²).

Steps: the pooled expected wrong mark of coordinate j is at most b + (1 − b)e; one-sided Hoeffding with t = η (§4,
§3.4 step 2); union over p. A wrong decision at j needs a pooled wrong mark ≥ 1/2.

**6.2 (Occ2) One reweighting step.** PROVED-SKETCH. In one island, before resampling at a stage with increment Δφ,
let f ∈ (0, 1) be the share of particles in G and W_G, W_{G^c} the within-class means of exp(Δφ·d(S)). The
resampling probability of G is f′ with

    f′/(1 − f′) = [f/(1 − f)]·W_G / W_{G^c},

and the number of resampled particles in G is Binomial(N, f′) given the pre-resampling states. It is 0 with
probability (1 − f′)^N. The identity says nothing about a basin that no particle occupies, and the next mutation
changes membership again.

**6.3 What (Occ1) needs that is not stored.** The occupancy b after the last bridge mutation, per island and pooled;
the envelope e (or u) on G. A share in G alone gives neither e nor the exact margin. Measured PIPs cannot replace
them. (Astra D11.) ENG_REQUEST E3 asks for the occupancy.

**6.4 903 (1M, SNR 1.5, shuffled columns).** CHECKED-ON-DATA (EVIDENCE rows and §8.3; Astra D11).
- Both outputs equal S₀. Minimum true PIP 0.99697, maximum null PIP 0.19686. Island PIPs agree within 0.0084.
- LS0 stops at a certified local maximum T* with F(T*) = −696.5970, against F(S₀) = −681.4305 (gap 15.1665).
  HIGHDIM.md gives the exact probability of leaving T* in one round. So a requirement of repair from every state
  fails here, and the fit still succeeds.
- With p = 10⁶ and M = 16 × 2,500 = 40,000, p·exp(−2Mt²) = 0.05 at t = 0.01450 (two-sided: 0.01480). Arithmetic
  re-computed here. So (Occ1) would apply to any declared G with b + (1 − b)e < 0.4855.
- The record does not contain b or e. So (Occ1) is **not verified** on 903; it states what a logged run must show.

---

## 7. Lean needs and library gaps

No Lean was written or compiled for this plan. The project is `Lean/BVSCert/` (a stub), toolchain
`leanprover/lean4:v4.35.0-rc2`, Mathlib revision `065356127b1dc0016f66b7283ce0ce2c4055aa55`
(`Lean/BVSCert/lakefile.toml`, `lean-toolchain`; `Theory_work/Dept/wave1_plan/LEAN_PLAN.md` §0). "Found" below means:
the name exists in a local checkout of Mathlib **at that revision** (searched read-only on 2026-12-01). Signatures
were read for the two Hoeffding lemmas only. Nothing was type-checked. Tiers as in LEAN_PLAN.md: 1 = finite and
deterministic, fully checked; 2 = measure theory; 3 = uses a named, cited axiom.

**7.1 Recommended formal model.** State space: a `Fintype` of finsets with card ≤ K. Kernels: row-stochastic real
matrices on Ω (or `PMF`-valued maps), so that §2 and §3.3 are finite sums. Product law: `Measure.pi` over the M
particles of finite path laws. The engine, the uniforms and the address layout are **not** modelled (IC-1 to IC-5 are
hypotheses in words).

**7.2 Needs, by step.**

| step | what is needed | Mathlib at the pinned revision | gap / decision | tier |
|---|---|---|---|---|
| §1 | Ω finite; π a positive probability vector; PIP as a finite sum | `Fintype`, `Finset` API | none; overlaps module 1 `BVSCert.Posterior` of LEAN_PLAN.md | 1 |
| §2 K-G..K-I | detailed balance of four concrete kernels on a capped set; insert/erase inverse on feasible pairs; the swap bijections | nothing specific; no Metropolis–Hastings kernel found (search for "metropolis": no file) | in-house, finite sums. The cap case of K-G and the reverse-count factor of K-N are the places where an error is likely | 1 |
| §2 | stochastic matrices and their products | `Matrix.rowStochastic` (`Mathlib/LinearAlgebra/Matrix/Stochastic.lean`): found, with row sums, non-negativity, `vecMul` lemmas | check that closure under product is stated in the form needed | 1 |
| §2 | invariance and reversibility as notions | `ProbabilityTheory.Kernel.Invariant`, `Kernel.IsReversible`, `IsReversible.invariant`, `Invariant.comp` (`Mathlib/Probability/Kernel/Invariance.lean`): found | decision: matrices (finite sums) or kernels (reuse these lemmas). I recommend matrices for §2–§3 and a small bridge lemma to kernels for §4 | 1–2 |
| §2 K-R, K-P | average over the m! orders; prefix of a list of kernels | `PMF.uniformOfFintype`; `Equiv.Perm` is a `Fintype` | in-house: prefix invariance by induction on the list; the average over orders is a finite convex combination | 1 |
| §2 K-M | mark identity with the cap | — | in-house | 1 |
| §2 K-D | domination survives a π-invariant non-negative matrix | `nonneg_vecMul_of_mem_rowStochastic` is close | in-house, short | 1 |
| §3.3 step 2 | hit decomposition law_t = ν_t + η_t by induction on elementary time | `MeasureTheory.hitting` exists (`Mathlib/Probability/Process/HittingTime.lean`) but is built for filtrations | do **not** use stopping times; the decomposition of §3.3 is a finite induction with sub-probability vectors | 1 |
| §3.3 steps 4–6 | first-departure sum over the labels of a fixed order; sup over j inside the expectation | — | in-house; write it for a fixed order, then average | 1 |
| §3.3 step 7 | sup norm of an average ≤ average of sup norms | norm of a finite sum (`norm_sum_le`) on `Fin p → ℝ` | none expected | 1 |
| §3.4 (F2) | Hoeffding for independent variables in [0,1] | `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Hoeffding's lemma, `Mathlib/Probability/Moments/SubGaussian.lean:857`) and `ProbabilityTheory.measure_sum_ge_le_of_iIndepFun` (`:778`): found. With range [0,1] the parameter is 1/4 per term, and the bound for Σ ≥ Mt is exp(−(Mt)²/(2·M/4)) = exp(−2Mt²) | **no axiom needed** for Hoeffding; this closes the Phase 0 item of LEAN_PLAN.md §0 for this use, subject to a compile check | 2 |
| §3.4 | independence of functions of different coordinates of a product measure | `ProbabilityTheory.iIndepFun_pi` (`Mathlib/Probability/Independence/Basic.lean:888`): found | none expected; the factors are non-identical, which `Measure.pi` allows | 2 |
| §3.4 | union bound over p coordinates | `MeasureTheory.measure_biUnion_finset_le`: found | none | 2 |
| §3.4 (F4), §6 variant | total-variation distance of two laws on a finite type; |μf − νf| ≤ TV for 0 ≤ f ≤ 1 | **not found** as a definition for probability measures (the search finds only variation of signed and vector measures) | in-house definition TV = ½ Σ|μ − ν| and two lemmas. Only (F4) and the variant of (Occ1) need it; the main line (F1), (F5), §5 does not | 1 |
| §4 (P2) | compose the bridge law with the terminal kernel and integrate a pointwise bound | `Measure.compProd`, `compProd_apply` (`Mathlib/Probability/Kernel/Composition/`): found | none expected; avoids regular conditional probabilities | 2 |
| §5.3 step 3 | Markov's inequality; bounded conditional mean → 0 in probability | `mul_meas_ge_le_integral_of_nonneg`; `MeasureTheory.TendstoInMeasure`: found | the theorem is a statement about a **sequence of probability spaces** (one per n). `TendstoInMeasure` is for one space. Decision needed: one large space, or explicit ε–n statements. I recommend explicit ε–n statements | 2 |
| §5.3 steps 1, 5 | Thm S(b) and "π(z) > 1/2 ⇒ HPM = MPM = z" | not in Lean today (27 `.lean` files in the repo: the `BVSCert` stub and archived snapshots). `T21HPM.lean` in the archived snapshot is the majority-mass lemma (LEAN_PLAN.md §0) | Thm S(b) enters Theorem 5 as an **imported interface** (module 4 `BVSCert.Selection`, tier 3). Theorem 5 adds no new axiom of its own | 3 (inherited) |
| §5 slot | (H-visit) as a hypothesis; (V1) | — | (H-visit) is a hypothesis of the theorem. State it in Lean in the endpoint form d̄_n → 0 (equivalent by (V1)); the realised-share form needs path events and is only for the paper. (V1): Markov plus boundedness, in-house. No repair lemma is needed any more | 2 |
| §5.2 obstructions O1–O3 | Gaussian maxima, concentration, exact score asymptotics | not searched | **recommend paper-only (supplement), not Lean**: they are not steps of Theorem 5, and they would be tier 3 with several cited axioms. Decision for the Lead | — |
| §6 (Occ2) | categorical resampling; binomial count | `PMF.binomial`, `ProbabilityTheory.binomial`: found | in-house link between N independent categorical draws and the binomial count, if no ready lemma | 2 |

**7.3 Library gaps, in one list.**
1. No Metropolis–Hastings or Gibbs kernel in Mathlib: all four kernels are built in-house (tier 1).
2. No total-variation distance for probability measures (needed only off the main line).
3. No ready statement for triangular arrays of probability spaces: use ε–n statements.
4. Thm S(b) is not formalised yet; Theorem 5 imports it.
5. Hoeffding: present. No axiom.

**7.4 Proposed module order (after GO, not now).** (i) kernels and detailed balance; (ii) prefix invariance and the
mark identity; (iii) domination and the hit decomposition; (iv) (F1); (v) product law and (F2); (vi) (F3), (F5);
(vii) (Occ0), (Occ1), (Occ2); (viii) the assembly, parametric in (S1)–(S2); (ix) the slot ((V1) only). Modules (i)–(iv) are tier 1 and do
not depend on the slot or on Thm S(b).

---

## 8. Dependencies, in one picture

    §2 kernels ──► K-P, K-M, K-D, K-E
                      │
                      ├──► §3.3 hit decomposition ──► (F1) ───────────────┐
                      │                                                   │
    §4 clause IC ──► product law ──► Hoeffding ──► (F2) ──► (F3), (F4)    │
                      │                              │                    ▼
                      └──► (F5) ◄── unique mode      └──► (Occ1) §6      §5.3 assembly ◄── Thm S(b) (locked)
                                                                          ▲
                                              SLOT: (H-visit) ──(V1)──► (S1), (S2)

    Not on the proof path: obstructions O1–O3 (§5.2), which motivate the form of the slot.

---

## 9. Open items and limits of this plan

1. **The slot (§5.1).** Exact wording of (H-visit): owner decision. PENDING.
2. **(H-visit) is close to the conclusion** (§5.1, "honest reading"). The theorem proves retention and reporting;
   discovery is assumed. I know no sufficient condition for it in terms of the design or the posterior, and O1–O2
   show that natural candidates fail.
3. **(H-visit) is not checked on any record.** The visit flag is not stored. ENG_REQUEST E3 item 1 gives only a lower
   bound for the visiting share (count at S₀ at round ends). The logged re-run needs a per-particle flag
   "at S₀ at some elementary step between the bridge end and the end of burn-in". Flag for the Lead.
4. **(F1) and (Occ0) are vacuous on every stored data set** (§3.6, §6.0), because Π(S₀|D) is far from 1 there. The
   theorem is asymptotic. The statement and the paper text should say so and should not present it as an explanation
   of the simulations. For 903 the relevant statement is (Occ1), whose inputs b and e are not stored.
5. **Implementation clause.** IC-3 rests on reading plus tests at p ≤ 300; IC-2 on one tested fixture (§4.2).
6. **Obstruction propositions O1–O3**: statements and proofs are Astra's (`OBSTRUCTIONS.md` pending). I did not
   re-derive the FIXEDQ barrier, the two-null trap or the R-mark failure. O1 cites Boucheron, Lugosi and Massart
   (2013), Theorem 5.6, which I did not read (CITATIONS C10). O2's sketch names no source for its Gaussian facts.
7. **Hoeffding equation number.** (2.6) by my reading, (2.10) in Astra's text; the independent checker settles it
   (CITATIONS C4).
8. What I re-derived myself: (F1) through the decomposition of §3.3; (V1), (V2) and (Occ0); the constants of (F2)
   and §6.4. Everything else is taken from Astra's sketches as labelled.
