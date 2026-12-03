# SMC-PERF, Designer A: diagnosis of SMC-BVS v3.1.1 on S1 and S2 (Phase 1, revision 3)

2026-11-27. Independent of Designer B. Revision 2 covered the owner addition: all six methods, the sacct and watch
logs, the TH-CHECKS cache, and the theory cost map. Revision 3 applies the owner framing: feasible cells only, simple
changes only, and "keep v3.1.1 as is" as a full option (option 0). Nothing was run on NOTS. Owls use: about 2.5 CPU-h (the wider
scope took it past the 2 CPU-h guide).

Data read: 13,600 SMC-BVS fits; 13,600 fits each of lasso_cv, scad, susie and bas_mc3 (81 BAS fits failed); 4,600 ASI
fits (S1 reps 1–100, S2 reps 1–25); 42 sacct files (27,124 task rows); the verdicts and check tables of 41 watch
logs; the TH-CHECKS E1 table (`../../theory_checks/p1_per_fit.tsv`, all 13,600 fits).
All data were regenerated with `harness/generate.R`; the engine score F(S0) recomputed on them equals the stored
`logpost_S0` to 1.9e-11 in all 13,600 fits. Sources are `out/NN_*` in this folder, written by `scripts/NN_*`
(list and commands in `README.md`); they are cited as [NN].

## 1. Answer in brief

1. **SMC-BVS is already on top or close to it wherever exact recovery is feasible.** S1 SNR 2–3: ASI 773, SMC-BVS 759,
   BAS 657 of 800. S2 ν = 6 (beta-type 1 or ρ = 0): SMC-BVS 515, BAS 443 of 800. S2 ν = 3.52: BAS 91, SMC-BVS 81.
2. **The largest limit is the data.** A best-subset oracle that is told s0 recovers S0 in 2,216 of 13,600 data sets;
   SMC-BVS gets 1,365 of them with the MPM and 1,427 with the HPM.
3. **At S2 ν = 3.52 the limit is the price of the prior, and it is a clean threshold.** Under BB(1,p) and g = n, S0 beats
   even the empty model only if ν exceeds about 5.2 (n = 50) or 4.6 (n = 100). At ν = 3.52 the true model is short by
   0.6–0.9 nats per variable, so it beats the empty model in 187 of 800 fits while the oracle finds it in 482.
4. **No theory-cheap prior change gives a clear gain.** Every lever that lowers the price enough for S2 adds false
   positives in S1 and at ν = 6, and the reverse. The engine's choice sits at the balance point.
5. **The selection rule and the PIP estimate lose 60–70 recoveries** that the engine already has (S2, n = 100, ν = 6).
   This is the one gain that is free and theory-cheap.
6. **Search is not a limit:** one fit in 13,600 where a better model exists than the reported HPM. BAS found that
   model too; no other benchmark model ever beats our HPM under our own posterior.
7. **About 57% of the compute goes to escalations triggered by an unconverged rebuild loop** (1,864 of 3,278 core-h).

**Verdict under the owner framing.** Keep v3.1.1 as it is for the slab, the model prior, the truncation, the σ² prior
and the kernel: no option there gives a clear gain at low complexity and low theory cost. One simple change is worth
making, the reported rule (option 1); one compute change is worth testing (option 2). I do not chase S1 SNR ≤ 1 or
S2 ν ≤ 2.07, and I request no experiment there beyond a 40-fit guard slice.

## 2. Evidence

### 2.1 Standing and ceiling, by regime (reps 1–100) [06][11]

| Regime | fits | oracle | SMC MPM | SMC HPM | BAS | ASI | best other | limit |
|---|---|---|---|---|---|---|---|---|
| S1 SNR 0.5 | 400 | 0 | 0 | 0 | 0 | 0 | 0 | data |
| S1 SNR 1 | 400 | 24 | 0 | 0 | 1 | 0 | 0 | data |
| S1 SNR 2–3 | 800 | 800 | 759 | 762 | 657 | **773** | SuSiE 555 | false positives |
| S2 ν ≤ 0.71 | 7,200 | 0 | 0 | 0 | 0 | 0 of 1,800 | 0 | data |
| S2 ν 1.22–2.07 | 2,400 | 83 | 2 | 2 | 9 | 2 of 600 | lasso 11 | data, then prior |
| S2 ν 3.52, bt1 or ρ = 0 | 800 | 482 | 81 | 87 | **91** | 26 of 200 | lasso 1 | prior price |
| S2 ν 3.52, bt2, ρ > 0 | 400 | 6 | 0 | 0 | 1 | 1 of 100 | lasso 18 | data (for subset methods) |
| S2 ν 6, bt1 or ρ = 0 | 800 | 764 | **515** | **570** | 443 | 96 of 200 | lasso 4 | prior, then rule |
| S2 ν 6, bt2, ρ > 0 | 400 | 57 | 8 | 6 | 12 | 2 of 100 | lasso 60 | data (for subset methods) |

