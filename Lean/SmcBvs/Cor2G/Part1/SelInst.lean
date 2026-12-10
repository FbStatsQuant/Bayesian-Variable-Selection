import SmcBvs.Cor2G.Part1.Bridge
import SmcBvs.Cor2G.Part1.RowInst

/-!
# Concrete selection bounds for Corollary 2G, Part I(ii)

The posterior and projection bounds below use the centred response of the shared row.
The signal bound keeps the missing coefficient through projection, rescaling and zero padding.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs.Cor2G.P1SelInst

open P1Inst

variable {n p : ℕ} {tr : TruthSeq}

/-- Quadratic score in the original response units. -/
def QSr (D : Data n p) (S : Finset (Fin p)) : ℝ := sy D ^ 2 * QS D S

/-- The unnormalised posterior weight in the same units as the row score. -/
def ellr (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  wF p S.card * DS D S ^ (-(1 / 2 : ℝ)) * (2 * (b0 * sy D ^ 2) + QSr D S) ^ (-nuPost n)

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

/-- `N_S := ‖(P_{S ∪ S₀} - P_S) e‖²`, `e = Cε`. -/
def NSF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ resC (tr := tr) D -
      colProj (colSub (Xmat D) S) *ᵥ resC (tr := tr) D) ⬝ᵥ
    (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ resC (tr := tr) D -
      colProj (colSub (Xmat D) S) *ᵥ resC (tr := tr) D)

/-- `Δ_S := ‖(P_{S ∪ S₀} - P_S) μ_c‖²`. -/
def DelF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  ((colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S)) *ᵥ muVec D (tr.β n)) ⬝ᵥ
    ((colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S)) *ᵥ muVec D (tr.β n))

private lemma K0_pos (n : ℕ) : 0 < K0 n := by
  have h1 := b0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos a0_pos
  have h5 : 0 < Real.pi ^ ((n : ℝ) / 2) := Real.rpow_pos_of_pos Real.pi_pos _
  have h6 : 0 < (2 * b0) ^ a0 := Real.rpow_pos_of_pos (by linarith) _
  unfold K0
  exact div_pos (mul_pos h6 h3) (mul_pos h5 h4)

private lemma mS_eq_K0 (D : Data n p) (S : Finset (Fin p)) :
    mS D S = K0 n * DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n)) := rfl

private lemma alg_aux {W K w x s y : ℝ} (hW : W ≠ 0) (hK : K ≠ 0) :
    w * x * (s * y) = W * s / K * (w / W * (K * x * y)) := by
  symm
  calc W * s / K * (w / W * (K * x * y)) = (W / W) * (K / K) * (w * x * (s * y)) := by ring
    _ = w * x * (s * y) := by rw [div_self hW, div_self hK, one_mul, one_mul]

/-- `ℓ(S) = c_D · π(S) m(S)` with `c_D > 0` independent of `S`, when every column is retained (`p_ret = p`). -/
private lemma ellr_eq (hn : 2 ≤ n) {D : Data n p} (hret : pret D = p) (S : Finset (Fin p)) :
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
  have hscale : 2 * (b0 * sy D ^ 2) + QSr D S = sy D ^ 2 * (2 * b0 + QS D S) := by
    unfold QSr
    ring
  have hcard := (Finset.card_le_univ S).trans_eq (Fintype.card_fin p)
  unfold ellr
  rw [hscale, Real.mul_rpow (sq_nonneg _) hQ, wF_of_le hcard, hmP, mS_eq_K0, he]
  exact alg_aux hWK hK0

