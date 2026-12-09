import SmcBvs.Dist.LemmaX.Defs

/-!
# DIST-1, step 1: joint measurability of the posterior probability of `badX`

`D ↦ postProb D (badX D β s₀ C C′ t)` is Borel measurable on `Data n p`. This is what makes the
design-then-noise Tonelli step legitimate (a Sierpiński-type set could otherwise defeat Fubini for outer
measures). Every ingredient of `postNum` (the retained set, the model prior, the slab, the likelihood, the
event `badX`) is an elementary Borel function of the data; the posterior numerators are parametric
integrals, measurable by `Measurable.lintegral_prod_right'`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs
namespace D1

variable {n p : ℕ}

section Basic

lemma meas_xcol (i : Fin n) (j : Fin p) : Measurable fun D : Data n p => xcol D j i := by
  unfold xcol; fun_prop

lemma meas_yraw (i : Fin n) : Measurable fun D : Data n p => yraw D i := by
  unfold yraw; fun_prop

lemma meas_xbar (j : Fin p) : Measurable fun D : Data n p => xbar D j := by
  unfold xbar smean
  exact (Finset.measurable_sum _ fun i _ => meas_xcol i j).div_const _

lemma meas_ybar : Measurable fun D : Data n p => ybar D := by
  unfold ybar smean
  exact (Finset.measurable_sum _ fun i _ => meas_yraw i).div_const _

lemma meas_dcol (j : Fin p) : Measurable fun D : Data n p => dcol D j := by
  unfold dcol ssd
  refine Measurable.sqrt (Measurable.div_const (Finset.measurable_sum _ fun i _ => ?_) _)
  have h1 : Measurable fun D : Data n p => smean (xcol D j) := meas_xbar j
  exact ((meas_xcol i j).sub h1).pow_const 2

lemma meas_sy : Measurable fun D : Data n p => sy D := by
  unfold sy ssd
  refine Measurable.sqrt (Measurable.div_const (Finset.measurable_sum _ fun i _ => ?_) _)
  have h1 : Measurable fun D : Data n p => smean (yraw D) := meas_ybar
  exact ((meas_yraw i).sub h1).pow_const 2

lemma meas_Xstd (i : Fin n) (j : Fin p) : Measurable fun D : Data n p => Xstd D i j := by
  unfold Xstd
  exact ((meas_xcol i j).sub (meas_xbar j)).div (meas_dcol j)

lemma meas_ystd (i : Fin n) : Measurable fun D : Data n p => ystd D i := by
  unfold ystd
  exact ((meas_yraw i).sub meas_ybar).div meas_sy

lemma meas_isConstVec (j : Fin p) : MeasurableSet {D : Data n p | IsConstVec (xcol D j)} := by
  unfold IsConstVec
  simp only [Set.ofPred_forall]
  exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun k =>
    measurableSet_eq_fun (meas_xcol i j) (meas_xcol k j)

lemma meas_pret : Measurable fun D : Data n p => pret D := by
  classical
  have : (fun D : Data n p => pret D) = fun D => ∑ j : Fin p, if IsConstVec (xcol D j) then 0 else 1 := by
    funext D
    unfold pret retained
    rw [Finset.card_filter]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : IsConstVec (xcol D j) <;> simp [h]
  rw [this]
  refine Finset.measurable_sum _ fun j _ => ?_
  exact Measurable.ite (meas_isConstVec j) measurable_const measurable_const

lemma meas_mem_Omega (S : Finset (Fin p)) : MeasurableSet {D : Data n p | S ∈ Omega D} := by
  classical
  have : {D : Data n p | S ∈ Omega D} =
      (⋂ j ∈ S, {D : Data n p | IsConstVec (xcol D j)}ᶜ) ∩
        (fun D : Data n p => pret D) ⁻¹' {k | S.card ≤ capK n k} := by
    ext D
    simp only [Omega, Finset.mem_filter, Finset.mem_powerset, Set.mem_ofPred_eq, Set.mem_inter_iff,
      Set.mem_iInter, Set.mem_compl_iff, Set.mem_preimage]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun j hj => ?_, h2⟩
      have := h1 hj
      simpa [retained] using this
    · rintro ⟨h1, h2⟩
      refine ⟨fun j hj => ?_, h2⟩
      simpa [retained] using h1 j hj
  rw [this]
  refine MeasurableSet.inter ?_ (meas_pret (MeasurableSet.of_discrete))
  exact MeasurableSet.biInter S.countable_toSet fun j _ => (meas_isConstVec j).compl

