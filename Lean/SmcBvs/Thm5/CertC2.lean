import SmcBvs.Thm5.SelectionInput
import SmcBvs.Thm5.Scoring

/-!
# Theorem 5, Part C2: the consequences of the containment display of C2(i) (worker z2b)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex` l.648–676 (C2(i) consequences, C2(i′), C2(ii) with the three
C1(b)-type bounds), statement `sections/04_main_results.tex` l.698–730, conditions P5 and AM
`sections/03_assumptions.tex` l.377–421.

The containment display of C2(i),
`P(some S ∈ Ω with |S| ≤ 16, S ⊉ S₀ is add-stationary) → 0`,
is taken here as the explicit hypothesis `hC2i` (it is proved from Lemma `A7:improve` in another module). Everything
else of C2 follows from it by event inclusions:

* `T5.c2i_lists`: second conjunct of `thm_bridge_C2i` (lists `CH` chosen in any way; `s₀ > 16`);
* `T5.c2i_search`: conclusion of `thm_bridge_C2i_search` (P5 ⇒ every endpoint is add-stationary);
* `T5.c2ii`: the four conclusions of `thm_bridge_C2ii` (AM + S5 + T(4) + input (IN) of Theorem 2(b)).

Each main has the hypotheses of the corresponding frozen main of `Thm5/Proof.lean` minus the design / beta-min
assumptions that only serve to prove `hC2i` (for `c2ii`: `hfloor`), plus `hC2i` (last). Probabilities of events
are outer measures; this file does not import `SmcBvs.Thm5.Proof`.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs
namespace T5

universe u

/-! ## 1. The event of C2(i) and two transport lemmas -/

/-- The containment event of C2(i) at sample size `n`: some `S ∈ Ω` with `|S| ≤ 16`, `S ⊉ S₀` is add-stationary. -/
def C2iEv (tr : TruthSeq) (n : ℕ) : Set (Data n (tr.p n)) :=
  {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S}

