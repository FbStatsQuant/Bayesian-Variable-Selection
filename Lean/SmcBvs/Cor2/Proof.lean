import SmcBvs.Cor2.Statement
import SmcBvs.Cor2.LemmaR
import SmcBvs.ThmD.Proof
import SmcBvs.ThmS.Proof

/-!
# Corollary 2 (`cor:many`): unconditional assembly (W3-Proof)

Paper: `Manuscript/jrssb_draft/appendix/A1_thm1.tex` (`A1:sec:cor`, item 3) and `appendix/A3_thm3.tex`
(`A3:sec-cor2i`, `A3:sec-cor2ii`).

Theorems 1 and 2 (`thm_th_dist`, `thm_th_dist_window`, `thm_th_select`) are used as black boxes for the candidate
problem with the law `P'_n = tr.iidLaw n`. Lemma `A3:R` (`Cor2/LemmaR.lean`) supplies their hypotheses from A9′
(`toGaussianLinearModel`, `toSelAssumptions`, `px_memLp`, `var_pos`) and transfers the conclusions back to `P*`:
every failure event `{ω | E (D_n^𝒞 ω)}` is the preimage `D_n^𝒞 ⁻¹' {D | E D}`, whose `P*`-outer measure is at most
its `P'_n`-measure (`measure_preimage_le_iidLaw`, measurable or not); the outer expectation, its Bochner companion and
the HPM/MPM bound transfer through `outerExpLE_comp`, `integral_lossExact_le_of_outerExpLE`,
`hpm_mpm_of_outerExpLE`.

The three theorems carry the exact binder lists and types of `SmcBvs.cor_many_dist`, `SmcBvs.cor_many_dist_window`
and `SmcBvs.cor_many_select` (`Cor2/Statement.lean`). No `variable` blocks: every binder is written out.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs.Cor2

/-- Transfer of a data event (Lemma `A3:R`(d)) in the form used below: a bound on the `P'_n`-measure of
`{D | E D}` bounds the `P*`-outer measure of `{ω | E (D_n^𝒞 ω)}`. -/
theorem pstar_setOf_le {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Ω : ℕ → Type}
    [∀ n, MeasurableSpace (Ω n)] {Pstar : ∀ n, Measure (Ω n)} {DnC : ∀ n, Ω n → Data n (tr.p n)}
    (h : CandGaussianResidual tr Q Ω Pstar DnC) (n : ℕ) (E : Data n (tr.p n) → Prop) {b : ℝ≥0∞}
    (hb : tr.iidLaw n {D | E D} ≤ b) : Pstar n {ω | E (DnC n ω)} ≤ b :=
  (h.measure_preimage_le_iidLaw n {D | E D}).trans hb

