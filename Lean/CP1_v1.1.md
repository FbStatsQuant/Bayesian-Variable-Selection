# Checkpoint 1, v1.1 — Theorem 1 under LOCK v1.1 A6 (bounded signal-to-noise ratio)

**Note (2026-12-22).** Record of a checkpoint. The size clause came later (`CP1_thm1_size.md`). The current theorem is in
`SmcBvs/ThmD/Proof.lean`. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

Task lead: Opus 5.5 (Claude Work, high). Partner: Gemini 4 Neon (antigravity, high). Branch `lean/thm1`, base cad9db01
(CP3, proved under the old A6).

Lock sources (branch `dept/theory` at 5fdaaad4): `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` (LOCK v1.1),
`Theory_work/Dept/a6_snr/BRIDGE.md` v0.2 (Lemma BR), `Theory_work/Dept/a6_snr/CHANGES.md` §3–§5 (paper package
`tex/lock_03.diff`), `Theory_work/Dept/wave2/D/PROOF.md` v1.1, `Theory_work/Dept/wave2/shared/L-DES.md` v1.1.
Paper text below is `03_theory.tex` after the lock package (`lock_03.diff`, hunk at l.203–237).

Only A6, the constant list of Theorem 1, and the design layer (L-DES (P⁺), (iv)′) change. Everything else in `CP1.md`
stands; its rows 21 and 23 are replaced by rows 21′ and 23′ below.

## 0. The Lean statements and their diff against e91b0c75

```lean
theorem thm_th_dist (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))
```

Diff against the frozen CP1 statement (e91b0c75, `ThmD/Statement.lean`), token for token:

| e91b0c75 | v1.1 |
|---|---|
| `(A L cψ bbar : ℝ)` | `(A L cψ κbar : ℝ)` |
| `(hbbar : 0 < bbar)` | `(hκ : 0 < κbar)` |
| `BoundedEffects tr bbar` | `BoundedSNR tr κbar` |

Nothing else changes: same binders, same quantifier order, same event, same bound. The companion
`thm_th_dist_window` (the `n₀(M)` form, CP1 S1) changes in the same three tokens only.

The assumption, `Assumptions/Basic.lean`:

```lean
def TruthSeq.signal (tr : TruthSeq) (n : ℕ) (x : Fin (tr.p n) → ℝ) : ℝ := ∑ j, x j * tr.β n j

structure BoundedSNR (tr : TruthSeq) (κbar : ℝ) : Prop where
  var_le : ∀ n, evariance (tr.signal n) (tr.Px n) ≤ ENNReal.ofReal (κbar * tr.σ n ^ 2)
```

replacing

```lean
structure BoundedEffects (tr : TruthSeq) (bbar : ℝ) : Prop where
  beff_le : ∀ n j, tr.beff n j ≤ bbar
```

## 1. Fidelity table (changed rows)

| # | Lock v1.1 / paper clause (verbatim LaTeX) | Lean form | Deviation |
|---|---|---|---|
| 21′ | `a:th-bs`, `03_theory.tex` after `lock_03.diff` l.206–207: `There is a fixed $\bar\kappa>0$ with $\Var(x^\top\bstar)\le\bar\kappa\,\sigs^2$.` (LOCKED_STATEMENTS l.110: `There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.`) | `BoundedSNR tr κbar`: `∀ n, evariance (tr.signal n) (tr.Px n) ≤ ENNReal.ofReal (κbar * tr.σ n ^ 2)`, `tr.signal n x = ∑ j, x j * tr.β n j`; `0 < κbar` is the theorem hypothesis `hκ`; "fixed" = `κbar` bound before `tr` | none. `Var` is Mathlib's extended variance `evariance` (`∞` when `xᵀβ*` is not square integrable), so the assumption fails, as it should, for a signal of infinite variance; Mathlib's real `variance` would be `0` there and would make A6 vacuous on such laws. `σ*` is `tr.σ n` (standard deviation, CP1 row 2), so `σ*² = tr.σ n ^ 2`. The label `a:th-bs` is kept, as in the lock |
| 23′ | `03_theory.tex` l.232–233 after `lock_03.diff` (l.228–229 before; lock token edit): `There are fixed constants $c_H>0$ and $M_0$, depending only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$ fixed)` | `∀ s A L cψ κbar, (hyps) → ∃ cH > 0, ∃ M0 ≥ 1, ∀ tr P, …` | none (as CP1 row 23) |

