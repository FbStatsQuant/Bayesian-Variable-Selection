import Mathlib
import SmcBvs.Probability.SubExp
import SmcBvs.Model.Data

/-!
# B1: single-coordinate sub-Gaussianity ⇒ `𝓔₁`, `(b)`, `(c)` (probability part of L-DES)

Source: `Theory_work/Wave3/W3-DIST/work/E_bridges/B1.md` (statement l.13–19, proofs below it);
target `STATEMENT.md:346-350`.  The sources' `K` is the paper's `L`.

Setting.  `Px` is a probability measure on `Fin p → ℝ` (the design law); the rows of a sample
`X : Fin n → (Fin p → ℝ)` are i.i.d. copies, i.e. the law of `X` is `Measure.pi (fun _ : Fin n => Px)`.
`colVar Px j = Var(x_j)` (assumed `> 0`; positivity forces `x_j ∈ L²`), `zstd Px j = z_j`, and the scalar
sub-Gaussian bound `(SG₁)` is `SubG (zstd Px j) Px (K^2)` for every `j` (extended-real mgf form,
`Probability/SubExp.lean`).  `ŝ_j = dcol D j` (divisor `n-1`, `Model/Data.lean`); the sample-set
`E1x Px n` is `𝓔₁ = {½ ≤ ŝ_j²/Var(x_j) ≤ 2 ∀ j}`; `E1D Px n` is the same event on `D : Data n p`.
Probabilities of data events are the (outer) measure of the sets `{X | …}`.

* `B1a_one_le`, `B1a_col`, `B1a_prob`: (a) (`K ≥ 1`; one coordinate; `P(𝓔₁ᶜ) ≤ 4p exp(−c₁ n/K⁴)`, `c₁ = 1/576`, `n ≥ 3`).
* `B1b_*`: (b) (`p_ret = p`, `supp θ* = supp β*`, `𝓔₁ ⊆ 𝒟_n` for `p ≥ 2`; deterministic on `𝓔₁`).
* `B1c_*`, `B1c`: (c) the bounds on `‖μ‖²`, `‖θ*‖²` and `(‖μ‖²+‖θ*‖²)/n` (deterministic on `𝓔₁`); the
  variational formula `L_{S₀} ≤ (‖μ‖²+‖θ*‖²)/n` is not part of this file.

Status: PROVED (CP2, W1); no axioms.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

namespace SmcBvs

variable {p n : ℕ}

/-- `Var(x_j)` for the design law `Px`. -/
def colVar (Px : Measure (Fin p → ℝ)) (j : Fin p) : ℝ := variance (fun x : Fin p → ℝ => x j) Px

/-- `E x_j`. -/
def colMean (Px : Measure (Fin p → ℝ)) (j : Fin p) : ℝ := ∫ x, x j ∂Px

/-- `z_j = (x_j - E x_j)/sd(x_j)`. -/
def zstd (Px : Measure (Fin p → ℝ)) (j : Fin p) (x : Fin p → ℝ) : ℝ :=
  (x j - colMean Px j) / Real.sqrt (colVar Px j)

lemma measurable_zstd (Px : Measure (Fin p → ℝ)) (j : Fin p) : Measurable (zstd Px j) := by
  unfold zstd
  exact ((measurable_pi_apply j).sub measurable_const).div_const _

