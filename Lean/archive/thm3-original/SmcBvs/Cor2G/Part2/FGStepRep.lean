import SmcBvs.Cor2G.Part2.FGKernelStep
import SmcBvs.Dist.LemmaX.GaussDens

/-!
# Corollary 2G, Part II: the step data `FGStepRep` from `(FG)` (W17-FGStepRep)

Source: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex`, `A4:lemKernel` (l.143–171), `A4:lemDens`
(l.209–228), the law of `(t, v)` under `G_n` (`A4:lemLow`, l.236–238) and `A4:lemTail` (l.276–318).

## What is proved here (0 `sorry`, 0 `admit`, 0 `axiom`, 0 `native_decide`)

* `fgStepRep_of_familyFG` — under `CandidateProjection tr Q P` and `FamilyFG tr Q k C₀ c₀ a₀`, for every
  `n ≥ n_K` the step data `FGStepRep tr P k C₀ c₀ a₀ n` exists.
* `prop_family_fg_implies_K` — **Proposition 5.1(a), unconditional**: `(FG) ⇒ (K)` (no `GammaA42`, no `FGStepRep`).

## Construction (all choices are explicit and measurable; no measurable selection)

Write `n = (k+1) + d`, `d = n - (k+1) ≥ 5`.
* `ΩW` is the array `ω = ((Wᵢ, Vᵢ))ᵢ` (law `μW = μ_{WV}^{⊗n}`); the conditional laws are taken given `(W, V)`
  (the paper's Lemma `lemDens` is stated given `(W, V)`; the `G_n` side does not use `V`).
* `rotM ω` — an orthogonal `n × n` matrix (product of `k+1` generalized Householder reflections, Householder QR of
  `H_W = [1, W]`) with `rotM ω · H_W` supported on the first `k+1` coordinates, for **every** `ω` (rank deficiency
  allowed: `hhMat_zero`). So `O := rotMᵀ E_{k+1}` has orthonormal columns and `col(H_W) ⊆ col(O)`.
* `(t, v) = statG (rotM ω · U)`: `t` = first `k+1` coordinates, `ℓ` = squared norm of the remaining `d`,
  `v = (ℓ - d)/√(2d)`.
* Kernel (`A4:lemKernel`): for each `(ω, U)` one reflection on the last `d` coordinates gives an orthogonal `Q` with
  `Q H_W = H_W`, `Q U = Ũ(ω, t, v)` (`exists_orth_canonNG`, `slice_eq`); `gramHn` is invariant under row mixing
  (`gramHn_rowMix`) and the Gaussian design is rotation invariant (`gaussMat_map_rotG`).
* `dens_G` (`refLaw_eq`): `statG (M g) ~ φ_{k+1} ⊗ (√(2d) f_d(d + √(2d) ·))` for every orthogonal `M`.
* `dens_P` (`pW_dens`): `pW ω = N(tStat c, a²I) ⊗ law(v)`; the Gaussian factor has density
  `≤ (2πa²)^{-(k+1)/2}` (`gauss_shift_le`); one reflection aligns the centre of the last block with `e₀`, and the
  `χ²_{d-1}` part has density `≤ e^{1/2}/√(d-1)` (`vpart_le`, via `(A4.3)` = `chiSq_sup_le`).
* `tail` (`tail_bound`): Hoeffding for the `(k+1)²` entries of `n⁻¹ H_Wᵀ H_W` (`hoeffding_iid_tail`), the
  sub-Gaussian mean tail for `n⁻¹ ∑ wᵢₐ Uᵢ` (`subg_mean_tail`), and Lemma B(b) for `n⁻¹ ∑ (Uᵢ² - 1)`
  (`subg_sq_mean_tail`), combined through the deterministic `box_of_good` (`‖Tᵀ y‖² ≥ κ‖y‖²` from `‖T x‖² ≥ κ‖x‖²`
  for square `T`: `transpose_lower_bound`).
-/

set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal NNReal Matrix
open MeasureTheory ProbabilityTheory Real Set Matrix

namespace SmcBvs
namespace Cor2G
namespace FGS

open FGK

/-! ## 0. Generic helpers -/

section Generic

lemma dot_eq_zero_of_disj {ι : Type*} [Fintype ι] {x y : ι → ℝ} (h : ∀ j, x j = 0 ∨ y j = 0) :
    x ⬝ᵥ y = 0 := by
  unfold dotProduct
  refine Finset.sum_eq_zero fun j _ => ?_
  rcases h j with h | h <;> simp [h]

lemma measurable_dot_of {α ι : Type*} [MeasurableSpace α] [Fintype ι] {f g : α → ι → ℝ}
    (hf : Measurable f) (hg : Measurable g) : Measurable fun a => f a ⬝ᵥ g a := by
  simp only [dotProduct]
  exact Finset.measurable_sum _ fun j _ =>
    ((measurable_pi_apply j).comp hf).mul ((measurable_pi_apply j).comp hg)

lemma measurable_mulVec_of {α : Type*} [MeasurableSpace α] {n : ℕ}
    {A : α → Matrix (Fin n) (Fin n) ℝ} {v : α → Fin n → ℝ} (hA : Measurable A) (hv : Measurable v) :
    Measurable fun a => A a *ᵥ v a := by
  refine Measurable.of_eval fun i => ?_
  simp only [mulVec, dotProduct]
  exact Finset.measurable_sum _ fun j _ =>
    (Measurable.eval_matrix (i := i) (j := j) hA).mul ((measurable_pi_apply j).comp hv)

lemma measurable_matMul_of {α : Type*} [MeasurableSpace α] {n : ℕ}
    {A B : α → Matrix (Fin n) (Fin n) ℝ} (hA : Measurable A) (hB : Measurable B) :
    Measurable fun a => A a * B a := by
  refine Measurable.of_eval_matrix _ fun i j => ?_
  simp only [Matrix.mul_apply]
  exact Finset.measurable_sum _ fun l _ =>
    (Measurable.eval_matrix (i := i) (j := l) hA).mul (Measurable.eval_matrix (i := l) (j := j) hB)

lemma reflMat_eq_ite {n : ℕ} (u : Fin n → ℝ) :
    reflMat u = if u = 0 then 1 else (1 : Matrix (Fin n) (Fin n) ℝ) - (2 / (u ⬝ᵥ u)) • vecMulVec u u := by
  unfold reflMat
  split_ifs <;> rfl

lemma measurable_reflMat {n : ℕ} : Measurable (reflMat : (Fin n → ℝ) → Matrix (Fin n) (Fin n) ℝ) := by
  have h2 : Measurable fun u : Fin n → ℝ =>
      (1 : Matrix (Fin n) (Fin n) ℝ) - (2 / (u ⬝ᵥ u)) • vecMulVec u u := by
    refine Measurable.of_eval_matrix _ fun i j => ?_
    simp only [Matrix.sub_apply, Matrix.smul_apply, vecMulVec_apply, smul_eq_mul]
    exact measurable_const.sub ((measurable_const.div (measurable_dot_of measurable_id measurable_id)).mul
      ((measurable_pi_apply i).mul (measurable_pi_apply j)))
  have e : (reflMat : (Fin n → ℝ) → Matrix (Fin n) (Fin n) ℝ) =
      fun u => if u = 0 then 1 else (1 : Matrix (Fin n) (Fin n) ℝ) - (2 / (u ⬝ᵥ u)) • vecMulVec u u :=
    funext reflMat_eq_ite
  rw [e]
  exact Measurable.ite (measurableSet_singleton 0) measurable_const h2

/-- Product of two measures each dominated by a multiple of a reference measure. -/
lemma prod_le_mul_of_le {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    {μ₁ ν₁ : Measure X} {μ₂ ν₂ : Measure Y} [SFinite μ₂] [SFinite ν₂] [SFinite μ₁] [SFinite ν₁]
    {C₁ C₂ : ℝ≥0∞}
    (h₁ : ∀ A, MeasurableSet A → μ₁ A ≤ C₁ * ν₁ A) (h₂ : ∀ A, MeasurableSet A → μ₂ A ≤ C₂ * ν₂ A)
    (A : Set (X × Y)) (hA : MeasurableSet A) :
    μ₁.prod μ₂ A ≤ C₁ * C₂ * ν₁.prod ν₂ A := by
  have hle : μ₁ ≤ C₁ • ν₁ := by
    rw [Measure.le_iff]
    intro B hB
    rw [Measure.smul_apply, smul_eq_mul]
    exact h₁ B hB
  have hm : Measurable fun x => ν₂ (Prod.mk x ⁻¹' A) := measurable_measure_prodMk_left hA
  rw [Measure.prod_apply hA, Measure.prod_apply hA]
  calc ∫⁻ x, μ₂ (Prod.mk x ⁻¹' A) ∂μ₁ ≤ ∫⁻ x, C₂ * ν₂ (Prod.mk x ⁻¹' A) ∂μ₁ :=
        lintegral_mono fun x => h₂ _ (measurable_prodMk_left hA)
    _ ≤ ∫⁻ x, C₂ * ν₂ (Prod.mk x ⁻¹' A) ∂(C₁ • ν₁) := lintegral_mono' hle le_rfl
    _ = C₁ * (C₂ * ∫⁻ x, ν₂ (Prod.mk x ⁻¹' A) ∂ν₁) := by
        rw [lintegral_smul_measure, smul_eq_mul, lintegral_const_mul _ hm]
    _ = C₁ * C₂ * ∫⁻ x, ν₂ (Prod.mk x ⁻¹' A) ∂ν₁ := by rw [mul_assoc]

/-- From `c ≤ λ_min(C)` (`c > 0`) to the quadratic-form bound `c ‖x‖² ≤ xᵀ C x`. -/
lemma le_rayleigh_of_le_lambdaMin {r : ℕ} {C : Matrix (Fin r) (Fin r) ℝ} {c : ℝ} (hc : 0 < c)
    (h : c ≤ lambdaMin C) (x : Fin r → ℝ) : c * (x ⬝ᵥ x) ≤ x ⬝ᵥ C *ᵥ x := by
  by_cases hx : x = 0
  · subst hx; simp
  have hbdd : BddBelow (Set.range fun w : {w : Fin r → ℝ // w ≠ 0} =>
      (w.1 ⬝ᵥ C *ᵥ w.1) / (w.1 ⬝ᵥ w.1)) := by
    by_contra hb
    have h0 : lambdaMin C = 0 := Real.iInf_of_not_bddBelow hb
    linarith
  have h1 : lambdaMin C ≤ (x ⬝ᵥ C *ᵥ x) / (x ⬝ᵥ x) :=
    ciInf_le hbdd (⟨x, hx⟩ : {w : Fin r → ℝ // w ≠ 0})
  have hpos : 0 < x ⬝ᵥ x :=
    lt_of_le_of_ne (dotProduct_self_nonneg' x) (fun h0 => hx (dotProduct_self_eq_zero.mp h0.symm))
  rw [le_div_iff₀ hpos] at h1
  nlinarith

lemma abs_le_of_sq_le' {a b : ℝ} (hb : 0 ≤ b) (h : a ^ 2 ≤ b ^ 2) : |a| ≤ b := by
  rw [← Real.sqrt_sq_eq_abs, ← Real.sqrt_sq hb]
  exact Real.sqrt_le_sqrt h

/-- `(Tᵀ y) ⬝ z = y ⬝ (T z)`. -/
lemma dot_transpose_mulVec {r : ℕ} (T : Matrix (Fin r) (Fin r) ℝ) (y z : Fin r → ℝ) :
    (Tᵀ *ᵥ y) ⬝ᵥ z = y ⬝ᵥ (T *ᵥ z) := by
  simp only [dotProduct, mulVec, transpose_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

/-- **Square matrices**: `‖T x‖² ≥ κ‖x‖²` for all `x` (`κ > 0`) implies `‖Tᵀ y‖² ≥ κ‖y‖²` for all `y`. -/
theorem transpose_lower_bound {r : ℕ} (T : Matrix (Fin r) (Fin r) ℝ) {κ : ℝ} (hκ : 0 < κ)
    (h : ∀ x : Fin r → ℝ, κ * (x ⬝ᵥ x) ≤ (T *ᵥ x) ⬝ᵥ (T *ᵥ x)) (y : Fin r → ℝ) :
    κ * (y ⬝ᵥ y) ≤ (Tᵀ *ᵥ y) ⬝ᵥ (Tᵀ *ᵥ y) := by
  have hinj : Function.Injective (Matrix.mulVecLin T) := by
    intro x x' hxx
    simp only [Matrix.mulVecLin_apply] at hxx
    have h0 : T *ᵥ (x - x') = 0 := by rw [mulVec_sub, hxx, sub_self]
    have h1 := h (x - x')
    rw [h0, zero_dotProduct] at h1
    have h2 : (x - x') ⬝ᵥ (x - x') = 0 :=
      le_antisymm (by nlinarith [dotProduct_self_nonneg' (x - x')]) (dotProduct_self_nonneg' _)
    exact sub_eq_zero.mp (dotProduct_self_eq_zero.mp h2)
  obtain ⟨z, hz⟩ := (LinearMap.injective_iff_surjective.mp hinj) y
  rw [Matrix.mulVecLin_apply] at hz
  subst hz
  obtain ⟨Az, hAz⟩ : ∃ Az, Az = Tᵀ *ᵥ (T *ᵥ z) := ⟨_, rfl⟩
  rw [← hAz]
  have hza : z ⬝ᵥ Az = (T *ᵥ z) ⬝ᵥ (T *ᵥ z) := by
    rw [hAz, dotProduct_comm, dot_transpose_mulVec]
  have hB := h z
  have hexp : Az ⬝ᵥ Az - κ * (z ⬝ᵥ Az) =
      (Az - κ • z) ⬝ᵥ (Az - κ • z) + κ * (z ⬝ᵥ Az - κ * (z ⬝ᵥ z)) := by
    simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [dotProduct_comm Az z]
    ring
  have hnn := dotProduct_self_nonneg' (Az - κ • z)
  have hnn2 : 0 ≤ κ * (z ⬝ᵥ Az - κ * (z ⬝ᵥ z)) := mul_nonneg hκ.le (by rw [hza]; linarith)
  rw [← hza]
  linarith

end Generic

/-! ## 1. Householder triangularisation (QR of `H_W` by generalized reflections) -/

section HH

variable {n : ℕ}

/-- `hhTail r x` keeps the coordinates `j ≥ r` of `x`. -/
def hhTail (r : ℕ) (x : Fin n → ℝ) : Fin n → ℝ := fun j => (if r ≤ j.val then (1 : ℝ) else 0) * x j

/-- `hhTarget r x = ‖hhTail r x‖ e_r`. -/
def hhTarget (r : ℕ) (x : Fin n → ℝ) : Fin n → ℝ :=
  fun j => (if j.val = r then (1 : ℝ) else 0) * √(hhTail r x ⬝ᵥ hhTail r x)

/-- One Householder step on the column `c` (current matrix `M`). -/
def hhStep (r : ℕ) (M : Matrix (Fin n) (Fin n) ℝ) (c : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  reflMat (hhTail r (M *ᵥ c) - hhTarget r (M *ᵥ c)) * M

/-- The product of the first `r` Householder steps on the columns `cols 0, …, cols (r-1)`. -/
def hhMat (cols : ℕ → Fin n → ℝ) : ℕ → Matrix (Fin n) (Fin n) ℝ
  | 0 => 1
  | r + 1 => hhStep r (hhMat cols r) (cols r)

lemma hhMat_succ (cols : ℕ → Fin n → ℝ) (r : ℕ) :
    hhMat cols (r + 1) = reflMat (hhTail r (hhMat cols r *ᵥ cols r) - hhTarget r (hhMat cols r *ᵥ cols r)) *
      hhMat cols r := rfl

theorem hhMat_orth (cols : ℕ → Fin n → ℝ) (r : ℕ) : (hhMat cols r)ᵀ * hhMat cols r = 1 := by
  induction r with
  | zero => simp [hhMat]
  | succ r ih =>
    rw [hhMat_succ, transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc _ _ (hhMat cols r), reflMat_orth,
      Matrix.one_mul, ih]

/-- **Triangularisation**: after `r ≤ n` steps, `hhMat cols r · cols b` vanishes on the coordinates `j ≥ r`
for every `b < r` (whatever the rank of the columns). -/
theorem hhMat_zero (cols : ℕ → Fin n → ℝ) :
    ∀ r : ℕ, r ≤ n → ∀ b : ℕ, b < r → ∀ j : Fin n, r ≤ j.val → (hhMat cols r *ᵥ cols b) j = 0 := by
  intro r
  induction r with
  | zero => intro _ b hb; exact absurd hb (Nat.not_lt_zero b)
  | succ r ih =>
    intro hr b hb j hj
    have hr' : r ≤ n := by omega
    have hrn : r < n := by omega
    obtain ⟨M, hM⟩ : ∃ M, M = hhMat cols r := ⟨_, rfl⟩
    obtain ⟨x, hx⟩ : ∃ x, x = M *ᵥ cols r := ⟨_, rfl⟩
    obtain ⟨xb, hxb⟩ : ∃ xb, xb = hhTail r x := ⟨_, rfl⟩
    obtain ⟨y, hy⟩ : ∃ y, y = hhTarget r x := ⟨_, rfl⟩
    have hstep : hhMat cols (r + 1) = reflMat (xb - y) * M := by
      rw [hhMat_succ, ← hM, ← hx, ← hxb, ← hy]
    have hxb_lo : ∀ j : Fin n, j.val < r → xb j = 0 := by
      intro j hj; rw [hxb]; simp [hhTail, not_le.mpr hj]
    have hy_ne : ∀ j : Fin n, j.val ≠ r → y j = 0 := by
      intro j hj; rw [hy]; simp [hhTarget, hj]
    have hfix : ∀ z : Fin n → ℝ, (∀ j : Fin n, r ≤ j.val → z j = 0) → reflMat (xb - y) *ᵥ z = z := by
      intro z hz
      apply reflMat_mulVec_of_dot
      apply dot_eq_zero_of_disj
      intro j
      by_cases hj : r ≤ j.val
      · exact Or.inr (hz j hj)
      · left
        rw [Pi.sub_apply, hxb_lo j (not_le.mp hj), hy_ne j (by omega), sub_zero]
    rw [hstep, ← mulVec_mulVec]
    rcases Nat.lt_succ_iff_lt_or_eq.mp hb with hb' | hb'
    · have hz : ∀ j' : Fin n, r ≤ j'.val → (M *ᵥ cols b) j' = 0 := by
        intro j' hj'
        rw [hM]
        exact ih hr' b hb' j' hj'
      rw [hfix _ hz]
      exact hz j (by omega)
    · rw [hb', ← hx]
      have hyy' : y ⬝ᵥ y = √(xb ⬝ᵥ xb) * √(xb ⬝ᵥ xb) := by
        rw [dotProduct, Finset.sum_eq_single (⟨r, hrn⟩ : Fin n)]
        · rw [hy]; simp [hhTarget, ← hxb]
        · intro j' _ hj'
          have : j'.val ≠ r := fun h => hj' (Fin.ext h)
          rw [hy_ne j' this, mul_zero]
        · intro h; exact absurd (Finset.mem_univ _) h
      have hyy : xb ⬝ᵥ xb = y ⬝ᵥ y := by
        rw [hyy', Real.mul_self_sqrt (dotProduct_self_nonneg' xb)]
      have hlo : ∀ j' : Fin n, r ≤ j'.val → (x - xb) j' = 0 := by
        intro j' hj'; rw [Pi.sub_apply, hxb]; simp [hhTail, hj']
      have hsplit : x = (x - xb) + xb := (sub_add_cancel x xb).symm
      rw [hsplit, mulVec_add, hfix _ hlo, reflMat_mulVec_swap xb y hyy, Pi.add_apply,
        hlo j (by omega), hy_ne j (by omega), add_zero]

lemma measurable_hhTail (r : ℕ) : Measurable (hhTail (n := n) r) := by
  refine Measurable.of_eval fun j => ?_
  simp only [hhTail]
  exact measurable_const.mul (measurable_pi_apply j)

lemma measurable_hhTarget (r : ℕ) : Measurable (hhTarget (n := n) r) := by
  refine Measurable.of_eval fun j => ?_
  simp only [hhTarget]
  exact measurable_const.mul (Real.continuous_sqrt.measurable.comp
    (measurable_dot_of (measurable_hhTail r) (measurable_hhTail r)))

lemma measurable_hhStep {α : Type*} [MeasurableSpace α] (r : ℕ) {M : α → Matrix (Fin n) (Fin n) ℝ}
    {c : α → Fin n → ℝ} (hM : Measurable M) (hc : Measurable c) :
    Measurable fun a => hhStep r (M a) (c a) := by
  have hx : Measurable fun a => M a *ᵥ c a := measurable_mulVec_of hM hc
  have hu : Measurable fun a => hhTail r (M a *ᵥ c a) - hhTarget r (M a *ᵥ c a) :=
    Measurable.of_eval fun j =>
      ((measurable_pi_apply j).comp ((measurable_hhTail r).comp hx)).sub
        ((measurable_pi_apply j).comp ((measurable_hhTarget r).comp hx))
  simp only [hhStep]
  exact measurable_matMul_of (measurable_reflMat.comp hu) hM

lemma measurable_hhMat {α : Type*} [MeasurableSpace α] {cols : α → ℕ → Fin n → ℝ}
    (hc : ∀ r, Measurable fun a => cols a r) (r : ℕ) : Measurable fun a => hhMat (cols a) r := by
  induction r with
  | zero => simp only [hhMat]; exact measurable_const
  | succ r ih => simp only [hhMat]; exact measurable_hhStep r ih (hc r)

end HH

/-! ## 2. Coordinates on `ℝ^{(k+1)+d}`: the statistic `(t, v)` and the canonical vector -/

section Coords

variable {k d : ℕ}

/-- `t` = the first `k+1` coordinates. -/
def tStatG (x : Fin (k + 1 + d) → ℝ) : Fin (k + 1) → ℝ := fun a => x (Fin.castAdd d a)

/-- `τ` = the last `d` coordinates. -/
def tauG (x : Fin (k + 1 + d) → ℝ) : Fin d → ℝ := fun b => x (Fin.natAdd (k + 1) b)

/-- `v = (ℓ - d)/√(2d)`. -/
def vOfG (d : ℕ) (ℓ : ℝ) : ℝ := (ℓ - (d : ℝ)) / √(2 * (d : ℝ))

/-- `ℓ = d + √(2d) v`. -/
def ellG (d : ℕ) (v : ℝ) : ℝ := (d : ℝ) + √(2 * (d : ℝ)) * v

/-- The statistic `(t, v)` of a rotated residual vector `x = M U`. -/
def statG (x : Fin (k + 1 + d) → ℝ) : TVSpace k := (tStatG x, vOfG d (∑ b, tauG x b ^ 2))

/-- The canonical vector `(t, √ℓ e₀)` with `ℓ = d + √(2d) v`. -/
def canonNG (d : ℕ) (y : TVSpace k) : Fin (k + 1 + d) → ℝ :=
  Fin.append y.1 (fun b : Fin d => if b.val = 0 then √(ellG d y.2) else 0)

lemma sqrt2d_pos {d : ℕ} (hd : 1 ≤ d) : 0 < √(2 * (d : ℝ)) := by
  have : (1 : ℝ) ≤ d := by exact_mod_cast hd
  exact Real.sqrt_pos.2 (by linarith)

lemma ellG_vOfG {d : ℕ} (hd : 1 ≤ d) (ℓ : ℝ) : ellG d (vOfG d ℓ) = ℓ := by
  have hs := (sqrt2d_pos hd).ne'
  have h1 : √(2 * (d : ℝ)) * ((ℓ - (d : ℝ)) / √(2 * (d : ℝ))) = ℓ - (d : ℝ) := by
    rw [mul_comm]; exact div_mul_cancel₀ _ hs
  unfold ellG vOfG
  rw [h1]
  ring

lemma continuous_vOfG (d : ℕ) : Continuous (vOfG d) := by
  show Continuous fun ℓ : ℝ => (ℓ - (d : ℝ)) / √(2 * (d : ℝ))
  exact (continuous_id.sub continuous_const).div_const _

lemma continuous_statG : Continuous (statG : (Fin (k + 1 + d) → ℝ) → TVSpace k) := by
  have h1 : Continuous (tStatG : (Fin (k + 1 + d) → ℝ) → Fin (k + 1) → ℝ) :=
    continuous_pi fun a => continuous_apply (Fin.castAdd d a)
  have h2 : Continuous fun x : Fin (k + 1 + d) → ℝ => ∑ b, tauG x b ^ 2 :=
    continuous_finset_sum _ fun b _ => (continuous_apply (Fin.natAdd (k + 1) b)).pow 2
  exact h1.prodMk ((continuous_vOfG d).comp h2)

lemma measurable_canonNG (d : ℕ) : Measurable (canonNG (k := k) d) := by
  refine Measurable.of_eval fun j => ?_
  refine Fin.addCases (fun a => ?_) (fun b => ?_) j
  · simp only [canonNG, Fin.append_left]
    exact (measurable_pi_apply a).comp measurable_fst
  · simp only [canonNG, Fin.append_right]
    split_ifs with hb
    · exact (Real.continuous_sqrt.comp (continuous_const.add
        (continuous_const.mul continuous_snd))).measurable
    · exact measurable_const

/-- **`A4:lemKernel`, canonical rotation**: for every `x ∈ ℝ^{(k+1)+d}` (`d ≥ 1`) one reflection `R`, fixing every
vector supported on the first `k+1` coordinates, sends `x` to `canonNG d (statG x)`. -/
theorem exists_orth_canonNG (hd : 1 ≤ d) (x : Fin (k + 1 + d) → ℝ) :
    ∃ R : Matrix (Fin (k + 1 + d)) (Fin (k + 1 + d)) ℝ, Rᵀ * R = 1 ∧
      (∀ z : Fin (k + 1 + d) → ℝ, (∀ b : Fin d, z (Fin.natAdd (k + 1) b) = 0) → R *ᵥ z = z) ∧
      R *ᵥ x = canonNG d (statG x) := by
  obtain ⟨ℓ, hℓ⟩ : ∃ ℓ : ℝ, ℓ = ∑ b, tauG x b ^ 2 := ⟨_, rfl⟩
  have hℓ0 : 0 ≤ ℓ := by rw [hℓ]; exact Finset.sum_nonneg fun b _ => sq_nonneg _
  obtain ⟨xb, hxb⟩ : ∃ xb : Fin (k + 1 + d) → ℝ,
      xb = Fin.append (0 : Fin (k + 1) → ℝ) (tauG x) := ⟨_, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y : Fin (k + 1 + d) → ℝ,
      y = Fin.append (0 : Fin (k + 1) → ℝ) (fun b : Fin d => if b.val = 0 then √ℓ else 0) := ⟨_, rfl⟩
  obtain ⟨xt, hxt⟩ : ∃ xt : Fin (k + 1 + d) → ℝ,
      xt = Fin.append (tStatG x) (0 : Fin d → ℝ) := ⟨_, rfl⟩
  have hx : x = xt + xb := by
    funext j
    refine Fin.addCases (fun a => ?_) (fun b => ?_) j
    · simp [hxt, hxb, tStatG]
    · simp [hxt, hxb, tauG]
  have hxbxb : xb ⬝ᵥ xb = ℓ := by
    rw [hxb, hℓ, dotProduct, Fin.sum_univ_add]
    simp [tauG, sq]
  have hyy : y ⬝ᵥ y = ℓ := by
    rw [hy, dotProduct, Fin.sum_univ_add]
    simp only [Fin.append_left, Fin.append_right, Pi.zero_apply, mul_zero, Finset.sum_const_zero, zero_add]
    rw [Finset.sum_eq_single (⟨0, by omega⟩ : Fin d)]
    · rw [if_pos (show (⟨0, by omega⟩ : Fin d).val = 0 from rfl)]
      exact Real.mul_self_sqrt hℓ0
    · intro b _ hb
      have hb0 : b.val ≠ 0 := fun h => hb (Fin.ext h)
      rw [if_neg hb0, mul_zero]
    · intro h; exact absurd (Finset.mem_univ _) h
  have hfix : ∀ z : Fin (k + 1 + d) → ℝ, (∀ b : Fin d, z (Fin.natAdd (k + 1) b) = 0) →
      reflMat (xb - y) *ᵥ z = z := by
    intro z hz
    apply reflMat_mulVec_of_dot
    rw [dotProduct, Fin.sum_univ_add]
    simp [hxb, hy, hz]
  refine ⟨reflMat (xb - y), reflMat_orth _, hfix, ?_⟩
  have hxt_fix : reflMat (xb - y) *ᵥ xt = xt := hfix xt fun b => by simp [hxt]
  have hxb_y : reflMat (xb - y) *ᵥ xb = y := reflMat_mulVec_swap xb y (by rw [hxbxb, hyy])
  have hcanon : canonNG d (statG x) = xt + y := by
    funext j
    refine Fin.addCases (fun a => ?_) (fun b => ?_) j
    · simp [canonNG, statG, hxt, hy]
    · simp [canonNG, statG, hxt, hy, ← hℓ, ellG_vOfG hd]
  rw [hcanon, hx, mulVec_add, hxt_fix, hxb_y]

end Coords

/-! ## 3. The `(FG)` objects: columns, rotation, data map, kernel -/

/-- The `(W, V)` part of one row. -/
abbrev RowWV (k : ℕ) := (Fin k → ℝ) × ℝ

section FGObjects

variable {k : ℕ}

lemma continuous_fgWVec (k : ℕ) : Continuous (fgWVec : (Fin k → ℝ) → Fin (k + 1) → ℝ) := by
  show Continuous fun W : Fin k → ℝ => (Fin.cons (1 : ℝ) W : Fin (k + 1) → ℝ)
  exact continuous_const.finCons continuous_id

lemma fgWVec_zero (W : Fin k → ℝ) : fgWVec W 0 = 1 := by simp [fgWVec]

lemma fgWVec_succ (W : Fin k → ℝ) (j : Fin k) : fgWVec W j.succ = W j := by simp [fgWVec]

lemma sum_fgWVec_sq (W : Fin k → ℝ) : ∑ a, fgWVec W a ^ 2 = 1 + ∑ j, W j ^ 2 := by
  rw [Fin.sum_univ_succ, fgWVec_zero]
  simp [fgWVec_succ]

lemma fgWVec_sq_le (W : Fin k → ℝ) (a : Fin (k + 1)) : fgWVec W a ^ 2 ≤ 1 + ∑ j, W j ^ 2 := by
  rw [← sum_fgWVec_sq]
  exact Finset.single_le_sum (f := fun c => fgWVec W c ^ 2) (fun c _ => sq_nonneg _) (Finset.mem_univ a)

lemma fgWVec_sq_le_C1 {C0 : ℝ} (hC0 : 0 ≤ C0) (W : Fin k → ℝ) (hW : ∑ j, W j ^ 2 ≤ C0 ^ 2)
    (a : Fin (k + 1)) : fgWVec W a ^ 2 ≤ fgC1 C0 ^ 2 := by
  have h1 : (1 : ℝ) ≤ fgC1 C0 := le_max_left _ _
  have h2 : C0 ≤ fgC1 C0 := le_max_right _ _
  refine Fin.cases ?_ (fun j => ?_) a
  · rw [fgWVec_zero]; nlinarith
  · rw [fgWVec_succ]
    have hj : W j ^ 2 ≤ C0 ^ 2 := le_trans (Finset.single_le_sum (f := fun i => W i ^ 2)
      (fun i _ => sq_nonneg _) (Finset.mem_univ j)) hW
    nlinarith

lemma Yab_abs_le {C0 : ℝ} {W : Fin k → ℝ} (hW : ∑ j, W j ^ 2 ≤ C0 ^ 2) (a b : Fin (k + 1)) :
    |fgWVec W a * fgWVec W b| ≤ 1 + C0 ^ 2 := by
  have ha := fgWVec_sq_le W a
  have hb := fgWVec_sq_le W b
  rw [abs_mul]
  have h1 : |fgWVec W a| * |fgWVec W b| ≤ (fgWVec W a ^ 2 + fgWVec W b ^ 2) / 2 := by
    nlinarith [sq_nonneg (|fgWVec W a| - |fgWVec W b|), sq_abs (fgWVec W a), sq_abs (fgWVec W b)]
  linarith

/-- Column `a` of `H_W = [1, W]` (a vector in `ℝ^n`). -/
def colW {n : ℕ} (ω : Fin n → RowWV k) (a : Fin (k + 1)) : Fin n → ℝ := fun i => fgWVec (ω i).1 a

/-- The columns indexed by `ℕ` (zero beyond `k`). -/
def colsN {n : ℕ} (ω : Fin n → RowWV k) (r : ℕ) : Fin n → ℝ :=
  if h : r < k + 1 then colW ω ⟨r, h⟩ else 0

/-- The Householder rotation `M(ω)` triangularising `H_W`. -/
def rotM {n : ℕ} (ω : Fin n → RowWV k) : Matrix (Fin n) (Fin n) ℝ := hhMat (colsN ω) (k + 1)

lemma rotM_orth {n : ℕ} (ω : Fin n → RowWV k) : (rotM ω)ᵀ * rotM ω = 1 := hhMat_orth _ _

lemma rotM_col {d : ℕ} (ω : Fin (k + 1 + d) → RowWV k) (a : Fin (k + 1)) (b : Fin d) :
    (rotM ω *ᵥ colW ω a) (Fin.natAdd (k + 1) b) = 0 := by
  have h := hhMat_zero (colsN ω) (k + 1) (by omega) a.val a.isLt (Fin.natAdd (k + 1) b) (by simp)
  have hc : colsN ω a.val = colW ω a := by simp [colsN, a.isLt]
  rw [hc] at h
  exact h

lemma measurable_colsN {n : ℕ} (r : ℕ) : Measurable fun ω : Fin n → RowWV k => colsN ω r := by
  by_cases h : r < k + 1
  · have e : (fun ω : Fin n → RowWV k => colsN ω r) = fun ω => colW ω ⟨r, h⟩ := by
      funext ω; simp [colsN, h]
    rw [e]
    refine Measurable.of_eval fun i => ?_
    exact ((continuous_apply (⟨r, h⟩ : Fin (k + 1))).comp (continuous_fgWVec k)).measurable.comp
      (measurable_pi_apply i).fst
  · have e : (fun ω : Fin n → RowWV k => colsN ω r) = fun _ => 0 := by
      funext ω; simp [colsN, h]
    rw [e]; exact measurable_const

lemma measurable_rotM {n : ℕ} : Measurable fun ω : Fin n → RowWV k => rotM ω :=
  measurable_hhMat (cols := fun ω => colsN ω) measurable_colsN (k + 1)

/-- The `(FG)` data set built from `(W, V)`-rows `ω`, the Gaussian innovations `Z` and the residuals `U`:
row `i` is `(x_i, α + x_iᵀβ + σ U_i)` with `x_i = Bnᵀ (1, W_i) + Lnᵀ Z_i`. -/
def dataFG (tr : TruthSeq) (n : ℕ) {m : ℕ} (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) (ω : Fin n → RowWV k) (Z : Fin n → Fin m → ℝ)
    (U : Fin n → ℝ) : Data n (tr.p n) :=
  fun i => (Bnᵀ *ᵥ fgWVec (ω i).1 + Lnᵀ *ᵥ Z i,
    tr.trueMean n (Bnᵀ *ᵥ fgWVec (ω i).1 + Lnᵀ *ᵥ Z i) + tr.σ n * U i)

lemma continuous_trueMean (tr : TruthSeq) (n : ℕ) : Continuous (tr.trueMean n) := by
  show Continuous fun x : Fin (tr.p n) → ℝ => tr.α n + ∑ j, x j * tr.β n j
  exact continuous_const.add (continuous_finset_sum _ fun j _ => (continuous_apply j).mul continuous_const)

lemma continuous_dataFG (tr : TruthSeq) (n : ℕ) {m : ℕ} (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) :
    Continuous fun q : (Fin n → RowWV k) × (Fin n → Fin m → ℝ) × (Fin n → ℝ) =>
      dataFG tr n Bn Ln q.1 q.2.1 q.2.2 := by
  refine continuous_pi fun i => ?_
  have hx : Continuous fun q : (Fin n → RowWV k) × (Fin n → Fin m → ℝ) × (Fin n → ℝ) =>
      Bnᵀ *ᵥ fgWVec (q.1 i).1 + Lnᵀ *ᵥ q.2.1 i :=
    (continuous_const.matrix_mulVec ((continuous_fgWVec k).comp ((continuous_apply i).comp continuous_fst).fst)).add
      (continuous_const.matrix_mulVec ((continuous_apply i).comp continuous_snd.fst))
  show Continuous fun q : (Fin n → RowWV k) × (Fin n → Fin m → ℝ) × (Fin n → ℝ) =>
    (Bnᵀ *ᵥ fgWVec (q.1 i).1 + Lnᵀ *ᵥ q.2.1 i,
      tr.trueMean n (Bnᵀ *ᵥ fgWVec (q.1 i).1 + Lnᵀ *ᵥ q.2.1 i) + tr.σ n * q.2.2 i)
  exact hx.prodMk (((continuous_trueMean tr n).comp hx).add
    (continuous_const.mul ((continuous_apply i).comp continuous_snd.snd)))

/-- **`A4:lemKernel`, data side**: mixing the rows by `Q` with `Q H_W = H_W` (hence `Q 1 = 1`) is the same as rotating
the Gaussian innovations and the residual vector. -/
theorem rowMix_dataFG (tr : TruthSeq) (n : ℕ) {m : ℕ} (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) (ω : Fin n → RowWV k) {Q : Matrix (Fin n) (Fin n) ℝ}
    (hQ1 : ∀ i, ∑ j, Q i j = 1) (hQW : ∀ a : Fin (k + 1), Q *ᵥ colW ω a = colW ω a)
    (Z : Fin n → Fin m → ℝ) (U : Fin n → ℝ) :
    rowMix Q (dataFG tr n Bn Ln ω Z U) = dataFG tr n Bn Ln ω (rotG Q Z) (Q *ᵥ U) := by
  funext i
  have hw : ∑ j, Q i j • fgWVec (ω j).1 = fgWVec (ω i).1 := by
    funext a
    have h := congrFun (hQW a) i
    rw [Finset.sum_apply]
    simp only [Pi.smul_apply, smul_eq_mul]
    exact h
  have hx : ∑ j, Q i j • (Bnᵀ *ᵥ fgWVec (ω j).1 + Lnᵀ *ᵥ Z j) =
      Bnᵀ *ᵥ fgWVec (ω i).1 + Lnᵀ *ᵥ rotG Q Z i := by
    rw [← hw]
    simp only [rotG, Matrix.mulVec_sum, Matrix.mulVec_smul, smul_add, Finset.sum_add_distrib]
  refine Prod.ext ?_ ?_
  · show ∑ j, Q i j • (Bnᵀ *ᵥ fgWVec (ω j).1 + Lnᵀ *ᵥ Z j) = Bnᵀ *ᵥ fgWVec (ω i).1 + Lnᵀ *ᵥ rotG Q Z i
    exact hx
  · show ∑ j, Q i j * (tr.trueMean n (Bnᵀ *ᵥ fgWVec (ω j).1 + Lnᵀ *ᵥ Z j) + tr.σ n * U j) =
      tr.trueMean n (Bnᵀ *ᵥ fgWVec (ω i).1 + Lnᵀ *ᵥ rotG Q Z i) + tr.σ n * (Q *ᵥ U) i
    have key : tr.α n + ∑ c, (∑ j, Q i j • (Bnᵀ *ᵥ fgWVec (ω j).1 + Lnᵀ *ᵥ Z j)) c * tr.β n c +
        tr.σ n * ∑ j, Q i j * U j =
        ∑ j, Q i j * (tr.α n + ∑ c, (Bnᵀ *ᵥ fgWVec (ω j).1 + Lnᵀ *ᵥ Z j) c * tr.β n c + tr.σ n * U j) :=
      affine_mix Q hQ1 (fun j => Bnᵀ *ᵥ fgWVec (ω j).1 + Lnᵀ *ᵥ Z j) U (tr.α n) (tr.σ n) (tr.β n) i
    rw [hx] at key
    unfold TruthSeq.trueMean
    exact key.symm

end FGObjects

/-! ### Kernels from jointly measurable maps -/

section KerOf

variable {Y Z X : Type*} [MeasurableSpace Y] [MeasurableSpace Z] [MeasurableSpace X]

/-- `y ↦ law of F y z` under `z ~ μ`, as a kernel. -/
def kerOf (μ : Measure Z) [SFinite μ] (F : Y → Z → X) (hF : Measurable (Function.uncurry F)) :
    Kernel Y X where
  toFun y := (μ.map (Prod.mk y)).map (Function.uncurry F)
  measurable' := (Measure.measurable_map _ hF).comp Measurable.map_prodMk_left

lemma kerOf_apply (μ : Measure Z) [SFinite μ] (F : Y → Z → X) (hF : Measurable (Function.uncurry F))
    (y : Y) : kerOf μ F hF y = μ.map (F y) := by
  show (μ.map (Prod.mk y)).map (Function.uncurry F) = μ.map (F y)
  rw [Measure.map_map hF measurable_prodMk_left] <;> rfl

lemma kerOf_isMarkov (μ : Measure Z) [IsProbabilityMeasure μ] (F : Y → Z → X)
    (hF : Measurable (Function.uncurry F)) : IsMarkovKernel (kerOf μ F hF) :=
  ⟨fun y => by
    rw [kerOf_apply]
    infer_instance⟩

end KerOf

section Kernel

variable {k d m : ℕ}

/-- The canonical residual vector `Ũ(ω, t, v) = M(ω)ᵀ (t, √ℓ e₀)`. -/
def canonUG (ω : Fin (k + 1 + d) → RowWV k) (y : TVSpace k) : Fin (k + 1 + d) → ℝ :=
  (rotM ω)ᵀ *ᵥ canonNG d y

lemma measurable_canonUG (ω : Fin (k + 1 + d) → RowWV k) : Measurable (canonUG ω) := by
  show Measurable fun y : TVSpace k => (rotM ω)ᵀ *ᵥ canonNG d y
  exact measurable_mulVec_of measurable_const (measurable_canonNG d)

/-- The map `(t, v), Z ↦ gramHn (data(ω, Z, Ũ(ω, t, v)))`. -/
def fgKerF (tr : TruthSeq) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ) (ω : Fin (k + 1 + d) → RowWV k)
    (y : TVSpace k) (Z : Fin (k + 1 + d) → Fin m → ℝ) :
    Matrix (Fin (tr.p (k + 1 + d) + 2)) (Fin (tr.p (k + 1 + d) + 2)) ℝ :=
  gramHn (dataFG tr (k + 1 + d) Bn Ln ω Z (canonUG ω y))

lemma measurable_fgKerF (tr : TruthSeq) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ) (ω : Fin (k + 1 + d) → RowWV k) :
    Measurable (Function.uncurry (fgKerF tr Bn Ln ω)) := by
  have h1 : Measurable fun p : TVSpace k × (Fin (k + 1 + d) → Fin m → ℝ) =>
      ((ω, (p.2, canonUG ω p.1)) :
        (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) × (Fin (k + 1 + d) → ℝ)) :=
    measurable_const.prodMk (measurable_snd.prodMk ((measurable_canonUG ω).comp measurable_fst))
  exact measurable_gramHn.comp ((continuous_dataFG tr (k + 1 + d) Bn Ln).measurable.comp h1)

/-- **The common kernel of `A4:lemKernel`**: `𝒦(ω, (t, v)) = law of gramHn(data(ω, Z, Ũ(ω, t, v)))`,
`Z` i.i.d. Gaussian innovations. -/
def fgKer (tr : TruthSeq) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ) (ω : Fin (k + 1 + d) → RowWV k) :
    Kernel (TVSpace k) (Matrix (Fin (tr.p (k + 1 + d) + 2)) (Fin (tr.p (k + 1 + d) + 2)) ℝ) :=
  kerOf (Measure.pi fun _ : Fin (k + 1 + d) => stdGaussPi m) (fgKerF tr Bn Ln ω) (measurable_fgKerF tr Bn Ln ω)

instance fgKer_isMarkov (tr : TruthSeq) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ) (ω : Fin (k + 1 + d) → RowWV k) :
    IsMarkovKernel (fgKer tr Bn Ln ω) :=
  kerOf_isMarkov _ _ _

lemma fgKer_apply (tr : TruthSeq) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ) (ω : Fin (k + 1 + d) → RowWV k) (y : TVSpace k) :
    fgKer tr Bn Ln ω y = (Measure.pi fun _ : Fin (k + 1 + d) => stdGaussPi m).map (fgKerF tr Bn Ln ω y) :=
  kerOf_apply _ _ _ y

set_option maxHeartbeats 400000 in
/-- **`A4:lemKernel`, pointwise**: for every `(ω, U)`, the law of `gramHn(data(ω, Z, U))` over the Gaussian
innovations `Z` is `𝒦(ω, statG (M(ω) U))`. -/
theorem slice_eq (tr : TruthSeq) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ) (hd : 1 ≤ d) (ω : Fin (k + 1 + d) → RowWV k)
    (U : Fin (k + 1 + d) → ℝ) {B : Set (Matrix (Fin (tr.p (k + 1 + d) + 2)) (Fin (tr.p (k + 1 + d) + 2)) ℝ)}
    (hB : MeasurableSet B) :
    (Measure.pi fun _ : Fin (k + 1 + d) => stdGaussPi m)
        {Z | gramHn (dataFG tr (k + 1 + d) Bn Ln ω Z U) ∈ B} =
      fgKer tr Bn Ln ω (statG (rotM ω *ᵥ U)) B := by
  obtain ⟨R, hRo, hRfix, hRx⟩ := exists_orth_canonNG hd (rotM ω *ᵥ U)
  obtain ⟨M, hM⟩ : ∃ M, M = rotM ω := ⟨_, rfl⟩
  have hMo : Mᵀ * M = 1 := by rw [hM]; exact rotM_orth ω
  have hMo' : M * Mᵀ = 1 := mulTranspose_eq_one hMo
  obtain ⟨Qm, hQm⟩ : ∃ Qm, Qm = Mᵀ * R * M := ⟨_, rfl⟩
  have hQo : Qmᵀ * Qm = 1 := by
    rw [hQm]
    simp only [transpose_mul, transpose_transpose, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc M Mᵀ (R * M), hMo', Matrix.one_mul, ← Matrix.mul_assoc Rᵀ R M, hRo,
      Matrix.one_mul, hMo]
  have hQW : ∀ a, Qm *ᵥ colW ω a = colW ω a := by
    intro a
    have hsupp : ∀ b : Fin d, (M *ᵥ colW ω a) (Fin.natAdd (k + 1) b) = 0 := by
      intro b; rw [hM]; exact rotM_col ω a b
    rw [hQm, ← mulVec_mulVec, ← mulVec_mulVec, hRfix _ hsupp, mulVec_mulVec, hMo, one_mulVec]
  have hQ1 : ∀ i, ∑ j, Qm i j = 1 := by
    intro i
    have h := congrFun (hQW 0) i
    simpa [colW, fgWVec_zero, mulVec, dotProduct] using h
  have hQU : Qm *ᵥ U = (rotM ω)ᵀ *ᵥ canonNG d (statG (rotM ω *ᵥ U)) := by
    rw [hQm, ← mulVec_mulVec, ← mulVec_mulVec, hM, hRx]
  have hG : Measurable (fgKerF tr Bn Ln ω (statG (rotM ω *ᵥ U))) :=
    (measurable_fgKerF tr Bn Ln ω).of_uncurry_left
  have hpre : {Z | gramHn (dataFG tr (k + 1 + d) Bn Ln ω Z U) ∈ B} =
      rotG Qm ⁻¹' (fgKerF tr Bn Ln ω (statG (rotM ω *ᵥ U)) ⁻¹' B) := by
    ext Z
    show gramHn (dataFG tr (k + 1 + d) Bn Ln ω Z U) ∈ B ↔
      gramHn (dataFG tr (k + 1 + d) Bn Ln ω (rotG Qm Z)
        ((rotM ω)ᵀ *ᵥ canonNG d (statG (rotM ω *ᵥ U)))) ∈ B
    rw [← hQU, ← rowMix_dataFG tr (k + 1 + d) Bn Ln ω hQ1 hQW, gramHn_rowMix hQo hQ1]
  rw [hpre, ← Measure.map_apply (measurable_rotG Qm) (hG hB), gaussMat_map_rotG hQo, fgKer_apply,
    Measure.map_apply hG hB]

end Kernel

/-! ## 4. The data laws in product form -/

section Laws

variable {k m : ℕ}

/-- The covariate row `x = Bnᵀ (1, W) + Lnᵀ z` from `q = ((W, V), (z, e))`. -/
def xOfF {p : ℕ} (Bn : Matrix (Fin (k + 1)) (Fin p) ℝ) (Ln : Matrix (Fin m) (Fin p) ℝ)
    (q : RowWV k × (Fin m → ℝ) × ℝ) : Fin p → ℝ :=
  Bnᵀ *ᵥ fgWVec q.1.1 + Lnᵀ *ᵥ q.2.1

/-- The `(FG)` row `(x, α + xᵀβ + σ(V + a_n e))` (the row map of `FamilyFG`). -/
def rowPF (tr : TruthSeq) (n : ℕ) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) (an : ℝ) (q : RowWV k × (Fin m → ℝ) × ℝ) :
    (Fin (tr.p n) → ℝ) × ℝ :=
  (xOfF Bn Ln q, tr.trueMean n (xOfF Bn Ln q) + tr.σ n * (q.1.2 + an * q.2.2))

/-- The Gaussian-reference row `(x, α + xᵀβ + σ e)`. -/
def rowGF (tr : TruthSeq) (n : ℕ) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) (q : RowWV k × (Fin m → ℝ) × ℝ) : (Fin (tr.p n) → ℝ) × ℝ :=
  (xOfF Bn Ln q, tr.trueMean n (xOfF Bn Ln q) + tr.σ n * q.2.2)

lemma continuous_xOfF {p : ℕ} (Bn : Matrix (Fin (k + 1)) (Fin p) ℝ) (Ln : Matrix (Fin m) (Fin p) ℝ) :
    Continuous (xOfF Bn Ln) := by
  show Continuous fun q : RowWV k × (Fin m → ℝ) × ℝ => Bnᵀ *ᵥ fgWVec q.1.1 + Lnᵀ *ᵥ q.2.1
  exact (continuous_const.matrix_mulVec ((continuous_fgWVec k).comp continuous_fst.fst)).add
    (continuous_const.matrix_mulVec continuous_snd.fst)

lemma measurable_rowPF (tr : TruthSeq) (n : ℕ) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) (an : ℝ) : Measurable (rowPF tr n Bn Ln an) := by
  have hx := continuous_xOfF Bn Ln
  have h : Continuous fun q : RowWV k × (Fin m → ℝ) × ℝ =>
      (xOfF Bn Ln q, tr.trueMean n (xOfF Bn Ln q) + tr.σ n * (q.1.2 + an * q.2.2)) :=
    hx.prodMk (((continuous_trueMean tr n).comp hx).add (continuous_const.mul
      (continuous_fst.snd.add (continuous_const.mul continuous_snd.snd))))
  exact h.measurable

lemma measurable_rowGF (tr : TruthSeq) (n : ℕ) (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) : Measurable (rowGF tr n Bn Ln) := by
  have hx := continuous_xOfF Bn Ln
  have h : Continuous fun q : RowWV k × (Fin m → ℝ) × ℝ =>
      (xOfF Bn Ln q, tr.trueMean n (xOfF Bn Ln q) + tr.σ n * q.2.2) :=
    hx.prodMk (((continuous_trueMean tr n).comp hx).add (continuous_const.mul continuous_snd.snd))
  exact h.measurable

/-- Splitting an i.i.d. array of triples into three independent i.i.d. arrays. -/
theorem pi_split_eq {A B C : Type*} [MeasurableSpace A] [MeasurableSpace B] [MeasurableSpace C] (N : ℕ)
    (μ₁ : Measure A) (μ₂ : Measure B) (μ₃ : Measure C) [IsProbabilityMeasure μ₁] [IsProbabilityMeasure μ₂]
    [IsProbabilityMeasure μ₃] :
    (Measure.pi fun _ : Fin N => μ₁.prod (μ₂.prod μ₃)).map
        (fun r : Fin N → A × B × C => ((fun i => (r i).1), ((fun i => (r i).2.1), (fun i => (r i).2.2)))) =
      (Measure.pi fun _ : Fin N => μ₁).prod
        ((Measure.pi fun _ : Fin N => μ₂).prod (Measure.pi fun _ : Fin N => μ₃)) := by
  have e1 := (measurePreserving_arrowProdEquivProdArrow A (B × C) (Fin N) (fun _ => μ₁)
    (fun _ => μ₂.prod μ₃)).map_eq
  have e2 := (measurePreserving_arrowProdEquivProdArrow B C (Fin N) (fun _ => μ₂) (fun _ => μ₃)).map_eq
  have hf : (fun r : Fin N → A × B × C => ((fun i => (r i).1), ((fun i => (r i).2.1), (fun i => (r i).2.2)))) =
      Prod.map id (MeasurableEquiv.arrowProdEquivProdArrow B C (Fin N)) ∘
        (MeasurableEquiv.arrowProdEquivProdArrow A (B × C) (Fin N)) := by
    funext r; rfl
  rw [hf, ← Measure.map_map (measurable_id.prodMap (MeasurableEquiv.arrowProdEquivProdArrow B C (Fin N)).measurable)
    (MeasurableEquiv.arrowProdEquivProdArrow A (B × C) (Fin N)).measurable, e1,
    ← Measure.map_prod_map _ _ measurable_id (MeasurableEquiv.arrowProdEquivProdArrow B C (Fin N)).measurable,
    Measure.map_id, e2]

lemma measurable_splitArr {A B C : Type*} [MeasurableSpace A] [MeasurableSpace B] [MeasurableSpace C]
    (N : ℕ) : Measurable
      (fun r : Fin N → A × B × C => ((fun i => (r i).1), ((fun i => (r i).2.1), (fun i => (r i).2.2)))) := by
  have h1 : Measurable fun r : Fin N → A × B × C => fun i => (r i).1 :=
    Measurable.of_eval fun i => (measurable_pi_apply (X := fun _ : Fin N => A × B × C) i).fst
  have h2 : Measurable fun r : Fin N → A × B × C => fun i => (r i).2.1 :=
    Measurable.of_eval fun i => (measurable_pi_apply (X := fun _ : Fin N => A × B × C) i).snd.fst
  have h3 : Measurable fun r : Fin N → A × B × C => fun i => (r i).2.2 :=
    Measurable.of_eval fun i => (measurable_pi_apply (X := fun _ : Fin N => A × B × C) i).snd.snd
  exact h1.prodMk (h2.prodMk h3)

/-- The pair `(f(a, b), c)` under `μ ⊗ ν₁ ⊗ ν₂` is `law(f) ⊗ ν₂`. -/
lemma map_pair_indep {A B C D : Type*} [MeasurableSpace A] [MeasurableSpace B] [MeasurableSpace C]
    [MeasurableSpace D] (μ : Measure A) (ν₁ : Measure B) (ν₂ : Measure C) [IsProbabilityMeasure μ]
    [IsProbabilityMeasure ν₁] [IsProbabilityMeasure ν₂] (f : A × B → D) (hf : Measurable f) :
    (μ.prod (ν₁.prod ν₂)).map (fun q => (f (q.1, q.2.1), q.2.2)) =
      ((μ.prod (ν₁.prod ν₂)).map (fun q => f (q.1, q.2.1))).prod ν₂ := by
  have hA : μ.prod (ν₁.prod ν₂) = ((μ.prod ν₁).prod ν₂).map MeasurableEquiv.prodAssoc :=
    Measure.prodAssoc_prod.symm
  have h1 : (fun q : A × B × C => (f (q.1, q.2.1), q.2.2)) ∘ MeasurableEquiv.prodAssoc =
      Prod.map f id := by
    funext q; rfl
  have h2 : (fun q : A × B × C => f (q.1, q.2.1)) ∘ MeasurableEquiv.prodAssoc = f ∘ Prod.fst := by
    funext q; rfl
  have hm2 : Measurable fun q : A × B × C => f (q.1, q.2.1) :=
    hf.comp (measurable_fst.prodMk measurable_snd.fst)
  have hm1 : Measurable fun q : A × B × C => (f (q.1, q.2.1), q.2.2) := hm2.prodMk measurable_snd.snd
  rw [hA, Measure.map_map hm1 MeasurableEquiv.prodAssoc.measurable,
    Measure.map_map hm2 MeasurableEquiv.prodAssoc.measurable, h1, h2,
    ← Measure.map_prod_map _ _ hf measurable_id, Measure.map_id, ← Measure.map_map hf measurable_fst,
    Measure.map_fst_prod, measure_univ, one_smul]

/-- Under `CandidateProjection`, the Gaussian reference row law is the `(FG)` row map with the residual replaced
by `N(0, 1)`. -/
theorem rowLaw_eq_rowGF (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (hCP : CandidateProjection tr Q P) (n : ℕ)
    (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV] (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
    (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ) (an : ℝ)
    (hQ : Q n = (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (rowPF tr n Bn Ln an)) :
    tr.rowLaw n = (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (rowGF tr n Bn Ln) := by
  have hx : Measurable (xOfF (k := k) (m := m) Bn Ln) := (continuous_xOfF Bn Ln).measurable
  have hrowP := measurable_rowPF tr n Bn Ln an
  have hPx : tr.Px n = (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (xOfF Bn Ln) := by
    rw [← hCP.Px_eq n, hQ, Measure.map_map measurable_fst hrowP] <;> rfl
  have hN : gaussianReal 0 (tr.σ n ^ 2).toNNReal = (gaussianReal 0 1).map (fun u => tr.σ n * u) := by
    rw [gaussianReal_map_const_mul, mul_zero]
    congr 1
    ext
    simp [Real.coe_toNNReal _ (sq_nonneg (tr.σ n))]
  have hf' : Measurable fun p : RowWV k × (Fin m → ℝ) => Bnᵀ *ᵥ fgWVec p.1.1 + Lnᵀ *ᵥ p.2 :=
    ((continuous_const.matrix_mulVec ((continuous_fgWVec k).comp continuous_fst.fst)).add
      (continuous_const.matrix_mulVec continuous_snd)).measurable
  have hind : (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (fun q => (xOfF Bn Ln q, q.2.2)) =
      ((μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (xOfF Bn Ln)).prod (gaussianReal 0 1) :=
    map_pair_indep μWV (stdGaussPi m) (gaussianReal 0 1)
      (fun p : RowWV k × (Fin m → ℝ) => Bnᵀ *ᵥ fgWVec p.1.1 + Lnᵀ *ᵥ p.2) hf'
  have hψ : Measurable fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, tr.trueMean n z.1 + z.2) :=
    (continuous_fst.prodMk (((continuous_trueMean tr n).comp continuous_fst).add continuous_snd)).measurable
  have hxe : Measurable fun q : RowWV k × (Fin m → ℝ) × ℝ => (xOfF Bn Ln q, q.2.2) :=
    hx.prodMk measurable_snd.snd
  have hσ : Measurable fun u : ℝ => tr.σ n * u := measurable_const_mul _
  unfold TruthSeq.rowLaw
  rw [hPx, hN]
  rw [show ((μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (xOfF Bn Ln)).prod
        ((gaussianReal 0 1).map fun u => tr.σ n * u) =
      (((μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (xOfF Bn Ln)).map id).prod
        ((gaussianReal 0 1).map fun u => tr.σ n * u) by rw [Measure.map_id],
    Measure.map_prod_map _ _ measurable_id hσ, ← hind, Measure.map_map (measurable_id.prodMap hσ) hxe,
    Measure.map_map hψ ((measurable_id.prodMap hσ).comp hxe)] <;> rfl

end Laws

/-! ## 5. The conditional law `p_W` of `(t, v)` given `(W, V)` -/

section PW

variable {k d : ℕ}

/-- `(t, v)` of the data residual `U = V + a_n e`, as a function of `(ω, e)`. -/
def tvPF (an : ℝ) (ω : Fin (k + 1 + d) → RowWV k) (e : Fin (k + 1 + d) → ℝ) : TVSpace k :=
  statG (rotM ω *ᵥ fun i => (ω i).2 + an * e i)

lemma measurable_tvPF (an : ℝ) : Measurable (Function.uncurry (tvPF (k := k) (d := d) an)) := by
  have hV : Measurable fun q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → ℝ) =>
      fun i => (q.1 i).2 + an * q.2 i := by
    refine Measurable.of_eval fun i => ?_
    exact ((measurable_pi_apply i).comp measurable_fst).snd.add
      (measurable_const.mul ((measurable_pi_apply i).comp measurable_snd))
  exact continuous_statG.measurable.comp (measurable_mulVec_of (measurable_rotM.comp measurable_fst) hV)

/-- **`p_W`**: the conditional law of `(t, v)` given `ω = (W, V)` under the data. -/
def pWKer (k d : ℕ) (an : ℝ) : Kernel (Fin (k + 1 + d) → RowWV k) (TVSpace k) :=
  kerOf (stdGaussPi (k + 1 + d)) (tvPF an) (measurable_tvPF an)

instance pWKer_isMarkov (k d : ℕ) (an : ℝ) : IsMarkovKernel (pWKer k d an) := kerOf_isMarkov _ _ _

lemma pWKer_apply (an : ℝ) (ω : Fin (k + 1 + d) → RowWV k) :
    pWKer k d an ω = (stdGaussPi (k + 1 + d)).map (tvPF an ω) := kerOf_apply _ _ _ ω

lemma measurable_tvPF_slice (an : ℝ) (ω : Fin (k + 1 + d) → RowWV k) : Measurable (tvPF an ω) :=
  (measurable_tvPF (k := k) (d := d) an).of_uncurry_left

/-- The Gaussian-reference law of `(t, v)`: density `φ_{k+1}(t) √(2d) f_d(d + √(2d) v)`. -/
def refLaw (k d : ℕ) : Measure (TVSpace k) :=
  volume.withDensity (fun y => ENNReal.ofReal (refDensTV (k + 1) d y))

end PW

/-! ## 6. Step 3 (law under `G_n`): `dens_G` -/

section RefLaw

variable {k d : ℕ}

/-- **Law of `(t, v)` under `G_n`**: for every orthogonal `M`, `statG (M g)`, `g ~ N(0, I_n)`, has the density
`refDensTV (k+1) d` (`d ≥ 3`). -/
theorem refLaw_eq (hd : 3 ≤ d) (M : Matrix (Fin (k + 1 + d)) (Fin (k + 1 + d)) ℝ) (hM : Mᵀ * M = 1) :
    (stdGaussPi (k + 1 + d)).map (fun g => statG (M *ᵥ g)) = refLaw k d := by
  have hd1 : 1 ≤ d := by omega
  have hc := sqrt2d_pos hd1
  have hv : Measurable fun τ : Fin d → ℝ => ((∑ j, τ j ^ 2) - (d : ℝ)) / √(2 * (d : ℝ)) :=
    (((continuous_finset_sum _ fun j _ => (continuous_apply j).pow 2).sub continuous_const).div_const
      _).measurable
  have hMm : Measurable fun g : Fin (k + 1 + d) → ℝ => M *ᵥ g := measurable_mulVec_of measurable_const measurable_id
  have hstat : (fun g : Fin (k + 1 + d) → ℝ => statG (M *ᵥ g)) =
      (Prod.map id (fun τ : Fin d → ℝ => ((∑ j, τ j ^ 2) - (d : ℝ)) / √(2 * (d : ℝ)))) ∘
        (splitFin (k + 1) d ∘ (fun g => M *ᵥ g)) := by
    funext g; rfl
  have hφ : Measurable fun e : Fin (k + 1) → ℝ => ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (e i)) :=
    (Finset.measurable_prod _ fun i _ => (measurable_gaussianPDFReal 0 1).comp (measurable_pi_apply i)).ennreal_ofReal
  have hχ : Measurable fun v : ℝ => ENNReal.ofReal (√(2 * (d : ℝ)) * chiSqPdf d ((d : ℝ) + √(2 * (d : ℝ)) * v)) :=
    (measurable_const.mul ((chiSqPdf_measurable d).comp
      (measurable_const.add (measurable_const.mul measurable_id)))).ennreal_ofReal
  rw [hstat, ← Measure.map_map (measurable_id.prodMap hv) ((measurable_splitFin _ _).comp hMm),
    ← Measure.map_map (measurable_splitFin _ _) hMm, stdGaussPi_map_orth hM, stdGaussPi_map_splitFin,
    ← Measure.map_prod_map _ _ measurable_id hv, Measure.map_id, map_sqNorm_affine_eq d hd1 (d : ℝ) hc,
    LX.stdGaussPi_eq_withDensity, prod_withDensity hφ hχ, ← Measure.volume_eq_prod]
  unfold refLaw
  congr 1
  funext y
  rw [← ENNReal.ofReal_mul (Finset.prod_nonneg fun i _ => gaussianPDFReal_nonneg 0 1 (y.1 i))]
  congr 1
  unfold refDensTV gaussPDFPi
  rw [LX.prod_gaussPDF, chiSqPDFReal_eq d hd]
  have e : y.1 ⬝ᵥ y.1 = ∑ a, y.1 a ^ 2 := by simp [dotProduct, sq]
  rw [e]

lemma refLaw_isProb (hd : 3 ≤ d) : IsProbabilityMeasure (refLaw k d) := by
  rw [← refLaw_eq hd (1 : Matrix (Fin (k + 1 + d)) (Fin (k + 1 + d)) ℝ) (by simp)]
  infer_instance

end RefLaw

/-! ## 7. Steps 1 and 3: the representations `repr_P`, `repr_G` -/

section Repr

variable {k d m : ℕ}

/-- **`A4:lemKernel`, data side, integrated**: `P_n^H(B) = E ∫ 𝒦(ω, ·; B) dp_W(ω)`. -/
theorem repr_P_eq (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (hCP : CandidateProjection tr Q P) (hd : 1 ≤ d)
    (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV]
    (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ) (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ)
    (an : ℝ)
    (hQ : Q (k + 1 + d) =
      (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (rowPF tr (k + 1 + d) Bn Ln an))
    (B : Set (Matrix (Fin (tr.p (k + 1 + d) + 2)) (Fin (tr.p (k + 1 + d) + 2)) ℝ)) (hB : MeasurableSet B) :
    (P (k + 1 + d)).map gramHn B =
      ∫⁻ ω, ∫⁻ y, fgKer tr Bn Ln ω y B ∂(pWKer k d an ω) ∂(Measure.pi fun _ : Fin (k + 1 + d) => μWV) := by
  have hrow := measurable_rowPF tr (k + 1 + d) Bn Ln an
  have hrows : Measurable fun r : Fin (k + 1 + d) → RowWV k × (Fin m → ℝ) × ℝ =>
      fun i => rowPF tr (k + 1 + d) Bn Ln an (r i) :=
    Measurable.of_eval fun i => hrow.comp (measurable_pi_apply i)
  have hFm : Measurable fun q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) ×
      (Fin (k + 1 + d) → ℝ) =>
      gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 (fun i => (q.1 i).2 + an * q.2.2 i)) := by
    have h1 : Measurable fun q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) ×
        (Fin (k + 1 + d) → ℝ) => (q.1, (q.2.1, fun i => (q.1 i).2 + an * q.2.2 i)) :=
      measurable_fst.prodMk (measurable_snd.fst.prodMk (Measurable.of_eval fun i =>
        ((measurable_pi_apply i).comp measurable_fst).snd.add
          (measurable_const.mul ((measurable_pi_apply i).comp measurable_snd.snd))))
    exact measurable_gramHn.comp ((continuous_dataFG tr (k + 1 + d) Bn Ln).measurable.comp h1)
  have hS : MeasurableSet {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) ×
      (Fin (k + 1 + d) → ℝ) |
      gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 (fun i => (q.1 i).2 + an * q.2.2 i)) ∈ B} := hFm hB
  have hsplit := pi_split_eq (k + 1 + d) μWV (stdGaussPi m) (gaussianReal 0 1)
  have h1 : (P (k + 1 + d)).map gramHn B =
      ((Measure.pi fun _ : Fin (k + 1 + d) => μWV).prod
        ((Measure.pi fun _ : Fin (k + 1 + d) => stdGaussPi m).prod (stdGaussPi (k + 1 + d))))
        {q | gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 (fun i => (q.1 i).2 + an * q.2.2 i)) ∈ B} := by
    calc (P (k + 1 + d)).map gramHn B
        = ((Measure.pi fun _ : Fin (k + 1 + d) => μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map
            (fun r i => rowPF tr (k + 1 + d) Bn Ln an (r i))).map gramHn B := by
          rw [hCP.law (k + 1 + d), hQ,
            Measure.pi_map_pi (μ := fun _ : Fin (k + 1 + d) => μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1)))
              (fun _ => hrow.aemeasurable)]
      _ = (Measure.pi fun _ : Fin (k + 1 + d) => μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1)))
            ((fun r => ((fun i => (r i).1), ((fun i => (r i).2.1), (fun i => (r i).2.2)))) ⁻¹'
              {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) × (Fin (k + 1 + d) → ℝ) |
                gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 (fun i => (q.1 i).2 + an * q.2.2 i)) ∈ B}) := by
          rw [Measure.map_apply measurable_gramHn hB, Measure.map_apply hrows (measurable_gramHn hB)] <;> rfl
      _ = _ := by
          rw [← Measure.map_apply (measurable_splitArr _) hS, hsplit] <;> rfl
  rw [h1, Measure.prod_apply hS]
  refine lintegral_congr fun ω => ?_
  rw [Measure.prod_apply_symm (measurable_prodMk_left hS), pWKer_apply,
    lintegral_map ((fgKer tr Bn Ln ω).measurable_coe hB) (measurable_tvPF_slice an ω)]
  refine lintegral_congr fun e => ?_
  exact slice_eq tr Bn Ln hd ω (fun i => (ω i).2 + an * e i) hB

/-- **`A4:lemKernel`, reference side, integrated**: `G_n^H(B) = E ∫ 𝒦(ω, ·; B) dg` with `g` the law of `(t, v)`
under `G_n` (the same for every `ω`). -/
theorem repr_G_eq (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (hCP : CandidateProjection tr Q P) (hd : 3 ≤ d)
    (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV]
    (Bn : Matrix (Fin (k + 1)) (Fin (tr.p (k + 1 + d))) ℝ) (Ln : Matrix (Fin m) (Fin (tr.p (k + 1 + d))) ℝ)
    (an : ℝ)
    (hQ : Q (k + 1 + d) =
      (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (rowPF tr (k + 1 + d) Bn Ln an))
    (B : Set (Matrix (Fin (tr.p (k + 1 + d) + 2)) (Fin (tr.p (k + 1 + d) + 2)) ℝ)) (hB : MeasurableSet B) :
    (tr.iidLaw (k + 1 + d)).map gramHn B =
      ∫⁻ ω, ∫⁻ y, fgKer tr Bn Ln ω y B ∂(refLaw k d) ∂(Measure.pi fun _ : Fin (k + 1 + d) => μWV) := by
  have hd1 : 1 ≤ d := by omega
  have hrow := measurable_rowGF tr (k + 1 + d) Bn Ln
  have hrows : Measurable fun r : Fin (k + 1 + d) → RowWV k × (Fin m → ℝ) × ℝ =>
      fun i => rowGF tr (k + 1 + d) Bn Ln (r i) :=
    Measurable.of_eval fun i => hrow.comp (measurable_pi_apply i)
  have hFm : Measurable fun q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) ×
      (Fin (k + 1 + d) → ℝ) => gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 q.2.2) :=
    measurable_gramHn.comp (continuous_dataFG tr (k + 1 + d) Bn Ln).measurable
  have hS : MeasurableSet {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) ×
      (Fin (k + 1 + d) → ℝ) | gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 q.2.2) ∈ B} := hFm hB
  have hsplit := pi_split_eq (k + 1 + d) μWV (stdGaussPi m) (gaussianReal 0 1)
  have hrowLaw := rowLaw_eq_rowGF tr Q P hCP (k + 1 + d) μWV Bn Ln an hQ
  have h1 : (tr.iidLaw (k + 1 + d)).map gramHn B =
      ((Measure.pi fun _ : Fin (k + 1 + d) => μWV).prod
        ((Measure.pi fun _ : Fin (k + 1 + d) => stdGaussPi m).prod (stdGaussPi (k + 1 + d))))
        {q | gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 q.2.2) ∈ B} := by
    calc (tr.iidLaw (k + 1 + d)).map gramHn B
        = ((Measure.pi fun _ : Fin (k + 1 + d) => μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map
            (fun r i => rowGF tr (k + 1 + d) Bn Ln (r i))).map gramHn B := by
          unfold TruthSeq.iidLaw
          rw [hrowLaw,
            Measure.pi_map_pi (μ := fun _ : Fin (k + 1 + d) => μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1)))
              (fun _ => hrow.aemeasurable)]
      _ = (Measure.pi fun _ : Fin (k + 1 + d) => μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1)))
            ((fun r => ((fun i => (r i).1), ((fun i => (r i).2.1), (fun i => (r i).2.2)))) ⁻¹'
              {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → Fin m → ℝ) × (Fin (k + 1 + d) → ℝ) |
                gramHn (dataFG tr (k + 1 + d) Bn Ln q.1 q.2.1 q.2.2) ∈ B}) := by
          rw [Measure.map_apply measurable_gramHn hB, Measure.map_apply hrows (measurable_gramHn hB)] <;> rfl
      _ = _ := by
          rw [← Measure.map_apply (measurable_splitArr _) hS, hsplit] <;> rfl
  rw [h1, Measure.prod_apply hS]
  refine lintegral_congr fun ω => ?_
  have hlaw := refLaw_eq hd (rotM ω) (rotM_orth ω)
  have hstat : Measurable fun g : Fin (k + 1 + d) → ℝ => statG (rotM ω *ᵥ g) :=
    continuous_statG.measurable.comp (measurable_mulVec_of measurable_const measurable_id)
  rw [Measure.prod_apply_symm (measurable_prodMk_left hS), ← hlaw,
    lintegral_map ((fgKer tr Bn Ln ω).measurable_coe hB) hstat]
  refine lintegral_congr fun g => ?_
  exact slice_eq tr Bn Ln hd1 ω g hB

end Repr

/-! ## 8. Step 2 (`A4:lemDens`): `dens_P` -/

section Dens

/-- The shifted, scaled Gaussian `c + a g`, `g ~ N(0, I_r)`, has Lebesgue density `≤ (2π a²)^{-r/2}`. -/
theorem gauss_shift_le (r : ℕ) (c : Fin r → ℝ) {a : ℝ} (ha : 0 < a) (A : Set (Fin r → ℝ))
    (hA : MeasurableSet A) :
    (stdGaussPi r).map (fun g => c + a • g) A ≤
      ENNReal.ofReal ((2 * π * a ^ 2) ^ (-(r : ℝ) / 2)) * volume A := by
  have hf : Measurable fun g : Fin r → ℝ => c + a • g :=
    (continuous_const.fun_add (continuous_const_smul a)).measurable
  have hden : ∀ x : Fin r → ℝ, ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (x i)) ≤
      ENNReal.ofReal ((2 * π) ^ (-(r : ℝ) / 2)) := by
    intro x
    apply ENNReal.ofReal_le_ofReal
    rw [LX.prod_gaussPDF]
    have h1 : Real.exp (-(x ⬝ᵥ x) / 2) ≤ 1 :=
      Real.exp_le_one_iff.2 (by have := dotProduct_self_nonneg' x; linarith)
    calc (2 * π) ^ (-(r : ℝ) / 2) * Real.exp (-(x ⬝ᵥ x) / 2) ≤ (2 * π) ^ (-(r : ℝ) / 2) * 1 :=
          mul_le_mul_of_nonneg_left h1 (by positivity)
      _ = _ := mul_one _
  have hpre : volume ((fun g : Fin r → ℝ => c + a • g) ⁻¹' A) = ENNReal.ofReal (|(a ^ r)⁻¹|) * volume A := by
    have e : (fun g : Fin r → ℝ => c + a • g) ⁻¹' A = (fun g => a • g) ⁻¹' ((fun g => c + g) ⁻¹' A) := rfl
    rw [e, Measure.addHaar_preimage_smul volume ha.ne', Module.finrank_fin_fun, measure_preimage_add]
  rw [Measure.map_apply hf hA, LX.stdGaussPi_eq_withDensity, withDensity_apply _ (hf hA)]
  calc ∫⁻ x in (fun g : Fin r → ℝ => c + a • g) ⁻¹' A, ENNReal.ofReal (∏ i, gaussianPDFReal 0 1 (x i))
      ≤ ∫⁻ x in (fun g : Fin r → ℝ => c + a • g) ⁻¹' A, ENNReal.ofReal ((2 * π) ^ (-(r : ℝ) / 2)) :=
        setLIntegral_mono' (hf hA) fun x _ => hden x
    _ = ENNReal.ofReal ((2 * π) ^ (-(r : ℝ) / 2)) * (ENNReal.ofReal (|(a ^ r)⁻¹|) * volume A) := by
        rw [setLIntegral_const, hpre]
    _ = ENNReal.ofReal ((2 * π * a ^ 2) ^ (-(r : ℝ) / 2)) * volume A := by
        have h2π : (0 : ℝ) ≤ 2 * π := by positivity
        rw [← mul_assoc, ← ENNReal.ofReal_mul (Real.rpow_nonneg h2π (-(r : ℝ) / 2))]
        congr 2
        rw [abs_of_pos (inv_pos.2 (pow_pos ha r)), Real.mul_rpow h2π (sq_nonneg a)]
        congr 1
        rw [← Real.rpow_natCast a r, ← Real.rpow_neg ha.le, ← Real.rpow_natCast a 2, ← Real.rpow_mul ha.le]
        congr 1
        push_cast
        ring

/-- **`A4:lemDens`, the `v` factor**: for `d = 1 + d'` (`d' ≥ 4`) and `a > 0`, the law of
`v = (‖τ_c + a τ‖² - d)/√(2d)`, `τ ~ N(0, I_d)`, has Lebesgue density `≤ √(2d) a^{-2} e^{1/2}/√(d-1)`.
Route: one reflection sends `τ_c` to `‖τ_c‖ e₀`; then `ℓ = (ρ + a g₀)² + a² χ²_{d'}` with `χ²_{d'}` independent
of `g₀` and of density `≤ e^{1/2}/√d'` (`(A4.3)`). -/
theorem vpart_le {d' : ℕ} (hd' : 4 ≤ d') (τc : Fin (1 + d') → ℝ) {a : ℝ} (ha : 0 < a)
    (A : Set ℝ) (hA : MeasurableSet A) :
    (stdGaussPi (1 + d')).map (fun τ => vOfG (1 + d') (∑ b, (τc b + a * τ b) ^ 2)) A ≤
      ENNReal.ofReal (√(2 * ((1 + d' : ℕ) : ℝ)) * (a ^ 2)⁻¹ * Real.exp (1 / 2) / √(d' : ℝ)) * volume A := by
  have hd1 : 1 ≤ d' := by omega
  have hD := sqrt2d_pos (d := 1 + d') (by omega)
  -- the reflection aligning `τ_c` with `e₀`
  obtain ⟨ρ, hρ⟩ : ∃ ρ : ℝ, ρ = √(τc ⬝ᵥ τc) := ⟨_, rfl⟩
  obtain ⟨e0, he0⟩ : ∃ e0 : Fin (1 + d') → ℝ, e0 = Pi.single (Fin.castAdd d' (0 : Fin 1)) 1 := ⟨_, rfl⟩
  have he0e0 : e0 ⬝ᵥ e0 = 1 := by rw [he0, single_dotProduct, Pi.single_eq_same, one_mul]
  have hρe : (ρ • e0) ⬝ᵥ (ρ • e0) = τc ⬝ᵥ τc := by
    rw [smul_dotProduct, dotProduct_smul, he0e0, smul_eq_mul, smul_eq_mul, mul_one, hρ,
      Real.mul_self_sqrt (dotProduct_self_nonneg' τc)]
  obtain ⟨R, hR⟩ : ∃ R : Matrix (Fin (1 + d')) (Fin (1 + d')) ℝ, R = reflMat (τc - ρ • e0) := ⟨_, rfl⟩
  have hRo : Rᵀ * R = 1 := by rw [hR]; exact reflMat_orth _
  have hRc : R *ᵥ τc = ρ • e0 := by rw [hR]; exact reflMat_mulVec_swap τc (ρ • e0) hρe.symm
  have hkey : ∀ τ : Fin (1 + d') → ℝ, ∑ b, (τc b + a * τ b) ^ 2 =
      (ρ + a * (R *ᵥ τ) (Fin.castAdd d' 0)) ^ 2 + a ^ 2 * ∑ j : Fin d', (R *ᵥ τ) (Fin.natAdd 1 j) ^ 2 := by
    intro τ
    have h1 : ∑ b, (τc b + a * τ b) ^ 2 = (R *ᵥ (τc + a • τ)) ⬝ᵥ (R *ᵥ (τc + a • τ)) := by
      rw [dotProduct_mulVec_mulVec_self hRo]; simp [dotProduct, sq]
    have h2 : R *ᵥ (τc + a • τ) = ρ • e0 + a • (R *ᵥ τ) := by rw [mulVec_add, mulVec_smul, hRc]
    have hi0 : (ρ • e0 + a • (R *ᵥ τ)) (Fin.castAdd d' 0) = ρ + a * (R *ᵥ τ) (Fin.castAdd d' 0) := by
      rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, he0, Pi.single_eq_same, smul_eq_mul, smul_eq_mul, mul_one]
    have hj : ∀ j : Fin d', (ρ • e0 + a • (R *ᵥ τ)) (Fin.natAdd 1 j) = a * (R *ᵥ τ) (Fin.natAdd 1 j) := by
      intro j
      have hne : Fin.natAdd 1 j ≠ Fin.castAdd d' (0 : Fin 1) := by
        intro h
        have h' := congrArg Fin.val h
        simp only [Fin.val_natAdd, Fin.val_castAdd, Fin.val_eq_zero] at h'
        omega
      rw [Pi.add_apply, Pi.smul_apply, Pi.smul_apply, he0, Pi.single_eq_of_ne hne, smul_eq_mul, smul_eq_mul,
        mul_zero, zero_add]
    rw [h1, h2, dotProduct, Fin.sum_univ_add, Fin.sum_univ_one, Finset.mul_sum, hi0]
    simp only [hj]
    congr 1
    · ring
    · exact Finset.sum_congr rfl fun j _ => by ring
  -- the law of `v` as an image of `N(0, I_1) ⊗ N(0, I_{d'})`
  have hG : Measurable fun p : (Fin 1 → ℝ) × (Fin d' → ℝ) =>
      vOfG (1 + d') ((ρ + a * p.1 0) ^ 2 + a ^ 2 * ∑ j, p.2 j ^ 2) := by
    have : Continuous fun p : (Fin 1 → ℝ) × (Fin d' → ℝ) =>
        vOfG (1 + d') ((ρ + a * p.1 0) ^ 2 + a ^ 2 * ∑ j, p.2 j ^ 2) :=
      (continuous_vOfG _).comp (((continuous_const.add (continuous_const.mul
        ((continuous_apply 0).comp continuous_fst))).pow 2).add
        (continuous_const.mul (continuous_finset_sum _ fun j _ => ((continuous_apply j).comp continuous_snd).pow 2)))
    exact this.measurable
  have hRm : Measurable fun τ : Fin (1 + d') → ℝ => R *ᵥ τ := measurable_mulVec_of measurable_const measurable_id
  have hF : (fun τ : Fin (1 + d') → ℝ => vOfG (1 + d') (∑ b, (τc b + a * τ b) ^ 2)) =
      (fun p : (Fin 1 → ℝ) × (Fin d' → ℝ) => vOfG (1 + d') ((ρ + a * p.1 0) ^ 2 + a ^ 2 * ∑ j, p.2 j ^ 2)) ∘
        (splitFin 1 d' ∘ (fun τ => R *ᵥ τ)) := by
    funext τ
    show vOfG (1 + d') (∑ b, (τc b + a * τ b) ^ 2) =
      vOfG (1 + d') ((ρ + a * (R *ᵥ τ) (Fin.castAdd d' 0)) ^ 2 + a ^ 2 * ∑ j, (R *ᵥ τ) (Fin.natAdd 1 j) ^ 2)
    rw [hkey τ]
  rw [hF, ← Measure.map_map hG ((measurable_splitFin 1 d').comp hRm),
    ← Measure.map_map (measurable_splitFin 1 d') hRm, stdGaussPi_map_orth hRo, stdGaussPi_map_splitFin,
    Measure.map_apply hG hA, Measure.prod_apply (hG hA)]
  -- the slices
  obtain ⟨κ, hκdef⟩ : ∃ κ : ℝ, κ = a ^ 2 / √(2 * ((1 + d' : ℕ) : ℝ)) := ⟨_, rfl⟩
  have hκ : 0 < κ := by rw [hκdef]; positivity
  have hchi : ∀ s, chiSqPdf d' s ≤ Real.exp (1 / 2) / √(d' : ℝ) := fun s => by
    rw [← chiSqPDFReal_eq d' (by omega) s]
    exact chiSq_sup_le gammaA42_holds hd' s
  have hslice : ∀ p1 : Fin 1 → ℝ,
      stdGaussPi d' (Prod.mk p1 ⁻¹' ((fun p : (Fin 1 → ℝ) × (Fin d' → ℝ) =>
        vOfG (1 + d') ((ρ + a * p.1 0) ^ 2 + a ^ 2 * ∑ j, p.2 j ^ 2)) ⁻¹' A)) ≤
        ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ) * κ⁻¹) * volume A := by
    intro p1
    obtain ⟨β, hβ⟩ : ∃ β : ℝ, β = ((ρ + a * p1 0) ^ 2 - ((1 + d' : ℕ) : ℝ)) / √(2 * ((1 + d' : ℕ) : ℝ)) :=
      ⟨_, rfl⟩
    have hfun : ∀ s : ℝ, vOfG (1 + d') ((ρ + a * p1 0) ^ 2 + a ^ 2 * s) = β + κ * s := by
      intro s; rw [hβ, hκdef]; unfold vOfG; ring
    have hSm : MeasurableSet ((fun s : ℝ => β + κ * s) ⁻¹' A) :=
      (measurable_const.add (measurable_const.mul measurable_id)) hA
    have hset : Prod.mk p1 ⁻¹' ((fun p : (Fin 1 → ℝ) × (Fin d' → ℝ) =>
        vOfG (1 + d') ((ρ + a * p.1 0) ^ 2 + a ^ 2 * ∑ j, p.2 j ^ 2)) ⁻¹' A) =
        (fun w : Fin d' → ℝ => ∑ j, w j ^ 2) ⁻¹' ((fun s : ℝ => β + κ * s) ⁻¹' A) := by
      ext w
      show vOfG (1 + d') ((ρ + a * p1 0) ^ 2 + a ^ 2 * ∑ j, w j ^ 2) ∈ A ↔ β + κ * ∑ j, w j ^ 2 ∈ A
      rw [hfun]
    have hsq : Measurable fun w : Fin d' → ℝ => ∑ j, w j ^ 2 :=
      (continuous_finset_sum _ fun j _ => (continuous_apply j).pow 2).measurable
    rw [hset, ← Measure.map_apply hsq hSm, stdGaussPi_map_sqNorm_eq_withDensity d' hd1, withDensity_apply _ hSm]
    calc ∫⁻ s in (fun s : ℝ => β + κ * s) ⁻¹' A, ENNReal.ofReal (chiSqPdf d' s)
        ≤ ∫⁻ s in (fun s : ℝ => β + κ * s) ⁻¹' A, ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ)) :=
          setLIntegral_mono' hSm fun s _ => ENNReal.ofReal_le_ofReal (hchi s)
      _ = ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ)) * volume ((fun s : ℝ => β + κ * s) ⁻¹' A) :=
          setLIntegral_const _ _
      _ = ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ)) * (ENNReal.ofReal (|κ⁻¹|) * volume A) := by
          congr 1
          have e : (fun s : ℝ => β + κ * s) ⁻¹' A = (fun s => κ * s) ⁻¹' ((fun s => β + s) ⁻¹' A) := rfl
          rw [e, Real.volume_preimage_mul_left hκ.ne', measure_preimage_add]
      _ = ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ) * κ⁻¹) * volume A := by
          rw [abs_of_pos (inv_pos.2 hκ), ← mul_assoc,
            ← ENNReal.ofReal_mul (div_nonneg (Real.exp_pos _).le (Real.sqrt_nonneg _))]
  calc ∫⁻ p1, stdGaussPi d' (Prod.mk p1 ⁻¹' ((fun p : (Fin 1 → ℝ) × (Fin d' → ℝ) =>
          vOfG (1 + d') ((ρ + a * p.1 0) ^ 2 + a ^ 2 * ∑ j, p.2 j ^ 2)) ⁻¹' A)) ∂(stdGaussPi 1)
      ≤ ∫⁻ _, ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ) * κ⁻¹) * volume A ∂(stdGaussPi 1) :=
        lintegral_mono hslice
    _ = ENNReal.ofReal (Real.exp (1 / 2) / √(d' : ℝ) * κ⁻¹) * volume A := by
        rw [lintegral_const, measure_univ, mul_one]
    _ = ENNReal.ofReal (√(2 * ((1 + d' : ℕ) : ℝ)) * (a ^ 2)⁻¹ * Real.exp (1 / 2) / √(d' : ℝ)) * volume A := by
        rw [hκdef, inv_div]
        congr 2
        ring

/-- `p_W(ω)` is the product of the shifted Gaussian law of `t` and the law of `v`. -/
theorem pW_eq_prod {k d : ℕ} (an : ℝ) (ω : Fin (k + 1 + d) → RowWV k) :
    pWKer k d an ω =
      ((stdGaussPi (k + 1)).map fun t => tStatG (rotM ω *ᵥ fun i => (ω i).2) + an • t).prod
        ((stdGaussPi d).map fun τ =>
          vOfG d (∑ b, (tauG (rotM ω *ᵥ fun i => (ω i).2) b + an * τ b) ^ 2)) := by
  obtain ⟨c, hc⟩ : ∃ c, c = rotM ω *ᵥ fun i => (ω i).2 := ⟨_, rfl⟩
  rw [← hc, pWKer_apply]
  have hM := rotM_orth ω
  have hRm : Measurable fun e : Fin (k + 1 + d) → ℝ => rotM ω *ᵥ e :=
    measurable_mulVec_of measurable_const measurable_id
  have hcg : Measurable fun g : Fin (k + 1 + d) → ℝ => c + an • g :=
    (continuous_const.fun_add (continuous_const_smul an)).measurable
  have hst : Measurable fun g : Fin (k + 1 + d) → ℝ => statG (c + an • g) :=
    continuous_statG.measurable.comp hcg
  have e1 : tvPF an ω = (fun g => statG (c + an • g)) ∘ (fun e => rotM ω *ᵥ e) := by
    funext e
    show statG (rotM ω *ᵥ fun i => (ω i).2 + an * e i) = statG (c + an • (rotM ω *ᵥ e))
    have : (fun i => (ω i).2 + an * e i) = (fun i => (ω i).2) + an • e := by funext i; rfl
    rw [this, mulVec_add, mulVec_smul, hc]
  have hf₁ : Measurable fun t : Fin (k + 1) → ℝ => tStatG c + an • t :=
    (continuous_const.fun_add (continuous_const_smul an)).measurable
  have hf₂ : Measurable fun τ : Fin d → ℝ => vOfG d (∑ b, (tauG c b + an * τ b) ^ 2) :=
    ((continuous_vOfG d).comp (continuous_finset_sum _ fun b _ =>
      (continuous_const.add (continuous_const.mul (continuous_apply b))).pow 2)).measurable
  have e2 : (fun g : Fin (k + 1 + d) → ℝ => statG (c + an • g)) =
      Prod.map (fun t : Fin (k + 1) → ℝ => tStatG c + an • t)
        (fun τ : Fin d → ℝ => vOfG d (∑ b, (tauG c b + an * τ b) ^ 2)) ∘ splitFin (k + 1) d := by
    funext g; rfl
  rw [e1, ← Measure.map_map hst hRm, stdGaussPi_map_orth hM, e2,
    ← Measure.map_map (hf₁.prodMap hf₂) (measurable_splitFin _ _), stdGaussPi_map_splitFin,
    ← Measure.map_prod_map _ _ hf₁ hf₂]

/-- **`A4:lemDens`** (`d ≥ 5`, `a₀ ≤ a_n ≤ 1`): `p_W(ω)(A) ≤ C_p · Leb(A)` for every `ω` and measurable `A`. -/
theorem pW_dens {k d : ℕ} (hd : 5 ≤ d) {a0 an : ℝ} (ha0 : 0 < a0) (ha : a0 ≤ an) (ha1 : an ≤ 1)
    (ω : Fin (k + 1 + d) → RowWV k) (A : Set (TVSpace k)) (hA : MeasurableSet A) :
    pWKer k d an ω A ≤ ENNReal.ofReal (fgCp k a0) * volume A := by
  have han : 0 < an := lt_of_lt_of_le ha0 ha
  obtain ⟨d', rfl⟩ : ∃ d', d = 1 + d' := ⟨d - 1, by omega⟩
  have hd' : 4 ≤ d' := by omega
  have hd'R : (4 : ℝ) ≤ d' := by exact_mod_cast hd'
  rw [pW_eq_prod]
  have h₁ := gauss_shift_le (k + 1) (tStatG (rotM ω *ᵥ fun i => (ω i).2)) han
  have h₂ := vpart_le hd' (tauG (rotM ω *ᵥ fun i => (ω i).2)) han
  have hprod := prod_le_mul_of_le h₁ h₂ A hA
  have hC₁ : 0 ≤ (2 * π * an ^ 2) ^ (-((k + 1 : ℕ) : ℝ) / 2) := by positivity
  have hlem := lemDens_const_le k ha0 ha ha1 (d := ((1 + d' : ℕ) : ℝ))
    (by rw [Nat.cast_add, Nat.cast_one]; linarith)
  have e1 : ((1 + d' : ℕ) : ℝ) - 1 = (d' : ℝ) := by rw [Nat.cast_add, Nat.cast_one]; ring
  have e2 : ((k + 1 : ℕ) : ℝ) = (k : ℝ) + 1 := Nat.cast_succ k
  rw [e1] at hlem
  calc _ ≤ _ := hprod
    _ = ENNReal.ofReal ((2 * π * an ^ 2) ^ (-((k + 1 : ℕ) : ℝ) / 2) *
          (√(2 * ((1 + d' : ℕ) : ℝ)) * (an ^ 2)⁻¹ * Real.exp (1 / 2) / √(d' : ℝ))) * volume A := by
        rw [← ENNReal.ofReal_mul hC₁] <;> rfl
    _ ≤ ENNReal.ofReal (fgCp k a0) * volume A := by
        gcongr
        rw [e2]
        exact hlem

end Dens

/-! ## 9. Step 4 (`A4:lemTail`): the tail of `(t, v)` -/

section TailTools

variable {k : ℕ}

/-- One row `((W, V), e)` of the residual array. -/
abbrev Row1 (k : ℕ) := RowWV k × ℝ

/-- The residual `U = V + a_n e` of one row. -/
def Uf (an : ℝ) (x : Row1 k) : ℝ := x.1.2 + an * x.2

/-- The entry `w_a w_b` of `w wᵀ`. -/
def Yab (a b : Fin (k + 1)) (x : Row1 k) : ℝ := fgWVec x.1.1 a * fgWVec x.1.1 b

/-- `ξ_a = w_a U`. -/
def ξf (an : ℝ) (a : Fin (k + 1)) (x : Row1 k) : ℝ := fgWVec x.1.1 a * Uf an x

lemma measurable_Uf (an : ℝ) : Measurable (Uf (k := k) an) := by
  show Measurable fun x : Row1 k => x.1.2 + an * x.2
  exact measurable_fst.snd.add (measurable_const.mul measurable_snd)

lemma measurable_wA (a : Fin (k + 1)) : Measurable fun x : Row1 k => fgWVec x.1.1 a :=
  ((continuous_apply a).comp (continuous_fgWVec k)).measurable.comp measurable_fst.fst

lemma measurable_Yab (a b : Fin (k + 1)) : Measurable (Yab (k := k) a b) :=
  (measurable_wA a).mul (measurable_wA b)

lemma measurable_ξf (an : ℝ) (a : Fin (k + 1)) : Measurable (ξf (k := k) an a) :=
  (measurable_wA a).mul (measurable_Uf an)

/-- `∫ exp(s e) dN(0,1) = exp(s²/2)`. -/
lemma lintegral_exp_gauss (s : ℝ) :
    ∫⁻ g, ENNReal.ofReal (Real.exp (s * g)) ∂(gaussianReal 0 1) = ENNReal.ofReal (Real.exp (s ^ 2 / 2)) := by
  have h := gp_exp_sq_eq_lintegral (lam := 1 / 2) (by norm_num) s
  have e1 : Real.sqrt (2 * (1 / 2 : ℝ)) = 1 := by norm_num
  rw [e1] at h
  simp only [one_mul] at h
  rw [← h]
  congr 2
  ring

lemma gauss_integrable_id : Integrable (fun x : ℝ => x) (gaussianReal 0 1) :=
  (memLp_id_gaussianReal' 1 (by norm_num)).integrable le_rfl

lemma gauss_integrable_sq : Integrable (fun x : ℝ => x ^ 2) (gaussianReal 0 1) :=
  (memLp_id_gaussianReal' 2 (by norm_num)).integrable_sq

lemma integral_sq_gauss : ∫ x, x ^ 2 ∂(gaussianReal 0 1) = 1 := by
  have h0 : ∫ x, id x ∂(gaussianReal 0 1) = 0 := by
    simpa using (integral_id_gaussianReal (μ := 0) (v := 1))
  have h := variance_of_integral_eq_zero (X := id) (μ := gaussianReal 0 1) measurable_id.aemeasurable h0
  rw [variance_id_gaussianReal] at h
  simpa using h.symm

lemma gauss_integrable_shift_sq (v a : ℝ) : Integrable (fun e : ℝ => (v + a * e) ^ 2) (gaussianReal 0 1) := by
  have h : Integrable (fun e : ℝ => v ^ 2 + (2 * v * a) * e + a ^ 2 * e ^ 2) (gaussianReal 0 1) :=
    ((integrable_const _).add (gauss_integrable_id.const_mul _)).add (gauss_integrable_sq.const_mul _)
  refine h.congr (ae_of_all _ fun e => ?_)
  ring

lemma gauss_integral_shift_sq (v a : ℝ) : ∫ e, (v + a * e) ^ 2 ∂(gaussianReal 0 1) = v ^ 2 + a ^ 2 := by
  have e : ∀ x : ℝ, (v + a * x) ^ 2 = v ^ 2 + (2 * v * a) * x + a ^ 2 * x ^ 2 := fun x => by ring
  have hi1 : Integrable (fun x : ℝ => v ^ 2 + (2 * v * a) * x) (gaussianReal 0 1) :=
    (integrable_const _).add (gauss_integrable_id.const_mul _)
  have hi2 : Integrable (fun x : ℝ => a ^ 2 * x ^ 2) (gaussianReal 0 1) := gauss_integrable_sq.const_mul _
  have hi3 : Integrable (fun x : ℝ => (2 * v * a) * x) (gaussianReal 0 1) := gauss_integrable_id.const_mul _
  have h0 : ∫ x, x ∂(gaussianReal 0 1) = 0 := integral_id_gaussianReal
  simp_rw [e]
  rw [integral_add hi1 hi2, integral_add (integrable_const _) hi3, integral_const, integral_const_mul,
    integral_const_mul, integral_sq_gauss, h0]
  simp

/-- `E U² = 1` for `U = V + a_n e`. -/
lemma integral_Uf_sq (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV] {C0 an : ℝ}
    (hbd : ∀ᵐ p ∂μWV, |p.2| ≤ C0) (hvar : (∫ p, p.2 ^ 2 ∂μWV) + an ^ 2 = 1) :
    ∫ x, Uf an x ^ 2 ∂(μWV.prod (gaussianReal 0 1)) = 1 := by
  have hmeas : Measurable fun x : Row1 k => Uf an x ^ 2 := (measurable_Uf an).pow_const 2
  have hV2 : Integrable (fun p : RowWV k => p.2 ^ 2) μWV := by
    refine Integrable.mono' (integrable_const (C0 ^ 2)) (measurable_snd.pow_const 2).aestronglyMeasurable ?_
    filter_upwards [hbd] with p hp
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _), ← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) hp 2
  have hV2' : Integrable (fun p : RowWV k => p.2 ^ 2 + an ^ 2) μWV := hV2.add (integrable_const _)
  have hin : ∀ p : RowWV k, ∫⁻ e, ENNReal.ofReal ((p.2 + an * e) ^ 2) ∂(gaussianReal 0 1) =
      ENNReal.ofReal (p.2 ^ 2 + an ^ 2) := by
    intro p
    rw [← ofReal_integral_eq_lintegral_ofReal (gauss_integrable_shift_sq p.2 an)
      (ae_of_all _ fun e => sq_nonneg _), gauss_integral_shift_sq]
  rw [integral_eq_lintegral_of_nonneg_ae (ae_of_all _ fun x => sq_nonneg _) hmeas.aestronglyMeasurable,
    lintegral_prod _ hmeas.ennreal_ofReal.aemeasurable]
  calc (∫⁻ p, ∫⁻ e, ENNReal.ofReal (Uf an (p, e) ^ 2) ∂(gaussianReal 0 1) ∂μWV).toReal
      = (∫⁻ p, ENNReal.ofReal (p.2 ^ 2 + an ^ 2) ∂μWV).toReal := by
        congr 1
        exact lintegral_congr fun p => hin p
    _ = ∫ p, (p.2 ^ 2 + an ^ 2) ∂μWV := by
        rw [← ofReal_integral_eq_lintegral_ofReal hV2' (ae_of_all _ fun p => by positivity),
          ENNReal.toReal_ofReal (integral_nonneg fun p => by positivity)]
    _ = 1 := by
        rw [integral_add hV2 (integrable_const _), integral_const]
        simp only [probReal_univ, smul_eq_mul, one_mul]
        exact hvar

/-- **The mgf of `m(W, V) · U`** (`|m| ≤ B`, `E[m V] = 0`, `|V| ≤ C₀`, `|a_n| ≤ 1`):
`E e^{t m U} ≤ e^{B²(1 + C₀²) t²/2}` (Hoeffding's lemma for `m V`, the Gaussian mgf for `a_n m e`). -/
lemma mgf_mult_U (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV] {C0 B an : ℝ} (hC0 : 0 ≤ C0)
    (hB : 0 ≤ B) (han : |an| ≤ 1) (m : RowWV k → ℝ) (hm : Measurable m)
    (hbd : ∀ᵐ p ∂μWV, m p ^ 2 ≤ B ^ 2 ∧ |p.2| ≤ C0) (h0 : ∫ p, m p * p.2 ∂μWV = 0) (t : ℝ) :
    ∫⁻ x, ENNReal.ofReal (Real.exp (t * (m x.1 * (x.1.2 + an * x.2)))) ∂(μWV.prod (gaussianReal 0 1)) ≤
      ENNReal.ofReal (Real.exp (B ^ 2 * (1 + C0 ^ 2) * t ^ 2 / 2)) := by
  have hmeas : Measurable fun x : RowWV k × ℝ => ENNReal.ofReal (Real.exp (t * (m x.1 * (x.1.2 + an * x.2)))) := by
    have : Measurable fun x : RowWV k × ℝ => t * (m x.1 * (x.1.2 + an * x.2)) :=
      measurable_const.mul ((hm.comp measurable_fst).mul (measurable_fst.snd.add (measurable_const.mul measurable_snd)))
    exact (Real.measurable_exp.comp this).ennreal_ofReal
  have hinner : ∀ p : RowWV k, ∫⁻ e, ENNReal.ofReal (Real.exp (t * (m p * (p.2 + an * e)))) ∂(gaussianReal 0 1) =
      ENNReal.ofReal (Real.exp (t * (m p * p.2))) * ENNReal.ofReal (Real.exp ((t * m p * an) ^ 2 / 2)) := by
    intro p
    have e1 : ∀ e : ℝ, ENNReal.ofReal (Real.exp (t * (m p * (p.2 + an * e)))) =
        ENNReal.ofReal (Real.exp (t * (m p * p.2))) * ENNReal.ofReal (Real.exp ((t * m p * an) * e)) := by
      intro e
      rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
      congr 2
      ring
    simp_rw [e1]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_exp_gauss]
  have han2 : an ^ 2 ≤ 1 := by
    have := abs_le.mp han
    nlinarith
  have hle : ∀ᵐ p ∂μWV, ENNReal.ofReal (Real.exp (t * (m p * p.2))) *
        ENNReal.ofReal (Real.exp ((t * m p * an) ^ 2 / 2)) ≤
      ENNReal.ofReal (Real.exp (t * (m p * p.2))) * ENNReal.ofReal (Real.exp (B ^ 2 * t ^ 2 / 2)) := by
    filter_upwards [hbd] with p hp
    have h1 : m p ^ 2 * an ^ 2 ≤ B ^ 2 := by nlinarith [sq_nonneg (m p), sq_nonneg an, hp.1]
    have h2 : (t * m p * an) ^ 2 = t ^ 2 * (m p ^ 2 * an ^ 2) := by ring
    have key : (t * m p * an) ^ 2 / 2 ≤ B ^ 2 * t ^ 2 / 2 := by
      rw [h2]
      have := mul_le_mul_of_nonneg_left h1 (sq_nonneg t)
      linarith
    exact mul_le_mul' le_rfl (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr key))
  have hbdY : ∀ᵐ p ∂μWV, -(B * C0) ≤ m p * p.2 ∧ m p * p.2 ≤ B * C0 := by
    filter_upwards [hbd] with p hp
    have hm1 : |m p| ≤ B := abs_le_of_sq_le' hB hp.1
    have : |m p * p.2| ≤ B * C0 := by
      rw [abs_mul]; exact mul_le_mul hm1 hp.2 (abs_nonneg _) hB
    exact abs_le.mp this
  have hhoef := hoeffding_mgf (μ := μWV) (Y := fun p => m p * p.2) (hm.mul measurable_snd).aemeasurable hbdY h0 t
  rw [lintegral_prod _ hmeas.aemeasurable]
  calc ∫⁻ p, ∫⁻ e, ENNReal.ofReal (Real.exp (t * (m (p, e).1 * ((p, e).1.2 + an * (p, e).2))))
          ∂(gaussianReal 0 1) ∂μWV
      = ∫⁻ p, ENNReal.ofReal (Real.exp (t * (m p * p.2))) *
          ENNReal.ofReal (Real.exp ((t * m p * an) ^ 2 / 2)) ∂μWV := lintegral_congr fun p => hinner p
    _ ≤ ∫⁻ p, ENNReal.ofReal (Real.exp (t * (m p * p.2))) * ENNReal.ofReal (Real.exp (B ^ 2 * t ^ 2 / 2)) ∂μWV :=
        lintegral_mono_ae hle
    _ = ENNReal.ofReal (Real.exp (B ^ 2 * t ^ 2 / 2)) *
          ∫⁻ p, ENNReal.ofReal (Real.exp (t * (m p * p.2))) ∂μWV := by
        rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top, mul_comm]
    _ ≤ ENNReal.ofReal (Real.exp (B ^ 2 * t ^ 2 / 2)) *
          ENNReal.ofReal (Real.exp (t ^ 2 * (B * C0 - -(B * C0)) ^ 2 / 8)) :=
        mul_le_mul' le_rfl hhoef
    _ = ENNReal.ofReal (Real.exp (B ^ 2 * (1 + C0 ^ 2) * t ^ 2 / 2)) := by
        rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
        congr 2
        ring

/-- The `(k+1)²` Hoeffding events for the entries of `n⁻¹ H_Wᵀ H_W`. -/
lemma quad_lower {r N : ℕ} (w : Fin N → Fin r → ℝ) (Sg : Matrix (Fin r) (Fin r) ℝ) {c0 τ0 : ℝ}
    (hSg : ∀ x : Fin r → ℝ, c0 * (x ⬝ᵥ x) ≤ x ⬝ᵥ Sg *ᵥ x) (hτ0 : 0 ≤ τ0)
    (hgood : ∀ a b, |∑ i, (w i a * w i b - Sg a b)| < (N : ℝ) * τ0) (x : Fin r → ℝ) :
    ((N : ℝ) * c0 - (N : ℝ) * τ0 * (r : ℝ)) * (x ⬝ᵥ x) ≤ ∑ i, (∑ b, x b * w i b) ^ 2 := by
  have hexp : ∑ i, (∑ b, x b * w i b) ^ 2 = ∑ a, ∑ b, x a * x b * ∑ i, w i a * w i b := by
    calc ∑ i, (∑ b, x b * w i b) ^ 2 = ∑ i, ∑ a, ∑ b, x a * x b * (w i a * w i b) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [sq, Finset.sum_mul_sum]
          exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
      _ = ∑ a, ∑ i, ∑ b, x a * x b * (w i a * w i b) := Finset.sum_comm
      _ = ∑ a, ∑ b, ∑ i, x a * x b * (w i a * w i b) := Finset.sum_congr rfl fun a _ => Finset.sum_comm
      _ = ∑ a, ∑ b, x a * x b * ∑ i, w i a * w i b := by simp only [Finset.mul_sum]
  have hS : ∀ a b, ∑ i, w i a * w i b = (N : ℝ) * Sg a b + ∑ i, (w i a * w i b - Sg a b) := by
    intro a b
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  have hq : x ⬝ᵥ Sg *ᵥ x = ∑ a, ∑ b, x a * x b * Sg a b := by
    simp only [dotProduct, mulVec, Finset.mul_sum]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
  have hD : ∀ a b, -(|x a| * |x b| * ((N : ℝ) * τ0)) ≤ x a * x b * ∑ i, (w i a * w i b - Sg a b) := by
    intro a b
    have h1 := hgood a b
    have h2 : |x a * x b * ∑ i, (w i a * w i b - Sg a b)| ≤ |x a| * |x b| * ((N : ℝ) * τ0) := by
      rw [abs_mul, abs_mul]
      exact mul_le_mul_of_nonneg_left h1.le (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    exact (neg_le_neg h2).trans (neg_abs_le _)
  have hCS : (∑ a, |x a|) ^ 2 ≤ (r : ℝ) * (x ⬝ᵥ x) := by
    have h := sq_sum_le_card_mul_sum_sq (s := (Finset.univ : Finset (Fin r))) (f := fun a => |x a|)
    simp only [Finset.card_univ, Fintype.card_fin, sq_abs] at h
    have e : x ⬝ᵥ x = ∑ a, x a ^ 2 := by simp [dotProduct, sq]
    rw [e]; exact h
  have hsq : ∑ a, ∑ b, |x a| * |x b| = (∑ a, |x a|) ^ 2 := by
    rw [sq, Finset.sum_mul_sum]
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg _
  calc ((N : ℝ) * c0 - (N : ℝ) * τ0 * r) * (x ⬝ᵥ x)
      ≤ (N : ℝ) * (x ⬝ᵥ Sg *ᵥ x) - (N : ℝ) * τ0 * (∑ a, |x a|) ^ 2 := by
        have h1 := mul_le_mul_of_nonneg_left (hSg x) hN
        have h2 := mul_le_mul_of_nonneg_left hCS (mul_nonneg hN hτ0)
        linarith
    _ = ∑ a, ∑ b, (x a * x b * ((N : ℝ) * Sg a b) + -(|x a| * |x b| * ((N : ℝ) * τ0))) := by
        rw [hq, ← hsq, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun b _ => by ring
    _ ≤ ∑ a, ∑ b, (x a * x b * ((N : ℝ) * Sg a b) + x a * x b * ∑ i, (w i a * w i b - Sg a b)) := by
        refine Finset.sum_le_sum fun a _ => Finset.sum_le_sum fun b _ => ?_
        exact add_le_add le_rfl (hD a b)
    _ = ∑ i, (∑ b, x b * w i b) ^ 2 := by
        rw [hexp]
        refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
        rw [hS a b]
        ring

/-- **`‖t‖² ≤ κ⁻¹ ‖H_Wᵀ U‖²`**: if `M` is orthogonal and triangularises the columns `c`, and
`‖H x‖² ≥ κ ‖x‖²`, then `κ ‖t‖² ≤ ∑_b (c_bᵀ U)²` with `t` the first `k+1` coordinates of `M U`. -/
theorem t_bound {k d : ℕ} (M : Matrix (Fin (k + 1 + d)) (Fin (k + 1 + d)) ℝ) (hM : Mᵀ * M = 1)
    (c : Fin (k + 1) → Fin (k + 1 + d) → ℝ) (hc : ∀ a (b : Fin d), (M *ᵥ c a) (Fin.natAdd (k + 1) b) = 0)
    {κ : ℝ} (hκ : 0 < κ) (hH : ∀ x : Fin (k + 1) → ℝ, κ * (x ⬝ᵥ x) ≤ ∑ i, (∑ b, x b * c b i) ^ 2)
    (U : Fin (k + 1 + d) → ℝ) :
    κ * ∑ a, tStatG (M *ᵥ U) a ^ 2 ≤ ∑ b, (∑ i, c b i * U i) ^ 2 := by
  obtain ⟨T, hT⟩ : ∃ T : Matrix (Fin (k + 1)) (Fin (k + 1)) ℝ,
      T = Matrix.of fun a b => (M *ᵥ c b) (Fin.castAdd d a) := ⟨_, rfl⟩
  have hMv : ∀ x : Fin (k + 1) → ℝ, M *ᵥ (∑ b, x b • c b) = ∑ b, x b • (M *ᵥ c b) := by
    intro x; rw [mulVec_sum]; simp only [mulVec_smul]
  have h1 : ∀ x : Fin (k + 1) → ℝ, (T *ᵥ x) ⬝ᵥ (T *ᵥ x) = ∑ i, (∑ b, x b * c b i) ^ 2 := by
    intro x
    have hh : ∑ i, (∑ b, x b * c b i) ^ 2 = (∑ b, x b • c b) ⬝ᵥ (∑ b, x b • c b) := by
      simp [dotProduct, sq, Finset.sum_apply]
    have hz : ∀ b' : Fin d, (∑ b, x b • (M *ᵥ c b)) (Fin.natAdd (k + 1) b') = 0 := by
      intro b'
      rw [Finset.sum_apply]
      exact Finset.sum_eq_zero fun b _ => by simp [hc b b']
    have hTa : ∀ a, (T *ᵥ x) a = (∑ b, x b • (M *ᵥ c b)) (Fin.castAdd d a) := by
      intro a
      rw [hT, Finset.sum_apply]
      simp only [mulVec, dotProduct, Matrix.of_apply, Pi.smul_apply, smul_eq_mul]
      exact Finset.sum_congr rfl fun b _ => mul_comm _ _
    have hR : (∑ b, x b • (M *ᵥ c b)) ⬝ᵥ (∑ b, x b • (M *ᵥ c b)) = (T *ᵥ x) ⬝ᵥ (T *ᵥ x) := by
      rw [dotProduct, Fin.sum_univ_add]
      simp only [hz, mul_zero, Finset.sum_const_zero, add_zero]
      rw [dotProduct]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [hTa a]
    rw [hh, ← dotProduct_mulVec_mulVec_self hM (∑ b, x b • c b), hMv, hR]
  have h2 : ∀ b, ∑ i, c b i * U i = (Tᵀ *ᵥ tStatG (M *ᵥ U)) b := by
    intro b
    have e : ∑ i, c b i * U i = (M *ᵥ c b) ⬝ᵥ (M *ᵥ U) := by
      rw [dot_mulVec_orth hM] <;> rfl
    rw [e, dotProduct, Fin.sum_univ_add]
    simp only [hc b, zero_mul, Finset.sum_const_zero, add_zero]
    rw [hT] <;> rfl
  have h3 : ∀ x, κ * (x ⬝ᵥ x) ≤ (T *ᵥ x) ⬝ᵥ (T *ᵥ x) := fun x => (hH x).trans (h1 x).ge
  have h4 := transpose_lower_bound T hκ h3 (tStatG (M *ᵥ U))
  calc κ * ∑ a, tStatG (M *ᵥ U) a ^ 2 = κ * (tStatG (M *ᵥ U) ⬝ᵥ tStatG (M *ᵥ U)) := by
        simp [dotProduct, sq]
    _ ≤ _ := h4
    _ = ∑ b, (∑ i, c b i * U i) ^ 2 := by
        rw [dotProduct]
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [h2 b, sq]

/-- Hoeffding event for the entry `(a, b)` of `n⁻¹ H_Wᵀ H_W`. -/
def evA1 (N : ℕ) (ν : Measure (Row1 k)) (τ : ℝ) (a b : Fin (k + 1)) : Set (Fin N → Row1 k) :=
  {r | τ ≤ |∑ i : Fin N, (Yab a b (r i) - ∫ x, Yab a b x ∂ν)|}

/-- Mean-tail event for `n⁻¹ ∑ wᵢ_b Uᵢ`. -/
def evA2 (N : ℕ) (an τ : ℝ) (b : Fin (k + 1)) : Set (Fin N → Row1 k) :=
  {r | τ ≤ |(N : ℝ)⁻¹ * ∑ i : Fin N, ξf an b (r i)|}

/-- Lemma B(b) event for `n⁻¹ ∑ (Uᵢ² - 1)`. -/
def evA3 (N : ℕ) (an τ : ℝ) : Set (Fin N → Row1 k) :=
  {r | τ ≤ |(N : ℝ)⁻¹ * ∑ i : Fin N, ((Uf an (r i)) ^ 2 - 1)|}

end TailTools

section Tail

variable {k d : ℕ}

set_option maxHeartbeats 400000 in
/-- **The deterministic core of `A4:lemTail`**: if the empirical Gram matrix is within `τ₀ = c₀/(2(k+1))` of
`E[w wᵀ]` entrywise, each `n⁻¹ ∑ wᵢ_b Uᵢ` is below `τ₂`, and `n⁻¹ ∑ (Uᵢ² - 1)` is below `τ₃`, then `(t, v) ∈ 𝖱`. -/
theorem box_of_good {μWV : Measure (RowWV k)} {c0 R : ℝ}
    (hc0 : 0 < c0) (hlam : c0 ≤ lambdaMin (fgWWMat μWV))
    (hd : 1 ≤ d) (hn1 : 2 * (k + 1) ≤ k + 1 + d) (hn2 : 64 * (k + 1) ^ 2 ≤ k + 1 + d)
    (hR1 : 1 ≤ R) (hR2 : R ≤ √((k + 1 + d : ℕ) : ℝ) / 8)
    (ω : Fin (k + 1 + d) → RowWV k) (U : Fin (k + 1 + d) → ℝ)
    (h1 : ∀ a b, |∑ i, (colW ω a i * colW ω b i - fgWWMat μWV a b)| <
      ((k + 1 + d : ℕ) : ℝ) * (c0 / (2 * ((k : ℝ) + 1))))
    (h2 : ∀ b, |((k + 1 + d : ℕ) : ℝ)⁻¹ * ∑ i, colW ω b i * U i| <
      √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * ((k + 1 + d : ℕ) : ℝ))))
    (h3 : |((k + 1 + d : ℕ) : ℝ)⁻¹ * ∑ i, (U i ^ 2 - 1)| < 3 * R / (4 * √((k + 1 + d : ℕ) : ℝ))) :
    statG (rotM ω *ᵥ U) ∈ boxR (k + 1) R := by
  obtain ⟨Nr, hNr⟩ : ∃ Nr : ℝ, Nr = ((k + 1 + d : ℕ) : ℝ) := ⟨_, rfl⟩
  rw [← hNr] at h1 h2 h3 hR2
  have hNpos : 0 < Nr := by rw [hNr]; positivity
  have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hk1' : (k : ℝ) + 1 ≠ 0 := hk1.ne'
  have hNne : Nr ≠ 0 := hNpos.ne'
  have hM := rotM_orth ω
  -- (A) `‖t‖² < R²`
  have hquad : ∀ xv : Fin (k + 1) → ℝ,
      (Nr * c0 / 2) * (xv ⬝ᵥ xv) ≤ ∑ i, (∑ b, xv b * colW ω b i) ^ 2 := by
    intro xv
    have hq := quad_lower (fun i b => colW ω b i) (fgWWMat μWV) (le_rayleigh_of_le_lambdaMin hc0 hlam)
      (τ0 := c0 / (2 * ((k : ℝ) + 1))) (by positivity) (fun a b => by rw [← hNr]; exact h1 a b) xv
    rw [← hNr] at hq
    have e0 : c0 / (2 * ((k : ℝ) + 1)) * ((k : ℝ) + 1) = c0 / 2 := by
      rw [div_mul_eq_mul_div, mul_div_mul_right _ _ hk1']
    have e : Nr * c0 - Nr * (c0 / (2 * ((k : ℝ) + 1))) * ((k + 1 : ℕ) : ℝ) = Nr * c0 / 2 := by
      rw [Nat.cast_succ, mul_assoc Nr, e0]
      ring
    rw [e] at hq
    exact hq
  have hκ : 0 < Nr * c0 / 2 := by positivity
  have ht := t_bound (rotM ω) hM (colW ω) (rotM_col ω) hκ hquad U
  have hτ2sq : √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * Nr)) ^ 2 = c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * Nr) :=
    Real.sq_sqrt (by positivity)
  have hξ : ∀ b, (∑ i, colW ω b i * U i) ^ 2 < Nr * (c0 * R ^ 2 / (2 * ((k : ℝ) + 1))) := by
    intro b
    have hb := h2 b
    rw [abs_mul, abs_inv, abs_of_pos hNpos, inv_mul_lt_iff₀ hNpos] at hb
    have hab := abs_lt.mp hb
    have hsq : (∑ i, colW ω b i * U i) ^ 2 < (Nr * √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * Nr))) ^ 2 :=
      sq_lt_sq' hab.1 hab.2
    have e : (Nr * √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * Nr))) ^ 2 =
        Nr * (c0 * R ^ 2 / (2 * ((k : ℝ) + 1))) := by
      rw [mul_pow, hτ2sq]
      field_simp <;> ring
    rw [e] at hsq
    exact hsq
  have hsum : ∑ b, (∑ i, colW ω b i * U i) ^ 2 < Nr * c0 * R ^ 2 / 2 := by
    calc ∑ b, (∑ i, colW ω b i * U i) ^ 2 < ∑ _b : Fin (k + 1), Nr * (c0 * R ^ 2 / (2 * ((k : ℝ) + 1))) :=
          Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun b _ => hξ b
      _ = Nr * c0 * R ^ 2 / 2 := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_succ]
          field_simp <;> ring
  obtain ⟨x, hx⟩ : ∃ x, x = rotM ω *ᵥ U := ⟨_, rfl⟩
  rw [← hx] at ht
  rw [← hx]
  have htR : ∑ a, tStatG x a ^ 2 < R ^ 2 := by
    have hlt : (Nr * c0 / 2) * ∑ a, tStatG x a ^ 2 < (Nr * c0 / 2) * R ^ 2 := by
      calc (Nr * c0 / 2) * ∑ a, tStatG x a ^ 2 ≤ ∑ b, (∑ i, colW ω b i * U i) ^ 2 := ht
        _ < Nr * c0 * R ^ 2 / 2 := hsum
        _ = (Nr * c0 / 2) * R ^ 2 := by ring
    exact lt_of_mul_lt_mul_left hlt hκ.le
  -- (B) `|v| ≤ R`
  have hsplit_sq : ∑ a, tStatG x a ^ 2 + ∑ b, tauG x b ^ 2 = ∑ i, U i ^ 2 := by
    have h := dotProduct_mulVec_mulVec_self hM U
    rw [← hx] at h
    have e1 : x ⬝ᵥ x = ∑ a, tStatG x a ^ 2 + ∑ b, tauG x b ^ 2 := by
      rw [dotProduct, Fin.sum_univ_add]
      simp [tStatG, tauG, sq]
    have e2 : U ⬝ᵥ U = ∑ i, U i ^ 2 := by simp [dotProduct, sq]
    rw [← e1, ← e2, h]
  obtain ⟨ℓ, hℓ⟩ : ∃ ℓ, ℓ = ∑ b, tauG x b ^ 2 := ⟨_, rfl⟩
  obtain ⟨s, hs⟩ : ∃ s, s = ∑ a, tStatG x a ^ 2 := ⟨_, rfl⟩
  rw [← hℓ, ← hs] at hsplit_sq
  rw [← hs] at htR
  have hs0 : 0 ≤ s := by rw [hs]; exact Finset.sum_nonneg fun a _ => sq_nonneg _
  have hUsum : ∑ i, (U i ^ 2 - 1) = s + ℓ - Nr := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one,
      ← hNr, hsplit_sq]
  have hsNpos0 : 0 < √Nr := Real.sqrt_pos.2 hNpos
  obtain ⟨sN, hsNdef⟩ : ∃ sN, sN = √Nr := ⟨_, rfl⟩
  rw [← hsNdef] at h3 hR2 hsNpos0
  have hsN : sN * sN = Nr := by rw [hsNdef]; exact Real.mul_self_sqrt hNpos.le
  have hsN0 : sN ≠ 0 := hsNpos0.ne'
  have hdR : (d : ℝ) = Nr - ((k : ℝ) + 1) := by
    rw [hNr, Nat.cast_add, Nat.cast_add, Nat.cast_one]
    ring
  have h3' : |s + ℓ - Nr| < 3 * R * sN / 4 := by
    rw [← hUsum]
    rw [abs_mul, abs_inv, abs_of_pos hNpos, inv_mul_lt_iff₀ hNpos] at h3
    have e : Nr * (3 * R / (4 * sN)) = 3 * R * sN / 4 := by
      rw [← hsN]
      field_simp <;> ring
    linarith
  have hk8 : 8 * ((k : ℝ) + 1) ≤ sN := by
    have h64 : (8 * ((k : ℝ) + 1)) ^ 2 ≤ Nr := by
      have h' : ((64 * (k + 1) ^ 2 : ℕ) : ℝ) ≤ ((k + 1 + d : ℕ) : ℝ) := by exact_mod_cast hn2
      rw [← hNr] at h'
      push_cast at h'
      linarith [h']
    rw [hsNdef]
    calc 8 * ((k : ℝ) + 1) = √((8 * ((k : ℝ) + 1)) ^ 2) := (Real.sqrt_sq (by positivity)).symm
      _ ≤ √Nr := Real.sqrt_le_sqrt h64
  have h2d : sN ≤ √(2 * (d : ℝ)) := by
    have h' : ((2 * (k + 1) : ℕ) : ℝ) ≤ ((k + 1 + d : ℕ) : ℝ) := by exact_mod_cast hn1
    rw [← hNr] at h'
    push_cast at h'
    rw [hsNdef]
    exact Real.sqrt_le_sqrt (by rw [hdR]; linarith)
  have hR0 : 0 ≤ R := by linarith
  have hRR : R * R ≤ R * (sN / 8) := mul_le_mul_of_nonneg_left hR2 hR0
  have hkR : (k : ℝ) + 1 ≤ R * (sN / 8) := by
    have h8 : (0 : ℝ) ≤ sN / 8 := div_nonneg hsNpos0.le (by norm_num)
    have h' := mul_le_mul_of_nonneg_right hR1 h8
    linarith
  have hℓd : |ℓ - (d : ℝ)| ≤ R * √(2 * (d : ℝ)) := by
    have e : ℓ - (d : ℝ) = (s + ℓ - Nr) - s + ((k : ℝ) + 1) := by rw [hdR]; ring
    rw [e]
    have hA := abs_lt.mp h3'
    calc |(s + ℓ - Nr) - s + ((k : ℝ) + 1)| ≤ 3 * R * sN / 4 + R ^ 2 + ((k : ℝ) + 1) := by
          rw [abs_le]
          constructor <;> linarith [hA.1, hA.2, hs0, htR, hk1]
      _ ≤ R * sN := by linarith [hRR, hkR]
      _ ≤ R * √(2 * (d : ℝ)) := mul_le_mul_of_nonneg_left h2d hR0
  show (∑ a, (statG x).1 a ^ 2) ≤ R ^ 2 ∧ |(statG x).2| ≤ R
  refine ⟨?_, ?_⟩
  · show ∑ a, tStatG x a ^ 2 ≤ R ^ 2
    rw [← hs]
    exact htR.le
  · show |vOfG d (∑ b, tauG x b ^ 2)| ≤ R
    rw [← hℓ]
    unfold vOfG
    rw [abs_div, abs_of_pos (sqrt2d_pos hd), div_le_iff₀ (sqrt2d_pos hd)]
    exact hℓd

/-- `∫ p_W(·)(S) dμ_W` as the probability of an event of the i.i.d. row array `((W, V), e)`. -/
theorem tail_lhs_eq (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV] (an : ℝ) (S : Set (TVSpace k))
    (hS : MeasurableSet S) :
    ∫⁻ ω, pWKer k d an ω S ∂(Measure.pi fun _ : Fin (k + 1 + d) => μWV) =
      Measure.pi (fun _ : Fin (k + 1 + d) => μWV.prod (gaussianReal 0 1))
        {r | tvPF an (fun i => (r i).1) (fun i => (r i).2) ∈ S} := by
  have hT : MeasurableSet {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → ℝ) | tvPF an q.1 q.2 ∈ S} :=
    measurable_tvPF an hS
  have hmp := measurePreserving_arrowProdEquivProdArrow (RowWV k) ℝ (Fin (k + 1 + d)) (fun _ => μWV)
    (fun _ => gaussianReal 0 1)
  calc ∫⁻ ω, pWKer k d an ω S ∂(Measure.pi fun _ : Fin (k + 1 + d) => μWV)
      = ∫⁻ ω, stdGaussPi (k + 1 + d) (Prod.mk ω ⁻¹'
          {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → ℝ) | tvPF an q.1 q.2 ∈ S})
          ∂(Measure.pi fun _ : Fin (k + 1 + d) => μWV) := by
        refine lintegral_congr fun ω => ?_
        rw [pWKer_apply, Measure.map_apply (measurable_tvPF_slice an ω) hS] <;> rfl
    _ = ((Measure.pi fun _ : Fin (k + 1 + d) => μWV).prod (stdGaussPi (k + 1 + d)))
          {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → ℝ) | tvPF an q.1 q.2 ∈ S} :=
        (Measure.prod_apply hT).symm
    _ = ((Measure.pi fun _ : Fin (k + 1 + d) => μWV.prod (gaussianReal 0 1)).map
          (MeasurableEquiv.arrowProdEquivProdArrow (RowWV k) ℝ (Fin (k + 1 + d))))
          {q : (Fin (k + 1 + d) → RowWV k) × (Fin (k + 1 + d) → ℝ) | tvPF an q.1 q.2 ∈ S} := by
        rw [hmp.map_eq] <;> rfl
    _ = _ := by
        rw [Measure.map_apply (MeasurableEquiv.measurable _) hT] <;> rfl

lemma sum_const_ofReal (s : ℕ) {q : ℝ} (hq : 0 ≤ q) :
    ∑ _a : Fin s, ENNReal.ofReal q = ENNReal.ofReal ((s : ℝ) * q) := by
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    ENNReal.ofReal_mul (Nat.cast_nonneg _), ENNReal.ofReal_natCast]

/-- **`A4:lemTail`** (`n = (k+1) + d ≥ max{2(k+1), 64(k+1)²}`, `1 ≤ R ≤ √n/8`):
`E p_W(𝖱ᶜ) ≤ C_t e^{-c_t R²} + C_𝒲 e^{-c_𝒲 n}`. -/
theorem tail_bound (μWV : Measure (RowWV k)) [IsProbabilityMeasure μWV] {C0 c0 an : ℝ}
    (hC0 : 0 ≤ C0) (hc0 : 0 < c0)
    (hbd : ∀ᵐ p ∂μWV, (∑ j : Fin k, p.1 j ^ 2) ≤ C0 ^ 2 ∧ |p.2| ≤ C0)
    (hlam : c0 ≤ lambdaMin (fgWWMat μWV)) (han0 : 0 < an) (han1 : an ≤ 1)
    (hEwV : ∀ a : Fin (k + 1), ∫ p, fgWVec p.1 a * p.2 ∂μWV = 0)
    (hvar : (∫ p, p.2 ^ 2 ∂μWV) + an ^ 2 = 1)
    (hd : 1 ≤ d) (hn1 : 2 * (k + 1) ≤ k + 1 + d) (hn2 : 64 * (k + 1) ^ 2 ≤ k + 1 + d)
    (R : ℝ) (hR1 : 1 ≤ R) (hR2 : R ≤ √((k + 1 + d : ℕ) : ℝ) / 8) :
    ∫⁻ ω, pWKer k d an ω (boxR (k + 1) R)ᶜ ∂(Measure.pi fun _ : Fin (k + 1 + d) => μWV) ≤
      ENNReal.ofReal (fgCt k * Real.exp (-(fgct k C0 c0 * R ^ 2)) +
        fgCW k * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ)))) := by
  rw [tail_lhs_eq μWV an _ (measurableSet_boxR (k + 1) R).compl]
  obtain ⟨μ1, hμ1⟩ : ∃ μ1 : Measure (Fin (k + 1 + d) → Row1 k),
      μ1 = Measure.pi (fun _ : Fin (k + 1 + d) => μWV.prod (gaussianReal 0 1)) := ⟨_, rfl⟩
  rw [← hμ1]
  obtain ⟨E1, hE1⟩ : ∃ E1 : Fin (k + 1) → Fin (k + 1) → Set (Fin (k + 1 + d) → Row1 k),
      E1 = evA1 (k + 1 + d) (μWV.prod (gaussianReal 0 1))
        (((k + 1 + d : ℕ) : ℝ) * (c0 / (2 * ((k : ℝ) + 1)))) := ⟨_, rfl⟩
  obtain ⟨E2, hE2⟩ : ∃ E2 : Fin (k + 1) → Set (Fin (k + 1 + d) → Row1 k),
      E2 = evA2 (k + 1 + d) an (√(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * ((k + 1 + d : ℕ) : ℝ)))) := ⟨_, rfl⟩
  obtain ⟨E3, hE3⟩ : ∃ E3 : Set (Fin (k + 1 + d) → Row1 k),
      E3 = evA3 (k := k) (k + 1 + d) an (3 * R / (4 * √((k + 1 + d : ℕ) : ℝ))) := ⟨_, rfl⟩
  have hN1 : 1 ≤ k + 1 + d := by omega
  have hNpos : (0 : ℝ) < ((k + 1 + d : ℕ) : ℝ) := by positivity
  have hNne : ((k + 1 + d : ℕ) : ℝ) ≠ 0 := hNpos.ne'
  have hk1 : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hk1' : (k : ℝ) + 1 ≠ 0 := hk1.ne'
  have hR0 : 0 < R := by linarith
  have hC1 : (1 : ℝ) ≤ fgC1 C0 := le_max_left _ _
  have hC1ne : fgC1 C0 ≠ 0 := (lt_of_lt_of_le one_pos hC1).ne'
  have hC0' : (0 : ℝ) < 1 + C0 ^ 2 := by positivity
  have hC0ne : (1 : ℝ) + C0 ^ 2 ≠ 0 := hC0'.ne'
  have hsq1 : (1 : ℝ) ≤ √(1 + C0 ^ 2) := by
    calc (1 : ℝ) = √1 := Real.sqrt_one.symm
      _ ≤ √(1 + C0 ^ 2) := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg C0])
  have hsq2 : √(1 + C0 ^ 2) ^ 2 = 1 + C0 ^ 2 := Real.sq_sqrt hC0'.le
  have hsN : 0 < √((k + 1 + d : ℕ) : ℝ) := Real.sqrt_pos.2 hNpos
  -- `∫ Y_ab dν₁ = Σ_ab`
  have hint : ∀ a b, ∫ x, Yab a b x ∂(μWV.prod (gaussianReal 0 1)) = fgWWMat μWV a b := by
    intro a b
    have h := integral_fun_fst (μ := μWV) (ν := gaussianReal 0 1)
      (fun p : RowWV k => fgWVec p.1 a * fgWVec p.1 b)
    simp only [probReal_univ, one_smul] at h
    exact h
  -- the inclusion `𝖱ᶜ ⊆ ⋃ bad events`
  have hsub : {r : Fin (k + 1 + d) → Row1 k |
      tvPF an (fun i => (r i).1) (fun i => (r i).2) ∈ (boxR (k + 1) R)ᶜ} ⊆
      ((⋃ a, ⋃ b, E1 a b) ∪ ⋃ b, E2 b) ∪ E3 := by
    intro r hr
    simp only [Set.mem_setOf_eq, Set.mem_compl_iff] at hr
    by_contra hc
    simp only [Set.mem_union, Set.mem_iUnion, not_or, not_exists] at hc
    obtain ⟨⟨hc1, hc2⟩, hc3⟩ := hc
    have g1 : ∀ a b, |∑ i, (colW (fun i => (r i).1) a i * colW (fun i => (r i).1) b i - fgWWMat μWV a b)| <
        ((k + 1 + d : ℕ) : ℝ) * (c0 / (2 * ((k : ℝ) + 1))) := by
      intro a b
      have h := hc1 a b
      rw [hE1] at h
      simp only [evA1, Set.mem_setOf_eq, not_le, hint] at h
      exact h
    have g2 : ∀ b, |((k + 1 + d : ℕ) : ℝ)⁻¹ * ∑ i, colW (fun i => (r i).1) b i * Uf an (r i)| <
        √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * ((k + 1 + d : ℕ) : ℝ))) := by
      intro b
      have h := hc2 b
      rw [hE2] at h
      simp only [evA2, Set.mem_setOf_eq, not_le] at h
      exact h
    have g3 : |((k + 1 + d : ℕ) : ℝ)⁻¹ * ∑ i, (Uf an (r i) ^ 2 - 1)| <
        3 * R / (4 * √((k + 1 + d : ℕ) : ℝ)) := by
      rw [hE3] at hc3
      simp only [evA3, Set.mem_setOf_eq, not_le] at hc3
      exact hc3
    exact hr (box_of_good hc0 hlam hd hn1 hn2 hR1 hR2 (fun i => (r i).1) (fun i => Uf an (r i)) g1 g2 g3)
  -- (1) the `(k+1)²` Hoeffding events (`P(𝒲ᶜ)`)
  have hb1 : ∀ a b, μ1 (E1 a b) ≤ ENNReal.ofReal (2 * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ)))) := by
    intro a b
    rw [hμ1, hE1]
    have hbd' : ∀ᵐ x ∂(μWV.prod (gaussianReal 0 1)), -(1 + C0 ^ 2) ≤ Yab a b x ∧ Yab a b x ≤ 1 + C0 ^ 2 := by
      filter_upwards [(Measure.quasiMeasurePreserving_fst (μ := μWV) (ν := gaussianReal 0 1)).ae hbd]
        with x hx
      exact abs_le.mp (Yab_abs_le hx.1 a b)
    have h := hoeffding_iid_tail (measurable_Yab a b).aemeasurable (by linarith) hbd' (k + 1 + d)
      (τ := ((k + 1 + d : ℕ) : ℝ) * (c0 / (2 * ((k : ℝ) + 1)))) (by positivity)
    refine h.trans (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
    have e2 : (1 + C0 ^ 2 - -(1 + C0 ^ 2)) = 2 * (1 + C0 ^ 2) := by ring
    rw [e2]
    unfold fgcW
    congr 2
    field_simp <;> ring
  -- (2) the `k+1` mean tails for `H_Wᵀ U` (`‖t‖ > R` on `𝒲`)
  have hb2 : ∀ b, μ1 (E2 b) ≤ ENNReal.ofReal (2 * Real.exp (-(fgct k C0 c0 * R ^ 2))) := by
    intro b
    rw [hμ1, hE2]
    have hc1 : 1 ≤ fgC1 C0 * √(1 + C0 ^ 2) := by
      have := mul_le_mul hC1 hsq1 zero_le_one (by linarith)
      linarith
    have hc2 : (fgC1 C0 * √(1 + C0 ^ 2)) ^ 2 = fgC1 C0 ^ 2 * (1 + C0 ^ 2) := by rw [mul_pow, hsq2]
    have hmgf : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * ξf an b x)) ∂(μWV.prod (gaussianReal 0 1)) ≤
        ENNReal.ofReal (Real.exp ((fgC1 C0 * √(1 + C0 ^ 2)) ^ 2 * t ^ 2 / 2)) := by
      intro t
      rw [hc2]
      exact mgf_mult_U μWV hC0 (by linarith) (by rw [abs_of_pos han0]; exact han1)
        (fun p => fgWVec p.1 b) ((continuous_apply b).comp ((continuous_fgWVec k).comp continuous_fst)).measurable
        (by filter_upwards [hbd] with p hp; exact ⟨fgWVec_sq_le_C1 hC0 p.1 hp.1 b, hp.2⟩) (hEwV b) t
    have hτ2pos : 0 < √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * ((k + 1 + d : ℕ) : ℝ))) :=
      Real.sqrt_pos.2 (by positivity)
    have h := subg_mean_tail (measurable_ξf an b) hc1 hmgf hN1 hτ2pos
    refine h.trans (ENNReal.ofReal_le_ofReal ?_)
    have hexp : fgct k C0 c0 * R ^ 2 ≤ ((k + 1 + d : ℕ) : ℝ) *
        √(c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * ((k + 1 + d : ℕ) : ℝ))) ^ 2 /
          (2 * (fgC1 C0 * √(1 + C0 ^ 2)) ^ 2) := by
      rw [Real.sq_sqrt (by positivity), hc2]
      have hmin : fgct k C0 c0 ≤ c0 / (4 * ((k : ℝ) + 1) * fgC1 C0 ^ 2 * (1 + C0 ^ 2)) := min_le_left _ _
      have e : ((k + 1 + d : ℕ) : ℝ) * (c0 * R ^ 2 / (2 * ((k : ℝ) + 1) * ((k + 1 + d : ℕ) : ℝ))) /
          (2 * (fgC1 C0 ^ 2 * (1 + C0 ^ 2))) =
          c0 / (4 * ((k : ℝ) + 1) * fgC1 C0 ^ 2 * (1 + C0 ^ 2)) * R ^ 2 := by
        field_simp <;> ring
      rw [e]
      exact mul_le_mul_of_nonneg_right hmin (sq_nonneg R)
    have := Real.exp_le_exp.mpr (neg_le_neg hexp)
    linarith
  -- (3) Lemma B(b) for `∑ (U_i² - 1)` (`|v| > R` with `‖t‖ ≤ R`)
  have hb3 : μ1 E3 ≤ ENNReal.ofReal (2 * Real.exp (-(fgct k C0 c0 * R ^ 2))) := by
    rw [hμ1, hE3]
    have hmgf : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * Uf an x)) ∂(μWV.prod (gaussianReal 0 1)) ≤
        ENNReal.ofReal (Real.exp (√(1 + C0 ^ 2) ^ 2 * t ^ 2 / 2)) := by
      intro t
      have h0 : ∫ p, (fun _ : RowWV k => (1 : ℝ)) p * p.2 ∂μWV = 0 := by
        simpa [fgWVec_zero] using hEwV 0
      have hm := mgf_mult_U μWV hC0 zero_le_one (by rw [abs_of_pos han0]; exact han1)
        (fun _ => (1 : ℝ)) measurable_const
        (by filter_upwards [hbd] with p hp; exact ⟨le_refl _, hp.2⟩) h0 t
      rw [hsq2]
      calc ∫⁻ x, ENNReal.ofReal (Real.exp (t * Uf an x)) ∂(μWV.prod (gaussianReal 0 1))
          = ∫⁻ x, ENNReal.ofReal (Real.exp (t * ((fun _ : RowWV k => (1 : ℝ)) x.1 * (x.1.2 + an * x.2))))
              ∂(μWV.prod (gaussianReal 0 1)) := by
            refine lintegral_congr fun x => ?_
            simp only [Uf, one_mul]
        _ ≤ ENNReal.ofReal (Real.exp (1 ^ 2 * (1 + C0 ^ 2) * t ^ 2 / 2)) := hm
        _ = ENNReal.ofReal (Real.exp ((1 + C0 ^ 2) * t ^ 2 / 2)) := by rw [one_pow, one_mul]
    have hU2 : ∫ x, Uf an x ^ 2 ∂(μWV.prod (gaussianReal 0 1)) = 1 :=
      integral_Uf_sq μWV (by filter_upwards [hbd] with p hp; exact hp.2) hvar
    have hτ3pos : 0 < 3 * R / (4 * √((k + 1 + d : ℕ) : ℝ)) := by positivity
    have hτ31 : 3 * R / (4 * √((k + 1 + d : ℕ) : ℝ)) ≤ 1 := by
      rw [div_le_one (by positivity : (0 : ℝ) < 4 * √((k + 1 + d : ℕ) : ℝ))]
      linarith
    have h := subg_sq_mean_tail (measurable_Uf an) hsq1 hU2 hmgf hN1 hτ3pos hτ31
    refine h.trans (ENNReal.ofReal_le_ofReal ?_)
    have hexp : fgct k C0 c0 * R ^ 2 ≤ ((k + 1 + d : ℕ) : ℝ) * (3 * R / (4 * √((k + 1 + d : ℕ) : ℝ))) ^ 2 /
        (640 * √(1 + C0 ^ 2) ^ 4) := by
      have hc4 : √(1 + C0 ^ 2) ^ 4 = (1 + C0 ^ 2) ^ 2 := by
        rw [show √(1 + C0 ^ 2) ^ 4 = (√(1 + C0 ^ 2) ^ 2) ^ 2 by ring, hsq2]
      have hNτ : ((k + 1 + d : ℕ) : ℝ) * (3 * R / (4 * √((k + 1 + d : ℕ) : ℝ))) ^ 2 = 9 * R ^ 2 / 16 := by
        rw [div_pow, mul_pow, mul_pow, Real.sq_sqrt hNpos.le]
        field_simp <;> ring
      rw [hNτ, hc4]
      have hmin : fgct k C0 c0 ≤ 1 / (1138 * (1 + C0 ^ 2) ^ 2) := min_le_right _ _
      have hpos : (0 : ℝ) < (1 + C0 ^ 2) ^ 2 := by positivity
      have h1 : 1 / (1138 * (1 + C0 ^ 2) ^ 2) * R ^ 2 ≤ 9 * R ^ 2 / 16 / (640 * (1 + C0 ^ 2) ^ 2) := by
        rw [div_mul_eq_mul_div, one_mul, div_div,
          div_le_div_iff₀ (by positivity : (0 : ℝ) < 1138 * (1 + C0 ^ 2) ^ 2)
            (by positivity : (0 : ℝ) < 16 * (640 * (1 + C0 ^ 2) ^ 2))]
        nlinarith [mul_nonneg (sq_nonneg R) hpos.le]
      exact (mul_le_mul_of_nonneg_right hmin (sq_nonneg R)).trans h1
    have := Real.exp_le_exp.mpr (neg_le_neg hexp)
    linarith
  -- the union bound
  have hq1 : (0 : ℝ) ≤ 2 * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ))) := by positivity
  have hq2 : (0 : ℝ) ≤ 2 * Real.exp (-(fgct k C0 c0 * R ^ 2)) := by positivity
  have hX : (0 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) *
      (((k + 1 : ℕ) : ℝ) * (2 * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ))))) := by positivity
  have hY : (0 : ℝ) ≤ ((k + 1 : ℕ) : ℝ) * (2 * Real.exp (-(fgct k C0 c0 * R ^ 2))) := by positivity
  calc μ1 {r : Fin (k + 1 + d) → Row1 k |
        tvPF an (fun i => (r i).1) (fun i => (r i).2) ∈ (boxR (k + 1) R)ᶜ}
      ≤ μ1 (((⋃ a, ⋃ b, E1 a b) ∪ ⋃ b, E2 b) ∪ E3) := measure_mono hsub
    _ ≤ μ1 (⋃ a, ⋃ b, E1 a b) + μ1 (⋃ b, E2 b) + μ1 E3 :=
        (measure_union_le _ _).trans (add_le_add (measure_union_le _ _) le_rfl)
    _ ≤ (∑ a, ∑ b, μ1 (E1 a b)) + (∑ b, μ1 (E2 b)) + μ1 E3 := by
        refine add_le_add (add_le_add ?_ (measure_iUnion_fintype_le _ _)) le_rfl
        exact (measure_iUnion_fintype_le _ _).trans
          (Finset.sum_le_sum fun a _ => measure_iUnion_fintype_le _ _)
    _ ≤ (∑ _a : Fin (k + 1), ∑ _b : Fin (k + 1),
            ENNReal.ofReal (2 * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ))))) +
          (∑ _b : Fin (k + 1), ENNReal.ofReal (2 * Real.exp (-(fgct k C0 c0 * R ^ 2)))) +
          ENNReal.ofReal (2 * Real.exp (-(fgct k C0 c0 * R ^ 2))) :=
        add_le_add (add_le_add (Finset.sum_le_sum fun a _ => Finset.sum_le_sum fun b _ => hb1 a b)
          (Finset.sum_le_sum fun b _ => hb2 b)) hb3
    _ = ENNReal.ofReal (((k + 1 : ℕ) : ℝ) *
            (((k + 1 : ℕ) : ℝ) * (2 * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ))))) +
          ((k + 1 : ℕ) : ℝ) * (2 * Real.exp (-(fgct k C0 c0 * R ^ 2))) +
          2 * Real.exp (-(fgct k C0 c0 * R ^ 2))) := by
        rw [Finset.sum_congr rfl fun a _ => sum_const_ofReal (k + 1) hq1,
          sum_const_ofReal (k + 1) (mul_nonneg (Nat.cast_nonneg _) hq1), sum_const_ofReal (k + 1) hq2,
          ENNReal.ofReal_add (add_nonneg hX hY) hq2, ENNReal.ofReal_add hX hY]
    _ = ENNReal.ofReal (fgCt k * Real.exp (-(fgct k C0 c0 * R ^ 2)) +
          fgCW k * Real.exp (-(fgcW k C0 c0 * ((k + 1 + d : ℕ) : ℝ)))) := by
        congr 1
        unfold fgCt fgCW
        rw [Nat.cast_succ]
        ring

