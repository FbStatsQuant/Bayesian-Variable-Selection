# SMC-PERF, Designer A: experiments requested

> Phase 2 note: `../JOINT_PLAN.md` replaces this file for what runs (same seeds and definitions; the tranches, the
> decision rule of the rule test and the S1 p = 5,000 layout changed after the exchange with Designer B).

2026-11-27, revision 3 (owner addition, owner priorities and owner framing applied: feasible cells only, no prior arm). The manager runs everything. Reasons and evidence: `DIAGNOSIS.md`.
The urgent part (the first two tranches of E1) is in `REQUEST_NOW.md`. No experiment here is a campaign; each is a
pilot on fresh seeds that decides between two options, and each proposal stops at "recommended".

Spec blocks use the brief's fields, as in `DIAGNOSIS.md` §3.

## 0. Common rules for every NOTS experiment

- **Seeds.** Data: `gen_data` of `Experiments/S1S2/harness/generate.R`, `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`.
  **All NOTS experiments use reps 141 and above.** Reps 101–140 were used by my Owls screen (E0: oracle and prior
  re-scoring, no sampler), so I keep them out of any claim. Reps 1–100 are diagnosis seeds.
- **Method seed.** `method_seed_of(data_seed, "smcbvs")` (`harness/methods.R:14`), the campaign rule, in every arm. A
  variant arm uses the same data and the same method seed as the baseline, so every comparison is paired by fit.
- **Baseline.** v3.1.1 frozen, same harness call as the campaign
  (`Rscript harness/run_one.R --method smcbvs --setting ID --reps LO-HI`), 1 CPU per task, 24 h wall limit.
- **Variants** live on a copy of the engine, never in the frozen tree. Each differs from the baseline by the single
  change defined below.
- **Records.** The campaign json and rds, in a separate output tree. Two additions to the rds from the harness
  copy, with no engine change: (i) `pip_r`, the per-island PIPs of the final run (the engine returns it,
  `v3_run.R:160-162`; rule R3 of E3 needs it); (ii) the calibration triggers of every tier
  (`flags$triggers_by_tier`, built at `v3_calib.R:182`; criterion checks of E2 use it). The final particles are not
  requested: the engine does not return them and no experiment here needs them.
- **Cost.** core-h are fit time, estimated from the stored campaign timings of the same settings
  (`out/timing_per_fit.tsv`). Billed CPU-h = 2 × core-h (Slurm bills a 1-CPU task as 2 CPUs).
- **Node type.** The S1 campaign fits ran mostly on Xeon Platinum 8468 nodes, which are 1.3–2.0 times faster than the
  Xeon Gold 6230 nodes (`out/12_rules_sacct.txt`). S1 estimates assume Platinum nodes; on Gold nodes S1-5000 can cost
  up to twice as much. Paired arms should be pinned to one node type (`--constraint`), or run time compared within type.

Setting slices used below. Following the owner framing, they are feasible cells only (no S1 SNR ≤ 1, no S2 ν ≤ 2.07),
plus one small low-signal guard slice:

| Slice | Settings | Why |
|---|---|---|
| **S2-hi** (24) | S2_009, 010, 019, 020, 029, 030, 039, 040, 049, 050, 059, 060 (n = 50) and S2_069, 070, 079, 080, 089, 090, 099, 100, 109, 110, 119, 120 (n = 100): every ρ and beta-type at ν ∈ {3.52, 6} | the only S2 cells where recovery is possible; nothing is left out by ρ or beta-type |
| **S2-guard** (2) | S2_006 (n = 50, ρ = 0, beta-type 1, ν = 0.71), S2_056 (n = 50, ρ = 0.7, beta-type 2, ν = 0.71) | low-signal guard slice, for E2 only: 2,196 of the 5,214 escalations are at n = 50, ν < 1, so this is where C1 changes most. Not a recovery target |
| **S1-500** (4) | S1_03, S1_04, S1_11, S1_12 (p = 500, SNR 2 and 3) | S1 at low cost |
| **S1-5000** (2) | S1_07 (n = 500, SNR 2), S1_16 (n = 1,000, SNR 3) | where the S1 compute is |

## E0. Oracle and prior screen on fresh seeds (Owls) — done

- **Purpose.** Check that the information ceiling and the prior ranking of the diagnosis are not artefacts of reps 1–100.
- **Run.** `scripts/04_oracle_prior_screen.R out/screen_fresh_101_140.tsv 8 101 140 '^S'`: 5,440 data sets, 114 s on 8 cores.
- **Result.** Oracle = S0 in 332/640 (S1) and 575/4,800 (S2). Upper bound B: engine 311 / 293; h = 2/p 314 / 315;
  h = 5/p 311 / 381; h = 10/p 301 / 386; BB(1,1) 297 / 339. Same ordering as reps 1–100.