lemma integral_zstd_sq (Px : Measure (Fin p → ℝ)) [IsProbabilityMeasure Px] (j : Fin p)
    (hv : 0 < colVar Px j) : ∫ x, zstd Px j x ^ 2 ∂Px = 1 := by
  have h := variance_eq_integral (μ := Px) (measurable_pi_apply j).aemeasurable
  have h2 : ∫ x, zstd Px j x ^ 2 ∂Px = (∫ x, (x j - colMean Px j) ^ 2 ∂Px) / colVar Px j := by
    unfold zstd
    simp_rw [div_pow, Real.sq_sqrt hv.le]
    rw [integral_div]
  rw [h2]
  have : ∫ x, (x j - colMean Px j) ^ 2 ∂Px = colVar Px j := by
    unfold colVar colMean; rw [h]
  rw [this, div_self hv.ne']

/-- `ŝ_j²/Var(x_j)` for the sample `X` (rows `X i`), with the divisor-`n-1` sample sd of `Model/Data`. -/
def sratio (Px : Measure (Fin p → ℝ)) (X : Fin n → (Fin p → ℝ)) (j : Fin p) : ℝ :=
  ssd (fun i => X i j) ^ 2 / colVar Px j

lemma ssd_sq_eq (hn : 2 ≤ n) (u : Fin n → ℝ) :
    ssd u ^ 2 = (∑ i, (u i - smean u) ^ 2) / ((n : ℝ) - 1) := by
  unfold ssd
  rw [Real.sq_sqrt]
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  exact div_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _) (by linarith)

