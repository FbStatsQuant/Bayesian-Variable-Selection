# THM5 F2 — Evidence table: 28 data sets (THM5-Fable, 2026-12-01)

Scope: one row per data set. Rows 1–25 are the 25 data sets of START_MASS §1 (five 1M runs, ten S1, ten S2). Rows 26–28
are R1a, R1b and R1c from `records/p1m_s1/`. No fit was run for this file. Everything is read from stored records, or
computed from regenerated data whose identity with the recorded data was checked (§9).

Labels. Every number in the tables is CHECKED-ON-DATA: it is a recorded value or a static computation on recorded
data. §8 lists the observations; each one carries its own label. Nothing here is a proof.

This file is generated: `python3 tools/evidence_md.py` fills the tables and §8.1 from `data/*.tsv` and `data/*.json`.
The text is in `tools/EVIDENCE.template.md`. Edit the template, not this file.

Notation. S₀ = true model, s₀ = |S₀|. PIP = the engine's reported inclusion probability (Rao–Blackwell, equal-weight
pooling over the R′ final islands, ENGINE_MAP §4). MPM = {j : PIP_j > 1/2}. HPM = the best-scoring model among all
scored models (ENGINE_MAP §5). F = log posterior score, so Π(S|D) = e^{F(S)}/Z. "Success" = MPM = S₀.
Engines: v3.1.1 for S1/S2 (rows 6–25), v4 `e993ece2` mode V for rows 1–5 and 26–28.

## 1. Data, design and budgets

{{T1}}

Sources.
- Rows 6–25: `runs/S1S2/smcbvs/<setting>/rep_<rrr>.rds`. `success`, `n`, `p`, `support` (S₀); `extra$budgets` (K, B, L,
  ℓ); `extra$N_particles` (N); `extra$islands` (R′); `extra$tier`, `extra$escalated`; T = the last stage of the final
  bridge in `extra$stage_table` (the same for all islands of a fit). Hm = 4 is the engine constant (ENGINE_MAP §6), not a
  stored field. Design: `settings.tsv` of the harness (origin/exp/P1M, `Experiments/S1S2/specs/settings.tsv`).
- Rows 1–5, 26–28: `records/p1m_s1/<run>/`. `truth.json` (S₀, `generator_info`: ρ, SNR, permutation); `calib.bin.json`
  (K, B, tier ℓ); `island_<r>.bin.json` (N, T, L, Hm); number of island files (R′); `eval.bin.json` (`selection.mpm_eq_S0`).
- Designs. S1 and rows 1–5, 26–28: the simulation of Griffin, Łatuszyński and Steel (2021), rows of X i.i.d. N(0, Σ)
  with Σ_jk = 0.6^|j−k|, truths in the first 10 generated columns, β = SNR·√(log p / n)·(2, −3, 2, 2, −3, 3, −2, 3, −2, 3),
  σ² = 1. S2: the simulation of Hastie, Tibshirani and Tibshirani (2020), Σ_jk = ρ^|j−k|, s nonzero coefficients equal
  to 1, equally spaced (beta-type 1) or the first s (beta-type 2), σ² = β′Σβ/ν. References in CITATIONS.md (C7, C8).
- "Shuffled" = the same data with the columns permuted (seed 20261130, `perm.json`). Rows 1 and 5 are the same data
  set in two column orders; so are rows 27 and 28. Row 26 is the data of row 14 fitted with v4.
- **Generating design of rows 1–5 and 26–28 (CHECKED-ON-DATA).** The rows of X are drawn from the AR(1) design with
  ρ = 0.6 (`truth.json`: `generator_info.rho_generating = 0.6`), with the truths in the first 10 generated columns.
  In the "shuffled" rows the columns are then permuted. A shuffled data set is therefore an AR(1) design in a
  permuted column order. It is **not** an independent design. The table states the generating design.
- The top-level fields `design: "IND"` and `rho: 0.0` in `truth.json` of these records are a label error. The Lead
  verified it on 2026-12-01 and passed it to the Manager for Engineering. Nothing in this file uses those two fields.

## 2. Posterior mass at S₀, PIPs, MPM and HPM

{{T2}}

Sources and definitions.
- log π₀(S₀): copied from START_MASS_2026-12-01.md §1 (Engineering). It is listed for reference only. It is not an
  assumption of the theorem. START_MASS has no value for rows 26–28.