/-- An event on the joint space that, on the launch event, forces the data into sets `G n` of vanishing data
probability is launch-null (outer measures; transport along `Ps.map Dat = P`). -/
theorem launchNull_of_preimage {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {P : ∀ n, Measure (Data n (p n))} {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hDat : ∀ n, Measurable (E n).Dat) (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    {G : ∀ n, Set (Data n (p n))} (hG : Tendsto (fun n => P n (G n)) atTop (𝓝 0))
    {F : ∀ n, Ω' n → Prop} (hF : ∀ n ω, ω ∈ (E n).launch → F n ω → (E n).Dat ω ∈ G n) :
    LaunchNull Ps E F :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hG (fun _ => zero_le) fun n =>
    (measure_mono fun ω hω => hF n ω hω.1 hω.2).trans (measure_preimage_le_of_map (hDat n) (hmap n) (G n))

/-- Monotonicity of `LaunchNull` in the event (on the launch event). -/
theorem launchNull_mono {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} {F F' : ∀ n, Ω' n → Prop}
    (h : LaunchNull Ps E F) (hFF : ∀ n ω, ω ∈ (E n).launch → F' n ω → F n ω) : LaunchNull Ps E F' :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h (fun _ => zero_le) fun n =>
    measure_mono fun ω hω => ⟨hω.1, hFF n ω hω.1 hω.2⟩

/-! ## 2. C2(i): lists of candidates -/

/-- **C2(i), consequences for lists** (second conjunct of `thm_bridge_C2i`). Given the containment display, for every
list `CH ⊆ Ω` chosen in any way from the data and the run: `P((H) passes at some Ŝ ∈ CH with Ŝ ⊉ S₀) → 0`, and
`P(s₀ > 16, (H) passes at some Ŝ ∈ CH) → 0` (no model of size `≤ 16` contains `S₀` then). -/
theorem c2i_lists (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    (hC2i : Tendsto (fun n => P n {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S})
      atTop (𝓝 0)) :
    ∀ (R : ℕ → ℕ) (Ω' : ℕ → Type u) [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
      (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (CH : ∀ n, Ω' n → Finset (Finset (Fin (tr.p n)))),
      (∀ n, Measurable (E n).Dat) → (∀ n, (Ps n).map (E n).Dat = P n) →
      (∀ n, ∀ ω ∈ (E n).launch, CH n ω ⊆ Omega ((E n).Dat ω)) →
      LaunchNull Ps E (fun n ω => ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S ∧ ¬ tr.S0 n ⊆ S) ∧
      LaunchNull Ps E (fun n ω => uCap < (tr.S0 n).card ∧ ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S) := by
  intro R Ω' _ Ps E CH hDat hmap hCH
  have hG : Tendsto (fun n => P n (C2iEv tr n)) atTop (𝓝 0) := hC2i
  have h1 : LaunchNull Ps E (fun n ω => ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S ∧ ¬ tr.S0 n ⊆ S) := by
    refine launchNull_of_preimage hDat hmap hG ?_
    rintro n ω hL ⟨S, hS, hH, hsub⟩
    exact ⟨S, hCH n ω hL hS, hH.1, hsub, hH.2⟩
  refine ⟨h1, launchNull_mono h1 ?_⟩
  rintro n ω - ⟨hu, S, hS, hH⟩
  refine ⟨S, hS, hH, fun hsub => ?_⟩
  have h2 := card_le_card hsub
  have h3 := hH.1
  omega

/-! ## 3. C2(i′): certified endpoints of the local searches (condition P5) -/

/-- Every model of `Ω` has at most `K` elements. -/
theorem card_le_Kc_of_mem_Omega {n p : ℕ} {D : Data n p} {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    S.card ≤ Kc D := by
  unfold Omega at hS
  exact (mem_filter.1 hS).2

/-- At a model of size `K`, no single addition stays in `Ω`. -/
theorem insert_notMem_Omega_of_card_eq {n p : ℕ} {D : Data n p} {S : Finset (Fin p)} {j : Fin p}
    (hS : S.card = Kc D) (hj : j ∉ S) : insert j S ∉ Omega D := fun h => by
  have h1 := card_le_Kc_of_mem_Omega h
  rw [card_insert_of_notMem hj, hS] at h1
  omega

/-- **P5 ⇒ add-stationary** (`A7` l.660–663). An endpoint `S̃` certified by P5: when `|S̃| < K` no single addition
raises `γ`; when `|S̃| = K` no `S̃ ∪ {j}` is in `Ω` (and `S̃ ∈ Ω` gives `|S̃| ≤ K`). -/
theorem addStationary_of_noImprovement {n p : ℕ} {D : Data n p} {LS : Finset (Finset (Fin p))}
    (h : NoImprovementAt D LS) {S : Finset (Fin p)} (hS : S ∈ LS) : AddStationary D S := by
  intro j hj hjΩ
  by_cases hlt : S.card < Kc D
  · exact (h S hS).2 hlt j hj
  · have hK : S.card = Kc D := le_antisymm (card_le_Kc_of_mem_Omega (h S hS).1) (not_lt.1 hlt)
    exact absurd hjΩ (insert_notMem_Omega_of_card_eq hK hj)

/-- **C2(i′)** (conclusion of `thm_bridge_C2i_search`). Under P5 on the launch event, the probability that a local
search ends at an endpoint `S̃` with `|S̃| ≤ 16`, `S̃ ⊉ S₀` is at most that of the event of C2(i), hence `→ 0`. -/
theorem c2i_search (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (hDat : ∀ n, Measurable (E n).Dat)
    (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    (LS : ∀ n, Ω' n → Finset (Finset (Fin (tr.p n))))
    (hP5 : ∀ n, ∀ ω ∈ (E n).launch, NoImprovementAt ((E n).Dat ω) (LS n ω))
    (hC2i : Tendsto (fun n => P n {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S})
      atTop (𝓝 0)) :
    LaunchNull Ps E (fun n ω => ∃ S ∈ LS n ω, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S) := by
  have hG : Tendsto (fun n => P n (C2iEv tr n)) atTop (𝓝 0) := hC2i
  refine launchNull_of_preimage hDat hmap hG ?_
  rintro n ω hL ⟨S, hS, hcard, hsub⟩
  exact ⟨S, (hP5 n ω hL S hS).1, hcard, hsub, addStationary_of_noImprovement (hP5 n ω hL) hS⟩

/-! ## 4. C2(ii): the best model of the augmented method (condition AM) -/

/-- **C2(ii)** (the four conclusions of `thm_bridge_C2ii`). With the input (IN) of Theorem 2(b) (`C_β > C_sel`) and
the containment display of C2(i): `P((H) passes at some Ŝ ∈ CH, Ĥ ≠ S₀) → 0`, and the three C1(b)-type bounds with
"(H) passes at some `Ŝ ∈ CH`" in place of "`S₀ ∈ Sc`". Proof (`A7` l.665–672): on the first event either a passing
candidate omits `S₀` (event of C2(i)) or it contains `S₀`, then AM scores `S₀`, and T(4) (`Ĥ` is the `≻`-largest
scored model) forces `π(S₀) ≤ 1/2`, an event of probability `≤ 2 C_E r_n`. Each false-pass event lies in the first
event by C1(a). -/
theorem c2ii (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : max (Csel s A) (Ccert / φ) < Cβ)
    (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (hSel : SelAssumptions tr P s A L cψ κbar φ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n)
    {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (hDat : ∀ n, Measurable (E n).Dat)
    (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    (out : ∀ n, Ω' n → RunOut (tr.p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hAM : ∀ n, AMSpec (E n) (out n))
    (hC2i : Tendsto (fun n => P n {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S})
      atTop (𝓝 0)) :
    LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧ (out n ω).hpm ≠ tr.S0 n) ∧
    LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧
      passAGM ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm ∧ (E n).mpm ω ≠ tr.S0 n) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) →
      LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧
        passAGP ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
        t n < (E n).err (fun _ _ => tr.S0 n) ω)) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) →
      LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧
        passEV ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
        t n + deltaZ ((E n).Dat ω) (tr.S0 n) < |(E n).Zhat ω / Zev ((E n).Dat ω) - 1|)) := by
  have hG : Tendsto (fun n => P n (C2iEv tr n)) atTop (𝓝 0) := hC2i
  -- the input (IN) of Theorem 2(b), Markov at one half on the joint space
  obtain ⟨CE, nE, hIN⟩ := selection_input_joint s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1
    (lt_of_le_of_lt (le_max_left _ _) hCβ)
  have hhalf : ∀ n, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
      Ps n {ω | ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n))} ≤ ENNReal.ofReal (2 * CE * rN n) := by
    intro n hn
    exact (hIN tr P hSel nβ hβ n hn (Ω' n) (Ps n) (E n).Dat (hDat n) (hmap n)).2 _
      fun ω hω => half_le_lossExact_of_not_lt tr n hω
  have hr : Tendsto (fun n => ENNReal.ofReal (2 * CE * rN n)) atTop (𝓝 0) := by
    have h := TS.tendsto_rN.const_mul (2 * CE)
    rw [mul_zero] at h
    simpa using ENNReal.tendsto_ofReal h
  have hlim : Tendsto (fun n => P n (C2iEv tr n) + ENNReal.ofReal (2 * CE * rN n)) atTop (𝓝 0) := by
    simpa using hG.add hr
  -- first display: `F_n ⊆ {Dat ∈ C2iEv} ∪ {π(S₀) ≤ 1/2}`
  have hF1 : LaunchNull Ps E
      (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧ (out n ω).hpm ≠ tr.S0 n) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
      (Eventually.of_forall fun _ => zero_le) ?_
    filter_upwards [eventually_ge_atTop (max (nWindow tr s A L cψ) (max nβ nE))] with n hn
    have hsub : {ω | ω ∈ (E n).launch ∧
        ((∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧ (out n ω).hpm ≠ tr.S0 n)} ⊆
        (E n).Dat ⁻¹' C2iEv tr n ∪ {ω | ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n))} := by
      rintro ω ⟨hLω, ⟨S, hS, hH⟩, hne⟩
      by_cases hS0 : tr.S0 n ⊆ S
      · refine Or.inr fun hhalf' => hne ?_
        exact eq_of_isBestScored_of_half hLω.1 ((hOut n).best ω hLω) (hAM n ω hLω S hS hH _ hS0) hhalf'
      · exact Or.inl ⟨S, (hOut n).ch_omega ω hLω hS, hH.1, hS0, hH.2⟩
    calc Ps n {ω | ω ∈ (E n).launch ∧
          ((∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧ (out n ω).hpm ≠ tr.S0 n)}
        ≤ Ps n ((E n).Dat ⁻¹' C2iEv tr n ∪ {ω | ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n))}) :=
          measure_mono hsub
      _ ≤ Ps n ((E n).Dat ⁻¹' C2iEv tr n) + Ps n {ω | ¬ (1 / 2 < piPost ((E n).Dat ω) (tr.S0 n))} :=
          measure_union_le _ _
      _ ≤ P n (C2iEv tr n) + ENNReal.ofReal (2 * CE * rN n) :=
          add_le_add (measure_preimage_le_of_map (hDat n) (hmap n) _) (hhalf n hn)
  -- the three C1(b)-type displays: each false-pass event forces `Ĥ ≠ S₀` (C1(a))
  refine ⟨hF1, ?_, fun t _ => ?_, fun t _ => ?_⟩
  · refine launchNull_mono hF1 ?_
    rintro n ω - ⟨hH, hpass, hne⟩
    exact ⟨hH, ne_of_passAGM hpass hne⟩
  · refine launchNull_mono hF1 ?_
    rintro n ω - ⟨hH, hpass, hlt⟩
    exact ⟨hH, ne_of_passAGP hpass hlt⟩
  · refine launchNull_mono hF1 ?_
    rintro n ω hLω ⟨hH, hpass, hlt⟩
    refine ⟨hH, fun hEq => ?_⟩
    have hB := (hOut n).best ω hLω
    have hz : tr.S0 n ∈ Omega ((E n).Dat ω) := hEq ▸ hB.1 hB.2.1
    exact ne_of_passEV hLω.1 hz hpass hlt hEq

end T5
end SmcBvs