lemma sum_sq_centered (hn : 1 ≤ n) (m s : ℝ) (Z : Fin n → ℝ) :
    ∑ i, ((m + s * Z i) - smean (fun i => m + s * Z i)) ^ 2 =
      s ^ 2 * (∑ i, Z i ^ 2 - (∑ i, Z i) ^ 2 / n) := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have hmean : smean (fun i => m + s * Z i) = m + s * ((∑ i, Z i) / n) := by
    unfold smean
    rw [Finset.sum_add_distrib, ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    field_simp
  rw [hmean]
  set c := (∑ i, Z i) / n with hc
  have : ∀ i, ((m + s * Z i) - (m + s * c)) ^ 2 = s ^ 2 * (Z i ^ 2 - 2 * c * Z i + c ^ 2) := by
    intro i; ring
  simp_rw [this]
  rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [hc]
  field_simp
  ring


/-- The event `𝓔₁ = {½ ≤ ŝ_j²/Var(x_j) ≤ 2 for every j}` as a set of samples (design matrices). -/
def E1x (Px : Measure (Fin p → ℝ)) (n : ℕ) : Set (Fin n → (Fin p → ℝ)) :=
  {X | ∀ j, 1 / 2 ≤ sratio Px X j ∧ sratio Px X j ≤ 2}

/-- The deterministic step of `B1.md` proof of (a): on the complement of the three events,
`½ ≤ ŝ²/Var ≤ 2` (uses `n ≥ 3`). -/
lemma ratio_bounds (hn : 3 ≤ n) (Z : Fin n → ℝ) (h1 : 3 / 4 * (n : ℝ) < ∑ i, Z i ^ 2)
    (h2 : ∑ i, Z i ^ 2 < 4 / 3 * (n : ℝ)) (h3 : |∑ i, Z i| < (n : ℝ) / 2) :
    1 / 2 ≤ (∑ i, Z i ^ 2 - (∑ i, Z i) ^ 2 / n) / ((n : ℝ) - 1) ∧
      (∑ i, Z i ^ 2 - (∑ i, Z i) ^ 2 / n) / ((n : ℝ) - 1) ≤ 2 := by
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have hsq : (∑ i, Z i) ^ 2 < ((n : ℝ) / 2) ^ 2 := by
    have := sq_lt_sq' (by linarith [abs_lt.1 h3]) (abs_lt.1 h3).2
    simpa using this
  have hq : (∑ i, Z i) ^ 2 / n < (n : ℝ) / 4 := by
    rw [div_lt_iff₀ hnpos]; nlinarith
  have hq0 : 0 ≤ (∑ i, Z i) ^ 2 / n := by positivity
  constructor
  · rw [le_div_iff₀ (by linarith)]; linarith
  · rw [div_le_iff₀ (by linarith)]; linarith

lemma sratio_eq (Px : Measure (Fin p → ℝ)) (hn : 2 ≤ n) (X : Fin n → (Fin p → ℝ)) (j : Fin p)
    (hv : 0 < colVar Px j) :
    sratio Px X j = (∑ i, zstd Px j (X i) ^ 2 - (∑ i, zstd Px j (X i)) ^ 2 / n) / ((n : ℝ) - 1) := by
  have hs : 0 < Real.sqrt (colVar Px j) := Real.sqrt_pos.2 hv
  have hx : ∀ i, X i j = colMean Px j + Real.sqrt (colVar Px j) * zstd Px j (X i) := by
    intro i; unfold zstd; field_simp; ring
  have hu : (fun i => X i j) = fun i => colMean Px j + Real.sqrt (colVar Px j) * zstd Px j (X i) :=
    funext hx
  unfold sratio
  rw [hu, ssd_sq_eq hn, sum_sq_centered (by omega)]
  have hs2 : Real.sqrt (colVar Px j) ^ 2 = colVar Px j := Real.sq_sqrt hv.le
  rw [hs2]
  have hn1 : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  field_simp

/-- **B1(a), one coordinate** (`B1.md` proof of (a), the three tail bounds and the complement step):
for `n ≥ 3`, `P(½ ≤ ŝ_j²/Var(x_j) ≤ 2 fails) ≤ 4 exp(−n/(576 K⁴))`. -/
theorem B1a_col (Px : Measure (Fin p → ℝ)) [IsProbabilityMeasure Px] {K : ℝ} (hK : 0 < K)
    (j : Fin p) (hv : 0 < colVar Px j) (hSG : SubG (zstd Px j) Px (K ^ 2)) (hn : 3 ≤ n) :
    (Measure.pi fun _ : Fin n => Px) {X | ¬ (1 / 2 ≤ sratio Px X j ∧ sratio Px X j ≤ 2)} ≤
      ENNReal.ofReal (4 * Real.exp (-(n / (576 * K ^ 4)))) := by
  have hZm := measurable_zstd Px j
  have h2 := integral_zstd_sq Px j hv
  have hK1 : 1 ≤ K := one_le_of_subG_sq hK hSG hZm h2
  have hn3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  set P := Measure.pi fun _ : Fin n => Px with hP
  have hsub : {X : Fin n → (Fin p → ℝ) | ¬ (1 / 2 ≤ sratio Px X j ∧ sratio Px X j ≤ 2)} ⊆
      ({X | ∑ i, zstd Px j (X i) ^ 2 ≤ 3 / 4 * n} ∪ {X | 4 / 3 * n ≤ ∑ i, zstd Px j (X i) ^ 2}) ∪
        {X | (n : ℝ) / 2 ≤ |∑ i, zstd Px j (X i)|} := by
    intro X hX
    by_contra hcon
    simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_le] at hcon
    obtain ⟨⟨c1, c2⟩, c3⟩ := hcon
    apply hX
    rw [sratio_eq Px (by omega) X j hv]
    exact ratio_bounds hn (fun i => zstd Px j (X i)) c1 c2 c3
  have hA := B1_lower_tail hK hSG hZm h2 n
  have hB := B1_upper_tail hK hSG hZm h2 n
  have hC := B1_mean_tail hK hSG hZm (n := n) (by omega)
  have he : Real.exp (-(n / (576 * K ^ 4))) = Real.exp (-(n / (576 * K ^ 4))) := rfl
  have hK2 : (1 : ℝ) ≤ K ^ 2 := by nlinarith
  have hK4 : (1 : ℝ) ≤ K ^ 4 := one_le_pow₀ hK1
  have eA : Real.exp (-(n / (512 * K ^ 4))) ≤ Real.exp (-(n / (576 * K ^ 4))) := by
    apply Real.exp_le_exp.2
    have : (n : ℝ) / (576 * K ^ 4) ≤ n / (512 * K ^ 4) :=
      div_le_div_of_nonneg_left (by positivity) (by positivity) (by nlinarith)
    linarith
  have eC : Real.exp (-(n / (8 * K ^ 2))) ≤ Real.exp (-(n / (576 * K ^ 4))) := by
    apply Real.exp_le_exp.2
    have : (n : ℝ) / (576 * K ^ 4) ≤ n / (8 * K ^ 2) :=
      div_le_div_of_nonneg_left (by positivity) (by positivity) (by nlinarith)
    linarith
  calc P {X | ¬ (1 / 2 ≤ sratio Px X j ∧ sratio Px X j ≤ 2)}
      ≤ P (({X | ∑ i, zstd Px j (X i) ^ 2 ≤ 3 / 4 * n} ∪
          {X | 4 / 3 * n ≤ ∑ i, zstd Px j (X i) ^ 2}) ∪
          {X | (n : ℝ) / 2 ≤ |∑ i, zstd Px j (X i)|}) := measure_mono hsub
    _ ≤ (P {X | ∑ i, zstd Px j (X i) ^ 2 ≤ 3 / 4 * n} + P {X | 4 / 3 * n ≤ ∑ i, zstd Px j (X i) ^ 2}) +
          P {X | (n : ℝ) / 2 ≤ |∑ i, zstd Px j (X i)|} :=
        (measure_union_le _ _).trans (add_le_add (measure_union_le _ _) le_rfl)
    _ ≤ (ENNReal.ofReal (Real.exp (-(n / (576 * K ^ 4)))) +
          ENNReal.ofReal (Real.exp (-(n / (576 * K ^ 4))))) +
          ENNReal.ofReal (2 * Real.exp (-(n / (576 * K ^ 4)))) := by
        exact add_le_add (add_le_add (hA.trans (ENNReal.ofReal_le_ofReal eA)) hB)
          (hC.trans (ENNReal.ofReal_le_ofReal (by linarith)))
    _ = _ := by
        rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le,
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring

