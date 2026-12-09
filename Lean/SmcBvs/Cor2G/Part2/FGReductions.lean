import SmcBvs.Cor2G.Part2.Defs
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2G, Part II: reductions `(FG-0) ⇒ (FG)` and `(FG-H) ⇒ (FG)` (Proposition 5.1(b),(c))

`A4_cor2g_part2.tex` l.325–358.

* `fg0_implies_fg`: `(FG-0) ⇒ (FG)` with `k = 1` and constants `C₀' = max{1, C₀ / (2 √π_min)}`,
  `c₀' = Var(W) / 2`, `a₀' = (1 + C₀²/4)^{-1/2}` (depending only on `(π₋₁, π₀, π₁, C₀)`).
* `fgh_implies_fg`: `(FG-H) ⇒ (FG)` with `k = 0` and constants `C₀' = C₀`, `c₀' = 1`,
  `a₀' = (1 + C₀²/4)^{-1/2}` (depending only on `C₀`, not on `k_H`).

Structure: Gaussian facts (§A); Schur-complement representation of a nondegenerate Gaussian vector
(§B: `(Lz)_{j₀} = dᵀ (Lz)_{-j₀} + τ e` with `e ~ N(0,1)` independent of the other coordinates, proved by
characteristic functions); uniqueness of the best linear predictor (§C); a common core reduction (§D–E);
finite-level helpers (§F); the two reductions (§G–J).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace Cor2G


/-! ## A. Gaussian moments -/

lemma gauss1_memLp2 : MemLp (fun e : ℝ => e) 2 (gaussianReal 0 1) := by
  exact_mod_cast memLp_id_gaussianReal (μ := 0) (v := 1) 2

lemma gauss1_integrable : Integrable (fun e : ℝ => e) (gaussianReal 0 1) :=
  gauss1_memLp2.integrable (by norm_num)

lemma gauss1_integral : ∫ e : ℝ, e ∂(gaussianReal 0 1) = 0 :=
  integral_id_gaussianReal (μ := 0) (v := 1)

lemma gauss1_integrable_sq : Integrable (fun e : ℝ => e ^ 2) (gaussianReal 0 1) :=
  gauss1_memLp2.integrable_sq

lemma gauss1_integral_sq : ∫ e : ℝ, e ^ 2 ∂(gaussianReal 0 1) = 1 := by
  have h := variance_of_integral_eq_zero (μ := gaussianReal 0 1) (X := fun e : ℝ => e)
    (by fun_prop) gauss1_integral
  rw [← h]
  simpa using variance_fun_id_gaussianReal (μ := 0) (v := 1)

lemma gaussianReal_integrable_id (v : NNReal) : Integrable (fun x : ℝ => x) (gaussianReal 0 v) := by
  exact (memLp_id_gaussianReal (μ := 0) (v := v) 1).integrable (by simp)

lemma stdGauss_dot_integrable {N : ℕ} (a : Fin N → ℝ) :
    Integrable (fun z => a ⬝ᵥ z) (stdGaussPi N) := by
  have hm : Measurable (fun z : Fin N → ℝ => a ⬝ᵥ z) := by unfold dotProduct; fun_prop
  have h : Integrable (fun x : ℝ => x) ((stdGaussPi N).map (fun z => a ⬝ᵥ z)) := by
    rw [stdGaussPi_map_dotProduct]; exact gaussianReal_integrable_id _
  exact (integrable_map_measure (g := fun x : ℝ => x) aestronglyMeasurable_id hm.aemeasurable).mp h

lemma charFun_std_dot {N : ℕ} (c : Fin N → ℝ) :
    ∫ z, Complex.exp (((c ⬝ᵥ z : ℝ) : ℂ) * Complex.I) ∂(stdGaussPi N)
      = Complex.exp (-(((c ⬝ᵥ c : ℝ) : ℂ)) / 2) := by
  have hm : Measurable (fun z : Fin N → ℝ => c ⬝ᵥ z) := by unfold dotProduct; fun_prop
  have h1 : ∫ z, Complex.exp (((c ⬝ᵥ z : ℝ) : ℂ) * Complex.I) ∂(stdGaussPi N)
      = ∫ x : ℝ, Complex.exp ((x : ℂ) * Complex.I) ∂((stdGaussPi N).map (fun z => c ⬝ᵥ z)) := by
    rw [integral_map hm.aemeasurable (by fun_prop)]
  rw [h1, stdGaussPi_map_dotProduct]
  have := charFun_gaussianReal (μ := 0) (v := NNReal.mk (c ⬝ᵥ c) (dotProduct_self_nonneg' c)) 1
  rw [charFun_apply_real] at this
  simp at this
  rw [this]
  congr 1
  push_cast
  ring

lemma charFun_gauss1 (b : ℝ) :
    ∫ e : ℝ, Complex.exp (((b * e : ℝ) : ℂ) * Complex.I) ∂(gaussianReal 0 1)
      = Complex.exp (-((b ^ 2 : ℝ) : ℂ) / 2) := by
  have := charFun_gaussianReal (μ := 0) (v := 1) b
  rw [charFun_apply_real] at this
  simp at this
  push_cast
  simpa [mul_assoc, neg_div] using this

/-! ## B. Schur complement representation of a nondegenerate Gaussian -/

lemma dual_eq_dot {p : ℕ} (ℓ : StrongDual ℝ (Fin p → ℝ)) (v : Fin p → ℝ) :
    ℓ v = (fun j => ℓ (Pi.single j 1)) ⬝ᵥ v := by
  conv_lhs => rw [← Finset.univ_sum_single v]
  rw [map_sum]
  simp only [dotProduct]
  refine Finset.sum_congr rfl fun j _ => ?_
  have : (Pi.single j (v j) : Fin p → ℝ) = v j • Pi.single j 1 := by
    ext i; by_cases h : i = j <;> simp [Pi.single_apply, h]
  rw [this, map_smul, smul_eq_mul, mul_comm]

lemma quad_Lt {p : ℕ} (L : Matrix (Fin p) (Fin p) ℝ) (y : Fin p → ℝ) :
    (Lᵀ *ᵥ y) ⬝ᵥ (Lᵀ *ᵥ y) = y ⬝ᵥ ((L * Lᵀ) *ᵥ y) := by
  rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, dotProduct_comm]

lemma cont_mulVec {p : ℕ} (M : Matrix (Fin p) (Fin p) ℝ) :
    Continuous (fun z : Fin p → ℝ => M *ᵥ z) := by
  refine continuous_pi fun i => ?_
  simp only [Matrix.mulVec, dotProduct]
  fun_prop

lemma cont_dot {p : ℕ} (a : Fin p → ℝ) : Continuous (fun z : Fin p → ℝ => a ⬝ᵥ z) := by
  simp only [dotProduct]; fun_prop

set_option maxHeartbeats 4000000 in
lemma schur_law {p : ℕ} (L : Matrix (Fin p) (Fin p) ℝ) (hL : L.det ≠ 0) (j0 : Fin p) :
    ∃ (d : Fin p → ℝ) (τ : ℝ), 0 < τ ∧ τ = Real.sqrt ((((L * Lᵀ)⁻¹) j0 j0)⁻¹) ∧ d j0 = 0 ∧
      (stdGaussPi p).map (fun z => L *ᵥ z) =
        ((stdGaussPi p).prod (gaussianReal 0 1)).map (fun q : (Fin p → ℝ) × ℝ =>
          fun j => if j = j0 then d ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j) := by
  classical
  have hLdet : IsUnit L.det := isUnit_iff_ne_zero.mpr hL
  have hSdet : IsUnit (L * Lᵀ).det := by
    rw [Matrix.det_mul, Matrix.det_transpose]
    exact isUnit_iff_ne_zero.mpr (mul_ne_zero hL hL)
  have hSK : (L * Lᵀ) * (L * Lᵀ)⁻¹ = 1 := Matrix.mul_nonsing_inv _ hSdet
  have hSsymm : (L * Lᵀ)ᵀ = L * Lᵀ := by rw [Matrix.transpose_mul, Matrix.transpose_transpose]
  have hKfac : (L * Lᵀ)⁻¹ = (L⁻¹)ᵀ * L⁻¹ := by
    rw [Matrix.mul_inv_rev, ← Matrix.transpose_nonsing_inv]
  have hκ_eq : ((L * Lᵀ)⁻¹) j0 j0 = ∑ i, (L⁻¹ i j0) ^ 2 := by
    rw [hKfac, Matrix.mul_apply]; simp [Matrix.transpose_apply, sq]
  have hκpos : 0 < ((L * Lᵀ)⁻¹) j0 j0 := by
    rw [hκ_eq]
    apply Finset.sum_pos'
    · intro i _; positivity
    · by_contra hcon
      push_neg at hcon
      have hz : ∀ i, L⁻¹ i j0 = 0 := by
        intro i
        have := le_antisymm (hcon i (Finset.mem_univ i)) (sq_nonneg _)
        exact pow_eq_zero_iff (by norm_num) |>.mp this
      have h1 : (L * L⁻¹) j0 j0 = 1 := by rw [Matrix.mul_nonsing_inv L hLdet]; simp
      rw [Matrix.mul_apply] at h1
      simp [hz] at h1
  obtain ⟨S, hS⟩ : ∃ S : Matrix (Fin p) (Fin p) ℝ, S = L * Lᵀ := ⟨_, rfl⟩
  rw [← hS] at hSK hSsymm hκpos ⊢
  obtain ⟨K, hK⟩ : ∃ K : Matrix (Fin p) (Fin p) ℝ, K = S⁻¹ := ⟨_, rfl⟩
  rw [← hK] at hSK hκpos ⊢
  obtain ⟨κ, hκ⟩ : ∃ κ : ℝ, κ = K j0 j0 := ⟨_, rfl⟩
  rw [← hκ] at hκpos ⊢
  have hquad : ∀ y : Fin p → ℝ, (Lᵀ *ᵥ y) ⬝ᵥ (Lᵀ *ᵥ y) = y ⬝ᵥ (S *ᵥ y) := by
    intro y; rw [hS]; exact quad_Lt L y
  obtain ⟨τ, hτ⟩ : ∃ τ, τ = Real.sqrt (κ⁻¹) := ⟨_, rfl⟩
  have hτpos : 0 < τ := by rw [hτ]; exact Real.sqrt_pos.mpr (inv_pos.mpr hκpos)
  have hτsq : τ ^ 2 = κ⁻¹ := by rw [hτ]; exact Real.sq_sqrt (inv_nonneg.mpr hκpos.le)
  obtain ⟨e0, he0⟩ : ∃ e0 : Fin p → ℝ, e0 = Pi.single j0 1 := ⟨_, rfl⟩
  have hKe0 : ∀ i, (K *ᵥ e0) i = K i j0 := by
    intro i; simp [Matrix.mulVec, dotProduct, he0, Pi.single_apply]
  obtain ⟨v, hv⟩ : ∃ v : Fin p → ℝ, v = (-(κ⁻¹)) • (K *ᵥ e0) := ⟨_, rfl⟩
  have hvj0 : v j0 = -1 := by
    rw [hv, Pi.smul_apply, hKe0, smul_eq_mul, ← hκ]; field_simp
  have hSv : S *ᵥ v = (-(κ⁻¹)) • e0 := by
    rw [hv, Matrix.mulVec_smul, Matrix.mulVec_mulVec, hSK, Matrix.one_mulVec]
  refine ⟨v + e0, τ, hτpos, hτ, ?_, ?_⟩
  · simp [hvj0, he0]
  · apply Measure.ext_of_charFunDual
    funext ℓ
    obtain ⟨a, ha⟩ : ∃ a : Fin p → ℝ, a = fun j => ℓ (Pi.single j 1) := ⟨_, rfl⟩
    have hℓ : ∀ w, ℓ w = a ⬝ᵥ w := fun w => by rw [ha]; exact dual_eq_dot ℓ w
    have hdotL : ∀ (w z : Fin p → ℝ), w ⬝ᵥ (L *ᵥ z) = (Lᵀ *ᵥ w) ⬝ᵥ z := by
      intro w z; rw [Matrix.dotProduct_mulVec, Matrix.mulVec_transpose]
    have hmeasu : Measurable (fun q : (Fin p → ℝ) × ℝ =>
        fun j => if j = j0 then (v + e0) ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j) := by
      refine measurable_pi_iff.mpr fun j => ?_
      by_cases hj : j = j0
      · simp only [hj, if_true]
        have : Measurable (fun z : Fin p → ℝ => (v + e0) ⬝ᵥ (L *ᵥ z)) :=
          ((cont_dot _).comp (cont_mulVec L)).measurable
        fun_prop
      · simp only [hj, if_false]
        have : Measurable (fun z : Fin p → ℝ => (L *ᵥ z) j) :=
          (measurable_pi_apply j).comp (cont_mulVec L).measurable
        exact this.comp measurable_fst
    have hL : ∀ z, ℓ (L *ᵥ z) = (Lᵀ *ᵥ a) ⬝ᵥ z := fun z => by rw [hℓ, hdotL]
    have hrep : ∀ q : (Fin p → ℝ) × ℝ,
        ℓ (fun j => if j = j0 then (v + e0) ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j)
          = (Lᵀ *ᵥ (a + a j0 • v)) ⬝ᵥ q.1 + (a j0 * τ) * q.2 := by
      intro q
      rw [hℓ]
      have hu : (fun j => if j = j0 then (v + e0) ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j)
          = L *ᵥ q.1 + (v ⬝ᵥ (L *ᵥ q.1) + τ * q.2) • e0 := by
        funext j
        by_cases hj : j = j0
        · subst hj
          simp [he0, add_dotProduct, single_dotProduct]
          try ring
        · simp [hj, he0, Pi.single_apply]
      rw [hu, dotProduct_add, dotProduct_smul, he0, dotProduct_single, smul_eq_mul, ← hdotL,
        add_dotProduct, smul_dotProduct, smul_eq_mul]
      ring
    have hid : (Lᵀ *ᵥ a) ⬝ᵥ (Lᵀ *ᵥ a)
        = ((Lᵀ *ᵥ (a + a j0 • v)) ⬝ᵥ (Lᵀ *ᵥ (a + a j0 • v))) + (a j0 * τ) ^ 2 := by
      rw [hquad, hquad]
      have h1 : a ⬝ᵥ (S *ᵥ v) = -(κ⁻¹) * a j0 := by
        rw [hSv, dotProduct_smul, he0, dotProduct_single]; simp
      have h2 : v ⬝ᵥ (S *ᵥ a) = -(κ⁻¹) * a j0 := by
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hSsymm, hSv, smul_dotProduct, he0,
          single_dotProduct]; simp
      have h3 : v ⬝ᵥ (S *ᵥ v) = κ⁻¹ := by
        rw [hSv, dotProduct_smul, he0, dotProduct_single, hvj0]; simp
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct, add_dotProduct,
        dotProduct_smul, smul_dotProduct, dotProduct_smul, smul_dotProduct, h1, h2, h3, mul_pow,
        hτsq]
      simp only [smul_eq_mul]
      ring
    have hlhs : ∫ z, Complex.exp (((ℓ (L *ᵥ z) : ℝ) : ℂ) * Complex.I) ∂(stdGaussPi p)
        = Complex.exp (-(((Lᵀ *ᵥ a) ⬝ᵥ (Lᵀ *ᵥ a) : ℝ) : ℂ) / 2) := by
      simp_rw [hL]; exact charFun_std_dot _
    have hrhs : ∫ q : (Fin p → ℝ) × ℝ, Complex.exp (((ℓ (fun j => if j = j0 then
          (v + e0) ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j) : ℝ) : ℂ) * Complex.I)
          ∂((stdGaussPi p).prod (gaussianReal 0 1))
        = Complex.exp (-((((Lᵀ *ᵥ (a + a j0 • v)) ⬝ᵥ (Lᵀ *ᵥ (a + a j0 • v)) : ℝ) : ℂ)) / 2) *
          Complex.exp (-(((a j0 * τ) ^ 2 : ℝ) : ℂ) / 2) := by
      have hsplit : ∀ q : (Fin p → ℝ) × ℝ,
          Complex.exp (((ℓ (fun j => if j = j0 then (v + e0) ⬝ᵥ (L *ᵥ q.1) + τ * q.2
              else (L *ᵥ q.1) j) : ℝ) : ℂ) * Complex.I)
          = Complex.exp ((((Lᵀ *ᵥ (a + a j0 • v)) ⬝ᵥ q.1 : ℝ) : ℂ) * Complex.I) *
            Complex.exp ((((a j0 * τ) * q.2 : ℝ) : ℂ) * Complex.I) := by
        intro q
        rw [hrep q, ← Complex.exp_add]
        congr 1
        push_cast
        ring
      simp_rw [hsplit]
      rw [integral_prod_mul
        (fun z : Fin p → ℝ => Complex.exp ((((Lᵀ *ᵥ (a + a j0 • v)) ⬝ᵥ z : ℝ) : ℂ) * Complex.I))
        (fun e : ℝ => Complex.exp ((((a j0 * τ) * e : ℝ) : ℂ) * Complex.I)),
        charFun_std_dot, charFun_gauss1]
    simp only [charFunDual_apply]
    rw [integral_map (cont_mulVec L).measurable.aemeasurable (by fun_prop),
      integral_map hmeasu.aemeasurable (by fun_prop)]
    rw [hlhs, hrhs, ← Complex.exp_add, hid]
    congr 1
    push_cast
    ring