private lemma ellr_ratio (hn : 2 ≤ n) {D : Data n p} (hret : pret D = p) (hsy : 0 < sy D) (S T : Finset (Fin p)) :
    ellr D S / ellr D T = (modelPrior D S * mS D S) / (modelPrior D T * mS D T) := by
  have hs : 0 < (sy D ^ 2) ^ (-nuPost n) := Real.rpow_pos_of_pos (pow_pos hsy 2) _
  have hc : WK n p * (sy D ^ 2) ^ (-nuPost n) / K0 n ≠ 0 :=
    (div_pos (mul_pos (WK_pos n p) hs) (K0_pos n)).ne'
  rw [ellr_eq hn hret S, ellr_eq hn hret T, mul_div_mul_left _ _ hc]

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
  have hsum (B : Finset (Fin p) → Prop) :
      (postNum D (fun S _ _ => B S)).toReal =
        ∑ S ∈ Omega D, if B S then modelPrior D S * mS D S else 0 := by
    rw [TS.postNum_model hn1 D B, ENNReal.toReal_sum]
    · exact Finset.sum_congr rfl fun S _ => by
        by_cases h : B S <;> simp [h, ENNReal.toReal_ofReal (hr S)]
    · intro S _
      split_ifs <;> simp
  have hP : postProbCap D m (fun S _ _ => E S) =
      (∑ S ∈ Omega D, if S.card ≤ m ∧ E S then modelPrior D S * mS D S else 0) /
        (∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0) := by
    rw [postProbCap, ENNReal.toReal_div, hsum (fun S => S.card ≤ m ∧ E S), hsum (fun S => S.card ≤ m)]
    congr 1 <;> exact Finset.sum_congr rfl fun S _ => by split_ifs <;> rfl
  -- the complementary numerator
  have hsplit : (∑ S ∈ Omega D, if S.card ≤ m ∧ E S then modelPrior D S * mS D S else 0) +
      (∑ S ∈ Omega D, if S.card ≤ m ∧ ¬ E S then modelPrior D S * mS D S else 0) =
      ∑ S ∈ Omega D, if S.card ≤ m then modelPrior D S * mS D S else 0 := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun S _ => ?_
    by_cases hk : S.card ≤ m <;> by_cases he : E S <;> simp [hk, he]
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

lemma ycV_eq_smul {p : ℕ} {D : Data n p} (hsy : sy D ≠ 0) : ycV D = sy D • ystd D := by
  funext i
  simp only [ycV, ystd, Pi.smul_apply, smul_eq_mul]
  field_simp [hsy] <;> ring

lemma Qscore_smul {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι] (m : ℕ)
    (A : Matrix ι κ ℝ) (c : ℝ) (Y : ι → ℝ) : Qscore m A (c • Y) = c ^ 2 * Qscore m A Y := by
  unfold Qscore
  simp only [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]
  ring

/-- `Q_S` in reduced units is the slab score of the centred raw response. -/
lemma QSr_eq_QF {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n))) :
    QSr D S = QF D S := by
  unfold QSr P1Inst.QF
  rw [QS_eq_Qscore_colSub, ycV_eq_smul hsy, Qscore_smul]

/-- `‖(I - P_T) y_c‖²` in reduced units. -/
lemma RSr_eq {p : ℕ} {D : Data n p} (hsy : sy D ≠ 0) (T : Finset (Fin p)) :
    RSr D T =
      (ycV D - colProj (colSub (Xmat D) T) *ᵥ ycV D) ⬝ᵥ (ycV D - colProj (colSub (Xmat D) T) *ᵥ ycV D) := by
  unfold RSr PS
  rw [ycV_eq_smul hsy]
  simp only [Matrix.mulVec_smul, ← smul_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
  ring

/-- `V_S = ‖(P_{S ∪ S₀} - P_S) y_c‖²`. -/
lemma VSr_eq {p : ℕ} {D : Data n p} (hsy : sy D ≠ 0) (S0 S : Finset (Fin p)) :
    VSr S0 D S =
      ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ycV D) ⬝ᵥ
        ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ycV D) := by
  unfold VSr
  rw [RSr_eq hsy, RSr_eq hsy, proj_nested_pyth (Xmat D) Finset.subset_union_left (ycV D)]
  have h1 := dot_self_split (colSub (Xmat D) S) (ycV D)
  have h2 := dot_self_split (colSub (Xmat D) (S ∪ S0)) (ycV D)
  linarith

/-- **(S1) `sqrtV`**: `√Δ_S - √N_S ≤ √V_S` (`y_c = μ_c + e`, triangle inequality). -/
lemma sqrtV_of (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n))) :
    Real.sqrt (DelF D S) - Real.sqrt (NSF D S) ≤ Real.sqrt (VSr (tr.S0 n) D S) := by
  obtain ⟨M, hM⟩ : ∃ M, M = colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S) :=
    ⟨_, rfl⟩
  have hN : NSF D S = (M *ᵥ resC (tr := tr) D) ⬝ᵥ (M *ᵥ resC (tr := tr) D) := by
    unfold NSF
    rw [← Matrix.sub_mulVec, ← hM]
  have hDl : DelF D S = (M *ᵥ muVec D (tr.β n)) ⬝ᵥ (M *ᵥ muVec D (tr.β n)) := by
    unfold DelF
    rw [← hM]
  have hV : VSr (tr.S0 n) D S =
      (M *ᵥ muVec D (tr.β n) + M *ᵥ resC (tr := tr) D) ⬝ᵥ
        (M *ᵥ muVec D (tr.β n) + M *ᵥ resC (tr := tr) D) := by
    rw [VSr_eq hsy, ← hM, ycV_eq (by omega) D, Matrix.mulVec_add]
  rw [hN, hDl, hV]
  let a := M *ᵥ muVec D (tr.β n)
  let b := M *ᵥ resC (tr := tr) D
  have key := norm_sub_smul_le (a + b) b 1
  simp only [one_smul, add_sub_cancel_right, abs_one, one_mul] at key
  change Real.sqrt (a ⬝ᵥ a) - Real.sqrt (b ⬝ᵥ b) ≤ Real.sqrt ((a + b) ⬝ᵥ (a + b))
  linarith only [key]

