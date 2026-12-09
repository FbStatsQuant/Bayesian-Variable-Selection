import SmcBvs.Cor2G.Statement
import SmcBvs.Scale.Basic
import SmcBvs.ThmS.Summaries
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G, route-independent packaging for the size-capped posterior `Π^w` (task W1-Cap)

Everything here is deterministic or measure-theoretic bookkeeping; no probabilistic estimate of Theorems 1/2 is used.

## 1. Basic properties of `postProbCap` (`Π^w`)
* `postNum_cap_pos_lt_top`: the denominator `postNum D (|S| ≤ m)` lies in `(0, ∞)` for `n ≥ 1`;
* `postProbCap_mem_Icc`, `postProbCap_mono`, `postProbCap_true_eq_one`, `postProbCap_eq_one_of_cap`;
* `postProbCap_eq_postProb_of_capK_le`: if `capK n (pret D) ≤ m` the cap is void and `Π^w = Π`;
* `postProbCap_eq_div`: `Π^w(E) = Π(|S| ≤ m, E) / Π(|S| ≤ m)`;
* `postModelCap_le_ratio` (eq. (0.2)): `Π^w(S) ≤ π(S) m(S) / (π(S₀) m(S₀))`.

## 2. Deterministic posterior summaries (D7) for `Π^w`
Mirror of `ThmS/Summaries.lean`: `postProbCap_model_mono`, `postProbCap_model_add_le`, `postProbCap_model_sub_le`,
`cor2g_part1_pip_det` (the deterministic clause of `cor2g_part1_select`, verbatim), `hpmCap_mpmCap_of_half`,
`one_sub_pipCap_le`, `postProbCap_empty_incl`.

## 3. §0.1 unit-variance scale reduction for `Π^w` and `CandidateProjection`
* `postProbCap_affineY`, `postModelCap_affineY`, `pipCap_affineY`, `mpmCap_affineY`, `isHPMCap_affineY`
  (all from `postNum_affineY`), plus the `scaleY` forms `exceptional_scaleY`, `postProbCap_scaleY`;
* in `SmcBvs.Cor2G`: the reduced truth `trRed tr = tr.affine tr.α tr.σ` (`α̃ = 0`, `σ̃ = 1`), the reduced row law
  `Qred tr Q n = (Q n).map (z ↦ (z.1, (z.2 - α_n)/σ_n))`, the reduced data law
  `Pdred tr Q n = Measure.pi (fun _ : Fin n => Qred tr Q n)` (`Pdred_eq_map`: it is the image of `P n`);
  `candidateProjection_red : CandidateProjection tr Q P → CandidateProjection (trRed tr) (Qred tr Q) (Pdred tr Q)`;
* transfer of `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`, `SubGaussianResidual`,
  `BoundedScoreVar`, `SmallSetFloorKappa`, `SmallSetFloor`, `BetaMinAt`, `Jsel` from `(tr, Q, P)` to
  `(trRed tr, Qred tr Q, Pdred tr Q)`; and `Pdred_preimage_le`, the outer-measure transfer
  `P n (ρ⁻¹' S) ≤ Pdred n S` for the reduction map `ρ`.

Auxiliary lemmas live in `SmcBvs.CapAux` (so that no name can clash with other Cor2G files).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## Auxiliary lemmas -/

namespace CapAux

section Post
variable {n p : ℕ}

