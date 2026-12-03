# Designer A — files

- `MATERIAL.md` — is there a material accuracy change beyond option 1? (owner direction of 2026-11-27; written before reading B's file).
- `DIAGNOSIS.md` — the diagnosis (Phase 1, revision 3). `EXPERIMENTS_REQUESTED.md` — the experiment specs.
  `REQUEST_NOW.md` — the part the manager can start at once (fresh-seed baseline).
- `Q2_SLAB.md` — HQ's slab / g question (written before reading B's file). `APPENDIX_v5.md` — detail moved out of
  `JOINT_PLAN.md` draft 5 (deferred fix M and X6; C1 against the evidence; pointers).
- `scripts/` — analysis scripts (read-only on everything outside this folder). `out/` — their outputs.

`D` = this folder. All R runs: `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 nice -n 19`, at most 8 cores.

| Script | Command | Output |
|---|---|---|
| `01_collect_json.py` | `python3 scripts/01_collect_json.py` | `out/smcbvs_records.tsv` (13,600 fits) |
| `02_rds_pass.R` | `Rscript scripts/02_rds_pass.R $D/out 8` | `out/rules_per_fit.tsv`, `out/timing_per_fit.tsv` |
| `03_summarise_records.R` | `Rscript scripts/03_summarise_records.R $D` | `out/03_summary.txt`, `out/rules_by_setting.tsv`, `out/fit_table.tsv` |
| `04_oracle_prior_screen.R` | `Rscript scripts/04_oracle_prior_screen.R <out.tsv> 8 <rep_lo> <rep_hi> '<setting regex>'` | `out/screen_S1.tsv`, `out/screen_S2.tsv` (reps 1–100); `out/screen_fresh_101_140.tsv` (reps 101–140, both suites) |
| `05_listpip_islands.R` | `Rscript scripts/05_listpip_islands.R $D 8` | `out/05_listpip.txt`, `out/listpip_per_fit.tsv` |
| `06_screen_summary.R` | `Rscript scripts/06_screen_summary.R $D` | `out/06_screen_summary.txt`, `out/oracle_by_regime.tsv` |
| `07_calibration_cost.R` | `Rscript scripts/07_calibration_cost.R $D 8` | `out/07_calibration.txt`, `out/calibration_per_fit.tsv` |
| `08_tier0_triggers.R` | `Rscript scripts/08_tier0_triggers.R $D 8` | `out/08_tier0_triggers.txt`, `out/tier0_triggers.tsv` |
| `09_collect_all_methods.py` | `python3 scripts/09_collect_all_methods.py` | `out/all_methods_records.tsv` (all six methods, 72,600 fits) |
| `10_cheap_levers_all_methods.R` | `Rscript scripts/10_cheap_levers_all_methods.R <out.tsv> 8 1 100 '^S2'` (and `'^S1'`) | `out/levers_S2.tsv`, `out/levers_S1.tsv` |
| `11_levers_and_methods_summary.R` | `Rscript scripts/11_levers_and_methods_summary.R $D` | `out/11_levers_methods.txt` |
| `12_rules_sacct_logs.R` | `Rscript scripts/12_rules_sacct_logs.R $D` | `out/12_rules_sacct.txt` (rules vs BAS/ASI, sacct, CPU models, TH-CHECKS cache inventory) |
| `13_thchecks_rules.R` | `Rscript scripts/13_thchecks_rules.R $D` | `out/13_thchecks_rules.txt` (beta-min margin vs outcome; PIP thresholds by regime) |
| `14_evidence_vs_price.R` | `Rscript scripts/14_evidence_vs_price.R $D` | `out/14_evidence_vs_price.txt` (F(S0) − F(∅) by cell; break-even ν) |
| `15_rules_all_strata.R` | `Rscript scripts/15_rules_all_strata.R $D 8` | `out/15_rules_all_strata.txt`, `out/15_rules_per_fit.tsv` (Phase 2: MPM, HPM and list-PIP MPM on all 13,600 fits, by stratum and by cell, paired) |
| `16_margin_by_rule.R` | `Rscript scripts/16_margin_by_rule.R $D` | `out/16_margin_by_rule.txt` (Phase 2: TH-CHECKS E1 margin, all 13,600 fits, against the three rules) |
| `17_evidence_gap.R` | `Rscript scripts/17_evidence_gap.R $D 8` | `out/17_evidence_gap.txt`, `out/17_evidence_gap_per_fit.tsv` (Phase 2: the fits with log Ẑ below the list sum: gap, islands, tier, flags, list checks, unbiasedness check) |
| `18_evidence_cause.R` | `Rscript scripts/18_evidence_cause.R $D 8` (after 15 and 17) | `out/18_evidence_cause.txt`, `out/18_evidence_cause_per_fit.tsv` (Phase 2: cause of those fits: PIP difference between particles and list, tier-0 against final estimates, C1-changed fits, rules by class; direct particle check on the 30 export-harness fits) |
| `19_s1_vs_asi.R` | `Rscript scripts/19_s1_vs_asi.R $D 8` (after 15) | `out/19_s1_vs_asi.txt` (Phase 2: S1, ASI against the MPM, HPM and list-PIP MPM, paired; the 15 fits ASI recovers and the MPM does not; false positives and negatives by cell) |
| `20_quick_cause_readout.R` | `Rscript scripts/20_quick_cause_readout.R <dir of driver.R fits> [out.tsv]` | read-out of the quick same-seed cause check Q1 (`REQUEST_NOW.md`): list mass the final particles do not hold (`u`, `absent`), particle share on the HPM per island, HPM origin, tier-0 triggers. Self-test on the 30 verification fits: `out/20_readout_selftest_verify30.tsv` |
| `21_material_screen.R` | `Rscript scripts/21_material_screen.R $D` | `out/21_material_screen.txt` (owner direction: every screened prior against BB(1,p) with g = n, by stratum, paired; mode proxies A and B on reps 1–100, B on reps 101–140; false positives and Hamming of the mode). Used by `MATERIAL.md` |
| `22_x2_oc.R` | `Rscript scripts/22_x2_oc.R $D` | `out/22_x2_oc.txt` (operating characteristics of the X2 rule, archive only; written blind) |
| `23_failure_decomposition.R` | `Rscript scripts/23_failure_decomposition.R $D` | `out/23_failure_decomposition.txt` (remaining failures by d = F(S0) − F(HPM), feasible cells) |
| `24_q2_slab_screen.R` | `Rscript scripts/24_q2_slab_screen.R $D/out/q2_screen_S1.tsv 8 1 100 '^S1'` (also `'^S2'`; and `q2_screen_fresh_101_140.tsv 8 101 140 '^S'`); `... selftest` checks the mixture integrals | `out/q2_screen_*.tsv` (Q2: ten slabs under BB(1,p), mode proxies A and B; family declared in the header before any run) |
| `25_q2_slab_summary.R` | `Rscript scripts/25_q2_slab_summary.R $D` | `out/24_q2_slab_screen.txt` (cited [A-24]; by group and by stratum, both rep ranges; check against scripts 04 and 10) |
| `26_x2_rule_v5.R` | `Rscript scripts/26_x2_rule_v5.R <records dir> <out.txt> [fresh\|dry]` | the frozen X2 gates and decision (`experiments/X2/X2_RULE_v5.md`); `out/26_x2_rule_v5_dry_archive.txt` is a code test on archived records, not a result |

