import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.PosteriorOrderCore

/-! # Posterior order, positivity, and tempering identities for Theorem 4 -/

noncomputable section
open Finset
open scoped BigOperators

namespace SmcBvs.Thm4.Positive

/-! ## Posterior order and scored maximizers -/

theorem lexLT_irrefl {p : ℕ} (A : Finset (Fin p)) : ¬ lexLT A A :=
  PosOrderCore.lexLT_irrefl A

theorem lexLT_trans {p : ℕ} {A B C : Finset (Fin p)}
    (h : lexLT A B) (k : lexLT B C) : lexLT A C :=
  PosOrderCore.lexLT_trans h k

theorem lexLT_trichotomous {p : ℕ} (A B : Finset (Fin p)) :
    lexLT A B ∨ A = B ∨ lexLT B A :=
  PosOrderCore.lexLT_trichotomous A B

theorem modelGt_irrefl {n p : ℕ} (D : Data n p) (A : Finset (Fin p)) : ¬ modelGt D A A :=
  PosOrderCore.modelGtOf_irrefl (piPost D) A

theorem modelGt_trans {n p : ℕ} {D : Data n p} {A B C : Finset (Fin p)}
    (h : modelGt D A B) (k : modelGt D B C) : modelGt D A C :=
  PosOrderCore.modelGtOf_trans (π := piPost D) h k

theorem modelGt_trichotomous {n p : ℕ} (D : Data n p) (A B : Finset (Fin p)) :
    modelGt D A B ∨ A = B ∨ modelGt D B A :=
  PosOrderCore.modelGtOf_trichotomous (piPost D) A B

theorem modelGt_asymm {n p : ℕ} {D : Data n p} {A B : Finset (Fin p)}
    (h : modelGt D A B) : ¬ modelGt D B A :=
  PosOrderCore.modelGtOf_asymm (π := piPost D) h

theorem succMax_eq_of_mem_subset {n p : ℕ} {D : Data n p}
    {Sc : Finset (Finset (Fin p))} {H Hhat : Finset (Fin p)}
    (hH : IsSuccMax D H) (hsub : Sc ⊆ Omega D) (hSc : H ∈ Sc) (hhat : Hhat ∈ Sc)
    (hmax : ∀ S ∈ Sc, S ≠ Hhat → modelGt D Hhat S) : Hhat = H :=
  PosOrderCore.succMax_eq_of_mem_subset (π := piPost D) hH.1 hH.2 hsub hSc hhat hmax

theorem existsUnique_isSuccMax_D {n p : ℕ} (D : Data n p) (_hD : ValidData D) :
    ∃! H, IsSuccMax D H :=
  PosOrderCore.existsUnique_isSuccMax (piPost D) (Omega D) ⟨∅, empty_mem_Omega D⟩

theorem isSuccMax_hpmPost {n p : ℕ} (D : Data n p) (hD : ValidData D) :
    IsSuccMax D (hpmPost D) :=
  Classical.epsilon_spec (existsUnique_isSuccMax_D D hD).exists

theorem hpmPost_mem_Omega {n p : ℕ} (D : Data n p) (hD : ValidData D) :
    hpmPost D ∈ Omega D :=
  (isSuccMax_hpmPost D hD).1

theorem hpmPost_eq_of_mem_scored {n p R : ℕ} {D : Data n p} {ss : SamplerSettings p}
    {Ω' : Type*} {Cal : Ω' → Calib} {U : Ω' → Fin R → ℕ → ℝ}
    {Sc : Ω' → Finset (Finset (Fin p))} {HPMhat : Ω' → Finset (Fin p)}
    (hS5 : ScoredSpec D ss Cal U Sc HPMhat) (hD : ValidData D) :
    ∀ ω, hpmPost D ∈ Sc ω → HPMhat ω = hpmPost D :=
  fun ω hmem => succMax_eq_of_mem_subset (isSuccMax_hpmPost D hD)
    (hS5.sub_omega ω) hmem (hS5.hpm_mem ω) (hS5.hpm_max ω)

/-! ## Condition D and exact posterior probabilities -/

theorem retained_eq_univ {n p : ℕ} (D : Data n p) (hD : ValidData D) : retained D = univ :=
  PosOrderCore.retained_eq_univ D hD.2.2.2

theorem pret_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) : pret D = p :=
  PosOrderCore.pret_eq D hD.2.2.2