/-- **B1(a)** (`B1.md` l.13–14), probability part: for `n ≥ 3`,
`P(𝓔₁ᶜ) ≤ 4p·exp(−c₁ n/K⁴)` with `c₁ = 1/576` (outer measure of the set `{X | ¬ 𝓔₁}`). -/
theorem B1a_prob (Px : Measure (Fin p → ℝ)) [IsProbabilityMeasure Px] {K : ℝ} (hK : 0 < K)
    (hv : ∀ j, 0 < colVar Px j) (hSG : ∀ j, SubG (zstd Px j) Px (K ^ 2)) (hn : 3 ≤ n) :
    (Measure.pi fun _ : Fin n => Px) (E1x Px n)ᶜ ≤
      ENNReal.ofReal (4 * p * Real.exp (-(1 / 576 * n / K ^ 4))) := by
  have hset : (E1x Px n)ᶜ = ⋃ j : Fin p, {X | ¬ (1 / 2 ≤ sratio Px X j ∧ sratio Px X j ≤ 2)} := by
    ext X; simp [E1x]
  rw [hset]
  refine (measure_iUnion_fintype_le _ _).trans ?_
  calc ∑ j : Fin p, (Measure.pi fun _ : Fin n => Px) {X | ¬ (1 / 2 ≤ sratio Px X j ∧ sratio Px X j ≤ 2)}
      ≤ ∑ j : Fin p, ENNReal.ofReal (4 * Real.exp (-(n / (576 * K ^ 4)))) :=
        Finset.sum_le_sum fun j _ => B1a_col Px hK j (hv j) (hSG j) hn
    _ = _ := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
          ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity)]
        congr 1
        have : (1 : ℝ) / 576 * n / K ^ 4 = n / (576 * K ^ 4) := by field_simp
        rw [this]; ring

/-- **B1(a)**, `K ≥ 1` (`B1.md` l.13, via Lemma B1.1): needs one coordinate `j`. -/
theorem B1a_one_le (Px : Measure (Fin p → ℝ)) [IsProbabilityMeasure Px] {K : ℝ} (hK : 0 < K)
    (j : Fin p) (hv : 0 < colVar Px j) (hSG : SubG (zstd Px j) Px (K ^ 2)) : 1 ≤ K :=
  one_le_of_subG_sq hK hSG (measurable_zstd Px j) (integral_zstd_sq Px j hv)