/-! ## C. Uniqueness of the best linear predictor -/

set_option maxHeartbeats 4000000 in
lemma blp_unique (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (hCP : CandidateProjection tr Q P) (n : ℕ)
    (c : ℝ) (b : Fin (tr.p n) → ℝ)
    (h0 : ∫ z, (z.2 - c - ∑ j, z.1 j * b j) ∂(Q n) = 0)
    (h1 : ∀ j, ∫ z, z.1 j * (z.2 - c - ∑ i, z.1 i * b i) ∂(Q n) = 0) :
    tr.α n = c ∧ tr.β n = b := by
  haveI := hCP.Q_prob n
  have hx2 := hCP.x_memLp n
  have hy2 := hCP.y_memLp n
  have hxint : ∀ j, Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j) (Q n) :=
    fun j => (hx2 j).integrable (by norm_num)
  have hmulint : ∀ (f g : (Fin (tr.p n) → ℝ) × ℝ → ℝ), MemLp f 2 (Q n) → MemLp g 2 (Q n) →
      Integrable (fun z => f z * g z) (Q n) := fun f g hf hg => hf.integrable_mul hg
  have memLin : ∀ bb : Fin (tr.p n) → ℝ,
      MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => ∑ j, z.1 j * bb j) 2 (Q n) := fun bb => by
    have := memLp_finset_sum (Finset.univ : Finset (Fin (tr.p n)))
      (fun j _ => (hx2 j).mul_const (bb j)) (p := 2) (μ := Q n)
    simpa using this
  have memRes : ∀ (c0 : ℝ) (bb : Fin (tr.p n) → ℝ),
      MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2 - c0 - ∑ j, z.1 j * bb j) 2 (Q n) :=
    fun c0 bb => (hy2.sub (memLp_const c0)).sub (memLin bb)
  -- the candidate residual written in the same form
  have hres : ∀ z : (Fin (tr.p n) → ℝ) × ℝ,
      candRes tr n z = z.2 - tr.α n - ∑ j, z.1 j * tr.β n j := by
    intro z; simp [candRes, TruthSeq.trueMean, sub_sub]
  have hm1 : ∫ z, (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) ∂(Q n) = 0 := by
    simpa [hres] using hCP.res_mean_zero n
  have hm2 : ∀ j, ∫ z, z.1 j * (z.2 - tr.α n - ∑ i, z.1 i * tr.β n i) ∂(Q n) = 0 := by
    intro j; simpa [hres] using hCP.res_orth n j
  -- difference
  set d : Fin (tr.p n) → ℝ := fun j => b j - tr.β n j with hd
  have hδ : ∀ z : (Fin (tr.p n) → ℝ) × ℝ,
      (z.2 - tr.α n - ∑ j, z.1 j * tr.β n j) - (z.2 - c - ∑ j, z.1 j * b j)
        = (c - tr.α n) + ∑ j, z.1 j * d j := by
    intro z
    simp only [hd, mul_sub, Finset.sum_sub_distrib]; ring
  have hδmem : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => (c - tr.α n) + ∑ j, z.1 j * d j) 2 (Q n) :=
    (memLp_const _).add (memLin d)
  have hδint : Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ => (c - tr.α n) + ∑ j, z.1 j * d j) (Q n) :=
    hδmem.integrable (by norm_num)
  have hint0 : ∫ z, ((c - tr.α n) + ∑ j, z.1 j * d j) ∂(Q n) = 0 := by
    simp_rw [← hδ]
    rw [integral_sub ((memRes _ _).integrable (by norm_num)) ((memRes _ _).integrable (by norm_num)),
      hm1, h0]; simp
  have hintj : ∀ j, ∫ z, z.1 j * ((c - tr.α n) + ∑ i, z.1 i * d i) ∂(Q n) = 0 := by
    intro j
    simp_rw [← hδ, mul_sub]
    rw [integral_sub (hmulint _ _ (hx2 j) (memRes _ _)) (hmulint _ _ (hx2 j) (memRes _ _)), hm2 j, h1 j]; simp
  -- δ = 0 almost surely
  have hsq0 : ∫ z, ((c - tr.α n) + ∑ j, z.1 j * d j) ^ 2 ∂(Q n) = 0 := by
    have hexp : ∀ z : (Fin (tr.p n) → ℝ) × ℝ,
        ((c - tr.α n) + ∑ j, z.1 j * d j) ^ 2
          = (c - tr.α n) * ((c - tr.α n) + ∑ j, z.1 j * d j)
            + ∑ j, d j * (z.1 j * ((c - tr.α n) + ∑ i, z.1 i * d i)) := by
      intro z
      rw [sq]
      have : ∑ j, d j * (z.1 j * ((c - tr.α n) + ∑ i, z.1 i * d i))
          = (∑ j, z.1 j * d j) * ((c - tr.α n) + ∑ i, z.1 i * d i) := by
        rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
      rw [this]; ring
    simp_rw [hexp]
    have hI1 : Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ =>
        (c - tr.α n) * ((c - tr.α n) + ∑ j, z.1 j * d j)) (Q n) := hδint.const_mul _
    have hI2 : ∀ j ∈ (Finset.univ : Finset (Fin (tr.p n))), Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ =>
        d j * (z.1 j * ((c - tr.α n) + ∑ i, z.1 i * d i))) (Q n) := by
      intro j _
      exact (hmulint _ _ (hx2 j) hδmem).const_mul _
    rw [integral_add hI1 (integrable_finset_sum _ hI2), integral_const_mul, hint0,
      integral_finset_sum _ hI2]
    simp [integral_const_mul, hintj]
  have hae : ∀ᵐ z ∂(Q n), (c - tr.α n) + ∑ j, z.1 j * d j = 0 := by
    have hnn : 0 ≤ᵐ[Q n] fun z : (Fin (tr.p n) → ℝ) × ℝ => ((c - tr.α n) + ∑ j, z.1 j * d j) ^ 2 :=
      Filter.Eventually.of_forall fun z => sq_nonneg _
    have := (integral_eq_zero_iff_of_nonneg_ae hnn hδmem.integrable_sq).mp hsq0
    filter_upwards [this] with z hz
    simpa using hz
  -- centred sums vanish a.e.
  have hmean : ∀ j, tr.mean n j = ∫ z, z.1 j ∂(Q n) := by
    intro j
    unfold TruthSeq.mean
    rw [← hCP.Px_eq n, integral_map measurable_fst.aemeasurable
      ((by fun_prop : Continuous fun x : Fin (tr.p n) → ℝ => x j).aestronglyMeasurable)]
  have hcov : ∀ j k, covMat tr n j k
      = ∫ z, (z.1 j - tr.mean n j) * (z.1 k - tr.mean n k) ∂(Q n) := by
    intro j k
    unfold covMat
    simp only [Matrix.of_apply]
    rw [← hCP.Px_eq n, integral_map measurable_fst.aemeasurable
      ((by fun_prop : Continuous fun x : Fin (tr.p n) → ℝ =>
        (x j - tr.mean n j) * (x k - tr.mean n k)).aestronglyMeasurable)]
  have hsumd : ∑ j, tr.mean n j * d j = tr.α n - c := by
    have hi : ∫ z, (∑ j, z.1 j * d j) ∂(Q n) = ∑ j, (∫ z, z.1 j ∂(Q n)) * d j := by
      rw [integral_finset_sum _ (fun j _ => (hxint j).mul_const (d j))]
      simp [integral_mul_const]
    have hi2 : ∫ z, (∑ j, z.1 j * d j) ∂(Q n) = tr.α n - c := by
      have : ∀ᵐ z ∂(Q n), ∑ j, z.1 j * d j = tr.α n - c := by
        filter_upwards [hae] with z hz; linarith
      rw [integral_congr_ae this]; simp
    rw [← hi2, hi]
    exact Finset.sum_congr rfl fun j _ => by rw [hmean j]
  have hcen : ∀ᵐ z ∂(Q n), ∑ k, (z.1 k - tr.mean n k) * d k = 0 := by
    filter_upwards [hae] with z hz
    have : ∑ k, (z.1 k - tr.mean n k) * d k = (∑ k, z.1 k * d k) - ∑ k, tr.mean n k * d k := by
      rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun k _ => by ring
    rw [this, hsumd]; linarith
  have hcovd : covMat tr n *ᵥ d = 0 := by
    funext j
    have hint : ∀ k ∈ (Finset.univ : Finset (Fin (tr.p n))),
        Integrable (fun z : (Fin (tr.p n) → ℝ) × ℝ =>
          (z.1 j - tr.mean n j) * ((z.1 k - tr.mean n k) * d k)) (Q n) := by
      intro k _
      have h1 : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j - tr.mean n j) 2 (Q n) :=
        (hx2 j).sub (memLp_const _)
      have h2 : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1 k - tr.mean n k) * d k) 2 (Q n) :=
        ((hx2 k).sub (memLp_const _)).mul_const _
      exact hmulint _ _ h1 h2
    have : (covMat tr n *ᵥ d) j = ∫ z, (z.1 j - tr.mean n j) * ∑ k, (z.1 k - tr.mean n k) * d k ∂(Q n) := by
      simp_rw [Finset.mul_sum]
      rw [integral_finset_sum _ hint]
      simp only [Matrix.mulVec, dotProduct, hcov]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [← integral_mul_const]
      exact integral_congr_ae (Filter.Eventually.of_forall fun z => by ring)
    rw [this, Pi.zero_apply]
    have : (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1 j - tr.mean n j) * ∑ k, (z.1 k - tr.mean n k) * d k)
        =ᵐ[Q n] fun _ => 0 := by
      filter_upwards [hcen] with z hz; simp [hz]
    rw [integral_congr_ae this]; simp
  have hd0 : d = 0 := Matrix.eq_zero_of_mulVec_eq_zero (hCP.cov_nonsing n) hcovd
  refine ⟨?_, ?_⟩
  · obtain ⟨z, hz⟩ := hae.exists
    have : ∑ j, z.1 j * d j = 0 := by simp [hd0]
    rw [this] at hz; linarith
  · funext j
    have := congr_fun hd0 j
    simp only [hd, Pi.zero_apply] at this
    linarith



