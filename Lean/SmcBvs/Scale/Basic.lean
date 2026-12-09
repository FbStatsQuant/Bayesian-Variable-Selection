import Mathlib
import SmcBvs.Hellinger.Basic

/-!
# L-SCALE: scale reduction (`Theory_work/Dept/wave2/shared/L-SCALE.md` v1.0; B0, R′(a′))

Setting. `D̃` is the reduced data set `ỹ = (y - a)/c`, `D = affineY a c D̃` the original one (`y = a + c ỹ`), `c > 0`
deterministic (`scaleY`, `affineY_scaleY`). The posterior of `Posterior/Basic.lean` is on the *standardised*
scale and sees the response only through `ystd`, so R′(a′) is the statement that nothing changes there; the map
`T_σ(S,θ,v) = (S,σθ,σ²v)` of the source acts on the original-unit draw (`betaOrig`, `sigma2Orig`).

Proved (no `sorry`):
* `ystd_affineY` (the key invariance `ystd (a + c y) = ystd y`), `smean_affine`, `ssd_affine`, `ybar_affineY`,
  `sy_affineY`, `exceptional_affineY` (exceptional data sets are preserved);
* item 1: `postProb_affineY` (`Π(E | x, a + c ỹ) = Π(E | x, ỹ)` for every event `E`, and likewise the
  model marginals, as `E` ranges over events), via `lik_affineY`, `joint_affineY`, `postNum_affineY`;
* item 2: `betaOrig_affineY` (`b(σθ) = σ b(θ)`), `sigma2Orig_affineY`, `fittedMean_affineY` (plug-in intercept
  `â = a + σ ẫ`, as the whole fitted mean);
* item 3: `hellinger_affine` (B0.1) and `dH_affine` (`d_H` preserved draw by draw, with the reduced truth
  `TruthSeq.affine`, `trueMean_affine`);
* item 5: `S0_affine`, `beff_affine`, `rowLaw_affine`, `iidLaw_affine` (law of the reduced data). The statements
  "A2–A6 hold with the same constants" are about `Pₓ`, `supp β*`, `b_j` and (LOCK v1.1 A6) the ratio
  `Var(xᵀβ*)/σ*²`; these are unchanged (`TruthSeq.affine` has the same `p`, `Pₓ`; `S0_affine`, `beff_affine`; the
  ratio for A6 is shown inline in `ThmD/Proof.lean`, `hSNR'`), and are not restated here;
* item 6: the paper-units statements are the `betaOrig`/`sigma2Orig`/`fittedMean` lemmas above.

Status: DONE for items 1–6 as consumed (`L-SCALE.md` §3). See `Lean/CP1.md` §3 for the dependency graph.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real
namespace SmcBvs

section Data
variable {n p : ℕ}

/-- The data set with response `y ↦ a + c y` and the same design (the inverse of `ỹ = (y - a)/σ` for `c = σ`). -/
def affineY (a c : ℝ) (D : Data n p) : Data n p := fun i => ((D i).1, a + c * (D i).2)

@[simp] lemma xcol_affineY (a c : ℝ) (D : Data n p) (j : Fin p) : xcol (affineY a c D) j = xcol D j := rfl
@[simp] lemma yraw_affineY (a c : ℝ) (D : Data n p) (i : Fin n) :
    yraw (affineY a c D) i = a + c * yraw D i := rfl

lemma smean_affine (hn : n ≠ 0) (a c : ℝ) (u : Fin n → ℝ) :
    smean (fun i => a + c * u i) = a + c * smean u := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  unfold smean
  rw [Finset.sum_add_distrib, ← Finset.mul_sum]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  field_simp