lemma card_le_capK_of_mem {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    S.card ≤ capK n (pret D) :=
  (Finset.mem_filter.1 hS).2

/-- Every model of `Ω` has strictly positive prior mass. -/
lemma modelPrior_pos {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < modelPrior D S := by
  have h1 : S.card ≤ pret D := le_trans (card_le_capK_of_mem hS) (capK_le n (pret D))
  unfold modelPrior
  rw [varpi_eq]
  exact div_pos (wPrior_pos _ _ (by omega)) (WK_pos _ _)

/-- Monotonicity of the unnormalised posterior mass in the event. -/
lemma postNum_mono {D : Data n p} {E E' : DrawEvent p} (h : ∀ S θ v, E S θ v → E' S θ v) :
    postNum D E ≤ postNum D E' := by
  unfold postNum
  refine Finset.sum_le_sum fun S _ => ?_
  refine lintegral_mono fun v => lintegral_mono fun θ => ?_
  by_cases hE : E S θ v
  · have hE' := h S θ v hE
    simp [hE, hE']
  · simp [hE]

/-- Two events that agree on every model of `Ω` have the same unnormalised mass. -/
lemma postNum_congr_of_forall {D : Data n p} {E E' : DrawEvent p}
    (h : ∀ S ∈ Omega D, ∀ θ v, E S θ v ↔ E' S θ v) : postNum D E = postNum D E' := by
  unfold postNum
  refine Finset.sum_congr rfl fun S hS => ?_
  refine lintegral_congr fun v => lintegral_congr fun θ => ?_
  by_cases hE : E S θ v
  · rw [if_pos hE, if_pos ((h S hS θ v).1 hE)]
  · rw [if_neg hE, if_neg (fun h' => hE ((h S hS θ v).2 h'))]

/-- The model event `{S' = S}` for `S ∈ Ω` has unnormalised mass `π(S) m(S)`. -/
lemma postNum_model_single (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    postNum D (fun S' _ _ => S' = S) = ENNReal.ofReal (modelPrior D S * mS D S) := by
  rw [TS.postNum_model hn D (fun S' => S' = S), Finset.sum_eq_single_of_mem S hS]
  · simp
  · intro b _ hb
    simp [hb]

end Post

section Meas

lemma measurable_trueMean (T : TruthSeq) (n : ℕ) : Measurable (T.trueMean n) := by
  unfold TruthSeq.trueMean
  fun_prop

lemma measurable_candRes (T : TruthSeq) (n : ℕ) : Measurable (candRes T n) := by
  have h := measurable_trueMean T n
  show Measurable fun z : (Fin (T.p n) → ℝ) × ℝ => z.2 - T.trueMean n z.1
  fun_prop

lemma measurable_stdRes (T : TruthSeq) (n : ℕ) : Measurable (stdRes T n) := by
  show Measurable fun z : (Fin (T.p n) → ℝ) × ℝ => candRes T n z / T.σ n
  exact (measurable_candRes T n).div_const _

lemma measurable_wz (T : TruthSeq) (n : ℕ) (w : Fin (T.p n) → ℝ) : Measurable (T.wz n w) := by
  show Measurable fun x : Fin (T.p n) → ℝ => ∑ j, w j * ((x j - T.mean n j) / T.sd n j)
  fun_prop

lemma measurable_redRow (tr : TruthSeq) (n : ℕ) :
    Measurable fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, (z.2 - tr.α n) / tr.σ n) := by
  fun_prop

end Meas

end CapAux

/-! ## 1. Basic properties of `postProbCap` -/

section Basic
variable {n p : ℕ}

/-- The cap denominator `postNum D (|S| ≤ m)` is in `(0, ∞)` for `n ≥ 1` (it contains `∅ ∈ Ω`). -/
theorem postNum_cap_pos_lt_top (hn : 1 ≤ n) (D : Data n p) (m : ℕ) :
    0 < postNum D (fun S _ _ => S.card ≤ m) ∧ postNum D (fun S _ _ => S.card ≤ m) < ∞ := by
  obtain ⟨_, hlt⟩ := postNum_univ_pos_lt_top hn D
  have hle : postNum D (fun S _ _ => S.card ≤ m) ≤ postNum D (fun _ _ _ => True) :=
    CapAux.postNum_mono fun S θ v _ => trivial
  have h1 : ENNReal.ofReal (modelPrior D ∅ * mS D ∅) ≤ postNum D (fun S _ _ => S.card ≤ m) := by
    rw [← CapAux.postNum_model_single hn D (empty_mem_Omega D)]
    exact CapAux.postNum_mono fun S θ v (h : S = ∅) => by rw [h]; simp
  exact ⟨lt_of_lt_of_le
      (ENNReal.ofReal_pos.mpr (mul_pos (modelPrior_empty_pos D) (mS_pos hn D ∅))) h1,
    lt_of_le_of_lt hle hlt⟩

/-- `Π^w(E ∣ D) ∈ [0, 1]`. -/
theorem postProbCap_mem_Icc (hn : 1 ≤ n) (D : Data n p) (m : ℕ) (E : DrawEvent p) :
    0 ≤ postProbCap D m E ∧ postProbCap D m E ≤ 1 := by
  refine ⟨ENNReal.toReal_nonneg, ?_⟩
  have hle : postNum D (fun S θ v => S.card ≤ m ∧ E S θ v) ≤ postNum D (fun S _ _ => S.card ≤ m) :=
    CapAux.postNum_mono fun S θ v hh => hh.1
  have h1 := TS.div_le_one_aux hle
  unfold postProbCap
  have := ENNReal.toReal_mono ENNReal.one_ne_top h1
  simpa using this

/-- Monotonicity of `Π^w` in the event. -/
theorem postProbCap_mono (hn : 1 ≤ n) (D : Data n p) (m : ℕ) {E E' : DrawEvent p}
    (h : ∀ S θ v, E S θ v → E' S θ v) : postProbCap D m E ≤ postProbCap D m E' := by
  have h1 : postNum D (fun S θ v => S.card ≤ m ∧ E S θ v)
      ≤ postNum D (fun S θ v => S.card ≤ m ∧ E' S θ v) :=
    CapAux.postNum_mono fun S θ v hh => ⟨hh.1, h S θ v hh.2⟩
  have h2 : postNum D (fun S θ v => S.card ≤ m ∧ E' S θ v) ≤ postNum D (fun S _ _ => S.card ≤ m) :=
    CapAux.postNum_mono fun S θ v hh => hh.1
  unfold postProbCap
  exact ENNReal.toReal_mono (ne_top_of_le_ne_top ENNReal.one_ne_top (TS.div_le_one_aux h2))
    (ENNReal.div_le_div_right h1 _)

/-- If the cap is automatic for the event, `Π^w(E) = 1`. -/
theorem postProbCap_eq_one_of_cap (hn : 1 ≤ n) (D : Data n p) (m : ℕ) {E : DrawEvent p}
    (h : ∀ S θ v, S.card ≤ m → E S θ v) : postProbCap D m E = 1 := by
  obtain ⟨hpos, hlt⟩ := postNum_cap_pos_lt_top hn D m
  have h1 : postNum D (fun S θ v => S.card ≤ m ∧ E S θ v) = postNum D (fun S _ _ => S.card ≤ m) :=
    CapAux.postNum_congr_of_forall fun S _ θ v => ⟨fun h' => h'.1, fun h' => ⟨h', h S θ v h'⟩⟩
  unfold postProbCap
  rw [h1, ENNReal.div_self hpos.ne' hlt.ne]
  simp

/-- `Π^w(true) = 1`. -/
theorem postProbCap_true_eq_one (hn : 1 ≤ n) (D : Data n p) (m : ℕ) :
    postProbCap D m (fun _ _ _ => True) = 1 :=
  postProbCap_eq_one_of_cap hn D m fun _ _ _ _ => trivial

/-- If the cap `m` is at least the model-space cap `K = capK n p_ret`, then `Π^w = Π`. -/
theorem postProbCap_eq_postProb_of_capK_le (D : Data n p) {m : ℕ} (hm : capK n (pret D) ≤ m)
    (E : DrawEvent p) : postProbCap D m E = postProb D E := by
  have h1 : postNum D (fun S θ v => S.card ≤ m ∧ E S θ v) = postNum D E :=
    CapAux.postNum_congr_of_forall fun S hS θ v =>
      ⟨fun hh => hh.2, fun hh => ⟨le_trans (CapAux.card_le_capK_of_mem hS) hm, hh⟩⟩
  have h2 : postNum D (fun S _ _ => S.card ≤ m) = postNum D (fun _ _ _ => True) :=
    CapAux.postNum_congr_of_forall fun S hS θ v =>
      ⟨fun _ => trivial, fun _ => le_trans (CapAux.card_le_capK_of_mem hS) hm⟩
  unfold postProbCap postProb
  rw [h1, h2]

/-- `Π^w(E) = Π(|S| ≤ m, E) / Π(|S| ≤ m)`. -/
theorem postProbCap_eq_div (hn : 1 ≤ n) (D : Data n p) (m : ℕ) (E : DrawEvent p) :
    postProbCap D m E =
      postProb D (fun S θ v => S.card ≤ m ∧ E S θ v) / postProb D (fun S _ _ => S.card ≤ m) := by
  obtain ⟨hTpos, hTlt⟩ := postNum_univ_pos_lt_top hn D
  have hT : (postNum D (fun _ _ _ => True)).toReal ≠ 0 :=
    (ENNReal.toReal_pos hTpos.ne' hTlt.ne).ne'
  unfold postProbCap postProb
  simp only [ENNReal.toReal_div]
  first
    | rw [div_div_div_cancel_right₀ hT]
    | (field_simp <;> ring)

/-- Equation (0.2) for the size-capped posterior: for `S, S₀ ∈ Ω` of size at most `m`,
`Π^w(S ∣ D) ≤ π(S) m(S) / (π(S₀) m(S₀))`. -/
theorem postModelCap_le_ratio (hn : 1 ≤ n) (D : Data n p) (m : ℕ) {S S₀ : Finset (Fin p)}
    (hS : S ∈ Omega D) (hS₀ : S₀ ∈ Omega D) (_hSm : S.card ≤ m) (hS₀m : S₀.card ≤ m) :
    postModelCap D m S ≤ (modelPrior D S * mS D S) / (modelPrior D S₀ * mS D S₀) := by
  obtain ⟨_, hclt⟩ := postNum_cap_pos_lt_top hn D m
  have ha : 0 < modelPrior D S * mS D S :=
    mul_pos (CapAux.modelPrior_pos hS) (mS_pos hn D S)
  have hb : 0 < modelPrior D S₀ * mS D S₀ :=
    mul_pos (CapAux.modelPrior_pos hS₀) (mS_pos hn D S₀)
  have hN1 : postNum D (fun S' _ _ => S'.card ≤ m ∧ S' = S)
      ≤ ENNReal.ofReal (modelPrior D S * mS D S) := by
    have h1 : postNum D (fun S' _ _ => S'.card ≤ m ∧ S' = S) ≤ postNum D (fun S' _ _ => S' = S) :=
      CapAux.postNum_mono fun S' θ v hh => hh.2
    exact h1.trans (CapAux.postNum_model_single hn D hS).le
  have hN2 : ENNReal.ofReal (modelPrior D S₀ * mS D S₀)
      ≤ postNum D (fun S' _ _ => S'.card ≤ m) := by
    have h2 : postNum D (fun S' _ _ => S' = S₀) ≤ postNum D (fun S' _ _ => S'.card ≤ m) :=
      CapAux.postNum_mono fun S' θ v (h' : S' = S₀) => by rw [h']; exact hS₀m
    exact (CapAux.postNum_model_single hn D hS₀).symm.le.trans h2
  have hx : (postNum D (fun S' _ _ => S'.card ≤ m ∧ S' = S)).toReal ≤ modelPrior D S * mS D S := by
    have := ENNReal.toReal_mono ENNReal.ofReal_ne_top hN1
    rwa [ENNReal.toReal_ofReal ha.le] at this
  have hy : modelPrior D S₀ * mS D S₀ ≤ (postNum D (fun S' _ _ => S'.card ≤ m)).toReal := by
    have := ENNReal.toReal_mono hclt.ne hN2
    rwa [ENNReal.toReal_ofReal hb.le] at this
  have hy0 : 0 < (postNum D (fun S' _ _ => S'.card ≤ m)).toReal := lt_of_lt_of_le hb hy
  have key : postModelCap D m S =
      (postNum D (fun S' _ _ => S'.card ≤ m ∧ S' = S) / postNum D (fun S' _ _ => S'.card ≤ m)).toReal :=
    rfl
  rw [key, ENNReal.toReal_div, le_div_iff₀ hb, div_mul_eq_mul_div, div_le_iff₀ hy0]
  exact mul_le_mul hx hy hb.le ha.le

end Basic

/-! ## 2. Deterministic posterior summaries (D7) for `Π^w` -/

section Summaries
variable {n p : ℕ}

/-- Monotonicity of `Π^w` on model events. -/
theorem postProbCap_model_mono (hn : 1 ≤ n) (D : Data n p) (m : ℕ)
    {B B' : Finset (Fin p) → Prop} (h : ∀ S, B S → B' S) :
    postProbCap D m (fun S _ _ => B S) ≤ postProbCap D m (fun S _ _ => B' S) :=
  postProbCap_mono hn D m fun S _ _ hB => h S hB

private lemma postProbCap_model_eq (D : Data n p) (m : ℕ) (B : Finset (Fin p) → Prop) :
    postProbCap D m (fun S _ _ => B S) =
      (postNum D (fun S _ _ => S.card ≤ m ∧ B S) / postNum D (fun S _ _ => S.card ≤ m)).toReal :=
  rfl

/-- Two model events that never hold together have total `Π^w`-mass at most `1`. -/
theorem postProbCap_model_add_le (hn : 1 ≤ n) (D : Data n p) (m : ℕ)
    (B C : Finset (Fin p) → Prop) (hBC : ∀ S, B S → C S → False) :
    postProbCap D m (fun S _ _ => B S) + postProbCap D m (fun S _ _ => C S) ≤ 1 := by
  classical
  obtain ⟨hpos, hlt⟩ := postNum_cap_pos_lt_top hn D m
  have hsum : postNum D (fun S _ _ => S.card ≤ m ∧ B S) + postNum D (fun S _ _ => S.card ≤ m ∧ C S)
      ≤ postNum D (fun S _ _ => S.card ≤ m) := by
    rw [TS.postNum_model hn D (fun S => S.card ≤ m ∧ B S),
      TS.postNum_model hn D (fun S => S.card ≤ m ∧ C S),
      TS.postNum_model hn D (fun S => S.card ≤ m), ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun S _ => ?_
    by_cases hk : S.card ≤ m <;> by_cases hb : B S <;> by_cases hc : C S <;> first
      | exact (hBC S hb hc).elim
      | simp [hk, hb, hc]
  have hB := TS.div_le_one_aux (le_trans le_self_add hsum)
  have hC := TS.div_le_one_aux (le_trans le_add_self hsum)
  have hBC' := TS.div_le_one_aux hsum
  rw [postProbCap_model_eq, postProbCap_model_eq]
  rw [← ENNReal.toReal_add (ne_top_of_le_ne_top ENNReal.one_ne_top hB)
    (ne_top_of_le_ne_top ENNReal.one_ne_top hC), ← ENNReal.add_div]
  have := ENNReal.toReal_mono ENNReal.one_ne_top hBC'
  simpa using this

/-- **D7(1) for `Π^w`.** `|Π^w(B ∣ D) - 1{B(S₀)}| ≤ 1 - Π^w(S₀ ∣ D)`. -/
theorem postProbCap_model_sub_le (hn : 1 ≤ n) (D : Data n p) (m : ℕ)
    (S0 : Finset (Fin p)) (B : Finset (Fin p) → Prop) [DecidablePred B] :
    |postProbCap D m (fun S _ _ => B S) - (if B S0 then 1 else 0)| ≤ 1 - postModelCap D m S0 := by
  have ha := postProbCap_mem_Icc hn D m (fun S _ _ => B S)
  have hm : postModelCap D m S0 = postProbCap D m (fun S _ _ => S = S0) := rfl
  by_cases h : B S0
  · have hle : postProbCap D m (fun S _ _ => S = S0) ≤ postProbCap D m (fun S _ _ => B S) :=
      postProbCap_model_mono hn D m (fun S hS => hS ▸ h)
    rw [if_pos h, abs_le, hm]
    constructor <;> linarith [ha.2]
  · have hadd : postProbCap D m (fun S _ _ => B S) + postProbCap D m (fun S _ _ => S = S0) ≤ 1 :=
      postProbCap_model_add_le hn D m B (fun S => S = S0) (fun S hb hs => h (hs ▸ hb))
    rw [if_neg h, sub_zero, abs_le, hm]
    constructor <;> linarith [ha.1]

end Summaries

/-- **Corollary 2G, Part I(ii), deterministic clause.** On every non-exceptional data set,
`max_j |PIP^w_j - 1{j ∈ S₀}| ≤ 1 - Π^w(S₀ ∣ D)`. This is the second conjunct of `cor2g_part1_select`, verbatim. -/
theorem cor2g_part1_pip_det :
    ∀ (tr : TruthSeq) (n m : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n),
        |pipCap D m j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModelCap D m (tr.S0 n) := by
  intro tr n m D hD j
  exact postProbCap_model_sub_le (TS.one_le_of_not_exceptional D hD) D m (tr.S0 n) (fun S => j ∈ S)

section Summaries2
variable {n p : ℕ}

/-- **D7(2) for `Π^w`.** If `Π^w(S₀ ∣ D) > 1/2` then `S₀` is the unique HPM^w and the MPM^w. -/
theorem hpmCap_mpmCap_of_half (D : Data n p) (hD : ¬ Exceptional D) (m : ℕ) (S0 : Finset (Fin p))
    (h : 1 / 2 < postModelCap D m S0) : (∀ S, IsHPMCap D m S → S = S0) ∧ mpmCap D m = S0 := by
  have hn : 1 ≤ n := TS.one_le_of_not_exceptional D hD
  constructor
  · intro S hS
    by_contra hne
    have h1 : postModelCap D m S0 ≤ postModelCap D m S := hS S0
    have h2 : postModelCap D m S + postModelCap D m S0 ≤ 1 :=
      postProbCap_model_add_le hn D m (fun S' => S' = S) (fun S' => S' = S0)
        (fun T hT1 hT2 => hne (hT1.symm.trans hT2))
    linarith
  · ext j
    have hp : |pipCap D m j - (if j ∈ S0 then 1 else 0)| ≤ 1 - postModelCap D m S0 :=
      postProbCap_model_sub_le hn D m S0 (fun S => j ∈ S)
    unfold mpmCap
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases hj : j ∈ S0
    · rw [if_pos hj, abs_le] at hp
      constructor
      · intro _; exact hj
      · intro _; linarith [hp.1]
    · rw [if_neg hj, sub_zero, abs_le] at hp
      constructor
      · intro hlt; exfalso; linarith [hp.2]
      · intro hh; exact absurd hh hj

/-- **D7(3) for `Π^w`.** `1 - PIP^w_j ≤ 1 - Π^w(S ⊇ J)` for `j ∈ J`. -/
theorem one_sub_pipCap_le (D : Data n p) (hD : ¬ Exceptional D) (m : ℕ) {J : Finset (Fin p)}
    {j : Fin p} (hj : j ∈ J) :
    1 - pipCap D m j ≤ 1 - postProbCap D m (fun S _ _ => J ⊆ S) := by
  have hn : 1 ≤ n := TS.one_le_of_not_exceptional D hD
  have h : postProbCap D m (fun S _ _ => J ⊆ S) ≤ postProbCap D m (fun S _ _ => j ∈ S) :=
    postProbCap_model_mono hn D m (fun S hS => hS hj)
  have : pipCap D m j = postProbCap D m (fun S _ _ => j ∈ S) := rfl
  linarith

/-- **D7(4) for `Π^w`.** `J = ∅` gives `Π^w(S ⊇ J) = 1` on every data set with a defined posterior. -/
theorem postProbCap_empty_incl (D : Data n p) (hD : ¬ Exceptional D) (m : ℕ) {J : Finset (Fin p)}
    (hJ : J = ∅) : postProbCap D m (fun S _ _ => J ⊆ S) = 1 := by
  have hn : 1 ≤ n := TS.one_le_of_not_exceptional D hD
  subst hJ
  exact postProbCap_eq_one_of_cap hn D m fun S _ _ _ => Finset.empty_subset S

end Summaries2

/-! ## 3. Unit-variance scale reduction (§0.1) -/

section ScaleCap
variable {n p : ℕ}

/-- `Π^w` is invariant under `y ↦ a + c y` (`c > 0`). -/
theorem postProbCap_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (m : ℕ)
    (E : DrawEvent p) : postProbCap (affineY a c D) m E = postProbCap D m E := by
  unfold postProbCap
  rw [postNum_affineY hn hc, postNum_affineY hn hc]

theorem postModelCap_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (m : ℕ)
    (S : Finset (Fin p)) : postModelCap (affineY a c D) m S = postModelCap D m S := by
  unfold postModelCap
  exact postProbCap_affineY hn hc a D m _

theorem pipCap_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (m : ℕ)
    (j : Fin p) : pipCap (affineY a c D) m j = pipCap D m j := by
  unfold pipCap
  exact postProbCap_affineY hn hc a D m _

theorem mpmCap_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (m : ℕ) :
    mpmCap (affineY a c D) m = mpmCap D m := by
  ext j
  unfold mpmCap
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, pipCap_affineY hn hc]

theorem isHPMCap_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (m : ℕ)
    (S : Finset (Fin p)) : IsHPMCap (affineY a c D) m S ↔ IsHPMCap D m S := by
  unfold IsHPMCap
  simp only [postModelCap_affineY hn hc]

/-- Exceptional data sets are preserved by `y ↦ (y - a)/c`. -/
lemma exceptional_scaleY {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    Exceptional (scaleY a c D) ↔ Exceptional D := by
  have h := exceptional_affineY hc a (scaleY a c D)
  rw [affineY_scaleY hc.ne' a D] at h
  exact h.symm

/-- `Π^w` is invariant under the reduction `y ↦ (y - a)/c` (`c > 0`). -/
theorem postProbCap_scaleY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (m : ℕ)
    (E : DrawEvent p) : postProbCap (scaleY a c D) m E = postProbCap D m E := by
  have h := postProbCap_affineY hn hc a (scaleY a c D) m E
  rw [affineY_scaleY hc.ne' a D] at h
  exact h.symm

end ScaleCap

/-! ### Reduced truth, row law and data law -/

namespace Cor2G

/-- The reduced truth `(α̃, β̃, σ̃) = (0, β/σ, 1)`: `tr.affine tr.α tr.σ`. Same `p` and `Pₓ`. -/
abbrev trRed (tr : TruthSeq) : TruthSeq := tr.affine tr.α tr.σ

/-- The reduced row law `Q̃_n = (Q_n)∘(x, y) ↦ (x, (y - α_n)/σ_n)`. -/
def Qred (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (n : ℕ) :
    Measure ((Fin (tr.p n) → ℝ) × ℝ) :=
  (Q n).map fun z => (z.1, (z.2 - tr.α n) / tr.σ n)

/-- The reduced data law: `n` i.i.d. rows from `Q̃_n`. -/
def Pdred (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (n : ℕ) :
    Measure (Data n (tr.p n)) :=
  Measure.pi (fun _ : Fin n => Qred tr Q n)

lemma Qred_def (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (n : ℕ) :
    Qred tr Q n = (Q n).map fun z => (z.1, (z.2 - tr.α n) / tr.σ n) := rfl

lemma Pdred_def (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (n : ℕ) :
    Pdred tr Q n = Measure.pi (fun _ : Fin n => Qred tr Q n) := rfl

lemma trRed_α (tr : TruthSeq) (n : ℕ) : (trRed tr).α n = 0 := by
  show (tr.α n - tr.α n) / tr.σ n = 0
  simp

lemma trRed_σ (tr : TruthSeq) (n : ℕ) (hs : 0 < tr.σ n) : (trRed tr).σ n = 1 := by
  show tr.σ n / tr.σ n = 1
  exact div_self hs.ne'

lemma trRed_S0 (tr : TruthSeq) (n : ℕ) (hs : 0 < tr.σ n) : (trRed tr).S0 n = tr.S0 n :=
  S0_affine tr tr.α tr.σ n hs.ne'

lemma trRed_beff (tr : TruthSeq) (n : ℕ) (hs : 0 < tr.σ n) (j : Fin (tr.p n)) :
    (trRed tr).beff n j = tr.beff n j :=
  beff_affine tr tr.α tr.σ n hs j

/-- The reduced candidate residual is the original one divided by `σ_n`. -/
lemma candRes_trRed (tr : TruthSeq) (n : ℕ) (hs : 0 < tr.σ n) (z : (Fin (tr.p n) → ℝ) × ℝ) :
    candRes (trRed tr) n (z.1, (z.2 - tr.α n) / tr.σ n) = candRes tr n z / tr.σ n := by
  have hs0 : tr.σ n ≠ 0 := hs.ne'
  have h : tr.trueMean n z.1 = tr.α n + tr.σ n * (trRed tr).trueMean n z.1 :=
    trueMean_affine tr tr.α tr.σ n hs0 z.1
  show (z.2 - tr.α n) / tr.σ n - (trRed tr).trueMean n z.1 = (z.2 - tr.trueMean n z.1) / tr.σ n
  rw [h]
  first
    | (field_simp; done)
    | (field_simp; ring)

/-- The reduced standardised residual is the original one (`σ̃ = 1`). -/
lemma stdRes_trRed (tr : TruthSeq) (n : ℕ) (hs : 0 < tr.σ n) (z : (Fin (tr.p n) → ℝ) × ℝ) :
    stdRes (trRed tr) n (z.1, (z.2 - tr.α n) / tr.σ n) = stdRes tr n z := by
  unfold stdRes
  rw [candRes_trRed tr n hs z, trRed_σ tr n hs, div_one]

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
  {P : ∀ n, Measure (Data n (tr.p n))}

/-- `P̃_n` is the image of `P_n` under `D ↦ (xᵢ, (yᵢ - α_n)/σ_n)ᵢ`. -/
theorem Pdred_eq_map (h : CandidateProjection tr Q P) (n : ℕ) :
    Pdred tr Q n =
      (P n).map (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) := by
  haveI := h.Q_prob n
  have hm := CapAux.measurable_redRow tr n
  rw [h.law n]
  have := Measure.pi_map_pi (μ := fun _ : Fin n => Q n)
    (f := fun _ z => (z.1, (z.2 - tr.α n) / tr.σ n)) (fun _ => hm.aemeasurable)
  rw [this]
  rfl

/-- Outer-measure transfer: a bound for `P̃_n` of `S` bounds `P_n` of the preimage of `S` under the reduction map. -/
theorem Pdred_preimage_le (h : CandidateProjection tr Q P) (n : ℕ) (S : Set (Data n (tr.p n))) :
    P n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹' S)
      ≤ Pdred tr Q n S := by
  have hmeas : Measurable fun (D : Data n (tr.p n)) (i : Fin n) =>
      ((D i).1, ((D i).2 - tr.α n) / tr.σ n) :=
    measurable_pi_iff.2 fun i => (CapAux.measurable_redRow tr n).comp (measurable_pi_apply i)
  rw [Pdred_eq_map h n]
  exact Measure.le_map_apply hmeas.aemeasurable S

/-- **`CandidateProjection` is preserved by the unit-variance reduction.** -/
theorem candidateProjection_red (h : CandidateProjection tr Q P) :
    CandidateProjection (trRed tr) (Qred tr Q) (Pdred tr Q) where
  Q_prob := fun n => by
    have h0 : IsProbabilityMeasure (Qred tr Q n) := by
      haveI := h.Q_prob n
      unfold Qred
      infer_instance
    exact h0
  law := fun n => rfl
  Px_eq := fun n => by
    have hm := CapAux.measurable_redRow tr n
    have h1 : (Qred tr Q n).map Prod.fst = (Q n).map Prod.fst :=
      Eq.trans (Measure.map_map measurable_fst hm) rfl
    exact h1.trans (h.Px_eq n)
  y_memLp := fun n => by
    haveI := h.Q_prob n
    have hs0 : tr.σ n ≠ 0 := (h.σ_pos n).ne'
    have hm := CapAux.measurable_redRow tr n
    have h2 : MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => (tr.σ n)⁻¹ * (z.2 - tr.α n)) 2 (Q n) :=
      ((h.y_memLp n).sub (memLp_const (tr.α n))).const_mul (tr.σ n)⁻¹
    have hfun : (Prod.snd ∘ fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, (z.2 - tr.α n) / tr.σ n))
        = fun z : (Fin (tr.p n) → ℝ) × ℝ => (tr.σ n)⁻¹ * (z.2 - tr.α n) := by
      funext z
      exact div_eq_inv_mul _ _
    have h3 : MemLp (Prod.snd ∘ fun z : (Fin (tr.p n) → ℝ) × ℝ =>
        (z.1, (z.2 - tr.α n) / tr.σ n)) 2 (Q n) := by
      rw [hfun]; exact h2
    exact (memLp_map_measure_iff (f := fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      (z.1, (z.2 - tr.α n) / tr.σ n)) (μ := Q n) measurable_snd.aestronglyMeasurable
      hm.aemeasurable).2 h3
  x_memLp := fun n j => by
    haveI := h.Q_prob n
    have hm := CapAux.measurable_redRow tr n
    have hg : Measurable fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j := by fun_prop
    exact (memLp_map_measure_iff (f := fun z : (Fin (tr.p n) → ℝ) × ℝ =>
      (z.1, (z.2 - tr.α n) / tr.σ n)) (μ := Q n) hg.aestronglyMeasurable
      hm.aemeasurable).2 (h.x_memLp n j)
  cov_nonsing := fun n => h.cov_nonsing n
  σ_pos := fun n => by
    show 0 < tr.σ n / tr.σ n
    exact div_pos (h.σ_pos n) (h.σ_pos n)
  res_mean_zero := fun n => by
    have hs := h.σ_pos n
    have hm := CapAux.measurable_redRow tr n
    have hc := CapAux.measurable_candRes (trRed tr) n
    have hI : ∫ w, candRes (trRed tr) n w ∂(Qred tr Q n)
        = ∫ x, candRes (trRed tr) n (x.1, (x.2 - tr.α n) / tr.σ n) ∂(Q n) :=
      integral_map hm.aemeasurable hc.aestronglyMeasurable
    have key : ∫ x, candRes (trRed tr) n (x.1, (x.2 - tr.α n) / tr.σ n) ∂(Q n)
        = ∫ x, candRes tr n x / tr.σ n ∂(Q n) :=
      integral_congr_ae (ae_of_all _ fun x => candRes_trRed tr n hs x)
    have h5 : ∫ x, candRes tr n x / tr.σ n ∂(Q n) = 0 := by
      rw [integral_div, h.res_mean_zero n, zero_div]
    exact hI.trans (key.trans h5)
  res_orth := fun n j => by
    have hs := h.σ_pos n
    have hm := CapAux.measurable_redRow tr n
    have hc := CapAux.measurable_candRes (trRed tr) n
    have hf : Measurable fun w : (Fin (tr.p n) → ℝ) × ℝ => w.1 j * candRes (trRed tr) n w := by
      fun_prop
    have hI : ∫ w, w.1 j * candRes (trRed tr) n w ∂(Qred tr Q n)
        = ∫ x, x.1 j * candRes (trRed tr) n (x.1, (x.2 - tr.α n) / tr.σ n) ∂(Q n) :=
      integral_map hm.aemeasurable hf.aestronglyMeasurable
    have key : ∫ x, x.1 j * candRes (trRed tr) n (x.1, (x.2 - tr.α n) / tr.σ n) ∂(Q n)
        = ∫ x, (x.1 j * candRes tr n x) / tr.σ n ∂(Q n) :=
      integral_congr_ae (ae_of_all _ fun x =>
        (congrArg (fun t : ℝ => x.1 j * t) (candRes_trRed tr n hs x)).trans (mul_div_assoc' _ _ _))
    have h5 : ∫ x, (x.1 j * candRes tr n x) / tr.σ n ∂(Q n) = 0 := by
      rw [integral_div, h.res_orth n j, zero_div]
    exact hI.trans (key.trans h5)
  res_var_eq := fun n => by
    have hs := h.σ_pos n
    have hm := CapAux.measurable_redRow tr n
    have hc := CapAux.measurable_candRes (trRed tr) n
    have hf : Measurable fun w : (Fin (tr.p n) → ℝ) × ℝ => candRes (trRed tr) n w ^ 2 :=
      hc.pow_const 2
    have hI : ∫ w, candRes (trRed tr) n w ^ 2 ∂(Qred tr Q n)
        = ∫ x, candRes (trRed tr) n (x.1, (x.2 - tr.α n) / tr.σ n) ^ 2 ∂(Q n) :=
      integral_map hm.aemeasurable hf.aestronglyMeasurable
    have key : ∫ x, candRes (trRed tr) n (x.1, (x.2 - tr.α n) / tr.σ n) ^ 2 ∂(Q n)
        = ∫ x, candRes tr n x ^ 2 / tr.σ n ^ 2 ∂(Q n) :=
      integral_congr_ae (ae_of_all _ fun x =>
        (congrArg (fun t : ℝ => t ^ 2) (candRes_trRed tr n hs x)).trans (div_pow _ _ _))
    have h5 : ∫ x, candRes tr n x ^ 2 / tr.σ n ^ 2 ∂(Q n) = (tr.σ n / tr.σ n) ^ 2 := by
      rw [integral_div, h.res_var_eq n]
      exact (div_pow (tr.σ n) (tr.σ n) 2).symm
    exact hI.trans (key.trans h5)

/-! ### Transfer of the assumptions -/

theorem sparsity_red {s : ℕ} (h : Sparsity tr s) (hσ : ∀ n, 0 < tr.σ n) : Sparsity (trRed tr) s := by
  refine ⟨fun n => ?_⟩
  have h1 : (trRed tr).S0 n = tr.S0 n := trRed_S0 tr n (hσ n)
  rw [h1]
  exact h.card_S0_le n

theorem dimension_red {A : ℝ} (h : Dimension tr A) : Dimension (trRed tr) A := by
  refine ⟨fun n hn => ?_⟩
  exact h.bounds n hn

theorem subGaussian_red {L : ℝ} (h : SubGaussian tr L) : SubGaussian (trRed tr) L :=
  ⟨h.memLp_two, h.var_pos, h.mgf_le⟩

theorem noNearCollinearity_red {cψ : ℝ} (h : NoNearCollinearity tr cψ) :
    NoNearCollinearity (trRed tr) cψ := by
  refine ⟨fun c hc => ?_⟩
  exact h.lmin_ge c hc

theorem boundedSNR_red {κbar : ℝ} (h : BoundedSNR tr κbar) (hσ : ∀ n, 0 < tr.σ n) :
    BoundedSNR (trRed tr) κbar := by
  refine ⟨fun n => ?_⟩
  have hs := hσ n
  have hs0 : tr.σ n ≠ 0 := hs.ne'
  have hsig : (trRed tr).signal n = fun x => (tr.σ n)⁻¹ * tr.signal n x := by
    funext x
    show ∑ j, x j * (tr.β n j / tr.σ n) = (tr.σ n)⁻¹ * ∑ j, x j * tr.β n j
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  have hinv : (tr.σ n)⁻¹ ^ 2 * tr.σ n ^ 2 = 1 := by
    rw [← mul_pow, inv_mul_cancel₀ hs0, one_pow]
  have hpos : (0 : ℝ) ≤ (tr.σ n)⁻¹ ^ 2 := by positivity
  calc evariance ((trRed tr).signal n) ((trRed tr).Px n)
      = evariance (fun x => (tr.σ n)⁻¹ * tr.signal n x) (tr.Px n) :=
        congrArg (fun f : (Fin (tr.p n) → ℝ) → ℝ => evariance f (tr.Px n)) hsig
    _ = ENNReal.ofReal ((tr.σ n)⁻¹ ^ 2) * evariance (tr.signal n) (tr.Px n) :=
        ProbabilityTheory.evariance_mul _ _ _
    _ ≤ ENNReal.ofReal ((tr.σ n)⁻¹ ^ 2) * ENNReal.ofReal (κbar * tr.σ n ^ 2) := by
        first
          | exact mul_le_mul_left' (h.var_le n) _
          | (gcongr; exact h.var_le n)
    _ = ENNReal.ofReal (κbar * (trRed tr).σ n ^ 2) := by
        rw [trRed_σ tr n hs, ← ENNReal.ofReal_mul hpos]
        congr 1
        calc (tr.σ n)⁻¹ ^ 2 * (κbar * tr.σ n ^ 2)
            = κbar * ((tr.σ n)⁻¹ ^ 2 * tr.σ n ^ 2) := by ring
          _ = κbar * 1 ^ 2 := by rw [hinv, one_pow]

theorem subGaussianResidual_red {K : ℝ} (h : SubGaussianResidual tr Q K) (hσ : ∀ n, 0 < tr.σ n) :
    SubGaussianResidual (trRed tr) (Qred tr Q) K := by
  refine ⟨fun n t => ?_⟩
  have hs := hσ n
  have hm := CapAux.measurable_redRow tr n
  have hf : Measurable fun w : (Fin (tr.p n) → ℝ) × ℝ =>
      ENNReal.ofReal (Real.exp (t * stdRes (trRed tr) n w)) :=
    Measurable.ennreal_ofReal
      (Real.measurable_exp.comp (measurable_const.mul (CapAux.measurable_stdRes (trRed tr) n)))
  have key : ∫⁻ w, ENNReal.ofReal (Real.exp (t * stdRes (trRed tr) n w)) ∂(Qred tr Q n)
      = ∫⁻ z, ENNReal.ofReal (Real.exp (t * stdRes tr n z)) ∂(Q n) := by
    rw [Qred_def tr Q n, lintegral_map hf hm]
    refine lintegral_congr fun z => ?_
    exact congrArg (fun r : ℝ => ENNReal.ofReal (Real.exp (t * r))) (stdRes_trRed tr n hs z)
  exact key.le.trans (h.mgf_le n t)

theorem boundedScoreVar_red {vk : ℝ} (h : BoundedScoreVar tr Q vk) (hσ : ∀ n, 0 < tr.σ n) :
    BoundedScoreVar (trRed tr) (Qred tr Q) vk := by
  refine ⟨fun c hc => ?_⟩
  obtain ⟨nc, hnc⟩ := h.score_var_le c hc
  refine ⟨nc, fun n hn w hw => ?_⟩
  have hs := hσ n
  have hs0 : tr.σ n ≠ 0 := hs.ne'
  have hm := CapAux.measurable_redRow tr n
  have hf : Measurable fun w' : (Fin (tr.p n) → ℝ) × ℝ =>
      ENNReal.ofReal (((trRed tr).wz n w w'.1) ^ 2 * (candRes (trRed tr) n w') ^ 2) :=
    Measurable.ennreal_ofReal
      ((((CapAux.measurable_wz (trRed tr) n w).comp measurable_fst).pow_const 2).mul
        ((CapAux.measurable_candRes (trRed tr) n).pow_const 2))
  have key : ∫⁻ w', ENNReal.ofReal (((trRed tr).wz n w w'.1) ^ 2 * (candRes (trRed tr) n w') ^ 2)
        ∂(Qred tr Q n)
      = ∫⁻ z, ENNReal.ofReal ((tr.σ n)⁻¹ ^ 2) *
          ENNReal.ofReal ((tr.wz n w z.1) ^ 2 * (candRes tr n z) ^ 2) ∂(Q n) := by
    rw [Qred_def tr Q n, lintegral_map hf hm]
    refine lintegral_congr fun z => ?_
    rw [← ENNReal.ofReal_mul (show (0 : ℝ) ≤ (tr.σ n)⁻¹ ^ 2 by positivity)]
    congr 1
    have e' : ((trRed tr).wz n w (z.1, (z.2 - tr.α n) / tr.σ n).1) ^ 2
          * (candRes (trRed tr) n (z.1, (z.2 - tr.α n) / tr.σ n)) ^ 2
        = (tr.wz n w z.1) ^ 2 * (candRes tr n z / tr.σ n) ^ 2 :=
      congrArg (fun r : ℝ => (tr.wz n w z.1) ^ 2 * r ^ 2) (candRes_trRed tr n hs z)
    refine e'.trans ?_
    ring
  calc ∫⁻ w', ENNReal.ofReal (((trRed tr).wz n w w'.1) ^ 2 * (candRes (trRed tr) n w') ^ 2)
        ∂(Qred tr Q n)
      = ∫⁻ z, ENNReal.ofReal ((tr.σ n)⁻¹ ^ 2) *
          ENNReal.ofReal ((tr.wz n w z.1) ^ 2 * (candRes tr n z) ^ 2) ∂(Q n) := key
    _ = ENNReal.ofReal ((tr.σ n)⁻¹ ^ 2) *
          ∫⁻ z, ENNReal.ofReal ((tr.wz n w z.1) ^ 2 * (candRes tr n z) ^ 2) ∂(Q n) :=
        lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
    _ ≤ ENNReal.ofReal ((tr.σ n)⁻¹ ^ 2) *
          ENNReal.ofReal (vk * tr.σ n ^ 2 * variance (tr.wz n w) (tr.Px n)) := by
        first
          | exact mul_le_mul_left' (hnc n hn w hw) _
          | (gcongr; exact hnc n hn w hw)
    _ = ENNReal.ofReal (vk * (tr.σ n / tr.σ n) ^ 2 * variance (tr.wz n w) (tr.Px n)) := by
        have hinv : (tr.σ n)⁻¹ ^ 2 * tr.σ n ^ 2 = 1 := by
          rw [← mul_pow, inv_mul_cancel₀ hs0, one_pow]
        rw [← ENNReal.ofReal_mul (show (0 : ℝ) ≤ (tr.σ n)⁻¹ ^ 2 by positivity)]
        congr 1
        rw [div_self hs0]
        calc (tr.σ n)⁻¹ ^ 2 * (vk * tr.σ n ^ 2 * variance (tr.wz n w) (tr.Px n))
            = ((tr.σ n)⁻¹ ^ 2 * tr.σ n ^ 2) * (vk * variance (tr.wz n w) (tr.Px n)) := by ring
          _ = vk * 1 ^ 2 * variance (tr.wz n w) (tr.Px n) := by rw [hinv]; ring

theorem smallSetFloorKappa_red {A vk φ : ℝ} (h : SmallSetFloorKappa tr A vk φ)
    (hσ : ∀ n, 0 < tr.σ n) : SmallSetFloorKappa (trRed tr) A vk φ := by
  refine ⟨fun n J hdisj hcard => ?_⟩
  have h1 : (trRed tr).S0 n = tr.S0 n := trRed_S0 tr n (hσ n)
  rw [h1] at hdisj hcard ⊢
  exact h.floor n J hdisj hcard

theorem smallSetFloor_red {A φ : ℝ} (h : SmallSetFloor tr A φ) (hσ : ∀ n, 0 < tr.σ n) :
    SmallSetFloor (trRed tr) A φ := by
  refine ⟨fun n J hdisj hcard => ?_⟩
  have h1 : (trRed tr).S0 n = tr.S0 n := trRed_S0 tr n (hσ n)
  rw [h1] at hdisj hcard ⊢
  exact h.floor n J hdisj hcard

theorem betaMinAt_red {φ Cβ : ℝ} {n : ℕ} (h : BetaMinAt tr φ Cβ n) (hs : 0 < tr.σ n) :
    BetaMinAt (trRed tr) φ Cβ n := by
  intro j hj
  have h1 : (trRed tr).S0 n = tr.S0 n := trRed_S0 tr n hs
  rw [h1] at hj
  rw [trRed_beff tr n hs j]
  exact h j hj

theorem Jsel_red {φ Cβ : ℝ} (n : ℕ) (hs : 0 < tr.σ n) :
    Jsel (trRed tr) φ Cβ n = Jsel tr φ Cβ n := by
  have h1 : (trRed tr).S0 n = tr.S0 n := trRed_S0 tr n hs
  refine Finset.ext fun j => ?_
  have hL : j ∈ Jsel (trRed tr) φ Cβ n ↔
      j ∈ (trRed tr).S0 n ∧ Cβ * tNp n (tr.p n) ≤ φ * (trRed tr).beff n j := by
    unfold Jsel
    exact Finset.mem_filter
  have hR : j ∈ Jsel tr φ Cβ n ↔ j ∈ tr.S0 n ∧ Cβ * tNp n (tr.p n) ≤ φ * tr.beff n j := by
    unfold Jsel
    exact Finset.mem_filter
  have hM : (j ∈ (trRed tr).S0 n ∧ Cβ * tNp n (tr.p n) ≤ φ * (trRed tr).beff n j) ↔
      (j ∈ tr.S0 n ∧ Cβ * tNp n (tr.p n) ≤ φ * tr.beff n j) :=
    and_congr (Iff.of_eq (congrArg (fun s : Finset (Fin ((trRed tr).p n)) => j ∈ s) h1))
      (by rw [trRed_beff tr n hs j])
  exact hL.trans (hM.trans hR.symm)

end Cor2G

end SmcBvs
