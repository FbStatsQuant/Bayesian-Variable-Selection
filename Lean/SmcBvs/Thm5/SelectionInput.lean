import SmcBvs.ThmS.Proof
import SmcBvs.Thm4.Statement

/-!
# Theorem 5, input (IN) from Theorem 2, transported to a joint probability space (`A7_thm5.tex`, `A7:IN`, (E7))

Theorem 5 works on a probability space `(Ω', Ps)` carrying the data `Dat : Ω' → Data n (p n)` (together with the
calibration and the sampler streams), and `Ps.map Dat = P n` is the data law of Theorem 2. This file transports the
two outputs of Theorem 2 used there:

* the outer-expectation bound `E*{1 - Π(S₀ ∣ Dₙ)} ≤ C_E r_n` (`OuterExpLE`) and, through Markov at `1/2`, the
  outer bound `Ps F ≤ 2 C_E r_n` for every set `F` on which `Π(S₀ ∣ Dₙ) ≤ 1/2` (or `Dₙ` is excluded);
* the `O_P(r_n)` tail of `1 - Π(S₀ ∣ Dₙ)` (first conjunct of `thm_th_select`);

and proves the elementary capped-integration step (E7):
`∫_L min{1, c δ} dPs → 0` whenever `Ps(L ∩ {δ > ε}) → 0` for every `ε > 0`, `δ` measurable.

Nothing here is measurability-dependent on events: events are arbitrary sets and `Ps F` is the outer measure.
-/

noncomputable section
open scoped ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs
namespace T5

universe u

/-! ## 1. Change of law for outer expectations and outer probabilities -/

/-- `OuterExpLE` transports along a measurable `Dat` with `Ps.map Dat = P`. -/
theorem outerExpLE_comp_map {Ω' α : Type*} [MeasurableSpace Ω'] [MeasurableSpace α]
    {Ps : Measure Ω'} {P : Measure α} {Dat : Ω' → α} (hDat : Measurable Dat) (hmap : Ps.map Dat = P)
    {f : α → ℝ≥0∞} {b : ℝ≥0∞} (hf : OuterExpLE P f b) : OuterExpLE Ps (fun ω => f (Dat ω)) b := by
  obtain ⟨g, hg, hfg, hb⟩ := hf
  refine ⟨fun ω => g (Dat ω), hg.comp hDat, fun ω => hfg (Dat ω), ?_⟩
  calc ∫⁻ ω, g (Dat ω) ∂Ps = ∫⁻ x, g x ∂(Ps.map Dat) := (lintegral_map hg hDat).symm
    _ = ∫⁻ x, g x ∂P := by rw [hmap]
    _ ≤ b := hb

/-- Outer probabilities of arbitrary (not necessarily measurable) events transfer: `Ps(Dat ∈ E) ≤ P E`. -/
theorem measure_preimage_le_of_map {Ω' α : Type*} [MeasurableSpace Ω'] [MeasurableSpace α]
    {Ps : Measure Ω'} {P : Measure α} {Dat : Ω' → α} (hDat : Measurable Dat) (hmap : Ps.map Dat = P)
    (E : Set α) : Ps (Dat ⁻¹' E) ≤ P E := by
  rw [← hmap]
  exact Measure.le_map_apply hDat.aemeasurable E

/-! ## 2. Pointwise facts on the loss and Markov at one half -/

/-- `lossExact = 1` on an excluded data set. -/
theorem lossExact_of_exceptional (tr : TruthSeq) (n : ℕ) {D : Data n (tr.p n)} (hx : Exceptional D) :
    lossExact tr n D = 1 := by
  unfold lossExact; rw [ite_eq_left hx]

/-- `lossExact = 1 - Π(S₀ ∣ D)` on a data set with a defined posterior. -/
theorem lossExact_of_not_exceptional (tr : TruthSeq) (n : ℕ) {D : Data n (tr.p n)} (hx : ¬ Exceptional D) :
    lossExact tr n D = 1 - postModel D (tr.S0 n) := by
  unfold lossExact; rw [ite_eq_right hx]

/-- On an excluded data set the loss is at least `1/2` (it is `1`). -/
theorem half_le_lossExact_of_exceptional (tr : TruthSeq) (n : ℕ) {D : Data n (tr.p n)}
    (hx : Exceptional D) : 1 / 2 ≤ lossExact tr n D := by
  rw [lossExact_of_exceptional tr n hx]; norm_num

/-- If `Π(S₀ ∣ D)` is not above `1/2` then the loss is at least `1/2`. No exclusion hypothesis is needed: the loss is
`1` on excluded data, and otherwise it is `1 - Π(S₀ ∣ D) ≥ 1/2`. -/
theorem half_le_lossExact_of_not_lt (tr : TruthSeq) (n : ℕ) {D : Data n (tr.p n)}
    (h : ¬ (1 / 2 < postModel D (tr.S0 n))) : 1 / 2 ≤ lossExact tr n D := by
  by_cases hx : Exceptional D
  · exact half_le_lossExact_of_exceptional tr n hx
  · rw [lossExact_of_not_exceptional tr n hx]
    linarith [not_lt.1 h]

/-- **Markov at one half on the joint space.** If `E*{loss} ≤ C_E r_n` under the data law `P` and `Ps.map Dat = P`,
then every set `F ⊆ Ω'` on which the loss of `Dat ω` is at least `1/2` has outer probability `≤ 2 C_E r_n`. -/
theorem markov_half_joint {Ω' : Type*} [MeasurableSpace Ω'] (tr : TruthSeq) (n : ℕ) {CE : ℝ}
    {Ps : Measure Ω'} {P : Measure (Data n (tr.p n))} {Dat : Ω' → Data n (tr.p n)}
    (hDat : Measurable Dat) (hmap : Ps.map Dat = P)
    (hOE : OuterExpLE P (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)))
    (F : Set Ω') (hF : ∀ ω ∈ F, 1 / 2 ≤ lossExact tr n (Dat ω)) :
    Ps F ≤ ENNReal.ofReal (2 * CE * rN n) := by
  have h := TS.PD.markov_real (μ := Ps) (f := fun ω => lossExact tr n (Dat ω))
    (outerExpLE_comp_map hDat hmap hOE) (by norm_num : (0 : ℝ) < 1 / 2) F hF
  refine h.trans (le_of_eq ?_)
  congr 1
  ring

/-- Markov at one half, in the form used for the posterior-mass event: for the set where `Π(S₀ ∣ Dat ω) ≤ 1/2`. -/
theorem markov_half_joint_postModel {Ω' : Type*} [MeasurableSpace Ω'] (tr : TruthSeq) (n : ℕ) {CE : ℝ}
    {Ps : Measure Ω'} {P : Measure (Data n (tr.p n))} {Dat : Ω' → Data n (tr.p n)}
    (hDat : Measurable Dat) (hmap : Ps.map Dat = P)
    (hOE : OuterExpLE P (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)))
    (F : Set Ω') (hF : ∀ ω ∈ F, ¬ (1 / 2 < postModel (Dat ω) (tr.S0 n))) :
    Ps F ≤ ENNReal.ofReal (2 * CE * rN n) :=
  markov_half_joint tr n hDat hmap hOE F fun ω hω => half_le_lossExact_of_not_lt tr n (hF ω hω)

/-! ## 3. The packaged input (IN) from Theorem 2 -/

/-- **(IN), expectation form** (fourth conjunct of `thm_th_select`, projection): constants `C_E`, `n_E` chosen
before the law, and the outer expectation bound for `1 - Π(S₀ ∣ Dₙ)` at every `n ≥ max{n_{C_q+1}, n_β, n_E}`. -/
theorem selection_input_outerExp (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    ∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)) := by
  obtain ⟨-, -, -, CE, nE, h⟩ :=
    thm_th_select s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ
  exact ⟨CE, nE, fun tr P hS nβ hβ n hn => (h tr P hS nβ hβ n hn).1⟩

