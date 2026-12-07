import SmcBvs.ThmS.FD.Chi

/-!
# Theorem FD: the good event `𝒢_n` (W1, skeleton)

`THM2.md` §4 Part C, "The good event", in the frame of `ThmS/FD/Frame.lean` (`e_c = Cε`, `P_T` on `ℝⁿ`):
* (G1) `|‖e_c‖² − N| ≤ 3√(N log n)`;
* (G2) `‖P_T e_c‖² ≤ C_A (m♯ + s₀) log n` for every `T` with `1 ≤ |T| ≤ m♯ + s₀`;
* (G3) `χ²_J ≤ τ_{|J|}` for every `J ⊆ [p] \ S₀` with `1 ≤ |J| ≤ m♯`;
* (G4) `N_S ≤ C_* log n` for every underfitting `S` (`S₀ ⊄ S`) with `|S| ≤ m♯` and `|S \ S₀| ≤ j₀`.
Probabilities: `GoodG12.lean` (G1, G2), `GoodG34.lean` (G3, G4), `Good.lean` (Lemma C.3).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- (G1) `|‖e_c‖² − N| ≤ 3√(N log n)`. -/
def G1 (n : ℕ) (ε : Fin n → ℝ) : Prop :=
  |sq (eC ε) - ((n : ℝ) - 1)| ≤ 3 * Real.sqrt (((n : ℝ) - 1) * Real.log n)

/-- (G2) `‖P_T e_c‖² ≤ C_A (m♯ + s₀) log n` for `1 ≤ |T| ≤ m♯ + s₀`. -/
def G2 (s0 : ℕ) (A : ℝ) (X : Fin n → Fin p → ℝ) (ε : Fin n → ℝ) : Prop :=
  ∀ T : Finset (Fin p), 1 ≤ T.card → T.card ≤ msharp n p s0 + s0 →
    sq (PT X T *ᵥ eC ε) ≤ CAF A * ((msharp n p s0 : ℝ) + s0) * Real.log n

/-- (G3) `χ²_J ≤ τ_{|J|}` for `J ∩ S₀ = ∅`, `1 ≤ |J| ≤ m♯`. -/
def G3 (s0 : ℕ) (A : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Prop :=
  ∀ J : Finset (Fin p), Disjoint J (suppF β) → 1 ≤ J.card → J.card ≤ msharp n p s0 →
    chiJ X β ε J ≤ tauJ A n J.card

/-- (G4) `N_S ≤ C_* log n` for underfitting `S` with `|S| ≤ m♯`, `|J'(S)| ≤ j₀`. -/
def G4 (s0 : ℕ) (A : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Prop :=
  ∀ S : Finset (Fin p), ¬ suppF β ⊆ S → S.card ≤ msharp n p s0 → (S \ suppF β).card ≤ j0sel A s0 →
    NS X β ε S ≤ Cstar s0 A * Real.log n

/-- **The good event `𝒢_n`** = (G1) ∩ (G2) ∩ (G3) ∩ (G4). -/
structure Good (s0 : ℕ) (A : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Prop where
  g1 : G1 n ε
  g2 : G2 s0 A X ε
  g3 : G3 s0 A X β ε
  g4 : G4 s0 A X β ε

/-- `𝒢_n` is a measurable set of noise vectors (finitely many closed conditions on `ε`). -/
theorem measurableSet_good (s0 : ℕ) (A : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    MeasurableSet {ε : Fin n → ℝ | Good s0 A X β ε} := by
  have hE : Continuous fun ε : Fin n → ℝ => eC ε := by
    refine continuous_pi fun i => ?_
    simp only [eC]
    exact (continuous_apply i).sub ((continuous_finsetSum _ fun k _ => continuous_apply k).div_const _)
  have hC : ∀ M : Matrix (Fin n) (Fin n) ℝ, Continuous fun ε : Fin n → ℝ => sq (M *ᵥ eC ε) := by
    intro M
    have h1 : Continuous fun ε : Fin n → ℝ => M *ᵥ eC ε := continuous_const.matrix_mulVec hE
    exact h1.dotProduct h1
  have hM : ∀ M : Matrix (Fin n) (Fin n) ℝ, Measurable fun ε : Fin n → ℝ => sq (M *ᵥ eC ε) :=
    fun M => (hC M).measurable
  have h1 : Continuous fun ε : Fin n → ℝ => sq (eC ε) := by
    simpa using hC 1
  have hset : {ε : Fin n → ℝ | Good s0 A X β ε} =
      {ε | G1 n ε ∧ G2 s0 A X ε ∧ G3 s0 A X β ε ∧ G4 s0 A X β ε} := by
    ext ε
    exact ⟨fun h => ⟨h.1, h.2, h.3, h.4⟩, fun h => ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩⟩
  rw [hset, measurableSet_setOfPred]
  refine Measurable.and ?_ (Measurable.and ?_ (Measurable.and ?_ ?_))
  · unfold G1
    exact measurableSet_setOfPred.mp
      (measurableSet_le ((h1.sub continuous_const).abs.measurable) measurable_const)
  · unfold G2
    refine Measurable.forall fun T => Measurable.imp measurable_const (Measurable.imp measurable_const ?_)
    exact measurableSet_setOfPred.mp (measurableSet_le (hM _) measurable_const)
  · unfold G3
    refine Measurable.forall fun J => Measurable.imp measurable_const
      (Measurable.imp measurable_const (Measurable.imp measurable_const ?_))
    unfold chiJ
    exact measurableSet_setOfPred.mp (measurableSet_le (hM _) measurable_const)
  · unfold G4
    refine Measurable.forall fun S => Measurable.imp measurable_const
      (Measurable.imp measurable_const (Measurable.imp measurable_const ?_))
    unfold NS
    exact measurableSet_setOfPred.mp (measurableSet_le (hM _) measurable_const)

end TS
end SmcBvs
