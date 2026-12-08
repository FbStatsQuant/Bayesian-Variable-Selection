Verdict: PASS-WITH-MINORS
Score: 9.8 / 10
Blocking findings: 0

# CP3 Independent Audit — THM1_SIZE (`92625225`, HEAD `aa23aac3`)

- **Auditor:** Neon (read-only CP3 audit; no `lake build` run)
- **Audited code commit:** `92625225` (branch `lean/thm1`, HEAD `aa23aac3`, HQ CP1 sign-off `d8d681e3`, baseline `lean-thm1-v1-presize` = `721cbf6f`)
- **Signed text:** `origin/main:Theory_work/Dept/t1/THM1.md` (§1.1–1.2, §1.5, Part I L-Δ1…L-Δ10)

## Audit Summary

1. **Unchanged from HQ CP1 sign-off (`d8d681e3`):** Verified. `git diff d8d681e3 92625225` touches only `Lean/DECISIONS.md` (1 line, L-11 status) and `Lean/LOG.md` (+1 line); `git diff 92625225 aa23aac3` adds only `Lean/CP3_thm1_size.md`. Zero `.lean`, `lakefile.toml`, `lean-toolchain`, or `scripts/check.sh` changes after `d8d681e3`. Since `lean-thm1-v1-presize`, only 4 Lean files changed (`Dist/Dist1.lean`, `ThmD/Statement.lean`, `ThmD/Proof.lean`, `ThmD/Companion.lean`) plus `scripts/check.sh`.
2. **Statement fidelity:** Verified exact against `THM1.md` §1.2 (with only standing signed deviations D1–D3, S1, V1).
   - Joint event inside one `postProb`: `epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)` (`Lean/SmcBvs/ThmD/Proof.lean:54-57,273-276`), with `tr.S0 n = supp β*` at row `n` (`Lean/SmcBvs/Model/Truth.lean:41`) and `S ∈ Omega D` (`Lean/SmcBvs/Prior/ModelPrior.lean:34-35`).
   - Quantifier order: `∃ C1 > 0` before `∀ L ≥ 1`, then `∃ cH > 0`, `∃ M0 ≥ 1`, then laws and A1–A6 hypotheses, then `∀ M ≥ M0`, `∃ n0` / `∀ n ≥ N M` (`Lean/SmcBvs/ThmD/Proof.lean:45-57,266-276`), matching §1.2 and L-Δ2/L-Δ7 (`C1 = 33 / Cs ^ 2`).
   - Levels `n^{-(cH * M)}`, outer measure `P n`, and `Exceptional D ∨ …` preserved unchanged.
   - `SmcBvs.thm_th_dist_density` (`Lean/SmcBvs/ThmD/Proof.lean:327-336`) and `SmcBvs.thm_th_dist_window_density` (`Lean/SmcBvs/ThmD/Proof.lean:307-318`) match `lean-thm1-v1-presize` verbatim, derived from the signed theorems via `density_failure_subset` (`Lean/SmcBvs/ThmD/Proof.lean:297-303`) with the same `cH, M0, N/n0`.
3. **Soundness hygiene & build evidence:** Clean across all 70 `.lean` files (`SmcBvs/` + `SmcBvs.lean`).
   - Full source scan (including comments): 0 occurrences of `admit`, `native_decide`, `axiom`, `implemented_by`, `@[extern]`, `unsafe`, `partial`, `opaque`, `csimp`, `skipKernel`, `trustCompiler`, `ofReduceBool`, `elab`, `macro`, `initialize`, `run_cmd`; the 5 raw hits of `sorry` are all in docstrings ("0 sorry" / "no `sorry`"); the 14 `set_option` lines are all `linter.unusedSectionVars false` (none in the 4 changed files). `Lean/lakefile.toml:11-12` has only `autoImplicit = false`.
   - Proof logic in changed files is sound with no hidden weakening: `D1.supSize_eq_S0_card` (`Lean/SmcBvs/Dist/Dist1.lean:50-53`), `D1.not_size_of_not_badX` (`Lean/SmcBvs/Dist/Dist1.lean:57-73`, using `t / log n ≥ 16`), `dist1_good` (`Lean/SmcBvs/Dist/Dist1.lean:77-290`), and `ThmD/Proof.lean` Step 1 (`Lean/SmcBvs/ThmD/Proof.lean:193-222`, direct pointwise rewrite via `postProb_affineY`, `dH_affine`, `S0_affine`).
   - Non-vacuity holds for all constant tuples (`Lean/SmcBvs/ThmD/NonVacuity.lean:208-213,295-306`, covering both `β* = 0` and nonzero `β*`).
   - `Lean/scripts/check.sh:21-22,29,41-77` lists all four `MAINS`, checks standard axioms `{Classical.choice, Quot.sound, propext}`, and its Slurm adjustment (`SLURM_JOB_ID`) only drops `taskset` without weakening any audit check.
   - NOTS build evidence (`Lean/CP3_thm1_size.md:18-41`, Slurm job 3143042 at `92625225`, Lean `v4.35.0-rc2`): build OK (9000 jobs), `sorry`/`admit`/`native_decide`/`axiom` = 0, `#print axioms` = `[propext, Classical.choice, Quot.sound]` for all four `MAINS`, `CHECK PASSED (final mode)`.
4. **Docs consistency:** `CP1_thm1_size.md`, `CP3_thm1_size.md`, `DECISIONS.md` (L-9/L-11), `PAPER_DELTA.md`, and all 4 modified Lean module docstrings are mutually consistent; `STATUS.md` and `LOG.md` need a post-CP3 update (see M1).

## Findings

- **M1 [Minor] — `Lean/STATUS.md:3,37` and `Lean/LOG.md:140` (at HEAD `aa23aac3`):** Tracking records lag behind the CP1 sign-off and NOTS `check.sh` pass. At `aa23aac3`, `Lean/STATUS.md:3` still says `Next: CP1 fidelity read (Sol-1, Neon), check.sh final on NOTS...`, line 37 still says `(desktop single-file check 2026-12-07; NOTS check.sh pending)` (still unupdated in the working tree), and `Lean/LOG.md:140` stops at CP1 sign-off without logging the NOTS `check.sh` final pass (Slurm job 3143042 at `92625225`) recorded in `Lean/CP3_thm1_size.md:18-41`. Documentation-only; no impact on proofs or audit validity.
- **N1 [Note] — `Lean/SmcBvs/ThmD/Proof.lean:45-57,266-276`:** Binding `∃ C1 > 0` before `∀ L ≥ 1` while keeping `cH, M0` after `L` cleanly proves both §1.2 sentences at once without over-claiming unsigned commentary note 4 (`L`-independence of `cH, M0`), and `thm_th_dist_window` machine-checks the §1.2 `n₀(M)` uniformity sentence verbatim (standing S1).
- **N2 [Note] — `Lean/SmcBvs/ThmD/Proof.lean:193-222`:** Step 1 establishes equality of the joint posterior probability directly via `postProb_affineY`, `dH_affine`, and `S0_affine` (avoiding the complement route through `postProb_dH_affine` sketched in L-Δ4/L-Δ9); this is exact and strictly simpler since the size disjunct is invariant under response scaling.
- **N3 [Note] — `Lean/CP3_thm1_size.md:18-44`:** Independent audit verified the `check.sh` script, git history, and source hygiene locally, while relying on the logged NOTS Slurm job 3143042 transcript for the 9000-job build and `#print axioms` output; per `Lean/tasks/COMMON.md:20-21`, HQ reruns `check.sh` on NOTS before freeze.
