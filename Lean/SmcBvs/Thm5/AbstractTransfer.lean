import SmcBvs.Thm4.AbstractFeynmanKac

/-!
# Theorem 5, Part T: particle-system facts at the level of the abstract island

Everything here is stated for an arbitrary `Dynamics` and an arbitrary run `I` of its
flow (`Thm4/AbstractFeynmanKac.lean`). The concrete island is an instance; a later
module instantiates these lemmas. Paper: `appendix/A7_thm5.tex`, (In-3), (In-4),
eq. `A7:FK`, T(1), T(2), T(3) ("Bound on U", "Second claim").

* `FK_stage`, `FK_interior`, `FK_terminal` — (A7:FK) at every horizon and for every test,
  with the normalised weight `Wstage A X t = z_t / ζ_t` (`Wstage_zero`, `Wstage_last`).
* `T1_pointwise`, `T1_mean`, `T1_markov` (+ pooled forms) — T(1).
* `T2_recursion`, `T2_uh`, `T2_one_stage`, `T2_monotone`, `T2_telescope`, `T2_sum_u0`,
  `T2_conclusion`, `T2_abs` (+ pooled form) — T(2).
* `terminal_condexp`, `proposal_last_mean`, `T3_bound`, `T3_bound_U`, `T3_second`
  (+ pooled form) — T(3), "Bound on U" and "Second claim".

Objects not present in Thm 4 and defined here: `interiorTest`, `Wstage` (= `W_(t)`),
`hTilt` (= `h_{t+1}` on the tagged space), `uRel` (= `u_t`), `Dsf` (= `𝖣_t`),
`o0`, `rho`, `kernelMean` (the terminal kernel tested, with the identity on records).
-/

noncomputable section

open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set Filter
open SmcBvs.Thm4.AbstractFK

namespace SmcBvs.T5

universe u v

/-! ## Definitions -/

/-- A test on model states, extended by zero to terminal records. -/
def interiorTest {E B : Type u} (g : E → ℝ) : E ⊕ B → ℝ := Sum.elim g (fun _ => 0)

/-- Indicator of the terminal-record tag. -/
def inrInd {E B : Type u} : E ⊕ B → ℝ := Sum.elim (fun _ => 0) (fun _ => 1)

section Defs
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N : ℕ}
  {F : Model E} {D : Grid T}

/-- The normalised weight `W_(t) = z_t / ζ_t` of the paper (In-4). -/
def Wstage (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N) (t : ℕ) : ℝ :=
  A.flow.z X t / F.zeta (D.temp t)

/-- `h_{t+1} = Ḡ_{t+1} / Ḡ_{t+1}(z)`, as a test on the tagged stage-`t` space. On model
states it is `exp (Δ_{t+1} (d x - d z))` (`hTilt_inl`). -/
def hTilt (A : Dynamics E Pterm F D) (z : E) (t : ℕ) : E ⊕ Pterm → ℝ :=
  fun y => A.flow.G t y / F.weight (D.temp (t+1) - D.temp t) z

/-- `u_t(x) = q_t(x) / q_t(z)`. -/
def uRel (F : Model E) (D : Grid T) (z : E) (t : ℕ) (x : E) : ℝ :=
  (F.q (D.temp t)).mass x / (F.q (D.temp t)).mass z

/-- `𝖣_t = W_(t) / q_t(z)`. -/
def Dsf (A : Dynamics E Pterm F D) (z : E) (X : Flow.Population (fun _ => E ⊕ Pterm) N)
    (t : ℕ) : ℝ :=
  Wstage A X t / (F.q (D.temp t)).mass z

/-- `o₀(z) = (1 - π₀(z)) / π₀(z)`. -/
def o0 (F : Model E) (z : E) : ℝ := (1 - F.start.mass z) / F.start.mass z

/-- `ρ_z = (1 - π(z)) / π(z)`. -/
def rho (F : Model E) (z : E) : ℝ := (1 - F.π.mass z) / F.π.mass z

/-- The last flow kernel tested against `terminalTest f`: the terminal kernel `K_T(x, f)` at
a model state, the record itself at a terminal record. -/
def kernelMean (A : Dynamics E Pterm F D) (f : Pterm → ℝ) : E ⊕ Pterm → ℝ :=
  Sum.elim (fun x => (A.KT x).mean f) f

end Defs

/-! ## (In-4), eq. (A7:FK): all horizons, arbitrary tests -/

section FK
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N : ℕ}
  {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

theorem Wstage_zero (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N) :
    Wstage A X 0 = 1 := by
  simp [Wstage, Flow.z]

theorem Wstage_last (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N) :
    Wstage A X T = A.W X := by
  rw [Wstage, D.temp_last, F.zeta_one, A.W_eq_div]

theorem Wstage_pos (A : Dynamics E Pterm F D) (hN : 0 < N)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) (t : ℕ) : 0 < Wstage A X t :=
  div_pos (A.flow.z_mem hN X t).1 (F.zeta_pos _)

/-- Integrability of every function of `(z_t, X_t)`, `t ≤ T`. -/
theorem integrable_stage {S : ℕ → Type u} [∀ t, Fintype (S t)] {Fl : Flow S}
    [IsProbabilityMeasure P] (I : Fl.Run N T Ω P) {t : ℕ} (ht : t ≤ T)
    (k : ℝ → (Fin N → S t) → ℝ) :
    Integrable (fun ω => k (Fl.z (I.particles ω) t) (I.particles ω t)) P := by
  convert I.integrable_history (t := t+1) (by omega) (fun h => k (Fl.pastZ t h.1) h.2) using 1
  funext ω
  simp [Flow.history, Flow.pastZ_history]

