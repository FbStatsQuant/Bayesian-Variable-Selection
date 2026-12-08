import SmcBvs.Posterior.Basic
import SmcBvs.Prior.Lemmas
import SmcBvs.Posterior.Conjugacy
import SmcBvs.Posterior.GaussInt
import SmcBvs.LinAlg.Spectral

/-!
# Closed forms of the posterior ([P1] `lem:slab`, `prop:closed`)

Sources: [P1] = `Theory_work/Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/
T01_T02_contrast_dimension/PROOF_v3.tex`, `lem:slab` (l.68–81) and `prop:closed` (l.155–171).

* `lem_slab_lintegral` (C1): the generic Gaussian slab integral
  `∫ N_a(Y; Aθ, vI) N_k(θ; 0, nv(G+I)⁻¹) dθ = (2πv)^{-a/2} D^{-1/2} e^{-Q/(2v)}`
  (the `k`-dimensional Gaussian integral is `Posterior/GaussInt.lean`: `lintegral_exp_neg_quad`).
* `slab_lik_lintegral` (C2): the same for `slabDens D S v` and `lik D S · v` (`slabDens_eq`, `lik_eq` show that the
  normalising constant of `slabDens` is exactly that of `N_k(0, nv(G+I)⁻¹)`).
* `marginal_lik_lintegral` (C3): [P1] eq. (m), `∫_{v>0}∫ slab·IG(a₀,b₀)·lik = m(S)` (`mS`).
* `postNum_univ_pos_lt_top` (C4, guard G-a), `postProb_mem_Icc`.
* `cond_law_integral` (C5): `∫_B ∫ joint dθ dv = π(S) m(S) · IG(ν, b₀+Q_S/2)(B)` (`igMeasure`);
  `joint_lintegral`: the case `B = (0,∞)`.
-/

set_option linter.unusedSectionVars false

noncomputable section
open MeasureTheory Matrix
open scoped ENNReal BigOperators

namespace SmcBvs