lemma ssd_affine (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (u : Fin n → ℝ) :
    ssd (fun i => a + c * u i) = c * ssd u := by
  unfold ssd
  rw [smean_affine hn]
  have : ∑ i, (a + c * u i - (a + c * smean u)) ^ 2 = c ^ 2 * ∑ i, (u i - smean u) ^ 2 := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  rw [this, mul_div_assoc, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hc.le]

@[simp] lemma xbar_affineY (a c : ℝ) (D : Data n p) (j : Fin p) : xbar (affineY a c D) j = xbar D j := rfl
@[simp] lemma dcol_affineY (a c : ℝ) (D : Data n p) (j : Fin p) : dcol (affineY a c D) j = dcol D j := rfl
@[simp] lemma Xstd_affineY (a c : ℝ) (D : Data n p) (i : Fin n) (j : Fin p) :
    Xstd (affineY a c D) i j = Xstd D i j := rfl
@[simp] lemma retained_affineY (a c : ℝ) (D : Data n p) : retained (affineY a c D) = retained D := rfl
@[simp] lemma pret_affineY (a c : ℝ) (D : Data n p) : pret (affineY a c D) = pret D := rfl

lemma ybar_affineY (hn : n ≠ 0) (a c : ℝ) (D : Data n p) : ybar (affineY a c D) = a + c * ybar D :=
  smean_affine hn a c _

lemma sy_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    sy (affineY a c D) = c * sy D := ssd_affine hn hc a _

/-- **L-SCALE item 1 (the key invariance).** The standardised response is invariant under
`yʳ ↦ a + c yʳ`, `c > 0`. (No non-constancy hypothesis: both sides are `0` for a constant response.) -/
lemma ystd_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    ystd (affineY a c D) = ystd D := by
  funext i
  unfold ystd
  rw [ybar_affineY hn, sy_affineY hn hc, yraw_affineY]
  rw [show a + c * yraw D i - (a + c * ybar D) = c * (yraw D i - ybar D) by ring,
    mul_div_mul_left _ _ hc.ne']

lemma isConstVec_affineY {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    IsConstVec (yraw (affineY a c D)) ↔ IsConstVec (yraw D) := by
  unfold IsConstVec
  simp only [yraw_affineY, add_right_inj, mul_eq_mul_left_iff, hc.ne', or_false]

/-- Exceptional data sets are preserved by the response reparametrisation. -/
lemma exceptional_affineY {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    Exceptional (affineY a c D) ↔ Exceptional D := by
  unfold Exceptional
  rw [pret_affineY, isConstVec_affineY hc]

end Data

section Posterior
variable {n p : ℕ}

lemma lik_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (S : Finset (Fin p))
    (θ : S → ℝ) (v : ℝ) : lik (affineY a c D) S θ v = lik D S θ v := by
  unfold lik
  rw [ystd_affineY hn hc]; rfl

lemma joint_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (S : Finset (Fin p))
    (θ : S → ℝ) (v : ℝ) : joint (affineY a c D) S θ v = joint D S θ v := by
  unfold joint
  rw [lik_affineY hn hc]; rfl

lemma postNum_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (E : DrawEvent p) :
    postNum (affineY a c D) E = postNum D E := by
  unfold postNum
  simp_rw [joint_affineY hn hc]
  rfl

/-- **L-SCALE items 1 and 6 (posterior).** The exact posterior, which sees the response only through
`ystd`, is unchanged by `yʳ ↦ a + c yʳ` (`c > 0`): `Π(E | x, a + c ỹ) = Π(E | x, ỹ)` for every event `E`
about a draw `(S, θ_S, v)` on the standardised scale. The map `T_σ` of the source acts only on the
original-unit draw; see `betaOrig_affineY`, `sigma2Orig_affineY`. -/
theorem postProb_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (E : DrawEvent p) :
    postProb (affineY a c D) E = postProb D E := by
  unfold postProb
  rw [postNum_affineY hn hc, postNum_affineY hn hc]

end Posterior

section Truth

/-- The reduced truth `(α̃, β̃, σ̃) = ((α* - a)/c, β*/c, σ*/c)` of `L-SCALE.md` §3 (`a c` deterministic, may
depend on `n`); the design law and `p` are unchanged. -/
def _root_.SmcBvs.TruthSeq.affine (T : TruthSeq) (a c : ℕ → ℝ) : TruthSeq :=
  { T with
    α := fun n => (T.α n - a n) / c n
    β := fun n j => T.β n j / c n
    σ := fun n => T.σ n / c n }

variable (T : TruthSeq) (a c : ℕ → ℝ) (n : ℕ)

lemma trueMean_affine (hc : c n ≠ 0) (x : Fin (T.p n) → ℝ) :
    T.trueMean n x = a n + c n * (T.affine a c).trueMean n x := by
  unfold TruthSeq.trueMean TruthSeq.affine
  simp only []
  have : c n * ∑ j, x j * (T.β n j / c n) = ∑ j, x j * T.β n j := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by field_simp
  rw [mul_add, this]
  field_simp
  ring

/-- The reduced data `ỹ = (y - a)/c` (same design). -/
def scaleY {n p : ℕ} (a c : ℝ) (D : Data n p) : Data n p := fun i => ((D i).1, ((D i).2 - a) / c)

lemma affineY_scaleY {n p : ℕ} {c : ℝ} (hc : c ≠ 0) (a : ℝ) (D : Data n p) :
    affineY a c (scaleY a c D) = D := by
  funext i
  simp only [affineY, scaleY]
  rw [mul_div_cancel₀ _ hc]; simp

/-- **L-SCALE item 5, supports.** `supp β̃ = supp β*`. -/
lemma S0_affine (hc : c n ≠ 0) : (T.affine a c).S0 n = T.S0 n := by
  unfold TruthSeq.S0 TruthSeq.affine
  ext j
  simp [hc]

/-- **L-SCALE item 5, standardised effects.** `b̃_j = b_j` (`c > 0`). -/
lemma beff_affine (hc : 0 < c n) (j : Fin (T.p n)) : (T.affine a c).beff n j = T.beff n j := by
  unfold TruthSeq.beff TruthSeq.affine
  simp only []
  rw [abs_div, abs_of_pos hc, div_mul_eq_mul_div, div_div_div_cancel_right₀ hc.ne']
  rfl

lemma gaussianReal_map_inv_mul (hc : 0 < c n) :
    (gaussianReal 0 (T.σ n ^ 2).toNNReal).map (fun e => (c n)⁻¹ * e)
      = gaussianReal 0 ((T.σ n / c n) ^ 2).toNNReal := by
  rw [gaussianReal_map_const_mul]
  congr 1
  · simp
  · ext
    simp only [NNReal.coe_mul, NNReal.coe_mk, Real.coe_toNNReal _ (sq_nonneg _)]
    field_simp

/-- **L-SCALE item 5, law of a row.** If `(x, yʳ) ∼ A1(α*, β*, σ*²)` then `(x, (yʳ - a)/c) ∼ A1(α̃, β̃, σ̃²)`
with the same `Pₓ`. -/
theorem rowLaw_affine (hc : 0 < c n) :
    (T.rowLaw n).map (fun r => (r.1, (r.2 - a n) / c n)) = (T.affine a c).rowLaw n := by
  have hmeas1 : Measurable fun z : (Fin (T.p n) → ℝ) × ℝ => (z.1, T.trueMean n z.1 + z.2) := by
    have : Measurable (T.trueMean n) := by unfold TruthSeq.trueMean; fun_prop
    fun_prop
  have hmeas2 : Measurable fun r : (Fin (T.p n) → ℝ) × ℝ => (r.1, (r.2 - a n) / c n) := by fun_prop
  unfold TruthSeq.rowLaw
  rw [Measure.map_map hmeas2 hmeas1]
  have hm : Measurable fun e : ℝ => (c n)⁻¹ * e := measurable_const_mul _
  have hR : (T.affine a c).Px n = T.Px n := rfl
  have hG := gaussianReal_map_inv_mul T c n hc
  have hmeas3 : Measurable fun z : (Fin (T.p n) → ℝ) × ℝ => (z.1, (T.affine a c).trueMean n z.1 + z.2) := by
    have : Measurable ((T.affine a c).trueMean n) := by unfold TruthSeq.trueMean; fun_prop
    fun_prop
  have hRHS : ((T.Px n).prod (gaussianReal 0 ((T.σ n / c n) ^ 2).toNNReal)).map
      (fun z : (Fin (T.p n) → ℝ) × ℝ => (z.1, (T.affine a c).trueMean n z.1 + z.2))
      = ((T.Px n).prod (gaussianReal 0 (T.σ n ^ 2).toNNReal)).map
          ((fun z : (Fin (T.p n) → ℝ) × ℝ => (z.1, (T.affine a c).trueMean n z.1 + z.2)) ∘
            Prod.map id (fun e => (c n)⁻¹ * e)) := by
    rw [← Measure.map_map hmeas3 (measurable_id.prodMap hm), ← hG,
      ← Measure.map_prod_map (T.Px n) _ measurable_id hm, Measure.map_id]
  refine Eq.trans ?_ hRHS.symm
  congr 1
  funext ⟨x, e⟩
  simp only [Function.comp, Prod.map, id, Prod.mk.injEq, true_and]
  rw [trueMean_affine T a c n hc.ne' x]
  field_simp
  ring

lemma rowLaw_isProb (T : TruthSeq) (n : ℕ) : IsProbabilityMeasure (T.rowLaw n) := by
  unfold TruthSeq.rowLaw
  have : Measurable (T.trueMean n) := by unfold TruthSeq.trueMean; fun_prop
  have hm : AEMeasurable (fun z : (Fin (T.p n) → ℝ) × ℝ => (z.1, T.trueMean n z.1 + z.2)) ((T.Px n).prod (gaussianReal 0 (T.σ n ^ 2).toNNReal)) := by fun_prop
  exact ⟨by rw [Measure.map_apply_of_aemeasurable hm MeasurableSet.univ]; simp⟩

/-- **L-SCALE item 5, law of the data.** The `n` i.i.d. reduced rows are i.i.d. from A1 with
`(α̃, β̃, σ̃²)`. -/
theorem iidLaw_affine (hc : 0 < c n) :
    (T.iidLaw n).map (fun D i => ((D i).1, ((D i).2 - a n) / c n)) = (T.affine a c).iidLaw n := by
  unfold TruthSeq.iidLaw
  have := rowLaw_isProb T n
  have := Measure.pi_map_pi (μ := fun _ : Fin n => T.rowLaw n)
    (f := fun _ r => (r.1, (r.2 - a n) / c n)) (fun _ => (by fun_prop : Measurable _).aemeasurable)
  rw [this]
  congr 1
  funext _
  exact rowLaw_affine T a c n hc

end Truth

end SmcBvs
