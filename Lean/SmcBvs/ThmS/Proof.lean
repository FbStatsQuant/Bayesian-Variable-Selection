import SmcBvs.ThmS.Integrate
import SmcBvs.ThmS.FD.Main

/-!
# Proof of Theorem 2 (`thm_th_select`) and Corollary 1 (`cor_fixed_effects`) (`THM2.md` §4 Part D, Steps 5–7)

Both statements are moved here, text unchanged, from `ThmS/Statement.lean` (a Lean theorem is proved in the file
that states it; names and namespace are unchanged).

Constants: `C_E`, `n_E` from (D.1) (`TS.PD.expectation_bound`, Theorem FD `TS.thmFD` at `M = 2κ̄`, `φ₀ = φ/2`,
`g₀ = c_ψ/8`, `c = C_β²/16`); `K_ε = C_E/ε` and `n'_ε = max{n_E, N_ε}` with `C_E r_n < ε` for `n ≥ N_ε` (THM2 note 7;
`N_ε` from `r_n → 0`, not necessarily the least such index). Steps 5–6: outer Markov (`TS.outer_markov`) on the event
`{loss ≥ K_ε r_n}` (an excluded data set has loss `1 > K_ε r_n`), Lemma A.6 (`TS.one_sub_pip_le`,
`TS.hpm_mpm_of_half`) and Markov at `1/2` for HPM = MPM = S₀. Step 7: Corollary 1 is Theorem 2 at
`C_β = C_sel + 1`, with (i) from `TS.cor_item1`.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs

namespace TS
namespace PD