/-- The sample set `𝓔₁` seen as a set of data sets `D : Data n p` (it depends only on the design part). -/
def E1D (Px : Measure (Fin p → ℝ)) (n : ℕ) : Set (Data n p) := {D | (fun i => (D i).1) ∈ E1x Px n}

lemma dcol_sq_div (Px : Measure (Fin p → ℝ)) (D : Data n p) (j : Fin p) :
    dcol D j ^ 2 / colVar Px j = sratio Px (fun i => (D i).1) j := rfl

lemma ssd_const (u : Fin n → ℝ) (h : IsConstVec u) : ssd u = 0 := by
  unfold ssd
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · have i0 : Fin n := ⟨0, hn⟩
    have hu : ∀ i, u i = u i0 := fun i => h i i0
    have hmean : smean u = u i0 := by
      unfold smean
      simp only [hu, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      have : (n : ℝ) ≠ 0 := by positivity
      field_simp
    simp [hmean, hu]

/-- On `𝓔₁`, no column has zero sample sd. -/
lemma dcol_ne_zero_of_E1 (Px : Measure (Fin p → ℝ)) {D : Data n p} (hD : D ∈ E1D Px n) (j : Fin p) :
    dcol D j ≠ 0 := by
  intro h0
  have := (hD j).1
  rw [← dcol_sq_div, h0] at this
  simp at this
  linarith

/-- **B1(b), `p_ret = p`** (`B1.md` l.15): on `𝓔₁` no column is constant, so all columns are retained. -/
theorem B1b_retained (Px : Measure (Fin p → ℝ)) {D : Data n p} (hD : D ∈ E1D Px n) :
    retained D = Finset.univ := by
  classical
  unfold retained
  refine Finset.filter_true_of_mem fun j _ hc => ?_
  exact dcol_ne_zero_of_E1 Px hD j (ssd_const _ hc)

/-- **B1(b)**: `p_ret = p`. -/
theorem B1b_pret (Px : Measure (Fin p → ℝ)) {D : Data n p} (hD : D ∈ E1D Px n) : pret D = p := by
  unfold pret; rw [B1b_retained Px hD]; simp

/-- **B1(b)**: `θ*_j = ŝ_j β*_j ≠ 0 ↔ β*_j ≠ 0` (here `θ*_j = dcol D j * β j`). -/
theorem B1b_theta_ne_zero_iff (Px : Measure (Fin p → ℝ)) {D : Data n p} (hD : D ∈ E1D Px n)
    (β : Fin p → ℝ) (j : Fin p) : dcol D j * β j ≠ 0 ↔ β j ≠ 0 := by
  have := dcol_ne_zero_of_E1 Px hD j
  simp [this]

/-- **B1(b)**: `supp θ* = supp β*` (so `S₀ = supp β*` and `s₀ = |supp β*|`). -/
theorem B1b_support (Px : Measure (Fin p → ℝ)) {D : Data n p} (hD : D ∈ E1D Px n)
    (β : Fin p → ℝ) :
    (Finset.univ.filter fun j => dcol D j * β j ≠ 0) = Finset.univ.filter fun j => β j ≠ 0 := by
  ext j; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact B1b_theta_ne_zero_iff Px hD β j

/-- **B1(b)**: if `p ≥ 2`, `𝓔₁ ⊆ 𝒟_n = {p_ret ≥ 2}`. -/
theorem B1b_Dn (Px : Measure (Fin p → ℝ)) (hp : 2 ≤ p) {D : Data n p} (hD : D ∈ E1D Px n) :
    2 ≤ pret D := by
  rw [B1b_pret Px hD]; exact hp


/-- `μ = C X^r β*` : the `i`-th entry is `∑_j β_j (x_ij − x̄_j)`. -/
def muVec (D : Data n p) (β : Fin p → ℝ) : Fin n → ℝ :=
  fun i => ∑ j, β j * (xcol D j i - xbar D j)

/-- `θ* = D_x β*` with `D_x = diag(ŝ_j)`. -/
def thetaVec (D : Data n p) (β : Fin p → ℝ) : Fin p → ℝ := fun j => dcol D j * β j

lemma norm_sq_col (hn : 2 ≤ n) (D : Data n p) (j : Fin p) :
    ∑ i, (xcol D j i - xbar D j) ^ 2 = ((n : ℝ) - 1) * dcol D j ^ 2 := by
  have h := ssd_sq_eq hn (xcol D j)
  have hn1 : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  unfold dcol xbar
  rw [h]
  field_simp

/-- Centred column `C x^r_j` as a vector of `ℝⁿ` with the Euclidean norm. -/
def colVec (D : Data n p) (j : Fin p) : EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun i => xcol D j i - xbar D j)

