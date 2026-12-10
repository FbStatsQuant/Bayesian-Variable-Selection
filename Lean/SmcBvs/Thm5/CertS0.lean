import SmcBvs.Thm5.Statement
import SmcBvs.Thm5.SelectionInput
import SmcBvs.Thm5.Scoring

/-!
# Theorem 5 at the true model, guarded delivery, Remark `rem:search` (worker z2a)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex` — input (IN) l.136–142; large-sample reading of T(4)/T(5)
l.315–317; C1(b) l.339–341; guarded delivery l.343–349; converse of C2(ii) l.674–676; Remark `rem:search` l.684–706.

Main lemmas (statements identical to the mains of `Thm5/Proof.lean`):
* `T5.thm_bridge_S0`: (IN), `Π(S₀ ∣ Dₙ) → 1` and `δ_{S₀} = O_P(r_n)` on `𝓛_n`, the `2 C_E r_n` bounds (T(4) at `S₀`,
  C1(b), converse of C2(ii)): every such event lies in `{Π(S₀ ∣ Dₙ) ≤ 1/2}` (Markov at one half);
* `T5.thm_bridge_guarded`: `𝓛_n ∩ C_n ∩ E^g ⊆ 𝓛_n ∩ E` (S6), monotonicity of the outer measure;
* `T5.rem_search`: the display lies in `{S₀ ∉ Sc} ∪ {Π(S₀ ∣ Dₙ) ≤ 1/2}` (T(4), T(5), P1); the `K_ε r_n` forms add the
  `O_P(r_n)` tail of (IN); C1(b) without `{S₀ ∈ Sc}`;
* `T5.rem_search_SP`: on `𝓛_n` the singleton `S₀` is scored (P2, `n ≥ 3`), the event is empty.

All events are arbitrary sets measured by the outer measure; only monotonicity and subadditivity are used.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

universe u

namespace SmcBvs
namespace T5
namespace CertS0

