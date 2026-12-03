# Designer A — Q2: the slab / g question

2026-11-27. Written before reading `designer_B/Q2_SLAB.md`. HQ's question: is there a principled slab change, with no
constant from S1 or S2, that holds on both suites?

**Answer: no arm.** Every candidate loses at least one suite in the mode screen, on reps 1–100 and on reps 101–140.

**Method.** The mode screen of `MATERIAL.md` §2: for each data set and each slab, a local search for the best model
under BB(1, p). A starts from the empty model, the stored HPM and the stored MPM; B adds S0, so B bounds "the mode is
S0" from above. New run: `scripts/24_q2_slab_screen.R` (family declared in its header before any run; 0.55 CPU-h on
Owls; tables `out/24_q2_slab_screen.txt`). It adds plain hyper-g, a = 4, g = 9n, and reps 101–140 for g = max(n, p²).
It reproduces the earlier screens fit by fit (g = n, Zellner–Siow, hyper-g/n: 13,600 of 13,600). Baseline: strong S1
762 of 800; feasible S2 (ν ≥ 3.52) 662 to 664 of 2,400; reps 101–140: 311 of 320 and 292 of 960.

| Candidate | Principled case, independent of the suites | Theory class | Strong S1, feasible S2, reps 1–100 | Reps 101–140 (B) |
|---|---|---|---|---|
| **g = max(n, p²)** (Fernández–Ley–Steel) | Benchmark prior: BIC-like if n > p², else the risk-inflation penalty. Built for a uniform prior over models, where p² pays for multiplicity. BB(1, p) already pays it, so the pair charges about 2 log p per variable (14.5 nats in S2, 9.6 to 9.9 now) | MODERATE | **+21**, **−656 to −658** | +4, −290 |
| **hyper-g**, a = 3 / a = 4 (Liang et al. 2008) | g is learned; no information paradox; closed form. The prior has no n: the same paper shows it is not consistent under the null model and prefers the next two | not in the map; score no longer the closed form of T01–T04 (route-breaking by TH_PREP §0.4, for Theory to rate) | **−34**, **−63 to −60** / −35, −93 to −91 | −20, −18 / −20, −32 |
| **hyper-g/n**, a = 3 / a = 4 | The same with g scaled by n; consistent; the usual default mixture | as hyper-g | **−23**, **−38 to −36** / −26, −26 to −24 | −16, −6 / −16, −4 |
| **Zellner–Siow** | Cauchy prior, g ~ IG(½, n/2); consistent | as hyper-g (no closed form) | **−18**, **−30 to −28** | −8, −4 |
| **g = c·n, published c** | c = 1 is the published default (unit information; BIC), and it is the engine's. I found no published g-prior with another c. The nearest is a fixed independent slab: V = 9I in Griffin et al. (2021), equal to c = 9 on standardised X. That is the S1 paper's own prior | CHEAP | c = 9: **+17**, **−170**. c = 4: +14, −92. c = ¼: −19, −71 to −65 | +3, −69. +1, −35. −10, −34 |

Signs: a larger fixed g is + on strong S1 and − on feasible S2. Every mixture, and a smaller g, is − on both.

**Why the signs are what they are.**
- Adding variable k + 1 costs log[(2p − 1 − k)/(k + 1)] + ½ log(1 + g), against a gain of about t²/2. The slab moves
  only the second term, and the shrinkage of the fit.
- Strong S1 fails through S0 plus one null variable: that model beats S0 in 36 of 800 data sets. A larger g cuts
  this to 21 (4n), 16 (9n) and 1 (FLS). Under 4n and 9n, S0 becomes the mode in all 15 fits lost to ASI, the 11
  prior-driven ones included. So g alone would close the S1 gap to ASI in the mode.
- Feasible S2 fails through S0 minus one true variable: that model beats S0 in 1,216 of 2,400. A larger g raises this
  (1,258, 1,314, 1,747). A smaller g shrinks the true coefficients (1,348). g = n is near the best fixed value.
- A mixture gives each model an effective g near its F statistic minus 1. In strong S1 that is 0.08 to 0.34 of n,
  so the 11th variable gets 0.5 to 1.3 nats cheaper: S0 plus one null beats S0 in 55 to 72 of 800, and none of the
  15 fits is recovered. At S2 ν = 6 it is 0.6 to 1.2 of n: no relief, and the smaller models get their own smaller g.

**Why no arm.** The two suites sit on opposite near-tie boundaries, and the slab reaches both through one quantity,
the Occam factor. Fixed g trades them: the published c = 9 gains 17 of 800 in strong S1 and loses 170 of 2,400 in
feasible S2, so it fails "holds on BOTH suites" before any run; it is also the prior of the paper S1 comes from.
The mixtures adapt to signal per degree of freedom, which is low in strong S1 by design (β ∝ √(log p/n)), so they
add false positives there and gain nothing in S2. An arm would cost about 330 billed CPU-h (the X1 design and the S1
slice on a new engine copy; for a mixture also a new score function, not a constant) to confirm a loss that 13,600
and 5,440 data sets already show with the same sign. Fix g = n stays.

**Limits.** The screen finds modes, not PIPs, and uses the g-prior score without the unit ridge. A real fit lies
between A and B. Reps 1–100 are diagnosis seeds and reps 101–140 were used once before; a rejection needs no
final claim. One bug (a shared closure that made every mixture Zellner–Siow) was caught by the script's self-test
and fixed before the first data run. The script header also names Raftery et al. (1997), φ = 2.85, about 8.1n: that
value is quoted from memory and was not checked.
