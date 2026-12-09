import SmcBvs.Cor2G.Part1.SelInst
import SmcBvs.Cor2G.Part1.DistInst

/-!
# Corollary 2G, Part I(ii): the residual instantiation `P1SelResidInstantiation` (W19-P1SelResid)

**Status (W19-P1SelResid, 2026-12-09): DRAFT, NOT YET COMPILED.** Authoring-only worker (no builds).
0 `sorry` / `admit` / `axiom` / `native_decide`.

## What is proved here

* `p1SelResidInstantiation_holds : P1SelInst.P1SelResidInstantiation`, hence
* `p1SelInstantiation_holds : P1Bridge.P1SelInstantiation` and
* `cor2g_part1_select_uncond`: the exact signed type of `SmcBvs.cor2g_part1_select`, with no extra hypothesis.

## Route

No posterior/draw-space fact is used. The good event is `ℰ := {D : X.good (log n) D}` for the concrete reduced
problem `X = P1Inst.mkRed …` of `DistInst.lean` with a dummy draw space `Unit` (the draw-space fields of `mkRed`
are never read). Since `Dist.lem2_1` / `Dist.lem2_2_tier1` take the full `P1DistInputs` (which contains the
posterior fields), their proofs are re-run here verbatim under the minimal hypotheses they actually use:

* `good_compl_le` (= `Dist.lem2_1`, same proof) under `CoreIn X` (only `E3prob`, `Bb`, `Bc`, `SCbT`, `SCbJ`), so
  `P(ℰᶜ) ≤ 9 e^{-log n} = 9/n`;
* `tier1_part` (= the (E1′), (N2′), (E3′)-clause-1 steps of `Dist.lem2_2_tier1`, same proof) under `e2_eq`,
  `WT_nn`, `Qsup`, `Pe_empty` and Lemma PR (`PRT`).

The remaining on-event fields come from `Tools.lemE3_ii`, `Tools.lemE3_ii_consequences`, `Tools.lemPR`,
`DistInst.PRJ_of`, `DistInst.PRT_of`, `DetFacts.D10`, Lemma SC (`Tools.lemSC_tail` on the conditional block
`u_{S ∪ S₀ ∣ S}`, `DistInst.SCcJ_of`), and the deterministic linear algebra below (`QSr = Q_S` on `y_c`,
`RS_S = ‖(I - P_S) y_c‖²`, `V_S = ‖(P_{S∪S₀} - P_S) y_c‖²`, the triangle inequality for `sqrtV`, the Rayleigh
bound for (D6), and the `ℰ₂(q)` bound `gram_E2` following `Design/B2.gram_floor`).

Choices: `N_S := ‖(P_{S∪S₀} - P_S) e‖²`, `Δ_S := ‖(P_{S∪S₀} - P_S) μ_c‖²`, `θ*_j² := (ŝ_j β*_j)²`,
`n ε̄² := n · resBar²`, `‖W_{S'∣S}‖²` for the conditional whitened block `u_{S ∪ S₀ ∣ S}`.
-/

set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix Filter

namespace SmcBvs
namespace Cor2G
namespace P1SelResid

open P1Inst

/-! ## 1. Lemma 2.1 and the tier-1 steps of Lemma 2.2 under the minimal (non-posterior) inputs -/

section Core

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]

/-- The fields of `P1DistInputs` used by the proof of `Dist.lem2_1` (verbatim). -/
structure CoreIn (X : RedSetting P n Ω Dr) : Prop where
  E3prob : ∀ t : ℝ, 0 < t → deltaE3 P.L n X.p (P.q n) t ≤ 1 / 8 →
    X.μ {ω | ¬ X.E3 (deltaE3 P.L n X.p (P.q n) t) ω} ≤ ENNReal.ofReal (Real.exp (-t))
  Bb : ∀ τ : ℝ, 0 < τ → τ ≤ 1 →
    X.μ {ω | τ ≤ |X.sE ω / n - 1|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (640 * P.K ^ 4))))
  Bc : ∀ τ : ℝ, 0 < τ →
    X.μ {ω | τ ≤ |X.eb ω|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (2 * P.K ^ 2))))
  SCbT : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    SCbTail X.μ P.vk P.bS n T.card fun ω => X.WT ω T
  SCbJ : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    SCbTail X.μ P.vk P.bS n J.card fun ω => X.WJ ω J

/-- Unfolding of the good event `ℰ_t` (definitional). -/
lemma good_unfold {X : RedSetting P n Ω Dr} {t : ℝ} {ω : Ω} (h : X.good t ω) :
    X.E3 (deltaE3 P.L n X.p (P.q n) t) ω ∧
      (|X.sE ω - n| ≤ Real.sqrt (640 * P.K ^ 4 * n * t) ∧ (n : ℝ) * X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t) ∧
      X.ST t ω ∧ X.SJ t ω := h