- log Π(S₀|D) estimate. Rows 6–25: `diag_post$logpost_S0 − extra$log_Z` (the fit's evidence estimate). Rows 1–5, 26–28:
  `selection.F_S0 − evidence.logZ_occ.M1` in `eval.bin.json` (the occupancy value, the one START_MASS uses). When S₀ is
  the most visited terminal model this is the log of the terminal occupancy of S₀.
- log Π(S₀|D) upper bound: F(S₀) − log Σ_{S in the stored list} e^{F(S)} (`extra$log_Z_list` for S1/S2, `evidence.logZ_T`
  for v4). The list sum is at most Z, so this is an upper bound on log Π(S₀|D) whenever the stored scores are exact.
  PROVED-SKETCH (one line: a sum over distinct models of positive terms). In row 23 the evidence estimate is below
  the list sum, so only the bound is usable (as in START_MASS).
- min true PIP, max null PIP. Rows 6–25: `pip` of the rds (checked against `diag_post$min_true_pip` and
  `diag_post$max_null_pip`; largest difference 0). Rows 1–5, 26–28: `pip.eq.min_true`, `pip.eq.sup_null`.
- MPM and HPM against S₀: `selected` and `extra$hpm` (S1/S2); `selection.mpm_fn`, `mpm_fp`, `hpm_fn`, `hpm_fp` (v4).
  "missed" = truths not selected, "added" = nulls selected.
- F(HPM) − F(S₀): `extra$hpm_F − diag_post$logpost_S0` (S1/S2); `selection.F_hpm_minus_F_S0` (v4).

## 3. Island agreement and sampler state

{{T3}}

Sources and limits.
- Island PIP spread (v4 only): `pip.island_spread.max_range` and `max_sd` in `eval.bin.json`. For each column the
  range (or SD) of its 16 per-island PIPs is taken, then the maximum over **all** p columns. So it bounds the spread
  for every truth and every null at once. The per-island PIP vectors themselves are not in the local records.
- S1/S2: the rds stores only the pooled PIP. Per-island PIPs are **not stored**. The only stored island-level
  quantities are log Ẑ_r (`extra$log_Z_r`) and the stage table.
- SD and range of log Ẑ_r over the R′ islands: `extra$log_Z_r` (S1/S2); `island_<r>.bin.json: logZ` (v4).
  R_eff: `evidence.R_eff` (v4).
- min ESS/N: minimum over islands and stages of the final bridge. S1/S2: `extra$stage_table$ess_over_N`.
  v4: `collect/island_logZ.json`, present only for rows 1–4.
- min distinct/N: `distinct_moved` at the last stage of each island, divided by N (S1/S2 stage table).
- Flags E1/E2/E3: `extra$flags` (S1/S2), `fit.meta.flags` (v4).

## 4. Where the HPM came from; local search; LS0

{{T4}}

Sources and limits.
- v4: `eval.bin.json: fit.meta` (`hpm_phase`, `hpm_mech`, `hpm_phi`, `ls`, `ls0`, `mode_size`, `ls0_cap`, `flags`).
  "First scored" is the phase in which the model that became the HPM first entered the ledger.
- S1/S2: the rds stores flags only (`extra$flags$final_local_limit`, `ls0_improved`, `ls0_hpm_changed`,
  `ls0_local_limit`; `extra$local_certified`). Move counts, the LS0 path and the HPM phase are **not stored**.
- "certified local max" = the final local search stopped because no single flip or swap improves the score.

## 5. Stored top-model list

{{T5}}

Definitions, sources and limits.
- The list is the engine's store of scored models. Its weights are w(S) = e^{F(S)} / Σ_{list} e^{F}. They are weights
  **by score**, not visit frequencies.
- List share at S₀ = w(S₀). S1/S2: `extra$top_models$weight_list` at S₀ if S₀ is among the 50 stored rows, otherwise at
  most e^{bound of §2}. v4: e^{F(S₀) − logZ_T} if `selection.S0_in_store`.
- **The full list is not in the local records.** S1/S2 store the top 50 models (`extra$top_models`). v4 stores none
  locally. So the list share of supersets of S₀ is given as an interval, computed from the list PIPs
  q_j = Σ_{S ∋ j} w(S) (`extra$pip_list` for S1/S2; `pip.T.min_true` for v4):
  1 − Σ_{j∈S₀}(1 − q_j) ≤ share of supersets of S₀ ≤ min_{j∈S₀} q_j.
  PROVED-SKETCH (union bound for the lower side, monotonicity for the upper side). For v4 only min_j q_j is stored, so
  the lower side uses 1 − s₀(1 − min_j q_j), which is weaker.
- Top-50 columns (S1/S2 only): total list weight of the 50 stored models, and the part of it on supersets of S₀.
  The second is a lower bound on the superset share of the whole list.
- Terminal occupancy (v4): `fit.meta.occ`, M = 1: the fraction of terminal measured states at the most visited model.
  This is a visit frequency.

## 6. Small-window design floors

λ(·) = the smallest eigenvalue of the **sample correlation matrix** of the listed columns (columns centred and scaled;
the value is invariant under relabelling the columns). J_y = the 20 nulls with the largest |cor(x_j, y)|. J_t = the 20
nulls with the largest max over truths of |cor(x_j, x_t)|. J_p = the 20 nulls with the largest fitted PIP.

{{T6}}

Sources and limits.
- Rows 6–25: data regenerated with the harness generator `gen_data` and the recorded seed (`tools/evidence_s1s2.R`).
  "all J" = J_y ∪ J_t ∪ J_p.
- Rows 1–5, 26–28: data regenerated in column chunks with the same law and random-number stream
  (`tools/floors_v4.R`); values in `data/floors_cell*.json`. Rows that share a data set share the values.
  J_p is **not computed** for the 1M and p = 10⁵ records: the PIP vectors and the permutation are not in the local
  records. "all J" is J_y ∪ J_t for these rows.
- min true |z|, max null |z|, β-min ratio: `diag.json` of the record. z_j = √(n−1)·cor(x_j, y).
  β-min ratio = min|β_{S₀}| / (σ√(log p / n)). Not stored for S1/S2 rows.
- For n = 50 (rows 16–17) the windows S₀ ∪ J have 25 columns, half of n. The union of all J has more than n − 1
  columns, so its correlation matrix is singular.

### 6.1 Windows of the cap size K (extra, four data sets)

The Lead's candidate condition (ASTRA brief, route R-T) is a floor on windows of size up to K + s₀. This is a cheap
check of what such a floor looks like at the cap size. Windows contain S₀ and K − s₀ nulls: the nulls most correlated
with y (y-window), the nulls most correlated with a truth (t-window), or nulls drawn uniformly (200 draws, fixed seed).

{{T7}}

Source: `tools/cap_window.R`, `data/cap_window.tsv`. These are a few windows, not a minimum over all windows of size K.
The minimum over all windows can only be smaller.

## 7. What is not stored

Status after the Lead's answers of 2026-12-01. ENG_REQUEST E2 (origin/dept/theory-thm5,
`Theory_work/Dept/thm5/ENG_REQUEST.md`) already asks Engineering for items 1, 3 and 4. Nothing new is requested here.