/-- (A7:FK) at every horizon `t ≤ T`, every test on the tagged stage space. -/
theorem FK_stage [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {t : ℕ} (ht : t ≤ T) (g : E ⊕ Pterm → ℝ) :
    (∫ ω, Wstage A (I.particles ω) t * empirical (I.particles ω t) g ∂P) = (A.lawAt t).mean g := by
  have hz := (F.zeta_pos (D.temp t)).ne'
  calc (∫ ω, Wstage A (I.particles ω) t * empirical (I.particles ω t) g ∂P)
      = (∫ ω, A.flow.z (I.particles ω) t * empirical (I.particles ω t) g ∂P) /
          F.zeta (D.temp t) := by
        rw [← integral_div]
        congr 1
        funext ω
        simp only [Wstage]
        ring
    _ = (A.lawAt t).mean g := by
        rw [I.weighted_mean ht, A.lem5 t ht, mul_div_cancel_left₀ _ hz]

/-- (A7:FK) before the horizon: `E[W_(t) η_t(g)] = q_{ξ_t}(g)` for every test `g` on model states. -/
theorem FK_interior [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {t : ℕ} (ht : t < T) (g : E → ℝ) :
    (∫ ω, Wstage A (I.particles ω) t * empirical (I.particles ω t) (interiorTest g) ∂P) =
      (F.q (D.temp t)).mean g := by
  rw [FK_stage A I ht.le]
  simp [Dynamics.lawAt, ht, interiorTest]

/-- (A7:FK) at the horizon: `E[W · N⁻¹ Σ_i g(X_T^i)] = μ_T(g)` for every test on records. -/
theorem FK_terminal [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    (g : Pterm → ℝ) :
    (∫ ω, A.W (I.particles ω) * A.estimate I g ω ∂P) = A.μT.mean g :=
  A.terminal_weighted I g

/-- Before the horizon every particle is almost surely a model state. -/
theorem ae_interior [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {t : ℕ} (ht : t < T) :
    ∀ᵐ ω ∂P, ∀ i, ∃ x, I.particles ω t i = Sum.inl x := by
  have hN := I.positiveN
  have hg01 : ∀ y : E ⊕ Pterm, inrInd y ∈ Icc (0:ℝ) 1 := by
    intro y
    cases y <;> simp [inrInd]
  have hint : Integrable (fun ω => A.flow.z (I.particles ω) t *
      empirical (I.particles ω t) inrInd) P :=
    integrable_stage I ht.le (fun r Y => r * empirical Y inrInd)
  have hnn : 0 ≤ fun ω => A.flow.z (I.particles ω) t * empirical (I.particles ω t) inrInd :=
    fun ω => mul_nonneg (A.flow.z_mem hN _ t).1.le (empirical_mem hN _ hg01).1
  have h0 : (∫ ω, A.flow.z (I.particles ω) t * empirical (I.particles ω t) inrInd ∂P) = 0 := by
    rw [I.weighted_mean ht.le, A.lem5 t ht.le]
    simp [Dynamics.lawAt, ht, inrInd]
  have hae := (integral_eq_zero_iff_of_nonneg hnn hint).mp h0
  filter_upwards [hae] with ω hω i
  have hω : A.flow.z (I.particles ω) t * empirical (I.particles ω t) inrInd = 0 := hω
  have hz := (A.flow.z_mem hN (I.particles ω) t).1
  have he : empirical (I.particles ω t) inrInd = 0 := by
    rcases mul_eq_zero.mp hω with h | h
    · exact absurd h hz.ne'
    · exact h
  have hs : ∑ j, inrInd (I.particles ω t j) = 0 := by
    simp only [empirical] at he
    rcases div_eq_zero_iff.mp he with h | h
    · exact h
    · exact absurd h (by exact_mod_cast hN.ne')
  have hi := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => (hg01 _).1)).mp hs i
    (Finset.mem_univ i)
  rcases hx : I.particles ω t i with x | b
  · exact ⟨x, rfl⟩
  · rw [hx] at hi
    simp [inrInd] at hi

end FK

/-! ## T(1) -/

section T1
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N R : ℕ}
  {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

theorem estimate_mem [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) {e : Pterm → ℝ} (he : ∀ b, e b ∈ Icc 0 1) (ω : Ω) :
    A.estimate I e ω ∈ Icc 0 1 := by
  refine empirical_mem I.positiveN _ (fun y => ?_)
  cases y with
  | inl x => simp [terminalTest]
  | inr b => simpa [terminalTest] using he b

theorem estimate_nonneg [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) {e : Pterm → ℝ} (he : ∀ b, 0 ≤ e b) (ω : Ω) :
    0 ≤ A.estimate I e ω := by
  have h := empirical_mono (I.particles ω T) (f := fun _ => (0:ℝ)) (g := terminalTest e)
    (fun y => by cases y <;> simp [terminalTest, he])
  rwa [empirical_const I.positiveN] at h

/-- `ē ≤ W ē + (1 - W)⁺` for `ē ∈ [0,1]`. -/
theorem T1_pointwise {w eb : ℝ} (he : eb ∈ Icc 0 1) : eb ≤ w * eb + max (1 - w) 0 := by
  obtain ⟨h0, h1⟩ := he
  have key : eb - w * eb ≤ max (1 - w) 0 := by
    rcases le_total 0 (1 - w) with h | h
    · rw [max_eq_left h]
      nlinarith
    · rw [max_eq_right h]
      nlinarith
  linarith

/-- T(1): `E ē ≤ μ_T(e) + E(1 - W)⁺`. -/
theorem T1_mean [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {e : Pterm → ℝ} (he : ∀ b, e b ∈ Icc 0 1) :
    (∫ ω, A.estimate I e ω ∂P) ≤
      A.μT.mean e + ∫ ω, max (1 - A.W (I.particles ω)) 0 ∂P := by
  have hi1 : Integrable (fun ω => A.estimate I e ω) P :=
    A.integrable_terminal I (terminalTest e) (fun _ s => s)
  have hi2 : Integrable (fun ω => A.W (I.particles ω) * A.estimate I e ω) P :=
    A.integrable_terminal I (terminalTest e) (fun w s => w * s)
  have hi3 : Integrable (fun ω => max (1 - A.W (I.particles ω)) 0) P :=
    A.integrable_terminal I (terminalTest e) (fun w _ => max (1 - w) 0)
  calc (∫ ω, A.estimate I e ω ∂P)
      ≤ ∫ ω, (A.W (I.particles ω) * A.estimate I e ω + max (1 - A.W (I.particles ω)) 0) ∂P :=
        integral_mono hi1 (hi2.add hi3) (fun ω => T1_pointwise (estimate_mem A I he ω))
    _ = _ := by rw [integral_add hi2 hi3, A.terminal_weighted I e]

/-- T(1), Markov form: for any `X ≤ ē`, `P(X > θ, W ≥ a) ≤ μ_T(e) / (a θ)`. -/
theorem T1_markov [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {e : Pterm → ℝ} (he : ∀ b, 0 ≤ e b) (X : Ω → ℝ) (hX : ∀ ω, X ω ≤ A.estimate I e ω)
    {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    P.real {ω | θ < X ω ∧ a ≤ A.W (I.particles ω)} ≤ A.μT.mean e / (a * θ) := by
  have hi2 : Integrable (fun ω => A.W (I.particles ω) * A.estimate I e ω) P :=
    A.integrable_terminal I (terminalTest e) (fun w s => w * s)
  have hnn : 0 ≤ᵐ[P] fun ω => A.W (I.particles ω) * A.estimate I e ω :=
    ae_of_all _ fun ω => mul_nonneg (A.W_mem I.positiveN _).1.le (estimate_nonneg A I he ω)
  have hm := mul_meas_ge_le_integral_of_nonneg hnn hi2 (a * θ)
  rw [A.terminal_weighted I e] at hm
  have hsub : {ω | θ < X ω ∧ a ≤ A.W (I.particles ω)} ⊆
      {ω | a * θ ≤ A.W (I.particles ω) * A.estimate I e ω} := by
    rintro ω ⟨h1, h2⟩
    have h3 := hX ω
    have hE : 0 ≤ A.estimate I e ω := estimate_nonneg A I he ω
    show a * θ ≤ A.W (I.particles ω) * A.estimate I e ω
    calc a * θ ≤ a * A.estimate I e ω := mul_le_mul_of_nonneg_left (by linarith) ha.le
      _ ≤ A.W (I.particles ω) * A.estimate I e ω := mul_le_mul_of_nonneg_right h2 hE
  have hmono := measureReal_mono (μ := P) hsub
  rw [le_div_iff₀ (mul_pos ha hθ)]
  calc P.real {ω | θ < X ω ∧ a ≤ A.W (I.particles ω)} * (a * θ)
      ≤ P.real {ω | a * θ ≤ A.W (I.particles ω) * A.estimate I e ω} * (a * θ) :=
        mul_le_mul_of_nonneg_right hmono (mul_pos ha hθ).le
    _ = (a * θ) * P.real {ω | a * θ ≤ A.W (I.particles ω) * A.estimate I e ω} := mul_comm _ _
    _ ≤ _ := hm

/-- T(1) pooled over `R` runs on one probability space (any dependence). -/
theorem T1_pooled_mean [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) {e : Pterm → ℝ} (he : ∀ b, e b ∈ Icc 0 1) :
    (∫ ω, pooled (fun r ω => A.estimate (I r) e ω) ω ∂P) ≤
      A.μT.mean e + ∫ ω, pooled (fun r ω => max (1 - A.W ((I r).particles ω)) 0) ω ∂P := by
  have hi1 : ∀ r, Integrable (fun ω => A.estimate (I r) e ω) P :=
    fun r => A.integrable_terminal (I r) (terminalTest e) (fun _ s => s)
  have hi3 : ∀ r, Integrable (fun ω => max (1 - A.W ((I r).particles ω)) 0) P :=
    fun r => A.integrable_terminal (I r) (terminalTest e) (fun w _ => max (1 - w) 0)
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  rw [pooled_integral _ _ hi1, pooled_integral _ _ hi3, div_le_iff₀ hr]
  calc ∑ r, ∫ ω, A.estimate (I r) e ω ∂P
      ≤ ∑ r, (A.μT.mean e + ∫ ω, max (1 - A.W ((I r).particles ω)) 0 ∂P) :=
        Finset.sum_le_sum fun r _ => T1_mean A (I r) he
    _ = _ := by
        rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
          nsmul_eq_mul, add_mul, div_mul_cancel₀ _ hr.ne', mul_comm (R : ℝ)]

/-- T(1) pooled Markov form: for any `X ≤ R⁻¹ Σ_r ē_r`,
`P(X > θ, min_r W_r ≥ a) ≤ μ_T(e) / (a θ)`, any dependence between runs. -/
theorem T1_pooled_markov [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) {e : Pterm → ℝ} (he : ∀ b, 0 ≤ e b) (X : Ω → ℝ)
    (hX : ∀ ω, X ω ≤ pooled (fun r ω => A.estimate (I r) e ω) ω) {a θ : ℝ} (ha : 0 < a)
    (hθ : 0 < θ) :
    P.real {ω | θ < X ω ∧ ∀ r, a ≤ A.W ((I r).particles ω)} ≤ A.μT.mean e / (a * θ) := by
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  have hi2 : ∀ r, Integrable (fun ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) P :=
    fun r => A.integrable_terminal (I r) (terminalTest e) (fun w s => w * s)
  have hfi : Integrable (pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω)) P :=
    (integrable_finsetSum _ (fun r _ => hi2 r)).div_const _
  have hf0 : 0 ≤ᵐ[P] pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) :=
    ae_of_all _ fun ω => div_nonneg (Finset.sum_nonneg fun r _ =>
      mul_nonneg (A.W_mem (I r).positiveN _).1.le (estimate_nonneg A (I r) he ω)) hr.le
  have hEf : (∫ ω, pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) ω ∂P) =
      A.μT.mean e := by
    rw [pooled_integral _ _ hi2]
    simp only [A.terminal_weighted, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    exact mul_div_cancel_left₀ _ hr.ne'
  have hm := mul_meas_ge_le_integral_of_nonneg hf0 hfi (a * θ)
  rw [hEf] at hm
  have hsub : {ω | θ < X ω ∧ ∀ r, a ≤ A.W ((I r).particles ω)} ⊆
      {ω | a * θ ≤ pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) ω} := by
    rintro ω ⟨h1, h2⟩
    show a * θ ≤ pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) ω
    have hp : a * pooled (fun r ω => A.estimate (I r) e ω) ω ≤
        pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) ω := by
      simp only [pooled]
      rw [← mul_div_assoc, Finset.mul_sum]
      exact div_le_div_of_nonneg_right (Finset.sum_le_sum fun r _ =>
        mul_le_mul_of_nonneg_right (h2 r) (estimate_nonneg A (I r) he ω)) hr.le
    calc a * θ ≤ a * X ω := mul_le_mul_of_nonneg_left h1.le ha.le
      _ ≤ a * pooled (fun r ω => A.estimate (I r) e ω) ω :=
        mul_le_mul_of_nonneg_left (hX ω) ha.le
      _ ≤ _ := hp
  have hmono := measureReal_mono (μ := P) hsub
  rw [le_div_iff₀ (mul_pos ha hθ)]
  calc P.real {ω | θ < X ω ∧ ∀ r, a ≤ A.W ((I r).particles ω)} * (a * θ)
      ≤ P.real {ω | a * θ ≤
          pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) ω} * (a * θ) :=
        mul_le_mul_of_nonneg_right hmono (mul_pos ha hθ).le
    _ = (a * θ) * P.real {ω | a * θ ≤
          pooled (fun r ω => A.W ((I r).particles ω) * A.estimate (I r) e ω) ω} := mul_comm _ _
    _ ≤ _ := hm

