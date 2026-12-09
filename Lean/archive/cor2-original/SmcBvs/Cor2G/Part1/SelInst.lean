import SmcBvs.Cor2G.Part1.Bridge

/-!
# Corollary 2G, Part I(ii): toward the per-`n` instantiation `P1SelInstantiation` (W16-P1SelInst)

**Status (W16-P1SelInst, 2026-12-09): PARTIAL, DRAFT, NOT YET COMPILED.** Authoring-only worker (no builds).
0 `sorry` / `admit` / `axiom` / `native_decide`.

## Why `P1SelInstantiation` is not derived from `P1DistInstantiation`
`P1Bridge.P1DistInstantiation` only asserts the *existence* of some `RedSetting` `X` with `X.μ = Pd n`,
`P1DistInputs`, `Exceptional ⊆ X.exc` and a domination of `Π^w(d_H > ε_n)`. Its quantities (`X.Q`, `X.Dd`, `X.WT`,
`X.WJ`, `X.chi2`, `X.E3`, …) are opaque: nothing ties them to `postProbCap` for a general model event, to
`gram D T` / `lambdaMin`, to `QS`/`DS`, or to the truth `tr.beff`. Every field of `P1Sel.P1SelAt` that mentions
these concrete objects (`post_le`, `ell_def`, `gram_E2`, `D1Q`, `D5`, `D6`, `D10`, `th2_ge`, `floor`, …) therefore
cannot be obtained from `hDist`. A route through `Dist.lem2_1` / `Dist.lem2_2_tier1` needs a **concrete**
`RedSetting` construction with link lemmas (e.g. `X.Q ω S = s_y² Q_S`, `X.Dd = DS`, `X.w = wPrior p`), which is not
available on `lean/cor2g` at `6fae17e1`.

## What this file proves
1. **The posterior layer of `P1SelAt`, concretely** (reduced units): `ℓ(S) = w(|S|) D_S^{-1/2} (2b + Q_S)^{-ν}` with
   `Q_S = s_y² Q_S^{std}` (`QSr`), `b = b₀‖y_c‖²/N` (`bbr`), `‖y_c‖² = (n-1)s_y²` (`yc2`), `w = wPrior p` (`wtp`),
   `D_S = DS`; and the fields `ell_pos`, `ell_def`, **`post_le` (0.2)** (from `postModelCap`-type sums via
   `TS.postNum_model`, `mS`, `modelPrior`), `wt_pos`, `DS_pos`, `QS_nonneg`, `D2`, `D3a`, `D3b`, **`D11`** (for every
   `S`, no `Ω`-membership needed), `bb_eq`, `bb_pos`, `yc2_nonneg`, `Q_mono`.
2. **Smoother facts, concretely**: `‖(I - P_S) y_c‖²` (`RSr`), `V_S := RS_S - RS_{S ∪ S₀}` (`VSr`), and the fields
   `pyth`, `VS_nonneg`, **`D1Q`** (from (D1) lower bound at `g = 1`) and **`D5`** (from `D5_lower`).
3. **`floor`** (A7′^ϰ(a) in variance form) from `SmallSetFloorKappa` + `SubGaussian.memLp_two`.
4. The residual interface `SelResid` (everything else of `P1SelAt`: the good event `ℰ` with `P(ℰᶜ) ≤ 9/n`, its
   on-event bounds (E1′), (E), (E3′), (S), (N1′), PR, (DG), `ℰ₂(q)`, (S1), (D6), (D10), and Lemma SC(b),(c)), the
   assembly `p1SelAtOfResid : SelResid … → P1SelAt …`, and
   `p1SelInstantiation_of_resid : P1SelResidInstantiation → P1Bridge.P1SelInstantiation`.

So `P1SelInstantiation` is reduced to `P1SelResidInstantiation`, whose fields mention only the data law, the
design/noise quantities and the already-fixed concrete `QSr`, `DS`, `yc2`, `RSr`, `VSr`.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix Filter

namespace SmcBvs
namespace Cor2G
namespace P1SelInst

/-! ## 1. Concrete quantities (reduced units `α = 0`, `σ = 1`) -/

section Defs

variable {n p : ℕ}

/-- `‖y_c‖² = (n - 1) s_y²`. -/
def yc2 (D : Data n p) : ℝ := ((n : ℝ) - 1) * sy D ^ 2

/-- `Q_S` in reduced units: `s_y² Q_S^{std}`. -/
def QSr (D : Data n p) (S : Finset (Fin p)) : ℝ := sy D ^ 2 * QS D S

/-- The inverse-gamma rate `b = b₀ ‖y_c‖² / N`. -/
def bbr (D : Data n p) : ℝ := b0 * yc2 D / P1Sel.NN n

/-- The model-size weight `w(k) = wPrior p k` (`k ≤ p`; the value `1` beyond `p` is never used). -/
def wtp (p k : ℕ) : ℝ := if k ≤ p then wPrior p k else 1

/-- The posterior weight `ℓ(S) = w(|S|) D_S^{-1/2} (2b + Q_S)^{-ν}` (§0.2). -/
def ellr (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  wtp p S.card * DS D S ^ (-(1 / 2 : ℝ)) * (2 * bbr D + QSr D S) ^ (-nuPost n)

/-- The normalising constant of `m(S)` (`mS = K0 · D_S^{-1/2} (2b₀ + Q_S)^{-ν}`). -/
def K0 (n : ℕ) : ℝ :=
  (2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0)

/-- The orthogonal projection `P_S` onto the span of the standardised columns in `S`. -/
def PS (D : Data n p) (S : Finset (Fin p)) : Matrix (Fin n) (Fin n) ℝ := colProj (colSub (Xmat D) S)

/-- `‖(I - P_S) y_c‖²` in reduced units. -/
def RSr (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  sy D ^ 2 * ((ystd D - PS D S *ᵥ ystd D) ⬝ᵥ (ystd D - PS D S *ᵥ ystd D))

/-- `V_S = ‖(P_{S'} - P_S) y_c‖² = ‖(I - P_S) y_c‖² - ‖(I - P_{S'}) y_c‖²`, `S' = S ∪ S₀`. -/
def VSr (S0 : Finset (Fin p)) (D : Data n p) (S : Finset (Fin p)) : ℝ := RSr D S - RSr D (S ∪ S0)

end Defs

/-! ## 2. Elementary facts -/

section Basic

variable {n p : ℕ}

lemma ssd_pos' (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne; exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

lemma sy_pos_of_not_exc (hn : 2 ≤ n) {D : Data n p} (hD : ¬ Exceptional D) : 0 < sy D :=
  ssd_pos' hn fun h => hD (Or.inr h)

lemma NN_pos (hn : 2 ≤ n) : 0 < P1Sel.NN n := by
  have : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold P1Sel.NN; linarith

lemma retained_eq_univ {D : Data n p} (h : ∀ j, ¬ IsConstVec (xcol D j)) : retained D = Finset.univ := by
  ext j
  simp only [retained, Finset.mem_filter, Finset.mem_univ, true_and]
  exact iff_true_intro (h j)

lemma pret_eq_of_allRet {D : Data n p} (h : ∀ j, ¬ IsConstVec (xcol D j)) : pret D = p := by
  unfold pret
  rw [retained_eq_univ h, Finset.card_univ, Fintype.card_fin]

lemma card_le_p (S : Finset (Fin p)) : S.card ≤ p := by
  simpa using Finset.card_le_univ S

lemma S0_mem_Omega {D : Data n p} (h : ∀ j, ¬ IsConstVec (xcol D j)) {S0 : Finset (Fin p)}
    (hcap : S0.card ≤ n / 2) : S0 ∈ Omega D := by
  unfold Omega
  rw [Finset.mem_filter, Finset.mem_powerset, retained_eq_univ h, pret_eq_of_allRet h]
  refine ⟨Finset.subset_univ _, ?_⟩
  unfold capK
  exact le_min (card_le_p S0) hcap

lemma wtp_eq {k : ℕ} (hk : k ≤ p) : wtp p k = wPrior p k := by
  unfold wtp; rw [if_pos hk]

lemma wtp_pos (p k : ℕ) : 0 < wtp p k := by
  unfold wtp
  split_ifs with hk
  · exact wPrior_pos p k (by omega)
  · exact one_pos

lemma K0_pos (n : ℕ) : 0 < K0 n := by
  have h1 := b0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos a0_pos
  have h5 : 0 < Real.pi ^ ((n : ℝ) / 2) := Real.rpow_pos_of_pos Real.pi_pos _
  have h6 : 0 < (2 * b0) ^ a0 := Real.rpow_pos_of_pos (by linarith) _
  unfold K0
  exact div_pos (mul_pos h6 h3) (mul_pos h5 h4)

lemma mS_eq_K0 (D : Data n p) (S : Finset (Fin p)) :
    mS D S = K0 n * DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n)) := rfl

