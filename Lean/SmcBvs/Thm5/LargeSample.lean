import SmcBvs.Thm5.Statement
import SmcBvs.Thm5.Scoring
import SmcBvs.Thm5.TransferT
import SmcBvs.Thm5.Measurable
import SmcBvs.Thm5.OneIsland

/-!
# Theorem 5, module Z1: Part T in large samples (`thm_bridge_T_large`) and Corollary 4 (`cor_visit`)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, "Large-sample readings" (l.312–331), Lemma `A7:lemM`
(l.52–89) and its uses (l.110–124), "The target" (l.126–134), fact (E7) (l.375), proof of Corollary `cor:visit`
(l.708–721).

## Structure (namespace `SmcBvs.T5.LargeSample` for the intermediate layer)
* §1 `LaunchNull` calculus: monotonicity, unions, the split `𝓛 = (𝓛 ∩ {z ∈ Ω}) ∪ (𝓛 ∩ {z ∉ Ω})` with
  `{z ∉ Ω} ⊆ {δ > 1/2}` (PD-T5-1, D-T5-5), and (E7) in outer-measure form (`launchNull_of_cap`).
* §2 Facts on `π, δ, ρ` at valid data.
* §3 The rates: `(B + 5) ρ_{z_n} = o_P(1)` under P4 or the general-`B_n` condition, hence `(B + 5) δ = o_P(1)`.
* §4 The instances of Lemma `A7:lemM` (module C2, `OneIsland.lean`) as named propositions `Inst…`: these are the
  conclusions of `inst_T1_island` (i), `inst_T1_pool` (ii), `inst_T3_U` (iii), `inst_T2_abs` (iv), `inst_T2_D` (v),
  and `InstT3URel`, the relative form of (iii) with a data-dependent threshold `Kρ + c` (conditional Markov,
  paper l.710–712).
* §5 The large-sample readings, conjunct by conjunct, from the instances (no measure theory beyond (E7)).
* §6 Corollary 4: visits, P3, the display, (V½), (V0), delivered outputs.
* §7 The cores `T_large_core`, `cor_visit_core` (statements of the mains with the instances as hypotheses).
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs
namespace T5
namespace LargeSample

/-! ## 1. `LaunchNull` calculus -/