- On ASI's 25 S2 reps, SMC-BVS has 126 against ASI's 96 at ν = 6 and 23 against 26 at ν = 3.52 (200 fits each).
- The oracle bounds methods that rank models by fit. Lasso is not one: in the contiguous block with equal positive
  effects (bt2, ρ > 0) it recovers S0 in 60 fits at ν = 6, more than the oracle's 57.
- **Where SMC-BVS is behind is partial recovery at middle signal.** ν = 3.52: mean true positives 2.3 (SMC-BVS), 3.2
  (ASI), 4.1 (BAS), and Hamming 5.30 / 4.84 / 4.97; BAS pays with 1.5 false positives per fit against our 0.11.
  S1 SNR 1: Hamming 7.66 / 7.11 / 6.69. The owner's framing puts S1 SNR ≤ 1 and S2 ν ≤ 2.07 out of scope.
- Fresh seeds 101–140 give the same ceiling: oracle 332/640 (S1) and 575/4,800 (S2) [`out/screen_fresh_101_140.tsv`].

### 2.2 Why ν = 3.52 fails: total evidence against total price [14][13]

F(S0) − F(∅) is the evidence for S0 (the g = n Bayes factor) minus the size price log C(2p−1, s0).

| S2 cell (bt1 or ρ = 0, 400 fits) | median evidence | price | S0 beats ∅ | oracle | HPM |
|---|---|---|---|---|---|
| n = 50, ν = 2.07 | 19.6 | 33.2 | 6 | 51 | 2 |
| n = 50, ν = 3.52 | 28.7 | 33.2 | 90 | 241 | 45 |
| n = 50, ν = 6 | 37.7 | 33.2 | 313 | 380 | 262 |
| n = 100, ν = 3.52 | 54.6 | 60.9 | 97 | 241 | 42 |
| n = 100, ν = 6 | 76.3 | 60.9 | 381 | 384 | 308 |

- Break-even at the population R²: ν = 5.16 (n = 50, s0 = 5) and 4.60 (n = 100, s0 = 10).
- TH-CHECKS E1 margin, all fits [16]: min t² > 2 × price is close to necessary (7 of 11,466 fits below it have
  HPM = S0) but not sufficient in S2. The HPM needs a ratio min t²/price near 3 in S2 (117 of 492 recovered at 2–3,
  367 of 581 at 3–5, at ν ≥ 3.52) but only 2 in S1 (19 of 21 at 2–3). The median ratio is 1.65 at ν = 3.52 and 3.47 at
  ν = 6. With n = 50–100 the variables must pay their price jointly, and the joint evidence is too small.
- In S1 at SNR 2–3 the evidence is 180–510 against a price of 54–77: the prior is irrelevant to detection there and
  only controls false positives.

### 2.3 Prior levers [11][06]

A+ is a local-search proxy of the mode (starts: ∅, our HPM and MPM, the BAS/ASI/SuSiE models). B adds a start at S0,
so it is an upper bound on exact recovery by the HPM under that prior.

