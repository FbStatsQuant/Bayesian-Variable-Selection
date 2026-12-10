import SmcBvs.Thm5.Statement
import SmcBvs.Thm5.AbstractTransfer
import SmcBvs.Thm5.FirstVisit
import SmcBvs.Thm4.Structure
import SmcBvs.Thm4.GlueKernel
import SmcBvs.Thm4.GlueBackward

/-!
# Theorem 5, Part T(1), T(2), T(3) at fixed data, for the concrete island sampler

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, Step 0 (l.213–219), T(1) (l.221–234), T(2) (l.236–263),
T(3) (l.265–295).

* §1 List means (finite averages over the `N` terminal records of an island).
* §2 **Step 0** (deterministic, every outcome, no stream condition): `errIsland_le_eBar`, `eBar_mem`,
  `errPool_le_avg`, `errPool_le_weighted`, `Uvis_mem`, `errPool_le_nu_U`.
* §3 **Identification** of the concrete run (`Thm4/Structure.lean`) with the stream functionals of the statement:
  `estimate_eq` (every outcome), `W_ae` (`W = W_r` on `StreamInUnit`, hence a.s.), `muT_mean`, `KT_mean`,
  `pi_mass`, `o0_eq`, `rho_eq`.
* §4 **T(1), T(2), T(3)**: `T5.thm_bridge_T1`, `T5.thm_bridge_T2`, `T5.thm_bridge_T3`, from the abstract lemmas of
  `Thm5/AbstractTransfer.lean` and the kernel-level facts of `Thm5/FirstVisit.lean` (`piBar_eRec_le`,
  `KT_visit_claim_ite`, `piBar_nonvisit_le'`, `eRec_mem_Icc`).

The statements of the three final lemmas are exactly those of the mains of `Thm5/Proof.lean`. The two hypothesis
packages of `Structure.islandFlowRun` are discharged by Theorem 4: `Thm4.Wave4.drawBackwardHyp` (`GlueBackward.lean`)
and `Thm4.Wave4.kernelStepHyp` (`GlueKernel.lean`).

Convention: tests on records are typed at `TerminalRecord p (mStar p ss.B) (calL c)` (the element type of
`islandTerms`); `Structure.Record ss c.1` is the same type up to unfolding `calL`, so steps that cross the two
spellings are closed by `exact` (default transparency), not by `rw`.
-/

noncomputable section
open scoped BigOperators ENNReal Classical
open MeasureTheory ProbabilityTheory Finset
open SmcBvs.Thm4.AbstractFK

namespace SmcBvs.T5.TransferT

open SmcBvs.Thm4

universe w

/-! ## 1. List means -/

theorem lsum_mono {α : Type*} (l : List α) {f g : α → ℝ} (h : ∀ x, f x ≤ g x) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact add_le_add (h a) ih

theorem lsum_const {α : Type*} (l : List α) (a : ℝ) : (l.map fun _ => a).sum = l.length * a := by
  induction l with
  | nil => simp
  | cons b l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    push_cast
    ring

theorem lsum_add {α : Type*} (l : List α) (f g : α → ℝ) :
    (l.map fun x => f x + g x).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    ring

theorem lsum_sub {α : Type*} (l : List α) (f g : α → ℝ) :
    (l.map fun x => f x - g x).sum = (l.map f).sum - (l.map g).sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    ring

theorem lsum_abs_le {α : Type*} (l : List α) (f : α → ℝ) :
    |(l.map f).sum| ≤ (l.map fun x => |f x|).sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact (abs_add_le _ _).trans (add_le_add le_rfl ih)

theorem lmap_map {α β : Type*} (l : List α) (g : α → β) (h : β → ℝ) :
    ((l.map g).map h).sum = (l.map fun x => h (g x)).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons, List.sum_cons, ih]

theorem lmean_mem {α : Type*} (l : List α) {N : ℕ} (hl : l.length = N) (hN : 0 < N) {f : α → ℝ}
    (h : ∀ x, f x ∈ Set.Icc (0 : ℝ) 1) : (l.map f).sum / N ∈ Set.Icc (0 : ℝ) 1 := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h0 := lsum_mono l (f := fun _ => (0 : ℝ)) (g := f) (fun x => (h x).1)
  have h1 := lsum_mono l (f := f) (g := fun _ => (1 : ℝ)) (fun x => (h x).2)
  rw [lsum_const, mul_zero] at h0
  rw [lsum_const, hl, mul_one] at h1
  exact ⟨div_nonneg h0 hN'.le, (div_le_one hN').mpr h1⟩