Notes on `04_oracle_prior_screen.R` (15 rows per data set, one per prior):
- Data are regenerated with `Experiments/S1S2/harness/generate.R` (`gen_data`), so reps 101+ need no stored fit.
- `orc_exact`: the size-known best subset (swap search from S0 and from forward selection) equals S0.
- `A_*`: mode found by local search from ∅, the stored HPM and the stored MPM. `B_*`: the same plus a start at S0.
  For reps 101+ there is no stored fit, so A starts from ∅ only and is not comparable with reps 1–100; use B.
- `from_empty_F_minus_A`: score reached from ∅ alone minus the A score. Under the engine prior, a negative value
  means greedy search from ∅ did not reach the stored HPM. Count quoted in `DIAGNOSIS.md` §2.2: rows
  `size_prior == "BB(1,p)" & slab == "g=n" & v3_hpm_exact` of `out/screen_S2.tsv`, 642 of 665 negative.
- `eng_gain_B > 0` under the engine prior marks a model better than the stored HPM (one fit: S2_080 rep 29).
- Priors: size `BB(1,p)` −lchoose(2p−1, k); `BB(1,1)` −lchoose(p, k); `h=m/p` k·log(m/(p−m)), m ∈ {1, 2, 5, 10, 20}.
  Slabs: `g=n`; `ZS` (g ~ IG(1/2, n/2)); `hg/n` (a = 3); `EBloc` (ĝ = max(F − 1, 0)); `g=sqrt(n)`.
  The engine's own score (`F_S0`, ridge-stabilised g = n, IG(0.01, 0.01)) is used for the identity check only.

