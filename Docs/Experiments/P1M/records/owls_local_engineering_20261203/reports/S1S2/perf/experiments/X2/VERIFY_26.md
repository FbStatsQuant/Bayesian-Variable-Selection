# VERIFY_26: does `26_x2_rule_v5.R` implement the locked X2 rule?

Independent verifier, 2026-11-27. No fresh records were opened (`perf_runs/*` and `experiments/X1/scoreboards*` untouched). No git, no NOTS, `nice -n 19`, at most 3 R processes at a time. A's script was not edited.

**Script:** `designer_A/scripts/26_x2_rule_v5.R`, sha256 `fb971590012ff27a9cbebafc96b3e1bb8f65f67c06645709a4f08b51316fd775` (71 lines).
**Rule:** `X2_RULE_v5.md` sha256 `5234161e…f46eaef1`, lock `X2_RULE_v5_LOCK.md` sha256 `6f098a60…1af48c07`. Both match the hashes the script quotes, and both files are read-only.

## Method

- **Oracle.** I wrote an independent implementation from the rule text, in `verify26/lib26.R`. It uses integer arithmetic at every threshold: `20·Σ ≤ n` for ±0.05, `50·(W−L) ≥ n` for 0.02, and `20·D < −n` for the tie-break. It uses stock R routines where the script hand-rolls: `p.adjust("holm")`, `dbinom` tails, and `binom.test(L, n, "less", conf.level = .95)` for the Clopper–Pearson upper limit.
- **Fixtures.** `write_fixture` writes `rep_RRR.rds` records in the harness layout (`status`, `support`, `selected`, `extra$hpm`, `extra$mpm_list`), with the fresh design (reps 141–160; strong S1 141–200). The data directories sit in the session scratchpad. The generators and per-scenario outputs are under `verify26/` (`out/`).
- **Tests.**
  - 40 hand-crafted boundary scenarios, each with an expectation written first (`run_handcrafted.R`).
  - 11 record-format edge cases (`run_edges.R`, `out/edges_log.txt`).
  - 160 random record sets (`run_random.R`). The first 120 are "all keep" (P1 never fired), so I added 3×40 with high win rates (seeds 11, 12, 13). These produce keep / R1 / R2 outcomes and exercise the tie-break.
  - A dry-mode run on archived reps 1–20 (strong S1 1–60), checked against an oracle built from `designer_A/out/15_rules_per_fit.tsv` (`run_dry_archive.R`).
- **Result: script and oracle agree on every gate and every decision in 200 of 200 synthetic scenarios** (40 hand-crafted + 160 random). Hand-crafted: 0 oracle disagreements, 0 expectation mismatches. Random: 0 disagreements. The 120-scenario run is in `out/random/`, the 3×40 in `out/random_11,12,13/`. Decisions seen: keep, R1 (default and sole passer), R2 (tie-break and sole passer), incomplete.

## Clause-by-clause