lemma bbr_eq_mul (hn : 2 ≤ n) (D : Data n p) : bbr D = b0 * sy D ^ 2 := by
  have hN : (n : ℝ) - 1 ≠ 0 := (NN_pos hn).ne'
  unfold bbr yc2 P1Sel.NN
  rw [mul_comm ((n : ℝ) - 1) (sy D ^ 2), ← mul_assoc, mul_div_assoc, div_self hN, mul_one]

lemma two_bbr_add (hn : 2 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    2 * bbr D + QSr D S = sy D ^ 2 * (2 * b0 + QS D S) := by
  rw [bbr_eq_mul hn]
  unfold QSr
  ring

lemma QSr_nonneg (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) : 0 ≤ QSr D S :=
  mul_nonneg (sq_nonneg _) (SmcBvs.QS_nonneg hn D S)

lemma QSr_mono (hn : 1 ≤ n) (D : Data n p) {S T : Finset (Fin p)} (h : S ⊆ T) : QSr D T ≤ QSr D S :=
  mul_le_mul_of_nonneg_left (QS_antitone hn D h) (sq_nonneg _)

lemma yc2_nonneg (hn : 2 ≤ n) (D : Data n p) : 0 ≤ yc2 D :=
  mul_nonneg (NN_pos hn).le (sq_nonneg _)

lemma bbr_pos (hn : 2 ≤ n) {D : Data n p} (hsy : 0 < sy D) : 0 < bbr D := by
  rw [bbr_eq_mul hn]
  exact mul_pos b0_pos (pow_pos hsy 2)

lemma sy_sq_eq (hn : 2 ≤ n) (D : Data n p) :
    sy D ^ 2 = (∑ i, (yraw D i - ybar D) ^ 2) / ((n : ℝ) - 1) := by
  have hN : (0 : ℝ) < (n : ℝ) - 1 := NN_pos hn
  unfold sy ssd ybar
  rw [Real.sq_sqrt (div_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _) hN.le)]