theorem Kc_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) : Kc D = capK n p := by
  rw [Kc, pret_eq D hD]

theorem one_le_n {n p : ℕ} (D : Data n p) (hD : ValidData D) : 1 ≤ n :=
  PosOrderCore.one_le_n hD.1

theorem mS_pos_of_valid {n p : ℕ} (D : Data n p) (hD : ValidData D) (S : Finset (Fin p)) :
    0 < mS D S :=
  PosOrderCore.mS_pos_of_valid D hD.1 S

theorem rRatio_pos {n p : ℕ} (D : Data n p) (hD : ValidData D) (S : Finset (Fin p)) :
    0 < rRatio D S :=
  PosOrderCore.rRatio_pos D hD.1 S

theorem rRatio_empty {n p : ℕ} (D : Data n p) (hD : ValidData D) :
    rRatio D ∅ = 1 :=
  PosOrderCore.rRatio_empty D hD.1

theorem modelPrior_pos_of_mem_Omega {n p : ℕ} (D : Data n p) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) : 0 < modelPrior D S :=
  PosOrderCore.modelPrior_pos_of_mem_Omega D hS

theorem Zev_pos {n p : ℕ} (D : Data n p) (hD : ValidData D) : 0 < Zev D :=
  PosOrderCore.Zev_pos D hD.1

theorem piPost_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (S : Finset (Fin p)) :
    piPost D S = if S ∈ Omega D then modelPrior D S * mS D S / Zev D else 0 :=
  PosOrderCore.postProb_singleton_eq D hD.1 S

theorem piPost_sum_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) :
    ∑ S ∈ Omega D, piPost D S = 1 :=
  PosOrderCore.postProb_sum_eq_one D hD.1

