import SmcBvs.Thm4.Structure
import SmcBvs.Thm4.StreamMachine
import SmcBvs.Thm4.Part123Bridge
import SmcBvs.Thm4.Part5Bridge
import SmcBvs.Thm4.GlueBackward
import SmcBvs.Thm4.GlueKernel

/-!
# Theorem 4, glue GAP-7: the concrete island runs (Lemma `A6:lem2`)

Paper: Lemma `A6:lem2` (`A6_thm4.tex` l.259–295) and the identities `A6:e-W` (l.360).

`Structure.islandFlowRun` is Lemma 2: the island sampler, read through the populations it
observes, is a run of the abstract Feynman–Kac flow of `Structure.concreteDynamics`. The evidence
of that run is the island evidence ratio `Wr` on every stream with entries in `[0, 1)`
(`Structure.islandFlowRun_evidence`), and its terminal estimate is the island inclusion estimate
`pipHatR` (`Structure.islandFlowRun_estimate`).

This file hands that run to the two consumers:
* `concreteRunHyp` fills `Part123Bridge.ConcreteRunHyp` (Parts 1–3 and the rate of Part 5(a));
* `runs5`, `runs5_W`, `runs5_E` give the runs and the a.e. agreements consumed by
  `Part5Bridge.part5d_of_runs` (Part 5(d)).

