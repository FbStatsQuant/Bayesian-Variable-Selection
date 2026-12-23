import SmcBvs.Design.LDes

/-!
# O1a (hedge): the design event `E₂` does the work of the transfer lemma (T1 `CPA_PLAN` v1.1 §11)

* `E2_raw`: `E₂(q)` (population-standardised) gives, for every affine draw `a + uᵀx` with `|supp u| ≤ q`,
  `E(a + uᵀx)² ≤ (2/n) Σᵢ (a + uᵀxᵢ)²` (transport by `integral_shift_sq`);
* `window_O1`, `supSize_le_qwin_O1`: the support bound `2s + ⌈32t/log n⌉` of a draw outside Lemma X's bad set
  lies in the window `q_n(M)` for `t ≤ M log n` in the range of `dist1_good_tests`.
-/

noncomputable section
open MeasureTheory Matrix Finset

namespace SmcBvs

/-- **O1a transport** (`CPA_PLAN` §11): on `E₂(q)`, stated in population-standardised coordinates, every affine
draw `a + uᵀx` with `|supp u| ≤ q` has `E(a + uᵀx)² ≤ (2/n) Σᵢ (a + uᵀxᵢ)²`: with `ã = a + Σⱼ uⱼ mⱼ` and
`wⱼ = sd(xⱼ) uⱼ`, `a + uᵀx = ã + wᵀζ(x)` and `E(ã + wᵀζ)² = ã² + wᵀΓw` (`integral_shift_sq`). -/
lemma E2_raw {tr : TruthSeq} {n q : ℕ} (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) {X : Fin n → Fin (tr.p n) → ℝ}
    (hE2 : E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q (DX X))
    (a : ℝ) (u : Fin (tr.p n) → ℝ) (hu : supSize u ≤ q) :
    ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2 := by
  have hsd : ∀ j, tr.sd n j ≠ 0 := fun j => (Real.sqrt_pos.2 (hvar j)).ne'
  set w : Fin (tr.p n) → ℝ := fun j => tr.sd n j * u j with hw
  set a' : ℝ := a + ∑ j, u j * tr.mean n j with ha'
  have hx : ∀ x : Fin (tr.p n) → ℝ, a + u ⬝ᵥ x = a' + wzs (tr.Px n) w x := by
    intro x
    have h : ∀ j, u j * x j = u j * tr.mean n j + w j * zstd (tr.Px n) j x := by
      intro j
      show u j * x j = u j * tr.mean n j + tr.sd n j * u j * ((x j - tr.mean n j) / tr.sd n j)
      field_simp [hsd j] <;> ring
    simp only [dotProduct, wzs, h, Finset.sum_add_distrib, ha']
    ring
  have hsupp : supSize w ≤ q := by
    refine le_trans (le_of_eq ?_) hu
    unfold supSize; congr 1; ext j; simp [hw, hsd j]
  have h := hE2 a' w hsupp
  calc ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) = ∫ x, (a' + wzs (tr.Px n) w x) ^ 2 ∂(tr.Px n) := by
        simp only [hx]
    _ = a' ^ 2 + w ⬝ᵥ Gam (tr.Px n) *ᵥ w := integral_shift_sq hL2 a' w
    _ ≤ 2 * ((n : ℝ)⁻¹ * ∑ i, (a' + ∑ j, w j * zrow (tr.mean n) (tr.sd n) (DX X) i j) ^ 2) := by
        rw [Gam_eq]; linarith
    _ = 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2 := by
        rw [div_eq_mul_inv, mul_assoc]
        congr 2
        exact Finset.sum_congr rfl fun i _ => by rw [hx (X i)] <;> rfl

/-- **O1a window**: for `log n ≥ 3`, `M ≥ 1`, `t ≤ M log n`, the support bound of a draw outside Lemma X's bad
set, `2s + ⌈32t/log n⌉`, is at most `⌈C_q M log n⌉` (`C_q ≥ (4s+8)/log 2`, `log 2 < 7/10`). -/
lemma window_O1 {n s : ℕ} {A M t : ℝ} (hA : 0 ≤ A) (hM : 1 ≤ M) (hL : 3 ≤ Real.log n) (ht0 : 0 ≤ t)
    (ht : t ≤ M * Real.log n) : 2 * s + ⌈32 * t / Real.log n⌉₊ ≤ ⌈Cq s A * M * Real.log n⌉₊ := by
  have hL0 : 0 < Real.log n := by linarith
  have hl20 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl2 : Real.log 2 < 7 / 10 := by have := Real.log_two_lt_d9; norm_num at this ⊢; linarith
  have hc0 := Cq_pos s hA
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have hc : 4 * (s : ℝ) + 8 ≤ Cq s A * Real.log 2 := by
    unfold Cq; rw [div_mul_cancel₀ _ hl20.ne']; nlinarith [mul_nonneg hs0 hA]
  have hcl : Cq s A * Real.log 2 < Cq s A * (7 / 10) := mul_lt_mul_of_pos_left hl2 hc0
  have hc7 : (40 * (s : ℝ) + 80) / 7 ≤ Cq s A := by linarith
  have h3 : 3 * (Cq s A * M) ≤ Cq s A * M * Real.log n :=
    by nlinarith [mul_pos hc0 (by linarith : (0 : ℝ) < M)]
  have h4 : (40 * (s : ℝ) + 80) / 7 * M ≤ Cq s A * M := mul_le_mul_of_nonneg_right hc7 (by linarith)
  have hsM : (s : ℝ) ≤ s * M := by nlinarith
  have h1 : (⌈32 * t / Real.log n⌉₊ : ℝ) < 32 * M + 1 := by
    have h := Nat.ceil_lt_add_one (show 0 ≤ 32 * t / Real.log n by positivity)
    have : 32 * t / Real.log n ≤ 32 * M := by rw [div_le_iff₀ hL0]; linarith
    linarith
  have : ((2 * s + ⌈32 * t / Real.log n⌉₊ : ℕ) : ℝ) ≤ (⌈Cq s A * M * Real.log n⌉₊ : ℝ) := by
    push_cast
    linarith [Nat.le_ceil (Cq s A * M * Real.log n)]
  exact_mod_cast this

/-- The window step used by `thm_th_dist_window` (O1a): in the range `16 log n ≤ M0s log n ≤ t ≤ √n`, `t ≤ M log n`,
`n ≥ 3`, a support of size `≤ 2s + ⌈32t/log n⌉` has size `≤ q_n(M)` (`log n ≥ 3` since `√n ≥ 16`). -/
lemma supSize_le_qwin_O1 {n p s : ℕ} {A M M0s t : ℝ} (hA : 0 ≤ A) (hM : 1 ≤ M) (hn3 : 3 ≤ n)
    (hM0s : 16 ≤ M0s) (ht1 : M0s * Real.log n ≤ t) (ht2 : t ≤ Real.sqrt n) (htM : t ≤ M * Real.log n)
    {u : Fin p → ℝ} (hu : supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊) : supSize u ≤ qwin n p s A M := by
  have hlog1 := log_ge_one hn3
  have hlog0 : 0 < Real.log n := by linarith
  have hnR0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have h16L : 16 * Real.log n ≤ t := (mul_le_mul_of_nonneg_right hM0s hlog0.le).trans ht1
  have hlog3 : 3 ≤ Real.log n := by
    have h16 : 16 ≤ Real.sqrt n := by nlinarith
    have h256 : (256 : ℝ) ≤ n := by nlinarith [Real.sq_sqrt hnR0.le]
    have e : Real.log 256 = 8 * Real.log 2 := by
      rw [show (256 : ℝ) = 2 ^ 8 by norm_num, Real.log_pow]; norm_num
    have := Real.log_le_log (by norm_num) h256
    have := Real.log_two_gt_d9
    linarith
  refine le_min ?_ (hu.trans (window_O1 hA hM hlog3 (by linarith) htM))
  unfold supSize
  exact (Finset.card_filter_le _ _).trans (by simp)

end SmcBvs
