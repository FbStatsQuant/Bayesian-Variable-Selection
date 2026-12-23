import SmcBvs.Thm4.Proof
import SmcBvs.Thm4.AbstractStreamCore
import SmcBvs.Thm4.Positive
import SmcBvs.Thm4.Invariance

/-!
# Theorem 4 (`thm:smc`): non-vacuity of the hypotheses (`Lean/CP1_thm4.md` §3)

The hypotheses of the nine mains of `SmcBvs/Thm4/Proof.lean` are jointly satisfiable. Each headline witness below
states the hypothesis list of one (or several) mains at fully concrete objects, and is followed by an `example` that
applies the main to the witness.

**Common objects** (namespace `SmcBvs.Thm4.NV`), as in the §3 sketch:
* `D3 : Data 3 1`, `x = (0, 1, 2)`, `y = (0, 1, 0)` (`validData_D3`); every model of `Fin 1` lies in `Ω`
  (`mem_Omega_D3`, `K = 1`).
* `ss1 : SamplerSettings 1`: `J = 1`, `blockOf = 0`, `nbr = ∅` (symmetric, loop-free), `B = 0`.
* `grid1`: `T = 1`, `ξ = (0, 1)` (written as `ξ_i = i / 1`, the case `T = 1` of `gridUnif T`); `g1 = (grid1, L = 0)`;
  `c1 = calOf g1 0` (so `N = 1`).
* `R = 1`; `Ω' = ℕ → ℝ`, `P = lam = Measure.infinitePi (fun _ => U[0,1))`; `U ω 0 = ω` (`hU`: an i.i.d. `U[0,1)`
  stream by the product structure).
* Scoring (S5): `Sc ω = Ω` (every model is scored) and `HPMhat ω = hpmPost D3` (`scoredSpec_D3`, for any calibration
  map and any streams). This deviates from the sketch's "`Sc ω` = finset of the run's `π₀`-draws": with `p = 1` every
  model is in `Ω`, so the constant choice satisfies all four fields of `ScoredSpec` without any reasoning about the
  run, and `HPMhat` is the `≻`-largest model of `Ω` by `Positive.isSuccMax_hpmPost`.
  With this choice the missing events of Part 4 are empty, so Part 4 has a second witness, `scoredSpec_draws`:
  `Sc ω` = the `π₀`-draws of the run and `HPMhat ω` = their `≻`-largest model.
