import SmcBvs.Thm4.AbstractFeynmanKac
import SmcBvs.Thm4.ReversibilityCore
import SmcBvs.Thm4.Invariance
import SmcBvs.Thm4.Structure
import SmcBvs.Thm4.Part123Bridge
import SmcBvs.Thm4.Part5Bridge

/-!
# Theorem 4, glue: the kernel hypotheses and the alignment of the three Feynman–Kac layers

Paper: Lemma `A6:lem3` (`A6_thm4.tex` l.298–326) and Lemma `A6:lem4` (l.327–351).

## Contents
1. GAP-5. `kernelStepHyp` discharges `Structure.KernelStepHyp` field by field from the lemmas of
   `Invariance`; `kernelInv123` and `kernelInv5` are its projections to the two copies of the
   `KernelInvHyp` structure (`Part123Bridge` and `Part5Bridge`).
2. GAP-6. The concrete Feynman–Kac layer (`State`, `concreteModel`, `concreteGrid`, `Record`,
   `concreteDynamics`) is defined three times, in `Structure`, `Part123Bridge` and `Part5Bridge`.
   The three definitions are token-for-token the same, apart from proof terms and from the name
   qualification of the `AbstractFK` constants, so the flows agree by `rfl`
   (`flow123_eq`, `flow5_eq`).
3. Transport of runs. `castRun` transports a particle run along an equality of flows without touching
   its particle paths. `run123_of_str` and `run5_of_str` apply it to the flow equalities, so that the
   run `Structure.islandFlowRun` can be handed to `Part123Bridge` and to `Part5Bridge`. The weight
   `Dynamics.W` and the terminal estimate `Dynamics.estimate` agree along this transport.
-/

noncomputable section
open scoped BigOperators

namespace SmcBvs.Thm4.Wave4

universe u v

/-! ## 1. GAP-5: the kernel hypotheses -/

/-- Every field of `Structure.KernelStepHyp` follows from the lemmas of `Invariance`
(Lemma `A6:lem3` for the steps, rounds and the kernel `K_φ`, Lemma `A6:lem4` for the terminal
kernel and the recording). -/
theorem kernelStepHyp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) : Structure.KernelStepHyp D ss g where
  step_nonneg := fun φ ℓ x y ξ => Invariance.stepProb_nonneg D hD ss φ ℓ x y ξ
  step_support := fun φ ℓ x y ξ hy =>
    Invariance.stepProb_eq_zero_of_not_mem D hD ss φ ℓ x.property hy ξ
  ordinary_total := fun φ ℓ x ξ hℓ => by
    have hrev : Invariance.toRevLabel ℓ ≠ RevCore.StepLabel.indep := by
      cases ℓ with
      | gibbs j => simp [Invariance.toRevLabel]
      | unifSwap => simp [Invariance.toRevLabel]
      | nbrSwap b => simp [Invariance.toRevLabel]
      | indep => exact absurd rfl hℓ
    have hsum : ∑ y, stepProb D ss φ ℓ x.val y ξ =
        ∑ y, (Invariance.toModelSpec D hD ss).stepKer φ (Invariance.toRevLabel ℓ) x.val y :=
      Finset.sum_congr rfl fun y _ => Invariance.stepProb_eq_stepKer D hD ss φ ℓ hrev x.val y ξ
    exact hsum.trans
      (((Invariance.toModelSpec D hD ss).stepKer_rev φ (Invariance.toRevLabel ℓ)).sum_univ x.val)
  independence_total := fun φ x => by
    calc ∑ ξ, ∑ y, stepProb D ss φ SmcBvs.StepLabel.indep x.val y ξ
        = ∑ y, ∑ ξ, stepProb D ss φ SmcBvs.StepLabel.indep x.val y ξ := Finset.sum_comm
      _ = ∑ y, (Invariance.toModelSpec D hD ss).stepKer φ RevCore.StepLabel.indep x.val y :=
          Finset.sum_congr rfl fun y _ => Invariance.sum_stepProb_indep D hD ss φ x.val y
      _ = 1 := ((Invariance.toModelSpec D hD ss).stepKer_rev φ RevCore.StepLabel.indep).sum_univ x.val
  round_nonneg := fun φ x ρ => Invariance.Rker_nonneg D hD ss φ x ρ
  round_total := fun φ x => Invariance.Rker_sum_eq_one D hD ss φ x.val
  support := fun φ x y hy => Invariance.Kker_eq_zero_of_not_mem D hD ss φ x.property hy
  nonneg := fun φ x y => Invariance.Kker_nonneg D hD ss φ x.val y.val
  total := fun φ x => Invariance.Kker_sum_Omega_eq_one D hD ss φ x.property
  invariant := fun φ y => Invariance.Kker_qPhi_invariant D hD ss φ y.val
  terminal_nonneg := fun x ρ => Invariance.KTker_nonneg D hD ss (glL g) x.val ρ
  terminal_total := fun x => Invariance.KTker_sum_eq_one D hD ss (glL g) x.val
  recording_mean := fun j => Invariance.piBar_hRec_eq_pipPost D hD ss g j
  recording_bounds := fun j ρ => Invariance.hRec_mem_Icc D hD ss (glL g) j ρ