end Tail

end FGS

/-! ## 10. Assembly -/

open FGS in
/-- **The step data from `(FG)`**: under `CandidateProjection tr Q P` and `FamilyFG tr Q k C₀ c₀ a₀`, for every
`n ≥ n_K = max{k+6, 24, 64(k+1)²}` there is an `FGStepRep tr P k C₀ c₀ a₀ n` (Steps 1, 2, 3-law, 4 of
`A4_cor2g_part2.tex`). -/
theorem fgStepRep_of_familyFG (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (k : ℕ) (C0 c0 a0 : ℝ)
    (hCP : CandidateProjection tr Q P) (hFG : FamilyFG tr Q k C0 c0 a0) (n : ℕ) (hn : fgnK k ≤ n) :
    Nonempty (FGStepRep tr P k C0 c0 a0 n) := by
  obtain ⟨hC0, hc0, ha0, ha01, hfam⟩ := hFG
  have hnK : k + 6 ≤ n ∧ 24 ≤ n ∧ 64 * (k + 1) ^ 2 ≤ n := by
    unfold fgnK at hn
    obtain ⟨h1, h2⟩ := max_le_iff.mp hn
    obtain ⟨h3, h4⟩ := max_le_iff.mp h2
    exact ⟨h1, h3, h4⟩
  obtain ⟨μWV, m, Bn, Ln, an, hprob, hbd, hlam, han0, hEwV, hvar, hQn⟩ := hfam n (by omega)
  obtain ⟨d, rfl⟩ : ∃ d, n = k + 1 + d := ⟨n - (k + 1), by omega⟩
  have hd5 : 5 ≤ d := by omega
  have hd3 : 3 ≤ d := by omega
  have hd1 : 1 ≤ d := by omega
  have hn1 : 2 * (k + 1) ≤ k + 1 + d := by nlinarith [hnK.2.2]
  have hn2 : 64 * (k + 1) ^ 2 ≤ k + 1 + d := hnK.2.2
  have hanpos : 0 < an := lt_of_lt_of_le ha0 han0
  have han1 : an ≤ 1 := by
    have hV : 0 ≤ ∫ p, p.2 ^ 2 ∂μWV := integral_nonneg fun p => sq_nonneg _
    nlinarith
  have hQ : Q (k + 1 + d) =
      (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map (rowPF tr (k + 1 + d) Bn Ln an) := hQn
  haveI : IsProbabilityMeasure (refLaw k d) := refLaw_isProb hd3
  refine ⟨{ ΩW := Fin (k + 1 + d) → RowWV k
            mΩ := inferInstance
            μW := Measure.pi fun _ : Fin (k + 1 + d) => μWV
            μW_prob := inferInstance
            pW := pWKer k d an
            gW := Kernel.const _ (refLaw k d)
            pW_markov := inferInstance
            gW_markov := inferInstance
            K := fun ω y B => fgKer tr Bn Ln ω y B
            K_le_one := fun ω y B => prob_le_one
            repr_P := fun B hB => repr_P_eq tr Q P hCP hd1 μWV Bn Ln an hQ B hB
            repr_G := fun B hB => repr_G_eq tr Q P hCP hd3 μWV Bn Ln an hQ B hB
            dens_P := fun ω A hA => pW_dens hd5 ha0 han0 han1 ω A hA
            dens_G := fun ω => by
              rw [Kernel.const_apply, Nat.add_sub_cancel_left] <;> rfl
            tail := fun R hR1 hR2 =>
              tail_bound μWV hC0 hc0 hbd hlam hanpos han1 hEwV hvar hd1 hn1 hn2 R hR1 hR2 }⟩

/-- **Proposition 5.1(a), unconditional** (`A4_cor2g_part2.tex` Steps 1–5): `CandidateProjection` and `(FG)` give
inequality `(K)` with `C_K = max{C_p/c_g + C_t, e^{c_t}, C_t + C_W}`, `c_K = min{c_W, c_t/64}`,
`γ = c_t/(5 + c_t)`, `n_K = max{k + 6, 24, 64(k+1)²}`, all depending only on `(k, C₀, c₀, a₀)`.
No `GammaA42` and no `FGStepRep` hypothesis. -/
theorem prop_family_fg_implies_K (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (k : ℕ) (C0 c0 a0 : ℝ)
    (hCP : CandidateProjection tr Q P) (hFG : FamilyFG tr Q k C0 c0 a0) :
    TransferIneqK tr P (fgCK k C0 c0 a0) (fgcK k C0 c0) (fgγ k C0 c0) (fgnK k) :=
  prop_family_fg_implies_K_of_rep tr Q P k C0 c0 a0 hFG
    (fun n hn => fgStepRep_of_familyFG tr Q P k C0 c0 a0 hCP hFG n hn)

end Cor2G
end SmcBvs