| Prior | theory cost (brief) | S1 B | S2 A+ | S2 B | ν 3.52 A+ / B | ν 6 A+ / B |
|---|---|---|---|---|---|---|
| **BB(1,p), g = n (engine)** | — | 762 | 665 | 666 | 87 / 87 | 570 / 571 |
| BB(1,p), g = 4n | cheap | 776 | 569 | 571 | 57 / 58 | 503 / 504 |
| BB(1,p), g = n/4 | cheap | 742 | 590 | 596 | 55 / 58 | 530 / 533 |
| BB(1,p), g = max(n, p²) | moderate | 783 | 6 | 6 | 0 / 0 | 6 / 6 |
| BB(1,p^1.5), g = n | cheap | 785 | 51 | 51 | 0 / 0 | 50 / 50 |
| BB(1,p^2), g = n | cheap | 731 | 0 | 0 | 0 / 0 | 0 / 0 |
| BB(1,p^0.5), g = n | moderate | 739 | 677 | 735 | 128 / 152 | 529 / 560 |
| BB(1,p^0.5), g = n/4 | moderate | 688 | 722 | 760 | 123 / 147 | 588 / 600 |
| BB(1,1), g = n | route-breaking | 737 | 628 | 759 | 94 / 165 | 519 / 571 |
| Bernoulli(10/p) (ASI's), g = n | not on the map; hand-set | 743 | 631 | 892 | 99 / 260 | 510 / 580 |

(ν columns: the 800 fits with bt1 or ρ = 0. BB(1,1) and Bernoulli rows are from the first screen [06], whose proxy A
has no benchmark starts.)

- Cheap levers only make the prior stricter or change g; they gain at most +23 in S1 and lose 75–665 in S2.
- The lighter BB(1, p^0.5) lowers the price by at most log 2 per variable: +12 to +69 in S2, −23 in S1, with more
  false positives (0.12 against 0.05 per S2 fit). It does not help at ν = 6.
- Zellner–Siow, hyper-g/n, EB-g and g = √n give no gain [06] and break the closed-form marginal of T01–T04.
- Only Bernoulli(m/p) with m near s0 has a large upper bound, and it encodes the true size.
- The manager's subset enumeration on reps 101–105 agrees (`../experiments/E0_subset_enum/E0_REPORT.md`): BB(1, p/4)
  moves the gap by a median 2.4 nats and flips 8 of 680 data sets; S0 is the best subset of itself in 40 of 40 strong
  S1 sets and in 0 of 10 at every ν for bt2 with ρ ≥ 0.35.

### 2.4 Sampler, evidence and flags [06][11][05][07]

- **Mode finding.** S2_080 rep 29 (n = 100, ρ = 0.35, ν = 6): HPM = {112}, F(S0) is 15.9 nats higher, four islands agree,
  no flag. BAS selected S0 there. Of 58,636 benchmark models scored with our posterior, that is the only one above
  our HPM. Greedy search from ∅ fails to reach the HPM in 642 of the 665 S2 fits with HPM = S0, so the sampler does real
  work.
- `failure_type = search` (141 in S2) is not search: 86 have HPM = S0, 54 have F(HPM) ≥ F(S0), 1 is the miss above.
- **Evidence.** The SMC log Ẑ is below the certified list bound by more than 1 nat in 269 fits (median 2.4, max 13.2):
  224 of 1,200 at S2 n = 100, ν ≥ 3.52, 43 at n = 50, none in S1. 139 of them carry an E-flag. At n = 100, ν = 6 the
  island log Ẑ range exceeds 1 nat in 243 of 600 fits. E2 is therefore a real signal of separated modes, and it is
  under-sensitive.

### 2.5 Selection rule [03][05][13]

| Rule (stored output, no refit) | S1 exact | S2 exact | ν 6 exact / Hamming | ν 3.52 exact / Hamming |
|---|---|---|---|---|
| MPM, pooled SMC PIPs (reported) | 759 | 606 | 515 / 1.49 | 81 / 5.30 |
| HPM (the method's own decision) | 762 | 665 | 570 / 1.09 | 87 / 5.54 |
| MPM from list PIPs (`mpm_list`) | 760 | 673 | | |
| HPM ∪ MPM | 759 | 657 | 558 / 1.02 | 89 / 5.21 |
| PIP > 0.3 | 722 | 566 | 458 / 1.38 | 86 / 4.93 |
| PIP > 0.1 | 523 | 305 | 202 / 2.16 | 60 / 4.77 |

(ν columns: bt1 or ρ = 0, 800 fits.) Paired against the MPM over both suites, the HPM wins 90 fits and loses 28; the
list-MPM wins 75 and loses 7. Lower thresholds buy true positives at middle signal and lose exact recovery in S1 and
at ν = 6, so no threshold is better everywhere.

### 2.6 Compute and logs [03][07][08][12]

- Fit time: S1 1,931 and S2 1,347 core-h; calibration is 64% and 59% of it. S1 p = 5,000 at SNR ≥ 1 takes 1,884.
- 5,214 fits escalated. In 4,913 the tier-0 rebuild loop hit its cap ℓ and no tier-0 E2 fired; they cost 1,864
  core-h. 2,196 of them are at S2 n = 50, ν < 1, where no answer can change. (Tier-0 E1/E3 are not stored.)
- Projection from stage counts: without escalation on `grid_unconverged`, S1 1,169 and S2 656 core-h (−39%, −51%).
- Against the others, hours per fit: ASI 0.52 in S2 and 1.47 in S1 (sacct elapsed); SMC-BVS 0.11 and 1.21 (S1 from
  fit time, because batch 1 has no sacct record). BAS takes seconds, but 81 of its S2 n = 50 fits failed and its jobs needed up to 64 GB; SMC-BVS peaks at 1.9 GB.
- **Run times are not comparable across batches:** 1,210 tasks ran on Xeon Platinum 8468 nodes and the rest on Xeon Gold
  6230. SMC-BVS S1 fits are 1.3–2.0 times faster on the Platinum nodes (S1 p = 5,000 SNR 1: 4,181 s against 8,178 s).
- Watch logs: no SMC-BVS record failed; the STOP verdicts are BAS memory failures and md5 references not yet present.

## 3. Options

| # | Option | Expected gain (reps 1–100) | Theory cost | Risk |
|---|---|---|---|---|
| 0 | **Keep v3.1.1** | none | none | leaves 60–70 recoveries unreported |
| 1 | **Report the HPM; compute the MPM from list PIPs** (recommended) | exact +62 (HPM) or +68 (list-MPM): S2 606 → 665 / 673, S1 759 → 762 / 760; ahead of BAS at ν = 6 by 127 instead of 72 | CHEAP (rule only; the HPM is the decision of T21) | seen on diagnosis seeds; HPM Hamming is worse at ν = 3.52 (5.54 against 5.30); interface rule O10 changes |
| 2 | **Calibration C1:** `grid_unconverged` is a flag, not an escalation trigger (recommended, after E2) | no accuracy change expected; core-h −39% (S1), −51% (S2) | CHEAP (map row "escalation tiers"); the calibration stays frozen before the final run; §6.9 wording | projection, not a measurement; tier-0 E1/E3 unknown |
| 3 | **Evidence check:** flag `log_Z_list − log Ẑ > 1`; report list PIPs there | marks 269 provably low evidences, 130 of them unflagged today | none (reporting) | list PIPs need the store to hold the mass |
| 4 | **Lighter size prior BB(1, p^0.5)** | S2 +12 to +69, S1 −23, more false positives | MODERATE, and u = 0.5 fails Theory's condition (1−u)A < ½ on all of S2 (needs u > 0.72) and on S1 with p = 5,000 (u > 0.59 to 0.64) | no clear gain: **not recommended** |
| 5 | **Bernoulli(10/p) size prior** | S2 −33 to +226, S1 −19, false positives ×8 at low signal | not on the map; hand-set constant (owner requirement (4)) | reads as benchmark tuning; not simple or principled: **not recommended, no experiment requested** |
| 6 | Stricter prior or larger g: BB(1,p^u) with u > 1; g = 4n; g = max(n, p²) | S1 +14 to +23 (−31 for u = 2), S2 −96 to −665 | CHEAP / MODERATE | **drop** |
| 7 | BB(1,1); slab mixtures; PIP-threshold or BFDR decision | no net gain | ROUTE-BREAKING / breaks T01–T04 / CHEAP | **drop** |

**Spec blocks** (the version Theory would start from; options 6 and 7 are dropped and have none).

- **Option 0.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 1.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: selected model = HPM (METHODOLOGY §6.10); reported MPM = {j : list PIP_j > 0.5}, list PIPs = the engine's PIPs renormalised over its stored top-model list`
- **Option 2.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: kernel, tempering grid construction and final run unchanged (v3.1.1); calibration control only: grid_unconverged is reported as a flag and no longer triggers the escalation to tier 1 | selection rule: unchanged (v3.1.1)`
- **Option 3.** `slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (reporting only: a new flag, and list PIPs shown in flagged fits)
- **Option 4.** `slab: unchanged (v3.1.1) | model prior: BB(1, p^0.5) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`
- **Option 5.** `slab: unchanged (v3.1.1) | model prior: independent Bernoulli(10/p) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)` (not recommended; listed for completeness)

Options 1, 2 and 3 are independent and can be combined; my recommended version is 1 + 3 now and 2 if E2 passes.

## 4. Experiments (specs in `EXPERIMENTS_REQUESTED.md`; urgent part in `REQUEST_NOW.md`)

| ID | What it decides | Reps | core-h | billed |
|---|---|---|---|---|
| E1 | Baseline v3.1.1 on fresh seeds: option 1 against option 0; control arm for E2 | 141–160 | 182 | 364 |
| E3 | The rules of options 1 and 3 on the E1 fits (post-processing) | same | 0 | 0 |
| E1b | Seed-to-seed noise, the yardstick for E2 | 141–145 | 14 | 28 |
| E2 | Option 2 (C1) against option 0, paired | same as E1 | 101 | 202 |
| | **Total (full package)** | | **297** | **594** |

Minimum package (decides option 1 only; it is `REQUEST_NOW.md`): 147 core-h, 294 billed. Runs are in feasible cells
only, plus a 40-fit low-signal guard slice for E2. No sampler arm is requested for any prior.

## 5. Limits

- Gains were read on diagnosis seeds; only the ceiling and the first prior screen were repeated on fresh seeds.
- The prior screens are mode searches. They bound the HPM; they give no PIPs and no run time.
- Compute savings are projections. Per-island PIPs and tier-0 triggers are not in the records (requested in E1).
- ASI covers 25 reps in S2.