lemma toLp_muVec (D : Data n p) (β : Fin p → ℝ) :
    WithLp.toLp 2 (muVec D β) = ∑ j, β j • colVec D j := by
  ext i
  simp [muVec, colVec]

lemma norm_colVec_le (Px : Measure (Fin p → ℝ)) (hv : ∀ j, 0 < colVar Px j) (hn : 2 ≤ n)
    {D : Data n p} (hD : D ∈ E1D Px n) (j : Fin p) :
    ‖colVec D j‖ ≤ Real.sqrt (2 * ((n : ℝ) - 1)) * Real.sqrt (colVar Px j) := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  rw [← Real.sqrt_mul (by linarith)]
  refine Real.le_sqrt_of_sq_le ?_
  rw [EuclideanSpace.real_norm_sq_eq]
  have e : ∑ i, (colVec D j i) ^ 2 = ∑ i, (xcol D j i - xbar D j) ^ 2 := rfl
  rw [e, norm_sq_col hn D j]
  have h2 := (hD j).2
  rw [← dcol_sq_div] at h2
  have hd : dcol D j ^ 2 ≤ 2 * colVar Px j := by
    have := (div_le_iff₀ (hv j)).1 h2; linarith
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by linarith
  calc ((n : ℝ) - 1) * dcol D j ^ 2 ≤ ((n : ℝ) - 1) * (2 * colVar Px j) :=
        mul_le_mul_of_nonneg_left hd hn1
    _ = 2 * ((n : ℝ) - 1) * colVar Px j := by ring

