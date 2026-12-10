import SmcBvs.Posterior.ClosedForm

/-! # Model order, posterior probabilities, and the tempered start law for Theorem 4 -/

noncomputable section
open Finset MeasureTheory
open scoped BigOperators ENNReal

namespace SmcBvs.Thm4.PosOrderCore

def lexLT {p : ℕ} (A B : Finset (Fin p)) : Prop :=
  List.Lex (· < ·) (A.sort (· ≤ ·)) (B.sort (· ≤ ·))

theorem lexLT_irrefl {p : ℕ} (A : Finset (Fin p)) : ¬ lexLT A A :=
  lt_irrefl (A.sort (· ≤ ·))

theorem lexLT_trans {p : ℕ} {A B C : Finset (Fin p)}
    (h : lexLT A B) (k : lexLT B C) : lexLT A C :=
  lt_trans (show A.sort (· ≤ ·) < B.sort (· ≤ ·) from h) k

theorem lexLT_trichotomous {p : ℕ} (A B : Finset (Fin p)) :
    lexLT A B ∨ A = B ∨ lexLT B A := by
  rcases lt_trichotomy (A.sort (· ≤ ·)) (B.sort (· ≤ ·)) with h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl (by simpa using congrArg List.toFinset h))
  · exact Or.inr (Or.inr h)

def modelGtOf {p : ℕ} (π : Finset (Fin p) → ℝ) (A B : Finset (Fin p)) : Prop :=
  π B < π A ∨ (π A = π B ∧ (A.card < B.card ∨ (A.card = B.card ∧ lexLT A B)))

theorem modelGtOf_irrefl {p : ℕ} (π : Finset (Fin p) → ℝ) (A : Finset (Fin p)) :
    ¬ modelGtOf π A A := by simp [modelGtOf, lexLT_irrefl]

theorem modelGtOf_trans {p : ℕ} {π : Finset (Fin p) → ℝ} {A B C : Finset (Fin p)}
    (h : modelGtOf π A B) (k : modelGtOf π B C) : modelGtOf π A C := by
  unfold modelGtOf at *
  rcases h with h | ⟨e, h⟩ <;> rcases k with k | ⟨f, k⟩
  · exact Or.inl (k.trans h)
  · exact Or.inl (f ▸ h)
  · exact Or.inl (e.symm ▸ k)
  · right
    refine ⟨e.trans f, ?_⟩
    rcases h with h | ⟨u, h⟩ <;> rcases k with k | ⟨v, k⟩
    · exact Or.inl (h.trans k)
    · exact Or.inl (v ▸ h)
    · exact Or.inl (u.symm ▸ k)
    · exact Or.inr ⟨u.trans v, lexLT_trans h k⟩

theorem modelGtOf_trichotomous {p : ℕ} (π : Finset (Fin p) → ℝ) (A B : Finset (Fin p)) :
    modelGtOf π A B ∨ A = B ∨ modelGtOf π B A := by
  unfold modelGtOf
  rcases lt_trichotomy (π A) (π B) with h | h | h
  · exact Or.inr (Or.inr (Or.inl h))
  · rcases lt_trichotomy A.card B.card with k | k | k
    · exact Or.inl (Or.inr ⟨h, Or.inl k⟩)
    · rcases lexLT_trichotomous A B with l | l | l
      · exact Or.inl (Or.inr ⟨h, Or.inr ⟨k, l⟩⟩)
      · exact Or.inr (Or.inl l)
      · exact Or.inr (Or.inr (Or.inr ⟨h.symm, Or.inr ⟨k.symm, l⟩⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h.symm, Or.inl k⟩))
  · exact Or.inl (Or.inl h)

theorem modelGtOf_asymm {p : ℕ} {π : Finset (Fin p) → ℝ} {A B : Finset (Fin p)}
    (h : modelGtOf π A B) : ¬ modelGtOf π B A :=
  fun k => modelGtOf_irrefl π A (modelGtOf_trans h k)