* Guard (S6): `Cev = univ`, `ZhatG`, `pipG`, `ScG`, `hpmG` equal to the unguarded objects (`guardedSpec_univ`).
* Random calibration: `C` and `G` constant (independent of everything, `indep_const`).
* Part 5: `U k = U` for every `k` (`Uk`).
* Worst case: `E = Fin 2`, `π₀ = (1/2, 1/2)`, `d = 0`, identity moves, grid `ξ_i = i / T` (`wcInst`), for every
  `T ≥ 1` (for `T = 0` the class is empty since `GridSpace 0` is: `ξ 0 = 0` and `ξ (last 0) = ξ 0 = 1`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs.Thm4.NV

open SmcBvs

/-! ## 1. Data, sampler settings, calibration -/

/-- The data set `x = (0, 1, 2)`, `y = (0, 1, 0)`. -/
def D3 : Data 3 1 := ![(![0], 0), (![1], 1), (![2], 0)]

theorem validData_D3 : ValidData D3 := by
  refine ⟨le_rfl, le_rfl, fun h => ?_, fun j h => ?_⟩
  · have h01 : yraw D3 0 = yraw D3 1 := h 0 1
    have e0 : yraw D3 0 = 0 := by rfl
    have e1 : yraw D3 1 = 1 := by rfl
    rw [e0, e1] at h01
    exact zero_ne_one h01
  · have hj : j = 0 := Subsingleton.elim j 0
    subst hj
    have h01 : xcol D3 0 0 = xcol D3 0 1 := h 0 1
    have e0 : xcol D3 0 0 = 0 := by rfl
    have e1 : xcol D3 0 1 = 1 := by rfl
    rw [e0, e1] at h01
    exact zero_ne_one h01

/-- The sampler settings: one block, the empty neighbour graph, no neighbour swaps. -/
def ss1 : SamplerSettings 1 where
  J := 1
  blocks := ⟨fun _ => 0⟩
  graph :=
    { nbr := fun _ => ∅
      symm := fun j l => ⟨fun h => absurd h (Finset.notMem_empty l), fun h => absurd h (Finset.notMem_empty j)⟩
      irrefl := fun j => Finset.notMem_empty j }
  B := 0

/-- Every model of `Fin 1` lies in `Ω = Omega D3` (`K = min(1, ⌊3/2⌋) = 1`). -/
theorem mem_Omega_D3 (S : Finset (Fin 1)) : S ∈ Omega D3 := by
  have h := (Thm4.Invariance.mem_Omega_iff D3 validData_D3 ss1 S).trans
    (Thm4.RevCore.ModelSpec.mem_Omega (Thm4.Invariance.toModelSpec D3 validData_D3 ss1) S)
  have hK : Kc D3 = 1 := by
    rw [Thm4.Positive.Kc_eq D3 validData_D3]
    decide
  have hc : S.card ≤ Kc D3 := by
    rw [hK]
    exact (Finset.card_le_univ S).trans_eq (Fintype.card_fin 1)
  exact h.2 hc

/-- The uniform grid function `ξ_i = i / T`. -/
def xiUnif (T : ℕ) : Fin (T + 1) → ℝ := fun i => ((i : ℕ) : ℝ) / T

theorem xiUnif_zero (T : ℕ) : xiUnif T 0 = 0 := by
  show (((0 : Fin (T + 1)) : ℕ) : ℝ) / T = 0
  rw [Fin.val_zero, Nat.cast_zero, zero_div]

theorem xiUnif_last (T : ℕ) (hT : 1 ≤ T) : xiUnif T (Fin.last T) = 1 := by
  show (((Fin.last T : Fin (T + 1)) : ℕ) : ℝ) / T = 1
  rw [Fin.val_last]
  exact div_self (Nat.cast_ne_zero.mpr (by omega))

theorem xiUnif_strictMono (T : ℕ) (hT : 1 ≤ T) : StrictMono (xiUnif T) := by
  intro a b hab
  show ((a : ℕ) : ℝ) / T < ((b : ℕ) : ℝ) / T
  exact div_lt_div_of_pos_right (Nat.cast_lt.mpr (Fin.lt_def.mp hab)) (Nat.cast_pos.mpr (by omega))

/-- The uniform grid `ξ_i = i / T` with `T ≥ 1` stages. -/
def gridUnif (T : ℕ) (hT : 1 ≤ T) : GridSpace T :=
  ⟨xiUnif T, xiUnif_zero T, xiUnif_last T hT, xiUnif_strictMono T hT⟩

/-- The grid `ξ = (0, 1)` (`T = 1`). -/
def grid1 : GridSpace 1 := gridUnif 1 le_rfl

/-- The grid `ξ = (0, 1)` with `L = 0` burn-in rounds. -/
def g1 : GridL := ⟨1, (grid1, 0)⟩

/-- The calibration `ξ = (0, 1)`, `L = 0`, `N = 1`. -/
def c1 : Calib := calOf g1 0

/-! ## 2. The probability space and the streams -/

/-- `P = U[0,1)^{⊗ℕ}` on `Ω' = ℕ → ℝ`. -/
def lam : Measure (ℕ → ℝ) := Measure.infinitePi fun _ : ℕ => Thm4.StreamCore.uniform01

theorem isProb_lam : IsProbabilityMeasure lam := by
  show IsProbabilityMeasure (Measure.infinitePi fun _ : ℕ => Thm4.StreamCore.uniform01)
  infer_instance

/-- The identity stream `ω ↦ ω` is an i.i.d. `U[0,1)` stream under `lam`. -/
theorem iid_id : IsIIDUniformStream lam fun ω : ℕ → ℝ => ω := by
  show (∀ i : ℕ, Measurable fun ω : ℕ → ℝ => ω i) ∧ iIndepFun (fun (i : ℕ) (ω : ℕ → ℝ) => ω i) lam ∧
    ∀ i : ℕ, lam.map (fun ω : ℕ → ℝ => ω i) = volume.restrict (Set.Ico (0 : ℝ) 1)
  refine ⟨fun i => measurable_pi_apply i, ?_, fun i => ?_⟩
  · exact iIndepFun_infinitePi (P := fun _ : ℕ => Thm4.StreamCore.uniform01) (X := fun _ (x : ℝ) => x)
      (fun _ => measurable_id)
  · exact Measure.infinitePi_map_eval (fun _ : ℕ => Thm4.StreamCore.uniform01) i

/-- One island (`R = 1`) whose stream is the outcome itself. -/
def U : (ℕ → ℝ) → Fin 1 → ℕ → ℝ := fun ω _ => ω

theorem hU : ∀ r, IsIIDUniformStream lam fun ω => U ω r := fun _ => iid_id

/-- The same streams for every run of Part 5. -/
def Uk : ℕ → (ℕ → ℝ) → Fin 1 → ℕ → ℝ := fun _ => U

theorem hUk : ∀ k r, IsIIDUniformStream lam fun ω => Uk k ω r := fun _ _ => iid_id

/-- A constant (calibration, grid, …) is independent of the streams. -/
theorem indep_const {α : Type*} [MeasurableSpace α] (a : α) : IndepFun (fun _ : ℕ → ℝ => a) U lam := by
  have := isProb_lam
  exact indepFun_const_left a U

/-! ## 3. Scoring (S5) and time guard (S6) -/

/-- `Sc ω = Ω`, `HPMhat ω = hpmPost D3` is a scoring for every calibration map and all streams. -/
theorem scoredSpec_D3 {Ω' : Type*} {R : ℕ} (Cal : Ω' → Calib) (V : Ω' → Fin R → ℕ → ℝ) :
    ScoredSpec D3 ss1 Cal V (fun _ => Omega D3) (fun _ => hpmPost D3) :=
  { sub_omega := fun _ => Finset.Subset.refl (Omega D3)
    draws_mem := fun _ _ S _ => mem_Omega_D3 S
    hpm_mem := fun _ => mem_Omega_D3 (hpmPost D3)
    hpm_max := fun _ S hS hne => (Thm4.Positive.isSuccMax_hpmPost D3 validData_D3).2 S hS hne }

/-- The `π₀`-draws of the run with calibration `c1`, as a finite set of models. -/
def ScDraws (ω : ℕ → ℝ) : Finset (Finset (Fin 1)) := (islandRun D3 ss1 c1 (U ω 0)).draws.toFinset

theorem scDraws_nonempty (ω : ℕ → ℝ) : (ScDraws ω).Nonempty := by
  have h := Thm4.StreamMachine.islandRun_draws_length D3 ss1 c1 (U ω 0)
  have h1 := Thm4.Positive.one_le_Npi0 c1
  obtain ⟨S, hS⟩ := List.exists_mem_of_length_pos (l := (islandRun D3 ss1 c1 (U ω 0)).draws) (by omega)
  exact ⟨S, List.mem_toFinset.2 hS⟩

theorem exists_bestDraw (ω : ℕ → ℝ) : ∃ H ∈ ScDraws ω, ∀ S ∈ ScDraws ω, S ≠ H → modelGt D3 H S := by
  obtain ⟨H, hH, _⟩ := Thm4.PosOrderCore.existsUnique_isSuccMax (piPost D3) (ScDraws ω) (scDraws_nonempty ω)
  exact ⟨H, hH.1, hH.2⟩

/-- The `≻`-largest draw of the run. -/
def bestDraw (ω : ℕ → ℝ) : Finset (Fin 1) := Classical.choose (exists_bestDraw ω)

/-- Scoring exactly the `π₀`-draws of the run is a scoring. Unlike in `scoredSpec_D3`, the choice of
`Sc` does not exclude `S ∉ Sc ω`. -/
theorem scoredSpec_draws : ScoredSpec D3 ss1 (fun _ => c1) U ScDraws bestDraw :=
  { sub_omega := fun _ S _ => mem_Omega_D3 S
    draws_mem := fun ω r S hS => by
      obtain rfl : r = 0 := Subsingleton.elim r 0
      exact List.mem_toFinset.2 hS
    hpm_mem := fun ω => (Classical.choose_spec (exists_bestDraw ω)).1
    hpm_max := fun ω => (Classical.choose_spec (exists_bestDraw ω)).2 }

/-- The trivial guard: the guarded call always completes and delivers the uninterrupted outputs. -/
theorem guardedSpec_univ {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {Ω' : Type*}
    [MeasurableSpace Ω'] {R : ℕ} (V : Ω' → Fin R → ℕ → ℝ) (Sc : Ω' → Finset (Finset (Fin p)))
    (H : Ω' → Finset (Fin p)) :
    GuardedSpec D ss c V Sc H Set.univ (fun ω r => (islandRun D ss c (V ω r)).Zhat)
      (fun ω r j => pipHatR D ss c (V ω) r j) Sc H :=
  { meas := MeasurableSet.univ
    same := fun _ _ => ⟨fun _ => rfl, fun _ _ => rfl, rfl, rfl⟩ }

/-! ## 4. The worst-case class -/

/-- The identity kernel on `Fin 2`. -/
def idK (_t : ℕ) (x y : Fin 2) : ℝ := if x = y then 1 else 0

theorem idK_nonneg (t : ℕ) (x y : Fin 2) : 0 ≤ idK t x y := by
  show (0 : ℝ) ≤ if x = y then 1 else 0
  split_ifs <;> norm_num

theorem idK_row (t : ℕ) (x : Fin 2) : ∑ y, idK t x y = 1 := by
  rw [Fintype.sum_eq_single x (fun y hy => by
    show (if x = y then (1 : ℝ) else 0) = 0
    exact ite_eq_right (Ne.symm hy))]
  show (if x = x then (1 : ℝ) else 0) = 1
  exact ite_eq_left rfl

theorem idK_inv (f : Fin 2 → ℝ) (t : ℕ) (y : Fin 2) : ∑ x, f x * idK t x y = f y := by
  rw [Fintype.sum_eq_single y (fun x hx => by
    show f x * (if x = y then (1 : ℝ) else 0) = 0
    rw [ite_eq_right hx, mul_zero])]
  show f y * (if y = y then (1 : ℝ) else 0) = f y
  rw [ite_eq_left rfl, mul_one]

/-- The worst-case instance of the sketch (`M = 1`): `E = Fin 2`, `π₀ = (1/2, 1/2)`, `d = 0`, identity moves. -/
def wcInst {T : ℕ} (ξ : GridSpace T) : WorstCaseInstance (Fin 2) T where
  pi0 := fun _ => 1 / 2
  pi0_pos := fun _ => by norm_num
  pi0_sum := by
    rw [Fin.sum_univ_two]; norm_num
  d := fun _ => 0
  grid := ξ
  K := idK
  K_nonneg := idK_nonneg
  K_row := idK_row
  K_inv := fun t _ _ y => idK_inv _ t y

end SmcBvs.Thm4.NV


namespace SmcBvs

open SmcBvs.Thm4

/-! ## 5. Headline witnesses -/

/-- **Non-vacuity of `thm_smc_part1`, `thm_smc_part2`, `thm_smc_part3`.** Condition D for `D3`, `1 ≤ R` for
`R = 1`, `lam` is a probability measure, the island stream is i.i.d. `U[0,1)`, and `α = 1/2 ∈ (0, 1)`. (The sampler
settings and the calibration are arbitrary in these mains; the examples use `NV.ss1`, `NV.c1`.) -/
theorem thm4_nv_fixed :
    ValidData NV.D3 ∧ 1 ≤ (1 : ℕ) ∧ IsProbabilityMeasure NV.lam ∧
      (∀ r, IsIIDUniformStream NV.lam fun ω => NV.U ω r) ∧ (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1 :=
  ⟨NV.validData_D3, le_rfl, NV.isProb_lam, NV.hU, by norm_num, by norm_num⟩

example := thm_smc_part1 NV.D3 NV.validData_D3 NV.ss1 NV.c1 le_rfl NV.lam NV.isProb_lam NV.U NV.hU

example := thm_smc_part2 NV.D3 NV.validData_D3 NV.ss1 NV.c1 le_rfl NV.lam NV.isProb_lam NV.U NV.hU

example := thm_smc_part3 NV.D3 NV.validData_D3 NV.ss1 NV.c1 le_rfl NV.lam NV.isProb_lam NV.U NV.hU
  (1 / 2) (by norm_num) (by norm_num)

/-- **Non-vacuity of `thm_smc_part4`.** The hypotheses of Parts 1–3 and the scoring `Sc ω = Ω`,
`HPMhat ω = hpmPost D3` of the run with calibration `c1`. -/
theorem thm4_nv_scored :
    ValidData NV.D3 ∧ 1 ≤ (1 : ℕ) ∧ IsProbabilityMeasure NV.lam ∧
      (∀ r, IsIIDUniformStream NV.lam fun ω => NV.U ω r) ∧
      ScoredSpec NV.D3 NV.ss1 (fun _ => NV.c1) NV.U (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) :=
  ⟨NV.validData_D3, le_rfl, NV.isProb_lam, NV.hU, NV.scoredSpec_D3 _ _⟩

example := thm_smc_part4 NV.D3 NV.validData_D3 NV.ss1 NV.c1 le_rfl NV.lam NV.isProb_lam NV.U NV.hU
  (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) (NV.scoredSpec_D3 _ _)

/-- **Second witness for `thm_smc_part4`:** the scored set is the set of `π₀`-draws of the run. -/
example := thm_smc_part4 NV.D3 NV.validData_D3 NV.ss1 NV.c1 le_rfl NV.lam NV.isProb_lam NV.U NV.hU
  NV.ScDraws NV.bestDraw NV.scoredSpec_draws

/-- **Non-vacuity of `thm_smc_part5`.** Grid `g1` (`T = 1`, `ξ = (0, 1)`, `L = 0`), the same streams `U k = U`
for every run, each an i.i.d. `U[0,1)` stream, and the scoring `Sc k ω = Ω`, `HPMhat k ω = hpmPost D3` of every
run. -/
theorem thm4_nv_part5 :
    ValidData NV.D3 ∧ 1 ≤ (1 : ℕ) ∧ IsProbabilityMeasure NV.lam ∧
      (∀ k r, IsIIDUniformStream NV.lam fun ω => NV.Uk k ω r) ∧
      ∀ k, ScoredSpec NV.D3 NV.ss1 (fun _ => calOf NV.g1 k) (NV.Uk k) (fun _ => Omega NV.D3)
        (fun _ => hpmPost NV.D3) :=
  ⟨NV.validData_D3, le_rfl, NV.isProb_lam, NV.hUk, fun _ => NV.scoredSpec_D3 _ _⟩

example := thm_smc_part5 NV.D3 NV.validData_D3 NV.ss1 NV.g1 le_rfl NV.lam NV.isProb_lam NV.Uk NV.hUk
  (fun _ _ => Omega NV.D3) (fun _ _ => hpmPost NV.D3) (fun _ => NV.scoredSpec_D3 _ _)

/-- **Non-vacuity of `thm_smc_random_calib_fixedN`.** The constant calibration `C ω = c1` is measurable and
independent of the streams; scoring as in Part 4. -/
theorem thm4_nv_random_fixedN :
    ValidData NV.D3 ∧ 1 ≤ (1 : ℕ) ∧ IsProbabilityMeasure NV.lam ∧
      Measurable (fun _ : ℕ → ℝ => NV.c1) ∧
      (∀ r, IsIIDUniformStream NV.lam fun ω => NV.U ω r) ∧
      IndepFun (fun _ : ℕ → ℝ => NV.c1) NV.U NV.lam ∧
      ScoredSpec NV.D3 NV.ss1 (fun _ => NV.c1) NV.U (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) :=
  ⟨NV.validData_D3, le_rfl, NV.isProb_lam, measurable_const, NV.hU, NV.indep_const NV.c1,
    NV.scoredSpec_D3 _ _⟩

example := thm_smc_random_calib_fixedN NV.D3 NV.validData_D3 NV.ss1 le_rfl NV.lam NV.isProb_lam
  (fun _ => NV.c1) measurable_const NV.U NV.hU (NV.indep_const NV.c1)
  (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) (NV.scoredSpec_D3 _ _)

/-- **Non-vacuity of `thm_smc_random_calib_asymp`.** The constant grid `G ω = g1` is measurable and independent
of the streams `U k = U` of every run; scoring as in Part 5. -/
theorem thm4_nv_random_asymp :
    ValidData NV.D3 ∧ 1 ≤ (1 : ℕ) ∧ IsProbabilityMeasure NV.lam ∧
      Measurable (fun _ : ℕ → ℝ => NV.g1) ∧
      (∀ k r, IsIIDUniformStream NV.lam fun ω => NV.Uk k ω r) ∧
      (∀ k, IndepFun (fun _ : ℕ → ℝ => NV.g1) (NV.Uk k) NV.lam) ∧
      ∀ k, ScoredSpec NV.D3 NV.ss1 (fun _ => calOf NV.g1 k) (NV.Uk k) (fun _ => Omega NV.D3)
        (fun _ => hpmPost NV.D3) :=
  ⟨NV.validData_D3, le_rfl, NV.isProb_lam, measurable_const, NV.hUk, fun _ => NV.indep_const NV.g1,
    fun _ => NV.scoredSpec_D3 _ _⟩

example := thm_smc_random_calib_asymp NV.D3 NV.validData_D3 NV.ss1 le_rfl NV.lam NV.isProb_lam
  (fun _ => NV.g1) measurable_const NV.Uk NV.hUk (fun _ => NV.indep_const NV.g1)
  (fun _ _ => Omega NV.D3) (fun _ _ => hpmPost NV.D3) (fun _ => NV.scoredSpec_D3 _ _)

/-- **Non-vacuity of `thm_smc_guarded`.** The hypotheses of Part 4 and the guard `Cev = univ` with the delivered
outputs equal to those of the uninterrupted run. -/
theorem thm4_nv_guarded :
    ValidData NV.D3 ∧ 1 ≤ (1 : ℕ) ∧ IsProbabilityMeasure NV.lam ∧
      (∀ r, IsIIDUniformStream NV.lam fun ω => NV.U ω r) ∧
      ScoredSpec NV.D3 NV.ss1 (fun _ => NV.c1) NV.U (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) ∧
      GuardedSpec NV.D3 NV.ss1 NV.c1 NV.U (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) Set.univ
        (fun ω r => (islandRun NV.D3 NV.ss1 NV.c1 (NV.U ω r)).Zhat)
        (fun ω r j => pipHatR NV.D3 NV.ss1 NV.c1 (NV.U ω) r j)
        (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) :=
  ⟨NV.validData_D3, le_rfl, NV.isProb_lam, NV.hU, NV.scoredSpec_D3 _ _,
    NV.guardedSpec_univ _ _ _ _ _ _⟩

example := thm_smc_guarded NV.D3 NV.validData_D3 NV.ss1 NV.c1 le_rfl NV.lam NV.isProb_lam NV.U NV.hU
  (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) (NV.scoredSpec_D3 _ _) Set.univ
  (fun ω r => (islandRun NV.D3 NV.ss1 NV.c1 (NV.U ω r)).Zhat)
  (fun ω r j => pipHatR NV.D3 NV.ss1 NV.c1 (NV.U ω) r j)
  (fun _ => Omega NV.D3) (fun _ => hpmPost NV.D3) (NV.guardedSpec_univ _ _ _ _ _ _)

/-- **Non-vacuity of `thm_smc_worst_case`.** The class `WorstCaseInstance (Fin 2) T` is non-empty for every
`T ≥ 1` (`π₀ = (1/2, 1/2)`, `d = 0`, identity moves, grid `ξ_i = i / T`). (`GridSpace 0` is empty, so `T ≥ 1` is
needed.) -/
theorem thm4_nv_worst_case : ∀ T : ℕ, 1 ≤ T → Nonempty (WorstCaseInstance (Fin 2) T) :=
  fun T hT => ⟨NV.wcInst (NV.gridUnif T hT)⟩

example := thm_smc_worst_case.1 (Fin 2) 1 (NV.wcInst NV.grid1) 1 le_rfl

end SmcBvs