/-- `s_y² ‖y^{std}‖² = ‖y_c‖²`. -/
lemma sy_sq_ystd (hn : 2 ≤ n) {D : Data n p} (hsy : 0 < sy D) :
    sy D ^ 2 * (ystd D ⬝ᵥ ystd D) = yc2 D := by
  have hN : (0 : ℝ) < (n : ℝ) - 1 := NN_pos hn
  have hsy2 : sy D ^ 2 ≠ 0 := (pow_pos hsy 2).ne'
  have h1 : ystd D ⬝ᵥ ystd D = ∑ i, (yraw D i - ybar D) ^ 2 / sy D ^ 2 := by
    show ∑ i, ystd D i * ystd D i = ∑ i, (yraw D i - ybar D) ^ 2 / sy D ^ 2
    refine Finset.sum_congr rfl fun i _ => ?_
    unfold ystd
    ring
  rw [h1, ← Finset.sum_div, mul_div_cancel₀ _ hsy2]
  unfold yc2
  rw [sy_sq_eq hn D, mul_div_cancel₀ _ hN.ne']

lemma dself_nonneg (a : Fin n → ℝ) : 0 ≤ a ⬝ᵥ a := by
  show 0 ≤ ∑ i, a i * a i
  exact Finset.sum_nonneg fun i _ => mul_self_nonneg (a i)

end Basic

/-! ## 3. The posterior layer: `ℓ`, (0.2), (D11) -/

section Posterior

variable {n p : ℕ}

lemma alg_aux {W K w x s y : ℝ} (hW : W ≠ 0) (hK : K ≠ 0) :
    w * x * (s * y) = W * s / K * (w / W * (K * x * y)) := by
  symm
  calc W * s / K * (w / W * (K * x * y)) = (W / W) * (K / K) * (w * x * (s * y)) := by ring
    _ = w * x * (s * y) := by rw [div_self hW, div_self hK, one_mul, one_mul]

/-- `ℓ(S) = c_D · π(S) m(S)` with `c_D > 0` independent of `S`, when every column is retained (`p_ret = p`). -/
lemma ellr_eq (hn : 2 ≤ n) {D : Data n p} (hret : pret D = p) (S : Finset (Fin p)) :
    ellr D S = (WK n p * (sy D ^ 2) ^ (-nuPost n) / K0 n) * (modelPrior D S * mS D S) := by
  have hWK : WK n p ≠ 0 := (WK_pos n p).ne'
  have hK0 : K0 n ≠ 0 := (K0_pos n).ne'
  have hQ : 0 ≤ 2 * b0 + QS D S := by
    have := SmcBvs.QS_nonneg (by omega : 1 ≤ n) D S
    have := b0_pos
    linarith
  have hmP : modelPrior D S = wPrior p S.card / WK n p := by
    unfold modelPrior
    rw [hret, varpi_eq]
  have he : (-(1 / 2 : ℝ)) = -(1 : ℝ) / 2 := by ring
  unfold ellr
  rw [two_bbr_add hn, Real.mul_rpow (sq_nonneg _) hQ, wtp_eq (card_le_p S), hmP, mS_eq_K0, he]
  exact alg_aux hWK hK0

lemma ellr_ratio (hn : 2 ≤ n) {D : Data n p} (hret : pret D = p) (hsy : 0 < sy D) (S T : Finset (Fin p)) :
    ellr D S / ellr D T = (modelPrior D S * mS D S) / (modelPrior D T * mS D T) := by
  have hs : 0 < (sy D ^ 2) ^ (-nuPost n) := Real.rpow_pos_of_pos (pow_pos hsy 2) _
  have hc : WK n p * (sy D ^ 2) ^ (-nuPost n) / K0 n ≠ 0 :=
    (div_pos (mul_pos (WK_pos n p) hs) (K0_pos n)).ne'
  rw [ellr_eq hn hret S, ellr_eq hn hret T, mul_div_mul_left _ _ hc]

lemma ellr_pos (hn : 2 ≤ n) {D : Data n p} (hsy : 0 < sy D) (S : Finset (Fin p)) : 0 < ellr D S := by
  unfold ellr
  rw [two_bbr_add hn]
  have h1 := wtp_pos p S.card
  have h2 : 0 < DS D S ^ (-(1 / 2 : ℝ)) := Real.rpow_pos_of_pos (SmcBvs.DS_pos D S) _
  have hQ : 0 < 2 * b0 + QS D S := by
    have := SmcBvs.QS_nonneg (by omega : 1 ≤ n) D S
    have := b0_pos
    linarith
  have h3 : 0 < sy D ^ 2 * (2 * b0 + QS D S) := mul_pos (pow_pos hsy 2) hQ
  have h4 := Real.rpow_pos_of_pos h3 (-nuPost n)
  exact mul_pos (mul_pos h1 h2) h4

/-- **(0.2) for `Π^w`, in the `P1SelAt.post_le` form.** If every column is retained, `y` is not constant,
`S₀ ∈ Ω` and `|S₀| ≤ m`, then for every model event `E` and every `U ⊇ {S ∈ Ω^w : ¬E(S)}`,
`1 - Π^w(E ∣ D) ≤ ∑_{S ∈ U} ℓ(S)/ℓ(S₀)`. -/
theorem post_le_of (hn : 2 ≤ n) {D : Data n p} (hret : pret D = p) (hsy : 0 < sy D) {m : ℕ}
    {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D) (hS0m : S0.card ≤ m)
    (E : Finset (Fin p) → Prop) (U : Finset (Finset (Fin p)))
    (hU : ∀ S ∈ P1Sel.Omw p m, ¬ E S → S ∈ U) :
    1 - postProbCap D m (fun S _ _ => E S) ≤ ∑ S ∈ U, ellr D S / ellr D S0 := by
  classical
  have hn1 : 1 ≤ n := by omega
  have hr : ∀ S, 0 ≤ modelPrior D S * mS D S := fun S =>
    mul_nonneg (modelPrior_nonneg D S) (mS_pos hn1 D S).le
  have hr0 : 0 < modelPrior D S0 * mS D S0 := mul_pos (CapAux.modelPrior_pos hS0) (mS_pos hn1 D S0)
  have h1 := TS.postNum_model hn1 D (fun S => S.card ≤ m ∧ E S)
  have h2 := TS.postNum_model hn1 D (fun S => S.card ≤ m)
  -- real forms of the numerator and the denominator
  have hA : (postNum D (fun S _ _ => S.card ≤ m ∧ E S)).toReal =
      ∑ S ∈ Omega D, if S.card ≤ m ∧ E S then modelPrior D S * mS D S else 0 := by
    rw [h1, ENNReal.toReal_sum]
    · refine Finset.sum_congr rfl fun S _ => ?_
      by_cases hc : S.card ≤ m ∧ E S
      · rw [if_pos hc, if_pos hc, ENNReal.toReal_ofReal (hr S)]
      · rw [if_neg hc, if_neg hc, ENNReal.toReal_zero]
    · intro S _
      split_ifs <;> simp
  have hZ : (postNum D (fun S _ _ => S.card ≤ m)).toReal =
      ∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0 := by
    rw [h2, ENNReal.toReal_sum]
    · refine Finset.sum_congr rfl fun S _ => ?_
      by_cases hc : S.card ≤ m
      · rw [if_pos hc, if_pos hc, ENNReal.toReal_ofReal (hr S)]
      · rw [if_neg hc, if_neg hc, ENNReal.toReal_zero]
    · intro S _
      split_ifs <;> simp
  have hP : postProbCap D m (fun S _ _ => E S) =
      (∑ S ∈ Omega D, if S.card ≤ m ∧ E S then modelPrior D S * mS D S else 0) /
        (∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0) := by
    rw [show postProbCap D m (fun S _ _ => E S) =
        (postNum D (fun S _ _ => S.card ≤ m ∧ E S) / postNum D (fun S _ _ => S.card ≤ m)).toReal from rfl,
      ENNReal.toReal_div, hA, hZ]
  -- the complementary numerator
  have hsplit : (∑ S ∈ Omega D, if S.card ≤ m ∧ E S then modelPrior D S * mS D S else 0) +
      (∑ S ∈ Omega D, if S.card ≤ m ∧ ¬ E S then modelPrior D S * mS D S else 0) =
      ∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0 := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun S _ => ?_
    by_cases hk : S.card ≤ m
    · by_cases he : E S
      · rw [if_pos (show S.card ≤ m ∧ E S from ⟨hk, he⟩),
          if_neg (show ¬ (S.card ≤ m ∧ ¬ E S) from fun h => h.2 he), if_pos hk, add_zero]
      · rw [if_neg (show ¬ (S.card ≤ m ∧ E S) from fun h => he h.2),
          if_pos (show S.card ≤ m ∧ ¬ E S from ⟨hk, he⟩), if_pos hk, zero_add]
    · rw [if_neg (show ¬ (S.card ≤ m ∧ E S) from fun h => hk h.1),
        if_neg (show ¬ (S.card ≤ m ∧ ¬ E S) from fun h => hk h.1), if_neg hk, add_zero]
  -- the denominator is at least `π(S₀) m(S₀)`
  have hZ0 : modelPrior D S0 * mS D S0 ≤
      ∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0 := by
    have h := Finset.single_le_sum
      (f := fun S => if S.card ≤ m then modelPrior D S * mS D S else 0)
      (fun S _ => by
        show 0 ≤ (if S.card ≤ m then modelPrior D S * mS D S else 0)
        split_ifs
        · exact hr S
        · exact le_refl 0) hS0
    simp only [if_pos hS0m] at h
    exact h
  -- the complementary numerator is at most `∑_{S ∈ U} π(S) m(S)`
  have hsub : (∑ S ∈ Omega D, if S.card ≤ m ∧ ¬ E S then modelPrior D S * mS D S else 0) ≤
      ∑ S ∈ U, modelPrior D S * mS D S := by
    rw [← Finset.sum_filter]
    refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun S _ _ => hr S)
    intro S hS
    rw [Finset.mem_filter] at hS
    refine hU S ?_ hS.2.2
    unfold P1Sel.Omw
    rw [Finset.mem_filter]
    exact ⟨Finset.mem_univ _, hS.2.1⟩
  rw [hP]
  generalize hNE : (∑ S ∈ Omega D, if S.card ≤ m ∧ E S then modelPrior D S * mS D S else 0) = NE
    at hsplit ⊢
  generalize hNnE : (∑ S ∈ Omega D, if S.card ≤ m ∧ ¬ E S then modelPrior D S * mS D S else 0) = NnE
    at hsplit hsub
  generalize hZZ : (∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0) = Z
    at hsplit hZ0 ⊢
  have hZpos : 0 < Z := lt_of_lt_of_le hr0 hZ0
  have hZne : Z ≠ 0 := hZpos.ne'
  calc 1 - NE / Z = Z / Z - NE / Z := by rw [div_self hZne]
    _ = (Z - NE) / Z := (sub_div _ _ _).symm
    _ = NnE / Z := by rw [show Z - NE = NnE by linarith]
    _ ≤ (∑ S ∈ U, modelPrior D S * mS D S) / (modelPrior D S0 * mS D S0) :=
        div_le_div₀ (Finset.sum_nonneg fun S _ => hr S) hsub hr0 hZ0
    _ = ∑ S ∈ U, modelPrior D S * mS D S / (modelPrior D S0 * mS D S0) := Finset.sum_div _ _ _
    _ = ∑ S ∈ U, ellr D S / ellr D S0 :=
        Finset.sum_congr rfl fun S _ => (ellr_ratio hn hret hsy S S0).symm

