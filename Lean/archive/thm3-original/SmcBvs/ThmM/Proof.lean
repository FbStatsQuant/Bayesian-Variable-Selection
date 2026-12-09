import SmcBvs.ThmM.Statement
import SmcBvs.ThmM.PopM0
import SmcBvs.ThmM.PartII
import SmcBvs.ThmM.PartI
import SmcBvs.ThmM.PartIII

/-!
# Proof of Theorem 3 (`thm_mis`)

The statement of `SmcBvs.thm_mis` is moved here, header byte-identical to the HQ-signed CP1
(`lean/thm3 @ 3ca0a822`, `main @ b7d9fef5`), from `ThmM/Statement.lean` (a Lean theorem is proved in
the file that states it; name, namespace, binders, and type are unchanged).

* (0) `ThmM.lemma_M0_e_of_A8a` (Lemma `A3:M0`(e): unique log-score maximiser & identifiability);
* (1) `Ω₀ = ThmM.Omega0` (Lemma `A3:F2`): eventual non-exceptionality (`PartII`),
  **(i)** `ThmM.thm_mis_partI_of_partII` (`PartI`), **(ii)** `ThmM.thm_mis_partII` (`PartII`);
* (2) `Ω⋆ = ThmM.OmegaStar = Ω₀ ∩ Ω₁` (`PartIII`): all of (1) inherited from `Ω₀` together with
  **(iii)** `ThmM.thm_mis_partIII` (`PartIII`).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-- **Theorem 3 (`thm:mis`).** Assume A8(a). Then
(0) `f₀` (built from `(α_𝒞, β^𝒞, σ_𝒞²)`) is the unique maximiser of the expected Gaussian log score, and is identified;
(1) on one measurable event `Ω₀` with `P Ω₀ = 1`, chosen before `ε`: eventually every data set has a defined
posterior, and **(i)** `Π{d_H(f, f₀) > ε ∣ D_n^𝒞} → 0` for every `ε > 0`, **(ii)** `Π(S ⊇ S₀^𝒞 ∣ D_n^𝒞) → 1`;
(2) if in addition A8(b) holds, on one measurable event `Ω⋆` with `P Ω⋆ = 1` the conclusions of (1) hold together
with **(iii)** `Π(S₀^𝒞 ∣ D_n^𝒞) → 1`, and for all large `n`, `MPM = S₀^𝒞` and `S₀^𝒞` is the unique highest-probability
model (so `HPM = S₀^𝒞` under any tie rule). `S₀^𝒞 = ∅` is covered. -/
theorem thm_mis (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q) ∧
    (∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0,
      (∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω)) ∧
      (∀ ε : ℝ, 0 < ε →
        Filter.Tendsto
          (fun n : ℕ => postProb (prefixData Z n ω)
            (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v))
          Filter.atTop (nhds 0)) ∧
      Filter.Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
        Filter.atTop (nhds 1)) ∧
    (FixedCandA8b Q →
      ∃ Ωstar : Set Ω, MeasurableSet Ωstar ∧ P Ωstar = 1 ∧ ∀ ω ∈ Ωstar,
        (∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω)) ∧
        (∀ ε : ℝ, 0 < ε →
          Filter.Tendsto
            (fun n : ℕ => postProb (prefixData Z n ω)
              (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v))
            Filter.atTop (nhds 0)) ∧
        Filter.Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
          Filter.atTop (nhds 1) ∧
        Filter.Tendsto (fun n : ℕ => postModel (prefixData Z n ω) (S0C Q)) Filter.atTop (nhds 1) ∧
        (∀ᶠ n : ℕ in Filter.atTop,
          mpm (prefixData Z n ω) = S0C Q ∧
          ∀ S : Finset (Fin k), IsHPM (prefixData Z n ω) S ↔ S = S0C Q)) := by
  refine ⟨ThmM.lemma_M0_e_of_A8a k Q P Z hA8a, ?_, ?_⟩
  · refine ⟨ThmM.Omega0 Q P Z hA8a, ThmM.measurableSet_Omega0 Q P Z hA8a,
      ThmM.measure_Omega0 Q P Z hA8a, fun ω hω => ?_⟩
    have hII := ThmM.thm_mis_partII Q P Z hA8a hω
    exact ⟨ThmM.eventually_not_exceptional_of_mem_Omega0 Q P Z hA8a hω,
      ThmM.thm_mis_partI_of_partII Q P Z hA8a hω hII, hII⟩
  · intro hA8b
    refine ⟨ThmM.OmegaStar Q P Z hA8a hA8b, ThmM.measurableSet_OmegaStar Q P Z hA8a hA8b,
      ThmM.measure_OmegaStar Q P Z hA8a hA8b, fun ω hω => ?_⟩
    have hω0 : ω ∈ ThmM.Omega0 Q P Z hA8a := hω.1
    have hII := ThmM.thm_mis_partII Q P Z hA8a hω0
    have hIII := ThmM.thm_mis_partIII Q P Z hA8a hA8b hω
    exact ⟨ThmM.eventually_not_exceptional_of_mem_Omega0 Q P Z hA8a hω0,
      ThmM.thm_mis_partI_of_partII Q P Z hA8a hω0 hII, hII, hIII.1, hIII.2⟩

end SmcBvs
