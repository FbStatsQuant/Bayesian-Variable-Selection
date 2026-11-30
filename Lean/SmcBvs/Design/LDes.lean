import SmcBvs.Design.B1
import SmcBvs.Design.B2
import SmcBvs.Probability.SubExp
import SmcBvs.Assumptions.Basic

/-!
# L-DES assembled (`shared/L-DES.md` §3–§4; W3-DIST B1, B2-core, B2)

Part 1: population moments of the standardised design, `Γ` and its positive semidefiniteness (L2).
-/

set_option linter.unusedSectionVars false
noncomputable section
open MeasureTheory ProbabilityTheory Finset Matrix
open scoped ENNReal

namespace SmcBvs

section Moments

variable {p : ℕ} (Px : Measure (Fin p → ℝ)) [IsProbabilityMeasure Px]

/-- The population correlation matrix of the design law `Px` (real-parameter form of `TruthSeq.corr`). -/
def Gam : Matrix (Fin p) (Fin p) ℝ :=
  Matrix.of fun j k => (∫ x, (x j - colMean Px j) * (x k - colMean Px k) ∂Px) /
    (Real.sqrt (colVar Px j) * Real.sqrt (colVar Px k))

/-- `wᵀζ` for the standardised coordinates `ζ_j = zstd Px j`. -/
def wzs (w : Fin p → ℝ) (x : Fin p → ℝ) : ℝ := ∑ j, w j * zstd Px j x

variable {Px}