lemma meas_det {α m : Type*} [MeasurableSpace α] [Fintype m] [DecidableEq m]
    (M : α → Matrix m m ℝ) (h : ∀ a b, Measurable fun x => M x a b) :
    Measurable fun x => (M x).det := by
  simp_rw [Matrix.det_apply']
  refine Finset.measurable_sum _ fun σ _ => ?_
  refine Measurable.mul measurable_const ?_
  exact Finset.measurable_prod _ fun i _ => h _ _

end Basic

section Joint

variable (S : Finset (Fin p))

lemma meas_XSθ (i : Fin n) : Measurable fun x : Data n p × (S → ℝ) => XSθ x.1 S x.2 i := by
  unfold XSθ
  refine Finset.measurable_sum _ fun j _ => ?_
  have h1 : Measurable fun x : Data n p × (S → ℝ) => Xstd x.1 i (j : Fin p) :=
    (meas_Xstd i (j : Fin p)).comp measurable_fst
  have h2 : Measurable fun x : Data n p × (S → ℝ) => x.2 j := (measurable_pi_apply j).comp measurable_snd
  exact h1.mul h2

lemma meas_gram (a b : S) : Measurable fun D : Data n p => gram D S a b := by
  unfold gram
  simp only [Matrix.of_apply]
  exact Finset.measurable_sum _ fun i _ => (meas_Xstd i (a : Fin p)).mul (meas_Xstd i (b : Fin p))

lemma meas_gram1 (a b : S) : Measurable fun D : Data n p => (gram D S + 1) a b := by
  have : (fun D : Data n p => (gram D S + 1) a b) = fun D => gram D S a b + (1 : Matrix S S ℝ) a b := by
    funext D; rfl
  rw [this]
  exact (meas_gram S a b).add_const _

lemma meas_modelPrior : Measurable fun D : Data n p => modelPrior D S := by
  unfold modelPrior
  exact (measurable_from_nat (f := fun k : ℕ => varpi n k S.card)).comp meas_pret

lemma meas_slabDens :
    Measurable fun x : (Data n p × ℝ) × (S → ℝ) => slabDens x.1.1 S x.1.2 x.2 := by
  unfold slabDens
  have hdet : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => (gram x.1.1 S + 1).det := by
    refine meas_det _ fun a b => ?_
    exact (meas_gram1 S a b).comp (measurable_fst.comp measurable_fst)
  have hq : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.2 ⬝ᵥ (gram x.1.1 S + 1) *ᵥ x.2 := by
    unfold dotProduct Matrix.mulVec
    refine Finset.measurable_sum _ fun a _ => ?_
    have h1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.2 a := (measurable_pi_apply a).comp measurable_snd
    have h2 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => ∑ b, (gram x.1.1 S + 1) a b * x.2 b := by
      refine Finset.measurable_sum _ fun b _ => ?_
      have h3 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => (gram x.1.1 S + 1) a b :=
        (meas_gram1 S a b).comp (measurable_fst.comp measurable_fst)
      have h4 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.2 b := (measurable_pi_apply b).comp measurable_snd
      exact h3.mul h4
    exact h1.mul h2
  have hv : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.1.2 := measurable_snd.comp measurable_fst
  have hA : Measurable fun x : (Data n p × ℝ) × (S → ℝ) =>
      (2 * Real.pi) ^ (-(S.card : ℝ) / 2) * Real.sqrt (gram x.1.1 S + 1).det :=
    measurable_const.mul hdet.sqrt
  have hB : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => ((n : ℝ) * x.1.2) ^ (-(S.card : ℝ) / 2) :=
    (measurable_const.mul hv).pow_const _
  have hC : Measurable fun x : (Data n p × ℝ) × (S → ℝ) =>
      Real.exp (-(x.2 ⬝ᵥ (gram x.1.1 S + 1) *ᵥ x.2) / (2 * n * x.1.2)) := by
    refine Real.measurable_exp.comp (hq.neg.div ?_)
    have : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => (2 * (n : ℝ)) * x.1.2 := measurable_const.mul hv
    simpa [mul_assoc] using this
  exact (hA.mul hB).mul hC

lemma meas_igDens : Measurable fun v : ℝ => igDens a0 b0 v := by
  unfold igDens
  refine Measurable.ite measurableSet_Ioi ?_ measurable_const
  have hA : Measurable fun v : ℝ => v ^ (-a0 - 1) := measurable_id.pow_const _
  have hB : Measurable fun v : ℝ => Real.exp (-b0 / v) :=
    Real.measurable_exp.comp (measurable_const.div measurable_id)
  exact (measurable_const.mul hA).mul hB

lemma meas_lik :
    Measurable fun x : (Data n p × ℝ) × (S → ℝ) => lik x.1.1 S x.2 x.1.2 := by
  unfold lik
  have hv : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.1.2 := measurable_snd.comp measurable_fst
  have hs : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => ∑ i, (ystd x.1.1 i - XSθ x.1.1 S x.2 i) ^ 2 := by
    refine Finset.measurable_sum _ fun i _ => ?_
    have h1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => ystd x.1.1 i :=
      (meas_ystd i).comp (measurable_fst.comp measurable_fst)
    have h2 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => XSθ x.1.1 S x.2 i :=
      Measurable.comp (g := fun y : Data n p × (S → ℝ) => XSθ y.1 S y.2 i)
        (f := fun x : (Data n p × ℝ) × (S → ℝ) => (x.1.1, x.2)) (meas_XSθ S i)
        ((measurable_fst.comp measurable_fst).prodMk measurable_snd)
    exact (h1.sub h2).pow_const 2
  have hA : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => (2 * Real.pi * x.1.2) ^ (-(n : ℝ) / 2) :=
    (measurable_const.mul hv).pow_const _
  have hB : Measurable fun x : (Data n p × ℝ) × (S → ℝ) =>
      Real.exp (-(∑ i, (ystd x.1.1 i - XSθ x.1.1 S x.2 i) ^ 2) / (2 * x.1.2)) :=
    Real.measurable_exp.comp (hs.neg.div (measurable_const.mul hv))
  exact hA.mul hB

lemma meas_joint :
    Measurable fun x : (Data n p × ℝ) × (S → ℝ) => joint x.1.1 S x.2 x.1.2 := by
  unfold joint
  have h1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => modelPrior x.1.1 S :=
    (meas_modelPrior S).comp (measurable_fst.comp measurable_fst)
  have h3 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => igDens a0 b0 x.1.2 :=
    meas_igDens.comp (measurable_snd.comp measurable_fst)
  exact ((h1.mul (meas_slabDens S)).mul h3).mul (meas_lik S)

end Joint

/-- Measurability of the unnormalised posterior mass for a data-dependent measurable event. -/
theorem meas_postNum (E : Data n p → DrawEvent p)
    (hE : ∀ S : Finset (Fin p), MeasurableSet {x : (Data n p × ℝ) × (S → ℝ) | E x.1.1 S x.2 x.1.2}) :
    Measurable fun D : Data n p => postNum D (E D) := by
  classical
  have hF : ∀ S : Finset (Fin p), Measurable fun D : Data n p =>
      ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ,
        if E D S θ v then ENNReal.ofReal (joint D S θ v) else 0 := by
    intro S
    have hg : Measurable fun x : (Data n p × ℝ) × (S → ℝ) =>
        if E x.1.1 S x.2 x.1.2 then ENNReal.ofReal (joint x.1.1 S x.2 x.1.2) else 0 :=
      Measurable.ite (hE S) (meas_joint S).ennreal_ofReal measurable_const
    have h1 := hg.lintegral_prod_right' (ν := (volume : Measure (S → ℝ)))
    exact h1.lintegral_prod_right' (ν := volume.restrict (Set.Ioi (0 : ℝ)))
  have : (fun D : Data n p => postNum D (E D)) = fun D => ∑ S : Finset (Fin p),
      if S ∈ Omega D then (∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ,
        if E D S θ v then ENNReal.ofReal (joint D S θ v) else 0) else 0 := by
    funext D
    unfold postNum
    rw [Finset.sum_ite_mem, Finset.univ_inter]
  rw [this]
  refine Finset.measurable_sum _ fun S _ => ?_
  exact Measurable.ite (meas_mem_Omega S) (hF S) measurable_const


/-- The event `badX` is a Borel set in `(D, v, θ)`. -/
lemma meas_badX (β : Fin p → ℝ) (s0 : ℕ) (C C' t : ℝ) (S : Finset (Fin p)) :
    MeasurableSet {x : (Data n p × ℝ) × (S → ℝ) | badX x.1.1 β s0 C C' t S x.2 x.1.2} := by
  unfold badX
  simp only [Set.ofPred_or]
  have hD : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.1.1 := measurable_fst.comp measurable_fst
  have hv : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => x.1.2 := measurable_snd.comp measurable_fst
  have h1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) =>
      ∑ i, (fitCent x.1.1 S x.2 i - muVec x.1.1 β i) ^ 2 := by
    refine Finset.measurable_sum _ fun i _ => ?_
    have hfit : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => fitCent x.1.1 S x.2 i := by
      unfold fitCent
      have a1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => sy x.1.1 := meas_sy.comp hD
      have a2 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => XSθ x.1.1 S x.2 i :=
        Measurable.comp (g := fun y : Data n p × (S → ℝ) => XSθ y.1 S y.2 i)
          (f := fun x : (Data n p × ℝ) × (S → ℝ) => (x.1.1, x.2)) (meas_XSθ S i)
          ((measurable_fst.comp measurable_fst).prodMk measurable_snd)
      exact a1.mul a2
    have hmu : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => muVec x.1.1 β i := by
      unfold muVec
      refine Finset.measurable_sum _ fun j _ => ?_
      have a1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => xcol x.1.1 j i :=
        (meas_xcol i j).comp hD
      have a2 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => xbar x.1.1 j := (meas_xbar j).comp hD
      exact measurable_const.mul (a1.sub a2)
    exact (hfit.sub hmu).pow_const 2
  have h2 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => |sigma2Orig x.1.1 x.1.2 - 1| := by
    unfold sigma2Orig
    have a1 : Measurable fun x : (Data n p × ℝ) × (S → ℝ) => sy x.1.1 := meas_sy.comp hD
    exact (((a1.pow_const 2).mul hv).sub_const 1).abs
  exact (measurableSet_lt measurable_const h1).union
    ((measurableSet_lt measurable_const h2).union (MeasurableSet.const _))

/-- **Joint measurability**: `D ↦ Π(badX | D)` is Borel. -/
theorem meas_postProb_badX (β : Fin p → ℝ) (s0 : ℕ) (C C' t : ℝ) :
    Measurable fun D : Data n p => postProb D (badX D β s0 C C' t) := by
  unfold postProb
  have h1 := meas_postNum (n := n) (fun D => badX D β s0 C C' t) (meas_badX β s0 C C' t)
  have h2 := meas_postNum (n := n) (fun _ => fun (_ : Finset (Fin p)) (_ : _ → ℝ) (_ : ℝ) => True)
    (fun S => by simp)
  exact (h1.div h2).ennreal_toReal

end D1
end SmcBvs
