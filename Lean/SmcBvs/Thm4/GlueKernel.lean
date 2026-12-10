import SmcBvs.Thm4.AbstractFeynmanKac
import SmcBvs.Thm4.ReversibilityCore
import SmcBvs.Thm4.Invariance
import SmcBvs.Thm4.Structure
import SmcBvs.Thm4.Part123Bridge
import SmcBvs.Thm4.Part5Bridge

/-!
# Theorem 4, glue: the kernel hypotheses

Paper: Lemma `A6:lem3` (`A6_thm4.tex` l.298–326) and Lemma `A6:lem4` (l.327–351).

GAP-5. `kernelStepHyp` discharges `Structure.KernelStepHyp` field by field from the lemmas of
`Invariance`. The concrete Feynman–Kac layer (`State`, `concreteModel`, `concreteGrid`, `Record`,
`concreteDynamics`) is defined once, in `Structure`; `Part123Bridge` and `Part5Bridge` use it.
-/

noncomputable section
open scoped BigOperators

namespace SmcBvs.Thm4.Wave4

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

end SmcBvs.Thm4.Wave4