/-- Under full retention, the capped row support contains the truth in the data-dependent model space. -/
theorem post_le_mkRow {P : P1Par} {m : ℕ} {μ : Measure (Data n (tr.p n))}
    {hp2 : 2 ≤ tr.p n} {hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A} {hS0 : (tr.S0 n).card ≤ P.s}
    {hm1 : P.s ≤ m} {hm2 : (m : ℝ) ≤ P.cw * Real.log n} (hn : 2 ≤ n) {D : Data n (tr.p n)}
    (hret : pret D = tr.p n) (hsy : 0 < sy D)
    (hcap : tr.S0 n ∈ (mkRow P tr n m hp2 hpA hS0 hm1 hm2 μ).Omw)
    (E : Finset (Fin (tr.p n)) → Prop) (U : Finset (Finset (Fin (tr.p n))))
    (hU : ∀ S ∈ P1Sel.Omw (tr.p n) m, ¬ E S → S ∈ U) :
    1 - postProbCap D m (fun S _ _ => E S) ≤
      ∑ S ∈ U, (mkRow P tr n m hp2 hpA hS0 hm1 hm2 μ).ell D S /
        (mkRow P tr n m hp2 hpA hS0 hm1 hm2 μ).ell D (tr.S0 n) := by
  classical
  have hc : (tr.S0 n).card ≤ min m (capK n (tr.p n)) := by
    simpa only [RowSetting.Omw, Finset.mem_filter, Finset.mem_univ, true_and] using hcap
  have hret' : retained D = univ :=
    Finset.eq_univ_of_card _ (by rw [Fintype.card_fin]; exact hret)
  have hΩ : tr.S0 n ∈ Omega D := by
    rw [Omega, Finset.mem_filter, Finset.mem_powerset, hret', hret]
    exact ⟨Finset.subset_univ _, (le_min_iff.mp hc).2⟩
  apply (post_le_of hn hret hsy hΩ (le_min_iff.mp hc).1 E U hU).trans_eq
  have he (S : Finset (Fin (tr.p n))) :
      ellr D S = (mkRow P tr n m hp2 hpA hS0 hm1 hm2 μ).ell D S := by
    unfold ellr
    rw [QSr_eq_QF (tr := tr) hsy.ne' S] <;> rfl
  exact Finset.sum_congr rfl fun S _ => by rw [he S, he (tr.S0 n)]

/-- A7′ on a small set, expressed in terms of the variance of a supported linear combination. -/
theorem floor_of (tr : TruthSeq) (n : ℕ) {L A vk φ : ℝ} (hsg : SubGaussian tr L)
    (hfl : SmallSetFloorKappa tr A vk φ) :
    ∀ J : Finset (Fin (tr.p n)), Disjoint J (tr.S0 n) → J.card ≤ j0kappa A vk (tr.S0 n).card →
      ∀ w : Fin (tr.p n) → ℝ, (∀ j, j ∉ tr.S0 n ∪ J → w j = 0) →
        φ ^ 2 * ∑ j, w j ^ 2 ≤ variance (tr.wz n w) (tr.Px n) := by
  intro J hJ hcard w hw
  classical
  have hL2 := hsg.memLp_two n
  have hv : variance (tr.wz n w) (tr.Px n) = w ⬝ᵥ Matrix.of (tr.corr n) *ᵥ w :=
    variance_wzs (Px := tr.Px n) hL2 w
  rw [hv, ← dotSelf_eq_sum_sq]
  by_cases hT : (tr.S0 n ∪ J).Nonempty
  · have hΓ : (Matrix.of (tr.corr n)).IsHermitian := (Gam_posSemidef hL2).isHermitian
    exact rayleigh_supp _ hΓ hT (hfl.floor n J hJ hcard) w hw
  · have hw0 : w = 0 := funext fun j => hw j (fun hj => hT ⟨j, hj⟩)
    simp [hw0]

/-- The projected signal has a coefficient representation on the union. At a missing
coordinate the fitted part vanishes, leaving the original sample-standardised coefficient. -/
private lemma missing_coordinate (hn : 2 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n)))
    {j : Fin (tr.p n)} (hj : j ∈ tr.S0 n \ S) :
    ∃ u : ↥(S ∪ tr.S0 n) → ℝ,
      u ⟨j, Finset.mem_union_right _ (Finset.mem_sdiff.mp hj).1⟩ = thetaVec D (tr.β n) j ∧
      DelF D S = (colSub (Xmat D) (S ∪ tr.S0 n) *ᵥ u) ⬝ᵥ (colSub (Xmat D) (S ∪ tr.S0 n) *ᵥ u) := by
  classical
  obtain ⟨hj0, hjS⟩ := Finset.mem_sdiff.mp hj
  have h0 : tr.S0 n ⊆ S ∪ tr.S0 n := Finset.subset_union_right
  have h1 : S ⊆ S ∪ tr.S0 n := Finset.subset_union_left
  obtain ⟨b, hb⟩ := colProj_mulVec_mem (colSub (Xmat D) S) (muVec D (tr.β n))
  let u := padVec (inclSub h0) (th0 D) - padVec (inclSub h1) b
  refine ⟨u, ?_, ?_⟩
  · have e0 : padVec (inclSub h0) (th0 D) ⟨j, h0 hj0⟩ = th0 D ⟨j, hj0⟩ :=
      padVec_apply (inclSub_injective h0) (th0 D) ⟨j, hj0⟩
    have e1 : padVec (inclSub h1) b ⟨j, h0 hj0⟩ = 0 := by
      apply padVec_apply_of_notMem
      rintro ⟨k, hk⟩
      have hk' : k.val = j := congrArg Subtype.val hk
      exact hjS (hk' ▸ k.property)
    change padVec (inclSub h0) (th0 D) ⟨j, h0 hj0⟩ - padVec (inclSub h1) b ⟨j, h0 hj0⟩ = _
    rw [e0, e1, sub_zero] <;> rfl
  · have hP : colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ muVec D (tr.β n) = muVec D (tr.β n) := by
      rw [muc_eq hn D]
      exact colProj_colSub_mulVec_of_subset (Xmat D) h0 _
    have hdiff : (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S)) *ᵥ muVec D (tr.β n) =
        colSub (Xmat D) (S ∪ tr.S0 n) *ᵥ u := by
      rw [Matrix.sub_mulVec, hP, hb, muc_eq hn D, colSub_mulVec_eq_pad (Xmat D) h0,
        colSub_mulVec_eq_pad (Xmat D) h1, ← Matrix.mulVec_sub]
    rw [DelF, hdiff]