/-- Markov for a real loss with an outer-expectation bound: every set on which the loss is `≥ t > 0` has outer
probability `≤ b/t`. -/
lemma markov_real {α : Type*} [MeasurableSpace α] {μ : Measure α} {f : α → ℝ} {b t : ℝ}
    (h : OuterExpLE μ (fun x => ENNReal.ofReal (f x)) (ENNReal.ofReal b)) (ht : 0 < t) (E : Set α)
    (hE : ∀ x ∈ E, t ≤ f x) : μ E ≤ ENNReal.ofReal (b / t) := by
  have h1 : μ E ≤ μ {x | ENNReal.ofReal t ≤ ENNReal.ofReal (f x)} :=
    measure_mono fun x hx => ENNReal.ofReal_le_ofReal (hE x hx)
  refine h1.trans ((outer_markov h (ENNReal.ofReal_pos.2 ht).ne' ENNReal.ofReal_ne_top).trans ?_)
  rw [ENNReal.ofReal_div_of_pos ht]

/-- `C_E r_n < ε` from an index on. -/
lemma exists_rate_index {CE ε : ℝ} (hCE : 0 < CE) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → CE * rN n < ε := by
  have h := tendsto_rN.eventually (gt_mem_nhds (div_pos hε hCE))
  obtain ⟨N, hN⟩ := eventually_atTop.1 h
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  rw [lt_div_iff₀ hCE] at this
  linarith

end PD
end TS

/-- **Theorem 2 (`thm:select`, selection consistency).** `THM2.md` §1.2, signed 2026-12-06. Fixed constants
`s, A ≥ 1, L ≥ 1, c_ψ > 0, κ̄ > 0, φ ∈ (0,1]` and `C_β > C_sel(s,A)`.

1. **(a), `O_P` form, and (b), `O_P` form** ("Meaning of `O_P`"): for every `ε > 0` there are `K_ε`, `n'_ε` (chosen
   before the law, so depending only on `ε` and the constants) such that for every law satisfying the assumptions:
   in (a), for every `n ≥ max{n_{C_q+1}, n'_ε}`, the failure probability of `Π(S ⊇ J_n ∣ Dₙ) = 1 - O_P(r_n)` and of
   `max_{j∈J_n}(1 - PIP_j) = O_P(r_n)` is at most `ε`; in (b), if A7′(b) holds from `n_β` on, for every
   `n ≥ max{n_{C_q+1}, n_β, n'_ε}` the failure probability of `1 - Π(S₀ ∣ Dₙ) = O_P(r_n)` is at most `ε`.
2. **(a), last sentence:** if `J_n = ∅`, `Π(S ⊇ J_n ∣ Dₙ) = 1` on every data set with a defined posterior.
3. **(b), inclusion probabilities:** on every data set with a defined posterior,
   `max_j |PIP_j - 1{j ∈ S₀}| ≤ 1 - Π(S₀ ∣ Dₙ)`.
4. **(b), expectation and HPM/MPM:** there are `C_E`, `n_E` (chosen before the law) such that, if A7′(b) holds from
   `n_β` on, for every `n ≥ max{n_{C_q+1}, n_β, n_E}`: `E*{1 - Π(S₀ ∣ Dₙ)} ≤ C_E r_n` and, for every tie rule,
   `P*(HPM = MPM = S₀) ≥ 1 - 2 C_E r_n` (as: the failure event has outer probability `≤ 2 C_E r_n`). -/
theorem thm_th_select (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    -- 1. (a) and (b) in probability, with every starting index shown
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, max (nWindow tr s A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 4. (b): expectation bound and HPM = MPM = S₀
    (∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n)) := by
  classical
  have hA0 : (0 : ℝ) ≤ A := by linarith
  have hFD : ∀ s0 : ℕ, 1 ≤ s0 → TS.Lstar s0 A < Cβ ^ 2 / 16 →
      TS.PD.FDConclusion s0 A (2 * κbar) (cψ / 8) (Cβ ^ 2 / 16) (Cq s A + 1) :=
    fun s0 hs0 hc => TS.thmFD s0 hs0 hA (by positivity) (by positivity)
      (by have := Cq_pos s hA0; linarith) hc
  obtain ⟨CE, hCE, nE, hnE3, hD1⟩ := TS.PD.expectation_bound s hA hL hcψ hκ hφ0 hCβ hFD
  refine ⟨?_, TS.thm_item2 φ Cβ, TS.thm_item3, ⟨CE, nE, ?_⟩⟩
  · -- 1. the `O_P` forms (Steps 5, 6; note 7)
    intro ε hε
    obtain ⟨Nε, hNε⟩ := TS.PD.exists_rate_index hCE hε
    refine ⟨CE / ε, max nE Nε, fun tr P hSel => ?_⟩
    -- the common Markov step at `t = K_ε r_n`
    have key : ∀ n : ℕ, max nE Nε ≤ n → ∀ (f : Data n (tr.p n) → ℝ),
        OuterExpLE (P n) (fun D => ENNReal.ofReal (f D)) (ENNReal.ofReal (CE * rN n)) →
        ∀ E : Set (Data n (tr.p n)), (∀ D ∈ E, CE / ε * rN n < 1 → CE / ε * rN n ≤ f D) →
          P n E ≤ ENNReal.ofReal ε := by
      intro n hn f hf E hE
      have hn3 : 3 ≤ n := hnE3.trans ((le_max_left _ _).trans hn)
      have hr : 0 < rN n := TS.rN_pos (by omega)
      have hlt : CE * rN n < ε := hNε n ((le_max_right _ _).trans hn)
      have hK1 : CE / ε * rN n < 1 := by
        rw [div_mul_eq_mul_div, div_lt_one hε]; exact hlt
      have ht : 0 < CE / ε * rN n := by positivity
      refine (TS.PD.markov_real hf ht E fun D hD => hE D hD hK1).trans (le_of_eq ?_)
      congr 1
      field_simp
    refine ⟨fun n hn => ?_, fun nβ hβ n hn => ?_⟩
    · have hn' : max nE Nε ≤ n := (le_max_right _ _).trans hn
      have hnW : max (nWindow tr s A L cψ) nE ≤ n :=
        max_le (le_max_left _ _ |>.trans hn) ((le_max_left _ _).trans hn')
      have hOE := (hD1 tr P hSel n hnW).1
      -- the inclusion event
      have hincl : ∀ D : Data n (tr.p n), Exceptional D ∨
          CE / ε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) →
          CE / ε * rN n < 1 → CE / ε * rN n ≤ TS.PD.lossIncl tr φ Cβ n D := by
        intro D hD hK1
        unfold TS.PD.lossIncl
        split_ifs with hx
        · exact hK1.le
        · rcases hD with hD | hD
          · exact absurd hD hx
          · exact hD.le
      refine ⟨key n hn' _ hOE _ fun D hD hK1 => hincl D hD hK1, ?_⟩
      refine key n hn' _ hOE _ fun D hD hK1 => hincl D ?_ hK1
      rcases hD with hD | ⟨j, hj, hjl⟩
      · exact Or.inl hD
      · by_cases hx : Exceptional D
        · exact Or.inl hx
        · exact Or.inr (lt_of_lt_of_le hjl
            (TS.one_sub_pip_le (TS.one_le_of_not_exceptional D hx) D hj))
    · have hn' : max nE Nε ≤ n := (le_max_right _ _).trans ((le_max_right _ _).trans hn)
      have hnW : max (nWindow tr s A L cψ) nE ≤ n :=
        max_le (le_max_left _ _ |>.trans hn) ((le_max_left _ _).trans hn')
      have hbm : BetaMinAt tr φ Cβ n := hβ n ((le_max_left _ _).trans ((le_max_right _ _).trans hn))
      have hOE := (hD1 tr P hSel n hnW).2 hbm
      refine key n hn' _ hOE _ fun D hD hK1 => ?_
      unfold lossExact
      split_ifs with hx
      · exact hK1.le
      · rcases hD with hD | hD
        · exact absurd hD hx
        · exact hD.le
  · -- 4. expectation bound and HPM = MPM = S₀ (Step 6)
    intro tr P hSel nβ hβ n hn
    have hnW : max (nWindow tr s A L cψ) nE ≤ n :=
      max_le (le_max_left _ _ |>.trans hn) ((le_max_right _ _).trans ((le_max_right _ _).trans hn))
    have hbm : BetaMinAt tr φ Cβ n := hβ n ((le_max_left _ _).trans ((le_max_right _ _).trans hn))
    have hOE := (hD1 tr P hSel n hnW).2 hbm
    refine ⟨hOE, fun hpm hHPM => ?_⟩
    have h := TS.PD.markov_real hOE (by norm_num : (0 : ℝ) < 1 / 2)
      {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} (fun D hD => ?_)
    · refine h.trans (le_of_eq ?_)
      congr 1
      ring
    · by_contra hlt
      rw [not_le] at hlt
      have hx : ¬ Exceptional D := by
        intro hx
        have : lossExact tr n D = 1 := by unfold lossExact; rw [ite_eq_left hx]
        linarith
      have hhalf : 1 / 2 < postModel D (tr.S0 n) := by
        have : lossExact tr n D = 1 - postModel D (tr.S0 n) := by unfold lossExact; rw [ite_eq_right hx]
        linarith
      obtain ⟨hH, hM⟩ := TS.hpm_mpm_of_half (TS.one_le_of_not_exceptional D hx) D hx (tr.S0 n) hhalf
      rcases hD with hD | hD | hD
      · exact hx hD
      · exact hD (hH _ (hHPM D hx))
      · exact hD hM

/-- **Corollary 1 (fixed effects).** `THM2.md` §1.3 with notes 7–8: under A1–A6 with `1 ≤ s₀ ≤ s` and A7′(a), if
`b_min ≥ b̲` for a fixed `b̲ > 0`, the conclusions of Theorem 2(b) hold with `C_β := C_sel(s,A) + 1` and
`n_β ≤ n*(b̲, φ, A, s)`. Stated as: (i) A7′(b) holds with this `C_β` at every `n ≥ n*` (so the least such index
`n_β` is at most `n*`); (ii) the `O_P` form of (b) and (iv) the expectation and HPM/MPM bounds, each from the
actual `n_β` on (any index from which A7′(b) holds with `C_β = C_sel + 1`, so `n_β` itself); (iii) the
inclusion-probability inequality holds deterministically on every data set with a defined posterior (no onset); with `K_ε`, `n'_ε`, `C_E`, `n_E` chosen before `b̲` and the law (so `C_E`, `n_E` depend only on
`(s, A, L, c_ψ, κ̄, φ)`, note 8). (CP1 Astra read: B1, B2, M1.) -/
theorem cor_fixed_effects (s : ℕ) (A L cψ κbar φ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    -- (i) A7′(b) with `C_β = C_sel + 1` from `n*` on, hence `n_β ≤ n*`
    (∀ bl : ℝ, 0 < bl → ∀ (tr : TruthSeq), Dimension tr A →
      (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
      ∀ n : ℕ, nStar s A φ bl ≤ n → BetaMinAt tr φ (Csel s A + 1) n) ∧
    -- (ii) (b) in probability
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ, ∀ bl : ℝ, 0 < bl →
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ (Csel s A + 1) n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε) ∧
    -- (iii) (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- (iv) expectation bound and HPM = MPM = S₀
    (∃ CE : ℝ, ∃ nE : ℕ, ∀ bl : ℝ, 0 < bl →
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ (Csel s A + 1) n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n)) := by
  obtain ⟨h1, -, h3, h4⟩ := thm_th_select s A L cψ κbar φ (Csel s A + 1) hA hL hcψ hκ hφ0 hφ1
    (by linarith)
  refine ⟨TS.cor_item1 s A φ hA hφ0, fun ε hε => ?_, h3, ?_⟩
  · obtain ⟨Kε, nε, h⟩ := h1 ε hε
    exact ⟨Kε, nε, fun _ _ tr P hSel _ nβ hβ n hn => (h tr P hSel).2 nβ hβ n hn⟩
  · obtain ⟨CE, nE, h⟩ := h4
    exact ⟨CE, nE, fun _ _ tr P hSel _ nβ hβ n hn => h tr P hSel nβ hβ n hn⟩

end SmcBvs