/-! ## D. Core reduction lemma -/

lemma cont_mulVec' {m p : ℕ} (M : Matrix (Fin m) (Fin p) ℝ) :
    Continuous (fun z : Fin p → ℝ => M *ᵥ z) := by
  refine continuous_pi fun i => ?_
  simp only [Matrix.mulVec, dotProduct]
  fun_prop

lemma measurable_fgWVec {k : ℕ} : Measurable (fun W : Fin k → ℝ => fgWVec W) := by
  refine measurable_pi_iff.mpr fun a => ?_
  refine Fin.cases ?_ (fun i => ?_) a
  · simp only [fgWVec, Fin.cons_zero]; exact measurable_const
  · simp only [fgWVec, Fin.cons_succ]; exact measurable_pi_apply i

lemma int_trip {α β γ : Type*} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {ν : Measure β} {κ : Measure γ} [SFinite μ] [SFinite ν] [SFinite κ]
    (f : α → ℝ) (g : β → ℝ) (k : γ → ℝ) :
    ∫ q, f q.1 * (g q.2.1 * k q.2.2) ∂(μ.prod (ν.prod κ))
      = (∫ x, f x ∂μ) * ((∫ y, g y ∂ν) * ∫ z, k z ∂κ) := by
  rw [integral_prod_mul f (fun r : β × γ => g r.1 * k r.2), integral_prod_mul g k]

lemma integrable_trip {α β γ : Type*} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {ν : Measure β} {κ : Measure γ} [SFinite μ] [SFinite ν] [SFinite κ]
    {f : α → ℝ} {g : β → ℝ} {k : γ → ℝ}
    (hf : Integrable f μ) (hg : Integrable g ν) (hk : Integrable k κ) :
    Integrable (fun q : α × (β × γ) => f q.1 * (g q.2.1 * k q.2.2)) (μ.prod (ν.prod κ)) :=
  hf.mul_prod (hg.mul_prod hk)

/-- `E[(ξ(s) + η(z)) (h(s) + τ e)]` over the product `μ ⊗ (ν ⊗ κ)`. -/
lemma int_cross {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} {κ : Measure ℝ} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] [IsProbabilityMeasure κ]
    (ξ h : α → ℝ) (η : β → ℝ) (τ : ℝ)
    (hξ : Integrable ξ μ) (hh : Integrable h μ) (hξh : Integrable (fun s => ξ s * h s) μ)
    (hη : Integrable η ν) (he : Integrable (fun e : ℝ => e) κ) :
    ∫ q : α × (β × ℝ), (ξ q.1 + η q.2.1) * (h q.1 + τ * q.2.2) ∂(μ.prod (ν.prod κ))
      = (∫ s, ξ s * h s ∂μ) + (∫ z, η z ∂ν) * (∫ s, h s ∂μ)
        + τ * ((∫ s, ξ s ∂μ) * ∫ e, e ∂κ) + τ * ((∫ z, η z ∂ν) * ∫ e, e ∂κ) := by
  have e1 := int_trip (μ := μ) (ν := ν) (κ := κ) (fun s => ξ s * h s) (fun _ => (1 : ℝ)) (fun _ => (1 : ℝ))
  have e2 := int_trip (μ := μ) (ν := ν) (κ := κ) h η (fun _ => (1 : ℝ))
  have e3 := int_trip (μ := μ) (ν := ν) (κ := κ) ξ (fun _ => (1 : ℝ)) (fun e : ℝ => e)
  have e4 := int_trip (μ := μ) (ν := ν) (κ := κ) (fun _ => (1 : ℝ)) η (fun e : ℝ => e)
  have i1 := integrable_trip (μ := μ) (ν := ν) (κ := κ) hξh (integrable_const (1 : ℝ)) (integrable_const (1 : ℝ))
  have i2 := integrable_trip (μ := μ) (ν := ν) (κ := κ) hh hη (integrable_const (1 : ℝ))
  have i3 := integrable_trip (μ := μ) (ν := ν) (κ := κ) hξ (integrable_const (1 : ℝ)) he
  have i4 := integrable_trip (μ := μ) (ν := ν) (κ := κ) (integrable_const (1 : ℝ)) hη he
  have hexp : ∀ q : α × (β × ℝ), (ξ q.1 + η q.2.1) * (h q.1 + τ * q.2.2)
      = (ξ q.1 * h q.1) * ((1 : ℝ) * (1 : ℝ)) + h q.1 * (η q.2.1 * (1 : ℝ))
        + τ * (ξ q.1 * ((1 : ℝ) * q.2.2)) + τ * ((1 : ℝ) * (η q.2.1 * q.2.2)) := by
    intro q; ring
  simp_rw [hexp]
  have I12 : Integrable (fun q : α × (β × ℝ) =>
      (ξ q.1 * h q.1) * ((1 : ℝ) * (1 : ℝ)) + h q.1 * (η q.2.1 * (1 : ℝ)))
      (μ.prod (ν.prod κ)) := i1.add i2
  have I3 : Integrable (fun q : α × (β × ℝ) => τ * (ξ q.1 * ((1 : ℝ) * q.2.2)))
      (μ.prod (ν.prod κ)) := i3.const_mul τ
  have I4 : Integrable (fun q : α × (β × ℝ) => τ * ((1 : ℝ) * (η q.2.1 * q.2.2)))
      (μ.prod (ν.prod κ)) := i4.const_mul τ
  have I123 : Integrable (fun q : α × (β × ℝ) =>
      (ξ q.1 * h q.1) * ((1 : ℝ) * (1 : ℝ)) + h q.1 * (η q.2.1 * (1 : ℝ))
        + τ * (ξ q.1 * ((1 : ℝ) * q.2.2))) (μ.prod (ν.prod κ)) := I12.add I3
  rw [integral_add I123 I4, integral_add I12 I3, integral_add i1 i2,
    integral_const_mul, integral_const_mul, e1, e2, e3, e4]
  simp only [integral_const, smul_eq_mul, measureReal_univ_eq_one, one_mul, mul_one]
  ring

