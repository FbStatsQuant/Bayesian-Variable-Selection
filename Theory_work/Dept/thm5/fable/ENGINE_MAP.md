# ENGINE_MAP: what the method computes (THM5-Fable, F1, 2026-12-01)

Purpose: the algorithm as a mathematical object, as Theorem 5 and a later Lean proof will use it.
Every item has a line reference. Two engines are covered.

- **v3** = tag `method-v3.1.1-listpip`, files under `Scripts/SMC_BVS/core/` (S1 and S2 fits).
  Read with `git show method-v3.1.1-listpip:Scripts/SMC_BVS/core/<file>`.
- **v4** = commit `e993ece2`, files under `Scripts/SMC_BVS/engine_v4/` (the 1M fits and R1a/R1b/R1c).
  Read with `git show e993ece2:Scripts/SMC_BVS/engine_v4/<file>`.

Reference form: `v3 cpp/v3_engine.h:113-132` or `v4 src/island/island_run.h:765-787`.
All line numbers were read in this session. Items I could not confirm are marked **NOT CONFIRMED** and listed in §9.

Claim labels: **CODE** = read in the source at the cited lines. **PROVED-SKETCH** = a short argument from the code facts.
**CHECKED-ON-DATA** = read in a stored record. **CONJECTURE** = not established.

Modelling conventions used below (they are assumptions of any theorem, not code facts):
- **M-1 (ideal uniforms).** Every pseudo-random number is treated as an independent U(0,1) draw.
- **M-2 (exact arithmetic).** Scores are treated as exact real numbers. Both engines use floating point (§8 item 5).

---

## 1. State space and targets

**1.1 Data.** Columns are centred and scaled by the engine's preprocessing; `G = X'X` on the scaled columns, `z = X'y`.
n rows, p columns (after preprocessing; no column was dropped in any record used here).

**1.2 State space (CODE).** `M_K = {S ⊆ [p] : |S| ≤ K}`, with cap

    K = min(p, ⌊n/2⌋).

- v3 `cpp/v3_score.h:40` (`D.K = std::min(p, n / 2)`), `v3_preprocess.R:19-33` (`K = min(p, n %/% 2)`).
- v4 uses the same cap: `include/v4/island/kernel.h:137` (`s.add_ok = k < D.K`); record value K = 250 at n = 500
  (`calib.bin.json settings.K`, all eight v4 records).
- A model with |S| > K is an error in the scorer (v3 `cpp/v3_score.h:230`).

**1.3 Prior on models (CODE).** `w(k) = (1/2) / C(2p−1, k)`, `W_K = Σ_{k≤K} C(p,k) w(k)`, `ϖ(k) = w(k)/W_K`.
The prior mass of S is ϖ(|S|). This is the Beta-Binomial(1, p) prior truncated to M_K.
v3 `cpp/v3_score.h:61-70`.

**1.4 Marginal likelihood (CODE).** With ν = a₀ + n/2, a₀ = b₀ = 0.01, g = n:

    log m(S) = log C_n − ½ (log det H − log det A) − ν log(2 b₀ + Q),
    H = (n+1) G_S + I,   A = G_S + I,   Q = y'y − n z_S' H⁻¹ z_S.

v3 `cpp/v3_score.h:57-60` (ν, log C_n, log m(∅)) and `:175-224` (scorer).

**1.5 The four score fields of a state (CODE).** For a state S with k = |S|:

    lg0(S) = log ϖ(k) + comp(S)              (log γ₀, unnormalised start law)
    d(S)   = [log m(S) − log m(∅)] − comp(S)  (bridge exponent)
    F(S)   = log ϖ(k) + log m(S)              (log posterior up to the constant −log Z)
    log γ_φ(S) = lg0(S) + φ d(S),  φ ∈ [0,1].

- v3 `cpp/v3_engine.h:14` (`lgphi = lg0 + phi*d`), `:89-101` (line 97 sets `lg0`, `d`, `F`).
- v4 `src/island/island_run.h:257-262` (same three fields).
- Identity: `lg0 + d = F − log m(∅)`. So γ₁(S) = ϖ(|S|) m(S)/m(∅) and **π₁ = γ₁/Σγ₁ is the posterior Π(·|D) on M_K**.

