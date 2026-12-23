import SmcBvs.Cor2G.Part2.Defs
import SmcBvs.Probability.Gaussian
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.MeasureTheory.Measure.RegularityCompacts
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# Corollary 2G, Part II: Proposition 5.1(d), `(FJ) ⇒ (K)` (`A4_cor2g_part2.tex`, paragraph `A4:fj`)

Proof outline (same steps, same roles as the appendix):

* **Step 1** (`k = 0`): `H_W = 1`, `O = 1/√n`, `r = 1`, `d = n - 1`; `t = T_n = n^{-1/2} ∑ U_i`,
  `V_n = n^{-1/2} ∑ (U_i² - 1)`, `v = (√n V_n + 1 - T_n²)/√(2(n-1))`. The bijection `(T_n, V_n) ↦ (t, v)` has
  Jacobian `√(n/(2(n-1))) ≥ 1/√2` (`tvLaw_densLe_of_TV`). The common Markov kernel (`A4:lemKernel` at `k = 0`)
  and the comparison `(A4.1)` (`bind_le_of_box`).
* **Step 2** (in-house Fourier bound, Steps 2a–2e): the law of `(T_n, V_n)` has a density bounded by a constant
  depending only on `μU` (`TV_densLe`).
* **Step 3**: the lower bound of `A4:lemRatio` at `k = 0` (reference density bounded below on the box `‖t‖ ∨ |v| ≤ R`).
* **Step 4**: Hoeffding tail `P{(t, v) ∉ R} ≤ 4 e^{-c_t^{FJ} R²}` (`tvLaw_box_compl_le`), proved here from
  Mathlib's Hoeffding lemma/inequality.
* **Step 5**: clip optimisation (`clip_opt`) ⇒ `TransferIneqK` with `γ = c_t^{FJ}/(5 + c_t^{FJ})` and
  `(C_K, c_K, γ, n_K)` depending only on `μU` (quantifier order in `prop_family_fj_implies_K`).

Two facts proved in `Part2/FGKernelStep.lean` (the common kernel and the lower density bound at `k = 0`) enter as the
explicit hypothesis records `FJKernelLemma` and `LemLowK0` below.
-/

noncomputable section
open scoped BigOperators ENNReal NNReal
open MeasureTheory ProbabilityTheory Real Set Filter
open scoped Topology

namespace SmcBvs
namespace Cor2G
namespace FJ

/-! ## The statistics `(T_n, V_n)` and `(t, v)` (Step 1, `k = 0`) -/

/-- `t = T_n := n^{-1/2} ∑ U_i` (`t = Oᵀ U` with `O = 1/√n`). -/
def tStat (n : ℕ) (U : Fin n → ℝ) : ℝ := (√(n : ℝ))⁻¹ * ∑ i, U i

/-- `V_n := n^{-1/2} ∑ (U_i² - 1)`. -/
def VStat (n : ℕ) (U : Fin n → ℝ) : ℝ := (√(n : ℝ))⁻¹ * ∑ i, (U i ^ 2 - 1)

/-- `v := (ℓ - d)/√(2d)` with `ℓ = ‖O_⊥ᵀ U‖² = ‖U‖² - t²` and `d = n - 1`. -/
def vStat (n : ℕ) (U : Fin n → ℝ) : ℝ :=
  ((∑ i, U i ^ 2) - tStat n U ^ 2 - ((n : ℝ) - 1)) / √(2 * ((n : ℝ) - 1))

/-- The pair `(t, v)`. -/
def tvStat (n : ℕ) (U : Fin n → ℝ) : ℝ × ℝ := (tStat n U, vStat n U)

/-- The pair `(T_n, V_n)`. -/
def TVStat (n : ℕ) (U : Fin n → ℝ) : ℝ × ℝ := (tStat n U, VStat n U)

/-- Law of `(t, v)` when `U_1, …, U_n` are i.i.d. `ν`. -/
def tvLaw (ν : Measure ℝ) (n : ℕ) : Measure (ℝ × ℝ) :=
  (Measure.pi fun _ : Fin n => ν).map (tvStat n)

/-- The box `𝖱 = {‖t‖ ∨ |v| ≤ R}`. -/
def tvBox (R : ℝ) : Set (ℝ × ℝ) := {x | |x.1| ≤ R ∧ |x.2| ≤ R}

/-- `μ` has a Lebesgue density bounded by `C`: `μ E ≤ C · |E|` for every Borel `E`. -/
def DensLe (μ : Measure (ℝ × ℝ)) (C : ℝ) : Prop :=
  ∀ E : Set (ℝ × ℝ), MeasurableSet E → μ E ≤ ENNReal.ofReal C * volume E

lemma measurable_tStat (n : ℕ) : Measurable (tStat n) := by
  unfold tStat; fun_prop

lemma measurable_VStat (n : ℕ) : Measurable (VStat n) := by
  unfold VStat; fun_prop

lemma measurable_vStat (n : ℕ) : Measurable (vStat n) := by
  unfold vStat; have := measurable_tStat n; fun_prop

lemma measurable_tvStat (n : ℕ) : Measurable (tvStat n) :=
  (measurable_tStat n).prodMk (measurable_vStat n)

lemma measurable_TVStat (n : ℕ) : Measurable (TVStat n) :=
  (measurable_tStat n).prodMk (measurable_VStat n)

lemma measurableSet_tvBox (R : ℝ) : MeasurableSet (tvBox R) := by
  unfold tvBox
  exact (measurableSet_le (measurable_fst.abs) measurable_const).inter
    (measurableSet_le (measurable_snd.abs) measurable_const)

instance tvLaw_isProb (ν : Measure ℝ) [IsProbabilityMeasure ν] (n : ℕ) :
    IsProbabilityMeasure (tvLaw ν n) := by
  unfold tvLaw; infer_instance

/-! ## Hypothesis records for the external helpers -/