/-- The hypothesis of `Part123Bridge`: the eight fields of `Structure.KernelStepHyp` that concern
the round kernel `K_φ` and the terminal kernel. -/
theorem kernelInv123 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) : Part123Bridge.KernelInvHyp D ss g := by
  have h := kernelStepHyp D hD ss g
  exact ⟨h.support, h.nonneg, h.total, h.invariant, h.terminal_nonneg, h.terminal_total,
    h.recording_mean, h.recording_bounds⟩

/-- The hypothesis of `Part5Bridge` (the same eight fields as `kernelInv123`). -/
theorem kernelInv5 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) : Part5Bridge.KernelInvHyp D ss g := by
  have h := kernelStepHyp D hD ss g
  exact ⟨h.support, h.nonneg, h.total, h.invariant, h.terminal_nonneg, h.terminal_total,
    h.recording_mean, h.recording_bounds⟩

/-! ## 2. GAP-6: the three concrete flows agree -/

/-- The flow of `Part123Bridge.concreteDynamics` is the flow of `Structure.concreteDynamics`.
The two constants have the same data (`State`, `concreteModel`, `concreteGrid`, `Record` and the
kernels `K`, `KT` of `concreteDynamics` are token-for-token the same, only proof terms differ). -/
theorem flow123_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (h1 : Part123Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g) :
    (Part123Bridge.concreteDynamics D hD ss g h1).flow =
      (Structure.concreteDynamics D hD ss g h2).flow := rfl

/-- The flow of `Part5Bridge.concreteDynamics` is the flow of `Structure.concreteDynamics`. -/
theorem flow5_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (h1 : Part5Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g) :
    (Part5Bridge.concreteDynamics D hD ss g h1).flow =
      (Structure.concreteDynamics D hD ss g h2).flow := rfl

/-- The evidence functional `Dynamics.W` of `Part123Bridge` and of `Structure` agree on every
particle population. -/
theorem W123_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (h1 : Part123Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g) {N : ℕ}
    (X : AbstractFK.Flow.Population (fun _ => Structure.State D ⊕ Structure.Record ss g) N) :
    (Part123Bridge.concreteDynamics D hD ss g h1).W X =
      (Structure.concreteDynamics D hD ss g h2).W X := rfl

/-- The evidence functional `Dynamics.W` of `Part5Bridge` and of `Structure` agree on every
particle population. -/
theorem W5_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (h1 : Part5Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g) {N : ℕ}
    (X : AbstractFK.Flow.Population (fun _ => Structure.State D ⊕ Structure.Record ss g) N) :
    (Part5Bridge.concreteDynamics D hD ss g h1).W X =
      (Structure.concreteDynamics D hD ss g h2).W X := rfl

/-! ## 3. Transport of runs along an equality of flows -/