theorem succMax_eq_of_mem_subset {p : ℕ} {π : Finset (Fin p) → ℝ}
    {Ω Sc : Finset (Finset (Fin p))} {H Hhat : Finset (Fin p)}
    (_hH : H ∈ Ω) (hmax : ∀ S ∈ Ω, S ≠ H → modelGtOf π H S)
    (hsub : Sc ⊆ Ω) (hSc : H ∈ Sc) (hhat : Hhat ∈ Sc)
    (hmax' : ∀ S ∈ Sc, S ≠ Hhat → modelGtOf π Hhat S) : Hhat = H := by
  by_contra h
  exact modelGtOf_asymm (hmax _ (hsub hhat) h) (hmax' _ hSc (Ne.symm h))

theorem existsUnique_isSuccMax {p : ℕ} (π : Finset (Fin p) → ℝ)
    (Ω : Finset (Finset (Fin p))) (hne : Ω.Nonempty) :
    ∃! H, H ∈ Ω ∧ ∀ S ∈ Ω, S ≠ H → modelGtOf π H S := by
  classical
  suffices ex : ∃ H ∈ Ω, ∀ S ∈ Ω, S ≠ H → modelGtOf π H S by
    obtain ⟨H, hH, hm⟩ := ex
    exact ⟨H, ⟨hH, hm⟩, fun _ h => succMax_eq_of_mem_subset hH hm (fun _ u => u) hH h.1 h.2⟩
  induction hne using Finset.Nonempty.cons_induction with
  | singleton a => exact ⟨a, by simp, by simp⟩
  | cons a s ha _ ih =>
    obtain ⟨b, hb, hm⟩ := ih
    simp only [Finset.mem_cons]
    rcases modelGtOf_trichotomous π a b with hab | hab | hba
    · refine ⟨a, Or.inl rfl, ?_⟩
      intro x hx hxa
      rcases hx with rfl | hx
      · contradiction
      · by_cases hxb : x = b
        · simpa [hxb] using hab
        · exact modelGtOf_trans hab (hm x hx hxb)
    · exact (ha (hab.symm ▸ hb)).elim
    · refine ⟨b, Or.inr hb, ?_⟩
      intro x hx hxb
      rcases hx with rfl | hx
      · exact hba
      · exact hm x hx hxb

/-! ## Condition D and the exact model marginal -/

theorem retained_eq_univ {n p : ℕ} (D : Data n p)
    (hx : ∀ j, ¬ IsConstVec (xcol D j)) : retained D = univ := by
  classical
  ext j
  simp [retained, hx]

theorem pret_eq {n p : ℕ} (D : Data n p) (hx : ∀ j, ¬ IsConstVec (xcol D j)) :
    pret D = p := by simp [pret, retained_eq_univ D hx]

theorem one_le_n {n : ℕ} (h3 : 3 ≤ n) : 1 ≤ n := by omega

theorem mS_pos_of_valid {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) (S : Finset (Fin p)) :
    0 < mS D S := mS_pos (one_le_n h3) D S

def rRatio {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : ℝ := mS D S / mS D ∅

theorem rRatio_pos {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) (S : Finset (Fin p)) :
    0 < rRatio D S := div_pos (mS_pos_of_valid D h3 S) (mS_pos_of_valid D h3 ∅)

theorem rRatio_empty {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) :
    rRatio D ∅ = 1 := div_self (mS_pos_of_valid D h3 ∅).ne'

theorem modelPrior_pos_of_mem_Omega {n p : ℕ} (D : Data n p) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) : 0 < modelPrior D S := by
  have hcap := (mem_filter.mp hS).2
  have hk : S.card ≤ pret D := le_trans hcap (capK_le _ _)
  unfold modelPrior
  rw [varpi_eq]
  exact div_pos (wPrior_pos _ _ (by omega)) (WK_pos _ _)

def Zev {n p : ℕ} (D : Data n p) : ℝ := ∑ S ∈ Omega D, modelPrior D S * mS D S

def piPost {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  postProb D fun S' _ _ => S' = S

def pipPost {n p : ℕ} (D : Data n p) (j : Fin p) : ℝ := postProb D fun S _ _ => j ∈ S

private theorem postNum_univ_toReal {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) :
    (postNum D (fun _ _ _ => True)).toReal = Zev D := by
  rw [postNum_univ_eq (one_le_n h3), ENNReal.toReal_sum (fun _ _ => ENNReal.ofReal_ne_top)]
  exact sum_congr rfl fun S _ => ENNReal.toReal_ofReal
    (mul_nonneg (modelPrior_nonneg D S) (mS_pos_of_valid D h3 S).le)

theorem Zev_pos {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) : 0 < Zev D := by
  obtain ⟨hpos, hfin⟩ := postNum_univ_pos_lt_top (one_le_n h3) D
  rw [← postNum_univ_toReal D h3]
  exact ENNReal.toReal_pos hpos.ne' hfin.ne

private theorem postProb_model_event {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n)
    (P : Finset (Fin p) → Prop) [DecidablePred P] :
    postProb D (fun S _ _ => P S) =
      (∑ S ∈ Omega D, if P S then modelPrior D S * mS D S else 0) / Zev D := by
  have hnum : postNum D (fun S _ _ => P S) = ∑ S ∈ Omega D,
      ENNReal.ofReal (if P S then modelPrior D S * mS D S else 0) := by
    unfold postNum
    apply sum_congr rfl
    intro S _
    by_cases h : P S <;> simp [h, joint_lintegral (one_le_n h3)]
  rw [postProb, ENNReal.toReal_div, postNum_univ_toReal D h3, hnum,
    ENNReal.toReal_sum (fun _ _ => ENNReal.ofReal_ne_top)]
  congr 1
  apply sum_congr rfl
  intro S hS
  apply ENNReal.toReal_ofReal
  split_ifs
  · exact mul_nonneg (modelPrior_nonneg D S) (mS_pos_of_valid D h3 S).le
  · exact le_rfl

theorem postProb_singleton_eq {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) (S : Finset (Fin p)) :
    piPost D S = if S ∈ Omega D then modelPrior D S * mS D S / Zev D else 0 := by
  rw [piPost, postProb_model_event D h3 (fun U => U = S)]
  by_cases h : S ∈ Omega D <;> simp [h]

theorem postProb_sum_eq_one {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) :
    ∑ S ∈ Omega D, piPost D S = 1 := by
  calc
    _ = ∑ S ∈ Omega D, (modelPrior D S * mS D S) / Zev D :=
      sum_congr rfl fun S hS => by rw [postProb_singleton_eq D h3, ite_eq_left hS]
    _ = 1 := by rw [← sum_div]; exact div_self (Zev_pos D h3).ne'

theorem postProb_singleton_pos {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < piPost D S := by
  rw [postProb_singleton_eq D h3, ite_eq_left hS]
  exact div_pos (mul_pos (modelPrior_pos_of_mem_Omega D hS) (mS_pos_of_valid D h3 S)) (Zev_pos D h3)

theorem pipPost_eq_sum {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) (j : Fin p) :
    pipPost D j = ∑ S ∈ Omega D, if j ∈ S then piPost D S else 0 := by
  rw [pipPost, postProb_model_event D h3 (fun S => j ∈ S), sum_div]
  apply sum_congr rfl
  intro S hS
  by_cases hj : j ∈ S <;> simp [hj, postProb_singleton_eq D h3, hS]

theorem pipPost_mem_Icc {n p : ℕ} (D : Data n p) (h3 : 3 ≤ n) (j : Fin p) :
    0 ≤ pipPost D j ∧ pipPost D j ≤ 1 := postProb_mem_Icc (one_le_n h3) D _


/-! ## Block start law and exponential tempering -/

def block {p J : ℕ} (blockOf : Fin p → Fin J) (b : Fin J) : Finset (Fin p) :=
  univ.filter fun j => blockOf j = b

def gamma0 {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (S : Finset (Fin p)) : ℝ :=
  modelPrior D S * ∏ b : Fin J, rRatio D (S ∩ block blockOf b)

def Z0bar {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) : ℝ :=
  ∑ S ∈ Omega D, gamma0 D blockOf S

def pi0 {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (S : Finset (Fin p)) : ℝ :=
  if S ∈ Omega D then gamma0 D blockOf S / Z0bar D blockOf else 0

def dFunc {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (S : Finset (Fin p)) : ℝ :=
  Real.log (rRatio D S) - ∑ b : Fin J, Real.log (rRatio D (S ∩ block blockOf b))

def gammaPhi {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (φ : ℝ) (S : Finset (Fin p)) : ℝ :=
  if S ∈ Omega D then gamma0 D blockOf S * Real.exp (φ * dFunc D blockOf S) else 0

def qPhi {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (φ : ℝ) (S : Finset (Fin p)) : ℝ :=
  gammaPhi D blockOf φ S / ∑ U ∈ Omega D, gammaPhi D blockOf φ U

def Mn {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) : ℝ :=
  (Omega D).sup' ⟨∅, empty_mem_Omega D⟩ fun S => piPost D S / pi0 D blockOf S

def dMax {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) : ℝ :=
  (Omega D).sup' ⟨∅, empty_mem_Omega D⟩ (dFunc D blockOf)

theorem gamma0_pos {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < gamma0 D blockOf S :=
  mul_pos (modelPrior_pos_of_mem_Omega D hS) (prod_pos fun _ _ => rRatio_pos D h3 _)

theorem Z0bar_pos {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    0 < Z0bar D blockOf :=
  sum_pos (fun _ hS => gamma0_pos D blockOf h3 hS) ⟨∅, empty_mem_Omega D⟩

theorem pi0_pos_of_mem_Omega {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < pi0 D blockOf S := by
  rw [pi0, ite_eq_left hS]
  exact div_pos (gamma0_pos D blockOf h3 hS) (Z0bar_pos D blockOf h3)

theorem pi0_eq_zero_of_not_mem {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J)
    {S : Finset (Fin p)} (hS : S ∉ Omega D) : pi0 D blockOf S = 0 := by simp [pi0, hS]

theorem pi0_nonneg {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    (S : Finset (Fin p)) : 0 ≤ pi0 D blockOf S := by
  by_cases hS : S ∈ Omega D
  · exact (pi0_pos_of_mem_Omega D blockOf h3 hS).le
  · rw [pi0_eq_zero_of_not_mem D blockOf hS]

theorem pi0_sum_eq_one {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    ∑ S ∈ Omega D, pi0 D blockOf S = 1 := by
  calc
    _ = ∑ S ∈ Omega D, gamma0 D blockOf S / Z0bar D blockOf :=
      sum_congr rfl fun _ hS => ite_eq_left hS
    _ = 1 := by rw [← sum_div]; exact div_self (Z0bar_pos D blockOf h3).ne'

theorem gammaPhi_zero {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : gammaPhi D blockOf 0 S = gamma0 D blockOf S := by
  simp [gammaPhi, hS]

theorem exp_dFunc_eq {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    (S : Finset (Fin p)) : Real.exp (dFunc D blockOf S) =
      rRatio D S / ∏ b : Fin J, rRatio D (S ∩ block blockOf b) := by
  simp [dFunc, Real.exp_sub, Real.exp_sum, Real.exp_log (rRatio_pos D h3 _)]

theorem gammaPhi_one_eq {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    gammaPhi D blockOf 1 S = modelPrior D S * (mS D S / mS D ∅) := by
  have hp : 0 < ∏ b : Fin J, rRatio D (S ∩ block blockOf b) := prod_pos fun _ _ => rRatio_pos D h3 _
  rw [gammaPhi, ite_eq_left hS, one_mul, exp_dFunc_eq D blockOf h3, gamma0, mul_assoc,
    mul_div_cancel₀ _ hp.ne', rRatio]

theorem gammaPhi_pos_of_mem_Omega {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    (φ : ℝ) {S : Finset (Fin p)} (hS : S ∈ Omega D) : 0 < gammaPhi D blockOf φ S := by
  rw [gammaPhi, ite_eq_left hS]
  exact mul_pos (gamma0_pos D blockOf h3 hS) (Real.exp_pos _)

theorem sum_gammaPhi_pos {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) (φ : ℝ) :
    0 < ∑ S ∈ Omega D, gammaPhi D blockOf φ S :=
  sum_pos (fun _ hS => gammaPhi_pos_of_mem_Omega D blockOf h3 φ hS) ⟨∅, empty_mem_Omega D⟩

theorem qPhi_sum_eq_one {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) (φ : ℝ) :
    ∑ S ∈ Omega D, qPhi D blockOf φ S = 1 := by
  simp only [qPhi, ← sum_div, div_self (sum_gammaPhi_pos D blockOf h3 φ).ne']

theorem qPhi_zero_eq_pi0 {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (S : Finset (Fin p)) :
    qPhi D blockOf 0 S = pi0 D blockOf S := by
  have hz : (∑ U ∈ Omega D, gammaPhi D blockOf 0 U) = Z0bar D blockOf :=
    sum_congr rfl fun _ hU => gammaPhi_zero D blockOf hU
  rw [qPhi, hz]
  by_cases hS : S ∈ Omega D <;> simp [pi0, gammaPhi, hS]

private theorem sum_gammaPhi_one {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    ∑ S ∈ Omega D, gammaPhi D blockOf 1 S = Zev D / mS D ∅ := by
  rw [Zev, sum_div]
  apply sum_congr rfl
  intro S hS
  rw [gammaPhi_one_eq D blockOf h3 hS, mul_div_assoc]

theorem qPhi_one_eq_piPost {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    (S : Finset (Fin p)) : qPhi D blockOf 1 S = piPost D S := by
  rw [qPhi, sum_gammaPhi_one D blockOf h3, postProb_singleton_eq D h3]
  by_cases hS : S ∈ Omega D
  · rw [ite_eq_left hS, gammaPhi_one_eq D blockOf h3 hS]
    field_simp [(mS_pos_of_valid D h3 ∅).ne', (Zev_pos D h3).ne']
  · simp [gammaPhi, hS]

private theorem sum_gammaPhi_one_start {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    (∑ S ∈ Omega D, gammaPhi D blockOf 1 S) = Z0bar D blockOf *
      (∑ S ∈ Omega D, pi0 D blockOf S * Real.exp (dFunc D blockOf S)) := by
  rw [mul_sum]
  apply sum_congr rfl
  intro S hS
  rw [gammaPhi, pi0, ite_eq_left hS, ite_eq_left hS, one_mul]
  field_simp [(Z0bar_pos D blockOf h3).ne']

theorem Zev_eq_mS_empty_mul_Z0bar_mul_pi0_exp_d {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    Zev D = mS D ∅ * Z0bar D blockOf *
      (∑ S ∈ Omega D, pi0 D blockOf S * Real.exp (dFunc D blockOf S)) := by
  have h := (sum_gammaPhi_one D blockOf h3).symm.trans (sum_gammaPhi_one_start D blockOf h3)
  rw [div_eq_iff (mS_pos_of_valid D h3 ∅).ne'] at h
  rw [h]
  ring

private theorem start_exp_mean_pos {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    0 < (∑ S ∈ Omega D, pi0 D blockOf S * Real.exp (dFunc D blockOf S)) :=
  sum_pos (fun _ hS => mul_pos (pi0_pos_of_mem_Omega D blockOf h3 hS) (Real.exp_pos _))
    ⟨∅, empty_mem_Omega D⟩

theorem piPost_div_pi0_eq {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    piPost D S / pi0 D blockOf S = Real.exp (dFunc D blockOf S) /
      (∑ S ∈ Omega D, pi0 D blockOf S * Real.exp (dFunc D blockOf S)) := by
  rw [← qPhi_one_eq_piPost D blockOf h3, qPhi, sum_gammaPhi_one_start D blockOf h3,
    gammaPhi, ite_eq_left hS, one_mul]
  rw [show pi0 D blockOf S = gamma0 D blockOf S / Z0bar D blockOf from ite_eq_left hS]
  field_simp [(Z0bar_pos D blockOf h3).ne', (gamma0_pos D blockOf h3 hS).ne',
    (start_exp_mean_pos D blockOf h3).ne']

theorem piPost_div_pi0_le_Mn {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : piPost D S / pi0 D blockOf S ≤ Mn D blockOf :=
  le_sup' (fun U => piPost D U / pi0 D blockOf U) hS

theorem piPost_le_Mn_mul_pi0 {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : piPost D S ≤ Mn D blockOf * pi0 D blockOf S :=
  (div_le_iff₀ (pi0_pos_of_mem_Omega D blockOf h3 hS)).mp (piPost_div_pi0_le_Mn D blockOf hS)

theorem one_le_Mn {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) : 1 ≤ Mn D blockOf := by
  calc
    1 = ∑ S ∈ Omega D, piPost D S := (postProb_sum_eq_one D h3).symm
    _ ≤ ∑ S ∈ Omega D, Mn D blockOf * pi0 D blockOf S :=
      sum_le_sum fun _ hS => piPost_le_Mn_mul_pi0 D blockOf h3 hS
    _ = Mn D blockOf := by rw [← mul_sum, pi0_sum_eq_one D blockOf h3, mul_one]

theorem Mn_eq_exp_dMax_div {n p J : ℕ} (D : Data n p) (blockOf : Fin p → Fin J) (h3 : 3 ≤ n) :
    Mn D blockOf = Real.exp (dMax D blockOf) /
      (∑ S ∈ Omega D, pi0 D blockOf S * Real.exp (dFunc D blockOf S)) := by
  apply le_antisymm
  · apply sup'_le
    intro S hS
    rw [piPost_div_pi0_eq D blockOf h3 hS]
    exact div_le_div_of_nonneg_right (Real.exp_le_exp.mpr (le_sup' (dFunc D blockOf) hS))
      (start_exp_mean_pos D blockOf h3).le
  · obtain ⟨S, hS, hmax⟩ := exists_mem_eq_sup' (s := Omega D) ⟨∅, empty_mem_Omega D⟩ (dFunc D blockOf)
    rw [show dMax D blockOf = dFunc D blockOf S from hmax, ← piPost_div_pi0_eq D blockOf h3 hS]
    exact piPost_div_pi0_le_Mn D blockOf hS

end SmcBvs.Thm4.PosOrderCore