/-- **`A4:lemKernel` at `k = 0` (common kernel), for one `n`.** There is a Markov kernel `κ` from `(t, v)` to the
Gram statistic such that `P_n^H` is the mixture of `κ` over the law of `(t, v)` under the data and `G_n^H` is the
mixture of the same `κ` over the law of `(t, v)` under the Gaussian reference (`U` replaced by `g ~ N(0, I_n)`). -/
def FJKernelRep (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (μU : Measure ℝ) (n : ℕ) : Prop :=
  ∃ κ : Kernel (ℝ × ℝ) (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ), IsMarkovKernel κ ∧
    (P n).map gramHn = (tvLaw μU n).bind κ ∧
    (tr.iidLaw n).map gramHn = (tvLaw (gaussianReal 0 1) n).bind κ

/-- **`A4:lemKernel` (Step 1, `k = 0`, Householder reflection on `O_⊥`)** for the family `(FJ)`: proved from the
Householder construction of `GenericProb.lean` / `FamilyFG.lean` Step 1. -/
def FJKernelLemma (μU : Measure ℝ) : Prop :=
  ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
    CandidateProjection tr Q P → FamilyFJ tr Q μU → ∀ n : ℕ, 2 ≤ n → FJKernelRep tr P μU n

/-- The constant `c_g = (2π)^{-(k+1)/2} e^{-2}/8` of `A4:lemLow` at `k = 0`. -/
def cgK0 : ℝ := (√(2 * π))⁻¹ * exp (-2) / 8

lemma cgK0_pos : 0 < cgK0 := by
  unfold cgK0
  have : 0 < √(2 * π) := Real.sqrt_pos.2 (by positivity)
  positivity

/-- **`A4:lemLow` at `k = 0` (Step 3)**, in measure form: for `n ≥ 24` and `1 ≤ R ≤ √n/8`, the Gaussian-reference
law of `(t, v)` has density at least `c_g e^{-5R²}` on the box `𝖱`. -/
def LemLowK0 : Prop :=
  ∀ n : ℕ, 24 ≤ n → ∀ R : ℝ, 1 ≤ R → R ≤ √(n : ℝ) / 8 →
    ∀ E : Set (ℝ × ℝ), MeasurableSet E → E ⊆ tvBox R →
      ENNReal.ofReal (cgK0 * exp (-(5 * R ^ 2))) * volume E ≤ tvLaw (gaussianReal 0 1) n E

/-! ## The comparison `(A4.1)` -/

/-- **`(A4.1)`**: if `ν ≤ c ρ` on `S`, then `ν.bind κ B ≤ c · ρ.bind κ B + ν Sᶜ` for a Markov kernel `κ`. -/
lemma bind_le_of_box {β : Type*} [MeasurableSpace β] (ν ρ : Measure (ℝ × ℝ)) (κ : Kernel (ℝ × ℝ) β)
    [IsMarkovKernel κ] {S : Set (ℝ × ℝ)} (hS : MeasurableSet S) (c : ℝ≥0∞)
    (hνρ : ∀ E, MeasurableSet E → E ⊆ S → ν E ≤ c * ρ E) {B : Set β} (hB : MeasurableSet B) :
    ν.bind κ B ≤ c * ρ.bind κ B + ν Sᶜ := by
  rw [Measure.bind_apply hB κ.measurable.aemeasurable, Measure.bind_apply hB κ.measurable.aemeasurable]
  rw [← lintegral_add_compl (fun x => κ x B) hS]
  gcongr
  · have hle : ν.restrict S ≤ c • ρ.restrict S := by
      rw [Measure.le_iff]
      intro s hs
      rw [Measure.restrict_apply hs, Measure.smul_apply, Measure.restrict_apply hs, smul_eq_mul]
      exact hνρ _ (hs.inter hS) inter_subset_right
    calc ∫⁻ x in S, κ x B ∂ν ≤ ∫⁻ x, κ x B ∂(c • ρ.restrict S) := lintegral_mono' hle le_rfl
      _ = c * ∫⁻ x in S, κ x B ∂ρ := lintegral_smul_measure _ _
      _ ≤ c * ∫⁻ x, κ x B ∂ρ := by gcongr; exact Measure.restrict_le_self
  · calc ∫⁻ x in Sᶜ, κ x B ∂ν ≤ ∫⁻ _ in Sᶜ, 1 ∂ν := lintegral_mono fun x => prob_le_one
      _ = ν Sᶜ := by rw [setLIntegral_one]

/-- A Markov mixture of a probability measure gives mass at most one. -/
lemma bind_le_one {β : Type*} [MeasurableSpace β] (ν : Measure (ℝ × ℝ)) [IsProbabilityMeasure ν]
    (κ : Kernel (ℝ × ℝ) β) [IsMarkovKernel κ] {B : Set β} (hB : MeasurableSet B) :
    ν.bind κ B ≤ 1 := by
  rw [Measure.bind_apply hB κ.measurable.aemeasurable]
  calc ∫⁻ x, κ x B ∂ν ≤ ∫⁻ _, 1 ∂ν := lintegral_mono fun x => prob_le_one
    _ = 1 := by rw [lintegral_one, measure_univ]

/-! ## Step 1: the Jacobian of `(T_n, V_n) ↦ (t, v)` -/

/-- The bijection `(T, V) ↦ (T, (√n V + 1 - T²)/√(2(n-1)))`. -/
def tvOfTV (n : ℕ) (x : ℝ × ℝ) : ℝ × ℝ :=
  (x.1, (√(n : ℝ) * x.2 + 1 - x.1 ^ 2) / √(2 * ((n : ℝ) - 1)))

lemma measurable_tvOfTV (n : ℕ) : Measurable (tvOfTV n) := by
  unfold tvOfTV; fun_prop

lemma tvStat_eq (n : ℕ) (hn : 1 ≤ n) (U : Fin n → ℝ) : tvStat n U = tvOfTV n (TVStat n U) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hs : √(n : ℝ) ≠ 0 := (Real.sqrt_pos.2 hn').ne'
  simp only [tvStat, tvOfTV, TVStat, vStat, VStat, Prod.mk.injEq, true_and]
  congr 1
  rw [← mul_assoc, mul_inv_cancel₀ hs, one_mul, Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  ring

/-- Volume of the preimage under `tvOfTV`: the Jacobian factor `√(2(n-1)/n) ≤ √2`. -/
lemma volume_preimage_tvOfTV_le (n : ℕ) (hn : 2 ≤ n) {E : Set (ℝ × ℝ)} (hE : MeasurableSet E) :
    volume (tvOfTV n ⁻¹' E) ≤ ENNReal.ofReal √2 * volume E := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a = √(2 * ((n : ℝ) - 1)) := ⟨_, rfl⟩
  have ha0 : 0 < a := by rw [ha]; exact Real.sqrt_pos.2 (by linarith)
  have hsn : 0 < √(n : ℝ) := Real.sqrt_pos.2 (by linarith)
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = √(n : ℝ) / a := ⟨_, rfl⟩
  have hc0 : c ≠ 0 := by rw [hc]; exact (div_pos hsn ha0).ne'
  have hcinv : |c⁻¹| ≤ √2 := by
    rw [hc, inv_div, abs_of_pos (div_pos ha0 hsn), div_le_iff₀ hsn, ha, ← Real.sqrt_mul (by norm_num)]
    exact Real.sqrt_le_sqrt (by nlinarith)
  have key : ∀ T V : ℝ, tvOfTV n (T, V) = (T, c * V + (1 - T ^ 2) / a) := by
    intro T V
    show (T, (√(n : ℝ) * V + 1 - T ^ 2) / √(2 * ((n : ℝ) - 1))) = _
    rw [← ha, hc]
    congr 1
    ring
  rw [Measure.volume_eq_prod, Measure.prod_apply ((measurable_tvOfTV n) hE), Measure.prod_apply hE]
  rw [← lintegral_const_mul _ (measurable_measure_prodMk_left hE)]
  refine lintegral_mono fun T => ?_
  have hsec : Prod.mk T ⁻¹' (tvOfTV n ⁻¹' E) =
      (fun V => c * V) ⁻¹' ((fun w => w + (1 - T ^ 2) / a) ⁻¹' (Prod.mk T ⁻¹' E)) := by
    ext V
    simp only [mem_preimage]
    rw [key]
  rw [hsec, Real.volume_preimage_mul_left hc0, measure_preimage_add_right]
  exact mul_le_mul_of_nonneg_right (ENNReal.ofReal_le_ofReal hcinv) zero_le

/-- **Step 1 (Jacobian):** if `(T_n, V_n)` has density `≤ C`, then `(t, v)` has density `≤ √2 C`. -/
lemma tvLaw_densLe_of_TV (ν : Measure ℝ) (n : ℕ) (hn : 2 ≤ n) {C : ℝ} (hC : 0 ≤ C)
    (h : DensLe ((Measure.pi fun _ : Fin n => ν).map (TVStat n)) C) :
    DensLe (tvLaw ν n) (√2 * C) := by
  intro E hE
  have hfun : tvStat n = tvOfTV n ∘ TVStat n := funext fun U => tvStat_eq n (by omega) U
  rw [tvLaw, hfun, ← Measure.map_map (measurable_tvOfTV n) (measurable_TVStat n),
    Measure.map_apply (measurable_tvOfTV n) hE]
  calc _ ≤ ENNReal.ofReal C * volume (tvOfTV n ⁻¹' E) := h _ ((measurable_tvOfTV n) hE)
    _ ≤ ENNReal.ofReal C * (ENNReal.ofReal √2 * volume E) := by
        gcongr; exact volume_preimage_tvOfTV_le n hn hE
    _ = ENNReal.ofReal (√2 * C) * volume E := by
        rw [← mul_assoc, ← ENNReal.ofReal_mul hC, mul_comm C]

/-! ## Step 4: Gaussian-type tails of `(t, v)` via Hoeffding -/

/-- Hoeffding's inequality (`A4:lemHoef`(b)) for `∑ f(U_i)`, `U_i` i.i.d. `ν`, `f(U) ∈ [a, b]`, `E f(U) = 0`
(from Mathlib's Hoeffding lemma and inequality). -/
lemma hoeffding_pi (ν : Measure ℝ) [IsProbabilityMeasure ν] (n : ℕ) {f : ℝ → ℝ} (hf : Measurable f)
    {a b : ℝ} (hab : ∀ᵐ u ∂ν, f u ∈ Icc a b) (hmean : ∫ u, f u ∂ν = 0) {ε : ℝ} (hε : 0 ≤ ε) :
    (Measure.pi fun _ : Fin n => ν) {U | ε ≤ ∑ i, f (U i)} ≤
      ENNReal.ofReal (exp (-ε ^ 2 / (2 * (n * (|b - a| / 2) ^ 2)))) := by
  have hind : iIndepFun (fun (i : Fin n) (U : Fin n → ℝ) => f (U i)) (Measure.pi fun _ : Fin n => ν) :=
    iIndepFun_pi (X := fun _ => f) (fun _ => hf.aemeasurable)
  have hsub : ∀ i ∈ (Finset.univ : Finset (Fin n)),
      HasSubgaussianMGF (fun U : Fin n → ℝ => f (U i)) ((‖b - a‖₊ / 2) ^ 2)
        (Measure.pi fun _ : Fin n => ν) := by
    intro i _
    refine hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero (hf.comp (measurable_pi_apply i)).aemeasurable
      ?_ ?_
    · exact (Measure.tendsto_eval_ae_ae (μ := fun _ : Fin n => ν) (i := i)).eventually hab
    · have hmp := measurePreserving_eval (fun _ : Fin n => ν) i
      show ∫ U, f (U i) ∂(Measure.pi fun _ : Fin n => ν) = 0
      calc ∫ U, f (U i) ∂(Measure.pi fun _ : Fin n => ν)
          = ∫ u, f u ∂((Measure.pi fun _ : Fin n => ν).map (Function.eval i)) :=
            (integral_map (measurable_pi_apply i).aemeasurable hf.aestronglyMeasurable).symm
        _ = ∫ u, f u ∂ν := by rw [hmp.map_eq]
        _ = 0 := hmean
  have h := HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun hind hsub hε
  rw [measureReal_def] at h
  rw [ENNReal.le_ofReal_iff_toReal_le (measure_ne_top _ _) (exp_pos _).le]
  have hS : ((∑ _i ∈ (Finset.univ : Finset (Fin n)), ((‖b - a‖₊ / 2) ^ 2 : ℝ≥0) : ℝ≥0) : ℝ) =
      n * (|b - a| / 2) ^ 2 := by
    simp [Real.norm_eq_abs]
  rw [hS] at h
  exact h

/-- The tail constant `c_t^{FJ} = min(1/(2c_U²), 9/(8c_U⁴))`. -/
def ctFJ (cU : ℝ) : ℝ := min (1 / (2 * cU ^ 2)) (9 / (8 * cU ^ 4))

lemma ctFJ_pos {cU : ℝ} (hcU : 0 < cU) : 0 < ctFJ cU := by
  unfold ctFJ; positivity

lemma sqrt_ge_eight {n : ℝ} (hn : 64 ≤ n) : 8 ≤ √n := by
  rw [show (8 : ℝ) = √64 by rw [show (64 : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  exact Real.sqrt_le_sqrt hn

/-- Deterministic part of Step 4 (step (3) of `A4:lemTail` with `r = 1`): outside the box, either `|∑ U_i| ≥ R√n`
or `|∑ (U_i² - 1)| ≥ ¾ R√n`. -/
lemma box_compl_subset (n : ℕ) (hn : 64 ≤ n) {R : ℝ} (hR1 : 1 ≤ R) (hRn : R ≤ √(n : ℝ) / 8)
    (U : Fin n → ℝ) (hU : tvStat n U ∉ tvBox R) :
    R * √(n : ℝ) ≤ ∑ i, U i ∨ R * √(n : ℝ) ≤ ∑ i, -U i ∨
      3 / 4 * R * √(n : ℝ) ≤ ∑ i, (U i ^ 2 - 1) ∨ 3 / 4 * R * √(n : ℝ) ≤ ∑ i, -(U i ^ 2 - 1) := by
  have hn' : (64 : ℝ) ≤ n := by exact_mod_cast hn
  have hsn : 0 < √(n : ℝ) := Real.sqrt_pos.2 (by linarith)
  have hsn8 : 8 ≤ √(n : ℝ) := sqrt_ge_eight hn'
  simp only [tvBox, mem_setOf_eq, tvStat, not_and_or, not_le] at hU
  rw [Finset.sum_neg_distrib, Finset.sum_neg_distrib]
  by_cases ht : R < |tStat n U|
  · have hSabs : R * √(n : ℝ) < |∑ i, U i| := by
      have : tStat n U = (∑ i, U i) / √(n : ℝ) := by rw [tStat, div_eq_inv_mul]
      rw [this, abs_div, abs_of_pos hsn, lt_div_iff₀ hsn] at ht
      exact ht
    rcases lt_abs.1 hSabs with h | h
    · exact Or.inl h.le
    · exact Or.inr (Or.inl h.le)
  · have ht' : |tStat n U| ≤ R := not_lt.1 ht
    have hv : R < |vStat n U| := hU.resolve_left ht
    obtain ⟨a, ha⟩ : ∃ a : ℝ, a = √(2 * ((n : ℝ) - 1)) := ⟨_, rfl⟩
    have ha' : √(n : ℝ) ≤ a := by rw [ha]; exact Real.sqrt_le_sqrt (by linarith)
    have ha0 : 0 < a := lt_of_lt_of_le hsn ha'
    have hva : vStat n U * a = (∑ i, (U i ^ 2 - 1)) + 1 - tStat n U ^ 2 := by
      rw [vStat, ← ha, div_mul_cancel₀ _ ha0.ne', Finset.sum_sub_distrib]
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
      ring
    have ht2 : tStat n U ^ 2 ≤ R ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) ht' 2
    have hR2 : R ^ 2 ≤ R * √(n : ℝ) / 8 := by
      have := mul_le_mul_of_nonneg_left hRn (by linarith : (0 : ℝ) ≤ R); nlinarith
    have h1 : 1 ≤ R * √(n : ℝ) / 8 := by nlinarith
    have hvabs : R * a < |(∑ i, (U i ^ 2 - 1)) + 1 - tStat n U ^ 2| := by
      rw [← hva, abs_mul, abs_of_pos ha0]
      exact mul_lt_mul_of_pos_right hv ha0
    have hRa : R * √(n : ℝ) ≤ R * a := mul_le_mul_of_nonneg_left ha' (by linarith)
    have habs := abs_sub_abs_le_abs_sub ((∑ i, (U i ^ 2 - 1)) + 1 - tStat n U ^ 2) (1 - tStat n U ^ 2)
    rw [show (∑ i, (U i ^ 2 - 1)) + 1 - tStat n U ^ 2 - (1 - tStat n U ^ 2) = ∑ i, (U i ^ 2 - 1) by ring]
      at habs
    have h1t : |1 - tStat n U ^ 2| ≤ 1 + R ^ 2 := by
      rw [abs_le]; constructor <;> nlinarith [sq_nonneg (tStat n U)]
    have : 3 / 4 * R * √(n : ℝ) < |∑ i, (U i ^ 2 - 1)| := by linarith
    rcases lt_abs.1 this with h | h
    · exact Or.inr (Or.inr (Or.inl h.le))
    · exact Or.inr (Or.inr (Or.inr h.le))

/-- **Step 4 (`P{(t, v) ∉ 𝖱} ≤ 4 e^{-c_t^{FJ} R²}`)** for `n ≥ 64` and `1 ≤ R ≤ √n/8`. -/
lemma tvLaw_box_compl_le (μU : Measure ℝ) [IsProbabilityMeasure μU] (hmean : ∫ u, u ∂μU = 0)
    (hvar : ∫ u, u ^ 2 ∂μU = 1) {cU : ℝ} (hcU : 0 < cU) (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU)
    (n : ℕ) (hn : 64 ≤ n) {R : ℝ} (hR1 : 1 ≤ R) (hRn : R ≤ √(n : ℝ) / 8) :
    tvLaw μU n (tvBox R)ᶜ ≤ ENNReal.ofReal (4 * exp (-(ctFJ cU * R ^ 2))) := by
  have hn' : (64 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have hn0 : (n : ℝ) ≠ 0 := hnpos.ne'
  have hc0 : cU ≠ 0 := hcU.ne'
  have hsq : √(n : ℝ) ^ 2 = n := Real.sq_sqrt hnpos.le
  rw [tvLaw, Measure.map_apply (measurable_tvStat n) (measurableSet_tvBox R).compl]
  have hsub : tvStat n ⁻¹' (tvBox R)ᶜ ⊆
      ({U | R * √(n : ℝ) ≤ ∑ i, U i} ∪ {U | R * √(n : ℝ) ≤ ∑ i, -U i}) ∪
      ({U | 3 / 4 * R * √(n : ℝ) ≤ ∑ i, (U i ^ 2 - 1)} ∪
        {U | 3 / 4 * R * √(n : ℝ) ≤ ∑ i, -(U i ^ 2 - 1)}) := by
    intro U hU
    rcases box_compl_subset n hn hR1 hRn U hU with h | h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  have hU2int : Integrable (fun u : ℝ => u ^ 2) μU :=
    Integrable.of_integral_ne_zero (by rw [hvar]; norm_num)
  have hb1 : ∀ᵐ u ∂μU, id u ∈ Icc (-cU) cU := by
    filter_upwards [hsupp] with u hu using abs_le.1 hu
  have hb2 : ∀ᵐ u ∂μU, -u ∈ Icc (-cU) cU := by
    filter_upwards [hsupp] with u hu
    exact ⟨by linarith [(abs_le.1 hu).2], by linarith [(abs_le.1 hu).1]⟩
  have hsq_le : ∀ u : ℝ, |u| ≤ cU → u ^ 2 ≤ cU ^ 2 := fun u hu => by
    rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hu 2
  have hb3 : ∀ᵐ u ∂μU, u ^ 2 - 1 ∈ Icc (-1) (cU ^ 2 - 1) := by
    filter_upwards [hsupp] with u hu
    exact ⟨by nlinarith [sq_nonneg u], by linarith [hsq_le u hu]⟩
  have hb4 : ∀ᵐ u ∂μU, -(u ^ 2 - 1) ∈ Icc (1 - cU ^ 2) 1 := by
    filter_upwards [hsupp] with u hu
    exact ⟨by linarith [hsq_le u hu], by nlinarith [sq_nonneg u]⟩
  have hm1 : ∫ u, id u ∂μU = 0 := hmean
  have hm2 : ∫ u, (u ^ 2 - 1) ∂μU = 0 := by
    rw [integral_sub hU2int (integrable_const _), hvar]; simp
  have hm1n : ∫ u, -u ∂μU = 0 := by rw [integral_neg, hmean, neg_zero]
  have hm2n : ∫ u, -(u ^ 2 - 1) ∂μU = 0 := by rw [integral_neg, hm2, neg_zero]
  have hε1 : 0 ≤ R * √(n : ℝ) := by positivity
  have hε2 : 0 ≤ 3 / 4 * R * √(n : ℝ) := by positivity
  have e1 := hoeffding_pi μU n measurable_id hb1 hm1 hε1
  have e2 := hoeffding_pi μU n measurable_neg hb2 hm1n hε1
  have e3 := hoeffding_pi μU n (f := fun u => u ^ 2 - 1) (by fun_prop) hb3 hm2 hε2
  have e4 := hoeffding_pi μU n (f := fun u => -(u ^ 2 - 1)) (by fun_prop) hb4 hm2n hε2
  simp only [id] at e1
  -- the exponents
  have hc1 : ctFJ cU ≤ 1 / (2 * cU ^ 2) := min_le_left _ _
  have hc2 : ctFJ cU ≤ 9 / (8 * cU ^ 4) := min_le_right _ _
  have hk1 : -(R * √(n : ℝ)) ^ 2 / (2 * (n * (|cU - -cU| / 2) ^ 2)) ≤ -(ctFJ cU * R ^ 2) := by
    have e : (R * √(n : ℝ)) ^ 2 / (2 * (n * (|cU - -cU| / 2) ^ 2)) = 1 / (2 * cU ^ 2) * R ^ 2 := by
      rw [show cU - -cU = 2 * cU by ring, abs_of_pos (by linarith : (0 : ℝ) < 2 * cU), mul_pow, hsq]
      field_simp
    rw [neg_div, e]
    have := mul_le_mul_of_nonneg_right hc1 (sq_nonneg R); linarith
  have hk2 : -(3 / 4 * R * √(n : ℝ)) ^ 2 / (2 * (n * (|cU ^ 2 - 1 - -1| / 2) ^ 2)) ≤
      -(ctFJ cU * R ^ 2) := by
    have e : (3 / 4 * R * √(n : ℝ)) ^ 2 / (2 * (n * (|cU ^ 2 - 1 - -1| / 2) ^ 2)) =
        9 / (8 * cU ^ 4) * R ^ 2 := by
      rw [show cU ^ 2 - 1 - -1 = cU ^ 2 by ring, abs_of_pos (by positivity : (0 : ℝ) < cU ^ 2), mul_pow, hsq]
      field_simp
      ring
    rw [neg_div, e]
    have := mul_le_mul_of_nonneg_right hc2 (sq_nonneg R); linarith
  have hk3 : -(3 / 4 * R * √(n : ℝ)) ^ 2 / (2 * (n * (|1 - (1 - cU ^ 2)| / 2) ^ 2)) ≤
      -(ctFJ cU * R ^ 2) := by
    rw [show 1 - (1 - cU ^ 2) = cU ^ 2 - 1 - -1 by ring]; exact hk2
  calc (Measure.pi fun _ : Fin n => μU) (tvStat n ⁻¹' (tvBox R)ᶜ)
      ≤ (Measure.pi fun _ : Fin n => μU)
          (({U | R * √(n : ℝ) ≤ ∑ i, U i} ∪ {U | R * √(n : ℝ) ≤ ∑ i, -U i}) ∪
          ({U | 3 / 4 * R * √(n : ℝ) ≤ ∑ i, (U i ^ 2 - 1)} ∪
            {U | 3 / 4 * R * √(n : ℝ) ≤ ∑ i, -(U i ^ 2 - 1)})) := measure_mono hsub
    _ ≤ ((Measure.pi fun _ : Fin n => μU) {U | R * √(n : ℝ) ≤ ∑ i, U i} +
          (Measure.pi fun _ : Fin n => μU) {U | R * √(n : ℝ) ≤ ∑ i, -U i}) +
          ((Measure.pi fun _ : Fin n => μU) {U | 3 / 4 * R * √(n : ℝ) ≤ ∑ i, (U i ^ 2 - 1)} +
            (Measure.pi fun _ : Fin n => μU) {U | 3 / 4 * R * √(n : ℝ) ≤ ∑ i, -(U i ^ 2 - 1)}) := by
        refine (measure_union_le _ _).trans ?_
        exact add_le_add (measure_union_le _ _) (measure_union_le _ _)
    _ ≤ (ENNReal.ofReal (exp (-(ctFJ cU * R ^ 2))) + ENNReal.ofReal (exp (-(ctFJ cU * R ^ 2)))) +
          (ENNReal.ofReal (exp (-(ctFJ cU * R ^ 2))) + ENNReal.ofReal (exp (-(ctFJ cU * R ^ 2)))) := by
        refine add_le_add (add_le_add ?_ ?_) (add_le_add ?_ ?_)
        · exact e1.trans (ENNReal.ofReal_le_ofReal (exp_le_exp.2 hk1))
        · exact e2.trans (ENNReal.ofReal_le_ofReal (exp_le_exp.2 hk1))
        · exact e3.trans (ENNReal.ofReal_le_ofReal (exp_le_exp.2 hk2))
        · exact e4.trans (ENNReal.ofReal_le_ofReal (exp_le_exp.2 hk3))
    _ = ENNReal.ofReal (4 * exp (-(ctFJ cU * R ^ 2))) := by
        rw [← ENNReal.ofReal_add (exp_pos _).le (exp_pos _).le,
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring

/-! ## Step 5: clip optimisation -/

/-- **Step 5 (clip optimisation of `R`)**: from `p ≤ A e^{5R²} g + 4 e^{-c_t R²}` for all `1 ≤ R ≤ √n/8` and `p ≤ 1`,
`p ≤ C_K g^γ + 4 e^{-(c_t/64) n}` with `γ = c_t/(5 + c_t)` and `C_K = max(A + 4, e^{c_t})`. -/
lemma clip_opt {A ct : ℝ} (hA : 0 ≤ A) (hct : 0 < ct) {n : ℝ} (hn : 64 ≤ n) {p g : ℝ} (hg0 : 0 ≤ g)
    (hg1 : g ≤ 1) (hp1 : p ≤ 1)
    (h : ∀ R : ℝ, 1 ≤ R → R ≤ √n / 8 → p ≤ A * exp (5 * R ^ 2) * g + 4 * exp (-(ct * R ^ 2))) :
    p ≤ max (A + 4) (exp ct) * g ^ (ct / (5 + ct)) + 4 * exp (-(ct / 64 * n)) := by
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a = 5 + ct := ⟨_, rfl⟩
  have ha0 : 0 < a := by rw [ha]; linarith
  rw [← ha]
  obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, γ = ct / a := ⟨_, rfl⟩
  rw [← hγ]
  have hγ0 : 0 < γ := by rw [hγ]; exact div_pos hct ha0
  have hγ' : γ = 1 - 5 / a := by
    rw [hγ, eq_sub_iff_add_eq, ← add_div, show ct + 5 = a by rw [ha]; ring, div_self ha0.ne']
  have hsn : √n / 8 = √(n / 64) := by
    rw [Real.sqrt_div' _ (by norm_num : (0 : ℝ) ≤ 64), show (64 : ℝ) = 8 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num)]
  have hsn1 : 1 ≤ √n / 8 := by
    rw [hsn, show (1 : ℝ) = √1 by simp]; exact Real.sqrt_le_sqrt (by linarith)
  have hsn2 : (√n / 8) ^ 2 = n / 64 := by rw [hsn, Real.sq_sqrt (by linarith)]
  have hCK1 : A + 4 ≤ max (A + 4) (exp ct) := le_max_left _ _
  have hCK2 : exp ct ≤ max (A + 4) (exp ct) := le_max_right _ _
  have hgpow0 : 0 ≤ g ^ γ := Real.rpow_nonneg hg0 _
  have hexpn : exp (-(ct * (n / 64))) = exp (-(ct / 64 * n)) := by congr 1; ring
  rcases hg0.eq_or_lt with hg | hg
  · -- `g = 0`: upper clip `R² = n/64`
    subst hg
    have := h (√n / 8) hsn1 le_rfl
    rw [hsn2, mul_zero, zero_add, hexpn] at this
    have : 0 ≤ max (A + 4) (exp ct) * (0 : ℝ) ^ γ := mul_nonneg (le_trans (by linarith) hCK1) hgpow0
    linarith
  · obtain ⟨L, hL⟩ : ∃ L : ℝ, L = -Real.log g := ⟨_, rfl⟩
    have hL0 : 0 ≤ L := by rw [hL, neg_nonneg]; exact Real.log_nonpos hg.le hg1
    have hgL : g = exp (-L) := by rw [hL, neg_neg, Real.exp_log hg]
    have hgγ : g ^ γ = exp (-(γ * L)) := by
      rw [Real.rpow_def_of_pos hg, hL]; congr 1; ring
    by_cases hlow : L < a
    · -- lower clip: `g^γ > e^{-c_t}`, `p ≤ 1 ≤ e^{c_t} g^γ`
      have h1 : 1 ≤ exp ct * g ^ γ := by
        rw [hgγ, ← Real.exp_add]
        apply Real.one_le_exp
        have : γ * L ≤ γ * a := mul_le_mul_of_nonneg_left hlow.le hγ0.le
        have hγa : γ * a = ct := by rw [hγ, div_mul_cancel₀ _ ha0.ne']
        linarith
      have := mul_le_mul_of_nonneg_right hCK2 hgpow0
      have : 0 ≤ 4 * exp (-(ct / 64 * n)) := by positivity
      linarith
    · have hLa : a ≤ L := not_lt.1 hlow
      by_cases hup : n / 64 < L / a
      · -- upper clip `R² = n/64`
        have := h (√n / 8) hsn1 le_rfl
        rw [hsn2, hexpn] at this
        have h5 : exp (5 * (n / 64)) * g ≤ g ^ γ := by
          rw [hgγ, hgL, ← Real.exp_add]
          apply Real.exp_le_exp.2
          have h1 : 5 * (n / 64) ≤ 5 * (L / a) := by linarith
          have h2 : 5 * (L / a) + -L = -(γ * L) := by rw [hγ']; ring
          linarith
        have h6 : A * exp (5 * (n / 64)) * g ≤ A * g ^ γ := by
          rw [mul_assoc]; exact mul_le_mul_of_nonneg_left h5 hA
        have := mul_le_mul_of_nonneg_right (le_trans (by linarith : A ≤ A + 4) hCK1) hgpow0
        linarith
      · -- no clip: `R² = L/a`
        have hup' : L / a ≤ n / 64 := not_lt.1 hup
        have hR2 : √(L / a) ^ 2 = L / a := Real.sq_sqrt (div_nonneg hL0 ha0.le)
        have hR1 : 1 ≤ √(L / a) := by
          rw [show (1 : ℝ) = √1 by simp]; apply Real.sqrt_le_sqrt; rw [le_div_iff₀ ha0]; linarith
        have hRn : √(L / a) ≤ √n / 8 := by rw [hsn]; exact Real.sqrt_le_sqrt hup'
        have := h (√(L / a)) hR1 hRn
        rw [hR2] at this
        have e1 : exp (5 * (L / a)) * g = g ^ γ := by
          rw [hgγ, hgL, ← Real.exp_add]; congr 1; rw [hγ']; ring
        have e2 : exp (-(ct * (L / a))) = g ^ γ := by
          rw [hgγ]; congr 1; rw [hγ]; ring
        have e3 : A * exp (5 * (L / a)) * g + 4 * exp (-(ct * (L / a))) = (A + 4) * g ^ γ := by
          rw [mul_assoc, e1, e2]; ring
        have := mul_le_mul_of_nonneg_right hCK1 hgpow0
        have : 0 ≤ 4 * exp (-(ct / 64 * n)) := by positivity
        linarith

/-! ## Step 2: in-house Fourier bound (Steps 2a–2e) -/


/-! ### Elementary complex exponentials `eI x = e^{ix}` -/

/-- `eI x = e^{i x}`. -/
def eI (x : ℝ) : ℂ := Complex.exp (Complex.I * x)

lemma norm_eI (x : ℝ) : ‖eI x‖ = 1 := Complex.norm_exp_I_mul_ofReal x

lemma eI_add (a b : ℝ) : eI (a + b) = eI a * eI b := by
  simp only [eI, Complex.ofReal_add, mul_add, Complex.exp_add]

lemma eI_sum {ι : Type*} (s : Finset ι) (a : ι → ℝ) : eI (∑ i ∈ s, a i) = ∏ i ∈ s, eI (a i) := by
  simp only [eI, Complex.ofReal_sum, Finset.mul_sum, Complex.exp_sum]

lemma eI_neg (x : ℝ) : eI (-x) = (starRingEnd ℂ) (eI x) := by
  rw [eI, eI, ← Complex.exp_conj, map_mul, Complex.conj_I, Complex.conj_ofReal]
  congr 1; push_cast; ring

lemma continuous_eI : Continuous eI := by unfold eI; fun_prop

lemma measurable_eI : Measurable eI := continuous_eI.measurable

lemma norm_eI_sub_le (a b : ℝ) : ‖eI a - eI b‖ ≤ |a - b| := by
  have h : eI a - eI b = eI b * (eI (a - b) - 1) := by
    rw [mul_sub, ← eI_add, mul_one, add_sub_cancel]
  rw [h, norm_mul, norm_eI, one_mul, ← Real.norm_eq_abs]
  exact Real.norm_exp_I_mul_ofReal_sub_one_le

lemma integrable_eI_comp {α : Type*} [MeasurableSpace α] (μ : Measure α) [IsFiniteMeasure μ] {g : α → ℝ}
    (hg : Measurable g) : Integrable (fun w => eI (g w)) μ :=
  Integrable.of_bound (measurable_eI.comp hg).aestronglyMeasurable 1
    (ae_of_all _ fun w => (norm_eI _).le)

lemma norm_integral_eI_le {α : Type*} [MeasurableSpace α] (μ : Measure α) [IsProbabilityMeasure μ]
    (g : α → ℝ) : ‖∫ w, eI (g w) ∂μ‖ ≤ 1 := by
  refine (norm_integral_le_of_norm_le_const (C := 1) (ae_of_all _ fun w => (norm_eI _).le)).trans ?_
  simp

/-! ### The vector `ξ = (U, U² - 1)` and its characteristic function `φ` -/

/-- `ξ(u) = (u, u² - 1)`. -/
def xi (u : ℝ) : ℝ × ℝ := (u, u ^ 2 - 1)

/-- `z · x` on `ℝ²`. -/
def dot2 (z x : ℝ × ℝ) : ℝ := z.1 * x.1 + z.2 * x.2

/-- Euclidean `‖z‖² = z₁² + z₂²`. -/
def nsq (z : ℝ × ℝ) : ℝ := z.1 ^ 2 + z.2 ^ 2

lemma nsq_nonneg (z : ℝ × ℝ) : 0 ≤ nsq z := by unfold nsq; positivity

lemma measurable_dot2_xi (z : ℝ × ℝ) : Measurable fun u => dot2 z (xi u) := by
  show Measurable fun u : ℝ => z.1 * u + z.2 * (u ^ 2 - 1); fun_prop

/-- `φ(z) := E e^{i z·ξ}`. -/
def charXi (μU : Measure ℝ) (z : ℝ × ℝ) : ℂ := ∫ u, eI (dot2 z (xi u)) ∂μU

lemma norm_charXi_le (μU : Measure ℝ) [IsProbabilityMeasure μU] (z : ℝ × ℝ) : ‖charXi μU z‖ ≤ 1 :=
  norm_integral_eI_le μU _

/-- `|φ(z) - φ(z')| ≤ c_ξ ‖z - z'‖` with `c_ξ = c_U + c_U² + 1` (sup norm on `ℝ²`). -/
lemma charXi_lipschitz (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ} (hcU : 0 ≤ cU)
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) (z z' : ℝ × ℝ) :
    ‖charXi μU z - charXi μU z'‖ ≤ (cU + cU ^ 2 + 1) * ‖z - z'‖ := by
  unfold charXi
  rw [← integral_sub (integrable_eI_comp μU (measurable_dot2_xi z))
    (integrable_eI_comp μU (measurable_dot2_xi z'))]
  refine (norm_integral_le_of_norm_le_const (C := (cU + cU ^ 2 + 1) * ‖z - z'‖) ?_).trans (by simp)
  have hd : ‖z - z'‖ = max |z.1 - z'.1| |z.2 - z'.2| := by
    rw [Prod.norm_def]; simp [Real.norm_eq_abs]
  have h1 : |z.1 - z'.1| ≤ ‖z - z'‖ := hd ▸ le_max_left _ _
  have h2 : |z.2 - z'.2| ≤ ‖z - z'‖ := hd ▸ le_max_right _ _
  filter_upwards [hsupp] with u hu
  refine (norm_eI_sub_le _ _).trans ?_
  have e : dot2 z (xi u) - dot2 z' (xi u) = (z.1 - z'.1) * u + (z.2 - z'.2) * (u ^ 2 - 1) := by
    simp only [dot2, xi]; ring
  rw [e]
  have hu2 : |u ^ 2 - 1| ≤ cU ^ 2 + 1 := by
    have := mul_self_le_mul_self (abs_nonneg u) hu
    rw [abs_le]; constructor <;> nlinarith [sq_abs u, abs_nonneg u, sq_nonneg u]
  calc |(z.1 - z'.1) * u + (z.2 - z'.2) * (u ^ 2 - 1)|
      ≤ |z.1 - z'.1| * |u| + |z.2 - z'.2| * |u ^ 2 - 1| := by
        rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
    _ ≤ ‖z - z'‖ * cU + ‖z - z'‖ * (cU ^ 2 + 1) := by gcongr
    _ = (cU + cU ^ 2 + 1) * ‖z - z'‖ := by ring

lemma continuous_charXi (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ} (hcU : 0 ≤ cU)
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) : Continuous (charXi μU) := by
  have hK : 0 ≤ cU + cU ^ 2 + 1 := by positivity
  refine (LipschitzWith.of_dist_le_mul (K := ⟨cU + cU ^ 2 + 1, hK⟩) fun z z' => ?_).continuous
  rw [dist_eq_norm, dist_eq_norm]
  exact charXi_lipschitz μU hcU hsupp z z'

/-- The characteristic function of `(T_n, V_n) = n^{-1/2} ∑ ξ(U_i)` is `φ(z/√n)^n`. -/
lemma integral_eI_TV (μU : Measure ℝ) [IsProbabilityMeasure μU] (n : ℕ) (z : ℝ × ℝ) :
    ∫ U, eI (dot2 z ((√(n : ℝ))⁻¹ * ∑ i, U i, (√(n : ℝ))⁻¹ * ∑ i, (U i ^ 2 - 1)))
        ∂(Measure.pi fun _ : Fin n => μU) = charXi μU ((√(n : ℝ))⁻¹ • z) ^ n := by
  have h : ∀ U : Fin n → ℝ,
      eI (dot2 z ((√(n : ℝ))⁻¹ * ∑ i, U i, (√(n : ℝ))⁻¹ * ∑ i, (U i ^ 2 - 1))) =
        ∏ i, eI (dot2 ((√(n : ℝ))⁻¹ • z) (xi (U i))) := by
    intro U
    rw [← eI_sum]
    congr 1
    simp only [dot2, xi, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Finset.mul_sum,
      ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  simp_rw [h]
  rw [integral_fintype_prod_eq_prod (fun _ u => eI (dot2 ((√(n : ℝ))⁻¹ • z) (xi u)))]
  simp [charXi]

/-! ### (2a) The sum of three terms has a bounded density -/

/-- `μ ≤ c • μ'` transfers to lower integrals. -/
lemma lintegral_le_of_le_smul {α : Type*} [MeasurableSpace α] {μ μ' : Measure α} {c : ℝ≥0∞}
    (h : μ ≤ c • μ') (f : α → ℝ≥0∞) : ∫⁻ x, f x ∂μ ≤ c * ∫⁻ x, f x ∂μ' := by
  calc ∫⁻ x, f x ∂μ ≤ ∫⁻ x, f x ∂(c • μ') := lintegral_mono' h le_rfl
    _ = c * ∫⁻ x, f x ∂μ' := by rw [lintegral_smul_measure, smul_eq_mul]

lemma lintegral_prod_le_of_le_smul {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {μ μ' : Measure α} {ν ν' : Measure β} [SFinite ν] [SFinite ν'] {c c' : ℝ≥0∞}
    (hμ : μ ≤ c • μ') (hν : ν ≤ c' • ν') {G : α × β → ℝ≥0∞} (hG : Measurable G) :
    ∫⁻ p, G p ∂(μ.prod ν) ≤ c * c' * ∫⁻ p, G p ∂(μ'.prod ν') := by
  rw [lintegral_prod _ hG.aemeasurable, lintegral_prod _ hG.aemeasurable]
  calc ∫⁻ x, ∫⁻ y, G (x, y) ∂ν ∂μ ≤ ∫⁻ x, c' * ∫⁻ y, G (x, y) ∂ν' ∂μ :=
        lintegral_mono fun x => lintegral_le_of_le_smul hν _
    _ ≤ c * ∫⁻ x, c' * ∫⁻ y, G (x, y) ∂ν' ∂μ' := lintegral_le_of_le_smul hμ _
    _ = c * c' * ∫⁻ x, ∫⁻ y, G (x, y) ∂ν' ∂μ' := by
        rw [lintegral_const_mul _ hG.lintegral_prod_right', mul_assoc]

lemma withDensity_le_smul_volume {f : ℝ → ℝ} {Mf : ℝ} (hfM : ∀ u, f u ≤ Mf) :
    volume.withDensity (fun u => ENNReal.ofReal (f u)) ≤ ENNReal.ofReal Mf • (volume : Measure ℝ) := by
  rw [Measure.le_iff]
  intro s hs
  rw [withDensity_apply _ hs, Measure.smul_apply, smul_eq_mul, ← setLIntegral_const]
  exact lintegral_mono fun u => ENNReal.ofReal_le_ofReal (hfM u)

/-- `∫⁻ f(c x) dx = |c⁻¹| ∫⁻ f` on `ℝ`. -/
lemma lintegral_comp_mul_left' (f : ℝ → ℝ≥0∞) {c : ℝ} (hc : c ≠ 0) :
    ∫⁻ x, f (c * x) = ENNReal.ofReal |c⁻¹| * ∫⁻ x, f x := by
  have h := lintegral_map_equiv f (Homeomorph.mulLeft₀ c hc).toMeasurableEquiv (μ := volume)
  have hm : Measure.map ((Homeomorph.mulLeft₀ c hc).toMeasurableEquiv) volume =
      ENNReal.ofReal |c⁻¹| • (volume : Measure ℝ) := Real.map_volume_mul_left hc
  rw [hm, lintegral_smul_measure, smul_eq_mul] at h
  rw [h]; rfl

/-- Polar coordinates: `∫⁻ h(x² + y²) dx dy = π ∫_0^∞ h`. -/
lemma lintegral_radial (h : ℝ → ℝ≥0∞) (hh : Measurable h) :
    ∫⁻ p : ℝ × ℝ, h (p.1 ^ 2 + p.2 ^ 2) = ENNReal.ofReal π * ∫⁻ t in Ioi 0, h t := by
  rw [← lintegral_comp_polarCoord_symm]
  show ∫⁻ p in Ioi (0 : ℝ) ×ˢ Ioo (-π) π,
    ENNReal.ofReal p.1 * h ((p.1 * cos p.2) ^ 2 + (p.1 * sin p.2) ^ 2) = _
  simp_rw [mul_pow, ← mul_add, cos_sq_add_sin_sq, mul_one]
  have hm : Measurable fun r : ℝ => ENNReal.ofReal r * h (r ^ 2) :=
    ENNReal.measurable_ofReal.mul (hh.comp (measurable_id.pow_const 2))
  rw [Measure.volume_eq_prod, ← Measure.prod_restrict,
    lintegral_prod (fun p : ℝ × ℝ => ENNReal.ofReal p.1 * h (p.1 ^ 2))
      (hm.comp measurable_fst).aemeasurable]
  simp only [lintegral_const, Measure.restrict_apply MeasurableSet.univ, univ_inter, Real.volume_Ioo]
  rw [lintegral_mul_const _ hm]
  -- substitution `t = r²`
  have himg : (fun r : ℝ => r ^ 2) '' Ioi 0 = Ioi 0 := by
    ext t; constructor
    · rintro ⟨r, hr, rfl⟩; exact pow_pos (show (0 : ℝ) < r from hr) 2
    · intro ht; exact ⟨√t, Real.sqrt_pos.2 ht, Real.sq_sqrt (le_of_lt ht)⟩
  have hsub := lintegral_image_eq_lintegral_abs_deriv_mul (s := Ioi (0 : ℝ)) (f := fun r => r ^ 2)
    (f' := fun r => 2 * r) measurableSet_Ioi
    (fun r _ => by simpa using (hasDerivAt_pow 2 r).hasDerivWithinAt)
    (fun a ha b hb hab => by
      have hab' : a ^ 2 = b ^ 2 := hab
      have ha' : (0 : ℝ) < a := ha
      have hb' : (0 : ℝ) < b := hb
      nlinarith) h
  rw [himg] at hsub
  have h2 : ∫⁻ x in Ioi (0 : ℝ), ENNReal.ofReal |2 * x| * h (x ^ 2) =
      2 * ∫⁻ x in Ioi (0 : ℝ), ENNReal.ofReal x * h (x ^ 2) := by
    rw [← lintegral_const_mul _ hm]
    refine setLIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    have hx' : (0 : ℝ) < x := hx
    rw [abs_of_pos (by linarith), ENNReal.ofReal_mul (by norm_num), ENNReal.ofReal_ofNat, mul_assoc]
  have key : ∫⁻ t in Ioi (0 : ℝ), h t = 2 * ∫⁻ x in Ioi (0 : ℝ), ENNReal.ofReal x * h (x ^ 2) :=
    hsub.trans h2
  rw [key, show π - -π = 2 * π by ring, ENNReal.ofReal_mul (by norm_num), ENNReal.ofReal_ofNat]
  ring

/-- The `2 × 2` quadratic `2a² + 2ab + 2b²` (determinant `3`): `∫⁻ h(Q) ≤ (π/√3) ∫⁻ h`. -/
lemma lintegral_quad_le (h : ℝ → ℝ≥0∞) (hh : Measurable h) :
    ∫⁻ p : ℝ × ℝ, h (2 * p.1 ^ 2 + 2 * p.1 * p.2 + 2 * p.2 ^ 2) ≤
      ENNReal.ofReal (π / √3) * ∫⁻ t, h t := by
  have hm1 : Measurable fun p : ℝ × ℝ => h (2 * p.1 ^ 2 + 2 * p.1 * p.2 + 2 * p.2 ^ 2) := by
    exact hh.comp (by fun_prop)
  rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hm1]
  have inner : ∀ b : ℝ, ∫⁻ a, h (2 * a ^ 2 + 2 * a * b + 2 * b ^ 2) =
      ENNReal.ofReal |(√2)⁻¹| * ∫⁻ x, h (x ^ 2 + 3 / 2 * b ^ 2) := by
    intro b
    calc ∫⁻ a, h (2 * a ^ 2 + 2 * a * b + 2 * b ^ 2)
        = ∫⁻ a, (fun a => h (2 * a ^ 2 + 3 / 2 * b ^ 2)) (a + b / 2) := by
          congr 1; ext a; congr 1; ring
      _ = ∫⁻ a, h (2 * a ^ 2 + 3 / 2 * b ^ 2) :=
          lintegral_add_right_eq_self (fun a => h (2 * a ^ 2 + 3 / 2 * b ^ 2)) (b / 2)
      _ = ∫⁻ a, (fun x => h (x ^ 2 + 3 / 2 * b ^ 2)) (√2 * a) := by
          congr 1; ext a; congr 1; rw [mul_pow, Real.sq_sqrt (by norm_num)]
      _ = _ := lintegral_comp_mul_left' (fun x => h (x ^ 2 + 3 / 2 * b ^ 2)) (c := √2)
          (Real.sqrt_pos.2 (by norm_num)).ne'
  simp_rw [inner]
  have hm2 : Measurable fun q : ℝ × ℝ => h (q.1 ^ 2 + 3 / 2 * q.2 ^ 2) := hh.comp (by fun_prop)
  rw [lintegral_const_mul _ hm2.lintegral_prod_left']
  rw [lintegral_lintegral_swap (f := fun b x => h (x ^ 2 + 3 / 2 * b ^ 2))
    (hh.comp (by fun_prop : Measurable fun q : ℝ × ℝ => q.2 ^ 2 + 3 / 2 * q.1 ^ 2)).aemeasurable]
  have inner2 : ∀ x : ℝ, ∫⁻ b, h (x ^ 2 + 3 / 2 * b ^ 2) =
      ENNReal.ofReal |(√(3 / 2))⁻¹| * ∫⁻ y, h (x ^ 2 + y ^ 2) := by
    intro x
    calc ∫⁻ b, h (x ^ 2 + 3 / 2 * b ^ 2) = ∫⁻ b, (fun y => h (x ^ 2 + y ^ 2)) (√(3 / 2) * b) := by
          congr 1; ext b; congr 1; rw [mul_pow, Real.sq_sqrt (by norm_num)]
      _ = _ := lintegral_comp_mul_left' (fun y => h (x ^ 2 + y ^ 2)) (c := √(3 / 2))
          (Real.sqrt_pos.2 (by norm_num)).ne'
  simp_rw [inner2]
  have hm3 : Measurable fun q : ℝ × ℝ => h (q.1 ^ 2 + q.2 ^ 2) := hh.comp (by fun_prop)
  rw [lintegral_const_mul _ hm3.lintegral_prod_right', ← lintegral_prod _ hm3.aemeasurable,
    ← Measure.volume_eq_prod, lintegral_radial h hh, ← mul_assoc, ← mul_assoc]
  have hc : ENNReal.ofReal |(√2)⁻¹| * ENNReal.ofReal |(√(3 / 2))⁻¹| * ENNReal.ofReal π =
      ENNReal.ofReal (π / √3) := by
    rw [abs_of_pos (by positivity), abs_of_pos (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    rw [← mul_inv, ← Real.sqrt_mul (by norm_num), show (2 : ℝ) * (3 / 2) = 3 by norm_num]
    ring
  rw [hc]
  gcongr
  exact Measure.restrict_le_self

/-- `Y₃ = ξ(x) + ξ(y) + ξ(z)`. -/
def Y3 (w : ℝ × (ℝ × ℝ)) : ℝ × ℝ :=
  (w.1 + w.2.1 + w.2.2, (w.1 ^ 2 - 1) + (w.2.1 ^ 2 - 1) + (w.2.2 ^ 2 - 1))

lemma measurable_Y3 : Measurable Y3 := by unfold Y3; fun_prop

/-- Lebesgue version of (2a): `∫⁻ g(Y₃) d(Leb³) ≤ (π/√3) ∫⁻ g`. -/
lemma lintegral_Y3_volume_le (g : ℝ × ℝ → ℝ≥0∞) (hg : Measurable g) :
    ∫⁻ w : ℝ × (ℝ × ℝ), g (Y3 w) ≤ ENNReal.ofReal (π / √3) * ∫⁻ y, g y := by
  rw [Measure.volume_eq_prod, lintegral_prod_symm' (fun w => g (Y3 w)) (hg.comp measurable_Y3)]
  have step1 : ∀ yz : ℝ × ℝ, ∫⁻ x, g (Y3 (x, yz)) =
      ∫⁻ s, g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3) := by
    intro yz
    calc ∫⁻ x, g (Y3 (x, yz))
        = ∫⁻ x, (fun s => g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3)) (x + (yz.1 + yz.2)) := by
          congr 1; ext x
          show g (x + yz.1 + yz.2, (x ^ 2 - 1) + (yz.1 ^ 2 - 1) + (yz.2 ^ 2 - 1)) = _
          simp only
          congr 1; rw [Prod.mk.injEq]; constructor <;> ring
      _ = _ := lintegral_add_right_eq_self
          (fun s => g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3)) (yz.1 + yz.2)
  simp_rw [step1]
  have hm : Measurable fun q : (ℝ × ℝ) × ℝ =>
      g (q.2, (q.2 - q.1.1 - q.1.2) ^ 2 + q.1.1 ^ 2 + q.1.2 ^ 2 - 3) :=
    hg.comp (by fun_prop)
  rw [lintegral_lintegral_swap
    (f := fun (yz : ℝ × ℝ) (s : ℝ) => g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3))
    hm.aemeasurable]
  have step2 : ∀ s : ℝ, ∫⁻ yz : ℝ × ℝ, g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3) ≤
      ENNReal.ofReal (π / √3) * ∫⁻ q, g (s, q) := by
    intro s
    have hK : Measurable fun p : ℝ × ℝ => g (s, s ^ 2 / 3 - 3 + (2 * p.1 ^ 2 + 2 * p.1 * p.2 + 2 * p.2 ^ 2)) :=
      hg.comp (by fun_prop)
    calc ∫⁻ yz : ℝ × ℝ, g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3)
        = ∫⁻ yz : ℝ × ℝ, (fun p : ℝ × ℝ => g (s, s ^ 2 / 3 - 3 + (2 * p.1 ^ 2 + 2 * p.1 * p.2 + 2 * p.2 ^ 2)))
            (yz + (-(s / 3), -(s / 3))) := by
          congr 1; ext yz; simp only [Prod.fst_add, Prod.snd_add]; congr 2; ring
      _ = ∫⁻ p : ℝ × ℝ, g (s, s ^ 2 / 3 - 3 + (2 * p.1 ^ 2 + 2 * p.1 * p.2 + 2 * p.2 ^ 2)) :=
          lintegral_add_right_eq_self
            (fun p : ℝ × ℝ => g (s, s ^ 2 / 3 - 3 + (2 * p.1 ^ 2 + 2 * p.1 * p.2 + 2 * p.2 ^ 2)))
            (-(s / 3), -(s / 3))
      _ ≤ ENNReal.ofReal (π / √3) * ∫⁻ r, g (s, s ^ 2 / 3 - 3 + r) :=
          lintegral_quad_le (fun r => g (s, s ^ 2 / 3 - 3 + r)) (hg.comp (by fun_prop))
      _ = ENNReal.ofReal (π / √3) * ∫⁻ q, g (s, q) := by
          rw [lintegral_add_left_eq_self (fun q => g (s, q))]
  calc ∫⁻ s, ∫⁻ yz : ℝ × ℝ, g (s, (s - yz.1 - yz.2) ^ 2 + yz.1 ^ 2 + yz.2 ^ 2 - 3)
      ≤ ∫⁻ s, ENNReal.ofReal (π / √3) * ∫⁻ q, g (s, q) := lintegral_mono step2
    _ = ENNReal.ofReal (π / √3) * ∫⁻ y, g y := by
        rw [lintegral_const_mul _ hg.lintegral_prod_right', Measure.volume_eq_prod,
          lintegral_prod _ hg.aemeasurable]

/-- **(2a)** If `μU` has a density bounded by `M_f`, then `ξ₁ + ξ₂ + ξ₃` has a density bounded by
`M₃ = π M_f³/√3`. -/
lemma lintegral_Y3_le (μU : Measure ℝ) {Mf : ℝ} (hle : μU ≤ ENNReal.ofReal Mf • (volume : Measure ℝ))
    [SFinite μU] (g : ℝ × ℝ → ℝ≥0∞) (hg : Measurable g) :
    ∫⁻ w, g (Y3 w) ∂(μU.prod (μU.prod μU)) ≤ ENNReal.ofReal (π * Mf ^ 3 / √3) * ∫⁻ y, g y := by
  have hle2 : μU.prod μU ≤ (ENNReal.ofReal Mf * ENNReal.ofReal Mf) • (volume : Measure (ℝ × ℝ)) := by
    rw [Measure.le_iff]
    intro s hs
    have := lintegral_prod_le_of_le_smul hle hle (G := s.indicator 1) (measurable_one.indicator hs)
    simpa [lintegral_indicator hs, Measure.volume_eq_prod] using this
  calc ∫⁻ w, g (Y3 w) ∂(μU.prod (μU.prod μU))
      ≤ ENNReal.ofReal Mf * (ENNReal.ofReal Mf * ENNReal.ofReal Mf) *
          ∫⁻ w, g (Y3 w) ∂((volume : Measure ℝ).prod (volume : Measure (ℝ × ℝ))) :=
        lintegral_prod_le_of_le_smul hle hle2 (hg.comp measurable_Y3)
    _ ≤ ENNReal.ofReal Mf * (ENNReal.ofReal Mf * ENNReal.ofReal Mf) *
          (ENNReal.ofReal (π / √3) * ∫⁻ y, g y) := by
        gcongr
        rw [← Measure.volume_eq_prod]
        exact lintegral_Y3_volume_le g hg
    _ = ENNReal.ofReal (π * Mf ^ 3 / √3) * ∫⁻ y, g y := by
        rw [← mul_assoc]
        congr 1
        rcases le_or_gt 0 Mf with hM | hM
        · rw [← ENNReal.ofReal_mul hM, ← ENNReal.ofReal_mul hM, ← ENNReal.ofReal_mul (by positivity)]
          congr 1; ring
        · rw [ENNReal.ofReal_of_nonpos hM.le, zero_mul, zero_mul, ENNReal.ofReal_of_nonpos]
          have : Mf ^ 3 < 0 := by nlinarith [pow_pos (neg_pos.2 hM) 3]
          have : π * Mf ^ 3 < 0 := mul_neg_of_pos_of_neg pi_pos this
          exact (div_neg_of_neg_of_pos this (by positivity)).le


/-! ### Gaussian–Fourier identity and Fubini -/

/-- `K_ε(d) = (2π/ε) e^{-‖d‖²/(2ε)} = (2π)² k_ε(d)` with `k_ε` the `N₂(0, εI)` density. -/
def Kgauss (ε : ℝ) (d : ℝ × ℝ) : ℝ := 2 * π / ε * rexp (-(nsq d) / (2 * ε))

lemma Kgauss_nonneg {ε : ℝ} (hε : 0 < ε) (d : ℝ × ℝ) : 0 ≤ Kgauss ε d := by
  unfold Kgauss; positivity

lemma Kgauss_le {ε : ℝ} (hε : 0 < ε) (d : ℝ × ℝ) : Kgauss ε d ≤ 2 * π / ε := by
  unfold Kgauss
  have : rexp (-(nsq d) / (2 * ε)) ≤ 1 := by
    rw [Real.exp_le_one_iff]; have := nsq_nonneg d
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
  have h0 : 0 ≤ 2 * π / ε := by positivity
  nlinarith

lemma measurable_nsq : Measurable nsq := by unfold nsq; fun_prop

lemma measurable_Kgauss (ε : ℝ) : Measurable (Kgauss ε) := by
  unfold Kgauss; have := measurable_nsq; fun_prop

/-- One-dimensional Gaussian integral: `∫ e^{-ε t²/2} e^{i d t} dt = √(2π/ε) e^{-d²/(2ε)}`. -/
lemma integral_gauss_eI {ε : ℝ} (hε : 0 < ε) (d : ℝ) :
    ∫ t : ℝ, (rexp (-(ε / 2) * t ^ 2) : ℂ) * eI (d * t) =
      ((√(2 * π / ε) * rexp (-d ^ 2 / (2 * ε)) : ℝ) : ℂ) := by
  have hb : 0 < ((ε / 2 : ℝ) : ℂ).re := by simp; linarith
  have h := fourierIntegral_gaussian hb (d : ℂ)
  have e1 : ∀ t : ℝ, (rexp (-(ε / 2) * t ^ 2) : ℂ) * eI (d * t) =
      Complex.exp (Complex.I * (d : ℂ) * t) * Complex.exp (-((ε / 2 : ℝ) : ℂ) * (t : ℂ) ^ 2) := by
    intro t
    rw [eI, Complex.ofReal_exp, mul_comm]
    congr 2 <;> push_cast <;> ring
  simp_rw [e1]
  rw [h]
  have hε0 : (ε : ℂ) ≠ 0 := by exact_mod_cast hε.ne'
  rw [show ((π : ℂ) / ((ε / 2 : ℝ) : ℂ)) = ((2 * π / ε : ℝ) : ℂ) by push_cast; field_simp,
    show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring, ← Complex.ofReal_cpow (by positivity),
    ← Real.sqrt_eq_rpow, Complex.ofReal_mul, Complex.ofReal_exp]
  congr 2
  push_cast
  field_simp
  ring

/-- Two-dimensional Gaussian integral: `∫ e^{-ε‖z‖²/2} e^{i z·d} dz = K_ε(d)`. -/
lemma integral_gauss2_eI {ε : ℝ} (hε : 0 < ε) (d : ℝ × ℝ) :
    ∫ z : ℝ × ℝ, (rexp (-(ε / 2) * nsq z) : ℂ) * eI (dot2 z d) = (Kgauss ε d : ℂ) := by
  have e : ∀ z : ℝ × ℝ, (rexp (-(ε / 2) * nsq z) : ℂ) * eI (dot2 z d) =
      ((rexp (-(ε / 2) * z.1 ^ 2) : ℂ) * eI (d.1 * z.1)) *
        ((rexp (-(ε / 2) * z.2 ^ 2) : ℂ) * eI (d.2 * z.2)) := by
    intro z
    have : dot2 z d = d.1 * z.1 + d.2 * z.2 := by unfold dot2; ring
    rw [this, eI_add, nsq, mul_add, Real.exp_add, Complex.ofReal_mul]
    ring
  simp_rw [e]
  rw [Measure.volume_eq_prod, integral_prod_mul (fun t => (rexp (-(ε / 2) * t ^ 2) : ℂ) * eI (d.1 * t))
    (fun t => (rexp (-(ε / 2) * t ^ 2) : ℂ) * eI (d.2 * t)), integral_gauss_eI hε, integral_gauss_eI hε,
    ← Complex.ofReal_mul]
  congr 1
  unfold Kgauss nsq
  have h2 : √(2 * π / ε) * √(2 * π / ε) = 2 * π / ε := Real.mul_self_sqrt (by positivity)
  rw [show √(2 * π / ε) * rexp (-d.1 ^ 2 / (2 * ε)) * (√(2 * π / ε) * rexp (-d.2 ^ 2 / (2 * ε))) =
      (√(2 * π / ε) * √(2 * π / ε)) * (rexp (-d.1 ^ 2 / (2 * ε)) * rexp (-d.2 ^ 2 / (2 * ε))) by ring,
    h2, ← Real.exp_add]
  congr 2; ring

lemma integrable_gauss2 {ε : ℝ} (hε : 0 < ε) :
    Integrable (fun z : ℝ × ℝ => rexp (-(ε / 2) * nsq z)) := by
  have e : (fun z : ℝ × ℝ => rexp (-(ε / 2) * nsq z)) =
      fun z => rexp (-(ε / 2) * z.1 ^ 2) * rexp (-(ε / 2) * z.2 ^ 2) := by
    ext z; rw [nsq, mul_add, Real.exp_add]
  rw [e, Measure.volume_eq_prod]
  exact (integrable_exp_neg_mul_sq (by linarith)).mul_prod (integrable_exp_neg_mul_sq (by linarith))

/-- **Fubini with Gaussian smoothing**: `∫ e^{-ε‖z‖²/2} E e^{i z·X} dz = E K_ε(X)`. -/
lemma integral_gauss_charfun {α : Type*} [MeasurableSpace α] (m : Measure α) [IsFiniteMeasure m]
    {X : α → ℝ × ℝ} (hX : Measurable X) {ε : ℝ} (hε : 0 < ε) :
    ∫ z : ℝ × ℝ, (rexp (-(ε / 2) * nsq z) : ℂ) * ∫ w, eI (dot2 z (X w)) ∂m =
      ∫ w, (Kgauss ε (X w) : ℂ) ∂m := by
  have hdot : Measurable fun p : (ℝ × ℝ) × α => dot2 p.1 (X p.2) := by
    unfold dot2; fun_prop
  have hmeas : Measurable fun p : (ℝ × ℝ) × α =>
      (rexp (-(ε / 2) * nsq p.1) : ℂ) * eI (dot2 p.1 (X p.2)) :=
    (Complex.measurable_ofReal.comp (by have := measurable_nsq; fun_prop)).mul (measurable_eI.comp hdot)
  have hint : Integrable (Function.uncurry fun (z : ℝ × ℝ) (w : α) =>
      (rexp (-(ε / 2) * nsq z) : ℂ) * eI (dot2 z (X w))) ((volume : Measure (ℝ × ℝ)).prod m) := by
    refine Integrable.mono' ((integrable_gauss2 hε).mul_prod (integrable_const (1 : ℝ)))
      hmeas.aestronglyMeasurable (ae_of_all _ fun p => ?_)
    simp only [Function.uncurry, norm_mul, norm_eI, mul_one, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (exp_pos _), le_refl]
  simp_rw [← integral_const_mul]
  rw [integral_integral_swap hint]
  congr 1; ext w
  exact integral_gauss2_eI hε (X w)

/-- `ψ(z) = E e^{i z·Y₃} = φ(z)³`. -/
lemma integral_eI_Y3 (μU : Measure ℝ) [IsProbabilityMeasure μU] (z : ℝ × ℝ) :
    ∫ w, eI (dot2 z (Y3 w)) ∂(μU.prod (μU.prod μU)) = charXi μU z ^ 3 := by
  have e : ∀ w : ℝ × (ℝ × ℝ), eI (dot2 z (Y3 w)) =
      eI (dot2 z (xi w.1)) * (eI (dot2 z (xi w.2.1)) * eI (dot2 z (xi w.2.2))) := by
    intro w
    rw [← eI_add, ← eI_add]; congr 1; simp only [dot2, Y3, xi]; ring
  simp_rw [e]
  rw [integral_prod_mul (fun x => eI (dot2 z (xi x)))
      (fun yz : ℝ × ℝ => eI (dot2 z (xi yz.1)) * eI (dot2 z (xi yz.2))),
    integral_prod_mul (fun x => eI (dot2 z (xi x))) (fun x => eI (dot2 z (xi x)))]
  simp only [charXi]; ring

/-- `E e^{i z·(Y - Y')} = |E e^{i z·Y}|²` for independent copies. -/
lemma integral_eI_diff {α : Type*} [MeasurableSpace α] (m : Measure α) [IsProbabilityMeasure m]
    (Y : α → ℝ × ℝ) (z : ℝ × ℝ) :
    ∫ p, eI (dot2 z (Y p.1 - Y p.2)) ∂(m.prod m) = ((‖∫ w, eI (dot2 z (Y w)) ∂m‖ ^ 2 : ℝ) : ℂ) := by
  have e : ∀ p : α × α, eI (dot2 z (Y p.1 - Y p.2)) =
      eI (dot2 z (Y p.1)) * (starRingEnd ℂ) (eI (dot2 z (Y p.2))) := by
    intro p; rw [← eI_neg, ← eI_add]; congr 1; simp only [dot2, Prod.fst_sub, Prod.snd_sub]; ring
  simp_rw [e]
  rw [integral_prod_mul (fun w => eI (dot2 z (Y w))) (fun w => (starRingEnd ℂ) (eI (dot2 z (Y w)))),
    integral_conj, Complex.mul_conj, Complex.normSq_eq_norm_sq]

/-- `K_ε` integrates to `(2π)²` against Lebesgue measure, at any centre. -/
lemma Kgauss_eq_pdf {ε : ℝ} (hε : 0 < ε) (y c : ℝ × ℝ) :
    Kgauss ε (y - c) = (2 * π) ^ 2 *
      (gaussianPDFReal c.1 (NNReal.mk ε hε.le) y.1 * gaussianPDFReal c.2 (NNReal.mk ε hε.le) y.2) := by
  simp only [Kgauss, nsq, gaussianPDFReal, Prod.fst_sub, Prod.snd_sub, NNReal.coe_mk]
  have hs : (√(2 * π * ε))⁻¹ * (√(2 * π * ε))⁻¹ = (2 * π * ε)⁻¹ := by
    rw [← mul_inv, Real.mul_self_sqrt (by positivity)]
  have hexp : rexp (-((y.1 - c.1) ^ 2 + (y.2 - c.2) ^ 2) / (2 * ε)) =
      rexp (-(y.1 - c.1) ^ 2 / (2 * ε)) * rexp (-(y.2 - c.2) ^ 2 / (2 * ε)) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [hexp, show (2 * π) ^ 2 * ((√(2 * π * ε))⁻¹ * rexp (-(y.1 - c.1) ^ 2 / (2 * ε)) *
      ((√(2 * π * ε))⁻¹ * rexp (-(y.2 - c.2) ^ 2 / (2 * ε)))) =
      (2 * π) ^ 2 * ((√(2 * π * ε))⁻¹ * (√(2 * π * ε))⁻¹) *
        (rexp (-(y.1 - c.1) ^ 2 / (2 * ε)) * rexp (-(y.2 - c.2) ^ 2 / (2 * ε))) by ring, hs]
  congr 1
  have h2π : (2 * π) ≠ 0 := by positivity
  rw [mul_inv, ← mul_assoc, sq, mul_assoc (2 * π) (2 * π) (2 * π)⁻¹, mul_inv_cancel₀ h2π, mul_one,
    div_eq_mul_inv]

lemma lintegral_Kgauss_shift {ε : ℝ} (hε : 0 < ε) (c : ℝ × ℝ) :
    ∫⁻ y : ℝ × ℝ, ENNReal.ofReal (Kgauss ε (y - c)) = ENNReal.ofReal ((2 * π) ^ 2) := by
  have hv0 : NNReal.mk ε hε.le ≠ 0 := by
    rw [ne_eq, ← NNReal.coe_eq_zero, NNReal.coe_mk]; exact hε.ne'
  have e : ∀ y : ℝ × ℝ, ENNReal.ofReal (Kgauss ε (y - c)) =
      ENNReal.ofReal ((2 * π) ^ 2) *
        (gaussianPDF c.1 (NNReal.mk ε hε.le) y.1 * gaussianPDF c.2 (NNReal.mk ε hε.le) y.2) := by
    intro y
    rw [Kgauss_eq_pdf hε, gaussianPDF, gaussianPDF, ENNReal.ofReal_mul (by positivity),
      ENNReal.ofReal_mul (gaussianPDFReal_nonneg _ _ _)]
  simp_rw [e]
  rw [lintegral_const_mul _ (f := fun y : ℝ × ℝ =>
        gaussianPDF c.1 (NNReal.mk ε hε.le) y.1 * gaussianPDF c.2 (NNReal.mk ε hε.le) y.2)
      (((measurable_gaussianPDF c.1 (NNReal.mk ε hε.le)).comp measurable_fst).mul
        ((measurable_gaussianPDF c.2 (NNReal.mk ε hε.le)).comp measurable_snd)), Measure.volume_eq_prod,
    lintegral_prod_mul (measurable_gaussianPDF _ _).aemeasurable (measurable_gaussianPDF _ _).aemeasurable,
    lintegral_gaussianPDF_eq_one _ hv0, lintegral_gaussianPDF_eq_one _ hv0, mul_one, mul_one]

/-! ### (2b) `I₆ = ∫ |φ|⁶ ≤ (2π)² M₃` -/

lemma iSup_ofReal_exp_eq_one {a : ℝ} (ha : 0 ≤ a) :
    (⨆ k : ℕ, ENNReal.ofReal (rexp (-(1 / ((k : ℝ) + 1) / 2) * a))) = 1 := by
  refine iSup_eq_of_tendsto ?_ ?_
  · intro i j hij
    apply ENNReal.ofReal_le_ofReal
    apply Real.exp_le_exp.2
    have : 1 / ((j : ℝ) + 1) ≤ 1 / ((i : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hij 1)
    nlinarith
  · have h : Tendsto (fun k : ℕ => rexp (-(1 / ((k : ℝ) + 1) / 2) * a)) atTop
        (𝓝 (rexp (-(0 / 2) * a))) :=
      ((continuous_exp.tendsto _).comp
        (((tendsto_one_div_add_atTop_nhds_zero_nat).div_const 2).neg.mul_const a))
    simpa using ENNReal.tendsto_ofReal h

/-- **(2b)** `I₆ := ∫ |φ|⁶ ≤ (2π)² M₃`, `M₃ = π M_f³/√3`. -/
lemma lintegral_charXi_six_le (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ} (hcU : 0 ≤ cU)
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) {Mf : ℝ} (hMf : 0 ≤ Mf)
    (hle : μU ≤ ENNReal.ofReal Mf • (volume : Measure ℝ)) :
    ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 ≤ ENNReal.ofReal ((2 * π) ^ 2 * (π * Mf ^ 3 / √3)) := by
  have hM3 : 0 ≤ π * Mf ^ 3 / √3 := by positivity
  have hcont := continuous_charXi μU hcU hsupp
  have hsmooth : ∀ ε : ℝ, 0 < ε → ∫⁻ z, ENNReal.ofReal (rexp (-(ε / 2) * nsq z)) * ‖charXi μU z‖ₑ ^ 6 ≤
      ENNReal.ofReal ((2 * π) ^ 2 * (π * Mf ^ 3 / √3)) := by
    intro ε hε
    have hD : Measurable fun p : (ℝ × (ℝ × ℝ)) × (ℝ × (ℝ × ℝ)) => Y3 p.1 - Y3 p.2 :=
      (measurable_Y3.comp measurable_fst).sub (measurable_Y3.comp measurable_snd)
    have hGF := integral_gauss_charfun ((μU.prod (μU.prod μU)).prod (μU.prod (μU.prod μU))) hD hε
    have hin : ∀ z, ∫ p, eI (dot2 z (Y3 p.1 - Y3 p.2)) ∂((μU.prod (μU.prod μU)).prod (μU.prod (μU.prod μU)))
        = ((‖charXi μU z‖ ^ 6 : ℝ) : ℂ) := by
      intro z
      rw [integral_eI_diff (μU.prod (μU.prod μU)) Y3 z, integral_eI_Y3, norm_pow]
      congr 1; ring
    simp_rw [hin, ← Complex.ofReal_mul] at hGF
    rw [integral_complex_ofReal, integral_complex_ofReal] at hGF
    have hreal := Complex.ofReal_injective hGF
    have hint : Integrable (fun z : ℝ × ℝ => rexp (-(ε / 2) * nsq z) * ‖charXi μU z‖ ^ 6) := by
      refine (integrable_gauss2 hε).mono'
        (((continuous_exp.comp (continuous_const.mul (by unfold nsq; fun_prop))).mul
          (hcont.norm.pow 6)).aestronglyMeasurable) (ae_of_all _ fun z => ?_)
      have h1 : ‖charXi μU z‖ ^ 6 ≤ 1 := pow_le_one₀ (norm_nonneg _) (norm_charXi_le μU z)
      rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
      exact mul_le_of_le_one_right (exp_pos _).le h1
    have hKint : Integrable (fun p : (ℝ × (ℝ × ℝ)) × (ℝ × (ℝ × ℝ)) => Kgauss ε (Y3 p.1 - Y3 p.2))
        ((μU.prod (μU.prod μU)).prod (μU.prod (μU.prod μU))) :=
      Integrable.of_bound ((measurable_Kgauss ε).comp hD).aestronglyMeasurable (2 * π / ε)
        (ae_of_all _ fun p => by
          rw [Real.norm_eq_abs, abs_of_nonneg (Kgauss_nonneg hε _)]; exact Kgauss_le hε _)
    calc ∫⁻ z, ENNReal.ofReal (rexp (-(ε / 2) * nsq z)) * ‖charXi μU z‖ₑ ^ 6
        = ∫⁻ z, ENNReal.ofReal (rexp (-(ε / 2) * nsq z) * ‖charXi μU z‖ ^ 6) := by
          congr 1; ext z
          rw [ENNReal.ofReal_mul (exp_pos _).le, ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
      _ = ENNReal.ofReal (∫ z, rexp (-(ε / 2) * nsq z) * ‖charXi μU z‖ ^ 6) :=
          (ofReal_integral_eq_lintegral_ofReal hint (ae_of_all _ fun z =>
            mul_nonneg (exp_pos _).le (pow_nonneg (norm_nonneg _) _))).symm
      _ = ENNReal.ofReal (∫ p, Kgauss ε (Y3 p.1 - Y3 p.2)
            ∂((μU.prod (μU.prod μU)).prod (μU.prod (μU.prod μU)))) := by rw [hreal]
      _ = ∫⁻ p, ENNReal.ofReal (Kgauss ε (Y3 p.1 - Y3 p.2))
            ∂((μU.prod (μU.prod μU)).prod (μU.prod (μU.prod μU))) :=
          ofReal_integral_eq_lintegral_ofReal hKint (ae_of_all _ fun p => Kgauss_nonneg hε _)
      _ = ∫⁻ w', ∫⁻ w, ENNReal.ofReal (Kgauss ε (Y3 w - Y3 w')) ∂(μU.prod (μU.prod μU))
            ∂(μU.prod (μU.prod μU)) :=
          lintegral_prod_symm (fun p => ENNReal.ofReal (Kgauss ε (Y3 p.1 - Y3 p.2)))
            (ENNReal.measurable_ofReal.comp ((measurable_Kgauss ε).comp hD)).aemeasurable
      _ ≤ ∫⁻ _w', ENNReal.ofReal (π * Mf ^ 3 / √3) * ENNReal.ofReal ((2 * π) ^ 2)
            ∂(μU.prod (μU.prod μU)) := by
          refine lintegral_mono fun w' => ?_
          refine (lintegral_Y3_le μU hle (fun y => ENNReal.ofReal (Kgauss ε (y - Y3 w')))
            (ENNReal.measurable_ofReal.comp ((measurable_Kgauss ε).comp
              (measurable_id.sub measurable_const)))).trans_eq ?_
          rw [lintegral_Kgauss_shift hε]
      _ = ENNReal.ofReal ((2 * π) ^ 2 * (π * Mf ^ 3 / √3)) := by
          rw [lintegral_const, measure_univ, mul_one, ← ENNReal.ofReal_mul hM3,
            mul_comm (π * Mf ^ 3 / √3)]
  have hmeas : ∀ k : ℕ, Measurable fun z : ℝ × ℝ =>
      ENNReal.ofReal (rexp (-(1 / ((k : ℝ) + 1) / 2) * nsq z)) * ‖charXi μU z‖ₑ ^ 6 := fun k =>
    (ENNReal.measurable_ofReal.comp (by have := measurable_nsq; fun_prop)).mul
      (hcont.measurable.enorm.pow_const 6)
  have hmono : Monotone fun (k : ℕ) (z : ℝ × ℝ) =>
      ENNReal.ofReal (rexp (-(1 / ((k : ℝ) + 1) / 2) * nsq z)) * ‖charXi μU z‖ₑ ^ 6 := by
    intro i j hij z
    refine mul_le_mul_left (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.2 ?_)) _
    have : 1 / ((j : ℝ) + 1) ≤ 1 / ((i : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hij 1)
    nlinarith [nsq_nonneg z]
  have hlim : ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 = ⨆ k : ℕ, ∫⁻ z,
      ENNReal.ofReal (rexp (-(1 / ((k : ℝ) + 1) / 2) * nsq z)) * ‖charXi μU z‖ₑ ^ 6 := by
    rw [← lintegral_iSup hmeas hmono]
    congr 1; ext z
    rw [← ENNReal.iSup_mul, iSup_ofReal_exp_eq_one (nsq_nonneg z), one_mul]
  rw [hlim]
  exact iSup_le fun k => hsmooth _ (by positivity)


/-! ### (2c) `ρ_δ = sup_{‖z‖ ≥ δ} |φ(z)| < 1` -/

/-- `|φ(z)| < 1` for `z ≠ 0`: otherwise `z₁U + z₂(U² - 1)` lies a.s. in a countable set, which is null under a
density. -/
lemma norm_charXi_lt_one (μU : Measure ℝ) [IsProbabilityMeasure μU] (hac : μU ≪ volume) {z : ℝ × ℝ}
    (hz : z ≠ 0) : ‖charXi μU z‖ < 1 := by
  refine lt_of_le_of_ne (norm_charXi_le μU z) fun h1 => ?_
  obtain ⟨c, hφ⟩ : ∃ c : ℝ, charXi μU z = Complex.exp (c * Complex.I) := by
    refine ⟨Complex.arg (charXi μU z), ?_⟩
    have := Complex.norm_mul_exp_arg_mul_I (charXi μU z)
    rw [h1, Complex.ofReal_one, one_mul] at this
    exact this.symm
  have hθ := measurable_dot2_xi z
  have hcosm : Measurable fun u => Real.cos (dot2 z (xi u) - c) :=
    Real.measurable_cos.comp (hθ.sub measurable_const)
  have hint_cos : Integrable (fun u => Real.cos (dot2 z (xi u) - c)) μU :=
    Integrable.of_bound hcosm.aestronglyMeasurable 1 (ae_of_all _ fun u => by
      rw [Real.norm_eq_abs]; exact Real.abs_cos_le_one _)
  have hre : ∫ u, Real.cos (dot2 z (xi u) - c) ∂μU = 1 := by
    have e : ∀ u, Real.cos (dot2 z (xi u) - c) =
        (eI (dot2 z (xi u)) * Complex.exp (-(c * Complex.I))).re := by
      intro u
      rw [eI, ← Complex.exp_add, show Complex.I * ((dot2 z (xi u) : ℝ) : ℂ) + -((c : ℂ) * Complex.I) =
        ((dot2 z (xi u) - c : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.exp_ofReal_mul_I_re]
    simp_rw [e]
    have hre' : ∫ u, (eI (dot2 z (xi u)) * Complex.exp (-(c * Complex.I))).re ∂μU =
        (∫ u, eI (dot2 z (xi u)) * Complex.exp (-(c * Complex.I)) ∂μU).re :=
      integral_re ((integrable_eI_comp μU hθ).mul_const _)
    rw [hre', integral_mul_const]
    change (charXi μU z * Complex.exp (-(c * Complex.I))).re = 1
    rw [hφ, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero, Complex.one_re]
  have hzero : ∫ u, (1 - Real.cos (dot2 z (xi u) - c)) ∂μU = 0 := by
    rw [integral_sub (integrable_const _) hint_cos, hre]; simp
  have hae : ∀ᵐ u ∂μU, 1 - Real.cos (dot2 z (xi u) - c) = 0 := by
    have hnn : 0 ≤ fun u => 1 - Real.cos (dot2 z (xi u) - c) := fun u => by
      simp only [Pi.zero_apply, sub_nonneg]; exact Real.cos_le_one _
    exact (integral_eq_zero_iff_of_nonneg hnn ((integrable_const _).sub hint_cos)).1 hzero
  obtain ⟨S, hS⟩ : ∃ S : Set ℝ, S = {u : ℝ | 1 - Real.cos (dot2 z (xi u) - c) = 0} := ⟨_, rfl⟩
  have hcount : S.Countable := by
    let p : ℤ → Polynomial ℝ := fun k => Polynomial.C z.2 * Polynomial.X ^ 2 +
      Polynomial.C z.1 * Polynomial.X + Polynomial.C (-z.2 - c - k * (2 * π))
    have hp0 : ∀ k, p k ≠ 0 := by
      intro k hk
      have h2 : (p k).coeff 2 = z.2 := by simp [p]
      have h1' : (p k).coeff 1 = z.1 := by simp [p]
      rw [hk, Polynomial.coeff_zero] at h2 h1'
      exact hz (Prod.ext_iff.2 ⟨h1'.symm, h2.symm⟩)
    have hsub : S ⊆ ⋃ k : ℤ, {u | (p k).IsRoot u} := by
      intro u hu
      rw [hS] at hu
      have hcos : Real.cos (dot2 z (xi u) - c) = 1 := by
        have h : 1 - Real.cos (dot2 z (xi u) - c) = 0 := hu
        linarith
      obtain ⟨k, hk⟩ := (Real.cos_eq_one_iff _).1 hcos
      refine mem_iUnion.2 ⟨k, ?_⟩
      simp only [mem_setOf_eq, Polynomial.IsRoot.def, p, Polynomial.eval_add, Polynomial.eval_mul,
        Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
      simp only [dot2, xi] at hk
      linear_combination (-1 : ℝ) * hk
    exact (countable_iUnion fun k => (Polynomial.finite_setOfPred_isRoot (hp0 k)).countable).mono hsub
  have hnull : μU S = 0 := hac (hcount.measure_zero volume)
  have hnull' : μU Sᶜ = 0 := by
    rw [hS]; exact ae_iff.1 hae
  have := measure_union_le (μ := μU) S Sᶜ
  rw [union_compl_self, measure_univ, hnull, hnull', add_zero] at this
  exact absurd this (by norm_num)

/-- `φ(z) → 0` at infinity (from `I₆ < ∞` and the Lipschitz bound): `|φ| ≤ 1/2` outside a ball. -/
lemma charXi_tail_small (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ} (hcU : 0 ≤ cU)
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) (hI6 : ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 ≠ ∞) :
    ∃ T : ℝ, ∀ z : ℝ × ℝ, T ≤ ‖z‖ → ‖charXi μU z‖ ≤ 1 / 2 := by
  have hcξ : 0 < cU + cU ^ 2 + 1 := by positivity
  obtain ⟨r, hr_def⟩ : ∃ r : ℝ, r = 1 / (4 * (cU + cU ^ 2 + 1)) := ⟨_, rfl⟩
  have hr : 0 < r := by rw [hr_def]; positivity
  have hcr : (cU + cU ^ 2 + 1) * r = 1 / 4 := by rw [hr_def]; field_simp
  have hcont := continuous_charXi μU hcU hsupp
  have hmeas6 : Measurable fun z : ℝ × ℝ => ‖charXi μU z‖ₑ ^ 6 := hcont.measurable.enorm.pow_const 6
  obtain ⟨ν, hν⟩ : ∃ ν : Measure (ℝ × ℝ), ν = volume.withDensity fun z => ‖charXi μU z‖ₑ ^ 6 := ⟨_, rfl⟩
  have hνfin : ν univ ≠ ∞ := by
    rw [hν, withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ]; exact hI6
  let A : ℕ → Set (ℝ × ℝ) := fun k => {w | (k : ℝ) < ‖w‖}
  have hAm : ∀ k, MeasurableSet (A k) := fun k => measurableSet_lt measurable_const measurable_norm
  have hA : Tendsto (ν ∘ A) atTop (𝓝 (ν (⋂ k, A k))) :=
    tendsto_measure_iInter_atTop (fun k => (hAm k).nullMeasurableSet)
      (fun i j hij w hw => show (i : ℝ) < ‖w‖ from
        lt_of_le_of_lt (Nat.cast_le.2 hij) (show (j : ℝ) < ‖w‖ from hw))
      ⟨0, ne_top_of_le_ne_top hνfin (measure_mono (subset_univ _))⟩
  have hInter : (⋂ k, A k) = ∅ := by
    ext w
    simp only [mem_iInter, A, mem_setOf_eq, mem_empty_iff_false, iff_false, not_forall, not_lt]
    obtain ⟨k, hk⟩ := exists_nat_ge ‖w‖
    exact ⟨k, hk⟩
  rw [hInter, measure_empty] at hA
  have hη : 0 < ENNReal.ofReal ((1 / 4) ^ 6) * volume (Metric.ball (0 : ℝ × ℝ) r) :=
    ENNReal.mul_pos (by simp) (Metric.measure_ball_pos _ _ hr).ne'
  obtain ⟨k, hk⟩ := (hA.eventually (gt_mem_nhds hη)).exists
  refine ⟨k + r, fun z0 hz0 => ?_⟩
  by_contra hcon
  push_neg at hcon
  have hball : ∀ w ∈ Metric.ball z0 r, 1 / 4 ≤ ‖charXi μU w‖ := by
    intro w hw
    rw [Metric.mem_ball, dist_eq_norm] at hw
    have hl := charXi_lipschitz μU hcU hsupp w z0
    have h1 := norm_sub_norm_le (charXi μU z0) (charXi μU w)
    rw [norm_sub_rev] at h1
    have : (cU + cU ^ 2 + 1) * ‖w - z0‖ ≤ (cU + cU ^ 2 + 1) * r :=
      mul_le_mul_of_nonneg_left hw.le hcξ.le
    linarith
  have hsubA : Metric.ball z0 r ⊆ A k := by
    intro w hw
    rw [Metric.mem_ball, dist_eq_norm] at hw
    show (k : ℝ) < ‖w‖
    have := norm_sub_norm_le z0 w
    rw [norm_sub_rev] at this
    linarith
  have hlow : ENNReal.ofReal ((1 / 4) ^ 6) * volume (Metric.ball (0 : ℝ × ℝ) r) ≤ ν (A k) := by
    calc ENNReal.ofReal ((1 / 4) ^ 6) * volume (Metric.ball (0 : ℝ × ℝ) r)
        = ENNReal.ofReal ((1 / 4) ^ 6) * volume (Metric.ball z0 r) := by
          rw [Measure.addHaar_ball_center volume z0 r]
      _ = ∫⁻ _w in Metric.ball z0 r, ENNReal.ofReal ((1 / 4) ^ 6) := (setLIntegral_const _ _).symm
      _ ≤ ∫⁻ w in Metric.ball z0 r, ‖charXi μU w‖ₑ ^ 6 := by
          refine setLIntegral_mono hmeas6 fun w hw => ?_
          rw [← ofReal_norm, ← ENNReal.ofReal_pow (norm_nonneg _)]
          exact ENNReal.ofReal_le_ofReal (pow_le_pow_left₀ (by norm_num) (hball w hw) 6)
      _ = ν (Metric.ball z0 r) := by rw [hν, withDensity_apply _ measurableSet_ball]
      _ ≤ ν (A k) := measure_mono hsubA
  exact absurd hk (not_lt.2 hlow)

/-- **(2c)** For every `δ > 0`, `ρ_δ = sup_{‖z‖ ≥ δ} |φ(z)| < 1`. -/
lemma exists_rho (μU : Measure ℝ) [IsProbabilityMeasure μU] (hac : μU ≪ volume) {cU : ℝ} (hcU : 0 ≤ cU)
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) (hI6 : ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 ≠ ∞) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ρ : ℝ, 0 ≤ ρ ∧ ρ < 1 ∧ ∀ z : ℝ × ℝ, δ ^ 2 ≤ nsq z → ‖charXi μU z‖ ≤ ρ := by
  obtain ⟨T, hT⟩ := charXi_tail_small μU hcU hsupp hI6
  have hcont := continuous_charXi μU hcU hsupp
  obtain ⟨Kc, hKc_def⟩ : ∃ Kc : Set (ℝ × ℝ), Kc = {z | δ ^ 2 ≤ nsq z} ∩ Metric.closedBall 0 T :=
    ⟨_, rfl⟩
  have hKc : IsCompact Kc := by
    rw [hKc_def]
    exact (isCompact_closedBall 0 T).inter_left (isClosed_le continuous_const (by unfold nsq; fun_prop))
  rcases Kc.eq_empty_or_nonempty with hE | hNE
  · refine ⟨1 / 2, by norm_num, by norm_num, fun z hz => hT z ?_⟩
    by_contra hlt
    push_neg at hlt
    have : z ∈ Kc := by
      rw [hKc_def]; exact ⟨hz, by rw [Metric.mem_closedBall, dist_zero_right]; exact hlt.le⟩
    rw [hE] at this; exact this
  · obtain ⟨zs, hzs, hmax⟩ := hKc.exists_isMaxOn hNE hcont.norm.continuousOn
    have hzsK : δ ^ 2 ≤ nsq zs := by rw [hKc_def] at hzs; exact hzs.1
    have hzs0 : zs ≠ 0 := by
      intro h
      have h0 : nsq zs = 0 := by rw [h]; simp [nsq]
      nlinarith [sq_pos_of_pos hδ]
    have hlt := norm_charXi_lt_one μU hac hzs0
    refine ⟨max (1 / 2) ‖charXi μU zs‖, by positivity, max_lt (by norm_num) hlt, fun z hz => ?_⟩
    by_cases hzT : ‖z‖ ≤ T
    · have hzK : z ∈ Kc := by
        rw [hKc_def]; exact ⟨hz, by rw [Metric.mem_closedBall, dist_zero_right]; exact hzT⟩
      exact (hmax hzK).trans (le_max_right _ _)
    · exact (hT z (not_le.1 hzT).le).trans (le_max_left _ _)

/-! ### (2d) Near the origin -/

lemma integrable_of_bdd (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ}
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) {f : ℝ → ℝ} (hf : Continuous f) : Integrable f μU := by
  obtain ⟨C, hC⟩ := (isCompact_Icc (a := -cU) (b := cU)).exists_bound_of_continuousOn hf.continuousOn
  refine Integrable.of_bound hf.aestronglyMeasurable C ?_
  filter_upwards [hsupp] with u hu
  exact hC u (abs_le.1 hu)

/-- The quadratic form `z ↦ zᵀ Σ_ξ z` with `Σ_ξ = [[1, A₁₂], [A₁₂, A₂₂]]`. -/
def qf (A12 A22 : ℝ) (z : ℝ × ℝ) : ℝ := z.1 ^ 2 + 2 * z.1 * z.2 * A12 + z.2 ^ 2 * A22

lemma integral_theta_sq (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ}
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) (hvar : ∫ u, u ^ 2 ∂μU = 1) (z : ℝ × ℝ) :
    ∫ u, dot2 z (xi u) ^ 2 ∂μU = qf (∫ u, u * (u ^ 2 - 1) ∂μU) (∫ u, (u ^ 2 - 1) ^ 2 ∂μU) z := by
  have e : ∀ u, dot2 z (xi u) ^ 2 =
      z.1 ^ 2 * u ^ 2 + (2 * z.1 * z.2) * (u * (u ^ 2 - 1)) + z.2 ^ 2 * (u ^ 2 - 1) ^ 2 := by
    intro u; simp only [dot2, xi]; ring
  simp_rw [e]
  have i1 := integrable_of_bdd μU hsupp (f := fun u => u ^ 2) (by fun_prop)
  have i2 := integrable_of_bdd μU hsupp (f := fun u => u * (u ^ 2 - 1)) (by fun_prop)
  have i3 := integrable_of_bdd μU hsupp (f := fun u => (u ^ 2 - 1) ^ 2) (by fun_prop)
  have j1 : Integrable (fun u => z.1 ^ 2 * u ^ 2) μU := i1.const_mul _
  have j2 : Integrable (fun u => (2 * z.1 * z.2) * (u * (u ^ 2 - 1))) μU := i2.const_mul _
  have j3 : Integrable (fun u => z.2 ^ 2 * (u ^ 2 - 1) ^ 2) μU := i3.const_mul _
  have j12 : Integrable (fun u => z.1 ^ 2 * u ^ 2 + (2 * z.1 * z.2) * (u * (u ^ 2 - 1))) μU := j1.add j2
  rw [integral_add j12 j3, integral_add j1 j2, integral_const_mul, integral_const_mul,
    integral_const_mul, hvar]
  unfold qf; ring

lemma integral_theta (μU : Measure ℝ) [IsProbabilityMeasure μU] {cU : ℝ}
    (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU) (hmean : ∫ u, u ∂μU = 0) (hvar : ∫ u, u ^ 2 ∂μU = 1) (z : ℝ × ℝ) :
    ∫ u, dot2 z (xi u) ∂μU = 0 := by
  have e : ∀ u, dot2 z (xi u) = z.1 * u + z.2 * (u ^ 2 - 1) := fun u => rfl
  simp_rw [e]
  have i1 := integrable_of_bdd μU hsupp (f := fun u => u) (by fun_prop)
  have i2 := integrable_of_bdd μU hsupp (f := fun u => u ^ 2 - 1) (by fun_prop)
  have i3 := integrable_of_bdd μU hsupp (f := fun u => u ^ 2) (by fun_prop)
  rw [integral_add (i1.const_mul _) (i2.const_mul _), integral_const_mul, integral_const_mul, hmean,
    integral_sub i3 (integrable_const _), hvar]
  simp

lemma hasDerivAt_eI (t : ℝ) : HasDerivAt eI (Complex.I * eI t) t := by
  have h := (((hasDerivAt_id t).ofReal_comp).const_mul Complex.I).cexp
  convert h using 1
  · ext s; simp [eI]
  · simp [eI, mul_comm]

lemma hasDerivAt_ofReal_sq_div (t : ℝ) :
    HasDerivAt (fun s : ℝ => (((s ^ 2 / 2 : ℝ)) : ℂ)) (t : ℂ) t := by
  have h := ((hasDerivAt_pow 2 t).div_const 2).ofReal_comp
  convert h using 1
  push_cast; ring

lemma norm_eI_taylor_le_of_nonneg {x : ℝ} (hx : 0 ≤ x) :
    ‖eI x - 1 - Complex.I * x + ((x ^ 2 / 2 : ℝ) : ℂ)‖ ≤ x ^ 3 / 6 := by
  have hd1 : ∀ t : ℝ, HasDerivAt (fun s : ℝ => eI s - 1 - Complex.I * s) (Complex.I * (eI t - 1)) t := by
    intro t
    have := ((hasDerivAt_eI t).sub_const 1).sub (((hasDerivAt_id t).ofReal_comp).const_mul Complex.I)
    have e2 : Complex.I * (eI t - 1) = Complex.I * eI t - Complex.I * ((1 : ℝ) : ℂ) := by
      push_cast; ring
    rw [e2]
    exact this
  have h2 : ∀ t ∈ Icc (0 : ℝ) x, ‖eI t - 1 - Complex.I * t‖ ≤ t ^ 2 / 2 := by
    refine image_norm_le_of_norm_deriv_right_le_deriv_boundary (f := fun s : ℝ => eI s - 1 - Complex.I * s)
      (f' := fun t => Complex.I * (eI t - 1)) (B := fun t => t ^ 2 / 2) (B' := fun t => t)
      ((continuous_eI.sub continuous_const).sub
        (continuous_const.mul Complex.continuous_ofReal)).continuousOn
      (fun t _ => (hd1 t).hasDerivWithinAt) (by simp [eI]) (fun t => ?_) (fun t ht => ?_)
    · convert (hasDerivAt_pow 2 t).div_const 2 using 1; ring
    · rw [norm_mul, Complex.norm_I, one_mul]
      calc ‖eI t - 1‖ ≤ ‖t‖ := Real.norm_exp_I_mul_ofReal_sub_one_le
        _ = t := by rw [Real.norm_eq_abs, abs_of_nonneg ht.1]
  have hd2 : ∀ t : ℝ, HasDerivAt (fun s : ℝ => eI s - 1 - Complex.I * s + ((s ^ 2 / 2 : ℝ) : ℂ))
      (Complex.I * (eI t - 1 - Complex.I * t)) t := by
    intro t
    have := (hd1 t).add (hasDerivAt_ofReal_sq_div t)
    convert this using 1
    ring_nf; rw [Complex.I_sq]; ring
  refine image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (f := fun s : ℝ => eI s - 1 - Complex.I * s + ((s ^ 2 / 2 : ℝ) : ℂ))
    (f' := fun t => Complex.I * (eI t - 1 - Complex.I * t)) (B := fun t => t ^ 3 / 6)
    (B' := fun t => t ^ 2 / 2)
    (fun t _ => (hd2 t).continuousAt.continuousWithinAt)
    (fun t _ => (hd2 t).hasDerivWithinAt) (by simp [eI]) (fun t => ?_) (fun t ht => ?_) ⟨hx, le_rfl⟩
  · convert (hasDerivAt_pow 3 t).div_const 6 using 1; ring
  · rw [norm_mul, Complex.norm_I, one_mul]
    exact h2 t ⟨ht.1, ht.2.le⟩

/-- `|e^{ix} - 1 - ix + x²/2| ≤ |x|³/6`. -/
lemma norm_eI_taylor_le (x : ℝ) :
    ‖eI x - 1 - Complex.I * x + ((x ^ 2 / 2 : ℝ) : ℂ)‖ ≤ |x| ^ 3 / 6 := by
  rcases le_total 0 x with hx | hx
  · rw [abs_of_nonneg hx]; exact norm_eI_taylor_le_of_nonneg hx
  · have h := norm_eI_taylor_le_of_nonneg (neg_nonneg.2 hx)
    rw [abs_of_nonpos hx]
    have e : eI (-x) - 1 - Complex.I * ((-x : ℝ) : ℂ) + (((-x) ^ 2 / 2 : ℝ) : ℂ) =
        (starRingEnd ℂ) (eI x - 1 - Complex.I * x + ((x ^ 2 / 2 : ℝ) : ℂ)) := by
      rw [eI_neg]
      simp only [map_sub, map_add, map_mul, map_one, Complex.conj_I, Complex.conj_ofReal]
      push_cast; ring
    rw [e, Complex.norm_conj] at h
    exact h

/-- **(2d)** For `‖z‖ ≤ δ₀ = min(3λ₋/(2c_ξ³), √(2/λ₊))`: `|φ(z)| ≤ e^{-λ₋‖z‖²/4}`. -/
lemma charXi_near_origin (μU : Measure ℝ) [IsProbabilityMeasure μU] (hmean : ∫ u, u ∂μU = 0)
    (hvar : ∫ u, u ^ 2 ∂μU = 1) {cU : ℝ} (hcU : 0 ≤ cU) (hsupp : ∀ᵐ u ∂μU, |u| ≤ cU)
    {lm lp : ℝ} (hlm : 0 < lm) (hlp : 0 < lp)
    (hqlow : ∀ z, lm * nsq z ≤ qf (∫ u, u * (u ^ 2 - 1) ∂μU) (∫ u, (u ^ 2 - 1) ^ 2 ∂μU) z)
    (hqup : ∀ z, qf (∫ u, u * (u ^ 2 - 1) ∂μU) (∫ u, (u ^ 2 - 1) ^ 2 ∂μU) z ≤ lp * nsq z)
    (z : ℝ × ℝ) (hz1 : √(nsq z) ≤ 3 * lm / (2 * (cU + cU ^ 2 + 1) ^ 3)) (hz2 : √(nsq z) ≤ √(2 / lp)) :
    ‖charXi μU z‖ ≤ rexp (-(lm / 4) * nsq z) := by
  set Q := qf (∫ u, u * (u ^ 2 - 1) ∂μU) (∫ u, (u ^ 2 - 1) ^ 2 ∂μU) z with hQ
  have hcξ : 0 < cU + cU ^ 2 + 1 := by positivity
  set s := √(nsq z) with hs
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = nsq z := Real.sq_sqrt (nsq_nonneg z)
  have hθ := measurable_dot2_xi z
  have hθc : Continuous fun u => dot2 z (xi u) := by
    show Continuous fun u : ℝ => z.1 * u + z.2 * (u ^ 2 - 1); fun_prop
  have i_e := integrable_eI_comp μU hθ
  have i_t : Integrable (fun u => ((dot2 z (xi u) : ℝ) : ℂ)) μU :=
    (integrable_of_bdd μU hsupp hθc).ofReal
  have i_t2 : Integrable (fun u => (((dot2 z (xi u)) ^ 2 / 2 : ℝ) : ℂ)) μU :=
    (integrable_of_bdd μU hsupp (by fun_prop : Continuous fun u => dot2 z (xi u) ^ 2 / 2)).ofReal
  have hint : ∫ u, (eI (dot2 z (xi u)) - 1 - Complex.I * (dot2 z (xi u) : ℂ) +
      (((dot2 z (xi u)) ^ 2 / 2 : ℝ) : ℂ)) ∂μU = charXi μU z - ((1 - Q / 2 : ℝ) : ℂ) := by
    have j1 : Integrable (fun u => eI (dot2 z (xi u)) - 1) μU := i_e.sub (integrable_const _)
    have j2 : Integrable (fun u => Complex.I * ((dot2 z (xi u) : ℝ) : ℂ)) μU := i_t.const_mul _
    have j3 : Integrable (fun u => eI (dot2 z (xi u)) - 1 - Complex.I * ((dot2 z (xi u) : ℝ) : ℂ)) μU :=
      j1.sub j2
    rw [integral_add j3 i_t2, integral_sub j1 j2, integral_sub i_e (integrable_const _),
      integral_const, integral_const_mul, integral_complex_ofReal,
      integral_complex_ofReal, integral_div, integral_theta μU hsupp hmean hvar z,
      integral_theta_sq μU hsupp hvar z, ← hQ]
    simp only [probReal_univ, one_smul, Complex.ofReal_zero, mul_zero, sub_zero]
    unfold charXi
    push_cast; ring
  -- `|θ| ≤ c_ξ s` a.e.
  have hθb : ∀ᵐ u ∂μU, |dot2 z (xi u)| ≤ (cU + cU ^ 2 + 1) * s := by
    filter_upwards [hsupp] with u hu
    have h1 : |z.1| ≤ s := Real.abs_le_sqrt (by unfold nsq; nlinarith [sq_nonneg z.2])
    have h2 : |z.2| ≤ s := Real.abs_le_sqrt (by unfold nsq; nlinarith [sq_nonneg z.1])
    have hu2 : |u ^ 2 - 1| ≤ cU ^ 2 + 1 := by
      have := mul_self_le_mul_self (abs_nonneg u) hu
      rw [abs_le]; constructor <;> nlinarith [sq_abs u, abs_nonneg u, sq_nonneg u]
    calc |dot2 z (xi u)| = |z.1 * u + z.2 * (u ^ 2 - 1)| := rfl
      _ ≤ |z.1| * |u| + |z.2| * |u ^ 2 - 1| := by
        rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
      _ ≤ s * cU + s * (cU ^ 2 + 1) := by gcongr
      _ = (cU + cU ^ 2 + 1) * s := by ring
  have htay : ‖charXi μU z - ((1 - Q / 2 : ℝ) : ℂ)‖ ≤ ((cU + cU ^ 2 + 1) * s) ^ 3 / 6 := by
    rw [← hint]
    refine (norm_integral_le_of_norm_le_const (C := ((cU + cU ^ 2 + 1) * s) ^ 3 / 6) ?_).trans (by simp)
    filter_upwards [hθb] with u hu
    refine (norm_eI_taylor_le _).trans ?_
    gcongr
  -- the two conditions on `s`
  have hQlow : lm * s ^ 2 ≤ Q := by rw [hs2]; exact hqlow z
  have hQup : Q ≤ 2 := by
    have := hqup z
    have hs2' : s ^ 2 ≤ 2 / lp := by
      rw [← Real.sq_sqrt (show (0 : ℝ) ≤ 2 / lp by positivity)]
      exact pow_le_pow_left₀ hs0 hz2 2
    rw [← hs2] at this
    calc Q ≤ lp * s ^ 2 := this
      _ ≤ lp * (2 / lp) := by gcongr
      _ = 2 := by field_simp
  have hcube : ((cU + cU ^ 2 + 1) * s) ^ 3 / 6 ≤ lm * s ^ 2 / 4 := by
    have h1 : (cU + cU ^ 2 + 1) ^ 3 * s ≤ 3 * lm / 2 := by
      have := mul_le_mul_of_nonneg_left hz1 (by positivity : (0 : ℝ) ≤ (cU + cU ^ 2 + 1) ^ 3)
      rw [show (cU + cU ^ 2 + 1) ^ 3 * (3 * lm / (2 * (cU + cU ^ 2 + 1) ^ 3)) = 3 * lm / 2 by
        field_simp] at this
      exact this
    have : ((cU + cU ^ 2 + 1) * s) ^ 3 / 6 = (cU + cU ^ 2 + 1) ^ 3 * s * s ^ 2 / 6 := by ring
    rw [this]
    have := mul_le_mul_of_nonneg_right h1 (sq_nonneg s)
    nlinarith
  have hQ0 : 0 ≤ 1 - Q / 2 := by linarith
  have hnorm : ‖charXi μU z‖ ≤ 1 - Q / 2 + lm * s ^ 2 / 4 := by
    have := norm_sub_norm_le (charXi μU z) ((1 - Q / 2 : ℝ) : ℂ)
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hQ0] at this
    linarith
  calc ‖charXi μU z‖ ≤ 1 - Q / 4 := by linarith
    _ ≤ rexp (-(Q / 4)) := Real.one_sub_le_exp_neg _
    _ ≤ rexp (-(lm / 4) * nsq z) := by
        apply Real.exp_le_exp.2; rw [← hs2]; linarith


/-! ### (2e) The density of `(T_n, V_n)` -/

/-- Scaling on `ℝ²`: `∫⁻ F(c z) dz = c⁻² ∫⁻ F`. -/
lemma lintegral_comp_smul_prod (F : ℝ × ℝ → ℝ≥0∞) {c : ℝ} (hc : c ≠ 0) :
    ∫⁻ z : ℝ × ℝ, F (c • z) = ENNReal.ofReal ((c ^ 2)⁻¹) * ∫⁻ z, F z := by
  have h := lintegral_map_equiv F (Homeomorph.smulOfNeZero c hc).toMeasurableEquiv
    (μ := (volume : Measure (ℝ × ℝ)))
  have hf : Module.finrank ℝ (ℝ × ℝ) = 2 := by simp
  have hm : Measure.map ((Homeomorph.smulOfNeZero c hc).toMeasurableEquiv) (volume : Measure (ℝ × ℝ)) =
      ENNReal.ofReal ((c ^ 2)⁻¹) • (volume : Measure (ℝ × ℝ)) := by
    have := Measure.map_addHaar_smul (volume : Measure (ℝ × ℝ)) hc
    rw [hf, abs_of_pos (by positivity)] at this
    exact this
  rw [hm, lintegral_smul_measure, smul_eq_mul] at h
  rw [h]; rfl

/-- `∫ e^{-a‖z‖²} dz = π/a` on `ℝ²`. -/
lemma integral_exp_neg_nsq {a : ℝ} (ha : 0 < a) : ∫ z : ℝ × ℝ, rexp (-a * nsq z) = π / a := by
  have e : (fun z : ℝ × ℝ => rexp (-a * nsq z)) = fun z => rexp (-a * z.1 ^ 2) * rexp (-a * z.2 ^ 2) := by
    ext z; rw [nsq, mul_add, Real.exp_add]
  rw [e, Measure.volume_eq_prod, integral_prod_mul (fun t => rexp (-a * t ^ 2)) (fun t => rexp (-a * t ^ 2)),
    integral_gaussian, Real.mul_self_sqrt (by positivity)]

lemma nsq_smul (c : ℝ) (z : ℝ × ℝ) : nsq (c • z) = c ^ 2 * nsq z := by
  simp only [nsq, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- **(2e), first half.** `∫ |φ(z/√n)|ⁿ dz ≤ 4π/λ₋ + n ρ^{n-6} I₆` for `n ≥ 6`. -/
lemma lintegral_charXi_pow_le (μU : Measure ℝ) [IsProbabilityMeasure μU] (hcont : Continuous (charXi μU))
    {lm δ0 ρ : ℝ} (hlm : 0 < lm) (hρ0 : 0 ≤ ρ)
    (hnear : ∀ w : ℝ × ℝ, nsq w ≤ δ0 ^ 2 → ‖charXi μU w‖ ≤ rexp (-(lm / 4) * nsq w))
    (hfar : ∀ w : ℝ × ℝ, δ0 ^ 2 ≤ nsq w → ‖charXi μU w‖ ≤ ρ) (n : ℕ) (hn : 6 ≤ n) :
    ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n ≤
      ENNReal.ofReal (4 * π / lm) + ENNReal.ofReal (n * ρ ^ (n - 6)) * ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hsn : (√(n : ℝ))⁻¹ ≠ 0 := inv_ne_zero (Real.sqrt_pos.2 hn').ne'
  have hc2 : ((√(n : ℝ))⁻¹) ^ 2 = (n : ℝ)⁻¹ := by rw [inv_pow, Real.sq_sqrt hn'.le]
  have hpt : ∀ z : ℝ × ℝ, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n ≤
      ENNReal.ofReal (rexp (-(lm / 4) * nsq z)) +
        ENNReal.ofReal (ρ ^ (n - 6)) * ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ 6 := by
    intro z
    set w := (√(n : ℝ))⁻¹ • z
    have hw : nsq w = nsq z / n := by rw [nsq_smul, hc2]; ring
    rw [← ofReal_norm, ← ENNReal.ofReal_pow (norm_nonneg _), ← ENNReal.ofReal_pow (norm_nonneg _),
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_add (exp_pos _).le (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    rcases le_total (nsq w) (δ0 ^ 2) with h | h
    · have h1 := hnear w h
      have : ‖charXi μU w‖ ^ n ≤ rexp (-(lm / 4) * nsq z) := by
        calc ‖charXi μU w‖ ^ n ≤ rexp (-(lm / 4) * nsq w) ^ n := pow_le_pow_left₀ (norm_nonneg _) h1 n
          _ = rexp (-(lm / 4) * nsq z) := by
              rw [← Real.exp_nat_mul, hw]; congr 1; field_simp
      have : 0 ≤ ρ ^ (n - 6) * ‖charXi μU w‖ ^ 6 := by positivity
      linarith
    · have h1 := hfar w h
      have : ‖charXi μU w‖ ^ n = ‖charXi μU w‖ ^ (n - 6) * ‖charXi μU w‖ ^ 6 := by
        rw [← pow_add, Nat.sub_add_cancel hn]
      rw [this]
      have : ‖charXi μU w‖ ^ (n - 6) * ‖charXi μU w‖ ^ 6 ≤ ρ ^ (n - 6) * ‖charXi μU w‖ ^ 6 :=
        mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) h1 _) (by positivity)
      have : 0 ≤ rexp (-(lm / 4) * nsq z) := (exp_pos _).le
      linarith
  have hm1 : Measurable fun z : ℝ × ℝ => ENNReal.ofReal (rexp (-(lm / 4) * nsq z)) :=
    ENNReal.measurable_ofReal.comp (by have := measurable_nsq; fun_prop)
  have hm2 : Measurable fun z : ℝ × ℝ => ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ 6 :=
    ((hcont.comp (continuous_const_smul _)).measurable.enorm).pow_const 6
  calc ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n
      ≤ ∫⁻ z, (ENNReal.ofReal (rexp (-(lm / 4) * nsq z)) +
          ENNReal.ofReal (ρ ^ (n - 6)) * ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ 6) := lintegral_mono hpt
    _ = (∫⁻ z, ENNReal.ofReal (rexp (-(lm / 4) * nsq z))) +
          ENNReal.ofReal (ρ ^ (n - 6)) * ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ 6 := by
        rw [lintegral_add_left hm1, lintegral_const_mul _ hm2]
    _ = ENNReal.ofReal (4 * π / lm) + ENNReal.ofReal (n * ρ ^ (n - 6)) * ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 := by
        rw [lintegral_comp_smul_prod (fun z => ‖charXi μU z‖ₑ ^ 6) hsn, hc2, inv_inv, ← mul_assoc,
          ← ENNReal.ofReal_mul (by positivity), mul_comm (ρ ^ (n - 6))]
        congr 1
        rw [← ofReal_integral_eq_lintegral_ofReal]
        · rw [integral_exp_neg_nsq (by positivity : (0 : ℝ) < lm / 4)]
          congr 1
          rw [div_div_eq_mul_div]
          ring
        · rw [show lm / 4 = lm / 2 / 2 by ring]
          exact integrable_gauss2 (ε := lm / 2) (by positivity)
        · exact ae_of_all _ fun z => (exp_pos _).le

lemma Kgauss_sub_comm (ε : ℝ) (a b : ℝ × ℝ) : Kgauss ε (a - b) = Kgauss ε (b - a) := by
  simp only [Kgauss, nsq, Prod.fst_sub, Prod.snd_sub]; ring_nf

/-- The smoothed density `(2π)² p_ε(x) = E K_ε(S_n - x)` is bounded by `∫ |φ_n|`. -/
lemma lintegral_Kgauss_TV_le (μU : Measure ℝ) [IsProbabilityMeasure μU] (hcont : Continuous (charXi μU))
    (n : ℕ) {IFJ : ℝ} (hchar : ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n ≤ ENNReal.ofReal IFJ)
    {ε : ℝ} (hε : 0 < ε) (x : ℝ × ℝ) :
    ∫⁻ U, ENNReal.ofReal (Kgauss ε (TVStat n U - x)) ∂(Measure.pi fun _ : Fin n => μU) ≤ ENNReal.ofReal IFJ := by
  set P := Measure.pi fun _ : Fin n => μU
  have hX : Measurable fun U => TVStat n U - x := (measurable_TVStat n).sub measurable_const
  have hKint : Integrable (fun U => Kgauss ε (TVStat n U - x)) P :=
    Integrable.of_bound ((measurable_Kgauss ε).comp hX).aestronglyMeasurable (2 * π / ε)
      (ae_of_all _ fun U => by
        rw [Real.norm_eq_abs, abs_of_nonneg (Kgauss_nonneg hε _)]; exact Kgauss_le hε _)
  have hGF := integral_gauss_charfun P hX hε
  rw [integral_complex_ofReal] at hGF
  -- `|E e^{i z·(S - x)}| = |φ(z/√n)|ⁿ`
  have hnorm : ∀ z : ℝ × ℝ, ‖∫ U, eI (dot2 z (TVStat n U - x)) ∂P‖ = ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ ^ n := by
    intro z
    have e : ∀ U, eI (dot2 z (TVStat n U - x)) = eI (dot2 z (TVStat n U)) * eI (-dot2 z x) := by
      intro U; rw [← eI_add]; congr 1; simp only [dot2, Prod.fst_sub, Prod.snd_sub]; ring
    simp_rw [e]
    rw [integral_mul_const, norm_mul, norm_eI, mul_one, ← norm_pow]
    congr 1
    exact integral_eI_TV μU n z
  have hbound : ∫ U, Kgauss ε (TVStat n U - x) ∂P ≤
      ∫ z : ℝ × ℝ, rexp (-(ε / 2) * nsq z) * ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ ^ n := by
    have h1 : ∫ U, Kgauss ε (TVStat n U - x) ∂P = ‖((∫ U, Kgauss ε (TVStat n U - x) ∂P : ℝ) : ℂ)‖ := by
      rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (integral_nonneg fun U => Kgauss_nonneg hε _)]
    rw [h1, ← hGF]
    refine (norm_integral_le_integral_norm _).trans (le_of_eq ?_)
    congr 1; ext z
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (exp_pos _), hnorm]
  have hint : Integrable (fun z : ℝ × ℝ => rexp (-(ε / 2) * nsq z) * ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ ^ n) := by
    refine (integrable_gauss2 hε).mono'
      (((continuous_exp.comp (continuous_const.mul (by unfold nsq; fun_prop))).mul
        ((hcont.comp (continuous_const_smul _)).norm.pow n)).aestronglyMeasurable) (ae_of_all _ fun z => ?_)
    have h1 : ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ ^ n ≤ 1 := pow_le_one₀ (norm_nonneg _) (norm_charXi_le μU _)
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (exp_pos _).le h1
  calc ∫⁻ U, ENNReal.ofReal (Kgauss ε (TVStat n U - x)) ∂P
      = ENNReal.ofReal (∫ U, Kgauss ε (TVStat n U - x) ∂P) :=
        (ofReal_integral_eq_lintegral_ofReal hKint (ae_of_all _ fun U => Kgauss_nonneg hε _)).symm
    _ ≤ ENNReal.ofReal (∫ z : ℝ × ℝ, rexp (-(ε / 2) * nsq z) * ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ ^ n) :=
        ENNReal.ofReal_le_ofReal hbound
    _ = ∫⁻ z : ℝ × ℝ, ENNReal.ofReal (rexp (-(ε / 2) * nsq z) * ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ ^ n) :=
        ofReal_integral_eq_lintegral_ofReal hint (ae_of_all _ fun z =>
          mul_nonneg (exp_pos _).le (pow_nonneg (norm_nonneg _) _))
    _ ≤ ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n := by
        refine lintegral_mono fun z => ?_
        rw [← ofReal_norm, ← ENNReal.ofReal_pow (norm_nonneg _)]
        apply ENNReal.ofReal_le_ofReal
        exact mul_le_of_le_one_left (by positivity) (Real.exp_le_one_iff.2 (by
          have := nsq_nonneg z; nlinarith))
    _ ≤ ENNReal.ofReal IFJ := hchar

/-- Mass of a Gaussian in a centred window: `N(c, ε)(c - δ, c + δ) ≥ 1 - 2e^{-δ²/(2ε)}`. -/
lemma gaussianReal_Ioo_ge {ε : ℝ} (hε : 0 < ε) (c : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ENNReal.ofReal (1 - 2 * rexp (-(δ ^ 2) / (2 * ε))) ≤
      ∫⁻ t in Ioo (c - δ) (c + δ), gaussianPDF c (NNReal.mk ε hε.le) t := by
  have hv0 : NNReal.mk ε hε.le ≠ 0 := by
    rw [ne_eq, ← NNReal.coe_eq_zero, NNReal.coe_mk]; exact hε.ne'
  rw [← gaussianReal_apply c hv0, show gaussianReal c (NNReal.mk ε hε.le) = (gaussianReal 0 (NNReal.mk ε hε.le)).map (· + c) by
      rw [gaussianReal_map_add_const, zero_add],
    Measure.map_apply (measurable_add_const c) measurableSet_Ioo, preimage_add_const_Ioo,
    show c - δ - c = -δ by ring, show c + δ - c = δ by ring]
  have htail := gaussianReal_abs_ge_le hv0 hδ.le
  have hcompl : (Ioo (-δ) δ)ᶜ = {x : ℝ | δ ≤ |x|} := by
    ext x; simp only [mem_compl_iff, mem_Ioo, not_and_or, not_lt, mem_setOf_eq, le_abs]
    constructor <;> rintro (h | h) <;> first | (left; linarith) | (right; linarith)
  rw [← compl_compl (Ioo (-δ) δ), prob_compl_eq_one_sub (measurableSet_Ioo.compl), hcompl]
  calc ENNReal.ofReal (1 - 2 * rexp (-(δ ^ 2) / (2 * ε)))
      = 1 - ENNReal.ofReal (2 * rexp (-(δ ^ 2) / (2 * ε))) := by
        rw [ENNReal.ofReal_sub _ (by positivity), ENNReal.ofReal_one]
    _ ≤ 1 - gaussianReal 0 (NNReal.mk ε hε.le) {x : ℝ | δ ≤ |x|} := tsub_le_tsub_left htail 1


/-- **(2e), second half (Gaussian smoothing and outer/inner regularity).** If `∫ |φ(z/√n)|ⁿ dz ≤ I_FJ`, then
`(T_n, V_n)` has a density bounded by `I_FJ/(2π)²`. -/
lemma TVStat_densLe (μU : Measure ℝ) [IsProbabilityMeasure μU] (hcont : Continuous (charXi μU)) (n : ℕ)
    {IFJ : ℝ} (hIFJ : 0 ≤ IFJ) (hchar : ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n ≤ ENNReal.ofReal IFJ) :
    ∀ E : Set (ℝ × ℝ), MeasurableSet E →
      (Measure.pi fun _ : Fin n => μU).map (TVStat n) E ≤ ENNReal.ofReal (IFJ / (2 * π) ^ 2) * volume E := by
  have hpi : (0 : ℝ) < (2 * π) ^ 2 := by positivity
  have hC : ENNReal.ofReal IFJ = ENNReal.ofReal ((2 * π) ^ 2) * ENNReal.ofReal (IFJ / (2 * π) ^ 2) := by
    rw [← ENNReal.ofReal_mul hpi.le]; congr 1; field_simp
  -- Step A: compact `K`, `δ > 0`, `ε > 0`
  have hA : ∀ K : Set (ℝ × ℝ), IsCompact K → ∀ δ : ℝ, 0 < δ → ∀ ε : ℝ, 0 < ε →
      ENNReal.ofReal (1 - 2 * rexp (-(δ ^ 2) / (2 * ε))) *
          ENNReal.ofReal (1 - 2 * rexp (-(δ ^ 2) / (2 * ε))) *
          (Measure.pi fun _ : Fin n => μU).map (TVStat n) K ≤
        ENNReal.ofReal (IFJ / (2 * π) ^ 2) * volume (Metric.cthickening δ K) := by
    intro K hK δ hδ ε hε
    have hKm : MeasurableSet K := hK.isClosed.measurableSet
    have hKδ : MeasurableSet (Metric.cthickening δ K) := Metric.isClosed_cthickening.measurableSet
    set g := ENNReal.ofReal (1 - 2 * rexp (-(δ ^ 2) / (2 * ε)))
    have hmF : Measurable fun p : (Fin n → ℝ) × (ℝ × ℝ) => ENNReal.ofReal (Kgauss ε (TVStat n p.1 - p.2)) :=
      ENNReal.measurable_ofReal.comp ((measurable_Kgauss ε).comp
        (((measurable_TVStat n).comp measurable_fst).sub measurable_snd))
    have hlow : ∀ U : Fin n → ℝ, K.indicator (fun _ => ENNReal.ofReal ((2 * π) ^ 2) * g * g) (TVStat n U) ≤
        ∫⁻ x in Metric.cthickening δ K, ENNReal.ofReal (Kgauss ε (TVStat n U - x)) := by
      intro U
      by_cases hU : TVStat n U ∈ K
      · rw [indicator_of_mem hU]
        set c := TVStat n U
        have hbox : Ioo (c.1 - δ) (c.1 + δ) ×ˢ Ioo (c.2 - δ) (c.2 + δ) ⊆ Metric.cthickening δ K := by
          intro x hx
          refine Metric.mem_cthickening_of_dist_le x c δ K hU ?_
          rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
          simp only [mem_prod, mem_Ioo] at hx
          exact max_le (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩)
        calc ENNReal.ofReal ((2 * π) ^ 2) * g * g
            ≤ ENNReal.ofReal ((2 * π) ^ 2) * (∫⁻ t in Ioo (c.1 - δ) (c.1 + δ), gaussianPDF c.1 (NNReal.mk ε hε.le) t) *
                (∫⁻ t in Ioo (c.2 - δ) (c.2 + δ), gaussianPDF c.2 (NNReal.mk ε hε.le) t) := by
              gcongr
              · exact gaussianReal_Ioo_ge hε c.1 hδ
              · exact gaussianReal_Ioo_ge hε c.2 hδ
          _ = ∫⁻ x in Ioo (c.1 - δ) (c.1 + δ) ×ˢ Ioo (c.2 - δ) (c.2 + δ),
                ENNReal.ofReal (Kgauss ε (c - x)) := by
              rw [Measure.volume_eq_prod, ← Measure.prod_restrict]
              have e : ∀ x : ℝ × ℝ, ENNReal.ofReal (Kgauss ε (c - x)) =
                  ENNReal.ofReal ((2 * π) ^ 2) *
                    (gaussianPDF c.1 (NNReal.mk ε hε.le) x.1 * gaussianPDF c.2 (NNReal.mk ε hε.le) x.2) := by
                intro x
                rw [Kgauss_sub_comm, Kgauss_eq_pdf hε, gaussianPDF, gaussianPDF,
                  ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ (2 * π) ^ 2),
                  ENNReal.ofReal_mul (gaussianPDFReal_nonneg _ _ _)]
              simp_rw [e]
              rw [lintegral_const_mul _ (f := fun x : ℝ × ℝ =>
                    gaussianPDF c.1 (NNReal.mk ε hε.le) x.1 * gaussianPDF c.2 (NNReal.mk ε hε.le) x.2)
                  (((measurable_gaussianPDF c.1 (NNReal.mk ε hε.le)).comp measurable_fst).mul
                    ((measurable_gaussianPDF c.2 (NNReal.mk ε hε.le)).comp measurable_snd)),
                lintegral_prod_mul (measurable_gaussianPDF _ _).aemeasurable
                  (measurable_gaussianPDF _ _).aemeasurable, mul_assoc]
          _ ≤ ∫⁻ x in Metric.cthickening δ K, ENNReal.ofReal (Kgauss ε (c - x)) :=
              lintegral_mono_set hbox
      · rw [indicator_of_notMem hU]; exact zero_le
    have hcomb : ENNReal.ofReal ((2 * π) ^ 2) * (g * g * (Measure.pi fun _ : Fin n => μU).map (TVStat n) K) ≤
        ENNReal.ofReal ((2 * π) ^ 2) * (ENNReal.ofReal (IFJ / (2 * π) ^ 2) * volume (Metric.cthickening δ K)) := by
      calc ENNReal.ofReal ((2 * π) ^ 2) * (g * g * (Measure.pi fun _ : Fin n => μU).map (TVStat n) K)
          = ∫⁻ U, K.indicator (fun _ => ENNReal.ofReal ((2 * π) ^ 2) * g * g) (TVStat n U)
              ∂(Measure.pi fun _ : Fin n => μU) := by
            rw [lintegral_indicator_const_comp (measurable_TVStat n) hKm, Measure.map_apply (measurable_TVStat n) hKm]
            ring
        _ ≤ ∫⁻ U, (∫⁻ x in Metric.cthickening δ K, ENNReal.ofReal (Kgauss ε (TVStat n U - x)))
              ∂(Measure.pi fun _ : Fin n => μU) := lintegral_mono hlow
        _ = ∫⁻ x in Metric.cthickening δ K, ∫⁻ U, ENNReal.ofReal (Kgauss ε (TVStat n U - x))
              ∂(Measure.pi fun _ : Fin n => μU) :=
            lintegral_lintegral_swap
              (f := fun (U : Fin n → ℝ) (x : ℝ × ℝ) => ENNReal.ofReal (Kgauss ε (TVStat n U - x)))
              hmF.aemeasurable
        _ ≤ ∫⁻ _x in Metric.cthickening δ K, ENNReal.ofReal IFJ :=
            lintegral_mono fun x => lintegral_Kgauss_TV_le μU hcont n hchar hε x
        _ = ENNReal.ofReal ((2 * π) ^ 2) *
              (ENNReal.ofReal (IFJ / (2 * π) ^ 2) * volume (Metric.cthickening δ K)) := by
            rw [setLIntegral_const, hC, mul_assoc]
    exact (ENNReal.mul_le_mul_iff_right (ENNReal.ofReal_pos.2 hpi).ne' ENNReal.ofReal_ne_top).1 hcomb
  -- Step B: `ε ↓ 0`
  have hB : ∀ K : Set (ℝ × ℝ), IsCompact K → ∀ δ : ℝ, 0 < δ →
      (Measure.pi fun _ : Fin n => μU).map (TVStat n) K ≤
        ENNReal.ofReal (IFJ / (2 * π) ^ 2) * volume (Metric.cthickening δ K) := by
    intro K hK δ hδ
    have hlim : Tendsto (fun ε : ℝ => 1 - 2 * rexp (-(δ ^ 2) / (2 * ε))) (𝓝[>] 0) (𝓝 1) := by
      have h1 : Tendsto (fun ε : ℝ => δ ^ 2 / 2 * ε⁻¹) (𝓝[>] 0) atTop :=
        tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity)
      have h2 : Tendsto (fun ε : ℝ => -(δ ^ 2) / (2 * ε)) (𝓝[>] 0) atBot := by
        refine (tendsto_neg_atTop_atBot.comp h1).congr' (Eventually.of_forall fun ε => ?_)
        simp only [Function.comp]; field_simp
      have h3 := (Real.tendsto_exp_atBot.comp h2).const_mul 2
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub h3
    have hg : Tendsto (fun ε : ℝ => ENNReal.ofReal (1 - 2 * rexp (-(δ ^ 2) / (2 * ε)))) (𝓝[>] 0) (𝓝 1) := by
      simpa using ENNReal.tendsto_ofReal hlim
    have hgg := ENNReal.Tendsto.mul_const
      (ENNReal.Tendsto.mul hg (Or.inl one_ne_zero) hg (Or.inl one_ne_zero))
      (Or.inr (measure_ne_top ((Measure.pi fun _ : Fin n => μU).map (TVStat n)) K))
    rw [mul_one, one_mul] at hgg
    exact le_of_tendsto hgg (eventually_nhdsWithin_of_forall fun ε hε => hA K hK δ hδ ε hε)
  -- Step C: `δ ↓ 0`
  have hCK : ∀ K : Set (ℝ × ℝ), IsCompact K →
      (Measure.pi fun _ : Fin n => μU).map (TVStat n) K ≤ ENNReal.ofReal (IFJ / (2 * π) ^ 2) * volume K := by
    intro K hK
    have ht := (tendsto_measure_cthickening_of_isCompact (μ := (volume : Measure (ℝ × ℝ))) hK).mono_left
      (nhdsWithin_le_nhds (s := Ioi 0))
    have ht' := ENNReal.Tendsto.const_mul ht (Or.inr ENNReal.ofReal_ne_top)
      (a := ENNReal.ofReal (IFJ / (2 * π) ^ 2))
    exact ge_of_tendsto ht' (eventually_nhdsWithin_of_forall fun δ hδ => hB K hK δ hδ)
  -- Step D: inner regularity of the finite measure `μ_n`
  intro E hE
  rw [hE.measure_eq_iSup_isCompact ((Measure.pi fun _ : Fin n => μU).map (TVStat n))]
  refine iSup_le fun K => iSup_le fun hKE => iSup_le fun hK => (hCK K hK).trans ?_
  gcongr


/-! ## Assembly from a density bound for `(T_n, V_n)` -/

/-- **Proposition 5.1(d) from the Step 2 conclusion.** If, for all `n ≥ 6`, the law of `(T_n, V_n)` has density at
most `Cp` (Step 2), then `(FJ) ⇒ (K)` with `γ = c_t^{FJ}/(5 + c_t^{FJ})` and `(C_K, c_K, γ, n_K)` depending only on
`μU` (they are chosen before `tr, Q, P`). -/
theorem prop_family_fj_implies_K_of_dens (μU : Measure ℝ) (hμU : IsFJResidualLaw μU)
    (hKer : FJKernelLemma μU) (hLow : LemLowK0) {Cp : ℝ} (hCp : 0 ≤ Cp)
    (hdens : ∀ n : ℕ, 6 ≤ n → DensLe ((Measure.pi fun _ : Fin n => μU).map (TVStat n)) Cp) :
    ∃ (CK cK γ : ℝ) (nK : ℕ), γ < 1 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P → FamilyFJ tr Q μU → TransferIneqK tr P CK cK γ nK := by
  haveI := hμU.prob
  obtain ⟨cU, hcU, hsupp⟩ := hμU.bdd_supp
  obtain ⟨ct, hct_def⟩ : ∃ ct, ct = ctFJ cU := ⟨_, rfl⟩
  have hct : 0 < ct := by rw [hct_def]; exact ctFJ_pos hcU
  obtain ⟨A, hA_def⟩ : ∃ A, A = √2 * Cp / cgK0 := ⟨_, rfl⟩
  have hA : 0 ≤ A := by rw [hA_def]; exact div_nonneg (mul_nonneg (Real.sqrt_nonneg _) hCp) cgK0_pos.le
  obtain ⟨CK, hCK_def⟩ : ∃ CK, CK = max (A + 4) (exp ct) := ⟨_, rfl⟩
  have hCK4 : 4 ≤ CK := by rw [hCK_def]; exact le_trans (by linarith) (le_max_left _ _)
  refine ⟨CK, ct / 64, ct / (5 + ct), 64, ?_, ?_⟩
  · rw [div_lt_one (by linarith)]; linarith
  intro tr Q P hCP hFJ
  refine ⟨by linarith, div_pos hct (by norm_num), div_pos hct (by linarith),
    (div_le_one (by linarith)).2 (by linarith), ?_⟩
  intro n hn B hB
  have hn2 : 2 ≤ n := by omega
  obtain ⟨κ, hκ, hP, hG⟩ := hKer tr Q P hCP hFJ n hn2
  have hn' : (64 : ℝ) ≤ n := by exact_mod_cast hn
  have hνdens : DensLe (tvLaw μU n) (√2 * Cp) := tvLaw_densLe_of_TV μU n hn2 hCp (hdens n (by omega))
  rw [hP, hG]
  have hp1 : (tvLaw μU n).bind κ B ≤ 1 := bind_le_one _ κ hB
  have hg1 : (tvLaw (gaussianReal 0 1) n).bind κ B ≤ 1 := bind_le_one _ κ hB
  have hpne : (tvLaw μU n).bind κ B ≠ ∞ := ne_top_of_le_ne_top ENNReal.one_ne_top hp1
  have hgne : (tvLaw (gaussianReal 0 1) n).bind κ B ≠ ∞ := ne_top_of_le_ne_top ENNReal.one_ne_top hg1
  -- the comparison for each admissible `R`
  have hcomp : ∀ R : ℝ, 1 ≤ R → R ≤ √(n : ℝ) / 8 →
      ((tvLaw μU n).bind κ B).toReal ≤
        A * exp (5 * R ^ 2) * ((tvLaw (gaussianReal 0 1) n).bind κ B).toReal + 4 * exp (-(ct * R ^ 2)) := by
    intro R hR1 hRn
    have hbox : ∀ E, MeasurableSet E → E ⊆ tvBox R →
        tvLaw μU n E ≤ ENNReal.ofReal (A * exp (5 * R ^ 2)) * tvLaw (gaussianReal 0 1) n E := by
      intro E hE hES
      have hlow := hLow n (by omega) R hR1 hRn E hE hES
      have hexp : exp (5 * R ^ 2) * exp (-(5 * R ^ 2)) = 1 := by rw [← Real.exp_add]; simp
      have hcg := cgK0_pos.ne'
      have hreal : √2 * Cp = A * exp (5 * R ^ 2) * (cgK0 * exp (-(5 * R ^ 2))) := by
        rw [hA_def]
        calc √2 * Cp = √2 * Cp / cgK0 * cgK0 * (exp (5 * R ^ 2) * exp (-(5 * R ^ 2))) := by
              rw [hexp, div_mul_cancel₀ _ hcg, mul_one]
          _ = _ := by ring
      calc tvLaw μU n E ≤ ENNReal.ofReal (√2 * Cp) * volume E := hνdens E hE
        _ = ENNReal.ofReal (A * exp (5 * R ^ 2)) *
              (ENNReal.ofReal (cgK0 * exp (-(5 * R ^ 2))) * volume E) := by
            rw [← mul_assoc, ← ENNReal.ofReal_mul (mul_nonneg hA (exp_pos _).le), ← hreal]
        _ ≤ ENNReal.ofReal (A * exp (5 * R ^ 2)) * tvLaw (gaussianReal 0 1) n E :=
            mul_le_mul_right hlow _
    have h1 := bind_le_of_box (tvLaw μU n) (tvLaw (gaussianReal 0 1) n) κ (measurableSet_tvBox R) _ hbox hB
    have h2 := tvLaw_box_compl_le μU hμU.mean_zero hμU.var_one hcU hsupp n hn hR1 hRn
    rw [← hct_def] at h2
    have h3 : (tvLaw μU n).bind κ B ≤ ENNReal.ofReal (A * exp (5 * R ^ 2) *
        ((tvLaw (gaussianReal 0 1) n).bind κ B).toReal + 4 * exp (-(ct * R ^ 2))) := by
      rw [ENNReal.ofReal_add (mul_nonneg (mul_nonneg hA (exp_pos _).le) ENNReal.toReal_nonneg)
          (by positivity), ENNReal.ofReal_mul (mul_nonneg hA (exp_pos _).le), ENNReal.ofReal_toReal hgne]
      exact h1.trans (add_le_add_right h2 _)
    exact ENNReal.toReal_le_of_le_ofReal (by positivity) h3
  have hmain := clip_opt hA hct hn' ENNReal.toReal_nonneg
    (ENNReal.toReal_le_of_le_ofReal zero_le_one (by simpa using hg1))
    (ENNReal.toReal_le_of_le_ofReal zero_le_one (by simpa using hp1)) hcomp
  rw [← hCK_def] at hmain
  have hγ0 : 0 ≤ ct / (5 + ct) := (div_pos hct (by linarith)).le
  rw [← ENNReal.ofReal_toReal hpne, ← ENNReal.ofReal_toReal hgne,
    ENNReal.ofReal_rpow_of_nonneg ENNReal.toReal_nonneg hγ0,
    ← ENNReal.ofReal_mul (by linarith),
    ← ENNReal.ofReal_add (mul_nonneg (by linarith) (Real.rpow_nonneg ENNReal.toReal_nonneg _))
      (mul_nonneg (by linarith) (exp_pos _).le)]
  apply ENNReal.ofReal_le_ofReal
  have : 4 * exp (-(ct / 64 * (n : ℝ))) ≤ CK * exp (-(ct / 64 * (n : ℝ))) :=
    mul_le_mul_of_nonneg_right hCK4 (exp_pos _).le
  linarith

/-! ### Step 2 assembled: the density of `(T_n, V_n)` is bounded by `I_FJ/(2π)²` (constants depend only on `μU`) -/

/-- **Step 2 (in-house Fourier bound).** Under `(FJ)`'s residual law, there is `C_p ≥ 0` depending only on `μU`
with: for every `n ≥ 6`, the law of `(T_n, V_n)` has density at most `C_p`. Constants: `M₃ = π M_f³/√3` (2a),
`I₆ ≤ (2π)² M₃` (2b), `λ₋ = det Σ_ξ / tr Σ_ξ ≤ λ_min`, `λ₊ = tr Σ_ξ ≥ λ_max`, `δ₀ = min(3λ₋/(2c_ξ³), √(2/λ₊))` (2d),
`ρ = ρ_{δ₀} < 1` (2c), `I_FJ = 4π/λ₋ + I₆ sup_{n ≥ 6} n ρ^{n-6}` (2e). -/
theorem TV_densLe (μU : Measure ℝ) (hμU : IsFJResidualLaw μU) :
    ∃ Cp : ℝ, 0 ≤ Cp ∧ ∀ n : ℕ, 6 ≤ n → DensLe ((Measure.pi fun _ : Fin n => μU).map (TVStat n)) Cp := by
  haveI := hμU.prob
  obtain ⟨f, Mf, hfm, hf0, hfM, hμf⟩ := hμU.bdd_dens
  obtain ⟨cU, hcU, hsupp⟩ := hμU.bdd_supp
  have hMf : 0 ≤ Mf := (hf0 0).trans (hfM 0)
  have hle : μU ≤ ENNReal.ofReal Mf • (volume : Measure ℝ) := by
    rw [hμf]; exact withDensity_le_smul_volume hfM
  have hac : μU ≪ volume := by rw [hμf]; exact withDensity_absolutelyContinuous _ _
  have hcont := continuous_charXi μU hcU.le hsupp
  -- (2b)
  have hI6 := lintegral_charXi_six_le μU hcU.le hsupp hMf hle
  have hI6ne : ∫⁻ z, ‖charXi μU z‖ₑ ^ 6 ≠ ∞ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top hI6
  -- the covariance `Σ_ξ = [[1, A₁₂], [A₁₂, A₂₂]]`
  set A12 := ∫ u, u * (u ^ 2 - 1) ∂μU with hA12
  set A22 := ∫ u, (u ^ 2 - 1) ^ 2 ∂μU with hA22
  have hdet : A22 - A12 ^ 2 ≠ 0 := by
    have h := hμU.cov_nonsing
    simp only [covUU2, hμU.mean_zero, hμU.var_one, sub_zero, Matrix.det_fin_two_of] at h
    intro h'; apply h; rw [← hA12, ← hA22]; linear_combination h'
  have hA22nn : 0 ≤ A22 := integral_nonneg fun u => sq_nonneg _
  have hqnn : ∀ z, 0 ≤ qf A12 A22 z := fun z => by
    rw [← integral_theta_sq μU hsupp hμU.var_one z]; exact integral_nonneg fun u => sq_nonneg _
  have hdetpos : 0 < A22 - A12 ^ 2 := by
    have := hqnn (A12, -1)
    simp only [qf] at this
    exact lt_of_le_of_ne (by nlinarith) (Ne.symm hdet)
  set lm := (A22 - A12 ^ 2) / (1 + A22) with hlm_def
  set lp := 1 + A22 with hlp_def
  have hlp : 0 < lp := by linarith
  have hlm : 0 < lm := div_pos hdetpos hlp
  have hqlow : ∀ z, lm * nsq z ≤ qf A12 A22 z := by
    intro z
    rw [hlm_def, div_mul_eq_mul_div, div_le_iff₀ hlp]
    simp only [qf, nsq]
    nlinarith [sq_nonneg (z.1 + A12 * z.2), sq_nonneg (A12 * z.1 + A22 * z.2)]
  have hqup : ∀ z, qf A12 A22 z ≤ lp * nsq z := by
    intro z
    have := hqnn (z.2, -z.1)
    simp only [qf, nsq] at this ⊢
    nlinarith
  -- (2d): `δ₀`
  set cξ := cU + cU ^ 2 + 1 with hcξ
  have hcξ0 : 0 < cξ := by positivity
  set δ0 := min (3 * lm / (2 * cξ ^ 3)) (√(2 / lp)) with hδ0
  have hδ00 : 0 < δ0 := lt_min (by positivity) (Real.sqrt_pos.2 (by positivity))
  have hnear : ∀ w : ℝ × ℝ, nsq w ≤ δ0 ^ 2 → ‖charXi μU w‖ ≤ rexp (-(lm / 4) * nsq w) := by
    intro w hw
    have hs : √(nsq w) ≤ δ0 := by
      rw [← Real.sqrt_sq hδ00.le]; exact Real.sqrt_le_sqrt hw
    exact charXi_near_origin μU hμU.mean_zero hμU.var_one hcU.le hsupp hlm hlp hqlow hqup w
      (hs.trans (min_le_left _ _)) (hs.trans (min_le_right _ _))
  -- (2c): `ρ = ρ_{δ₀} < 1`
  obtain ⟨ρ, hρ0, hρ1, hfar⟩ := exists_rho μU hac hcU.le hsupp hI6ne hδ00
  -- `sup_{n ≥ 6} n ρ^{n-6} ≤ B + 6`
  obtain ⟨B, hB⟩ := (tendsto_self_mul_const_pow_of_lt_one hρ0 hρ1).bddAbove_range
  have hB0 : 0 ≤ B := by
    have := hB ⟨0, rfl⟩; simpa using this
  have hnρ : ∀ n : ℕ, 6 ≤ n → (n : ℝ) * ρ ^ (n - 6) ≤ B + 6 := by
    intro n hn
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 6 := ⟨n - 6, by omega⟩
    rw [Nat.add_sub_cancel]
    have h1 : (m : ℝ) * ρ ^ m ≤ B := hB ⟨m, rfl⟩
    have h2 : ρ ^ m ≤ 1 := pow_le_one₀ hρ0 hρ1.le
    push_cast
    nlinarith
  -- (2e)
  set I6r := (2 * π) ^ 2 * (π * Mf ^ 3 / √3) with hI6r
  have hI6r0 : 0 ≤ I6r := by positivity
  set IFJ := 4 * π / lm + (B + 6) * I6r with hIFJ
  have hIFJ0 : 0 ≤ IFJ := by positivity
  refine ⟨IFJ / (2 * π) ^ 2, by positivity, fun n hn => ?_⟩
  have hchar : ∫⁻ z, ‖charXi μU ((√(n : ℝ))⁻¹ • z)‖ₑ ^ n ≤ ENNReal.ofReal IFJ := by
    refine (lintegral_charXi_pow_le μU hcont hlm hρ0 hnear hfar n hn).trans ?_
    rw [hIFJ, ENNReal.ofReal_add (by positivity) (by positivity),
      ENNReal.ofReal_mul (by linarith : (0 : ℝ) ≤ B + 6)]
    exact add_le_add_right (mul_le_mul' (ENNReal.ofReal_le_ofReal (hnρ n hn)) hI6) _
  exact TVStat_densLe μU hcont n hIFJ0 hchar

/-! ## Proposition 5.1(d): `(FJ) ⇒ (K)` -/

/-- **Proposition 5.1(d)** (`A4_cor2g_part2.tex` §5.7): under `(FJ)` with residual law `μU`, inequality `(K)` holds
with `γ = c_t^{FJ}/(5 + c_t^{FJ}) ∈ (0, 1)` and constants `(C_K, c_K, γ, n_K)` depending only on `μU` (they are chosen
before `tr, Q, P`). The external helpers enter as the explicit records `FJKernelLemma μU` (`A4:lemKernel` at `k = 0`,
Householder reflection) and `LemLowK0` (`A4:lemLow` at `k = 0`). -/
theorem prop_family_fj_implies_K (μU : Measure ℝ) (hμU : IsFJResidualLaw μU)
    (hKer : FJKernelLemma μU) (hLow : LemLowK0) :
    ∃ (CK cK γ : ℝ) (nK : ℕ), γ < 1 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P → FamilyFJ tr Q μU → TransferIneqK tr P CK cK γ nK := by
  obtain ⟨Cp, hCp, hdens⟩ := TV_densLe μU hμU
  exact prop_family_fj_implies_K_of_dens μU hμU hKer hLow hCp hdens

end FJ
end Cor2G
end SmcBvs
