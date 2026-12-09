import SmcBvs.Cor2G.Part2.FamilyFG
import SmcBvs.Cor2G.Part2.FamilyFJ
import SmcBvs.Cor2G.Part2.ChiSquareDensity
import SmcBvs.Cor2G.GenericProb

/-!
# Corollary 2G, Part II: discharging the kernel / lower-density hypotheses (W13-FGKernel)

Source: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex`, `A4:lemKernel` (l.143–171), `A4:lemLow` (l.233–254),
`(A4.2)` (l.183–195), and the `(FJ)` Step 1 (§5.7, Householder reflection on `O_⊥`).

## What is proved here (0 `sorry`, 0 `admit`, 0 `axiom`, 0 `native_decide`)

* `gammaA42_holds : GammaA42` — the Gamma bounds `(A4.2)` from `GenericProb.gamma_bounds`.
* `lemLow_holds` — `A4:lemLow` without the `GammaA42` hypothesis.
* `prop_family_fg_implies_K_of_rep` — `(FG) ⇒ (K)` from the step data `FGStepRep` alone (the `GammaA42` hypothesis
  of `prop_family_fg_implies_K_of_steps` is discharged).
* `lemLowK0_holds : FJ.LemLowK0` — `A4:lemLow` at `k = 0` in measure form. Route: a fixed reflection `R` with first
  row `n^{-1/2} 1ᵀ` (`exists_rot_first`), rotation invariance of `N(0, I_n)`, the splitting
  `ℝ^{m+1} ≅ ℝ × ℝ^m` (`measurePreserving_piFinSuccAbove`), the `χ²_m` law of the squared tail norm
  (`stdGaussPi_map_sqNorm_eq_withDensity`) and an affine change of variables, giving the exact density
  `φ(t) √(2m) f_m(m + √(2m) v)` of `(t, v)` (`tvLaw_gauss_eq`); then `lemLow_core` at `k = 0`.
* `fjKernelLemma_holds : FJ.FJKernelLemma μU` — `A4:lemKernel` at `k = 0`. Route (pointwise in `U`, so no measurable
  selection is needed): for every `U ∈ ℝ^n` there is an orthogonal `Q` with `Q 1 = 1` and `Q U = Ũ(t, v)`, a fixed
  measurable function of `(t, v) = tvStat U` (`exists_orth_canon`, one generalized Householder reflection `reflMat`);
  `Q` acting on the rows of the data leaves `gramHn` unchanged (`gramHn_rowMix`, `linData_rot`) and the i.i.d.
  Gaussian design matrix is invariant under `Q` (`gaussMat_map_rotG`, via `pi_pi_map_swap`). The kernel is
  `κ(t, v) = law of gramHn(data(G, Ũ(t, v)))`, `G` the Gaussian design (`fjKernel`); the representation is
  `map_gram_eq_bind`, used for both `μU` and `N(0, 1)`.
* `prop_family_fj_implies_K_uncond` — Proposition 5.1(d), `(FJ) ⇒ (K)`, with no hypothesis records.

## What is NOT proved here (reported to the lead)
* `FGStepRep` (Steps 1, 2, 3-law, 4 of the `(FG)` proof) is not discharged. In particular
  `prop_family_fg_implies_K_of_steps` *without* `FGStepRep` is not even true as stated, because `P` is not linked to
  `Q` in its signature (a `CandidateProjection tr Q P` hypothesis is missing). The generic tools proved here
  (`reflMat`, `gramHn_rowMix`, `linData_rot`, `gaussMat_map_rotG`, `pi_pi_map_swap`, `map_sqNorm_affine_eq`) are the
  `A4:lemKernel` / `A4:lemLow` machinery that the `(FG)` Step 1 / Step 3 will reuse.
-/

noncomputable section
open scoped BigOperators ENNReal NNReal Matrix
open MeasureTheory ProbabilityTheory Real Set Matrix

namespace SmcBvs
namespace Cor2G

/-! ## Part A: the Gamma bounds `(A4.2)` and the `(FG)` wrappers -/

/-- **`(A4.2)`** for `z ≥ 1`: `e^{-1/2} √z z^z e^{-z} ≤ Γ(z+1) ≤ 8 √z z^z e^{-z}` (from `GenericProb.gamma_bounds`). -/
theorem gammaA42_holds : GammaA42 := by
  unfold GammaA42
  intro z hz
  exact gamma_bounds hz

/-- **`A4:lemLow`** without the `GammaA42` hypothesis. -/
theorem lemLow_holds {k n : ℕ} (hn1 : 2 * (k + 1) ≤ n) (hn2 : 24 ≤ n) {R : ℝ}
    (hR1 : 1 ≤ R) (hR2 : R ≤ Real.sqrt n / 8) {y : (Fin (k + 1) → ℝ) × ℝ} (hy : y ∈ boxR (k + 1) R) :
    fgcg k * Real.exp (-(5 * R ^ 2)) ≤ refDensTV (k + 1) (n - (k + 1)) y :=
  lemLow gammaA42_holds hn1 hn2 hR1 hR2 hy

/-- **Proposition 5.1(a)** from the step data alone: `prop_family_fg_implies_K_of_steps` with `(A4.2)` discharged. -/
theorem prop_family_fg_implies_K_of_rep (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (k : ℕ) (C0 c0 a0 : ℝ)
    (hFG : FamilyFG tr Q k C0 c0 a0)
    (hrep : ∀ n, fgnK k ≤ n → Nonempty (FGStepRep tr P k C0 c0 a0 n)) :
    TransferIneqK tr P (fgCK k C0 c0 a0) (fgcK k C0 c0) (fgγ k C0 c0) (fgnK k) :=
  prop_family_fg_implies_K_of_steps tr Q P k C0 c0 a0 hFG gammaA42_holds hrep

namespace FGK

/-! ## Generalized Householder reflections -/

section Reflection

variable {n : ℕ}

open Classical in
/-- `reflMat u = I - 2 u uᵀ/(uᵀu)` (and `I` if `u = 0`). -/
def reflMat (u : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  if u = 0 then 1 else 1 - (2 / (u ⬝ᵥ u)) • vecMulVec u u

/-- `reflMat u` is orthogonal. -/
theorem reflMat_orth (u : Fin n → ℝ) : (reflMat u)ᵀ * reflMat u = 1 := by
  unfold reflMat
  split_ifs with h
  · simp
  · have hq : u ⬝ᵥ u ≠ 0 := fun h0 => h (dotProduct_self_eq_zero.mp h0)
    have hPP : vecMulVec u u * vecMulVec u u = (u ⬝ᵥ u) • vecMulVec u u := by
      rw [vecMulVec_mul_vecMulVec]
      ext i j
      simp only [vecMulVec_apply, Pi.smul_apply, Matrix.smul_apply, smul_eq_mul]
      ring
    have hmul : 2 / (u ⬝ᵥ u) * (u ⬝ᵥ u) = 2 := div_mul_cancel₀ 2 hq
    have hc : 2 / (u ⬝ᵥ u) + 2 / (u ⬝ᵥ u) - 2 / (u ⬝ᵥ u) * (2 / (u ⬝ᵥ u) * (u ⬝ᵥ u)) = 0 := by
      rw [hmul]; ring
    rw [transpose_sub, transpose_one, transpose_smul, transpose_vecMulVec]
    simp only [sub_mul, mul_sub, one_mul, mul_one, Matrix.smul_mul, Matrix.mul_smul, hPP, smul_smul]
    ext i j
    simp only [Matrix.sub_apply, Pi.sub_apply, Matrix.smul_apply, Pi.smul_apply, Matrix.one_apply,
      vecMulVec_apply, smul_eq_mul]
    linear_combination (-(u i * u j)) * hc

/-- `reflMat u` fixes every `w ⊥ u`. -/
theorem reflMat_mulVec_of_dot (u w : Fin n → ℝ) (h : u ⬝ᵥ w = 0) : reflMat u *ᵥ w = w := by
  unfold reflMat
  split_ifs with hu
  · exact one_mulVec w
  · rw [sub_mulVec, one_mulVec, smul_mulVec, vecMulVec_mulVec, op_smul_eq_smul, h, zero_smul,
      smul_zero, sub_zero]

/-- If `‖x‖ = ‖y‖`, the reflection along `x - y` sends `x` to `y`. -/
theorem reflMat_mulVec_swap (x y : Fin n → ℝ) (hxy : x ⬝ᵥ x = y ⬝ᵥ y) : reflMat (x - y) *ᵥ x = y := by
  unfold reflMat
  split_ifs with hu
  · rw [one_mulVec]; exact sub_eq_zero.mp hu
  · have hq : (x - y) ⬝ᵥ (x - y) ≠ 0 := fun h0 => hu (dotProduct_self_eq_zero.mp h0)
    have huu : (x - y) ⬝ᵥ (x - y) = 2 * ((x - y) ⬝ᵥ x) := by
      simp only [sub_dotProduct, dotProduct_sub]
      rw [dotProduct_comm x y]
      linarith
    have hux0 : (x - y) ⬝ᵥ x ≠ 0 := by
      intro h0; apply hq; rw [huu, h0, mul_zero]
    rw [sub_mulVec, one_mulVec, smul_mulVec, vecMulVec_mulVec, op_smul_eq_smul, smul_smul, huu]
    have hc : 2 / (2 * ((x - y) ⬝ᵥ x)) * ((x - y) ⬝ᵥ x) = 1 := by
      rw [div_mul_eq_mul_div]
      exact div_self (mul_ne_zero two_ne_zero hux0)
    rw [hc, one_smul]
    exact sub_sub_cancel x y

/-- Orthogonal matrices preserve dot products. -/
theorem dot_mulVec_orth {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Qᵀ * Q = 1) (x y : Fin n → ℝ) :
    (Q *ᵥ x) ⬝ᵥ (Q *ᵥ y) = x ⬝ᵥ y := by
  rw [dotProduct_mulVec, ← mulVec_transpose, mulVec_mulVec, hQ, one_mulVec]

end Reflection

/-! ## The all-ones vector -/

/-- The all-ones vector `1 ∈ ℝ^n`. -/
def oneV (n : ℕ) : Fin n → ℝ := fun _ => 1

lemma oneV_dot {n : ℕ} (v : Fin n → ℝ) : v ⬝ᵥ oneV n = ∑ i, v i := by
  simp [oneV, dotProduct]

lemma oneV_dot' {n : ℕ} (v : Fin n → ℝ) : oneV n ⬝ᵥ v = ∑ i, v i := by
  simp [oneV, dotProduct]

lemma oneV_dot_self (n : ℕ) : oneV n ⬝ᵥ oneV n = (n : ℝ) := by
  simp [oneV, dotProduct]

/-! ## Row mixing leaves the Gram statistic unchanged -/

section RowMix

variable {n p : ℕ}

/-- Left multiplication of the data rows by `Q`: row `i` becomes `∑ⱼ Q i j · row j`. -/
def rowMix (Q : Matrix (Fin n) (Fin n) ℝ) (D : Data n p) : Data n p :=
  fun i => (∑ j, Q i j • (D j).1, ∑ j, Q i j * (D j).2)

lemma rowAug_rowMix {Q : Matrix (Fin n) (Fin n) ℝ} (hQ1 : ∀ i, ∑ j, Q i j = 1) (D : Data n p)
    (i : Fin n) (a : Fin (p + 2)) :
    rowAug (rowMix Q D) i a = ∑ j, Q i j * rowAug D j a := by
  by_cases h0 : a.val = 0
  · simp only [rowAug, dif_pos h0, mul_one]
    exact (hQ1 i).symm
  · by_cases h1 : a.val ≤ p
    · simp only [rowAug, dif_neg h0, dif_pos h1, rowMix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    · simp only [rowAug, dif_neg h0, dif_neg h1, rowMix]

/-- **`A4:lemKernel`, Gram invariance**: for orthogonal `Q` with `Q 1 = 1`, `gramHn (Q · D) = gramHn D`. -/
theorem gramHn_rowMix {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Qᵀ * Q = 1) (hQ1 : ∀ i, ∑ j, Q i j = 1)
    (D : Data n p) : gramHn (rowMix Q D) = gramHn D := by
  ext a b
  simp only [gramHn, Matrix.of_apply]
  congr 1
  have h := dot_mulVec_orth hQ (fun j => rowAug D j a) (fun j => rowAug D j b)
  simp only [dotProduct, Matrix.mulVec] at h
  simp only [rowAug_rowMix hQ1]
  exact h

end RowMix

/-! ## Affine-Gaussian data and their rotation -/

section LinData

variable {n p : ℕ}

/-- One data row `(m + L g, α + (m + L g)ᵀ β + σ u)` from `(g, u)`. -/
def rowFn (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (q : (Fin p → ℝ) × ℝ) : (Fin p → ℝ) × ℝ :=
  (mn + Ln *ᵥ q.1, α + ∑ c, (mn + Ln *ᵥ q.1) c * β c + σ * q.2)

/-- The data set built from the Gaussian rows `G` and the residuals `U`. -/
def linData (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (G : Fin n → Fin p → ℝ) (U : Fin n → ℝ) : Data n p :=
  fun i => rowFn mn Ln α β σ (G i, U i)

/-- Rotation of the rows of `G` by `Q`. -/
def rotG (Q : Matrix (Fin n) (Fin n) ℝ) (G : Fin n → Fin p → ℝ) : Fin n → Fin p → ℝ :=
  fun i => ∑ j, Q i j • G j

lemma measurable_rowFn (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ) :
    Measurable (rowFn mn Ln α β σ) := by
  unfold rowFn
  fun_prop

lemma measurable_linData {mn : Fin p → ℝ} {Ln : Matrix (Fin p) (Fin p) ℝ} {α : ℝ} {β : Fin p → ℝ} {σ : ℝ} :
    Measurable fun q : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => linData mn Ln α β σ q.1 q.2 := by
  refine Measurable.of_eval fun i => ?_
  have hi : Measurable fun q : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => (q.1 i, q.2 i) :=
    ((measurable_pi_apply i).comp measurable_fst).prodMk ((measurable_pi_apply i).comp measurable_snd)
  exact (measurable_rowFn mn Ln α β σ).comp hi

lemma measurable_rotG (Q : Matrix (Fin n) (Fin n) ℝ) : Measurable (rotG (p := p) Q) := by
  unfold rotG
  fun_prop

lemma measurable_rowAug (i : Fin n) (a : Fin (p + 2)) : Measurable fun D : Data n p => rowAug D i a := by
  by_cases h0 : a.val = 0
  · have e : (fun D : Data n p => rowAug D i a) = fun _ => 1 := by
      funext D; rw [rowAug, dif_pos h0]
    rw [e]; exact measurable_const
  · by_cases h1 : a.val ≤ p
    · have e : (fun D : Data n p => rowAug D i a) = fun D => (D i).1 ⟨a.val - 1, by omega⟩ := by
        funext D; rw [rowAug, dif_neg h0, dif_pos h1]
      rw [e]; fun_prop
    · have e : (fun D : Data n p => rowAug D i a) = fun D => (D i).2 := by
        funext D; rw [rowAug, dif_neg h0, dif_neg h1]
      rw [e]; fun_prop

lemma measurable_gramHn : Measurable (gramHn : Data n p → Matrix (Fin (p + 2)) (Fin (p + 2)) ℝ) := by
  apply Measurable.of_eval_matrix
  intro a b
  simp only [gramHn, Matrix.of_apply]
  exact measurable_const.mul
    (Finset.measurable_sum _ fun i _ => (measurable_rowAug i a).mul (measurable_rowAug i b))

/-- The scalar part of `A4:lemKernel`: mixing rows commutes with the affine response. -/
lemma affine_mix (Q : Matrix (Fin n) (Fin n) ℝ) (hQ1 : ∀ i, ∑ j, Q i j = 1)
    (x : Fin n → Fin p → ℝ) (U : Fin n → ℝ) (α σ : ℝ) (β : Fin p → ℝ) (i : Fin n) :
    α + ∑ c, (∑ j, Q i j • x j) c * β c + σ * ∑ j, Q i j * U j =
      ∑ j, Q i j * (α + ∑ c, x j c * β c + σ * U j) := by
  have e1 : ∑ c, (∑ j, Q i j • x j) c * β c = ∑ j, Q i j * ∑ c, x j c * β c := by
    calc ∑ c, (∑ j, Q i j • x j) c * β c = ∑ c, ∑ j, Q i j * (x j c * β c) := by
          refine Finset.sum_congr rfl fun c _ => ?_
          rw [Finset.sum_apply, Finset.sum_mul]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Pi.smul_apply, smul_eq_mul, mul_assoc]
      _ = ∑ j, ∑ c, Q i j * (x j c * β c) := Finset.sum_comm
      _ = ∑ j, Q i j * ∑ c, x j c * β c := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Finset.mul_sum]
  have e2 : ∑ j, Q i j * (α + ∑ c, x j c * β c + σ * U j) =
      (∑ j, Q i j) * α + ∑ j, Q i j * ∑ c, x j c * β c + σ * ∑ j, Q i j * U j := by
    rw [Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [e2, e1, hQ1 i, one_mul]

/-- **`A4:lemKernel`, data side**: rotating the Gaussian rows and the residual vector by `Q` (with `Q 1 = 1`) is the
same as mixing the data rows by `Q`. -/
theorem linData_rot {mn : Fin p → ℝ} {Ln : Matrix (Fin p) (Fin p) ℝ} {α : ℝ} {β : Fin p → ℝ} {σ : ℝ}
    {Q : Matrix (Fin n) (Fin n) ℝ} (hQ1 : ∀ i, ∑ j, Q i j = 1) (G : Fin n → Fin p → ℝ) (U : Fin n → ℝ) :
    linData mn Ln α β σ (rotG Q G) (Q *ᵥ U) = rowMix Q (linData mn Ln α β σ G U) := by
  funext i
  have hx : mn + Ln *ᵥ (∑ j, Q i j • G j) = ∑ j, Q i j • (mn + Ln *ᵥ G j) := by
    rw [Matrix.mulVec_sum]
    simp only [Matrix.mulVec_smul, smul_add, Finset.sum_add_distrib, ← Finset.sum_smul, hQ1 i, one_smul]
  have hU : (Q *ᵥ U) i = ∑ j, Q i j * U j := rfl
  show (mn + Ln *ᵥ (∑ j, Q i j • G j),
      α + ∑ c, (mn + Ln *ᵥ (∑ j, Q i j • G j)) c * β c + σ * (Q *ᵥ U) i) =
    (∑ j, Q i j • (mn + Ln *ᵥ G j), ∑ j, Q i j * (α + ∑ c, (mn + Ln *ᵥ G j) c * β c + σ * U j))
  rw [hx, hU]
  exact Prod.ext rfl (affine_mix Q hQ1 (fun j => mn + Ln *ᵥ G j) U α σ β i)

end LinData

/-! ## Rotation invariance of the i.i.d. Gaussian design matrix -/

/-- Transposing an i.i.d. array preserves the product law. -/
theorem pi_pi_map_swap {ι κ : Type*} [Fintype ι] [Fintype κ] (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    (Measure.pi fun _ : ι => Measure.pi fun _ : κ => μ).map
        (fun (G : ι → κ → ℝ) (a : κ) (i : ι) => G i a) =
      Measure.pi fun _ : κ => Measure.pi fun _ : ι => μ := by
  have hmeas : Measurable fun (G : ι → κ → ℝ) (a : κ) (i : ι) => G i a := by fun_prop
  refine (Measure.pi_eq_generateFrom
    (C := fun _ : κ => Set.pi Set.univ '' Set.pi Set.univ fun _ : ι => {s : Set ℝ | MeasurableSet s})
    (fun _ => generateFrom_pi) (fun _ => isPiSystem_pi)
    (fun _ => Measure.FiniteSpanningSetsIn.pi fun _ => μ.toFiniteSpanningSetsIn) ?_).symm
  intro s hs
  simp only [Set.mem_image] at hs
  choose t ht hts using hs
  have htm : ∀ a i, MeasurableSet (t a i) := fun a i => ht a i (Set.mem_univ i)
  have hsm : MeasurableSet (Set.pi Set.univ s) := by
    refine MeasurableSet.univ_pi fun a => ?_
    rw [← hts a]
    exact MeasurableSet.univ_pi (htm a)
  have hpre : (fun (G : ι → κ → ℝ) (a : κ) (i : ι) => G i a) ⁻¹' (Set.pi Set.univ s) =
      Set.pi Set.univ (fun i => Set.pi Set.univ fun a => t a i) := by
    ext G
    simp only [Set.mem_preimage, Set.mem_univ_pi, ← hts]
    constructor
    · intro h i a; exact h a i
    · intro h a i; exact h i a
  rw [Measure.map_apply hmeas hsm, hpre, Measure.pi_pi]
  simp_rw [← hts, Measure.pi_pi]
  exact Finset.prod_comm

/-- **Rotation invariance of the Gaussian design**: for orthogonal `Q`, the rows `G_i ~ N(0, I_p)` i.i.d. and the
rotated rows `∑ⱼ Q i j G_j` have the same law. -/
theorem gaussMat_map_rotG {n p : ℕ} {Q : Matrix (Fin n) (Fin n) ℝ} (hQ : Qᵀ * Q = 1) :
    (Measure.pi fun _ : Fin n => stdGaussPi p).map (rotG Q) = Measure.pi fun _ : Fin n => stdGaussPi p := by
  have hTm : Measurable fun (G : Fin n → Fin p → ℝ) (a : Fin p) (i : Fin n) => G i a := by fun_prop
  have hT'm : Measurable fun (H : Fin p → Fin n → ℝ) (i : Fin n) (a : Fin p) => H a i := by fun_prop
  have hQm : Measurable fun z : Fin n → ℝ => Q *ᵥ z := by fun_prop
  have hCm : Measurable fun (H : Fin p → Fin n → ℝ) (a : Fin p) => Q *ᵥ H a := by fun_prop
  have h1 : (Measure.pi fun _ : Fin n => stdGaussPi p).map
      (fun (G : Fin n → Fin p → ℝ) (a : Fin p) (i : Fin n) => G i a) =
      Measure.pi fun _ : Fin p => stdGaussPi n :=
    pi_pi_map_swap (ι := Fin n) (κ := Fin p) (gaussianReal 0 1)
  have h2 : (Measure.pi fun _ : Fin p => stdGaussPi n).map
      (fun (H : Fin p → Fin n → ℝ) (i : Fin n) (a : Fin p) => H a i) =
      Measure.pi fun _ : Fin n => stdGaussPi p :=
    pi_pi_map_swap (ι := Fin p) (κ := Fin n) (gaussianReal 0 1)
  have hcol : (Measure.pi fun _ : Fin p => stdGaussPi n).map
      (fun (H : Fin p → Fin n → ℝ) (a : Fin p) => Q *ᵥ H a) = Measure.pi fun _ : Fin p => stdGaussPi n := by
    have h := Measure.pi_map_pi (μ := fun _ : Fin p => stdGaussPi n)
      (f := fun _ (z : Fin n → ℝ) => Q *ᵥ z) (fun _ => hQm.aemeasurable)
    simp only [stdGaussPi_map_orth hQ] at h
    exact h
  have hfac : rotG (p := p) Q =
      ((fun (H : Fin p → Fin n → ℝ) (i : Fin n) (a : Fin p) => H a i) ∘
        (fun (H : Fin p → Fin n → ℝ) (a : Fin p) => Q *ᵥ H a)) ∘
        (fun (G : Fin n → Fin p → ℝ) (a : Fin p) (i : Fin n) => G i a) := by
    funext G i a
    simp only [rotG, Function.comp_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] <;> rfl
  rw [hfac, ← Measure.map_map (hT'm.comp hCm) hTm, h1, ← Measure.map_map hT'm hCm, hcol, h2]

/-! ## `(FJ)` Step 1: the canonical residual vector and the pointwise rotation -/

/-- The unit vector `e = (e₀ - e₁)/√2 ⊥ 1` in `ℝ^{m+2}`. -/
def eVec (m : ℕ) : Fin (m + 2) → ℝ := (√2 : ℝ)⁻¹ • (Pi.single 0 1 - Pi.single 1 1 : Fin (m + 2) → ℝ)

lemma fin_zero_ne_one' (m : ℕ) : (0 : Fin (m + 2)) ≠ 1 := by
  intro h
  have := congrArg Fin.val h
  simp at this

lemma eVec_dot_oneV (m : ℕ) : eVec m ⬝ᵥ oneV (m + 2) = 0 := by
  rw [eVec, smul_dotProduct, sub_dotProduct, single_dotProduct, single_dotProduct]
  simp [oneV]

lemma eVec_dot_self (m : ℕ) : eVec m ⬝ᵥ eVec m = 1 := by
  have h01 := fin_zero_ne_one' m
  have hv : (Pi.single 0 1 - Pi.single 1 1 : Fin (m + 2) → ℝ) ⬝ᵥ (Pi.single 0 1 - Pi.single 1 1) = 2 := by
    rw [sub_dotProduct, single_dotProduct, single_dotProduct]
    norm_num [Pi.single_eq_of_ne h01, Pi.single_eq_of_ne h01.symm]
  have h2 : (√2 : ℝ) * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  rw [eVec, smul_dotProduct, dotProduct_smul, hv, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← mul_inv, h2]
  norm_num

/-- The canonical residual vector `Ũ(t, v) = (t/√n) 1 + √ℓ e` with `ℓ = (n - 1) + √(2(n-1)) v`, `n = m + 2`.
It has `n^{-1/2} 1ᵀ Ũ = t` and `‖Ũ‖² - t² = ℓ` whenever `ℓ ≥ 0`. -/
def canonU (m : ℕ) (y : ℝ × ℝ) : Fin (m + 2) → ℝ :=
  (y.1 / √(((m + 2 : ℕ) : ℝ))) • oneV (m + 2) +
    √((((m + 2 : ℕ) : ℝ) - 1) + √(2 * (((m + 2 : ℕ) : ℝ) - 1)) * y.2) • eVec m

lemma measurable_canonU (m : ℕ) : Measurable (canonU m) := by
  unfold canonU
  have h1 : Continuous fun y : ℝ × ℝ => y.1 / √(((m + 2 : ℕ) : ℝ)) := continuous_fst.div_const _
  have h2 : Continuous fun y : ℝ × ℝ =>
      √((((m + 2 : ℕ) : ℝ) - 1) + √(2 * (((m + 2 : ℕ) : ℝ) - 1)) * y.2) :=
    Real.continuous_sqrt.comp (continuous_const.add (continuous_const.mul continuous_snd))
  exact ((h1.smul continuous_const).add (h2.smul continuous_const)).measurable

/-- **`A4:lemKernel` at `k = 0`, pointwise**: for every residual vector `U` there is an orthogonal `Q` with `Q 1 = 1`
and `Q U = Ũ(t, v)`, `(t, v) = tvStat U`. -/
theorem exists_orth_canon (m : ℕ) (U : Fin (m + 2) → ℝ) :
    ∃ Q : Matrix (Fin (m + 2)) (Fin (m + 2)) ℝ, Qᵀ * Q = 1 ∧ (∀ i, ∑ j, Q i j = 1) ∧
      Q *ᵥ U = canonU m (FJ.tvStat (m + 2) U) := by
  have hN0 : (0 : ℝ) < ((m + 2 : ℕ) : ℝ) := by positivity
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = √(((m + 2 : ℕ) : ℝ)) := ⟨_, rfl⟩
  have hs0 : 0 < s := by rw [hs]; exact Real.sqrt_pos.2 hN0
  have hss : s * s = ((m + 2 : ℕ) : ℝ) := by rw [hs]; exact Real.mul_self_sqrt hN0.le
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t = FJ.tStat (m + 2) U := ⟨_, rfl⟩
  have hsum : ∑ i, U i = s * t := by
    rw [ht, FJ.tStat, ← hs, ← mul_assoc, mul_inv_cancel₀ hs0.ne', one_mul]
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = t / s := ⟨_, rfl⟩
  have hcs : c * s = t := by rw [hc, div_mul_cancel₀ t hs0.ne']
  obtain ⟨ℓ, hℓ⟩ : ∃ ℓ : ℝ, ℓ = ∑ i, U i ^ 2 - t ^ 2 := ⟨_, rfl⟩
  obtain ⟨x, hx⟩ : ∃ x : Fin (m + 2) → ℝ, x = U - c • oneV (m + 2) := ⟨_, rfl⟩
  have hUU : U ⬝ᵥ U = ∑ i, U i ^ 2 := by simp [dotProduct, sq]
  have hx1 : x ⬝ᵥ oneV (m + 2) = 0 := by
    rw [hx]
    simp only [sub_dotProduct, smul_dotProduct, smul_eq_mul]
    rw [oneV_dot_self, oneV_dot U, hsum, ← hss]
    linear_combination (-s) * hcs
  have hxx : x ⬝ᵥ x = ℓ := by
    rw [hx, hℓ]
    simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [oneV_dot_self, oneV_dot U, oneV_dot' U, hUU, hsum, ← hss]
    linear_combination (c * s - t) * hcs
  have hℓ0 : 0 ≤ ℓ := by
    rw [← hxx]; exact Finset.sum_nonneg fun i _ => mul_self_nonneg (x i)
  obtain ⟨y, hy⟩ : ∃ y : Fin (m + 2) → ℝ, y = √ℓ • eVec m := ⟨_, rfl⟩
  have hyy : y ⬝ᵥ y = ℓ := by
    rw [hy, smul_dotProduct, dotProduct_smul, eVec_dot_self, smul_eq_mul, smul_eq_mul, mul_one,
      Real.mul_self_sqrt hℓ0]
  have hy1 : y ⬝ᵥ oneV (m + 2) = 0 := by
    rw [hy, smul_dotProduct, eVec_dot_oneV, smul_zero]
  have hQone : reflMat (x - y) *ᵥ oneV (m + 2) = oneV (m + 2) :=
    reflMat_mulVec_of_dot _ _ (by rw [sub_dotProduct, hx1, hy1, sub_zero])
  have hQx : reflMat (x - y) *ᵥ x = y := reflMat_mulVec_swap x y (by rw [hxx, hyy])
  have hcanon : canonU m (FJ.tvStat (m + 2) U) = y + c • oneV (m + 2) := by
    have hb0 : (0 : ℝ) < 2 * (((m + 2 : ℕ) : ℝ) - 1) := by
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      push_cast; linarith
    have hb : √(2 * (((m + 2 : ℕ) : ℝ) - 1)) ≠ 0 := (Real.sqrt_pos.2 hb0).ne'
    have h1 : FJ.tStat (m + 2) U / √(((m + 2 : ℕ) : ℝ)) = c := by rw [hc, ht, hs]
    have h2 : ((m + 2 : ℕ) : ℝ) - 1 + √(2 * (((m + 2 : ℕ) : ℝ) - 1)) * FJ.vStat (m + 2) U = ℓ := by
      rw [FJ.vStat, ← ht, hℓ]
      have hcancel : ∀ A : ℝ, √(2 * (((m + 2 : ℕ) : ℝ) - 1)) * (A / √(2 * (((m + 2 : ℕ) : ℝ) - 1))) = A :=
        fun A => by rw [mul_comm]; exact div_mul_cancel₀ A hb
      rw [hcancel]
      ring
    simp only [canonU, FJ.tvStat]
    rw [h1, h2, hy]
    exact add_comm _ _
  refine ⟨reflMat (x - y), reflMat_orth _, ?_, ?_⟩
  · intro i
    have h := congrFun hQone i
    simpa [oneV, Matrix.mulVec, dotProduct] using h
  · have hUx : U = x + c • oneV (m + 2) := by rw [hx, sub_add_cancel]
    rw [hcanon, hUx, mulVec_add, mulVec_smul, hQx, hQone]

/-! ## `(FJ)` Step 1: the common kernel -/

section Kernel

variable {p : ℕ}

lemma measurable_fjF (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (m : ℕ) :
    Measurable fun yG : (ℝ × ℝ) × (Fin (m + 2) → Fin p → ℝ) =>
      gramHn (linData mn Ln α β σ yG.2 (canonU m yG.1)) := by
  have h1 : Measurable fun yG : (ℝ × ℝ) × (Fin (m + 2) → Fin p → ℝ) => (yG.2, canonU m yG.1) :=
    measurable_snd.prodMk ((measurable_canonU m).comp measurable_fst)
  have h2 : Measurable fun yG : (ℝ × ℝ) × (Fin (m + 2) → Fin p → ℝ) =>
      linData mn Ln α β σ yG.2 (canonU m yG.1) :=
    (measurable_linData (n := m + 2) (mn := mn) (Ln := Ln) (α := α) (β := β) (σ := σ)).comp h1
  exact measurable_gramHn.comp h2

/-- **The common kernel of `A4:lemKernel` at `k = 0`**: `κ(t, v)` is the law of `gramHn(data(G, Ũ(t, v)))` when the
Gaussian design rows `G_i` are i.i.d. `N(0, I_p)`. -/
def fjKernel (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ) (m : ℕ) :
    Kernel (ℝ × ℝ) (Matrix (Fin (p + 2)) (Fin (p + 2)) ℝ) where
  toFun y := ((Measure.pi fun _ : Fin (m + 2) => stdGaussPi p).map (Prod.mk y)).map
    (fun yG : (ℝ × ℝ) × (Fin (m + 2) → Fin p → ℝ) => gramHn (linData mn Ln α β σ yG.2 (canonU m yG.1)))
  measurable' := (Measure.measurable_map _ (measurable_fjF mn Ln α β σ m)).comp
    (Measurable.map_prodMk_left (ν := Measure.pi fun _ : Fin (m + 2) => stdGaussPi p))

lemma fjKernel_apply (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (m : ℕ) (y : ℝ × ℝ) :
    fjKernel mn Ln α β σ m y = (Measure.pi fun _ : Fin (m + 2) => stdGaussPi p).map
      (fun G => gramHn (linData mn Ln α β σ G (canonU m y))) := by
  show ((Measure.pi fun _ : Fin (m + 2) => stdGaussPi p).map (Prod.mk y)).map
    (fun yG : (ℝ × ℝ) × (Fin (m + 2) → Fin p → ℝ) => gramHn (linData mn Ln α β σ yG.2 (canonU m yG.1))) = _
  rw [Measure.map_map (measurable_fjF mn Ln α β σ m) measurable_prodMk_left] <;> rfl

set_option maxHeartbeats 1000000 in
lemma measurable_fjF_slice (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (m : ℕ) (y : ℝ × ℝ) :
    Measurable fun G : Fin (m + 2) → Fin p → ℝ => gramHn (linData mn Ln α β σ G (canonU m y)) := by
  have hpm : Measurable fun G : Fin (m + 2) → Fin p → ℝ => (y, G) := measurable_prodMk_left
  have h := (measurable_fjF mn Ln α β σ m).comp hpm
  exact h

instance fjKernel_isMarkov {mn : Fin p → ℝ} {Ln : Matrix (Fin p) (Fin p) ℝ} {α : ℝ} {β : Fin p → ℝ} {σ : ℝ}
    {m : ℕ} : IsMarkovKernel (fjKernel mn Ln α β σ m) :=
  ⟨fun y => by
    rw [fjKernel_apply]
    infer_instance⟩

/-- **`A4:lemKernel` at `k = 0`, measure form**: for any residual law `ν`, the law of `gramHn` of the data built
from i.i.d. Gaussian rows and i.i.d. `ν` residuals is the `fjKernel`-mixture over the law of `(t, v)`. -/
theorem map_gram_eq_bind (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (m : ℕ) (ν : Measure ℝ) [IsProbabilityMeasure ν] :
    ((Measure.pi fun _ : Fin (m + 2) => stdGaussPi p).prod (Measure.pi fun _ : Fin (m + 2) => ν)).map
        (fun q => gramHn (linData mn Ln α β σ q.1 q.2)) =
      (FJ.tvLaw ν (m + 2)).bind (fjKernel mn Ln α β σ m) := by
  have hF2 : Measurable fun q : (Fin (m + 2) → Fin p → ℝ) × (Fin (m + 2) → ℝ) =>
      gramHn (linData mn Ln α β σ q.1 q.2) :=
    measurable_gramHn.comp measurable_linData
  ext S hS
  rw [Measure.map_apply hF2 hS, Measure.prod_apply_symm (hF2 hS),
    Measure.bind_apply hS (fjKernel mn Ln α β σ m).aemeasurable, FJ.tvLaw,
    lintegral_map ((fjKernel mn Ln α β σ m).measurable_coe hS) (FJ.measurable_tvStat _)]
  refine lintegral_congr fun U => ?_
  obtain ⟨Q, hQ, hQ1, hQU⟩ := exists_orth_canon m U
  have hG := measurable_fjF_slice mn Ln α β σ m (FJ.tvStat (m + 2) U)
  have hpre : (fun x => (x, U)) ⁻¹'
      ((fun q : (Fin (m + 2) → Fin p → ℝ) × (Fin (m + 2) → ℝ) => gramHn (linData mn Ln α β σ q.1 q.2)) ⁻¹' S) =
      rotG Q ⁻¹' ((fun G => gramHn (linData mn Ln α β σ G (canonU m (FJ.tvStat (m + 2) U)))) ⁻¹' S) := by
    ext G
    simp only [Set.mem_preimage]
    rw [← hQU, linData_rot hQ1, gramHn_rowMix hQ hQ1]
  rw [hpre, ← Measure.map_apply (μ := Measure.pi fun _ : Fin (m + 2) => stdGaussPi p)
      (measurable_rotG Q) (hG hS), gaussMat_map_rotG hQ, fjKernel_apply, Measure.map_apply hG hS]

end Kernel

/-! ## `(FJ)`: the data laws in product form -/

section DataLaw

variable {n p : ℕ}

/-- `n` i.i.d. rows `rowFn(g, u)`, `g ~ N(0, I_p)`, `u ~ ν`, as the image of `(G, U)`. -/
theorem pi_rowFn_law (mn : Fin p → ℝ) (Ln : Matrix (Fin p) (Fin p) ℝ) (α : ℝ) (β : Fin p → ℝ) (σ : ℝ)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] :
    Measure.pi (fun _ : Fin n => ((stdGaussPi p).prod ν).map (rowFn mn Ln α β σ)) =
      ((Measure.pi fun _ : Fin n => stdGaussPi p).prod (Measure.pi fun _ : Fin n => ν)).map
        (fun q => linData mn Ln α β σ q.1 q.2) := by
  have hrow := measurable_rowFn mn Ln α β σ
  have h1 := Measure.pi_map_pi (μ := fun _ : Fin n => (stdGaussPi p).prod ν)
    (f := fun _ => rowFn mn Ln α β σ) (fun _ => hrow.aemeasurable)
  rw [← h1]
  have h2 := (measurePreserving_arrowProdEquivProdArrow (Fin p → ℝ) ℝ (Fin n)
    (fun _ => stdGaussPi p) (fun _ => ν)).map_eq
  have h3 : (fun (w : Fin n → (Fin p → ℝ) × ℝ) (i : Fin n) => rowFn mn Ln α β σ (w i)) =
      (fun q : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => linData mn Ln α β σ q.1 q.2) ∘
        (MeasurableEquiv.arrowProdEquivProdArrow (Fin p → ℝ) ℝ (Fin n)) := by
    funext w i; rfl
  rw [h3, ← Measure.map_map measurable_linData
    (MeasurableEquiv.arrowProdEquivProdArrow (Fin p → ℝ) ℝ (Fin n)).measurable, h2] <;> rfl

/-- Under `CandidateProjection` and an `(FJ)`-type row law, the Gaussian reference row law is the same affine image
with the residual replaced by `N(0, 1)`. -/
theorem rowLaw_eq_rowFn (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (hCP : CandidateProjection tr Q P) (n : ℕ)
    (mn : Fin (tr.p n) → ℝ) (Ln : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ) (μU : Measure ℝ)
    [IsProbabilityMeasure μU]
    (hQ : Q n = ((stdGaussPi (tr.p n)).prod μU).map (rowFn mn Ln (tr.α n) (tr.β n) (tr.σ n))) :
    tr.rowLaw n = ((stdGaussPi (tr.p n)).prod (gaussianReal 0 1)).map
      (rowFn mn Ln (tr.α n) (tr.β n) (tr.σ n)) := by
  have hrow := measurable_rowFn mn Ln (tr.α n) (tr.β n) (tr.σ n)
  have hA : Measurable fun g : Fin (tr.p n) → ℝ => mn + Ln *ᵥ g := by fun_prop
  have hPx : tr.Px n = (stdGaussPi (tr.p n)).map (fun g => mn + Ln *ᵥ g) := by
    rw [← hCP.Px_eq n, hQ, Measure.map_map measurable_fst hrow]
    have e : (Prod.fst ∘ rowFn mn Ln (tr.α n) (tr.β n) (tr.σ n)) = (fun g => mn + Ln *ᵥ g) ∘ Prod.fst := rfl
    rw [e, ← Measure.map_map hA measurable_fst, Measure.map_fst_prod, measure_univ, one_smul]
  have hN : gaussianReal 0 (tr.σ n ^ 2).toNNReal = (gaussianReal 0 1).map (fun u => tr.σ n * u) := by
    rw [gaussianReal_map_const_mul, mul_zero]
    congr 1
    ext
    simp [Real.coe_toNNReal _ (sq_nonneg (tr.σ n))]
  have hψ : Measurable fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2) := by
    unfold TruthSeq.trueMean; fun_prop
  unfold TruthSeq.rowLaw
  rw [hPx, hN, Measure.map_prod_map _ _ hA (measurable_const_mul (tr.σ n)),
    Measure.map_map hψ (hA.prodMap (measurable_const_mul (tr.σ n)))] <;> rfl

end DataLaw

/-! ## `(FJ)` Step 3: the Gaussian-reference law of `(t, v)` and `A4:lemLow` at `k = 0` -/

/-- A fixed orthogonal `R` on `ℝ^{m+1}` with `(R g)₀ = t = n^{-1/2} ∑ gᵢ` and `∑_{j ≥ 1} (R g)_j² = ‖g‖² - t²`. -/
theorem exists_rot_first (m : ℕ) :
    ∃ R : Matrix (Fin (m + 1)) (Fin (m + 1)) ℝ, Rᵀ * R = 1 ∧
      ∀ g : Fin (m + 1) → ℝ, (R *ᵥ g) 0 = FJ.tStat (m + 1) g ∧
        ∑ j : Fin m, (R *ᵥ g) j.succ ^ 2 = ∑ i, g i ^ 2 - FJ.tStat (m + 1) g ^ 2 := by
  have hN0 : (0 : ℝ) < ((m + 1 : ℕ) : ℝ) := by positivity
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s = √(((m + 1 : ℕ) : ℝ)) := ⟨_, rfl⟩
  have hs0 : 0 < s := by rw [hs]; exact Real.sqrt_pos.2 hN0
  have hss : s * s = ((m + 1 : ℕ) : ℝ) := by rw [hs]; exact Real.mul_self_sqrt hN0.le
  have he0 : (Pi.single 0 1 : Fin (m + 1) → ℝ) ⬝ᵥ Pi.single 0 1 = 1 := by
    rw [single_dotProduct, Pi.single_eq_same, one_mul]
  have hxy : oneV (m + 1) ⬝ᵥ oneV (m + 1) =
      (s • Pi.single 0 1 : Fin (m + 1) → ℝ) ⬝ᵥ (s • Pi.single 0 1) := by
    rw [oneV_dot_self, smul_dotProduct, dotProduct_smul, he0, smul_eq_mul, smul_eq_mul, mul_one, hss]
  obtain ⟨R, hR⟩ : ∃ R : Matrix (Fin (m + 1)) (Fin (m + 1)) ℝ,
      R = reflMat (oneV (m + 1) - s • (Pi.single 0 1 : Fin (m + 1) → ℝ)) := ⟨_, rfl⟩
  have hRo : Rᵀ * R = 1 := by rw [hR]; exact reflMat_orth _
  have hRx : R *ᵥ oneV (m + 1) = s • (Pi.single 0 1 : Fin (m + 1) → ℝ) := by
    rw [hR]; exact reflMat_mulVec_swap _ _ hxy
  have hRT : Rᵀ *ᵥ (Pi.single 0 1 : Fin (m + 1) → ℝ) = s⁻¹ • oneV (m + 1) := by
    have h1 : Rᵀ *ᵥ (R *ᵥ oneV (m + 1)) = oneV (m + 1) := by rw [mulVec_mulVec, hRo, one_mulVec]
    rw [hRx, mulVec_smul] at h1
    rw [← h1, smul_smul, inv_mul_cancel₀ hs0.ne', one_smul]
  refine ⟨R, hRo, fun g => ?_⟩
  have h0 : (R *ᵥ g) 0 = FJ.tStat (m + 1) g := by
    have h := single_dotProduct (R *ᵥ g) (1 : ℝ) (0 : Fin (m + 1))
    rw [one_mul] at h
    rw [← h, dotProduct_mulVec, ← mulVec_transpose, hRT, smul_dotProduct, oneV_dot', smul_eq_mul,
      FJ.tStat, hs]
  refine ⟨h0, ?_⟩
  have hsq : ∑ i, (R *ᵥ g) i ^ 2 = ∑ i, g i ^ 2 := by
    have := dot_mulVec_orth hRo g g
    simpa [dotProduct, sq] using this
  rw [Fin.sum_univ_succ (f := fun i => (R *ᵥ g) i ^ 2), h0] at hsq
  linarith

/-- The centred and scaled squared norm `v = (‖w‖² - (n-1))/√(2(n-1))`, `n = m + 1`. -/
def vAff (m : ℕ) (w : Fin m → ℝ) : ℝ :=
  ((∑ j, w j ^ 2) - (((m + 1 : ℕ) : ℝ) - 1)) / √(2 * (((m + 1 : ℕ) : ℝ) - 1))

/-- Its density `√(2(n-1)) f_m((n-1) + √(2(n-1)) v)`. -/
def vDens (m : ℕ) (v : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (√(2 * (((m + 1 : ℕ) : ℝ) - 1)) *
    chiSqPdf m ((((m + 1 : ℕ) : ℝ) - 1) + √(2 * (((m + 1 : ℕ) : ℝ) - 1)) * v))

lemma measurable_vAff (m : ℕ) : Measurable (vAff m) := by
  unfold vAff; fun_prop

lemma measurable_vDens (m : ℕ) : Measurable (vDens m) := by
  unfold vDens
  have h := chiSqPdf_measurable m
  fun_prop

lemma vAff_c_pos (m : ℕ) (hm : 1 ≤ m) : 0 < √(2 * (((m + 1 : ℕ) : ℝ) - 1)) := by
  have h : (1 : ℝ) ≤ m := by exact_mod_cast hm
  exact Real.sqrt_pos.2 (by push_cast; linarith)

/-- Lebesgue substitution `s = K + c v`, `c > 0`. -/
lemma lintegral_affine_sub (K : ℝ) {c : ℝ} (hc : 0 < c) (F : ℝ → ℝ≥0∞) :
    ∫⁻ s, F s = ENNReal.ofReal c * ∫⁻ v, F (K + c * v) := by
  have h1 : ∫⁻ v, F (K + c * v) = ENNReal.ofReal |c⁻¹| * ∫⁻ w, F (K + w) :=
    FJ.lintegral_comp_mul_left' (fun w => F (K + w)) hc.ne'
  have h2 : ∫⁻ w, F (K + w) = ∫⁻ w, F w := lintegral_add_left_eq_self F K
  rw [h1, h2, abs_of_pos (inv_pos.mpr hc), ← mul_assoc, ← ENNReal.ofReal_mul hc.le,
    mul_inv_cancel₀ hc.ne', ENNReal.ofReal_one, one_mul]

/-- **Law of an affine image of `‖g‖²`**: for `g ~ N(0, I_d)`, `d ≥ 1`, `c > 0`, the law of `(‖g‖² - K)/c` has
density `c f_d(K + c v)`. -/
theorem map_sqNorm_affine_eq (d : ℕ) (hd : 1 ≤ d) (K : ℝ) {c : ℝ} (hc : 0 < c) :
    (stdGaussPi d).map (fun w : Fin d → ℝ => ((∑ j, w j ^ 2) - K) / c) =
      volume.withDensity (fun v => ENNReal.ofReal (c * chiSqPdf d (K + c * v))) := by
  have hsq : Measurable fun w : Fin d → ℝ => ∑ j, w j ^ 2 := by fun_prop
  have haff : Measurable fun s : ℝ => (s - K) / c := by fun_prop
  have e : (fun w : Fin d → ℝ => ((∑ j, w j ^ 2) - K) / c) =
      (fun s : ℝ => (s - K) / c) ∘ (fun w : Fin d → ℝ => ∑ j, w j ^ 2) := rfl
  rw [e, ← Measure.map_map haff hsq, stdGaussPi_map_sqNorm_eq_withDensity d hd]
  ext B hB
  rw [Measure.map_apply haff hB, withDensity_apply _ (haff hB), withDensity_apply _ hB,
    ← lintegral_indicator (haff hB), ← lintegral_indicator hB,
    lintegral_affine_sub K hc (((fun s : ℝ => (s - K) / c) ⁻¹' B).indicator
      fun x => ENNReal.ofReal (chiSqPdf d x)),
    ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_congr fun v => ?_
  have hv : (K + c * v - K) / c = v := by
    rw [add_sub_cancel_left, mul_div_cancel_left₀ v hc.ne']
  by_cases hvB : v ∈ B
  · have hmem : K + c * v ∈ (fun s : ℝ => (s - K) / c) ⁻¹' B := by
      show (K + c * v - K) / c ∈ B
      rw [hv]; exact hvB
    simp only [Set.indicator_of_mem hmem, Set.indicator_of_mem hvB, ENNReal.ofReal_mul hc.le]
  · have hmem : K + c * v ∉ (fun s : ℝ => (s - K) / c) ⁻¹' B := by
      show (K + c * v - K) / c ∉ B
      rw [hv]; exact hvB
    simp only [Set.indicator_of_notMem hmem, Set.indicator_of_notMem hvB, mul_zero]

lemma map_vAff (m : ℕ) (hm : 1 ≤ m) : (stdGaussPi m).map (vAff m) = volume.withDensity (vDens m) :=
  map_sqNorm_affine_eq m hm (((m + 1 : ℕ) : ℝ) - 1) (vAff_c_pos m hm)

/-- **Exact Gaussian-reference law of `(t, v)`** (`A4:lemLow` at `k = 0`): for `n = m + 1`, `m ≥ 1`,
`(t, v)` has density `φ(t) · √(2m) f_m(m + √(2m) v)`. -/
theorem tvLaw_gauss_eq (m : ℕ) (hm : 1 ≤ m) :
    FJ.tvLaw (gaussianReal 0 1) (m + 1) =
      volume.withDensity (fun z : ℝ × ℝ => gaussianPDF 0 1 z.1 * vDens m z.2) := by
  obtain ⟨R, hRo, hR⟩ := exists_rot_first m
  have hRm : Measurable fun g : Fin (m + 1) → ℝ => R *ᵥ g := by fun_prop
  have he := measurePreserving_piFinSuccAbove (fun _ : Fin (m + 1) => gaussianReal 0 1) 0
  have h3 : (stdGaussPi (m + 1)).map (MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m + 1) => ℝ) 0) =
      (gaussianReal 0 1).prod (stdGaussPi m) := he.map_eq
  have htv : FJ.tvStat (m + 1) = Prod.map id (vAff m) ∘
      (MeasurableEquiv.piFinSuccAbove (fun _ : Fin (m + 1) => ℝ) 0) ∘ (fun g => R *ᵥ g) := by
    funext g
    obtain ⟨h0, h1⟩ := hR g
    show (FJ.tStat (m + 1) g, FJ.vStat (m + 1) g) =
      ((R *ᵥ g) 0, ((∑ j : Fin m, (R *ᵥ g) j.succ ^ 2) - (((m + 1 : ℕ) : ℝ) - 1)) /
        √(2 * (((m + 1 : ℕ) : ℝ) - 1)))
    rw [h0, h1, FJ.vStat]
  unfold FJ.tvLaw
  rw [show (Measure.pi fun _ : Fin (m + 1) => gaussianReal 0 1) = stdGaussPi (m + 1) from rfl, htv,
    ← Measure.map_map (measurable_id.prodMap (measurable_vAff m)) (he.measurable.comp hRm),
    ← Measure.map_map he.measurable hRm, stdGaussPi_map_orth hRo, h3,
    ← Measure.map_prod_map (gaussianReal 0 1) (stdGaussPi m) measurable_id (measurable_vAff m),
    Measure.map_id, map_vAff m hm, gaussianReal_of_var_ne_zero 0 one_ne_zero,
    prod_withDensity (measurable_gaussianPDF 0 1) (measurable_vDens m), ← Measure.volume_eq_prod]

/-- `f_d` (Mathlib Gamma form) equals `chiSqPdf d` for `d ≥ 3`. -/
lemma chiSqPDFReal_eq (d : ℕ) (hd : 3 ≤ d) (x : ℝ) : chiSqPDFReal d x = chiSqPdf d x := by
  have hd' : (3 : ℝ) ≤ d := by exact_mod_cast hd
  rcases lt_trichotomy x 0 with hx | hx | hx
  · rw [chiSqPDFReal, gammaPDFReal, if_neg (not_le.mpr hx), chiSqPdf_of_nonpos d hx.le]
  · subst hx
    rw [chiSqPDFReal, gammaPDFReal, if_pos le_rfl, chiSqPdf_of_nonpos d le_rfl,
      Real.zero_rpow (x := (d : ℝ) / 2 - 1) (by intro h; linarith)]
    simp
  · rw [chiSqPDFReal, gammaPDFReal, if_pos hx.le, chiSqPdf_of_pos d hx,
      show (1 / 2 : ℝ) ^ ((d : ℝ) / 2) = (2 ^ ((d : ℝ) / 2))⁻¹ by
        rw [one_div, Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 2)],
      show -(1 / 2 * x) = -x / 2 by ring]
    ring

lemma gaussPDFPi_one (a : ℝ) : gaussPDFPi (0 + 1) (fun _ => a) = gaussianPDFReal 0 1 a := by
  unfold gaussPDFPi gaussianPDFReal
  congr 1
  · rw [Real.sqrt_eq_rpow, ← Real.rpow_neg (by positivity : (0 : ℝ) ≤ 2 * π * ((1 : ℝ≥0) : ℝ))]
    norm_num
  · congr 1
    simp

lemma fgcg_zero : fgcg 0 = FJ.cgK0 := by
  unfold fgcg FJ.cgK0
  congr 2
  rw [Real.sqrt_eq_rpow, ← Real.rpow_neg (by positivity : (0 : ℝ) ≤ 2 * π)]
  norm_num

lemma refDensTV_one_eq (m : ℕ) (hm : 3 ≤ m) (a v : ℝ) :
    refDensTV (0 + 1) m ((fun _ => a), v) =
      gaussianPDFReal 0 1 a * (Real.sqrt (2 * (m : ℝ)) * chiSqPdf m ((m : ℝ) + Real.sqrt (2 * (m : ℝ)) * v)) := by
  show gaussPDFPi (0 + 1) (fun _ => a) *
      (Real.sqrt (2 * (m : ℝ)) * chiSqPDFReal m ((m : ℝ) + Real.sqrt (2 * (m : ℝ)) * v)) = _
  rw [gaussPDFPi_one, chiSqPDFReal_eq m hm]

end FGK

open FGK in
/-- **`A4:lemLow` at `k = 0`, measure form** (`FJ.LemLowK0`): for `n ≥ 24` and `1 ≤ R ≤ √n/8`, the
Gaussian-reference law of `(t, v)` is `≥ c_g e^{-5R²}` times Lebesgue measure on the box `𝖱`. -/
theorem lemLowK0_holds : FJ.LemLowK0 := by
  unfold FJ.LemLowK0
  intro n hn R hR1 hR2 E hE hER
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm : 23 ≤ m := by omega
  have hR0 : 0 ≤ R := by linarith
  have hRsq : R ^ 2 ≤ ((m + 1 : ℕ) : ℝ) / 64 := by
    have h := pow_le_pow_left₀ hR0 hR2 2
    rwa [div_pow, Real.sq_sqrt (Nat.cast_nonneg _), show (8 : ℝ) ^ 2 = 64 by norm_num] at h
  have hKm : ((m + 1 : ℕ) : ℝ) - 1 = (m : ℝ) := by push_cast; ring
  have hRd : 32 * R ^ 2 ≤ (m : ℝ) := by
    have h1 : ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 := by push_cast; ring
    have h2 : (23 : ℝ) ≤ m := by exact_mod_cast hm
    rw [h1] at hRsq
    linarith
  rw [tvLaw_gauss_eq m (by omega), withDensity_apply _ hE, ← setLIntegral_const]
  refine setLIntegral_mono' hE fun z hz => ?_
  obtain ⟨hz1, hz2⟩ := hER hz
  show ENNReal.ofReal (FJ.cgK0 * Real.exp (-(5 * R ^ 2))) ≤ gaussianPDF 0 1 z.1 * vDens m z.2
  rw [gaussianPDF, vDens, ← ENNReal.ofReal_mul (gaussianPDFReal_nonneg 0 1 z.1)]
  apply ENNReal.ofReal_le_ofReal
  have hy : ((fun _ => z.1 : Fin (0 + 1) → ℝ), z.2) ∈ boxR (0 + 1) R := by
    show (∑ _a : Fin (0 + 1), z.1 ^ 2) ≤ R ^ 2 ∧ |z.2| ≤ R
    refine ⟨?_, hz2⟩
    calc (∑ _a : Fin (0 + 1), z.1 ^ 2) = z.1 ^ 2 := by simp
      _ = |z.1| ^ 2 := (sq_abs _).symm
      _ ≤ R ^ 2 := pow_le_pow_left₀ (abs_nonneg _) hz1 2
  have hlow := lemLow_core gammaA42_holds (k := 0) (d := m) (by omega) hR0 hRd hy
  rw [fgcg_zero, refDensTV_one_eq m (by omega) z.1 z.2] at hlow
  rw [hKm]
  exact hlow

open FGK in
/-- **`A4:lemKernel` at `k = 0`** (`FJ.FJKernelLemma`): the `(FJ)` data law and the Gaussian reference law of
`gramHn` are mixtures of the same Markov kernel `fjKernel` over the laws of `(t, v)`. -/
theorem fjKernelLemma_holds (μU : Measure ℝ) (hμU : IsFJResidualLaw μU) : FJ.FJKernelLemma μU := by
  haveI := hμU.prob
  unfold FJ.FJKernelLemma
  intro tr Q P hCP hFJ n hn
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  obtain ⟨mn, Ln, -, hQn⟩ := hFJ (m + 2)
  have hQ : Q (m + 2) = ((stdGaussPi (tr.p (m + 2))).prod μU).map
      (rowFn mn Ln (tr.α (m + 2)) (tr.β (m + 2)) (tr.σ (m + 2))) := hQn
  unfold FJ.FJKernelRep
  refine ⟨fjKernel mn Ln (tr.α (m + 2)) (tr.β (m + 2)) (tr.σ (m + 2)) m, inferInstance, ?_, ?_⟩
  · rw [hCP.law (m + 2), hQ, pi_rowFn_law, Measure.map_map measurable_gramHn measurable_linData]
    exact map_gram_eq_bind mn Ln _ _ _ m μU
  · have hrowG := rowLaw_eq_rowFn tr Q P hCP (m + 2) mn Ln μU hQ
    unfold TruthSeq.iidLaw
    rw [hrowG, pi_rowFn_law, Measure.map_map measurable_gramHn measurable_linData]
    exact map_gram_eq_bind mn Ln _ _ _ m (gaussianReal 0 1)

/-- **Proposition 5.1(d), unconditional**: under `(FJ)` with residual law `μU`, inequality `(K)` holds with
`γ = c_t^{FJ}/(5 + c_t^{FJ}) < 1` and `(C_K, c_K, γ, n_K)` depending only on `μU` (chosen before `tr, Q, P`).
No hypothesis records remain. -/
theorem prop_family_fj_implies_K_uncond (μU : Measure ℝ) (hμU : IsFJResidualLaw μU) :
    ∃ (CK cK γ : ℝ) (nK : ℕ), γ < 1 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P → FamilyFJ tr Q μU → TransferIneqK tr P CK cK γ nK :=
  FJ.prop_family_fj_implies_K μU hμU (fjKernelLemma_holds μU hμU) lemLowK0_holds

end Cor2G
end SmcBvs