/-- Apply E₂ to the population-standardised coefficients representing a sample-standardised fit. -/
private lemma scaled_variance_le {q : ℕ} {D : Data n (tr.p n)} (hn : 1 ≤ n)
    (hsd : ∀ k, 0 < tr.sd n k) (hd : ∀ k, dcol D k ≠ 0)
    (hE2 : E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D)
    (hL2 : ∀ k, MemLp (fun x : Fin (tr.p n) → ℝ => x k) 2 (tr.Px n))
    (T : Finset (Fin (tr.p n))) (hTq : T.card ≤ q) (u : T → ℝ) :
    ∃ w : Fin (tr.p n) → ℝ, (∀ k, k ∉ T → w k = 0) ∧
      (∀ k : T, w k = tr.sd n k / dcol D k * u k) ∧
      (n : ℝ) / 2 * variance (tr.wz n w) (tr.Px n) ≤
        (colSub (Xmat D) T *ᵥ u) ⬝ᵥ (colSub (Xmat D) T *ᵥ u) := by
  classical
  let v : T → ℝ := fun k => tr.sd n k / dcol D k * u k
  let w := padVec (Subtype.val : T → Fin (tr.p n)) v
  have hw : ∀ k, k ∉ T → w k = 0 := by
    intro k hk
    exact padVec_apply_of_notMem v (by rintro ⟨i, rfl⟩; exact hk i.property)
  refine ⟨w, hw, fun k => padVec_apply Subtype.val_injective v k, ?_⟩
  have hsupp : supSize w ≤ q := by
    unfold supSize
    refine le_trans (Finset.card_le_card ?_) hTq
    intro k hk
    by_contra hkT
    exact (Finset.mem_filter.mp hk).2 (hw k hkT)
  let zbar (k : Fin (tr.p n)) := (∑ i, zrow (tr.mean n) (tr.sd n) D i k) / n
  let a := -∑ k, w k * zbar k
  have hrow (i : Fin n) :
      (colSub (Xmat D) T *ᵥ u) i = a + ∑ k, w k * zrow (tr.mean n) (tr.sd n) D i k := by
    have e1 := sum_pad (Subtype.val_injective (p := (· ∈ T))) v
      (fun k t => t * zrow (tr.mean n) (tr.sd n) D i k) (fun k => by simp)
    have e2 := sum_pad (Subtype.val_injective (p := (· ∈ T))) v (fun k t => t * zbar k) (fun k => by simp)
    change (∑ k : T, Xmat D i k * u k) = -(∑ k, w k * zbar k) + _
    rw [e1, e2, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [show -(v k * zbar k) + v k * zrow (tr.mean n) (tr.sd n) D i k =
        v k * (zrow (tr.mean n) (tr.sd n) D i k - zbar k) by ring]
    rw [show zrow (tr.mean n) (tr.sd n) D i k - zbar k = (xcol D k i - xbar D k) / tr.sd n k from
      zrow_sub_mean _ _ D hn k (hsd k).ne' i]
    change (xcol D k i - xbar D k) / dcol D k * u k =
      (tr.sd n k / dcol D k * u k) * ((xcol D k i - xbar D k) / tr.sd n k)
    field_simp [hd k, (hsd k).ne'] <;> ring
  rw [dotSelf_eq_sum_sq]
  simp_rw [hrow]
  have hvar : variance (tr.wz n w) (tr.Px n) = w ⬝ᵥ Matrix.of (tr.corr n) *ᵥ w :=
    variance_wzs (Px := tr.Px n) hL2 w
  have hnpos : 0 < (n : ℝ) := by exact_mod_cast (by omega : 0 < n)
  have he := mul_le_mul_of_nonneg_left (hE2 a w hsupp) hnpos.le
  rw [mul_inv_cancel_left₀ hnpos.ne'] at he
  rw [hvar]
  nlinarith only [he, mul_nonneg hnpos.le (sq_nonneg a)]

/-- The small-set population floor controls the missing signal in population units. -/
theorem signal_of {pp : SelPar} {q : ℕ} {D : Data n (tr.p n)} (hn : 2 ≤ n) (hσ : tr.σ n = 1)
    (hsg : SubGaussian tr pp.L) (hfl : SmallSetFloorKappa tr pp.A pp.vk pp.φ)
    (hdes : EdesPlus tr q n D) (S : Finset (Fin (tr.p n))) (j : Fin (tr.p n)) (hj : j ∈ tr.S0 n \ S)
    (hTq : (S ∪ tr.S0 n).card ≤ q) (hJ : (S \ tr.S0 n).card ≤ P1Sel.js pp (tr.S0 n).card) :
    (n : ℝ) / 2 * (pp.φ * tr.beff n j) ^ 2 ≤ DelF D S := by
  have hsd : ∀ k, 0 < tr.sd n k := fun k => Real.sqrt_pos.mpr (hsg.var_pos n k)
  have hd (k) : dcol D k ≠ 0 := by
    intro hk
    have h := (hdes.1.1 k).1
    rw [hk] at h
    nlinarith only [h, sq_pos_of_ne_zero (hsd k).ne']
  obtain ⟨u, huj, hfit⟩ := missing_coordinate hn D S hj
  obtain ⟨w, hw, hcoord, hvar⟩ := scaled_variance_le (tr := tr) (D := D) (by omega) hsd hd hdes.1.2
    (hsg.memLp_two n) (S ∪ tr.S0 n) hTq u
  have hwj := hcoord ⟨j, Finset.mem_union_right _ (Finset.mem_sdiff.mp hj).1⟩
  rw [huj] at hwj
  have hb : tr.beff n j = |w j| := by
    rw [TruthSeq.beff, hσ, div_one, hwj, thetaVec]
    rw [show tr.sd n j / dcol D j * (dcol D j * tr.β n j) = tr.sd n j * tr.β n j by
      field_simp [hd j] <;> ring]
    rw [abs_mul, abs_of_pos (hsd j), mul_comm]
  have hfloor := floor_of tr n hsg hfl (S \ tr.S0 n) Finset.sdiff_disjoint hJ w (by
    rw [Finset.union_sdiff_self_eq_union, Finset.union_comm]
    exact hw)
  have hj2 : w j ^ 2 ≤ ∑ k, w k ^ 2 :=
    Finset.single_le_sum (f := fun k => w k ^ 2) (fun k _ => sq_nonneg _) (Finset.mem_univ _)
  rw [hb, mul_pow, sq_abs, hfit]
  exact (mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_left hj2 (sq_nonneg pp.φ)).trans hfloor)
    (by positivity : 0 ≤ (n : ℝ) / 2)).trans hvar

/-- The upper smoother bound gives the lower bound for the residual score. -/
theorem Q_ge_RS_of (hn : 1 ≤ n) {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n))) :
    RSr D S ≤ QF D S := by
  have h := D1_upper hn (Xmat D) S (ycV D)
  have hc : (n : ℝ) / (n + 1) ≤ 1 := (div_le_one (by positivity)).mpr (by linarith)
  have hP := mul_le_mul_of_nonneg_right hc (dotSelfNN (colProj (colSub (Xmat D) S) *ᵥ ycV D))
  have hs := dot_self_split (colSub (Xmat D) S) (ycV D)
  rw [RSr_eq hsy, QF, Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub (ycV D)]
  linarith only [hs, h.trans hP]

/-- On the weak Gram floor the ridge surcharge is bounded by the total centred response energy. -/
theorem ridge_up_of (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : sy D ≠ 0)
    {q : ℕ} {g : ℝ} (hg : 0 < g) (hFW : FW (Xmat D) q g) {T : Finset (Fin (tr.p n))}
    (hT : T.Nonempty) (hTq : T.card ≤ q) :
    QF D T ≤ RSr D T + (1 + 1 / g) * (((n : ℝ) - 1) * sy2F D) / ((n : ℝ) + 1) := by
  have h := D1_lower (by omega : 1 ≤ n) hg (Xmat D) hT (hFW T hT hTq) (ycV D)
  let v := colProj (colSub (Xmat D) T) *ᵥ ycV D
  have hs := dot_self_split (colSub (Xmat D) T) (ycV D)
  have hv : v ⬝ᵥ v ≤ ycV D ⬝ᵥ ycV D := by
    linarith only [hs, dotSelfNN (ycV D - v)]
  have hden : 0 < (n : ℝ) + 1 := by positivity
  have hc : 1 - (1 + 1 / g) / ((n : ℝ) + 1) ≤ n / ((n : ℝ) + 1) * (1 - 1 / (((n : ℝ) + 1) * g)) := by
    apply sub_nonneg.mp
    have he : (n : ℝ) / (n + 1) * (1 - 1 / (((n : ℝ) + 1) * g)) -
        (1 - (1 + 1 / g) / ((n : ℝ) + 1)) = 1 / (((n : ℝ) + 1) ^ 2 * g) := by
      field_simp [hden.ne', hg.ne'] <;> ring
    rw [he]
    positivity
  have hlo := (mul_le_mul_of_nonneg_right hc (dotSelfNN v)).trans h
  have herr := mul_le_mul_of_nonneg_left hv
    (by positivity : 0 ≤ (1 + 1 / g) / ((n : ℝ) + 1))
  rw [RSr_eq hsy, sy2F, ← ycV_dot hn D, QF, Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec,
    dotProduct_sub (ycV D)]
  have hk : (1 + 1 / g) * (ycV D ⬝ᵥ ycV D) / ((n : ℝ) + 1) =
      (1 + 1 / g) / ((n : ℝ) + 1) * (ycV D ⬝ᵥ ycV D) := by ring
  have hvv : v ⬝ᵥ v =
      colProj (colSub (Xmat D) T) *ᵥ ycV D ⬝ᵥ colProj (colSub (Xmat D) T) *ᵥ ycV D := rfl
  rw [hvv] at hlo herr
  rw [hk]
  linarith only [hs, hlo, herr]

theorem NS_le_Pe_of (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    NSF D S ≤ PeF D (S ∪ tr.S0 n) := by
  have h := proj_nested_pyth (Xmat D) (Finset.subset_union_left : S ⊆ S ∪ tr.S0 n) (resC (tr := tr) D)
  rw [Matrix.sub_mulVec] at h
  change NSF D S = PeF D (S ∪ tr.S0 n) - PeF D S at h
  linarith only [h, PeF_nonneg D S]

end SmcBvs.Cor2G.P1SelInst
