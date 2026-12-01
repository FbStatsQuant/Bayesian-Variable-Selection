# THM5: diagnostics request to Engineering (read-only)

From: THM5 Lead (Theory). Route: Theory Manager → HQ → Engineering. Date: 2026-12-01.
Builds on Maker-Fable's unsent draft (`origin/dept/theory-smcthm:Theory_work/Dept/smcthm/T5_HANDOFF/ENG_REQUEST_draft.md`)
and Maker-Astra's priorities (`astra/MECHANISM.md` at 3b8138cf). Those are superseded by this file.

## 0. Ground rules

- **Engines frozen.** S1/S2: v3.1.1 = tag `method-v3.1.1-listpip` (ext/smcbvs_core@7100bb3b). 1M: p1m-freeze-F2 = e993ece2.
  Nothing in either engine may be edited. Every logger is a driver **outside** the engine, as in START_MASS §5
  (for v3 the `v3::Engine` members are public, so a driver can repeat `run_island_s`, v3_engine.h l.274–368, and
  `one_round`, l.202–214, logging between calls).
- **Re-runs.** A logged re-run is acceptable if it reproduces the stored island's `init_hash` and log Ẑ_r (and, for 1M,
  `output_hash`). If it cannot (e.g. the S1/S2 BLAS last-bit issue of START_MASS §3), a fresh seed is acceptable: state
  it, and report the re-run's own MPM, PIP margins and log Ẑ next to the stored ones.
- **Data.** 1M: the stored NOTS `data.bin`/`setup.bin` (hashes as in START_MASS §3). S1/S2: the regenerated data sets
  verified in START_MASS §3.
- **Notation.** S₀ = truth; for a model S, `miss(S)` = |S₀ \ S|, `add(S)` = |S \ S₀|. F(S) = log γ₁(S) (the posterior
  score). lg0(S) = log ϖ(|S|) + comp(S) (the stage-0 score). For a Gibbs flip of j at state S:
  Δ₁ = F(S∪j) − F(S∖j) and Δ₀ = lg0(S∪j) − lg0(S∖j). The engine's Gibbs log-odds at temperature φ is
  (1−φ)Δ₀ + φΔ₁ (v3_engine.h l.14, l.95–97, l.113–132). Please report **both** Δ₀ and Δ₁ wherever a log-odds is asked.
- **Format.** One directory per data set: CSV (or JSONL) tables plus a README with commands, engine hash, driver
  sha256, seeds, and wall time. Plain numbers, natural logs.

## 1. Why we ask: the hypotheses

The old Theorem 5 assumed the start law concentrates on S₀. START_MASS shows that is false where the sampler succeeds.
We must find **which part of the algorithm moves particles to S₀ from a poor start**, and state the theorem's assumption
on the design/posterior so that it covers that part. Candidates:

- **H-T (terminal repair).** The L burn-in rounds at φ = 1 alone repair any bridge end. If true, the theorem needs no
  assumption on π₀ or on the bridge.
- **H-C (cascade).** Starting from the truths the start law already holds, the missing truths become favourable one at a
  time (each addition lowers the residual), at φ = 1 or along the path. A truth-lattice condition would then suffice.
- **H-P (path blending).** At some states a missing truth is unfavourable at φ = 1 (Δ₁ < 0) but favourable in the
  blend (1−φ)Δ₀ + φΔ₁ at an intermediate φ. Tempering then opens a door that φ = 1 keeps shut. 903 (SNR 1.5) is the
  test case: steepest ascent from its start mode stops at a certified local maximum 15.2 below F(S₀)
  (`eval.bin.json fit.meta.ls0`: moves 2, `no_improvement`, returned F −696.60; F(S₀) −681.43), yet S₀ was first scored at
  φ = 0.818.
- **H-S (selection).** Few particles reach S₀ (or a superset of S₀); resampling multiplies them.
- **H-D (diversity).** Success needs particles away from the start mode: some π₀ draws, or the islands, start nearer S₀.

## 2. Requests, in priority order

### E1. Static scan of the truth lattice and its null shell. No SMC. Cheap. **Highest priority.**
**What.** For each data set in the run list (§3), for every A ⊆ S₀ (≤ 2¹⁰ = 1024 subsets):
1. F(A), lg0(A), |A|;
2. for each j ∈ S₀ \ A: Δ₁ and Δ₀ for adding j to A; for each j ∈ A: Δ₁, Δ₀ for deleting j;
3. the 20 nulls k with the largest Δ₁ for adding k to A, with their Δ₁ and Δ₀, and the corresponding top 20 by Δ₀
   (the strongest null competitors);