end T1

/-! ## T(2) -/

section T2
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N R : ℕ}
  {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

theorem q_mass_pos (F : Model E) (s : ℝ) (x : E) : 0 < (F.q s).mass x :=
  div_pos (mul_pos (F.positive x) (exp_pos _)) (F.zeta_pos s)

theorem uRel_nonneg (F : Model E) (D : Grid T) (z : E) (t : ℕ) (x : E) : 0 ≤ uRel F D z t x :=
  div_nonneg ((F.q _).nonneg x) (q_mass_pos F _ z).le

theorem uRel_self (F : Model E) (D : Grid T) (z : E) (t : ℕ) : uRel F D z t z = 1 :=
  div_self (q_mass_pos F _ z).ne'

theorem uRel_formula (F : Model E) (D : Grid T) (z : E) (t : ℕ) (x : E) :
    uRel F D z t x = F.start.mass x / F.start.mass z * exp (D.temp t * (F.d x - F.d z)) := by
  have hz := F.positive z
  have hζ := F.zeta_pos (D.temp t)
  simp only [uRel, Model.q, Model.weight]
  rw [show D.temp t * (F.d x - F.d z) = D.temp t * (F.d x - F.b) - D.temp t * (F.d z - F.b) by
    ring, Real.exp_sub]
  field_simp <;> ring

theorem hTilt_inl (A : Dynamics E Pterm F D) (z : E) (t : ℕ) (x : E) :
    hTilt A z t (.inl x) = exp ((D.temp (t+1) - D.temp t) * (F.d x - F.d z)) := by
  simp only [hTilt, Dynamics.flow, Sum.elim_inl, Model.weight]
  rw [← Real.exp_sub]
  congr 1
  ring

/-- `u_t h_{t+1} = u_{t+1}`. -/
theorem T2_uh (A : Dynamics E Pterm F D) (z : E) (t : ℕ) (x : E) :
    uRel F D z t x * hTilt A z t (.inl x) = uRel F D z (t+1) x := by
  rw [uRel_formula, uRel_formula, hTilt_inl, mul_assoc, ← Real.exp_add]
  congr 2
  ring

/-- The recursion `𝖣_{t+1} = 𝖣_t η_t(h_{t+1})`, pointwise for every population. -/
theorem T2_recursion (A : Dynamics E Pterm F D) (z : E)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) (t : ℕ) :
    Dsf A z X (t+1) = Dsf A z X t * empirical (X t) (hTilt A z t) := by
  have hw : 0 < F.weight (D.temp (t+1) - D.temp t) z := exp_pos _
  have hts := F.tilt_step (D.temp t) (D.temp (t+1)) z
  have hemp : empirical (X t) (hTilt A z t) =
      empirical (X t) (A.flow.G t) / F.weight (D.temp (t+1) - D.temp t) z := by
    simp only [empirical, hTilt, ← Finset.sum_div]
    ring
  have h1 := F.zeta_pos (D.temp t)
  have h2 := F.zeta_pos (D.temp (t+1))
  have h3 := q_mass_pos F (D.temp t) z
  have h4 := q_mass_pos F (D.temp (t+1)) z
  simp only [Dsf, Wstage, Flow.z]
  rw [hemp, div_div, div_div, ← hts]
  field_simp <;> ring