| # | Clause | Verdict | Evidence |
|---|---|---|---|
| §1 | Strata and cells (S2 ν6: S2_010…120; ν3.52: S2_009…119; strong S1: S1_03,04,11,12 reps 141–200; weak S1: S1_01,02,09,10 reps 141–160) | **PASS** | Lines 13–17. Planned counts printed 240 / 240 / 240 / 80 on every run. |
| §1 | Tranche d (S2_006, S2_056) and out-of-design reps ignored | **PASS** | E03: junk records for S2_006/056, reps 1, 100, 161, 201 of S2_010, S1_01, S1_03, and S1_01 reps 161–200 changed nothing (output identical to baseline). |
| §1/§2/§9 | Completeness: a stratum is read only if every planned fit has a record or terminal failure | **PASS** | T17 (one missing weak-S1 record), T18 (whole ν3.52 missing), T19 (S1 slice 181–200 missing), T20 (one ν6 record), E09 (json "ok" with no rds). All give "no recommendation; incomplete package (<stratum> not complete)", and the unread stratum's gates are not computed. |
| §4 | Incomplete package → no recommendation, missing stratum named | **PASS** | Same runs. The lines for the strata that were read are still printed, so "S2 side passed; S1 side not demonstrated" can be read from the gate lines. |
| §2 | R0 = `selected`, R1 = `extra$hpm`, R2 = `extra$mpm_list` | **PASS** | Per-fit TSV (`ex0/ex1/ex2`, `h0/h1/h2`) matches the fixtures. Dry run: all 800 per-fit rows identical to the archive oracle (4 strata). Double or unsorted indices give identical results (E11). |
| §2/Lock 1 | NA `mpm_list` → R2 = R0 (tie); empty `mpm_list` = empty model | **PASS** | T06: empty `mpm_list` on an R0-exact fit gives R2 L = 1, dHam +3, `ex2` 0, `h2` 3. T07: `NA_integer_` gives a tie and the NA count 1. T08: NA on an R0-wrong fit gives no R2 win (R1 win only). E04: logical NA, `NA_real_` and `NA_integer_` are all flagged. E05: `integer(0)` and `numeric(0)` are treated as empty. The engine's flag is `NA_integer_` (`v3_run.R:249`). |
| §2 | Terminal failure = empty selection for all three rules | **PASS** | T15, T16, E10. A record with `status != "ok"` that still carries an exact `selected`/`extra` is scored as empty for all three, so it is a tie and counted in "terminal failures". A failed json stub with `support` also counts (E01). A failed rds with no `support` is a tie too (E06). |
| §2 | W, L, Gain (equal-weight average over cells), dHam | **PASS** | `st()` (line 43–44). Agrees with the oracle in all scenarios. W/L by cell shown only for ν6 (see §10). |
| §3 P1 | One-sided exact McNemar on pooled W, L: P(X ≥ W), p = 1 if W+L = 0; Holm over two rules; adjusted p ≤ 0.05 | **PASS** | T01 (W+L=0: p 1.0000). T02 (W = 5, L = 0 for both rules: raw 1/32, adjusted 0.0625, fail). T03 (R1 W = 5, R2 W = 7: R1 adj = max(adj2, p1) = 1/32, pass). T04 (W = 6, adj 1/32, pass). Oracle `p.adjust("holm")` agrees in all random cases. |
| §3 P2 | Gain ≥ 0.02 | **PASS** | W − L = 5 passes, 4 fails (T03 vs T05). Random P2 pass counts include both outcomes. |
| §3 G2a–d | dHam ≤ +0.05 | **PASS** | T09 and T10 build the exact boundary (Σ = 12/240; 4/80 for weak S1) in each of ν6, ν3.52, strong S1 and weak S1. +0.05 exactly passes and +13/240 (+5/80) fails, in all four gates. I also checked numerically that `mean()` of the integer differences reproduces the boundary at n = 80, 240, 320, 480, in both directions. |
| §3 G1 | W ≥ L | **PASS** | T12: L = 1, W = 0 gives G1 FAIL while NI passes. T11 (L = W) passes. |
| §3 NI | `qbeta(.95, L+1, n−L) < 0.02`, upper limit 1 when L = n | **PASS** | n = 240: L = 0 → 0.0124, L = 1 → 0.0196 (pass), L = 2 → 0.0260 (fail) (T11). T14: all 240 strong-S1 fits lost → limit 1.0000, NI FAIL (the raw `qbeta(.95, 241, 0)` is also 1 in this R, so lock item 2 is met either way). The oracle's `binom.test` limit gives the same pass/fail in every random scenario. |
| §4 | Rule passes iff all eight gates hold; none → keep v3.1.1; one → that rule | **PASS** | T01, T30 (only R2 passes: R1 fails G2c at ν3.52), T31 (only R1), T32 (both fail → keep). Random runs cover all three outcomes. |
| §4 | Tie-break: D_S2 over 480 S2 fits and D_S1 over 320 S1 fits; R2 iff (D_S2 < −0.05 and D_S1 ≤ +0.05) or (D_S1 < −0.05 and D_S2 ≤ +0.05); otherwise R1 | **PASS** | T21 (D_S2 = −24/480 = −0.05 exactly) → R1. T22 (−25/480) → R2. T23 (D_S1 = −16/320) → R1. T24 (−17/320) → R2. T25 (D_S2 = −30/480 and D_S1 = +16/320 exactly) → R2. T26 (D_S1 = +17/320) → R1. T27 (D_S1 better, D_S2 = +24/480 exactly) → R2. T28 (+25/480) → R1. T29 (no difference) → R1. Strict-versus-weak inequalities at the exact boundary are all correct. |
| §9 | P1 read as adjusted p ≤ 0.05; P2, G2 and tie-break use the stated inequalities exactly | **PASS** | See above. No tolerance is introduced anywhere. |
| §9 | Bootstrap: 95% percentile interval, 10,000 resamples within cell, seed 20261127, descriptive only | **FAIL (not implemented)** | The script contains no bootstrap (`grep -n "set.seed\|boot\|quantile"` finds nothing). Header says "Gates and decision only". It affects no gate, but §9 is a frozen detail and the script is to be the official analysis. Fix: `26_fix.diff`, hunk 3. |
| §10 | Reported-only outputs | **PARTIAL (non-decisional)** | Present: stratified z p-value (ν6 only, as §8 uses it); number of NA `mpm_list` by stratum; W, L by cell for ν6. Absent: W, L by cell for ν3.52, strong S1, weak S1 (added in the fix); Exact / Hamming / F1 / TP / FP by cell and suite with the bootstrap interval (the per-fit TSV has only exact and Hamming; TP/FP/F1 are not written); evidence-flag rate and each rule inside flagged fits; R3; exact recovery given Theory's predictor; strong-S1 S0+1 fits. The last four need fields this script does not read. `experiments/X2/x2_analysis.R` and `x5c_evidence.R` appear to cover them (per `TEST.md`); I did not verify those scripts. |