theorem piPost_pos_of_mem_Omega {n p : ℕ} (D : Data n p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < piPost D S :=
  PosOrderCore.postProb_singleton_pos D hD.1 hS

theorem piPost_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (S : Finset (Fin p)) :
    0 ≤ piPost D S :=
  (postProb_mem_Icc (one_le_n D hD) D _).1

theorem pipPost_eq_sum {n p : ℕ} (D : Data n p) (hD : ValidData D) (j : Fin p) :
    pipPost D j = ∑ S ∈ Omega D, if j ∈ S then piPost D S else 0 :=
  PosOrderCore.pipPost_eq_sum D hD.1 j

theorem pipPost_mem_Icc {n p : ℕ} (D : Data n p) (hD : ValidData D) (j : Fin p) :
    0 ≤ pipPost D j ∧ pipPost D j ≤ 1 :=
  PosOrderCore.pipPost_mem_Icc D hD.1 j

theorem mem_mpmPost_iff {n p : ℕ} (D : Data n p) (j : Fin p) :
    j ∈ mpmPost D ↔ 1 / 2 < pipPost D j := by
  classical
  simp [mpmPost]

/-! ## Block start law, exponential tilt, and posterior density ratio -/

theorem gamma0_pos {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < gamma0 D ss S :=
  PosOrderCore.gamma0_pos D ss.blocks.blockOf hD.1 hS

theorem Z0bar_pos {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) :
    0 < Z0bar D ss :=
  PosOrderCore.Z0bar_pos D ss.blocks.blockOf hD.1

theorem pi0_pos_of_mem_Omega {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < pi0 D ss S :=
  PosOrderCore.pi0_pos_of_mem_Omega D ss.blocks.blockOf hD.1 hS

theorem pi0_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {S : Finset (Fin p)} (hS : S ∉ Omega D) : pi0 D ss S = 0 :=
  PosOrderCore.pi0_eq_zero_of_not_mem D ss.blocks.blockOf hS

theorem pi0_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (S : Finset (Fin p)) : 0 ≤ pi0 D ss S :=
  PosOrderCore.pi0_nonneg D ss.blocks.blockOf hD.1 S

theorem pi0_sum_eq_one {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) :
    ∑ S ∈ Omega D, pi0 D ss S = 1 :=
  PosOrderCore.pi0_sum_eq_one D ss.blocks.blockOf hD.1

theorem gammaPhi_zero {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : gammaPhi D ss 0 S = gamma0 D ss S :=
  PosOrderCore.gammaPhi_zero D ss.blocks.blockOf hS

theorem exp_dFunc_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (S : Finset (Fin p)) : Real.exp (dFunc D ss S) =
      rRatio D S / ∏ b : Fin ss.J, rRatio D (S ∩ ss.blocks.block b) :=
  PosOrderCore.exp_dFunc_eq D ss.blocks.blockOf hD.1 S

theorem gammaPhi_one_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    gammaPhi D ss 1 S = modelPrior D S * (mS D S / mS D ∅) :=
  PosOrderCore.gammaPhi_one_eq D ss.blocks.blockOf hD.1 hS

theorem gammaPhi_pos_of_mem_Omega {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (φ : ℝ) {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < gammaPhi D ss φ S :=
  PosOrderCore.gammaPhi_pos_of_mem_Omega D ss.blocks.blockOf hD.1 φ hS

theorem sum_gammaPhi_pos {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) (φ : ℝ) :
    0 < ∑ S ∈ Omega D, gammaPhi D ss φ S :=
  PosOrderCore.sum_gammaPhi_pos D ss.blocks.blockOf hD.1 φ

theorem qPhi_sum_eq_one {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) (φ : ℝ) :
    ∑ S ∈ Omega D, qPhi D ss φ S = 1 :=
  PosOrderCore.qPhi_sum_eq_one D ss.blocks.blockOf hD.1 φ

theorem qPhi_zero_eq_pi0 {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (S : Finset (Fin p)) :
    qPhi D ss 0 S = pi0 D ss S :=
  PosOrderCore.qPhi_zero_eq_pi0 D ss.blocks.blockOf S

theorem qPhi_one_eq_piPost {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    (S : Finset (Fin p)) : qPhi D ss 1 S = piPost D S :=
  PosOrderCore.qPhi_one_eq_piPost D ss.blocks.blockOf hD.1 S

theorem Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) :
    Zev D = mS D ∅ * Z0bar D ss *
      (∑ S ∈ Omega D, pi0 D ss S * Real.exp (dFunc D ss S)) :=
  PosOrderCore.Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d D ss.blocks.blockOf hD.1

theorem piPost_div_pi0_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    piPost D S / pi0 D ss S = Real.exp (dFunc D ss S) /
      (∑ S ∈ Omega D, pi0 D ss S * Real.exp (dFunc D ss S)) :=
  PosOrderCore.piPost_div_pi0_eq D ss.blocks.blockOf hD.1 hS

theorem piPost_div_pi0_le_Mn {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : piPost D S / pi0 D ss S ≤ Mn D ss :=
  PosOrderCore.piPost_div_pi0_le_Mn D ss.blocks.blockOf hS

theorem piPost_le_Mn_mul_pi0 {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : piPost D S ≤ Mn D ss * pi0 D ss S :=
  PosOrderCore.piPost_le_Mn_mul_pi0 D ss.blocks.blockOf hD.1 hS

theorem one_le_Mn {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) : 1 ≤ Mn D ss :=
  PosOrderCore.one_le_Mn D ss.blocks.blockOf hD.1

theorem Mn_eq_exp_dMax_div {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (hD : ValidData D) :
    Mn D ss = Real.exp (dMax D ss) /
      (∑ S ∈ Omega D, pi0 D ss S * Real.exp (dFunc D ss S)) :=
  PosOrderCore.Mn_eq_exp_dMax_div D ss.blocks.blockOf hD.1

/-! ## Grid endpoints and incremental weights -/

theorem one_le_of_gridSpace {T : ℕ} (ξ : GridSpace T) : 1 ≤ T := by
  cases T with
  | zero =>
    have h : (0 : ℝ) = 1 := ξ.property.1.symm.trans ξ.property.2.1
    norm_num at h
  | succ T => exact Nat.succ_le_succ (Nat.zero_le T)

theorem one_le_glT (g : GridL) : 1 ≤ glT g :=
  one_le_of_gridSpace (glGrid g)

theorem one_le_calT (c : Calib) : 1 ≤ calT c := one_le_glT c.1

theorem one_le_calN (c : Calib) : 1 ≤ calN c := c.2.property

theorem one_le_Npi0 (c : Calib) : 1 ≤ Npi0 c :=
  Nat.mul_pos (one_le_calN c) (by omega : 0 < calT c + calL c + 5)

theorem gridAt_zero {T : ℕ} (ξ : GridSpace T) : gridAt ξ 0 = 0 := by
  rw [gridAt, dite_eq_left (Nat.zero_lt_succ T)]
  exact (congrArg ξ.val (Fin.ext rfl : (⟨0, Nat.zero_lt_succ T⟩ : Fin (T + 1)) = 0)).trans
    ξ.property.1

theorem gridAt_last {T : ℕ} (ξ : GridSpace T) : gridAt ξ T = 1 := by
  rw [gridAt, dite_eq_left (Nat.lt_succ_self T)]
  exact (congrArg ξ.val (Fin.ext rfl : (⟨T, Nat.lt_succ_self T⟩ : Fin (T + 1)) = Fin.last T)).trans
    ξ.property.2.1

theorem gridAt_strictMono {T : ℕ} (ξ : GridSpace T) : StrictMonoOn (gridAt ξ) (Set.Iic T) := by
  intro s hs t ht hst
  have hs' : s < T + 1 := Nat.lt_succ_of_le hs
  have ht' : t < T + 1 := Nat.lt_succ_of_le ht
  simp only [gridAt, dite_eq_left hs', dite_eq_left ht']
  exact ξ.property.2.2 (show (⟨s, hs'⟩ : Fin (T + 1)) < ⟨t, ht'⟩ from hst)

theorem gridAt_step_pos {T : ℕ} (ξ : GridSpace T) {t : ℕ} (h1 : 1 ≤ t) (ht : t ≤ T) :
    0 < gridAt ξ t - gridAt ξ (t - 1) :=
  sub_pos.mpr (gridAt_strictMono ξ (show t - 1 ≤ T by omega) ht (by omega))

theorem Gbar_pos {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : ℕ) (S : Finset (Fin p)) : 0 < Gbar D ss g t S :=
  Real.exp_pos _

theorem Gbar_le_one_of_mem_Omega {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (g : GridL) {S : Finset (Fin p)} (hS : S ∈ Omega D) {t : ℕ} (h1 : 1 ≤ t)
    (ht : t ≤ glT g) : Gbar D ss g t S ≤ 1 :=
  Real.exp_le_one_iff.mpr (mul_nonpos_of_nonneg_of_nonpos
    (gridAt_step_pos (glGrid g) h1 ht).le (sub_nonpos.mpr (le_sup' (dFunc D ss) hS)))

theorem prod_Gbar_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (S : Finset (Fin p)) (s : ℕ) (hs : s ≤ glT g) :
    ∏ t ∈ range s, Gbar D ss g (t + 1) S =
      Real.exp (gridAt (glGrid g) s * (dFunc D ss S - dMax D ss)) := by
  induction s with
  | zero => simp [gridAt_zero]
  | succ s ih =>
    rw [prod_range_succ, ih (by omega), Gbar, Nat.add_sub_cancel, ← Real.exp_add]
    congr 1
    ring

theorem pi0_mul_exp_d_sub_dMax_sum {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) :
    ∑ S ∈ Omega D, pi0 D ss S * Real.exp (dFunc D ss S - dMax D ss) = 1 / Mn D ss := by
  simp only [Real.exp_sub, ← mul_div_assoc, ← sum_div, Mn_eq_exp_dMax_div D ss hD,
    one_div, inv_div]

/-! ## Tempered model laws -/

theorem muT_zero_eq_pi0 {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (g : GridL) (S : Finset (Fin p)) : muT D ss g 0 S = pi0 D ss S := by
  rw [muT, gridAt_zero, qPhi_zero_eq_pi0]

theorem muT_last_eq_piPost {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (g : GridL) (S : Finset (Fin p)) :
    muT D ss g (glT g) S = piPost D S := by
  rw [muT, gridAt_last, qPhi_one_eq_piPost D ss hD]

theorem muT_sum_eq_one {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (g : GridL) (t : ℕ) : ∑ S ∈ Omega D, muT D ss g t S = 1 :=
  qPhi_sum_eq_one D ss hD _

theorem muT_pos_of_mem_Omega {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (g : GridL) (t : ℕ) {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    0 < muT D ss g t S :=
  div_pos (gammaPhi_pos_of_mem_Omega D ss hD _ hS) (sum_gammaPhi_pos D ss hD _)

theorem muT_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (g : GridL) (t : ℕ) {S : Finset (Fin p)} (hS : S ∉ Omega D) : muT D ss g t S = 0 := by
  simp [muT, qPhi, gammaPhi, hS]

theorem muT_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (g : GridL) (t : ℕ) (S : Finset (Fin p)) : 0 ≤ muT D ss g t S := by
  by_cases hS : S ∈ Omega D
  · exact (muT_pos_of_mem_Omega D ss hD g t hS).le
  · rw [muT_eq_zero_of_not_mem D ss g t hS]

/-- One incremental weight advances the model law by one temperature. The exponential
factor accounts for centering the log weight at the maximum of `dFunc`. -/
theorem muT_mul_Gbar_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (hD : ValidData D) (g : GridL) (t : ℕ) (S : Finset (Fin p)) :
    muT D ss g (t - 1) S * Gbar D ss g t S =
      muT D ss g t S *
        ((∑ U ∈ Omega D, gammaPhi D ss (gridAt (glGrid g) t) U) /
          (∑ U ∈ Omega D, gammaPhi D ss (gridAt (glGrid g) (t - 1)) U)) *
        Real.exp (-(gridAt (glGrid g) t - gridAt (glGrid g) (t - 1)) * dMax D ss) := by
  let a := gridAt (glGrid g) (t - 1)
  let b := gridAt (glGrid g) t
  have hweight : gammaPhi D ss a S * Gbar D ss g t S =
      gammaPhi D ss b S * Real.exp (-(b - a) * dMax D ss) := by
    by_cases hS : S ∈ Omega D
    · simp only [gammaPhi, ite_eq_left hS, Gbar, mul_assoc, ← Real.exp_add, a, b]
      congr 2
      ring
    · simp [gammaPhi, hS]
  let Z (φ : ℝ) := ∑ U ∈ Omega D, gammaPhi D ss φ U
  have hb : Z b ≠ 0 := (sum_gammaPhi_pos D ss hD b).ne'
  change gammaPhi D ss a S / Z a * Gbar D ss g t S =
    gammaPhi D ss b S / Z b * (Z b / Z a) * Real.exp (-(b - a) * dMax D ss)
  rw [div_mul_div_cancel₀ hb, div_mul_eq_mul_div, hweight, div_mul_eq_mul_div]

end SmcBvs.Thm4.Positive
