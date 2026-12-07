# CP1 Independent Fidelity Read — Theorem 1 Size Clause (`THM1_SIZE`, `78316648`)

- **Reviewer:** Neon (independent read-only CP1 fidelity audit; no build run)
- **Target commit:** `78316648` (`lean/thm1`), compared against baseline `721cbf6f` (`lean-thm1-v1-presize`)
- **Signed reference:** `origin/main:Theory_work/Dept/t1/THM1.md` (§A 1.1, 1.2, 1.5 notes 1–5; Part I L-Δ1 … L-Δ10)
- **Lean files inspected:** `SmcBvs/ThmD/Proof.lean`, `SmcBvs/ThmD/Statement.lean`, `SmcBvs/ThmD/Companion.lean`, `SmcBvs/Dist/Dist1.lean`, `SmcBvs/Dist/Dist1/Numeric.lean`, `SmcBvs/Dist/LemmaX/Defs.lean`, `SmcBvs/Model/{Data,Truth}.lean`, `SmcBvs/Posterior/Basic.lean`, `SmcBvs/Hellinger/Basic.lean`, `SmcBvs/Assumptions/Basic.lean`, `SmcBvs/Scale/Basic.lean`, `SmcBvs/ThmD/NonVacuity.lean`, `scripts/check.sh`, and docs (`CP1_thm1_size.md`, `CP1.md`, `CP1_v1.1.md`, `PAPER_DELTA.md`, `DECISIONS.md`, `STATUS.md`)

**Verdict:** `MATCH-WITH-LISTED-DEVIATIONS` (**exact `MATCH` on the `THM1_SIZE` delta** — 0 new statement deviations beyond standing CP1/v1.1 items D1–D3, S1, V1)
**Score:** **9.8 / 10** (0 blocking, 2 minor, 5 notes)

---

## 1. Clause-by-Clause Fidelity Check (`THM1.md` §1.1–1.2, §1.5, L-Δ1–L-Δ10)

| Check | Signed text / L-Δ requirement | Lean (`78316648`) | Result |
|---|---|---|---|
| **(a) Single joint event, `\|S\|`, `s₀`** | Display (1): $\Pi\{d_H(f,f^*)>\epsilon_n\text{ or }|S|>s_0+C_1M\mid D_n\}>n^{-c_HM}$ inside one posterior prob; $s_0=|\operatorname{supp}\beta^*|$ at row $n$ ($s_0=0$ allowed, note 5); $|S|$ = model size. | `ThmD/Proof.lean:53–56,272–275`: `postProb D (fun S θ v => epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))`; `TruthSeq.S0` (`Model/Truth.lean:41`) = `univ.filter (β n j ≠ 0)`; `S ∈ Omega D ⊆ powerset (retained D)` (`Posterior/Basic.lean:45`). | **MATCH** |
| **(b) Witness order & `C₁` free of `L`** | Fixed $c_H>0, M_0\ge1, C_1>0$ depending on $(s,A,L,c_\psi,\bar\kappa)$, before laws, $M, n$; "$C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only." | `ThmD/Proof.lean:44–46,265–267`: `(s : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) : ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L → ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ …`; witness `C1 = 33 / Cs ^ 2` from `dist1_good` (no `L`). | **MATCH** (see N1) |
| **(c) Companion `n₀(M)` structure** | Final sentence of §1.2 & note 2: $n_0(M)$ depends only on $M$, constants, and $n_{C_q M+1}$ (A4–A5 window); size clause does not move $n_0(M)$. | `ThmD/Proof.lean:46–56`: `∃ N : ℝ → ℕ` after `M0` before `tr, P`, with `SubGaussianAt`/`NoNearCollinearityAt` at `Cq s A * M + 1`; identical `N M` construction to `721cbf6f`. | **MATCH** (see N2) |
| **(d) Verbatim density-only forms** | Note 3, L-Δ3: old density-only statements remain true with same `cH, M0, n0/N`; `check.sh` `MAINS` aligned. | `ThmD/Proof.lean:306–317,326–335`: `thm_th_dist_window_density` and `thm_th_dist_density` are token-for-token identical to `721cbf6f:Lean/SmcBvs/ThmD/Proof.lean:40–51,246–255` (bar `_density` name suffix), derived via `density_failure_subset` (`D1.postProb_mono`). All four are in `scripts/check.sh:21`. | **MATCH** |
| **(e) Lean delta L-Δ1 … L-Δ10** | L-Δ1–L-Δ4, L-Δ7–L-Δ9 in Lean; L-Δ5 (Cor 2(i)), L-Δ6 (wording), L-Δ10 (notes 5/8, Part D) N/A. | `ThmD/Statement.lean:7–24` quotes §1.2; `Dist/Dist1.lean:50–91` restores `((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)` with bridge `D1.supSize_eq_S0_card` and `D1.not_size_of_not_badX`; Step 3 `hC1M : 33 / Cs ^ 2 * M = 33 * t / Real.log n` (`Proof.lean:192`); Step 1 direct on joint predicate (`Proof.lean:195–214`, see N3); `DECISIONS.md:17` (L-11); L-Δ5/6/10 legitimately N/A (no Cor 2 in `SmcBvs/`). | **MATCH** |
| **(f) Non-vacuity & no weakening** | Hypotheses unchanged; event active and non-trivial; outer measure & exceptional data preserved. | Hypotheses unchanged (`ThmD/NonVacuity.lean` still covers all 6 assumptions). Because `C1` is fixed before `tr, M, n` while `K = min(p_ret, ⌊n/2⌋)` grows unboundedly when $p_n\to\infty$, `{|S| > s₀ + C₁M}` is nonempty with positive posterior mass for large $n$. No silent weakening. | **MATCH** |