theorem launchNull_mono {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} {F G : ∀ n, Ω' n → Prop}
    (hG : LaunchNull Ps E G) (hFG : ∀ n, ∀ ω ∈ (E n).launch, F n ω → G n ω) : LaunchNull Ps E F :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hG (fun _ => zero_le)
    fun n => measure_mono fun ω hω => ⟨hω.1, hFG n ω hω.1 hω.2⟩

theorem launchNull_or {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} {F G : ∀ n, Ω' n → Prop}
    (hF : LaunchNull Ps E F) (hG : LaunchNull Ps E G) : LaunchNull Ps E fun n ω => F n ω ∨ G n ω := by
  have h := hF.add hG
  rw [add_zero] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h (fun _ => zero_le) fun n => ?_
  refine (measure_mono fun ω hω => ?_).trans (measure_union_le _ _)
  rcases hω.2 with h1 | h1
  · exact Or.inl ⟨hω.1, h1⟩
  · exact Or.inr ⟨hω.1, h1⟩

/-- The launch event is measurable. -/
theorem measurableSet_launch' {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'}
    {E : RunSetup n p R Ω'} (hLaw : RunLaw Ps E) : MeasurableSet E.launch := by
  have h1 : MeasurableSet (E.Dat ⁻¹' {D : Data n p | ValidData D}) := hLaw.meas_dat measurableSet_validData
  have h2 : MeasurableSet (E.Dat ⁻¹' E.branch) := hLaw.meas_dat hLaw.meas_branch
  have h3 : MeasurableSet (E.Deliv ⁻¹' {true}) := hLaw.meas_deliv (measurableSet_singleton true)
  exact h1.inter (h2.inter h3)

/-- Capped integration against an arbitrary (not necessarily measurable) majorant `X`:
`∫_L min{1, Y} ≤ η + μ(L ∩ {X > η})` when `min{1, Y} ≤ X` on `L`. -/
theorem setLIntegral_cap_le_tail {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {L : Set Ω} (hL : MeasurableSet L) (Y X : Ω → ℝ) (hYX : ∀ ω ∈ L, min 1 (Y ω) ≤ X ω) {η : ℝ} :
    ∫⁻ ω in L, ENNReal.ofReal (min 1 (Y ω)) ∂μ ≤ ENNReal.ofReal η + μ {ω | ω ∈ L ∧ η < X ω} := by
  set S : Set Ω := {ω | η < X ω} with hS_def
  have hpt : ∀ ω ∈ L, ENNReal.ofReal (min 1 (Y ω)) ≤
      ENNReal.ofReal η + S.indicator (fun _ => (1 : ℝ≥0∞)) ω := by
    intro ω hω
    by_cases hS : ω ∈ S
    · rw [Set.indicator_of_mem hS]
      calc ENNReal.ofReal (min 1 (Y ω)) ≤ ENNReal.ofReal 1 := ENNReal.ofReal_le_ofReal (min_le_left _ _)
        _ = 1 := ENNReal.ofReal_one
        _ ≤ ENNReal.ofReal η + 1 := le_add_self
    · rw [Set.indicator_of_notMem hS, add_zero]
      exact ENNReal.ofReal_le_ofReal ((hYX ω hω).trans (not_lt.1 hS))
  calc ∫⁻ ω in L, ENNReal.ofReal (min 1 (Y ω)) ∂μ
      ≤ ∫⁻ ω in L, (ENNReal.ofReal η + S.indicator (fun _ => (1 : ℝ≥0∞)) ω) ∂μ := setLIntegral_mono' hL hpt
    _ = ENNReal.ofReal η * μ L + ∫⁻ ω in L, S.indicator (fun _ => (1 : ℝ≥0∞)) ω ∂μ := by
        rw [lintegral_add_left measurable_const, setLIntegral_const]
    _ ≤ ENNReal.ofReal η * 1 + μ {ω | ω ∈ L ∧ η < X ω} := by
        refine add_le_add (mul_le_mul' le_rfl prob_le_one) ?_
        refine (lintegral_indicator_le _ _).trans ?_
        rw [setLIntegral_const, one_mul, Measure.restrict_apply' hL]
        exact measure_mono fun ω hω => ⟨hω.2, hω.1⟩
    _ = ENNReal.ofReal η + μ {ω | ω ∈ L ∧ η < X ω} := by rw [mul_one]

/-- **(E7), outer form.** If `Ps(𝓛 ∩ F) ≤ ∫_𝓛 min{1, Y}`, `min{1, Y} ≤ X` on `𝓛` and `X = o_P(1)` on `𝓛`, then
`Ps(𝓛 ∩ F) → 0`. No measurability of `F, X, Y` is needed. -/
theorem launchNull_of_cap {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {F : ∀ n, Ω' n → Prop} (Y X : ∀ n, Ω' n → ℝ)
    (hF : ∀ n, Ps n {ω | ω ∈ (E n).launch ∧ F n ω} ≤
      ∫⁻ ω in (E n).launch, ENNReal.ofReal (min 1 (Y n ω)) ∂(Ps n))
    (hYX : ∀ n, ∀ ω ∈ (E n).launch, min 1 (Y n ω) ≤ X n ω)
    (hX : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < X n ω) : LaunchNull Ps E F := by
  unfold LaunchNull
  rw [ENNReal.tendsto_nhds_zero]
  intro e he
  rcases eq_or_ne e ⊤ with rfl | hetop
  · exact Eventually.of_forall fun _ => le_top
  set a : ℝ := e.toReal / 2 with ha_def
  have hepos : 0 < e.toReal := ENNReal.toReal_pos he.ne' hetop
  have ha : 0 < a := by positivity
  have hev := ENNReal.tendsto_nhds_zero.1 (hX a ha) (ENNReal.ofReal a) (ENNReal.ofReal_pos.2 ha)
  filter_upwards [hev] with n hn
  have := hprob n
  calc Ps n {ω | ω ∈ (E n).launch ∧ F n ω}
      ≤ ∫⁻ ω in (E n).launch, ENNReal.ofReal (min 1 (Y n ω)) ∂(Ps n) := hF n
    _ ≤ ENNReal.ofReal a + Ps n {ω | ω ∈ (E n).launch ∧ a < X n ω} :=
        setLIntegral_cap_le_tail (hLm n) (Y n) (X n) (hYX n)
    _ ≤ ENNReal.ofReal a + ENNReal.ofReal a := add_le_add le_rfl hn
    _ = e := by
        rw [← ENNReal.ofReal_add ha.le ha.le, show a + a = e.toReal by rw [ha_def]; ring,
          ENNReal.ofReal_toReal hetop]

/-! ## 2. `π, δ, ρ` at valid data -/

theorem piPost_eq_zero_of_not_mem {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∉ Omega D) : piPost D z = 0 := by
  rw [Thm4.Positive.piPost_eq D hD, ite_eq_right hz]

theorem deltaZ_nonneg {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) : 0 ≤ deltaZ D z := by
  unfold deltaZ
  linarith [piPost_le_one hD z]

theorem rhoZ_nonneg {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) : 0 ≤ rhoZ D z :=
  div_nonneg (deltaZ_nonneg hD z) (Thm4.Positive.piPost_nonneg D hD z)

theorem half_lt_deltaZ_of_not_mem {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∉ Omega D) : 1 / 2 < deltaZ D z := by
  unfold deltaZ
  rw [piPost_eq_zero_of_not_mem hD hz]
  norm_num

/-- `δ = π ρ ≤ ρ` inside `Ω`. -/
theorem deltaZ_le_rhoZ {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    deltaZ D z ≤ rhoZ D z := by
  have hπ := Thm4.Positive.piPost_pos_of_mem_Omega D hD hz
  have h1 := piPost_le_one hD z
  have h0 := deltaZ_nonneg hD z
  unfold rhoZ
  rw [le_div_iff₀ hπ]
  nlinarith

/-- `ρ = δ/π ≤ 2δ` when `π ≥ 1/2`. -/
theorem rhoZ_le_two_deltaZ {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hπ : 1 / 2 ≤ piPost D z) : rhoZ D z ≤ 2 * deltaZ D z := by
  have h0 := deltaZ_nonneg hD z
  unfold rhoZ
  rw [div_le_iff₀ (by linarith)]
  nlinarith

/-- `π(z) max{o, ρ_z} ≤ max{o, 0} + ρ_z`. -/
theorem pi_mul_max_le {n p : ℕ} {D : Data n p} (hD : ValidData D) (z : Finset (Fin p)) (o : ℝ) :
    piPost D z * max o (rhoZ D z) ≤ max o 0 + rhoZ D z := by
  have hρ := rhoZ_nonneg hD z
  have hM : 0 ≤ max o (rhoZ D z) := le_trans hρ (le_max_right _ _)
  have h1 : piPost D z * max o (rhoZ D z) ≤ max o (rhoZ D z) :=
    mul_le_of_le_one_left hM (piPost_le_one hD z)
  refine h1.trans (max_le ?_ ?_)
  · linarith [le_max_left o 0]
  · linarith [le_max_right o 0]

/-! ## 3. The rates -/

/-- On the launch event the target may be assumed in `Ω`: `𝓛 ∩ {z ∉ Ω} ⊆ {δ > 1/2}` (PD-T5-1). -/
theorem launchNull_of_omega {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    {F : ∀ n, Ω' n → Prop}
    (h : LaunchNull Ps E fun n ω => (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω) ∧ F n ω) :
    LaunchNull Ps E F := by
  refine launchNull_mono (launchNull_or h (hconc (1 / 2) (by norm_num))) fun n ω hL hF => ?_
  by_cases hz : (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω)
  · exact Or.inl ⟨hz, hF⟩
  · exact Or.inr (half_lt_deltaZ_of_not_mem hL.1 hz)

/-- `(B + 5) ρ_{z_n} = o_P(1)` on the launch event: under P4 from concentration (`ρ ≤ 2δ` on `{δ ≤ 1/2}`), in the
general-`B_n` case by hypothesis. -/
theorem rho_tail {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hmove : (∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) ∨
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) :
    ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω := by
  rcases hmove with hB | hg
  · intro ε hε
    refine launchNull_mono (hconc (min (ε / 42) (1 / 2)) (lt_min (by positivity) (by norm_num)))
      fun n ω hL h => ?_
    by_contra hcon
    push Not at hcon
    have hv : ValidData ((E n).Dat ω) := hL.1
    have hδ : (E n).delta (zOf n) ω = 1 - piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) := rfl
    have hπ : 1 / 2 ≤ piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) := by
      linarith [min_le_right (ε / 42) (1 / 2)]
    have h2 : (E n).rho (zOf n) ω ≤ 2 * (E n).delta (zOf n) ω := rhoZ_le_two_deltaZ hv hπ
    have hρ0 : 0 ≤ (E n).rho (zOf n) ω := rhoZ_nonneg hv _
    have hB' : (((E n).ss ω).B : ℝ) ≤ 16 := by exact_mod_cast hB n ω hL
    have h1 : ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω ≤ 21 * (E n).rho (zOf n) ω :=
      mul_le_mul_of_nonneg_right (by linarith) hρ0
    linarith [min_le_left (ε / 42) (1 / 2)]
  · exact hg

/-- `(B + 5) δ_{z_n} = o_P(1)` on the launch event (`δ ≤ ρ` inside `Ω`). -/
theorem deltaB_tail {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hρ : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) :
    ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω := by
  intro ε hε
  refine launchNull_of_omega hconc (launchNull_mono (hρ ε hε) fun n ω hL h => ?_)
  have hv : ValidData ((E n).Dat ω) := hL.1
  have h1 : (E n).delta (zOf n) ω ≤ (E n).rho (zOf n) ω := deltaZ_le_rhoZ hv h.1
  have h2 := mul_le_mul_of_nonneg_left h1 (show (0 : ℝ) ≤ (((E n).ss ω).B : ℝ) + 5 by positivity)
  exact lt_of_lt_of_le h.2 h2

/-- `ρ_{z_n} = o_P(1)` on the launch event. -/
theorem rho_plain_tail {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))}
    (hρ : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) :
    ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).rho (zOf n) ω := by
  intro ε hε
  refine launchNull_mono (hρ ε hε) fun n ω hL h => ?_
  have hρ0 : 0 ≤ (E n).rho (zOf n) ω := rhoZ_nonneg hL.1 _
  have hB0 : (0 : ℝ) ≤ ((E n).ss ω).B := Nat.cast_nonneg _
  have : (E n).rho (zOf n) ω ≤ ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω :=
    le_mul_of_one_le_left hρ0 (by linarith)
  linarith

/-! ## 4. The instances of Lemma `A7:lemM` (module C2), as propositions at one `n` -/

/-- (i) `inst_T1_island`. -/
def InstT1Island {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω')
    (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  ∀ (r : Fin R) (a θ : ℝ), 0 < a → 0 < θ →
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.errR zOf ω r ∧ a ≤ E.W ω r}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 ((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω / (a * θ))) ∂Ps

/-- (ii) `inst_T1_pool`. -/
def InstT1Pool {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω')
    (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  ∀ (a θ : ℝ), 0 < a → 0 < θ →
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ θ < E.err zOf ω ∧ ∀ r, a ≤ E.W ω r}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 ((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω / (a * θ))) ∂Ps

/-- (iii) `inst_T3_U`. -/
def InstT3U {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω')
    (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.Uv zOf ω}
      ≤ ∫⁻ ω in E.launch,
          ENNReal.ofReal (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) / ε)) ∂Ps

/-- (iii′) relative form of (iii), threshold `Kρ + c` fixed by the data and the calibration (conditional Markov). -/
def InstT3URel {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω')
    (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  ∀ K c : ℝ, 0 ≤ K → 0 < c →
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ K * E.rho zOf ω + c < E.Uv zOf ω}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) /
          (K * E.rho zOf ω + c))) ∂Ps

/-- (iv) `inst_T2_abs`. -/
def InstT2Abs {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω')
    (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  ∀ (r : Fin R) (ε : ℝ), 0 < ε →
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < |E.W ω r - 1|}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 (2 * piPost (E.Dat ω) (E.tgt zOf ω) *
          max (E.o0 zOf ω) (E.rho zOf ω) / ε)) ∂Ps

/-- (v) `inst_T2_D`. -/
def InstT2D {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω') (E : RunSetup n p R Ω')
    (zOf : Data n p → Calib → Finset (Fin p)) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ ε < E.err zOf ω}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 (((((E.ss ω).B : ℝ) + 5) * E.delta zOf ω +
          piPost (E.Dat ω) (E.tgt zOf ω) * max (E.o0 zOf ω) (E.rho zOf ω)) / ε)) ∂Ps

/-! ## 5. The large-sample readings (`A7` l.312–331) -/

/-- **T(4)**: `P(z_n ∈ Sc, HPM̂ ≠ z_n) ≤ P(π(z_n) ≤ 1/2) → 0`. -/
theorem null_T4 {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    {out : ∀ n, Ω' n → RunOut (p n) (R n)} (hOut : ∀ n, RunOutSpec (E n) (out n))
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf) :
    LaunchNull Ps E (fun n ω => (E n).tgt (zOf n) ω ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ (E n).tgt (zOf n) ω) := by
  refine launchNull_mono (hconc (1 / 4) (by norm_num)) fun n ω hL h => ?_
  by_contra hcon
  push Not at hcon
  have hδ : (E n).delta (zOf n) ω = 1 - piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) := rfl
  have hπ : 1 / 2 < piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) := by linarith
  exact h.2 (eq_of_isBestScored_of_half hL.1 ((hOut n).best ω hL) h.1 hπ)

/-- **T(5)** on the launch event under P1. -/
theorem list_T5 {p R : ℕ → ℕ} {Ω' : ℕ → Type*}
    {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    {out : ∀ n, Ω' n → RunOut (p n) (R n)} (hOut : ∀ n, RunOutSpec (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))) :
    (∀ n, StoreSpec (E n) (out n)) →
      ∀ n, ∀ ω ∈ (E n).launch, (E n).tgt (zOf n) ω ∈ (out n ω).Tlist →
        (∀ j, |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ ((E n).tgt (zOf n) ω) j| ≤ (E n).delta (zOf n) ω) ∧
        |zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) - 1| ≤ (E n).delta (zOf n) ω := by
  intro hS n ω hL hzT
  have hT : (out n ω).Tlist ⊆ Omega ((E n).Dat ω) := ((hS n) ω hL).1.trans ((hOut n).best ω hL).1
  exact ⟨((thm_bridge_T5 _ hL.1 _).1 _ hT hzT).2.2.1, abs_zList_div_sub_one_le hL.1 hT hzT⟩

/-- **T(1), one island.** -/
theorem null_T1_island {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hδB : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω)
    (hI : ∀ n, InstT1Island (Ps n) (E n) (zOf n)) (rs : ∀ n, Fin (R n)) {a θ : ℝ} (ha : 0 < a)
    (hθ : 0 < θ) :
    LaunchNull Ps E fun n ω => θ < (E n).errR (zOf n) ω (rs n) ∧ a ≤ (E n).W ω (rs n) := by
  refine launchNull_of_omega hconc (launchNull_of_cap hprob hLm
    (fun n ω => ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω / (a * θ))
    (fun n ω => ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω / (a * θ))
    (fun n => hI n (rs n) a θ ha hθ) (fun n ω _ => min_le_right _ _) fun ε hε => ?_)
  refine launchNull_mono (hδB (ε * (a * θ)) (by positivity)) fun n ω _ h => ?_
  rwa [lt_div_iff₀ (by positivity)] at h

/-- **T(1), pooled.** -/
theorem null_T1_pool {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hδB : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω)
    (hI : ∀ n, InstT1Pool (Ps n) (E n) (zOf n)) {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    LaunchNull Ps E fun n ω => θ < (E n).err (zOf n) ω ∧ ∀ r, a ≤ (E n).W ω r := by
  refine launchNull_of_omega hconc (launchNull_of_cap hprob hLm
    (fun n ω => ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω / (a * θ))
    (fun n ω => ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω / (a * θ))
    (fun n => hI n a θ ha hθ) (fun n ω _ => min_le_right _ _) fun ε hε => ?_)
  refine launchNull_mono (hδB (ε * (a * θ)) (by positivity)) fun n ω _ h => ?_
  rwa [lt_div_iff₀ (by positivity)] at h

/-- **T(1), `MPM̂`**: `MPM̂ ≠ z_n` forces `D ≥ 1/2`; the pooled form at `θ' = 1/4 < 1/2`. -/
theorem null_T1_mpm {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hδB : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω)
    (hI : ∀ n, InstT1Pool (Ps n) (E n) (zOf n)) {a : ℝ} (ha : 0 < a) :
    LaunchNull Ps E fun n ω => (∀ r, a ≤ (E n).W ω r) ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω := by
  refine launchNull_mono (null_T1_pool hprob hLm hconc hδB hI (θ := 1 / 4) ha (by norm_num))
    fun n ω _ h => ⟨?_, h.1⟩
  have h2 : 1 / 2 ≤ (E n).err (zOf n) ω :=
    half_le_errPool_of_mpmHat_ne ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω)
      ((E n).tgt (zOf n) ω) h.2
  linarith

/-- **T(3)**: `U = o_P(1)` (instance (iii), `v_n = min{1, (B+5)ρ} → 0`). -/
theorem null_U {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hρ : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω)
    (hI : ∀ n, InstT3U (Ps n) (E n) (zOf n)) :
    ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).Uv (zOf n) ω := by
  intro ε hε
  refine launchNull_of_omega hconc (launchNull_of_cap hprob hLm
    (fun n ω => min 1 (((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) / ε)
    (fun n ω => ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω / ε)
    (fun n => hI n ε hε)
    (fun n ω _ => (min_le_right _ _).trans ((div_le_div_iff_of_pos_right hε).2 (min_le_right _ _)))
    fun η hη => ?_)
  refine launchNull_mono (hρ (η * ε) (by positivity)) fun n ω _ h => ?_
  rwa [lt_div_iff₀ hε] at h

/-- **T(3)**: `P(D > ν + ε) ≤ P(U > ε) → 0`. -/
theorem null_T3_D {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} (hR : ∀ n, 1 ≤ R n)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))}
    (hU : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).Uv (zOf n) ω) :
    ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω + ε < (E n).err (zOf n) ω := by
  intro ε hε
  refine launchNull_mono (hU ε hε) fun n ω hL h => ?_
  have h1 : (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω :=
    TransferT.errPool_le_nu_U ((E n).Dat ω) hL.1 ((E n).ss ω) ((E n).Cal ω) ((E n).tgt (zOf n) ω) (hR n)
      ((E n).U ω)
  linarith

/-- **T(3)**: on `{ν ≤ 1/2 - ε}`, `MPM̂ ≠ z_n` forces `U ≥ D - ν ≥ ε`. -/
theorem null_T3_mpm {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)} (hR : ∀ n, 1 ≤ R n)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))}
    (hU : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).Uv (zOf n) ω) :
    ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω := by
  intro ε hε
  refine launchNull_mono (hU (ε / 2) (by positivity)) fun n ω hL h => ?_
  have h1 : (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω :=
    TransferT.errPool_le_nu_U ((E n).Dat ω) hL.1 ((E n).ss ω) ((E n).Cal ω) ((E n).tgt (zOf n) ω) (hR n)
      ((E n).U ω)
  have h2 : 1 / 2 ≤ (E n).err (zOf n) ω :=
    half_le_errPool_of_mpmHat_ne ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω)
      ((E n).tgt (zOf n) ω) h.2
  linarith [h.1]

