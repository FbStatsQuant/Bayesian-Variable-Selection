import SmcBvs.Cor2G.Part1.DistInst
import SmcBvs.Posterior.GaussInt

/-!
# Corollary 2G, Part I(i): the posterior residual `P1DistPostResidual`

This file proves `P1Inst.P1DistPostResidual` and hence the unconditional Part I(i)
(`cor2g_part1_dist_uncond`, exact signed type of `SmcBvs.cor2g_part1_dist`). The draw space below is attached to
the row setting `P1Inst.mkRow` through `P1Inst.mkRed` (`LEAN_SKETCH_PART1.md` v5 §2.2); the row quantities
(`QF`, `DdF`, `sy2F`, `wF`, `ctrF`, `rV`, `excF`, …) are those of `Part1/RowInst.lean`.

## Construction
* **Draw space** `DrT p = Σ S : Finset (Fin p), ℝ × (S → ℝ)`: a model `S`, the raw-scale variance `V = s_y² v`
  and the standardised coefficients `θ ∈ ℝ^S` (`vDF d = V` if `V > 0`, else `1`, so `vD > 0` everywhere).
* **Capped posterior** `postF D m = Z⁻¹ • Σ_{S ∈ Ω, |S| ≤ m} (ρ_S).map (emb D S)`, `Z = postNum D (|S| ≤ m)`,
  `ρ_S = (Leb|_{v>0} ⊗ Leb_S).withDensity (joint D S θ v)`, `emb D S (v, θ) = ⟨S, (s_y² v, θ)⟩`.
  `lintegral_postF` reduces every integral to the iterated integrals of `postNum`.
* `chiD = s_y² (θ - m_S)ᵀ H_S (θ - m_S) / (n vD)` (the full Mahalanobis form, `= χ²_{|S|}` given `(S, v)`),
  `muErr = 2 vD chiD + 2 ctr` (so `muErr_le` is definitional),
  `dHd = √((vD - 1)² + (ε̄² + muErr/n)/2)` on `ℰ₃(q, 1/8)` and `1` off it (so (D8) is definitional, by
  `E3_mono`).

## Proved facts
* closed form `post_model` (via `joint_lintegral`, `ell = κ_D π(S) m(S)`), `post_out`, measurability, positivity;
* `Gup`/`Glo`: the Gamma MGF from `lem_IGint_lintegral` (`(b + Q/2)/v ∼ Gamma(ν, 1)` given `S`), with equality;
* `chiM`: the Gaussian scaling `∫ e^{q/(4nv)} slab·lik = 2^{|S|/2} ∫ slab·lik` (`lintegral_exp_neg_quad_shift`
  for `H/(nv)` and `H/(2nv)`), with equality;
* **domination**: on `ℰ₃(q, 1/8)` the population Hellinger bound
  `d_H² ≤ (V - 1)² + (ε̄² + muErr/n)/2` (`dH_sq_le_window`), from `hellAff_eq_integral`,
  `e^{-y} ≥ 1 - y`, `E_x Δ² = (ε̄ - z̄)² + Var(wᵀζ)` (`integral_wzs`, `integral_wzs_sq`, `variance_wzs`), the window
  inequality `ℰ₃` with `w = (β - β*) ∘ sd` (support `⊆ S ∪ S₀`, `|S ∪ S₀| ≤ s + m̄ ≤ q`), the in-sample bound
  `‖μ̂ - μ‖² ≤ 2 s_y² q/n + 2 ctr` and a scalar case analysis (`key_ineq`); off `ℰ₃`, `d_H ≤ 1 = dHd`.
-/

set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace Cor2G
namespace P1PostResid

/-! ## 0. Measurability on sigma types -/

section SigmaMeas

variable {ι : Type*} {β : ι → Type*} [∀ i, MeasurableSpace (β i)]

theorem measurableSet_sigma_iff' {s : Set (Sigma β)} :
    MeasurableSet s ↔ ∀ i, MeasurableSet (Sigma.mk i ⁻¹' s) :=
  MeasurableSpace.measurableSet_iInf

theorem measurable_sigmaMk' (i : ι) : Measurable (Sigma.mk i : β i → Sigma β) :=
  fun _ hs => measurableSet_sigma_iff'.1 hs i

theorem measurable_of_sigma' {γ : Type*} [MeasurableSpace γ] {f : Sigma β → γ}
    (h : ∀ i, Measurable fun z : β i => f ⟨i, z⟩) : Measurable f :=
  fun _ ht => measurableSet_sigma_iff'.2 fun i => h i ht

theorem measurableSet_sigma_index (P : ι → Prop) : MeasurableSet {d : Sigma β | P d.1} :=
  measurableSet_sigma_iff'.2 fun i => MeasurableSet.const (P i)

end SigmaMeas

/-! ## 1. Scalar and matrix helpers -/

section Helpers

lemma half_pow_rpow (k : ℕ) : ((1 / 2 : ℝ) ^ k) ^ (-(1 : ℝ) / 2) = (2 : ℝ) ^ ((k : ℝ) / 2) := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 2), one_div,
    Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 2), ← Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2)]
  congr 1
  ring

lemma fin_aux {x : ℝ≥0∞} (hx : x ≠ ⊤) {c : ℝ} (hc : 0 ≤ c) :
    x * ENNReal.ofReal c = ENNReal.ofReal (x.toReal * c) := by
  rw [ENNReal.ofReal_mul ENNReal.toReal_nonneg, ENNReal.ofReal_toReal hx]

lemma alg_aux' {W K w x s y : ℝ} (hW : W ≠ 0) (hK : K ≠ 0) :
    w * x * (s * y) = W * s / K * (w / W * (K * x * y)) := by
  symm
  calc W * s / K * (w / W * (K * x * y)) = (W / W) * (K / K) * (w * x * (s * y)) := by ring
    _ = w * x * (s * y) := by rw [div_self hW, div_self hK, one_mul, one_mul]

lemma gs_alg {s v l b Q : ℝ} (hs : s ≠ 0) :
    l * ((b * s + s * Q / 2) / (s * v)) = (1 - (1 - l)) * (b + Q / 2) / v := by
  calc l * ((b * s + s * Q / 2) / (s * v)) = (s / s) * ((1 - (1 - l)) * (b + Q / 2) / v) := by ring
    _ = _ := by rw [div_self hs, one_mul]

lemma gs_alg' {s v l b Q : ℝ} (hs : s ≠ 0) :
    l * -((b * s + s * Q / 2) / (s * v)) = (1 - (1 + l)) * (b + Q / 2) / v := by
  calc l * -((b * s + s * Q / 2) / (s * v)) = (s / s) * ((1 - (1 + l)) * (b + Q / 2) / v) := by ring
    _ = _ := by rw [div_self hs, one_mul]

lemma chi_alg {s q n v : ℝ} (hs : s ≠ 0) : 1 / 4 * (s * q / (n * (s * v))) = q / (4 * n * v) := by
  calc 1 / 4 * (s * q / (n * (s * v))) = (s / s) * (q / (4 * n * v)) := by ring
    _ = _ := by rw [div_self hs, one_mul]

lemma mu_alg {s q n V c : ℝ} (hV : V ≠ 0) : 2 * V * (s * q / (n * V)) + 2 * c = 2 * s * q / n + 2 * c := by
  calc 2 * V * (s * q / (n * V)) + 2 * c = (V / V) * (2 * s * q / n) + 2 * c := by ring
    _ = _ := by rw [div_self hV, one_mul]

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

lemma Hmat_quad (n : ℕ) (A : Matrix ι κ ℝ) (x : κ → ℝ) :
    x ⬝ᵥ Hmat n A *ᵥ x = ((n : ℝ) + 1) * ((A *ᵥ x) ⬝ᵥ (A *ᵥ x)) + x ⬝ᵥ x := by
  unfold Hmat
  rw [add_mulVec, smul_mulVec, one_mulVec, dotProduct_add, dotProduct_smul, smul_eq_mul, quad_G]

lemma Qscore_smul (n : ℕ) (A : Matrix ι κ ℝ) (c : ℝ) (Y : ι → ℝ) :
    Qscore n A (c • Y) = c ^ 2 * Qscore n A Y := by
  unfold Qscore
  simp only [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]
  ring

lemma slabMean_smul (n : ℕ) (A : Matrix ι κ ℝ) (c : ℝ) (Y : ι → ℝ) :
    slabMean n A (c • Y) = c • slabMean n A Y := by
  unfold slabMean
  rw [Matrix.mulVec_smul, Matrix.mulVec_smul]
  exact smul_comm _ _ _