/-- **(D11) for every `S`** (no `Ω`-membership needed): `ℓ(S)/ℓ(S ∪ S₀) ≤ (2p)^{s₀} (n+1)^{s₀/2}`. -/
theorem D11_of (hn : 2 ≤ n) (hp : 1 ≤ p) {D : Data n p} (hret : pret D = p) (hsy : 0 < sy D)
    (S0 S : Finset (Fin p)) :
    ellr D S / ellr D (S ∪ S0) ≤ (2 * (p : ℝ)) ^ S0.card * ((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2) := by
  have hn1 : 1 ≤ n := by omega
  rw [ellr_ratio hn hret hsy]
  have hSS : S ⊆ S ∪ S0 := Finset.subset_union_left
  have hk' : (S ∪ S0).card ≤ p := card_le_p _
  have hkk : S.card ≤ (S ∪ S0).card := Finset.card_le_card hSS
  have hd : (S ∪ S0).card - S.card ≤ S0.card := by
    have := Finset.card_union_le S S0
    omega
  have hW : WK n p ≠ 0 := (WK_pos n p).ne'
  have hprior : modelPrior D S / modelPrior D (S ∪ S0) ≤ (2 * (p : ℝ)) ^ S0.card := by
    have hr : modelPrior D S / modelPrior D (S ∪ S0) = wPrior p S.card / wPrior p (S ∪ S0).card := by
      unfold modelPrior
      rw [hret, varpi_eq, varpi_eq]
      exact div_div_div_cancel_right₀ hW _ _
    rw [hr]
    have hp1 : (1 : ℝ) ≤ 2 * (p : ℝ) := by
      have : (1 : ℝ) ≤ p := by exact_mod_cast hp
      linarith
    calc wPrior p S.card / wPrior p (S ∪ S0).card ≤ (2 * (p : ℝ)) ^ ((S ∪ S0).card - S.card) :=
          wPrior_div_le_pow hkk hk'
      _ ≤ (2 * (p : ℝ)) ^ S0.card := pow_le_pow_right₀ hp1 hd
  have hm : mS D S / mS D (S ∪ S0) ≤ ((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2) := by
    have h := mS_le_pow_mul hn1 D hSS
    rw [div_le_iff₀ (mS_pos hn1 D (S ∪ S0))]
    refine h.trans (mul_le_mul_of_nonneg_right ?_ (mS_pos hn1 D _).le)
    apply Real.rpow_le_rpow_of_exponent_le
    · have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      linarith
    · have : (((S ∪ S0).card - S.card : ℕ) : ℝ) ≤ S0.card := by exact_mod_cast hd
      linarith
  rw [mul_div_mul_comm]
  exact mul_le_mul hprior hm (div_nonneg (mS_pos hn1 D S).le (mS_pos hn1 D _).le) (by positivity)

end Posterior

/-! ## 4. Smoother facts: (D1) with `g = 1`, Pythagoras, (D5) -/

section Smoother

variable {n p : ℕ}

/-- `‖u - P u‖² = ‖u‖² - ‖P u‖²`. -/
lemma resid_dot (D : Data n p) (S : Finset (Fin p)) (u : Fin n → ℝ) :
    (u - PS D S *ᵥ u) ⬝ᵥ (u - PS D S *ᵥ u) = u ⬝ᵥ u - (PS D S *ᵥ u) ⬝ᵥ (PS D S *ᵥ u) := by
  have h := dot_colProj (colSub (Xmat D) S) u
  unfold PS
  simp only [sub_dotProduct, dotProduct_sub]
  rw [dotProduct_comm (colProj (colSub (Xmat D) S) *ᵥ u) u, h]
  ring

lemma VSr_nonneg (D : Data n p) (S0 S : Finset (Fin p)) : 0 ≤ VSr S0 D S := by
  have hST : S ⊆ S ∪ S0 := Finset.subset_union_left
  have hpy := proj_nested_pyth (Xmat D) hST (ystd D)
  have hrS := resid_dot D S (ystd D)
  have hrT := resid_dot D (S ∪ S0) (ystd D)
  have hd := dself_nonneg ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ystd D)
  have hdiff : 0 ≤ (PS D (S ∪ S0) *ᵥ ystd D) ⬝ᵥ (PS D (S ∪ S0) *ᵥ ystd D)
      - (PS D S *ᵥ ystd D) ⬝ᵥ (PS D S *ᵥ ystd D) := by
    unfold PS
    linarith [hpy, hd]
  have hmul := mul_nonneg (sq_nonneg (sy D)) hdiff
  unfold VSr RSr
  rw [hrS, hrT]
  linarith

/-- **(D1) with `g ≥ 1`, `P1SelAt.D1Q` form**: `Q_S ≤ ‖(I - P_S) y_c‖² + 2‖y_c‖²/(n+1)` if `S = ∅` or
`λ_min(G_S) ≥ 1`. -/
theorem D1Q_of (hn : 2 ≤ n) {D : Data n p} (hsy : 0 < sy D) (S : Finset (Fin p))
    (hS : S = ∅ ∨ 1 ≤ lambdaMin (gram D S)) :
    QSr D S ≤ RSr D S + 2 / ((n : ℝ) + 1) * yc2 D := by
  have hn1 : 1 ≤ n := by omega
  have hnpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hyy := sy_sq_ystd hn hsy
  have hres := resid_dot D S (ystd D)
  have hPP := dself_nonneg (PS D S *ᵥ ystd D)
  have hRR := dself_nonneg (ystd D - PS D S *ᵥ ystd D)
  have hc0 : 0 ≤ 2 / ((n : ℝ) + 1) := by positivity
  have key : QS D S ≤ (ystd D - PS D S *ᵥ ystd D) ⬝ᵥ (ystd D - PS D S *ᵥ ystd D)
      + 2 / ((n : ℝ) + 1) * (ystd D ⬝ᵥ ystd D) := by
    by_cases h0 : S = ∅
    · subst h0
      have hP0 : PS D (∅ : Finset (Fin p)) *ᵥ ystd D = 0 := by
        obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub (Xmat D) (∅ : Finset (Fin p))) (ystd D)
        have hθ0 : θ = 0 := funext fun x => absurd x.2 (Finset.notMem_empty _)
        unfold PS
        rw [hθ, hθ0, Matrix.mulVec_zero]
      have hQ : QS D (∅ : Finset (Fin p)) ≤ ystd D ⬝ᵥ ystd D := by
        have h := Qscore_le_J hn1 (Aof D (∅ : Finset (Fin p))) (ystd D) 0
        simp only [Matrix.mulVec_zero, sub_zero, zero_dotProduct, zero_div, add_zero] at h
        exact h
      rw [hP0, sub_zero]
      have := mul_nonneg hc0 (dself_nonneg (ystd D))
      linarith
    · have hne : S.Nonempty := Finset.nonempty_iff_ne_empty.mpr h0
      have hmin : 1 ≤ lambdaMin ((colSub (Xmat D) S)ᵀ * colSub (Xmat D) S) := by
        rcases hS with h | h
        · exact absurd h h0
        · rw [gram_eq_Aof] at h
          exact h
      have hlow := D1_lower hn1 one_pos (Xmat D) hne hmin (ystd D)
      have hQe : QS D S = ystd D ⬝ᵥ ystd D
          - ystd D ⬝ᵥ (Msmooth n (colSub (Xmat D) S)) *ᵥ ystd D := by
        rw [QS_eq_Qscore_colSub, Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub]
      have hc : (n : ℝ) / (n + 1) * (1 - 1 / (((n : ℝ) + 1) * 1))
          = 1 - (2 * (n : ℝ) + 1) / ((n : ℝ) + 1) ^ 2 := by
        have hn0 : (n : ℝ) + 1 ≠ 0 := hnpos.ne'
        field_simp <;> ring
      have hc2 : (2 * (n : ℝ) + 1) / ((n : ℝ) + 1) ^ 2 ≤ 2 / ((n : ℝ) + 1) := by
        rw [div_le_div_iff₀ (by positivity) hnpos]
        nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
      rw [hc] at hlow
      unfold PS at hres hPP hRR ⊢
      rw [hQe, hres]
      have hb := mul_le_mul_of_nonneg_right hc2 hPP
      have hba : (colProj (colSub (Xmat D) S) *ᵥ ystd D) ⬝ᵥ (colProj (colSub (Xmat D) S) *ᵥ ystd D)
          ≤ ystd D ⬝ᵥ ystd D := by linarith
      have hab := mul_le_mul_of_nonneg_left hba hc0
      linarith [hlow, hb, hab]
  unfold QSr RSr
  rw [← hyy]
  have := mul_le_mul_of_nonneg_left key (sq_nonneg (sy D))
  linarith