/-- **T(2)**: `P(|W_r - 1| > ε) → 0` when `o₀(z_n) → 0` (instance (iv)). -/
theorem null_T2_W {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hρp : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).rho (zOf n) ω)
    (ho0 : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).o0 (zOf n) ω)
    (hI : ∀ n, InstT2Abs (Ps n) (E n) (zOf n)) (rs : ∀ n, Fin (R n)) :
    ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < |(E n).W ω (rs n) - 1| := by
  intro ε hε
  refine launchNull_of_omega hconc (launchNull_of_cap hprob hLm
    (fun n ω => 2 * piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) *
      max ((E n).o0 (zOf n) ω) ((E n).rho (zOf n) ω) / ε)
    (fun n ω => 2 * (max ((E n).o0 (zOf n) ω) 0 + (E n).rho (zOf n) ω) / ε)
    (fun n => hI n (rs n) ε hε) (fun n ω hL => ?_) fun η hη => ?_)
  · refine (min_le_right _ _).trans ((div_le_div_iff_of_pos_right hε).2 ?_)
    have := pi_mul_max_le hL.1 ((E n).tgt (zOf n) ω) ((E n).o0 (zOf n) ω)
    have h' : piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) * max ((E n).o0 (zOf n) ω) ((E n).rho (zOf n) ω) ≤
        max ((E n).o0 (zOf n) ω) 0 + (E n).rho (zOf n) ω := this
    linarith
  · refine launchNull_mono (launchNull_or (ho0 (η * ε / 4) (by positivity)) (hρp (η * ε / 4) (by positivity)))
      fun n ω _ h => ?_
    rw [lt_div_iff₀ hε] at h
    by_contra hcon
    push Not at hcon
    obtain ⟨h1, h2⟩ := hcon
    have h3 : max ((E n).o0 (zOf n) ω) 0 ≤ η * ε / 4 := max_le h1 (by positivity)
    linarith