/-- The per-model term of the one-stage bound: `q_t(x) (1 - h_{t+1}(x))⁺ / a_t`. -/
theorem T2_term (A : Dynamics E Pterm F D) (z : E) (t : ℕ) (x : E) :
    (F.q (D.temp t)).mass x * max (1 - hTilt A z t (.inl x)) 0 / (F.q (D.temp t)).mass z =
      max (uRel F D z t x - uRel F D z (t+1) x) 0 := by
  rw [← T2_uh A z t x, mul_div_right_comm]
  change uRel F D z t x * max (1 - hTilt A z t (.inl x)) 0 = _
  rw [mul_max_of_nonneg _ _ (uRel_nonneg F D z t x), mul_zero, mul_sub, mul_one]

theorem integrable_Dsf_step [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) {t : ℕ} (ht : t ≤ T) :
    Integrable (fun ω => max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0) P := by
  have h := integrable_stage I ht (fun r Y =>
    max (r / F.zeta (D.temp t) / (F.q (D.temp t)).mass z -
      r / F.zeta (D.temp t) / (F.q (D.temp t)).mass z * empirical Y (hTilt A z t)) 0)
  refine h.congr (ae_of_all _ fun ω => ?_)
  have hr := T2_recursion A z (I.particles ω) t
  simp only [hr] <;> rfl