/-- **(D5), `P1SelAt.D5` form** (with `η = 1/((n+1) g)`): for `S' = S ∪ S₀` nonempty with `λ_min(G_{S'}) ≥ g > 0`,
`(n/(n+1)) (V_S - η ‖y_c‖²) ≤ Q_S - Q_{S'}`. -/
theorem D5_of (hn : 2 ≤ n) {D : Data n p} (hsy : 0 < sy D) (S0 S : Finset (Fin p)) {g : ℝ} (hg : 0 < g)
    (hT : (S ∪ S0).Nonempty) (hmin : g ≤ lambdaMin (gram D (S ∪ S0))) :
    (n : ℝ) / (n + 1) * (VSr S0 D S - 1 / (((n : ℝ) + 1) * g) * yc2 D) ≤ QSr D S - QSr D (S ∪ S0) := by
  have hn1 : 1 ≤ n := by omega
  have hST : S ⊆ S ∪ S0 := Finset.subset_union_left
  have hmin' : g ≤ lambdaMin ((colSub (Xmat D) (S ∪ S0))ᵀ * colSub (Xmat D) (S ∪ S0)) := by
    rw [gram_eq_Aof] at hmin
    exact hmin
  have h5 := D5_lower hn1 hg (Xmat D) hST hT hmin' (ystd D)
  have hpy := proj_nested_pyth (Xmat D) hST (ystd D)
  have hrS := resid_dot D S (ystd D)
  have hrT := resid_dot D (S ∪ S0) (ystd D)
  have hRT := dself_nonneg (ystd D - PS D (S ∪ S0) *ᵥ ystd D)
  have hyy := sy_sq_ystd hn hsy
  have hQ : QS D S - QS D (S ∪ S0) = ystd D ⬝ᵥ
      (Msmooth n (colSub (Xmat D) (S ∪ S0)) - Msmooth n (colSub (Xmat D) S)) *ᵥ ystd D := by
    rw [QS_eq_Qscore_colSub, QS_eq_Qscore_colSub, Qscore_eq_dot, Qscore_eq_dot]
    simp only [Matrix.sub_mulVec, dotProduct_sub, Matrix.one_mulVec]
    ring
  have hη : 0 ≤ 1 / (((n : ℝ) + 1) * g) := by positivity
  have hc : 0 ≤ (n : ℝ) / (n + 1) := by positivity
  unfold PS at hrS hrT hRT
  unfold VSr RSr QSr PS
  rw [hrS, hrT, ← hyy]
  -- abbreviations
  generalize ha : ystd D ⬝ᵥ ystd D = a at *
  generalize hbS : (colProj (colSub (Xmat D) S) *ᵥ ystd D) ⬝ᵥ (colProj (colSub (Xmat D) S) *ᵥ ystd D) = bS
    at *
  generalize hbT : (colProj (colSub (Xmat D) (S ∪ S0)) *ᵥ ystd D) ⬝ᵥ
      (colProj (colSub (Xmat D) (S ∪ S0)) *ᵥ ystd D) = bT at *
  generalize hdd : ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ystd D) ⬝ᵥ
      ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ystd D) = d at *
  rw [← hQ] at h5
  -- `bT ≤ a`, so `η bT ≤ η a`
  have hTa : bT ≤ a := by linarith
  have h1 : 1 / (((n : ℝ) + 1) * g) * bT ≤ 1 / (((n : ℝ) + 1) * g) * a := mul_le_mul_of_nonneg_left hTa hη
  have h2 : (n : ℝ) / (n + 1) * ((bT - bS) - 1 / (((n : ℝ) + 1) * g) * a)
      ≤ (n : ℝ) / (n + 1) * (d - 1 / (((n : ℝ) + 1) * g) * bT) := by
    apply mul_le_mul_of_nonneg_left _ hc
    rw [hpy]
    linarith
  have h3 := mul_le_mul_of_nonneg_left (h2.trans h5) (sq_nonneg (sy D))
  -- the goal is `h3` after expanding the products (linarith multiplies out polynomial products)
  linarith [h3]

end Smoother

/-! ## 5. A7′^ϰ(a) in variance form -/