/-- `E[(h(s) + τ e)²]` over the product. -/
lemma int_sq_resid {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} {κ : Measure ℝ} [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν] [IsProbabilityMeasure κ]
    (h : α → ℝ) (τ : ℝ) (hh : Integrable h μ) (hh2 : Integrable (fun s => h s ^ 2) μ)
    (he : Integrable (fun e : ℝ => e) κ) (he2 : Integrable (fun e : ℝ => e ^ 2) κ)
    (he0 : ∫ e, e ∂κ = 0) (he1 : ∫ e, e ^ 2 ∂κ = 1) :
    ∫ q : α × (β × ℝ), (h q.1 + τ * q.2.2) ^ 2 ∂(μ.prod (ν.prod κ))
      = (∫ s, h s ^ 2 ∂μ) + τ ^ 2 := by
  have e1 := int_trip (μ := μ) (ν := ν) (κ := κ) (fun s => h s ^ 2) (fun _ => (1 : ℝ)) (fun _ => (1 : ℝ))
  have e2 := int_trip (μ := μ) (ν := ν) (κ := κ) h (fun _ => (1 : ℝ)) (fun e : ℝ => e)
  have e3 := int_trip (μ := μ) (ν := ν) (κ := κ) (fun _ => (1 : ℝ)) (fun _ => (1 : ℝ)) (fun e : ℝ => e ^ 2)
  have i1 := integrable_trip (μ := μ) (ν := ν) (κ := κ) hh2 (integrable_const (1 : ℝ)) (integrable_const (1 : ℝ))
  have i2 := integrable_trip (μ := μ) (ν := ν) (κ := κ) hh (integrable_const (1 : ℝ)) he
  have i3 := integrable_trip (μ := μ) (ν := ν) (κ := κ) (integrable_const (1 : ℝ)) (integrable_const (1 : ℝ)) he2
  have hexp : ∀ q : α × (β × ℝ), (h q.1 + τ * q.2.2) ^ 2
      = h q.1 ^ 2 * ((1 : ℝ) * (1 : ℝ)) + (2 * τ) * (h q.1 * ((1 : ℝ) * q.2.2))
        + τ ^ 2 * ((1 : ℝ) * ((1 : ℝ) * q.2.2 ^ 2)) := by
    intro q; ring
  simp_rw [hexp]
  have I2' : Integrable (fun q : α × (β × ℝ) => (2 * τ) * (h q.1 * ((1 : ℝ) * q.2.2)))
      (μ.prod (ν.prod κ)) := i2.const_mul (2 * τ)
  have I3' : Integrable (fun q : α × (β × ℝ) => τ ^ 2 * ((1 : ℝ) * ((1 : ℝ) * q.2.2 ^ 2)))
      (μ.prod (ν.prod κ)) := i3.const_mul (τ ^ 2)
  have I12 : Integrable (fun q : α × (β × ℝ) =>
      h q.1 ^ 2 * ((1 : ℝ) * (1 : ℝ)) + (2 * τ) * (h q.1 * ((1 : ℝ) * q.2.2)))
      (μ.prod (ν.prod κ)) := i1.add I2'
  rw [integral_add I12 I3', integral_add i1 I2', integral_const_mul, integral_const_mul, e1, e2, e3]
  simp only [integral_const, smul_eq_mul, measureReal_univ_eq_one, one_mul, mul_one, he0, he1]
  ring


/-! ## E. The core reduction (one `n`) -/