/-- One stage: `E(𝖣_t - 𝖣_{t+1})⁺ ≤ Σ_{x ≠ z} (u_t(x) - u_{t+1}(x))⁺`. -/
theorem T2_one_stage [IsProbabilityMeasure P] [DecidableEq E] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) {t : ℕ} (ht : t < T) :
    (∫ ω, max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0 ∂P) ≤
      ∑ x ∈ Finset.univ.erase z, max (uRel F D z t x - uRel F D z (t+1) x) 0 := by
  have hN := I.positiveN
  have ha : 0 < (F.q (D.temp t)).mass z := q_mass_pos F _ z
  have hpt : ∀ ω, max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0 ≤
      Wstage A (I.particles ω) t * empirical (I.particles ω t)
        (fun y => max (1 - hTilt A z t y) 0) / (F.q (D.temp t)).mass z := by
    intro ω
    have hD0 : 0 ≤ Dsf A z (I.particles ω) t :=
      div_nonneg (Wstage_pos A hN _ t).le ha.le
    have hφ0 : 0 ≤ empirical (I.particles ω t) (fun y => max (1 - hTilt A z t y) 0) := by
      have h := empirical_mono (I.particles ω t) (f := fun _ => (0:ℝ))
        (g := fun y => max (1 - hTilt A z t y) 0) (fun y => le_max_right _ _)
      rwa [empirical_const hN] at h
    have hη : 1 - empirical (I.particles ω t) (hTilt A z t) ≤
        empirical (I.particles ω t) (fun y => max (1 - hTilt A z t y) 0) := by
      have h := empirical_mono (I.particles ω t) (f := fun y => (fun _ => (1:ℝ)) y - hTilt A z t y)
        (g := fun y => max (1 - hTilt A z t y) 0) (fun y => le_max_left _ _)
      rwa [empirical_sub, empirical_const hN] at h
    have h1 : Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1) ≤
        Dsf A z (I.particles ω) t *
          empirical (I.particles ω t) (fun y => max (1 - hTilt A z t y) 0) := by
      rw [T2_recursion]
      nlinarith [mul_le_mul_of_nonneg_left hη hD0]
    have h2 : Dsf A z (I.particles ω) t *
        empirical (I.particles ω t) (fun y => max (1 - hTilt A z t y) 0) =
        Wstage A (I.particles ω) t * empirical (I.particles ω t)
          (fun y => max (1 - hTilt A z t y) 0) / (F.q (D.temp t)).mass z := by
      simp only [Dsf]
      ring
    rw [← h2]
    exact max_le h1 (mul_nonneg hD0 hφ0)
  have hi2 : Integrable (fun ω => Wstage A (I.particles ω) t * empirical (I.particles ω t)
      (fun y => max (1 - hTilt A z t y) 0) / (F.q (D.temp t)).mass z) P :=
    integrable_stage I ht.le (fun r Y => r / F.zeta (D.temp t) *
      empirical Y (fun y => max (1 - hTilt A z t y) 0) / (F.q (D.temp t)).mass z)
  calc (∫ ω, max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0 ∂P)
      ≤ ∫ ω, Wstage A (I.particles ω) t * empirical (I.particles ω t)
          (fun y => max (1 - hTilt A z t y) 0) / (F.q (D.temp t)).mass z ∂P :=
        integral_mono_of_nonneg (ae_of_all _ fun _ => le_max_right _ _) hi2 (ae_of_all _ hpt)
    _ = (A.lawAt t).mean (fun y => max (1 - hTilt A z t y) 0) / (F.q (D.temp t)).mass z := by
        rw [integral_div, FK_stage A I ht.le]
    _ = ∑ x, max (uRel F D z t x - uRel F D z (t+1) x) 0 := by
        simp only [Dynamics.lawAt, ht, ↓reduceIte, Law.mean_map]
        simp only [Law.mean, Finset.sum_div]
        exact Finset.sum_congr rfl fun x _ => T2_term A z t x
    _ = ∑ x ∈ Finset.univ.erase z, max (uRel F D z t x - uRel F D z (t+1) x) 0 := by
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ z), uRel_self, uRel_self, sub_self,
          max_self, zero_add]

/-- `t ↦ u_t(x)` is monotone (nondecreasing or nonincreasing). -/
theorem T2_monotone (F : Model E) (D : Grid T) (z x : E) :
    Monotone (fun t => uRel F D z t x) ∨ Antitone (fun t => uRel F D z t x) := by
  have hc : 0 ≤ F.start.mass x / F.start.mass z :=
    div_nonneg (F.start.nonneg x) (F.positive z).le
  rcases le_total 0 (F.d x - F.d z) with h | h
  · left
    intro s t hst
    simp only [uRel_formula]
    exact mul_le_mul_of_nonneg_left
      (exp_le_exp.mpr (mul_le_mul_of_nonneg_right (D.temp_mono hst) h)) hc
  · right
    intro s t hst
    simp only [uRel_formula]
    exact mul_le_mul_of_nonneg_left
      (exp_le_exp.mpr (mul_le_mul_of_nonpos_right (D.temp_mono hst) h)) hc

/-- Telescoping of positive parts along a monotone sequence. -/
theorem sum_posPart_monotone (f : ℕ → ℝ) (hf : Monotone f ∨ Antitone f) (n : ℕ) :
    ∑ t ∈ Finset.range n, max (f t - f (t+1)) 0 = max (f 0 - f n) 0 := by
  rcases hf with hf | hf
  · have h0 : ∀ t, max (f t - f (t+1)) 0 = 0 :=
      fun t => max_eq_right (sub_nonpos.mpr (hf (Nat.le_succ t)))
    rw [Finset.sum_congr rfl (fun t _ => h0 t), Finset.sum_const_zero,
      max_eq_right (sub_nonpos.mpr (hf (Nat.zero_le n)))]
  · have h0 : ∀ t, max (f t - f (t+1)) 0 = f t - f (t+1) :=
      fun t => max_eq_left (sub_nonneg.mpr (hf (Nat.le_succ t)))
    rw [Finset.sum_congr rfl (fun t _ => h0 t), Finset.sum_range_sub',
      max_eq_left (sub_nonneg.mpr (hf (Nat.zero_le n)))]

