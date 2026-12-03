# Designer A — MATERIAL: is there a material accuracy change beyond option 1?

2026-11-27. Written under the owner direction of 17:40Z (no tailoring to S1 or S2; material gains only; "none beyond
option 1" must be argued). No new fits. Sources: my screens `out/06_screen_summary.txt`, `out/11_levers_methods.txt`,
`out/13_thchecks_rules.txt`, `out/15_rules_all_strata.txt`, and the new table `out/21_material_screen.txt`
(`scripts/21_material_screen.R`, built from the stored screen files). Theory classes: `TH_PREP.md` §3.

**Independence.** I did not open `designer_B/MATERIAL.md` before writing this. I did see B's two summary paragraphs in
`JOINT_PLAN.md` §2 (added 11:11) while checking the plan for changes. All numbers below are from my own screens.

## 1. Answer

**No candidate meets the owner's four conditions. One candidate fails on principle and not on evidence.**

- Every one-parameter move of the prior (g, the size-prior exponent, the mixtures of g) helps one suite and hurts the
  other, or hurts both. The reason is general (§3).
- New kernels and further selection rules add no expected exact recovery beyond option 1 (§5, §6).
- **The fixed-inclusion prior Bernoulli(m/p) with m = 2 or 5 is different.** In my mode screen it does not lose
  strong S1 and it gains S2, possibly by more than option 1. It fails condition 2: m is a constant, and the values
  that work were found on S1 and S2 and sit at the suites' true sizes (§4). Fresh seeds cannot cure that.
- So my answer is "none beyond option 1 under the rule as written", with one decision left to the owner: whether a
  user-set prior expected size, with its value fixed on outside grounds, is admissible. If yes, §4 gives the arm.

## 2. How to read the evidence

- **Mode proxy.** For each data set and each prior, a local search finds the best model. **A** starts from the empty
  model, the stored HPM and the stored MPM. **B** adds a start at S0, so B is an upper bound on "the mode is S0".
- Under the engine prior the proxy is the sampler: A equals the stored HPM in 13,590 of 13,600 fits, and B finds a
  better model in 1. For another prior the true count lies between A and B. Because our sampler finds the mode
  whenever it is S0 under the engine prior, I expect a real fit to be nearer B than A. That is a judgment.
- The proxy speaks about the **HPM** only. Baseline: 762 of 800 in strong S1 (SNR 2–3); 662 (A) to 664 (B) of 2,400 in
  feasible S2 (ν ≥ 3.52).
- Reps 1–100 are diagnosis seeds. Reps 101–140 were used once, for this screen (B only: 320 strong-S1 and 960
  feasible-S2 data sets). Neither supports a final claim.
- **Material:** at least 2 points of exact recovery in the feasible cells of one suite and no loss in the other. For
  scale, option 1 (HPM) gives +53 of 1,200 at S2 ν = 6 (4.4 points) and +3 of 800 in strong S1.

## 3. Why a one-parameter prior move cannot win both suites

The price of adding variable k + 1 is log[(2p − 1 − k)/(k + 1)] + ½ log(n + 1) (Theory, §1 of `TH_PREP.md`).

- Strong S1 loses exact recovery through **one false positive at k = 10** (S0 plus one variable, a near-tie). It
  wants a higher price at k = 10.
- Feasible S2 loses through **missed true variables at k < 5 or k < 10** (min t² against twice the price [TH]). It
  wants a lower price at small k.
- g, the exponent u and a mixture over g move the price at every k in the same direction. So they trade one suite
  for the other. Only a change of **shape** (cheaper at small k, dearer at large k) can gain both.

Change in the number of data sets whose mode is S0, reps 1–100 (A to B where they differ):

| Candidate | Principled case, independent of the suites | Theory class | Strong S1 (800) | Feasible S2 (2,400) | Verdict |
|---|---|---|---|---|---|
| g = 4n | none for c = 4; g = n is the unit-information default | CHEAP | +14 | −95 | trade; rejected |
| g = n/4 | none | CHEAP | −21 | −74 to −69 | loses both |
| g = max(n, p²) | benchmark prior (FLS) | MODERATE | +21 | −657 | rejected |
| BB(1, p^1.5) | complexity prior (CvdV) | CHEAP | +23 | −612 | trade; rejected |
| BB(1, p²) | same | CHEAP | −31 | −663 | loses both |
| BB(1, p^0.5) | none | MODERATE | −24 | +7 to +61 | trade; rejected |
| BB(1, 1) | uniform on size (Scott–Berger) | ROUTE-BREAKING | −26 | −38 to +85 | rejected |
| Zellner–Siow | mixture of g; no information paradox (Liang et al.) | not in the map | −18 | −30 to −28 | loses both |
| hyper-g/n | same | not in the map | −23 | −38 to −36 | loses both |
| local empirical Bayes g | data-chosen g | not in the map | −35 | +2 to +12 | trade; not material |
| Bernoulli(1/p) | prior expected size 1 | not in the map | +22 | −130 to −128 | trade; rejected |
| **Bernoulli(2/p)** | prior expected size m; m is a constant | not in the map | **+17** | **+19 to +53** | §4 |
| **Bernoulli(5/p)** | same | not in the map | **+6** | **+24 to +180** | §4 |
| Bernoulli(10/p) (ASI's h) | same | not in the map | −20 | −38 to +198 | trade; rejected |
| Bernoulli(20/p) | same | not in the map | −82 | −141 to +54 | rejected |

Reps 101–140 (B only; strong S1 of 320, feasible S2 of 960): Zellner–Siow −8 and −4; hyper-g/n −16 and −6; local
empirical Bayes −20 and +6; BB(1, 1) −15 and +43; Bernoulli(1/p) +4 and −59; **Bernoulli(2/p) +3 and +21;
Bernoulli(5/p) 0 and +82**; Bernoulli(10/p) −11 and +78; Bernoulli(20/p) −34 and +1. The signs repeat.

Notes.
- **g = c·n.** Both directions lose S2: a larger g raises the Occam factor, a smaller g shrinks true coefficients.
  g = n is near the best value for S2. A slab like ASI's (g ≈ 9n) was not screened; by the sign of g = 4n it would
  gain strong S1 and lose more of S2. The S1 gap to ASI therefore cannot be closed by g without a suite trade.
- **Mixtures of g.** They let g fall when the signal is weak, which lowers the price of the 11th variable in S1:
  one more false positive (0.09 to 0.11 per fit against 0.055 at SNR 2). They gain nothing in S2 because S2's limit
  is the size prior, not the slab. Plain hyper-g was not screened; it shrinks less than hyper-g/n and is not
  consistent under the null model, so the same sign is expected.

## 4. Bernoulli(m/p), faced squarely

**What it is.** Each variable is in the model with fixed probability m/p. The price of every variable is
log[(p − m)/m], flat in k. Against BB(1, p) it is **cheaper for the first 2m − 1 variables and dearer after**: the
shape change of §3. Pivot: k = 3 for m = 2, k = 9 for m = 5.

**Evidence** (change in "mode is S0" against BB(1, p); A / B for reps 1–100, B for reps 101–140):

| Stratum | Fits | m = 2, reps 1–100 | m = 2, reps 101–140 | m = 5, reps 1–100 | m = 5, reps 101–140 |
|---|---|---|---|---|---|
| S1 SNR 2 | 400; 160 | +8 / +8 | 0 | +2 / +2 | 0 |
| S1 SNR 3 | 400; 160 | +9 / +9 | +3 | +4 / +4 | 0 |
| S2 ν = 6, n = 50 (s0 = 5) | 600; 240 | +10 / +31 | +13 | +3 / +54 | +29 |
| S2 ν = 6, n = 100 (s0 = 10) | 600; 240 | +11 / +14 | +3 | +5 / +21 | +5 |
| S2 ν = 3.52, n = 50 | 600; 240 | +7 / +16 | +11 | +13 / +67 | +34 |
| S2 ν = 3.52, n = 100 | 600; 240 | **−9 / −8** | **−6** | +3 / +38 | +14 |
| S2 ν ≤ 2.07 | 9,600; 3,840 | +1 / +2 | +1 | +4 / +13 | +6 |

**Size of the gain.** m = 5: strong S1 +6 of 800 (0.75 point; 0 of 320 on reps 101–140). Feasible S2 between +24
and +180 of 2,400 (1.0 to 7.5 points), and +82 of 960 (8.5 points) on reps 101–140 under B. If a real fit is nearer B,
this is larger than option 1 (+62 of 3,200 feasible fits). m = 2: about 2 points in each suite, with a loss at S2
n = 100, ν = 3.52.

**False-positive cost** (false positives per fit in the mode; BB(1, p) → m = 2 → m = 5, proxy A, reps 1–100):

| Cells | BB(1, p) | m = 2 | m = 5 |
|---|---|---|---|
| S2 ν ≤ 2.07 (no recoverable signal) | 0.026 | 0.070 | 0.164 |
| S1 SNR 0.5 and 1 | 0.005; 0.018 | 0.013; 0.015 | 0.032; 0.038 |
| S1 SNR 2 and 3 | 0.055; 0.038 | 0.030; 0.015 | 0.050; 0.028 |
| S2 ν = 3.52 | 0.10 to 0.13 | 0.10 to 0.15 | 0.23 to 0.26 |

With m = 5 a fit on data with no recoverable signal reports a false variable about once in 6 fits, against once in
40 today. Exact-recovery counts do not see this cost. With m = 5 the mean Hamming distance of the mode still falls in
every stratum; with m = 2 it rises at S2 n = 100 (2.59 against 2.37 at ν = 6).

**Theory class.** Not in the map; Theory must rate it. My reading of the map's own criteria: the multiplicity is
still cancelled (the size prior is Binomial(p, m/p), close to Poisson(m)); the geometric size tail that BB(1, 1)
loses survives up to a constant e^m; the price stays above log p when m < √(n + 1), but only just at S2 n = 50
(7.26 against log p = 6.91 for m = 5). I expect CHEAP to MODERATE, with constants that depend on m.

**Why it does not qualify.**
1. **m is a constant with no value from outside the suites.** The natural default, m = 1, loses S2 (−130). m = 10
   and 20 lose S1. The window that gains both, m = 2 to 5, was found on S1 and S2.
2. **The window sits at the suites' true sizes.** m = 5 is neutral in S1 because its pivot (k = 9) meets S1's
   false-positive boundary (k = 10), and it gains most where S2's s0 equals m (n = 50: +121 of the +180). With 30 weak
   true variables, m = 5 would charge 5.6 nats more than BB(1, p) for S0. This is "works because of a suite's
   specific structure" in the owner's words.
3. m = 2 already shows the trade inside S2: it loses where s0 = 10 and the signal is weak (ν = 3.52, n = 100).
4. Fresh seeds test seed-overfitting. They cannot test whether m was fitted to the suites.

**What would make it admissible.** A ruling that the prior expected size is a user input, with the benchmark value
fixed on grounds outside S1 and S2 before any fit. ASI's h = 10/p in S1 is the same kind of input. Then:

- **Arm (not requested now).** A new engine copy with the one line that sets log w(k) (`v3_score.h`, `data_init`)
  changed, verified against the frozen engine at the BB(1, p) setting; Theory's rating first.
- **Fits.** The X1 design on the same fresh data (reps 141–160), paired with the X1 baseline: S2 ν = 6 (240), S2
  ν = 3.52 (240), strong S1 p = 500 (80), the weak-cell guard (40). About 150 core-h, **300 billed**; over the
  200-hour line, so HQ first.
- **Criteria, to freeze before the run.** X2's tests, rule against the same rule (HPM against HPM, MPM against MPM):
  P1 and P2 at ν = 6, G1 in strong S1, G2 on Hamming; and a new guard, false positives per fit in the guard cells at
  most the baseline plus 0.05. Both suites must pass.

I do not recommend running it under the rule as written.

## 5. New π-invariant kernels (fix M included)

- **Principled case:** yes. Q1 measured that the final particles under-weight 45% to 100% of the list mass in 8 of
  8 archived fits, with the HPM already in the inherited list in 8 of 8. A proposal built from that list is
  π-invariant and CHEAP in the map.
- **Expected accuracy gain:** none beyond option 1. Search is not the limit: a start at S0 beats the stored HPM in
  1 of 13,600 fits, the five other methods' models beat it in the same single fit [A-11], and the S1 gap to ASI has
  0 search misses of 200. A kernel can only correct the particle PIPs, so the MPM would move toward the list-PIP
  MPM, which option 1b reports at no cost (+68 of 3,200 feasible fits on the diagnosis seeds).
- **Both suites:** no. All 269 flagged fits are in S2; S1 would not change.
- **Verdict:** not an accuracy arm. Its value is correct PIPs and evidence in the affected fits. It stays behind
  gate G-M.

## 6. Selection rules beyond option 1

- **Principled case:** the two rules of option 1 are already the Bayes rules. For exact recovery (0–1 loss on the
  model) the Bayes rule is the HPM. For Hamming distance it is the MPM at threshold ½. Any other fixed threshold is
  the Bayes rule for unequal costs of a false positive and a false negative: a constant, with no value from outside.
- **Evidence** [A-13]: a threshold of 0.4 loses 10 of 800 in strong S1 (749 against 759) and gains 3 of 800 at S2
  ν = 3.52; 0.3 loses 37 in strong S1. B's exhaustive check of common thresholds (plan §2) agrees: at most 5 of
  1,200. Size-calibrated rules are MODERATE and need a tuned target.
- **Verdict:** none. X2 still reports the Ẑ-weighted MPM (R3) at no cost.

## 7. The σ² prior and the unit ridge

Neither was screened; both are bounded by arithmetic.

- **σ² prior, IG(0.01, 0.01).** Any fixed IG is CHEAP; Jeffreys is CHEAP to MODERATE. The principled alternative is
  the Jeffreys limit, which differs from the present prior by a0 = 0.01. The score difference between two models
  moves by a0 times the log ratio of their residual sums of squares: under 0.01 nat. The S1–ASI report measured
  0.03 nat for the whole residual difference to ASI's a = b = 0. An informative IG would be a tuned constant.
  **Not material.**
- **Unit ridge** (slab precision X_SᵀX_S + I). Changing I to cI or removing it is CHEAP. It moves F(S) by about
  (c − 1)/2 times the sum of 1/λ over the eigenvalues of X_SᵀX_S. For S0 these are at least about 15 (S2 n = 50,
  ρ = 0.7), 49 (ρ = 0) and 499 (S1). So removing the ridge moves F(S0) by at most 0.2 nat in the worst cell and
  the price of one variable by 0.01 to 0.03 nat, against a price of 7.5 to 10. **Not material.** The ridge matters
  only for near-singular models, which are not S0.

## 8. What I did not screen

Plain hyper-g; BB(a, p) with a > 1 (CHEAP in the map; cheaper at every k, so the sign of BB(1, 1) is expected: S1
down, S2 up); a slab g = 9n; other σ² priors; the ridge constant. For each the direction follows from the price
formula. None changes the answer of §1.