set_option maxHeartbeats 4000000 in
theorem core_reduction (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (hCP : CandidateProjection tr Q P) (n : ℕ)
    {K k m : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ]
    (Wf : Fin K → (Fin k → ℝ)) (A h : Fin K → ℝ)
    (B : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ) (T : Matrix (Fin m) (Fin (tr.p n)) ℝ)
    (d β0 : Fin (tr.p n) → ℝ) (τ α0 : ℝ) (hτ : 0 < τ)
    (hQ : Q n = (μ.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map fun q =>
        let x := Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1
        (x, A q.1 + d ⬝ᵥ x + τ * q.2.2))
    (hA : ∀ s (z : Fin m → ℝ),
      A s - h s = α0 + ∑ j, (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j * β0 j)
    (horth : ∀ a : Fin (k + 1), ∫ s, fgWVec (Wf s) a * h s ∂μ = 0) :
    tr.σ n ^ 2 = (∫ s, h s ^ 2 ∂μ) + τ ^ 2 ∧
    ∃ μWV : Measure ((Fin k → ℝ) × ℝ),
      μWV = μ.map (fun s => (Wf s, h s / tr.σ n)) ∧ IsProbabilityMeasure μWV ∧
      (∀ a : Fin (k + 1), ∫ p, fgWVec p.1 a * p.2 ∂μWV = 0) ∧
      (∫ p, p.2 ^ 2 ∂μWV) + (τ / tr.σ n) ^ 2 = 1 ∧
      Q n = (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map fun q =>
        let w := fgWVec q.1.1
        let x := Bᵀ *ᵥ w + Tᵀ *ᵥ q.2.1
        let U := q.1.2 + (τ / tr.σ n) * q.2.2
        (x, tr.trueMean n x + tr.σ n * U) := by
  haveI := hCP.Q_prob n
  have hσpos := hCP.σ_pos n
  -- basic measurability and integrability
  have hWf : Measurable Wf := measurable_of_finite Wf
  have hhm : Measurable h := measurable_of_finite h
  have hAm : Measurable A := measurable_of_finite A
  have hhint : Integrable h μ := Integrable.of_finite
  have hh2int : Integrable (fun s => h s ^ 2) μ := Integrable.of_finite
  set ρ : Measure (Fin K × ((Fin m → ℝ) × ℝ)) := μ.prod ((stdGaussPi m).prod (gaussianReal 0 1))
    with hρ
  set Ψ : Fin K × ((Fin m → ℝ) × ℝ) → (Fin (tr.p n) → ℝ) × ℝ := fun q =>
    (Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1,
      A q.1 + d ⬝ᵥ (Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1) + τ * q.2.2) with hΨ
  have hxm : Measurable fun q : Fin K × ((Fin m → ℝ) × ℝ) =>
      Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1 :=
    (((cont_mulVec' Bᵀ).measurable.comp (measurable_fgWVec.comp (hWf.comp measurable_fst)))).add
      ((cont_mulVec' Tᵀ).measurable.comp (measurable_fst.comp measurable_snd))
  have hΨm : Measurable Ψ := by
    refine hxm.prodMk ?_
    have h1 : Measurable fun q : Fin K × ((Fin m → ℝ) × ℝ) =>
        d ⬝ᵥ (Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1) := (cont_dot d).measurable.comp hxm
    exact ((hAm.comp measurable_fst).add h1).add
      (measurable_const.mul (measurable_snd.comp measurable_snd))
  have hQΨ : Q n = ρ.map Ψ := hQ
  have hint : ∀ f : (Fin (tr.p n) → ℝ) × ℝ → ℝ, Continuous f →
      ∫ z, f z ∂(Q n) = ∫ q, f (Ψ q) ∂ρ := by
    intro f hf
    rw [hQΨ]
    exact integral_map hΨm.aemeasurable hf.aestronglyMeasurable
  -- the residual of the competitor predictor along the product
  have hε : ∀ q : Fin K × ((Fin m → ℝ) × ℝ),
      (Ψ q).2 - α0 - ∑ j, (Ψ q).1 j * (β0 j + d j) = h q.1 + τ * q.2.2 := by
    intro q
    have h1 := hA q.1 q.2.1
    have h2 : ∑ j, (Ψ q).1 j * (β0 j + d j)
        = ∑ j, (Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1) j * β0 j
          + d ⬝ᵥ (Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1) := by
      simp only [hΨ, mul_add, Finset.sum_add_distrib, dotProduct]
      congr 1
      exact Finset.sum_congr rfl fun j _ => by ring
    simp only [hΨ] at h2 ⊢
    rw [h2]
    linarith
  -- integrals over the product space
  have hξ : ∀ j, ∫ s, (Bᵀ *ᵥ fgWVec (Wf s)) j * h s ∂μ = 0 := by
    intro j
    have : ∀ s, (Bᵀ *ᵥ fgWVec (Wf s)) j * h s = ∑ a, B a j * (fgWVec (Wf s) a * h s) := by
      intro s
      simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply, Finset.sum_mul]
      exact Finset.sum_congr rfl fun a _ => by ring
    simp_rw [this]
    rw [integral_finset_sum _ (fun a _ => Integrable.of_finite)]
    simp [integral_const_mul, horth]
  have hh0 : ∫ s, h s ∂μ = 0 := by
    have := horth 0
    simpa [fgWVec] using this
  have hcross : ∀ j, ∫ q, (Ψ q).1 j * (h q.1 + τ * q.2.2) ∂ρ = 0 := by
    intro j
    have hη : Integrable (fun z : Fin m → ℝ => (Tᵀ *ᵥ z) j) (stdGaussPi m) :=
      stdGauss_dot_integrable (fun i => Tᵀ j i)
    have := int_cross (μ := μ) (ν := stdGaussPi m) (κ := gaussianReal 0 1)
      (fun s => (Bᵀ *ᵥ fgWVec (Wf s)) j) h (fun z => (Tᵀ *ᵥ z) j) τ
      Integrable.of_finite hhint Integrable.of_finite hη gauss1_integrable
    rw [hξ j, hh0, gauss1_integral] at this
    simpa [hΨ] using this
  have hres0 : ∫ q, (h q.1 + τ * q.2.2) ∂ρ = 0 := by
    have := int_cross (μ := μ) (ν := stdGaussPi m) (κ := gaussianReal 0 1)
      (fun _ => (1 : ℝ)) h (fun _ => (0 : ℝ)) τ
      (integrable_const _) hhint (by simpa using hhint) (integrable_const _) gauss1_integrable
    simpa [hh0, gauss1_integral] using this
  -- identify the best linear predictor
  have hcont1 : Continuous fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      z.2 - α0 - ∑ j, z.1 j * (β0 j + d j) := by fun_prop
  have hcont2 : ∀ j, Continuous fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      z.1 j * (z.2 - α0 - ∑ i, z.1 i * (β0 i + d i)) := by intro j; fun_prop
  have hb0 : ∫ z, (z.2 - α0 - ∑ j, z.1 j * (β0 j + d j)) ∂(Q n) = 0 := by
    rw [hint _ hcont1]
    simp_rw [hε]
    exact hres0
  have hb1 : ∀ j, ∫ z, z.1 j * (z.2 - α0 - ∑ i, z.1 i * (β0 i + d i)) ∂(Q n) = 0 := by
    intro j
    rw [hint _ (hcont2 j)]
    simp_rw [hε]
    exact hcross j
  obtain ⟨hα, hβ⟩ := blp_unique tr Q P hCP n α0 (fun j => β0 j + d j) hb0 hb1
  have hcr : ∀ q, candRes tr n (Ψ q) = h q.1 + τ * q.2.2 := by
    intro q
    rw [← hε q]
    simp only [candRes, TruthSeq.trueMean, hα, hβ]
    ring
  have hσ2 : tr.σ n ^ 2 = (∫ s, h s ^ 2 ∂μ) + τ ^ 2 := by
    have h1 := hCP.res_var_eq n
    have hc : Continuous fun z : (Fin (tr.p n) → ℝ) × ℝ => candRes tr n z ^ 2 := by
      unfold candRes TruthSeq.trueMean; fun_prop
    have h2 : ∫ z, candRes tr n z ^ 2 ∂(Q n) = ∫ q, (candRes tr n (Ψ q)) ^ 2 ∂ρ := hint _ hc
    rw [← h1, h2]
    simp_rw [hcr]
    exact int_sq_resid h τ hhint hh2int gauss1_integrable gauss1_integrable_sq gauss1_integral
      gauss1_integral_sq
  -- the reparametrised law
  have hGm : Measurable (fun s : Fin K => (Wf s, h s / tr.σ n)) := measurable_of_finite _
  haveI hprobWV : IsProbabilityMeasure (μ.map (fun s => (Wf s, h s / tr.σ n))) :=
    ⟨by rw [Measure.map_apply hGm MeasurableSet.univ]; simp⟩
  refine ⟨hσ2, μ.map (fun s => (Wf s, h s / tr.σ n)), rfl, hprobWV, ?_, ?_, ?_⟩
  · intro a
    have hm : Measurable fun p : (Fin k → ℝ) × ℝ => fgWVec p.1 a * p.2 :=
      ((measurable_pi_apply a).comp (measurable_fgWVec.comp measurable_fst)).mul measurable_snd
    rw [integral_map hGm.aemeasurable hm.aestronglyMeasurable]
    have : ∀ s, fgWVec (Wf s) a * (h s / tr.σ n) = (tr.σ n)⁻¹ * (fgWVec (Wf s) a * h s) := by
      intro s; field_simp
    simp only [this]
    rw [integral_const_mul, horth a, mul_zero]
  · have hm : Measurable fun p : (Fin k → ℝ) × ℝ => p.2 ^ 2 := measurable_snd.pow_const 2
    rw [integral_map hGm.aemeasurable hm.aestronglyMeasurable]
    have : ∀ s, (h s / tr.σ n) ^ 2 = (tr.σ n ^ 2)⁻¹ * h s ^ 2 := by
      intro s; field_simp
    simp only [this]
    rw [integral_const_mul, div_pow]
    have hne : tr.σ n ^ 2 ≠ 0 := by positivity
    field_simp
    linarith [hσ2]
  · have hFm : Measurable (fun q : ((Fin k → ℝ) × ℝ) × ((Fin m → ℝ) × ℝ) =>
        ((Bᵀ *ᵥ fgWVec q.1.1 + Tᵀ *ᵥ q.2.1),
          tr.trueMean n (Bᵀ *ᵥ fgWVec q.1.1 + Tᵀ *ᵥ q.2.1) +
            tr.σ n * (q.1.2 + (τ / tr.σ n) * q.2.2))) := by
      have hx : Measurable fun q : ((Fin k → ℝ) × ℝ) × ((Fin m → ℝ) × ℝ) =>
          Bᵀ *ᵥ fgWVec q.1.1 + Tᵀ *ᵥ q.2.1 :=
        ((cont_mulVec' Bᵀ).measurable.comp
          (measurable_fgWVec.comp (measurable_fst.comp measurable_fst))).add
          ((cont_mulVec' Tᵀ).measurable.comp (measurable_fst.comp measurable_snd))
      refine hx.prodMk ?_
      have hmean : Measurable (tr.trueMean n) := by unfold TruthSeq.trueMean; fun_prop
      exact (hmean.comp hx).add (measurable_const.mul
        ((measurable_snd.comp measurable_fst).add (measurable_const.mul
          (measurable_snd.comp measurable_snd))))
    have hGid : (μ.map (fun s => (Wf s, h s / tr.σ n))).prod
        (((stdGaussPi m).prod (gaussianReal 0 1)).map id)
        = (μ.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map
          (Prod.map (fun s => (Wf s, h s / tr.σ n)) id) :=
      Measure.map_prod_map _ _ hGm measurable_id
    rw [Measure.map_id] at hGid
    rw [hGid, Measure.map_map hFm (hGm.prodMap measurable_id), hQΨ]
    congr 1
    funext q
    rcases q with ⟨s, z, e⟩
    refine Prod.ext rfl ?_
    have hmul : tr.σ n * (h s / tr.σ n + τ / tr.σ n * e) = h s + τ * e := by field_simp
    have hAs := hA s z
    simp only [Function.comp, Prod.map, id, hΨ]
    rw [hmul]
    unfold TruthSeq.trueMean
    rw [hα, hβ]
    simp only [dotProduct, mul_add, Finset.sum_add_distrib] at hAs ⊢
    have : ∑ j, (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j * d j
        = ∑ j, d j * (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j :=
      Finset.sum_congr rfl fun j _ => by ring
    rw [this]
    linarith


/-! ## F. Finite-level helpers -/

lemma integral_fin {K : ℕ} (μ : Measure (Fin K)) [IsFiniteMeasure μ] (f : Fin K → ℝ) :
    ∫ s, f s ∂μ = ∑ s, μ.real {s} * f s := by
  rw [integral_fintype (Integrable.of_finite : Integrable f μ)]
  simp [smul_eq_mul]

lemma sum_weights {K : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ] :
    ∑ s, μ.real {s} = 1 := by
  have := integral_fin μ (fun _ => (1 : ℝ))
  simpa using this.symm

lemma var_le_of_orth {K : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ]
    (u ℓ h : Fin K → ℝ) (hh : ∀ s, h s = u s - ℓ s) (c : ℝ)
    (horth : ∫ s, h s * (ℓ s - c) ∂μ = 0) :
    ∫ s, h s ^ 2 ∂μ ≤ ∫ s, (u s - c) ^ 2 ∂μ := by
  have hexp : ∀ s, (u s - c) ^ 2 = h s ^ 2 + 2 * (h s * (ℓ s - c)) + (ℓ s - c) ^ 2 := by
    intro s
    have : u s - c = h s + (ℓ s - c) := by rw [hh s]; ring
    rw [this]; ring
  simp_rw [hexp]
  rw [integral_add (Integrable.of_finite) Integrable.of_finite, integral_add Integrable.of_finite
    Integrable.of_finite, integral_const_mul, horth]
  have : 0 ≤ ∫ s, (ℓ s - c) ^ 2 ∂μ := integral_nonneg fun s => sq_nonneg _
  simp only [mul_zero, add_zero]
  linarith

lemma sq_integral_le {K : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ] (u : Fin K → ℝ)
    (c R : ℝ) (hR : ∀ s, 0 < μ.real {s} → |u s - c| ≤ R) :
    ∫ s, (u s - c) ^ 2 ∂μ ≤ R ^ 2 := by
  rw [integral_fin]
  calc ∑ s, μ.real {s} * (u s - c) ^ 2 ≤ ∑ s, μ.real {s} * R ^ 2 := by
        refine Finset.sum_le_sum fun s _ => ?_
        rcases (measureReal_nonneg (μ := μ) (s := {s})).eq_or_lt with h0 | hpos
        · simp [← h0]
        · exact mul_le_mul_of_nonneg_left (by
            have := hR s hpos
            nlinarith [abs_nonneg (u s - c), sq_abs (u s - c)]) hpos.le
    _ = R ^ 2 := by rw [← Finset.sum_mul, sum_weights, one_mul]

lemma single_le_integral_sq {K : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ]
    (h : Fin K → ℝ) (s : Fin K) : μ.real {s} * h s ^ 2 ≤ ∫ s, h s ^ 2 ∂μ := by
  rw [integral_fin]
  exact Finset.single_le_sum (f := fun s => μ.real {s} * h s ^ 2)
    (fun s _ => mul_nonneg measureReal_nonneg (sq_nonneg _)) (Finset.mem_univ s)

lemma lambdaMin_ge_two (M : Matrix (Fin 2) (Fin 2) ℝ) (μ s : ℝ)
    (h00 : M 0 0 = 1) (h01 : M 0 1 = μ) (h10 : M 1 0 = μ) (h11 : M 1 1 = s)
    (hs : s ≤ 1) (hV : 0 < s - μ ^ 2) : (s - μ ^ 2) / 2 ≤ lambdaMin M := by
  unfold lambdaMin
  haveI : Nonempty {w : Fin 2 → ℝ // w ≠ 0} := ⟨⟨![1, 0], by simp [Function.ne_iff]⟩⟩
  refine le_ciInf fun w => ?_
  obtain ⟨w, hw⟩ := w
  have hww : 0 < w ⬝ᵥ w := by
    simp only [dotProduct, Fin.sum_univ_two]
    by_contra hcon
    apply hw
    have h0 : w 0 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
    have h1 : w 1 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
    funext i; fin_cases i <;> simp [h0, h1]
  show (s - μ ^ 2) / 2 ≤ (w ⬝ᵥ M *ᵥ w) / (w ⬝ᵥ w)
  rw [le_div_iff₀ hww]
  simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_two, h00, h01, h10, h11]
  set V := s - μ ^ 2 with hVdef
  have hc1 : 0 < 1 - V / 2 := by nlinarith [sq_nonneg μ]
  have hD : 0 ≤ (1 - V / 2) * (s - V / 2) - μ ^ 2 := by
    have : (1 - V / 2) * (s - V / 2) - μ ^ 2 = (V / 2) * (1 - s + V / 2) := by
      rw [hVdef]; ring
    rw [this]; apply mul_nonneg (by linarith) (by rw [hVdef]; nlinarith [sq_nonneg μ])
  have key : (1 - V / 2) * ((1 - V / 2) * w 0 ^ 2 + 2 * μ * w 0 * w 1 + (s - V / 2) * w 1 ^ 2)
      = ((1 - V / 2) * w 0 + μ * w 1) ^ 2 + ((1 - V / 2) * (s - V / 2) - μ ^ 2) * w 1 ^ 2 := by ring
  have hE : 0 ≤ (1 - V / 2) * w 0 ^ 2 + 2 * μ * w 0 * w 1 + (s - V / 2) * w 1 ^ 2 := by
    have : 0 ≤ (1 - V / 2) * ((1 - V / 2) * w 0 ^ 2 + 2 * μ * w 0 * w 1 + (s - V / 2) * w 1 ^ 2) := by
      rw [key]; positivity
    exact (mul_nonneg_iff_of_pos_left hc1).mp this
  nlinarith [hE]


lemma real_pos_iff {K : ℕ} (μ : Measure (Fin K)) [IsFiniteMeasure μ] (s : Fin K) :
    0 < μ.real {s} ↔ 0 < μ {s} := by
  simp only [Measure.real]
  rw [ENNReal.toReal_pos_iff]
  exact ⟨fun h => h.1, fun h => ⟨h, measure_lt_top _ _⟩⟩

lemma ae_pos_singleton {K : ℕ} (μ : Measure (Fin K)) : ∀ᵐ l ∂μ, 0 < μ {l} := by
  rw [ae_iff]
  have : {l : Fin K | ¬ 0 < μ {l}} ⊆ ⋃ l ∈ {l : Fin K | ¬ 0 < μ {l}}, ({l} : Set (Fin K)) :=
    fun l hl => Set.mem_biUnion hl rfl
  refine measure_mono_null this ?_
  rw [measure_biUnion_null_iff (Set.toFinite _).countable]
  intro l hl
  simpa using hl

lemma levels_midpoint {K : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ] (c : Fin K → ℝ) (R : ℝ)
    (hosc : ∀ l₁ l₂, 0 < μ {l₁} → 0 < μ {l₂} → c l₁ - c l₂ ≤ R) :
    ∃ m : ℝ, ∀ s, 0 < μ.real {s} → |c s - m| ≤ R / 2 := by
  classical
  have hex : ∃ s, 0 < μ.real {s} := by
    by_contra hcon
    push_neg at hcon
    have := sum_weights μ
    have h0 : ∑ s, μ.real {s} ≤ 0 := Finset.sum_nonpos fun s _ => hcon s
    linarith
  obtain ⟨s0, hs0⟩ := hex
  set Pset : Finset (Fin K) := Finset.univ.filter fun s => 0 < μ {s} with hPset
  have hne : Pset.Nonempty := ⟨s0, by simp [hPset, ← real_pos_iff μ s0, hs0]⟩
  obtain ⟨a, haP, hamax⟩ := Finset.exists_max_image Pset c hne
  obtain ⟨b, hbP, hbmin⟩ := Finset.exists_min_image Pset c hne
  have haPos : 0 < μ {a} := by simpa [hPset] using haP
  have hbPos : 0 < μ {b} := by simpa [hPset] using hbP
  have hab := hosc a b haPos hbPos
  refine ⟨(c a + c b) / 2, fun s hs => ?_⟩
  have hsP : s ∈ Pset := by simp [hPset, ← real_pos_iff μ s, hs]
  have h1 := hamax s hsP
  have h2 := hbmin s hsP
  rw [abs_le]; constructor <;> linarith

lemma abs_sub_mean_le {K : ℕ} (μ : Measure (Fin K)) [IsProbabilityMeasure μ] (c : Fin K → ℝ) (R : ℝ)
    (hosc : ∀ l₁ l₂, 0 < μ {l₁} → 0 < μ {l₂} → c l₁ - c l₂ ≤ R) (l : Fin K) (hl : 0 < μ {l}) :
    |c l - ∫ s, c s ∂μ| ≤ R := by
  have hE : c l - ∫ s, c s ∂μ = ∑ s, μ.real {s} * (c l - c s) := by
    rw [integral_fin]
    have : ∑ s, μ.real {s} * (c l - c s) = c l * (∑ s, μ.real {s}) - ∑ s, μ.real {s} * c s := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun s _ => by ring
    rw [this, sum_weights]; ring
  rw [hE, abs_le]
  have hsum := sum_weights μ
  constructor
  · -- lower bound
    have : ∑ s, μ.real {s} * (-R) ≤ ∑ s, μ.real {s} * (c l - c s) := by
      refine Finset.sum_le_sum fun s _ => ?_
      rcases (measureReal_nonneg (μ := μ) (s := {s})).eq_or_lt with h0 | hpos
      · simp [← h0]
      · have := hosc s l ((real_pos_iff μ s).mp hpos) hl
        exact mul_le_mul_of_nonneg_left (by linarith) hpos.le
    rw [← Finset.sum_mul, hsum] at this
    linarith
  · have : ∑ s, μ.real {s} * (c l - c s) ≤ ∑ s, μ.real {s} * R := by
      refine Finset.sum_le_sum fun s _ => ?_
      rcases (measureReal_nonneg (μ := μ) (s := {s})).eq_or_lt with h0 | hpos
      · simp [← h0]
      · have := hosc l s hl ((real_pos_iff μ s).mp hpos)
        exact mul_le_mul_of_nonneg_left this hpos.le
    rw [← Finset.sum_mul, hsum] at this
    linarith


/-! ## G. Proposition 5.1(c): `(FG-H) ⇒ (FG)` -/

/-- Constant `a₀' = (1 + C₀²/4)^{-1/2}` of Proposition 5.1(b),(c). -/
def fgA0 (C0 : ℝ) : ℝ := (1 + C0 ^ 2 / 4) ^ (-(1 : ℝ) / 2)

lemma fgA0_pos (C0 : ℝ) : 0 < fgA0 C0 := Real.rpow_pos_of_pos (by positivity) _

lemma fgA0_le_one (C0 : ℝ) : fgA0 C0 ≤ 1 :=
  Real.rpow_le_one_of_one_le_of_nonpos (by nlinarith [sq_nonneg C0]) (by norm_num)

lemma fgA0_le (C0 τ σ : ℝ) (hτ : 0 < τ) (hσ : 0 < σ) (h : σ ^ 2 ≤ τ ^ 2 * (1 + C0 ^ 2 / 4)) :
    fgA0 C0 ≤ τ / σ := by
  have hX : 0 < 1 + C0 ^ 2 / 4 := by positivity
  have e : fgA0 C0 = (Real.sqrt (1 + C0 ^ 2 / 4))⁻¹ := by
    unfold fgA0
    rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg hX.le, Real.sqrt_eq_rpow]
  rw [e, inv_eq_one_div, div_le_div_iff₀ (Real.sqrt_pos.mpr hX) hσ]
  have hs := Real.sq_sqrt hX.le
  have hs0 := Real.sqrt_pos.mpr hX
  by_contra hlt
  push_neg at hlt
  have : (τ * Real.sqrt (1 + C0 ^ 2 / 4)) * (τ * Real.sqrt (1 + C0 ^ 2 / 4)) < σ * σ :=
    mul_self_lt_mul_self (by positivity) (by linarith)
  nlinarith

lemma measurableSet_fgBound (k : ℕ) (C0 : ℝ) :
    MeasurableSet {p : (Fin k → ℝ) × ℝ | (∑ j : Fin k, p.1 j ^ 2) ≤ C0 ^ 2 ∧ |p.2| ≤ C0} := by
  refine (measurableSet_le ?_ measurable_const).inter (measurableSet_le ?_ measurable_const)
  · exact Finset.measurable_sum _ (fun j _ => ((measurable_pi_apply j).comp measurable_fst).pow_const 2)
  · exact (continuous_abs.measurable : Measurable (fun x : ℝ => |x|)).comp measurable_snd

lemma lambdaMin_one_ge (M : Matrix (Fin (0 + 1)) (Fin (0 + 1)) ℝ) (hM : M 0 0 = 1) :
    1 ≤ lambdaMin M := by
  unfold lambdaMin
  haveI : Nonempty {w : Fin (0 + 1) → ℝ // w ≠ 0} := ⟨⟨fun _ => 1, by simp [Function.ne_iff]⟩⟩
  refine le_ciInf fun w => ?_
  obtain ⟨w, hw⟩ := w
  have hw0 : w 0 ≠ 0 := by
    intro h; apply hw; funext i
    have : i = 0 := by fin_cases i; rfl
    simp [this, h]
  show 1 ≤ (w ⬝ᵥ M *ᵥ w) / (w ⬝ᵥ w)
  have e1 : w ⬝ᵥ M *ᵥ w = w 0 * w 0 := by
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_succ, hM]
  have e2 : w ⬝ᵥ w = w 0 * w 0 := by simp [dotProduct, Fin.sum_univ_succ]
  rw [e1, e2, div_self (mul_self_ne_zero.mpr hw0)]

set_option maxHeartbeats 4000000 in
theorem fgh_implies_fg {C0 : ℝ} (hC0 : 0 ≤ C0) (kH : ℕ) (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n)))
    (hCP : CandidateProjection tr Q P) (hFGH : FamilyFGH tr Q kH C0) :
    FamilyFG tr Q 0 C0 1 (fgA0 C0) := by
  refine ⟨hC0, one_pos, fgA0_pos C0, fgA0_le_one C0, ?_⟩
  intro n _
  obtain ⟨mn, Ln, μH, c, d, τ, hLdet, hprob, hτ, hosc, hQ⟩ := hFGH n
  haveI := hprob
  have hσpos := hCP.σ_pos n
  -- data for the core reduction
  obtain ⟨Ec, hEc⟩ : ∃ Ec : ℝ, Ec = ∫ l, c l ∂μH := ⟨_, rfl⟩
  obtain ⟨h, hh⟩ : ∃ h : Fin kH → ℝ, h = fun l => c l - Ec := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : Matrix (Fin (0 + 1)) (Fin (tr.p n)) ℝ, B = Matrix.of fun _ j => mn j :=
    ⟨_, rfl⟩
  obtain ⟨T, hT⟩ : ∃ T : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ, T = Lnᵀ := ⟨_, rfl⟩
  obtain ⟨Wf, hWf⟩ : ∃ Wf : Fin kH → (Fin 0 → ℝ), Wf = fun _ => fun i => i.elim0 := ⟨_, rfl⟩
  have hw0 : ∀ s, fgWVec (Wf s) 0 = 1 := fun s => by simp [fgWVec]
  have hBw : ∀ s, Bᵀ *ᵥ fgWVec (Wf s) = mn := by
    intro s; funext j
    simp [Matrix.mulVec, dotProduct, hB, hw0]
  have hTz : ∀ z : Fin (tr.p n) → ℝ, Tᵀ *ᵥ z = Ln *ᵥ z := by intro z; simp [hT]
  have hQ' : Q n = (μH.prod ((stdGaussPi (tr.p n)).prod (gaussianReal 0 1))).map fun q =>
        let x := Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1
        (x, c q.1 + d ⬝ᵥ x + τ * q.2.2) := by
    rw [hQ]
    congr 1
    funext q
    simp only [hBw, hTz]
  have hA : ∀ s (z : Fin (tr.p n) → ℝ),
      c s - h s = Ec + ∑ j, (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j * (0 : Fin (tr.p n) → ℝ) j := by
    intro s z; simp [hh]
  have hh0 : ∫ s, h s ∂μH = 0 := by
    rw [hh]
    simp only
    rw [integral_sub Integrable.of_finite (integrable_const _)]
    simp [hEc]
  have horth : ∀ a : Fin (0 + 1), ∫ s, fgWVec (Wf s) a * h s ∂μH = 0 := by
    intro a
    have ha : a = 0 := by fin_cases a; rfl
    subst ha
    simp only [hw0, one_mul]
    exact hh0
  obtain ⟨hσ2, μWV, hμWV, hprobWV, horthWV, hsecond, hQrep⟩ :=
    core_reduction tr Q P hCP n μH Wf c h B T d (0 : Fin (tr.p n) → ℝ) τ Ec hτ hQ' hA horth
  haveI := hprobWV
  -- variance bound
  obtain ⟨m, hm⟩ := levels_midpoint μH c (C0 * τ) hosc
  have hvar : ∫ s, h s ^ 2 ∂μH ≤ (C0 * τ / 2) ^ 2 := by
    have h1 := var_le_of_orth μH c (fun _ => Ec) h (fun s => by rw [hh]) m (by
      rw [integral_mul_const, hh0]; ring)
    have h2 := sq_integral_le μH c m (C0 * τ / 2) hm
    exact h1.trans h2
  have hint0 : 0 ≤ ∫ s, h s ^ 2 ∂μH := integral_nonneg fun s => sq_nonneg _
  have hσ2le : tr.σ n ^ 2 ≤ τ ^ 2 * (1 + C0 ^ 2 / 4) := by
    rw [hσ2]; nlinarith [hvar]
  have hτσ : τ ≤ tr.σ n := by
    by_contra hlt
    push_neg at hlt
    nlinarith [mul_self_lt_mul_self hσpos.le hlt, hσ2, hint0]
  have hGm : Measurable (fun s : Fin kH => (Wf s, h s / tr.σ n)) := measurable_of_finite _
  have hae : ∀ᵐ p ∂μWV, (∑ j : Fin 0, p.1 j ^ 2) ≤ C0 ^ 2 ∧ |p.2| ≤ C0 := by
    rw [hμWV, ae_map_iff hGm.aemeasurable (measurableSet_fgBound 0 _)]
    filter_upwards [ae_pos_singleton μH] with l hl
    refine ⟨by simp; positivity, ?_⟩
    have habs := abs_sub_mean_le μH c (C0 * τ) hosc l hl
    rw [← hEc] at habs
    show |h l / tr.σ n| ≤ C0
    rw [abs_div, abs_of_pos hσpos, div_le_iff₀ hσpos, hh]
    nlinarith [mul_le_mul_of_nonneg_left hτσ hC0]
  have hlam : (1 : ℝ) ≤ lambdaMin (fgWWMat μWV) := by
    apply lambdaMin_one_ge
    simp only [fgWWMat, Matrix.of_apply]
    simp [fgWVec]
  exact ⟨μWV, tr.p n, B, T, τ / tr.σ n, hprobWV, hae, hlam,
    fgA0_le C0 τ (tr.σ n) hτ hσpos hσ2le, horthWV, hsecond, hQrep⟩


/-! ## I. Proposition 5.1(b): `(FG-0) ⇒ (FG)` -/

/-- `C₀' = max{1, C₀ / (2 √π_min)}` of Proposition 5.1(b). -/
def fg0C0 (πm1 π0 π1 C0 : ℝ) : ℝ := max 1 (C0 / (2 * Real.sqrt (min πm1 (min π0 π1))))

/-- `Var(W)` of `W ∈ {-1, 0, 1}` under `(π₋₁, π₀, π₁)`. -/
def fg0VarW (πm1 π1 : ℝ) : ℝ := (πm1 + π1) - (π1 - πm1) ^ 2

/-- `c₀' = Var(W) / 2` of Proposition 5.1(b). -/
def fg0c0 (πm1 π1 : ℝ) : ℝ := fg0VarW πm1 π1 / 2

lemma fg0VarW_pos {πm1 π0 π1 : ℝ} (h1 : 0 < πm1) (h2 : 0 < π0) (h3 : 0 < π1)
    (hs : πm1 + π0 + π1 = 1) : 0 < fg0VarW πm1 π1 := by
  have : fg0VarW πm1 π1 = (πm1 + π1) * π0 + 4 * πm1 * π1 := by
    have h0 : π0 = 1 - πm1 - π1 := by linarith
    subst h0; unfold fg0VarW; ring
  rw [this]; positivity

lemma fg0Code_0 : fg0Code 0 = -1 := rfl
lemma fg0Code_1 : fg0Code 1 = 0 := rfl
lemma fg0Code_2 : fg0Code 2 = 1 := rfl

lemma measurable_Uq {p : ℕ} (L : Matrix (Fin p) (Fin p) ℝ) (d : Fin p → ℝ) (τ : ℝ) (j0 : Fin p) :
    Measurable (fun q : (Fin p → ℝ) × ℝ =>
      fun j => if j = j0 then d ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j) := by
  refine measurable_pi_iff.mpr fun j => ?_
  by_cases hj : j = j0
  · simp only [hj, if_true]
    have : Measurable (fun z : Fin p → ℝ => d ⬝ᵥ (L *ᵥ z)) :=
      ((cont_dot _).comp (cont_mulVec L)).measurable
    fun_prop
  · simp only [hj, if_false]
    have : Measurable (fun z : Fin p → ℝ => (L *ᵥ z) j) :=
      (measurable_pi_apply j).comp (cont_mulVec L).measurable
    exact this.comp measurable_fst

section Cell

variable {πm1 π0 π1 : ℝ}

lemma cell_isProb (h1 : 0 < πm1) (h2 : 0 < π0) (h3 : 0 < π1) (hs : πm1 + π0 + π1 = 1) :
    IsProbabilityMeasure (fg0CellLaw πm1 π0 π1) := by
  refine ⟨?_⟩
  simp only [fg0CellLaw, Measure.add_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
  rw [← ENNReal.ofReal_add h1.le h2.le, ← ENNReal.ofReal_add (by positivity) h3.le, hs,
    ENNReal.ofReal_one]

lemma cell_real0 (h1 : 0 < πm1) : (fg0CellLaw πm1 π0 π1).real {0} = πm1 := by
  simp [Measure.real, fg0CellLaw, Measure.dirac_apply' _ (measurableSet_singleton _), h1.le]

lemma cell_real1 (h2 : 0 < π0) : (fg0CellLaw πm1 π0 π1).real {1} = π0 := by
  simp [Measure.real, fg0CellLaw, Measure.dirac_apply' _ (measurableSet_singleton _), h2.le]

lemma cell_real2 (h3 : 0 < π1) : (fg0CellLaw πm1 π0 π1).real {2} = π1 := by
  simp [Measure.real, fg0CellLaw, Measure.dirac_apply' _ (measurableSet_singleton _), h3.le]

lemma cell_integral (h1 : 0 < πm1) (h2 : 0 < π0) (h3 : 0 < π1)
    (hs : πm1 + π0 + π1 = 1) (f : Fin 3 → ℝ) :
    ∫ s, f s ∂(fg0CellLaw πm1 π0 π1) = πm1 * f 0 + π0 * f 1 + π1 * f 2 := by
  haveI := cell_isProb h1 h2 h3 hs
  rw [integral_fin, Fin.sum_univ_three, cell_real0 h1, cell_real1 h2, cell_real2 h3]

end Cell

lemma abs_mul_sqrt_le {x R w πmin : ℝ} (hπ : 0 < πmin) (hw : πmin ≤ w) (hR : 0 ≤ R)
    (h : w * x ^ 2 ≤ R ^ 2) : |x| * Real.sqrt πmin ≤ R := by
  have hy : 0 ≤ |x| * Real.sqrt πmin := mul_nonneg (abs_nonneg x) (Real.sqrt_nonneg _)
  have hsq : (|x| * Real.sqrt πmin) ^ 2 ≤ R ^ 2 := by
    rw [mul_pow, sq_abs, Real.sq_sqrt hπ.le]
    nlinarith [sq_nonneg x]
  by_contra hlt
  push_neg at hlt
  nlinarith [mul_pos (sub_pos.mpr hlt) (by linarith : 0 < |x| * Real.sqrt πmin + R)]


set_option maxHeartbeats 4000000 in
theorem fg0_implies_fg {πm1 π0 π1 C0 : ℝ} (h1 : 0 < πm1) (h2 : 0 < π0) (h3 : 0 < π1)
    (hs : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0) (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n)))
    (hCP : CandidateProjection tr Q P) (hFG0 : FamilyFG0 tr Q πm1 π0 π1 C0) :
    FamilyFG tr Q 1 (fg0C0 πm1 π0 π1 C0) (fg0c0 πm1 π1) (fgA0 C0) := by
  have hVpos := fg0VarW_pos h1 h2 h3 hs
  have hmin : 0 < min πm1 (min π0 π1) := lt_min h1 (lt_min h2 h3)
  have hC0one : 1 ≤ fg0C0 πm1 π0 π1 C0 := le_max_left _ _
  refine ⟨le_trans zero_le_one hC0one, by unfold fg0c0; positivity, fgA0_pos C0, fgA0_le_one C0, ?_⟩
  intro n hn
  obtain ⟨j0, b0, b1, mm, L, hLdet, hosc, hQ⟩ := hFG0 n hn
  obtain ⟨d, τ, hτpos, hτeq, hd0, hlaw⟩ := schur_law L hLdet j0
  haveI hcellP := cell_isProb h1 h2 h3 hs
  have hσpos := hCP.σ_pos n
  have hosc' : ∀ a b, mm a - mm b ≤ C0 * τ := by
    intro a b; rw [hτeq]; exact hosc a b
  -- projection coefficients of `mm` onto `1, W`
  obtain ⟨g1, hg1⟩ : ∃ g1 : ℝ, g1 * fg0VarW πm1 π1 =
      (-πm1 * mm 0 + π1 * mm 2) - (π1 - πm1) * (πm1 * mm 0 + π0 * mm 1 + π1 * mm 2) :=
    ⟨((-πm1 * mm 0 + π1 * mm 2) - (π1 - πm1) * (πm1 * mm 0 + π0 * mm 1 + π1 * mm 2)) /
      fg0VarW πm1 π1, by field_simp⟩
  obtain ⟨g0, hg0⟩ : ∃ g0 : ℝ, g0 = (πm1 * mm 0 + π0 * mm 1 + π1 * mm 2) - g1 * (π1 - πm1) :=
    ⟨_, rfl⟩
  unfold fg0VarW at hg1
  obtain ⟨h, hh⟩ : ∃ h : Fin 3 → ℝ, h = fun s => mm s - g0 - g1 * fg0Code s := ⟨_, rfl⟩
  have hh0 : ∫ s, h s ∂(fg0CellLaw πm1 π0 π1) = 0 := by
    rw [cell_integral h1 h2 h3 hs, hh]
    simp only [fg0Code_0, fg0Code_1, fg0Code_2]
    linear_combination (-g0) * hs - hg0
  have hht : ∫ s, fg0Code s * h s ∂(fg0CellLaw πm1 π0 π1) = 0 := by
    rw [cell_integral h1 h2 h3 hs, hh]
    simp only [fg0Code_0, fg0Code_1, fg0Code_2]
    linear_combination (-1) * hg1 + (πm1 - π1) * hg0
  -- data of the core reduction
  have hcode : Measurable fg0Code := measurable_of_finite _
  have hmm : Measurable mm := measurable_of_finite _
  obtain ⟨Wf, hWf⟩ : ∃ Wf : Fin 3 → (Fin 1 → ℝ), Wf = fun s => fun _ => fg0Code s := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : Matrix (Fin (1 + 1)) (Fin (tr.p n)) ℝ, B = Matrix.of fun a j =>
      if a = 0 then (if j = j0 then 0 else b0 j) else (if j = j0 then 1 else b1 j) := ⟨_, rfl⟩
  obtain ⟨T, hT⟩ : ∃ T : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ, T = Matrix.of fun i j =>
      if j = j0 then 0 else L j i := ⟨_, rfl⟩
  have hw0 : ∀ s, fgWVec (Wf s) 0 = 1 := fun s => by simp [fgWVec, hWf]
  have hw1 : ∀ s, fgWVec (Wf s) 1 = fg0Code s := fun s => by simp [fgWVec, hWf]
  have hB0 : ∀ j, B 0 j = if j = j0 then 0 else b0 j := fun j => by simp [hB]
  have hB1 : ∀ j, B 1 j = if j = j0 then 1 else b1 j := fun j => by simp [hB]
  have hBw : ∀ s j, (Bᵀ *ᵥ fgWVec (Wf s)) j = B 0 j + B 1 j * fg0Code s := by
    intro s j
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, hw0, hw1]
  have hTz : ∀ (z : Fin (tr.p n) → ℝ) j, (Tᵀ *ᵥ z) j = if j = j0 then 0 else (L *ᵥ z) j := by
    intro z j
    by_cases hj : j = j0 <;> simp [Matrix.mulVec, dotProduct, hT, hj]
  have hxeq : ∀ s (z : Fin (tr.p n) → ℝ) j, (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j =
      if j = j0 then fg0Code s else b0 j + b1 j * fg0Code s + (L *ᵥ z) j := by
    intro s z j
    rw [Pi.add_apply, hBw, hTz, hB0, hB1]
    by_cases hj : j = j0 <;> simp [hj]
  have hdT : ∀ z : Fin (tr.p n) → ℝ, d ⬝ᵥ (Tᵀ *ᵥ z) = d ⬝ᵥ (L *ᵥ z) := by
    intro z
    unfold dotProduct
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hTz]
    by_cases hj : j = j0 <;> simp [hj, hd0]
  obtain ⟨A, hA'⟩ : ∃ A : Fin 3 → ℝ, A = fun s => mm s - d ⬝ᵥ (Bᵀ *ᵥ fgWVec (Wf s)) := ⟨_, rfl⟩
  have hQ' : Q n = ((fg0CellLaw πm1 π0 π1).prod
      ((stdGaussPi (tr.p n)).prod (gaussianReal 0 1))).map fun q =>
        let x := Bᵀ *ᵥ fgWVec (Wf q.1) + Tᵀ *ᵥ q.2.1
        (x, A q.1 + d ⬝ᵥ x + τ * q.2.2) := by
    have hΦm : Measurable (fun q : Fin 3 × (Fin (tr.p n) → ℝ) =>
        ((fun j => if j = j0 then fg0Code q.1 else b0 j + b1 j * fg0Code q.1 + q.2 j),
          mm q.1 + q.2 j0)) := by
      have hq2 : ∀ j, Measurable (fun q : Fin 3 × (Fin (tr.p n) → ℝ) => q.2 j) := fun j =>
        (measurable_pi_apply j).comp measurable_snd
      refine Measurable.prodMk (measurable_pi_iff.mpr fun j => ?_) ?_
      · by_cases hj : j = j0
        · simp only [hj, if_true]; exact hcode.comp measurable_fst
        · simp only [hj, if_false]
          exact (measurable_const.add (measurable_const.mul (hcode.comp measurable_fst))).add (hq2 j)
      · exact (hmm.comp measurable_fst).add (hq2 j0)
    have e1 : (fg0CellLaw πm1 π0 π1).prod ((stdGaussPi (tr.p n)).map (fun z => L *ᵥ z))
        = ((fg0CellLaw πm1 π0 π1).prod (stdGaussPi (tr.p n))).map
            (Prod.map id (fun z => L *ᵥ z)) := by
      rw [← Measure.map_prod_map _ _ measurable_id (cont_mulVec L).measurable, Measure.map_id]
    have hQ1 : Q n = ((fg0CellLaw πm1 π0 π1).prod
        ((stdGaussPi (tr.p n)).map (fun z => L *ᵥ z))).map
        (fun q : Fin 3 × (Fin (tr.p n) → ℝ) =>
          ((fun j => if j = j0 then fg0Code q.1 else b0 j + b1 j * fg0Code q.1 + q.2 j),
            mm q.1 + q.2 j0)) := by
      rw [hQ, e1, Measure.map_map hΦm (measurable_id.prodMap (cont_mulVec L).measurable)]
      rfl
    rw [hQ1, hlaw]
    have e2 : (fg0CellLaw πm1 π0 π1).prod
        (((stdGaussPi (tr.p n)).prod (gaussianReal 0 1)).map
          (fun q : (Fin (tr.p n) → ℝ) × ℝ =>
            fun j => if j = j0 then d ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j))
        = ((fg0CellLaw πm1 π0 π1).prod ((stdGaussPi (tr.p n)).prod (gaussianReal 0 1))).map
          (Prod.map id (fun q : (Fin (tr.p n) → ℝ) × ℝ =>
            fun j => if j = j0 then d ⬝ᵥ (L *ᵥ q.1) + τ * q.2 else (L *ᵥ q.1) j)) := by
      rw [← Measure.map_prod_map _ _ measurable_id (measurable_Uq L d τ j0), Measure.map_id]
    rw [e2, Measure.map_map hΦm (measurable_id.prodMap (measurable_Uq L d τ j0))]
    congr 1
    funext q
    rcases q with ⟨s, z, e⟩
    simp only [Function.comp, Prod.map, id]
    refine Prod.ext (funext fun j => ?_) ?_
    · by_cases hj : j = j0
      · simp [hj, hxeq]
      · simp [hj, hxeq]
    · simp only [if_true, hA', dotProduct_add, hdT]
      ring
  obtain ⟨c0, hc0⟩ : ∃ c0 : ℝ, c0 = ∑ j, d j * B 0 j := ⟨_, rfl⟩
  obtain ⟨c1, hc1⟩ : ∃ c1 : ℝ, c1 = ∑ j, d j * B 1 j := ⟨_, rfl⟩
  have hdB : ∀ s, d ⬝ᵥ (Bᵀ *ᵥ fgWVec (Wf s)) = c0 + c1 * fg0Code s := by
    intro s
    simp only [dotProduct, hBw, hc0, hc1, mul_add, Finset.sum_add_distrib, Finset.sum_mul]
    congr 1
    exact Finset.sum_congr rfl fun j _ => by ring
  have hAcore : ∀ s (z : Fin (tr.p n) → ℝ), A s - h s = (g0 - c0) +
      ∑ j, (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j *
        (Pi.single j0 (g1 - c1) : Fin (tr.p n) → ℝ) j := by
    intro s z
    have hx : ∑ j, (Bᵀ *ᵥ fgWVec (Wf s) + Tᵀ *ᵥ z) j *
        (Pi.single j0 (g1 - c1) : Fin (tr.p n) → ℝ) j = fg0Code s * (g1 - c1) := by
      simp [Pi.single_apply, hxeq]
    rw [hx]
    simp only [hA', hh]
    rw [hdB]
    ring
  have horthcore : ∀ a : Fin (1 + 1), ∫ s, fgWVec (Wf s) a * h s ∂(fg0CellLaw πm1 π0 π1) = 0 := by
    intro a
    have : a = 0 ∨ a = 1 := by fin_cases a <;> simp
    rcases this with rfl | rfl
    · simp only [hw0, one_mul]; exact hh0
    · simp only [hw1]; exact hht
  obtain ⟨hσ2, μWV, hμWV, hprobWV, horthWV, hsecond, hQrep⟩ :=
    core_reduction tr Q P hCP n (fg0CellLaw πm1 π0 π1) Wf A h B T d
      (Pi.single j0 (g1 - c1)) τ (g0 - c0) hτpos hQ' hAcore horthcore
  -- the variance bound
  obtain ⟨m, hm⟩ := levels_midpoint (fg0CellLaw πm1 π0 π1) mm (C0 * τ)
    (fun l1 l2 _ _ => hosc' l1 l2)
  have hvar : ∫ s, h s ^ 2 ∂(fg0CellLaw πm1 π0 π1) ≤ (C0 * τ / 2) ^ 2 := by
    have hhl : ∀ s, h s = mm s - (g0 + g1 * fg0Code s) := by intro s; rw [hh]; ring
    have hor : ∫ s, h s * ((g0 + g1 * fg0Code s) - m) ∂(fg0CellLaw πm1 π0 π1) = 0 := by
      have : ∀ s, h s * ((g0 + g1 * fg0Code s) - m)
          = (g0 - m) * h s + g1 * (fg0Code s * h s) := by intro s; ring
      simp_rw [this]
      rw [integral_add Integrable.of_finite Integrable.of_finite, integral_const_mul,
        integral_const_mul, hh0, hht]
      simp
    exact (var_le_of_orth _ mm (fun s => g0 + g1 * fg0Code s) h hhl m hor).trans
      (sq_integral_le _ mm m (C0 * τ / 2) hm)
  have hint0 : 0 ≤ ∫ s, h s ^ 2 ∂(fg0CellLaw πm1 π0 π1) := integral_nonneg fun s => sq_nonneg _
  have hσ2le : tr.σ n ^ 2 ≤ τ ^ 2 * (1 + C0 ^ 2 / 4) := by
    rw [hσ2]; nlinarith [hvar]
  have hτσ : τ ≤ tr.σ n := by
    by_contra hlt
    push_neg at hlt
    nlinarith [mul_self_lt_mul_self hσpos.le hlt, hσ2, hint0]
  -- pointwise bound
  have hw0' : min πm1 (min π0 π1) ≤ (fg0CellLaw πm1 π0 π1).real {0} := by
    rw [cell_real0 h1]; exact min_le_left _ _
  have hw1' : min πm1 (min π0 π1) ≤ (fg0CellLaw πm1 π0 π1).real {1} := by
    rw [cell_real1 h2]; exact (min_le_right _ _).trans (min_le_left _ _)
  have hw2' : min πm1 (min π0 π1) ≤ (fg0CellLaw πm1 π0 π1).real {2} := by
    rw [cell_real2 h3]; exact (min_le_right _ _).trans (min_le_right _ _)
  have hpt : ∀ s : Fin 3, |h s| * Real.sqrt (min πm1 (min π0 π1)) ≤ C0 * τ / 2 := by
    intro s
    have hsingle := single_le_integral_sq (fg0CellLaw πm1 π0 π1) h s
    have hR : 0 ≤ C0 * τ / 2 := by positivity
    have hw : min πm1 (min π0 π1) ≤ (fg0CellLaw πm1 π0 π1).real {s} := by
      fin_cases s
      · exact hw0'
      · exact hw1'
      · exact hw2'
    exact abs_mul_sqrt_le hmin hw hR (hsingle.trans hvar)
  have hbound : ∀ s : Fin 3, (∑ j : Fin 1, (Wf s) j ^ 2) ≤ (fg0C0 πm1 π0 π1 C0) ^ 2 ∧
      |h s / tr.σ n| ≤ fg0C0 πm1 π0 π1 C0 := by
    intro s
    constructor
    · have e : (∑ j : Fin 1, (Wf s) j ^ 2) = fg0Code s ^ 2 := by simp [hWf]
      rw [e]
      have : fg0Code s ^ 2 ≤ 1 := by
        fin_cases s <;> simp [fg0Code]
      nlinarith [hC0one]
    · rw [abs_div, abs_of_pos hσpos]
      have hsq : 0 < Real.sqrt (min πm1 (min π0 π1)) := Real.sqrt_pos.mpr hmin
      have : |h s| / tr.σ n ≤ C0 / (2 * Real.sqrt (min πm1 (min π0 π1))) := by
        rw [div_le_div_iff₀ hσpos (by positivity)]
        nlinarith [hpt s, mul_le_mul_of_nonneg_left hτσ hC0]
      exact this.trans (le_max_right _ _)
  have hGm : Measurable (fun s : Fin 3 => (Wf s, h s / tr.σ n)) := measurable_of_finite _
  have hae : ∀ᵐ p ∂μWV, (∑ j : Fin 1, p.1 j ^ 2) ≤ (fg0C0 πm1 π0 π1 C0) ^ 2 ∧
      |p.2| ≤ fg0C0 πm1 π0 π1 C0 := by
    rw [hμWV, ae_map_iff hGm.aemeasurable (measurableSet_fgBound 1 _)]
    exact Filter.Eventually.of_forall hbound
  -- the Gram matrix of `w = (1, W)`
  have hent : ∀ a b : Fin (1 + 1), fgWWMat μWV a b
      = ∫ s, fgWVec (Wf s) a * fgWVec (Wf s) b ∂(fg0CellLaw πm1 π0 π1) := by
    intro a b
    simp only [fgWWMat, Matrix.of_apply]
    rw [hμWV, integral_map hGm.aemeasurable
      (((measurable_pi_apply a).comp (measurable_fgWVec.comp measurable_fst)).mul
        ((measurable_pi_apply b).comp (measurable_fgWVec.comp measurable_fst))).aestronglyMeasurable]
  have hM00 : fgWWMat μWV 0 0 = 1 := by
    rw [hent]; simp [hw0]
  have hM01 : fgWWMat μWV 0 1 = π1 - πm1 := by
    rw [hent]; simp only [hw0, hw1, one_mul]
    rw [cell_integral h1 h2 h3 hs]; simp only [fg0Code_0, fg0Code_1, fg0Code_2]; ring
  have hM10 : fgWWMat μWV 1 0 = π1 - πm1 := by
    rw [hent]; simp only [hw0, hw1, mul_one]
    rw [cell_integral h1 h2 h3 hs]; simp only [fg0Code_0, fg0Code_1, fg0Code_2]; ring
  have hM11 : fgWWMat μWV 1 1 = πm1 + π1 := by
    rw [hent]; simp only [hw1]
    rw [cell_integral h1 h2 h3 hs]; simp only [fg0Code_0, fg0Code_1, fg0Code_2]; ring
  have hVpos' : 0 < (πm1 + π1) - (π1 - πm1) ^ 2 := by simpa [fg0VarW] using hVpos
  have hlam : fg0c0 πm1 π1 ≤ lambdaMin (fgWWMat μWV) := by
    have := lambdaMin_ge_two (fgWWMat μWV) (π1 - πm1) (πm1 + π1) hM00 hM01 hM10 hM11
      (by linarith) hVpos'
    unfold fg0c0 fg0VarW
    exact this
  exact ⟨μWV, tr.p n, B, T, τ / tr.σ n, hprobWV, hae, hlam,
    fgA0_le C0 τ (tr.σ n) hτpos hσpos hσ2le, horthWV, hsecond, hQrep⟩


end Cor2G
end SmcBvs