**1.6 Start law π₀ (CODE).** The columns are split into blocks C_1..C_J of size ≤ B (§1.7). For U ⊆ C_b,
`r_b(U) = m(U)/m(∅)`: every sub-model of every block is scored against the full response.

    comp(S) = Σ_b log r_b(S ∩ C_b),   γ₀(S) = ϖ(|S|) Π_b r_b(S ∩ C_b),   π₀ = γ₀ / Z̄₀ on M_K.

- v3 `cpp/v3_start.h:54-66` (comp), `:69-70` (log γ₀, log π₀), `:76-98` (tables), `:101-151` (size profiles, `logZbar0`),
  `:158-176` (exact iid draw from π₀).
- v4 `src/setup/start.cpp`, `src/setup/tables.cpp`, `include/v4/setup.h` (**NOT CONFIRMED** line by line; the START_MASS
  report §2 checked the v4 value of log π₀ by three routes through this code).
- π₀(S) > 0 for every S ∈ M_K, because r_b > 0 and ϖ > 0 (**PROVED-SKETCH**).
- π₀ depends on the block partition, so it is **not invariant under relabelling the columns** (§1.7).

**1.7 Blocks and neighbour graph (CODE).**
- Block size cap: `B = min(⌊√n⌋, ⌊√p⌋, 16)` (v3 `v3_preprocess.R:19-33`).
- **v3 blocks:** complete linkage on `1 − |r_jl|` over all p columns, ties broken by column index
  (`cpp/v3_blocks.h:46-108`); top-down cut until every cluster has ≤ B members, then next-fit packing of whole clusters
  in leaf order (`:124-144`).
- **v4 blocks at large p ("truncated" partition, used by all eight v4 records):** complete linkage restricted to merges
  at height ≤ 1 − τ, τ = r_n (`src/setup/partition.cpp:115-122`, `:232`); clusters ordered by their smallest column
  index, then next-fit packing into blocks of ≤ min(B, bv_cap) members (`:184-216`, `:219`, `:233`). The records give
  `partition = "truncated"`, `B_blocks = 14` (`setup.bin.json`). So columns with no partner above r_n are singletons and
  are packed **in column-index order**. This is why S₀ = {1..10} falls in one block in the index-order 1M fit and
  is split over 3 to 5 blocks after shuffling (START_MASS §4). **CHECKED-ON-DATA.**
- **Neighbour graph, both engines:** r_n = √(2 log p / n). For each j, keep the columns with |r_jl| > r_n, at least one
  (the largest), at most B; N(j) is the symmetric union. v3 `cpp/v3_blocks.h:149-173`; v4 `src/setup/corr.cpp:73-74`,
  `:122-150` (comment: bit-equal to v3). N is symmetric by construction: l ∈ N(j) ⟺ j ∈ N(l).
- Ties in the candidate order are broken by column index, so the graph can depend on the labelling only through exact
  ties in |r|.

---

## 2. Elementary kernels and the round

All kernels act on one particle (a state S ∈ M_K with its scores) at a temperature φ. K_φ^x below is the Markov kernel.
Source: v3 `cpp/v3_engine.h`; v4 particle-major reference `src/island/island_pm.h` (same steps, addressed uniforms).

**2.1 Gibbs flip of label j (CODE).** v3 `:113-132`; v4 `island_pm.h:111-151`.
- Let S⁻ = S∖{j}, S⁺ = S∪{j}. The addition is feasible iff j ∈ S or |S| < K (`:116`; v4 `island_pm.h:132`).
- If feasible: `o_j = logistic(log γ_φ(S⁺) − log γ_φ(S⁻))` (`:126`). If not feasible: `o_j = 0` (`:117`) and the other
  configuration is not scored.
- Draw u; the new state contains j iff `u < o_j` (`:129-131`).
- Before the draw, `o_j` is added to the Rao–Blackwell accumulator if recording is on (`:128`; v4 `island_pm.h:141`).
- **PROVED-SKETCH:** this is the exact conditional of π_φ on the pair {S⁻, S⁺} ∩ M_K. It is π_φ-reversible on M_K. When
  |S⁻| = K the pair is the single point S⁻ and the kernel is the identity there.

