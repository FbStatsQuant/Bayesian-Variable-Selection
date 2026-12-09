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
  sorry

theorem Wstage_last (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N) :
    Wstage A X T = A.W X := by
  sorry

theorem Wstage_pos (A : Dynamics E Pterm F D) (hN : 0 < N)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) (t : ℕ) : 0 < Wstage A X t := by
  sorry

/-- Integrability of every function of `(z_t, X_t)`, `t ≤ T`. -/
theorem integrable_stage {S : ℕ → Type u} [∀ t, Fintype (S t)] {Fl : Flow S}
    [IsProbabilityMeasure P] (I : Fl.Run N T Ω P) {t : ℕ} (ht : t ≤ T)
    (k : ℝ → (Fin N → S t) → ℝ) :
    Integrable (fun ω => k (Fl.z (I.particles ω) t) (I.particles ω t)) P := by
  sorry

/-- (A7:FK) at every horizon `t ≤ T`, every test on the tagged stage space. -/
theorem FK_stage [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {t : ℕ} (ht : t ≤ T) (g : E ⊕ Pterm → ℝ) :
    (∫ ω, Wstage A (I.particles ω) t * empirical (I.particles ω t) g ∂P) = (A.lawAt t).mean g := by
  sorry

/-- (A7:FK) before the horizon: `E[W_(t) η_t(g)] = q_{ξ_t}(g)` for every test `g` on model states. -/
theorem FK_interior [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {t : ℕ} (ht : t < T) (g : E → ℝ) :
    (∫ ω, Wstage A (I.particles ω) t * empirical (I.particles ω t) (interiorTest g) ∂P) =
      (F.q (D.temp t)).mean g := by
  sorry

/-- (A7:FK) at the horizon: `E[W · N⁻¹ Σ_i g(X_T^i)] = μ_T(g)` for every test on records. -/
theorem FK_terminal [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    (g : Pterm → ℝ) :
    (∫ ω, A.W (I.particles ω) * A.estimate I g ω ∂P) = A.μT.mean g :=
  A.terminal_weighted I g

/-- Before the horizon every particle is almost surely a model state. -/
theorem ae_interior [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {t : ℕ} (ht : t < T) :
    ∀ᵐ ω ∂P, ∀ i, ∃ x, I.particles ω t i = Sum.inl x := by
  sorry

end FK

/-! ## T(1) -/

section T1
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N R : ℕ}
  {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

theorem estimate_mem [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) {e : Pterm → ℝ}
    (he : ∀ b, e b ∈ Icc 0 1) (ω : Ω) : A.estimate I e ω ∈ Icc 0 1 := by
  sorry

/-- `ē ≤ W ē + (1 - W)⁺` for `ē ∈ [0,1]`. -/
theorem T1_pointwise {w eb : ℝ} (he : eb ∈ Icc 0 1) : eb ≤ w * eb + max (1 - w) 0 := by
  sorry

/-- T(1): `E ē ≤ μ_T(e) + E(1 - W)⁺`. -/
theorem T1_mean [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {e : Pterm → ℝ} (he : ∀ b, e b ∈ Icc 0 1) :
    (∫ ω, A.estimate I e ω ∂P) ≤
      A.μT.mean e + ∫ ω, max (1 - A.W (I.particles ω)) 0 ∂P := by
  sorry

/-- T(1), Markov form: for any `X ≤ ē`, `P(X > θ, W ≥ a) ≤ μ_T(e) / (a θ)`. -/
theorem T1_markov [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {e : Pterm → ℝ} (he : ∀ b, 0 ≤ e b) (X : Ω → ℝ) (hX : ∀ ω, X ω ≤ A.estimate I e ω)
    {a θ : ℝ} (ha : 0 < a) (hθ : 0 < θ) :
    P.real {ω | θ < X ω ∧ a ≤ A.W (I.particles ω)} ≤ A.μT.mean e / (a * θ) := by
  sorry

/-- T(1) pooled over `R` runs on one probability space (any dependence). -/
theorem T1_pooled_mean [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) {e : Pterm → ℝ} (he : ∀ b, e b ∈ Icc 0 1) :
    (∫ ω, pooled (fun r ω => A.estimate (I r) e ω) ω ∂P) ≤
      A.μT.mean e + ∫ ω, pooled (fun r ω => max (1 - A.W ((I r).particles ω)) 0) ω ∂P := by
  sorry

/-- T(1) pooled Markov form: for any `X ≤ R⁻¹ Σ_r ē_r`,
`P(X > θ, min_r W_r ≥ a) ≤ μ_T(e) / (a θ)`, any dependence between runs. -/
theorem T1_pooled_markov [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) {e : Pterm → ℝ} (he : ∀ b, 0 ≤ e b) (X : Ω → ℝ)
    (hX : ∀ ω, X ω ≤ pooled (fun r ω => A.estimate (I r) e ω) ω) {a θ : ℝ} (ha : 0 < a)
    (hθ : 0 < θ) :
    P.real {ω | θ < X ω ∧ ∀ r, a ≤ A.W ((I r).particles ω)} ≤ A.μT.mean e / (a * θ) := by
  sorry

end T1

/-! ## T(2) -/

section T2
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm] {T N R : ℕ}
  {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

theorem q_mass_pos (F : Model E) (s : ℝ) (x : E) : 0 < (F.q s).mass x := by
  sorry

theorem uRel_formula (F : Model E) (D : Grid T) (z : E) (t : ℕ) (x : E) :
    uRel F D z t x = F.start.mass x / F.start.mass z * exp (D.temp t * (F.d x - F.d z)) := by
  sorry

theorem hTilt_inl (A : Dynamics E Pterm F D) (z : E) (t : ℕ) (x : E) :
    hTilt A z t (.inl x) = exp ((D.temp (t+1) - D.temp t) * (F.d x - F.d z)) := by
  sorry

/-- `u_t h_{t+1} = u_{t+1}`. -/
theorem T2_uh (A : Dynamics E Pterm F D) (z : E) (t : ℕ) (x : E) :
    uRel F D z t x * hTilt A z t (.inl x) = uRel F D z (t+1) x := by
  sorry

/-- The recursion `𝖣_{t+1} = 𝖣_t η_t(h_{t+1})`, pointwise for every population. -/
theorem T2_recursion (A : Dynamics E Pterm F D) (z : E)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) (t : ℕ) :
    Dsf A z X (t+1) = Dsf A z X t * empirical (X t) (hTilt A z t) := by
  sorry

/-- One stage: `E(𝖣_t - 𝖣_{t+1})⁺ ≤ Σ_{x ≠ z} (u_t(x) - u_{t+1}(x))⁺`. -/
theorem T2_one_stage [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) {t : ℕ} (ht : t < T) :
    (∫ ω, max (Dsf A z (I.particles ω) t - Dsf A z (I.particles ω) (t+1)) 0 ∂P) ≤
      ∑ x ∈ Finset.univ.erase z, max (uRel F D z t x - uRel F D z (t+1) x) 0 := by
  sorry

/-- `t ↦ u_t(x)` is monotone (nondecreasing or nonincreasing). -/
theorem T2_monotone (F : Model E) (D : Grid T) (z x : E) :
    Monotone (fun t => uRel F D z t x) ∨ Antitone (fun t => uRel F D z t x) := by
  sorry

/-- Telescoping of positive parts along a monotone sequence. -/
theorem sum_posPart_monotone (f : ℕ → ℝ) (hf : Monotone f ∨ Antitone f) (n : ℕ) :
    ∑ t ∈ Finset.range n, max (f t - f (t+1)) 0 = max (f 0 - f n) 0 := by
  sorry

theorem T2_telescope (F : Model E) (D : Grid T) (z x : E) :
    ∑ t ∈ Finset.range T, max (uRel F D z t x - uRel F D z (t+1) x) 0 =
      max (uRel F D z 0 x - uRel F D z T x) 0 ∧
    max (uRel F D z 0 x - uRel F D z T x) 0 ≤ uRel F D z 0 x := by
  sorry

theorem T2_sum_u0 (F : Model E) (D : Grid T) (z : E) :
    ∑ x ∈ Finset.univ.erase z, uRel F D z 0 x = o0 F z := by
  sorry

/-- T(2): `E(1 - W)⁺ ≤ π(z) max{o₀(z), ρ_z}`. -/
theorem T2_conclusion [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) :
    (∫ ω, max (1 - A.W (I.particles ω)) 0 ∂P) ≤ F.π.mass z * max (o0 F z) (rho F z) := by
  sorry

/-- T(2): `E|W - 1| ≤ 2 π(z) max{o₀(z), ρ_z}`. -/
theorem T2_abs [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) (z : E) :
    (∫ ω, |A.W (I.particles ω) - 1| ∂P) ≤ 2 * (F.π.mass z * max (o0 F z) (rho F z)) := by
  sorry

/-- T(2) pooled over `R` runs on one probability space (any dependence). -/
theorem T2_pooled [IsProbabilityMeasure P] (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) (z : E) :
    (∫ ω, pooled (fun r ω => max (1 - A.W ((I r).particles ω)) 0) ω ∂P) ≤
      F.π.mass z * max (o0 F z) (rho F z) := by
  sorry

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
  sorry

/-- `Φ_T(f) = Σ_k w_k K_T(X_{T-1}^k, f)`, with `w_k ∝ Ḡ_T(X_{T-1}^k)`. -/
theorem proposal_last_mean (A : Dynamics E Pterm F D) (hN : 0 < N)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) (f : Pterm → ℝ) :
    (A.flow.proposal hN T (Flow.history X T)).mean (terminalTest f) =
      ∑ k, A.flow.G (T-1) (X (T-1) k) / (∑ j, A.flow.G (T-1) (X (T-1) j)) *
        kernelMean A f (X (T-1) k) := by
  sorry

/-- T(3), abstract "Bound on U": if `K_T(x, f) ≤ v K_T(x, g)` for every model state `x`, then
`E[N⁻¹ Σ_i f(X_T^i)] ≤ v E[N⁻¹ Σ_i g(X_T^i)]`. -/
theorem T3_bound [IsProbabilityMeasure P] (A : Dynamics E Pterm F D)
    (I : A.flow.Run N T Ω P) {f g : Pterm → ℝ} {v : ℝ}
    (hclaim : ∀ x, (A.KT x).mean f ≤ v * (A.KT x).mean g) :
    (∫ ω, A.estimate I f ω ∂P) ≤ v * ∫ ω, A.estimate I g ω ∂P := by
  sorry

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
  sorry

end T3

end SmcBvs.T5