section Floor

lemma pad_restrict {q : ℕ} (T : Finset (Fin q)) (w : Fin q → ℝ) (hw : ∀ j, j ∉ T → w j = 0) :
    padVec (Subtype.val : T → Fin q) (fun k => w k.1) = w := by
  funext j
  by_cases hj : j ∈ T
  · exact padVec_apply Subtype.val_injective (fun k : T => w k.1) ⟨j, hj⟩
  · rw [hw j hj]
    refine padVec_apply_of_notMem _ ?_
    rintro ⟨k, rfl⟩
    exact hj k.2

/-- **`P1SelAt.floor`** from `SmallSetFloorKappa` (`Var(wᵀζ) = wᵀ Corr w`, Rayleigh bound on `S₀ ∪ J`). -/
theorem floor_of (tr : TruthSeq) (n : ℕ) {L A vk φ : ℝ} (hsg : SubGaussian tr L)
    (hfl : SmallSetFloorKappa tr A vk φ) :
    ∀ J : Finset (Fin (tr.p n)), Disjoint J (tr.S0 n) → J.card ≤ j0kappa A vk (tr.S0 n).card →
      ∀ w : Fin (tr.p n) → ℝ, (∀ j, j ∉ tr.S0 n ∪ J → w j = 0) →
        φ ^ 2 * ∑ j, w j ^ 2 ≤ variance (tr.wz n w) (tr.Px n) := by
  intro J hJ hcard w hw
  classical
  have hL2 := hsg.memLp_two n
  have hv := variance_wzs (Px := tr.Px n) hL2 w
  rw [wzs_eq, Gam_eq] at hv
  rw [hv]
  have hpad := pad_restrict (tr.S0 n ∪ J) w hw
  have hsum : ∑ j, w j ^ 2 = (fun k : ↥(tr.S0 n ∪ J) => w k.1) ⬝ᵥ (fun k : ↥(tr.S0 n ∪ J) => w k.1) := by
    rw [← pad_dot Subtype.val_injective (fun k : ↥(tr.S0 n ∪ J) => w k.1), hpad]
    show ∑ j, w j ^ 2 = ∑ j, w j * w j
    simp only [sq]
  have hquad : w ⬝ᵥ (Matrix.of (tr.corr n)) *ᵥ w =
      (fun k : ↥(tr.S0 n ∪ J) => w k.1) ⬝ᵥ (corrMat tr n (tr.S0 n ∪ J)) *ᵥ
        (fun k : ↥(tr.S0 n ∪ J) => w k.1) := by
    conv_lhs => rw [← hpad]
    rw [pad_quad Subtype.val_injective]
    rfl
  rw [hsum, hquad]
  rcases isEmpty_or_nonempty ↥(tr.S0 n ∪ J) with hTe | hTne
  · have h0 : (fun k : ↥(tr.S0 n ∪ J) => w k.1) ⬝ᵥ (fun k : ↥(tr.S0 n ∪ J) => w k.1) = 0 := by
      simp [dotProduct]
    have h1 : (fun k : ↥(tr.S0 n ∪ J) => w k.1) ⬝ᵥ (corrMat tr n (tr.S0 n ∪ J)) *ᵥ
        (fun k : ↥(tr.S0 n ∪ J) => w k.1) = 0 := by
      simp [dotProduct]
    rw [h0, h1]
    simp
  · have hH : (corrMat tr n (tr.S0 n ∪ J)).IsHermitian :=
      Matrix.IsHermitian.ext_iff.mpr fun j k => by
        rw [star_trivial]
        exact corr_symm _ _
    exact (le_lambdaMin_iff hH (φ ^ 2)).mp (hfl.floor n J hJ hcard) _

end Floor

/-! ## 6. The residual interface and the assembly of `P1SelAt` -/