4. for A = S₀ and for A = S₀ ∪ {k} with k among the top-20 nulls of item 3: Δ₁, Δ₀ for deleting each member.
For 1M, items 3–4 cost one rank-one update per null per subset (≈10⁹ for 1024 subsets). If that is too heavy, do all
1024 subsets for items 1–2, and items 3–4 only for the subsets with |A| ≥ s₀ − 3, the subsets on the start-mode-to-S₀
chains, and A = start mode ∩ S₀.
**Also:** the same items 1–3 for the start mode itself and for every model on the stored LS0 path (centre, each move,
returned), and for the 903 LS0 return T*: the full list of Δ₁ for all single flips and swaps that score within 10 of
F(T*) (how deep the trap is), and the best two-move improvement from T* if it can be found by a restricted search.
**Why.** Tests H-C and H-P directly, and gives the null-competition margins on supersets of S₀ that every candidate
assumption needs. It is the data check of the assumption we are going to propose; it does not depend on any run.

### E2. What is already stored, per data set. No run.
**What.** (a) The LS0 summary (moves, termination, centre F, returned F, the path with each move's type: add/delete/swap,
and the variable(s) involved) for the 20 S1/S2 data sets; for 1M it is in `eval.bin.json` but the path is not, so give
the path if a re-run of LS0 alone is cheap (it is deterministic from the start mode). (b) The provenance of the best
model (phase, stage, φ, mechanism) for S1/S2, if the rds or json holds it; say so if it does not. (c) Per island and per
measured round: PIP of every true predictor and of the 20 largest nulls (from `rb_round`/`island_*.bin` if stored), and
the per-island MPM. (d) The per-stage `stage_table` already in the S1/S2 rds (`extra$stage_table`), as CSV.
**Why.** (a) tells us whether an increasing single-move path from the start mode exists (H-C) on S1/S2 as on 1M.
(c) tells us whether islands agree at the end (an island-to-island check of the terminal law) and whether the
terminal rounds look stationary (round-to-round stability), which H-T predicts.

### E3. Logged re-run: arrival, amplification, ancestry. **Main request.**
**What.** One island (island 1) per data set of the logged-run list (§3), same N, grid, L, Hm. Record, at every bridge
stage after resampling and after the round, and after every burn-in and measured round:
1. the histogram over particles of (miss, add), and the count of particles with miss = 0 (supersets of S₀) and at S₀;
2. the number of distinct ancestors (at stage 0) of the particles with miss = 0, and of those at S₀;
3. the **first 50 accepted transitions** into a state with miss = 0, and the first 50 into S₀: stage, φ, phase,
   mechanism (Gibbs j / uniform swap / neighbour swap / independence), the parent state's (miss, add), the move's
   log-odds at that φ (and Δ₁, Δ₀ separately), and the particle's stage-0 ancestor's (miss, add);
4. the first **scored** S₀ event (as the ledger defines it) next to the first **accepted** one;
5. at the end of the bridge, after burn-in, and at each measured round: for a random sample of 200 particles, the
   recorded pre-Gibbs o_j for every true predictor and for the 20 nulls with the largest island PIP, with the particle's
   (miss, add) and |S|.
**Why.** 1–2 separate H-S from fresh arrivals (H-D); 3 shows the mechanism and temperature of the first real entry and
whether the entering move had Δ₁ < 0 (H-P); 4 separates scored from accepted; 5 shows whether the measured
probabilities are on the right side of 1/2 particle by particle or only on average, which decides between a per-state
condition and a stationarity (averaging) condition in the theorem.

### E4. Controls without the path. Tests H-T and H-P.
**What.** Same data, same N and island seeds, unedited engine (the grid, L and the initial states are arguments of
`run_island`):
- (a) grid (0, 1), with L replaced by the stored T + L (same number of rounds);
- (b) the stored grid, all N particles started at the start mode (`init_states`);
- (c) φ = 1 only (grid (1)): all N particles started at the LS0 return (for 903, the trap T*), L = T + L;
- (d) the stored grid, all particles started at the empty model.
Report E3 items 1, 3 and the island MPM and PIP margins per round.
**Why.** If (a) and (c) recover S₀ as well as the stored run, H-T holds and the theorem can rest on terminal repair; if
(b)/(d) recover and (a)/(c) do not, the path does the work (H-P); if only the stored run recovers, diversity of the π₀
draws matters (H-D).

## 3. Run lists

- **Static (E1, E2):** all 25 data sets of START_MASS §1, plus the stored p = 1e5 (R1b index order, R1c shuffled) and
  p = 5000 (R1a) records under `records/p1m_s1/`.