**2.2 Uniform swap U (CODE).** v3 `:146-159`; v4 `island_pm.h:32-77`.
- If |S| ∈ {0, p}: no move. Otherwise j uniform in S, l uniform in [p]∖S, S' = S − j + l, accept with probability
  min{1, γ_φ(S')/γ_φ(S)}.
- **PROVED-SKETCH:** the proposal probability 1/(k(p−k)) is symmetric and size-preserving, so the kernel is
  π_φ-reversible on M_K.

**2.3 Neighbour swap N (CODE).** v3 `:162-180`.
- If S = ∅: no move. j uniform in S; candidates = N(j)∖S; if empty, no move and no score. l uniform among candidates;
  S' = S − j + l. Accept with probability min{1, [γ_φ(S')/γ_φ(S)] · |N(j)∖S| / |N(l)∖S'|} (`:175`).
- **PROVED-SKETCH:** forward probability 1/(k |N(j)∖S|), reverse 1/(k |N(l)∖S'|); the pair (j, l) is determined by
  (S, S'); j ∈ N(l)∖S' by symmetry of N. So the factor in the code is the Hastings ratio and the kernel is
  π_φ-reversible on M_K.

**2.4 Independence proposal I (CODE).** v3 `:182-192`.
- S' is an exact draw from π₀; accept with probability min{1, exp(φ [d(S') − d(S)])}.
- **PROVED-SKETCH:** γ_φ(S')π₀(S) / [γ_φ(S)π₀(S')] = exp(φ[d(S') − d(S)]), so this is the independence
  Metropolis–Hastings kernel for π_φ with proposal π₀. It is π_φ-reversible. Its acceptance uses only d.

**2.5 The round R_φ (CODE).** v3 `:195-214`; v4 `island_pm.h:80-108` (order), `:111-151` (round).
- Labels: p Gibbs labels (one per column), 1 uniform swap, B neighbour swaps, 1 independence proposal:
  **m = p + B + 2 steps**.
- A fresh uniformly random order of the m labels is drawn for each particle and each round (Fisher–Yates), and the
  steps are applied in that order.
- **PROVED-SKETCH:**
  - R_φ = (1/m!) Σ_σ K^{σ(1)} ⋯ K^{σ(m)} is π_φ-invariant.
  - R_φ is π_φ-reversible: each factor is reversible, the reverse of the product in order σ is the product in the
    reversed order, and the uniform law on orders is invariant under reversal.
  - R_φ is irreducible and aperiodic on M_K: with positive probability the Gibbs steps delete every member and then
    add any feasible set (0 < o_j < 1 whenever both configurations are feasible, since all scores are finite).
    So π_φ is its unique stationary law and R_φⁿ(S,·) → π_φ for every S. No rate is claimed here.
- A population round applies R_φ to each particle with its own randomness (v3 `:215-218`, particles in serial order).

---

## 3. The bridge

Source: v3 `cpp/v3_engine.h:274-368` (`run_island_s`); v4 `src/island/island_run.h:721-913` (`run`).

**3.1 One island on a fixed grid 0 = φ_0 < φ_1 < … < φ_T = 1 with N particles (CODE).**
1. Initial states: N iid draws from π₀ (v3 `:286-292`; v4 `:744-757`, `:679-693`).
2. For t = 1..T (v3 `:303-339`; v4 `:765-787`):
   - weights `w_i = exp{(φ_t − φ_{t−1}) d(S_i)}` on the current states (v3 `:316-317`);
   - evidence increment `inc_t = log[(1/N) Σ_i w_i]`, recorded before resampling (v3 `:318-319`, `:322`);
   - **multinomial resampling at every stage** (N uniforms, inverse CDF; v3 `:234-259`, `:324-327`; v4 `:316-336`, `:780`);
     there is no ESS test for resampling;
   - one population round at φ_t (v3 `:331`; v4 `:785`).
3. Evidence: `log Ẑ_r = log m(∅) + log Z̄₀ + Σ_t inc_t` (v3 `:299`, `:322`; v4 `:757`, `:779`).

**3.2 The grid (CODE).** The final islands always run on a **fixed grid frozen by calibration** (v3 `:306-308`,
`cpp/v3_core.cpp:443-452`). The grid is chosen from data and from calibration randomness, as follows.
- **Pilot:** one island with H particles and an adaptive schedule: the next temperature is the largest φ' whose
  population ESS is ≥ 0.90 H (60 bisections), with a minimum step 1/T_e counted as "forced"
  (v3 `cpp/v3_calib.h:30-46`, `cpp/v3_engine.h:309-313`).
- **Candidate set V** = top 20p models by lg0 ∪ top 20p by F ∪ {∅} among everything scored so far
  (v3 `v3_calib.R`, `cpp/v3_core.cpp:703-724`).
- **Grid construction on V:** restricted ESS ρ_V(u, v) ≥ 0.90 between consecutive points, pilot temperatures as
  targets, more than T_e intervals = failure (v3 `cpp/v3_calib.h:60-98`). This step uses no random numbers.
- **v3 (coded rule):** up to ell rebuild iterations, each with 4 diagnostic islands of H particles and a local search,
  until the grid repeats bit for bit; seven triggers (E1, E2, E3, forced pilot steps, grid failure, grid unconverged,
  local limit); if any fires at tier 0, one escalation to tier 1 (v3 `v3_calib.R`; summary in v4 `include/v4/calib.h:3-6`).
- **v4 mode V (bounded rule):** pilot + preliminary grid + at most I_max rebuilds, no escalation, always a fallback
  grid (`include/v4/calib.h:7-11`). **All eight v4 records have I_max = 0** (`calib.bin.json settings.I_max`), so their
  grid is the preliminary grid built from the pilot alone. **CHECKED-ON-DATA.**
- T is therefore an output of calibration, not a budget. Recorded values: T = 6 to 34 in the v4 records (§6.3).

**3.3 What a theorem may use (PROVED-SKETCH).**
- Conditionally on the calibration output (grid, inherited models), the final islands are R' independent runs of the
  standard tempered SMC sampler of §3.1 with a deterministic grid, because their random numbers are disjoint from
  the calibration's (§7).
- For such a sampler, `Ẑ_r · (1/N) Σ_i f(S_i)` is unbiased for `Z · π_φ(f)` at every stage (standard Feynman–Kac
  unbiasedness; CITATIONS.md C5, where the general-f case is marked NOT VERIFIED against the primary source and only
  the case f ≡ 1 has a verified open proof). In particular E[Ẑ_r | grid] = Z = Σ_S ϖ(|S|) m(S).
- No such exact statement holds for the equal-weight average (1/N) Σ_i f(S_i) at finite N. It is consistent as
  N → ∞ for a fixed grid (CITATIONS.md C3). Its finite-N bias is not quantified here (the usual order 1/N is a
  CONJECTURE for this file: no verified source, and nothing in the THM5 route uses it).

---

## 4. Terminal phase, PIP and MPM

**4.1 Terminal phase (CODE).** After stage T (φ_T = 1, the particles were resampled and moved once at φ = 1):
- **L burn-in rounds** at φ = 1 (v3 `cpp/v3_engine.h:342-347`; v4 `island_run.h:788-792`);
- **Hm = 4 measured rounds** at φ = 1 with recording on (v3 `:349-360`; v4 `:793-802`);
- **no reweighting and no resampling in either part. Confirmed in both engines** (no call to `resample` after the stage
  loop: v3 `:342-360`; v4 `:788-802`).
- So after stage T each particle follows its own path of the kernel R₁ (§2.5) for L + Hm rounds. Different particles
  use independent randomness in these rounds (§7). They are **not independent of each other**, because the stage-T
  resampling gives several particles the same ancestor.

**4.2 Per-island PIP (CODE).** With S_{i,h,j}⁻ the state of particle i just before its Gibbs step for label j in measured
round h, and o_j(·) the inclusion probability of §2.1 at φ = 1:

    PIP-hat_{r,j} = (1 / (N · Hm)) Σ_{h=1..Hm} Σ_{i=1..N} o_j(S_{i,h,j}⁻).

v3 `:128` (recorded before the draw), `:364`; v4 `island_pm.h:141`, `island_run.h:880`.
- o_j(S) = Π(j ∈ S' | S' ∈ {S⁻, S⁺}) when the addition is feasible, and 0 when |S⁻| = K. So o_j ∈ [0, 1].
- **PROVED-SKETCH:** E[o_j(S⁻) | state before the step] = P(j ∈ state after the step). Hence if the state before the
  step has law Π(·|D), the expectation of o_j is exactly PIP_j = Π(j ∈ S | D). Any error of PIP-hat is (i) the
  distance of the particle law from Π at the measured rounds and (ii) Monte Carlo noise.
- The position of label j in the round is random, so S_{i,h,j}⁻ is a state inside a round, not at a round boundary.
  Every partial product of π₁-invariant steps is π₁-invariant, so (i) is controlled by the law at the start of the
  round.

**4.3 Pooling over islands (CODE).**

    PIP-hat_j = (1/R') Σ_{r=1..R'} PIP-hat_{r,j}      (equal weights; the primary output)
    MPM-hat   = { j : PIP-hat_j > 1/2 }              (strict inequality)

- v3 `v3_run.R` `v3_assemble_final` (`pip_primary = rowMeans(P)`, `mpm = orig[pip_primary > 0.5]`); the S1/S2 harness
  stores `pip_primary` as `pip` and `fit$mpm` as `selected` (`origin/exp/P1M:Experiments/S1S2/smc/fit_smcbvs.R:190-192`).
- v4 `include/v4/merge.h:395-398` (`pip_eq`, `mpm`).
- The merge refuses to pool a subset of the islands (v4 `merge.h:7-8`, GUARD-W).
- **Only the R' final islands feed PIP-hat, MPM-hat and Ẑ.** Pilot and diagnostic islands do not
  (v3 `cpp/v3_core.cpp:443-452`: the final run starts fresh islands r = 1..4). They feed the grid (§3.2) and the model
  stores (§5).
- Pooled evidence: `log Ẑ = log[(1/R') Σ_r Ẑ_r]` (v3 `v3_run.R`; v4 `merge.h:391`).

**4.4 Other PIP fields (CODE; not the primary output).**
- `pip_Z` = Σ_r W_r PIP-hat_{r,j}, W_r = Ẑ_r / Σ Ẑ_r (v4 `merge.h:399-405`). **PROVED-SKETCH:** numerator and denominator
  are averages of unbiased estimates (§3.3), so this ratio converges to PIP_j as R' → ∞ at fixed N, if the particle law
  claim of §3.3 is extended through the π₁-invariant terminal rounds. The equal-weight PIP-hat does not have this
  property; it needs N → ∞.
- `pip_T` / `pip_list` = PIPs renormalised over the stored top-model list (v4 `merge.h:406-411`; v3 `v3_run.R` list
  fields, computed last). `log_Z_T` = `log_Z_list` = log Σ_store e^F is a deterministic lower bound on log Z.

---

## 5. The HPM output

**5.1 Definition (CODE).** HPM-hat is the best model, under a fixed order, among **all models scored during the fit**.
- Order: larger F first; exact ties by smaller size, then lexicographic (v3 `cpp/v3_ledger.h:35-41`, `:84-88`,
  `cpp/v3_util.h:121-126`). v4 adds the event key as the last tie-break (`include/v4/island/store.h:440-447`).
- The running best is updated at every fresh score (v3 `cpp/v3_ledger.h:104-113`; v4 `store.h:443-444`).

**5.2 What "scored" covers (CODE).**
1. every sub-model of every block (the tables of §1.6): v3 `cpp/v3_core.cpp:372-387`;
2. models inherited from calibration: the union of the three calibration stores (top by F, top by lg0, top by γ₁), and
   the calibration HPM with its provenance: v3 `cpp/v3_core.cpp:419-442`, `:728-740`; v4 `merge.h:4-6`;
3. in every final island: the N initial draws; at every Gibbs step, the other configuration (if feasible); every swap
   proposal that reaches the score; every independence proposal: v3 `cpp/v3_engine.h:89-101`, `:122`, `:153`, `:174`,
   `:187`;
4. the **final local search** from the global best (§5.3): v3 `cpp/v3_core.cpp:456`; v4 `merge.h:13`;
5. **LS0**, the same local search from the start mode S̃₀ = argmax π₀ (§5.4): v3 `cpp/v3_core.cpp:465-481`.

Items 1, 2 and 5 do not depend on the final islands. Item 2 depends on calibration randomness. Items 1 and 5 are
deterministic functions of the data.

**5.3 Local search (CODE).** v3 `cpp/v3_engine.h:379-419`; v4 `include/v4/tail.h:1-20` (same rules, threaded scans).
- From a centre C: score every feasible flip of C (additions excluded when |C| = K) and every swap of C.
- The best neighbour is the one with the largest F; exact ties by lexicographic order.
- Move only if the best neighbour has **strictly** larger F. At most `ell` moves, then one more scan.
- Termination `no_improvement` (`local_certified`): the last centre has no strictly better flip or swap neighbour.
  Termination `move_limit` (`local_limit`): the cap was reached and the last scan still found an improvement.
- The search uses no random numbers.

**5.4 LS0 (CODE).** Centre = start mode S̃₀ (max-plus dynamic programme over blocks; ties: smallest size, then
lexicographic; v3 `cpp/v3_start.h:188-305`). Cap `ell + |S̃₀|` moves (v3 `v3_run.R` settings; `cpp/v3_core.cpp:465-481`;
v4 `merge.h:13`). The centre itself is scored.

**5.5 Deterministic facts (PROVED-SKETCH).**
- **D-a.** F(HPM-hat) ≥ F(S) for every scored S. In particular HPM-hat = S₀ whenever S₀ is the posterior mode and S₀ is
  scored at least once (ties aside).
- **D-b.** If the final local search and LS0 both end with `no_improvement`, HPM-hat has no strictly better neighbour
  by one flip or one swap inside M_K. Reason: the final search starts from the best model so far and only moves
  up; if LS0 later finds a better model, the new best is LS0's last centre, which is also certified.
- **D-c.** LS0 gives a bound that does not involve the sampler: F(HPM-hat) ≥ F of the model LS0 returns from S̃₀.
- **Warning (CHECKED-ON-DATA).** F can have local maxima other than S₀ in the flip-and-swap neighbourhood. In the
  1M SNR 1.5 record, LS0 ended certified after 2 moves at F = −696.60, while F(S₀) = F(HPM-hat) = −681.43
  (`eval.bin.json fit.meta.ls0`, `selection`). So D-b and D-c alone do not give HPM-hat = S₀ on our data.
- **Provenance (CHECKED-ON-DATA).** In the same record the HPM was first scored in the **calibration pilot**
  (`fit.meta.hpm_phase = "pilot"`, a Gibbs flip at φ = 0.818), not in a final island. So item 2 of §5.2 matters in
  practice.

**5.6 Stores (CODE).** `top` holds the 40p+1 best distinct models by F; two calibration stores hold 20p each
(v3 `cpp/v3_ledger.h:72`, `:78`). They feed V (§3.2) and the list fields (§4.4). v4 final islands drop store offers below
τ_cal, the (40p+1)-th best F among inherited models (`include/v4/offer_floor.h:5-8`, `store.h:183-190`). The HPM
candidate is updated before that test (`store.h:443-447`), so the floor does not affect HPM-hat.

---

## 6. Budgets

**6.1 v3 formulas (CODE).** v3 `v3_preprocess.R:19-33` (`v3_budgets`), `v3_run.R` (`v3_run_settings`).

| symbol | value |
|---|---|
| K | min(p, ⌊n/2⌋) |
| B | min(⌊√n⌋, ⌊√p⌋, 16) |
| ell | ⌈log₂(n + p + 1)⌉ |
| L | max(4, ⌈log₂(n + 1)⌉) |
| Hm | 4 |
| R' | 4 |
| N₀ | max(2500, n, p) |
| H₀ | ⌈512 N₀ / 2500⌉ (pilot and diagnostic islands) |
| T₀ | max(1000, ell²) (a cap T_e on the number of stages, not T) |
| tier e ∈ {0, 1} | (N, H, T_e) = 4^e (N₀, H₀, T₀) |
| T | length of the frozen grid (§3.2); at most T_e |
| LS0 cap | ell + \|S̃₀\| |

- Escalation: at most once, from tier 0 to tier 1, when a calibration trigger fires (§3.2).
- Exact branch: if Σ_{k≤K} C(p,k) ≤ (5H₀ + 4N₀)p the fit enumerates M_K and no SMC is run (v3 `v3_preprocess.R`).
  None of the 28 data sets of this task used it (START_MASS §1).

**6.2 v4 mode V (CODE).** K, B, ell, L, Hm as in §6.1 (`include/v4/calib_run.h:18-37`). Differences:
- N = 2,500 for every p, H = 512, tier 0 only, no escalation (`calib_run.h:38-41`, `include/v4/calib.h:7-11`).
- R' is a run parameter; production uses R' = 16 (`README.md` §2).
- Blocks have at most min(B, 14) members (`setup.bin.json B_blocks = 14`).

**6.3 Recorded budgets (CHECKED-ON-DATA).** Sources: `records/p1m_s1/<run>/{calib.bin.json, setup.bin.json, island_1.bin.json}`.

| run | n | p | K | N | R' | T | L | Hm | blocks J |
|---|---|---|---|---|---|---|---|---|---|
| 1M SNR 3, index order (901) | 500 | 10⁶ | 250 | 2500 | 16 | 12 | 9 | 4 | 76,567 |
| 1M SNR 3, shuffled (901-perm) | 500 | 10⁶ | 250 | 2500 | 16 | 34 | 9 | 4 | 76,534 |
| 1M SNR 2, shuffled (902) | 500 | 10⁶ | 250 | 2500 | 16 | 29 | 9 | 4 | 76,532 |
| 1M SNR 1.5, shuffled (903) | 500 | 10⁶ | 250 | 2500 | 16 | 29 | 9 | 4 | 76,554 |
| 1M SNR 1, shuffled (904) | 500 | 10⁶ | 250 | 2500 | 16 | 6 | 9 | 4 | 76,564 |
| R1a (p = 5000, S1_07) | 500 | 5000 | 250 | 2500 | 16 | 12 | 9 | 4 | 391 |
| R1b (p = 10⁵, index order) | 500 | 10⁵ | 250 | 2500 | 16 | 7 | 9 | 4 | 7,718 |
| R1c (p = 10⁵, shuffled) | 500 | 10⁵ | 250 | 2500 | 16 | 24 | 9 | 4 | 7,722 |

- All eight: mode V, commit e993ece2, bounded rule with I_max = 0, label-major kernel, truncated partition.
- S1/S2 (v3): tier, N and T per fit are in the stored fits; they are tabulated in EVIDENCE.md (F2).
- **For the theorem:** in the v4 records N does not grow with p (N = 2,500 at p = 10⁶), and one round has
  m = p + B + 2 ≈ 10⁶ steps. A statement with N → ∞ or N ≥ p does not describe these runs.

---

## 7. Random number streams

**7.1 v3 (CODE).** Generator xoshiro256**, one serial stream per island, seeded by `x = seed · 2³² + stream`
(v3 `cpp/v3_util.h:43-61`).
- Stream map (v3 `v3_run.R:7-40`): 0 = pilot tier 0; 1–4 = diagnostic islands tier 0; 5 = pilot tier 1; 6–9 = diagnostic
  islands tier 1; **10–13 = final islands 1–4** (`cpp/v3_core.cpp:443-452`: `seed_stream(seed, 9 + r)`).
- Within an island all particles draw from the island's single stream in serial order; there is no per-particle
  reseeding.
- Local searches and the start mode use no uniforms.

**7.2 v4 (CODE).** Generator Philox4x32-10, counter-based. Each uniform is a fixed function of its address
`(seed, role, tier, iter, island; phase, stage, particle, position, slot)` (`include/v4/rng.h:40-52`,
`src/island/island_run.h:237-240`, `:158`).
- Each particle has its own addresses for its π₀ draw (`island_run.h:679-693`), its round order
  (`island_pm.h:80-108`), each accept step (`island_pm.h:142`) and its resampling uniform (`island_run.h:316-336`).
- Final islands differ in `island`; calibration differs in `role`.

**7.3 Consequences under M-1 (PROVED-SKETCH).**
- Final islands are mutually independent given the calibration output, in both engines.
- Final islands are independent of the calibration randomness given the calibration output (grid, inherited models).
- Within an island, particles interact **only through resampling** (stages 1..T). In the terminal phase nothing is
  shared: each particle's path is driven by its own uniforms.

**7.4 Label-major batching in the 1M runs (CODE for the design; equality NOT CONFIRMED by me).**
- The 1M runs use the label-major kernel (`island_1.bin.json kernel = "label_major"`): a pass computes the Gibbs odds
  of many labels for each distinct support, finds each particle's first change, applies it, and repeats.
- Each particle still uses its own order (`src/island/island_lm.h:88`) and its own addressed uniforms (`:211`, `:369`);
  "bounded scoring" only skips labels that no particle will consume (`:269-277`).
- The engine's stated invariant (T3) is that the outputs are identical to the particle-major reference for any thread
  count and group size (`src/island/README.md:26-46`, `island_lm.h:37-41`). I read the design and these comments. I did
  not audit the body of `island_lm.h` line by line and did not run the T3 tests.
- If T3 holds, batching does not change the law of a particle path: the path is the same function of the same
  uniforms.

---

## 8. Differences between v3 and v4 (mode V) that matter for a theorem

| # | item | v3 (S1, S2) | v4 mode V (1M, R1a–c) | effect on a theorem |
|---|---|---|---|---|
| 1 | particles per island N | max(2500, n, p) · 4^tier | 2,500 for every p | the regime "N ≥ p" is false at 1M |
| 2 | final islands R' | 4 | 16 | pooling constant only |
| 3 | calibration | coded rule: diagnostic islands, rebuilds, one escalation | bounded rule; records have I_max = 0: pilot + preliminary grid only | the grid is data- and pilot-dependent in both; fewer checks in V |
| 4 | block partition | exact complete linkage on all columns, leaf-order packing | truncated linkage at r_n, packing by smallest column index, blocks ≤ 14 | π₀ and S̃₀ differ; both depend on column order |
| 5 | arithmetic | one scoring route ("bit form") | class A flip scores in the kernel; every accepted state is re-scored by the reference route (`island_run.h:252-256`) | Gibbs odds are exact up to rounding in both; M-2 covers it |
| 6 | Rao–Blackwell sum | double | exact integer sum of ⌊o_j · 2⁶³⌋ (`src/island/README.md:50-53`) | none (error ≤ 2⁻⁶³ per term) |
| 7 | random numbers | serial stream per island | addressed, per particle | none under M-1 |
| 8 | store floor | none | final-island store offers below τ_cal dropped | affects the list fields only; not PIP-hat, MPM-hat, HPM-hat |
| 9 | HPM tie rule | F, size, lexicographic | the same, then event key | none for a unique mode |
| 10 | round implementation | particle by particle | label-major batching | none if T3 holds (§7.4) |

Not different: state space and cap, prior, score, the four kernels, the round, the bridge recursion, resampling at
every stage, the terminal phase, the PIP and MPM formulas, the local-search rules, LS0.

---

## 9. Summary for the theorem, and items not confirmed

**9.1 The object (PROVED-SKETCH from §§2–5).** Given the data and the calibration output, the method is:
1. R' independent tempered SMC samplers on M_K with fixed grid, start law π₀ (full support), multinomial resampling at
   every stage, and one application per stage of a π_φ-reversible, irreducible, aperiodic kernel R_φ;
2. followed, in each island, by L + 4 further applications of R₁ to every particle, without resampling;
3. PIP-hat = average over islands, particles and the 4 measured rounds of the Gibbs conditional inclusion
   probabilities; MPM-hat = {PIP-hat > 1/2};
4. HPM-hat = argmax of F over every model scored, where the scored set also contains deterministic models
   (block tables, the LS0 path) and calibration models.

**9.2 What is and is not available without new assumptions.**
- Available: invariance and reversibility (§2), unbiasedness of Ẑ_r and of the Ẑ-weighted averages (§3.3), the
  identity E[o_j] = P(j ∈ S) (§4.2), the deterministic facts D-a to D-c (§5.5).
- Not available: any rate for R₁ or for the SMC error at the recorded budgets (N = 2,500, T ≤ 34, L + Hm = 13 rounds at
  p = 10⁶). Any statement "PIP-hat is close to PIP" needs an assumption or a proof about mixing or about the bridge.
  **CONJECTURE** status until F4.
- The start law enters only through π₀ > 0, the independence proposal and the first weights. π₀(S₀) is not used
  anywhere in §9.1.

**9.3 Not confirmed.**
1. v4 start-law code (`src/setup/start.cpp`, `tables.cpp`, `include/v4/setup.h`) was not read line by line (§1.6).
2. The body of `src/island/island_lm.h` and the T3 equality were not audited or re-run (§7.4).
3. v4 class-A scoring formulas (`include/v4/island/kernel.h` `eval1`, `eval8_add`) were not checked against §1.4.
4. v4 `sum_mode = "blocked"` (`calib.bin.json`) was not read; I assume it only fixes a floating-point summation order.
5. v3 score cache (`cpp/v3_runtime.h`, `cpp/v3_holder.h`) was not read; a cache returns the same score, so it should not
   change the law.
6. v3 `v3_calib.R` and `v3_run.R` are cited by function, not by line, except `v3_run.R:7-40`.
7. Duplicate-column groups (v3 `cpp/v3_core.cpp:742-760`; v4 `src/setup/corr.cpp:62-66`) are computed and reported; I did
   not find a use that changes the kernels, but did not trace every use.
8. `truth.json` of the shuffled v4 records says `design = "IND"`, `rho = 0.0` while `generator_info.rho_generating = 0.6`
   (AR(1) columns, then shuffled). The field looks like a label for the evaluator, not the generating design. To be
   stated correctly in EVIDENCE.md.