/-- On the launch event the data are valid. -/
theorem launch_valid {n p R : ℕ} {Ω' : Type*} {E : RunSetup n p R Ω'} {ω : Ω'} (h : ω ∈ E.launch) :
    ValidData (E.Dat ω) :=
  h.1

/-- `ofReal (c r_n) → 0`. -/
theorem tendsto_ofReal_mul_rN (c : ℝ) :
    Tendsto (fun n : ℕ => ENNReal.ofReal (c * rN n)) atTop (𝓝 0) := by
  have h := TS.tendsto_rN.const_mul c
  rw [mul_zero] at h
  simpa only [ENNReal.ofReal_zero] using ENNReal.tendsto_ofReal h

/-- `ofReal (c r_n / m) → 0`. -/
theorem tendsto_ofReal_mul_rN_div (c m : ℝ) :
    Tendsto (fun n : ℕ => ENNReal.ofReal (c * rN n / m)) atTop (𝓝 0) := by
  have h := (TS.tendsto_rN.const_mul c).div_const m
  rw [mul_zero, zero_div] at h
  simpa only [ENNReal.ofReal_zero] using ENNReal.tendsto_ofReal h

/-- Squeeze to zero by an eventual upper bound. -/
theorem tendsto_zero_of_eventually_le {f g : ℕ → ℝ≥0∞} (hg : Tendsto g atTop (𝓝 0))
    (h : ∀ᶠ n in atTop, f n ≤ g n) : Tendsto f atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hg (Eventually.of_forall fun _ => zero_le) h

/-- A launch-null family: an event contained (on `𝓛_n`) in sets of vanishing outer probability. -/
theorem launchNull_of_subset {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} {F : ∀ n, Ω' n → Prop}
    {G : ∀ n, Set (Ω' n)} (hG : Tendsto (fun n => Ps n (G n)) atTop (𝓝 0))
    (hsub : ∀ n ω, ω ∈ (E n).launch → F n ω → ω ∈ G n) : LaunchNull Ps E F :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hG (fun _ => zero_le)
    fun n => measure_mono fun ω hω => hsub n ω hω.1 hω.2

/-- Subadditivity on a cover by two sets. -/
theorem measure_le_of_subset_union {α : Type*} [MeasurableSpace α] {μ : Measure α} {X G T : Set α}
    {a b : ℝ≥0∞} (h : X ⊆ G ∪ T) (hG : μ G ≤ a) (hT : μ T ≤ b) : μ X ≤ a + b :=
  (measure_mono h).trans ((measure_union_le G T).trans (add_le_add hG hT))

end CertS0

open CertS0

/-! ## Theorem 5 at `z_n = S₀` (`A7` (IN) l.136–142, l.315–317, C1(b) l.339–341, converse l.674–676) -/

/-- **Theorem 5 at the true model.** Statement identical to `SmcBvs.thm_bridge_S0`. -/
theorem thm_bridge_S0 (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    ∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
      ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
        -- (IN): `C_E`, `n_E` are constants of Theorem 2(b)
        (∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
          OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n))) ∧
        ∀ (R : ℕ → ℕ) (Ω' : ℕ → Type u) [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
          (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (out : ∀ n, Ω' n → RunOut (tr.p n) (R n)),
          (∀ n, Measurable (E n).Dat) → (∀ n, (Ps n).map (E n).Dat = P n) →
          (∀ n, RunOutSpec (E n) (out n)) →
          -- concentration at `S₀`, and `δ_{S₀} = O_P(r_n)`, on `𝓛_n`
          LaunchConc Ps E (fun n _ _ => tr.S0 n) ∧
          (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
            Ps n {ω | ω ∈ (E n).launch ∧ K * rN n < deltaZ ((E n).Dat ω) (tr.S0 n)} ≤ ENNReal.ofReal ε) ∧
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            -- T(4) at `S₀`
            Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ tr.S0 n}
              ≤ ENNReal.ofReal (2 * CE * rN n) ∧
            -- C1(b), (AG-M)
            Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧
                passAGM ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm ∧
                (E n).mpm ω ≠ tr.S0 n}
              ≤ ENNReal.ofReal (2 * CE * rN n) ∧
            -- C1(b), (AG-P)_t
            (∀ t : ℝ, 0 ≤ t →
              Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧
                  passAGP ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm t ∧
                  t < (E n).err (fun _ _ => tr.S0 n) ω}
                ≤ ENNReal.ofReal (2 * CE * rN n)) ∧
            -- C1(b), (EV)_t
            (∀ t : ℝ, 0 ≤ t →
              Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧
                  passEV ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm t ∧
                  t + deltaZ ((E n).Dat ω) (tr.S0 n) < |(E n).Zhat ω / Zev ((E n).Dat ω) - 1|}
                ≤ ENNReal.ofReal (2 * CE * rN n)) ∧
            -- converse of C2(ii) (joint form)
            Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).CH ∧ (tr.S0 n).card ≤ uCap ∧
                ¬ PassH ((E n).Dat ω) (tr.S0 n)}
              ≤ ENNReal.ofReal (2 * CE * rN n) := by
  -- (IN): the constants of Theorem 2(b), item 4 (one pair for every conjunct below)
  obtain ⟨CE, nE, hIN⟩ := selection_input_outerExp s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ
  refine ⟨CE, nE, fun tr P hS nβ hβ => ⟨fun n hn => hIN tr P hS nβ hβ n hn, ?_⟩⟩
  intro R Ω' _ Ps E out hDat hmap hOut
  -- Markov at one half on the joint space: `Ps(Π(S₀ ∣ Dₙ) ≤ 1/2) ≤ 2 C_E r_n`
  have hhalf : ∀ n, max (nWindow tr s A L cψ) (max nβ nE) ≤ n → ∀ F : Set (Ω' n),
      (∀ ω ∈ F, ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n))) → Ps n F ≤ ENNReal.ofReal (2 * CE * rN n) :=
    fun n hn F hF => markov_half_joint_postModel tr n (hDat n) (hmap n) (hIN tr P hS nβ hβ n hn) F hF
  refine ⟨?_, ?_, fun n hn => ⟨?_, ?_, fun t _ => ?_, fun t _ => ?_, ?_⟩⟩
  · -- `Π(S₀ ∣ Dₙ) → 1` on `𝓛_n`: Markov at `min{ε, 1}` from (IN), and `r_n → 0`
    intro ε hε
    have hm0 : 0 < min ε 1 := lt_min hε one_pos
    refine tendsto_zero_of_eventually_le (tendsto_ofReal_mul_rN_div CE (min ε 1)) ?_
    filter_upwards [eventually_ge_atTop (max (nWindow tr s A L cψ) (max nβ nE))] with n hn
    refine TS.PD.markov_real (μ := Ps n) (f := fun ω => lossExact tr n ((E n).Dat ω))
      (outerExpLE_comp_map (hDat n) (hmap n) (hIN tr P hS nβ hβ n hn)) hm0 _ ?_
    rintro ω ⟨-, hω⟩
    have hω' : ε < 1 - postModel ((E n).Dat ω) (tr.S0 n) := hω
    show min ε 1 ≤ lossExact tr n ((E n).Dat ω)
    by_cases hx : Exceptional ((E n).Dat ω)
    · rw [lossExact_of_exceptional tr n hx]
      exact min_le_right _ _
    · rw [lossExact_of_not_exceptional tr n hx]
      exact (min_le_left _ _).trans hω'.le
  · -- `δ_{S₀} = O_P(r_n)` on `𝓛_n`: the tail form of (IN)
    intro ε hε
    obtain ⟨K, nε, hK⟩ := selection_input_tail s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ ε hε
    refine ⟨K, max (nWindow tr s A L cψ) (max nβ nε), fun n hn => ?_⟩
    refine le_trans (measure_mono ?_) (hK tr P hS nβ hβ n hn (Ω' n) (Ps n) (E n).Dat (hDat n) (hmap n)).1
    rintro ω ⟨-, hω⟩
    show Exceptional ((E n).Dat ω) ∨ K * rN n < 1 - postModel ((E n).Dat ω) (tr.S0 n)
    exact Or.inr hω
  · -- T(4) at `S₀`
    refine hhalf n hn _ ?_
    rintro ω ⟨hLω, hzSc, hne⟩ hz
    exact hne (eq_of_isBestScored_of_half (launch_valid hLω) ((hOut n).best ω hLω) hzSc hz)
  · -- C1(b), (AG-M)
    refine hhalf n hn _ ?_
    rintro ω ⟨hLω, hzSc, hpass, hne⟩
    exact not_lt.2 (piPost_le_half_of_passAGM (launch_valid hLω) ((hOut n).best ω hLω) hzSc hpass hne)
  · -- C1(b), (AG-P)_t
    refine hhalf n hn _ ?_
    rintro ω ⟨hLω, hzSc, hpass, hlt⟩
    exact not_lt.2 (piPost_le_half_of_passAGP (launch_valid hLω) ((hOut n).best ω hLω) hzSc hpass hlt)
  · -- C1(b), (EV)_t
    refine hhalf n hn _ ?_
    rintro ω ⟨hLω, hzSc, hpass, hlt⟩
    exact not_lt.2 (piPost_le_half_of_passEV (launch_valid hLω) ((hOut n).best ω hLω) hzSc hpass hlt)
  · -- converse of C2(ii)
    refine hhalf n hn _ ?_
    rintro ω ⟨hLω, -, hcard, hfail⟩ hz
    exact hfail (passH_of_half (launch_valid hLω) hz hcard)

/-! ## Guarded delivery (`A7` l.343–349) -/

/-- **Theorem 5, guarded delivery.** Statement identical to `SmcBvs.thm_bridge_guarded`. -/
theorem thm_bridge_guarded {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω')
    (E : RunSetup n p R Ω') {α β : Type*} (out outG : Ω' → α) (Cev : Set Ω')
    (hS6 : RunGuardedSpec E Cev out outG) (aug : Data n p → α → β) :
    (∀ Φ : Ω' → α → Prop,
      Ps {ω | ω ∈ E.launch ∧ ω ∈ Cev ∧ Φ ω (outG ω)} ≤ Ps {ω | ω ∈ E.launch ∧ Φ ω (out ω)}) ∧
    (∀ Φ : Ω' → β → Prop,
      Ps {ω | ω ∈ E.launch ∧ ω ∈ Cev ∧ Φ ω (aug (E.Dat ω) (outG ω))}
        ≤ Ps {ω | ω ∈ E.launch ∧ Φ ω (aug (E.Dat ω) (out ω))}) := by
  refine ⟨fun Φ => measure_mono ?_, fun Φ => measure_mono ?_⟩
  · rintro ω ⟨hLω, hC, hΦ⟩
    refine ⟨hLω, ?_⟩
    rw [← hS6 ω hLω hC]
    exact hΦ
  · rintro ω ⟨hLω, hC, hΦ⟩
    refine ⟨hLω, ?_⟩
    rw [← hS6 ω hLω hC]
    exact hΦ

/-! ## Remark `rem:search` (`A7` §`A7:s-search`, l.684–706) -/

/-- **Remark `rem:search`.** Statement identical to `SmcBvs.rem_search`. -/
theorem rem_search (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ)
    (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (hSel : SelAssumptions tr P s A L cψ κbar φ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n)
    {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (hDat : ∀ n, Measurable (E n).Dat)
    (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    (out : ∀ n, Ω' n → RunOut (tr.p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hP1 : ∀ n, StoreSpec (E n) (out n))
    (hSP : LaunchNull Ps E fun n ω => tr.S0 n ∉ (out n ω).Sc) :
    LaunchNull Ps E (fun n ω => (out n ω).hpm ≠ tr.S0 n ∨ mpmList ((E n).Dat ω) (out n ω).Tlist ≠ tr.S0 n ∨
      (∃ j, deltaZ ((E n).Dat ω) (tr.S0 n) < |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ (tr.S0 n) j|) ∨
      zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) < piPost ((E n).Dat ω) (tr.S0 n)) ∧
    (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧
          ∃ j, K * rN n < |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ (tr.S0 n) j|} ≤ ENNReal.ofReal ε ∧
      Ps n {ω | ω ∈ (E n).launch ∧
          K * rN n < |zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) - 1|} ≤ ENNReal.ofReal ε) ∧
    LaunchNull Ps E (fun n ω =>
      passAGM ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm ∧ (E n).mpm ω ≠ tr.S0 n) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) → LaunchNull Ps E (fun n ω =>
      passAGP ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
      t n < (E n).err (fun _ _ => tr.S0 n) ω)) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) → LaunchNull Ps E (fun n ω =>
      passEV ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
      t n + deltaZ ((E n).Dat ω) (tr.S0 n) < |(E n).Zhat ω / Zev ((E n).Dat ω) - 1|)) := by
  obtain ⟨CE, nE, hIN⟩ := selection_input_outerExp s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ
  -- the bad event `𝓛_n ∩ ({S₀ ∉ Sc} ∪ {Π(S₀ ∣ Dₙ) ≤ 1/2})` has vanishing outer probability: (SP) and (IN)
  have hSP' : Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∉ (out n ω).Sc}) atTop (𝓝 0) := hSP
  have hG : Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧
      (tr.S0 n ∉ (out n ω).Sc ∨ ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n)))}) atTop (𝓝 0) := by
    have hsum : Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∉ (out n ω).Sc} +
        ENNReal.ofReal (2 * CE * rN n)) atTop (𝓝 0) := by
      simpa only [add_zero] using hSP'.add (tendsto_ofReal_mul_rN (2 * CE))
    refine tendsto_zero_of_eventually_le hsum ?_
    filter_upwards [eventually_ge_atTop (max (nWindow tr s A L cψ) (max nβ nE))] with n hn
    refine measure_le_of_subset_union (T := {ω | ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n))}) ?_ le_rfl
      (markov_half_joint_postModel tr n (hDat n) (hmap n) (hIN tr P hSel nβ hβ n hn) _ fun ω hω => hω)
    rintro ω ⟨hLω, h | h⟩
    · exact Or.inl ⟨hLω, h⟩
    · exact Or.inr h
  -- on `𝓛_n`, `S₀ ∈ Sc` and `Π(S₀ ∣ Dₙ) > 1/2` force each conclusion (T(4), T(5), P1, C1(a))
  have hcase : ∀ n (ω : Ω' n), ω ∈ (E n).launch →
      (tr.S0 n ∈ (out n ω).Sc → 1 / 2 < piPost ((E n).Dat ω) (tr.S0 n) → False) →
      ω ∈ {ω | ω ∈ (E n).launch ∧
        (tr.S0 n ∉ (out n ω).Sc ∨ ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n)))} := by
    intro n ω hLω h
    refine ⟨hLω, ?_⟩
    by_cases h1 : tr.S0 n ∈ (out n ω).Sc
    · exact Or.inr fun h2 => h h1 h2
    · exact Or.inl h1
  refine ⟨launchNull_of_subset hG fun n ω hLω hF => hcase n ω hLω fun hzSc hz => ?_, ?_,
    launchNull_of_subset hG fun n ω hLω hF => hcase n ω hLω fun hzSc hz => ?_,
    fun t _ => launchNull_of_subset hG fun n ω hLω hF => hcase n ω hLω fun hzSc hz => ?_,
    fun t _ => launchNull_of_subset hG fun n ω hLω hF => hcase n ω hLω fun hzSc hz => ?_⟩
  · -- the display
    obtain ⟨h1, h2, h3, h4⟩ :=
      list_outputs_of_half (launch_valid hLω) ((hOut n).best ω hLω) (hP1 n ω hLω) hzSc hz
    rcases hF with h | h | ⟨j, hj⟩ | h
    · exact h h1
    · exact h h2
    · exact absurd (h3 j) (not_le.2 hj)
    · exact absurd h4 (not_le.2 h)
  · -- the `K_ε r_n` forms: the display plus the `O_P(r_n)` tail of (IN)
    intro ε hε
    obtain ⟨K, nε, hK⟩ :=
      selection_input_tail s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ (ε / 2) (by positivity)
    obtain ⟨N1, hN1⟩ := eventually_atTop.1
      ((ENNReal.tendsto_nhds_zero.1 hG) (ENNReal.ofReal (ε / 2)) (ENNReal.ofReal_pos.2 (by positivity)))
    refine ⟨K, max N1 (max (nWindow tr s A L cψ) (max nβ nε)), fun n hn => ?_⟩
    have hGn := hN1 n ((le_max_left _ _).trans hn)
    have hT := (hK tr P hSel nβ hβ n ((le_max_right _ _).trans hn) (Ω' n) (Ps n) (E n).Dat (hDat n)
      (hmap n)).1
    have hε2 : ENNReal.ofReal (ε / 2) + ENNReal.ofReal (ε / 2) = ENNReal.ofReal ε := by
      rw [← ENNReal.ofReal_add (by positivity) (by positivity), add_halves]
    refine ⟨(measure_le_of_subset_union ?_ hGn hT).trans_eq hε2,
      (measure_le_of_subset_union ?_ hGn hT).trans_eq hε2⟩
    · rintro ω ⟨hLω, j, hj⟩
      by_cases hz : tr.S0 n ∈ (out n ω).Sc ∧ 1 / 2 < piPost ((E n).Dat ω) (tr.S0 n)
      · refine Or.inr ?_
        have h3 := (list_outputs_of_half (launch_valid hLω) ((hOut n).best ω hLω) (hP1 n ω hLω) hz.1
          hz.2).2.2.1 j
        have h' : K * rN n < 1 - postModel ((E n).Dat ω) (tr.S0 n) := lt_of_lt_of_le hj h3
        show Exceptional ((E n).Dat ω) ∨ K * rN n < 1 - postModel ((E n).Dat ω) (tr.S0 n)
        exact Or.inr h'
      · exact Or.inl (hcase n ω hLω fun h1 h2 => hz ⟨h1, h2⟩)
    · rintro ω ⟨hLω, hj⟩
      by_cases hz : tr.S0 n ∈ (out n ω).Sc ∧ 1 / 2 < piPost ((E n).Dat ω) (tr.S0 n)
      · refine Or.inr ?_
        have hD := launch_valid hLω
        have hB := (hOut n).best ω hLω
        have hTS := hP1 n ω hLω
        have hzT := mem_of_isTopStore_of_half hD hB.1 hz.1 hz.2 hTS
        have h3 := abs_zList_div_sub_one_le hD (hTS.1.trans hB.1) hzT
        have h' : K * rN n < 1 - postModel ((E n).Dat ω) (tr.S0 n) := lt_of_lt_of_le hj h3
        show Exceptional ((E n).Dat ω) ∨ K * rN n < 1 - postModel ((E n).Dat ω) (tr.S0 n)
        exact Or.inr h'
      · exact Or.inl (hcase n ω hLω fun h1 h2 => hz ⟨h1, h2⟩)
  · -- C1(b) without `{S₀ ∈ Sc}`, (AG-M)
    obtain ⟨hpass, hne⟩ := hF
    exact absurd hz (not_lt.2
      (piPost_le_half_of_passAGM (launch_valid hLω) ((hOut n).best ω hLω) hzSc hpass hne))
  · -- (AG-P)_t
    obtain ⟨hpass, hlt⟩ := hF
    exact absurd hz (not_lt.2
      (piPost_le_half_of_passAGP (launch_valid hLω) ((hOut n).best ω hLω) hzSc hpass hlt))
  · -- (EV)_t
    obtain ⟨hpass, hlt⟩ := hF
    exact absurd hz (not_lt.2
      (piPost_le_half_of_passEV (launch_valid hLω) ((hOut n).best ω hLω) hzSc hpass hlt))

/-- **Remark `rem:search`, (SP) for `s₀ = 1` under P2.** Statement identical to `SmcBvs.rem_search_SP`. On `𝓛_n`
the data are valid, so `n ≥ 3` and the singleton `S₀` is scored by P2 (`rem_search_P2`); the event is empty. -/
theorem rem_search_SP (tr : TruthSeq) {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n))
    (out : ∀ n, Ω' n → RunOut (tr.p n) (R n))
    (hP2 : ∀ n, ∀ ω ∈ (E n).launch, BlocksScored ((E n).Dat ω) ((E n).ss ω) (out n ω).Sc)
    (hs0 : ∀ n, (tr.S0 n).card = 1) :
    LaunchNull Ps E (fun n ω => tr.S0 n ∉ (out n ω).Sc) := by
  have hempty : ∀ n, {ω | ω ∈ (E n).launch ∧ tr.S0 n ∉ (out n ω).Sc} = (∅ : Set (Ω' n)) := by
    intro n
    ext ω
    simp only [Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_and, not_not]
    intro hLω
    have hD := launch_valid hLω
    exact (rem_search_P2 ((E n).Dat ω) hD ((E n).ss ω) (out n ω).Sc (hP2 n ω hLω) (tr.S0 n)).2 (hs0 n)
      (by have := hD.1; omega)
  show Tendsto (fun n => Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∉ (out n ω).Sc}) atTop (𝓝 0)
  have h0 : (fun n => Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∉ (out n ω).Sc}) = fun _ => (0 : ℝ≥0∞) :=
    funext fun n => by rw [hempty n, measure_empty]
  rw [h0]
  exact tendsto_const_nhds

end T5
end SmcBvs