- **Logged (E3), in priority order:**
  1. 1M SNR 1.5 shuffled (903; the trap case), island 1. If a 1M logged run is infeasible, R1c (p = 1e5 shuffled) first
     and say so.
  2. 1M SNR 2 shuffled (902) island 1; 1M SNR 3 shuffled and index order (901 pair) island 1.
  3. S1_03 rep 1, S1_07 rep 2, S2_070 rep 1, S2_090 rep 1 (successes, log π₀(S₀) from −9 to −33).
  4. S1_06 rep 1 and S2_089 rep 1 (failures), and 1M SNR 1 (904) if cheap.
- **Controls (E4):** 903 and S2_090 rep 1 first; then 902 and S1_07 rep 2.

If 1M per-stage logging is too costly, per-stage particle supports from checkpoints at every stage boundary are an
acceptable substitute for E3 items 1–2, with items 3 and 5 on R1c only.

## 4. Order of delivery

E1 and E2 first (no SMC; they let us check the candidate assumption). Then E3 on 903 (or R1c), then E4 on 903 and
S2_090 rep 1, then the rest. Partial deliveries are welcome; each delivery should name the commit/paths it lands in.

## 5. Addendum A (2026-12-01, same day): two additions, both for the theorem's two hypotheses

The theory has converged on two hypotheses: (i) **discovery**: most particles reach the neighbourhood of S₀ by the end
of burn-in; (ii) **local equilibration**: near S₀ the posterior's null predictors interact weakly, so a few rounds
equilibrate the particles there. (i) can only be measured on runs; (ii) is a property of the posterior that a static
scan can check.

**E3, add item 6 (per-particle visit flags; tests (i)).** For every particle of the logged island, record a flag
"was at S₀ at some elementary step (any label position) between the end of the bridge and the end of burn-in", and,
at the bridge end and at each burn-in round end, whether the particle contains every true predictor and how many
nulls it holds (so that the share in G_r = {S₀ ∪ V : |V| ≤ r}, r = 0, 1, 2, 3, can be computed). Round-end counts at S₀
(item 1) are only a lower bound on the visiting share; the flag is the quantity the theorem uses.

**E1, add item 5 (pairwise null interactions in the shell; tests (ii)).** At base S₀, for the top 200 nulls k by Δ₁
(adding k to S₀), and for every pair (k, l) with k in that top 200 and l either in that top 200 or among k's
neighbour-graph neighbours N(k) (the engine's B ≤ 16 neighbours): the interaction
I(k,l) = F(S₀∪{k,l}) − F(S₀∪{k}) − F(S₀∪{l}) + F(S₀), together with F(S₀∪{k}) − F(S₀) and F(S₀∪{l}) − F(S₀).
Also, for the 20 pairs with the largest |I(k,l)|, the same at bases S₀ ∪ {m} for the top 5 single nulls m.
Format: one CSV per data set (k, l, I, Δ₁(k), Δ₁(l), whether l ∈ N(k)). Priority: right after E1 items 1–2, on
the 1M successes (901 shuffled, 902, 903), then S2_090 rep 1 and S1_07 rep 2.
Why: a large positive I(k,l) between two nulls is the signature of a "two-null trap" (two correlated nulls that jointly
fit noise and hold each other in); the theorem's local condition excludes it, and this scan is how we check it holds
in our data.

## 6. Addendum B (2026-12-01): what is still missing to certify a stored run

The theorem's finite-data parts need two things the current requests do not give (THM5 plan §8, `PROOF_PLAN.md`).

**E3, add item 7 (occupancy inside the recording rounds; all islands).** For the logged runs, during each measured
round: for every particle, whether its state left G_R = {S₀ ∪ V : |V| ≤ R} at any elementary step before each Gibbs
label (it suffices to record, per particle and measured round, the maximum number of nulls held and whether a true
predictor was ever missing), **including the state at the start of the round** (the first-drawn label's pre-draw
state is the previous round's end state, i.e. the end of burn-in for the first measured round). R = 2, 3, 5. For one data set (903 first), do this for **all 16 islands**, not island 1 only
(this item alone needs no other logging; it can be a separate cheaper re-run of the terminal phase from stored or
re-generated bridge endpoints if those exist).
Why: the theorem's deterministic part bounds each reported inclusion probability's error by the band width plus the
share of recorded states outside the region; round-end counts do not give that share.

**E1, add item 6 (posterior mass outside the region; truth marks).** At base A = S₀ and at A = S₀ ∪ {k} for the
top 20 nulls k: the total addition odds Σ_{k ∉ A} exp(F(A∪{k}) − F(A)) over **all** nulls (one pass of rank-one
updates per base), the maximum single term, and, for every true predictor j, the deletion odds exp(F(A∖{j}) − F(A)).
Why: these give a rigorous upper bound on the posterior mass outside "truth plus a few extras" (layer by layer) and the
truth part of the band; without them the band condition cannot be certified, only falsified.