/-- **The Gaussian scaling identity** (`χ²` MGF at `1/4` for the Mahalanobis form of the slab posterior):
`∫ e^{(θ-m)ᵀH(θ-m)/(4nv)} slab·lik dθ = 2^{k/2} ∫ slab·lik dθ`. -/
theorem chi_weight {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) {v : ℝ} (hv : 0 < v) :
    ∫⁻ θ : κ → ℝ, ENNReal.ofReal (Real.exp (((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y))
        / (4 * n * v)) * (slabG n A v θ * likG A Y v θ))
      = ENNReal.ofReal (2 ^ ((Fintype.card κ : ℝ) / 2)) *
        ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG n A v θ * likG A Y v θ) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hN : (0 : ℝ) < n * v := mul_pos hn' hv
  have hHpd : (Hmat n A).PosDef := posDef_Hmat n A
  have hB1pd : ((1 / ((n : ℝ) * v)) • Hmat n A).PosDef := hHpd.smul (one_div_pos.2 hN)
  have hB2pd : ((1 / (2 * ((n : ℝ) * v))) • Hmat n A).PosDef :=
    hHpd.smul (one_div_pos.2 (mul_pos two_pos hN))
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
      * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
      * Real.exp (-(Qscore n A Y) / (2 * v)) := ⟨_, rfl⟩
  have hC0 : 0 ≤ C := by rw [hC]; positivity
  have hpt : ∀ θ : κ → ℝ, slabG n A v θ * likG A Y v θ
      = C * Real.exp (-(((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y)) / (2 * (n * v)))) := by
    intro θ
    have hJ := J_eq_Qscore_add hn A Y θ
    have hexp : Real.exp (-(θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / (2 * n * v))
          * Real.exp (-((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)) / (2 * v))
        = Real.exp (-(Qscore n A Y) / (2 * v))
          * Real.exp (-(((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y)) / (2 * (n * v)))) := by
      rw [← Real.exp_add, ← Real.exp_add]
      congr 1
      have hr : (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) = Qscore n A Y
          + ((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y)) / n
          - (θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / n := by linarith
      rw [hr]
      ring
    unfold slabG likG
    rw [hC]
    calc _ = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
          * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
          * (Real.exp (-(θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / (2 * n * v))
            * Real.exp (-((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)) / (2 * v))) := by ring
      _ = _ := by rw [hexp]; ring
  have hq1 : ∀ θ : κ → ℝ, (θ - slabMean n A Y) ⬝ᵥ ((1 / ((n : ℝ) * v)) • Hmat n A) *ᵥ (θ - slabMean n A Y)
      = ((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y)) / (n * v) := by
    intro θ
    rw [smul_mulVec, dotProduct_smul, smul_eq_mul]
    ring
  have hq2 : ∀ θ : κ → ℝ,
      (θ - slabMean n A Y) ⬝ᵥ ((1 / (2 * ((n : ℝ) * v))) • Hmat n A) *ᵥ (θ - slabMean n A Y)
      = ((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y)) / (2 * (n * v)) := by
    intro θ
    rw [smul_mulVec, dotProduct_smul, smul_eq_mul]
    ring
  have e1 : ∀ θ : κ → ℝ, ENNReal.ofReal (slabG n A v θ * likG A Y v θ)
      = ENNReal.ofReal C * ENNReal.ofReal (Real.exp (-((θ - slabMean n A Y) ⬝ᵥ
          ((1 / ((n : ℝ) * v)) • Hmat n A) *ᵥ (θ - slabMean n A Y) / 2))) := by
    intro θ
    rw [hpt θ, hq1, ← ENNReal.ofReal_mul hC0]
    congr 1
    generalize (θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y) = q
    congr 2
    ring
  have e2 : ∀ θ : κ → ℝ, ENNReal.ofReal (Real.exp (((θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ
        (θ - slabMean n A Y)) / (4 * n * v)) * (slabG n A v θ * likG A Y v θ))
      = ENNReal.ofReal C * ENNReal.ofReal (Real.exp (-((θ - slabMean n A Y) ⬝ᵥ
          ((1 / (2 * ((n : ℝ) * v))) • Hmat n A) *ᵥ (θ - slabMean n A Y) / 2))) := by
    intro θ
    rw [hpt θ, hq2, ← ENNReal.ofReal_mul hC0]
    congr 1
    generalize (θ - slabMean n A Y) ⬝ᵥ Hmat n A *ᵥ (θ - slabMean n A Y) = q
    rw [show Real.exp (q / (4 * n * v)) * (C * Real.exp (-(q / (2 * (n * v)))))
        = C * (Real.exp (q / (4 * n * v)) * Real.exp (-(q / (2 * (n * v))))) by ring, ← Real.exp_add]
    congr 2
    ring
  simp_rw [e1, e2]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    lintegral_exp_neg_quad_shift hB1pd, lintegral_exp_neg_quad_shift hB2pd, Matrix.det_smul,
    Matrix.det_smul]
  have hdet : 0 < (Hmat n A).det := hHpd.det_pos
  have hsplit : (1 / (2 * ((n : ℝ) * v))) ^ Fintype.card κ * (Hmat n A).det
      = (1 / 2) ^ Fintype.card κ * ((1 / ((n : ℝ) * v)) ^ Fintype.card κ * (Hmat n A).det) := by
    rw [show (1 : ℝ) / (2 * ((n : ℝ) * v)) = 1 / 2 * (1 / ((n : ℝ) * v)) by ring, mul_pow]
    ring
  have hX : 0 ≤ (1 / ((n : ℝ) * v)) ^ Fintype.card κ * (Hmat n A).det :=
    (mul_pos (pow_pos (one_div_pos.2 hN) _) hdet).le
  rw [hsplit, Real.mul_rpow (pow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2) _) hX, half_pow_rpow, ← ENNReal.ofReal_mul hC0,
    ← ENNReal.ofReal_mul hC0,
    ← ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ 2 ^ ((Fintype.card κ : ℝ) / 2))]
  congr 1
  ring

end Helpers

/-! ## 2. The draw space and the draw-level quantities -/

/-- The draw space: a model `S`, the raw-scale variance `V = s_y² v` and the standardised `θ ∈ ℝ^S`. -/
abbrev DrT (p : ℕ) : Type := Σ S : Finset (Fin p), ℝ × (S → ℝ)

section Draw

variable {n p : ℕ}

/-- The (raw-scale) variance of a draw, positive everywhere. -/
def vDF (d : DrT p) : ℝ := if 0 < d.2.1 then d.2.1 else 1

/-- The slab minimiser on the standardised response, `m_S = n H_S⁻¹ X_Sᵀ y`. -/
def mstd (D : Data n p) (S : Finset (Fin p)) : S → ℝ := slabMean n (Aof D S) (ystd D)

/-- The Mahalanobis form `(θ - m_S)ᵀ H_S (θ - m_S)`. -/
def qF (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) : ℝ :=
  (θ - mstd D S) ⬝ᵥ Hmat n (Aof D S) *ᵥ (θ - mstd D S)

/-- `chiD = s_y² q / (n vD)` (`= q/(n v)` on the support of the posterior). -/
def chiDF (D : Data n p) (d : DrT p) : ℝ := sy D ^ 2 * qF D d.1 d.2.2 / (n * vDF d)

/-- The embedding of a standardised draw `(v, θ)` of model `S`. -/
def emb (D : Data n p) (S : Finset (Fin p)) (z : ℝ × (S → ℝ)) : DrT p := ⟨S, (sy D ^ 2 * z.1, z.2)⟩

lemma vDF_pos (d : DrT p) : 0 < vDF d := by
  unfold vDF
  split_ifs with h
  · exact h
  · exact one_pos

lemma vDF_emb {D : Data n p} {S : Finset (Fin p)} {v : ℝ} (θ : S → ℝ) (hV : 0 < sy D ^ 2 * v) :
    vDF (emb D S (v, θ)) = sy D ^ 2 * v := by
  show (if 0 < sy D ^ 2 * v then sy D ^ 2 * v else 1) = sy D ^ 2 * v
  rw [if_pos hV]

lemma chiDF_emb {D : Data n p} {S : Finset (Fin p)} {v : ℝ} (θ : S → ℝ) (hV : 0 < sy D ^ 2 * v) :
    chiDF D (emb D S (v, θ)) = sy D ^ 2 * qF D S θ / (n * (sy D ^ 2 * v)) := by
  show sy D ^ 2 * qF D S θ / (n * vDF (emb D S (v, θ))) = _
  rw [vDF_emb θ hV]

lemma qF_nonneg (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) : 0 ≤ qF D S θ := by
  unfold qF
  rw [Hmat_quad]
  exact add_nonneg (mul_nonneg (by positivity) (dot_self_nonneg'' _)) (dot_self_nonneg'' _)

lemma chiDF_nonneg (D : Data n p) (d : DrT p) : 0 ≤ chiDF D d :=
  div_nonneg (mul_nonneg (sq_nonneg _) (qF_nonneg D d.1 d.2.2))
    (mul_nonneg (Nat.cast_nonneg _) (vDF_pos d).le)

lemma measurable_vDF : Measurable (vDF : DrT p → ℝ) := by
  refine measurable_of_sigma' fun S => ?_
  show Measurable fun z : ℝ × (S → ℝ) => if 0 < z.1 then z.1 else 1
  exact Measurable.ite (measurableSet_lt measurable_const measurable_fst) measurable_fst measurable_const

lemma measurable_qF (D : Data n p) (S : Finset (Fin p)) : Measurable (qF D S) := by
  refine Continuous.measurable ?_
  unfold qF dotProduct Matrix.mulVec
  fun_prop

lemma measurable_chiDF (D : Data n p) : Measurable (chiDF D) := by
  refine measurable_of_sigma' fun S => ?_
  show Measurable fun z : ℝ × (S → ℝ) => sy D ^ 2 * qF D S z.2 / (n * vDF (⟨S, z⟩ : DrT p))
  exact (measurable_const.mul ((measurable_qF D S).comp measurable_snd)).div
    (measurable_const.mul (measurable_vDF.comp (measurable_sigmaMk' S)))

lemma measurable_emb (D : Data n p) (S : Finset (Fin p)) : Measurable (emb D S) :=
  (measurable_sigmaMk' S).comp ((measurable_const.mul measurable_fst).prodMk measurable_snd)

lemma measurableSet_slice (S : Finset (Fin p)) : MeasurableSet {d : DrT p | d.1 = S} :=
  measurableSet_sigma_index (fun S' => S' = S)

end Draw

/-! ## 3. Measurability of the joint density -/

section JointMeas

variable {n p : ℕ}

lemma measurable_igDens' (a b : ℝ) : Measurable (igDens a b) := by
  unfold igDens
  first
  | exact Measurable.ite measurableSet_Ioi
      ((measurable_const.mul (measurable_id.pow_const _)).mul
        (Real.measurable_exp.comp (measurable_const.div measurable_id))) measurable_const
  | exact Measurable.ite measurableSet_Ioi (by fun_prop) measurable_const

lemma measurable_slabDens' (D : Data n p) (S : Finset (Fin p)) :
    Measurable fun z : ℝ × (S → ℝ) => slabDens D S z.1 z.2 := by
  have hq : Measurable fun θ : S → ℝ => θ ⬝ᵥ (gram D S + 1) *ᵥ θ := by
    refine Continuous.measurable ?_
    unfold dotProduct Matrix.mulVec
    fun_prop
  unfold slabDens
  first
  | exact (measurable_const.mul ((measurable_const.mul measurable_fst).pow_const _)).mul
      (Real.measurable_exp.comp ((hq.comp measurable_snd).neg.div (measurable_const.mul measurable_fst)))
  | fun_prop

lemma measurable_lik' (D : Data n p) (S : Finset (Fin p)) :
    Measurable fun z : ℝ × (S → ℝ) => lik D S z.2 z.1 := by
  have hr : Measurable fun θ : S → ℝ => ∑ i, (ystd D i - XSθ D S θ i) ^ 2 := by
    refine Continuous.measurable ?_
    unfold XSθ
    fun_prop
  unfold lik
  first
  | exact ((measurable_const.mul measurable_fst).pow_const _).mul
      (Real.measurable_exp.comp ((hr.comp measurable_snd).neg.div (measurable_const.mul measurable_fst)))
  | fun_prop

lemma measurable_joint' (D : Data n p) (S : Finset (Fin p)) :
    Measurable fun z : ℝ × (S → ℝ) => joint D S z.2 z.1 := by
  have h1 := measurable_slabDens' D S
  have h2 : Measurable fun z : ℝ × (S → ℝ) => igDens a0 b0 z.1 := (measurable_igDens' a0 b0).comp measurable_fst
  have h3 := measurable_lik' D S
  unfold joint
  first
  | exact ((measurable_const.mul h1).mul h2).mul h3
  | fun_prop

end JointMeas

/-! ## 4. The capped posterior on draws -/

section Post

variable {n p : ℕ}

/-- `Ω^w(D) = {S ∈ Ω : |S| ≤ m}`. -/
def Fcap (D : Data n p) (m : ℕ) : Finset (Finset (Fin p)) := (Omega D).filter fun S => S.card ≤ m

/-- The normalising constant `postNum D (|S| ≤ m)`. -/
def Zc (D : Data n p) (m : ℕ) : ℝ≥0∞ := postNum D (fun S _ _ => S.card ≤ m)

/-- The unnormalised joint law of `(v, θ)` given `S`. -/
def rho (D : Data n p) (S : Finset (Fin p)) : Measure (ℝ × (S → ℝ)) :=
  ((volume.restrict (Set.Ioi (0 : ℝ))).prod (volume : Measure (S → ℝ))).withDensity
    fun z => ENNReal.ofReal (joint D S z.2 z.1)

/-- **The size-capped posterior `Π^w` as a measure on draws.** -/
def postF (D : Data n p) (m : ℕ) : Measure (DrT p) :=
  (Zc D m)⁻¹ • ∑ S ∈ Fcap D m, (rho D S).map (emb D S)

/-- `Ω^w` as in `RowSetting.Omw`. -/
def OmwF (n p m : ℕ) : Finset (Finset (Fin p)) :=
  (Finset.univ : Finset (Finset (Fin p))).filter fun S => S.card ≤ min m (capK n p)

lemma Zc_pos (hn : 1 ≤ n) (D : Data n p) (m : ℕ) : 0 < Zc D m := (postNum_cap_pos_lt_top hn D m).1

lemma Zc_lt_top (hn : 1 ≤ n) (D : Data n p) (m : ℕ) : Zc D m < ⊤ := (postNum_cap_pos_lt_top hn D m).2

lemma Zc_eq (hn : 1 ≤ n) (D : Data n p) (m : ℕ) :
    Zc D m = ∑ S ∈ Fcap D m, ENNReal.ofReal (modelPrior D S * mS D S) := by
  unfold Zc postNum Fcap
  rw [Finset.sum_filter]
  refine Finset.sum_congr rfl fun S _ => ?_
  by_cases h : S.card ≤ m
  · simp only [h, ↓reduceIte]
    exact joint_lintegral hn D S
  · simp only [h, ↓reduceIte, lintegral_zero]

lemma inner_joint (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) (v : ℝ) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (modelPrior D S * mS D S) * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v) := by
  simp_rw [joint_eq, ENNReal.ofReal_mul (modelPrior_nonneg D S)]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, inner_u hn D S v]
  ring

/-- **Integrals against `postF`** reduce to the iterated integrals of `postNum`. -/
theorem lintegral_postF (D : Data n p) (m : ℕ) {f : DrT p → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ d, f d ∂(postF D m) = (Zc D m)⁻¹ * ∑ S ∈ Fcap D m,
      ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, f (emb D S (v, θ)) * ENNReal.ofReal (joint D S θ v) := by
  unfold postF
  rw [lintegral_smul_measure, lintegral_finsetSum_measure, smul_eq_mul]
  congr 1
  refine Finset.sum_congr rfl fun S _ => ?_
  have hfe : Measurable fun z : ℝ × (S → ℝ) => f (emb D S z) := hf.comp (measurable_emb D S)
  have hj : Measurable fun z : ℝ × (S → ℝ) => ENNReal.ofReal (joint D S z.2 z.1) :=
    (measurable_joint' D S).ennreal_ofReal
  rw [lintegral_map hf (measurable_emb D S), rho, lintegral_withDensity_eq_lintegral_mul _ hj hfe,
    lintegral_prod _ (hj.mul hfe).aemeasurable]
  refine lintegral_congr fun v => lintegral_congr fun θ => ?_
  first
  | exact mul_comm _ _
  | (simp only [Pi.mul_apply]; exact mul_comm _ _)

/-- Integrals over a slice `{d | d.1 = S}`. -/
theorem setLIntegral_slice (D : Data n p) (m : ℕ) {S : Finset (Fin p)} (hS : S ∈ Fcap D m)
    {f : DrT p → ℝ≥0∞} (hf : Measurable f) :
    ∫⁻ d in {d : DrT p | d.1 = S}, f d ∂(postF D m) = (Zc D m)⁻¹ *
      ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, f (emb D S (v, θ)) * ENNReal.ofReal (joint D S θ v) := by
  rw [← lintegral_indicator (measurableSet_slice S),
    lintegral_postF D m (hf.indicator (measurableSet_slice S))]
  congr 1
  rw [Finset.sum_eq_single S]
  · refine lintegral_congr fun v => lintegral_congr fun θ => ?_
    rw [Set.indicator_of_mem (show emb D S (v, θ) ∈ {d : DrT p | d.1 = S} from rfl)]
  · intro S' _ hne
    have h0 : ∀ (v : ℝ) (θ : S' → ℝ), {d : DrT p | d.1 = S}.indicator f (emb D S' (v, θ)) = 0 :=
      fun v θ => Set.indicator_of_notMem (show emb D S' (v, θ) ∉ {d : DrT p | d.1 = S} from hne) f
    simp only [h0, zero_mul, lintegral_zero]
  · intro h
    exact absurd hS h

lemma postF_slice (hn : 1 ≤ n) (D : Data n p) (m : ℕ) {S : Finset (Fin p)} (hS : S ∈ Fcap D m) :
    postF D m {d | d.1 = S} = (Zc D m)⁻¹ * ENNReal.ofReal (modelPrior D S * mS D S) := by
  have h := setLIntegral_slice D m hS (f := fun _ => (1 : ℝ≥0∞)) measurable_const
  rw [setLIntegral_one] at h
  rw [h]
  simp only [one_mul]
  rw [joint_lintegral hn D S]

lemma slice_ne_top (hn : 1 ≤ n) (D : Data n p) (m : ℕ) (S : Finset (Fin p)) :
    (Zc D m)⁻¹ * ENNReal.ofReal (modelPrior D S * mS D S) ≠ ⊤ :=
  ENNReal.mul_ne_top (ENNReal.inv_ne_top.2 (Zc_pos hn D m).ne') ENNReal.ofReal_ne_top

lemma postF_univ (hn : 1 ≤ n) (D : Data n p) (m : ℕ) : postF D m Set.univ = 1 := by
  rw [← lintegral_one, lintegral_postF D m (f := fun _ => (1 : ℝ≥0∞)) measurable_const]
  simp only [one_mul, joint_lintegral hn D]
  rw [← Zc_eq hn D m]
  exact ENNReal.inv_mul_cancel (Zc_pos hn D m).ne' (Zc_lt_top hn D m).ne

lemma retained_univ {D : Data n p} (hret : pret D = p) : retained D = Finset.univ :=
  Finset.eq_univ_of_card _ (by rw [Fintype.card_fin]; exact hret)

lemma mem_Fcap_iff {D : Data n p} (hret : pret D = p) (m : ℕ) (S : Finset (Fin p)) :
    S ∈ Fcap D m ↔ S.card ≤ min m (capK n p) := by
  unfold Fcap Omega
  rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_powerset, retained_univ hret, hret, le_min_iff]
  exact ⟨fun h => ⟨h.2, h.1.2⟩, fun h => ⟨⟨Finset.subset_univ _, h.2⟩, h.1⟩⟩

lemma Fcap_eq {D : Data n p} (hret : pret D = p) (m : ℕ) : Fcap D m = OmwF n p m := by
  ext S
  rw [mem_Fcap_iff hret, OmwF, Finset.mem_filter]
  exact ⟨fun h => ⟨Finset.mem_univ _, h⟩, fun h => h.2⟩

/-- `post_out`. -/
theorem postF_out (hn : 1 ≤ n) {D : Data n p} (hret : pret D = p) (m : ℕ) :
    postF D m {d | d.1 ∉ OmwF n p m} = 0 := by
  have hs : MeasurableSet {d : DrT p | d.1 ∉ OmwF n p m} :=
    measurableSet_sigma_index (fun S => S ∉ OmwF n p m)
  rw [← lintegral_indicator_one hs, lintegral_postF D m (measurable_one.indicator hs)]
  have hz : ∀ S ∈ Fcap D m, ∀ (v : ℝ) (θ : S → ℝ),
      {d : DrT p | d.1 ∉ OmwF n p m}.indicator (1 : DrT p → ℝ≥0∞) (emb D S (v, θ)) = 0 := by
    intro S hS v θ
    have hSO : S ∈ OmwF n p m := by rw [← Fcap_eq hret m]; exact hS
    exact Set.indicator_of_notMem
      (show emb D S (v, θ) ∉ {d : DrT p | d.1 ∉ OmwF n p m} from fun h => h hSO) _
  rw [Finset.sum_eq_zero, mul_zero]
  intro S hS
  simp only [hz S hS, zero_mul, lintegral_zero]

/-- Slice integrals of functions of `v` only. -/
theorem slice_v (hn : 1 ≤ n) (D : Data n p) (m : ℕ) {S : Finset (Fin p)} (hS : S ∈ Fcap D m)
    {f : DrT p → ℝ≥0∞} (hf : Measurable f) {h : ℝ → ℝ≥0∞} (hh : ∀ v, h v ≠ ⊤)
    (hfh : ∀ v, 0 < v → ∀ θ : S → ℝ, f (emb D S (v, θ)) = h v) :
    ∫⁻ d in {d : DrT p | d.1 = S}, f d ∂(postF D m) = (Zc D m)⁻¹ *
      (ENNReal.ofReal (modelPrior D S * mS D S) *
        ∫⁻ v in Set.Ioi (0 : ℝ), h v * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)) := by
  rw [setLIntegral_slice D m hS hf]
  congr 1
  have e : ∀ v ∈ Set.Ioi (0 : ℝ),
      ∫⁻ θ : S → ℝ, f (emb D S (v, θ)) * ENNReal.ofReal (joint D S θ v)
        = ENNReal.ofReal (modelPrior D S * mS D S) *
          (h v * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)) := by
    intro v hv
    have e1 : ∀ θ : S → ℝ, f (emb D S (v, θ)) * ENNReal.ofReal (joint D S θ v)
        = h v * ENNReal.ofReal (joint D S θ v) := fun θ => by rw [hfh v hv θ]
    simp_rw [e1]
    rw [lintegral_const_mul' _ _ (hh v), inner_joint hn D S v]
    ring
  rw [setLIntegral_congr_fun measurableSet_Ioi e, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]

/-- The Gamma MGF: `∫ e^{(1-c)b/v} IG(ν, b)(v) dv = c^{-ν}` for `c > 0`. -/
theorem ig_mgf {ν b c : ℝ} (hν : 0 < ν) (hb : 0 < b) (hc : 0 < c) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (Real.exp ((1 - c) * b / v)) * ENNReal.ofReal (igDens ν b v)
      = ENNReal.ofReal (c ^ (-ν)) := by
  have hG := Real.Gamma_pos_of_pos hν
  have hbG : 0 ≤ b ^ ν / Real.Gamma ν := div_nonneg (Real.rpow_nonneg hb.le _) hG.le
  have e : ∀ v ∈ Set.Ioi (0 : ℝ),
      ENNReal.ofReal (Real.exp ((1 - c) * b / v)) * ENNReal.ofReal (igDens ν b v)
        = ENNReal.ofReal (b ^ ν / Real.Gamma ν) * ENNReal.ofReal (v ^ (-ν - 1) * Real.exp (-(c * b) / v)) := by
    intro v hv
    have hv0 : 0 < v := hv
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← ENNReal.ofReal_mul hbG]
    congr 1
    simp only [igDens, hv0, ↓reduceIte]
    have hx : Real.exp ((1 - c) * b / v) * Real.exp (-b / v) = Real.exp (-(c * b) / v) := by
      rw [← Real.exp_add]
      congr 1
      ring
    calc Real.exp ((1 - c) * b / v) * (b ^ ν / Real.Gamma ν * v ^ (-ν - 1) * Real.exp (-b / v))
        = b ^ ν / Real.Gamma ν * v ^ (-ν - 1) * (Real.exp ((1 - c) * b / v) * Real.exp (-b / v)) := by ring
      _ = _ := by rw [hx]; ring
  rw [setLIntegral_congr_fun measurableSet_Ioi e, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    lem_IGint_lintegral hν (mul_pos hc hb), ← ENNReal.ofReal_mul hbG]
  congr 1
  rw [Real.mul_rpow hc.le hb.le]
  have hbb : b ^ ν * b ^ (-ν) = 1 := by rw [← Real.rpow_add hb]; simp
  calc b ^ ν / Real.Gamma ν * (Real.Gamma ν * (c ^ (-ν) * b ^ (-ν)))
      = (b ^ ν * b ^ (-ν)) * (Real.Gamma ν / Real.Gamma ν) * c ^ (-ν) := by ring
    _ = c ^ (-ν) := by rw [hbb, div_self hG.ne']; ring

/-- The `χ²` weight on the joint density. -/
theorem chi_joint (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {v : ℝ} (hv : 0 < v) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (Real.exp (qF D S θ / (4 * n * v))) * ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (2 ^ ((S.card : ℝ) / 2)) * ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) := by
  have hc : 0 ≤ modelPrior D S * igDens a0 b0 v :=
    mul_nonneg (modelPrior_nonneg D S) (igDens_nonneg a0_pos b0_pos.le v)
  have hj : ∀ θ : S → ℝ, joint D S θ v = (modelPrior D S * igDens a0 b0 v) *
      (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) := by
    intro θ
    rw [← slabDens_eq, ← lik_eq]
    unfold joint
    ring
  have e1 : ∀ θ : S → ℝ, ENNReal.ofReal (Real.exp (qF D S θ / (4 * n * v))) * ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (modelPrior D S * igDens a0 b0 v) * ENNReal.ofReal (Real.exp (qF D S θ / (4 * n * v))
          * (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ)) := by
    intro θ
    rw [hj θ, ENNReal.ofReal_mul hc, ENNReal.ofReal_mul (Real.exp_pos _).le]
    ring
  have e2 : ∀ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) = ENNReal.ofReal (modelPrior D S * igDens a0 b0 v) *
      ENNReal.ofReal (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) := by
    intro θ
    rw [hj θ, ENNReal.ofReal_mul hc]
  simp_rw [e1, e2]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have hw : ∫⁻ θ : S → ℝ, ENNReal.ofReal (Real.exp (qF D S θ / (4 * n * v))
        * (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ))
      = ENNReal.ofReal (2 ^ ((S.card : ℝ) / 2)) *
        ∫⁻ θ : S → ℝ, ENNReal.ofReal (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) := by
    have h := chi_weight hn (Aof D S) (ystd D) hv
    simp only [Fintype.card_coe] at h
    exact h
  rw [hw]
  ring

end Post

/-! ## 5. Links to the concrete quantities of `P1Inst` -/

section Links

variable {tr : TruthSeq} {n : ℕ}

lemma colSub_Xmat {p : ℕ} (D : Data n p) (S : Finset (Fin p)) : colSub (Xmat D) S = Aof D S := by
  ext i j
  rfl

lemma ycV_eq {p : ℕ} (D : Data n p) (hsy : sy D ≠ 0) : P1Inst.ycV D = sy D • ystd D := by
  funext i
  simp only [P1Inst.ycV, ystd, Pi.smul_apply, smul_eq_mul]
  field_simp

lemma QF_eq {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n))) :
    P1Inst.QF (tr := tr) D S = sy D ^ 2 * QS D S := by
  unfold P1Inst.QF
  rw [colSub_Xmat, ycV_eq D hsy, Qscore_smul]
  rfl

/-- The constant of `m(S)`. -/
def K0n (n : ℕ) : ℝ :=
  (2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0)

lemma K0n_pos (n : ℕ) : 0 < K0n n := by
  have h1 := b0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos a0_pos
  have h5 : 0 < Real.pi ^ ((n : ℝ) / 2) := Real.rpow_pos_of_pos Real.pi_pos _
  have h6 : 0 < (2 * b0) ^ a0 := Real.rpow_pos_of_pos (by linarith) _
  unfold K0n
  exact div_pos (mul_pos h6 h3) (mul_pos h5 h4)

lemma mS_eq_K0n {p : ℕ} (D : Data n p) (S : Finset (Fin p)) :
    mS D S = K0n n * DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n)) := rfl

/-- The posterior weight `ℓ(S)` of `mkRed`. -/
def ellF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  P1Inst.wF (tr.p n) S.card * P1Inst.DdF (tr := tr) D S ^ (-(1 / 2 : ℝ)) *
    (2 * (b0 * P1Inst.sy2F D) + P1Inst.QF (tr := tr) D S) ^ (-nuPost n)

/-- The proportionality constant `ℓ(S) = κ_D π(S) m(S)`. -/
def kappaF (D : Data n (tr.p n)) : ℝ := WK n (tr.p n) * (sy D ^ 2) ^ (-nuPost n) / K0n n

lemma kappaF_pos {D : Data n (tr.p n)} (hsy : 0 < sy D) : 0 < kappaF D :=
  div_pos (mul_pos (WK_pos n _) (Real.rpow_pos_of_pos (pow_pos hsy 2) _)) (K0n_pos n)

lemma ell_eq (hn : 2 ≤ n) {D : Data n (tr.p n)} (hret : pret D = tr.p n) (hsy : 0 < sy D)
    (S : Finset (Fin (tr.p n))) : ellF D S = kappaF D * (modelPrior D S * mS D S) := by
  have hn1 : 1 ≤ n := by omega
  have hWK : WK n (tr.p n) ≠ 0 := (WK_pos n _).ne'
  have hK0 : K0n n ≠ 0 := (K0n_pos n).ne'
  have hQ : 0 ≤ 2 * b0 + QS D S := by
    have := QS_nonneg hn1 D S
    have := b0_pos
    linarith
  have hD : P1Inst.DdF (tr := tr) D S = DS D S := by
    unfold P1Inst.DdF DS
    rw [colSub_Xmat]
  have hQF : P1Inst.QF (tr := tr) D S = sy D ^ 2 * QS D S := QF_eq hsy.ne' S
  have hmP : modelPrior D S = wPrior (tr.p n) S.card / WK n (tr.p n) := by
    unfold modelPrior
    rw [hret, varpi_eq]
  have hcard : S.card ≤ tr.p n := (Finset.card_le_univ S).trans_eq (Fintype.card_fin _)
  have hw : P1Inst.wF (tr.p n) S.card = wPrior (tr.p n) S.card := by
    unfold P1Inst.wF
    rw [if_pos hcard]
  have hb : 2 * (b0 * P1Inst.sy2F D) + sy D ^ 2 * QS D S = sy D ^ 2 * (2 * b0 + QS D S) := by
    unfold P1Inst.sy2F
    ring
  have he : (-(1 / 2 : ℝ)) = -(1 : ℝ) / 2 := by ring
  unfold ellF kappaF
  rw [hD, hQF, hb, Real.mul_rpow (sq_nonneg _) hQ, hw, hmP, he, mS_eq_K0n]
  exact alg_aux' hWK hK0

lemma hret_of {D : Data n (tr.p n)} (h : ¬ P1Inst.excF (tr := tr) D) : pret D = tr.p n := by
  by_contra h'
  exact h (Or.inr h')

lemma ssd_pos'' (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne
      exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

lemma sy_pos_of (hn : 2 ≤ n) {D : Data n (tr.p n)} (h : ¬ P1Inst.excF (tr := tr) D) : 0 < sy D :=
  ssd_pos'' hn fun hc => h (Or.inl (Or.inr hc))

/-- `post_model`. -/
theorem postF_model (hn : 2 ≤ n) {D : Data n (tr.p n)} (hret : pret D = tr.p n) (hsy : 0 < sy D) (m : ℕ)
    {S : Finset (Fin (tr.p n))} (hS : S ∈ OmwF n (tr.p n) m) :
    postF D m {d | d.1 = S} =
      ENNReal.ofReal (ellF (tr := tr) D S / ∑ S' ∈ OmwF n (tr.p n) m, ellF (tr := tr) D S') := by
  have hn1 : 1 ≤ n := by omega
  have hFO : Fcap D m = OmwF n (tr.p n) m := Fcap_eq hret m
  have hSF : S ∈ Fcap D m := by rw [hFO]; exact hS
  rw [postF_slice hn1 D m hSF]
  have hpos : ∀ T : Finset (Fin (tr.p n)), 0 ≤ modelPrior D T * mS D T := fun T =>
    mul_nonneg (modelPrior_nonneg D T) (mS_pos hn1 D T).le
  have hZ : Zc D m = ENNReal.ofReal (∑ T ∈ Fcap D m, modelPrior D T * mS D T) := by
    rw [Zc_eq hn1 D m, ENNReal.ofReal_sum_of_nonneg fun T _ => hpos T]
  have hSum : 0 < ∑ T ∈ Fcap D m, modelPrior D T * mS D T := by
    have h := Zc_pos hn1 D m
    rw [hZ] at h
    exact ENNReal.ofReal_pos.1 h
  have hell : ∀ T : Finset (Fin (tr.p n)), ellF (tr := tr) D T = kappaF D * (modelPrior D T * mS D T) :=
    fun T => ell_eq hn hret hsy T
  simp_rw [hell]
  rw [← Finset.mul_sum, mul_div_mul_left _ _ (kappaF_pos hsy).ne', ← hFO, hZ,
    ENNReal.ofReal_div_of_pos hSum, ENNReal.div_eq_inv_mul]

lemma ctrF_nonneg (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 0 ≤ P1Inst.ctrF (tr := tr) D S :=
  dot_self_nonneg'' _

end Links

/-! ## 6. `Gup`, `Glo`, `chiM` -/

section MGF

variable {tr : TruthSeq} {n : ℕ}

lemma measurable_GS (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (l : ℝ) :
    Measurable fun d : DrT (tr.p n) =>
      ENNReal.ofReal (Real.exp (l * ((b0 * P1Inst.sy2F D + P1Inst.QF (tr := tr) D S / 2) / vDF d))) :=
  (Real.measurable_exp.comp (measurable_const.mul (measurable_const.div measurable_vDF))).ennreal_ofReal

lemma measurable_GS' (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (l : ℝ) :
    Measurable fun d : DrT (tr.p n) =>
      ENNReal.ofReal (Real.exp (l * -((b0 * P1Inst.sy2F D + P1Inst.QF (tr := tr) D S / 2) / vDF d))) :=
  (Real.measurable_exp.comp (measurable_const.mul (measurable_const.div measurable_vDF).neg)).ennreal_ofReal

/-- `Gup` (with equality). -/
theorem Gup_aux (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : 0 < sy D) (m : ℕ)
    {S : Finset (Fin (tr.p n))} (hS : S ∈ Fcap D m) {l : ℝ} (hl1 : l < 1) :
    ∫⁻ d in {d : DrT (tr.p n) | d.1 = S},
        ENNReal.ofReal (Real.exp (l * ((b0 * P1Inst.sy2F D + P1Inst.QF (tr := tr) D S / 2) / vDF d)))
          ∂(postF D m)
      ≤ ENNReal.ofReal ((postF D m {d | d.1 = S}).toReal * (1 - l) ^ (-nuPost n)) := by
  have hn1 : 1 ≤ n := by omega
  have hc : 0 < 1 - l := by linarith
  have hs : sy D ^ 2 ≠ 0 := (pow_pos hsy 2).ne'
  have hfh : ∀ v, 0 < v → ∀ θ : S → ℝ,
      ENNReal.ofReal (Real.exp (l * ((b0 * P1Inst.sy2F D + P1Inst.QF (tr := tr) D S / 2) /
          vDF (emb D S (v, θ)))))
        = ENNReal.ofReal (Real.exp ((1 - (1 - l)) * bPost D S / v)) := by
    intro v hv θ
    have hV : 0 < sy D ^ 2 * v := mul_pos (pow_pos hsy 2) hv
    rw [vDF_emb θ hV, QF_eq hsy.ne' S]
    congr 2
    exact gs_alg hs
  refine le_of_eq ?_
  rw [slice_v hn1 D m hS (measurable_GS D S l)
    (h := fun v => ENNReal.ofReal (Real.exp ((1 - (1 - l)) * bPost D S / v)))
    (fun v => ENNReal.ofReal_ne_top) hfh]
  rw [ig_mgf (nuPost_pos n) (bPost_pos hn1 D S) hc, postF_slice hn1 D m hS,
    ← fin_aux (slice_ne_top hn1 D m S) (Real.rpow_nonneg hc.le _)]
  ring

/-- `Glo` (with equality). -/
theorem Glo_aux (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : 0 < sy D) (m : ℕ)
    {S : Finset (Fin (tr.p n))} (hS : S ∈ Fcap D m) {l : ℝ} (hl0 : 0 ≤ l) :
    ∫⁻ d in {d : DrT (tr.p n) | d.1 = S},
        ENNReal.ofReal (Real.exp (l * -((b0 * P1Inst.sy2F D + P1Inst.QF (tr := tr) D S / 2) / vDF d)))
          ∂(postF D m)
      ≤ ENNReal.ofReal ((postF D m {d | d.1 = S}).toReal * (1 + l) ^ (-nuPost n)) := by
  have hn1 : 1 ≤ n := by omega
  have hc : 0 < 1 + l := by linarith
  have hs : sy D ^ 2 ≠ 0 := (pow_pos hsy 2).ne'
  have hfh : ∀ v, 0 < v → ∀ θ : S → ℝ,
      ENNReal.ofReal (Real.exp (l * -((b0 * P1Inst.sy2F D + P1Inst.QF (tr := tr) D S / 2) /
          vDF (emb D S (v, θ)))))
        = ENNReal.ofReal (Real.exp ((1 - (1 + l)) * bPost D S / v)) := by
    intro v hv θ
    have hV : 0 < sy D ^ 2 * v := mul_pos (pow_pos hsy 2) hv
    rw [vDF_emb θ hV, QF_eq hsy.ne' S]
    congr 2
    exact gs_alg' hs
  refine le_of_eq ?_
  rw [slice_v hn1 D m hS (measurable_GS' D S l)
    (h := fun v => ENNReal.ofReal (Real.exp ((1 - (1 + l)) * bPost D S / v)))
    (fun v => ENNReal.ofReal_ne_top) hfh]
  rw [ig_mgf (nuPost_pos n) (bPost_pos hn1 D S) hc, postF_slice hn1 D m hS,
    ← fin_aux (slice_ne_top hn1 D m S) (Real.rpow_nonneg hc.le _)]
  ring

/-- `chiM` (with equality). -/
theorem chiM_aux (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : 0 < sy D) (m : ℕ)
    {S : Finset (Fin (tr.p n))} (hS : S ∈ Fcap D m) :
    ∫⁻ d in {d : DrT (tr.p n) | d.1 = S}, ENNReal.ofReal (Real.exp (1 / 4 * chiDF D d)) ∂(postF D m)
      ≤ ENNReal.ofReal ((postF D m {d | d.1 = S}).toReal * 2 ^ ((S.card : ℝ) / 2)) := by
  have hn1 : 1 ≤ n := by omega
  have hs : sy D ^ 2 ≠ 0 := (pow_pos hsy 2).ne'
  have hf : Measurable fun d : DrT (tr.p n) => ENNReal.ofReal (Real.exp (1 / 4 * chiDF D d)) :=
    (Real.measurable_exp.comp (measurable_const.mul (measurable_chiDF D))).ennreal_ofReal
  refine le_of_eq ?_
  rw [setLIntegral_slice D m hS hf]
  have hin : ∀ v ∈ Set.Ioi (0 : ℝ),
      ∫⁻ θ : S → ℝ, ENNReal.ofReal (Real.exp (1 / 4 * chiDF D (emb D S (v, θ)))) *
          ENNReal.ofReal (joint D S θ v)
        = ENNReal.ofReal (2 ^ ((S.card : ℝ) / 2)) * ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) := by
    intro v hv
    have hv0 : 0 < v := hv
    have hV : 0 < sy D ^ 2 * v := mul_pos (pow_pos hsy 2) hv0
    have e : ∀ θ : S → ℝ, 1 / 4 * chiDF D (emb D S (v, θ)) = qF D S θ / (4 * n * v) := by
      intro θ
      rw [chiDF_emb θ hV]
      exact chi_alg hs
    simp_rw [e]
    exact chi_joint hn1 D S hv0
  rw [setLIntegral_congr_fun measurableSet_Ioi hin, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    joint_lintegral hn1 D S, postF_slice hn1 D m hS,
    ← fin_aux (slice_ne_top hn1 D m S) (by positivity : (0 : ℝ) ≤ 2 ^ ((S.card : ℝ) / 2))]
  ring

end MGF

/-! ## 7. The Hellinger bound on `ℰ₃(q, 1/8)` -/

section Hell

variable {tr : TruthSeq} {n : ℕ}

lemma meas_fittedMean' {p : ℕ} (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) :
    Measurable (fittedMean D S θ) := by
  unfold fittedMean
  fun_prop

lemma meas_trueMean' (tr : TruthSeq) (n : ℕ) : Measurable (tr.trueMean n) := by
  unfold TruthSeq.trueMean
  fun_prop

lemma dH_nonneg' (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) :
    0 ≤ dH tr n D S θ v := Real.sqrt_nonneg _

lemma dH_le_one' (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) :
    dH tr n D S θ v ≤ 1 := by
  unfold dH hellinger
  rw [Real.sqrt_le_one]
  exact sub_le_self _ ENNReal.toReal_nonneg

/-- The scalar core of (D8). -/
lemma key_ineq {A V T EB ED : ℝ} (hV : 0 < V) (hA0 : 0 < A) (hA1 : A ≤ 1)
    (hAb : 1 - A ≤ (V - 1) ^ 2) (hT : 0 ≤ T) (hEB0 : 0 ≤ EB)
    (hEB : 1 - ED / (4 * (V + 1)) ≤ EB) (hED : ED ≤ 24 / 5 * T) :
    1 - A * EB ≤ (V - 1) ^ 2 + T := by
  have hV1 : 0 < V + 1 := by linarith
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y = ED / (4 * (V + 1)) := ⟨_, rfl⟩
  rw [← hy] at hEB
  have hy1 : y ≤ 6 / 5 * T / (V + 1) := by
    rw [hy, div_le_div_iff₀ (by linarith : (0 : ℝ) < 4 * (V + 1)) hV1]
    nlinarith [mul_le_mul_of_nonneg_right hED hV1.le]
  have h1 : 1 - A * EB ≤ 1 - A + A * y := by
    nlinarith [mul_le_mul_of_nonneg_left hEB hA0.le]
  have h2 : 1 - A * EB ≤ 1 := by nlinarith [mul_nonneg hA0.le hEB0]
  by_cases hVc : 1 / 5 ≤ V
  · have hyT : y ≤ T := by
      have : 6 / 5 * T / (V + 1) ≤ T := by
        rw [div_le_iff₀ hV1]
        nlinarith [mul_le_mul_of_nonneg_left (show (6 : ℝ) / 5 ≤ V + 1 by linarith) hT]
      linarith
    have hAy : A * y ≤ A * T := mul_le_mul_of_nonneg_left hyT hA0.le
    have hAT : A * T ≤ T := mul_le_of_le_one_left hT hA1
    linarith
  · push_neg at hVc
    have hy2 : y ≤ 6 / 5 * T := by
      have : 6 / 5 * T / (V + 1) ≤ 6 / 5 * T := div_le_self (mul_nonneg (by norm_num) hT) (by linarith)
      linarith
    have hAy : A * y ≤ A * (6 / 5 * T) := mul_le_mul_of_nonneg_left hy2 hA0.le
    by_cases hT1 : 1 - (V - 1) ^ 2 ≤ T
    · linarith
    · push_neg at hT1
      by_cases hAc : A * (6 / 5) ≤ 1
      · have : A * (6 / 5 * T) ≤ T := by
          have := mul_le_mul_of_nonneg_right hAc hT
          linarith [show A * (6 / 5 * T) = A * (6 / 5) * T by ring]
        linarith
      · push_neg at hAc
        have hAT : A * (6 / 5 * T) ≤ 6 / 5 * T := mul_le_of_le_one_left (mul_nonneg (by norm_num) hT) hA1
        nlinarith [sq_nonneg V]

/-- In-sample bound: `‖μ̂ - μ‖² ≤ 2 s_y² q/n + 2 ctr`. -/
theorem insample_le (hn : 1 ≤ n) (D : Data n (tr.p n)) (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n)))
    (θ : S → ℝ) :
    ∑ i, centMean D (fun j => betaOrig D S θ j - tr.β n j) i ^ 2 ≤
      2 * sy D ^ 2 * qF D S θ / n + 2 * P1Inst.ctrF (tr := tr) D S := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hcm : ∀ i, centMean D (fun j => betaOrig D S θ j - tr.β n j) i
      = sy D * (Aof D S *ᵥ (θ - mstd D S)) i - P1Inst.rV (tr := tr) D S i := by
    intro i
    have h1 : centMean D (fun j => betaOrig D S θ j - tr.β n j) i
        = centMean D (betaOrig D S θ) i - muVec D (tr.β n) i := by
      simp only [centMean, muVec]
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring
    have h2 : centMean D (betaOrig D S θ) i = sy D * (Aof D S *ᵥ θ) i := by
      rw [← fitCent_eq]
      unfold fitCent
      rw [XSθ_eq]
    have h3 : P1Inst.rV (tr := tr) D S i = muVec D (tr.β n) i - sy D * (Aof D S *ᵥ mstd D S) i := by
      unfold P1Inst.rV
      rw [colSub_Xmat, ycV_eq D hsy, slabMean_smul, Matrix.mulVec_smul]
      rfl
    rw [h1, h2, h3, Matrix.mulVec_sub, Pi.sub_apply]
    ring
  have hq : (n : ℝ) * ((Aof D S *ᵥ (θ - mstd D S)) ⬝ᵥ (Aof D S *ᵥ (θ - mstd D S))) ≤ qF D S θ := by
    unfold qF
    rw [Hmat_quad]
    nlinarith [dot_self_nonneg'' (θ - mstd D S), dot_self_nonneg'' (Aof D S *ᵥ (θ - mstd D S))]
  have hq' : (Aof D S *ᵥ (θ - mstd D S)) ⬝ᵥ (Aof D S *ᵥ (θ - mstd D S)) ≤ qF D S θ / n := by
    rw [le_div_iff₀ hn']
    linarith
  calc ∑ i, centMean D (fun j => betaOrig D S θ j - tr.β n j) i ^ 2
      = ∑ i, (sy D * (Aof D S *ᵥ (θ - mstd D S)) i - P1Inst.rV (tr := tr) D S i) ^ 2 :=
        Finset.sum_congr rfl fun i _ => by rw [hcm i]
    _ ≤ ∑ i, (2 * sy D ^ 2 * ((Aof D S *ᵥ (θ - mstd D S)) i * (Aof D S *ᵥ (θ - mstd D S)) i)
          + 2 * (P1Inst.rV (tr := tr) D S i * P1Inst.rV (tr := tr) D S i)) :=
        Finset.sum_le_sum fun i _ => by
          nlinarith [sq_nonneg (sy D * (Aof D S *ᵥ (θ - mstd D S)) i + P1Inst.rV (tr := tr) D S i)]
    _ = 2 * sy D ^ 2 * ((Aof D S *ᵥ (θ - mstd D S)) ⬝ᵥ (Aof D S *ᵥ (θ - mstd D S)))
          + 2 * P1Inst.ctrF (tr := tr) D S := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
        rfl
    _ ≤ 2 * sy D ^ 2 * qF D S θ / n + 2 * P1Inst.ctrF (tr := tr) D S := by
        have h := mul_le_mul_of_nonneg_left hq' (by positivity : (0 : ℝ) ≤ 2 * sy D ^ 2)
        have e : 2 * sy D ^ 2 * (qF D S θ / n) = 2 * sy D ^ 2 * qF D S θ / n := by ring
        linarith

/-- **(D8) with the window inequality.** On `ℰ₃(q, 1/8)`, for a draw `(S, θ, v)` with `|S ∪ S₀| ≤ q` and
`V = s_y² v > 0`: `d_H² ≤ (V - 1)² + (ε̄² + muErr/n)/2`, `muErr = 2 s_y² q_S(θ)/n + 2 ctr_S`. -/
theorem dH_sq_le_window (P : P1Par) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hn : 1 ≤ n) {D : Data n (tr.p n)} (hE : EventE3 tr n (P.q n) (1 / 8) D) (hsy : sy D ≠ 0)
    {S : Finset (Fin (tr.p n))} (hSq : (S ∪ tr.S0 n).card ≤ P.q n) (θ : S → ℝ) {v : ℝ}
    (hV : 0 < sy D ^ 2 * v) :
    dH tr n D S θ v ^ 2 ≤ (sy D ^ 2 * v - 1) ^ 2 +
      (resBar (tr := tr) D ^ 2 + (2 * sy D ^ 2 * qF D S θ / n + 2 * P1Inst.ctrF (tr := tr) D S) / n) / 2 := by
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  -- the coefficient difference `c = β - β*` and its standardised version `w`
  obtain ⟨c, hc⟩ : ∃ c : Fin (tr.p n) → ℝ, c = fun j => betaOrig D S θ j - tr.β n j := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w : Fin (tr.p n) → ℝ, w = fun j => c j * tr.sd n j := ⟨_, rfl⟩
  have hLx : ∀ x : Fin (tr.p n) → ℝ, tr.wz n w x = ∑ j, c j * (x j - tr.mean n j) := by
    intro x
    simp only [hw, TruthSeq.wz, TruthSeq.zeta]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hsd : tr.sd n j ≠ 0 := (Real.sqrt_pos.2 (hvar j)).ne'
    calc c j * tr.sd n j * ((x j - tr.mean n j) / tr.sd n j)
        = c j * (x j - tr.mean n j) * (tr.sd n j / tr.sd n j) := by ring
      _ = c j * (x j - tr.mean n j) := by rw [div_self hsd, mul_one]
  obtain ⟨Lb, hLb⟩ : ∃ Lb : ℝ, Lb = ∑ j, c j * (xbar D j - tr.mean n j) := ⟨_, rfl⟩
  have hkey : ∀ (a b c' : ℝ), (n : ℝ)⁻¹ * (a * (b - n * c')) = a * (b / n - c') := by
    intro a b c'
    calc (n : ℝ)⁻¹ * (a * (b - n * c')) = a * (b / n) - a * c' * ((n : ℝ)⁻¹ * n) := by ring
      _ = a * (b / n - c') := by rw [inv_mul_cancel₀ hn0]; ring
  have hmean : (n : ℝ)⁻¹ * ∑ i, tr.wz n w (D i).1 = Lb := by
    simp_rw [hLx]
    rw [Finset.sum_comm, Finset.mul_sum, hLb]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    simp only [xbar, smean, xcol]
    exact hkey _ _ _
  have hcm : ∀ i, centMean D c i = tr.wz n w (D i).1 - Lb := by
    intro i
    rw [hLx, hLb]
    unfold centMean
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [xcol]
    ring
  -- the population discrepancy `Δ(x) = (ε̄ - z̄) + wᵀζ(x)`
  have hΔ : ∀ x : Fin (tr.p n) → ℝ,
      fittedMean D S θ x - tr.trueMean n x = (resBar (tr := tr) D - Lb) + tr.wz n w x := by
    intro x
    have hy : ∀ i, yraw D i = tr.α n + ∑ j, xcol D j i * tr.β n j + resVec (tr := tr) D i := by
      intro i
      simp only [resVec, candRes, TruthSeq.trueMean, yraw, xcol]
      ring
    have hyb := ybar_model (by omega : n ≠ 0) D (tr.α n) (tr.β n) (resVec (tr := tr) D) hy
    have hsm : smean (resVec (tr := tr) D) = resBar (tr := tr) D := by
      unfold smean resBar
      rw [div_eq_inv_mul]
    rw [hsm, hα] at hyb
    have key : ∑ j, (x j - xbar D j) * betaOrig D S θ j - ∑ j, x j * tr.β n j + ∑ j, xbar D j * tr.β n j
        = tr.wz n w x - Lb := by
      rw [hLx x, hLb, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [hc]
      ring
    unfold fittedMean TruthSeq.trueMean
    rw [hyb, hα]
    linarith [key]
  -- the support of `w`
  have hsupp : (Finset.univ.filter fun j => w j ≠ 0).card ≤ P.q n := by
    refine le_trans (Finset.card_le_card ?_) hSq
    intro j hj
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
    rw [Finset.mem_union]
    by_contra hns
    push_neg at hns
    apply hj
    have h1 : betaOrig D S θ j = 0 := by simp [betaOrig, hns.1]
    have h2 : tr.β n j = 0 := by simpa [TruthSeq.S0] using hns.2
    simp [hw, hc, h1, h2]
  obtain ⟨hE1, hE2⟩ := hE w hsupp
  obtain ⟨Var, hVar⟩ : ∃ V : ℝ, V = variance (tr.wz n w) (tr.Px n) := ⟨_, rfl⟩
  rw [← hVar] at hE1 hE2
  have hVar0 : 0 ≤ Var := by rw [hVar]; exact variance_nonneg _ _
  -- moments of `wᵀζ`
  have hI1 : Integrable (tr.wz n w) (tr.Px n) := integrable_wzs hL2 w
  have hI2 : Integrable (fun x => tr.wz n w x ^ 2) (tr.Px n) := integrable_wzs_sq hL2 w
  have h0 : ∫ x, tr.wz n w x ∂(tr.Px n) = 0 := integral_wzs hL2 w
  have hV2 : ∫ x, tr.wz n w x ^ 2 ∂(tr.Px n) = Var := by
    rw [hVar]
    exact (integral_wzs_sq hL2 w).trans (variance_wzs hL2 w).symm
  have hΔf : (fun x => (fittedMean D S θ x - tr.trueMean n x) ^ 2)
      = fun x => (resBar (tr := tr) D - Lb) ^ 2 +
          (2 * (resBar (tr := tr) D - Lb) * tr.wz n w x + tr.wz n w x ^ 2) := by
    funext x
    rw [hΔ x]
    ring
  have hIa : Integrable (fun x => 2 * (resBar (tr := tr) D - Lb) * tr.wz n w x) (tr.Px n) :=
    hI1.const_mul _
  have hIb : Integrable (fun x => 2 * (resBar (tr := tr) D - Lb) * tr.wz n w x + tr.wz n w x ^ 2)
      (tr.Px n) := hIa.add hI2
  have hIc : Integrable (fun x => (resBar (tr := tr) D - Lb) ^ 2 +
      (2 * (resBar (tr := tr) D - Lb) * tr.wz n w x + tr.wz n w x ^ 2)) (tr.Px n) :=
    (integrable_const _).add hIb
  have hint : Integrable (fun x => (fittedMean D S θ x - tr.trueMean n x) ^ 2) (tr.Px n) := by
    rw [hΔf]
    exact hIc
  have hED : ∫ x, (fittedMean D S θ x - tr.trueMean n x) ^ 2 ∂(tr.Px n)
      = (resBar (tr := tr) D - Lb) ^ 2 + Var := by
    rw [hΔf, integral_add (integrable_const _) hIb, integral_add hIa hI2, integral_const_mul, h0, hV2]
    simp only [integral_const, probReal_univ, smul_eq_mul, one_mul, mul_zero, zero_add]
  -- sample facts on `ℰ₃`
  obtain ⟨muE, hmuE⟩ : ∃ M : ℝ, M = 2 * sy D ^ 2 * qF D S θ / n + 2 * P1Inst.ctrF (tr := tr) D S :=
    ⟨_, rfl⟩
  rw [← hmuE]
  have hSum : ∑ i, centMean D c i ^ 2 ≤ muE := by
    rw [hmuE, hc]
    exact insample_le hn D hsy S θ
  have hsamp : ∑ i, centMean D c i ^ 2 = ∑ i, tr.wz n w (D i).1 ^ 2 - n * Lb ^ 2 := by
    simp_rw [hcm]
    have hs : ∑ i, tr.wz n w (D i).1 = n * Lb := by
      rw [← hmean, ← mul_assoc, mul_inv_cancel₀ hn0, one_mul]
    have e : ∀ i, (tr.wz n w (D i).1 - Lb) ^ 2
        = tr.wz n w (D i).1 ^ 2 - 2 * Lb * tr.wz n w (D i).1 + Lb ^ 2 := fun i => by ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, hs, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  have hmu0 : 0 ≤ muE := le_trans (Finset.sum_nonneg fun i _ => sq_nonneg _) hSum
  have hMn0 : 0 ≤ muE / n := div_nonneg hmu0 hnpos.le
  have hs2 : (n : ℝ) * ((n : ℝ)⁻¹ * ∑ i, tr.wz n w (D i).1 ^ 2) = ∑ i, tr.wz n w (D i).1 ^ 2 := by
    rw [← mul_assoc, mul_inv_cancel₀ hn0, one_mul]
  have hMn : (n : ℝ) * (muE / n) = muE := by field_simp
  have f3 : (n : ℝ)⁻¹ * ∑ i, tr.wz n w (D i).1 ^ 2 - Lb ^ 2 ≤ muE / n := by
    have h1 : (n : ℝ) * ((n : ℝ)⁻¹ * ∑ i, tr.wz n w (D i).1 ^ 2 - Lb ^ 2) ≤ n * (muE / n) := by
      have hSumq' : ∑ i, tr.wz n w (D i).1 ^ 2 - n * Lb ^ 2 ≤ muE := by rw [← hsamp]; exact hSum
      rw [mul_sub, hs2, hMn]
      linarith
    exact le_of_mul_le_mul_left h1 hnpos
  have f1 : 7 / 8 * Var ≤ (n : ℝ)⁻¹ * ∑ i, tr.wz n w (D i).1 ^ 2 := by
    have := (abs_le.1 hE1).1
    linarith
  have f2 : Lb ^ 2 ≤ Var / 64 := by
    rw [hmean] at hE2
    have h := pow_le_pow_left₀ (abs_nonneg Lb) hE2 2
    rw [sq_abs, mul_pow, Real.sq_sqrt hVar0] at h
    linarith
  have hEDle : (resBar (tr := tr) D - Lb) ^ 2 + Var
      ≤ 24 / 5 * ((resBar (tr := tr) D ^ 2 + muE / n) / 2) := by
    nlinarith [sq_nonneg (resBar (tr := tr) D + Lb), sq_nonneg (resBar (tr := tr) D)]
  -- the Hellinger affinity
  have hm1 := meas_fittedMean' D S θ
  have hm2 := meas_trueMean' tr n
  have hdH : dH tr n D S θ v = hellinger (tr.Px n) (fittedMean D S θ) (sy D ^ 2 * v) (tr.trueMean n) 1 := by
    unfold dH sigma2Orig
    rw [hσ, one_pow]
  rw [hdH, hellinger_sq (tr.Px n) hm1 hm2, hellAff_eq_integral (tr.Px n) hm1 hm2 hV one_pos,
    integral_const_mul]
  have hAb : 1 - affA (sy D ^ 2 * v) 1 ≤ (sy D ^ 2 * v - 1) ^ 2 := by
    have hb := pointwise_bound hV one_pos 0
    have hB0 : affB (sy D ^ 2 * v) 1 0 = 1 := by
      unfold affB
      simp
    have hmin : min (1 : ℝ) ((0 : ℝ) ^ 2 / (4 * 1)) = 0 := by
      rw [show ((0 : ℝ) ^ 2 / (4 * 1)) = 0 by norm_num]
      exact min_eq_right zero_le_one
    rw [hB0, mul_one, div_one, hmin, add_zero] at hb
    exact hb
  have hBm : Measurable fun x => affB (sy D ^ 2 * v) 1 (fittedMean D S θ x - tr.trueMean n x) := by
    unfold affB
    fun_prop
  have hBi : Integrable (fun x => affB (sy D ^ 2 * v) 1 (fittedMean D S θ x - tr.trueMean n x)) (tr.Px n) :=
    integrable_of_unit_bound (tr.Px n) hBm (fun x => (affB_pos _ _ _).le)
      (fun x => affB_le_one hV one_pos _)
  have hEB0 : 0 ≤ ∫ x, affB (sy D ^ 2 * v) 1 (fittedMean D S θ x - tr.trueMean n x) ∂(tr.Px n) :=
    integral_nonneg fun x => (affB_pos _ _ _).le
  have hEB : 1 - (∫ x, (fittedMean D S θ x - tr.trueMean n x) ^ 2 ∂(tr.Px n)) / (4 * (sy D ^ 2 * v + 1))
      ≤ ∫ x, affB (sy D ^ 2 * v) 1 (fittedMean D S θ x - tr.trueMean n x) ∂(tr.Px n) := by
    have hdiv : Integrable (fun x => (fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * (sy D ^ 2 * v + 1)))
        (tr.Px n) := hint.div_const _
    have hsub : Integrable (fun x => 1 - (fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * (sy D ^ 2 * v + 1)))
        (tr.Px n) := (integrable_const 1).sub hdiv
    have hlow : ∫ x, (1 - (fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * (sy D ^ 2 * v + 1))) ∂(tr.Px n)
        = 1 - (∫ x, (fittedMean D S θ x - tr.trueMean n x) ^ 2 ∂(tr.Px n)) / (4 * (sy D ^ 2 * v + 1)) := by
      rw [integral_sub (integrable_const 1) hdiv, integral_div]
      simp only [integral_const, probReal_univ, smul_eq_mul, one_mul]
    rw [← hlow]
    refine integral_mono hsub hBi fun x => ?_
    have h := Real.add_one_le_exp (-((fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * (sy D ^ 2 * v + 1))))
    show 1 - (fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * (sy D ^ 2 * v + 1))
      ≤ Real.exp (-(fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * (sy D ^ 2 * v + 1)))
    rw [neg_div]
    linarith
  exact key_ineq hV (affA_pos hV one_pos) (affA_le_one hV one_pos) hAb
    (div_nonneg (add_nonneg (sq_nonneg _) hMn0) two_pos.le) hEB0 hEB (by rw [hED]; exact hEDle)

end Hell

/-! ## 8. `muErr`, `dHd` and the domination -/

section Dom

variable {tr : TruthSeq} {n : ℕ}

/-- `muErr = 2 vD chiD + 2 ctr`. -/
def muErrF (D : Data n (tr.p n)) (d : DrT (tr.p n)) : ℝ :=
  2 * vDF d * chiDF D d + 2 * P1Inst.ctrF (tr := tr) D d.1

open Classical in
/-- `dHd = √((vD - 1)² + (ε̄² + muErr/n)/2)` on `ℰ₃(q, 1/8)`, `1` off it. -/
def dHdF (P : P1Par) (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) : DrT (tr.p n) → ℝ :=
  if EventE3 tr n (P.q n) (1 / 8) D then
    fun d => Real.sqrt ((vDF d - 1) ^ 2 + (resBar (tr := tr) D ^ 2 + muErrF (tr := tr) D d / n) / 2)
  else fun _ => 1

lemma muErrF_nonneg (D : Data n (tr.p n)) (d : DrT (tr.p n)) : 0 ≤ muErrF (tr := tr) D d :=
  add_nonneg (mul_nonneg (mul_nonneg zero_le_two (vDF_pos d).le) (chiDF_nonneg D d))
    (mul_nonneg zero_le_two (ctrF_nonneg D d.1))

lemma muErrF_emb (hn : 1 ≤ n) {D : Data n (tr.p n)} {S : Finset (Fin (tr.p n))} {v : ℝ} (θ : S → ℝ)
    (hV : 0 < sy D ^ 2 * v) :
    muErrF (tr := tr) D (emb D S (v, θ)) = 2 * sy D ^ 2 * qF D S θ / n + 2 * P1Inst.ctrF (tr := tr) D S := by
  show 2 * vDF (emb D S (v, θ)) * chiDF D (emb D S (v, θ)) + 2 * P1Inst.ctrF (tr := tr) D S = _
  rw [chiDF_emb θ hV, vDF_emb θ hV]
  exact mu_alg hV.ne'

lemma dHdF_of (P : P1Par) {D : Data n (tr.p n)} (hE : EventE3 tr n (P.q n) (1 / 8) D) (d : DrT (tr.p n)) :
    dHdF P tr D d = Real.sqrt ((vDF d - 1) ^ 2 + (resBar (tr := tr) D ^ 2 + muErrF (tr := tr) D d / n) / 2) := by
  unfold dHdF
  split_ifs with h
  · rfl
  · exact absurd hE h

lemma dHdF_not (P : P1Par) {D : Data n (tr.p n)} (hE : ¬ EventE3 tr n (P.q n) (1 / 8) D) (d : DrT (tr.p n)) :
    dHdF P tr D d = 1 := by
  unfold dHdF
  split_ifs with h
  · exact absurd h hE
  · rfl

lemma dHdF_nonneg (P : P1Par) (D : Data n (tr.p n)) (d : DrT (tr.p n)) : 0 ≤ dHdF P tr D d := by
  by_cases hE : EventE3 tr n (P.q n) (1 / 8) D
  · rw [dHdF_of P hE]; exact Real.sqrt_nonneg _
  · rw [dHdF_not P hE]; exact zero_le_one

lemma dHdF_sq (P : P1Par) {D : Data n (tr.p n)} (hE : EventE3 tr n (P.q n) (1 / 8) D) (d : DrT (tr.p n)) :
    dHdF P tr D d ^ 2 = (vDF d - 1) ^ 2 + (resBar (tr := tr) D ^ 2 + muErrF (tr := tr) D d / n) / 2 := by
  rw [dHdF_of P hE, Real.sq_sqrt]
  exact add_nonneg (sq_nonneg _) (div_nonneg (add_nonneg (sq_nonneg _)
    (div_nonneg (muErrF_nonneg D d) (Nat.cast_nonneg _))) zero_le_two)

lemma measurable_ctr (D : Data n (tr.p n)) :
    Measurable fun d : DrT (tr.p n) => P1Inst.ctrF (tr := tr) D d.1 :=
  measurable_of_sigma' fun S =>
    (measurable_const : Measurable fun _ : ℝ × (S → ℝ) => P1Inst.ctrF (tr := tr) D S)

lemma measurable_muErrF (D : Data n (tr.p n)) : Measurable (muErrF (tr := tr) D) := by
  unfold muErrF
  exact ((measurable_const.mul measurable_vDF).mul (measurable_chiDF D)).add
    (measurable_const.mul (measurable_ctr D))

lemma measurable_dHdF (P : P1Par) (D : Data n (tr.p n)) : Measurable (dHdF P tr D) := by
  by_cases hE : EventE3 tr n (P.q n) (1 / 8) D
  · have h : dHdF P tr D = fun d => Real.sqrt ((vDF d - 1) ^ 2 +
        (resBar (tr := tr) D ^ 2 + muErrF (tr := tr) D d / n) / 2) := funext (dHdF_of P hE)
    rw [h]
    exact (((measurable_vDF.sub_const 1).pow_const 2).add
      ((measurable_const.add ((measurable_muErrF D).div_const _)).div_const 2)).sqrt
  · have h : dHdF P tr D = fun _ => 1 := funext (dHdF_not P hE)
    rw [h]
    exact measurable_const

/-- `d_H ≤ dHd` at every draw of the support. -/
theorem dH_le_dHdF (P : P1Par) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hn : 1 ≤ n) {D : Data n (tr.p n)} (hsy : 0 < sy D) {S : Finset (Fin (tr.p n))}
    (hSq : (S ∪ tr.S0 n).card ≤ P.q n) (θ : S → ℝ) {v : ℝ} (hv : 0 < v) :
    dH tr n D S θ v ≤ dHdF P tr D (emb D S (v, θ)) := by
  have hV : 0 < sy D ^ 2 * v := mul_pos (pow_pos hsy 2) hv
  by_cases hE : EventE3 tr n (P.q n) (1 / 8) D
  · rw [dHdF_of P hE, vDF_emb θ hV, muErrF_emb hn θ hV]
    have h := dH_sq_le_window P hα hσ hL2 hvar hn hE hsy.ne' hSq θ hV
    calc dH tr n D S θ v = Real.sqrt (dH tr n D S θ v ^ 2) := (Real.sqrt_sq (dH_nonneg' D S θ v)).symm
      _ ≤ _ := Real.sqrt_le_sqrt h
  · rw [dHdF_not P hE]
    exact dH_le_one' D S θ v

/-- A general domination of `postProbCap` by `postF`. -/
theorem postProbCap_le_postF {p : ℕ} (hn : 1 ≤ n) (D : Data n p) (m : ℕ) (E : DrawEvent p)
    {A : Set (DrT p)} (hA : MeasurableSet A)
    (hEA : ∀ S ∈ Omega D, S.card ≤ m → ∀ v : ℝ, 0 < v → ∀ θ : S → ℝ, E S θ v → emb D S (v, θ) ∈ A) :
    postProbCap D m E ≤ (postF D m A).toReal := by
  have hfin : postF D m A ≠ ⊤ :=
    ne_top_of_le_ne_top (by rw [postF_univ hn D m]; exact ENNReal.one_ne_top)
      (measure_mono (Set.subset_univ A))
  unfold postProbCap
  refine ENNReal.toReal_mono hfin ?_
  rw [← lintegral_indicator_one hA, lintegral_postF D m (measurable_one.indicator hA),
    ENNReal.div_eq_inv_mul]
  refine mul_le_mul_of_nonneg_left ?_ zero_le
  unfold postNum
  rw [Fcap, Finset.sum_filter]
  refine Finset.sum_le_sum fun S hS => ?_
  split_ifs with hc
  · refine setLIntegral_mono' measurableSet_Ioi fun v hv => lintegral_mono fun θ => ?_
    split_ifs with hC
    · have hi : A.indicator 1 (emb D S (v, θ)) = (1 : ℝ≥0∞) :=
        Set.indicator_of_mem (hEA S hS hc v hv θ hC.2) _
      exact le_of_eq (by rw [hi, one_mul])
    · exact zero_le
  · calc _ ≤ ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, (0 : ℝ≥0∞) :=
          lintegral_mono fun v => lintegral_mono fun θ => by
            split_ifs with hC
            · exact absurd hC.1 hc
            · exact le_rfl
      _ = 0 := by simp

/-- **The domination** `Π^w(d_H > ε) ≤ postF{dHd > ε}` off the failure set. -/
theorem domination (P : P1Par) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hn : 2 ≤ n) {m : ℕ} (hsm : (tr.S0 n).card + m ≤ P.q n) (M : ℝ) {D : Data n (tr.p n)}
    (hD : ¬ P1Inst.excF (tr := tr) D) :
    postProbCap D m (fun S θ v => epsN M n < dH tr n D S θ v)
      ≤ (postF D m {d | epsN M n < dHdF P tr D d}).toReal := by
  have hn1 : 1 ≤ n := by omega
  have hsy := sy_pos_of hn hD
  refine postProbCap_le_postF hn1 D m _ (measurableSet_lt measurable_const (measurable_dHdF P D)) ?_
  intro S hS hc v hv θ hE
  have hSq : (S ∪ tr.S0 n).card ≤ P.q n := (Finset.card_union_le _ _).trans (by omega)
  exact lt_of_lt_of_le hE (dH_le_dHdF P hα hσ hL2 hvar hn1 hsy hSq θ hv)

end Dom

/-! ## 9. `PostFacts` and the residual -/

/-- **`PostFacts` for the concrete draw space.** -/
theorem postFacts_holds (P : P1Par) {tr : TruthSeq} {n mbar : ℕ} (μ : Measure (Data n (tr.p n)))
    (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s)
    (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) (hn : 2 ≤ n) :
    P1Inst.PostFacts (P1Inst.mkRed P tr n mbar hp2 hpA hS0 hm1 hm2 μ (fun D => postF D mbar)
      (fun d => d.1) vDF (fun D => chiDF D) (fun D => muErrF (tr := tr) D) (fun D => dHdF P tr D)) := by
  have hn1 : 1 ≤ n := by omega
  refine
  { post_out := fun ω hω => ?_
    post_model := fun ω hω S hS => ?_
    mdl_meas := fun S => measurableSet_slice S
    vD_meas := measurable_vDF
    vD_pos := vDF_pos
    chiD_meas := fun ω => measurable_chiDF ω
    Gup := fun ω hω S hS l hl0 hl1 => ?_
    Glo := fun ω hω S hS l hl0 => ?_
    chiM := fun ω hω S hS => ?_
    muErr_le := fun ω d => le_rfl
    chiD_nn := fun ω d => chiDF_nonneg ω d
    dH_nn := fun ω d => dHdF_nonneg P ω d
    D8 := fun δ ω hδ hE d hd => ?_ }
  · have hω' : ¬ P1Inst.excF (tr := tr) ω := hω
    exact postF_out hn1 (hret_of hω') mbar
  · have hω' : ¬ P1Inst.excF (tr := tr) ω := hω
    exact postF_model hn (hret_of hω') (sy_pos_of hn hω') mbar hS
  · have hω' : ¬ P1Inst.excF (tr := tr) ω := hω
    have hSF : S ∈ Fcap ω mbar := by rw [Fcap_eq (hret_of hω') mbar]; exact hS
    exact Gup_aux hn (sy_pos_of hn hω') mbar hSF hl1
  · have hω' : ¬ P1Inst.excF (tr := tr) ω := hω
    have hSF : S ∈ Fcap ω mbar := by rw [Fcap_eq (hret_of hω') mbar]; exact hS
    exact Glo_aux hn (sy_pos_of hn hω') mbar hSF hl0
  · have hω' : ¬ P1Inst.excF (tr := tr) ω := hω
    have hSF : S ∈ Fcap ω mbar := by rw [Fcap_eq (hret_of hω') mbar]; exact hS
    exact chiM_aux hn (sy_pos_of hn hω') mbar hSF
  · have hE0 : EventE3 tr n (P.q n) δ ω := hE
    have hE' : EventE3 tr n (P.q n) (1 / 8) ω := P1Inst.E3_mono hδ hE0
    exact (dHdF_sq P hE' d).le

/-- **The posterior residual of Part I(i) holds.** -/
theorem p1DistPostResidual_holds : P1Inst.P1DistPostResidual := by
  intro P tr Q Pd mbar hCP hα hσ hsp hdim hsg hnnc hsnr hres hsv hwin
  obtain ⟨nA, hA⟩ := P1Inst.exists_nA P tr Q hsg hnnc hsv
  refine ⟨nA, fun n hn hp2 hpA hS0 hm1 hm2 => ?_⟩
  obtain ⟨h3, -, -, -, hsmq, -, -, -⟩ := hA n hn
  have hsm : P.s + mbar n ≤ P.q n := hsmq (mbar n) hm2
  have hn2 : 2 ≤ n := by omega
  have hL2 := hsg.memLp_two n
  have hvar := hsg.var_pos n
  refine ⟨DrT (tr.p n), inferInstance, fun D => postF D (mbar n), fun d => d.1, vDF,
    fun D => chiDF D, fun D => muErrF (tr := tr) D, fun D => dHdF P tr D,
    postFacts_holds P (Pd n) hp2 hpA hS0 hm1 hm2 hn2, ?_⟩
  intro M D hD
  exact domination P (hα n) (hσ n) hL2 hvar hn2 (by omega) M hD

/-- **Corollary 2G, Part I(i), unconditional**, exact signed type of `SmcBvs.cor2g_part1_dist`. -/
theorem cor2g_part1_dist_uncond
    (sC : ℕ) (A L cψ κbar K varkappa : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hK : 1 ≤ K) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A)) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (cw : ℝ), 0 < cw →
      ∀ (mbar : ℕ → ℕ),
        (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) →
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SubGaussianResidual tr Q K →
        BoundedScoreVar tr Q varkappa →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) <
                postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) :=
  P1Inst.cor2g_part1_dist_of_residual p1DistPostResidual_holds
    sC A L cψ κbar K varkappa hA hL hcψ hκbar hK hvk1 hvk2

end P1PostResid
end Cor2G
end SmcBvs
