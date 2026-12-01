HANDOFF to THM5 lead, unreviewed

# Draft request to Engineering: how the sampler reaches the true model (Maker-Fable, 2026-12-01)

State: a draft, not sent. Read `ENGINE_NOTES.md` first; the stored records already answer part of the judge's list (where the best model is first scored, and what the start-mode local search does).

All items are read-only for the engines. Where a re-run is needed, a driver outside the engine is acceptable, as in START_MASS. For v3.1.1 the members of `v3::Engine` are public, so a driver can repeat the stage loop of `run_island_s` (`v3_engine.h` l.274–368) and the round of `one_round` (l.202–214) with logging between the calls. Such a run is acceptable if it reproduces the recorded `init_hash` and log Ẑ_r of the stored fit; if it cannot, a new seed is acceptable and should be stated.

## Hypotheses to separate

- H1 (moves): the Gibbs sweeps carry particles to S₀; many particles arrive independently.
- H2 (selection): few particles arrive, and resampling multiplies them.
- H3 (temperature): arrival needs the intermediate temperatures; sweeps at φ = 1 from the same start do not arrive in the same number of rounds.
- H4 (landscape): from the states the particles occupy, each missing true predictor has favourable conditional odds, so that a sweep adds them (a cascade); or, on the contrary, the first additions are uphill.

## Requests, in order of value

**R1. From stored records, no run (tests H4).** For the 20 S1/S2 data sets of START_MASS §1: the provenance of the best model (phase, stage, φ, mechanism), and the LS0 result (number of moves, returned F, F(S₀)), as already stored for 1M in `eval.bin.json`. Format: one table row per data set.

**R2. Accepted hits, typical particles and ancestry (tests H1 against H2).** Re-run with logging, on: S1_03 rep 1, S1_07 rep 2, S2_070 rep 1, S2_090 rep 1 (successes with log π₀(S₀) from −9 to −33), S2_089 rep 1 (failure), and one 1M-type run if feasible (the p = 1e5 shuffled run is enough). Per island and per stage, after resampling and after the round:
- the number of particles at S₀, and the histogram of (number of true predictors held, number of nulls held) over particles;
- the number of distinct ancestors, at the stage of first arrival, of the particles at S₀ (how many lineages reach S₀ on their own);
- for the first 20 particles that become S₀: stage, φ, the move that made the change, the parent model, and the log odds of that move at that φ and at φ = 1.
Format: JSON or CSV per island. Note that "first scored" in the ledger is not "first occupied"; we need the accepted changes.

**R3. Runs without the temperature path (tests H3).** Same data, same N and seeds where possible, engine unedited (the grid, L and the initial states are arguments of `run_island`):
- grid (0, 1) with L set to the stored T + L, so that the number of rounds is the same;
- the same with all particles started at the start mode, and at the empty model.
Report per round the quantities of R2, and whether the median model equals S₀.

**R4. Conditional odds at the states the particles occupy (tests H4).** At the end of the bridge and at each measured round, for a random sample of 200 particles per island: for each true predictor and for the 20 nulls with the largest recorded o_j, the recorded o_j, and the model size. From these: the minimum over sampled particles of o_j for true predictors, the maximum for nulls. This says whether the recorded probabilities are on the right side of 1/2 particle by particle, or only on average.

**R5. Static check on the truth lattice (tests H4), cheap.** For each data set of R2 and for every subset A of S₀ (at most 1,024 models): F(A), and for each j in S₀ \ A the log odds of adding j at φ = 1. This shows where single additions of true predictors are uphill.

## For 1M
Per-move logging is not in the engine. Acceptable substitutes: per-stage particle supports from checkpoints, if the checkpoint interval can be set so that one is written at every stage boundary; or R2–R5 on the p = 1e5 and p = 5,000 analogues only.