section Generic

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- `N_k(θ; 0, n v (G+I)⁻¹)` with `G = AᵀA` (Lebesgue density on `ℝ^κ`). -/
def slabG (n : ℕ) (A : Matrix ι κ ℝ) (v : ℝ) (θ : κ → ℝ) : ℝ :=
  (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
    * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
    * Real.exp (-(θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / (2 * n * v))

/-- `N_a(Y; Aθ, v I_a)`. -/
def likG (A : Matrix ι κ ℝ) (Y : ι → ℝ) (v : ℝ) (θ : κ → ℝ) : ℝ :=
  (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
    * Real.exp (-((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)) / (2 * v))

/-- Constant bookkeeping for `lem:slab`. -/
lemma slab_const {k : ℕ} {tp N dG dH P : ℝ} (htp : 0 < tp) (hN : 0 < N) (hG : 0 < dG) (hH : 0 < dH) :
    tp ^ (-(k : ℝ) / 2) * Real.sqrt dG * N ^ (-(k : ℝ) / 2) * P
        * (tp ^ ((k : ℝ) / 2) * ((N⁻¹ ^ k * dH) ^ (-(1 : ℝ) / 2)))
      = P * (dH / dG) ^ (-(1 : ℝ) / 2) := by
  have h1 : tp ^ (-(k : ℝ) / 2) * tp ^ ((k : ℝ) / 2) = 1 := by
    rw [← Real.rpow_add htp, show -(k : ℝ) / 2 + (k : ℝ) / 2 = 0 by ring, Real.rpow_zero]
  have hNk : N⁻¹ ^ k = N ^ (-(k : ℝ)) := by
    rw [← Real.rpow_natCast, Real.inv_rpow hN.le, ← Real.rpow_neg hN.le]
  have h2 : (N⁻¹ ^ k * dH) ^ (-(1 : ℝ) / 2) = N ^ ((k : ℝ) / 2) * dH ^ (-(1 : ℝ) / 2) := by
    rw [Real.mul_rpow (by positivity) hH.le, hNk, ← Real.rpow_mul hN.le]
    congr 2; ring
  have h4 : N ^ (-(k : ℝ) / 2) * N ^ ((k : ℝ) / 2) = 1 := by
    rw [← Real.rpow_add hN, show -(k : ℝ) / 2 + (k : ℝ) / 2 = 0 by ring, Real.rpow_zero]
  have h3 : (dH / dG) ^ (-(1 : ℝ) / 2) = dH ^ (-(1 : ℝ) / 2) * Real.sqrt dG := by
    rw [Real.div_rpow hH.le hG.le, show -(1 : ℝ) / 2 = -(1 / 2) by ring, Real.rpow_neg hG.le,
      Real.sqrt_eq_rpow, div_eq_mul_inv, inv_inv]
  rw [h2, h3]
  calc tp ^ (-(k : ℝ) / 2) * Real.sqrt dG * N ^ (-(k : ℝ) / 2) * P
        * (tp ^ ((k : ℝ) / 2) * (N ^ ((k : ℝ) / 2) * dH ^ (-(1 : ℝ) / 2)))
      = (tp ^ (-(k : ℝ) / 2) * tp ^ ((k : ℝ) / 2)) * (N ^ (-(k : ℝ) / 2) * N ^ ((k : ℝ) / 2)) * P
          * Real.sqrt dG * dH ^ (-(1 : ℝ) / 2) := by ring
    _ = P * (dH ^ (-(1 : ℝ) / 2) * Real.sqrt dG) := by rw [h1, h4]; ring

/-- **[P1] `lem:slab`, integral part (C1).**  For `n ≥ 1`, `v > 0`:
`∫ N_a(Y; Aθ, vI) N_k(θ; 0, nv(G+I)⁻¹) dθ = (2πv)^{-a/2} D^{-1/2} e^{-Q/(2v)}`, as `ofReal`. -/
theorem lem_slab_lintegral {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) {v : ℝ} (hv : 0 < v) :
    ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG n A v θ * likG A Y v θ)
      = ENNReal.ofReal ((2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
          * Dfac n A ^ (-(1 : ℝ) / 2) * Real.exp (-(Qscore n A Y) / (2 * v))) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set N : ℝ := (n : ℝ) * v with hNdef
  have hN : 0 < N := mul_pos hn' hv
  set m := slabMean n A Y with hm
  set H := Hmat n A with hH
  set Bm : Matrix κ κ ℝ := (1 / N) • H with hB
  have hHpd : H.PosDef := posDef_Hmat n A
  have hBpd : Bm.PosDef := hHpd.smul (by positivity)
  have hdG : 0 < (Aᵀ * A + 1).det := (posDef_G1 A).det_pos
  have hdH : 0 < H.det := hHpd.det_pos
  set C : ℝ := (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
    * N ^ (-(Fintype.card κ : ℝ) / 2) * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2) with hC
  have hCnn : 0 ≤ C := by positivity
  -- pointwise factorisation
  have hpt : ∀ θ : κ → ℝ, slabG n A v θ * likG A Y v θ
      = (C * Real.exp (-(Qscore n A Y) / (2 * v))) * Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2)) := by
    intro θ
    have hJ := J_eq_Qscore_add hn A Y θ
    set q := (θ - m) ⬝ᵥ H *ᵥ (θ - m) with hq
    have hBq : (θ - m) ⬝ᵥ Bm *ᵥ (θ - m) = q / N := by
      rw [hB, smul_mulVec, dotProduct_smul, smul_eq_mul]; field_simp; exact hq.symm
    unfold slabG likG
    rw [hBq]
    set t := θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ with ht
    set r := (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) with hr
    have hr' : r = Qscore n A Y + q / n - t / n := by
      have : r + t / n = Qscore n A Y + q / n := hJ
      linarith
    have hexp : Real.exp (-t / (2 * n * v)) * Real.exp (-r / (2 * v))
        = Real.exp (-(Qscore n A Y) / (2 * v)) * Real.exp (-(q / N / 2)) := by
      rw [← Real.exp_add, ← Real.exp_add]
      congr 1
      rw [hr', hNdef]
      field_simp
      ring
    calc _ = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
          * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
          * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
          * (Real.exp (-t / (2 * n * v)) * Real.exp (-r / (2 * v))) := by ring
      _ = _ := by rw [hexp, hC]; ring
  have hmeas : Measurable (fun θ : κ → ℝ =>
      ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2)))) := by
    refine Measurable.ennreal_ofReal (Real.measurable_exp.comp ?_)
    refine Continuous.measurable ?_
    unfold dotProduct Matrix.mulVec
    fun_prop
  simp_rw [hpt]
  have hCe : 0 ≤ C * Real.exp (-(Qscore n A Y) / (2 * v)) := by positivity
  simp_rw [ENNReal.ofReal_mul hCe]
  rw [lintegral_const_mul _ hmeas, lintegral_exp_neg_quad_shift hBpd m, ← ENNReal.ofReal_mul hCe]
  congr 1
  have hdetB : Bm.det = (N⁻¹) ^ Fintype.card κ * H.det := by
    rw [hB, Matrix.det_smul, one_div]
  rw [hdetB]
  have := slab_const (k := Fintype.card κ) (tp := 2 * Real.pi) (N := N) (dG := (Aᵀ * A + 1).det)
    (dH := H.det) (P := (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2) * Real.exp (-(Qscore n A Y) / (2 * v)))
    (by positivity) hN hdG hdH
  rw [Dfac]
  calc C * Real.exp (-(Qscore n A Y) / (2 * v))
        * ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * (N⁻¹ ^ Fintype.card κ * H.det) ^ (-(1 : ℝ) / 2))
      = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
          * N ^ (-(Fintype.card κ : ℝ) / 2)
          * ((2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2) * Real.exp (-(Qscore n A Y) / (2 * v)))
          * ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * (N⁻¹ ^ Fintype.card κ * H.det) ^ (-(1 : ℝ) / 2)) := by
        rw [hC]; ring
    _ = _ := this
    _ = _ := by ring