/-- **T(2)**: `P(D > ε) → 0` when `o₀(z_n) → 0` (part 1 with part 2, instance (v)). -/
theorem null_T2_D {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hδB : ∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω)
    (hρp : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).rho (zOf n) ω)
    (ho0 : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).o0 (zOf n) ω)
    (hI : ∀ n, InstT2D (Ps n) (E n) (zOf n)) :
    ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).err (zOf n) ω := by
  intro ε hε
  refine launchNull_of_omega hconc (launchNull_of_cap hprob hLm
    (fun n ω => (((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω +
      piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) * max ((E n).o0 (zOf n) ω) ((E n).rho (zOf n) ω)) / ε)
    (fun n ω => (((((E n).ss ω).B : ℝ) + 5) * (E n).delta (zOf n) ω +
      (max ((E n).o0 (zOf n) ω) 0 + (E n).rho (zOf n) ω)) / ε)
    (fun n => hI n ε hε) (fun n ω hL => ?_) fun η hη => ?_)
  · refine (min_le_right _ _).trans ((div_le_div_iff_of_pos_right hε).2 (add_le_add le_rfl ?_))
    exact pi_mul_max_le hL.1 ((E n).tgt (zOf n) ω) ((E n).o0 (zOf n) ω)
  · refine launchNull_mono (launchNull_or (hδB (η * ε / 3) (by positivity))
      (launchNull_or (ho0 (η * ε / 3) (by positivity)) (hρp (η * ε / 3) (by positivity))))
      fun n ω _ h => ?_
    rw [lt_div_iff₀ hε] at h
    by_contra hcon
    push Not at hcon
    obtain ⟨h1, h2, h3⟩ := hcon
    have h4 : max ((E n).o0 (zOf n) ω) 0 ≤ η * ε / 3 := max_le h2 (by positivity)
    linarith

/-! ## 6. Corollary 4 -/

/-- `ν < 1` forces a final particle that visits `z` in its window. -/
theorem exists_visit_of_nuPool_lt_one {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (z : Finset (Fin p)) {R : ℕ} (hR : 1 ≤ R) (u : Fin R → ℕ → ℝ) (h : nuPool D ss c z u < 1) :
    ∃ r, ∃ ρs ∈ islandTerms D ss c (u r), visitRec z ρs := by
  by_contra hcon
  push Not at hcon
  have hN : (0 : ℝ) < calN c := by exact_mod_cast TransferT.calN_pos c
  have hisl : ∀ r, nuIsland D ss c z (u r) = 1 := by
    intro r
    unfold nuIsland
    rw [List.map_congr_left (g := fun _ => (1 : ℝ)) (fun ρs hρs => ite_eq_right (hcon r ρs hρs)),
      TransferT.lsum_const, TransferT.islandTerms_length, mul_one, div_self hN.ne']
  have hR' : (0 : ℝ) < R := by exact_mod_cast hR
  unfold nuPool at h
  rw [Finset.sum_congr rfl fun r _ => hisl r, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, mul_one, div_self hR'.ne'] at h
  exact lt_irrefl _ h

/-- A visited model of `Ω` is scored (P3): the entry state is the end state of round `0`, the burn-in times are
states `k.succ` of rounds `1, …, L`. -/
theorem mem_Sc_of_visit {n p R : ℕ} {Ω' : Type*} {E : RunSetup n p R Ω'} {out : Ω' → RunOut p R}
    (hP3 : OccupiedScored E out) {ω : Ω'} (hL : ω ∈ E.launch) {r : Fin R}
    {ρs : TerminalRecord p (mStar p (E.ss ω).B) (calL (E.Cal ω))}
    (hρs : ρs ∈ islandTerms (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω r)) {z : Finset (Fin p)}
    (hz : z ∈ Omega (E.Dat ω)) (hv : visitRec z ρs) : z ∈ (out ω).Sc := by
  rcases hv with h | ⟨s, -, -, k, h⟩
  · have h' : (ρs ⟨0, by omega⟩).2.1 (Fin.last _) = z := h
    have := hP3 ω hL r ρs hρs ⟨0, by omega⟩ (Fin.last _)
    rw [h'] at this
    exact this hz
  · have := hP3 ω hL r ρs hρs s k.succ
    rw [h] at this
    exact this hz

/-- On the launch event, `ν < 1` and `π(z) > 1/2` give `HPM̂ = z` (P3 and T(4)). -/
theorem hpm_eq_of_nu_lt_one {n p R : ℕ} {Ω' : Type*} {E : RunSetup n p R Ω'} {out : Ω' → RunOut p R}
    (hOut : RunOutSpec E out) (hP3 : OccupiedScored E out) (hR : 1 ≤ R)
    {zOf : Data n p → Calib → Finset (Fin p)} {ω : Ω'} (hL : ω ∈ E.launch) (hν : E.nu zOf ω < 1)
    (hπ : 1 / 2 < piPost (E.Dat ω) (E.tgt zOf ω)) : (out ω).hpm = E.tgt zOf ω := by
  obtain ⟨r, ρs, hρs, hv⟩ :=
    exists_visit_of_nuPool_lt_one (E.Dat ω) (E.ss ω) (E.Cal ω) (E.tgt zOf ω) hR (E.U ω) hν
  have hz : E.tgt zOf ω ∈ Omega (E.Dat ω) := mem_Omega_of_piPost_pos hL.1 (by linarith)
  exact eq_of_isBestScored_of_half hL.1 (hOut.best ω hL) (mem_Sc_of_visit hP3 hL hρs hz hv) hπ

/-- On the launch event the output's inclusion estimates are the run's (S5). -/
theorem pipOf_eq {n p R : ℕ} {Ω' : Type*} {E : RunSetup n p R Ω'} {out : Ω' → RunOut p R}
    (hOut : RunOutSpec E out) {ω : Ω'} (hL : ω ∈ E.launch) (j : Fin p) :
    (out ω).pipOf j = pipHatPool (E.Dat ω) (E.ss ω) (E.Cal ω) (E.U ω) j := by
  unfold RunOut.pipOf pipHatPool
  congr 1
  exact Finset.sum_congr rfl fun r _ => hOut.pipr ω hL r j

/-- `mpmOf out = MPM̂` on the launch event. -/
theorem mpmOf_eq {n p R : ℕ} {Ω' : Type*} {E : RunSetup n p R Ω'} {out : Ω' → RunOut p R}
    (hOut : RunOutSpec E out) {ω : Ω'} (hL : ω ∈ E.launch) : (out ω).mpmOf = E.mpm ω := by
  ext j
  simp only [RunOut.mpmOf, RunSetup.mpm, mpmHat, Finset.mem_filter, Finset.mem_univ, true_and,
    pipOf_eq hOut hL j]

/-- `errOf out z = D` on the launch event. -/
theorem errOf_eq {n p R : ℕ} {Ω' : Type*} {E : RunSetup n p R Ω'} {out : Ω' → RunOut p R}
    (hOut : RunOutSpec E out) {ω : Ω'} (hL : ω ∈ E.launch) (z : Finset (Fin p)) :
    (out ω).errOf z = errPool (E.Dat ω) (E.ss ω) (E.Cal ω) z (E.U ω) := by
  unfold RunOut.errOf errPool
  simp only [pipOf_eq hOut hL]

/-- **`U = O_P(ρ_{z_n})`** (conditional Markov, `A7` l.710–712): `K = 42/ε` and `n₀` from concentration. -/
theorem U_OP_rho {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    {Ps : ∀ n, Measure (Ω' n)} {E : ∀ n, RunSetup n (p n) (R n) (Ω' n)}
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    {zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))} (hconc : LaunchConc Ps E zOf)
    (hP4 : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16)
    (hI : ∀ n, InstT3URel (Ps n) (E n) (zOf n)) :
    ∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧ K * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ≤ ENNReal.ofReal ε := by
  intro ε hε
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (ENNReal.tendsto_nhds_zero.1 (hconc (1 / 2) (by norm_num))
    (ENNReal.ofReal (ε / 2)) (ENNReal.ofReal_pos.2 (by positivity)))
  refine ⟨42 / ε, n₀, fun n hn => ?_⟩
  have := hprob n
  have hK : ε / 2 * (42 / ε) = 21 := by field_simp; ring
  have hfeas : Ps n {ω | ω ∈ (E n).launch ∧ (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω) ∧
      42 / ε * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ≤ ENNReal.ofReal (ε / 2) := by
    set A : ℕ → Set (Ω' n) := fun k => {ω | ω ∈ (E n).launch ∧ (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω) ∧
      42 / ε * (E n).rho (zOf n) ω + 1 / ((k : ℝ) + 1) < (E n).Uv (zOf n) ω} with hA
    have hmono : Monotone A := by
      intro k l hkl ω hω
      refine ⟨hω.1, hω.2.1, lt_of_le_of_lt ?_ hω.2.2⟩
      have hkl' : (k : ℝ) + 1 ≤ (l : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hkl 1
      have : (1 : ℝ) / ((l : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) := one_div_le_one_div_of_le (by positivity) hkl'
      linarith
    have hU : {ω | ω ∈ (E n).launch ∧ (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω) ∧
        42 / ε * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} = ⋃ k, A k := by
      ext ω
      simp only [Set.mem_ofPred_eq, Set.mem_iUnion, hA]
      constructor
      · rintro ⟨hL, hz, hlt⟩
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
        exact ⟨k, hL, hz, by linarith⟩
      · rintro ⟨k, hL, hz, hlt⟩
        exact ⟨hL, hz, lt_of_le_of_lt (le_add_of_nonneg_right (by positivity)) hlt⟩
    rw [hU, hmono.measure_iUnion]
    refine iSup_le fun k => (hI n (42 / ε) (1 / ((k : ℝ) + 1)) (by positivity) (by positivity)).trans ?_
    calc ∫⁻ ω in (E n).launch, ENNReal.ofReal (min 1 (min 1 (((((E n).ss ω).B : ℝ) + 5) *
            (E n).rho (zOf n) ω) / (42 / ε * (E n).rho (zOf n) ω + 1 / ((k : ℝ) + 1)))) ∂(Ps n)
        ≤ ∫⁻ ω in (E n).launch, ENNReal.ofReal (ε / 2) ∂(Ps n) := by
          refine setLIntegral_mono' (hLm n) fun ω hL => ENNReal.ofReal_le_ofReal ?_
          have hρ0 : 0 ≤ (E n).rho (zOf n) ω := rhoZ_nonneg hL.1 _
          have hB' : (((E n).ss ω).B : ℝ) ≤ 16 := by exact_mod_cast hP4 n ω hL
          have hc : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
          have hpos : 0 < 42 / ε * (E n).rho (zOf n) ω + 1 / ((k : ℝ) + 1) := by positivity
          refine (min_le_right _ _).trans ?_
          rw [div_le_iff₀ hpos]
          have h1 : ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω ≤ 21 * (E n).rho (zOf n) ω :=
            mul_le_mul_of_nonneg_right (by linarith) hρ0
          have h2 : ε / 2 * (42 / ε * (E n).rho (zOf n) ω + 1 / ((k : ℝ) + 1)) =
              21 * (E n).rho (zOf n) ω + ε / 2 * (1 / ((k : ℝ) + 1)) := by
            rw [mul_add, ← mul_assoc, hK]
          have h3 : 0 ≤ ε / 2 * (1 / ((k : ℝ) + 1)) := by positivity
          rw [h2]
          linarith [min_le_right (1 : ℝ) (((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω)]
      _ = ENNReal.ofReal (ε / 2) * Ps n (E n).launch := setLIntegral_const _ _
      _ ≤ ENNReal.ofReal (ε / 2) * 1 := mul_le_mul' le_rfl prob_le_one
      _ = ENNReal.ofReal (ε / 2) := mul_one _
  calc Ps n {ω | ω ∈ (E n).launch ∧ 42 / ε * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω}
      ≤ Ps n ({ω | ω ∈ (E n).launch ∧ (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω) ∧
          42 / ε * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ∪
          {ω | ω ∈ (E n).launch ∧ 1 / 2 < (E n).delta (zOf n) ω}) := by
        refine measure_mono fun ω hω => ?_
        by_cases hz : (E n).tgt (zOf n) ω ∈ Omega ((E n).Dat ω)
        · exact Or.inl ⟨hω.1, hz, hω.2⟩
        · exact Or.inr ⟨hω.1, half_lt_deltaZ_of_not_mem hω.1.1 hz⟩
    _ ≤ _ := measure_union_le _ _
    _ ≤ ENNReal.ofReal (ε / 2) + ENNReal.ofReal (ε / 2) := add_le_add hfeas (hn₀ n hn)
    _ = ENNReal.ofReal ε := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1
        ring

/-! ## 7. The cores -/

/-- **Part T, large samples**, with the instances of Lemma `A7:lemM` as hypotheses. -/
theorem T_large_core {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (p n) (R n) (Ω' n))
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    (hR : ∀ n, 1 ≤ R n) (out : ∀ n, Ω' n → RunOut (p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n)))
    (hconc : LaunchConc Ps E zOf)
    (hmove : (∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) ∨
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω)
    (hI1 : ∀ n, InstT1Island (Ps n) (E n) (zOf n)) (hI2 : ∀ n, InstT1Pool (Ps n) (E n) (zOf n))
    (hI3 : ∀ n, InstT3U (Ps n) (E n) (zOf n)) (hI4 : ∀ n, InstT2Abs (Ps n) (E n) (zOf n))
    (hI5 : ∀ n, InstT2D (Ps n) (E n) (zOf n)) :
    -- T(4), T(5)
    LaunchNull Ps E (fun n ω => (E n).tgt (zOf n) ω ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ (E n).tgt (zOf n) ω) ∧
    ((∀ n, StoreSpec (E n) (out n)) →
      ∀ n, ∀ ω ∈ (E n).launch, (E n).tgt (zOf n) ω ∈ (out n ω).Tlist →
        (∀ j, |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ ((E n).tgt (zOf n) ω) j| ≤ (E n).delta (zOf n) ω) ∧
        |zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) - 1| ≤ (E n).delta (zOf n) ω) ∧
    -- T(1)
    (∀ (rs : ∀ n, Fin (R n)) (a θ : ℝ), 0 < a → 0 < θ →
      LaunchNull Ps E fun n ω => θ < (E n).errR (zOf n) ω (rs n) ∧ a ≤ (E n).W ω (rs n)) ∧
    (∀ a θ : ℝ, 0 < a → 0 < θ →
      LaunchNull Ps E fun n ω => θ < (E n).err (zOf n) ω ∧ ∀ r, a ≤ (E n).W ω r) ∧
    (∀ a : ℝ, 0 < a →
      LaunchNull Ps E fun n ω => (∀ r, a ≤ (E n).W ω r) ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    -- T(3)
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω + ε < (E n).err (zOf n) ω) ∧
    (∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    -- T(2)
    ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).o0 (zOf n) ω) →
      (∀ (rs : ∀ n, Fin (R n)) (ε : ℝ), 0 < ε → LaunchNull Ps E fun n ω => ε < |(E n).W ω (rs n) - 1|) ∧
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).err (zOf n) ω) := by
  have hρ := rho_tail hconc hmove
  have hδB := deltaB_tail hconc hρ
  have hρp := rho_plain_tail hρ
  have hU := null_U hprob hLm hconc hρ hI3
  exact ⟨null_T4 hOut hconc, list_T5 hOut zOf,
    fun rs a θ ha hθ => null_T1_island hprob hLm hconc hδB hI1 rs ha hθ,
    fun a θ ha hθ => null_T1_pool hprob hLm hconc hδB hI2 ha hθ,
    fun a ha => null_T1_mpm hprob hLm hconc hδB hI2 ha,
    null_T3_D hR hU, null_T3_mpm hR hU,
    fun ho0 => ⟨fun rs => null_T2_W hprob hLm hconc hρp ho0 hI4 rs,
      null_T2_D hprob hLm hconc hδB hρp ho0 hI5⟩⟩

/-- **Corollary 4**, with the instances (iii), (iii′) of Lemma `A7:lemM` as hypotheses. -/
theorem cor_visit_core {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (p n) (R n) (Ω' n))
    (hprob : ∀ n, IsProbabilityMeasure (Ps n)) (hLm : ∀ n, MeasurableSet (E n).launch)
    (hR : ∀ n, 1 ≤ R n) (out : ∀ n, Ω' n → RunOut (p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hP3 : ∀ n, OccupiedScored (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n)))
    (hconc : LaunchConc Ps E zOf) (hP4 : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16)
    (hI3 : ∀ n, InstT3U (Ps n) (E n) (zOf n)) (hIrel : ∀ n, InstT3URel (Ps n) (E n) (zOf n)) :
    -- `D ≤ ν + U`, `U = O_P(ρ_{z_n})`
    (∀ n, ∀ ω ∈ (E n).launch, (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω) ∧
    (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧ K * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ≤ ENNReal.ofReal ε) ∧
    -- the display
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧
      ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
    -- (V½) and (V0) for any events `C_n`
    (∀ C : ∀ n, Set (Ω' n),
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ C n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ C n ∧
          ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).err (zOf n) ω)) ∧
    -- delivered outputs on the completion events
    (∀ (Cev : ∀ n, Set (Ω' n)) (outG : ∀ n, Ω' n → RunOut (p n) (R n)),
      (∀ n, RunGuardedSpec (E n) (Cev n) (out n) (outG n)) →
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ Cev n ∧
          ((outG n ω).mpmOf ≠ (E n).tgt (zOf n) ω ∨ (outG n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ ε < (outG n ω).errOf ((E n).tgt (zOf n) ω))) := by
  have hρ := rho_tail hconc (Or.inl hP4)
  have hU := null_U hprob hLm hconc hρ hI3
  have hmpm := null_T3_mpm hR hU
  have hle : ∀ n, ∀ ω ∈ (E n).launch, (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω :=
    fun n ω hL => TransferT.errPool_le_nu_U ((E n).Dat ω) hL.1 ((E n).ss ω) ((E n).Cal ω)
      ((E n).tgt (zOf n) ω) (hR n) ((E n).U ω)
  -- the display
  have hdisp : ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧
      ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω) := by
    intro ε hε
    refine launchNull_mono (launchNull_or (hmpm ε hε) (hconc (1 / 4) (by norm_num))) fun n ω hL h => ?_
    rcases h.2 with hm | hh
    · exact Or.inl ⟨h.1, hm⟩
    · refine Or.inr ?_
      by_contra hcon
      push Not at hcon
      have hδ : (E n).delta (zOf n) ω = 1 - piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) := rfl
      have hπ : 1 / 2 < piPost ((E n).Dat ω) ((E n).tgt (zOf n) ω) := by linarith
      exact hh (hpm_eq_of_nu_lt_one (hOut n) (hP3 n) (hR n) hL (by linarith [h.1]) hπ)
  -- (V½), (V0)
  have hV : ∀ C : ∀ n, Set (Ω' n),
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ C n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ C n ∧
          ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).err (zOf n) ω) := by
    intro C
    constructor
    · rintro ⟨ε, hε, hC⟩
      refine launchNull_mono (launchNull_or hC (hdisp ε hε)) fun n ω _ h => ?_
      rcases le_or_gt ((E n).nu (zOf n) ω) (1 / 2 - ε) with hν | hν
      · exact Or.inr ⟨hν, h.2⟩
      · exact Or.inl ⟨h.1, hν⟩
    · intro hC ε hε
      refine launchNull_mono (launchNull_or (hC (ε / 2) (by positivity)) (hU (ε / 2) (by positivity)))
        fun n ω hL h => ?_
      have h1 := hle n ω hL
      by_contra hcon
      push Not at hcon
      obtain ⟨h2, h3⟩ := hcon
      have h4 := h2 h.1
      linarith [h.2]
  refine ⟨hle, U_OP_rho hprob hLm hconc hP4 hIrel, hdisp, hV, ?_⟩
  intro Cev outG hS6
  obtain ⟨h1, h2⟩ := hV Cev
  refine ⟨fun hc => launchNull_mono (h1 hc) fun n ω hL h => ?_,
    fun hc ε hε => launchNull_mono (h2 hc ε hε) fun n ω hL h => ?_⟩
  · have hg := hS6 n ω hL h.1
    rw [hg, mpmOf_eq (hOut n) hL] at h
    exact h
  · have hg := hS6 n ω hL h.1
    rw [hg, errOf_eq (hOut n) hL] at h
    exact h


/-! ## 8. The relative instance (iii′) from module C2 -/

/-- Island term of (iii′): `(∑_i V_i e_i) / (c₀ N τ(x))`, `τ` a threshold fixed by `x = (data, calibration,
delivery)`. -/
def gUrel {n p : ℕ} (ssOf : Data n p → SamplerSettings p) (zOf : Data n p → Calib → Finset (Fin p)) (c0 : ℝ)
    (τ : Data n p × Calib × Bool → ℝ) (x : Data n p × Calib × Bool) (y : ℕ → ℝ) : ℝ≥0∞ :=
  OneIsland.gU ssOf zOf c0 (τ x) x y

open Classical in
theorem measurable_gUrel {n p : ℕ} (ssOf : Data n p → SamplerSettings p)
    (hss : ∀ ss, MeasurableSet {D : Data n p | ssOf D = ss}) {zOf : Data n p → Calib → Finset (Fin p)}
    (hzm : TargetMeasurable zOf) (c0 : ℝ) {τ : Data n p × Calib × Bool → ℝ} (hτ : Measurable τ) :
    Measurable (Function.uncurry (gUrel ssOf zOf c0 τ)) := by
  show Measurable fun q : (Data n p × Calib × Bool) × (ℕ → ℝ) =>
    ENNReal.ofReal (((islandTerms q.1.1 (ssOf q.1.1) q.1.2.1 q.2).map fun ρs =>
      if visitRec (zOf q.1.1 q.1.2.1) ρs then
        eRec q.1.1 (ssOf q.1.1) (calL q.1.2.1) (zOf q.1.1 q.1.2.1) ρs else 0).sum /
      (c0 * calN q.1.2.1 * τ q.1))
  exact ((OneIsland.meas_Usum1 ssOf hss hzm).div
    ((measurable_const.mul OneIsland.meas_calN1).mul (hτ.comp measurable_fst))).ennreal_ofReal

/-- **(iii′) T(3), relative threshold** (conditional Markov with a threshold `τ(X) > 0` fixed by the data and the
calibration): `Ps(𝓛 ∩ {z ∈ Ω} ∩ {U > τ}) ≤ ∫_𝓛 min{1, v / τ}`, `v = min{1, (B + 5) ρ_z}`. Same proof as
`inst_T3_U` (Lemma `A7:lemM`(b) with the island sums `∑_i V_i e_i`). -/
theorem inst_T3_U_rel {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hT3 : HypT3U Ps E) {τ : Data n p × Calib × Bool → ℝ} (hτm : Measurable τ) (hτ : ∀ x, 0 < τ x) :
    Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ τ (runX E ω) < E.Uv zOf ω}
      ≤ ∫⁻ ω in E.launch, ENNReal.ofReal
          (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) / τ (runX E ω))) ∂Ps := by
  have := hLaw.prob
  have hX := measurable_runX hLaw
  have hA := measurableSet_goodSet hLaw hzm
  have hg : ∀ _r : Fin R, Measurable (Function.uncurry (gUrel E.ssOf zOf R τ)) :=
    fun _ => measurable_gUrel E.ssOf hLaw.meas_ss hzm _ hτm
  have hsub : {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ τ (runX E ω) < E.Uv zOf ω} ⊆
      runX E ⁻¹' goodSet E zOf := fun ω hω => ⟨hω.1, hω.2.1⟩
  have hF : ∀ ω ∈ {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ τ (runX E ω) < E.Uv zOf ω} ∩
      runX E ⁻¹' goodSet E zOf, 1 ≤ ∑ r ∈ Finset.univ, gUrel E.ssOf zOf R τ (runX E ω) (E.U ω r) := by
    intro ω hω
    have hε := hτ (runX E ω)
    have hlt : τ (runX E ω) <
        Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω) := hω.1.2.2
    have h1 : 1 ≤ Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω) /
        τ (runX E ω) := by
      rw [le_div_iff₀ hε, one_mul]
      exact le_of_lt hlt
    have h2 := T3U_ofReal_eq E hR zOf hε ω ω
    calc (1 : ℝ≥0∞) = ENNReal.ofReal 1 := ENNReal.ofReal_one.symm
      _ ≤ ENNReal.ofReal (Uvis (E.Dat ω) (E.ssOf (E.Dat ω)) (E.Cal ω) (zOf (E.Dat ω) (E.Cal ω)) (E.U ω) /
          τ (runX E ω)) := ENNReal.ofReal_le_ofReal h1
      _ = ∑ r ∈ Finset.univ, gUrel E.ssOf zOf R τ (runX E ω) (E.U ω r) := h2
  rw [← Set.inter_eq_left.2 hsub]
  refine le_trans (lemM_sum_measure_le Ps hX Finset.univ (fun r => measurable_stream hLaw r)
    (fun r => hLaw.indep r) hg hA hF) ?_
  refine le_trans (setLIntegral_mono' (hX hA)
    (g := fun ω => ENNReal.ofReal (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) / τ (runX E ω))))
    fun ω hω => ?_) (lintegral_mono_set fun ω hω => hω.1)
  exact T3U_point hLaw hR hzm hT3 (hτ (runX E ω)) ω hω.1.1 hω.2

/-- The threshold `K max{ρ, 0} + c` as a function of `x = (data, calibration, delivery)`. -/
def tauRel {n p : ℕ} (zOf : Data n p → Calib → Finset (Fin p)) (K c : ℝ) (x : Data n p × Calib × Bool) : ℝ :=
  K * max (rhoZ x.1 (zOf x.1 x.2.1)) 0 + c

theorem measurable_tauRel {n p : ℕ} {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (K c : ℝ) : Measurable (tauRel zOf K c) := by
  have h2 : Measurable fun x : Data n p × Calib × Bool => zOf x.1 x.2.1 :=
    (hzm : Measurable fun y : Data n p × Calib => zOf y.1 y.2).comp (measurable_fst.prodMk measurable_snd.fst)
  have h3 : Measurable fun x : Data n p × Calib × Bool => piPost x.1 (zOf x.1 x.2.1) :=
    (DMeas.of_measurable h2).measurable_bind (fun S x => piPost x.1 S)
      fun S => (measurable_piPost S).comp measurable_fst
  have h4 : Measurable fun x : Data n p × Calib × Bool =>
      (1 - piPost x.1 (zOf x.1 x.2.1)) / piPost x.1 (zOf x.1 x.2.1) :=
    (measurable_const.sub h3).div h3
  show Measurable fun x : Data n p × Calib × Bool =>
    K * max ((1 - piPost x.1 (zOf x.1 x.2.1)) / piPost x.1 (zOf x.1 x.2.1)) 0 + c
  exact ((h4.max measurable_const).const_mul K).add_const c

/-- (iii′) in the form `InstT3URel` (threshold `Kρ + c` on the launch event, where `ρ ≥ 0`). -/
theorem instT3URel {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {Ps : Measure Ω'} {E : RunSetup n p R Ω'}
    (hLaw : RunLaw Ps E) (hR : 1 ≤ R) {zOf : Data n p → Calib → Finset (Fin p)} (hzm : TargetMeasurable zOf)
    (hT3 : HypT3U Ps E) : InstT3URel Ps E zOf := by
  intro K c hK hc
  have hτpos : ∀ x, 0 < tauRel zOf K c x := fun x =>
    add_pos_of_nonneg_of_pos (mul_nonneg hK (le_max_right _ _)) hc
  have hρ : ∀ ω ∈ E.launch, tauRel zOf K c (runX E ω) = K * E.rho zOf ω + c := fun ω hL => by
    show K * max (rhoZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω))) 0 + c =
      K * rhoZ (E.Dat ω) (zOf (E.Dat ω) (E.Cal ω)) + c
    rw [max_eq_left (rhoZ_nonneg hL.1 _)]
  calc Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ K * E.rho zOf ω + c < E.Uv zOf ω}
      ≤ Ps {ω | ω ∈ E.launch ∧ E.tgt zOf ω ∈ Omega (E.Dat ω) ∧ tauRel zOf K c (runX E ω) < E.Uv zOf ω} :=
        measure_mono fun ω hω => ⟨hω.1, hω.2.1, by rw [hρ ω hω.1]; exact hω.2.2⟩
    _ ≤ ∫⁻ ω in E.launch, ENNReal.ofReal
          (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) / tauRel zOf K c (runX E ω))) ∂Ps :=
        inst_T3_U_rel hLaw hR hzm hT3 (measurable_tauRel hzm K c) hτpos
    _ ≤ ∫⁻ ω in E.launch, ENNReal.ofReal (min 1 (min 1 ((((E.ss ω).B : ℝ) + 5) * E.rho zOf ω) /
          (K * E.rho zOf ω + c))) ∂Ps :=
        setLIntegral_mono' (measurableSet_launch' hLaw) fun ω hL => le_of_eq (by rw [hρ ω hL])

end LargeSample

/-! ## 9. The mains -/

/-- **Theorem 5, Part T, large samples.** Statement identical to `SmcBvs.thm_bridge_T_large`. -/
theorem thm_bridge_T_large {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (p n) (R n) (Ω' n)) (hLaw : ∀ n, RunLaw (Ps n) (E n))
    (hR : ∀ n, 1 ≤ R n) (out : ∀ n, Ω' n → RunOut (p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))) (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf)
    (hmove : (∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) ∨
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) :
    -- T(4), T(5)
    LaunchNull Ps E (fun n ω => (E n).tgt (zOf n) ω ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ (E n).tgt (zOf n) ω) ∧
    ((∀ n, StoreSpec (E n) (out n)) →
      ∀ n, ∀ ω ∈ (E n).launch, (E n).tgt (zOf n) ω ∈ (out n ω).Tlist →
        (∀ j, |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ ((E n).tgt (zOf n) ω) j| ≤ (E n).delta (zOf n) ω) ∧
        |zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) - 1| ≤ (E n).delta (zOf n) ω) ∧
    -- T(1)
    (∀ (rs : ∀ n, Fin (R n)) (a θ : ℝ), 0 < a → 0 < θ →
      LaunchNull Ps E fun n ω => θ < (E n).errR (zOf n) ω (rs n) ∧ a ≤ (E n).W ω (rs n)) ∧
    (∀ a θ : ℝ, 0 < a → 0 < θ →
      LaunchNull Ps E fun n ω => θ < (E n).err (zOf n) ω ∧ ∀ r, a ≤ (E n).W ω r) ∧
    (∀ a : ℝ, 0 < a →
      LaunchNull Ps E fun n ω => (∀ r, a ≤ (E n).W ω r) ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    -- T(3)
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω + ε < (E n).err (zOf n) ω) ∧
    (∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    -- T(2)
    ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).o0 (zOf n) ω) →
      (∀ (rs : ∀ n, Fin (R n)) (ε : ℝ), 0 < ε → LaunchNull Ps E fun n ω => ε < |(E n).W ω (rs n) - 1|) ∧
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).err (zOf n) ω) := by
  have hprob : ∀ n, IsProbabilityMeasure (Ps n) := fun n => (hLaw n).prob
  have hLm : ∀ n, MeasurableSet (E n).launch := fun n => LargeSample.measurableSet_launch' (hLaw n)
  exact LargeSample.T_large_core Ps E hprob hLm hR out hOut zOf hconc hmove
    (fun n r a θ ha hθ => inst_T1_island (hLaw n) (hzm n)
      (fun D hD ss c z hz =>
        (thm_bridge_T1 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.2.2.2.2.1) r ha hθ)
    (fun n a θ ha hθ => inst_T1_pool (hLaw n) (hR n) (hzm n)
      (fun D hD ss c z hz => (thm_bridge_T1 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.2.1)
      (fun D hD ss c z hz =>
        (thm_bridge_T1 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.2.2.1) ha hθ)
    (fun n ε hε => inst_T3_U (hLaw n) (hR n) (hzm n)
      (fun D hD ss c z hz => (thm_bridge_T3 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.2.1)
      hε)
    (fun n r ε hε => inst_T2_abs (hLaw n) (hzm n)
      (fun D hD ss c z hz => (thm_bridge_T2 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2)
      r hε)
    (fun n ε hε => inst_T2_D (hLaw n) (hR n) (hzm n)
      (fun D hD ss c z hz => (thm_bridge_T1 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.1)
      (fun D hD ss c z hz =>
        (thm_bridge_T1 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.2.2.2.1)
      (fun D hD ss c z hz => (thm_bridge_T2 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).1)
      hε)

/-- **Corollary 4 (visits).** Statement identical to `SmcBvs.cor_visit`. -/
theorem cor_visit {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (p n) (R n) (Ω' n)) (hLaw : ∀ n, RunLaw (Ps n) (E n))
    (hR : ∀ n, 1 ≤ R n) (out : ∀ n, Ω' n → RunOut (p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hP3 : ∀ n, OccupiedScored (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))) (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf) (hP4 : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) :
    -- `D ≤ ν + U`, `U = O_P(ρ_{z_n})`
    (∀ n, ∀ ω ∈ (E n).launch, (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω) ∧
    (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧ K * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ≤ ENNReal.ofReal ε) ∧
    -- the display
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧
      ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
    -- (V½) and (V0) for any events `C_n`
    (∀ C : ∀ n, Set (Ω' n),
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ C n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ C n ∧
          ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).err (zOf n) ω)) ∧
    -- delivered outputs on the completion events
    (∀ (Cev : ∀ n, Set (Ω' n)) (outG : ∀ n, Ω' n → RunOut (p n) (R n)),
      (∀ n, RunGuardedSpec (E n) (Cev n) (out n) (outG n)) →
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ Cev n ∧
          ((outG n ω).mpmOf ≠ (E n).tgt (zOf n) ω ∨ (outG n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ ε < (outG n ω).errOf ((E n).tgt (zOf n) ω))) := by
  have hprob : ∀ n, IsProbabilityMeasure (Ps n) := fun n => (hLaw n).prob
  have hLm : ∀ n, MeasurableSet (E n).launch := fun n => LargeSample.measurableSet_launch' (hLaw n)
  have hT3 : ∀ n, HypT3U (Ps n) (E n) := fun n D hD ss c z hz =>
    (thm_bridge_T3 D hD ss c (hR n) (Ps n) (hLaw n).prob (E n).U (hLaw n).iid z hz).2.2.1
  exact LargeSample.cor_visit_core Ps E hprob hLm hR out hOut hP3 zOf hconc hP4
    (fun n ε hε => inst_T3_U (hLaw n) (hR n) (hzm n) (hT3 n) hε)
    (fun n => LargeSample.instT3URel (hLaw n) (hR n) (hzm n) (hT3 n))

end T5
end SmcBvs