/-- **Corollary 2(i)**, proved: same statement as `SmcBvs.cor_many_dist`. -/
theorem cor_many_dist_uncond (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  obtain ⟨C1, hC1, hW⟩ := thm_th_dist sC A cψ κbar hA hcψ hκ
  refine ⟨C1, hC1, fun L hL => ?_⟩
  obtain ⟨cH, hcH, M0, hM0, hT⟩ := hW L hL
  refine ⟨cH, hcH, M0, hM0, ?_⟩
  intro tr Q Ω hΩ Pstar DnC hA9 hSp hDim hSG hNC hSNR M hM
  obtain ⟨n0, hn0⟩ :=
    hT tr (fun n => tr.iidLaw n) hA9.toGaussianLinearModel hSp hDim hSG hNC hSNR M hM
  refine ⟨n0, fun n hn => ?_⟩
  exact (pstar_setOf_le hA9 n _ (hn0 n hn) :)

/-- **Corollary 2(i), threshold companion**, proved: same statement as `SmcBvs.cor_many_dist_window`. -/
theorem cor_many_dist_window_uncond (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N : ℝ → ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N M ≤ n →
          SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n →
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  obtain ⟨C1, hC1, hW⟩ := thm_th_dist_window sC A cψ κbar hA hcψ hκ
  refine ⟨C1, hC1, fun L hL => ?_⟩
  obtain ⟨cH, hcH, M0, hM0, N, hN⟩ := hW L hL
  refine ⟨cH, hcH, M0, hM0, N, ?_⟩
  intro tr Q Ω hΩ Pstar DnC hA9 hSp hDim hSNR M hM n hn hSG hNC
  exact (pstar_setOf_le hA9 n _
    (hN tr (fun n => tr.iidLaw n) hA9.toGaussianLinearModel hSp hDim hA9.px_memLp hA9.var_pos hSNR
      M hM n hn hSG hNC) :)

/-- **Corollary 2(ii)**, proved: same statement as `SmcBvs.cor_many_select`. -/
theorem cor_many_select_uncond (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) :
    -- 1. (a) and (b) in probability, with every starting index shown
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          Pstar n {ω | Exceptional (DnC n ω) ∨
              Kε * rN n < 1 - postProb (DnC n ω) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
            ≤ ENNReal.ofReal ε ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip (DnC n ω) j}
            ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨ Kε * rN n < 1 - postModel (DnC n ω) (tr.S0 n)}
              ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J^𝒞_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 4. (b): expectation bound and HPM = MPM = S₀^𝒞
    (∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nE) ≤ n →
            (∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) ≤ CE * rN n) ∧
            OuterExpLE (Pstar n) (fun ω => ENNReal.ofReal (lossExact tr n (DnC n ω)))
              (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Ω n → Finset (Fin (tr.p n)),
              (∀ ω, ¬ Exceptional (DnC n ω) → IsHPM (DnC n ω) (hpm ω)) →
              Pstar n {ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n)) := by
  obtain ⟨h1, h2, h3, h4⟩ := thm_th_select sC A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ
  refine ⟨?_, h2, h3, ?_⟩
  · -- 1. the `O_P` forms, transferred event by event
    intro ε hε
    obtain ⟨Kε, nε, hK⟩ := h1 ε hε
    refine ⟨Kε, nε, ?_⟩
    intro tr Q Ω hΩ Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl
    obtain ⟨ha, hb⟩ :=
      hK tr (fun n => tr.iidLaw n) (hA9.toSelAssumptions hSp hs0 hDim hSG hNC hSNR hFl)
    refine ⟨fun n hn => ⟨?_, ?_⟩, fun nβ hβ n hn => ?_⟩
    · exact (pstar_setOf_le hA9 n _ (ha n hn).1 :)
    · exact (pstar_setOf_le hA9 n _ (ha n hn).2 :)
    · exact (pstar_setOf_le hA9 n _ (hb nβ hβ n hn) :)
  · -- 4. expectation and HPM/MPM, with `C_E` replaced by `max C_E 0 ≥ 0`
    obtain ⟨CE, nE, hCE⟩ := h4
    refine ⟨max CE 0, nE, ?_⟩
    intro tr Q Ω hΩ Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl nβ hβ n hn
    obtain ⟨hOE, -⟩ := hCE tr (fun n => tr.iidLaw n)
      (hA9.toSelAssumptions hSp hs0 hDim hSG hNC hSNR hFl) nβ hβ n hn
    have hr : 0 ≤ rN n := by
      unfold rN
      exact Real.sqrt_nonneg _
    have hb0 : 0 ≤ max CE 0 * rN n := mul_nonneg (le_max_right CE 0) hr
    have hOE' : OuterExpLE (tr.iidLaw n) (fun D => ENNReal.ofReal (lossExact tr n D))
        (ENNReal.ofReal (max CE 0 * rN n)) := by
      obtain ⟨g, hg, hfg, hgb⟩ := hOE
      exact ⟨g, hg, hfg,
        hgb.trans (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (le_max_left CE 0) hr))⟩
    refine ⟨hA9.integral_lossExact_le_of_outerExpLE n hb0 hOE', hA9.outerExpLE_comp n hOE', ?_⟩
    intro hpm hhpm
    calc Pstar n {ω | Exceptional (DnC n ω) ∨ hpm ω ≠ tr.S0 n ∨ mpm (DnC n ω) ≠ tr.S0 n}
        ≤ ENNReal.ofReal (2 * (max CE 0 * rN n)) := hA9.hpm_mpm_of_outerExpLE n hOE' hpm hhpm
      _ = ENNReal.ofReal (2 * max CE 0 * rN n) := by rw [mul_assoc]

end SmcBvs.Cor2