theorem T2_telescope (F : Model E) (D : Grid T) (z x : E) :
    ∑ t ∈ Finset.range T, max (uRel F D z t x - uRel F D z (t+1) x) 0 =
      max (uRel F D z 0 x - uRel F D z T x) 0 ∧
    max (uRel F D z 0 x - uRel F D z T x) 0 ≤ uRel F D z 0 x := by
  refine ⟨sum_posPart_monotone (fun t => uRel F D z t x) (T2_monotone F D z x) T, ?_⟩
  have h0 := uRel_nonneg F D z 0 x
  have hT := uRel_nonneg F D z T x
  exact max_le (by linarith) h0

theorem T2_sum_u0 [DecidableEq E] (F : Model E) (D : Grid T) (z : E) :
    ∑ x ∈ Finset.univ.erase z, uRel F D z 0 x = o0 F z := by
  have h0 : ∀ x, uRel F D z 0 x = F.start.mass x / F.start.mass z := by
    intro x
    simp only [uRel, Grid.temp_zero, Model.q_zero]
  have hs := Finset.add_sum_erase Finset.univ F.start.mass (Finset.mem_univ z)
  rw [F.start.total] at hs
  simp only [h0, ← Finset.sum_div, o0]
  congr 1
  linarith

/-- Pointwise form of the T(2) conclusion:
`(1 - W)⁺ ≤ π(z) [(ρ_z - o₀(z))⁺ + Σ_{t<T} (𝖣_t - 𝖣_{t+1})⁺]`. -/
theorem T2_pointwise (A : Dynamics E Pterm F D) (z : E)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) :
    max (1 - A.W X) 0 ≤ F.π.mass z * (max (rho F z - o0 F z) 0 +
      ∑ t ∈ Finset.range T, max (Dsf A z X t - Dsf A z X (t+1)) 0) := by
  have hπ : 0 < F.π.mass z := q_mass_pos F 1 z
  have hπ0 := F.positive z
  have hD0 : Dsf A z X 0 = 1 / F.start.mass z := by
    simp only [Dsf, Wstage_zero, Grid.temp_zero, Model.q_zero]
  have hDT : Dsf A z X T = A.W X / F.π.mass z := by
    simp only [Dsf, Wstage_last, Grid.temp_last, Model.π]
  have htel := Finset.sum_range_sub' (Dsf A z X) T
  have hkey : 1 / F.π.mass z - Dsf A z X T = (rho F z - o0 F z) +
      ∑ t ∈ Finset.range T, (Dsf A z X t - Dsf A z X (t+1)) := by
    rw [htel, hD0, rho, o0, sub_div, sub_div, div_self hπ.ne', div_self hπ0.ne']
    ring
  have hle : 1 / F.π.mass z - Dsf A z X T ≤ max (rho F z - o0 F z) 0 +
      ∑ t ∈ Finset.range T, max (Dsf A z X t - Dsf A z X (t+1)) 0 := by
    rw [hkey]
    exact add_le_add (le_max_left _ _) (Finset.sum_le_sum fun t _ => le_max_left _ _)
  have hnn : 0 ≤ max (rho F z - o0 F z) 0 +
      ∑ t ∈ Finset.range T, max (Dsf A z X t - Dsf A z X (t+1)) 0 :=
    add_nonneg (le_max_right _ _) (Finset.sum_nonneg fun t _ => le_max_right _ _)
  have hlin : F.π.mass z * (1 / F.π.mass z - Dsf A z X T) = 1 - A.W X := by
    rw [hDT, ← sub_div, mul_div_cancel₀ _ hπ.ne']
  have h1W : max (1 - A.W X) 0 = F.π.mass z * max (1 / F.π.mass z - Dsf A z X T) 0 := by
    rw [mul_max_of_nonneg _ _ hπ.le, mul_zero, hlin]
  rw [h1W]
  exact mul_le_mul_of_nonneg_left (max_le hle hnn) hπ.le

/-- T(2): `E(1 - W)⁺ ≤ π(z) max{o₀(z), ρ_z}`. -/
theorem T2_conclusion [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) :
    (∫ ω, max (1 - A.W (I.particles ω)) 0 ∂P) ≤ F.π.mass z * max (o0 F z) (rho F z) := by
  classical
  have hπ : 0 < F.π.mass z := q_mass_pos F 1 z
  have hint : ∀ t ∈ Finset.range T, Integrable (fun ω =>
      max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0) P :=
    fun t ht => integrable_Dsf_step A I z (Finset.mem_range.mp ht).le
  have hsumi : Integrable (fun ω => ∑ t ∈ Finset.range T,
      max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0) P :=
    integrable_finsetSum _ hint
  have hRi : Integrable (fun ω => F.π.mass z * (max (rho F z - o0 F z) 0 +
      ∑ t ∈ Finset.range T,
        max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0)) P :=
    ((integrable_const _).add hsumi).const_mul _
  have hsb : ∑ t ∈ Finset.range T, (∫ ω,
      max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0 ∂P) ≤ o0 F z := by
    calc _ ≤ ∑ t ∈ Finset.range T, ∑ x ∈ Finset.univ.erase z,
          max (uRel F D z t x - uRel F D z (t+1) x) 0 :=
          Finset.sum_le_sum fun t ht => T2_one_stage A I z (Finset.mem_range.mp ht)
      _ = ∑ x ∈ Finset.univ.erase z, ∑ t ∈ Finset.range T,
          max (uRel F D z t x - uRel F D z (t+1) x) 0 := Finset.sum_comm
      _ ≤ ∑ x ∈ Finset.univ.erase z, uRel F D z 0 x := Finset.sum_le_sum fun x _ => by
          rw [(T2_telescope F D z x).1]
          exact (T2_telescope F D z x).2
      _ = o0 F z := T2_sum_u0 F D z
  have hc : (∫ _ : Ω, max (rho F z - o0 F z) 0 ∂P) = max (rho F z - o0 F z) 0 := by simp
  calc (∫ ω, max (1 - A.W (I.particles ω)) 0 ∂P)
      ≤ ∫ ω, F.π.mass z * (max (rho F z - o0 F z) 0 + ∑ t ∈ Finset.range T,
          max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0) ∂P :=
        integral_mono_of_nonneg (ae_of_all _ fun _ => le_max_right _ _) hRi
          (ae_of_all _ fun ω => T2_pointwise A z (I.particles ω))
    _ = F.π.mass z * (max (rho F z - o0 F z) 0 + ∑ t ∈ Finset.range T, (∫ ω,
          max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0 ∂P)) := by
        rw [integral_const_mul, integral_add (integrable_const _) hsumi, hc,
          integral_finsetSum _ hint]
    _ ≤ F.π.mass z * (max (rho F z - o0 F z) 0 + o0 F z) :=
        mul_le_mul_of_nonneg_left (by linarith) hπ.le
    _ = F.π.mass z * max (o0 F z) (rho F z) := by
        congr 1
        rcases le_total (rho F z) (o0 F z) with h | h
        · rw [max_eq_right (by linarith : rho F z - o0 F z ≤ 0), max_eq_left h, zero_add]
        · rw [max_eq_left (by linarith : 0 ≤ rho F z - o0 F z), max_eq_right h]
          ring

/-- T(2): `E|W - 1| ≤ 2 π(z) max{o₀(z), ρ_z}`. -/
theorem T2_abs [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) :
    (∫ ω, |A.W (I.particles ω) - 1| ∂P) ≤ 2 * (F.π.mass z * max (o0 F z) (rho F z)) := by
  have hW := A.part1 I
  have hiW : Integrable (fun ω => A.W (I.particles ω)) P :=
    A.integrable_terminal I (fun _ => 1) (fun w _ => w)
  have hi3 : Integrable (fun ω => max (1 - A.W (I.particles ω)) 0) P :=
    A.integrable_terminal I (fun _ => 1) (fun w _ => max (1 - w) 0)
  have hpt : ∀ ω, |A.W (I.particles ω) - 1| =
      (A.W (I.particles ω) - 1) + 2 * max (1 - A.W (I.particles ω)) 0 := by
    intro ω
    rcases le_total (A.W (I.particles ω)) 1 with h | h
    · rw [abs_of_nonpos (by linarith), max_eq_left (by linarith)]
      ring
    · rw [abs_of_nonneg (by linarith), max_eq_right (by linarith)]
      ring
  have hc : (∫ _ : Ω, (1:ℝ) ∂P) = 1 := by simp
  have hiS : Integrable (fun ω => A.W (I.particles ω) - 1) P := hiW.sub (integrable_const 1)
  have hi2 : Integrable (fun ω => 2 * max (1 - A.W (I.particles ω)) 0) P := hi3.const_mul 2
  rw [integral_congr_ae (ae_of_all _ hpt), integral_add hiS hi2,
    integral_sub hiW (integrable_const 1), integral_const_mul, hW, hc]
  linarith [T2_conclusion A I z]

/-- T(2) pooled over `R` runs on one probability space (any dependence). -/
theorem T2_pooled [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) (z : E) :
    (∫ ω, pooled (fun r ω => max (1 - A.W ((I r).particles ω)) 0) ω ∂P) ≤
      F.π.mass z * max (o0 F z) (rho F z) := by
  have hi3 : ∀ r, Integrable (fun ω => max (1 - A.W ((I r).particles ω)) 0) P :=
    fun r => A.integrable_terminal (I r) (fun _ => 1) (fun w _ => max (1 - w) 0)
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  rw [pooled_integral _ _ hi3, div_le_iff₀ hr]
  calc ∑ r, (∫ ω, max (1 - A.W ((I r).particles ω)) 0 ∂P)
      ≤ ∑ _r : Fin R, F.π.mass z * max (o0 F z) (rho F z) :=
        Finset.sum_le_sum fun r _ => T2_conclusion A (I r) z
    _ = _ := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_comm (R : ℝ)]

