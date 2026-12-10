import SmcBvs.Frame.Qlaw
import SmcBvs.Frame.Noise
import SmcBvs.Probability.Gaussian
import SmcBvs.Probability.ChiSquare
import SmcBvs.LinAlg.Proj

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs.DT

variable {n p : ℕ}

def P1perp (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ)

def QT (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) : Matrix (Fin n) (Fin n) ℝ :=
  P1perp n - colProj (colSub (Xmat (DX X)) T)

private lemma center_apply (z : Fin n → ℝ) : P1perp n *ᵥ z = LX.eC z := by
  rw [P1perp, sub_mulVec, one_mulVec, smul_mulVec]
  funext i
  simp [LX.eC, Matrix.mulVec, dotProduct, div_eq_mul_inv, mul_comm]

private lemma center_symm : (P1perp n)ᵀ = P1perp n := by
  rw [P1perp, transpose_sub, transpose_one, transpose_smul] <;> rfl

private lemma center_trace (hn : 0 < n) : (P1perp n).trace = (n : ℝ) - 1 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  rw [P1perp, Matrix.trace_sub, Matrix.trace_one, Matrix.trace_smul]
  simp [Matrix.trace, Matrix.diag_apply, smul_eq_mul, hn']

private lemma residual_apply (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ)
    (T : Finset (Fin p)) (z : Fin n → ℝ) :
    (1 - colProj (colSub (Xmat (DX X)) T)) *ᵥ LX.eC z = QT X T *ᵥ z := by
  rw [QT, sub_mulVec, sub_mulVec, one_mulVec, center_apply,
    LX.colProj_eC (colSub (Xmat (DX X)) T) (LX.Aof_col_sum hn X T)]

private lemma residual_proj (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ)
    (T : Finset (Fin p)) : (QT X T).IsHermitian ∧ QT X T * QT X T = QT X T := by
  let Z := colSub (Xmat (DX X)) T
  have hc : P1perp n * P1perp n = P1perp n := by
    rw [Matrix.ext_iff_mulVec]
    intro z
    rw [← mulVec_mulVec, center_apply, center_apply]
    have hn' : (n : ℝ) ≠ 0 := by positivity
    have hsum : ∑ i, LX.eC z i = 0 := by
      simp only [LX.eC, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul]
      field_simp [hn'] <;> ring
    funext i
    change LX.eC z i - (∑ j, LX.eC z j) / n = LX.eC z i
    rw [hsum, zero_div, sub_zero]
  have hp : colProj Z * P1perp n = colProj Z := by
    rw [Matrix.ext_iff_mulVec]
    intro z
    rw [← mulVec_mulVec, center_apply]
    exact LX.colProj_eC _ (LX.Aof_col_sum hn X T) z
  have hpt := congrArg Matrix.transpose hp
  rw [transpose_mul, center_symm, colProj_symm] at hpt
  constructor
  · exact (Matrix.isHermitian_iff_isSymm.mpr (center_symm (n := n))).sub (colProj_isHermitian Z)
  · change (P1perp n - colProj Z) * (P1perp n - colProj Z) = _
    rw [sub_mul, mul_sub, mul_sub, hc, hp, hpt, colProj_idem, sub_self, sub_zero]
    rfl

private lemma fixed_contrast (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {S : Finset (Fin p)}
    (θ : S → ℝ) :
    colProj (colSub (Xmat (DX X)) (S ∪ suppF β)) *ᵥ (Aof (DX X) S *ᵥ θ - muVec (DX X) β) =
      Aof (DX X) S *ᵥ θ - muVec (DX X) β := by
  classical
  let T := S ∪ suppF β
  have hST : S ⊆ T := Finset.subset_union_left
  let b (j : Fin p) := if hj : j ∈ S then θ ⟨j, hj⟩ else 0
  have hpad : Aof (DX X) S *ᵥ θ = Aof (DX X) T *ᵥ (fun j => b j) := by
    funext i
    let f (j : Fin p) := Xstd (DX X) i j * b j
    calc
      _ = ∑ j : S, f j := by
        unfold Matrix.mulVec dotProduct
        exact Finset.sum_congr rfl fun j _ => by simp [Aof, f, b, j.property]
      _ = ∑ j ∈ S, f j := Finset.sum_coe_sort S f
      _ = ∑ j ∈ T, f j := Finset.sum_subset hST fun j _ hj => by simp [f, b, hj]
      _ = _ := (Finset.sum_coe_sort T f).symm
  obtain ⟨a, ha⟩ := LX.muVec_mem hn hnc (β := β) (S := T) Finset.subset_union_right
  change colProj (Aof (DX X) T) *ᵥ _ = _
  rw [Matrix.mulVec_sub, hpad, ha, colProj_mulVec_col, colProj_mulVec_col]

private lemma sqrt_ratio_le {t : ℝ} (hn : 0 < (n : ℝ)) (ht : t ≤ Real.sqrt n) :
    Real.sqrt (t / n) ≤ (n : ℝ) ^ (-(1 : ℝ) / 4) := by
  apply Real.sqrt_le_iff.mpr
  refine ⟨(Real.rpow_pos_of_pos hn _).le, ?_⟩
  have he : ((n : ℝ) ^ (-(1 : ℝ) / 4)) ^ 2 = 1 / Real.sqrt n := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hn.le, Real.sqrt_eq_rpow, one_div,
      ← Real.rpow_neg hn.le]
    norm_num
  rw [he, div_le_div_iff₀ hn (Real.sqrt_pos.2 hn)]
  nlinarith only [mul_le_mul_of_nonneg_right ht (Real.sqrt_nonneg (n : ℝ)), Real.sq_sqrt hn.le]

/-- `A1:eq:WT`: residual degrees of freedom `d_T ≥ n/2` and `|W_T - d_T| ≤ 10 u d_T`. -/
theorem resid_window (hn : 10 ^ 8 ≤ n) {s q : ℕ} {A Cw t : ℝ} (hA : 1 ≤ A) (hCw : 1 ≤ Cw)
    (ht_lo : 16 * Real.log n ≤ t) (ht_s : (s : ℝ) * Real.log n ≤ t) (ht_hi : t ≤ Real.sqrt n)
    (hq_hi : (q : ℝ) ≤ Cw * t)
    (hcond1 : (Cw + (s : ℝ)) * Real.sqrt n ≤ (n : ℝ) / 2 - 1)
    (hcond2 : 2 * ((3 * A + 6) * (Cw + (s : ℝ)) + 10) * (n : ℝ) ^ (-(1 : ℝ) / 4) * Real.log n ≤ 4)
    {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (T : Finset (Fin p)) (hT : T.card ≤ min p (q + s)) :
    ∃ dT : ℕ, (QT X T).trace = (dT : ℝ) ∧ (n : ℝ) / 2 ≤ (dT : ℝ) ∧
      ∀ e : Fin n → ℝ, Frame.NoiseEvent A n X (min p (q + s)) (2 * t) e →
        |((1 - colProj (colSub (Xmat (DX X)) T)) *ᵥ LX.eC e) ⬝ᵥ
            ((1 - colProj (colSub (Xmat (DX X)) T)) *ᵥ LX.eC e) - (dT : ℝ)| ≤
          10 * Real.sqrt (t / n) * (dT : ℝ) := by
  classical
  have hn1 : 1 ≤ n := by omega
  have hn0 : (0 : ℝ) < n := by positivity
  have hlog := log_ge_one (n := n) (by omega)
  have ht1 : 1 ≤ t := by linarith
  have ht0 : 0 ≤ t := by linarith
  have hcard : (T.card : ℝ) ≤ (q : ℝ) + s := by
    exact_mod_cast (hT.trans (min_le_right _ _))
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg _
  have hcq : (T.card : ℝ) ≤ (Cw + s) * t := by
    nlinarith only [hcard, hq_hi, mul_le_mul_of_nonneg_left ht1 hs0]
  have hsmall : (T.card : ℝ) ≤ (n : ℝ) / 2 - 1 := by
    exact hcq.trans ((mul_le_mul_of_nonneg_left ht_hi (by linarith)).trans hcond1)
  obtain ⟨r, htr, hr⟩ := colProj_colSub_trace (Xmat (DX X)) T
  have hr' : (r : ℝ) ≤ T.card := by exact_mod_cast hr
  have hrn : r + 1 ≤ n := by
    have : (r : ℝ) + 1 ≤ n := by linarith
    exact_mod_cast this
  let d := n - 1 - r
  have hd : (d : ℝ) = (n : ℝ) - 1 - r := by
    simp only [d, Nat.cast_sub (show r ≤ n - 1 by omega), Nat.cast_sub hn1, Nat.cast_one]
  have hdlo : (n : ℝ) / 2 ≤ d := by linarith
  refine ⟨d, ?_, hdlo, ?_⟩
  · rw [QT, Matrix.trace_sub, center_trace (by omega : 0 < n), htr, hd]
  intro e he
  let Z := colSub (Xmat (DX X)) T
  let y := LX.eC e
  let b := (colProj Z *ᵥ y) ⬝ᵥ (colProj Z *ᵥ y)
  have hb0 : 0 ≤ b := dotProduct_self_nonneg' _
  have hb : b ≤ (3 * A + 5) * T.card * Real.log n + 6 * t := by
    by_cases hne : 1 ≤ T.card
    · have hle := he.2 T hne (le_min hT (hT.trans (min_le_left _ _)))
      change b ≤ _ at hle
      linarith
    · obtain ⟨a, ha⟩ := colProj_mulVec_mem Z y
      have hz : a = 0 := by
        funext j
        exact False.elim (hne (Finset.card_pos.mpr ⟨j.val, j.property⟩))
      dsimp only [b]
      rw [ha, hz, mulVec_zero, zero_dotProduct]
      exact add_nonneg (mul_nonneg (mul_nonneg (by linarith) (Nat.cast_nonneg _))
        (by linarith)) (by positivity)
  let u := Real.sqrt (t / n)
  have hu0 : 0 ≤ u := Real.sqrt_nonneg _
  have hut : u ^ 2 * n = t := by
    dsimp only [u]
    rw [Real.sq_sqrt (div_nonneg ht0 hn0.le), div_mul_cancel₀ _ hn0.ne']
  have hrad : 2 * Real.sqrt (((n : ℝ) - 1) * (2 * t)) ≤ 3 * (n : ℝ) * u := by
    have h : Real.sqrt (((n : ℝ) - 1) * (2 * t)) ≤ 3 / 2 * (n : ℝ) * u := by
      apply Real.sqrt_le_iff.mpr
      refine ⟨by positivity, ?_⟩
      nlinarith only [congrArg (fun x : ℝ => x * n) hut, mul_nonneg hn0.le ht0, ht0]
    linarith
  let C := (3 * A + 6) * (Cw + (s : ℝ)) + 10
  have hcoef : 0 ≤ 3 * A + 6 := by linarith
  have hC : 0 ≤ C := add_nonneg (mul_nonneg hcoef (by linarith)) (by norm_num)
  have hlog0 : 0 ≤ Real.log n := by linarith
  have hCu : C * u * Real.log n ≤ 2 := by
    have hle := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (sqrt_ratio_le hn0 ht_hi) hC) hlog0
    change C * u * Real.log n ≤ _ at hle
    change 2 * C * _ * Real.log n ≤ 4 at hcond2
    linarith
  have hbudget : C * t * Real.log n ≤ 2 * (n : ℝ) * u := by
    calc
      _ = (C * u * Real.log n) * ((n : ℝ) * u) := by rw [← hut]; ring
      _ ≤ 2 * ((n : ℝ) * u) := mul_le_mul_of_nonneg_right hCu (by positivity)
      _ = _ := by ring
  have hcost : 10 * t + (3 * A + 5) * T.card * Real.log n + r ≤ C * t * Real.log n := by
    have hcount := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hcq hcoef) hlog0
    have hlogT := mul_le_mul_of_nonneg_left hlog (Nat.cast_nonneg (α := ℝ) T.card)
    have hlogt := mul_le_mul_of_nonneg_left hlog ht0
    dsimp only [C]
    linarith only [hr', hlogT, hlogt, hcount]
  have hnoise : |y ⬝ᵥ y - ((n : ℝ) - 1)| ≤
      2 * Real.sqrt (((n : ℝ) - 1) * (2 * t)) + 2 * (2 * t) := he.1
  obtain ⟨hlo, hhi⟩ := abs_le.mp hnoise
  have hsplit := dot_self_split Z y
  change y ⬝ᵥ y = _ + b at hsplit
  have htri : |(y - colProj Z *ᵥ y) ⬝ᵥ (y - colProj Z *ᵥ y) - (d : ℝ)| ≤
      3 * (n : ℝ) * u + C * t * Real.log n := by
    have hproj0 : 0 ≤ (3 * A + 5) * T.card * Real.log n :=
      mul_nonneg (mul_nonneg (by linarith) (Nat.cast_nonneg _)) hlog0
    have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg _
    apply abs_le.mpr
    constructor <;> linarith only [hlo, hhi, hsplit, hd, hb0, hb, hr0, hcost, hrad, hproj0, ht0]
  rw [sub_mulVec, one_mulVec]
  refine htri.trans ?_
  linarith only [hbudget, mul_le_mul_of_nonneg_right hdlo hu0]

/-- Step 3(b): variance test (`|v - 1| > 50 u`). -/
theorem test_var (hn : 10 ^ 8 ≤ n) {t v : ℝ} (ht_pos : 0 < t) (ht_hi : t ≤ Real.sqrt n)
    (hv_pos : 0 < v) (hv_far : 50 * Real.sqrt (t / n) < |v - 1|)
    {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    {S : Finset (Fin p)} {dT : ℕ} (hdT_tr : (QT X (S ∪ suppF β)).trace = (dT : ℝ))
    (hdT_lo : (n : ℝ) / 2 ≤ (dT : ℝ))
    (θ : S → ℝ) (Gy : Set (Fin n → ℝ))
    (hGy : ∀ x ∈ Gy,
      |((1 - colProj (colSub (Xmat (DX X)) (S ∪ suppF β))) *ᵥ (x - muVec (DX X) β)) ⬝ᵥ
          ((1 - colProj (colSub (Xmat (DX X)) (S ∪ suppF β))) *ᵥ (x - muVec (DX X) β)) - (dT : ℝ)| ≤
        10 * Real.sqrt (t / n) * (dT : ℝ)) :
    Frame.Qlaw X S θ v Gy ≤ ENNReal.ofReal (Real.exp (-8 * t)) := by
  classical
  let T := S ∪ suppF β
  let Z := colSub (Xmat (DX X)) T
  let w := Aof (DX X) S *ᵥ θ - muVec (DX X) β
  let u := Real.sqrt (t / n)
  let d : ℝ := dT
  have hnR : (100000000 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hd : 0 < d := by dsimp [d]; linarith
  have hd1 : 1 ≤ dT := Nat.one_le_iff_ne_zero.mpr (by intro h; simp [d, h] at hd)
  have hu : 0 ≤ u := Real.sqrt_nonneg _
  have hut : u ^ 2 * n = t := by
    dsimp only [u]
    rw [Real.sq_sqrt (by positivity), div_mul_cancel₀ _ hn0.ne']
  have hs : 10000 ≤ Real.sqrt n := Real.le_sqrt_of_sq_le (by linarith only [hnR])
  have hu1 : u ≤ 1 / 100 := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨by norm_num, (div_le_iff₀ hn0).mpr ?_⟩
    nlinarith only [ht_hi, Real.sq_sqrt hn0.le, mul_nonneg
      (sub_nonneg.mpr hs) (Real.sqrt_nonneg (n : ℝ))]
  have htud : t ≤ 2 * u ^ 2 * d := by
    nlinarith only [hut, mul_le_mul_of_nonneg_left hdT_lo (sq_nonneg u)]
  have hrad : Real.sqrt (d * (8 * t)) ≤ 4 * u * d := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨by positivity, ?_⟩
    nlinarith only [mul_le_mul_of_nonneg_right htud hd.le]
  have huu : u ^ 2 ≤ u / 100 := by nlinarith only [mul_le_mul_of_nonneg_left hu1 hu]
  have h16 : 16 * t ≤ 12 * u * d := by
    nlinarith only [htud, mul_le_mul_of_nonneg_right huu hd.le, mul_nonneg hu hd.le]
  obtain ⟨hsym, hid⟩ := residual_proj (by omega : 1 ≤ n) X T
  have hχ := chiSqMgf_proj hsym hid hdT_tr
  have hw : colProj Z *ᵥ w = w := fixed_contrast (by omega) hnc θ
  have hw0 : (1 - colProj Z) *ᵥ w = 0 := by rw [sub_mulVec, one_mulVec, hw, sub_self]
  have hwindow (z : Fin n → ℝ)
      (hz : Aof (DX X) S *ᵥ θ + Real.sqrt v • LX.eC z ∈ Gy) :
      |v * (z ⬝ᵥ QT X T *ᵥ z) - d| ≤ 10 * u * d := by
    have h := hGy _ hz
    have hdiff : Aof (DX X) S *ᵥ θ + Real.sqrt v • LX.eC z - muVec (DX X) β =
        w + Real.sqrt v • LX.eC z := by dsimp only [w]; abel
    have heq : (1 - colProj Z) *ᵥ (w + Real.sqrt v • LX.eC z) =
        Real.sqrt v • (QT X T *ᵥ z) := by
      rw [mulVec_add, hw0, zero_add, mulVec_smul, residual_apply (by omega) X T z]
    have hquad : (QT X T *ᵥ z) ⬝ᵥ (QT X T *ᵥ z) = z ⬝ᵥ QT X T *ᵥ z := by
      have htrans : (QT X T)ᵀ = QT X T := Matrix.isHermitian_iff_isSymm.mp hsym
      rw [dotProduct_mulVec, ← mulVec_transpose, htrans, mulVec_mulVec, hid, dotProduct_comm]
    rw [hdiff, heq, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul,
      ← mul_assoc, ← sq, Real.sq_sqrt hv_pos.le, hquad] at h
    exact h
  unfold Frame.Qlaw
  change 50 * u < |v - 1| at hv_far
  rcases lt_abs.mp hv_far with hbig | hsmall
  · have htail := laurentMassart_lower hd1 hχ (x := 8 * t) (by positivity)
    rw [← neg_mul] at htail
    refine (measure_mono ?_).trans htail
    intro z hz
    change z ⬝ᵥ QT X T *ᵥ z ≤ d - 2 * Real.sqrt (d * (8 * t))
    have hh := (abs_le.mp (hwindow z hz)).2
    have hbase : 0 ≤ 1 - 20 * u := by linarith
    have hcoef : 1 + 10 * u ≤ v * (1 - 20 * u) := by
      nlinarith only [huu, hu, mul_le_mul_of_nonneg_right
        (show 1 + 50 * u ≤ v by linarith) hbase]
    have hbound : z ⬝ᵥ QT X T *ᵥ z ≤ (1 - 20 * u) * d := by
      refine le_of_mul_le_mul_left ?_ hv_pos
      linarith only [hh, mul_le_mul_of_nonneg_right hcoef hd.le]
    linarith only [hbound, hrad, mul_nonneg hu hd.le]
  · have htail := laurentMassart_upper hd1 hχ (x := 8 * t) (by positivity)
    rw [← neg_mul] at htail
    refine (measure_mono ?_).trans htail
    intro z hz
    change d + 2 * Real.sqrt (d * (8 * t)) + 2 * (8 * t) ≤ z ⬝ᵥ QT X T *ᵥ z
    have hh := (abs_le.mp (hwindow z hz)).1
    have hcoef : v * (1 + 20 * u) ≤ 1 - 10 * u := by
      nlinarith only [hu, sq_nonneg u, mul_le_mul_of_nonneg_right
        (show v ≤ 1 - 50 * u by linarith) (show 0 ≤ 1 + 20 * u by linarith)]
    have hbound : (1 + 20 * u) * d ≤ z ⬝ᵥ QT X T *ᵥ z := by
      refine le_of_mul_le_mul_left ?_ hv_pos
      linarith only [hh, mul_le_mul_of_nonneg_right hcoef hd.le]
    linarith only [hbound, hrad, h16]

private lemma gaussian_lower (w : Fin n → ℝ) (hw : 0 < w ⬝ᵥ w) {a : ℝ} (ha : 0 ≤ a) :
    stdGaussPi n {z | w ⬝ᵥ z ≤ -a} ≤ ENNReal.ofReal (Real.exp (-(a ^ 2) / (2 * (w ⬝ᵥ w)))) := by
  let σ : NNReal := ⟨w ⬝ᵥ w, hw.le⟩
  have hσ : 0 < (σ : ℝ) := hw
  have hmap : (stdGaussPi n).map (fun z => w ⬝ᵥ z) = gaussianReal 0 σ :=
    stdGaussPi_map_dotProduct w
  have he : stdGaussPi n {z | w ⬝ᵥ z ≤ -a} = gaussianReal 0 σ (Set.Iic (-a)) := by
    rw [← hmap, Measure.map_apply (by fun_prop) measurableSet_Iic] <;> rfl
  rw [he]
  apply measure_le_ofReal_of_real
  have h := measure_le_le_exp_mul_mgf (μ := gaussianReal 0 σ) (X := id)
    (t := -(a / (σ : ℝ))) (-a) (neg_nonpos.mpr (div_nonneg ha hσ.le))
    (integrable_exp_mul_gaussianReal _)
  refine h.trans ?_
  rw [mgf_id_gaussianReal, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  change _ ≤ -(a ^ 2) / (2 * (σ : ℝ))
  apply le_of_eq
  field_simp [hσ.ne'] <;> ring

/-- Step 3(d): mean test (`‖X_S θ - μ‖ > (√H + √32) √t`, `0 < v ≤ 3/2`). -/
theorem test_mean (hn : 3 ≤ n) {H t v : ℝ} (hH : 0 ≤ H) (ht : 0 < t)
    (hv0 : 0 < v) (hv1 : v ≤ 3 / 2)
    {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    {S : Finset (Fin p)} (θ : S → ℝ)
    (hmean : (Real.sqrt H + Real.sqrt 32) ^ 2 * t <
      (Aof (DX X) S *ᵥ θ - muVec (DX X) β) ⬝ᵥ (Aof (DX X) S *ᵥ θ - muVec (DX X) β))
    (Gy : Set (Fin n → ℝ))
    (hGy : ∀ x ∈ Gy,
      (colProj (colSub (Xmat (DX X)) (S ∪ suppF β)) *ᵥ (x - muVec (DX X) β)) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) (S ∪ suppF β)) *ᵥ (x - muVec (DX X) β)) ≤ H * t) :
    Frame.Qlaw X S θ v Gy ≤ ENNReal.ofReal (Real.exp (-8 * t)) := by
  classical
  let T := S ∪ suppF β
  let Z := colSub (Xmat (DX X)) T
  let w := Aof (DX X) S *ᵥ θ - muVec (DX X) β
  let L := Real.sqrt (w ⬝ᵥ w)
  have hL2 : L ^ 2 = w ⬝ᵥ w := Real.sq_sqrt (dotProduct_self_nonneg' w)
  change (Real.sqrt H + Real.sqrt 32) ^ 2 * t < w ⬝ᵥ w at hmean
  have hwpos : 0 < w ⬝ᵥ w := lt_of_le_of_lt (mul_nonneg (sq_nonneg _) ht.le) hmean
  have hL : 0 < L := Real.sqrt_pos.mpr hwpos
  have hsep : (Real.sqrt H + Real.sqrt 32) * Real.sqrt t < L := by
    apply (sq_lt_sq₀ (by positivity) hL.le).mp
    rwa [mul_pow, Real.sq_sqrt ht.le, hL2]
  have hscale : 4 * Real.sqrt v ≤ Real.sqrt 32 := by
    refine le_of_sq_le_sq ?_ (Real.sqrt_nonneg _)
    rw [mul_pow, Real.sq_sqrt hv0.le, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 32)]
    linarith
  have hgap : Real.sqrt H * Real.sqrt t + 4 * Real.sqrt v * Real.sqrt t < L := by
    linarith only [hsep, mul_le_mul_of_nonneg_right hscale (Real.sqrt_nonneg t)]
  have hw : colProj Z *ᵥ w = w := fixed_contrast (by omega) hnc θ
  have hsumA : ∑ i, (Aof (DX X) S *ᵥ θ) i = 0 := by
    simp only [Matrix.mulVec, dotProduct]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [← Finset.sum_mul, LX.Aof_col_sum (by omega) X S j, zero_mul]
  have hsum : ∑ i, w i = 0 := by
    simp only [w, Pi.sub_apply, Finset.sum_sub_distrib, hsumA, LX.muVec_sum (by omega : 1 ≤ n),
      sub_self]
  have hcenter (z : Fin n → ℝ) : w ⬝ᵥ LX.eC z = w ⬝ᵥ z := by
    simp only [dotProduct, LX.eC, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul,
      hsum, zero_mul, sub_zero]
  let a := 4 * Real.sqrt t * L
  have ha : 0 ≤ a := by dsimp only [a]; positivity
  have htail := gaussian_lower w hwpos ha
  have hexp : -(a ^ 2) / (2 * (w ⬝ᵥ w)) = -8 * t := by
    apply (div_eq_iff (by positivity : 2 * (w ⬝ᵥ w) ≠ 0)).mpr
    dsimp only [a]
    rw [mul_pow, mul_pow, Real.sq_sqrt ht.le, hL2]
    ring
  rw [hexp] at htail
  unfold Frame.Qlaw
  refine (measure_mono ?_).trans htail
  intro z hz
  let x := Aof (DX X) S *ᵥ θ + Real.sqrt v • LX.eC z
  let y := x - muVec (DX X) β
  let b := colProj Z *ᵥ y
  have hb : b ⬝ᵥ b ≤ H * t := hGy x hz
  have hcs : (w ⬝ᵥ b) ^ 2 ≤ (w ⬝ᵥ w) * (b ⬝ᵥ b) := by
    simpa [dotProduct, sq] using Finset.sum_mul_sq_le_sq_mul_sq Finset.univ w b
  have hupp : w ⬝ᵥ b ≤ L * (Real.sqrt H * Real.sqrt t) := by
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [mul_pow, mul_pow, hL2, Real.sq_sqrt hH, Real.sq_sqrt ht.le]
    exact hcs.trans (mul_le_mul_of_nonneg_left hb hwpos.le)
  have hwb : w ⬝ᵥ b = w ⬝ᵥ y := by
    change w ⬝ᵥ colProj Z *ᵥ y = _
    rw [← colProj_dot_symm, hw]
  have hy : y = w + Real.sqrt v • LX.eC z := by dsimp only [y, x, w]; abel
  rw [hwb, hy, dotProduct_add, dotProduct_smul, smul_eq_mul, hcenter] at hupp
  change w ⬝ᵥ z ≤ -a
  refine le_of_mul_le_mul_left ?_ (Real.sqrt_pos.mpr hv0)
  dsimp only [a]
  linarith only [hupp, hL2, mul_lt_mul_of_pos_left hgap hL]

end SmcBvs.DT
