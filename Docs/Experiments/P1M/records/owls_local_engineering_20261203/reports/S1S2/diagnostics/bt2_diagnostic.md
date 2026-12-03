# S2 beta-type 2 diagnostic (LOG-ONLY) — 2026-11-27

Owner GO via HQ, 2026-11-27. This analysis made no new fits, no reruns and no engine changes. It reads the existing S2 SMC-BVS rds records, which are the same files as in the final deliverable.

- **Scope:**
  - Beta-type 2: support = the first s columns, a contiguous block of equal effects.
  - Control: beta-type 1, equally spaced support.
  - Both at ρ ∈ {0.35, 0.7}, all 10 ν, n ∈ {50 (s = 5), 100 (s = 10)}, p = 1000.
  - 80 settings × 100 reps = 8,000 fits.
- **Cost:** 0.03 CPU-h on Owls.
- **Builder:** `../scripts/bt2_diagnostic.R`.
- **Per-rep table:** `bt2_diagnostic_per_rep.tsv`, one row per fit. Columns:
  - failure type;
  - |MPM| vs s, TP / FP / FN, and FPs that are S0 neighbours;
  - PIPs of each S0 member and of each adjacent non-S0 neighbour;
  - logpost(S0), logpost(MPM) and logpost(HPM) under our own scorer F (log prior + log marginal);
  - S0's rank among the engine's stored top-50 models;
  - the HPM, HPM = S0 and HPM = MPM;
  - π̂(S0).
- **Per-setting summary:** `bt2_diagnostic_by_setting.tsv`.

## Headlines
1. **Beta-type 2 failures are statistical, not search.** In 3,992 failed bt2 fits, our own posterior ranks the MPM above S0 in 3,988; only 4 are search failures.
   - The bt1 control has 70 search failures among its 3,710 failed fits.
   - S0 enters the stored top-50 models in 88 of the 4,000 bt2 fits, and in 0 at ρ = 0.7. For bt1 it does in 584.
   - So the SMC sampler does find what our posterior prefers; S0 is simply not preferred.
2. **The posterior keeps a subset of the block rather than swapping in neighbours.**
   - The bt2 MPM is smaller than s in 3,988 of the 4,000 fits and never larger.
   - At ν = 6: mean |MPM| is 2.9 and 1.9 of s = 5 (n = 50, ρ = 0.35 / 0.7), and 6.2 and 3.8 of s = 10 (n = 100).
   - False positives are rare (mean 0.03–0.05 per fit) and are almost never the block's outside neighbours (column s + 1).
   - The PIP of the outside neighbour averages ≤ 0.015 in every bt2 setting.
3. **Mass spreads over many near-equivalent subsets of the block.**
   - At ν = 6, the PIPs of block members average 0.3–0.7, so no single member is clearly in or out.
   - The two edge members get lower PIP than the interior ones. Example: n = 100, ρ = 0.7, ν = 6, positions 1…10: 0.31 0.50 0.34 0.36 0.44 0.32 0.43 0.37 0.46 0.32.
   - The median π̂(S0) at ν = 6 is 0.0016 / 0.00003 at ρ = 0.35 (n = 50 / 100), and 0 at ρ = 0.7.
4. **The HPM confirms it.**
   - HPM = MPM in 3,553 of the 4,000 bt2 fits, and HPM = S0 in 6.
   - At ν = 6 the HPM has 2.0–6.0 variables (s = 5 / 10).
   - Median logpost(S0) − logpost(HPM) at ν = 6 grows with ρ and n:

     | n | ρ = 0.35 | ρ = 0.7 |
     |---|---|---|
     | 50 | −5.2 | −16.3 |
     | 100 | −8.3 | −34.7 |

   - The bt1 control at the same settings sits between −2.0 and 0.0, where S0 is close to or at the top.

**Reading.** With equal effects on adjacent columns and AR(1) correlation ρ > 0, the response mostly depends on the block's sum. A few block members with larger coefficients reproduce that fit almost as well, and under our model prior (p = 1000) each extra variable costs more than it adds to the marginal likelihood. The posterior, not the sampler, therefore prefers a sparse subset, and the preference grows with ρ.

This is a property of the target posterior under bt2. It explains why SMC-BVS (and BAS) under-select in bt2, while lasso, which over-selects by design, scores a higher F1 there (S2_comparison_interim).