end Generic


/-! ### The instance for a data set `D` and a model `S` (C2) -/

section Instance

variable {n p : ℕ} {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- The standardised design restricted to `S`: `A = X_S ∈ ℝ^{n × S}`. -/
def Aof (D : Data n p) (S : Finset (Fin p)) : Matrix (Fin n) S ℝ := Matrix.of fun i j => Xstd D i j

/-- `D_S = det H_S / det(G_S + I)`. -/
def DS (D : Data n p) (S : Finset (Fin p)) : ℝ := Dfac n (Aof D S)

/-- `Q_S = yᵀy - n (X_Sᵀ y)ᵀ H_S⁻¹ X_Sᵀ y` at the standardised response. -/
def QS (D : Data n p) (S : Finset (Fin p)) : ℝ := Qscore n (Aof D S) (ystd D)

lemma gram_eq_Aof (D : Data n p) (S : Finset (Fin p)) : gram D S = (Aof D S)ᵀ * Aof D S := by
  ext j k; simp [gram, Aof, Matrix.mul_apply]

lemma XSθ_eq (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) : XSθ D S θ = Aof D S *ᵥ θ := by
  funext i; simp [XSθ, Aof, Matrix.mulVec, dotProduct]

/-- `slabDens` is exactly `N_k(θ; 0, nv(G_S+I)⁻¹)` in the form `slabG`: no normalising-constant mismatch. -/
lemma slabDens_eq (D : Data n p) (S : Finset (Fin p)) (v : ℝ) (θ : S → ℝ) :
    slabDens D S v θ = slabG n (Aof D S) v θ := by
  unfold slabDens slabG
  rw [gram_eq_Aof]
  simp only [Fintype.card_coe]

lemma lik_eq (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) :
    lik D S θ v = likG (Aof D S) (ystd D) v θ := by
  unfold lik likG
  rw [XSθ_eq]
  have : ∑ i, (ystd D i - (Aof D S *ᵥ θ) i) ^ 2
      = (ystd D - Aof D S *ᵥ θ) ⬝ᵥ (ystd D - Aof D S *ᵥ θ) := by
    simp [dotProduct, pow_two]
  rw [this]
  simp only [Fintype.card_fin]

lemma slabG_nonneg (n : ℕ) (A : Matrix ι κ ℝ) {v : ℝ} (hv : 0 < v) (θ : κ → ℝ) : 0 ≤ slabG n A v θ := by
  unfold slabG; positivity

lemma likG_nonneg (A : Matrix ι κ ℝ) (Y : ι → ℝ) {v : ℝ} (hv : 0 < v) (θ : κ → ℝ) : 0 ≤ likG A Y v θ := by
  unfold likG; positivity

/-- **(C2)** For `n ≥ 1`, `v > 0`:
`∫ slab(θ | S, v) · lik(y | S, θ, v) dθ = (2πv)^{-n/2} D_S^{-1/2} e^{-Q_S/(2v)}`.
The normalising constant of `slabDens` is exactly that of `N_k(0, nv(G+I)⁻¹)`
(`(2π)^{-k/2} det(nv(G+I)⁻¹)^{-1/2} = (2π)^{-k/2} det(G+I)^{1/2} (nv)^{-k/2}`). -/
theorem slab_lik_lintegral (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {v : ℝ} (hv : 0 < v) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (slabDens D S v θ * lik D S θ v)
      = ENNReal.ofReal ((2 * Real.pi * v) ^ (-(n : ℝ) / 2) * DS D S ^ (-(1 : ℝ) / 2)
          * Real.exp (-(QS D S) / (2 * v))) := by
  simp_rw [slabDens_eq, lik_eq]
  have := lem_slab_lintegral hn (Aof D S) (ystd D) hv
  simp only [Fintype.card_fin] at this
  exact this

end Instance


/-! ### The marginal likelihood `m(S)` and the `v`-conditional law (C3, C5) -/

section Marginal

variable {n p : ℕ}

lemma a0_pos : 0 < a0 := by unfold a0; norm_num
lemma b0_pos : 0 < b0 := by unfold b0; norm_num

/-- `ν = a₀ + n/2`. -/
def nuPost (n : ℕ) : ℝ := a0 + (n : ℝ) / 2

lemma nuPost_pos (n : ℕ) : 0 < nuPost n := by
  unfold nuPost; have := a0_pos; positivity

/-- `b_S = b₀ + Q_S/2`, the rate of the conditional law `v | S, y ∼ IG(ν, b_S)`. -/
def bPost (D : Data n p) (S : Finset (Fin p)) : ℝ := b0 + QS D S / 2

/-- [P1] eq. (m): `m(S) = (2b₀)^{a₀} Γ(ν) / (π^{n/2} Γ(a₀)) · D_S^{-1/2} (2b₀ + Q_S)^{-ν}`. -/
def mS (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  (2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0)
    * DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n))

lemma DS_pos (D : Data n p) (S : Finset (Fin p)) : 0 < DS D S :=
  div_pos (posDef_Hmat n (Aof D S)).det_pos (posDef_G1 (Aof D S)).det_pos

lemma QS_nonneg (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) : 0 ≤ QS D S :=
  Qscore_nonneg hn _ _

lemma bPost_pos (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) : 0 < bPost D S := by
  have := QS_nonneg hn D S; have := b0_pos; unfold bPost; positivity

lemma mS_pos (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) : 0 < mS D S := by
  have h1 := b0_pos
  have h2 := a0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos h2
  have h5 := DS_pos D S
  have h6 := QS_nonneg hn D S
  unfold mS
  positivity

/-- Constant bookkeeping for `prop:closed`: `(2b₀ + Q)`-form versus `(b₀ + Q/2)`-form. -/
lemma m_const {a b0 nn Q dd : ℝ} (hb : 0 < b0) (hQ : 0 ≤ Q) :
    b0 ^ a / Real.Gamma a * (2 * Real.pi) ^ (-nn / 2) * dd ^ (-(1 : ℝ) / 2)
        * Real.Gamma (a + nn / 2) * (b0 + Q / 2) ^ (-(a + nn / 2))
      = (2 * b0) ^ a * Real.Gamma (a + nn / 2) / (Real.pi ^ (nn / 2) * Real.Gamma a)
          * dd ^ (-(1 : ℝ) / 2) * (2 * b0 + Q) ^ (-(a + nn / 2)) := by
  have hpi := Real.pi_pos
  have h2pi : (2 * Real.pi) ^ (-nn / 2) = (2 : ℝ) ^ (-nn / 2) * (Real.pi ^ (nn / 2))⁻¹ := by
    rw [Real.mul_rpow (by norm_num) hpi.le, show -nn / 2 = -(nn / 2) by ring,
      Real.rpow_neg hpi.le]
  have hb' : (b0 + Q / 2) ^ (-(a + nn / 2)) = (2 : ℝ) ^ (a + nn / 2) * (2 * b0 + Q) ^ (-(a + nn / 2)) := by
    have : b0 + Q / 2 = (2 * b0 + Q) / 2 := by ring
    rw [this, Real.div_rpow (by linarith) (by norm_num),
      Real.rpow_neg (x := (2 : ℝ)) (by norm_num) (a + nn / 2), div_inv_eq_mul, mul_comm]
  have h22 : (2 : ℝ) ^ (-nn / 2) * (2 : ℝ) ^ (a + nn / 2) = 2 ^ a := by
    rw [← Real.rpow_add (by norm_num)]; congr 1; ring
  have hmul : (2 * b0) ^ a = 2 ^ a * b0 ^ a := Real.mul_rpow (by norm_num) hb.le
  rw [h2pi, hb', hmul]
  calc _ = ((2 : ℝ) ^ (-nn / 2) * (2 : ℝ) ^ (a + nn / 2)) * (b0 ^ a / Real.Gamma a
          * (Real.pi ^ (nn / 2))⁻¹ * dd ^ (-(1 : ℝ) / 2) * Real.Gamma (a + nn / 2)
          * (2 * b0 + Q) ^ (-(a + nn / 2))) := by ring
    _ = _ := by rw [h22]; ring

lemma mS_eq (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    mS D S = b0 ^ a0 / Real.Gamma a0 * (2 * Real.pi) ^ (-(n : ℝ) / 2) * DS D S ^ (-(1 : ℝ) / 2)
      * Real.Gamma (nuPost n) * (bPost D S) ^ (-(nuPost n)) := by
  have := m_const (a := a0) (b0 := b0) (nn := (n : ℝ)) (Q := QS D S) (dd := DS D S) b0_pos
    (QS_nonneg hn D S)
  unfold mS bPost nuPost
  exact this.symm

lemma igDens_nonneg {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (v : ℝ) : 0 ≤ igDens a b v := by
  unfold igDens
  split_ifs with h
  · have := Real.Gamma_pos_of_pos ha; positivity
  · exact le_rfl

/-- The prior-free integrand `slab · IG(a₀, b₀) · lik`. -/
def uInt (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) : ℝ :=
  slabDens D S v θ * igDens a0 b0 v * lik D S θ v

lemma joint_eq (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ) :
    joint D S θ v = modelPrior D S * uInt D S θ v := by
  unfold joint uInt; ring

/-- The inner integral: for every `v`, `∫ slab·IG·lik dθ = m(S) · IG(ν, b_S)(v)` (density). -/
theorem inner_u (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (v : ℝ) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (uInt D S θ v)
      = ENNReal.ofReal (mS D S) * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v) := by
  by_cases hv : 0 < v
  · have hig : igDens a0 b0 v = b0 ^ a0 / Real.Gamma a0 * v ^ (-a0 - 1) * Real.exp (-b0 / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hig2 : igDens (nuPost n) (bPost D S) v
        = (bPost D S) ^ (nuPost n) / Real.Gamma (nuPost n) * v ^ (-(nuPost n) - 1)
          * Real.exp (-(bPost D S) / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have e1 : ∀ θ : S → ℝ, uInt D S θ v = igDens a0 b0 v * (slabDens D S v θ * lik D S θ v) := by
      intro θ; unfold uInt; ring
    have hign : 0 ≤ igDens a0 b0 v := igDens_nonneg a0_pos b0_pos.le v
    simp_rw [e1, ENNReal.ofReal_mul hign]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, slab_lik_lintegral hn D S hv,
      ← ENNReal.ofReal_mul hign, ← ENNReal.ofReal_mul (mS_pos hn D S).le]
    congr 1
    have hb := bPost_pos hn D S
    have hΓ : Real.Gamma (nuPost n) ≠ 0 := (Real.Gamma_pos_of_pos (nuPost_pos n)).ne'
    have hbb : (bPost D S) ^ (-(nuPost n)) * (bPost D S) ^ (nuPost n) = 1 := by
      rw [← Real.rpow_add hb]; simp
    have hv1 : v ^ (-a0 - 1) * v ^ (-(n : ℝ) / 2) = v ^ (-(nuPost n) - 1) := by
      rw [← Real.rpow_add hv]; congr 1; unfold nuPost; ring
    have hexp : Real.exp (-b0 / v) * Real.exp (-(QS D S) / (2 * v)) = Real.exp (-(bPost D S) / v) := by
      rw [← Real.exp_add]; congr 1; unfold bPost; field_simp; ring
    rw [mS_eq hn D S, hig, hig2, Real.mul_rpow (by positivity) hv.le]
    calc b0 ^ a0 / Real.Gamma a0 * v ^ (-a0 - 1) * Real.exp (-b0 / v) *
          ((2 * Real.pi) ^ (-(n : ℝ) / 2) * v ^ (-(n : ℝ) / 2) * DS D S ^ (-(1 : ℝ) / 2)
            * Real.exp (-(QS D S) / (2 * v)))
        = (b0 ^ a0 / Real.Gamma a0 * (2 * Real.pi) ^ (-(n : ℝ) / 2) * DS D S ^ (-(1 : ℝ) / 2))
            * (v ^ (-a0 - 1) * v ^ (-(n : ℝ) / 2))
            * (Real.exp (-b0 / v) * Real.exp (-(QS D S) / (2 * v))) := by ring
      _ = (b0 ^ a0 / Real.Gamma a0 * (2 * Real.pi) ^ (-(n : ℝ) / 2) * DS D S ^ (-(1 : ℝ) / 2))
            * v ^ (-(nuPost n) - 1) * Real.exp (-(bPost D S) / v) := by rw [hv1, hexp]
      _ = _ := by
        calc _ = (b0 ^ a0 / Real.Gamma a0 * (2 * Real.pi) ^ (-(n : ℝ) / 2) * DS D S ^ (-(1 : ℝ) / 2))
              * (Real.Gamma (nuPost n) / Real.Gamma (nuPost n))
              * ((bPost D S) ^ (-(nuPost n)) * (bPost D S) ^ (nuPost n))
              * v ^ (-(nuPost n) - 1) * Real.exp (-(bPost D S) / v) := by
                rw [div_self hΓ, hbb]; ring
          _ = _ := by ring
  · have hig0 : igDens a0 b0 v = 0 := by simp [igDens, hv]
    have hig1 : igDens (nuPost n) (bPost D S) v = 0 := by simp [igDens, hv]
    simp [uInt, hig0, hig1]

/-- igDens integrates to `1` as a measure: `IG(a, b)` as a probability measure on `ℝ`. -/
def igMeasure (a b : ℝ) : Measure ℝ := volume.withDensity fun v => ENNReal.ofReal (igDens a b v)

lemma igMeasure_Ioi {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : igMeasure a b (Set.Ioi 0) = 1 := by
  unfold igMeasure
  rw [withDensity_apply _ measurableSet_Ioi]
  have hint : Integrable (fun v : ℝ => igDens a b v) (volume.restrict (Set.Ioi (0 : ℝ))) := by
    apply Integrable.of_integral_ne_zero
    rw [igDens_integral ha hb]; exact one_ne_zero
  rw [← ofReal_integral_eq_lintegral_ofReal hint (ae_of_all _ fun v => igDens_nonneg ha hb.le v),
    igDens_integral ha hb, ENNReal.ofReal_one]

/-- **(C3)** [P1] `prop:closed` eq. (m): `∫_{v>0} ∫ slab·IG(a₀,b₀)·lik dθ dv = m(S)`. -/
theorem marginal_lik_lintegral (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ,
        ENNReal.ofReal (slabDens D S v θ * igDens a0 b0 v * lik D S θ v)
      = ENNReal.ofReal (mS D S) := by
  have h : ∀ v : ℝ, ∫⁻ θ : S → ℝ, ENNReal.ofReal (slabDens D S v θ * igDens a0 b0 v * lik D S θ v)
      = ENNReal.ofReal (mS D S) * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v) := fun v =>
    inner_u hn D S v
  simp_rw [h]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have := igMeasure_Ioi (nuPost_pos n) (bPost_pos hn D S)
  unfold igMeasure at this
  rw [withDensity_apply _ measurableSet_Ioi] at this
  rw [this, mul_one]

lemma WK_pos (n p : ℕ) : 0 < WK n p := by
  have h : qPrior p 0 ≤ WK n p :=
    Finset.single_le_sum (f := qPrior p) (fun k _ => qPrior_nonneg p k)
      (by simp : 0 ∈ Finset.range (capK n p + 1))
  rw [qPrior_zero] at h
  linarith

lemma modelPrior_nonneg (D : Data n p) (S : Finset (Fin p)) : 0 ≤ modelPrior D S := by
  unfold modelPrior; rw [varpi_eq]
  exact div_nonneg (wPrior_nonneg _ _) (WK_pos _ _).le

lemma modelPrior_empty_pos (D : Data n p) : 0 < modelPrior D ∅ := by
  unfold modelPrior; rw [varpi_eq]
  simp only [Finset.card_empty]
  rw [wPrior_zero]
  exact div_pos (by norm_num) (WK_pos _ _)

/-- **(C5)** The conditional law of `v` given `S`: for every measurable `B ⊆ ℝ`,
`∫_B ∫ joint dθ dv = π(S) m(S) · IG(ν, b₀ + Q_S/2)(B)`. -/
theorem cond_law_integral (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {B : Set ℝ}
    (hB : MeasurableSet B) :
    ∫⁻ v in B, ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (modelPrior D S * mS D S) * igMeasure (nuPost n) (bPost D S) B := by
  have hj : ∀ v : ℝ, ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (modelPrior D S) *
        (ENNReal.ofReal (mS D S) * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)) := by
    intro v
    simp_rw [joint_eq, ENNReal.ofReal_mul (modelPrior_nonneg D S)]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, inner_u hn D S v]
  simp_rw [hj]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    ← mul_assoc, ← ENNReal.ofReal_mul (modelPrior_nonneg D S)]
  unfold igMeasure
  rw [withDensity_apply _ hB]

/-- The model-weighted marginal: `∫_{v>0} ∫ joint dθ dv = π(S) m(S)`. -/
theorem joint_lintegral (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (modelPrior D S * mS D S) := by
  rw [cond_law_integral hn D S measurableSet_Ioi]
  have := igMeasure_Ioi (nuPost_pos n) (bPost_pos hn D S)
  rw [this, mul_one]

/-! ### (C4) Guard lemma G-a -/

open Classical in
/-- `postNum` of the whole space is the finite sum of the closed forms `π(S) m(S)`. -/
theorem postNum_univ_eq (hn : 1 ≤ n) (D : Data n p) :
    postNum D (fun _ _ _ => True) = ∑ S ∈ Omega D, ENNReal.ofReal (modelPrior D S * mS D S) := by
  unfold postNum
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [← joint_lintegral hn D S]
  simp

lemma empty_mem_Omega (D : Data n p) : (∅ : Finset (Fin p)) ∈ Omega D := by
  classical
  unfold Omega
  simp

/-- **(C4, G-a)** For `n ≥ 1` (a fortiori `n ≥ 2` and `D` non-exceptional) the normalising constant is in
`(0, ∞)`.  Only `∅ ∈ Ω`, `π(∅) > 0` and `m(∅) > 0` are used. -/
theorem postNum_univ_pos_lt_top (hn : 1 ≤ n) (D : Data n p) :
    0 < postNum D (fun _ _ _ => True) ∧ postNum D (fun _ _ _ => True) < ∞ := by
  rw [postNum_univ_eq hn]
  refine ⟨?_, ENNReal.sum_lt_top.mpr fun _ _ => ENNReal.ofReal_lt_top⟩
  have h0 : 0 < ENNReal.ofReal (modelPrior D ∅ * mS D ∅) :=
    ENNReal.ofReal_pos.mpr (mul_pos (modelPrior_empty_pos D) (mS_pos hn D ∅))
  exact lt_of_lt_of_le h0
    (Finset.single_le_sum (f := fun S => ENNReal.ofReal (modelPrior D S * mS D S))
      (fun _ _ => bot_le) (empty_mem_Omega D))

/-- `Π(E | Dₙ) ∈ [0, 1]` for every event `E`. -/
theorem postProb_mem_Icc (hn : 1 ≤ n) (D : Data n p) (E : DrawEvent p) :
    0 ≤ postProb D E ∧ postProb D E ≤ 1 := by
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  refine ⟨ENNReal.toReal_nonneg, ?_⟩
  have hle : postNum D E ≤ postNum D (fun _ _ _ => True) := by
    unfold postNum
    refine Finset.sum_le_sum fun S _ => ?_
    refine lintegral_mono fun v => lintegral_mono fun θ => ?_
    by_cases h : E S θ v <;> simp [h]
  have h1 : postNum D E / postNum D (fun _ _ _ => True) ≤ 1 := by
    rw [ENNReal.div_le_iff hpos.ne' hlt.ne]; simpa using hle
  unfold postProb
  have := ENNReal.toReal_mono ENNReal.one_ne_top h1
  simpa using this

end Marginal

end SmcBvs