/-- **Lemma 2.1 under `CoreIn`** (the proof of `Dist.lem2_1`, verbatim): for `n ≥ n_I` and
`1 ≤ t ≤ (log n)²`, `P(ℰ_tᶜ) ≤ 9e^{-t}`. -/
theorem good_compl_le {X : RedSetting P n Ω Dr} (hABC : P.CondABC n) (I : CoreIn X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) :
    X.μ {ω | ¬ X.good t ω} ≤ ENNReal.ofReal (9 * Real.exp (-t)) := by
  have hn1 : 1 ≤ n := by exact_mod_cast (show (1 : ℝ) ≤ n by have := P.n_ge hABC; linarith)
  have hn0 : (0 : ℝ) < n := by have := P.n_ge hABC; linarith
  have hK := P.K_pos
  have hp1 : 1 ≤ X.p := by have := X.hp2; omega
  have hδ : deltaE3 P.L n X.p (P.q n) t ≤ 1 / 8 :=
    (P.deltaE3_le hn1 hp1 X.hpA ht2).trans hABC.b_d
  set τ1 := Real.sqrt (640 * P.K ^ 4 * t / n) with hτ1
  set τ2 := P.K * Real.sqrt (2 * t / n) with hτ2
  have hτ1sq : τ1 ^ 2 = 640 * P.K ^ 4 * t / n := Real.sq_sqrt (by positivity)
  have hτ2sq : τ2 ^ 2 = P.K ^ 2 * (2 * t / n) := by
    rw [hτ2, mul_pow, Real.sq_sqrt (by positivity)]
  have hτ1pos : 0 < τ1 := Real.sqrt_pos.mpr (by positivity)
  have hτ2pos : 0 < τ2 := mul_pos hK (Real.sqrt_pos.mpr (by positivity))
  have hτ1le : τ1 ≤ 1 := by
    rw [hτ1]; apply P1D.sqrt_le_of_le_sq zero_le_one
    rw [one_pow, div_le_one hn0]
    have := hABC.b_640
    have : 640 * P.K ^ 4 * t ≤ 640 * P.K ^ 4 * Real.log n ^ 2 :=
      mul_le_mul_of_nonneg_left ht2 (by positivity)
    linarith
  -- the five failure sets
  set A0 := {ω | ¬ X.E3 (deltaE3 P.L n X.p (P.q n) t) ω}
  set A1 := {ω | τ1 ≤ |X.sE ω / n - 1|}
  set A2 := {ω | τ2 ≤ |X.eb ω|}
  set A3 := ⋃ d ∈ Finset.Icc 1 (P.q n), ⋃ T ∈ (Finset.univ : Finset (Fin X.p)).powersetCard d,
    {ω | P.vkn n * (2 * d + 3 * X.xd d t) < X.WT ω T} with hA3
  set A4 := ⋃ j ∈ Finset.Icc 1 X.mbar, ⋃ J ∈ (Finset.univ \ X.S0).powersetCard j,
    {ω | P.vkn n * (2 * j + 3 * X.xd j t) < X.WJ ω J} with hA4
  have hsub : {ω | ¬ X.good t ω} ⊆ A0 ∪ A1 ∪ A2 ∪ A3 ∪ A4 := by
    intro ω hω
    by_contra hc
    simp only [Set.mem_union, not_or] at hc
    obtain ⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩ := hc
    have hω' : ¬ X.good t ω := hω
    apply hω'
    unfold RedSetting.good RedSetting.N1 RedSetting.ST RedSetting.SJ
    refine ⟨not_not.mp h0, ⟨?_, ?_⟩, ?_, ?_⟩
    · have h1' : |X.sE ω / n - 1| < τ1 := not_le.mp h1
      have e : |X.sE ω - n| = n * |X.sE ω / n - 1| := by
        rw [show X.sE ω - n = n * (X.sE ω / n - 1) by field_simp, abs_mul, abs_of_pos hn0]
      have e2 : Real.sqrt (640 * P.K ^ 4 * n * t) = n * τ1 := by
        rw [hτ1, P1D.mul_sqrt_div hn0 (by positivity)]; congr 1; ring
      rw [e, e2]
      exact mul_le_mul_of_nonneg_left h1'.le hn0.le
    · have h2' : |X.eb ω| < τ2 := not_le.mp h2
      have hsq : X.eb ω ^ 2 < τ2 ^ 2 := by
        have h := mul_self_lt_mul_self (abs_nonneg (X.eb ω)) h2'
        rw [← sq_abs (X.eb ω)]; nlinarith
      rw [hτ2sq] at hsq
      have : (n : ℝ) * X.eb ω ^ 2 ≤ n * (P.K ^ 2 * (2 * t / n)) :=
        mul_le_mul_of_nonneg_left hsq.le hn0.le
      have e : (n : ℝ) * (P.K ^ 2 * (2 * t / n)) = 2 * P.K ^ 2 * t := by field_simp
      linarith
    · intro T hT1 hTq
      by_contra hlt
      apply h3
      rw [hA3]
      simp only [Set.mem_iUnion]
      exact ⟨T.card, Finset.mem_Icc.mpr ⟨hT1, hTq⟩, T,
        Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, rfl⟩, not_le.mp hlt⟩
    · intro J hJd hJ1 hJm
      by_contra hlt
      apply h4
      rw [hA4]
      simp only [Set.mem_iUnion]
      exact ⟨J.card, Finset.mem_Icc.mpr ⟨hJ1, hJm⟩, J,
        Finset.mem_powersetCard.mpr ⟨Finset.subset_sdiff.mpr ⟨Finset.subset_univ _, hJd⟩, rfl⟩,
        not_le.mp hlt⟩
  -- the five bounds
  have b0 : X.μ A0 ≤ ENNReal.ofReal (Real.exp (-t)) := I.E3prob t (by linarith) hδ
  have b1 : X.μ A1 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have := I.Bb τ1 hτ1pos hτ1le
    have e : (n : ℝ) * τ1 ^ 2 / (640 * P.K ^ 4) = t := by rw [hτ1sq]; field_simp
    rwa [e] at this
  have b2 : X.μ A2 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have := I.Bc τ2 hτ2pos
    have e : (n : ℝ) * τ2 ^ 2 / (2 * P.K ^ 2) = t := by rw [hτ2sq]; field_simp
    rwa [e] at this
  have hfam : ∀ (D : ℕ) (F : ℕ → Finset (Finset (Fin X.p))) (W : Ω → Finset (Fin X.p) → ℝ),
      D ≤ P.q n → (∀ d, ((F d).card : ℝ) ≤ (X.p : ℝ) ^ d) →
      (∀ d ∈ Finset.Icc 1 D, ∀ T ∈ F d, SCbTail X.μ P.vk P.bS n d fun ω => W ω T) →
      X.μ (⋃ d ∈ Finset.Icc 1 D, ⋃ T ∈ F d, {ω | P.vkn n * (2 * d + 3 * X.xd d t) < W ω T})
        ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    intro D F W hD hF hW
    refine (P1D.union_bound X.μ (Finset.Icc 1 D) F _ (fun d => 3 * Real.exp (-X.xd d t))
      (fun d => by positivity) ?_).trans (ENNReal.ofReal_le_ofReal ?_)
    · intro d hd T hT
      have hdq : d ≤ P.q n := le_trans (Finset.mem_Icc.mp hd).2 hD
      exact P.S_block hABC X.μ X.hpA X.hp2 hdq ht1 ht2 (hW d hd T hT)
    · refine le_trans (Finset.sum_le_sum fun d _ => mul_le_mul_of_nonneg_right (hF d)
        (by positivity)) ?_
      exact P1D.geom_S X.hp2 D t
  have b3 : X.μ A3 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    refine hfam (P.q n) (fun d => (Finset.univ : Finset (Fin X.p)).powersetCard d) X.WT le_rfl ?_ ?_
    · intro d
      rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
      exact_mod_cast Nat.choose_le_pow X.p d
    · intro d hd T hT
      have hT' := Finset.mem_powersetCard.mp hT
      have h1 := (Finset.mem_Icc.mp hd)
      have := I.SCbT T (by rw [hT'.2]; exact h1.1) (by rw [hT'.2]; exact h1.2)
      rwa [hT'.2] at this
  have b4 : X.μ A4 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have hmq : X.mbar ≤ P.q n := le_trans (Nat.le_add_right _ _)
      (P.card_le_q hABC X.hmbar2 X.hS0 (s0 := X.S0.card))
    refine hfam X.mbar (fun j => (Finset.univ \ X.S0).powersetCard j) X.WJ hmq ?_ ?_
    · intro d
      rw [Finset.card_powersetCard]
      have h1 : (Finset.univ \ X.S0).card ≤ X.p := by
        calc (Finset.univ \ X.S0).card ≤ (Finset.univ : Finset (Fin X.p)).card :=
              Finset.card_le_card Finset.sdiff_subset
          _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
      calc ((Nat.choose (Finset.univ \ X.S0).card d : ℕ) : ℝ) ≤ ((Finset.univ \ X.S0).card : ℝ) ^ d := by
            exact_mod_cast Nat.choose_le_pow _ d
        _ ≤ (X.p : ℝ) ^ d := pow_le_pow_left₀ (Nat.cast_nonneg _) (by exact_mod_cast h1) d
    · intro j hj J hJ
      have hJ' := Finset.mem_powersetCard.mp hJ
      have h1 := Finset.mem_Icc.mp hj
      have hd : Disjoint J X.S0 := (Finset.subset_sdiff.mp hJ'.1).2
      have := I.SCbJ J hd (by rw [hJ'.2]; exact h1.1) (by rw [hJ'.2]; exact h1.2)
      rwa [hJ'.2] at this
  calc X.μ {ω | ¬ X.good t ω} ≤ X.μ (A0 ∪ A1 ∪ A2 ∪ A3 ∪ A4) := measure_mono hsub
    _ ≤ X.μ A0 + X.μ A1 + X.μ A2 + X.μ A3 + X.μ A4 := by
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        exact measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
          ENNReal.ofReal (2 * Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
          ENNReal.ofReal (2 * Real.exp (-t)) := by gcongr
    _ = ENNReal.ofReal (9 * Real.exp (-t)) := by
        have h := Real.exp_pos (-t)
        rw [← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring


set_option maxHeartbeats 1600000 in
/-- **(E1′) and (E3′) clause 1 of Lemma 2.2** (the corresponding steps of `Dist.lem2_2_tier1`, verbatim), under
the deterministic facts `e2_eq`, `WT_nn`, `Qsup`, `Pe_empty` and Lemma PR (`PRT`) at `ω`. -/
theorem tier1_part {X : RedSetting P n Ω Dr} (hABC : P.CondABC n) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hg : X.good t ω)
    (he2' : X.e2 ω = X.sE ω - n * X.eb ω ^ 2) (hWT : ∀ T, 0 ≤ X.WT ω T)
    (hQsup : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → X.e2 ω - X.Pe ω S ≤ X.Q ω S) (hPe0 : X.Pe ω ∅ = 0)
    (hPRT : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.Pe ω T ≤ (1 + 5 * P.dn n) * (Real.sqrt (X.WT ω T) + P.dn n * Real.sqrt n * |X.eb ω|) ^ 2) :
    |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * Real.sqrt (n * t) ∧
      ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
        ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S := by
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hn1 : 1 ≤ n := by exact_mod_cast (show (1 : ℝ) ≤ n by linarith)
  have hl := P.log_ge_8 hABC
  have hK := P.hK
  have hp1 : 1 ≤ X.p := by have := X.hp2; omega
  have htn : t ≤ n := ht2.trans (P.logsq_le_n hABC)
  obtain ⟨hD, ⟨hN1a, hN1b⟩, hST, hSJ⟩ := hg
  have hδ0 := P.dn_nonneg n
  have hδ8 := hABC.b_d
  have hδK := hABC.b_dK
  -- (E1′)
  set r := Real.sqrt (n * t) with hr
  have hr2 : r ^ 2 = n * t := Real.sq_sqrt (by positivity)
  have hr1 : 1 ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le zero_le_one; nlinarith
  have htr : t ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le (by linarith); nlinarith
  have hE1a : |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * r := by
    have hs : Real.sqrt (640 * P.K ^ 4 * n * t) ≤ 25.3 * P.K ^ 2 * r := by
      apply P1D.sqrt_le_of_le_sq (by positivity)
      rw [mul_pow, mul_pow, hr2]
      have : (0 : ℝ) ≤ P.K ^ 4 * (n * t) := by positivity
      nlinarith
    have he2 := he2'
    have hK2 : 1 ≤ P.K ^ 2 := by nlinarith
    have e : X.e2 ω - ((n : ℝ) - 1) = (X.sE ω - n) - n * X.eb ω ^ 2 + 1 := by rw [he2]; ring
    rw [e]
    have hnb : 0 ≤ (n : ℝ) * X.eb ω ^ 2 := by positivity
    have h1 : 2 * P.K ^ 2 * t ≤ 2 * P.K ^ 2 * r := by nlinarith
    have h2 : 1 ≤ P.K ^ 2 * r := by nlinarith
    rw [abs_le]
    constructor <;> linarith [neg_abs_le (X.sE ω - n), le_abs_self (X.sE ω - n)]
  have hsq : Real.sqrt (t / n) * n = r := by
    rw [mul_comm, P1D.mul_sqrt_div hn0 (by linarith), hr, mul_comm]
  have hE1b : 29 * P.K ^ 2 * r ≤ ((n : ℝ) - 1) * P.eps1 n t := by
    unfold P1Par.eps1
    have hst : 0 ≤ Real.sqrt (t / n) := Real.sqrt_nonneg _
    have hK2 : 0 ≤ P.K ^ 2 := by positivity
    have h44 : 44 * Real.sqrt (t / n) ≤ 15 * r := by
      rw [← hsq]; nlinarith [mul_le_mul_of_nonneg_left (show (44 : ℝ) ≤ 15 * n by linarith) hst]
    have h1 := mul_le_mul_of_nonneg_left h44 hK2
    have e : 44 * P.K ^ 2 * (Real.sqrt (t / n) * n) = 44 * P.K ^ 2 * r := by rw [hsq]
    nlinarith
  have hE1c : X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t / n := by
    rw [le_div_iff₀ hn0]; linarith
  -- (N2′)
  have hN2 : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.Pe ω T ≤ P.CN * (T.card * Real.log n + t) := by
    intro T hT1 hTq
    have hPR := hPRT T hT1 hTq
    have hW := hST T hT1 hTq
    have hWnn := hWT T
    obtain ⟨a, ha⟩ : ∃ a, a = Real.sqrt (X.WT ω T) := ⟨_, rfl⟩
    obtain ⟨bb, hbb⟩ : ∃ bb, bb = P.dn n * Real.sqrt n * |X.eb ω| := ⟨_, rfl⟩
    rw [← ha, ← hbb] at hPR
    have ha2 : a ^ 2 = X.WT ω T := by rw [ha]; exact Real.sq_sqrt hWnn
    have hb2 : bb ^ 2 = P.dn n ^ 2 * (n * X.eb ω ^ 2) := by
      rw [hbb, mul_pow, mul_pow, Real.sq_sqrt hn0.le, sq_abs]; ring
    have hb2' : bb ^ 2 ≤ 2 * t := by
      rw [hb2]
      have hdK0 : 0 ≤ P.dn n * P.K := mul_nonneg hδ0 (by linarith)
      have hdK : P.dn n ^ 2 * P.K ^ 2 ≤ 1 := by
        have h1 : (P.dn n * P.K) ^ 2 ≤ 1 := pow_le_one₀ hdK0 hδK
        calc P.dn n ^ 2 * P.K ^ 2 = (P.dn n * P.K) ^ 2 := by ring
          _ ≤ 1 := h1
      have h := mul_le_mul_of_nonneg_left hN1b (sq_nonneg (P.dn n))
      calc P.dn n ^ 2 * (↑n * X.eb ω ^ 2) ≤ P.dn n ^ 2 * (2 * P.K ^ 2 * t) := h
        _ = (P.dn n ^ 2 * P.K ^ 2) * (2 * t) := by ring
        _ ≤ 1 * (2 * t) := mul_le_mul_of_nonneg_right hdK (by linarith)
        _ = 2 * t := one_mul _
    have hab : (a + bb) ^ 2 ≤ 2 * X.WT ω T + 2 * bb ^ 2 := by nlinarith [sq_nonneg (a - bb)]
    have hvk2 := hABC.c_vk
    have hlp := X.log_p_le hn1
    have hlp0 := X.log_p_pos
    have hd0 : (0 : ℝ) ≤ T.card := Nat.cast_nonneg _
    have hx := X.xd_pos T.card (by linarith : (0 : ℝ) < t)
    have hW2 : X.WT ω T ≤ 2 * (2 * T.card + 3 * X.xd T.card t) :=
      hW.trans (mul_le_mul_of_nonneg_right hvk2 (by positivity))
    unfold RedSetting.xd at hW2
    have h15 : 1 + 5 * P.dn n ≤ 13 / 8 := by linarith
    have hP : X.Pe ω T ≤ 13 / 8 * (2 * X.WT ω T + 2 * bb ^ 2) :=
      hPR.trans (mul_le_mul h15 hab (sq_nonneg _) (by norm_num))
    have hu : (T.card : ℝ) ≤ T.card * Real.log n := le_mul_of_one_le_right hd0 (by linarith)
    have hv : (T.card : ℝ) * Real.log X.p ≤ P.A * (T.card * Real.log n) := by
      have := mul_le_mul_of_nonneg_left hlp hd0; linarith
    have hAu : 0 ≤ P.A * (T.card * Real.log n) := by have := P.A_pos; positivity
    have hAt : 0 ≤ P.A * t := by have := P.A_pos; positivity
    unfold P1Par.CN p1_CN
    linarith
  -- (E3′), clause 1
  have hE3a : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
      ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S := by
    intro S hS hSq
    have hQ := hQsup S hS
    have hqt : 0 ≤ P.CN * ((P.q n : ℝ) * Real.log n + t) :=
      mul_nonneg P.CN_pos.le (add_nonneg (mul_nonneg (Nat.cast_nonneg _) (by linarith)) (by linarith))
    have hPe : X.Pe ω S ≤ P.CN * ((P.q n : ℝ) * Real.log n + t) := by
      rcases Nat.eq_zero_or_pos S.card with h0 | h0
      · rw [Finset.card_eq_zero.mp h0, hPe0]; exact hqt
      · refine (hN2 S h0 hSq).trans (mul_le_mul_of_nonneg_left ?_ P.CN_pos.le)
        have : (S.card : ℝ) ≤ P.q n := by exact_mod_cast hSq
        nlinarith [mul_le_mul_of_nonneg_right this (by linarith : (0 : ℝ) ≤ Real.log n)]
    have he : ((n : ℝ) - 1) - 29 * P.K ^ 2 * r ≤ X.e2 ω := by
      have := (abs_le.mp hE1a).1; linarith
    unfold P1Par.eps2
    have h15 : P.CN * ((P.q n : ℝ) * Real.log n + t) ≤
        ((n : ℝ) - 1) * (1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n) := by
      rw [mul_div_assoc', le_div_iff₀ hn0]
      nlinarith [mul_nonneg hqt (show (0 : ℝ) ≤ 0.5 * n - 1.5 by linarith)]
    linarith
  exact ⟨hE1a, hE3a⟩

end Core

/-! ## 2. Concrete quantities on the data space (reduced units `α = 0`, `σ = 1`) -/

section Defs

variable {tr : TruthSeq} {n : ℕ}

/-- `‖𝖶_{S ∪ S₀ ∣ S}‖²` for the conditional whitened block `u_{S ∪ S₀ ∣ S}`. -/
def WGF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  scoreSum tr n ((S ∪ tr.S0 n) \ S).card (S ∪ tr.S0 n) (uCondBlock tr n S (S ∪ tr.S0 n)) D ⬝ᵥ
    scoreSum tr n ((S ∪ tr.S0 n) \ S).card (S ∪ tr.S0 n) (uCondBlock tr n S (S ∪ tr.S0 n)) D

/-- `N_S := ‖(P_{S ∪ S₀} - P_S) e‖²`, `e = Cε`. -/
def NSF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ resC (tr := tr) D -
      colProj (colSub (Xmat D) S) *ᵥ resC (tr := tr) D) ⬝ᵥ
    (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ resC (tr := tr) D -
      colProj (colSub (Xmat D) S) *ᵥ resC (tr := tr) D)

/-- `Δ_S := ‖(P_{S ∪ S₀} - P_S) μ_c‖²`. -/
def DelF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  ((colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S)) *ᵥ muVec D (tr.β n)) ⬝ᵥ
    ((colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S)) *ᵥ muVec D (tr.β n))

/-- `n ε̄²`. -/
def nebF (D : Data n (tr.p n)) : ℝ := (n : ℝ) * resBar (tr := tr) D ^ 2

/-- `θ*_j² = (ŝ_j β*_j)²`. -/
def th2j (D : Data n (tr.p n)) (j : Fin (tr.p n)) : ℝ := thetaVec D (tr.β n) j ^ 2

end Defs

/-- The `P1Par` of a valid `SelPar` (same `s, A, L, c_ψ, κ̄, K, ϰ, c_w`). -/
abbrev toP1Par (pp : SelPar) (hv : pp.Valid) : P1Par where
  s := pp.s
  A := pp.A
  L := pp.L
  cψ := pp.cψ
  κbar := pp.κbar
  K := pp.K
  vk := pp.vk
  cw := pp.cw
  hA := hv.one_le_A
  hL := hv.one_le_L
  hcψ := hv.cψ_pos
  hκbar := hv.κbar_pos
  hK := hv.one_le_K
  hvk1 := hv.one_le_vk
  hvk2 := hv.vk_lt
  hcw := hv.cw_pos

/-- The concrete reduced problem of `DistInst.lean` with a dummy draw space (`Unit`; never used here). -/
def Xr (P : P1Par) (tr : TruthSeq) (n mbar : ℕ) (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A)
    (hS0 : (tr.S0 n).card ≤ P.s) (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n)
    (μ : Measure (Data n (tr.p n))) : RedSetting P n (Data n (tr.p n)) Unit :=
  mkRed P tr n mbar hp2 hpA hS0 hm1 hm2 μ (fun _ => (0 : Measure Unit)) (fun _ => ∅) (fun _ => 1)
    (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0)

/-! ## 3. Deterministic facts -/

section Det

variable {tr : TruthSeq} {n : ℕ}

lemma ycV_eq_smul {p : ℕ} {D : Data n p} (hsy : sy D ≠ 0) : ycV D = sy D • ystd D := by
  funext i
  simp only [ycV, ystd, Pi.smul_apply, smul_eq_mul]
  rw [mul_div_cancel₀ _ hsy]

lemma Qscore_smul {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι] (m : ℕ)
    (A : Matrix ι κ ℝ) (c : ℝ) (Y : ι → ℝ) : Qscore m A (c • Y) = c ^ 2 * Qscore m A Y := by
  rw [Qscore_eq_dot, Qscore_eq_dot, Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul,
    smul_eq_mul]
  ring

/-- `Q_S` in reduced units is the slab score of the centred raw response. -/
lemma QSr_eq_QF {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n))) :
    P1SelInst.QSr D S = QF D S := by
  unfold P1SelInst.QSr P1Inst.QF
  rw [QS_eq_Qscore_colSub, ycV_eq_smul hsy, Qscore_smul]

/-- `‖(I - P_T) y_c‖²` in reduced units. -/
lemma RSr_eq {p : ℕ} {D : Data n p} (hsy : sy D ≠ 0) (T : Finset (Fin p)) :
    P1SelInst.RSr D T =
      (ycV D - colProj (colSub (Xmat D) T) *ᵥ ycV D) ⬝ᵥ (ycV D - colProj (colSub (Xmat D) T) *ᵥ ycV D) := by
  unfold P1SelInst.RSr P1SelInst.PS
  rw [ycV_eq_smul hsy, Matrix.mulVec_smul, ← smul_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul,
    smul_eq_mul]
  ring

/-- `V_S = ‖(P_{S ∪ S₀} - P_S) y_c‖²`. -/
lemma VSr_eq {p : ℕ} {D : Data n p} (hsy : sy D ≠ 0) (S0 S : Finset (Fin p)) :
    P1SelInst.VSr S0 D S =
      ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ycV D) ⬝ᵥ
        ((colProj (colSub (Xmat D) (S ∪ S0)) - colProj (colSub (Xmat D) S)) *ᵥ ycV D) := by
  unfold P1SelInst.VSr
  rw [RSr_eq hsy, RSr_eq hsy, proj_nested_pyth (Xmat D) Finset.subset_union_left (ycV D)]
  have h1 := dot_self_split (colSub (Xmat D) S) (ycV D)
  have h2 := dot_self_split (colSub (Xmat D) (S ∪ S0)) (ycV D)
  linarith