lemma memLp_zstd (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (j : Fin p) :
    MemLp (zstd Px j) 2 Px := by
  have h : MemLp (fun x : Fin p → ℝ => (Real.sqrt (colVar Px j))⁻¹ * (x j - colMean Px j)) 2 Px :=
    ((hL2 j).sub (memLp_const _)).const_mul _
  refine h.ae_eq (Filter.Eventually.of_forall fun x => ?_)
  simp [zstd, div_eq_inv_mul]

lemma integrable_coord (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (j : Fin p) :
    Integrable (fun x : Fin p → ℝ => x j) Px :=
  (hL2 j).integrable (by norm_num)

lemma integral_zstd (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (j : Fin p) :
    ∫ x, zstd Px j x ∂Px = 0 := by
  unfold zstd
  rw [integral_div, integral_sub (integrable_coord hL2 j) (integrable_const _)]
  simp [colMean]

lemma zstd_mul (j k : Fin p) (x : Fin p → ℝ) :
    zstd Px j x * zstd Px k x =
      ((x j - colMean Px j) * (x k - colMean Px k)) /
        (Real.sqrt (colVar Px j) * Real.sqrt (colVar Px k)) := by
  unfold zstd; rw [div_mul_div_comm]

lemma integral_zstd_mul (j k : Fin p) :
    ∫ x, zstd Px j x * zstd Px k x ∂Px = Gam Px j k := by
  simp_rw [zstd_mul j k]
  rw [integral_div]; rfl

lemma Gam_diag (j : Fin p) (hj : 0 < colVar Px j) : Gam Px j j = 1 := by
  rw [← integral_zstd_mul j j]
  simp_rw [← sq]
  exact integral_zstd_sq Px j hj

lemma Gam_symm : (Gam Px).transpose = Gam Px := by
  ext j k; simp [Gam, mul_comm]

lemma integrable_zstd_mul (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (j k : Fin p) :
    Integrable (fun x => zstd Px j x * zstd Px k x) Px :=
  (memLp_zstd hL2 j).integrable_mul (memLp_zstd hL2 k)

lemma integrable_zstd (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (j : Fin p) :
    Integrable (zstd Px j) Px := (memLp_zstd hL2 j).integrable (by norm_num)

lemma integral_wzs (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (w : Fin p → ℝ) :
    ∫ x, wzs Px w x ∂Px = 0 := by
  unfold wzs
  rw [integral_finsetSum _ (fun j _ => (integrable_zstd hL2 j).const_mul _)]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [integral_const_mul, integral_zstd hL2, mul_zero]

lemma wzs_sq (w : Fin p → ℝ) (x : Fin p → ℝ) :
    wzs Px w x ^ 2 = ∑ j, ∑ k, w j * w k * (zstd Px j x * zstd Px k x) := by
  unfold wzs
  rw [sq, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring

lemma integral_wzs_sq (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (w : Fin p → ℝ) : ∫ x, wzs Px w x ^ 2 ∂Px = w ⬝ᵥ Gam Px *ᵥ w := by
  simp_rw [wzs_sq]
  rw [integral_finsetSum _ (fun j _ => integrable_finsetSum _ fun k _ =>
    (integrable_zstd_mul hL2 j k).const_mul _)]
  simp only [dotProduct, mulVec]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_finsetSum _ (fun k _ => (integrable_zstd_mul hL2 j k).const_mul _), Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [integral_const_mul, integral_zstd_mul j k]
  ring

/-- **(L2)** `Γ = Gam Px` is positive semidefinite. -/
theorem Gam_posSemidef (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) :
    (Gam Px).PosSemidef := by
  rw [Matrix.posSemidef_iff_dotProduct_mulVec]
  refine ⟨?_, fun w => ?_⟩
  · rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial]; exact Gam_symm
  · have := integral_wzs_sq hL2 w
    rw [star_trivial, ← this]
    exact integral_nonneg fun x => sq_nonneg _

lemma variance_wzs (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (w : Fin p → ℝ) : variance (wzs Px w) Px = w ⬝ᵥ Gam Px *ᵥ w := by
  have hm : Measurable (wzs Px w) :=
    Finset.measurable_sum _ fun j _ => (measurable_zstd Px j).const_mul _
  rw [variance_of_integral_eq_zero hm.aemeasurable (integral_wzs hL2 w), integral_wzs_sq hL2]

end Moments


/-! ## Sub-Gaussianity on sparse supports, and the null event (L1) -/

section Null

variable {p : ℕ} {Px : Measure (Fin p → ℝ)} [IsProbabilityMeasure Px]

/-- `(SG_q)` of `B2core.md:10–12` (constant `K`, population `Var(wᵀζ) = wᵀΓw`): for every `w` with at
most `q` nonzero entries, `wᵀζ` is sub-Gaussian with variance proxy `K² wᵀΓw`. -/
def SGq (Px : Measure (Fin p → ℝ)) (K : ℝ) (q : ℕ) : Prop :=
  ∀ w : Fin p → ℝ, supSize w ≤ q → SubG (wzs Px w) Px (K ^ 2 * (w ⬝ᵥ Gam Px *ᵥ w))

lemma supSize_single (j : Fin p) : supSize (Pi.single j (1 : ℝ) : Fin p → ℝ) = 1 := by
  classical
  unfold supSize
  rw [Finset.card_eq_one]
  exact ⟨j, by ext i; by_cases h : i = j <;> simp [Pi.single_apply, h]⟩

/-- `(SG₁)` of `B1.md:9–10` is the one-coordinate case of `(SG_q)` (`Var ζ_j = 1`). -/
lemma SGq.single {K : ℝ} {q : ℕ} (h : SGq Px K q) (hq : 1 ≤ q) (j : Fin p)
    (hv : 0 < colVar Px j) : SubG (zstd Px j) Px (K ^ 2) := by
  classical
  have := h (Pi.single j 1) (by rw [supSize_single]; exact hq)
  have e1 : wzs Px (Pi.single j (1 : ℝ)) = zstd Px j := by
    funext x; simp [wzs, Pi.single_apply]
  have e2 : (Pi.single j (1 : ℝ) : Fin p → ℝ) ⬝ᵥ Gam Px *ᵥ Pi.single j (1 : ℝ) = 1 := by
    simp [Matrix.mulVec_single, Gam_diag j hv]
  rwa [e1, e2, mul_one] at this

lemma integrable_wzs (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (w : Fin p → ℝ) :
    Integrable (wzs Px w) Px :=
  integrable_finsetSum _ fun j _ => (integrable_zstd hL2 j).const_mul _

lemma integrable_wzs_sq (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (w : Fin p → ℝ) :
    Integrable (fun x => wzs Px w x ^ 2) Px := by
  simp_rw [wzs_sq]
  exact integrable_finsetSum _ fun j _ => integrable_finsetSum _ fun k _ =>
    (integrable_zstd_mul hL2 j k).const_mul _

lemma integral_shift_sq (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (a : ℝ)
    (w : Fin p → ℝ) :
    ∫ x, (a + wzs Px w x) ^ 2 ∂Px = a ^ 2 + w ⬝ᵥ Gam Px *ᵥ w := by
  have h : (fun x => (a + wzs Px w x) ^ 2) =
      fun x => a ^ 2 + (2 * a) * wzs Px w x + wzs Px w x ^ 2 := by funext x; ring
  have i1 : Integrable (fun x => a ^ 2 + (2 * a) * wzs Px w x) Px :=
    (integrable_const _).add ((integrable_wzs hL2 w).const_mul _)
  rw [h, integral_add i1 (integrable_wzs_sq hL2 w), integral_add (integrable_const _)
    ((integrable_wzs hL2 w).const_mul _), integral_const_mul, integral_wzs hL2,
    integral_wzs_sq hL2]
  simp

lemma integrable_shift_sq (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (a : ℝ)
    (w : Fin p → ℝ) : Integrable (fun x => (a + wzs Px w x) ^ 2) Px := by
  have h : (fun x => (a + wzs Px w x) ^ 2) =
      fun x => a ^ 2 + (2 * a) * wzs Px w x + wzs Px w x ^ 2 := by funext x; ring
  rw [h]
  exact ((integrable_const _).add ((integrable_wzs hL2 w).const_mul _)).add (integrable_wzs_sq hL2 w)

/-- The affine form `v ↦ a + Σ_{j∈T} u_j z_j` on `V_T = ℝ × ℝ^T`. -/
def Zv (T : Finset (Fin p)) (z : Fin p → ℝ) (v : ℝ × (T → ℝ)) : ℝ :=
  v.1 + ∑ j : T, v.2 j * z j

lemma Zv_eq (T : Finset (Fin p)) (x : Fin p → ℝ) (v : ℝ × (T → ℝ)) :
    Zv T (fun j => zstd Px j x) v = v.1 + wzs Px (padVec (Subtype.val : T → Fin p) v.2) x := by
  unfold Zv wzs
  congr 1
  exact (sum_pad Subtype.val_injective v.2 (fun j t => t * zstd Px j x) (fun j => by simp)).symm

lemma Qpop_eq (Γ : Matrix (Fin p) (Fin p) ℝ) (T : Finset (Fin p)) (v : ℝ × (T → ℝ)) :
    Qpop Γ T v = v.1 ^ 2 + padVec (Subtype.val : T → Fin p) v.2 ⬝ᵥ Γ *ᵥ
      padVec (Subtype.val : T → Fin p) v.2 := by
  unfold Qpop; rw [pad_quad Subtype.val_injective]

lemma Zv_add (T : Finset (Fin p)) (z : Fin p → ℝ) (u v : ℝ × (T → ℝ)) :
    Zv T z (u + v) = Zv T z u + Zv T z v := by
  simp [Zv, add_mul, Finset.sum_add_distrib]; ring

lemma Zv_smul (T : Finset (Fin p)) (z : Fin p → ℝ) (c : ℝ) (v : ℝ × (T → ℝ)) :
    Zv T z (c • v) = c * Zv T z v := by
  simp [Zv, Finset.mul_sum, mul_add, mul_assoc]

/-- For `v` in the null set of `Q_T`, `a + uᵀζ_T = 0` `Px`-a.s. -/
lemma zero_ae_of_Qpop (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (T : Finset (Fin p))
    (v : ℝ × (T → ℝ)) (hv : Qpop (Gam Px) T v = 0) :
    ∀ᵐ x ∂Px, Zv T (fun j => zstd Px j x) v = 0 := by
  have h0 : ∫ x, (v.1 + wzs Px (padVec (Subtype.val : T → Fin p) v.2) x) ^ 2 ∂Px = 0 := by
    rw [integral_shift_sq hL2, ← Qpop_eq, hv]
  have := (integral_eq_zero_iff_of_nonneg (fun x => sq_nonneg _)
    (integrable_shift_sq hL2 _ _)).mp h0
  filter_upwards [this] with x hx
  rw [Zv_eq]
  simpa using hx

/-- **(L1)** The null event `𝓝_T` of `B2core.md` Step 1 has probability one: almost surely in the
sample, `a + uᵀζ_{i,T} = 0` for every row `i` and every null direction `(a,u)` of `Q_T`. -/
theorem null_ae (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (n : ℕ) (T : Finset (Fin p)) :
    ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px), ∀ v : ℝ × (T → ℝ), Qpop (Gam Px) T v = 0 →
      ∀ i, Zv T (fun j => zstd Px j (X i)) v = 0 := by
  classical
  have hΓT : ((Gam Px).submatrix (Subtype.val : T → Fin p) Subtype.val).PosSemidef :=
    (Gam_posSemidef hL2).submatrix _
  obtain ⟨B, hB⟩ := exists_factor hΓT
  have hker : ∀ v, v ∈ LinearMap.ker (Fmap B) ↔ Qpop (Gam Px) T v = 0 := by
    intro v
    rw [LinearMap.mem_ker, ← Qpop_nonneg_of_factor hB]
    constructor
    · intro h; rw [h]; simp
    · intro h; exact norm_eq_zero.mp (pow_eq_zero_iff (two_ne_zero) |>.mp h)
  obtain ⟨S, hS⟩ := (IsNoetherian.noetherian (LinearMap.ker (Fmap B)))
  have hrow : ∀ b ∈ S, ∀ i : Fin n, ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px),
      Zv T (fun j => zstd Px j (X i)) b = 0 := by
    intro b hb i
    have hbk : b ∈ LinearMap.ker (Fmap B) := hS ▸ Submodule.subset_span hb
    have h1 := zero_ae_of_Qpop hL2 T b ((hker b).mp hbk)
    exact (measurePreserving_eval (fun _ : Fin n => Px) i).quasiMeasurePreserving.ae h1
  have hall : ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px), ∀ i : Fin n, ∀ b ∈ S,
      Zv T (fun j => zstd Px j (X i)) b = 0 := by
    rw [ae_all_iff]; intro i
    exact (Filter.eventually_all_finset S).mpr fun b hb => hrow b hb i
  filter_upwards [hall] with X hX v hv i
  have hvk : v ∈ Submodule.span ℝ (S : Set (ℝ × (T → ℝ))) := by
    rw [hS]; exact (hker v).mpr hv
  have key : ∀ u ∈ Submodule.span ℝ (S : Set (ℝ × (T → ℝ))),
      Zv T (fun j => zstd Px j (X i)) u = 0 := by
    intro u hu
    induction hu using Submodule.span_induction with
    | mem u hu => exact hX i u hu
    | zero => simp [Zv]
    | add u w _ _ hu hw => rw [Zv_add, hu, hw, add_zero]
    | smul c u _ hu => rw [Zv_smul, hu, mul_zero]
  exact key v hvk

end Null


/-! ## The scalar tails at a net point, and the numeric inequality (L3) -/

section Tails

variable {p : ℕ} {Px : Measure (Fin p → ℝ)} [IsProbabilityMeasure Px]

/-- A data set with design part `X` (the response is irrelevant for the design events). -/
def DX {n : ℕ} (X : Fin n → (Fin p → ℝ)) : Data n p := fun i => (X i, 0)

/-- The design event `E_des(q)` for the design law `Px`, as a set of samples `X` (rows `X i`):
`Edes` with `m = E x`, `σ_j = sd(x_j)`, `Γ = Gam Px`. -/
def EdesX (Px : Measure (Fin p → ℝ)) (q : ℕ) {n : ℕ} (X : Fin n → (Fin p → ℝ)) : Prop :=
  Edes (colMean Px) (fun j => Real.sqrt (colVar Px j)) (Gam Px) q (DX X)

lemma zrow_DX {n : ℕ} (X : Fin n → (Fin p → ℝ)) (i : Fin n) (j : Fin p) :
    zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X) i j = zstd Px j (X i) := rfl

lemma Qemp_DX {n : ℕ} (X : Fin n → (Fin p → ℝ)) (T : Finset (Fin p)) (v : ℝ × (T → ℝ)) :
    Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v =
      ((n : ℝ))⁻¹ * ∑ i, (v.1 + wzs Px (padVec (Subtype.val : T → Fin p) v.2) (X i)) ^ 2 := by
  unfold Qemp
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Zv_eq]; rfl

lemma supSize_pad_le (T : Finset (Fin p)) (u : T → ℝ) :
    supSize (padVec (Subtype.val : T → Fin p) u) ≤ T.card := by
  classical
  unfold supSize
  refine Finset.card_le_card fun j hj => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
  by_contra hjT
  exact hj (padVec_apply_of_notMem _ (by rintro ⟨i, rfl⟩; exact hjT i.2))

/-- **Scalar tail at one net point** (`B2core.md` Step 2): if `(SG_q)` holds with `K ≥ 1` and
`Q_T(v₀) = 1` with `|T| ≤ q`, then `P(Q̂_T(v₀) ∉ [4/5, 2]) ≤ 2 exp(−n/(6400K⁴))`. -/
lemma tail_dir (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) {K : ℝ} (hK : 1 ≤ K) {q : ℕ}
    (hSG : SGq Px K q) {n : ℕ} (hn : 1 ≤ n) (T : Finset (Fin p)) (hT : T.card ≤ q)
    (v₀ : ℝ × (T → ℝ)) (hv₀ : Qpop (Gam Px) T v₀ = 1) :
    (Measure.pi fun _ : Fin n => Px)
      {X | ¬ (4 / 5 ≤ Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ∧
        Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ≤ 2)} ≤
      ENNReal.ofReal (2 * Real.exp (-(n / (6400 * K ^ 4)))) := by
  set w := padVec (Subtype.val : T → Fin p) v₀.2 with hw
  set a := v₀.1 with ha
  have hnn : 0 ≤ w ⬝ᵥ Gam Px *ᵥ w := by
    rw [← integral_wzs_sq hL2]; exact integral_nonneg fun x => sq_nonneg _
  have hsig : Real.sqrt (w ⬝ᵥ Gam Px *ᵥ w) ^ 2 = w ⬝ᵥ Gam Px *ᵥ w := Real.sq_sqrt hnn
  have hsg : SubG (wzs Px w) Px (K ^ 2 * Real.sqrt (w ⬝ᵥ Gam Px *ᵥ w) ^ 2) := by
    rw [hsig]; exact hSG w ((supSize_pad_le T v₀.2).trans hT)
  have hYm : Measurable (wzs Px w) :=
    Finset.measurable_sum _ fun j _ => (measurable_zstd Px j).const_mul _
  have hnorm : a ^ 2 + Real.sqrt (w ⬝ᵥ Gam Px *ᵥ w) ^ 2 = 1 := by
    rw [hsig, ha, hw]; rw [Qpop_eq] at hv₀; exact hv₀
  obtain ⟨h2, h4, hk⟩ := B2_shifted_moments (ν := Px) hK hYm hsg (integral_wzs hL2 w)
    (by rw [hsig]; exact integral_wzs_sq hL2 w) hnorm
  have hXm : Measurable (fun x => a + wzs Px w x) := hYm.const_add _
  have hlow := B2_lower_tail (ν := Px) hK hXm h2 h4 n
  have hup := B2_upper_tail (ν := Px) hK hXm h2 hk n
  have hsub : {X : Fin n → (Fin p → ℝ) | ¬ (4 / 5 ≤ Qemp (zrow (colMean Px)
        (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ∧ Qemp (zrow (colMean Px)
        (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ≤ 2)} ⊆
      {ω : Fin n → (Fin p → ℝ) | ∑ i : Fin n, (a + wzs Px w (ω i)) ^ 2 ≤ 4 / 5 * n} ∪
      {ω | 2 * n ≤ ∑ i : Fin n, (a + wzs Px w (ω i)) ^ 2} := by
    intro X hX
    simp only [Set.mem_ofPred_eq, Qemp_DX] at hX
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    rcases not_and_or.mp hX with h | h
    · left
      have h' := not_le.mp h
      simp only [Set.mem_ofPred_eq]
      rw [← hw, ← ha] at h'
      rw [inv_mul_lt_iff₀ hn0] at h'
      · linarith
    · right
      have h' := not_le.mp h
      simp only [Set.mem_ofPred_eq]
      rw [← hw, ← ha] at h'
      rw [lt_inv_mul_iff₀ hn0] at h'
      · linarith
  have hle : Real.exp (-(n / (768 * K ^ 4))) ≤ Real.exp (-(n / (6400 * K ^ 4))) := by
    apply Real.exp_le_exp.mpr
    have hK4 : 0 < K ^ 4 := by positivity
    have : (n : ℝ) / (6400 * K ^ 4) ≤ n / (768 * K ^ 4) :=
      div_le_div_of_nonneg_left (Nat.cast_nonneg n) (by positivity) (by nlinarith)
    linarith
  refine (measure_mono hsub).trans ((measure_union_le _ _).trans ?_)
  calc _ ≤ ENNReal.ofReal (Real.exp (-(n / (6400 * K ^ 4)))) +
        ENNReal.ofReal (Real.exp (-(n / (768 * K ^ 4)))) := add_le_add hlow hup
    _ ≤ ENNReal.ofReal (Real.exp (-(n / (6400 * K ^ 4)))) +
        ENNReal.ofReal (Real.exp (-(n / (6400 * K ^ 4)))) :=
        add_le_add le_rfl (ENNReal.ofReal_le_ofReal hle)
    _ = _ := by
        rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le]; congr 1; ring

end Tails

section Numeric

lemma choose_le_exp (p q : ℕ) (hq : 1 ≤ q) (hqp : q ≤ p) :
    (p.choose q : ℝ) ≤ Real.exp (q * Real.log (Real.exp 1 * p / q)) := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (hq.trans hqp)
  have h1 := Nat.choose_le_pow_div (α := ℝ) q p
  have h2 := Real.pow_div_factorial_le_exp (q : ℝ) (Nat.cast_nonneg q) q
  have hy : 0 < Real.exp 1 * p / q := by positivity
  rw [Real.exp_nat_mul, Real.exp_log hy]
  have hf : (0 : ℝ) < (q.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos q
  calc (p.choose q : ℝ) ≤ (p : ℝ) ^ q / q.factorial := h1
    _ = ((p : ℝ) ^ q / (q : ℝ) ^ q) * ((q : ℝ) ^ q / q.factorial) := by field_simp
    _ ≤ ((p : ℝ) ^ q / (q : ℝ) ^ q) * Real.exp q :=
        mul_le_mul_of_nonneg_left h2 (by positivity)
    _ = (Real.exp 1 * p / q) ^ q := by
        rw [div_pow, mul_pow, ← Real.exp_nat_mul, mul_one]; ring

lemma log_ep_ge_one (p q : ℕ) (hq : 1 ≤ q) (hqp : q ≤ p) :
    1 ≤ Real.log (Real.exp 1 * p / q) := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (hq.trans hqp)
  have hqp' : (q : ℝ) ≤ p := by exact_mod_cast hqp
  rw [Real.log_div (by positivity) hq0.ne', Real.log_mul (by positivity) (by positivity),
    Real.log_exp]
  have : 0 ≤ Real.log p - Real.log q :=
    sub_nonneg.mpr (Real.log_le_log hq0 hqp')
  linarith

/-- The numeric core of `B2core.md` Step 3 / `L-DES.md` (P): with `ℓ = q' log(ep/q') ≤ c₂ n/K⁴`,
`C(p,q')·21^{1+q'}·2e^{−n/(6400K⁴)} ≤ e^{−c₂ n/K⁴}`. -/
theorem numeric_union (p q : ℕ) {K : ℝ} (hK : 1 ≤ K) (n : ℕ) (hq : 1 ≤ q) (hqp : q ≤ p)
    (hent : (q : ℝ) * Real.log (Real.exp 1 * p / q) ≤ c2 * n / K ^ 4) :
    (p.choose q : ℝ) * 21 ^ (1 + q) * (2 * Real.exp (-(n / (6400 * K ^ 4)))) ≤
      Real.exp (-(c2 * n / K ^ 4)) := by
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hlog := log_ep_ge_one p q hq hqp
  set ℓ := (q : ℝ) * Real.log (Real.exp 1 * p / q) with hℓ
  have hℓq : (q : ℝ) ≤ ℓ := by nlinarith
  have hch := choose_le_exp p q hq hqp
  have h21 : (21 : ℝ) ≤ Real.exp 4 := by
    have h1 : (2.7 : ℝ) < Real.exp 1 := by
      have := Real.exp_one_gt_d9; linarith
    have : Real.exp 4 = Real.exp 1 ^ 4 := by
      rw [← Real.exp_nat_mul]; norm_num
    rw [this]
    have h0 : (0 : ℝ) ≤ 2.7 := by norm_num
    calc (21 : ℝ) ≤ 2.7 ^ 4 := by norm_num
      _ ≤ Real.exp 1 ^ 4 := pow_le_pow_left₀ h0 h1.le 4
  have h21' : (21 : ℝ) ^ (1 + q) ≤ Real.exp (((1 + q : ℕ) : ℝ) * 4) := by
    rw [Real.exp_nat_mul]; exact pow_le_pow_left₀ (by norm_num) h21 _
  have h2e : (2 : ℝ) ≤ Real.exp 1 := by have := Real.add_one_le_exp (1 : ℝ); linarith
  have hch0 : (0 : ℝ) ≤ (p.choose q : ℝ) := Nat.cast_nonneg _
  calc (p.choose q : ℝ) * 21 ^ (1 + q) * (2 * Real.exp (-(n / (6400 * K ^ 4))))
      ≤ Real.exp ℓ * Real.exp (((1 + q : ℕ) : ℝ) * 4) * (Real.exp 1 * Real.exp (-(n / (6400 * K ^ 4)))) := by
        gcongr
    _ = Real.exp (ℓ + ((1 + q : ℕ) : ℝ) * 4 + (1 + -(n / (6400 * K ^ 4)))) := by
        rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
    _ ≤ Real.exp (-(c2 * n / K ^ 4)) := by
        apply Real.exp_le_exp.mpr
        have hX : 0 ≤ (n : ℝ) / K ^ 4 := by positivity
        have e1 : (n : ℝ) / (6400 * K ^ 4) = (n / K ^ 4) / 6400 := by field_simp
        have e2 : c2 * n / K ^ 4 = c2 * (n / K ^ 4) := by ring
        rw [e1, e2]
        rw [e2] at hent
        unfold c2 at hent ⊢
        push_cast
        linarith

end Numeric


/-! ## The sample-level bound (L3) -/

section Sample

variable {p : ℕ} {Px : Measure (Fin p → ℝ)} [IsProbabilityMeasure Px]

/-- Union bound over the net scalar events (`B2core.md` Step 3): at most `C(p,q')·21^{1+q'}` events,
each of probability at most `2e^{−n/(6400K⁴)}`. -/
theorem hbd_prob (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) {K : ℝ} (hK : 1 ≤ K) {q : ℕ}
    (hSG : SGq Px K (min q p)) {n : ℕ} (hn : 1 ≤ n) :
    (Measure.pi fun _ : Fin n => Px)
      {X | ¬ ∀ T : Finset (Fin p), T.card = min q p → ∀ v₀ ∈ netQ (Gam_posSemidef hL2) T,
        4 / 5 ≤ Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ∧
        Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ≤ 2} ≤
      ENNReal.ofReal ((p.choose (min q p) : ℝ) * 21 ^ (1 + min q p) *
        (2 * Real.exp (-(n / (6400 * K ^ 4))))) := by
  classical
  set hΓ := Gam_posSemidef hL2 with hΓdef
  set c0 : ℝ := 2 * Real.exp (-(n / (6400 * K ^ 4))) with hc0
  have hc0n : 0 ≤ c0 := by positivity
  refine (measure_mono (t := ⋃ T ∈ Finset.powersetCard (min q p) (Finset.univ : Finset (Fin p)),
    ⋃ v ∈ netQ hΓ T, {X : Fin n → (Fin p → ℝ) | ¬ (4 / 5 ≤ Qemp (zrow (colMean Px)
      (fun j => Real.sqrt (colVar Px j)) (DX X)) T v ∧ Qemp (zrow (colMean Px)
      (fun j => Real.sqrt (colVar Px j)) (DX X)) T v ≤ 2)}) ?_).trans ?_
  · intro X hX
    simp only [Set.mem_ofPred_eq, not_forall] at hX
    obtain ⟨T, hT, v, hv, hbad⟩ := hX
    simp only [Set.mem_iUnion]
    exact ⟨T, Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hT⟩, v, hv, hbad⟩
  · refine (measure_biUnion_finset_le _ _).trans ?_
    have hT : ∀ T ∈ Finset.powersetCard (min q p) (Finset.univ : Finset (Fin p)),
        (Measure.pi fun _ : Fin n => Px) (⋃ v ∈ netQ hΓ T, {X : Fin n → (Fin p → ℝ) |
          ¬ (4 / 5 ≤ Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v ∧
          Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v ≤ 2)}) ≤
          ENNReal.ofReal (21 ^ (1 + min q p) * c0) := by
      intro T hTm
      have hTc : T.card = min q p := (Finset.mem_powersetCard.mp hTm).2
      refine (measure_biUnion_finset_le _ _).trans ?_
      calc _ ≤ ∑ v ∈ netQ hΓ T, ENNReal.ofReal c0 := Finset.sum_le_sum fun v hv =>
            tail_dir hL2 hK hSG hn T hTc.le v (netQ_sphere hΓ T v hv)
        _ = ENNReal.ofReal (((netQ hΓ T).card : ℝ) * c0) := by
            rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast,
              ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
        _ ≤ _ := by
            apply ENNReal.ofReal_le_ofReal
            have := netQ_card hΓ T
            rw [hTc] at this
            exact mul_le_mul_of_nonneg_right this hc0n
    calc _ ≤ ∑ T ∈ Finset.powersetCard (min q p) (Finset.univ : Finset (Fin p)),
          ENNReal.ofReal (21 ^ (1 + min q p) * c0) := Finset.sum_le_sum hT
      _ = _ := by
          rw [Finset.sum_const, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin,
            nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
          congr 1; ring

/-- The null event of `E2_of_net`, almost surely (consequence of `null_ae`). -/
lemma hnull_ae (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px) (n : ℕ) (q : ℕ) :
    ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px), ∀ T : Finset (Fin p), T.card = min q p →
      ∀ v, Qpop (Gam Px) T v = 0 →
      Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v = 0 := by
  have h : ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px), ∀ T : Finset (Fin p), ∀ v : ℝ × (T → ℝ),
      Qpop (Gam Px) T v = 0 → ∀ i, Zv T (fun j => zstd Px j (X i)) v = 0 := by
    rw [ae_all_iff]; intro T; exact null_ae hL2 n T
  filter_upwards [h] with X hX T _ v hv
  have hz := hX T v hv
  unfold Qemp
  have : ∀ i, (v.1 + ∑ j : T, v.2 j * zrow (colMean Px) (fun j => Real.sqrt (colVar Px j))
      (DX X) i j) = 0 := fun i => hz i
  rw [Finset.sum_eq_zero (fun i _ => by rw [this i]; norm_num), mul_zero]

/-- `E₁` for the standardised sample (B1(a)'s sample set) gives the `E1` of `B2`. -/
lemma E1_of_E1x (hv : ∀ j, 0 < colVar Px j) {n : ℕ} {X : Fin n → (Fin p → ℝ)}
    (hX : X ∈ E1x Px n) : E1 (fun j => Real.sqrt (colVar Px j)) (DX X) := by
  intro j
  have h := hX j
  have hs : Real.sqrt (colVar Px j) ^ 2 = colVar Px j := Real.sq_sqrt (hv j).le
  have e : dcol (DX X) j ^ 2 / colVar Px j = sratio Px X j := rfl
  rw [hs]
  rcases h with ⟨h1, h2⟩
  rw [← e] at h1 h2
  rw [le_div_iff₀ (hv j)] at h1
  rw [div_le_iff₀ (hv j)] at h2
  exact ⟨h1, h2⟩

/-- **(L3), (P) first sentence, sample level**: for `n ≥ 3`, `q ≥ 1`, `K ≥ 1`, `(SG_q')` with
`q' = min q p`, and `q' log(ep/q') ≤ c₂n/K⁴`,
`P(E_des(q)ᶜ) ≤ 4p e^{−c₁n/K⁴} + e^{−c₂n/K⁴}`, `c₁ = 1/576`, `c₂ = 10⁻⁵` (outer measure). -/
theorem Edes_prob_sample (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (hv : ∀ j, 0 < colVar Px j) {K : ℝ} (hK : 1 ≤ K) {q n : ℕ} (hq : 1 ≤ q) (hp : 1 ≤ p)
    (hn : 3 ≤ n) (hSG : SGq Px K (min q p))
    (hent : ((min q p : ℕ) : ℝ) * Real.log (Real.exp 1 * p / (min q p : ℕ)) ≤ c2 * n / K ^ 4) :
    (Measure.pi fun _ : Fin n => Px) {X | ¬ EdesX Px q X} ≤
      ENNReal.ofReal (4 * p * Real.exp (-(1 / 576 * n / K ^ 4))) +
        ENNReal.ofReal (Real.exp (-(c2 * n / K ^ 4))) := by
  have hq' : 1 ≤ min q p := le_min hq hp
  have hqp : min q p ≤ p := min_le_right _ _
  have hn1 : 1 ≤ n := by omega
  have hSG1 : ∀ j, SubG (zstd Px j) Px (K ^ 2) := fun j => hSG.single hq' j (hv j)
  have hE1 := B1a_prob (n := n) Px (by linarith : 0 < K) hv hSG1 hn
  have hnum := numeric_union p (min q p) hK n hq' hqp hent
  have hb := hbd_prob hL2 hK hSG hn1
  have hnu := hnull_ae hL2 n q
  rw [ae_iff] at hnu
  have hsub : {X : Fin n → (Fin p → ℝ) | ¬ EdesX Px q X} ⊆ (E1x Px n)ᶜ ∪
      ({X | ¬ ∀ T : Finset (Fin p), T.card = min q p → ∀ v, Qpop (Gam Px) T v = 0 →
        Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v = 0} ∪
       {X | ¬ ∀ T : Finset (Fin p), T.card = min q p → ∀ v₀ ∈ netQ (Gam_posSemidef hL2) T,
        4 / 5 ≤ Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ∧
        Qemp (zrow (colMean Px) (fun j => Real.sqrt (colVar Px j)) (DX X)) T v₀ ≤ 2}) := by
    intro X hX
    by_contra hcon
    simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not, Set.mem_ofPred_eq] at hcon
    obtain ⟨h1, h2, h3⟩ := hcon
    exact hX ⟨E1_of_E1x hv h1, E2_of_net (colMean Px) (fun j => Real.sqrt (colVar Px j)) (Gam_posSemidef hL2) q (DX X) h2 h3⟩
  refine (measure_mono hsub).trans ((measure_union_le _ _).trans (add_le_add hE1 ?_))
  refine (measure_union_le _ _).trans ?_
  rw [hnu, zero_add]
  exact hb.trans (ENNReal.ofReal_le_ofReal hnum)

/-- **(L3), (P) first sentence, sample level, with the constant `5p`.** -/
theorem Edes_prob_sample5 (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (hv : ∀ j, 0 < colVar Px j) {K : ℝ} (hK : 1 ≤ K) {q n : ℕ} (hq : 1 ≤ q) (hp : 1 ≤ p)
    (hn : 3 ≤ n) (hSG : SGq Px K (min q p))
    (hent : ((min q p : ℕ) : ℝ) * Real.log (Real.exp 1 * p / (min q p : ℕ)) ≤ c2 * n / K ^ 4) :
    (Measure.pi fun _ : Fin n => Px) {X | ¬ EdesX Px q X} ≤
      ENNReal.ofReal (5 * p * Real.exp (-(c2 * n / K ^ 4))) := by
  refine (Edes_prob_sample hL2 hv hK hq hp hn hSG hent).trans ?_
  rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hK4 : 0 < K ^ 4 := by positivity
  have h : Real.exp (-(1 / 576 * n / K ^ 4)) ≤ Real.exp (-(c2 * n / K ^ 4)) := by
    apply Real.exp_le_exp.mpr
    unfold c2
    have : (1 / 100000 : ℝ) * n / K ^ 4 ≤ 1 / 576 * n / K ^ 4 := by
      apply div_le_div_of_nonneg_right _ hK4.le
      have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      nlinarith
    linarith
  have h0 : 0 < Real.exp (-(c2 * n / K ^ 4)) := Real.exp_pos _
  have : 4 * (p : ℝ) * Real.exp (-(1 / 576 * n / K ^ 4)) ≤ 4 * p * Real.exp (-(c2 * n / K ^ 4)) :=
    mul_le_mul_of_nonneg_left h (by positivity)
  nlinarith

end Sample

/-! ## From the sample law to the data law, and the `TruthSeq` bridge -/

section Truth

namespace TruthSeq

variable (tr : TruthSeq) (n : ℕ)

lemma trueMean_measurable : Measurable (tr.trueMean n) := by
  unfold TruthSeq.trueMean
  exact measurable_const.add (Finset.measurable_sum _ fun j _ =>
    (measurable_pi_apply j).mul_const _)

lemma rowLaw_map_fst : (tr.rowLaw n).map Prod.fst = tr.Px n := by
  unfold TruthSeq.rowLaw
  have hm : Measurable (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2)) :=
    measurable_fst.prodMk ((tr.trueMean_measurable n).comp measurable_fst |>.add measurable_snd)
  rw [Measure.map_map measurable_fst hm]
  have : (Prod.fst ∘ fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2)) = Prod.fst :=
    rfl
  rw [this, Measure.map_fst_prod]
  simp

instance rowLaw_prob : IsProbabilityMeasure (tr.rowLaw n) := by
  unfold TruthSeq.rowLaw
  infer_instance

/-- The design marginal of the data law is the product law `Measure.pi (Px n)`. -/
lemma iidLaw_map_proj :
    (tr.iidLaw n).map (fun (D : Data n (tr.p n)) i => (D i).1) =
      Measure.pi fun _ : Fin n => tr.Px n := by
  unfold TruthSeq.iidLaw
  have := Measure.pi_map_pi (μ := fun _ : Fin n => tr.rowLaw n)
    (f := fun _ => (Prod.fst : (Fin (tr.p n) → ℝ) × ℝ → (Fin (tr.p n) → ℝ)))
    (fun _ => measurable_fst.aemeasurable)
  rw [this]
  simp only [rowLaw_map_fst]

lemma measurable_proj : Measurable (fun (D : Data n (tr.p n)) i => (D i).1) :=
  measurable_pi_iff.mpr fun i => measurable_fst.comp (measurable_pi_apply i)

end TruthSeq

/-- The population parameters of a `TruthSeq` are those of `Px n` (`rfl`). -/
lemma Edes_truth_iff (tr : TruthSeq) (n q : ℕ) (D : Data n (tr.p n)) :
    Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D ↔
      EdesX (tr.Px n) q (fun i => (D i).1) := Iff.rfl

/-- **(L3), data level**: the design event has small (outer) probability under the data law. -/
theorem Edes_prob_data (tr : TruthSeq) (n q : ℕ) (bound : ℝ≥0∞)
    (h : (Measure.pi fun _ : Fin n => tr.Px n) {X | ¬ EdesX (tr.Px n) q X} ≤ bound) :
    tr.iidLaw n {D | ¬ Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D} ≤ bound := by
  have h1 : {D : Data n (tr.p n) | ¬ Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D} =
      (fun (D : Data n (tr.p n)) i => (D i).1) ⁻¹' {X | ¬ EdesX (tr.Px n) q X} := rfl
  rw [h1]
  refine (Measure.le_map_apply (tr.measurable_proj n).aemeasurable _).trans ?_
  rw [tr.iidLaw_map_proj n]
  exact h

end Truth

/-! ## (L4) The `TruthSeq`-level corollary used by the main proof -/

section Corollary

lemma qwin_one_le (n p s : ℕ) {A M : ℝ} (hA : 0 ≤ A) (hM : 1 ≤ M) (hp : 1 ≤ p) (hn : 2 ≤ n) :
    1 ≤ qwin n p s A M := by
  have hlog : 0 < Real.log n := Real.log_pos (by exact_mod_cast (by omega : 1 < n))
  have hC := Cq_pos s hA
  unfold qwin
  refine le_min hp ?_
  apply Nat.one_le_iff_ne_zero.mpr
  rw [Ne, Nat.ceil_eq_zero, not_le]
  positivity

lemma log_ge_one {n : ℕ} (hn : 3 ≤ n) : 1 ≤ Real.log n := by
  have h3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have : 1 < Real.log 3 := by
    rw [Real.lt_log_iff_exp_lt (by norm_num)]
    have := Real.exp_one_lt_d9; linarith
  linarith [Real.log_le_log (by norm_num) h3]

/-- **D-1.1** (`L-DES.md` §2, T-23): for `n ≥ 3`, `q_n(M) ≤ (C_q M + 1) log n`. -/
lemma qwin_le_log (n p s : ℕ) {A M : ℝ} (hA : 0 ≤ A) (hM : 1 ≤ M) (hn : 3 ≤ n) :
    (qwin n p s A M : ℝ) ≤ (Cq s A * M + 1) * Real.log n := by
  have hC := Cq_pos s hA
  have hlog := log_ge_one hn
  have h1 : (qwin n p s A M : ℝ) ≤ (⌈Cq s A * M * Real.log n⌉₊ : ℝ) := by
    exact_mod_cast min_le_right _ _
  have h2 := (Nat.ceil_lt_add_one (by positivity : 0 ≤ Cq s A * M * Real.log n)).le
  nlinarith

variable {tr : TruthSeq} {L : ℝ}

lemma wzs_eq (n : ℕ) (w : Fin (tr.p n) → ℝ) : wzs (tr.Px n) w = tr.wz n w := rfl

lemma Gam_eq (n : ℕ) : Gam (tr.Px n) = Matrix.of (tr.corr n) := rfl

lemma supSize_eq_card (n : ℕ) (w : Fin (tr.p n) → ℝ) :
    ((Finset.univ.filter fun j => w j ≠ 0).card : ℕ) = supSize w := by
  classical
  unfold supSize; congr

/-- `(SG_q)` from `SubGaussian.mgf_le`: the lintegral bound with `variance (wz n w)` is exactly
`SubG (wᵀζ) (K² · wᵀΓw)` for `K = L` (`variance (wᵀζ) = wᵀΓw`, `L² t² V/2 = (L² V) t²/2`). -/
lemma SGq_of_mgf {c : ℝ} (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hm : ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), (#{j | w j ≠ 0} : ℝ) ≤ c * Real.log n →
      ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)
        ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2)))
    {q : ℕ} (hq : (q : ℝ) ≤ c * Real.log n) : SGq (tr.Px n) L q := by
  classical
  intro w hw t
  have hcard : (#{j | w j ≠ 0} : ℝ) ≤ c * Real.log n := by
    refine le_trans ?_ hq
    have := supSize_eq_card n w
    have h2 : (#{j | w j ≠ 0} : ℕ) ≤ q := by
      rw [show (#{j | w j ≠ 0} : ℕ) = supSize w from by convert this]; exact hw
    exact_mod_cast h2
  have hv : variance (tr.wz n w) (tr.Px n) = w ⬝ᵥ Gam (tr.Px n) *ᵥ w :=
    variance_wzs hL2 w
  have := hm t w hcard
  rw [hv] at this
  refine (le_of_eq_of_le ?_ this).trans (le_of_eq ?_)
  · rfl
  · congr 2; ring

lemma mem_E1D_of_E1 {p n : ℕ} {Px : Measure (Fin p → ℝ)} (hv : ∀ j, 0 < colVar Px j)
    {D : Data n p} (h : E1 (fun j => Real.sqrt (colVar Px j)) D) : D ∈ E1D Px n := by
  intro j
  have hs : Real.sqrt (colVar Px j) ^ 2 = colVar Px j := Real.sq_sqrt (hv j).le
  have e : dcol D j ^ 2 / colVar Px j = sratio Px (fun i => (D i).1) j := rfl
  have := h j
  rw [hs] at this
  show 1 / 2 ≤ sratio Px (fun i => (D i).1) j ∧ sratio Px (fun i => (D i).1) j ≤ 2
  rw [← e, le_div_iff₀ (hv j), div_le_iff₀ (hv j)]
  exact this

/-- **L-DES §3 (i)–(v) on the design event**, in the form `PROOF.md` Step 4 uses them, for the truth
`tr` at sample size `n`, window `q = q_n(M)`, `g₀ = c_ψ/8`, `c_D = g₀/(1+g₀)`. -/
def DesConclusions (tr : TruthSeq) (s : ℕ) (A cψ bbar M : ℝ) (n : ℕ) (D : Data n (tr.p n)) : Prop :=
  -- (i) `E₁`, all columns retained, `supp θ* = supp β*`
  (D ∈ E1D (tr.Px n) n ∧ retained D = Finset.univ ∧ pret D = tr.p n ∧ 2 ≤ pret D ∧
    ∀ j, dcol D j * tr.β n j ≠ 0 ↔ tr.β n j ≠ 0) ∧
  -- (ii) `E₂(q)`
  E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) (qwin n (tr.p n) s A M) D ∧
  -- (iii) `(F_w; c_ψ/8)` through `q`, i.e. `λ_min(G_T) ≥ c_ψ/8` for `1 ≤ |T| ≤ q`
  FW (Xmat D) (qwin n (tr.p n) s A M) (cψ / 8) ∧
  -- (iv) (E; M_E), (C; M_C) in units of `σ*²`
  ((∑ i, muVec D (tr.β n) i ^ 2 ≤ 2 * (s : ℝ) ^ 2 * bbar ^ 2 * tr.σ n ^ 2 * ((n : ℝ) - 1)) ∧
    (∑ i, muVec D (tr.β n) i ^ 2 ≤ n * (2 * (s : ℝ) ^ 2 * bbar ^ 2) * tr.σ n ^ 2) ∧
    (∑ j, thetaVec D (tr.β n) j ^ 2 ≤ 2 * (s : ℝ) * bbar ^ 2 * tr.σ n ^ 2) ∧
    (∑ j, thetaVec D (tr.β n) j ^ 2 ≤ n * (2 * (s : ℝ) * bbar ^ 2) * tr.σ n ^ 2) ∧
    ((∑ i, muVec D (tr.β n) i ^ 2 + ∑ j, thetaVec D (tr.β n) j ^ 2) / n ≤
      (2 * (s : ℝ) ^ 2 * bbar ^ 2 + 2 * (s : ℝ) * bbar ^ 2) * tr.σ n ^ 2)) ∧
  -- (v) (DG), (ND), (W)
  (∀ {S J : Finset (Fin (tr.p n))}, Disjoint S J → (S ∪ J).card ≤ qwin n (tr.p n) s A M →
    (cD (cψ / 8) * ((n : ℝ) + 1)) ^ J.card ≤
      Dfac n (colSub (Xmat D) (S ∪ J)) / Dfac n (colSub (Xmat D) S)) ∧
  (∀ (S₀ : Finset (Fin (tr.p n))) (mm : ℕ), min (mm + S₀.card) (tr.p n) ≤ qwin n (tr.p n) s A M →
    NDAvg n (Xmat D) S₀ (cD (cψ / 8)) mm) ∧
  (∀ (K : ℕ) (S₀ : Finset (Fin (tr.p n))) (t : ℝ), S₀.card ≤ s → t ≤ M * Real.log n →
    NDAvg n (Xmat D) S₀ (cD (cψ / 8)) (mcut n (tr.p n) S₀.card K t))

/-- **(L4) L-DES at `q = q_n(M)`, one sample size `n`** (`PROOF.md` Step 4; the per-`n` core of `ldes_truth`).
Everything is at the single `n`: the sub-Gaussian mgf bound `h1` and the no-near-collinearity bound `h2` are the
bodies of `SubGaussian.mgf_le`, `NoNearCollinearity.lmin_ge` at `(c, n)`, `c = C_q M + 1`; `hL2`, `hvar` are the
first sentence of `a:th-subg`. For `n ≥ n_B(s,A,L)` with `M ≤ √n/log n`:
`P_n(E_des(q_n(M))ᶜ) ≤ 5 p e^{−c₂ n/L⁴}`, and on `E_des(q_n(M))`, `DesConclusions` holds. -/
theorem ldes_window {P : ∀ n, Measure (Data n (tr.p n))} {L cψ A bbar M : ℝ} {s : ℕ}
    (hL : 1 ≤ L) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hbbar : 0 ≤ bbar) (hM : 1 ≤ M)
    (hGL : GaussianLinearModel tr P) (hDim : Dimension tr A) (hSp : Sparsity tr s)
    (hBE : BoundedEffects tr bbar) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j)
    (h1 : ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), (#{j | w j ≠ 0} : ℝ) ≤ (Cq s A * M + 1) * Real.log n →
      ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)
        ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2)))
    (h2 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → (T.card : ℝ) ≤ (Cq s A * M + 1) * Real.log n →
      cψ ≤ n * lambdaMin (corrMat tr n T))
    (hnB : nB s A L ≤ n) (hMn : M ≤ Real.sqrt n / Real.log n) :
    P n {D | ¬ Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) (qwin n (tr.p n) s A M) D} ≤
          ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ D : Data n (tr.p n),
        Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) (qwin n (tr.p n) s A M) D →
        DesConclusions tr s A cψ bbar M n D := by
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, hnBc⟩ := nB_spec s hA hL0
  have hn3 : 3 ≤ n := hnB3.trans hnB
  obtain ⟨hp2, hpA⟩ := hDim.bounds n (by omega)
  set q := qwin n (tr.p n) s A M with hq
  have hq1 : 1 ≤ q := qwin_one_le n (tr.p n) s (by linarith) hM (by omega) (by omega)
  have hqp : q ≤ tr.p n := min_le_left _ _
  have hminq : min q (tr.p n) = q := min_eq_left hqp
  have hqlog : (q : ℝ) ≤ (Cq s A * M + 1) * Real.log n := qwin_le_log n (tr.p n) s (by linarith) hM hn3
  have hv : ∀ j, 0 < colVar (tr.Px n) j := hvar
  have hSGq : SGq (tr.Px n) L q := SGq_of_mgf n hL2 h1 hqlog
  have hent : ((min q (tr.p n) : ℕ) : ℝ) * Real.log (Real.exp 1 * (tr.p n : ℕ) / (min q (tr.p n) : ℕ)) ≤
      c2 * n / L ^ 4 := by
    rw [hminq]; exact window_entropy_le n (tr.p n) s hA hL0 hM hnB hp2 hpA hMn
  have hPs := Edes_prob_sample5 hL2 hv hL hq1 (by omega) hn3 (by rw [hminq]; exact hSGq) hent
  refine ⟨?_, fun D hE => ?_⟩
  · rw [hGL.law n]
    exact Edes_prob_data tr n _ _ hPs
  · -- deterministic consequences
    have hσ : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (hvar j)
    have hΓ : (Matrix.of (tr.corr n)).IsHermitian := by
      have := (Gam_posSemidef (Px := tr.Px n) hL2).isHermitian
      rwa [Gam_eq] at this
    have hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ q →
        cψ / n ≤ lambdaMin ((Matrix.of (tr.corr n)).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val) := by
      intro T hT hTq
      have hcard : (T.card : ℝ) ≤ (Cq s A * M + 1) * Real.log n :=
        (Nat.cast_le.mpr hTq).trans hqlog
      have := h2 T hT hcard
      have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
      rw [div_le_iff₀ hn0]
      have e : corrMat tr n T = (Matrix.of (tr.corr n)).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val := rfl
      rw [e] at this
      linarith
    have hn1' : 1 ≤ n := by omega
    have hn2'' : 2 ≤ n := by omega
    have hE1 : E1 (fun j => Real.sqrt (colVar (tr.Px n) j)) D := hE.1
    have hD : D ∈ E1D (tr.Px n) n := mem_E1D_of_E1 hv hE1
    have hσn := hGL.σ_pos n
    have hsupp : (Finset.univ.filter fun j => tr.β n j ≠ 0).card ≤ s := by
      have := hSp.card_S0_le n
      classical
      simpa [TruthSeq.S0] using this
    have hb5 : ∀ j, |tr.β n j| * Real.sqrt (colVar (tr.Px n) j) ≤ bbar * tr.σ n := by
      intro j
      have := hBE.beff_le n j
      unfold TruthSeq.beff at this
      rw [div_le_iff₀ hσn] at this
      exact this
    refine ⟨⟨hD, B1b_retained _ hD, B1b_pret _ hD, B1b_Dn _ (by omega) hD,
      B1b_theta_ne_zero_iff _ hD _⟩, hE.2, ?_, ?_, ?_, ?_, ?_⟩
    · exact FW_of_Edes (tr.mean n) (tr.sd n) _ q D hn1' hcψ hσ hΓ hE hA5
    · exact B1c (tr.Px n) hv hn2'' hD (tr.β n) hsupp hbbar hσn.le hb5
    · intro S J hd hSJ
      exact DG_of_Edes (tr.mean n) (tr.sd n) _ q D hn1' hcψ hσ hΓ hE hA5 hd hSJ
    · intro S₀ mm hm
      exact ND_of_Edes (tr.mean n) (tr.sd n) _ q D hn1' hcψ hσ hΓ hE hA5 S₀ mm hm
    · intro K S₀ t hS₀ ht
      exact W_of_Edes (tr.mean n) (tr.sd n) _ D s K hn1' hn2'' hcψ hσ hΓ hA hM hp2 hpA hE hA5
        S₀ hS₀ ht



/-- **(L4) L-DES at `q = q_n(M)` for a `TruthSeq`** (`PROOF.md` Step 4).  Under `SubGaussian tr L`
(`L ≥ 1`), `Dimension tr A`, `NoNearCollinearity tr cψ`, `Sparsity`, `BoundedEffects` and
`GaussianLinearModel`, for a fixed `M ≥ 1` there is `n₀ ≥ 3` (the maximum of `n_B(s,A,L)` and the
`n_c` of `a:th-subg`, `a:th-nec` at `c = C_q M + 1`) such that for every `n ≥ n₀` with
`M ≤ √n/log n`:
`P_n(E_des(q_n(M))ᶜ) ≤ 5 p e^{−c₂ n/L⁴}` (outer measure), and on `E_des(q_n(M))`, `DesConclusions`
(L-DES §3 (i)–(v)) holds. -/
theorem ldes_truth {P : ∀ n, Measure (Data n (tr.p n))} {L cψ A bbar M : ℝ} {s : ℕ}
    (hL : 1 ≤ L) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hbbar : 0 ≤ bbar) (hM : 1 ≤ M)
    (hGL : GaussianLinearModel tr P) (hSG : SubGaussian tr L) (hDim : Dimension tr A)
    (hNC : NoNearCollinearity tr cψ) (hSp : Sparsity tr s) (hBE : BoundedEffects tr bbar) :
    ∃ n₀ : ℕ, 3 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n → M ≤ Real.sqrt n / Real.log n →
      P n {D | ¬ Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) (qwin n (tr.p n) s A M) D} ≤
          ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ D : Data n (tr.p n),
        Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) (qwin n (tr.p n) s A M) D →
        DesConclusions tr s A cψ bbar M n D := by
  have hL0 : 0 < L := by linarith
  have hC := Cq_pos s (by linarith : 0 ≤ A)
  obtain ⟨nc1, h1⟩ := hSG.mgf_le (Cq s A * M + 1) (by positivity)
  obtain ⟨nc2, h2⟩ := hNC.lmin_ge (Cq s A * M + 1) (by positivity)
  obtain ⟨hnB3, hnBc⟩ := nB_spec s hA hL0
  refine ⟨max (nB s A L) (max nc1 nc2), hnB3.trans (le_max_left _ _), fun n hn hMn => ?_⟩
  exact ldes_window hL hA hcψ hbbar hM hGL hDim hSp hBE n (fun j => hSG.memLp_two n j)
    (fun j => hSG.var_pos n j) (h1 n ((le_max_left _ _).trans ((le_max_right _ _).trans hn)))
    (h2 n ((le_max_right _ _).trans ((le_max_right _ _).trans hn))) (le_max_left _ _ |>.trans hn) hMn

end Corollary

end SmcBvs