/-- **Residual prerequisites of Part I(ii) at one `n`** (NOT proved here): the fields of `P1Sel.P1SelAt` that are
*not* discharged in §§3–5, stated with the concrete `QSr`, `DS`, `yc2`, `RSr`, `VSr` fixed there. Data: the good
event `ℰ` (`Ecal`), `‖e‖²` (`e2`), `‖μ‖²` (`mu2`), `n ε̄²` (`nebar2`), `N_S` (`NS`), `Δ_S` (`DelS`), `χ²_J` (`chi2`),
`‖W_J‖²` (`WJ`), `‖W_T‖²` (`WT`), `‖W_{S'∣S}‖²` (`WG`), `θ*_j²` (`th2`). Extra: every column is non-constant on
`ℰ` (`allRet`, so `p_ret = p`). -/
structure SelResid (pp : SelPar) (n p : ℕ) (S0 : Finset (Fin p)) (m : ℕ) (μ : Measure (Data n p))
    (bj : Fin p → ℝ) (varw : (Fin p → ℝ) → ℝ) where
  Ecal : Set (Data n p)
  e2 : Data n p → ℝ
  mu2 : Data n p → ℝ
  nebar2 : Data n p → ℝ
  NS : Data n p → Finset (Fin p) → ℝ
  DelS : Data n p → Finset (Fin p) → ℝ
  chi2 : Data n p → Finset (Fin p) → ℝ
  WJ : Data n p → Finset (Fin p) → ℝ
  WT : Data n p → Finset (Fin p) → ℝ
  WG : Data n p → Finset (Fin p) → ℝ
  th2 : Data n p → Fin p → ℝ
  prob_Ecal : μ Ecalᶜ ≤ ENNReal.ofReal (9 / n)
  notExc : ∀ D ∈ Ecal, ¬ Exceptional D
  allRet : ∀ D ∈ Ecal, ∀ j, ¬ IsConstVec (xcol D j)
  DG : ∀ D ∈ Ecal, ∀ S J, Disjoint S J → (S ∪ J).card ≤ P1Sel.qw pp n →
    (P1Sel.cD pp * ((n : ℝ) + 1)) ^ J.card ≤ DS D (S ∪ J) / DS D S
  gram_E2 : ∀ D ∈ Ecal, ∀ T : Finset (Fin p), T.card ≤ P1Sel.qw pp n → ∀ c : T → ℝ, ∃ w : Fin p → ℝ,
    (∀ j, j ∉ T → w j = 0) ∧ (∑ i, c i ^ 2) / 2 ≤ ∑ j, w j ^ 2 ∧ (n : ℝ) / 2 * varw w ≤ c ⬝ᵥ (gram D T *ᵥ c)
  th2_ge : ∀ D ∈ Ecal, ∀ j, bj j ^ 2 / 2 ≤ th2 D j
  E1 : ∀ D ∈ Ecal, |e2 D - P1Sel.NN n| ≤ 29 * pp.K ^ 2 * Real.sqrt (n * P1Sel.lg n)
  E_mu : ∀ D ∈ Ecal, mu2 D ≤ n * P1Sel.ME pp
  yc_le : ∀ D ∈ Ecal, yc2 D ≤ 2 * mu2 D + 2 * e2 D
  E3 : ∀ D ∈ Ecal, ∀ S, S0 ⊆ S → S.card ≤ P1Sel.qw pp n → P1Sel.NN n * (1 - P1Sel.dtil pp n) ≤ QSr D S
  S_T : ∀ D ∈ Ecal, ∀ T : Finset (Fin p), 1 ≤ T.card → T.card ≤ P1Sel.qw pp n →
    WT D T ≤ P1Sel.vkb pp n * (2 * T.card + 3 * P1Sel.xd pp T.card p n)
  S_J : ∀ D ∈ Ecal, ∀ J ∈ P1Sel.supJ p S0 m 0,
    WJ D J ≤ P1Sel.vkb pp n * (2 * J.card + 3 * P1Sel.xd pp J.card p n)
  N1 : ∀ D ∈ Ecal, nebar2 D ≤ 2 * pp.K ^ 2 * P1Sel.lg n
  PR_J : ∀ D ∈ Ecal, ∀ J ∈ P1Sel.supJ p S0 m 0, chi2 D J ≤ (1 + 5 * P1Sel.del pp n) *
    (Real.sqrt (WJ D J) + 3 * P1Sel.del pp n * Real.sqrt (WT D S0)
      + 2 * P1Sel.del pp n * Real.sqrt (nebar2 D)) ^ 2
  PR_S : ∀ D ∈ Ecal, ∀ S ∈ P1Sel.undJ p S0 (j0kappa pp.A pp.vk S0.card), NS D S ≤ (1 + 5 * P1Sel.del pp n) *
    (Real.sqrt (WG D S) + 3 * P1Sel.del pp n * Real.sqrt (WT D S)
      + 2 * P1Sel.del pp n * Real.sqrt (nebar2 D)) ^ 2
  WT_empty : ∀ D, WT D ∅ = 0
  D10 : ∀ D ∈ Ecal, ∀ J ∈ P1Sel.supJ p S0 m 0, ∀ g : ℝ, 0 < g → g ≤ lambdaMin (gram D S0) →
    QSr D S0 - QSr D (S0 ∪ J) ≤ (n : ℝ) / (n + 1) * (chi2 D J + yc2 D / (((n : ℝ) + 1) * g))
  RS_le : ∀ D ∈ Ecal, ∀ T, S0 ⊆ T → RSr D T ≤ e2 D
  D6 : ∀ D ∈ Ecal, ∀ S, P1Sel.NN n * P1Sel.φ0 pp ^ 2 ≤ lambdaMin (gram D (S ∪ S0)) →
    ∀ j ∈ S0 \ S, P1Sel.NN n * P1Sel.φ0 pp ^ 2 * th2 D j ≤ DelS D S
  sqrtV : ∀ D ∈ Ecal, ∀ S, Real.sqrt (DelS D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VSr S0 D S)
  e2_nonneg : ∀ D ∈ Ecal, 0 ≤ e2 D
  NS_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ NS D S
  DelS_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ DelS D S
  chi2_nonneg : ∀ D ∈ Ecal, ∀ J, 0 ≤ chi2 D J
  WT_nonneg : ∀ D ∈ Ecal, ∀ T, 0 ≤ WT D T
  nebar2_nonneg : ∀ D ∈ Ecal, 0 ≤ nebar2 D
  WJ_nonneg : ∀ D ∈ Ecal, ∀ J, 0 ≤ WJ D J
  WG_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ WG D S
  SCb : ∀ S ∈ P1Sel.undJ p S0 (j0kappa pp.A pp.vk S0.card), ∀ x : ℝ, 0 < x →
    16 * pp.vk * (2 * ((S0 \ S).card : ℝ) + x) ≤ (Real.sqrt n / (6 * P1Sel.bsc pp ^ 3)) ^ 2 →
    μ {D | (pp.vk + 24 * P1Sel.bsc pp ^ 3 * Real.sqrt (16 * pp.vk * (2 * ((S0 \ S).card : ℝ) + x))
          / Real.sqrt n) *
        (((S0 \ S).card : ℝ) + 2 * Real.sqrt (((S0 \ S).card : ℝ) * x) + 2 * x) < WG D S}
      ≤ ENNReal.ofReal (3 * Real.exp (-x))
  SCc : ∀ J ∈ P1Sel.supJ p S0 m 0, ∀ R0 lm : ℝ, 0 < R0 → 4 * (J.card : ℝ) ≤ R0 ^ 2 →
    R0 ≤ Real.sqrt n / (16 * P1Sel.bsc pp) →
    0 < lm → lm ≤ 1 → lm * (pp.vk + 24 * P1Sel.bsc pp ^ 3 * R0 / Real.sqrt n) < 1 →
    ∫⁻ D, ENNReal.ofReal (if WJ D J ≤ R0 ^ 2 then Real.exp (lm * WJ D J / 2) else 0) ∂μ
      ≤ ENNReal.ofReal ((1 - lm * (pp.vk + 24 * P1Sel.bsc pp ^ 3 * R0 / Real.sqrt n)) ^ (-(J.card : ℝ) / 2)
          + Real.exp (-2 * R0 ^ 2))
  WJ_meas : ∀ J, Measurable fun D => WJ D J

section Assembly

variable {pp : SelPar} {n p : ℕ} {S0 : Finset (Fin p)} {m : ℕ} {μ : Measure (Data n p)}
  {bj : Fin p → ℝ} {varw : (Fin p → ℝ) → ℝ}

lemma NNφ_pos (hn : 2 ≤ n) (hφ : 0 < pp.φ) : 0 < P1Sel.NN n * P1Sel.φ0 pp ^ 2 := by
  have h1 := NN_pos hn
  have h2 : 0 < P1Sel.φ0 pp := by unfold P1Sel.φ0; linarith
  exact mul_pos h1 (pow_pos h2 2)