/-- Triangle inequality for the Euclidean length `√(v ⬝ᵥ v)`. -/
lemma sqrt_dot_add_le {ι : Type*} [Fintype ι] (a b : ι → ℝ) :
    Real.sqrt ((a + b) ⬝ᵥ (a + b)) ≤ Real.sqrt (a ⬝ᵥ a) + Real.sqrt (b ⬝ᵥ b) := by
  have hab : a ⬝ᵥ b ≤ Real.sqrt (a ⬝ᵥ a) * Real.sqrt (b ⬝ᵥ b) := (le_abs_self _).trans (abs_dot_le' a b)
  have ha := Real.sq_sqrt (dotSelfNN a)
  have hb := Real.sq_sqrt (dotSelfNN b)
  have h : (a + b) ⬝ᵥ (a + b) = a ⬝ᵥ a + 2 * (a ⬝ᵥ b) + b ⬝ᵥ b := by
    simp only [add_dotProduct, dotProduct_add, dotProduct_comm b a]
    ring
  have hs : 0 ≤ Real.sqrt (a ⬝ᵥ a) + Real.sqrt (b ⬝ᵥ b) := by positivity
  have e : (Real.sqrt (a ⬝ᵥ a) + Real.sqrt (b ⬝ᵥ b)) ^ 2 =
      a ⬝ᵥ a + 2 * (Real.sqrt (a ⬝ᵥ a) * Real.sqrt (b ⬝ᵥ b)) + b ⬝ᵥ b := by
    rw [add_sq, ha, hb]
    ring
  calc Real.sqrt ((a + b) ⬝ᵥ (a + b))
      ≤ Real.sqrt ((Real.sqrt (a ⬝ᵥ a) + Real.sqrt (b ⬝ᵥ b)) ^ 2) :=
        Real.sqrt_le_sqrt (by rw [h, e]; linarith)
    _ = Real.sqrt (a ⬝ᵥ a) + Real.sqrt (b ⬝ᵥ b) := Real.sqrt_sq hs

/-- **(S1) `sqrtV`**: `√Δ_S - √N_S ≤ √V_S` (`y_c = μ_c + e`, triangle inequality). -/
lemma sqrtV_of (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (S : Finset (Fin (tr.p n))) :
    Real.sqrt (DelF D S) - Real.sqrt (NSF D S) ≤ Real.sqrt (P1SelInst.VSr (tr.S0 n) D S) := by
  obtain ⟨M, hM⟩ : ∃ M, M = colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S) :=
    ⟨_, rfl⟩
  have hN : NSF D S = (M *ᵥ resC (tr := tr) D) ⬝ᵥ (M *ᵥ resC (tr := tr) D) := by
    unfold NSF
    rw [← Matrix.sub_mulVec, ← hM]
  have hDl : DelF D S = (M *ᵥ muVec D (tr.β n)) ⬝ᵥ (M *ᵥ muVec D (tr.β n)) := by
    unfold DelF
    rw [← hM]
  have hV : P1SelInst.VSr (tr.S0 n) D S =
      (M *ᵥ muVec D (tr.β n) + M *ᵥ resC (tr := tr) D) ⬝ᵥ
        (M *ᵥ muVec D (tr.β n) + M *ᵥ resC (tr := tr) D) := by
    rw [VSr_eq hsy, ← hM, ycV_eq (by omega) D, Matrix.mulVec_add]
  rw [hN, hDl, hV]
  have key := sqrt_dot_add_le (M *ᵥ muVec D (tr.β n) + M *ᵥ resC (tr := tr) D) (-(M *ᵥ resC (tr := tr) D))
  rw [add_neg_cancel_right, neg_dotProduct, dotProduct_neg, neg_neg] at key
  linarith

/-- **`RS_le`**: `‖(I - P_T) y_c‖² ≤ ‖e‖²` for `T ⊇ S₀`. -/
lemma RS_le_of (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : sy D ≠ 0) {T : Finset (Fin (tr.p n))}
    (hT : tr.S0 n ⊆ T) : P1SelInst.RSr D T ≤ e2F D := by
  rw [RSr_eq hsy]
  have hP : colProj (colSub (Xmat D) T) *ᵥ muVec D (tr.β n) = muVec D (tr.β n) := by
    rw [muc_eq hn D]
    exact colProj_colSub_mulVec_of_subset (Xmat D) hT _
  have hYP : ycV D - colProj (colSub (Xmat D) T) *ᵥ ycV D =
      resC (tr := tr) D - colProj (colSub (Xmat D) T) *ᵥ resC (tr := tr) D := by
    rw [ycV_eq (by omega) D, Matrix.mulVec_add, hP]
    abel
  rw [hYP]
  have hs := dot_self_split (colSub (Xmat D) T) (resC (tr := tr) D)
  have h0 := dotSelfNN (colProj (colSub (Xmat D) T) *ᵥ resC (tr := tr) D)
  unfold e2F
  linarith

/-- `‖y_c‖² ≤ 2‖μ‖² + 2‖e‖²`. -/
lemma yc_le_of (hn : 2 ≤ n) (D : Data n (tr.p n)) :
    P1SelInst.yc2 D ≤ 2 * mu2F D + 2 * e2F D := by
  have h := ycV_dot hn D
  rw [ycV_eq (by omega) D] at h
  have hm : muVec D (tr.β n) ⬝ᵥ muVec D (tr.β n) = mu2F D := dotSelf_eq_sum_sq _
  have hd := dotSelfNN (muVec D (tr.β n) - resC (tr := tr) D)
  have key : (muVec D (tr.β n) + resC (tr := tr) D) ⬝ᵥ (muVec D (tr.β n) + resC (tr := tr) D) +
      (muVec D (tr.β n) - resC (tr := tr) D) ⬝ᵥ (muVec D (tr.β n) - resC (tr := tr) D) =
      2 * (muVec D (tr.β n) ⬝ᵥ muVec D (tr.β n)) + 2 * (resC (tr := tr) D ⬝ᵥ resC (tr := tr) D) := by
    simp only [add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub,
      dotProduct_comm (resC (tr := tr) D) (muVec D (tr.β n))]
    ring
  have hy : P1SelInst.yc2 D = (muVec D (tr.β n) + resC (tr := tr) D) ⬝ᵥ (muVec D (tr.β n) + resC (tr := tr) D) :=
    h.symm
  rw [hy, ← hm]
  unfold e2F
  linarith

/-- **(D10)**, `P1SelAt.D10` form, for every Gram floor `g` on `S₀`. -/
lemma D10_of (hn : 2 ≤ n) {D : Data n (tr.p n)} (hsy : sy D ≠ 0) (J : Finset (Fin (tr.p n))) {g : ℝ}
    (hg : 0 < g) (hmin : g ≤ lambdaMin (gram D (tr.S0 n))) :
    P1SelInst.QSr D (tr.S0 n) - P1SelInst.QSr D (tr.S0 n ∪ J) ≤
      (n : ℝ) / (n + 1) * (chi2F D J + P1SelInst.yc2 D / (((n : ℝ) + 1) * g)) := by
  have hn1 : 1 ≤ n := by omega
  rw [QSr_eq_QF hsy, QSr_eq_QF hsy]
  have hS : tr.S0 n ⊆ tr.S0 n ∪ J := Finset.subset_union_left
  have hmin' : g ≤ lambdaMin ((colSub (Xmat D) (tr.S0 n))ᵀ * colSub (Xmat D) (tr.S0 n)) := by
    rw [gram_eq_Aof] at hmin
    exact hmin
  have h := SmcBvs.D10 hn1 hg (Xmat D) hS (Or.inr hmin') (muVec D (tr.β n)) (resC (tr := tr) D) (ycV D)
    (th0 D) (muc_eq hn D) (ycV_eq hn1 D)
  have hng : (0 : ℝ) < ((n : ℝ) + 1) * g := mul_pos (by positivity) hg
  refine h.trans (mul_le_mul_of_nonneg_left (add_le_add (le_of_eq ?_) ?_) (by positivity))
  · rw [Matrix.sub_mulVec]
    rfl
  · split_ifs with h0
    · exact div_nonneg (mul_nonneg (by have h2 : (2 : ℝ) ≤ n := (by exact_mod_cast hn); linarith)
        (sq_nonneg _)) hng.le
    · rw [ycV_dot hn D]
      exact le_rfl

/-- **(D6)**: if `λ_min(G_{S ∪ S₀}) ≥ g ≥ 0`, then `g θ*_j² ≤ Δ_S` for `j ∈ S₀ ∖ S`. -/
lemma D6_of (hn : 2 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) {g : ℝ} (hg0 : 0 ≤ g)
    (hmin : g ≤ lambdaMin (gram D (S ∪ tr.S0 n))) (j : Fin (tr.p n)) (hj : j ∈ tr.S0 n \ S) :
    g * th2j D j ≤ DelF D S := by
  classical
  obtain ⟨hj0, hjS⟩ := Finset.mem_sdiff.mp hj
  have h0 : tr.S0 n ⊆ S ∪ tr.S0 n := Finset.subset_union_right
  have h1 : S ⊆ S ∪ tr.S0 n := Finset.subset_union_left
  obtain ⟨b, hb⟩ := colProj_mulVec_mem (colSub (Xmat D) S) (muVec D (tr.β n))
  have hmu := muc_eq hn D
  have hP' : colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ muVec D (tr.β n) = muVec D (tr.β n) := by
    rw [hmu]
    exact colProj_colSub_mulVec_of_subset (Xmat D) h0 _
  obtain ⟨u, hu⟩ : ∃ u : ↥(S ∪ tr.S0 n) → ℝ,
      u = padVec (inclSub h0) (th0 D) - padVec (inclSub h1) b := ⟨_, rfl⟩
  have hdiff : (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) - colProj (colSub (Xmat D) S)) *ᵥ muVec D (tr.β n) =
      colSub (Xmat D) (S ∪ tr.S0 n) *ᵥ u := by
    rw [Matrix.sub_mulVec, hP', hb, hmu, colSub_mulVec_eq_pad (Xmat D) h0,
      colSub_mulVec_eq_pad (Xmat D) h1, ← Matrix.mulVec_sub, hu]
  haveI : Nonempty ↥(S ∪ tr.S0 n) := ⟨⟨j, h0 hj0⟩⟩
  have hmin' : g ≤ lambdaMin ((colSub (Xmat D) (S ∪ tr.S0 n))ᵀ * colSub (Xmat D) (S ∪ tr.S0 n)) := by
    rw [gram_eq_Aof] at hmin
    exact hmin
  have hG := (le_lambdaMin_iff (isHermitian_gram _) g).mp hmin' u
  rw [quad_G] at hG
  have e1 : padVec (inclSub h0) (th0 D) ⟨j, h0 hj0⟩ = th0 D ⟨j, hj0⟩ :=
    padVec_apply (inclSub_injective h0) (th0 D) ⟨j, hj0⟩
  have e2 : padVec (inclSub h1) b ⟨j, h0 hj0⟩ = 0 := by
    apply padVec_apply_of_notMem
    rintro ⟨k, hk⟩
    apply hjS
    have hk' := congrArg Subtype.val hk
    simp only [inclSub] at hk'
    rw [← hk']
    exact k.2
  have huj : u ⟨j, h0 hj0⟩ = thetaVec D (tr.β n) j := by
    rw [hu, Pi.sub_apply, e1, e2, sub_zero]
    rfl
  have hsingle : u ⟨j, h0 hj0⟩ ^ 2 ≤ u ⬝ᵥ u := by
    rw [dotSelf_eq_sum_sq]
    exact Finset.single_le_sum (f := fun k => u k ^ 2) (fun k _ => sq_nonneg _) (Finset.mem_univ _)
  have hDl : DelF D S = (colSub (Xmat D) (S ∪ tr.S0 n) *ᵥ u) ⬝ᵥ (colSub (Xmat D) (S ∪ tr.S0 n) *ᵥ u) := by
    unfold DelF
    rw [hdiff]
  unfold th2j
  rw [hDl, ← huj]
  exact (mul_le_mul_of_nonneg_left hsingle hg0).trans hG

/-- **`ℰ₂(q)` in the `gram_E2` form** (the computation of `Design/B2.gram_floor`): on `ℰ₃(q, δ)`, for `|T| ≤ q`
and `c ∈ ℝ^T` there is `w` supported on `T` with `‖c‖²/2 ≤ ‖w‖²` and `(n/2) Var(wᵀζ) ≤ cᵀ G_T c`. -/
theorem gramE2_of {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hs0q : (tr.S0 n).card ≤ q) (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (T : Finset (Fin (tr.p n))) (hTq : T.card ≤ q) (c : T → ℝ) :
    ∃ w : Fin (tr.p n) → ℝ, (∀ j, j ∉ T → w j = 0) ∧ (∑ i, c i ^ 2) / 2 ≤ ∑ j, w j ^ 2 ∧
      (n : ℝ) / 2 * variance (tr.wz n w) (tr.Px n) ≤ c ⬝ᵥ (gram D T *ᵥ c) := by
  classical
  obtain ⟨hE1, hE2, -⟩ := lemE3_ii hn hq hs0q hδ0 hδ1 hE hL2 hvar
  have hn1 : 1 ≤ n := by omega
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hσ : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (hvar j)
  have hd0 : ∀ j, 0 < dcol D j := by
    intro j
    have h1 : 0 ≤ dcol D j := Real.sqrt_nonneg _
    have h2 := (hE1 j).1
    have h3 : 0 < tr.sd n j ^ 2 := by have := hσ j; positivity
    rcases h1.eq_or_lt with h | h
    · rw [← h] at h2; nlinarith
    · exact h
  -- the padded coefficient vector
  set ũ : T → ℝ := fun j => tr.sd n j / dcol D j * c j with hũ
  set w : Fin (tr.p n) → ℝ := padVec (Subtype.val : T → Fin (tr.p n)) ũ with hw
  have hinj : Function.Injective (Subtype.val : T → Fin (tr.p n)) := Subtype.val_injective
  have hwT : ∀ j, j ∉ T → w j = 0 := fun j hj =>
    padVec_apply_of_notMem ũ (by rintro ⟨i, hi⟩; exact hj (by rw [← hi]; exact i.2))
  have hsup : supSize w ≤ q := by
    unfold supSize
    refine le_trans (Finset.card_le_card ?_) hTq
    intro j hj
    rw [Finset.mem_filter] at hj
    by_contra hjT
    exact hj.2 (hwT j hjT)
  set zbar : Fin (tr.p n) → ℝ := fun j => (∑ i, zrow (tr.mean n) (tr.sd n) D i j) / n with hzbar
  set a : ℝ := -∑ j, w j * zbar j with ha
  have hrow : ∀ i, (colSub (Xmat D) T *ᵥ c) i = a + ∑ j, w j * zrow (tr.mean n) (tr.sd n) D i j := by
    intro i
    have e1 : ∑ j, w j * zrow (tr.mean n) (tr.sd n) D i j = ∑ k : T, ũ k * zrow (tr.mean n) (tr.sd n) D i k :=
      sum_pad hinj ũ (fun j t => t * zrow (tr.mean n) (tr.sd n) D i j) (fun j => by simp)
    have e2 : ∑ j, w j * zbar j = ∑ k : T, ũ k * zbar k :=
      sum_pad hinj ũ (fun j t => t * zbar j) (fun j => by simp)
    rw [e1, ha, e2, ← Finset.sum_neg_distrib]
    rw [← Finset.sum_add_distrib]
    simp only [Matrix.mulVec, dotProduct, colSub, Matrix.submatrix_apply, id]
    refine Finset.sum_congr rfl fun k _ => ?_
    have hk := hσ k
    have hdk := hd0 k
    have h := zrow_sub_mean (tr.mean n) (tr.sd n) D hn1 k hk.ne' i
    have h' : -(ũ k * zbar k) + ũ k * zrow (tr.mean n) (tr.sd n) D i k
        = ũ k * (zrow (tr.mean n) (tr.sd n) D i k - zbar k) := by ring
    have hX : Xmat D i k = (xcol D k i - xbar D k) / dcol D k := rfl
    rw [h', hũ]
    simp only [hzbar]
    rw [h]
    show Xmat D i k * c k = _
    rw [hX]
    field_simp
  have hE := hE2 a w hsup
  have hsq : (colSub (Xmat D) T *ᵥ c) ⬝ᵥ (colSub (Xmat D) T *ᵥ c)
      = ∑ i, (a + ∑ j, w j * zrow (tr.mean n) (tr.sd n) D i j) ^ 2 := by
    simp only [dotProduct]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hrow, sq]
  have hww : w ⬝ᵥ w = ũ ⬝ᵥ ũ := pad_dot hinj ũ
  have hratio : (1 / 2) * (c ⬝ᵥ c) ≤ ũ ⬝ᵥ ũ := by
    simp only [dotProduct]
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k _ => ?_
    have hk := hσ k
    have hdk := hd0 k
    have h2 := (hE1 k).2
    have : ũ k * ũ k = (tr.sd n k / dcol D k) ^ 2 * (c k * c k) := by rw [hũ]; ring
    rw [this]
    have hq2 : 1 / 2 ≤ (tr.sd n k / dcol D k) ^ 2 := by
      rw [div_pow, le_div_iff₀ (by positivity)]
      linarith
    nlinarith [mul_self_nonneg (c k)]
  refine ⟨w, hwT, ?_, ?_⟩
  · have h1 : ∑ i, c i ^ 2 = c ⬝ᵥ c := (dotSelf_eq_sum_sq c).symm
    have h2 : ∑ j, w j ^ 2 = w ⬝ᵥ w := (dotSelf_eq_sum_sq w).symm
    rw [h1, h2, hww]
    linarith
  · have hv := variance_wzs (Px := tr.Px n) hL2 w
    rw [wzs_eq, Gam_eq] at hv
    rw [hv, gram_eq_Aof, Aof_eq_colSub, quad_G, hsq]
    have hmul : (1 / 2) * (a ^ 2 + w ⬝ᵥ Matrix.of (tr.corr n) *ᵥ w) ≤
        (n : ℝ)⁻¹ * (∑ i, (a + ∑ j, w j * zrow (tr.mean n) (tr.sd n) D i j) ^ 2) := hE
    have h3 := mul_le_mul_of_nonneg_left hmul hnpos.le
    rw [mul_inv_cancel_left₀ hnpos.ne'] at h3
    have ha2 : 0 ≤ (n : ℝ) * a ^ 2 := by positivity
    nlinarith [h3, ha2]

end Det

/-! ## 4. Lemma SC(b) for the conditional block `u_{S ∪ S₀ ∣ S}` -/

section SC

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Pd : ∀ n, Measure (Data n (tr.p n))}
  {n : ℕ}

lemma WGF_nonneg (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 0 ≤ WGF D S := dotSelfNN _

/-- Lemma SC(b) for `‖𝖶_{S ∪ S₀ ∣ S}‖²` (dimension `|S₀ ∖ S|`). -/
lemma SCbG_of (hPD : CorrPosDefHyp tr) (hCP : CandidateProjection tr Q Pd)
    (hσ : tr.σ n = 1) {L K vk : ℝ} {q : ℕ} (hL : 1 ≤ L) (hK : 1 ≤ K) (hvk : 1 ≤ vk) (hn : 1 ≤ n)
    (hSG : SubGaussianWin tr L q n) (hR2 : ScoreVarWin tr Q vk q n) (hR1 : SubGaussianResidual tr Q K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (S : Finset (Fin (tr.p n))) (hS1 : 1 ≤ (tr.S0 n \ S).card) (hq : (S ∪ tr.S0 n).card ≤ q) :
    SCbTail (Pd n) vk (bSC L K) n (tr.S0 n \ S).card (fun D => WGF D S) := by
  have hd : ((S ∪ tr.S0 n) \ S).card = (tr.S0 n \ S).card := by rw [Finset.union_sdiff_left]
  refine SCbTail_congr hd ?_
  intro x R0 hx hR0 hR0n
  subst hR0
  exact lemSC_tail P1Bridge.lemBHyp_holds P1Bridge.sphereNetHyp_holds hCP hσ hL hK hvk hn hSG hR2 hR1 hL2
    (uCondBlock_whitened (Aset := S) (hPD n (S ∪ tr.S0 n))) hq (by rw [hd]; exact hS1) hx hR0n

end SC

/-! ## 5. The non-posterior inputs `CoreIn` for the concrete reduced problem -/

theorem coreIn_Xr (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (n mbar : ℕ)
    (hCP : CandidateProjection tr Q Pd) (hσ : ∀ n, tr.σ n = 1) (hsg : SubGaussian tr P.L)
    (hres : SubGaussianResidual tr Q P.K)
    (hn3 : 3 ≤ n) (hq1 : 1 ≤ P.q n) (hsmq : P.s + mbar ≤ P.q n)
    (hSG : SubGaussianWin tr P.L (P.q n) n) (hR2 : ScoreVarWin tr Q P.vk (P.q n) n)
    (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s)
    (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) :
    CoreIn (Xr P tr n mbar hp2 hpA hS0 hm1 hm2 (Pd n)) := by
  have hn1 : 1 ≤ n := by omega
  have hp1 : 1 ≤ tr.p n := by omega
  have hL2 := hsg.memLp_two n
  have hPD : CorrPosDefHyp tr := P1Bridge.corrPosDefHyp_of_cp hCP
  have hunion : ∀ J : Finset (Fin (tr.p n)), J.card ≤ mbar → (tr.S0 n ∪ J).card ≤ P.q n :=
    fun J hJ => (Finset.card_union_le _ _).trans (by omega)
  exact
  { E3prob := fun t ht hδ =>
      lemE3_prob P1Bridge.lemBHyp_holds P1Bridge.sphereNetHyp_holds hPD hCP P.hL hn3 hq1 hp1 ht hSG hL2 hδ
    Bb := fun τ hτ hτ1 => Bb_conc hCP (hσ n) P.hK hres hn1 τ hτ hτ1
    Bc := fun τ hτ => Bc_conc hCP (hσ n) P.hK hres τ hτ
    SCbT := fun T hT1 hTq =>
      SCbT_of hPD hCP (hσ n) P.hL P.hK P.hvk1 hn1 hSG hR2 hres hL2 T hT1 hTq
    SCbJ := fun J hJ hJ1 hJm =>
      SCbJ_of hPD hCP (hσ n) P.hL P.hK P.hvk1 hn1 hSG hR2 hres hL2 J hJ hJ1 (hunion J hJm) }

/-! ## 6. The residual structure at one `n` -/

/-- **`SelResid` at one sample size** `n` past the thresholds `n_I` (`CondABC`), `n_II` (`NII`) and the onsets of
A4, A5, (R2) on the window `q`. -/
theorem selResid_at (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ)
    (hCP : CandidateProjection tr Q Pd) (hσ : ∀ n, tr.σ n = 1) (hsp : Sparsity tr pp.s)
    (hs1 : ∀ n : ℕ, 1 ≤ (tr.S0 n).card) (hdim : Dimension tr pp.A) (hsg : SubGaussian tr pp.L)
    (hsnr : BoundedSNR tr pp.κbar) (hres : SubGaussianResidual tr Q pp.K)
    (hmbar : ∀ n : ℕ, (pp.s : ℝ) ≤ pp.cw * Real.log n → pp.s ≤ mbar n ∧ (mbar n : ℝ) ≤ pp.cw * Real.log n)
    (n : ℕ) (hABC : (toP1Par pp hv).CondABC n) (hNII : P1Sel.NII pp n) (hn3 : 3 ≤ n)
    (hsl : (pp.s : ℝ) ≤ pp.cw * Real.log n) (hq1 : 1 ≤ P1Sel.qw pp n)
    (hsmq : ∀ m : ℕ, (m : ℝ) ≤ pp.cw * Real.log n → pp.s + m ≤ P1Sel.qw pp n)
    (hSG : SubGaussianWin tr pp.L (P1Sel.qw pp n) n) (hR2 : ScoreVarWin tr Q pp.vk (P1Sel.qw pp n) n)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P1Sel.qw pp n →
      pp.cψ ≤ n * lambdaMin (corrMat tr n T)) :
    Nonempty (P1SelInst.SelResid pp n (tr.p n) (tr.S0 n) (mbar n) (Pd n) (fun j => tr.beff n j)
      (fun w => variance (tr.wz n w) (tr.Px n))) := by
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  obtain ⟨hp2, hpA⟩ := hdim.bounds n hn2
  have hp1 : 1 ≤ tr.p n := by omega
  have hS0 : (tr.S0 n).card ≤ pp.s := hsp.card_S0_le n
  obtain ⟨hm1, hm2⟩ := hmbar n hsl
  have hsm : pp.s + mbar n ≤ P1Sel.qw pp n := hsmq (mbar n) hm2
  have hs0q : (tr.S0 n).card ≤ P1Sel.qw pp n := by omega
  have hL2 := hsg.memLp_two n
  have hvar := hsg.var_pos n
  have hPD : CorrPosDefHyp tr := P1Bridge.corrPosDefHyp_of_cp hCP
  have hl8 : 8 ≤ Real.log n := (toP1Par pp hv).log_ge_8 hABC
  have hl1 : 1 ≤ Real.log n := by linarith
  have hl2 : Real.log n ≤ Real.log n ^ 2 := by nlinarith
  have hδ0 : 0 ≤ (toP1Par pp hv).dn n := (toP1Par pp hv).dn_nonneg n
  have hδ8 : (toP1Par pp hv).dn n ≤ 1 / 8 := hABC.b_d
  have hb : 0 < P1Sel.bsc pp := by linarith [P1Sel.Valid.bsc_ge hv]
  have hunionJ : ∀ J : Finset (Fin (tr.p n)), J.card ≤ mbar n → (tr.S0 n ∪ J).card ≤ P1Sel.qw pp n :=
    fun J hJ => (Finset.card_union_le _ _).trans (by omega)
  have hsj : pp.s + j0kappa pp.A pp.vk (tr.S0 n).card ≤ P1Sel.qw pp n :=
    hNII.sj_le (tr.S0 n).card (Finset.mem_Icc.mpr ⟨hs1 n, hS0⟩)
  have hunionS : ∀ S ∈ P1Sel.undJ (tr.p n) (tr.S0 n) (j0kappa pp.A pp.vk (tr.S0 n).card),
      (S ∪ tr.S0 n).card ≤ P1Sel.qw pp n := by
    intro S hS
    obtain ⟨-, hcard⟩ := P1Sel.mem_undJ.mp hS
    have hu := Finset.card_union_le (S \ tr.S0 n) (tr.S0 n)
    rw [Finset.sdiff_union_self_eq_union] at hu
    omega
  -- the concrete reduced problem and its good event at `t = log n`
  set X := Xr (toP1Par pp hv) tr n (mbar n) hp2 hpA hS0 hm1 hm2 (Pd n) with hX
  have hcore : CoreIn X :=
    coreIn_Xr (toP1Par pp hv) tr Q Pd n (mbar n) hCP hσ hsg hres hn3 hq1 hsm hSG hR2 hp2 hpA hS0 hm1 hm2
  have hprob := good_compl_le hABC hcore hl1 hl2
  -- per-data-set facts on the good event
  have hE3d : ∀ D, X.good (Real.log n) D → EventE3 tr n (P1Sel.qw pp n) ((toP1Par pp hv).dn n) D := by
    intro D hD
    have h0 : EventE3 tr n (P1Sel.qw pp n) (deltaE3 pp.L n (tr.p n) (P1Sel.qw pp n) (Real.log n)) D :=
      (good_unfold hD).1
    exact E3_mono ((toP1Par pp hv).deltaE3_le hn1 hp1 hpA hl2) h0
  have hcons := fun D (hD : X.good (Real.log n) D) =>
    lemE3_ii_consequences hn3 hq1 hδ0 hδ8 hv.cψ_pos hv.κbar_pos.le (hE3d D hD) hL2 hvar hA5 hs0q hsnr
  have heps : (toP1Par pp hv).eps2 n (Real.log n) = P1Sel.dtil pp n := by
    have h1 : (toP1Par pp hv).eps1 n (Real.log n) = P1Sel.eps1 pp n := rfl
    have h2 : (toP1Par pp hv).CN = P1Sel.CN pp := rfl
    have h3 : ((toP1Par pp hv).q n : ℝ) = (P1Sel.qw pp n : ℝ) := rfl
    have h4 : P1Sel.lg n = Real.log n := rfl
    show (toP1Par pp hv).eps1 n (Real.log n) +
        1.5 * (toP1Par pp hv).CN * (((toP1Par pp hv).q n : ℝ) * Real.log n + Real.log n) / n =
      P1Sel.eps1 pp n + 1.5 * P1Sel.CN pp * ((P1Sel.qw pp n : ℝ) + 1) * P1Sel.lg n / n
    rw [h1, h2, h3, h4]
    ring
  have htier : ∀ D, X.good (Real.log n) D →
      |e2F D - ((n : ℝ) - 1)| ≤ 29 * pp.K ^ 2 * Real.sqrt (n * Real.log n) ∧
      ∀ S : Finset (Fin (tr.p n)), tr.S0 n ⊆ S → S.card ≤ P1Sel.qw pp n →
        ((n : ℝ) - 1) * (1 - P1Sel.dtil pp n) ≤ QF D S := by
    intro D hD
    have hE := hE3d D hD
    obtain ⟨h1, h2⟩ := tier1_part hABC hl1 hl2 hD (e2F_eq hn1 D) (fun T => WTF_nonneg D T)
      (fun S h => QF_sup hn2 D h) (PeF_empty D)
      (fun T _ hTq => PRT_of hPD hn3 hq1 hδ0 hδ8 hE hL2 hvar T hTq)
    refine ⟨h1, fun S hS hSq => ?_⟩
    have h := h2 S hS hSq
    rw [heps] at h
    exact h
  have hsy : ∀ D, X.good (Real.log n) D → 0 < sy D := by
    intro D hD
    have hQ := (htier D hD).2 (tr.S0 n) (Finset.Subset.refl _) hs0q
    have hle : QF D (tr.S0 n) ≤ ycV D ⬝ᵥ ycV D := by
      have h := Qscore_le_J hn1 (colSub (Xmat D) (tr.S0 n)) (ycV D) 0
      simp only [Matrix.mulVec_zero, sub_zero, zero_dotProduct, zero_div, add_zero] at h
      exact h
    rw [ycV_dot hn2 D] at hle
    have hdt : P1Sel.dtil pp n ≤ 1 / 2 := hNII.dtil_le
    have hN1 : (2 : ℝ) ≤ (n : ℝ) - 1 := by
      have : (3 : ℝ) ≤ n := by exact_mod_cast hn3
      linarith
    have hprod : 0 ≤ ((n : ℝ) - 1) * (1 / 2 - P1Sel.dtil pp n) :=
      mul_nonneg (by linarith) (by linarith)
    have hpos : 0 < ((n : ℝ) - 1) * sy D ^ 2 := by nlinarith
    have h0 : 0 ≤ sy D := by unfold sy ssd; exact Real.sqrt_nonneg _
    rcases h0.eq_or_lt with h | h
    · rw [← h] at hpos
      norm_num at hpos
    · exact h
  have hsqneb : ∀ D : Data n (tr.p n), Real.sqrt (nebF D) = Real.sqrt n * |resBar (tr := tr) D| := by
    intro D
    unfold nebF
    rw [Real.sqrt_mul hn0.le, Real.sqrt_sq_eq_abs]
  refine ⟨
    { Ecal := {D | X.good (Real.log n) D}
      e2 := fun D => e2F D
      mu2 := fun D => mu2F D
      nebar2 := nebF
      NS := NSF
      DelS := DelF
      chi2 := fun D J => chi2F D J
      WJ := fun D J => WJF D J
      WT := fun D T => WTF D T
      WG := WGF
      th2 := th2j
      prob_Ecal := ?_
      notExc := ?_
      allRet := ?_
      DG := ?_
      gram_E2 := ?_
      th2_ge := ?_
      E1 := ?_
      E_mu := ?_
      yc_le := ?_
      E3 := ?_
      S_T := ?_
      S_J := ?_
      N1 := ?_
      PR_J := ?_
      PR_S := ?_
      WT_empty := fun D => WTF_empty D
      D10 := ?_
      RS_le := ?_
      D6 := ?_
      sqrtV := ?_
      e2_nonneg := fun D _ => dotSelfNN _
      NS_nonneg := fun D _ S => dotSelfNN _
      DelS_nonneg := fun D _ S => dotSelfNN _
      chi2_nonneg := fun D _ J => chi2F_nonneg D J
      WT_nonneg := fun D _ T => WTF_nonneg D T
      nebar2_nonneg := fun D _ => by unfold nebF; positivity
      WJ_nonneg := fun D _ J => WJF_nonneg D J
      WG_nonneg := fun D _ S => WGF_nonneg D S
      SCb := ?_
      SCc := ?_
      WJ_meas := fun J => WJF_meas J }⟩
  -- prob_Ecal: `P(ℰᶜ) ≤ 9 e^{-log n} = 9/n`
  · have e : Real.exp (-Real.log n) = 1 / (n : ℝ) := by
      rw [Real.exp_neg, Real.exp_log hn0, one_div]
    rw [e, show (9 : ℝ) * (1 / (n : ℝ)) = 9 / n by ring] at hprob
    have hset : {D : Data n (tr.p n) | X.good (Real.log n) D}ᶜ = {D | ¬ X.good (Real.log n) D} := rfl
    rw [hset]
    exact hprob
  -- notExc
  · intro D hD hex
    obtain ⟨-, hpret, -⟩ := hcons D hD
    have hs := hsy D hD
    rcases hex with h | h
    · rw [hpret] at h
      omega
    · have h0 : sy D = 0 := ssd_eq_zero_of_const hn1 h
      rw [h0] at hs
      exact lt_irrefl 0 hs
  -- allRet
  · intro D hD j
    obtain ⟨-, hpret, -⟩ := hcons D hD
    have hu : retained D = Finset.univ :=
      Finset.eq_univ_of_card _ (by rw [Fintype.card_fin]; exact hpret)
    have hj : j ∈ retained D := by rw [hu]; exact Finset.mem_univ j
    unfold retained at hj
    classical
    exact (Finset.mem_filter.mp hj).2
  -- DG
  · intro D hD S J hd hSJ
    obtain ⟨-, -, -, -, hDG, -⟩ := hcons D hD
    exact hDG hd hSJ
  -- gram_E2
  · intro D hD T hT c
    exact gramE2_of hn3 hq1 hs0q hδ0 hδ8 (hE3d D hD) hL2 hvar T hT c
  -- th2_ge
  · intro D hD j
    obtain ⟨-, -, hvj, -⟩ := hcons D hD
    have h := (hvj j).1
    have hs : tr.sd n j ^ 2 = tr.var n j := Real.sq_sqrt (hvar j).le
    show tr.beff n j ^ 2 / 2 ≤ thetaVec D (tr.β n) j ^ 2
    unfold TruthSeq.beff thetaVec
    rw [hσ n, div_one, mul_pow, mul_pow, sq_abs, hs]
    have h2 := mul_le_mul_of_nonneg_left h (sq_nonneg (tr.β n j))
    linarith
  -- E1
  · intro D hD
    exact (htier D hD).1
  -- E_mu
  · intro D hD
    obtain ⟨-, -, -, -, -, hmu, -⟩ := hcons D hD
    rw [hσ n, one_pow, mul_one] at hmu
    exact hmu
  -- yc_le
  · intro D _
    exact yc_le_of hn2 D
  -- E3
  · intro D hD S hS hSq
    rw [QSr_eq_QF (hsy D hD).ne']
    exact (htier D hD).2 S hS hSq
  -- S_T
  · intro D hD T hT1 hTq
    exact (good_unfold hD).2.2.1 T hT1 hTq
  -- S_J
  · intro D hD J hJ
    obtain ⟨hd, h0, hm⟩ := P1Sel.mem_supJ.mp hJ
    exact (good_unfold hD).2.2.2 J hd h0 hm
  -- N1
  · intro D hD
    exact (good_unfold hD).2.1.2
  -- PR_J
  · intro D hD J hJ
    obtain ⟨hd, h0, hm⟩ := P1Sel.mem_supJ.mp hJ
    have h := PRJ_of hPD hn3 hq1 hδ0 hδ8 (hE3d D hD) hL2 hvar J (hunionJ J hm)
    have e : 2 * (toP1Par pp hv).dn n * Real.sqrt n * |resBar (tr := tr) D| =
        2 * (toP1Par pp hv).dn n * Real.sqrt (nebF D) := by
      rw [hsqneb D]
      ring
    rw [e] at h
    exact h
  -- PR_S
  · intro D hD S hS
    have h := lemPR hPD hn3 hq1 hδ0 hδ8 (hE3d D hD) hL2 hvar
      (Finset.subset_union_left : S ⊆ S ∪ tr.S0 n) (hunionS S hS)
    rw [← hsqneb D] at h
    exact h
  -- D10
  · intro D hD J _ g hg hmin
    exact D10_of hn2 (hsy D hD).ne' J hg hmin
  -- RS_le
  · intro D hD T hT
    exact RS_le_of hn2 (hsy D hD).ne' hT
  -- D6
  · intro D hD S hmin j hj
    have hg0 : 0 ≤ P1Sel.NN n * P1Sel.φ0 pp ^ 2 := by
      have : (0 : ℝ) ≤ P1Sel.NN n := by
        unfold P1Sel.NN
        have : (2 : ℝ) ≤ n := by exact_mod_cast hn2
        linarith
      exact mul_nonneg this (sq_nonneg _)
    exact D6_of hn2 D S hg0 hmin j hj
  -- sqrtV
  · intro D hD S
    exact sqrtV_of hn2 (hsy D hD).ne' S
  -- SCb
  · intro S hS x hx hrad
    obtain ⟨hne, -⟩ := P1Sel.mem_undJ.mp hS
    have hT := SCbG_of (Pd := Pd) hPD hCP (hσ n) hv.one_le_L hv.one_le_K hv.one_le_vk hn1 hSG hR2 hres hL2
      S (Finset.card_pos.mpr hne) (hunionS S hS)
    have hc : 0 ≤ Real.sqrt n / (6 * P1Sel.bsc pp ^ 3) :=
      div_nonneg (Real.sqrt_nonneg _) (mul_pos (by norm_num) (pow_pos hb 3)).le
    have hR0n : Real.sqrt (16 * pp.vk * (2 * ((tr.S0 n \ S).card : ℝ) + x)) ≤
        Real.sqrt n / (6 * P1Sel.bsc pp ^ 3) := by
      calc Real.sqrt (16 * pp.vk * (2 * ((tr.S0 n \ S).card : ℝ) + x))
          ≤ Real.sqrt ((Real.sqrt n / (6 * P1Sel.bsc pp ^ 3)) ^ 2) := Real.sqrt_le_sqrt hrad
        _ = Real.sqrt n / (6 * P1Sel.bsc pp ^ 3) := Real.sqrt_sq hc
    exact hT x _ hx rfl hR0n
  -- SCc
  · intro J hJ R0 lm hR0 h4 hR0n hl0 hl1 hlk
    obtain ⟨hd, -, hm⟩ := P1Sel.mem_supJ.mp hJ
    have hC := SCcJ_of (Pd := Pd) hPD hCP (hσ n) hv.one_le_L hv.one_le_K hv.one_le_vk hn1 hSG hR2 hres hL2
      J hd (hunionJ J hm)
    have hbb : P1Sel.bsc pp = bSC pp.L pp.K := rfl
    have h := hC R0 lm h4 hR0.le hR0n hl0 hl1 hlk
    rw [hbb]
    calc ∫⁻ D, ENNReal.ofReal (if WJF D J ≤ R0 ^ 2 then Real.exp (lm * WJF D J / 2) else 0) ∂(Pd n)
        = ∫⁻ D, ENNReal.ofReal (Real.exp (lm * WJF D J / 2) * (if WJF D J ≤ R0 ^ 2 then 1 else 0)) ∂(Pd n) :=
          lintegral_congr fun D => by split_ifs <;> simp
      _ ≤ _ := h
      _ = _ := by rw [neg_div, neg_mul]

/-! ## 7. Main results -/

/-- **The residual instantiation of Part I(ii) holds.** -/
theorem p1SelResidInstantiation_holds : P1SelInst.P1SelResidInstantiation := by
  intro pp hv tr Q Pd mbar hCP hα hσ hsp hs1 hdim hsg hnnc hsnr hres hsv hfl hmbar
  obtain ⟨nI, hnI⟩ := (toP1Par pp hv).exists_nI
  obtain ⟨nA, hnA⟩ := exists_nA (toP1Par pp hv) tr Q hsg hnnc hsv
  obtain ⟨nII, hnII⟩ := P1Sel.exists_nII hv
  refine ⟨max nI (max nA nII), fun n hn => ?_⟩
  have hnI' : nI ≤ n := le_trans (le_max_left _ _) hn
  have hnA' : nA ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hnII' : nII ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  obtain ⟨h3, -, hsl, hq1, hsmq, hSG, hR2, hA5⟩ := hnA n hnA'
  exact selResid_at pp hv tr Q Pd mbar hCP hσ hsp hs1 hdim hsg hsnr hres hmbar n (hnI n hnI').1
    (hnII n hnII') h3 hsl hq1 hsmq hSG hR2 hA5

/-- **`P1SelInstantiation` holds** (no hypotheses). -/
theorem p1SelInstantiation_holds : P1Bridge.P1SelInstantiation :=
  P1SelInst.p1SelInstantiation_of_resid p1SelResidInstantiation_holds

/-- **Corollary 2G, Part I(ii)**, exact signed type of `SmcBvs.cor2g_part1_select`, unconditional. -/
theorem cor2g_part1_select_uncond (sC : ℕ) (A varkappa : ℝ)
    (hA : 1 ≤ A) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A)) :
    (∃ CselKappa : ℝ, 0 < CselKappa ∧
      ∀ (L cψ κbar K φ Cβ : ℝ),
        1 ≤ L → 0 < cψ → 0 < κbar → 1 ≤ K → 0 < φ → φ ≤ 1 → CselKappa < Cβ →
        ∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ,
          ∀ (cw : ℝ), 0 < cw →
          ∀ (mbar : ℕ → ℕ),
            (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) →
          ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
            (P : ∀ n, Measure (Data n (tr.p n))),
            CandidateProjection tr Q P →
            Sparsity tr sC →
            (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
            Dimension tr A →
            SubGaussian tr L →
            NoNearCollinearity tr cψ →
            BoundedSNR tr κbar →
            SubGaussianResidual tr Q K →
            BoundedScoreVar tr Q varkappa →
            SmallSetFloorKappa tr A varkappa φ →
            -- (a) inclusion of strong candidates
            (∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
              P n {D | Exceptional D ∨
                  Kε * rNKappa n (tr.p n) varkappa <
                    1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
                ≤ ENNReal.ofReal ε) ∧
            -- (b) exact selection in probability and HPM^w = MPM^w = S₀^𝒞 → 1
            (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
              ∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
                P n {D | Exceptional D ∨
                    Kε * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)}
                  ≤ ENNReal.ofReal ε ∧
                ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
                  (∀ D, ¬ Exceptional D → IsHPMCap D (mbar n) (hpm D)) →
                  P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n}
                    ≤ ENNReal.ofReal ε)) ∧
    -- (b) deterministic PIP bound on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n m : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n),
        |pipCap D m j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModelCap D m (tr.S0 n)) :=
  P1Bridge.cor2g_part1_select_impl_of_inst p1SelInstantiation_holds sC A varkappa hA hvk1 hvk2

end P1SelResid
end Cor2G
end SmcBvs