theorem lmean_sub_abs_le {α : Type*} (l : List α) {N : ℕ} (hl : l.length = N) (hN : 0 < N)
    (f g : α → ℝ) (a : ℝ) (h : ∀ x, |f x - a| ≤ g x) :
    |(l.map f).sum / N - a| ≤ (l.map g).sum / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hs := lsum_sub l f (fun _ => a)
  have e : (l.map f).sum / N - a = (l.map fun x => f x - a).sum / N := by
    rw [hs, lsum_const, hl, sub_div, mul_div_cancel_left₀ _ hN'.ne']
  rw [e, abs_div, abs_of_pos hN']
  exact div_le_div_of_nonneg_right ((lsum_abs_le _ _).trans (lsum_mono _ h)) hN'.le

/-! ## 2. Step 0 (deterministic inequalities, every outcome) -/

theorem calN_pos (c : Calib) : 0 < calN c := Nat.lt_of_lt_of_le Nat.zero_lt_one c.2.2

/-- `islandTerms` is the list of terminal rows of the concrete run, read as records. -/
theorem islandTerms_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    islandTerms D ss c u = (Structure.terminalRows D ss c u).map
      (fun row s => row.getD s.val (dfltRec p ss.B)) := rfl

theorem islandTerms_length {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (u : ℕ → ℝ) :
    (islandTerms D ss c u).length = calN c := by
  rw [islandTerms_eq, List.length_map, Structure.terminalRows_length]

theorem abs_sub_le_markRound {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (z : Finset (Fin p))
    (ρ : RoundRecord p (mStar p ss.B)) (j : Fin p) :
    |oProb D ss 1 j (enterState ρ (gibbsPos j)) - indZ z j| ≤ markRound D ss z ρ :=
  le_ciSup (f := fun j : Fin p => |oProb D ss 1 j (enterState ρ (gibbsPos j)) - indZ z j|)
    (Set.finite_range _).bddAbove j

/-- `|h_j - 1{j ∈ z}| ≤ e` on every terminal record. -/
theorem hRec_sub_indZ_le {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (z : Finset (Fin p))
    (j : Fin p) (ρs : TerminalRecord p (mStar p ss.B) L) :
    |hRec D ss L j ρs - indZ z j| ≤ eRec D ss L z ρs := by
  have key : hRec D ss L j ρs - indZ z j = (1 / 4 : ℝ) * ∑ v : Fin 4,
      (oProb D ss 1 j (enterState (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j)) - indZ z j) := by
    unfold hRec
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    ring
  rw [key, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 4)]
  unfold eRec
  refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    (Finset.sum_le_sum fun v _ => abs_sub_le_markRound D ss z _ j)

/-- `ē_r ∈ [0, 1]`. -/
theorem eBar_mem {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) (u : ℕ → ℝ) : eBar D ss c z u ∈ Set.Icc (0 : ℝ) 1 :=
  lmean_mem _ (islandTerms_length D ss c u) (calN_pos c)
    (fun ρs => FirstVisit.eRec_mem_Icc D hD ss _ z ρs)

/-- Step 0: `D_r ≤ ē_r`. -/
theorem errIsland_le_eBar {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R) :
    errIsland D ss c z u r ≤ eBar D ss c z (u r) := by
  unfold errIsland
  refine Real.iSup_le (fun j => ?_) (eBar_mem D hD ss c z (u r)).1
  have hp : pipHatR D ss c u r j =
      ((islandTerms D ss c (u r)).map (hRec D ss (calL c) j)).sum / calN c :=
    islandRun_pipHat_eq D ss c (u r) j
  rw [hp]
  exact lmean_sub_abs_le _ (islandTerms_length D ss c (u r)) (calN_pos c) _ _ _
    (fun ρs => hRec_sub_indZ_le D ss (calL c) z j ρs)

theorem errIsland_nonneg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R) : 0 ≤ errIsland D ss c z u r :=
  Real.iSup_nonneg fun _ => abs_nonneg _

theorem abs_pip_le_errIsland {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R) (j : Fin p) :
    |pipHatR D ss c u r j - indZ z j| ≤ errIsland D ss c z u r :=
  le_ciSup (f := fun j : Fin p => |pipHatR D ss c u r j - indZ z j|) (Set.finite_range _).bddAbove j

/-- Step 0: `D ≤ R⁻¹ ∑_r D_r`. -/
theorem errPool_le_avg {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) :
    errPool D ss c z u ≤ (∑ r, errIsland D ss c z u r) / R := by
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  unfold errPool
  refine Real.iSup_le (fun j => ?_)
    (div_nonneg (Finset.sum_nonneg fun r _ => errIsland_nonneg D ss c z u r) hR'.le)
  have e : pipHatPool D ss c u j - indZ z j = (∑ r, (pipHatR D ss c u r j - indZ z j)) / R := by
    unfold pipHatPool
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      sub_div, mul_div_cancel_left₀ _ hR'.ne']
  rw [e, abs_div, abs_of_pos hR']
  exact div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans
    (Finset.sum_le_sum fun r _ => abs_pip_le_errIsland D ss c z u r j)) hR'.le

/-- Step 0: `D ≤ R⁻¹ ∑_r ē_r`. -/
theorem errPool_le_avg_eBar {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) :
    errPool D ss c z u ≤ (∑ r, eBar D ss c z (u r)) / R := by
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  exact (errPool_le_avg D ss c z hR u).trans (div_le_div_of_nonneg_right
    (Finset.sum_le_sum fun r _ => errIsland_le_eBar D hD ss c z u r) hR'.le)

theorem errPool_mem {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) :
    0 ≤ errPool D ss c z u ∧ errPool D ss c z u ≤ 1 := by
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  refine ⟨Real.iSup_nonneg fun _ => abs_nonneg _, (errPool_le_avg_eBar D hD ss c z hR u).trans ?_⟩
  rw [div_le_one hR']
  calc ∑ r, eBar D ss c z (u r) ≤ ∑ _r : Fin R, (1 : ℝ) :=
        Finset.sum_le_sum fun r _ => (eBar_mem D hD ss c z (u r)).2
    _ = R := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]

/-- Step 0, pooled form: on `{min_r W_r ≥ a}`, `D ≤ (aR)⁻¹ ∑_r W_r ē_r`. -/
theorem errPool_le_weighted {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) (a : ℝ) (ha : 0 < a)
    (hW : ∀ r, a ≤ Wr D ss c u r) :
    errPool D ss c z u ≤ (∑ r, Wr D ss c u r * eBar D ss c z (u r)) / (a * R) := by
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  have h2 : a * ∑ r, eBar D ss c z (u r) ≤ ∑ r, Wr D ss c u r * eBar D ss c z (u r) := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun r _ => mul_le_mul_of_nonneg_right (hW r) (eBar_mem D hD ss c z (u r)).1
  calc errPool D ss c z u ≤ (∑ r, eBar D ss c z (u r)) / R := errPool_le_avg_eBar D hD ss c z hR u
    _ = (a * ∑ r, eBar D ss c z (u r)) / (a * R) := by rw [mul_div_mul_left _ _ ha.ne']
    _ ≤ _ := div_le_div_of_nonneg_right h2 (mul_pos ha hR').le

/-- `∑_i V_i e_i` on one island. -/
def visSum {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p)) (u : ℕ → ℝ) : ℝ :=
  ((islandTerms D ss c u).map fun ρs => if visitRec z ρs then eRec D ss (calL c) z ρs else 0).sum

theorem visSum_mem {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) (u : ℕ → ℝ) : 0 ≤ visSum D ss c z u ∧ visSum D ss c z u ≤ calN c := by
  have hf : ∀ ρs : TerminalRecord p (mStar p ss.B) (calL c),
      (if visitRec z ρs then eRec D ss (calL c) z ρs else 0) ∈ Set.Icc (0 : ℝ) 1 := fun ρs => by
    split_ifs
    · exact FirstVisit.eRec_mem_Icc D hD ss _ z ρs
    · exact ⟨le_rfl, zero_le_one⟩
  have h0 := lsum_mono (islandTerms D ss c u) (f := fun _ => (0 : ℝ))
    (g := fun ρs => if visitRec z ρs then eRec D ss (calL c) z ρs else 0) (fun ρs => (hf ρs).1)
  have h1 := lsum_mono (islandTerms D ss c u)
    (f := fun ρs => if visitRec z ρs then eRec D ss (calL c) z ρs else 0) (g := fun _ => (1 : ℝ))
    (fun ρs => (hf ρs).2)
  rw [lsum_const, mul_zero] at h0
  rw [lsum_const, islandTerms_length, mul_one] at h1
  exact ⟨h0, h1⟩

/-- T(3): `0 ≤ U ≤ 1` on every outcome. -/
theorem Uvis_mem {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) :
    0 ≤ Uvis D ss c z u ∧ Uvis D ss c z u ≤ 1 := by
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  have hN : (0 : ℝ) < calN c := by exact_mod_cast calN_pos c
  have hpos : (0 : ℝ) < R * calN c := mul_pos hR' hN
  show 0 ≤ (∑ r, visSum D ss c z (u r)) / (R * calN c) ∧ (∑ r, visSum D ss c z (u r)) / (R * calN c) ≤ 1
  refine ⟨div_nonneg (Finset.sum_nonneg fun r _ => (visSum_mem D hD ss c z (u r)).1) hpos.le,
    (div_le_one hpos).mpr ?_⟩
  calc ∑ r, visSum D ss c z (u r) ≤ ∑ _r : Fin R, (calN c : ℝ) :=
        Finset.sum_le_sum fun r _ => (visSum_mem D hD ss c z (u r)).2
    _ = R * calN c := by rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

theorem eRec_le_split {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (L : ℕ)
    (z : Finset (Fin p)) (ρs : TerminalRecord p (mStar p ss.B) L) :
    eRec D ss L z ρs ≤ (if visitRec z ρs then (0 : ℝ) else 1) +
      (if visitRec z ρs then eRec D ss L z ρs else 0) := by
  have h := FirstVisit.eRec_mem_Icc D hD ss L z ρs
  split_ifs
  · linarith
  · linarith [h.2]

/-- `ē_r ≤ ν_r + N⁻¹ ∑_i V_i e_i` (using `e_i ≤ 1`). -/
theorem eBar_le_split {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) (u : ℕ → ℝ) :
    eBar D ss c z u ≤ nuIsland D ss c z u + visSum D ss c z u / calN c := by
  have hN : (0 : ℝ) < calN c := by exact_mod_cast calN_pos c
  unfold eBar nuIsland visSum
  rw [← add_div, ← lsum_add]
  exact div_le_div_of_nonneg_right (lsum_mono _ fun ρs => eRec_le_split D hD ss (calL c) z ρs) hN.le

/-- T(3): `D ≤ ν + U` on every outcome. -/
theorem errPool_le_nu_U {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) :
    errPool D ss c z u ≤ nuPool D ss c z u + Uvis D ss c z u := by
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  calc errPool D ss c z u ≤ (∑ r, eBar D ss c z (u r)) / R := errPool_le_avg_eBar D hD ss c z hR u
    _ ≤ (∑ r, (nuIsland D ss c z (u r) + visSum D ss c z (u r) / calN c)) / R :=
        div_le_div_of_nonneg_right (Finset.sum_le_sum fun r _ => eBar_le_split D hD ss c z (u r)) hR'.le
    _ = (∑ r, nuIsland D ss c z (u r)) / R + (∑ r, visSum D ss c z (u r)) / (R * calN c) := by
        rw [Finset.sum_add_distrib, add_div, ← Finset.sum_div, div_div, mul_comm (calN c : ℝ)]
    _ = nuPool D ss c z u + Uvis D ss c z u := rfl

/-- The test `V e` on records. -/
def visF {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ) (z : Finset (Fin p))
    (ρs : TerminalRecord p (mStar p ss.B) L) : ℝ :=
  if visitRec z ρs then eRec D ss L z ρs else 0

/-- The visit indicator `V` on records. -/
def visG {p m : ℕ} (L : ℕ) (z : Finset (Fin p)) (ρs : TerminalRecord p m L) : ℝ := if visitRec z ρs then 1 else 0

/-- The non-visit indicator `1 - V` on records. -/
def visN {p m : ℕ} (L : ℕ) (z : Finset (Fin p)) (ρs : TerminalRecord p m L) : ℝ := if visitRec z ρs then 0 else 1

/-- The visit share `N⁻¹ ∑_i V_i = 1 - ν_r`. -/
theorem visit_mean_eq {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) (z : Finset (Fin p))
    (u : ℕ → ℝ) :
    ((islandTerms D ss c u).map (visG (calL c) z)).sum / calN c = 1 - nuIsland D ss c z u := by
  have hN : (0 : ℝ) < calN c := by exact_mod_cast calN_pos c
  have hf : (visG (calL c) z : TerminalRecord p (mStar p ss.B) (calL c) → ℝ) =
      fun ρs => (fun _ => (1 : ℝ)) ρs - visN (calL c) z ρs := by
    funext ρs
    unfold visG visN
    split_ifs <;> norm_num
  have hs := lsum_sub (islandTerms D ss c u) (fun _ => (1 : ℝ)) (visN (calL c) z)
  show _ = 1 - ((islandTerms D ss c u).map (visN (calL c) z)).sum / calN c
  rw [hf, hs, lsum_const, islandTerms_length, mul_one, sub_div, div_self hN.ne']

/-! ## 3. Identification of the concrete run -/

section Ident

theorem ae_streamInUnit {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {R : ℕ}
    (U : Ω → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    ∀ᵐ ω ∂P, StreamInUnit (U ω) := by
  have h : ∀ r, ∀ᵐ ω ∂P, ∀ i, U ω r i ∈ Set.Ico (0 : ℝ) 1 := fun r => by
    apply ae_all_iff.mpr
    intro i
    apply ae_of_ae_map ((hU r).1 i).aemeasurable
    rw [(hU r).2.2 i]
    exact ae_restrict_mem measurableSet_Ico
  filter_upwards [ae_all_iff.mpr h] with ω hω
  exact fun r i => hω r i

theorem measure_congr_fun {Ω β : Type*} [MeasurableSpace Ω] (P : Measure Ω) {f g : Ω → β}
    (h : f =ᵐ[P] g) (Q : Ω → β → Prop) : P {ω | Q ω (f ω)} = P {ω | Q ω (g ω)} := by
  apply measure_congr
  filter_upwards [h] with ω hω
  show Q ω (f ω) = Q ω (g ω)
  rw [hω]

theorem le_ofReal_of_real_le {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsFiniteMeasure P]
    (S : Set Ω) {x : ℝ} (h : P.real S ≤ x) : P S ≤ ENNReal.ofReal x := by
  rw [← ENNReal.ofReal_toReal (measure_ne_top P S)]
  exact ENNReal.ofReal_le_ofReal h

theorem muT_mean {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (hK : Structure.KernelStepHyp D ss g) (f : Structure.Record ss g → ℝ) :
    (Structure.concreteDynamics D hD ss g hK).μT.mean f = ∑ ρs, piBar D ss g ρs * f ρs := by
  unfold Law.mean
  simp only [Structure.concrete_terminal_mass hD hK]

theorem KT_mean {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (hK : Structure.KernelStepHyp D ss g) (x : Structure.State D) (f : Structure.Record ss g → ℝ) :
    ((Structure.concreteDynamics D hD ss g hK).KT x).mean f = ∑ ρs, KTker D ss (glL g) x.val ρs * f ρs :=
  rfl

theorem pi_mass {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (x : Structure.State D) :
    (Structure.concreteModel D hD ss).π.mass x = piPost D x.val := by
  show ((Structure.concreteModel D hD ss).q 1).mass x = _
  rw [Structure.concrete_q, Positive.qPhi_one_eq_piPost D ss hD]

theorem pi_mass_z {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    (Structure.concreteModel D hD ss).π.mass ⟨z, hz⟩ = piPost D z :=
  pi_mass D hD ss ⟨z, hz⟩

theorem o0_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    T5.o0 (Structure.concreteModel D hD ss) ⟨z, hz⟩ = o0Z D ss z := rfl

theorem rho_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    T5.rho (Structure.concreteModel D hD ss) ⟨z, hz⟩ = rhoZ D z := by
  unfold T5.rho rhoZ deltaZ
  rw [pi_mass_z D hD ss hz]

variable {Ω : Type w} [MeasurableSpace Ω]

/-- The abstract terminal estimate of a test is its mean over `islandTerms` (every outcome). -/
theorem estimate_eq {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R)
    (h : TerminalRecord p (mStar p ss.B) (calL c) → ℝ) (ω : Ω) :
    (Structure.concreteDynamics D hD ss c.1 hK).estimate (Structure.islandFlowRun D hD ss H c hK P U hU r) h ω =
      ((islandTerms D ss c (U ω r)).map h).sum / calN c := by
  have e1 := Structure.islandFlowRun_estimate_general D hD ss H c hK P U hU r h ω
  have e2 := lmap_map (Structure.terminalRows D ss c (U ω r))
    (fun row (s : Fin (calL c + 5)) => row.getD s.val (dfltRec p ss.B)) h
  rw [islandTerms_eq]
  exact e1.trans (congrArg (· / (calN c : ℝ)) e2.symm)

/-- `W` of the abstract run is `W_r` almost surely. -/
theorem W_ae {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R) :
    ∀ᵐ ω ∂P, (Structure.concreteDynamics D hD ss c.1 hK).W
      ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω) = Wr D ss c (U ω) r := by
  filter_upwards [ae_streamInUnit P U hU] with ω hω
  exact Structure.islandFlowRun_evidence D hD ss H c hK P U hU r ω hω

/-- All the weights at once, almost surely. -/
theorem W_ae_all {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    (fun ω r => (Structure.concreteDynamics D hD ss c.1 hK).W
      ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω)) =ᵐ[P]
      fun ω r => Wr D ss c (U ω) r := by
  filter_upwards [ae_streamInUnit P U hU] with ω hω
  funext r
  exact Structure.islandFlowRun_evidence D hD ss H c hK P U hU r ω hω

/-- Functions of `W_r`: integrable, and their mean is that of the abstract weight. -/
theorem W_fun {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R) (k : ℝ → ℝ) :
    Integrable (fun ω => k (Wr D ss c (U ω) r)) P ∧
      ∫ ω, k (Wr D ss c (U ω) r) ∂P = ∫ ω, k ((Structure.concreteDynamics D hD ss c.1 hK).W
        ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω)) ∂P := by
  have hae : (fun ω => k ((Structure.concreteDynamics D hD ss c.1 hK).W
      ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω))) =ᵐ[P]
      fun ω => k (Wr D ss c (U ω) r) := by
    filter_upwards [W_ae D hD ss H c hK P U hU r] with ω hω
    rw [hω]
  exact ⟨((Structure.concreteDynamics D hD ss c.1 hK).integrable_terminal
    (Structure.islandFlowRun D hD ss H c hK P U hU r) (fun _ => 0) (fun w _ => k w)).congr hae,
    (integral_congr_ae hae).symm⟩

/-- (A7:FK) at the horizon, read on the concrete island: `E[W_r N⁻¹ ∑_i f(X_T^i)] = π̄(f)`. -/
theorem W_mul_mean {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R)
    (f : TerminalRecord p (mStar p ss.B) (calL c) → ℝ) :
    Integrable (fun ω => Wr D ss c (U ω) r * (((islandTerms D ss c (U ω r)).map f).sum / calN c)) P ∧
      ∫ ω, Wr D ss c (U ω) r * (((islandTerms D ss c (U ω r)).map f).sum / calN c) ∂P =
        ∑ ρs, piBar D ss c.1 ρs * f ρs := by
  have hae : (fun ω => (Structure.concreteDynamics D hD ss c.1 hK).W
      ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω) *
      (Structure.concreteDynamics D hD ss c.1 hK).estimate
        (Structure.islandFlowRun D hD ss H c hK P U hU r) f ω) =ᵐ[P]
      fun ω => Wr D ss c (U ω) r * (((islandTerms D ss c (U ω r)).map f).sum / calN c) := by
    filter_upwards [W_ae D hD ss H c hK P U hU r] with ω hω
    rw [hω, estimate_eq D hD ss H c hK P U hU r f ω]
  refine ⟨((Structure.concreteDynamics D hD ss c.1 hK).integrable_terminal
    (Structure.islandFlowRun D hD ss H c hK P U hU r) (terminalTest f) (fun w s => w * s)).congr hae, ?_⟩
  rw [← integral_congr_ae hae]
  exact (T5.FK_terminal (Structure.concreteDynamics D hD ss c.1 hK)
    (Structure.islandFlowRun D hD ss H c hK P U hU r) f).trans (muT_mean D hD ss c.1 hK f)

/-- Integrability of every terminal estimate. -/
theorem estimate_integrable {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R)
    (f : TerminalRecord p (mStar p ss.B) (calL c) → ℝ) :
    Integrable (fun ω => (Structure.concreteDynamics D hD ss c.1 hK).estimate
      (Structure.islandFlowRun D hD ss H c hK P U hU r) f ω) P :=
  (Structure.concreteDynamics D hD ss c.1 hK).integrable_terminal
    (Structure.islandFlowRun D hD ss H c hK P U hU r) (terminalTest f) (fun _ s => s)

theorem pipHatR_integrable {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R) (j : Fin p) :
    Integrable (fun ω => pipHatR D ss c (U ω) r j) P :=
  (estimate_integrable D hD ss H c hK P U hU r (hRec D ss (calL c) j)).congr
    (ae_of_all _ fun ω => Structure.islandFlowRun_estimate D hD ss H c hK P U hU r j ω)

/-- `D_r` is a function of the terminal population: integrable. -/
theorem errIsland_integrable {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (z : Finset (Fin p)) (r : Fin R) :
    Integrable (fun ω => errIsland D ss c z (U ω) r) P := by
  have h := T5.integrable_stage (Structure.islandFlowRun D hD ss H c hK P U hU r) (le_refl (calT c))
    (fun _ Y => ⨆ j : Fin p, |empirical Y (terminalTest (hRec D ss (calL c) j)) - indZ z j|)
  refine h.congr (ae_of_all _ fun ω => ?_)
  show (⨆ j : Fin p, |empirical ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω (calT c))
      (terminalTest (hRec D ss (calL c) j)) - indZ z j|) = ⨆ j : Fin p, |pipHatR D ss c (U ω) r j - indZ z j|
  refine iSup_congr fun j => ?_
  exact congrArg (fun t => |t - indZ z j|) (Structure.islandFlowRun_estimate D hD ss H c hK P U hU r j ω)

/-- `D` is integrable (bounded, a.e.-measurable). -/
theorem errPool_integrable {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (H : Structure.DrawBackwardHyp.{w} D ss) (c : Calib) (hK : Structure.KernelStepHyp D ss c.1)
    (P : Measure Ω) [IsProbabilityMeasure P] (U : Ω → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (hR : 1 ≤ R) (z : Finset (Fin p)) :
    Integrable (fun ω => errPool D ss c z (U ω)) P := by
  have hm : AEMeasurable (fun ω => errPool D ss c z (U ω)) P := by
    unfold errPool
    refine AEMeasurable.iSup fun j => ?_
    have hs : Integrable (fun ω => pipHatPool D ss c (U ω) j) P :=
      (integrable_finsetSum _ fun r _ => pipHatR_integrable D hD ss H c hK P U hU r j).div_const _
    exact (hs.sub (integrable_const (indZ z j))).abs.aemeasurable
  refine Integrable.of_bound hm.aestronglyMeasurable 1 (ae_of_all _ fun ω => ?_)
  have h := errPool_mem D hD ss c z hR (U ω)
  rw [Real.norm_eq_abs, abs_of_nonneg h.1]
  exact h.2

end Ident

end SmcBvs.T5.TransferT

/-! ## 4. T(1), T(2), T(3) -/

namespace SmcBvs.T5

open SmcBvs.Thm4 TransferT

universe w

/-- **Theorem 5, T(1)** (the statement of `thm_bridge_T1`). -/
theorem thm_bridge_T1 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type w} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (z : Finset (Fin p)) (hz : z ∈ Omega D) :
    -- Step 0 (every outcome)
    (∀ ω r, errIsland D ss c z (U ω) r ≤ eBar D ss c z (U ω r) ∧
      0 ≤ eBar D ss c z (U ω r) ∧ eBar D ss c z (U ω r) ≤ 1) ∧
    (∀ ω, errPool D ss c z (U ω) ≤ (∑ r, errIsland D ss c z (U ω) r) / R) ∧
    (∀ ω, ∀ a : ℝ, 0 < a → (∀ r, a ≤ Wr D ss c (U ω) r) →
      errPool D ss c z (U ω) ≤ (∑ r, Wr D ss c (U ω) r * eBar D ss c z (U ω r)) / (a * R)) ∧
    -- `E[W_r ē_r] ≤ (B + 5) δ_z`
    (∀ r, Integrable (fun ω => Wr D ss c (U ω) r * eBar D ss c z (U ω r)) P ∧
      ∫ ω, Wr D ss c (U ω) r * eBar D ss c z (U ω r) ∂P ≤ ((ss.B : ℝ) + 5) * deltaZ D z) ∧
    -- `E D_r ≤ (B + 5) δ_z + E(1 - W_r)⁺`
    (∀ r, Integrable (fun ω => errIsland D ss c z (U ω) r) P ∧
      Integrable (fun ω => max (1 - Wr D ss c (U ω) r) 0) P ∧
      ∫ ω, errIsland D ss c z (U ω) r ∂P
        ≤ ((ss.B : ℝ) + 5) * deltaZ D z + ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P) ∧
    -- `P(D_r > θ, W_r ≥ a) ≤ (B + 5) δ_z / (aθ)`
    (∀ r, ∀ a θ : ℝ, 0 < a → 0 < θ →
      P {ω | θ < errIsland D ss c z (U ω) r ∧ a ≤ Wr D ss c (U ω) r}
        ≤ ENNReal.ofReal (((ss.B : ℝ) + 5) * deltaZ D z / (a * θ))) ∧
    -- `E D ≤ (B + 5) δ_z + R⁻¹ ∑_r E(1 - W_r)⁺`
    (Integrable (fun ω => errPool D ss c z (U ω)) P ∧
      ∫ ω, errPool D ss c z (U ω) ∂P
        ≤ ((ss.B : ℝ) + 5) * deltaZ D z + (∑ r, ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P) / R) ∧
    -- pooled form
    (∀ a θ : ℝ, 0 < a → 0 < θ →
      P {ω | θ < errPool D ss c z (U ω) ∧ ∀ r, a ≤ Wr D ss c (U ω) r}
        ≤ ENNReal.ofReal (((ss.B : ℝ) + 5) * deltaZ D z / (a * θ))) := by
  haveI := hP
  have H := Wave4.drawBackwardHyp.{w} D hD ss
  have hK := Wave4.kernelStepHyp D hD ss c.1
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  have hR0 : 0 < R := by omega
  have he0 : ∀ b, 0 ≤ eRec D ss (calL c) z b := fun b => (FirstVisit.eRec_mem_Icc D hD ss _ z b).1
  have hπe := FirstVisit.piBar_eRec_le D hD ss hz c.1
  -- the bound on `D_r` in mean
  have hEr : ∀ r, Integrable (fun ω => errIsland D ss c z (U ω) r) P ∧
      Integrable (fun ω => max (1 - Wr D ss c (U ω) r) 0) P ∧
      ∫ ω, errIsland D ss c z (U ω) r ∂P
        ≤ ((ss.B : ℝ) + 5) * deltaZ D z + ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P := fun r => by
    obtain ⟨hk1, hk2⟩ := W_fun D hD ss H c hK P U hU r (fun w => max (1 - w) 0)
    have hint := errIsland_integrable D hD ss H c hK P U hU z r
    refine ⟨hint, hk1, ?_⟩
    have hm := T5.T1_mean (Structure.concreteDynamics D hD ss c.1 hK)
      (Structure.islandFlowRun D hD ss H c hK P U hU r) (e := eRec D ss (calL c) z)
      (fun b => FirstVisit.eRec_mem_Icc D hD ss _ z b)
    calc ∫ ω, errIsland D ss c z (U ω) r ∂P
        ≤ ∫ ω, (Structure.concreteDynamics D hD ss c.1 hK).estimate
            (Structure.islandFlowRun D hD ss H c hK P U hU r) (eRec D ss (calL c) z) ω ∂P :=
          integral_mono hint (estimate_integrable D hD ss H c hK P U hU r _) fun ω =>
            (errIsland_le_eBar D hD ss c z (U ω) r).trans_eq
              (estimate_eq D hD ss H c hK P U hU r (eRec D ss (calL c) z) ω).symm
      _ ≤ _ := hm
      _ ≤ ((ss.B : ℝ) + 5) * deltaZ D z + ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P :=
          add_le_add ((muT_mean D hD ss c.1 hK (eRec D ss (calL c) z)).le.trans hπe) (le_of_eq hk2.symm)
  refine ⟨fun ω r => ⟨errIsland_le_eBar D hD ss c z (U ω) r, (eBar_mem D hD ss c z (U ω r)).1,
      (eBar_mem D hD ss c z (U ω r)).2⟩,
    fun ω => errPool_le_avg D ss c z hR (U ω),
    fun ω a ha hW => errPool_le_weighted D hD ss c z hR (U ω) a ha hW,
    fun r => ?_, hEr, fun r a θ ha hθ => ?_, ?_, fun a θ ha hθ => ?_⟩
  · -- `E[W_r ē_r] ≤ (B + 5) δ_z`
    obtain ⟨h1, h2⟩ := W_mul_mean D hD ss H c hK P U hU r (eRec D ss (calL c) z)
    exact ⟨h1, h2.trans_le hπe⟩
  · -- Markov, one island
    have hm := T5.T1_markov (Structure.concreteDynamics D hD ss c.1 hK)
      (Structure.islandFlowRun D hD ss H c hK P U hU r) (e := eRec D ss (calL c) z) he0
      (fun ω => errIsland D ss c z (U ω) r)
      (fun ω => (errIsland_le_eBar D hD ss c z (U ω) r).trans_eq
        (estimate_eq D hD ss H c hK P U hU r (eRec D ss (calL c) z) ω).symm) ha hθ
    have hset := measure_congr_fun P (W_ae D hD ss H c hK P U hU r)
      (fun ω w => θ < errIsland D ss c z (U ω) r ∧ a ≤ w)
    calc P {ω | θ < errIsland D ss c z (U ω) r ∧ a ≤ Wr D ss c (U ω) r}
        = P {ω | θ < errIsland D ss c z (U ω) r ∧ a ≤ (Structure.concreteDynamics D hD ss c.1 hK).W
            ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω)} := hset.symm
      _ ≤ _ := le_ofReal_of_real_le P _
          (hm.trans (div_le_div_of_nonneg_right
            ((muT_mean D hD ss c.1 hK (eRec D ss (calL c) z)).le.trans hπe) (mul_pos ha hθ).le))
  · -- `E D`
    refine ⟨errPool_integrable D hD ss H c hK P U hU hR z, ?_⟩
    have hi : ∀ r, Integrable (fun ω => errIsland D ss c z (U ω) r) P := fun r => (hEr r).1
    calc ∫ ω, errPool D ss c z (U ω) ∂P
        ≤ ∫ ω, pooled (fun r ω => errIsland D ss c z (U ω) r) ω ∂P :=
          integral_mono (errPool_integrable D hD ss H c hK P U hU hR z)
            ((integrable_finsetSum _ fun r _ => hi r).div_const _)
            fun ω => errPool_le_avg D ss c z hR (U ω)
      _ = (∑ r, ∫ ω, errIsland D ss c z (U ω) r ∂P) / R := pooled_integral P _ hi
      _ ≤ (∑ r, (((ss.B : ℝ) + 5) * deltaZ D z + ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P)) / R :=
          div_le_div_of_nonneg_right (Finset.sum_le_sum fun r _ => (hEr r).2.2) hR'.le
      _ = ((ss.B : ℝ) + 5) * deltaZ D z + (∑ r, ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P) / R := by
          rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
            add_div, mul_div_cancel_left₀ _ hR'.ne']
  · -- pooled Markov
    have hm := T5.T1_pooled_markov (Structure.concreteDynamics D hD ss c.1 hK) hR0
      (fun r => Structure.islandFlowRun D hD ss H c hK P U hU r) (e := eRec D ss (calL c) z) he0
      (fun ω => errPool D ss c z (U ω))
      (fun ω => (errPool_le_avg_eBar D hD ss c z hR (U ω)).trans_eq
        (congrArg (fun t => t / (R : ℝ)) (Finset.sum_congr rfl fun r _ =>
          (estimate_eq D hD ss H c hK P U hU r (eRec D ss (calL c) z) ω).symm))) ha hθ
    have hset := measure_congr_fun P (W_ae_all D hD ss H c hK P U hU)
      (fun ω w => θ < errPool D ss c z (U ω) ∧ ∀ r, a ≤ w r)
    calc P {ω | θ < errPool D ss c z (U ω) ∧ ∀ r, a ≤ Wr D ss c (U ω) r}
        = P {ω | θ < errPool D ss c z (U ω) ∧ ∀ r, a ≤ (Structure.concreteDynamics D hD ss c.1 hK).W
            ((Structure.islandFlowRun D hD ss H c hK P U hU r).particles ω)} := hset.symm
      _ ≤ _ := le_ofReal_of_real_le P _
          (hm.trans (div_le_div_of_nonneg_right
            ((muT_mean D hD ss c.1 hK (eRec D ss (calL c) z)).le.trans hπe) (mul_pos ha hθ).le))

/-- **Theorem 5, T(2)** (the statement of `thm_bridge_T2`). -/
theorem thm_bridge_T2 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type w} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (z : Finset (Fin p)) (hz : z ∈ Omega D) :
    (∀ r, Integrable (fun ω => max (1 - Wr D ss c (U ω) r) 0) P ∧
      ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P ≤ piPost D z * max (o0Z D ss z) (rhoZ D z)) ∧
    (∀ r, Integrable (fun ω => |Wr D ss c (U ω) r - 1|) P ∧
      ∫ ω, |Wr D ss c (U ω) r - 1| ∂P ≤ 2 * piPost D z * max (o0Z D ss z) (rhoZ D z)) := by
  haveI := hP
  have H := Wave4.drawBackwardHyp.{w} D hD ss
  have hK := Wave4.kernelStepHyp D hD ss c.1
  refine ⟨fun r => ?_, fun r => ?_⟩
  · obtain ⟨h1, h2⟩ := W_fun D hD ss H c hK P U hU r (fun w => max (1 - w) 0)
    have h3 := T5.T2_conclusion (Structure.concreteDynamics D hD ss c.1 hK)
      (Structure.islandFlowRun D hD ss H c hK P U hU r) ⟨z, hz⟩
    rw [pi_mass_z D hD ss hz, o0_eq D hD ss hz, rho_eq D hD ss hz] at h3
    exact ⟨h1, h2.trans_le h3⟩
  · obtain ⟨h1, h2⟩ := W_fun D hD ss H c hK P U hU r (fun w => |w - 1|)
    have h3 := T5.T2_abs (Structure.concreteDynamics D hD ss c.1 hK)
      (Structure.islandFlowRun D hD ss H c hK P U hU r) ⟨z, hz⟩
    rw [pi_mass_z D hD ss hz, o0_eq D hD ss hz, rho_eq D hD ss hz, ← mul_assoc] at h3
    exact ⟨h1, h2.trans_le h3⟩

/-- **Theorem 5, T(3)** (the statement of `thm_bridge_T3`). -/
theorem thm_bridge_T3 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type w} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (z : Finset (Fin p)) (hz : z ∈ Omega D) :
    (∀ ω, 0 ≤ Uvis D ss c z (U ω) ∧ Uvis D ss c z (U ω) ≤ 1) ∧
    (∀ ω, errPool D ss c z (U ω) ≤ nuPool D ss c z (U ω) + Uvis D ss c z (U ω)) ∧
    (Integrable (fun ω => Uvis D ss c z (U ω)) P ∧ Integrable (fun ω => nuPool D ss c z (U ω)) P ∧
      ∫ ω, Uvis D ss c z (U ω) ∂P
        ≤ (1 - ∫ ω, nuPool D ss c z (U ω) ∂P) * min 1 (((ss.B : ℝ) + 5) * rhoZ D z)) ∧
    (∀ r, Integrable (fun ω => Wr D ss c (U ω) r * nuIsland D ss c z (U ω r)) P ∧
      ∫ ω, Wr D ss c (U ω) r * nuIsland D ss c z (U ω r) ∂P ≤ deltaZ D z) := by
  haveI := hP
  have H := Wave4.drawBackwardHyp.{w} D hD ss
  have hK := Wave4.kernelStepHyp D hD ss c.1
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  have hN : (0 : ℝ) < calN c := by exact_mod_cast calN_pos c
  -- the three tests on records
  have hiF : ∀ f : TerminalRecord p (mStar p ss.B) (calL c) → ℝ, ∀ r, Integrable (fun ω =>
      (Structure.concreteDynamics D hD ss c.1 hK).estimate
        (Structure.islandFlowRun D hD ss H c hK P U hU r) f ω) P :=
    fun f r => estimate_integrable D hD ss H c hK P U hU r f
  have hUeq : ∀ ω, Uvis D ss c z (U ω) = pooled (fun r ω => (Structure.concreteDynamics D hD ss c.1 hK).estimate
      (Structure.islandFlowRun D hD ss H c hK P U hU r) (visF D ss (calL c) z) ω) ω := fun ω => by
    unfold pooled
    simp only [estimate_eq D hD ss H c hK P U hU _ (visF D ss (calL c) z) ω]
    show (∑ r, visSum D ss c z (U ω r)) / (R * calN c) = (∑ r, visSum D ss c z (U ω r) / calN c) / R
    rw [← Finset.sum_div, div_div, mul_comm (calN c : ℝ)]
  have hνeq : ∀ ω, nuPool D ss c z (U ω) = pooled (fun r ω => (Structure.concreteDynamics D hD ss c.1 hK).estimate
      (Structure.islandFlowRun D hD ss H c hK P U hU r) (visN (calL c) z) ω) ω := fun ω => by
    unfold pooled
    simp only [estimate_eq D hD ss H c hK P U hU _ (visN (calL c) z) ω]
    rfl
  have hVeq : ∀ ω, pooled (fun r ω => (Structure.concreteDynamics D hD ss c.1 hK).estimate
      (Structure.islandFlowRun D hD ss H c hK P U hU r) (visG (calL c) z) ω) ω = 1 - nuPool D ss c z (U ω) := fun ω => by
    unfold pooled nuPool
    simp only [estimate_eq D hD ss H c hK P U hU _ (visG (calL c) z) ω]
    have hs : ∀ r, ((islandTerms D ss c (U ω r)).map (visG (calL c) z)).sum / calN c =
        1 - nuIsland D ss c z (U ω r) := fun r => visit_mean_eq D ss c z (U ω r)
    simp only [hs]
    rw [Finset.sum_sub_distrib,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one, sub_div, div_self hR'.ne']
  have hpool : ∀ f : TerminalRecord p (mStar p ss.B) (calL c) → ℝ, Integrable (pooled (fun r ω =>
      (Structure.concreteDynamics D hD ss c.1 hK).estimate
        (Structure.islandFlowRun D hD ss H c hK P U hU r) f ω)) P :=
    fun f => (integrable_finsetSum _ fun r _ => hiF f r).div_const _
  have hiU : Integrable (fun ω => Uvis D ss c z (U ω)) P :=
    (hpool (visF D ss (calL c) z)).congr (ae_of_all _ fun ω => (hUeq ω).symm)
  have hiν : Integrable (fun ω => nuPool D ss c z (U ω)) P :=
    (hpool (visN (calL c) z)).congr (ae_of_all _ fun ω => (hνeq ω).symm)
  refine ⟨fun ω => Uvis_mem D hD ss c z hR (U ω), fun ω => errPool_le_nu_U D hD ss c z hR (U ω),
    ⟨hiU, hiν, ?_⟩, fun r => ?_⟩
  · have hclaim : ∀ x : Structure.State D,
        ((Structure.concreteDynamics D hD ss c.1 hK).KT x).mean (visF D ss (calL c) z) ≤
          min 1 (((ss.B : ℝ) + 5) * rhoZ D z) * ((Structure.concreteDynamics D hD ss c.1 hK).KT x).mean (visG (calL c) z) :=
      fun x => FirstVisit.KT_visit_claim_ite D hD ss hz (glL c.1) x.val
    have hb := T5.T3_pooled (Structure.concreteDynamics D hD ss c.1 hK)
      (fun r => Structure.islandFlowRun D hD ss H c hK P U hU r) hclaim
    have hc : (∫ _ : Ω', (1 : ℝ) ∂P) = 1 := by simp
    calc ∫ ω, Uvis D ss c z (U ω) ∂P
        = ∫ ω, pooled (fun r ω => (Structure.concreteDynamics D hD ss c.1 hK).estimate
            (Structure.islandFlowRun D hD ss H c hK P U hU r) (visF D ss (calL c) z) ω) ω ∂P :=
          integral_congr_ae (ae_of_all _ hUeq)
      _ ≤ _ := hb
      _ = min 1 (((ss.B : ℝ) + 5) * rhoZ D z) * ∫ ω, (1 - nuPool D ss c z (U ω)) ∂P :=
          congrArg (fun t => min 1 (((ss.B : ℝ) + 5) * rhoZ D z) * t) (integral_congr_ae (ae_of_all _ hVeq))
      _ = (1 - ∫ ω, nuPool D ss c z (U ω) ∂P) * min 1 (((ss.B : ℝ) + 5) * rhoZ D z) := by
          rw [integral_sub (integrable_const 1) hiν, hc, mul_comm]
  · obtain ⟨h1, h2⟩ := W_mul_mean D hD ss H c hK P U hU r (visN (calL c) z)
    exact ⟨h1, h2.trans_le (FirstVisit.piBar_nonvisit_le' D hD ss z c.1)⟩

end SmcBvs.T5