1. **Per-island PIPs of the truths and of the top nulls.** S1/S2: not stored at all. v4: only the maximum over all
   columns of the range and the SD (§3). Requested in E2(c).
2. **Full top-model list.** S1/S2: top 50 only. v4: none locally. The intervals of §5 have width at most 0.023 in 27 of
   28 rows (row 16: 0.158). Not requested: the theorem does not use the list.
3. **LS0 move counts and paths for S1/S2.** Only flags are stored. Requested in E2(a).
4. **HPM phase for S1/S2** (where the HPM was first scored). Not stored. Requested in E2(b).
5. **J_p floors for the 1M and p = 10⁵ records.** Not computed (the PIP vector and `perm.json` are on NOTS).
   **Dropped**: not needed for the theorem (Lead).
6. **min ESS/N for rows 5, 26, 27, 28.** `collect/island_logZ.json` is missing for these records.
   **Dropped**: not needed for the theorem (Lead).
7. **log π₀(S₀) for R1a, R1b, R1c.** Not in START_MASS. Not needed: π₀(S₀) is not in the theorem.
8. **The `truth.json` label** (§1): passed by the Lead to the Manager for Engineering.

## 8. Observations

### 8.1 Summary numbers (computed by the script from the tables)

{{FACTS}}

### 8.2 What the table shows

Each item is CHECKED-ON-DATA on these 28 data sets only. None is a general claim.

1. **Every failure is a failure of the posterior, not of the search.** In all 11 failures the returned HPM has a
   strictly higher score than S₀ (by 1.03 to 46.4). So S₀ is not the posterior mode on those data sets, and no
   algorithm that reports the posterior correctly could return S₀ as the HPM. In all 17 successes the HPM equals S₀.
   Limit: this says the HPM beats S₀. It does not prove that the exact MPM differs from S₀ on those data sets.