/-- **B1(c), `‖μ‖`** (`B1.md` l.17–18, first bound): on `𝓔₁`, with `|supp β*| ≤ s` and
`|β*_j|·sd(x_j) ≤ b̄σ*` (reader (A5)),  `‖μ‖² ≤ 2 s² b̄² σ*² (n−1)`. -/
theorem B1c_mu_sq (Px : Measure (Fin p → ℝ)) (hv : ∀ j, 0 < colVar Px j) (hn : 2 ≤ n)
    {D : Data n p} (hD : D ∈ E1D Px n)
    (β : Fin p → ℝ) {s : ℕ} (hsupp : (Finset.univ.filter fun j => β j ≠ 0).card ≤ s)
    {bbar σ : ℝ} (hb : 0 ≤ bbar) (hσ : 0 ≤ σ)
    (hA5 : ∀ j, |β j| * Real.sqrt (colVar Px j) ≤ bbar * σ) :
    ∑ i, muVec D β i ^ 2 ≤ 2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 * ((n : ℝ) - 1) := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hnorm := norm_colVec_le Px hv hn hD
  obtain ⟨M, hM⟩ : ∃ M : ℝ, M = Real.sqrt (2 * ((n : ℝ) - 1)) * (bbar * σ) := ⟨_, rfl⟩
  have hM0 : 0 ≤ M := by rw [hM]; exact mul_nonneg (Real.sqrt_nonneg _) (mul_nonneg hb hσ)
  have hterm : ∀ j, |β j| * ‖colVec D j‖ ≤ if β j ≠ 0 then M else 0 := by
    intro j
    by_cases h : β j = 0
    · simp [h]
    · simp only [h, ne_eq, not_false_eq_true, ite_true]
      calc |β j| * ‖colVec D j‖ ≤ |β j| * (Real.sqrt (2 * ((n : ℝ) - 1)) * Real.sqrt (colVar Px j)) :=
            mul_le_mul_of_nonneg_left (hnorm j) (abs_nonneg _)
        _ = Real.sqrt (2 * ((n : ℝ) - 1)) * (|β j| * Real.sqrt (colVar Px j)) := by ring
        _ ≤ M := by rw [hM]; exact mul_le_mul_of_nonneg_left (hA5 j) (Real.sqrt_nonneg _)
  have hsum : ‖WithLp.toLp 2 (muVec D β)‖ ≤ (s : ℝ) * M := by
    rw [toLp_muVec]
    refine (norm_sum_le _ _).trans ?_
    calc ∑ j, ‖β j • colVec D j‖ = ∑ j, |β j| * ‖colVec D j‖ :=
          Finset.sum_congr rfl fun j _ => by rw [norm_smul, Real.norm_eq_abs]
      _ ≤ ∑ j, (if β j ≠ 0 then M else 0) := Finset.sum_le_sum fun j _ => hterm j
      _ = ((Finset.univ.filter fun j => β j ≠ 0).card : ℝ) * M := by
          rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      _ ≤ (s : ℝ) * M := mul_le_mul_of_nonneg_right (by exact_mod_cast hsupp) hM0
  have e : ∑ i, muVec D β i ^ 2 = ‖WithLp.toLp 2 (muVec D β)‖ ^ 2 := by
    rw [EuclideanSpace.real_norm_sq_eq]
  have hM2 : M ^ 2 = 2 * ((n : ℝ) - 1) * (bbar * σ) ^ 2 := by
    rw [hM, mul_pow, Real.sq_sqrt (by linarith)]
  have h3 : ‖WithLp.toLp 2 (muVec D β)‖ ^ 2 ≤ ((s : ℝ) * M) ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) hsum 2
  rw [e]
  refine h3.trans (le_of_eq ?_)
  rw [mul_pow, hM2]; ring

/-- **B1(c), `‖θ*‖`** (`B1.md` l.18): on `𝓔₁`, `‖θ*‖² ≤ 2 s b̄² σ*²`. -/
theorem B1c_theta_sq (Px : Measure (Fin p → ℝ)) (hv : ∀ j, 0 < colVar Px j)
    {D : Data n p} (hD : D ∈ E1D Px n)
    (β : Fin p → ℝ) {s : ℕ} (hsupp : (Finset.univ.filter fun j => β j ≠ 0).card ≤ s)
    {bbar σ : ℝ}
    (hA5 : ∀ j, |β j| * Real.sqrt (colVar Px j) ≤ bbar * σ) :
    ∑ j, thetaVec D β j ^ 2 ≤ 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 := by
  have hterm : ∀ j, thetaVec D β j ^ 2 ≤ if β j ≠ 0 then 2 * (bbar * σ) ^ 2 else 0 := by
    intro j
    by_cases h : β j = 0
    · simp [thetaVec, h]
    · simp only [h, ne_eq, not_false_eq_true, ite_true]
      have := (hD j).2
      rw [← dcol_sq_div] at this
      have hd : dcol D j ^ 2 ≤ 2 * colVar Px j := by
        have := (div_le_iff₀ (hv j)).1 this; linarith
      have hsq : (|β j| * Real.sqrt (colVar Px j)) ^ 2 ≤ (bbar * σ) ^ 2 :=
        pow_le_pow_left₀ (by positivity) (hA5 j) 2
      have e : (|β j| * Real.sqrt (colVar Px j)) ^ 2 = β j ^ 2 * colVar Px j := by
        rw [mul_pow, sq_abs, Real.sq_sqrt (hv j).le]
      unfold thetaVec
      rw [mul_pow]
      nlinarith [sq_nonneg (β j)]
  calc ∑ j, thetaVec D β j ^ 2 ≤ ∑ j, (if β j ≠ 0 then 2 * (bbar * σ) ^ 2 else 0) :=
        Finset.sum_le_sum fun j _ => hterm j
    _ = ((Finset.univ.filter fun j => β j ≠ 0).card : ℝ) * (2 * (bbar * σ) ^ 2) := by
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    _ ≤ (s : ℝ) * (2 * (bbar * σ) ^ 2) :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast hsupp) (by positivity)
    _ = 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 := by ring