## 2. Proof-layer items (L-DES v1.1, BRIDGE Lemma BR, PROOF.md v1.1)

All in `SmcBvs/Design/BR.lean` unless stated. None is part of the theorem statement.

| Lock item (verbatim) | Lean | Deviation |
|---|---|---|
| BRIDGE §1 / L-DES §3: `\mathcal E_0:=\Big\{\sum_{i=1}^n(u_i-\bar u)^2\le2(n-1)\,v_*^2\Big\}`, `u_i:=x_i^\top\beta^*`, `v_*^2:=\operatorname{Var}(x^\top\beta^*)` | `E0 β v2 D` with `sigU D β i = ∑ j, (D i).1 j * β j`; at the truth `v2 = sigVar tr n = variance (tr.signal n) (tr.Px n)` | none. Real `variance` here equals `Var(xᵀβ*)` because `xᵀβ* ∈ L²` under `a:th-subg` (`sigVar_le` converts) |
| `\mathcal E^+_{\rm des}(q):=\mathcal E_{\rm des}(q)\cap\mathcal E_0` | `EdesPlus tr q n D := Edes … q D ∧ E0 (tr.β n) (sigVar tr n) D` | none |
| (1.1) `\|\mu\|^2=\sum_{i=1}^n(u_i-\bar u)^2`, on every data set | `muVec_eq_sigU`, `sum_muVec_sq` (no hypothesis on `D`) | none |
| (P0) `P(\mathcal E_0^c)\le e^{-c_1n/L^4}` under A4 on supports `\le q'`, `s_0\le q'`, `n\ge3` | `E0_prob_sample` (`c₁ = 1/576`; `v*² = 0` case a.s., `v*² > 0` via `Z = wᵀζ/v*`, `w = (β_j sd(x_j))`, `B1_upper_tail` = tail (2) of B1(a)) | none. `L ≥ 1` is a hypothesis (it is in the theorem; BRIDGE gets it from B1.1) |
| (P) `P\big(\mathcal E^+_{\rm des}(q)^c\big)\le(4p+1)\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}` | `EdesPlus_prob_sample` (first form), `EdesPlus_prob_sample5` (second, `p ≥ 2`), `EdesPlus_prob_data` (data law, outer measure) | none (`p ≥ 2` is BRIDGE §1's setting; from `a:th-dim` at `n ≥ 2`) |
| (E) `\|\mu\|^2\le2(n-1)\bar\kappa\,\sigma_*^2\le n\,M_E\,\sigma_*^2,\ M_E:=2\bar\kappa` on `\mathcal E_0` | `BR_E` (both inequalities) | none |
| (C) `\|\theta^*\|^2\le\frac{\|\mu\|^2}{g_0}\le n\,M_C\,\sigma_*^2,\ M_C:=\frac{M_E}{g_0}=\frac{16\bar\kappa}{c_\psi}` on `\mathcal E^+_{\rm des}(q)` under A5 through `q'` | `BR_C_floor` (`g₀‖θ*‖² ≤ ‖μ‖²` on `𝓔₁` with the floor `FW` at `T = S₀`; `s₀ = 0` ⇒ `θ* = 0`); assembled in `ldes_window` with `g₀ = c_ψ/8` from L-DES(iii) (`FW_of_Edes`) | none |
| §2.3 (1): `s_0\le q_n(M)` for `M\ge1`, `n\ge3` | `card_le_qwin` (`s₀ ≤ s < C_q ≤ C_q M log n`, `s₀ ≤ p`) | none |
| §2.3 (5) (L₀): `L_{S_0}\le(\|\mu\|^2+\|\theta^*\|^2)/n\le(M_E+M_C)\sigma_*^2` | last line of `DesConclusions` (iv)′: `(‖μ‖² + ‖θ*‖²)/n ≤ (2κ̄ + 16κ̄/c_ψ) σ*²` | none (the variational identity for `L_{S₀}` is not needed downstream) |
| L-DES v1.1 (iv)′ and (P⁺) at `q = q_n(M)` | `DesConclusions`, `ldes_window`, `ldes_truth` (moved from `Design/LDes.lean`; `5p e^{−c₂n/L⁴}` bound, conclusions on `𝓔⁺_des`) | none |
| PROOF.md v1.1 §3 l.159: `M=M_E:=2\bar\kappa` and `M'=M_C:=M_E/g_0=16\bar\kappa/c_\psi` | `ThmD/Proof.lean`: `dist1_good … (M := 2 * κbar) (M' := 16 * κbar / cψ)` | none |
| PROOF.md v1.1 §6 Step 1 (scale; l.317): `\operatorname{Var}(x^\top\tilde\beta)=\operatorname{Var}(x^\top\beta^*)/\sigma_*^2\le\bar\kappa`; the event `\mathcal E_0` is the same for both problems | `ThmD/Proof.lean`: `hSNR'` (`BoundedSNR` for `tr.affine α* σ*` via `evariance_mul`); `EdesPlus` at the affine truth | none |
| PROOF.md v1.1 Step 4 (l.347): `\le(4p+1)\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}` | `ldes_window` gives `5p e^{−c₂n/L⁴}`; `p ≤ n^A` as before | none |

Removed: `B1c` and its helpers (`B1.lean`: old B1(c), `‖μ‖² ≤ 2s²b̄²σ*²(n−1)`, `‖θ*‖² ≤ 2sb̄²σ*²`), and the
v1.0 `DesConclusions`/`ldes_window`/`ldes_truth` (`LDes.lean`). The density route no longer uses B1(c)
(L-DES v1.1 crosswalk). `TruthSeq.beff` (eq. `th-beff`) stays: the paper still defines it.

Non-vacuity (`ThmD/NonVacuity.lean`): the witness has `β* = 0`, so `Var(xᵀβ*) = 0` and `BoundedSNR` holds for every
`κ̄ ≥ 0` (`nv_boundedSNR`); `nonvacuous_general` now takes `κ̄ > 0`. As before, it shows the six structures are jointly
satisfiable. A second instance (`nvTruthB`, `nonvacuous_signal`; for `s ≥ 1`) takes `β* = (√κ̄, 0)` with the same law:
all six hold and `0 < Var(xᵀβ*) = κ̄ σ*²`, so A6 holds with content (with equality).

## 3. Deviations and PAPER_DELTA

No deviation from the lock text. No lock step was found false. One definition row is added to `PAPER_DELTA.md`
(V1: `Var` read as the extended variance, so A6 itself carries "finite"); the paper needs no change for it, since
`a:th-subg` makes every `x_j` square integrable. Row G2 gains a note that `B1c` is removed at v1.1.

## 4. Neon read

`plan/NEON_CP1_v1.1_READ.md` (Gemini 4 Neon, high; independent, read before this file): **MATCH-WITH-LISTED-DEVIATIONS,
9.4/10, 0 blocking, 4 minor, 5 notes.** Statement delta exact (three tokens); `BoundedSNR` faithful; every Lemma BR item
matches; no lock step false. Minor M1–M3 (stale umbrella `Design/Basic.lean`, stale v1.0 docstrings, dead
`norm_sq_col`/`nv_beff`/`hσn`) fixed; M4 (the variational half of the (L₀) line is not recorded, as in v1.0) is now
said in the `DesConclusions` comment. Line references in rows 23′ and Step 1 corrected.