---

## 2. Findings

**Blocking: 0** | **Minor: 2** | **Notes: 5**

- **M1 [minor] — `Lean/STATUS.md:11,27-28,31,33,37`:** Stale pre-`THM1_SIZE` table entries beneath the updated banner: line 11 still says `thm_th_dist` is frozen at `e91b0c75` with only the v1.1 `bbar→κbar` edit; line 31 omits the restored size clause in `Dist/Dist1.lean`; line 33 says `statements identical to e91b0c75 / CP3b`; lines 27–28 still say `stated (sorry)`; line 37 says "both main theorems" rather than all four in `MAINS`. Documentation-only.
- **M2 [minor] — `Lean/SmcBvs/ThmD/Proof.lean:18-19,23`:** Leftover pre-`THM1_SIZE` prose in the module docstring: lines 18–19 still state "Both statements are moved here, text unchanged, from `ThmD/Statement.lean` and `ThmD/Companion.lean`", and line 23 lists `c_H`, `M₀`, `N(M)` without repeating `C₁` (which is already documented at lines 11–12). Documentation-only.
- **N1 [note] — `Lean/SmcBvs/ThmD/Proof.lean:44-46,265-267`:** Binding `∃ C1 > 0` before `∀ L ≥ 1` is the exact first-order encoding of both sentences of `THM1.md` §1.2 ("depending only on `(s,A,L,c_ψ,κ̄)`" and "`C₁` can be taken to depend on `(s,A,c_ψ,κ̄)` only"). It strictly implies the `∀ L, ∃ C1, cH, M0` form, loses nothing logically, and appropriately keeps `cH, M0` after `L` (since their `L`-independence is unsigned commentary note 4 / Lemma C.2).
- **N2 [note] — `Lean/SmcBvs/ThmD/Proof.lean:44-56,265-275`:** In `THM1.md`, the $n_0(M)$ uniformity sentence sits inside §1.2 rather than post-theorem prose; as under CP1 S1 / HQ Q1, `thm_th_dist` leaves `n0` existential while `thm_th_dist_window` (audited in `check.sh` `MAINS`) machine-checks the full §1.2 threshold claim verbatim.
- **N3 [note] — `Lean/SmcBvs/ThmD/Proof.lean:195-214`:** Step 1 applies `postProb_affineY`, `dH_affine`, and `S0_affine` directly to the disjunctive predicate instead of routing through `postProb_dH_affine` via intersection and complement (L-Δ4/L-Δ9); this is strictly simpler and exact since the size disjunct does not depend on `(θ, v)` or `y`.
- **N4 [note] — `Lean/DECISIONS.md:15,17`:** Row L-9 retains its original 2026-11-30 wording ("DIST-1 without the size clause") and is explicitly amended by row L-11; clean append-only convention.
- **N5 [note] — `Lean/SmcBvs/Hellinger/Basic.lean:22-25`, `Lean/SmcBvs/Posterior/Basic.lean:44-50`:** `hellinger` integrates against `Px.prod volume`, covering arbitrary (including discrete) $P_x$ per §1.1 (L-Δ6); for each `S ∈ Omega D`, the size disjunct is constant in `(θ, v)`, so the joint draw event stays measurable/open per model and `postNum` computes the exact joint posterior probability.

---

## 3. Summary

At commit `78316648`, `SmcBvs.thm_th_dist` and `SmcBvs.thm_th_dist_window` faithfully formalize the signed Theorem 1 (`THM1.md` §1.1–1.2, §1.5 notes 1–3 & 5, and Part I L-Δ1 … L-Δ10) with zero blocking findings and zero new statement deviations beyond the standing CP1/v1.1 record (D1–D3, S1, V1). The joint draw event `epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)` sits inside a single `postProb` with the exact population support size `(tr.S0 n).card` at row `n` and retained-model cardinality `S.card`; binding `∃ C1 > 0` before `∀ L ≥ 1` captures `C₁`'s independence of `L` without weakening or loss; the companion's `N M` threshold structure is preserved unchanged; `dist1_good` cleanly restores the `33 t / log n` size clause via `D1.supSize_eq_S0_card` and `D1.not_size_of_not_badX`; and `thm_th_dist_density` / `thm_th_dist_window_density` reproduce the `721cbf6f` statements verbatim with all four theorems in `scripts/check.sh` `MAINS`. The only issues found are two minor stale documentation spots (`STATUS.md` table rows and a historical sentence in `ThmD/Proof.lean`'s module docstring).