end T2

/-! ## T(3): "Bound on U" and "Second claim" -/

section T3
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N R : ℕ}
  {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

/-- (In-3) for the terminal empirical mean: given the history before the last draw, its
conditional mean is the mixture `Φ_T` tested against `f`. -/
theorem terminal_condexp [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (f : Pterm → ℝ) :
    P[(fun ω => A.estimate I f ω) | I.filtration T] =ᵐ[P] fun ω =>
      (A.flow.proposal I.positiveN T (Flow.history (I.particles ω) T)).mean (terminalTest f) := by
  have h := I.sample T le_rfl (fun past => empirical past.2 (terminalTest f))
  simp only [Law.mean_empirical _ I.positiveN] at h
  exact h

/-- `Φ_T(f) = Σ_k w_k K_T(X_{T-1}^k, f)`, with `w_k ∝ Ḡ_T(X_{T-1}^k)`; the horizon is
written `T = m + 1`. -/
theorem proposal_last_mean (A : Dynamics E Pterm F D) (hN : 0 < N)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) (f : Pterm → ℝ) {m : ℕ} (hm : m + 1 = T) :
    (A.flow.proposal hN (m+1) (Flow.history X (m+1))).mean (terminalTest f) =
      ∑ k, A.flow.G m (X m k) / (∑ j, A.flow.G m (X m j)) * kernelMean A f (X m k) := by
  rw [Flow.proposal, Law.mean_bind]
  change (∑ i, (A.flow.G m (X m i) / (∑ j, A.flow.G m (X m j))) *
    (A.flow.K m (X m i)).mean (terminalTest f)) = _
  refine Finset.sum_congr rfl fun k _ => ?_
  congr 1
  have hi : ¬ m < T - 1 := by omega
  cases X m k with
  | inl x => simp [Dynamics.flow, kernelMean, terminalTest, hi]
  | inr b => simp [Dynamics.flow, kernelMean, terminalTest]

/-- (In-3) integrated: `E[N⁻¹ Σ_i f(X_T^i)] = E[Φ_T(f)]`. -/
theorem estimate_integral_proposal [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (f : Pterm → ℝ) :
    (∫ ω, A.estimate I f ω ∂P) =
      ∫ ω, (A.flow.proposal I.positiveN T (Flow.history (I.particles ω) T)).mean
        (terminalTest f) ∂P := by
  have h := I.integrate_step le_rfl (fun past => empirical past.2 (terminalTest f))
  simp only [Law.mean_empirical _ I.positiveN] at h
  exact h

/-- T(3), abstract "Bound on U": if `K_T(x, f) ≤ v K_T(x, g)` for every model state `x`, then
`E[N⁻¹ Σ_i f(X_T^i)] ≤ v E[N⁻¹ Σ_i g(X_T^i)]`. -/
theorem T3_bound [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) {f g : Pterm → ℝ} {v : ℝ}
    (hclaim : ∀ x, (A.KT x).mean f ≤ v * (A.KT x).mean g) :
    (∫ ω, A.estimate I f ω ∂P) ≤ v * ∫ ω, A.estimate I g ω ∂P := by
  have hint : ∀ f' : Pterm → ℝ, Integrable (fun ω =>
      (A.flow.proposal I.positiveN T (Flow.history (I.particles ω) T)).mean
        (terminalTest f')) P :=
    fun f' => I.integrable_history (by omega)
      (fun h => (A.flow.proposal I.positiveN T h).mean (terminalTest f'))
  rw [estimate_integral_proposal A I f, estimate_integral_proposal A I g, ← integral_const_mul]
  refine integral_mono_ae (hint f) ((hint g).const_mul v) ?_
  obtain ⟨m, hm⟩ : ∃ m, m + 1 = T := ⟨T - 1, by have := D.horizon_pos; omega⟩
  filter_upwards [ae_interior A I (show m < T by omega)] with ω hω
  have key : ∀ f' : Pterm → ℝ,
      (A.flow.proposal I.positiveN T (Flow.history (I.particles ω) T)).mean (terminalTest f') =
        ∑ k, A.flow.G m (I.particles ω m k) / (∑ j, A.flow.G m (I.particles ω m j)) *
          kernelMean A f' (I.particles ω m k) := by
    intro f'
    subst hm
    exact proposal_last_mean A I.positiveN (I.particles ω) f' rfl
  beta_reduce
  rw [key f, key g, Finset.mul_sum]
  refine Finset.sum_le_sum fun k _ => ?_
  obtain ⟨x, hx⟩ := hω k
  have hw : 0 ≤ A.flow.G m (I.particles ω m k) / ∑ j, A.flow.G m (I.particles ω m j) :=
    div_nonneg (A.flow.G_mem _ _).1.le (Finset.sum_nonneg fun j _ => (A.flow.G_mem _ _).1.le)
  have hf : kernelMean A f (I.particles ω m k) = (A.KT x).mean f := by
    simp only [hx, kernelMean, Sum.elim_inl]
  have hg : kernelMean A g (I.particles ω m k) = (A.KT x).mean g := by
    simp only [hx, kernelMean, Sum.elim_inl]
  rw [hf, hg]
  calc _ ≤ A.flow.G m (I.particles ω m k) /
        (∑ j, A.flow.G m (I.particles ω m j)) * (v * (A.KT x).mean g) :=
        mul_le_mul_of_nonneg_left (hclaim x) hw
    _ = _ := by ring

/-- T(3), "Bound on U" with the claim `K_T(x, V e) ≤ v K_T(x, V)`. -/
theorem T3_bound_U [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) {V e : Pterm → ℝ} {v : ℝ}
    (hclaim : ∀ x, (A.KT x).mean (fun b => V b * e b) ≤ v * (A.KT x).mean V) :
    (∫ ω, A.estimate I (fun b => V b * e b) ω ∂P) ≤ v * ∫ ω, A.estimate I V ω ∂P :=
  T3_bound A I hclaim

/-- T(3), "Second claim": `E[W η_T(f)] = μ_T(f)` for every test on records (use `f = 1 - V`). -/
theorem T3_second [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (f : Pterm → ℝ) :
    (∫ ω, A.W (I.particles ω) * A.estimate I f ω ∂P) = A.μT.mean f :=
  A.terminal_weighted I f

/-- T(3) pooled over `R` runs on one probability space (any dependence). -/
theorem T3_pooled [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : Fin R → A.flow.Run N T Ω P) {f g : Pterm → ℝ} {v : ℝ}
    (hclaim : ∀ x, (A.KT x).mean f ≤ v * (A.KT x).mean g) :
    (∫ ω, pooled (fun r ω => A.estimate (I r) f ω) ω ∂P) ≤
      v * ∫ ω, pooled (fun r ω => A.estimate (I r) g ω) ω ∂P := by
  have hif : ∀ r, Integrable (fun ω => A.estimate (I r) f ω) P :=
    fun r => A.integrable_terminal (I r) (terminalTest f) (fun _ s => s)
  have hig : ∀ r, Integrable (fun ω => A.estimate (I r) g ω) P :=
    fun r => A.integrable_terminal (I r) (terminalTest g) (fun _ s => s)
  rw [pooled_integral _ _ hif, pooled_integral _ _ hig, ← mul_div_assoc, Finset.mul_sum]
  exact div_le_div_of_nonneg_right (Finset.sum_le_sum fun r _ => T3_bound A (I r) hclaim)
    (Nat.cast_nonneg _)

end T3

end SmcBvs.T5
