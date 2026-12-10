import SmcBvs.Thm4.AbstractFeynmanKac
import SmcBvs.Thm4.Positive

/-! # Finite-particle bounds for the calibrated sampler -/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset
open SmcBvs.Thm4.AbstractFK

namespace SmcBvs.Thm4.Part123Bridge

abbrev State {n p : ℕ} (D : Data n p) := {S : Finset (Fin p) // S ∈ Omega D}

instance {n p : ℕ} (D : Data n p) : Nonempty (State D) := ⟨⟨∅, empty_mem_Omega D⟩⟩

def concreteModel {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    Model (State D) where
  start := {
    mass := fun x => pi0 D ss x
    nonneg := fun x => Positive.pi0_nonneg D ss hD x
    total := (Finset.sum_coe_sort (Omega D) _).trans (Positive.pi0_sum_eq_one D ss hD) }
  positive x := Positive.pi0_pos_of_mem_Omega D ss hD x.property
  d x := dFunc D ss x

theorem concrete_b {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (concreteModel D hD ss).b = dMax D ss := by
  apply le_antisymm
  · exact Finset.sup'_le _ _ fun x _ => Finset.le_sup' (dFunc D ss) x.property
  · exact Finset.sup'_le _ _ fun x hx => (concreteModel D hD ss).le_b ⟨x,hx⟩

theorem concrete_M {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (concreteModel D hD ss).M = Mn D ss := by
  rw [Positive.Mn_eq_exp_dMax_div D ss hD, Model.M, concrete_b]
  congr 1
  exact Finset.sum_coe_sort (Omega D) (fun S => pi0 D ss S * Real.exp (dFunc D ss S))

theorem concrete_q {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (s : ℝ) (x : State D) : ((concreteModel D hD ss).q s).mass x = qPhi D ss s x := by
  let F := concreteModel D hD ss
  let k := Real.exp (-(s * F.b)) / Z0bar D ss
  have hk : k ≠ 0 := div_ne_zero (Real.exp_pos _).ne' (Positive.Z0bar_pos D ss hD).ne'
  have weight (y : State D) : F.start.mass y * F.weight s y = gammaPhi D ss s y * k := by
    change pi0 D ss y * Real.exp (s * (dFunc D ss y - F.b)) = _
    rw [pi0, ite_eq_left y.property, gammaPhi, ite_eq_left y.property, mul_sub, Real.exp_sub]
    dsimp only [k]
    rw [Real.exp_neg]
    ring
  have z : F.zeta s = (∑ y ∈ Omega D, gammaPhi D ss s y) * k := by
    simp only [Model.zeta, Law.mean, weight, ← Finset.sum_mul]
    congr 1
    exact Finset.sum_coe_sort (Omega D) (gammaPhi D ss s)
  change (F.start.mass x * F.weight s x) / F.zeta s = _
  rw [weight, z, qPhi, mul_div_mul_right _ _ hk]

def concreteGrid (g : GridL) : Grid (glT g) :=
  ⟨Positive.one_le_glT g, (glGrid g).val, (glGrid g).property.1, (glGrid g).property.2.1,
    (glGrid g).property.2.2⟩

theorem concrete_temp (g : GridL) (t : ℕ) : (concreteGrid g).temp t = gridAt (glGrid g) t := by
  by_cases ht : t ≤ glT g
  · simp [Grid.temp, concreteGrid, gridAt, min_eq_left ht, Nat.lt_succ_of_le ht]
  · have hlt : ¬ t < glT g + 1 := by omega
    rw [gridAt, dite_eq_right hlt]
    calc
      (glGrid g).val ⟨min t (glT g), Nat.lt_succ_of_le (min_le_right _ _)⟩ =
          (glGrid g).val (Fin.last (glT g)) :=
        congrArg (glGrid g).val (Fin.ext (min_eq_right (le_of_not_ge ht)))
      _ = 1 := (glGrid g).property.2.1

abbrev Record {p : ℕ} (ss : SamplerSettings p) (g : GridL) := TerminalRecord p (mStar p ss.B) (glL g)

/-- Interior kernels restricted to admissible models and the terminal recording law. -/
structure KernelInvHyp {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) : Prop where
  support : ∀ φ (x : State D) y, y ∉ Omega D → Kker D ss φ x y = 0
  nonneg : ∀ φ (x y : State D), 0 ≤ Kker D ss φ x y
  total : ∀ φ (x : State D), ∑ y ∈ Omega D, Kker D ss φ x y = 1
  invariant : ∀ φ (y : State D), ∑ x ∈ Omega D, qPhi D ss φ x * Kker D ss φ x y = qPhi D ss φ y
  terminal_nonneg : ∀ (x : State D) ρ, 0 ≤ KTker D ss (glL g) x ρ
  terminal_total : ∀ (x : State D), ∑ ρ, KTker D ss (glL g) x ρ = 1
  recording_mean : ∀ j, ∑ ρ, piBar D ss g ρ * hRec D ss (glL g) j ρ = pipPost D j
  recording_bounds : ∀ j ρ, hRec D ss (glL g) j ρ ∈ Set.Icc 0 1

private theorem law_ext {α : Type*} [Fintype α] {a b : Law α} (h : ∀ x, a.mass x = b.mass x) : a = b := by
  cases a
  cases b
  congr
  exact funext h

def concreteDynamics {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (hK : KernelInvHyp D ss g) :
    Dynamics (State D) (Record ss g) (concreteModel D hD ss) (concreteGrid g) where
  K i x := {
    mass := fun y => Kker D ss ((concreteGrid g).temp (i.val+1)) x y
    nonneg := hK.nonneg _ x
    total := (Finset.sum_coe_sort (Omega D) _).trans (hK.total _ x) }
  invariant i := by
    apply law_ext
    intro y
    simp only [Law.bind, concrete_q]
    exact (Finset.sum_coe_sort (Omega D) _).trans (hK.invariant _ y)
  KT x := ⟨KTker D ss (glL g) x, hK.terminal_nonneg x, hK.terminal_total x⟩

theorem concrete_terminal_mass {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {g : GridL}
    (hD : ValidData D) (hK : KernelInvHyp D ss g) (ρ : Record ss g) :
    (concreteDynamics D hD ss g hK).μT.mass ρ = piBar D ss g ρ := by
  change ∑ x : State D, ((concreteModel D hD ss).q 1).mass x * KTker D ss (glL g) x ρ = _
  simp only [concrete_q, Positive.qPhi_one_eq_piPost D ss hD]
  exact Finset.sum_coe_sort (Omega D) (fun S => piPost D S * KTker D ss (glL g) S ρ)

theorem concrete_target {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {g : GridL}
    (hD : ValidData D) (hK : KernelInvHyp D ss g) (j : Fin p) :
    (concreteDynamics D hD ss g hK).μT.mean (hRec D ss (glL g) j) = pipPost D j := by
  simpa only [Law.mean, concrete_terminal_mass] using hK.recording_mean j

/-- The run interface uses the particle history for moment bounds and the stream
functional for transferring independence between islands. -/
structure ConcreteRunHyp {n p R : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (c : Calib) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω')
    (U : Ω' → Fin R → ℕ → ℝ) (hK : KernelInvHyp D ss c.1) where
  run : Fin R → (concreteDynamics D hD ss c.1 hK).flow.Run (calN c) (calT c) Ω' P
  evidence : ∀ r ω, StreamInUnit (U ω) → (concreteDynamics D hD ss c.1 hK).W ((run r).particles ω) = Wr D ss c (U ω) r
  inclusion : ∀ r j ω, StreamInUnit (U ω) → (concreteDynamics D hD ss c.1 hK).estimate (run r)
    (hRec D ss (calL c) j) ω = pipHatR D ss c (U ω) r j
  measurable_evidence : Measurable (fun u => (islandRun D ss c u).Zhat / Zev D)

theorem pooled_evidence {n p R : ℕ} {D : Data n p} {hD : ValidData D} {ss : SamplerSettings p}
    {c : Calib} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'} {U : Ω' → Fin R → ℕ → ℝ}
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK) (ω : Ω') (hu : StreamInUnit (U ω)) :
    (concreteDynamics D hD ss c.1 hK).pooledW H.run ω = Wpool D ss c (U ω) := by
  simp only [Dynamics.pooledW, pooled, fun r => H.evidence r ω hu, Wr, Wpool, ZhatPool, ← Finset.sum_div]
  ring

theorem stream_bounds {n p R : ℕ} {D : Data n p} {hD : ValidData D} {ss : SamplerSettings p}
    {c : Calib} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'} {U : Ω' → Fin R → ℕ → ℝ}
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK) (hR : 0 < R)
    (ω : Ω') (hu : StreamInUnit (U ω)) :
    (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
      0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss := by
  let A := concreteDynamics D hD ss c.1 hK
  constructor
  · intro r
    simpa only [A, Set.mem_Ioc, H.evidence r ω hu, concrete_M] using
      A.W_mem (H.run r).positiveN ((H.run r).particles ω)
  · simpa only [A, Set.mem_Ioc, pooled_evidence H ω hu, concrete_M] using A.pooled_W_mem hR H.run ω

private theorem stream_unit_ae {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    {U : Ω' → Fin R → ℕ → ℝ} (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) :
    ∀ᵐ ω ∂P, StreamInUnit (U ω) := by
  apply ae_all_iff.mpr
  intro r
  apply ae_all_iff.mpr
  intro i
  apply ae_of_ae_map ((hU r).1 i).aemeasurable
  rw [(hU r).2.2 i]
  exact ae_restrict_mem measurableSet_Ico

private theorem pooled_inclusion {n p R : ℕ} {D : Data n p} {hD : ValidData D} {ss : SamplerSettings p}
    {c : Calib} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'} {U : Ω' → Fin R → ℕ → ℝ}
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK) (j : Fin p)
    (ω : Ω') (hu : StreamInUnit (U ω)) :
    pooled (fun r => (concreteDynamics D hD ss c.1 hK).estimate (H.run r)
      (hRec D ss (calL c) j)) ω = pipHatPool D ss c (U ω) j := by
  simp only [pooled, fun r => H.inclusion r j ω hu, pipHatPool]

private theorem measure_bound {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    [IsProbabilityMeasure P] {s t : Set Ω'} {b : ℝ} (h : s =ᵐ[P] t) (hb : P.real s ≤ b) :
    P t ≤ ENNReal.ofReal b := by
  rw [← measure_congr h, ← ofReal_measureReal]
  exact ENNReal.ofReal_le_ofReal hb

theorem part1_of_fk_run {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK) :
    (∀ r, Integrable (fun ω => Wr D ss c (U ω) r) P ∧ ∫ ω, Wr D ss c (U ω) r ∂P = 1) ∧
    (Integrable (fun ω => Wpool D ss c (U ω)) P ∧ ∫ ω, Wpool D ss c (U ω) ∂P = 1) ∧
    (∀ r j, Integrable (fun ω => Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j) P ∧
      ∫ ω, Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j ∂P = pipPost D j) ∧
    (∀ a : ℝ, 0 < a → a < 1 → P {ω | Zev D < a * ZhatPool D ss c (U ω)} ≤ ENNReal.ofReal a) ∧
    (∀ ω, StreamInUnit (U ω) →
      (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss) ∧
    (∀ᵐ ω ∂P, (∀ r, 0 < Wr D ss c (U ω) r ∧ Wr D ss c (U ω) r ≤ Mn D ss) ∧
        0 < Wpool D ss c (U ω) ∧ Wpool D ss c (U ω) ≤ Mn D ss) := by
  let := hP
  let A := concreteDynamics D hD ss c.1 hK
  have hi (r) := (A.W_L2 (H.run r)).integrable (by norm_num : 1 ≤ (2 : ℝ≥0∞))
  have hp : Integrable (A.pooledW H.run) P :=
    (integrable_finsetSum _ (fun r _ => hi r)).div_const _
  have ew (r) : (fun ω => A.W ((H.run r).particles ω)) =ᵐ[P] fun ω => Wr D ss c (U ω) r :=
    (stream_unit_ae hU).mono (H.evidence r)
  have ep : A.pooledW H.run =ᵐ[P] fun ω => Wpool D ss c (U ω) :=
    (stream_unit_ae hU).mono (pooled_evidence H)
  refine ⟨?_, ⟨hp.congr ep, (integral_congr_ae ep).symm.trans (A.pooled_part1 hR H.run)⟩,
    ?_, ?_, stream_bounds H hR, (stream_unit_ae hU).mono (stream_bounds H hR)⟩
  · intro r
    exact ⟨(hi r).congr (ew r), (integral_congr_ae (ew r)).symm.trans (A.part1 (H.run r))⟩
  · intro r j
    let f := hRec D ss (calL c) j
    have hprod : Integrable (fun ω => A.W ((H.run r).particles ω) * A.estimate (H.run r) f ω) P :=
      A.integrable_terminal (H.run r) (terminalTest f) (· * ·)
    have e : (fun ω => A.W ((H.run r).particles ω) * A.estimate (H.run r) f ω) =ᵐ[P]
        fun ω => Wr D ss c (U ω) r * pipHatR D ss c (U ω) r j := by
      filter_upwards [stream_unit_ae hU] with ω hu
      exact congrArg₂ (· * ·) (H.evidence r ω hu) (H.inclusion r j ω hu)
    exact ⟨hprod.congr e, (integral_congr_ae e).symm.trans
      ((A.terminal_weighted (H.run r) f).trans (concrete_target hD hK j))⟩
  · intro a ha ha'
    apply measure_bound (s := {ω | 1 < a * A.pooledW H.run ω}) _ (A.pooled_markov hR H.run ⟨ha,ha'⟩).1
    filter_upwards [ep] with ω hω
    rw [hω, Wpool, ← mul_div_assoc, lt_div_iff₀ (Positive.Zev_pos D hD), one_mul]

private theorem transfer_tails {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (e : X =ᵐ[P] Y) {M n t : ℝ}
    (tails : ∀ v δ a : ℝ, 0 < v → 0 < δ → a ∈ Set.Ioo 0 1 →
      P.real {ω | M*v ≤ |X ω-1|} ≤ 2*Real.exp (-2*n*v^2/t) ∧
      P.real {ω | 1+δ ≤ X ω} ≤ Real.exp (-(2*n*(1/M)/t)*(Real.sqrt (1+δ)-1)^2) ∧
      P.real {ω | X ω ≤ a} ≤ Real.exp (-(n*(1/M)/t)*(1-Real.sqrt a)^2)) :
    (∀ v : ℝ, 0 < v → P {ω | M*v ≤ |Y ω-1|} ≤ ENNReal.ofReal (2*Real.exp (-(2*n*v^2/t)))) ∧
    (∀ δ : ℝ, 0 < δ → P {ω | 1+δ ≤ Y ω} ≤
      ENNReal.ofReal (Real.exp (-(2*n/(t*M)*(Real.sqrt (1+δ)-1)^2)))) ∧
    (∀ a : ℝ, 0 < a → a < 1 → P {ω | Y ω ≤ a} ≤
      ENNReal.ofReal (Real.exp (-(n/(t*M)*(1-Real.sqrt a)^2)))) := by
  have ha : (1/2 : ℝ) ∈ Set.Ioo 0 1 := by constructor <;> norm_num
  have coeff (u : ℝ) : u * (1/M) / t = u / (t*M) := by
    simp only [div_eq_mul_inv, one_mul, mul_inv_rev]
    ring
  refine ⟨fun v hv => ?_, fun δ hδ => ?_, fun a h0 h1 => ?_⟩
  · apply measure_bound (s := {ω | M*v ≤ |X ω-1|})
    · filter_upwards [e] with ω hω using by simp only [hω]
    · simpa only [neg_div, neg_mul] using (tails v 1 _ hv zero_lt_one ha).1
  · apply measure_bound (s := {ω | 1+δ ≤ X ω})
    · filter_upwards [e] with ω hω using by simp only [hω]
    · simpa only [coeff, neg_mul] using (tails 1 δ _ zero_lt_one hδ ha).2.1
  · apply measure_bound (s := {ω | X ω ≤ a})
    · filter_upwards [e] with ω hω using by simp only [hω]
    · simpa only [coeff, neg_mul] using (tails 1 1 a zero_lt_one zero_lt_one ⟨h0,h1⟩).2.2

private theorem memLp_pooled {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {R : ℕ} {X : Fin R → Ω → ℝ} (hX : ∀ r, MemLp (X r) 2 P) : MemLp (pooled X) 2 P := by
  change MemLp (fun ω => (∑ r, X r ω) / (R : ℝ)) 2 P
  simpa only [div_eq_inv_mul] using
    (memLp_finsetSum Finset.univ (fun r _ => hX r)).const_mul (R : ℝ)⁻¹

private theorem transfer_variance {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (e : X =ᵐ[P] Y) (hX : MemLp X 2 P) {v : ℝ} (hv : variance X P ≤ v) :
    evariance Y P ≤ ENNReal.ofReal v := by
  rw [← evariance_congr e, ← ofReal_variance hX]
  exact ENNReal.ofReal_le_ofReal hv

theorem part2_of_fk_run {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK) :
    Vbound (Mn D ss) (calN c) (calT c) ≤ (Mn D ss - 1) * min 1 ((calT c : ℝ) / calN c) ∧
    (∀ r, evariance (fun ω => Wr D ss c (U ω) r) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c))) ∧
    evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c)) ∧
    (iIndepFun (fun r ω => U ω r) P →
      evariance (fun ω => Wpool D ss c (U ω)) P ≤ ENNReal.ofReal (Vbound (Mn D ss) (calN c) (calT c) / R)) ∧
    (∀ r, ∀ v : ℝ, 0 < v → P {ω | Mn D ss * v ≤ |Wr D ss c (U ω) r - 1|}
      ≤ ENNReal.ofReal (2 * Real.exp (-(2 * calN c * v ^ 2 / calT c)))) ∧
    (∀ r, ∀ δ : ℝ, 0 < δ → P {ω | 1 + δ ≤ Wr D ss c (U ω) r}
      ≤ ENNReal.ofReal (Real.exp (-(2 * calN c / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
    (∀ r, ∀ a : ℝ, 0 < a → a < 1 → P {ω | Wr D ss c (U ω) r ≤ a}
      ≤ ENNReal.ofReal (Real.exp (-(calN c / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2)))) ∧
    (iIndepFun (fun r ω => U ω r) P →
      (∀ v : ℝ, 0 < v → P {ω | Mn D ss * v ≤ |Wpool D ss c (U ω) - 1|}
        ≤ ENNReal.ofReal (2 * Real.exp (-(2 * (R * calN c) * v ^ 2 / calT c)))) ∧
      (∀ δ : ℝ, 0 < δ → P {ω | 1 + δ ≤ Wpool D ss c (U ω)}
        ≤ ENNReal.ofReal (Real.exp (-(2 * (R * calN c) / (calT c * Mn D ss) * (Real.sqrt (1 + δ) - 1) ^ 2)))) ∧
      (∀ a : ℝ, 0 < a → a < 1 → P {ω | Wpool D ss c (U ω) ≤ a}
        ≤ ENNReal.ofReal (Real.exp (-((R * calN c) / (calT c * Mn D ss) * (1 - Real.sqrt a) ^ 2))))) ∧
    (∀ a : ℝ, 0 < a → a < 1 →
      (∀ r, P {ω | Wr D ss c (U ω) r ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) ∧
      P {ω | Wpool D ss c (U ω) ≤ a} ≤ ENNReal.ofReal ((Mn D ss - 1) / (Mn D ss - a))) := by
  let := hP
  let A := concreteDynamics D hD ss c.1 hK
  let F := concreteModel D hD ss
  have ew (r) : (fun ω => A.W ((H.run r).particles ω)) =ᵐ[P] fun ω => Wr D ss c (U ω) r :=
    (stream_unit_ae hU).mono (H.evidence r)
  have ep : A.pooledW H.run =ᵐ[P] fun ω => Wpool D ss c (U ω) :=
    (stream_unit_ae hU).mono (pooled_evidence H)
  have indep (h : iIndepFun (fun r ω => U ω r) P) :
      iIndepFun (fun r ω => A.W ((H.run r).particles ω)) P := by
    exact (h.comp (fun _ u => (islandRun D ss c u).Zhat / Zev D)
      (fun _ => H.measurable_evidence)).congr (fun r => (ew r).symm)
  have hp : MemLp (A.pooledW H.run) 2 P :=
    memLp_pooled (fun r => A.W_L2 (H.run r))
  have tails (r) := transfer_tails (ew r) (M := F.M) (n := calN c) (t := calT c)
    (fun _ _ _ hv hd ha => A.part2 (H.run r) hv hd ha)
  have cv : V F.M (calT c) (calN c) = Vbound (Mn D ss) (calN c) (calT c) := by
    rw [show F.M = Mn D ss from concrete_M D hD ss]; rfl
  refine ⟨V_le _ (Positive.one_le_Mn D ss hD) _ _ (Positive.one_le_calN c), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro r
    exact transfer_variance (ew r) (A.W_L2 (H.run r)) ((A.part2_variance (H.run r)).trans_eq cv)
  · exact transfer_variance ep hp ((A.pooled_part2_variance hR H.run).trans_eq cv)
  · intro h
    exact transfer_variance ep hp ((A.independent_variance hR H.run (indep h)).trans_eq
      (congrArg (fun v : ℝ => v / R) cv))
  · intro r; simpa only [F, concrete_M] using (tails r).1
  · intro r; simpa only [F, concrete_M] using (tails r).2.1
  · intro r; simpa only [F, concrete_M] using (tails r).2.2
  · intro h
    have hm := (lt_of_lt_of_le zero_lt_one F.one_le_M).ne'
    have hz : iIndepFun (fun r ω => A.flow.z ((H.run r).particles ω) (glT c.1)) P := by
      have h' := (indep h).comp (fun _ (w : ℝ) => w / F.M) (fun _ => measurable_id.div_const _)
      convert h' using 1
      funext r ω
      exact (mul_div_cancel_left₀ (A.flow.z ((H.run r).particles ω) (glT c.1)) hm).symm
    simpa only [F, concrete_M] using transfer_tails ep (M := F.M) (n := (R:ℝ)*calN c) (t := calT c)
      (fun _ _ _ hv hd ha => A.pooled_tails hR H.run hz hv hd ha)
  · intro a _ ha
    constructor
    · intro r
      apply measure_bound (s := {ω | A.W ((H.run r).particles ω) ≤ a})
      · filter_upwards [ew r] with ω hω using by simp only [hω]
      · simpa only [F, concrete_M] using support_lower_tail P _ F.one_le_M ha
          (fun ω => (A.W_mem (H.run r).positiveN ((H.run r).particles ω)).2)
          ((A.W_L2 (H.run r)).integrable (by norm_num)) (A.part1 (H.run r))
    · apply measure_bound (s := {ω | A.pooledW H.run ω ≤ a})
      · filter_upwards [ep] with ω hω using by simp only [hω]
      · simpa only [concrete_M] using A.pooled_lower hR H.run ha

private theorem failure_measurable {E B : Type} [Fintype E] [Nonempty E] [Fintype B]
    {T N R p : ℕ} {F : Model E} {G : Grid T} {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} (A : Dynamics E B F G) (I : Fin R → A.flow.Run N T Ω P)
    (h : Fin p → E ⊕ B → ℝ) (s : ℝ) : MeasurableSet (⋃ i, A.failure I h i s) := by
  apply MeasurableSet.iUnion
  rintro ⟨r,j,b⟩
  have hw : Measurable (fun ω => A.W ((I r).particles ω)) :=
    measurable_const.mul (((I r).measurable_history (by omega : T ≤ T+1)
      (fun hist => A.flow.pastZ T hist)).mono ((I r).filtration.le _) le_rfl |>
      fun m => by simpa only [Flow.pastZ_history] using m)
  have hy (j : Fin p) : Measurable (fun ω => empirical ((I r).particles ω T) (h j)) :=
    ((I r).measurable_history (le_refl (T+1)) (fun past => empirical past.2 (h j))).mono
      ((I r).filtration.le _) le_rfl
  induction j using Fin.cases with
  | zero => cases b <;> first | exact measurableSet_le hw measurable_const | exact measurableSet_le measurable_const hw
  | succ j => cases b <;> first | exact measurableSet_lt (hy j) measurable_const | exact measurableSet_lt measurable_const (hy j)

private abbrev test {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) (j : Fin p) :
    State D ⊕ Record ss g → ℝ := terminalTest (hRec D ss (glL g) j)

private theorem test_mem {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {g : GridL}
    (hK : KernelInvHyp D ss g) (j : Fin p) (x) : test D ss g j x ∈ Set.Icc 0 1 := by
  cases x with
  | inl => exact ⟨le_rfl, zero_le_one⟩
  | inr b => exact hK.recording_bounds j b

private theorem good_errors {n p R : ℕ} {D : Data n p} {hD : ValidData D} {ss : SamplerSettings p}
    {c : Calib} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'} {U : Ω' → Fin R → ℕ → ℝ}
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK) (hR : 0 < R)
    {s : ℝ} {ω : Ω'} (hu : StreamInUnit (U ω)) (hgood : ω ∉ ⋃ i,
      (concreteDynamics D hD ss c.1 hK).failure H.run (test D ss c.1) i s) :
    AllErrLE D ss c (U ω) s := by
  let A := concreteDynamics D hD ss c.1 hK
  obtain ⟨w,y,wp,yp⟩ := A.simultaneous_bounds hR H.run (test D ss c.1) hgood
  have target (j : Fin p) : A.μT.mean (hRec D ss (calL c) j) = pipPost D j :=
    concrete_target hD hK j
  refine ⟨fun r => ?_, ?_, fun r j => ?_, fun j => ?_⟩
  · simpa only [A, H.evidence r ω hu] using (w r).le
  · simpa only [A, pooled_evidence H ω hu] using wp.le
  · have hj := y r j
    change |A.estimate (H.run r) (hRec D ss (calL c) j) ω - A.μT.mean (hRec D ss (calL c) j)| ≤ s at hj
    rw [target j] at hj
    rw [← H.inclusion r j ω hu]
    exact hj
  · have hj := yp j
    change |pooled (fun r => A.estimate (H.run r) (hRec D ss (calL c) j)) ω -
      A.μT.mean (hRec D ss (calL c) j)| ≤ s at hj
    rw [target j] at hj
    rw [← pooled_inclusion H j ω hu]
    exact hj

/-- PD-T4-1 chooses the Bernstein radius only when it is at most one, including ties. -/
private theorem epsilon_eq (M : ℝ) (hM : 0 ≤ M) (T N : ℕ) (l : ℝ) :
    epsilonStar (Real.sqrt (l*M^2*(T+1)/(2*N))) (Real.sqrt (l*4*(T+1)*M/N)) =
      epsStar M T N l := by
  have h : Real.sqrt (l*M^2*(T+1)/(2*N)) = epsH M T N l := by
    rw [show l*M^2*(T+1)/(2*N) = M^2*((T+1)*l/(2*N)) by ring,
      Real.sqrt_mul (sq_nonneg M), Real.sqrt_sq hM, epsH]
  have b : Real.sqrt (l*4*(T+1)*M/N) = epsB M T N l := by
    rw [show l*4*(T+1)*M/N = 2^2*((T+1)*M*l/N) by ring,
      Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2^2), Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 2), epsB]
  rw [h,b,epsilonStar,epsStar]
  by_cases hb : epsB M T N l ≤ 1
  · by_cases hbh : epsB M T N l ≤ epsH M T N l
    · simp [hb, hbh]
    · simp [hb, hbh, min_eq_left (le_of_not_ge hbh)]
  · simp [hb]

private theorem E₂_eq (M : ℝ) (T N : ℕ) : E₂ M T N = E2bound M T N := by
  unfold E₂ E2bound
  rcases le_total (M^2) (8*M) with h | h
  · rw [min_eq_left h, min_eq_left]
    · ring
    · apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
      nlinarith [mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ (T:ℝ)+1)]
  · rw [min_eq_right h, min_eq_right]
    · ring
    · apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
      nlinarith [mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ (T:ℝ)+1)]

private theorem transfer_sq {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {X Y : Ω → ℝ}
    (e : X =ᵐ[P] Y) (a b : ℝ) (hi : Integrable (fun ω => (X ω-a)^2) P)
    (hb : (∫ ω, (X ω-a)^2 ∂P) ≤ b) :
    ∫⁻ ω, ENNReal.ofReal ((Y ω-a)^2) ∂P ≤ ENNReal.ofReal b := by
  have he : (fun ω => ENNReal.ofReal ((X ω-a)^2)) =ᵐ[P] fun ω => ENNReal.ofReal ((Y ω-a)^2) := by
    filter_upwards [e] with ω hω using by rw [hω]
  rw [← lintegral_congr_ae he, ← ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ fun _ => sq_nonneg _)]
  exact ENNReal.ofReal_le_ofReal hb

theorem part3_of_fk_run {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    {hK : KernelInvHyp D ss c.1} (H : ConcreteRunHyp D hD ss c P U hK)
    (α : ℝ) (hα0 : 0 < α) (hα1 : α < 1) :
    P {ω | ¬ AllErrLE D ss c (U ω) (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α))} ≤ ENNReal.ofReal α ∧
    (∀ ω, AllErrLE D ss c (U ω) (epsStar (Mn D ss) (calT c) (calN c) (ellA R p α)) →
      (∀ j, epsStar (Mn D ss) (calT c) (calN c) (ellA R p α) < |pipPost D j - 1 / 2|) →
      mpmHat D ss c (U ω) = mpmPost D) ∧
    (∀ r j, ∫⁻ ω, ENNReal.ofReal ((pipHatR D ss c (U ω) r j - pipPost D j) ^ 2) ∂P
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ j, ∫⁻ ω, ENNReal.ofReal ((pipHatPool D ss c (U ω) j - pipPost D j) ^ 2) ∂P
      ≤ ENNReal.ofReal (E2bound (Mn D ss) (calT c) (calN c))) ∧
    (∀ r j, Integrable (fun ω => pipHatR D ss c (U ω) r j) P ∧
      |∫ ω, pipHatR D ss c (U ω) r j ∂P - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    (∀ j, Integrable (fun ω => pipHatPool D ss c (U ω) j) P ∧
      |∫ ω, pipHatPool D ss c (U ω) j ∂P - pipPost D j|
        ≤ min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
          (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))) ∧
    min (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c)) / 2)
        (Real.sqrt (Vbound (Mn D ss) (calN c) (calT c) * E2bound (Mn D ss) (calT c) (calN c)))
      ≤ 3 * (calT c + 1) * Mn D ss / calN c := by
  let := hP
  let A := concreteDynamics D hD ss c.1 hK
  let F := concreteModel D hD ss
  let h := test D ss c.1
  let Y (r : Fin R) (j : Fin p) (ω : Ω') := A.estimate (H.run r) (hRec D ss (calL c) j) ω
  let Z (j : Fin p) := pooled (fun r => Y r j)
  have ey (r j) : Y r j =ᵐ[P] fun ω => pipHatR D ss c (U ω) r j :=
    (stream_unit_ae hU).mono (H.inclusion r j)
  have ez (j) : Z j =ᵐ[P] fun ω => pipHatPool D ss c (U ω) j :=
    (stream_unit_ae hU).mono (pooled_inclusion H j)
  have ht (j) : A.target (h j) = pipPost D j := concrete_target hD hK j
  have hm : F.M = Mn D ss := concrete_M D hD ss
  have hv : V F.M (calT c) (calN c) = Vbound (Mn D ss) (calN c) (calT c) := by rw [hm]; rfl
  have he : E₂ F.M (calT c) (calN c) = E2bound (Mn D ss) (calT c) (calN c) := by rw [hm,E₂_eq]
  have hi (r j) : Integrable (Y r j) P := A.integrable_terminal (H.run r) (h j) (fun _ y => y)
  have hy2 (r j) : MemLp (Y r j) 2 P :=
    (memLp_two_iff_integrable_sq (hi r j).aestronglyMeasurable).mpr
      (A.integrable_terminal (H.run r) (h j) (fun _ y => y^2))
  have hz2 (j) : MemLp (Z j) 2 P := memLp_pooled (fun r => hy2 r j)
  have half (z : ℝ) : (1/2)*z = z/2 := by ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · let s := epsStar (Mn D ss) (calT c) (calN c) (ellA R p α)
    let bad := ⋃ i, A.failure H.run h i s
    have hprob : 1-α ≤ P.real badᶜ := by
      have hsim := A.simultaneous hR H.run h (test_mem hK) ⟨hα0, hα1⟩
      change 1 - α ≤ P.real (⋃ i, A.failure H.run h i (epsilonStar
        (Real.sqrt (ellA R p α * F.M ^ 2 * (calT c + 1) / (2 * calN c)))
        (Real.sqrt (ellA R p α * 4 * (calT c + 1) * F.M / calN c))))ᶜ at hsim
      rw [epsilon_eq F.M (zero_le_one.trans F.one_le_M) (calT c) (calN c) (ellA R p α), hm] at hsim
      exact hsim
    have m : MeasurableSet bad := failure_measurable A H.run h s
    rw [probReal_compl_eq_one_sub m] at hprob
    have sub : {ω | ¬ AllErrLE D ss c (U ω) s} ≤ᵐ[P] bad := by
      filter_upwards [stream_unit_ae hU] with ω hu
      exact fun hn => Classical.byContradiction (fun hg => hn (good_errors H hR hu hg))
    apply (measure_mono_ae sub).trans
    rw [← ofReal_measureReal]
    exact ENNReal.ofReal_le_ofReal (by linarith)
  · intro ω good gap
    ext j
    simpa only [mpmHat, mpmPost, Finset.mem_filter, Finset.mem_univ, true_and] using
      (median_decision (good.2.2.2 j) (gap j)).1
  · intro r j
    apply transfer_sq (ey r j)
    · exact A.integrable_terminal (H.run r) (h j) (fun _ y => (y-pipPost D j)^2)
    · change (∫ ω, (empirical ((H.run r).particles ω (calT c)) (h j) - _)^2 ∂P) ≤ _
      rw [← ht, ← he]
      exact A.mse (H.run r) _ (test_mem hK j)
  · intro j
    apply transfer_sq (ez j)
    · exact ((hz2 j).sub (memLp_const (pipPost D j))).integrable_sq
    · rw [← ht, ← he]
      exact A.pooled_mse hR H.run _ (test_mem hK j)
  · intro r j
    refine ⟨(hi r j).congr (ey r j), ?_⟩
    rw [← integral_congr_ae (ey r j), ← ht j, ← hv, ← he, ← half]
    exact A.bias (H.run r) _ (test_mem hK j)
  · intro j
    refine ⟨((hz2 j).integrable (by norm_num)).congr (ez j), ?_⟩
    rw [← integral_congr_ae (ez j), ← ht j, ← hv, ← he, ← half]
    exact A.pooled_bias_bound hR H.run _ (test_mem hK j)
  · rw [← hv, ← he, ← hm, ← half]
    exact bias_rate F.M F.one_le_M (calT c) (calN c) (Positive.one_le_calN c)

theorem part5a_rates_of_fk_run {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (g : GridL) {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω']
    (P : Measure Ω') (hP : IsProbabilityMeasure P) (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r) {hK : KernelInvHyp D ss g}
    (H : ∀ k, ConcreteRunHyp D hD ss (calOf g k) P (U k) hK) :
    ∀ x : ℝ, 0 < x → ∀ k : ℕ,
      P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
        ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(2 * x ^ 2 / (Mn D ss ^ 2 * (glT g + 1))))) ∧
      (x ≤ Real.sqrt (k + 1) →
        P {ω | AnyErrGt D ss (calOf g k) (U k ω) (x / Real.sqrt (k + 1))}
          ≤ ENNReal.ofReal (2 * R * (p + 1) * Real.exp (-(x ^ 2 / (4 * (glT g + 1) * Mn D ss))))) := by
  let := hP
  intro x hx k
  let A := concreteDynamics D hD ss g hK
  let F := concreteModel D hD ss
  let I := (H k).run
  let h := test D ss g
  let s := x / Real.sqrt (k+1)
  have hsqrt : 0 < Real.sqrt (k+1) := Real.sqrt_pos.mpr (by positivity)
  have hs : 0 < s := div_pos hx hsqrt
  let bad := fun i => A.failure I h i s
  have union_bound (b : ℝ) (hb : ∀ i, P.real (bad i) ≤ b) :
      P {ω | AnyErrGt D ss (calOf g k) (U k ω) s} ≤ ENNReal.ofReal (2*R*(p+1)*b) := by
    have inc : {ω | AnyErrGt D ss (calOf g k) (U k ω) s} ≤ᵐ[P] ⋃ i, bad i := by
      filter_upwards [stream_unit_ae (hU k)] with ω hu
      intro hf
      by_contra hg
      obtain ⟨w,wp,y,yp⟩ := good_errors (H k) hR hu hg
      rcases hf with ⟨r,hh⟩ | hh | ⟨r,j,hh⟩ | ⟨j,hh⟩
      · exact (w r).not_gt hh
      · exact wp.not_gt hh
      · exact (y r j).not_gt hh
      · exact (yp j).not_gt hh
    apply (measure_mono_ae inc).trans
    rw [← ofReal_measureReal]
    apply ENNReal.ofReal_le_ofReal
    refine (measureReal_iUnion_fintype_le _).trans ((Finset.sum_le_sum (fun i _ => hb i)).trans_eq ?_)
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin,
      Fintype.card_bool, nsmul_eq_mul, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat]
    ring
  have hk : (k:ℝ)+1 ≠ 0 := by positivity
  have sq : ((calN (calOf g k):ℝ) * s^2) = x^2 := by
    change ((k+1:ℕ):ℝ) * (x / Real.sqrt (k+1))^2 = _
    rw [div_pow, Real.sq_sqrt (by positivity)]
    push_cast
    field_simp
  have eH : -2*(calN (calOf g k):ℝ)*(F.c*s)^2/(glT g+1) =
      -(2*x^2/(Mn D ss ^ 2 * (glT g+1))) := by
    rw [← concrete_M D hD ss, ← sq]
    change -2*_ *((1/F.M)*s)^2/_ = -(2*(_*s^2)/(F.M^2*_))
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring
  have eB : -((calN (calOf g k):ℝ)*F.c)*s^2/(4*(glT g+1)) =
      -(x^2/(4*(glT g+1)*Mn D ss)) := by
    rw [← concrete_M D hD ss, ← sq]
    change -(_*(1/F.M))*s^2/_ = -((_ * s^2)/(4*_*F.M))
    simp only [div_eq_mul_inv, mul_inv_rev]
    ring
  constructor
  · apply union_bound
    rintro ⟨r,j,b⟩
    rw [← eH]
    induction j using Fin.cases with
    | zero =>
      obtain ⟨hu,hl⟩ := A.evidence_H (I r) hs
      cases b <;> first | exact hu | exact hl
    | succ j =>
      obtain ⟨hu,hl⟩ := A.lem10 (I r) (h j) (test_mem hK j) hs
      cases b <;> first | exact hu.trans (min_le_left _ _) | exact hl.trans (min_le_left _ _)
  · intro hx1
    apply union_bound
    rintro ⟨r,j,b⟩
    rw [← eB]
    induction j using Fin.cases with
    | zero =>
      obtain ⟨hu,hl⟩ := A.evidence_B (I r) hs ((div_le_one hsqrt).mpr hx1)
      cases b <;> first | exact hu | exact hl
    | succ j =>
      obtain ⟨hu,hl⟩ := A.lem10 (I r) (h j) (test_mem hK j) hs
      cases b <;> first | exact hu.trans (min_le_right _ _) | exact hl.trans (min_le_right _ _)

end SmcBvs.Thm4.Part123Bridge