- **Second Owls screen, also done** (`scripts/10_cheap_levers_all_methods.R`, reps 1–100): the theory-cheap levers
  BB(1, p^u) and g = c·n, and every benchmark's selected model scored with our posterior. Result in `DIAGNOSIS.md` §2.3–2.4.
- **Still to do on Owls, free:** the same script on reps 141–160 after E1, to give the per-fit oracle and the A/B bounds
  that E3 is compared with.

## E1. Fresh-seed baseline (shared control arm)

- **Purpose.** (i) Test the selection rules of E3 on fits that nobody has looked at. (ii) Control arm for E2.
- **Run.** Baseline v3.1.1, no change.

| Slice | Reps | Fits | core-h |
|---|---|---|---|
| S2-hi | 141–160 | 480 | 144 |
| S1-500 | 141–160 | 80 | 3 |
| S1-5000 | 141–144 | 8 | 32 |
| S2-guard | 141–160 | 40 | 3 |
| **Total** | | **608** | **182 (364 billed)** |

- **Output.** Campaign records plus the two additions of §0.
- **Order.** As in `REQUEST_NOW.md`: S2-hi n = 50 and S1-500 first (58 core-h), then S2-hi n = 100 (89). S1-5000 and
  S2-guard (35 core-h) are needed only as the control arm of E2 and can wait for the decision to run E2.

## E1b. Second method seed (noise yardstick)

- **Purpose.** How much two baseline runs differ on the same data, so that E2 has a reference.
- **Run.** Baseline v3.1.1 on the 12 S2-hi settings with n = 50, reps 141–145, with
  `method_seed = method_seed_of(data_seed, "smcbvs") + 5000000` (cannot collide with another method's seed, which
  differ by multiples of 10,000,000). 60 fits.
- **Output.** r0 = share of the 60 data sets where the two baseline runs give the same HPM; d0 = median over data sets of
  max_j |PIP_j(run 1) − PIP_j(run 2)|; the distribution of |Δ log Ẑ|.
- **Cost.** 14 core-h (28 billed).

## E2. Calibration variant C1

- **Purpose.** Test whether the escalations caused by an unconverged rebuild loop buy anything. Diagnosis: 4,913 of
  5,214 escalations had `grid_unconverged` and no tier-0 E2; they cost 1,864 of 3,278 core-h.
- **Spec block.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`
- **Pre-declared definition** (engine copy; nothing else changes).
  - **C1.** In `v3_calibrate` (`Scripts/SMC_BVS/core/v3_calib.R:154`), the escalation test becomes
    `fired <- any(unlist(a$triggers[setdiff(names(a$triggers), "grid_unconverged")]))`. `grid_unconverged` is still
    computed, stored and reported. At tier 0 the last rebuilt grid is frozen, as tier 1 does today (METHODOLOGY §6.7, rebuild loop).
    E1, E2, E3, forced pilot steps, a failed grid construction and `local_limit` escalate as before.
- **Run.** C1 on all 608 E1 data sets, same method seeds.
- **Not requested: C2** (C1 plus at most 2 rebuilds, `seq_len(min(cs$ell, 2L))` at `v3_calib.R:85`; projected −70%).
  It shortens the rebuilds that V11 relies on ("the competing pair is in V after the rebuilds"), so it has a theory
  cost that C1 does not. It is recorded here only as a possible follow-up if C1 passes.
- **Pre-declared criteria** (variant against baseline, paired by fit; HPM = engine `hpm`).
  1. *No computational failure* that the baseline does not have.
  2. *Exact recovery not worse:* (wins − losses) / fits ≥ −0.02, pooled and in each suite, for both the HPM and the MPM.
  3. *Same answer up to seed noise,* on the 60 data sets of E1b: share of identical HPMs ≥ r0 − 0.10, and median
     max_j |ΔPIP_j| ≤ 1.5·d0.
  4. *Evidence check not worse:* the share of fits with `log_Z_list − log_Z > 1` rises by at most 2 points.
  5. *Useful:* total fit time at most 75% of the baseline on the same fits.
  The tolerances 0.02, 0.10, 1.5, 2 points and 75% are fixed here and will not be changed after the runs.
- **Stop rule.** Run S2-hi n = 50 first. If criterion 1, 2 or 5 fails there, stop E2.
- **Output.** Per slice: paired table of HPM, MPM, exact, Hamming, max |ΔPIP|, Δ log Ẑ, flags, tier, fit time; the
  tier-0 trigger sets of the baseline fits that escalated (this fills the gap noted in `out/08_tier0_triggers.txt`).
- **Cost.** Projected 101 core-h (S2-hi 77, S1-500 3, S1-5000 20, S2-guard 1), 202 billed. Worst case if C1 saves
  nothing: 182 core-h.
- **Theory note.** C1 changes the wording of §6.9 only; the escalation decision is still taken before any final
  randomness, and the target and the frozen-run identities are untouched.

## E3. Selection rules and evidence check (post-processing of E1, no compute)

- **Purpose.** Confirm on fresh fits that the reported model should be the HPM or the list-PIP MPM instead of the
  pooled-PIP MPM (diagnosis seeds: +62 and +68 exact recoveries).
- **Spec block.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: selected model = HPM (METHODOLOGY §6.10); reported MPM = {j : list PIP_j > 0.5}, list PIPs = the engine's PIPs renormalised over its stored top-model list`. Theory cost: CHEAP.
- **Pre-declared definitions** (all read from the stored record; no refit).
  - **R0** (current): {j : pooled SMC PIP_j > 0.5}, the record's `selected`.
  - **R1** HPM: `extra$hpm`, the decision of METHODOLOGY §6.10.
  - **R2** list-MPM: `extra$mpm_list` = {j : `pip_list`_j > 0.5}, where `pip_list` is the engine's PIP renormalised over
    its stored top-model list.
  - **R3** Ẑ-weighted MPM: PIP_j = Σ_r Ẑ_r·PIP_rj / Σ_r Ẑ_r over the 4 islands (the secondary estimator of §6.11),
    threshold 0.5. Needs `pip_r` (§0); skipped if it cannot be stored.
  - **R4** HPM ∪ MPM: the union of R1 and R0 (secondary; best Hamming at ν = 6 on diagnosis seeds).
  - **EV flag:** `log_Z_list − log_Z > 1` nat (the SMC evidence is below a certified lower bound by more than the 1 nat
    used by E1 and E2).