## What the fix diff does (`experiments/X2/26_fix.diff`)

Applies with `patch -p1` from the `perf/` root. It changes no gate, no decision line and no per-fit output.

1. A helper `wlcell()` prints W, L by cell for every stratum that is read (§10 item).
2. A block at the end implements §9, after the decision line and before the dry banner. It runs only on strata that are complete, uses `set.seed(20261127)`, B = 10,000, and resamples fits within cell with one shared set of indices per cell for every contrast. It reports a percentile interval (`quantile` type 7 at 0.025 and 0.975) for: Gain (equal-weight), dHam for each rule and stratum, and R2 − R1 Hamming for the S2 (480) and S1 (320) packages.
3. The rule fixes the seed but not the draw order, so the intervals are reproducible with this script but not unique. An independent bootstrap in a different draw order agreed within one fit of granularity (for example R2 Gain at ν6 [+0.0250, +0.0792] and independent [+0.0250, +0.0792]; D_S1 [−0.0437, +0.0031] and independent [−0.0437, +0.0031]; R1 Gain lower end +0.0167 against independent +0.0125, i.e. one fit in 240).

Checks on the patched script (sha256 `aa9ce524e8511a9866231fc82a12a51da7fc680e007300d5508cf8dc97ef37f2`):
- The dry archive run gives gate and decision lines identical to A's saved `26_x2_rule_v5_dry_archive.txt` (`out/patched_dry_archive.txt`).
- Gate and decision lines are identical to the original on 10 of 10 re-run synthetic fixtures.

## Observations that are not FAILs (no change made)

- **Failed json stub with no `support`.** This is the harness's "record write" stub. The script stops with an explicit message (E02). The rule says a terminal failure is an empty selection, but empty-selection scoring needs S0, and a tie contributes nothing to W, L, Gain or dHam anyway. If it occurs, it blocks the run loudly rather than giving a wrong answer. The lead can either write `support` into the stub or accept a patch that treats it as a tie.
- **`extra$hpm` NA, or `selected` / `extra$hpm` / `extra$mpm_list` absent on an "ok" record.** The script stops with a message (g1, g2 in `edges_log.txt`). This matches the header ("where the rule is silent the script stops").
- **`mpm_list` stored as NULL.** If a record keeps the key with a NULL value, it is scored as the empty model (E05). The engine never emits this (flag is `NA_integer_`), and the lock names only NA as the fallback, so this is consistent.
- **A failed rds with no `support`** (failure before data generation) is scored with S0 empty (E06). All three rules are identical, so it is a tie and cannot change a gate. Its per-fit exact flag is meaningless for §10 "exact by cell" tables.
- **One records directory.** The script takes a single directory with `<setting>/rep_RRR.rds` for all four strata. If the X1 tranches and the S1 slice land in different roots, they must be merged or symlinked first; otherwise the missing records read as an incomplete package. I did not look at the fresh run layout.
- **Dry mode is explicit.** The default mode is `fresh`; `dry` is used only when named.

## Fixtures and files

`experiments/X2/verify26/`: `lib26.R` (builder and oracle), `run_handcrafted.R`, `run_edges.R`, `run_random.R`, `run_dry_archive.R`, and `out/` (per-scenario script outputs and per-fit TSVs, `handcrafted_results.rds`, `edges_log.txt`, the random summaries, `dry_archive.txt`, `bootcheck_independent.R`, and the patched-script outputs). The record trees themselves were written to the session scratchpad. Rerun: `Rscript verify26/run_handcrafted.R` etc.

## Verdict

- **Decision logic: PASS.** P1 (Holm, ≤ 0.05), P2, G2a–d, G1, NI (L ≤ 1 at n = 240, limit 1 at L = n), the incomplete-package outcomes, the NA vs empty `mpm_list` rule, terminal failure as empty, tranche d excluded, and the tie-break at the exact ±0.05 edges all match the locked rule. 200 of 200 synthetic scenarios and the archived dry run agree with an independent oracle.
- **§9 bootstrap: FAIL (not implemented).** §10 reported outputs: partial (W, L by cell for ν6 only; most of the reported items are not produced by this script). None of these affects a gate or the decision.
- **Fix:** `26_fix.diff` adds §9 and W, L by cell. It leaves every gate and decision line identical. TP/FP/F1 and the evidence / R3 items are not added; they need other fields and the companion scripts.
- **Use:** the script may produce the official decision as it stands. Apply the diff first (or run `x2_analysis.R` for §9/§10) if the official X2 analysis must also carry the §9 intervals.
