import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.Ell
import SmcBvs.Dist.LemmaX.Retained
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.Prior.Lemmas

/-!
# R0 shared frame: `A0r:comp` (a)–(e) (fixed designs with unit Gaussian noise)

Source: `Manuscript/jrssb_draft/appendix/A0r_frame.tex` (`A0r:sec`, `A0r:comp`). Interface frozen in
`Lean/tasks/P1B_THM12/SIGNATURES_R0R2.md` §2A.

Contrast coordinates without `U` (as in `Dist/LemmaX/Contrast.lean`): `y_c` is `LX.ycen (noiseData X β ε) = μ + Cε`,
`e_c` is `LX.eC ε = Cε`, `X_{c,S}` is `colSub (Xmat (DX X)) S` (centred standardised columns), `P_S` is its column
projection `colProj`, `Q^c_S` is `LX.Qc = Qscore n X_S y_c`, `D_S` is `Dfac n X_S`, and `ℓ` is `LX.ell` (normalised
prior `ϖ`; every ratio of `ℓ` equals the paper's, the normaliser `W_K` cancels).

No `SmcBvs.ThmS.*` import (R0 rule).
-/

noncomputable section
open scoped BigOperators
open Matrix

namespace SmcBvs.Frame

variable {n p : ℕ}

/-- `c_D(g₀) = g₀/(1+g₀)`. -/
def cD (g0 : ℝ) : ℝ := g0 / (1 + g0)

/-- The remainder `𝗁 = 𝗋 ‖y_c‖²`, `𝗋 = (1+1/g₀)/(n+1)` of `A0r:comp`(c). -/
def hRem (g0 : ℝ) (n : ℕ) (y : Fin n → ℝ) : ℝ := (1 + 1 / g0) / ((n : ℝ) + 1) * (y ⬝ᵥ y)

/-- `h̄ = 3(B+1)(1+1/g₀)`, the bound on `𝗁` on the noise event. -/
def hBar (B g0 : ℝ) : ℝ := 3 * (B + 1) * (1 + 1 / g0)

/-- `ρ̄ = B(1+1/g₀)` of `A0r:comp`(d). -/
def rhoBar (B g0 : ℝ) : ℝ := B * (1 + 1 / g0)

lemma cD_pos {g0 : ℝ} (hg0 : 0 < g0) : 0 < cD g0 := by
  unfold cD
  exact div_pos hg0 (by linarith)

lemma hRem_nonneg {g0 : ℝ} (hg0 : 0 < g0) (y : Fin n → ℝ) : 0 ≤ hRem g0 n y := by
  unfold hRem
  have hk : 0 < 1 + 1 / g0 := by have : 0 < 1 / g0 := one_div_pos.mpr hg0; linarith
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by have := (Nat.cast_nonneg n : (0 : ℝ) ≤ n); linarith
  exact mul_nonneg (div_nonneg hk.le hn.le) (dot_self_nonneg' y)

lemma hBar_nonneg {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) : 0 ≤ hBar B g0 := by
  unfold hBar
  have hk : 0 < 1 + 1 / g0 := by have : 0 < 1 / g0 := one_div_pos.mpr hg0; linarith
  exact mul_nonneg (mul_nonneg (by norm_num) (by linarith)) hk.le

lemma rhoBar_nonneg {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) : 0 ≤ rhoBar B g0 := by
  unfold rhoBar
  have hk : 0 < 1 + 1 / g0 := by have : 0 < 1 / g0 := one_div_pos.mpr hg0; linarith
  exact mul_nonneg hB hk.le

/-! ## Private helpers (local copies; no `ThmS` import) -/

/-- `Q^c_S = Qscore n X_S y_c` with `X_S = colSub (Xmat (DX X)) S`. -/
private lemma comp_Qc_eq (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) :
    LX.Qc (noiseData X β ε) S =
      Qscore n (colSub (Xmat (DX X)) S) (LX.ycen (noiseData X β ε)) :=
  LX.Qc_eq_Qscore hn _ S

/-- `β_j = 0` for all `j` when `supp β = ∅`. -/
private lemma comp_beta_zero {β : Fin p → ℝ} (h : suppF β = ∅) (j : Fin p) : β j = 0 := by
  by_contra hb
  have hj : j ∈ suppF β := by simp [suppF, hb]
  rw [h] at hj
  simp at hj

/-- Iterated prior ratio: `w(k) ≤ (2p)^j w(k+j)` for `k + j ≤ p`. -/
private lemma comp_wPrior_iter {p k : ℕ} (j : ℕ) (hj : k + j ≤ p) :
    wPrior p k ≤ (2 * (p : ℝ)) ^ j * wPrior p (k + j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have ih' := ih (by omega)
    have hs := wPrior_ratio_le (p := p) (k := k + j) (by omega)
    have h2p : (0 : ℝ) ≤ 2 * p := by positivity
    calc wPrior p k ≤ (2 * (p : ℝ)) ^ j * wPrior p (k + j) := ih'
      _ ≤ (2 * (p : ℝ)) ^ j * (2 * p * wPrior p (k + j + 1)) :=
          mul_le_mul_of_nonneg_left hs (pow_nonneg h2p _)
      _ = (2 * (p : ℝ)) ^ (j + 1) * wPrior p (k + (j + 1)) := by rw [pow_succ, ← add_assoc]; ring

/-- `(x^{j/2})² = x^j` for `x ≥ 0`. -/
private lemma comp_rpow_half_sq {x : ℝ} (hx : 0 ≤ x) (j : ℕ) : (x ^ ((j : ℝ) / 2)) ^ 2 = x ^ j := by
  rw [← Real.rpow_natCast (x ^ ((j : ℝ) / 2)) 2, ← Real.rpow_mul hx, ← Real.rpow_natCast x j]
  congr 1; push_cast; ring

/-- With no constant column, `ϖ(S) = w(|S|)/W_K` with `p_ret = p`. -/
private lemma comp_modelPrior {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) :
    modelPrior (noiseData X β ε) S = wPrior p S.card / WK n p := by
  unfold modelPrior; rw [LX.pret_eq_of_nonconst ε hnc, varpi_eq]

private lemma comp_wPrior_card_pos (S : Finset (Fin p)) : 0 < wPrior p S.card := by
  apply wPrior_pos
  have := S.card_le_univ
  simp only [Fintype.card_fin] at this
  omega

/-- `‖θ*‖² = ‖θ*_{S₀}‖²` (`θ*` vanishes off `S₀`). -/
private lemma comp_theta_dot (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    thetaVec (DX X) β ⬝ᵥ thetaVec (DX X) β =
      (fun j : suppF β => thetaVec (DX X) β j) ⬝ᵥ (fun j : suppF β => thetaVec (DX X) β j) := by
  simp only [dotProduct]
  rw [Finset.sum_coe_sort (suppF β) (fun j => thetaVec (DX X) β j * thetaVec (DX X) β j)]
  symm
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  have : β j = 0 := by
    by_contra hb
    exact hj (by simp [suppF, hb])
  simp [thetaVec, this]

/-! ## `A0r:comp` -/

/-- `A0r:comp`(a): `ℓ(S)/ℓ(S ∪ S₀) ≤ (2p)^{|S₀ \ S|} (n+1)^{|S₀ \ S|/2}` (normalized prior). -/
theorem comp_a (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) :
    LX.ell (noiseData X β ε) S / LX.ell (noiseData X β ε) (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) := by
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  have hQc : ∀ U : Finset (Fin p), 0 ≤ LX.Qc (noiseData X β ε) U := fun U => by
    rw [comp_Qc_eq hn1]; exact Qscore_nonneg hn1 _ _
  have hu : ∀ U : Finset (Fin p),
      0 < 2 * (b0 * sy (noiseData X β ε) ^ 2) + LX.Qc (noiseData X β ε) U := fun U => by
    have h2 := b0_pos
    have h4 := hQc U
    positivity
  rw [LX.ell_ratio_eq (D := noiseData X β ε) (S := S) (S0 := S ∪ suppF β)
    (by rw [comp_modelPrior hnc]; exact div_pos (comp_wPrior_card_pos _) (WK_pos n p))
    (DS_pos _ S) (DS_pos _ _) (hu S) (hu _),
    comp_modelPrior hnc, comp_modelPrior hnc, div_div_div_cancel_right₀ (WK_pos n p).ne']
  have hcard : (S ∪ suppF β).card = S.card + (suppF β \ S).card := by
    rw [← Finset.union_sdiff_self_eq_union, Finset.card_union_of_disjoint Finset.disjoint_sdiff]
  have hle : S.card + (suppF β \ S).card ≤ p := by
    rw [← hcard]; simpa using (S ∪ suppF β).card_le_univ
  -- prior factor
  have h1 : wPrior p S.card / wPrior p (S ∪ suppF β).card ≤ (2 * (p : ℝ)) ^ (suppF β \ S).card := by
    have hw := comp_wPrior_iter (p := p) (k := S.card) (suppF β \ S).card hle
    have hwpos : 0 < wPrior p (S.card + (suppF β \ S).card) := wPrior_pos p _ (by omega)
    rw [hcard, div_le_iff₀ hwpos]; exact hw
  -- determinant factor
  have h2 : Real.sqrt (DS (noiseData X β ε) (S ∪ suppF β) / DS (noiseData X β ε) S) ≤
      ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) := by
    have hD := Dfac_ratio_le n (Xmat (DX X)) (Finset.subset_union_left : S ⊆ S ∪ suppF β)
    rw [hcard, Nat.add_sub_cancel_left] at hD
    rw [Real.sqrt_le_left (Real.rpow_nonneg (by positivity) _), comp_rpow_half_sq (by positivity)]
    exact hD
  -- score factor
  have hQle : LX.Qc (noiseData X β ε) (S ∪ suppF β) ≤ LX.Qc (noiseData X β ε) S := by
    rw [comp_Qc_eq hn1, comp_Qc_eq hn1]
    exact Qscore_antitone_cols hn1 (Xmat (DX X)) Finset.subset_union_left _
  have hF : ((2 * (b0 * sy (noiseData X β ε) ^ 2) + LX.Qc (noiseData X β ε) (S ∪ suppF β)) /
      (2 * (b0 * sy (noiseData X β ε) ^ 2) + LX.Qc (noiseData X β ε) S)) ^ (nuPost n) ≤ 1 :=
    Real.rpow_le_one (div_nonneg (hu _).le (hu S).le)
      ((div_le_one (hu S)).mpr (by linarith)) (nuPost_pos n).le
  calc _ ≤ (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) * 1 :=
        mul_le_mul (mul_le_mul h1 h2 (Real.sqrt_nonneg _) (pow_nonneg (by positivity) _)) hF
          (Real.rpow_nonneg (div_nonneg (hu _).le (hu S).le) _) (by positivity)
    _ = _ := mul_one _

/-- `A0r:comp`(b), first part: `‖(I - P_S) y_c‖² ≤ Q^c_S`. -/
theorem comp_b_ge (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) :
    ((1 - colProj (colSub (Xmat (DX X)) S)) *ᵥ LX.ycen (noiseData X β ε)) ⬝ᵥ
      ((1 - colProj (colSub (Xmat (DX X)) S)) *ᵥ LX.ycen (noiseData X β ε)) ≤
      LX.Qc (noiseData X β ε) S := by
  rw [Matrix.sub_mulVec, Matrix.one_mulVec, comp_Qc_eq hn]
  exact Qscore_ge_proj hn _ _

/-- `A0r:comp`(b), second part: for `S₀ ⊆ D`, `(I - P_D) y_c = (I - P_D) e_c` and `‖e_c‖² - ‖P_D e_c‖² ≤ Q^c_D`. -/
theorem comp_b_sup (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {D : Finset (Fin p)}
    (hD : suppF β ⊆ D) (ε : Fin n → ℝ) :
    (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.ycen (noiseData X β ε) =
      (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε ∧
    LX.eC ε ⬝ᵥ LX.eC ε -
      (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.eC ε) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.eC ε) ≤ LX.Qc (noiseData X β ε) D := by
  have hn1 : 1 ≤ n := by omega
  obtain ⟨θ, hθ⟩ := LX.muVec_mem hn hnc hD
  have hθ' : muVec (DX X) β = colSub (Xmat (DX X)) D *ᵥ θ := hθ
  have hy : LX.ycen (noiseData X β ε) = colSub (Xmat (DX X)) D *ᵥ θ + LX.eC ε := by
    rw [← hθ']; exact LX.ycen_noise X β ε
  have h1 : (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.ycen (noiseData X β ε) =
      (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε := by
    rw [hy, Matrix.mulVec_add, Matrix.sub_mulVec, Matrix.one_mulVec,
      colProj_mulVec_col (colSub (Xmat (DX X)) D) θ, sub_self, zero_add]
  refine ⟨h1, ?_⟩
  have h2 := comp_b_ge hn1 X β ε D
  rw [h1, Matrix.sub_mulVec, Matrix.one_mulVec] at h2
  have h3 := dot_self_split (colSub (Xmat (DX X)) D) (LX.eC ε)
  linarith

/-- `A0r:comp`(c), nonempty `D ⊇ S₀`: `Q^c_D ≤ ‖(I - P_D) e_c‖² + h(y_c)`. -/
theorem comp_c (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {D : Finset (Fin p)}
    (hD : suppF β ⊆ D) (hDne : D.Nonempty) {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin ((colSub (Xmat (DX X)) D)ᵀ * colSub (Xmat (DX X)) D))
    (ε : Fin n → ℝ) :
    LX.Qc (noiseData X β ε) D ≤
      ((1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε) ⬝ᵥ
        ((1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε) +
      hRem g0 n (LX.ycen (noiseData X β ε)) := by
  have hn1 : 1 ≤ n := by omega
  haveI : Nonempty D := hDne.to_subtype
  have hGg := (le_lambdaMin_iff (isHermitian_gram (colSub (Xmat (DX X)) D)) g0).mp hfl
  have hsplit := QcScore_le_split hn1 one_pos hg0 (colSub (Xmat (DX X)) D) hGg
    (LX.ycen (noiseData X β ε))
  have hQ : LX.Qc (noiseData X β ε) D =
      QcScore n 1 (colSub (Xmat (DX X)) D) (LX.ycen (noiseData X β ε)) := by
    rw [comp_Qc_eq hn1, Qscore_eq_QcScore_one hn1]
  have h1 : LX.ycen (noiseData X β ε) - colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε) =
      (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε := by
    rw [← (comp_b_sup hn hnc hD ε).1, Matrix.sub_mulVec, Matrix.one_mulVec]
  have h2 := dot_self_split (colSub (Xmat (DX X)) D) (LX.ycen (noiseData X β ε))
  have hPy := dot_self_nonneg'
    (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε))
  have hres := dot_self_nonneg'
    (LX.ycen (noiseData X β ε) - colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε))
  have hk : 0 < 1 + 1 / g0 := by have : 0 < 1 / g0 := one_div_pos.mpr hg0; linarith
  have hnR : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hr : 1 * (1 + 1 / g0) / ((n : ℝ) + 1 * (1 + 1 / g0)) ≤ (1 + 1 / g0) / ((n : ℝ) + 1) := by
    rw [one_mul]
    have : 0 < 1 / g0 := one_div_pos.mpr hg0
    exact div_le_div_of_nonneg_left hk.le (by linarith) (by linarith)
  have hk' : 0 ≤ (1 + 1 / g0) / ((n : ℝ) + 1) := div_nonneg hk.le (by linarith)
  have hPle : (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε)) ⬝ᵥ
      (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε)) ≤
      LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε) := by linarith
  have h3 : 1 * (1 + 1 / g0) / ((n : ℝ) + 1 * (1 + 1 / g0)) *
      ((colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε)) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.ycen (noiseData X β ε))) ≤
      (1 + 1 / g0) / ((n : ℝ) + 1) * (LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε)) :=
    mul_le_mul hr hPle hPy hk'
  rw [hQ]
  refine hsplit.trans ?_
  rw [h1]
  unfold hRem
  linarith

/-- `A0r:comp`(c), empty case `D = S₀ = ∅`: `Q^c_∅ = ‖y_c‖² = ‖e_c‖²` and `Dfac n (colSub _ ∅) = 1`. -/
theorem comp_c_empty (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) {β : Fin p → ℝ}
    (hS0 : suppF β = ∅) (ε : Fin n → ℝ) :
    LX.ycen (noiseData X β ε) = LX.eC ε ∧
      LX.Qc (noiseData X β ε) ∅ = LX.eC ε ⬝ᵥ LX.eC ε ∧
      Dfac n (colSub (Xmat (DX X)) ∅) = 1 := by
  have hβ := comp_beta_zero hS0
  haveI : IsEmpty (↥(∅ : Finset (Fin p))) := ⟨fun x => Finset.notMem_empty x.1 x.2⟩
  have hy : LX.ycen (noiseData X β ε) = LX.eC ε := by
    funext i
    rw [LX.ycen_noise]
    simp [muVec, hβ]
  refine ⟨hy, ?_, ?_⟩
  · rw [comp_Qc_eq hn, hy]
    simp only [Qscore, Matrix.dotProduct_of_isEmpty, mul_zero, sub_zero]
  · unfold Dfac
    simp [Matrix.det_isEmpty]

/-- `A0r:comp`(d): under (E; B) and (F) on `S₀`, `‖θ*‖² ≤ n B / g0` and `Q^c_{S₀} ≤ ‖e_c‖² + ρ̄`. -/
theorem comp_d (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {B g0 : ℝ}
    (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (ε : Fin n → ℝ) :
    thetaVec (DX X) β ⬝ᵥ thetaVec (DX X) β ≤ n * B / g0 ∧
      LX.Qc (noiseData X β ε) (suppF β) ≤ LX.eC ε ⬝ᵥ LX.eC ε + rhoBar B g0 := by
  have hθ : thetaVec (DX X) β ⬝ᵥ thetaVec (DX X) β ≤ n * B / g0 := by
    rcases Finset.eq_empty_or_nonempty (suppF β) with h0 | hne
    · have hβ := comp_beta_zero h0
      have h00 : thetaVec (DX X) β ⬝ᵥ thetaVec (DX X) β = 0 := by
        simp [dotProduct, thetaVec, hβ]
      rw [h00]
      exact div_nonneg (mul_nonneg (Nat.cast_nonneg n) hB) hg0.le
    · haveI : Nonempty (suppF β) := hne.to_subtype
      have hG := (le_lambdaMin_iff (isHermitian_gram (colSub (Xmat (DX X)) (suppF β))) g0).mp
        (hfl hne) (fun j : suppF β => thetaVec (DX X) β j)
      rw [quad_G] at hG
      have hmuEq : muVec (DX X) β =
          colSub (Xmat (DX X)) (suppF β) *ᵥ (fun j : suppF β => thetaVec (DX X) β j) :=
        LX.muVec_eq_theta hn hnc
      rw [← hmuEq] at hG
      have hmm : muVec (DX X) β ⬝ᵥ muVec (DX X) β = ∑ i, muVec (DX X) β i ^ 2 := by
        simp [dotProduct, pow_two]
      rw [comp_theta_dot X β, le_div_iff₀ hg0]
      calc ((fun j : suppF β => thetaVec (DX X) β j) ⬝ᵥ (fun j : suppF β => thetaVec (DX X) β j)) * g0
          = g0 * ((fun j : suppF β => thetaVec (DX X) β j) ⬝ᵥ
              (fun j : suppF β => thetaVec (DX X) β j)) := mul_comm _ _
        _ ≤ muVec (DX X) β ⬝ᵥ muVec (DX X) β := hG
        _ = ∑ i, muVec (DX X) β i ^ 2 := hmm
        _ ≤ n * B := hmu
  refine ⟨hθ, ?_⟩
  have hth : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * (B / g0) := by
    have e : ∑ j, thetaVec (DX X) β j ^ 2 = thetaVec (DX X) β ⬝ᵥ thetaVec (DX X) β := by
      simp [dotProduct, pow_two]
    rw [e, ← mul_div_assoc]; exact hθ
  have h := LX.Qc_le_den hn X β hnc hmu hth ε
  have e2 : B + B / g0 = rhoBar B g0 := by unfold rhoBar; ring
  rw [← e2]
  exact h

/-- `A0r:comp`(e): for disjoint `S, J`, `(c_D(g0) (n+1))^{|J|} ≤ D_{S ∪ J} / D_S`. -/
theorem comp_e (X : Fin n → Fin p → ℝ) {S J : Finset (Fin p)} (hSJ : Disjoint S J)
    (hne : (S ∪ J).Nonempty) {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (S ∪ J))ᵀ * colSub (Xmat (DX X)) (S ∪ J))) :
    (cD g0 * ((n : ℝ) + 1)) ^ J.card ≤
      Dfac n (colSub (Xmat (DX X)) (S ∪ J)) / Dfac n (colSub (Xmat (DX X)) S) := by
  have hg0' : g0 ≠ 0 := hg0.ne'
  have e1 : 1 + 1 / g0 = (1 + g0) / g0 := by
    rw [add_div, div_self hg0']; ring
  have hc : cD g0 * ((n : ℝ) + 1) = ((n : ℝ) + 1) / (1 + 1 / g0) := by
    unfold cD
    rw [e1, div_div_eq_mul_div]
    ring
  have hcard : (S ∪ J).card - S.card = J.card := by
    rw [Finset.card_union_of_disjoint hSJ, Nat.add_sub_cancel_left]
  have h := Dfac_ratio_ge_lambdaMin n (Xmat (DX X)) (Finset.subset_union_left : S ⊆ S ∪ J) hne hg0 hfl
  rw [hcard, ← hc] at h
  exact h

end SmcBvs.Frame