2. **Success does not need a large posterior mass at S₀.** In the successes Π(S₀|D) is at most 0.13 to 0.62 (upper
   bounds). It is never near 1. What is near 1 is the share of the supersets of S₀: the list share is at least 0.966
   in 16 of 17 successes. The exception is row 18 (S2_070 rep 1): superset share 0.58 to 0.59, min true PIP 0.564,
   still a success. So on these data the output is right because the mass sits on S₀ plus a few nulls, with each null
   PIP below 1/2. A finite-n statement in terms of Π(S₀|D) close to 1 would not describe any of these data sets.
3. **Start mass does not separate successes from failures.** Successes occur with log π₀(S₀) from −51.6 to −0.7.
   Failures occur from −75.6 to −18.3. Row 2 (902) succeeds at log π₀(S₀) = −51.6. (START_MASS §4 says the same.)
4. **Island agreement at 1M is tight when the run succeeds.** For rows 1, 2, 3, 5, 26, 27, 28 no column's PIP differs
   between islands by more than 0.0084. In the failure (row 4) the largest range is 0.12.
5. **PIP agreement does not need evidence agreement.** Row 3 (903): SD of log Ẑ_r is 0.84 and R_eff is 7.8 of 16, yet
   the island PIPs agree within 0.0084. Rows 19 and 23 (S2, flag E2) have SD above 1; row 23 is a success.
6. **S₀ was found before the terminal phase in every v4 success.** It was first scored in the block tables (rows 5,
   26), in the pilot (rows 1, 3), or in the final bridge (rows 2, 27, 28), always by a Gibbs flip or a table. The final
   local search made 0 moves in all 8 records.
7. **LS0 alone is not reliable.** From the start mode it reaches S₀ in rows 1, 2, 5, 26, 27, 28. In row 3 (903) it
   stops after 2 moves at a certified local maximum 15.17 below F(S₀). S₀ was found by the pilot instead.
8. **Small-window floors do not separate successes from failures.** λ(S₀) is 0.13 to 0.26 when the truths are adjacent
   columns of an AR(1) design (S1, 1M, R1, S2_120) and 0.53 to 0.60 when they are spread (S2 beta-type 1). With 20
   nulls added the floor is 0.15 to 0.23 for n = 500, 0.06 to 0.24 for n = 100 and 0.02 to 0.06 for n = 50. Failures
   and successes have the same floors (row 4 against rows 1–3; S1_02 against S1_03). What separates them is the signal:
   β-min ratio 2 in row 4 against 3 to 6 in rows 1–3; SNR 1 against 2 to 3 in S1.
9. **Marginal correlations do not identify the truths.** In the 1M and R1 data the smallest true |z| is 0.04 to 1.2
   while the largest null |z| is 4.9 to 7.0. A condition based on marginal screening would fail on our data.
10. **At the cap size the floor is small for dimensional reasons.** Windows of K = n/2 columns have λ between 0.03 and
    0.14 on the four data sets checked, including random windows of an independent design (S2_070, ρ = 0: median 0.10).
    A floor "on all windows of size up to K + s₀" would have to hold with a constant below these values, and the
    minimum over all such windows is smaller still.
    CONJECTURE: for p ≥ n that minimum is not bounded away from zero at the rate a proof would need. Not checked.

### 8.3 How the data relate to the statement of Theorem 5 (STATEMENT.tex rev 2, 2026-12-01)

The statement has three parts (`../PROOF_PLAN.md` §4–§6): (a) a deterministic band certificate, (b) a bound from the
occupancy at one time, (c) the asymptotic statement under Thm 2(b) and (H-visit).
"S₀ is the posterior mode with a margin" is **not** an assumption of the theorem: it is what Thm 2(b) concludes.

- **Part (c) is an asymptotic tool, not a description of the simulations.** Its bound uses
  ρ = (1 − Π(S₀|D))/Π(S₀|D). In the 17 successes Π(S₀|D) is at most 0.13 to 0.62 (item 2), so ρ ≥ 0.6 and
  (B + 5)ρ > 1: the bound b + (1 − b)·min{1, (B+5)ρ} equals 1 on every stored data set. CHECKED-ON-DATA.
  The bound is informative only when Π(S₀|D) is close to 1, which is Thm 2(b)'s regime.
- **Parts (a) and (b) are the ones that can fit the stored successes**: the MPM equals S₀ although Π(S₀|D) is far
  from 1, because the mass sits on supersets of S₀ (item 2). They compare the output with the exact PIPs and need
  the recorded states to lie mostly in a set of models on which the marks vary little.