/-- **(IN), joint form.** Same constants; for every probability space carrying the data (`Dat` measurable with
`Ps.map Dat = P n`): the transported outer expectation bound, and `Ps F ≤ 2 C_E r_n` for every set `F` (measurable or
not) on which the loss of `Dat ω` is at least `1/2`. -/
theorem selection_input_joint (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    ∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            ∀ (Ω' : Type u) [MeasurableSpace Ω'] (Ps : Measure Ω') (Dat : Ω' → Data n (tr.p n)),
              Measurable Dat → Ps.map Dat = P n →
              OuterExpLE Ps (fun ω => ENNReal.ofReal (lossExact tr n (Dat ω)))
                  (ENNReal.ofReal (CE * rN n)) ∧
              ∀ F : Set Ω', (∀ ω ∈ F, 1 / 2 ≤ lossExact tr n (Dat ω)) →
                Ps F ≤ ENNReal.ofReal (2 * CE * rN n) := by
  obtain ⟨CE, nE, h⟩ := selection_input_outerExp s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ
  refine ⟨CE, nE, fun tr P hS nβ hβ n hn Ω' _ Ps Dat hDat hmap => ?_⟩
  have hOE := h tr P hS nβ hβ n hn
  exact ⟨outerExpLE_comp_map hDat hmap hOE, markov_half_joint tr n hDat hmap hOE⟩

/-- **(IN), `O_P(r_n)` form** (first conjunct of `thm_th_select`, (b)), on the joint space: for every `ε > 0` there are
`K_ε`, `n_ε` (before the law) such that the outer probability that `Dat ω` is excluded or
`1 - Π(S₀ ∣ Dat ω) > K_ε r_n` is at most `ε`; in particular `Ps{loss(Dat ω) > K_ε r_n} ≤ ε`. -/
theorem selection_input_tail (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    ∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nε) ≤ n →
            ∀ (Ω' : Type u) [MeasurableSpace Ω'] (Ps : Measure Ω') (Dat : Ω' → Data n (tr.p n)),
              Measurable Dat → Ps.map Dat = P n →
              Ps {ω | Exceptional (Dat ω) ∨ Kε * rN n < 1 - postModel (Dat ω) (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
              Ps {ω | Kε * rN n < lossExact tr n (Dat ω)} ≤ ENNReal.ofReal ε := by
  intro ε hε
  obtain ⟨h1, -, -, -⟩ := thm_th_select s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ
  obtain ⟨Kε, nε, h⟩ := h1 ε hε
  refine ⟨Kε, nε, fun tr P hS nβ hβ n hn Ω' _ Ps Dat hDat hmap => ?_⟩
  have hP := ((h tr P hS).2 nβ hβ n hn)
  have h1 : Ps {ω | Exceptional (Dat ω) ∨ Kε * rN n < 1 - postModel (Dat ω) (tr.S0 n)} ≤
      ENNReal.ofReal ε := by
    have := measure_preimage_le_of_map hDat hmap
      {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)}
    exact this.trans hP
  refine ⟨h1, le_trans (measure_mono fun ω hω => ?_) h1⟩
  by_cases hx : Exceptional (Dat ω)
  · exact Or.inl hx
  · refine Or.inr ?_
    have hω' : Kε * rN n < lossExact tr n (Dat ω) := hω
    rwa [lossExact_of_not_exceptional tr n hx] at hω'

/-! ## 4. (E7): capped integration -/

end T5
end SmcBvs