/-- **Assembly of `P1SelAt`** from the residual interface: the posterior layer, (D1Q), (D5), `pyth`, `VS_nonneg`
are filled from §§3–4; `floor` is passed in (§5 proves it for the truth). -/
def p1SelAtOfResid (R : SelResid pp n p S0 m μ bj varw) (hn : 2 ≤ n) (hp : 1 ≤ p) (hS0m : S0.card ≤ m)
    (hS0cap : S0.card ≤ n / 2) (hφ : 0 < pp.φ)
    (hfloor : ∀ J : Finset (Fin p), Disjoint J S0 → J.card ≤ j0kappa pp.A pp.vk S0.card →
      ∀ w : Fin p → ℝ, (∀ j, j ∉ S0 ∪ J → w j = 0) → pp.φ ^ 2 * ∑ j, w j ^ 2 ≤ varw w) :
    P1Sel.P1SelAt pp n p S0 m μ bj varw where
  Ecal := R.Ecal
  ell := ellr
  wt := wtp p
  DS := SmcBvs.DS
  QS := QSr
  bb := bbr
  yc2 := P1SelInst.yc2
  e2 := R.e2
  mu2 := R.mu2
  nebar2 := R.nebar2
  RS := RSr
  VS := VSr S0
  NS := R.NS
  DelS := R.DelS
  chi2 := R.chi2
  WJ := R.WJ
  WT := R.WT
  WG := R.WG
  th2 := R.th2
  prob_Ecal := R.prob_Ecal
  notExc := R.notExc
  ell_pos := fun D hD S => ellr_pos hn (sy_pos_of_not_exc hn (R.notExc D hD)) S
  ell_def := fun D _ S => rfl
  post_le := fun D hD E U hU =>
    post_le_of hn (pret_eq_of_allRet (R.allRet D hD)) (sy_pos_of_not_exc hn (R.notExc D hD))
      (S0_mem_Omega (R.allRet D hD) hS0cap) hS0m E U hU
  wt_pos := wtp_pos p
  DS_pos := fun D _ S => SmcBvs.DS_pos D S
  QS_nonneg := fun D _ S => QSr_nonneg (by omega) D S
  D2 := fun D _ S T h => D2_det_ratio_le n (Xmat D) h
  D3a := fun k k' hkk hk' => by
    rw [wtp_eq (k := k) (by omega), wtp_eq (k := k') hk']
    exact wPrior_div_le_pow hkk.le hk'
  D3b := fun j hj hsj => by
    rw [wtp_eq (k := S0.card + j) hsj, wtp_eq (k := S0.card) (by omega)]
    obtain ⟨h1, h2⟩ := lem_prior_e (p := p) (s0 := S0.card) hj hsj
    have e : (2 : ℝ) ^ (-(j : ℤ)) = (2 : ℝ)⁻¹ ^ j := by rw [_root_.zpow_neg, zpow_natCast, inv_pow]
    rw [e]
    exact h1.trans h2
  D11 := fun D hD S =>
    D11_of hn hp (pret_eq_of_allRet (R.allRet D hD)) (sy_pos_of_not_exc hn (R.notExc D hD)) S0 S
  DG := R.DG
  gram_E2 := R.gram_E2
  floor := hfloor
  th2_ge := R.th2_ge
  E1 := R.E1
  E_mu := R.E_mu
  yc_le := R.yc_le
  bb_eq := fun D _ => rfl
  bb_pos := fun D hD => bbr_pos hn (sy_pos_of_not_exc hn (R.notExc D hD))
  E3 := R.E3
  S_T := R.S_T
  S_J := R.S_J
  N1 := R.N1
  PR_J := R.PR_J
  PR_S := R.PR_S
  WT_empty := R.WT_empty
  D10 := R.D10
  D1Q := fun D hD S hS => D1Q_of hn (sy_pos_of_not_exc hn (R.notExc D hD)) S hS
  Q_mono := fun D _ S T h => QSr_mono (by omega) D h
  pyth := fun D _ S => by unfold VSr; ring
  RS_le := R.RS_le
  D5 := fun D hD S hT hmin => by
    have e : P1Sel.eta pp n = 1 / (((n : ℝ) + 1) * (P1Sel.NN n * P1Sel.φ0 pp ^ 2)) := by
      unfold P1Sel.eta
      ring
    rw [e]
    exact D5_of hn (sy_pos_of_not_exc hn (R.notExc D hD)) S0 S (NNφ_pos hn hφ) hT hmin
  D6 := R.D6
  sqrtV := R.sqrtV
  yc2_nonneg := fun D _ => yc2_nonneg hn D
  e2_nonneg := R.e2_nonneg
  VS_nonneg := fun D _ S => VSr_nonneg D S0 S
  NS_nonneg := R.NS_nonneg
  DelS_nonneg := R.DelS_nonneg
  chi2_nonneg := R.chi2_nonneg
  WT_nonneg := R.WT_nonneg
  nebar2_nonneg := R.nebar2_nonneg
  WJ_nonneg := R.WJ_nonneg
  WG_nonneg := R.WG_nonneg
  SCb := R.SCb
  SCc := R.SCc
  WJ_meas := R.WJ_meas

end Assembly

/-! ## 7. The reduced instantiation hypothesis and the reduction -/

/-- **Residual input of Part I(ii) (NOT proved here).** Same quantifiers as `P1Bridge.P1SelInstantiation`, with
`P1SelAt` replaced by the residual interface `SelResid`. -/
def P1SelResidInstantiation : Prop :=
  ∀ (pp : SelPar), pp.Valid → ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ),
    CandidateProjection tr Q Pd → (∀ n, tr.α n = 0) → (∀ n, tr.σ n = 1) →
    Sparsity tr pp.s → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) → Dimension tr pp.A → SubGaussian tr pp.L →
    NoNearCollinearity tr pp.cψ → BoundedSNR tr pp.κbar → SubGaussianResidual tr Q pp.K →
    BoundedScoreVar tr Q pp.vk → SmallSetFloorKappa tr pp.A pp.vk pp.φ →
    (∀ n : ℕ, (pp.s : ℝ) ≤ pp.cw * Real.log n → pp.s ≤ mbar n ∧ (mbar n : ℝ) ≤ pp.cw * Real.log n) →
    ∃ nIn : ℕ, ∀ n : ℕ, nIn ≤ n →
      Nonempty (SelResid pp n (tr.p n) (tr.S0 n) (mbar n) (Pd n) (fun j => tr.beff n j)
        (fun w => variance (tr.wz n w) (tr.Px n)))

/-- **`P1SelInstantiation` from the residual instantiation.** -/
theorem p1SelInstantiation_of_resid (h : P1SelResidInstantiation) : P1Bridge.P1SelInstantiation := by
  intro pp hv tr Q Pd mbar hCP hα hσ hsp hs1 hdim hsg hnnc hsnr hres hsv hfl hmbar
  obtain ⟨nIn, hIn⟩ := h pp hv tr Q Pd mbar hCP hα hσ hsp hs1 hdim hsg hnnc hsnr hres hsv hfl hmbar
  have hlog : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  obtain ⟨N1, hN1⟩ := Filter.eventually_atTop.mp (hlog.eventually_ge_atTop ((pp.s : ℝ) / pp.cw))
  refine ⟨max nIn (max N1 (2 * pp.s + 2)), fun n hn => ?_⟩
  have hnIn : nIn ≤ n := le_trans (le_max_left _ _) hn
  have hN1n : N1 ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn2s : 2 * pp.s + 2 ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  have hn2 : 2 ≤ n := by omega
  obtain ⟨R⟩ := hIn n hnIn
  have hcw : (pp.s : ℝ) ≤ pp.cw * Real.log n := by
    have h1 := hN1 n hN1n
    rw [div_le_iff₀ hv.cw_pos] at h1
    linarith
  have hS0s := hsp.card_S0_le n
  have hS0m : (tr.S0 n).card ≤ mbar n := le_trans hS0s (hmbar n hcw).1
  have hS0cap : (tr.S0 n).card ≤ n / 2 := by
    rw [Nat.le_div_iff_mul_le two_pos]
    omega
  have hp : 1 ≤ tr.p n := by
    have := (hdim.bounds n hn2).1
    omega
  exact ⟨p1SelAtOfResid R hn2 hp hS0m hS0cap hv.φ_pos (floor_of tr n hsg hfl)⟩

end P1SelInst
end Cor2G
end SmcBvs