The three copies of the concrete flow are identified along `flow123_eq` and `flow5_eq`
(GAP-6, `GlueKernel`); the runs are transported with `run123_of_str` and `run5_of_str`, which do
not change the particle paths. The evidence `Dynamics.W` of two dynamics with the same flow and the
same constant `M` agree (`dynW_eq_of_flow_eq`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory

namespace SmcBvs.Thm4.Wave4

/-! ## Evidence along an equality of flows -/

/-- Two dynamics with the same flow and the same constant `M` have the same evidence functional
`W = M · z_T`. -/
theorem dynW_eq_of_flow_eq {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {F₁ F₂ : AbstractFK.Model E} {G₁ G₂ : AbstractFK.Grid T}
    (A₁ : AbstractFK.Dynamics E Pterm F₁ G₁) (A₂ : AbstractFK.Dynamics E Pterm F₂ G₂)
    (hM : F₁.M = F₂.M) (hflow : A₁.flow = A₂.flow) {N : ℕ}
    (X : AbstractFK.Flow.Population (fun _ => E ⊕ Pterm) N) :
    A₁.W X = A₂.W X := by
  unfold AbstractFK.Dynamics.W
  rw [hM, hflow]

/-- The constant `M` of the `Part123Bridge` model is that of the `Structure` model (both are `M_n`). -/
theorem model123_M_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (Part123Bridge.concreteModel D hD ss).M = (Structure.concreteModel D hD ss).M :=
  (Part123Bridge.concrete_M D hD ss).trans (Structure.concrete_M D hD ss).symm

/-- The constant `M` of the `Part5Bridge` model is that of the `Structure` model (both are `M_n`). -/
theorem model5_M_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (Part5Bridge.concreteModel D hD ss).M = (Structure.concreteModel D hD ss).M :=
  (Part5Bridge.concrete_M D hD ss).trans (Structure.concrete_M D hD ss).symm

/-! ## Parts 1–3 and the rate of Part 5(a) -/

/-- The run of island `r` (Lemma 2), as a run of the `Part123Bridge` dynamics. -/
def run123 {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R) :
    (Part123Bridge.concreteDynamics D hD ss c.1 (kernelInv123 D hD ss c.1)).flow.Run
      (calN c) (calT c) Ω' P :=
  run123_of_str D hD ss c.1 (kernelInv123 D hD ss c.1) (kernelStepHyp D hD ss c.1)
    (Structure.islandFlowRun D hD ss (drawBackwardHyp D hD ss) c (kernelStepHyp D hD ss c.1)
      P U hU r)

/-- The transported run has the particle paths of `Structure.islandFlowRun`. -/
theorem run123_particles {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (c : Calib) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) (r : Fin R) :
    (run123 D hD ss c P hP U hU r).particles =
      (Structure.islandFlowRun D hD ss (drawBackwardHyp D hD ss) c (kernelStepHyp D hD ss c.1)
        P U hU r).particles :=
  run123_of_str_particles D hD ss c.1 (kernelInv123 D hD ss c.1) (kernelStepHyp D hD ss c.1) _

/-- **GAP-7 (Parts 1–3).** Lemma 2 on the supplied space: the island runs of the calibrated
sampler, with evidence `Wr` on streams in `[0, 1)` and terminal estimate `pipHatR`. -/
def concreteRunHyp {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    Part123Bridge.ConcreteRunHyp D hD ss c P U (kernelInv123 D hD ss c.1) where
  run := run123 D hD ss c P hP U hU
  evidence r ω hω := by
    rw [run123_particles D hD ss c P hP U hU r,
      dynW_eq_of_flow_eq _ _ (model123_M_eq D hD ss)
        (flow123_eq D hD ss c.1 (kernelInv123 D hD ss c.1) (kernelStepHyp D hD ss c.1))]
    exact Structure.islandFlowRun_evidence D hD ss (drawBackwardHyp D hD ss) c
      (kernelStepHyp D hD ss c.1) P U hU r ω hω
  inclusion r j ω _ := by
    unfold AbstractFK.Dynamics.estimate
    rw [run123_particles D hD ss c P hP U hU r]
    exact Structure.islandFlowRun_estimate D hD ss (drawBackwardHyp D hD ss) c
      (kernelStepHyp D hD ss c.1) P U hU r j ω
  measurable_evidence := StreamMachine.measurable_evidence_section D ss c

/-! ## Part 5(d) -/

/-- **GAP-7 (Part 5).** The run of island `r` with `N = k + 1` particles at the grid and burn-in
`g`, as a run of the `Part5Bridge` dynamics (`calN (calOf g k) = k + 1`, `calT (calOf g k) = glT g`,
`(calOf g k).1 = g`, all by reduction). -/
def runs5 {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r)
    (r : Fin R) (k : ℕ) :
    (Part5Bridge.concreteDynamics D hD ss g (kernelInv5 D hD ss g)).flow.Run (k + 1) (glT g) Ω' P :=
  run5_of_str D hD ss g (kernelInv5 D hD ss g) (kernelStepHyp D hD ss g)
    (Structure.islandFlowRun D hD ss (drawBackwardHyp D hD ss) (calOf g k) (kernelStepHyp D hD ss g)
      P (U k) (hU k) r)

/-- The transported run has the particle paths of `Structure.islandFlowRun`. -/
theorem runs5_particles {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r)
    (r : Fin R) (k : ℕ) :
    (runs5 D hD ss g P hP U hU r k).particles =
      (Structure.islandFlowRun D hD ss (drawBackwardHyp D hD ss) (calOf g k)
        (kernelStepHyp D hD ss g) P (U k) (hU k) r).particles :=
  run5_of_str_particles D hD ss g (kernelInv5 D hD ss g) (kernelStepHyp D hD ss g) _

/-- **GAP-7, `A6:e-W`.** The evidence of the run is the island evidence ratio, almost surely. -/
theorem runs5_W {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) :
    ∀ r k, ∀ᵐ ω ∂P, (Part5Bridge.concreteDynamics D hD ss g (kernelInv5 D hD ss g)).W
      ((runs5 D hD ss g P hP U hU r k).particles ω) = Wr D ss (calOf g k) (U k ω) r := by
  intro r k
  filter_upwards [StreamMachine.ae_streamInUnit P (U k) (hU k)] with ω hω
  rw [runs5_particles D hD ss g P hP U hU r k]
  refine (dynW_eq_of_flow_eq _ _ (model5_M_eq D hD ss)
    (flow5_eq D hD ss g (kernelInv5 D hD ss g) (kernelStepHyp D hD ss g)) _).trans ?_
  exact Structure.islandFlowRun_evidence D hD ss (drawBackwardHyp D hD ss) (calOf g k)
    (kernelStepHyp D hD ss g) P (U k) (hU k) r ω hω

/-- **GAP-7.** The terminal empirical mean of the run is the island inclusion estimate (on every
outcome, hence almost surely). -/
theorem runs5_E {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (g : GridL)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : ℕ → Ω' → Fin R → ℕ → ℝ) (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) :
    ∀ r k j, ∀ᵐ ω ∂P, AbstractFK.empirical ((runs5 D hD ss g P hP U hU r k).particles ω (glT g))
      (AbstractFK.terminalTest (E := Part5Bridge.State D) (hRec D ss (glL g) j)) =
        pipHatR D ss (calOf g k) (U k ω) r j := by
  intro r k j
  refine ae_of_all P fun ω => ?_
  rw [runs5_particles D hD ss g P hP U hU r k]
  exact Structure.islandFlowRun_estimate D hD ss (drawBackwardHyp D hD ss) (calOf g k)
    (kernelStepHyp D hD ss g) P (U k) (hU k) r j ω

end SmcBvs.Thm4.Wave4