Notes on `10_cheap_levers_all_methods.R` (8 rows per data set):
- Size priors `BB(1,p^u)`: log π(k) = lbeta(k + 1, p − k + p^u), u ∈ {0.5, 1, 1.5, 2} (u = 1 is the engine). Slabs
  g = n, n/4, 4n, max(n, p²). Combinations: the four size priors with g = n; BB(1,p) with the three other g; and
  BB(1,p^0.5) with g = n/4.
- Proxy A+ adds the models selected by bas_mc3, asi and susie (size ≤ 25) to the starts of proxy A.
- `Feng_minus_hpm_<method>`: exact engine score of that method's selected model minus the stored HPM score
  (`-Inf` if the model is larger than the cap K). Positive in one fit only: bas_mc3 at S2_080 rep 29.
- In `out/11_levers_methods.txt`, a mean of a column whose values are all 0 or 1 is printed as a count.

Phase 2: `RESPONSE.md` (my response to Designer B's diagnosis). The joint plan is `../JOINT_PLAN.md`.

Phase 2 notes:
- `tv_lb` in script 18 is max_j |pip_j − pip_list_j|, a lower bound on the total-variation distance between the particle
  estimate and the list distribution. `D50` (bound from the top-50 list weights) is kept in the table but detects little.
- `gap0`, `gap1`: the final list sum minus the pooled tier-0 or tier-1 diagnostic estimate (last rebuild iteration).
  `changed`: escalated, tier-0 grid unconverged, no tier-0 E2 (an upper bound on the fits C1 changes).
- `out/JOINT_PLAN_draft1_with_B_signoff.md`, `out/JOINT_PLAN_draft2_with_B_signoff.md`, `out/JOINT_PLAN_draft3.md`: earlier drafts of the joint plan.
- Owls CPU in Phase 2: about 0.2 CPU-h (scripts 15 to 18), on top of the 2.5 CPU-h of Phase 1.
- Owls CPU after the board stop (Q2 and draft 5): about 0.6 CPU-h (scripts 24 to 26).

## B review dispositions (decision memo)

`designer_B/MEMO_REVIEW.md`, ten grouped corrections to `../DECISION_MEMO.md`.
- Corrections 1–8 and 10: applied. None declined.
- Correction 8: B's verified X5c text and the terminal-particle table are in the memo, as descriptive only. The memo
  cites `designer_B/x5c_fresh/`, where B places the copies.
- Correction 9: applied in full from the final `experiments/X4/FINAL_X4.md` (sha256 6a0bb91f…68704): the eight
  per-fit ratios by CPU family, the family and pooled ratios of median walls (0.382, 0.305, 0.363), the median of
  per-fit ratios (0.348) labelled as a different statistic, the campaign record named as comparator, the by-job-id
  accounting (507.6 at 04:35:18Z), the 329.4 rounding basis and the throttle wording. No placeholder remains.