/-- **B1(c), `(E; M_E)`, `(C; M_C)`, `(L₀; M_E + M_C)` in units of `σ*²`** (`B1.md` l.17–19): with
`M_E = 2s²b̄²`, `M_C = 2sb̄²`, on `𝓔₁` (and `n ≥ 2`):
`‖μ‖² ≤ n·M_E σ*²`, `‖θ*‖² ≤ n·M_C σ*²`, and `(‖μ‖²+‖θ*‖²)/n ≤ (M_E+M_C) σ*²`. (The remaining inequality
`L_{S₀} ≤ (‖μ‖²+‖θ*‖²)/n` of `B1.md` l.19 is the variational formula of `API_CARDS.md`, not in this file.) -/
theorem B1c (Px : Measure (Fin p → ℝ)) (hv : ∀ j, 0 < colVar Px j) (hn : 2 ≤ n)
    {D : Data n p} (hD : D ∈ E1D Px n)
    (β : Fin p → ℝ) {s : ℕ} (hsupp : (Finset.univ.filter fun j => β j ≠ 0).card ≤ s)
    {bbar σ : ℝ} (hb : 0 ≤ bbar) (hσ : 0 ≤ σ)
    (hA5 : ∀ j, |β j| * Real.sqrt (colVar Px j) ≤ bbar * σ) :
    (∑ i, muVec D β i ^ 2 ≤ 2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 * ((n : ℝ) - 1)) ∧
    (∑ i, muVec D β i ^ 2 ≤ n * (2 * (s : ℝ) ^ 2 * bbar ^ 2) * σ ^ 2) ∧
    (∑ j, thetaVec D β j ^ 2 ≤ 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2) ∧
    (∑ j, thetaVec D β j ^ 2 ≤ n * (2 * (s : ℝ) * bbar ^ 2) * σ ^ 2) ∧
    ((∑ i, muVec D β i ^ 2 + ∑ j, thetaVec D β j ^ 2) / n ≤
      (2 * (s : ℝ) ^ 2 * bbar ^ 2 + 2 * (s : ℝ) * bbar ^ 2) * σ ^ 2) := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have h1 := B1c_mu_sq Px hv hn hD β hsupp hb hσ hA5
  have h2 := B1c_theta_sq Px hv hD β hsupp hA5
  have hs0 : (0 : ℝ) ≤ 2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 := by positivity
  have hs1 : (0 : ℝ) ≤ 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 := by positivity
  refine ⟨h1, ?_, h2, ?_, ?_⟩
  · calc _ ≤ 2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 * ((n : ℝ) - 1) := h1
      _ ≤ 2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 * n := mul_le_mul_of_nonneg_left (by linarith) hs0
      _ = _ := by ring
  · calc _ ≤ 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 := h2
      _ ≤ 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 * n := le_mul_of_one_le_right hs1 (by linarith)
      _ = _ := by ring
  · rw [div_le_iff₀ (by linarith)]
    have : 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 ≤ 2 * (s : ℝ) * bbar ^ 2 * σ ^ 2 * n :=
      le_mul_of_one_le_right hs1 (by linarith)
    have h3 : 2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 * ((n : ℝ) - 1) ≤
        2 * (s : ℝ) ^ 2 * bbar ^ 2 * σ ^ 2 * n := mul_le_mul_of_nonneg_left (by linarith) hs0
    nlinarith

end SmcBvs