- **No input of (a) or (b) is stored for any fit**: not the mark ranges on a shell, not the posterior mass outside
  it, not the share of recorded states outside it, not the occupancy at a round boundary. PROOF_PLAN.md §8 lists
  what the static scan and the logged re-run must deliver.
- **What the stored numbers do say.** The empirical margin (distance of the measured PIPs from 1/2) is the room a
  certificate has: 0.28 to 0.47 on the 1M successes, 0.20 to 0.48 on the S1 successes, and 0.064 to 0.435 on the S2
  successes (§2). S2_070 rep 1 has margin 0.064 and at most 59% of its list weight on supersets of S₀ (§5): a shell
  around S₀ cannot certify that fit if the list weights are close to the posterior.
- **All 11 failures are posterior failures** (item 1): the HPM scores above S₀ in every one. They are outside
  Thm 2(b)'s conclusion, so part (c) says nothing about them, and they say nothing against it.
- **903 (row 3).** It is a success: MPM = HPM = S₀ and the island PIPs agree within 0.0084 (items 4, 5). Yet LS0
  from the start mode stops at a certified local maximum 15.17 below F(S₀) (item 7). So a condition that asks the
  terminal rounds to repair every capped state fails on this data set while the run succeeds. Parts (a) and (b)
  attribute the success to where the particles were when the marks were read. That is not stored.
  The same local maximum rules out one way of using part (a) on this data set: the set "any subset of the truth plus
  at most R extra predictors" with R ≥ 2 contains that model (it has at most 6 columns; at most 2 are nulls, by the
  start mode's content in START_MASS), and there the conditional inclusion probability of a missing truth is at most
  1/2. Details and qualifications: `../PROOF_PLAN.md` §8.3.
- **Design floors** (items 8 and 10) are not in the statement. They are kept as a record of why a floor up to the
  cap size was not chosen.
- **(H-visit) is not checked on any stored data set.** Whether a particle was at S₀ at some time before the measured
  rounds is not stored for any fit. What is stored: the share of terminal states at S₀ (§5, last column; 0.212 for
  903), which is a different quantity, and the phase in which S₀ was first **scored** (item 6), which bears on the
  HPM clause only. The logged re-run records a visit flag per particle (ENG_REQUEST, Addendum A).

## 9. Data identity and reproduction

- S1/S2: `gen_data(setting, rep)` reproduces the recorded `data_seed` and S₀. The two stored design diagnostics
  (`diag_data$lambda_min_S0`, `diag_data$max_abs_corr_null_true`, computed on NOTS at fit time) are recomputed from the
  regenerated data: largest absolute difference 1.0e−15 over the 20 data sets (columns `id_*` of `data/evidence_s1s2.tsv`).
- 1M, p = 10⁵, p = 5000: the chunked generator is identical to `gen_data` in a self-test (cell 7, p = 5000: X and y
  identical; chunk sizes 1700 and 20000 give the same result). For every record the |z| of the ten truths and of the
  five largest nulls computed from the regenerated data equal `diag.json` of the record within 5e−14 (cells 901, 902,
  903, 904, 907 and S1_07 rep 1).
- Commands, from the worktree root, with `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1`:
  - harness files: `git show origin/exp/P1M:Experiments/S1S2/harness/generate.R > .rc_tmp/harness/generate.R`; the same
    for `Experiments/S1S2/specs/settings.tsv`.
  - `Rscript Theory_work/Dept/thm5/fable/tools/evidence_s1s2.R .rc_tmp/harness Theory_work/Dept/thm5/fable/data`
  - `python3 Theory_work/Dept/thm5/fable/tools/evidence_v4.py Theory_work/Dept/thm5/fable/data`
  - `Rscript Theory_work/Dept/thm5/fable/tools/floors_v4.R <cell> <p> <snr> <out.json>` for (7, 5000, 2), (907, 1e5, 2),
    (901, 1e6, 3), (902, 1e6, 2), (903, 1e6, 1.5), (904, 1e6, 1). About 100 s and 0.5 GB per 1M cell.
  - `Rscript Theory_work/Dept/thm5/fable/tools/cap_window.R .rc_tmp/harness Theory_work/Dept/thm5/fable/data/cap_window.tsv`
  - `python3 Theory_work/Dept/thm5/fable/tools/evidence_md.py`
- The records and the S1/S2 fits were read only. Scratch files are under `.rc_tmp/` of the worktree.