- **Endpoints.** Primary: exact recovery, R1 against R0 and R2 against R0, exact McNemar test, two-sided 0.05 each,
  pooled over the 568 fits of S2-hi, S1-500 and S1-5000 (the guard slice is reported apart); also reported by suite and by slice. Secondary: mean paired differences in Hamming, F1, TP
  and FP with a paired bootstrap 95% interval (resampling data sets within setting); R3 against R0; the EV flag rate and
  the recovery of each rule inside flagged fits; recovery as a share of the oracle ceiling (E0 script on reps 141–160).
- **Decision rule.** Recommend a rule for the reported model if its exact recovery is significantly higher pooled, is
  not lower in either suite, and its mean Hamming is not higher by more than 0.05 in either suite. If both R1 and R2
  pass, R1 is preferred as the selected model (it is the theory's decision) and R2 as the reported MPM.
- **Power, stated in advance.** From reps 1–100, the 480 S2-hi fits should give about 24 discordant fits for R1 (18 to
  6, p ≈ 0.02) and 16 for R2 (15 to 1). R1 is therefore borderline at this size; R2 is not.
- **Cost.** 0.

## Not requested

- No slab variant (no gain on the screen; breaks the closed-form g = n marginal of T01–T04).
- No BB(1,1) arm (route-breaking) and no BB(1, p^u) or g = c·n arm: the screen `out/11_levers_methods.txt` bounds them
  and none gives a net gain. No PIP-threshold or BFDR decision rule (the stored records already answer them).
- No C2 calibration arm (theory cost on V11).
- No sampler arm for any size prior. In revision 2 a Bernoulli(10/p) arm was listed as optional; it is withdrawn under
  the owner framing: the screens bound every prior lever, none gives a clear gain at low theory cost, and the manager's
  subset enumeration (`../experiments/E0_subset_enum/E0_REPORT.md`) agrees (BB(1, p/4) flips 8 of 680 data sets).
- No run in S1 SNR ≤ 1 or S2 ν ≤ 2.07, beyond the 2 guard settings (40 fits per arm).
- No 100-seed campaign.

## Total

| Experiment | Decides | core-h | billed CPU-h | Priority |
|---|---|---|---|---|
| E0 Owls screens | ceiling; prior levers | 0 | 0 | done |
| E1 baseline | option 1 against option 0; control arm | 182 | 364 | 1 |
| E3 rules (post-processing) | option 1 and option 3 | 0 | 0 | 1 |
| E1b second seed | yardstick for E2 | 14 | 28 | 2 |
| E2 C1 | option 2 against option 0 | 101 | 202 | 2 |
| **Total (full package)** | | **297** | **594** | |

Minimum package (`REQUEST_NOW.md`: E1 on S2-hi and S1-500, plus E3): 147 core-h, 294 billed. It decides option 1.
All runs fit in 100 NOTS slots. E1 can be shared with Designer B's requests if
they need a fresh-seed baseline on the same settings.