/-- Transport of a particle run along an equality of flows. -/
def castRun {S : ℕ → Type u} [∀ t, Fintype (S t)] {F₁ F₂ : AbstractFK.Flow S} (h : F₁ = F₂)
    {N T : ℕ} {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    (I : F₁.Run N T Ω P) : F₂.Run N T Ω P :=
  Eq.rec (motive := fun F _ => F.Run N T Ω P) I h

/-- Transport does not change the particle paths. -/
theorem castRun_particles {S : ℕ → Type u} [∀ t, Fintype (S t)] {F₁ F₂ : AbstractFK.Flow S}
    (h : F₁ = F₂) {N T : ℕ} {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    (I : F₁.Run N T Ω P) : (castRun h I).particles = I.particles := by
  subst h
  rfl

/-- A run of the `Structure` dynamics is a run of the `Part123Bridge` dynamics. -/
def run123_of_str {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (h1 : Part123Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g) {N T : ℕ}
    {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N T Ω P) :
    (Part123Bridge.concreteDynamics D hD ss g h1).flow.Run N T Ω P :=
  castRun (flow123_eq D hD ss g h1 h2).symm I

/-- A run of the `Structure` dynamics is a run of the `Part5Bridge` dynamics. -/
def run5_of_str {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    (h1 : Part5Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g) {N T : ℕ}
    {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N T Ω P) :
    (Part5Bridge.concreteDynamics D hD ss g h1).flow.Run N T Ω P :=
  castRun (flow5_eq D hD ss g h1 h2).symm I

/-- `(run123_of_str I).particles = I.particles`. -/
theorem run123_of_str_particles {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (g : GridL) (h1 : Part123Bridge.KernelInvHyp D ss g)
    (h2 : Structure.KernelStepHyp D ss g) {N T : ℕ} {Ω : Type v} [MeasurableSpace Ω]
    {P : MeasureTheory.Measure Ω} (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N T Ω P) :
    (run123_of_str D hD ss g h1 h2 I).particles = I.particles :=
  castRun_particles (flow123_eq D hD ss g h1 h2).symm I

/-- `(run5_of_str I).particles = I.particles`. -/
theorem run5_of_str_particles {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (g : GridL) (h1 : Part5Bridge.KernelInvHyp D ss g)
    (h2 : Structure.KernelStepHyp D ss g) {N T : ℕ} {Ω : Type v} [MeasurableSpace Ω]
    {P : MeasureTheory.Measure Ω} (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N T Ω P) :
    (run5_of_str D hD ss g h1 h2 I).particles = I.particles :=
  castRun_particles (flow5_eq D hD ss g h1 h2).symm I

/-- The evidence of the transported run is the evidence of the original run:
this is the form needed for `Part123Bridge.ConcreteRunHyp.evidence`, after
`Structure.islandFlowRun_evidence`. -/
theorem W123_run_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (h1 : Part123Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g)
    {N : ℕ} {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N (glT g) Ω P) (ω : Ω) :
    (Part123Bridge.concreteDynamics D hD ss g h1).W ((run123_of_str D hD ss g h1 h2 I).particles ω) =
      (Structure.concreteDynamics D hD ss g h2).W (I.particles ω) := by
  calc (Part123Bridge.concreteDynamics D hD ss g h1).W
        ((run123_of_str D hD ss g h1 h2 I).particles ω)
      = (Part123Bridge.concreteDynamics D hD ss g h1).W (I.particles ω) := by
        rw [run123_of_str_particles D hD ss g h1 h2 I]
    _ = (Structure.concreteDynamics D hD ss g h2).W (I.particles ω) :=
        W123_eq D hD ss g h1 h2 (I.particles ω)

/-- The evidence of the transported run is the evidence of the original run
(`Part5Bridge` form, `hW` of `Part5Bridge.part5d_of_runs`). -/
theorem W5_run_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (h1 : Part5Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g)
    {N : ℕ} {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N (glT g) Ω P) (ω : Ω) :
    (Part5Bridge.concreteDynamics D hD ss g h1).W ((run5_of_str D hD ss g h1 h2 I).particles ω) =
      (Structure.concreteDynamics D hD ss g h2).W (I.particles ω) := by
  calc (Part5Bridge.concreteDynamics D hD ss g h1).W
        ((run5_of_str D hD ss g h1 h2 I).particles ω)
      = (Part5Bridge.concreteDynamics D hD ss g h1).W (I.particles ω) := by
        rw [run5_of_str_particles D hD ss g h1 h2 I]
    _ = (Structure.concreteDynamics D hD ss g h2).W (I.particles ω) :=
        W5_eq D hD ss g h1 h2 (I.particles ω)

/-- The terminal estimate of the transported run is the terminal estimate of the original run:
this is the form needed for `Part123Bridge.ConcreteRunHyp.inclusion`, after
`Structure.islandFlowRun_estimate`. -/
theorem estimate123_run_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (h1 : Part123Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g)
    {N : ℕ} {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    [MeasureTheory.IsProbabilityMeasure P]
    (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N (glT g) Ω P)
    (h : Structure.Record ss g → ℝ) (ω : Ω) :
    (Part123Bridge.concreteDynamics D hD ss g h1).estimate (run123_of_str D hD ss g h1 h2 I) h ω =
      (Structure.concreteDynamics D hD ss g h2).estimate I h ω :=
  by
    first
      | exact congrArg (fun X : Ω → AbstractFK.Flow.Population
          (fun _ => Structure.State D ⊕ Structure.Record ss g) N =>
          AbstractFK.empirical (X ω (glT g)) (AbstractFK.terminalTest h))
          (run123_of_str_particles D hD ss g h1 h2 I)
      | (unfold AbstractFK.Dynamics.estimate
         rw [run123_of_str_particles D hD ss g h1 h2 I])

/-- The terminal estimate of the transported run is the terminal estimate of the original run
(`Part5Bridge` form). -/
theorem estimate5_run_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (h1 : Part5Bridge.KernelInvHyp D ss g) (h2 : Structure.KernelStepHyp D ss g)
    {N : ℕ} {Ω : Type v} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω}
    [MeasureTheory.IsProbabilityMeasure P]
    (I : (Structure.concreteDynamics D hD ss g h2).flow.Run N (glT g) Ω P)
    (h : Structure.Record ss g → ℝ) (ω : Ω) :
    (Part5Bridge.concreteDynamics D hD ss g h1).estimate (run5_of_str D hD ss g h1 h2 I) h ω =
      (Structure.concreteDynamics D hD ss g h2).estimate I h ω :=
  by
    first
      | exact congrArg (fun X : Ω → AbstractFK.Flow.Population
          (fun _ => Structure.State D ⊕ Structure.Record ss g) N =>
          AbstractFK.empirical (X ω (glT g)) (AbstractFK.terminalTest h))
          (run5_of_str_particles D hD ss g h1 h2 I)
      | (unfold AbstractFK.Dynamics.estimate
         rw [run5_of_str_particles D hD ss g h1 h2 I])

/-- The run of island `r` at calibration `calOf g k`, in the shape that `Part5Bridge.part5d_of_runs`
expects (`N = k + 1` particles, horizon `glT g`). The numbers `calN (calOf g k)` and
`calT (calOf g k)` reduce to `k + 1` and `glT g`, and `(calOf g k).1` reduces to `g`. -/
def run5_of_island {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (k : ℕ) (h1 : Part5Bridge.KernelInvHyp D ss g)
    (h2 : Structure.KernelStepHyp D ss g) {Ω : Type v} [MeasurableSpace Ω]
    {P : MeasureTheory.Measure Ω}
    (I : (Structure.concreteDynamics D hD ss (calOf g k).1 h2).flow.Run (calN (calOf g k))
      (calT (calOf g k)) Ω P) :
    (Part5Bridge.concreteDynamics D hD ss g h1).flow.Run (k + 1) (glT g) Ω P :=
  run5_of_str D hD ss g h1 h2 I

/-- `(run5_of_island I).particles = I.particles`. -/
theorem run5_of_island_particles {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (g : GridL) (k : ℕ) (h1 : Part5Bridge.KernelInvHyp D ss g)
    (h2 : Structure.KernelStepHyp D ss g) {Ω : Type v} [MeasurableSpace Ω]
    {P : MeasureTheory.Measure Ω}
    (I : (Structure.concreteDynamics D hD ss (calOf g k).1 h2).flow.Run (calN (calOf g k))
      (calT (calOf g k)) Ω P) :
    (run5_of_island D hD ss g k h1 h2 I).particles = I.particles :=
  run5_of_str_particles D hD ss g h1 h2 I

end SmcBvs.Thm4.Wave4
