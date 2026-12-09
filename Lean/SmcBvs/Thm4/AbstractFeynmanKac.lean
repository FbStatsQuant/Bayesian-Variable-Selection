import Mathlib

/-!
# Finite-state Feynman–Kac identities for a calibrated island

`Model`, `Grid` and `Dynamics` specify the start law, exponential tilt and kernels.
`Dynamics.flow` uses the two summands of `E ⊕ Pterm` for the interior and terminal
state spaces. `taggedPopulation` embeds typed particle arrays in this representation.

`Flow.Run` indexes its filtration by the number of completed particle generations.
At index `t` the available history ends just before drawing generation `t`.
The field `sample` gives the conditional law of the entire new generation as a finite
product. The product at time zero is the start law raised to the particle count.

`Dynamics.lem5` and `Flow.Run.lem6` give the exact values and increment decomposition.
`Flow.Run.lem8` and `Flow.Run.lem9` bound the exponential moments of terminal tests.
The evidence variance and tails are `Dynamics.part2_variance` and `Dynamics.part2`.
`Dynamics.simultaneous`, `Dynamics.mse` and `Dynamics.bias` give the terminal error bounds.
-/

noncomputable section

open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set Filter

namespace SmcBvs.Thm4.AbstractFK

universe u v

/-- A probability mass function in real coordinates. -/
structure Law (A : Type*) [Fintype A] where
  mass : A → ℝ
  nonneg : ∀ a, 0 ≤ mass a
  total : ∑ a, mass a = 1

namespace Law
variable {A B : Type*} [Fintype A] [Fintype B]

def mean (p : Law A) (f : A → ℝ) : ℝ := ∑ a, p.mass a * f a

@[simp] theorem mean_const (p : Law A) (r : ℝ) : p.mean (fun _ => r) = r := by
  simp [mean, ← Finset.sum_mul, p.total]

theorem mean_mono (p : Law A) {f g : A → ℝ} (h : ∀ a, f a ≤ g a) :
    p.mean f ≤ p.mean g :=
  Finset.sum_le_sum fun a _ => mul_le_mul_of_nonneg_left (h a) (p.nonneg a)

theorem mean_mem (p : Law A) {f : A → ℝ} {l r : ℝ} (h : ∀ a, f a ∈ Icc l r) :
    p.mean f ∈ Icc l r := by
  constructor
  · simpa using p.mean_mono (fun a => (h a).1)
  · simpa using p.mean_mono (fun a => (h a).2)

theorem mean_pos (p : Law A) {f : A → ℝ} (hf : ∀ a, 0 < f a) : 0 < p.mean f := by
  obtain ⟨a, _, ha⟩ := Finset.sum_pos_iff_of_nonneg (s := Finset.univ)
    (fun i _ => p.nonneg i) |>.mp (show 0 < ∑ i, p.mass i by rw [p.total]; norm_num)
  exact Finset.sum_pos' (fun i _ => mul_nonneg (p.nonneg i) (hf i).le)
    ⟨a, Finset.mem_univ _, mul_pos ha (hf a)⟩

theorem mean_mul_left (p : Law A) (r : ℝ) (f : A → ℝ) :
    p.mean (fun a => r * f a) = r * p.mean f := by
  simp only [mean, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

def bind (p : Law A) (K : A → Law B) : Law B where
  mass b := ∑ a, p.mass a * (K a).mass b
  nonneg _ := Finset.sum_nonneg fun a _ => mul_nonneg (p.nonneg a) ((K a).nonneg _)
  total := by
    rw [Finset.sum_comm]
    simp [← Finset.mul_sum, Law.total]

theorem mean_bind (p : Law A) (K : A → Law B) (g : B → ℝ) :
    (p.bind K).mean g = p.mean (fun a => (K a).mean g) := by
  simp only [mean, bind, Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

end Law

/-- Fixed inputs of the exponential tilt. -/
structure Model (E : Type*) [Fintype E] where
  start : Law E
  positive : ∀ x, 0 < start.mass x
  d : E → ℝ

namespace Model
variable {E : Type*} [Fintype E] [Nonempty E]

def b (F : Model E) : ℝ := Finset.univ.sup' Finset.univ_nonempty F.d

theorem le_b (F : Model E) (x : E) : F.d x ≤ F.b :=
  Finset.le_sup' F.d (Finset.mem_univ x)

def weight (F : Model E) (s : ℝ) (x : E) := exp (s * (F.d x - F.b))
def zeta (F : Model E) (s : ℝ) := F.start.mean (F.weight s)
def M (F : Model E) := exp F.b / F.start.mean (fun x => exp (F.d x))
def c (F : Model E) := 1 / F.M

theorem weight_mem (F : Model E) {s : ℝ} (hs : 0 ≤ s) (x : E) :
    F.weight s x ∈ Ioc 0 1 :=
  ⟨exp_pos _, Real.exp_le_one_iff.mpr (mul_nonpos_of_nonneg_of_nonpos hs (sub_nonpos.mpr (F.le_b x)))⟩

theorem zeta_pos (F : Model E) (s : ℝ) : 0 < F.zeta s :=
  F.start.mean_pos fun _ => exp_pos _

theorem zeta_mem (F : Model E) {s : ℝ} (hs : 0 ≤ s) : F.zeta s ∈ Ioc 0 1 :=
  ⟨F.zeta_pos s, by simpa [zeta] using F.start.mean_mono (fun x => (F.weight_mem hs x).2)⟩

@[simp] theorem zeta_zero (F : Model E) : F.zeta 0 = 1 := by
  change F.start.mean (fun x => exp (0*(F.d x-F.b))) = 1
  simp

theorem zeta_one (F : Model E) : F.zeta 1 = F.c := by
  have hp := F.start.mean_pos (fun x => exp_pos (F.d x))
  change F.start.mean (fun x => exp (1*(F.d x-F.b))) = F.c
  simp only [one_mul, Real.exp_sub, div_eq_inv_mul]
  rw [Law.mean_mul_left]
  unfold c M
  field_simp [ne_of_gt hp, ne_of_gt (Real.exp_pos F.b)]

theorem c_mem (F : Model E) : F.c ∈ Ioc 0 1 := F.zeta_one ▸ F.zeta_mem zero_le_one

theorem one_le_M (F : Model E) : 1 ≤ F.M := by
  have hp : 0 < F.M := div_pos (exp_pos _) (F.start.mean_pos fun _ => exp_pos _)
  have h := (div_le_iff₀ hp).mp F.c_mem.2
  simpa using h

def q (F : Model E) (s : ℝ) : Law E where
  mass x := F.start.mass x * F.weight s x / F.zeta s
  nonneg x := div_nonneg (mul_nonneg (F.start.nonneg x) (exp_pos _).le) (F.zeta_pos s).le
  total := by rw [← Finset.sum_div]; exact div_self (F.zeta_pos s).ne'

def «π» (F : Model E) := F.q 1

@[simp] theorem q_zero (F : Model E) : F.q 0 = F.start := by
  cases F with
  | mk p hp d =>
    cases p
    simp [q, weight, zeta_zero]

/-- Unnormalized mass times the next potential gives exactly the next tilted mass. -/
theorem tilt_step (F : Model E) (s t : ℝ) (x : E) :
    F.zeta s * (F.q s).mass x * F.weight (t - s) x = F.zeta t * (F.q t).mass x := by
  have cancel (r : ℝ) : F.zeta r * (F.q r).mass x = F.start.mass x * F.weight r x := by
    simp only [q]
    field_simp [(F.zeta_pos r).ne']
  rw [cancel, cancel, mul_assoc]
  unfold weight
  rw [← exp_add]
  congr 2 <;> ring

theorem advance {B : Type*} [Fintype B] (F : Model E) (s t : ℝ) (K : E → Law B)
    (g : B → ℝ) :
    F.zeta s * (F.q s).mean (fun x => F.weight (t - s) x * (K x).mean g) =
      F.zeta t * ((F.q t).bind K).mean g := by
  rw [Law.mean_bind]
  change F.zeta s * (∑ x, (F.q s).mass x * (F.weight (t-s) x * (K x).mean g)) =
    F.zeta t * ∑ x, (F.q t).mass x * (K x).mean g
  rw [Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x _
  linear_combination (K x).mean g * F.tilt_step s t x

end Model

structure Grid (T : ℕ) where
  horizon_pos : 1 ≤ T
  ξ : Fin (T + 1) → ℝ
  zero : ξ 0 = 0
  one : ξ (Fin.last T) = 1
  increasing : StrictMono ξ

namespace Grid
variable {T : ℕ}

def temp (D : Grid T) (t : ℕ) := D.ξ ⟨min t T, by omega⟩

@[simp] theorem temp_zero (D : Grid T) : D.temp 0 = 0 := by simpa [temp] using D.zero
@[simp] theorem temp_last (D : Grid T) : D.temp T = 1 := by simpa [temp, Fin.last] using D.one

theorem temp_mono (D : Grid T) : Monotone D.temp :=
  fun _ _ h => D.increasing.monotone (Fin.mk_le_mk.mpr (min_le_min_right _ h))

theorem delta_pos (D : Grid T) {t : ℕ} (ht : t < T) : 0 < D.temp (t+1) - D.temp t := by
  apply sub_pos.mpr
  apply D.increasing
  change min t T < min (t+1) T
  omega

end Grid

/-- Interior kernels are indexed by their departure time. The extended array is used
only at indices with arrival time strictly below the horizon. -/
structure Dynamics (E Pterm : Type*) [Fintype E] [Nonempty E] [Fintype Pterm]
    {T : ℕ} (F : Model E) (D : Grid T) where
  K : Fin (T-1) → E → Law E
  invariant : ∀ i, (F.q (D.temp (i.val+1))).bind (K i) = F.q (D.temp (i.val+1))
  KT : E → Law Pterm

section Backward

variable {A B : Type*} [Fintype B]

def Q (G : A → ℝ) (K : A → Law B) (g : B → ℝ) (a : A) := G a * (K a).mean g

theorem Q_bounds (G : A → ℝ) (K : A → Law B) {g : B → ℝ} {l u : ℝ}
    (hG : ∀ a, G a ∈ Icc 0 1) (hl : l ≤ 0) (hu : 0 ≤ u)
    (hg : ∀ x, g x ∈ Icc l u) (a : A) : Q G K g a ∈ Icc l u := by
  obtain ⟨hlm, hmu⟩ := (K a).mean_mem hg
  obtain ⟨h0, h1⟩ := hG a
  constructor
  · calc l = 1 * l := by ring
         _ ≤ G a * l := mul_le_mul_of_nonpos_right h1 hl
         _ ≤ _ := mul_le_mul_of_nonneg_left hlm h0
  · calc G a * (K a).mean g ≤ G a * u := mul_le_mul_of_nonneg_left hmu h0
         _ ≤ 1 * u := mul_le_mul_of_nonneg_right h1 hu
         _ = u := one_mul _

end Backward

/-- A finite-state flow may change its state space when the terminal record is drawn.
The index of a step is its departure time. -/
structure Flow (S : ℕ → Type u) [∀ t, Fintype (S t)] where
  start : Law (S 0)
  K : ∀ t, S t → Law (S (t+1))
  G : ∀ t, S t → ℝ
  G_mem : ∀ t x, G t x ∈ Ioc 0 1

namespace Flow
variable {S : ℕ → Type u} [∀ t, Fintype (S t)]

def step (F : Flow S) (t : ℕ) := Q (F.G t) (F.K t)

def gamma (F : Flow S) : (t : ℕ) → (S t → ℝ) → ℝ
  | 0, g => F.start.mean g
  | t+1, g => F.gamma t (F.step t g)

/-- Compose backward, removing one step from the right endpoint at each recursion. -/
def back (F : Flow S) (t : ℕ) : (k : ℕ) → (S (t+k) → ℝ) → S t → ℝ
  | 0, g => g
  | k+1, g => F.back t k (F.step (t+k) g)

theorem back_bounds (F : Flow S) (t k : ℕ) {l u : ℝ} (hl : l ≤ 0) (hu : 0 ≤ u)
    (g : S (t+k) → ℝ) (hg : ∀ x, g x ∈ Icc l u) (x : S t) :
    F.back t k g x ∈ Icc l u := by
  induction k with
  | zero => exact hg _
  | succ k ih =>
    exact ih _ (Q_bounds _ _ (fun y => ⟨(F.G_mem _ y).1.le, (F.G_mem _ y).2⟩) hl hu hg)

theorem gamma_back (F : Flow S) (t k : ℕ) (g : S (t+k) → ℝ) :
    F.gamma t (F.back t k g) = F.gamma (t+k) g := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih _

theorem back_abs_le (F : Flow S) (t k : ℕ) (g : S (t+k) → ℝ) (B : ℝ)
    (hB : 0 ≤ B) (hg : ∀ y, |g y| ≤ B) (x : S t) : |F.back t k g x| ≤ B :=
  abs_le.mpr (F.back_bounds t k (neg_nonpos.mpr hB) hB g (fun y => abs_le.mp (hg y)) x)

theorem lem5 (F : Flow S) (μ : ∀ t, Law (S t)) (ζ : ℕ → ℝ) (hstart : μ 0 = F.start)
    (hzero : ζ 0 = 1) (n : ℕ)
    (hstep : ∀ t < n, ∀ g, ζ t * (μ t).mean (F.step t g) = ζ (t+1) * (μ (t+1)).mean g)
    (g : S n → ℝ) : F.gamma n g = ζ n * (μ n).mean g := by
  induction n with
  | zero => simp [gamma, hstart, hzero]
  | succ n ih =>
    exact (ih (fun t ht => hstep t (by omega)) _).trans (hstep n (by omega) _)

end Flow

/-- The finite empirical measure of the particle slots. -/
def empirical {A : Type*} {N : ℕ} (X : Fin N → A) (g : A → ℝ) := (∑ i, g (X i)) / N

theorem empirical_const {A : Type*} {N : ℕ} (hN : 0 < N) (X : Fin N → A) (r : ℝ) :
    empirical X (fun _ => r) = r := by
  simp [empirical, nsmul_eq_mul, Nat.ne_of_gt hN, mul_div_cancel_left₀]

theorem empirical_mono {A : Type*} {N : ℕ} (X : Fin N → A) {f g : A → ℝ}
    (h : ∀ a, f a ≤ g a) : empirical X f ≤ empirical X g :=
  div_le_div_of_nonneg_right (Finset.sum_le_sum fun i _ => h (X i)) (Nat.cast_nonneg _)

theorem empirical_mem {A : Type*} {N : ℕ} (hN : 0 < N) (X : Fin N → A)
    {g : A → ℝ} {l u : ℝ} (hg : ∀ a, g a ∈ Icc l u) : empirical X g ∈ Icc l u := by
  constructor
  · simpa only [empirical_const hN] using empirical_mono X (fun a => (hg a).1)
  · simpa only [empirical_const hN] using empirical_mono X (fun a => (hg a).2)

theorem empirical_pos {A : Type*} {N : ℕ} (hN : 0 < N) (X : Fin N → A)
    {g : A → ℝ} (hg : ∀ a, 0 < g a) : 0 < empirical X g := by
  letI : NeZero N := ⟨hN.ne'⟩
  exact div_pos (Finset.sum_pos (fun i _ => hg (X i)) Finset.univ_nonempty) (by exact_mod_cast hN)

namespace Flow
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N : ℕ}

/-- A deterministic trajectory of particle arrays, also usable pointwise on a probability space. -/
abbrev Population (S : ℕ → Type u) (N : ℕ) := (t : ℕ) → Fin N → S t

def z (F : Flow S) (X : Population S N) : ℕ → ℝ
  | 0 => 1
  | t+1 => F.z X t * empirical (X t) (F.G t)

theorem z_mem (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ) :
    F.z X t ∈ Ioc 0 1 := by
  induction t with
  | zero => exact ⟨zero_lt_one, le_rfl⟩
  | succ t ih =>
    have h := empirical_pos hN (X t) (fun x => (F.G_mem t x).1)
    have hu := empirical_mono (X t) (fun x => (F.G_mem t x).2)
    rw [empirical_const hN] at hu
    exact ⟨mul_pos ih.1 h, mul_le_one₀ ih.2 h.le hu⟩

def phi (F : Flow S) (X : Population S N) : (t : ℕ) → (S t → ℝ) → ℝ
  | 0, g => F.start.mean g
  | t+1, g => empirical (X t) (F.step t g) / empirical (X t) (F.G t)

def U (F : Flow S) (X : Population S N) (t : ℕ) (g : S t → ℝ) :=
  F.z X t * (empirical (X t) g - F.phi X t g)

theorem forecast (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ) (g : S (t+1) → ℝ) :
    F.z X (t+1) * F.phi X (t+1) g = F.z X t * empirical (X t) (F.step t g) := by
  change _ * empirical _ _ * (_ / _) = _
  field_simp [(empirical_pos hN (X t) (fun x => (F.G_mem t x).1)).ne']

/-- Summation of the backward increments. Recursing on the horizon leaves the
terminal test function fully polymorphic. -/
def sumU (F : Flow S) (X : Population S N) : (t : ℕ) → (S t → ℝ) → ℝ
  | 0, g => F.U X 0 g
  | t+1, g => F.sumU X t (F.step t g) + F.U X (t+1) g

theorem lem6_telescope (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ) (g : S t → ℝ) :
    F.z X t * empirical (X t) g - F.gamma t g = F.sumU X t g := by
  induction t with
  | zero => simp [z, gamma, sumU, U, phi]
  | succ t ih =>
    rw [sumU, ← ih, U, gamma]
    linear_combination F.forecast hN X t g

theorem lem6_forecast (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ)
    (g : S (t+1) → ℝ) :
    F.z X (t+1) * F.phi X (t+1) g = F.gamma (t+1) g + F.sumU X t (F.step t g) := by
  rw [F.forecast hN, ← F.lem6_telescope hN, gamma]
  ring

end Flow

theorem lemHoeff {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (Y : Ω → ℝ) {l u : ℝ} (hm : AEMeasurable Y P) (hb : ∀ᵐ ω ∂P, Y ω ∈ Icc l u) (s : ℝ) :
    (∫ ω, exp (s * (Y ω - ∫ a, Y a ∂P)) ∂P) ≤ exp (s^2 * (u-l)^2 / 8) := by
  have h := (hasSubgaussianMGF_of_mem_Icc hm hb).mgf_le s
  convert h using 1
  congr 1
  simp only [NNReal.coe_pow, NNReal.coe_div, NNReal.coe_ofNat, coe_nnnorm, Real.norm_eq_abs]
  ring_nf
  simp
  <;> ring

namespace Law
variable {A B : Type*} [Fintype A] [Fintype B]

def point (a : A) : Law A := by
  classical
  exact ⟨fun x => if x = a then 1 else 0, by intro x; split <;> norm_num, by simp⟩

@[simp] theorem mean_point (a : A) (f : A → ℝ) : (point a).mean f = f a := by
  classical
  simp [point, mean, ite_mul]

def map (p : Law A) (f : A → B) := p.bind (fun a => point (f a))

@[simp] theorem mean_map (p : Law A) (f : A → B) (g : B → ℝ) :
    (p.map f).mean g = p.mean (fun a => g (f a)) := by simp [map, mean_bind]

end Law

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T : ℕ} {F : Model E} {D : Grid T}

/-- Disjoint tags permit a single particle type through the change of state space.
Start and all interior transitions are supported on the left tag, and the last
transition is supported on the right tag. -/
def flow (A : Dynamics E Pterm F D) : Flow (fun _ => E ⊕ Pterm) where
  start := F.start.map Sum.inl
  K t := Sum.elim (fun x => if hi : t < T-1 then ((A.K ⟨t, hi⟩) x).map Sum.inl
    else (A.KT x).map Sum.inr) (fun b => Law.point (.inr b))
  G t := Sum.elim (F.weight (D.temp (t+1) - D.temp t)) (fun _ => 1)
  G_mem t x := by
    cases x with
    | inl x => exact F.weight_mem (sub_nonneg.mpr (D.temp_mono (Nat.le_succ t))) x
    | inr b => exact ⟨zero_lt_one, le_rfl⟩

def μT (A : Dynamics E Pterm F D) := F.π.bind A.KT

def lawAt (A : Dynamics E Pterm F D) (t : ℕ) : Law (E ⊕ Pterm) :=
  if t < T then (F.q (D.temp t)).map Sum.inl else A.μT.map Sum.inr

theorem lem5 (A : Dynamics E Pterm F D) (n : ℕ) (hn : n ≤ T) (g : E ⊕ Pterm → ℝ) :
    A.flow.gamma n g = F.zeta (D.temp n) * (A.lawAt n).mean g := by
  apply A.flow.lem5 A.lawAt (fun t => F.zeta (D.temp t)) _ _ n _ g
  · simp [lawAt, flow, (show 0 < T from D.horizon_pos)]
  · simp
  · intro t ht f
    have htT : t < T := lt_of_lt_of_le ht hn
    by_cases hi : t < T-1
    · have hs : t+1 < T := by omega
      have h := F.advance (D.temp t) (D.temp (t+1)) (A.K ⟨t,hi⟩) (fun x => f (.inl x))
      rw [A.invariant ⟨t,hi⟩] at h
      simpa [lawAt, Flow.step, Q, flow, hi, htT, hs] using h
    · have hs : t+1 = T := by omega
      have h := F.advance (D.temp t) (D.temp (t+1)) A.KT (fun b => f (.inr b))
      simpa [lawAt, Flow.step, Q, flow, hi, htT, hs, μT, Model.π] using h

theorem lem5_terminal (A : Dynamics E Pterm F D) (g : E ⊕ Pterm → ℝ) :
    A.flow.gamma T g = F.c * A.μT.mean (fun b => g (.inr b)) := by
  simpa [lawAt, F.zeta_one] using A.lem5 T le_rfl g

@[simp] theorem gamma_one (A : Dynamics E Pterm F D) :
    A.flow.gamma T (fun _ => 1) = F.c := by simp [A.lem5_terminal]

def W {N : ℕ} (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N) :=
  F.M * A.flow.z X T

theorem W_eq_div {N : ℕ} (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N) :
    A.W X = A.flow.z X T / F.c := by simp [W, Model.c, div_eq_mul_inv, mul_comm]

theorem W_mem {N : ℕ} (A : Dynamics E Pterm F D) (hN : 0 < N)
    (X : Flow.Population (fun _ => E ⊕ Pterm) N) : A.W X ∈ Ioc 0 F.M := by
  have h := A.flow.z_mem hN X T
  have hM : 0 < F.M := lt_of_lt_of_le zero_lt_one F.one_le_M
  exact ⟨mul_pos hM h.1, by simpa [W] using mul_le_mul_of_nonneg_left h.2 hM.le⟩

end Dynamics

namespace Law
variable {A : Type*} [Fintype A]

def iid (p : Law A) (N : ℕ) : Law (Fin N → A) where
  mass x := ∏ i, p.mass (x i)
  nonneg x := Finset.prod_nonneg fun i _ => p.nonneg (x i)
  total := by
    rw [← Fintype.prod_sum (fun (_ : Fin N) a => p.mass a)]
    simp [p.total]

theorem mean_product (p : Law A) {N : ℕ} (f : Fin N → A → ℝ) :
    (p.iid N).mean (fun x => ∏ i, f i (x i)) = ∏ i, p.mean (f i) := by
  simp only [mean, iid, Fintype.prod_sum, Finset.prod_mul_distrib]

theorem mean_coord (p : Law A) {N : ℕ} (i : Fin N) (f : A → ℝ) :
    (p.iid N).mean (fun x => f (x i)) = p.mean f := by
  classical
  let k := fun (j : Fin N) (a : A) => if i = j then f a else 1
  have hk (j) : p.mean (k j) = if i = j then p.mean f else 1 := by
    by_cases hij : i = j <;> simp [k, hij]
  simpa [hk, k, Finset.prod_ite_eq'] using p.mean_product k

theorem mean_pair (p : Law A) {N : ℕ} (i j : Fin N) (hij : i ≠ j) (f g : A → ℝ) :
    (p.iid N).mean (fun x => f (x i) * g (x j)) = p.mean f * p.mean g := by
  classical
  let k (s : Fin N) (a : A) := (if i = s then f a else 1) * (if j = s then g a else 1)
  have hk (s : Fin N) : p.mean (k s) =
      (if i = s then p.mean f else 1) * (if j = s then p.mean g else 1) := by
    by_cases hi : i = s <;> by_cases hj : j = s <;> simp_all [k]
  have he := p.mean_product k
  simp_rw [hk, Finset.prod_mul_distrib] at he
  change (p.iid N).mean (fun x => ∏ s, (if i = s then f (x s) else 1) *
    (if j = s then g (x s) else 1)) = _ at he
  simpa only [Finset.prod_mul_distrib, Fintype.prod_ite_eq] using he

theorem mean_sum {I : Type*} [Fintype I] (p : Law A) (f : I → A → ℝ) :
    p.mean (fun a => ∑ i, f i a) = ∑ i, p.mean (f i) := by
  simp only [mean, Finset.mul_sum]
  exact Finset.sum_comm

theorem mean_sub (p : Law A) (f g : A → ℝ) :
    p.mean (fun a => f a - g a) = p.mean f - p.mean g := by
  simp [mean, mul_sub, Finset.sum_sub_distrib]

theorem mean_empirical (p : Law A) {N : ℕ} (hN : 0 < N) (f : A → ℝ) :
    (p.iid N).mean (fun x => empirical x f) = p.mean f := by
  simp [empirical, div_eq_inv_mul, mean_mul_left, mean_sum, mean_coord, nsmul_eq_mul, hN.ne']

theorem mean_centered_sq (p : Law A) (f : A → ℝ) :
    p.mean (fun a => (f a - p.mean f)^2) = p.mean (fun a => f a ^ 2) - p.mean f ^ 2 := by
  calc
    _ = p.mean (fun a => (f a^2 - (2 * p.mean f) * f a) - (-(p.mean f^2))) := by
      congr 1; funext a; ring
    _ = _ := by rw [mean_sub, mean_sub, mean_const, mean_mul_left]; ring

theorem centered_pair (p : Law A) {N : ℕ} (i j : Fin N) (f : A → ℝ) :
    (p.iid N).mean (fun x => (f (x i) - p.mean f) * (f (x j) - p.mean f)) =
      if i = j then p.mean (fun a => f a^2) - (p.mean f)^2 else 0 := by
  classical
  split
  · rename_i h
    subst j
    simpa [← sq] using (p.mean_coord i (fun a => (f a - p.mean f)^2)).trans
      (p.mean_centered_sq f)
  · rename_i h
    simpa [mean_sub, mean_const] using p.mean_pair i j h (fun a => f a - p.mean f)
      (fun a => f a - p.mean f)

theorem empirical_variance (p : Law A) {N : ℕ} (hN : 0 < N) (f : A → ℝ) :
    (p.iid N).mean (fun x => (empirical x f - p.mean f)^2) =
      (p.mean (fun a => f a^2) - p.mean f ^ 2) / N := by
  classical
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have expand (x : Fin N → A) :
      (empirical x f - p.mean f)^2 = ((N : ℝ)^2)⁻¹ *
        ∑ i, ∑ j, (f (x i) - p.mean f) * (f (x j) - p.mean f) := by
    simp only [← Fintype.sum_mul_sum, ← sq, Finset.sum_sub_distrib, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, empirical]
    field_simp
    <;> ring
  simp only [expand, mean_mul_left, mean_sum, centered_pair]
  simp [hn, nsmul_eq_mul]
  <;> field_simp <;> ring

end Law

namespace Flow
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N : ℕ}

/-- Finite history just before the next draw. The most recent generation is the
second component. This representation also covers the trivial initial history. -/
def Past (S : ℕ → Type u) (N : ℕ) : ℕ → Type u
  | 0 => PUnit
  | t+1 => Past S N t × (Fin N → S t)

instance pastFintype (S : ℕ → Type u) [∀ t, Fintype (S t)] (N : ℕ) :
    (t : ℕ) → Fintype (Past S N t)
  | 0 => inferInstanceAs (Fintype PUnit)
  | t+1 => @instFintypeProd _ _ (pastFintype S N t) inferInstance

def history (X : Population S N) : (t : ℕ) → Past S N t
  | 0 => PUnit.unit
  | t+1 => (history X t, X t)

def pastZ (F : Flow S) : (t : ℕ) → Past S N t → ℝ
  | 0, _ => 1
  | t+1, h => F.pastZ t h.1 * empirical h.2 (F.G t)

theorem pastZ_history (F : Flow S) (X : Population S N) (t : ℕ) :
    F.pastZ t (history X t) = F.z X t := by
  induction t with
  | zero => rfl
  | succ t ih => simp [history, pastZ, z, ih]

/-- Multinomial ancestor weights, followed by the transition of the chosen ancestor. -/
def proposal (F : Flow S) (hN : 0 < N) : (t : ℕ) → Past S N t → Law (S t)
  | 0, _ => F.start
  | t+1, h =>
    let total := ∑ i, F.G t (h.2 i)
    let pos : 0 < total := by
      letI : NeZero N := ⟨hN.ne'⟩
      exact Finset.sum_pos (fun i _ => (F.G_mem t _).1) Finset.univ_nonempty
    let mix : Law (Fin N) := ⟨fun i => F.G t (h.2 i) / total,
      fun _ => div_nonneg (F.G_mem t _).1.le pos.le,
      by rw [← Finset.sum_div]; exact div_self pos.ne'⟩
    mix.bind (fun i => F.K t (h.2 i))

theorem proposal_mean (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ) (g : S t → ℝ) :
    (F.proposal hN t (history X t)).mean g = F.phi X t g := by
  cases t with
  | zero => rfl
  | succ t =>
    rw [proposal, Law.mean_bind]
    change (∑ i, (F.G t (X t i) / (∑ j, F.G t (X t j))) * (F.K t (X t i)).mean g) =
      ((∑ i, F.G t (X t i) * (F.K t (X t i)).mean g) / N) / ((∑ i, F.G t (X t i)) / N)
    simp_rw [div_mul_eq_mul_div, ← Finset.sum_div]
    have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    field_simp

/-- Evaluation of finite histories is measurable at the indicated filtration time.
The sampling law is the finite product conditional law tested on each function
of the observed history and the new population. At time zero it reduces to P1. -/
structure Run (F : Flow S) (N T : ℕ) (Ω : Type v) [mΩ : MeasurableSpace Ω] (P : Measure Ω) where
  positiveN : 0 < N
  filtration : Filtration ℕ mΩ
  initial : filtration 0 = ⊥
  particles : Ω → Population S N
  observed : ∀ t ≤ T+1, @Measurable _ _ (filtration t) ⊤ (fun ω => history (particles ω) t)
  sample : ∀ t ≤ T, ∀ g : Past S N (t+1) → ℝ,
    P[(fun ω => g (history (particles ω) (t+1))) | filtration t] =ᵐ[P] fun ω =>
      let past := history (particles ω) t
      ((F.proposal positiveN t past).iid N).mean (fun x => g (past, x))

namespace Run
variable {F : Flow S} {T : ℕ} {Ω : Type v} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

omit [IsProbabilityMeasure P] in
theorem measurable_history (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T+1)
    (g : Past S N t → ℝ) : Measurable[I.filtration t] (fun ω => g (history (I.particles ω) t)) := by
  exact (measurable_from_top (f := g)).comp (I.observed t ht)

theorem integrable_history (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T+1)
    (g : Past S N t → ℝ) : Integrable (fun ω => g (history (I.particles ω) t)) P := by
  classical
  apply Integrable.of_bound ((I.measurable_history ht g).mono (I.filtration.le _) le_rfl).aestronglyMeasurable
    (∑ h, |g h|)
  exact ae_of_all _ (fun ω => by
    simpa [Real.norm_eq_abs] using Finset.single_le_sum (fun h _ => abs_nonneg (g h))
      (Finset.mem_univ (history (I.particles ω) t)))

theorem integrate_step (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : Past S N (t+1) → ℝ) :
    (∫ ω, g (history (I.particles ω) (t+1)) ∂P) = ∫ ω,
      ((F.proposal I.positiveN t (history (I.particles ω) t)).iid N).mean
        (fun x => g (history (I.particles ω) t, x)) ∂P := by
  rw [← integral_condExp (I.filtration.le t)]
  exact integral_congr_ae (I.sample t ht g)

def increment (I : Run F N T Ω P) (t : ℕ) (g : S t → ℝ) (past : Past S N (t+1)) :=
  F.pastZ t past.1 * (empirical past.2 g - (F.proposal I.positiveN t past.1).mean g)

omit [IsProbabilityMeasure P] in
theorem increment_history (I : Run F N T Ω P) (t : ℕ) (g : S t → ℝ) (ω : Ω) :
    I.increment t g (history (I.particles ω) (t+1)) = F.U (I.particles ω) t g := by
  simp [increment, history, F.pastZ_history, F.proposal_mean, U]

omit [IsProbabilityMeasure P] in
theorem lem6_condMean (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    P[(fun ω => F.U (I.particles ω) t g) | I.filtration t] =ᵐ[P] fun _ => 0 := by
  have h := I.sample t ht (I.increment t g)
  simp only [I.increment_history] at h
  simpa only [increment, Law.mean_mul_left, Law.mean_sub,
    Law.mean_empirical _ I.positiveN, Law.mean_const, sub_self, mul_zero] using h

omit [IsProbabilityMeasure P] in
theorem lem6_condVar (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    P[(fun ω => (F.U (I.particles ω) t g)^2) | I.filtration t] =ᵐ[P] fun ω =>
      (F.z (I.particles ω) t ^ 2 / N) *
        (F.phi (I.particles ω) t (fun a => g a ^ 2) - F.phi (I.particles ω) t g ^ 2) := by
  have h := I.sample t ht (fun past => (I.increment t g past)^2)
  simp only [I.increment_history] at h
  convert h using 1
  funext ω
  simp only [increment, mul_pow, Law.mean_mul_left]
  rw [Law.empirical_variance _ I.positiveN, pastZ_history, proposal_mean, proposal_mean]
  ring

omit [IsProbabilityMeasure P] in
theorem lem6_measurable (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    Measurable[I.filtration t] (fun ω => F.z (I.particles ω) t) ∧
    Measurable[I.filtration t] (fun ω => F.phi (I.particles ω) t g) ∧
    Measurable[I.filtration (t+1)] (fun ω => F.U (I.particles ω) t g) := by
  refine ⟨?_, ?_, ?_⟩
  · simpa [pastZ_history] using I.measurable_history (by omega : t ≤ T+1) (F.pastZ t)
  · simpa [proposal_mean] using I.measurable_history (by omega : t ≤ T+1)
      (fun h => (F.proposal I.positiveN t h).mean g)
  · simpa [I.increment_history] using I.measurable_history (by omega : t+1 ≤ T+1) (I.increment t g)

theorem integral_U (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    (∫ ω, F.U (I.particles ω) t g ∂P) = 0 := by
  rw [← integral_condExp (I.filtration.le t), integral_congr_ae (I.lem6_condMean ht g)]
  simp

theorem weighted_mean (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    (∫ ω, F.z (I.particles ω) t * empirical (I.particles ω t) g ∂P) = F.gamma t g := by
  have h := I.integrate_step ht (fun past => F.pastZ t past.1 * empirical past.2 g)
  change (∫ ω, F.pastZ t (history (I.particles ω) t) * empirical (I.particles ω t) g ∂P) =
    (∫ ω, ((F.proposal I.positiveN t (history (I.particles ω) t)).iid N).mean
      (fun x => F.pastZ t (history (I.particles ω) t) * empirical x g) ∂P) at h
  simp only [pastZ_history, Law.mean_mul_left, Law.mean_empirical _ I.positiveN, proposal_mean] at h
  rw [h]
  cases t with
  | zero => simp [z, phi, gamma]
  | succ t =>
    simp_rw [F.forecast I.positiveN]
    exact I.weighted_mean (by omega) (F.step t g)
termination_by t

end Run
end Flow

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem part1_weighted (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (g : E ⊕ Pterm → ℝ) :
    (∫ ω, A.W (I.particles ω) * empirical (I.particles ω T) g ∂P) =
      A.μT.mean (fun b => g (.inr b)) := by
  simp only [W, mul_assoc, integral_const_mul, I.weighted_mean le_rfl, A.lem5_terminal]
  have hm : F.M ≠ 0 := (lt_of_lt_of_le zero_lt_one F.one_le_M).ne'
  simp [Model.c, ← mul_assoc, hm]

theorem part1 (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) :
    (∫ ω, A.W (I.particles ω) ∂P) = 1 := by
  simpa [empirical_const I.positiveN] using A.part1_weighted I (fun _ => 1)

theorem part1_markov (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) {a : ℝ}
    (ha : a ∈ Ioo 0 1) :
    P.real {ω | 1 < a * A.W (I.particles ω)} ≤ a ∧
    P {ω | 1 < a * A.W (I.particles ω)} ≤ ENNReal.ofReal a := by
  have hi : Integrable (fun ω => a * A.W (I.particles ω)) P := by
    simpa [W, Flow.pastZ_history] using I.integrable_history (by omega : T ≤ T+1)
      (fun past => a * (F.M * A.flow.pastZ T past))
  have h := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all P (fun ω => (mul_pos ha.1 (A.W_mem I.positiveN (I.particles ω)).1).le)) hi 1
  simp only [one_mul, integral_const_mul, A.part1 I, mul_one] at h
  have hreal := (measureReal_mono (show {ω | 1 < a * A.W (I.particles ω)} ⊆
    {ω | 1 ≤ a * A.W (I.particles ω)} from fun ω (hω : 1 < a * A.W (I.particles ω)) => hω.le)).trans h
  exact ⟨hreal, (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top _ _) ha.1.le).mpr hreal⟩

end Dynamics

namespace Law
variable {A : Type*} [Fintype A]

def pmf (p : Law A) : PMF A := PMF.ofFintype (fun a => ENNReal.ofReal (p.mass a)) (by
  rw [← ENNReal.ofReal_sum_of_nonneg (fun a _ => p.nonneg a), p.total, ENNReal.ofReal_one])

theorem integral_pmf (p : Law A) [MeasurableSpace A] [MeasurableSingletonClass A] (f : A → ℝ) :
    (∫ a, f a ∂p.pmf.toMeasure) = p.mean f := by
  simp [PMF.integral_eq_sum, pmf, PMF.ofFintype_apply, ENNReal.toReal_ofReal (p.nonneg _),
    smul_eq_mul, mean]

theorem hoeffding (p : Law A) (g : A → ℝ) {l u : ℝ} (hg : ∀ a, g a ∈ Icc l u) (s : ℝ) :
    p.mean (fun a => exp (s * (g a - p.mean g))) ≤ exp (s^2 * (u-l)^2 / 8) := by
  letI : MeasurableSpace A := ⊤
  simpa only [p.integral_pmf] using lemHoeff p.pmf.toMeasure g
    (measurable_from_top.aemeasurable) (ae_of_all _ hg) s

theorem empirical_exp (p : Law A) {N : ℕ} (hN : 0 < N) (g : A → ℝ) (s : ℝ) :
    (p.iid N).mean (fun x => exp (s * (empirical x g - p.mean g))) =
    (p.mean (fun a => exp ((s/N) * (g a - p.mean g)))) ^ N := by
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have hp (x : Fin N → A) : exp (s * (empirical x g - p.mean g)) =
      ∏ i, exp ((s/N) * (g (x i) - p.mean g)) := by
    rw [← Real.exp_sum, ← Finset.mul_sum, Finset.sum_sub_distrib]
    congr 1
    simp [empirical, nsmul_eq_mul]
    <;> field_simp <;> ring
  simp_rw [hp]
  simpa only [Finset.prod_const, Finset.card_univ, Fintype.card_fin] using
    p.mean_product (fun (_ : Fin N) a => exp ((s/N)*(g a-p.mean g)))

theorem empirical_hoeff (p : Law A) {N : ℕ} (hN : 0 < N) (g : A → ℝ) {l u z : ℝ}
    (hg : ∀ a, g a ∈ Icc l u) (hlu : l ≤ u) (width : u-l ≤ 1) (hz : z ∈ Icc 0 1) (s : ℝ) :
    (p.iid N).mean (fun x => exp ((s*z) * (empirical x g - p.mean g))) ≤ exp (s^2 / (8*N)) := by
  rw [p.empirical_exp hN]
  refine (pow_le_pow_left₀ (p.mean_pos (fun _ => exp_pos _)).le (p.hoeffding g hg _) N).trans ?_
  rw [← Real.exp_nat_mul, Real.exp_le_exp]
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hz' := mul_self_le_mul_self hz.1 hz.2
  have hw := mul_self_le_mul_self (sub_nonneg.mpr hlu) width
  have hs := mul_le_mul_of_nonneg_left (mul_le_one₀ (by nlinarith : z^2 ≤ 1)
    (sq_nonneg (u-l)) (by nlinarith : (u-l)^2 ≤ 1)) (sq_nonneg s)
  field_simp
  <;> nlinarith

end Law

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- Integrate a pointwise estimate under the conditional product law. -/
theorem step_le (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : Past S N (t+1) → ℝ)
    (b : Past S N t → ℝ) (hb : ∀ ω, let h := history (I.particles ω) t
      ((F.proposal I.positiveN t h).iid N).mean (fun x => g (h,x)) ≤ b h) :
    (∫ ω, g (history (I.particles ω) (t+1)) ∂P) ≤ ∫ ω, b (history (I.particles ω) t) ∂P := by
  rw [I.integrate_step ht]
  exact integral_mono (I.integrable_history (t := t) (by omega)
    (fun h => ((F.proposal I.positiveN t h).iid N).mean (fun x => g (h,x)))) (I.integrable_history (by omega) b) hb

theorem lem8_peel (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ)
    {l u : ℝ} (hl : l ≤ 0) (hu : 0 ≤ u) (width : u-l ≤ 1) (hg : ∀ a, g a ∈ Icc l u)
    (s : ℝ) :
    (∫ ω, exp (s * (F.z (I.particles ω) t * empirical (I.particles ω t) g - F.gamma t g)) ∂P) ≤
    exp (s^2 / (8*N)) *
      ∫ ω, exp (s * (F.z (I.particles ω) t * F.phi (I.particles ω) t g - F.gamma t g)) ∂P := by
  let upper (h : Past S N t) := exp (s^2/(8*N)) *
    exp (s * (F.pastZ t h * (F.proposal I.positiveN t h).mean g - F.gamma t g))
  let cost (h : Past S N (t+1)) := exp (s * (F.pastZ t h.1 * empirical h.2 g - F.gamma t g))
  have h := I.step_le ht cost upper (by
    intro ω
    let h := history (I.particles ω) t
    let p := F.proposal I.positiveN t h
    let z := F.pastZ t h
    have hz : z ∈ Icc 0 1 := by
      have hh := F.z_mem I.positiveN (I.particles ω) t
      simpa [z, h, pastZ_history] using (show F.z (I.particles ω) t ∈ Icc 0 1 from ⟨hh.1.le,hh.2⟩)
    have expand (x : Fin N → S t) : cost (h,x) =
        exp (s*(z*p.mean g-F.gamma t g)) * exp ((s*z)*(empirical x g-p.mean g)) := by
      rw [← Real.exp_add]
      change exp (s * (z * empirical x g - F.gamma t g)) = _
      congr 1
      ring
    change (p.iid N).mean (fun x => cost (h,x)) ≤ _
    simp only [expand, Law.mean_mul_left]
    change _ ≤ exp _ * exp (s*(z*p.mean g-F.gamma t g))
    rw [mul_comm (exp (s^2 / (8*N)))]
    exact mul_le_mul_of_nonneg_left (p.empirical_hoeff I.positiveN g hg (hl.trans hu) width hz s)
      (exp_pos _).le)
  simpa only [cost, upper, history, pastZ_history, proposal_mean, integral_const_mul] using h

theorem lem8 (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ)
    {l u : ℝ} (hl : l ≤ 0) (hu : 0 ≤ u) (width : u-l ≤ 1) (hg : ∀ a, g a ∈ Icc l u) (s : ℝ) :
    (∫ ω, exp (s * (F.z (I.particles ω) t * empirical (I.particles ω t) g - F.gamma t g)) ∂P)
      ≤ exp ((t+1 : ℝ)*s^2 / (8*N)) := by
  refine (I.lem8_peel ht g hl hu width hg s).trans ?_
  cases t with
  | zero => simp [z, phi, gamma]
  | succ t =>
    simp_rw [F.forecast I.positiveN]
    have ih := I.lem8 (t := t) (by omega) (F.step t g) hl hu width
      (Q_bounds _ _ (fun y => ⟨(F.G_mem _ y).1.le,(F.G_mem _ y).2⟩) hl hu hg) s
    refine (mul_le_mul_of_nonneg_left ih (exp_pos _).le).trans_eq ?_
    rw [← exp_add]
    congr 1
    push_cast
    ring
termination_by t

end Flow.Run

def ψplus (u : ℝ) := exp u - 1
def ψminus (v : ℝ) := 1 - exp (-v)

theorem psi_plus_nonneg {u : ℝ} (hu : 0 ≤ u) : 0 ≤ ψplus u :=
  sub_nonneg.mpr (Real.one_le_exp_iff.mpr hu)

theorem psi_minus_nonneg {v : ℝ} (hv : 0 ≤ v) : 0 ≤ ψminus v :=
  sub_nonneg.mpr (Real.exp_le_one_iff.mpr (neg_nonpos.mpr hv))

theorem psi_plus_iterate (k : ℕ) (u : ℝ) (hu : 0 ≤ u) (hk : (k : ℝ)*u < 2) :
    ψplus^[k] u ≤ u / (1 - k*u/2) := by
  induction k with
  | zero => simp
  | succ k ih =>
    push_cast at hk ⊢
    have hk' : (k : ℝ)*u < 2 := by nlinarith
    have hd : 0 < 1 - (k : ℝ)*u/2 := by linarith
    let w := u / (1 - k*u/2)
    have hw : 0 ≤ w := div_nonneg hu hd.le
    have hw' : w < 2 := (div_lt_iff₀ hd).mpr (by nlinarith)
    rw [Function.iterate_succ_apply']
    calc ψplus (ψplus^[k] u) ≤ ψplus w := sub_le_sub_right (exp_le_exp.mpr (ih hk')) _
         _ ≤ (2+w)/(2-w) - 1 := sub_le_sub_right (exp_le_two_add_div_two_sub hw hw') _
         _ = _ := by
           have hd' : 0 < 1 - ((k : ℝ)+1)*u/2 := by linarith
           have hwid : w*(1-k*u/2) = u := (div_mul_cancel₀ _ hd.ne')
           have hstep : (2+w)/(2-w) - 1 = 2*w/(2-w) := by
             field_simp [(sub_pos.mpr hw').ne']
             <;> ring
           rw [hstep, div_eq_div_iff (sub_pos.mpr hw').ne' hd'.ne']
           nlinarith only [hwid]

theorem psi_minus_iterate (k : ℕ) (v : ℝ) (hv : 0 ≤ v) :
    v/(1 + k*v) ≤ ψminus^[k] v := by
  induction k with
  | zero => simp
  | succ k ih =>
    let w := v/(1 + k*v)
    have hd : 0 < 1 + (k : ℝ)*v := by positivity
    have hw : 0 ≤ w := div_nonneg hv hd.le
    have he : 1 + w ≤ exp w := by linarith only [Real.add_one_le_exp w]
    have h1 : 0 < 1+w := by linarith
    rw [Function.iterate_succ_apply']
    calc v / (1 + (k+1 : ℕ)*v) = 1 - 1/(1+w) := by
           push_cast
           have hd' : 0 < 1 + ((k : ℝ)+1)*v := by positivity
           field_simp [hd'.ne', h1.ne']
           dsimp [w]
           field_simp
           <;> ring
         _ ≤ ψminus w := by
           simp only [ψminus, exp_neg, ← one_div]
           exact sub_le_sub_left (one_div_le_one_div_of_le h1 he) _
         _ ≤ ψminus (ψminus^[k] v) :=
           sub_le_sub_left (exp_le_exp.mpr (neg_le_neg ih)) _

/-- Convex interpolation between 0, u and -v. -/
theorem triangle_exp {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x+y ≤ 1) (u v : ℝ) :
    exp (u*x-v*y) ≤ 1 + ψplus u * x - ψminus v * y := by
  let w : Fin 3 → ℝ := ![1-x-y,x,y]
  let a : Fin 3 → ℝ := ![0,u,-v]
  have hn (i : Fin 3) (_ : i ∈ Finset.univ) : 0 ≤ w i := by
    fin_cases i <;> simp [w] <;> linarith
  have h := convexOn_exp.map_sum_le (p := a) hn (by simp [w, Fin.sum_univ_succ] <;> ring)
    (fun _ _ => Set.mem_univ _)
  simp [w, a, Fin.sum_univ_succ, smul_eq_mul] at h
  unfold ψplus ψminus
  convert h using 1 <;> first | (apply congrArg Real.exp; ring) | ring

namespace Law
variable {A : Type*} [Fintype A]

theorem mean_add (p : Law A) (f g : A → ℝ) :
    p.mean (fun a => f a + g a) = p.mean f + p.mean g := by
  simp [mean, mul_add, Finset.sum_add_distrib]

theorem lem9_one_draw (p : Law A) (f g : A → ℝ) (hf : ∀ a, 0 ≤ f a) (hg : ∀ a, 0 ≤ g a)
    (hfg : ∀ a, f a + g a ≤ 1) {z : ℝ} (hz : z ∈ Icc 0 1) (u v : ℝ) :
    p.mean (fun a => exp (z*(u*f a-v*g a))) ≤
      exp (ψplus u * (z*p.mean f) - ψminus v * (z*p.mean g)) := by
  have h (a : A) : exp (z*(u*f a-v*g a)) ≤
      (1 + (ψplus u * z) * f a) - (ψminus v * z) * g a := by
    have hxy : z*f a+z*g a ≤ 1 := by
      rw [← mul_add]
      exact (mul_le_mul_of_nonneg_left (hfg a) hz.1).trans (by simpa using hz.2)
    convert triangle_exp (mul_nonneg hz.1 (hf a)) (mul_nonneg hz.1 (hg a)) hxy u v using 1 <;>
      first | (apply congrArg Real.exp; ring) | ring
  refine (p.mean_mono h).trans ?_
  rw [mean_sub, mean_add, mean_const, mean_mul_left, mean_mul_left]
  linarith only [Real.add_one_le_exp (ψplus u*(z*p.mean f) - ψminus v*(z*p.mean g))]

theorem lem9_product (p : Law A) {N : ℕ} (hN : 0 < N) (f g : A → ℝ) (hf : ∀ a, 0 ≤ f a)
    (hg : ∀ a, 0 ≤ g a) (hfg : ∀ a, f a + g a ≤ 1) {z : ℝ} (hz : z ∈ Icc 0 1) (u v : ℝ) :
    (p.iid N).mean (fun x => exp (N*(u*(z*empirical x f) - v*(z*empirical x g)))) ≤
      exp (N*(ψplus u*(z*p.mean f) - ψminus v*(z*p.mean g))) := by
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  have expand (x : Fin N → A) : exp (N*(u*(z*empirical x f) - v*(z*empirical x g))) =
      ∏ i, exp (z*(u*f (x i)-v*g (x i))) := by
    rw [← exp_sum, ← Finset.mul_sum, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
    congr 1
    unfold empirical
    field_simp
    <;> ring
  simp_rw [expand]
  rw [p.mean_product (fun (_ : Fin N) a => exp (z*(u*f a-v*g a)))]
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, Real.exp_nat_mul]
  exact pow_le_pow_left₀ (p.mean_pos fun _ => exp_pos _).le (p.lem9_one_draw f g hf hg hfg hz u v) N

end Law

namespace Flow
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ}

/-- Tests for the joint exponential moments stay in the probability triangle. -/
theorem step_triangle (F : Flow S) (t : ℕ) (f g : S (t+1) → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ a, 0 ≤ g a) (hfg : ∀ a, f a + g a ≤ 1) :
    (∀ a, 0 ≤ F.step t f a) ∧ (∀ a, 0 ≤ F.step t g a) ∧
    ∀ a, F.step t f a + F.step t g a ≤ 1 := by
  have pos (k : S (t+1) → ℝ) (hk : ∀ a, 0 ≤ k a) (a : S t) :
      0 ≤ F.step t k a := mul_nonneg (F.G_mem t a).1.le
        (by simpa using (F.K t a).mean_mono hk)
  refine ⟨pos f hf, pos g hg, fun a => ?_⟩
  change F.G t a * _ + F.G t a * _ ≤ 1
  rw [← mul_add, ← Law.mean_add]
  have h : (F.K t a).mean (fun y => f y + g y) ≤ 1 := by simpa using (F.K t a).mean_mono hfg
  exact (mul_le_mul_of_nonneg_left h (F.G_mem t a).1.le).trans (by simpa using (F.G_mem t a).2)

namespace Run
variable {F : Flow S} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

def post (I : Run F N T Ω P) (t : ℕ) (f : S t → ℝ) (ω : Ω) :=
  F.z (I.particles ω) t * empirical (I.particles ω t) f

def pre (I : Run F N T Ω P) (t : ℕ) (f : S t → ℝ) (ω : Ω) :=
  F.z (I.particles ω) t * F.phi (I.particles ω) t f

omit [IsProbabilityMeasure P] in
@[simp] theorem pre_succ (I : Run F N T Ω P) (t : ℕ) (f : S (t+1) → ℝ) (ω : Ω) :
    I.pre (t+1) f ω = I.post t (F.step t f) ω := F.forecast I.positiveN _ _ _

omit [IsProbabilityMeasure P] in
@[simp] theorem pre_zero (I : Run F N T Ω P) (f : S 0 → ℝ) (ω : Ω) :
    I.pre 0 f ω = F.gamma 0 f := by simp [pre, z, phi, gamma]

omit [IsProbabilityMeasure P] in
theorem lem9_conditional (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f g : S t → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ a, 0 ≤ g a) (hfg : ∀ a, f a + g a ≤ 1) (u v : ℝ) :
    P[(fun ω => exp (N*(u*I.post t f ω - v*I.post t g ω))) | I.filtration t] ≤ᵐ[P]
      fun ω => exp (N*(ψplus u*I.pre t f ω - ψminus v*I.pre t g ω)) := by
  let cost (h : Past S N (t+1)) :=
    exp (N*(u*(F.pastZ t h.1*empirical h.2 f) - v*(F.pastZ t h.1*empirical h.2 g)))
  have hs := I.sample t ht cost
  change P[(fun ω => exp (N*(u*(F.pastZ t (history (I.particles ω) t)*empirical (I.particles ω t) f) -
    v*(F.pastZ t (history (I.particles ω) t)*empirical (I.particles ω t) g)))) |
    I.filtration t] =ᵐ[P] _ at hs
  simp only [pastZ_history] at hs
  simp only [post]
  filter_upwards [hs] with ω hω
  rw [hω]
  have hz := F.z_mem I.positiveN (I.particles ω) t
  have hh := (F.proposal I.positiveN t (history (I.particles ω) t)).lem9_product I.positiveN
    f g hf hg hfg ⟨hz.1.le,hz.2⟩ u v
  simpa [cost, pastZ_history, proposal_mean, pre] using hh

theorem lem9_iterate (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f g : S t → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ a, 0 ≤ g a) (hfg : ∀ a, f a + g a ≤ 1) (u v : ℝ) :
    (∫ ω, exp (N*(u*I.post t f ω - v*I.post t g ω)) ∂P) ≤
    exp (N*(ψplus^[t+1] u * F.gamma t f - ψminus^[t+1] v * F.gamma t g)) := by
  have hb : Integrable (fun ω => exp (N*(ψplus u*I.pre t f ω - ψminus v*I.pre t g ω))) P := by
    simpa only [pre, pastZ_history, proposal_mean] using I.integrable_history (by omega : t ≤ T+1)
      (fun h => exp (N*(ψplus u*(F.pastZ t h*(F.proposal I.positiveN t h).mean f) -
                       ψminus v*(F.pastZ t h*(F.proposal I.positiveN t h).mean g))))
  rw [← integral_condExp (I.filtration.le t)]
  refine (integral_mono_ae integrable_condExp hb (I.lem9_conditional ht f g hf hg hfg u v)).trans ?_
  cases t with
  | zero => simp
  | succ t =>
    obtain ⟨h1,h2,h3⟩ := F.step_triangle t f g hf hg hfg
    simpa only [pre_succ, gamma, Function.iterate_succ_apply (f := ψplus) (n := t+1),
      Function.iterate_succ_apply (f := ψminus) (n := t+1)] using
      I.lem9_iterate (t := t) (by omega) _ _ h1 h2 h3 (ψplus u) (ψminus v)
termination_by t

end Run
end Flow

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem post_integrable (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f : S t → ℝ) (k : ℝ → ℝ) :
    Integrable (fun ω => k (I.post t f ω)) P := by
  convert I.integrable_history (by omega : t+1 ≤ T+1)
    (fun h => k (F.pastZ t h.1 * empirical h.2 f)) using 1
  funext ω
  change k _ = k (F.pastZ t (history (I.particles ω) t) * empirical _ f)
  rw [pastZ_history]
  rfl

theorem pre_integrable (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f : S t → ℝ) (k : ℝ → ℝ) :
    Integrable (fun ω => k (I.pre t f ω)) P := by
  simpa only [pastZ_history, proposal_mean, pre] using I.integrable_history (by omega : t ≤ T+1)
    (fun h => k (F.pastZ t h*(F.proposal I.positiveN t h).mean f))

theorem pre_mean (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f : S t → ℝ) :
    (∫ ω, I.pre t f ω ∂P) = F.gamma t f := by
  cases t with
  | zero => simp
  | succ t => simpa only [pre_succ, gamma, post] using I.weighted_mean (by omega : t ≤ T) (F.step t f)

theorem lem9 (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f g : S t → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ a, 0 ≤ g a) (hfg : ∀ a, f a + g a ≤ 1)
    {u v : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v) (hku : (t+1 : ℝ)*u < 2) :
    (∫ ω, exp (N*(u*I.post t f ω - v*I.post t g ω)) ∂P) ≤ exp (N*(
      u/(1-(t+1 : ℝ)*u/2) * F.gamma t f - v/(1+(t+1 : ℝ)*v) * F.gamma t g)) := by
  have hpos (k : S t → ℝ) (hk : ∀ a, 0 ≤ k a) : 0 ≤ F.gamma t k := by
    rw [← I.weighted_mean ht]
    apply integral_nonneg
    intro ω
    apply mul_nonneg (F.z_mem I.positiveN _ t).1.le
    exact div_nonneg (Finset.sum_nonneg fun i _ => hk _) (Nat.cast_nonneg _)
  refine (I.lem9_iterate ht f g hf hg hfg u v).trans (exp_le_exp.mpr ?_)
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  exact sub_le_sub (mul_le_mul_of_nonneg_right
    (by simpa using psi_plus_iterate (t+1) u hu (by simpa using hku)) (hpos f hf))
    (mul_le_mul_of_nonneg_right (by simpa using psi_minus_iterate (t+1) v hv) (hpos g hg))

omit [IsProbabilityMeasure P] in
/-- The last draw contributes no innovation for the constant evidence test. -/
theorem post_one (I : Run F N T Ω P) (t : ℕ) (ω : Ω) :
    I.post t (fun _ => 1) ω = F.z (I.particles ω) t := by simp [post, empirical_const I.positiveN]

omit [IsProbabilityMeasure P] in
theorem z_eq_post (I : Run F N T Ω P) (t : ℕ) (ω : Ω) :
    F.z (I.particles ω) (t+1) = I.post t (F.G t) ω := rfl

theorem gamma_G (F : Flow S) (t : ℕ) :
    F.gamma t (F.G t) = F.gamma (t+1) (fun _ => 1) := by
  change F.gamma t (F.G t) = F.gamma t (fun x => F.G t x * (F.K t x).mean (fun _ => 1))
  simp

theorem evidence_hoeff (I : Run F N T Ω P) {t : ℕ} (ht : t < T) (s : ℝ) :
    (∫ ω, exp (s*(F.z (I.particles ω) (t+1) - F.gamma (t+1) (fun _ => 1))) ∂P) ≤
      exp ((t+1 : ℝ)*s^2/(8*N)) := by
  simpa only [← gamma_G, I.z_eq_post, post] using I.lem8 (t := t) ht.le (F.G t)
    (l := 0) (u := 1) le_rfl zero_le_one (by norm_num) (fun a => ⟨(F.G_mem t a).1.le,(F.G_mem t a).2⟩) s

theorem evidence_exp_plus (I : Run F N T Ω P) {t : ℕ} (ht : t < T) {u : ℝ} (hu : 0 ≤ u)
    (hku : (t+1 : ℝ)*u < 2) :
    (∫ ω, exp (N*u*F.z (I.particles ω) (t+1)) ∂P) ≤
      exp (N*(u/(1-(t+1 : ℝ)*u/2)*F.gamma (t+1) (fun _ => 1))) := by
  have h := I.lem9 ht.le (F.G t) (fun _ => 0) (fun a => (F.G_mem t a).1.le)
    (fun _ => le_rfl) (fun a => by simpa using (F.G_mem t a).2) hu (le_refl 0) hku
  simpa only [zero_mul, sub_zero, zero_div, mul_zero, gamma_G, I.z_eq_post, mul_assoc] using h

theorem evidence_exp_minus (I : Run F N T Ω P) {t : ℕ} (ht : t < T) {v : ℝ} (hv : 0 ≤ v) :
    (∫ ω, exp (-(N : ℝ)*v*F.z (I.particles ω) (t+1)) ∂P) ≤
      exp (-(N : ℝ)*(v/(1+(t+1 : ℝ)*v)*F.gamma (t+1) (fun _ => 1))) := by
  have h := I.lem9 ht.le (fun _ => 0) (F.G t) (fun _ => le_rfl) (fun a => (F.G_mem t a).1.le)
    (fun a => by simpa using (F.G_mem t a).2) (le_refl 0) hv (by norm_num)
  simpa only [zero_mul, zero_sub, zero_div, mul_zero, gamma_G, I.z_eq_post, mul_assoc, neg_mul,
    mul_neg] using h

end Flow.Run

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem U_memLp (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    MemLp (fun ω => F.U (I.particles ω) t g) 2 P := by
  apply (memLp_two_iff_integrable_sq (((I.lem6_measurable ht g).2.2.mono
    (I.filtration.le _) le_rfl).aestronglyMeasurable)).mpr
  simpa only [I.increment_history] using I.integrable_history (by omega : t+1 ≤ T+1)
    (fun h => (I.increment t g h)^2)

theorem lem6_orthogonal (I : Run F N T Ω P) {r t : ℕ} (hrt : r < t) (ht : t ≤ T)
    (f : S r → ℝ) (g : S t → ℝ) :
    (∫ ω, F.U (I.particles ω) r f * F.U (I.particles ω) t g ∂P) = 0 := by
  let X := fun ω => F.U (I.particles ω) r f
  let Y := fun ω => F.U (I.particles ω) t g
  have hx : StronglyMeasurable[I.filtration t] X :=
    ((I.lem6_measurable (hrt.le.trans ht) f).2.2.mono
      (I.filtration.mono (show r+1 ≤ t by omega)) le_rfl).stronglyMeasurable
  have hi := I.U_memLp ht g
  have h := condExp_mul_of_stronglyMeasurable_left hx
    ((I.U_memLp (hrt.le.trans ht) f).integrable_mul hi)
    (hi.integrable (by norm_num))
  change (∫ ω, (X*Y) ω ∂P) = _
  rw [← integral_condExp (I.filtration.le t)]
  have hh : P[X*Y | I.filtration t] =ᵐ[P] fun _ => 0 := by
    filter_upwards [h, I.lem6_condMean ht g] with ω hω hy
    simpa only [hω, Pi.mul_apply, hy, mul_zero, Y]
  rw [integral_congr_ae hh]
  simp

/-- Conditional second-moment recursion in the uncentred coordinates. -/
theorem second_rec (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f : S t → ℝ)
    (hf : ∀ a, f a ∈ Icc 0 1) :
    (∫ ω, I.post t f ω ^ 2 ∂P) ≤
      (1-1/(N : ℝ)) * (∫ ω, I.pre t f ω ^ 2 ∂P) + F.gamma t f / N := by
  let upper (h : Past S N t) :=
    let m := F.pastZ t h * (F.proposal I.positiveN t h).mean f
    (1-1/(N : ℝ))*m^2 + (1/(N : ℝ))*m
  let cost (h : Past S N (t+1)) := (F.pastZ t h.1 * empirical h.2 f)^2
  have bnd := I.step_le ht cost upper (by
    intro ω
    let h := history (I.particles ω) t
    let p := F.proposal I.positiveN t h
    let z := F.pastZ t h
    have hz : z ∈ Ioc 0 1 := by simpa [z,h,pastZ_history] using F.z_mem I.positiveN (I.particles ω) t
    have hm := p.mean_mem hf
    have hs := (p.iid N).mean_centered_sq (fun x => empirical x f)
    simp only [Law.mean_empirical _ I.positiveN, Law.empirical_variance _ I.positiveN] at hs
    have hsq : p.mean (fun a => f a ^ 2) ≤ p.mean f :=
      p.mean_mono fun a => by have := hf a; nlinarith [this.1, this.2, mul_nonneg this.1 (sub_nonneg.mpr this.2)]
    have hsq' : z^2*p.mean (fun a => f a^2) ≤ z*p.mean f :=
      (mul_le_mul_of_nonneg_left hsq (sq_nonneg _)).trans
        (mul_le_mul_of_nonneg_right (by nlinarith [mul_nonneg hz.1.le (sub_nonneg.mpr hz.2)] : z^2 ≤ z) hm.1)
    have hn : (0 : ℝ) < N := by exact_mod_cast I.positiveN
    change (p.iid N).mean (fun x => (z*empirical x f)^2) ≤
      (1-1/(N : ℝ))*(z*p.mean f)^2 + 1/(N : ℝ)*(z*p.mean f)
    simp_rw [mul_pow, Law.mean_mul_left]
    field_simp at hs ⊢
    nlinarith [congrArg (fun a : ℝ => z^2*a) hs])
  change (∫ ω, (F.pastZ t (history (I.particles ω) t)*empirical (I.particles ω t) f)^2 ∂P) ≤ _ at bnd
  simp only [pastZ_history, upper, proposal_mean] at bnd
  change (∫ ω, I.post t f ω ^ 2 ∂P) ≤
    ∫ ω, (1-1/(N:ℝ))*I.pre t f ω^2 + (1/(N:ℝ))*I.pre t f ω ∂P at bnd
  rw [integral_add ((I.pre_integrable ht f (fun m => m^2)).const_mul _)
    ((I.pre_integrable ht f (fun m => m)).const_mul _), integral_const_mul, integral_const_mul, I.pre_mean ht] at bnd
  exact bnd.trans_eq (by ring)

theorem second_bound (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (f : S t → ℝ)
    (hf : ∀ a, f a ∈ Icc 0 1) :
    (∫ ω, I.post t f ω ^ 2 ∂P) ≤
      (1-1/(N : ℝ))^(t+1) * (F.gamma t f)^2 +
        (1-(1-1/(N : ℝ))^(t+1))*F.gamma t f := by
  have hn : 1 ≤ (N : ℝ) := by exact_mod_cast I.positiveN
  have hr : 0 ≤ 1-1/(N : ℝ) := sub_nonneg.mpr (one_div_le_one_div_of_le zero_lt_one hn |>.trans_eq (by norm_num))
  refine (I.second_rec ht f hf).trans ?_
  cases t with
  | zero => simp [pre_zero]; ring_nf; rfl
  | succ t =>
    simp_rw [pre_succ]
    have ih := I.second_bound (t := t) (by omega) (F.step t f)
      (Q_bounds _ _ (fun a => ⟨(F.G_mem _ a).1.le,(F.G_mem _ a).2⟩) le_rfl zero_le_one hf)
    refine (add_le_add_left (mul_le_mul_of_nonneg_left ih hr) _).trans_eq ?_
    rw [pow_succ (1-1/(N : ℝ)) (t+1)]
    simp only [gamma]
    ring
termination_by t

end Flow.Run

def V (M : ℝ) (T N : ℕ) := (M-1)*(1-(1-1/(N : ℝ))^T)

theorem V_le (M : ℝ) (hM : 1 ≤ M) (T N : ℕ) (hN : 0 < N) :
    V M T N ≤ (M-1)*min 1 ((T : ℝ)/N) := by
  have hn : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hd : 1/(N : ℝ) ≤ 1 := (div_le_iff₀ (by positivity)).mpr (by linarith)
  have h0 : 0 ≤ 1-1/(N : ℝ) := sub_nonneg.mpr hd
  apply mul_le_mul_of_nonneg_left _ (sub_nonneg.mpr hM)
  apply le_min (by linarith only [pow_nonneg h0 T])
  induction T with
  | zero => simp
  | succ t ih =>
    have hp := pow_le_one₀ h0 (by linarith only [show 0 ≤ 1/(N : ℝ) by positivity]) (n := t)
    rw [pow_succ]
    push_cast
    rw [add_div]
    nlinarith [mul_le_mul_of_nonneg_right hp (show 0 ≤ 1/(N : ℝ) by positivity)]

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem part2_variance (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) :
    variance (fun ω => A.W (I.particles ω)) P ≤ V F.M T N := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show T ≠ 0 by have := D.horizon_pos; omega)
  let X := I.post t (A.flow.G t)
  have hX : (∫ ω, X ω ∂P) = F.c := by
    change (∫ ω, A.flow.z _ t * empirical _ _ ∂P) = _
    rw [I.weighted_mean (Nat.le_succ t), Flow.Run.gamma_G, A.gamma_one]
  have h2 := I.second_bound (Nat.le_succ t) (A.flow.G t)
    (fun a => ⟨(A.flow.G_mem t a).1.le,(A.flow.G_mem t a).2⟩)
  rw [Flow.Run.gamma_G, A.gamma_one] at h2
  have hi : MemLp X 2 P := (memLp_two_iff_integrable_sq (I.post_integrable (Nat.le_succ t)
    (A.flow.G t) id).aestronglyMeasurable).mpr (I.post_integrable (Nat.le_succ t) _ (fun a => a^2))
  change variance (fun ω => F.M * X ω) P ≤ _
  rw [variance_const_mul, variance_eq_sub hi, hX]
  have hm : F.M ≠ 0 := (lt_of_lt_of_le zero_lt_one F.one_le_M).ne'
  calc _ ≤ F.M^2*((1-1/(N : ℝ))^(t+1)*F.c^2+
          (1-(1-1/(N : ℝ))^(t+1))*F.c - F.c^2) :=
          mul_le_mul_of_nonneg_left (sub_le_sub_right h2 _) (sq_nonneg _)
       _ = _ := by unfold V Model.c; field_simp; ring

end Dynamics

/-- Apply exponential Markov at a fixed positive tilt. -/
theorem exp_markov {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (X : Ω → ℝ) (v s B : ℝ) (hs : 0 ≤ s) (hi : Integrable (fun ω => exp (s*X ω)) P)
    (hm : (∫ ω, exp (s*X ω) ∂P) ≤ exp B) :
    P.real {ω | v ≤ X ω} ≤ exp (-s*v+B) := by
  rw [exp_add]
  exact (measure_ge_le_exp_mul_mgf v hs hi).trans (mul_le_mul_of_nonneg_left hm (exp_pos _).le)

theorem gaussian_tail {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (X : Ω → ℝ) {k n v : ℝ} (hk : 0 < k) (hn : 0 < n) (hv : 0 ≤ v)
    (hi : ∀ s, Integrable (fun ω => exp (s*X ω)) P)
    (hm : ∀ s, (∫ ω, exp (s*X ω) ∂P) ≤ exp (k*s^2/(8*n))) :
    P.real {ω | v ≤ X ω} ≤ exp (-2*n*v^2/k) := by
  let s := 4*n*v/k
  refine (exp_markov P X v s _ (by dsimp [s]; positivity) (hi s) (hm s)).trans_eq ?_
  congr 1
  dsimp [s]
  field_simp
  <;> ring

theorem upper_evidence_tail {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (Z : Ω → ℝ) {n t c δ : ℝ} (hn : 0 < n) (ht : 0 < t) (hc : 0 < c) (hδ : 0 < δ)
    (hi : ∀ s, Integrable (fun ω => exp (s*Z ω)) P)
    (hm : ∀ u : ℝ, 0 ≤ u → t*u < 2 → (∫ ω, exp (n*u*Z ω) ∂P) ≤ exp (n*c*u/(1-t*u/2))) :
    P.real {ω | c*(1+δ) ≤ Z ω} ≤ exp (-(2*n*c/t)*(sqrt (1+δ)-1)^2) := by
  let b := sqrt (1+δ)
  have hb2 : b^2 = 1+δ := Real.sq_sqrt (by linarith)
  have hb : 1 < b := by have := Real.sqrt_nonneg (1+δ); dsimp [b] at *; nlinarith
  let u := (2/t)*(1-1/b)
  have hb0 : 0 < b := by linarith
  have hh : 0 < 1-1/b := sub_pos.mpr ((div_lt_iff₀ hb0).mpr (by linarith))
  have hu : 0 ≤ u := (mul_pos (by positivity) hh).le
  have htu : t*u = 2*(1-1/b) := by dsimp [u]; field_simp
  have hd : t*u < 2 := by
    rw [htu]
    have hpos : 0 < 1/b := one_div_pos.mpr hb0
    linarith
  refine (exp_markov P Z _ (n*u) _ (mul_nonneg hn.le hu) (hi _) (hm u hu hd)).trans_eq ?_
  congr 1
  change -(n*u)*(c*(1+δ))+n*c*u/(1-t*u/2) = -(2*n*c/t)*(b-1)^2
  rw [← hb2, htu]
  dsimp [u]
  field_simp
  <;> ring

theorem lower_evidence_tail {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (Z : Ω → ℝ) {n t c a : ℝ} (hn : 0 < n) (ht : 0 < t) (hc : 0 < c) (ha : a ∈ Ioo 0 1)
    (hi : ∀ s, Integrable (fun ω => exp (s*Z ω)) P)
    (hm : ∀ v : ℝ, 0 ≤ v → (∫ ω, exp (-(n*v)*Z ω) ∂P) ≤ exp (-(n*c*v)/(1+t*v))) :
    P.real {ω | Z ω ≤ c*a} ≤ exp (-(n*c/t)*(1-sqrt a)^2) := by
  let b := sqrt a
  have hb : 0 < b := Real.sqrt_pos.mpr ha.1
  have hb2 : b^2 = a := Real.sq_sqrt ha.1.le
  have hb1 : b < 1 := by nlinarith [ha.2]
  let v := (1/b-1)/t
  have hv : 0 ≤ v := div_nonneg (sub_nonneg.mpr ((le_div_iff₀ hb).mpr (by linarith))) ht.le
  have h := exp_markov P (fun ω => -Z ω) (-(c*a)) (n*v) _ (mul_nonneg hn.le hv)
    (by simpa only [mul_neg, neg_mul] using hi (-(n*v)))
    (by simpa only [mul_neg, neg_mul] using hm v hv)
  simp only [neg_le_neg_iff] at h
  refine h.trans_eq ?_
  congr 1
  change -(n*v)*(-(c*a)) + _ = -(n*c/t)*(1-b)^2
  rw [← hb2]
  change -(n*v)*(-(c*b^2)) + -(n*c*v)/(1+t*v) = -(n*c/t)*(1-b)^2
  have he : 1+t*v = 1/b := by dsimp [v]; field_simp; ring
  rw [he]
  dsimp [v]
  field_simp
  <;> ring

/-- Exponential moments of rescaled evidence. The sample-size parameter is real so that
the same Chernoff calculation applies to a single island and an island mean. -/
structure EvidenceMoments {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (Z : Ω → ℝ) (n t c : ℝ) : Prop where
  measurable : AEMeasurable Z P
  bounded : ∀ ω, Z ω ∈ Ioc 0 1
  gaussian : ∀ s, (∫ ω, exp (s*(Z ω-c)) ∂P) ≤ exp (t*s^2/(8*n))
  plus : ∀ u : ℝ, 0 ≤ u → t*u < 2 →
    (∫ ω, exp (n*u*Z ω) ∂P) ≤ exp (n*c*u/(1-t*u/2))
  minus : ∀ v : ℝ, 0 ≤ v → (∫ ω, exp (-(n*v)*Z ω) ∂P) ≤ exp (-(n*c*v)/(1+t*v))

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem evidenceMoments (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) :
    EvidenceMoments P (fun ω => A.flow.z (I.particles ω) T) N T F.c := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show T ≠ 0 by have := D.horizon_pos; omega)
  have ht : t < t+1 := Nat.lt_succ_self _
  refine ⟨((I.lem6_measurable (le_refl (t+1)) (fun _ => 1)).1.mono
    (I.filtration.le _) le_rfl).aemeasurable, fun ω => A.flow.z_mem I.positiveN _ _, ?_, ?_, ?_⟩
  · intro s
    simpa only [Nat.cast_succ, A.gamma_one] using I.evidence_hoeff ht s
  · intro u hu hku
    have h := I.evidence_exp_plus ht hu (by simpa using hku)
    rw [A.gamma_one] at h
    convert h using 1
    push_cast
    congr 1
    ring
  · intro v hv
    have h := I.evidence_exp_minus ht hv
    rw [A.gamma_one] at h
    convert h using 1 <;> push_cast <;> simp only [neg_mul] <;> congr 1 <;> ring

end Dynamics

namespace EvidenceMoments
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {Z : Ω → ℝ} {n t c : ℝ}

theorem integrable_exp (H : EvidenceMoments P Z n t c) (s : ℝ) :
    Integrable (fun ω => exp (s*Z ω)) P := by
  apply Integrable.of_mem_Icc 0 (exp |s|) (Real.continuous_exp.measurable.comp_aemeasurable
    (H.measurable.const_mul s)) (ae_of_all P fun ω => ⟨(exp_pos _).le, exp_le_exp.mpr ?_⟩)
  calc s*Z ω ≤ |s| *Z ω := mul_le_mul_of_nonneg_right (le_abs_self _) (H.bounded _).1.le
       _ ≤ |s| *1 := mul_le_mul_of_nonneg_left (H.bounded _).2 (abs_nonneg _)
       _ = _ := mul_one _

theorem gaussian_one (H : EvidenceMoments P Z n t c) (hn : 0 < n) (ht : 0 < t)
    {v : ℝ} (hv : 0 ≤ v) :
    P.real {ω | v ≤ Z ω-c} ≤ exp (-2*n*v^2/t) ∧
    P.real {ω | Z ω-c ≤ -v} ≤ exp (-2*n*v^2/t) := by
  have hi (s : ℝ) : Integrable (fun ω => exp (s*(Z ω-c))) P := by
    simpa only [mul_sub, exp_sub] using (H.integrable_exp s).div_const (exp (s*c))
  refine ⟨gaussian_tail P _ ht hn hv hi H.gaussian, ?_⟩
  have hh := gaussian_tail P (fun ω => -(Z ω-c)) ht hn hv
    (fun s => by simpa only [mul_neg, neg_mul] using hi (-s))
    (fun s => by simpa only [mul_neg, neg_mul, neg_sq] using H.gaussian (-s))
  simpa only [le_neg] using hh

theorem part2 (H : EvidenceMoments P Z n t c) (hn : 0 < n) (ht : 0 < t) (hc : 0 < c)
    {v δ a : ℝ} (hv : 0 < v) (hδ : 0 < δ) (ha : a ∈ Ioo 0 1) :
    P.real {ω | v/c ≤ |Z ω/c-1|} ≤ 2*exp (-2*n*v^2/t) ∧
    P.real {ω | 1+δ ≤ Z ω/c} ≤ exp (-(2*n*c/t)*(sqrt (1+δ)-1)^2) ∧
    P.real {ω | Z ω/c ≤ a} ≤ exp (-(n*c/t)*(1-sqrt a)^2) := by
  obtain ⟨h₁,h₂⟩ := H.gaussian_one hn ht hv.le
  refine ⟨?_, ?_, ?_⟩
  · have hs : {ω | v/c ≤ |Z ω/c-1|} ⊆ {ω | v ≤ Z ω-c} ∪ {ω | Z ω-c ≤ -v} := by
      intro ω hω
      change v/c ≤ |Z ω/c-1| at hω
      rw [show Z ω/c-1 = (Z ω-c)/c by field_simp, abs_div, abs_of_pos hc,
        div_le_div_iff_of_pos_right hc, le_abs] at hω
      rcases hω with h | h
      · exact Or.inl h
      · exact Or.inr (show Z ω-c ≤ -v by linarith)
    exact (measureReal_mono hs).trans ((measureReal_union_le _ _).trans (by linarith))
  · have h := upper_evidence_tail P Z hn ht hc hδ H.integrable_exp H.plus
    exact (measureReal_mono (fun ω (hω : 1+δ ≤ Z ω/c) =>
      (show c*(1+δ) ≤ Z ω by simpa [mul_comm] using (le_div_iff₀ hc).mp hω))).trans h
  · exact (measureReal_mono (fun ω (hω : Z ω/c ≤ a) =>
      (show Z ω ≤ c*a by simpa [mul_comm] using (div_le_iff₀ hc).mp hω))).trans
      (lower_evidence_tail P Z hn ht hc ha H.integrable_exp H.minus)

end EvidenceMoments

/-- An independent mean inherits all three moment bounds, with effective count R n. -/
theorem EvidenceMoments.pool {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {R : ℕ} (hR : 0 < R) {Z : Fin R → Ω → ℝ} {n t c : ℝ}
    (H : ∀ i, EvidenceMoments P (Z i) n t c) (hind : iIndepFun Z P) :
    EvidenceMoments P (fun ω => empirical (fun i => Z i ω) id) (R*n) t c := by
  have hr : (0 : ℝ) < R := by exact_mod_cast hR
  have factor (s b B : ℝ) (h : ∀ i, (∫ ω, exp (s*(Z i ω-b)) ∂P) ≤ exp B) :
      (∫ ω, exp ((R*s)*(empirical (fun i => Z i ω) id-b)) ∂P) ≤ exp (R*B) := by
    have he (ω : Ω) : exp ((R*s)*(empirical (fun i => Z i ω) id-b)) =
        ∏ i, exp (s*(Z i ω-b)) := by
      rw [← exp_sum, ← Finset.mul_sum, Finset.sum_sub_distrib]
      congr 1
      simp [empirical, nsmul_eq_mul]
      <;> field_simp <;> ring
    simp_rw [he]
    rw [hind.integral_fun_prod_comp (fun i => (H i).measurable)
      (f := fun (_ : Fin R) x => exp (s*(x-b))) (fun _ => by fun_prop), Real.exp_nat_mul]
    simpa using Finset.prod_le_prod₀ (s := Finset.univ)
      (fun i _ => integral_nonneg fun _ => (exp_pos _).le) (fun i _ => h i)
  constructor
  · simp only [empirical, id_eq]
    exact (Finset.aemeasurable_fun_sum _ (fun i _ => (H i).measurable)).div_const _
  · intro ω
    letI : NeZero R := ⟨hR.ne'⟩
    exact ⟨div_pos (Finset.sum_pos (fun i _ => (H i).bounded ω |>.1) Finset.univ_nonempty) hr, by
      simp only [empirical, id_eq]
      apply (div_le_iff₀ hr).mpr
      simpa using Finset.sum_le_sum (s := Finset.univ) (fun i _ => (H i).bounded ω |>.2)⟩
  · intro s
    have hh := factor (s/R) c _ (fun i => (H i).gaussian (s/R))
    convert hh using 1
    · congr 1
      funext ω
      congr 2
      field_simp
    · congr 1
      field_simp
      <;> ring
  · intro u hu htu
    have hh := factor (n*u) 0 _ (fun i => by simpa using (H i).plus u hu htu)
    simpa only [sub_zero, mul_assoc, mul_div_assoc] using hh
  · intro v hv
    have hh := factor (-(n*v)) 0 _ (fun i => by simpa using (H i).minus v hv)
    simp only [sub_zero, mul_assoc, mul_neg, neg_mul] at hh ⊢
    convert hh using 1
    congr 1
    ring

/-- Layer-cake bound for a squared error whose two-sided tail is at most
twice a Gaussian tail. Substitution of the square root of the layer height
avoids an improper integral with a polynomial factor. -/
theorem layer_cake_sq {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (D : Ω → ℝ) (hi : Integrable (fun ω => D ω^2) P) {a : ℝ} (ha : 0 < a)
    (tail : ∀ s : ℝ, 0 < s → P.real {ω | s < |D ω|} ≤ 2*exp (-a*s^2)) :
    (∫ ω, D ω^2 ∂P) ≤ 2/a := by
  rw [hi.integral_eq_integral_meas_lt (ae_of_all _ fun ω => sq_nonneg _)]
  calc _ ≤ ∫ x : ℝ in Ioi 0, 2*exp (-a*x) := by
         apply integral_mono_of_nonneg (ae_of_all _ fun _ => measureReal_nonneg)
           ((integrableOn_exp_mul_Ioi (neg_lt_zero.mpr ha) 0).const_mul 2)
         filter_upwards [ae_restrict_mem (μ := (volume : Measure ℝ)) measurableSet_Ioi] with x hx
         have hx' : 0 < x := hx
         have h := tail (sqrt x) (sqrt_pos.mpr hx')
         rw [sq_sqrt hx'.le] at h
         refine (measureReal_mono ?_).trans h
         intro ω hω
         change x < D ω^2 at hω
         change sqrt x < |D ω|
         nlinarith [sq_abs (D ω), abs_nonneg (D ω), sq_sqrt hx'.le, sqrt_nonneg x]
       _ = _ := by rw [integral_const_mul, integral_exp_mul_Ioi (neg_lt_zero.mpr ha)]; simp; ring

def E₂ (M : ℝ) (T N : ℕ) := min (M^2*(T+1)/N) (8*(T+1)*M/N)

theorem bias_rate (M : ℝ) (hM : 1 ≤ M) (T N : ℕ) (hN : 0 < N) :
    min ((1/2)*sqrt (V M T N)) (sqrt (V M T N * E₂ M T N)) ≤ 3*(T+1)*M/N := by
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hM0 : 0 ≤ M := by linarith
  have ht : (0 : ℝ) ≤ T := Nat.cast_nonneg _
  have hV := (V_le M hM T N hN).trans (mul_le_mul_of_nonneg_left (min_le_right _ _) (by linarith))
  have hE : 0 ≤ E₂ M T N := le_min (by positivity) (by positivity)
  have hp := mul_le_mul hV (min_le_right _ _ : E₂ M T N ≤ 8*(T+1)*M/N) hE (by positivity)
  refine (min_le_right _ _).trans ((Real.sqrt_le_iff).mpr ⟨by positivity, hp.trans ?_⟩)
  field_simp
  nlinarith [sq_nonneg ((T : ℝ)*M), mul_nonneg ht (sq_nonneg M),
    mul_nonneg ht hM0, mul_nonneg (sq_nonneg (T : ℝ)) hM0]

theorem empirical_sub {A : Type*} {N : ℕ} (X : Fin N → A) (f g : A → ℝ) :
    empirical X (fun a => f a - g a) = empirical X f - empirical X g := by
  simp [empirical, Finset.sum_sub_distrib, sub_div]

/-- The scalar inequality used with the joint MGF to bound a ratio. -/
theorem inclusion_exponent {p s k : ℝ} (hp : p ∈ Icc 0 1) (hs : 0 < s)
    (ha : p+s < 1) (hk : 0 < k) :
    let a := p+s
    let L := s/(2*k)
    let u := L*(1-a)
    let v := L*a
    u*p/(1-k*u/2) - v*(1-p)/(1+k*v) ≤ -s^2/(4*k) := by
  let a := p+s
  let L := s/(2*k)
  let u := L*(1-a)
  let v := L*a
  have ha0 : 0 ≤ a := by dsimp [a]; linarith [hp.1]
  have ha1 : a ≤ 1 := ha.le
  have hL : 0 ≤ L := by dsimp [L]; positivity
  have hu : 0 ≤ u := mul_nonneg hL (sub_nonneg.mpr ha1)
  have hv : 0 ≤ v := mul_nonneg hL ha0
  have hku : k*u = s*(1-a)/2 := by dsimp [u,L]; field_simp
  have hku1 : k*u ≤ 1 := by rw [hku]; nlinarith [mul_nonneg hs.le ha0, hp.1]
  have hd : 0 < 1-k*u/2 := by linarith
  have hd' : 0 < 1+k*v := by positivity
  have h₁ : 1/(1-k*u/2) ≤ 1+k*u := by
    apply (div_le_iff₀ hd).mpr
    nlinarith [mul_nonneg (mul_nonneg hk.le hu) (sub_nonneg.mpr hku1)]
  have h₂ : 1-k*v ≤ 1/(1+k*v) := by
    apply (le_div_iff₀ hd').mpr
    nlinarith [sq_nonneg (k*v)]
  have hpu := mul_le_mul_of_nonneg_left h₁ (mul_nonneg hu hp.1)
  have hpv := mul_le_mul_of_nonneg_left h₂ (mul_nonneg hv (sub_nonneg.mpr hp.2))
  have hκ : p*(1-a)^2 + (1-p)*a^2 ≤ 1 := by
    have h₁ : (1-a)^2 ≤ 1 := by nlinarith [mul_nonneg ha0 (sub_nonneg.mpr ha1)]
    have h₂ : a^2 ≤ 1 := by nlinarith [mul_nonneg ha0 (sub_nonneg.mpr ha1)]
    linarith [mul_le_mul_of_nonneg_left h₁ hp.1, mul_le_mul_of_nonneg_left h₂ (sub_nonneg.mpr hp.2)]
  change u*p/(1-k*u/2) - v*(1-p)/(1+k*v) ≤ _
  calc _ ≤ u*p*(1+k*u)-v*(1-p)*(1-k*v) := by
             convert sub_le_sub hpu hpv using 1 <;> ring
       _ = -L*s + k*L^2*(p*(1-a)^2+(1-p)*a^2) := by dsimp [u,v,a]; ring
       _ ≤ -L*s+k*L^2*1 := add_le_add_right (mul_le_mul_of_nonneg_left hκ (by positivity : 0 ≤ k*L^2)) _
       _ = _ := by dsimp [L]; field_simp; ring

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

def target (A : Dynamics E Pterm F D) (h : E ⊕ Pterm → ℝ) := A.μT.mean (fun b => h (.inr b))

theorem lem10_H_upper (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : E ⊕ Pterm → ℝ)
    (hh : ∀ x, h x ∈ Icc 0 1) {s : ℝ} (hs : 0 < s) :
    P.real {ω | A.target h+s < empirical (I.particles ω T) h} ≤ exp (-2*N*(F.c*s)^2/(T+1)) := by
  let a := A.target h+s
  have hp : A.target h ∈ Icc 0 1 := A.μT.mean_mem fun b => hh (.inr b)
  by_cases ha : a < 1
  · let f := fun x => h x-a
    have h₀ : 0 ≤ a := by dsimp [a]; linarith [hp.1]
    have hf (x) : f x ∈ Icc (-a) (1-a) := ⟨by dsimp [f]; linarith [(hh x).1],
      sub_le_sub_right (hh x).2 a⟩
    have hΓ : A.flow.gamma T f = -(F.c*s) := by
      rw [A.lem5_terminal]
      simp [f, Law.mean_sub, Law.mean_const, a, target]
      <;> ring
    have hn : (0 : ℝ) < N := by exact_mod_cast I.positiveN
    have hg := gaussian_tail P (fun ω => I.post T f ω-A.flow.gamma T f)
      (k := T+1) (by positivity) hn (mul_nonneg F.c_mem.1.le hs.le)
      (fun r => I.post_integrable le_rfl f (fun y => exp (r*(y-A.flow.gamma T f))))
      (fun r => I.lem8 le_rfl f (neg_nonpos.mpr h₀) (sub_nonneg.mpr ha.le) (by linarith) hf r)
    apply (measureReal_mono ?_).trans hg
    intro ω hω
    change a < empirical _ h at hω
    have hp' : 0 ≤ empirical (I.particles ω T) f := by
      simpa [f, empirical_sub, empirical_const I.positiveN] using sub_nonneg.mpr hω.le
    change F.c*s ≤ A.flow.z _ T * empirical _ f - A.flow.gamma T f
    rw [hΓ]
    linarith [mul_nonneg (A.flow.z_mem I.positiveN (I.particles ω) T).1.le hp']
  · have he : {ω | A.target h+s < empirical (I.particles ω T) h} = ∅ := by
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro ω hω
      exact ha (lt_of_lt_of_le hω (empirical_mem I.positiveN _ hh).2)
    rw [he, measureReal_empty]
    exact (exp_pos _).le

theorem lem10_B_upper (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : E ⊕ Pterm → ℝ)
    (hh : ∀ x, h x ∈ Icc 0 1) {s : ℝ} (hs : 0 < s) :
    P.real {ω | A.target h+s < empirical (I.particles ω T) h} ≤ exp (-(N*F.c)*s^2/(4*(T+1))) := by
  let p := A.target h
  let a := p+s
  let k : ℝ := T+1
  have hk : 0 < k := by dsimp [k]; positivity
  let L := s/(2*k)
  let u := L*(1-a)
  let v := L*a
  let g := fun x => 1-h x
  have hp : p ∈ Icc 0 1 := A.μT.mean_mem fun b => hh (.inr b)
  by_cases ha : a < 1
  · have ha0 : 0 ≤ a := by dsimp [a]; linarith [hp.1]
    have hl : 0 < L := by dsimp [L]; positivity
    have hu := mul_nonneg hl.le (sub_nonneg.mpr ha.le)
    have hv := mul_nonneg hl.le ha0
    have hku : k*u < 2 := by
      have he : k*u = s*(1-a)/2 := by dsimp [u,L]; field_simp
      rw [he]
      dsimp [a] at ha
      nlinarith [mul_nonneg hs.le ha0, hp.1]
    have hm := I.lem9 le_rfl h g (fun x => (hh x).1) (fun x => sub_nonneg.mpr (hh x).2)
      (fun x => by dsimp [g]; linarith) hu hv hku
    have hΓ : A.flow.gamma T g = F.c*(1-p) := by
      simp [g, A.lem5_terminal, Law.mean_sub, p, target]
    rw [hΓ, A.lem5_terminal] at hm
    let Y := fun ω => exp (N*(u*I.post T h ω-v*I.post T g ω))
    have hi : Integrable Y P := by
      convert I.integrable_history (le_refl (T+1)) (fun past =>
        exp (N*(u*(A.flow.pastZ T past.1*empirical past.2 h) -
          v*(A.flow.pastZ T past.1*empirical past.2 g)))) using 1
      funext ω
      simp [Y, Flow.Run.post, Flow.history, Flow.pastZ_history]
    have hmark := mul_meas_ge_le_integral_of_nonneg (ae_of_all P (fun ω => (exp_pos _).le)) hi 1
    rw [one_mul] at hmark
    apply (measureReal_mono ?_).trans (hmark.trans (hm.trans (exp_le_exp.mpr ?_)))
    · intro ω hω
      change 1 ≤ exp _
      apply one_le_exp_iff.mpr
      apply mul_nonneg (Nat.cast_nonneg _)
      change 0 ≤ u*(A.flow.z _ T*empirical _ h) - v*(A.flow.z _ T*empirical _ g)
      rw [show empirical (I.particles ω T) g = 1-empirical (I.particles ω T) h by
        simp [g, empirical_sub, empirical_const I.positiveN]]
      have hsign := mul_nonneg (mul_nonneg hl.le (A.flow.z_mem I.positiveN (I.particles ω) T).1.le)
        (sub_nonneg.mpr (show a < empirical (I.particles ω T) h from hω).le)
      dsimp [u,v]
      linarith only [hsign]
    · have hb := mul_le_mul_of_nonneg_left (inclusion_exponent hp hs ha hk)
        (mul_nonneg (Nat.cast_nonneg N) F.c_mem.1.le)
      change (N : ℝ)*(u/(1-k*u/2)*(F.c*p)-v/(1+k*v)*(F.c*(1-p))) ≤ _
      convert hb using 1 <;> dsimp only [k,L,u,v,a] <;> ring
  · have he : {ω | A.target h+s < empirical (I.particles ω T) h} = ∅ := by
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro ω hω
      exact ha (lt_of_lt_of_le hω (empirical_mem I.positiveN _ hh).2)
    rw [he, measureReal_empty]
    exact (exp_pos _).le

end Dynamics

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem lem10 (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : E ⊕ Pterm → ℝ)
    (hh : ∀ x, h x ∈ Icc 0 1) {s : ℝ} (hs : 0 < s) :
    let bound := min (exp (-2*N*(F.c*s)^2/(T+1))) (exp (-(N*F.c)*s^2/(4*(T+1))))
    P.real {ω | A.target h+s < empirical (I.particles ω T) h} ≤ bound ∧
    P.real {ω | empirical (I.particles ω T) h < A.target h-s} ≤ bound := by
  let g := fun x => 1-h x
  have hg (x) : g x ∈ Icc 0 1 := ⟨sub_nonneg.mpr (hh x).2, by dsimp [g]; linarith [(hh x).1]⟩
  refine ⟨le_min (A.lem10_H_upper I h hh hs) (A.lem10_B_upper I h hh hs), ?_⟩
  have he : {ω | empirical (I.particles ω T) h < A.target h-s} =
      {ω | A.target g+s < empirical (I.particles ω T) g} := by
    ext ω
    simp only [Set.mem_ofPred_eq, g, target, Law.mean_sub, Law.mean_const,
      empirical_sub, empirical_const I.positiveN]
    constructor <;> intro hω <;> linarith
  rw [he]
  exact le_min (A.lem10_H_upper I g hg hs) (A.lem10_B_upper I g hg hs)

theorem mse (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : E ⊕ Pterm → ℝ)
    (hh : ∀ x, h x ∈ Icc 0 1) :
    (∫ ω, (empirical (I.particles ω T) h - A.target h)^2 ∂P) ≤ E₂ F.M T N := by
  let d := fun ω => empirical (I.particles ω T) h-A.target h
  have hi : Integrable (fun ω => d ω^2) P :=
    I.integrable_history (le_refl (T+1)) (fun hist => (empirical hist.2 h - A.target h)^2)
  have ht : (0 : ℝ) < T+1 := by positivity
  have hn : (0 : ℝ) < N := by exact_mod_cast I.positiveN
  have hc := F.c_mem.1
  have bounds (s : ℝ) (hs : 0 < s) :
      P.real {ω | s < |d ω|} ≤ 2*min (exp (-2*N*(F.c*s)^2/(T+1)))
          (exp (-(N*F.c)*s^2/(4*(T+1)))) := by
    obtain ⟨h₁,h₂⟩ := A.lem10 I h hh hs
    have union : {ω | s < |d ω|} ⊆ {ω | A.target h+s < empirical (I.particles ω T) h} ∪
        {ω | empirical (I.particles ω T) h < A.target h-s} := by
      intro ω hω
      change s < |d ω| at hω
      rcases lt_abs.mp hω with hω | hω
      · left
        change A.target h+s < empirical (I.particles ω T) h
        dsimp [d] at hω
        linarith
      · right
        change empirical (I.particles ω T) h < A.target h-s
        dsimp [d] at hω
        linarith
    exact (measureReal_mono union).trans ((measureReal_union_le _ _).trans (by linarith))
  have hM : 0 < F.M := lt_of_lt_of_le zero_lt_one F.one_le_M
  apply le_min
  · have hk : 0 < 2*N*F.c^2/(T+1) := by positivity
    have k := layer_cake_sq P d hi hk (fun s hs => (bounds s hs).trans (by
      refine (mul_le_mul_of_nonneg_left (min_le_left _ _) (by norm_num : (0:ℝ) ≤ 2)).trans_eq ?_
      congr 2
      ring))
    refine k.trans_eq ?_
    unfold Model.c
    field_simp
    <;> ring
  · have hk : 0 < N*F.c/(4*(T+1)) := by positivity
    have k := layer_cake_sq P d hi hk (fun s hs => (bounds s hs).trans (by
      refine (mul_le_mul_of_nonneg_left (min_le_right _ _) (by norm_num : (0:ℝ) ≤ 2)).trans_eq ?_
      congr 2
      ring))
    refine k.trans_eq ?_
    unfold Model.c
    field_simp
    <;> ring

end Dynamics

/-- Deterministic choice of confidence radius, including ties. -/
def epsilonStar (εH εB : ℝ) := if εB ≤ 1 ∧ εB ≤ εH then εB else εH

/-- Simultaneous confidence bound from the two one-sided estimates. There are two signs
for each member of the family (evidence plus terminal tests) on every island. -/
theorem part3 {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    {R p N T : ℕ} (hR : 0 < R) (hN : 0 < N) {M α : ℝ} (hM : 0 < M) (hα : α ∈ Ioo 0 1)
    (bad : Fin R × Fin (p+1) × Bool → ℝ → Set Ω)
    (meas : ∀ i s, MeasurableSet (bad i s))
    (hH : ∀ i s, 0 < s → P.real (bad i s) ≤ exp (-2*N*s^2/(M^2*(T+1))))
    (hB : ∀ i s, 0 < s → s ≤ 1 → P.real (bad i s) ≤ exp (-(N*s^2)/(4*(T+1)*M))) :
    let count : ℝ := 2*R*(p+1)
    let L := log (count/α)
    let εH := sqrt (L*M^2*(T+1)/(2*N))
    let εB := sqrt (L*4*(T+1)*M/N)
    1-α ≤ P.real (⋃ i, bad i (epsilonStar εH εB))ᶜ := by
  let count : ℝ := 2*R*(p+1)
  have hr : (1:ℝ) ≤ R := by exact_mod_cast hR
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hp : (0:ℝ) ≤ p := Nat.cast_nonneg _
  have hcount : 1 ≤ count := by dsimp [count]; nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ R) hp]
  have hc : 0 < count := by linarith
  let L := log (count/α)
  have hL : 0 < L := Real.log_pos ((lt_div_iff₀ hα.1).mpr (by linarith [hα.2]))
  let εH := sqrt (L*M^2*(T+1)/(2*N))
  let εB := sqrt (L*4*(T+1)*M/N)
  have hh : 0 < L*M^2*(T+1)/(2*N) := by positivity
  have hb : 0 < L*4*(T+1)*M/N := by positivity
  have he : exp (-L) = α/count := by rw [exp_neg, Real.exp_log (div_pos hc hα.1), inv_div]
  have each (i) : P.real (bad i (epsilonStar εH εB)) ≤ α/count := by
    by_cases choice : εB ≤ 1 ∧ εB ≤ εH
    · rw [epsilonStar, ite_eq_left choice, ← he]
      refine (hB i _ (sqrt_pos.mpr hb) choice.1).trans_eq ?_
      congr 1
      change -(N*εB^2)/(4*(T+1)*M) = -L
      rw [show εB^2 = _ from sq_sqrt hb.le]
      field_simp
      <;> ring
    · rw [epsilonStar, ite_eq_right choice, ← he]
      refine (hH i _ (sqrt_pos.mpr hh)).trans_eq ?_
      congr 1
      change -2*N*εH^2/(M^2*(T+1)) = -L
      rw [show εH^2 = _ from sq_sqrt hh.le]
      field_simp
      <;> ring
  change 1-α ≤ P.real (⋃ i, bad i (epsilonStar εH εB))ᶜ
  rw [probReal_compl_eq_one_sub (MeasurableSet.iUnion fun i => meas _ _)]
  apply sub_le_sub_left
  refine (measureReal_iUnion_fintype_le _).trans ((Finset.sum_le_sum (fun i _ => each i)).trans_eq ?_)
  simp [count, Fintype.card_prod, nsmul_eq_mul]
  <;> field_simp
  <;> ring

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem evidence_H (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) {s : ℝ} (hs : 0 < s) :
    let b := exp (-2*N*(F.c*s)^2/(T+1))
    P.real {ω | 1+s ≤ A.W (I.particles ω)} ≤ b ∧
    P.real {ω | A.W (I.particles ω) ≤ 1-s} ≤ b := by
  have hn : (0:ℝ) < N := by exact_mod_cast I.positiveN
  have ht : (0:ℝ) < T := by exact_mod_cast D.horizon_pos
  have hc := F.c_mem.1
  obtain ⟨h₁,h₂⟩ := (A.evidenceMoments I).gaussian_one hn ht (mul_nonneg hc.le hs.le)
  have hex : exp (-2*N*(F.c*s)^2/T) ≤ exp (-2*N*(F.c*s)^2/(T+1)) := by
    apply exp_le_exp.mpr
    apply (div_le_div_iff₀ ht (by positivity)).mpr
    nlinarith [mul_nonneg hn.le (sq_nonneg (F.c*s))]
  refine ⟨(measureReal_mono ?_).trans (h₁.trans hex), (measureReal_mono ?_).trans (h₂.trans hex)⟩
  · intro ω hω
    change 1+s ≤ A.W _ at hω
    rw [A.W_eq_div, le_div_iff₀ hc] at hω
    change F.c*s ≤ A.flow.z _ T-F.c
    linarith
  · intro ω hω
    change A.W _ ≤ 1-s at hω
    rw [A.W_eq_div, div_le_iff₀ hc] at hω
    change A.flow.z _ T-F.c ≤ -(F.c*s)
    linarith

theorem evidence_B (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) {s : ℝ}
    (hs : 0 < s) (hs1 : s ≤ 1) :
    let b := exp (-(N*F.c)*s^2/(4*(T+1)))
    P.real {ω | 1+s ≤ A.W (I.particles ω)} ≤ b ∧
    P.real {ω | A.W (I.particles ω) ≤ 1-s} ≤ b := by
  have hn : (0:ℝ) < N := by exact_mod_cast I.positiveN
  have ht : (0:ℝ) < T := by exact_mod_cast D.horizon_pos
  have hc := F.c_mem.1
  have hnc : 0 ≤ N*F.c := mul_nonneg hn.le hc.le
  have H := A.evidenceMoments I
  have hu := (H.part2 hn ht hc hs hs (show (1/2 : ℝ) ∈ Ioo 0 1 by constructor <;> norm_num)).2.1
  simp_rw [← A.W_eq_div] at hu
  refine ⟨hu.trans (exp_le_exp.mpr ?_), ?_⟩
  · let r := sqrt (1+s)
    have hr : 0 ≤ r := sqrt_nonneg _
    have hrr : r^2 = 1+s := sq_sqrt (by linarith)
    have hr1 : 1 ≤ r := by nlinarith
    have hr2 : r ≤ 3/2 := by nlinarith
    have hsq : s^2 ≤ 8*(r-1)^2 := by
      have eqs : s = (r-1)*(r+1) := by nlinarith
      rw [eqs, mul_pow]
      have hbound : (r+1)^2 ≤ 8 := by
        have hprod := mul_self_le_mul_self (by linarith : 0 ≤ r+1) (by linarith : r+1 ≤ 5/2)
        nlinarith
      exact (mul_le_mul_of_nonneg_left hbound (sq_nonneg _)).trans_eq (mul_comm _ _)
    change -(2*N*F.c/T)*(r-1)^2 ≤ _
    have hterm : (T : ℝ)*s^2 ≤ 8*(T+1)*(r-1)^2 := by
      nlinarith [mul_le_mul_of_nonneg_left hsq ht.le, sq_nonneg (r-1)]
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left hterm hnc]
  · rcases hs1.eq_or_lt with rfl | hslt
    · have he : {ω | A.W (I.particles ω) ≤ 1-1} = ∅ := by
        apply Set.eq_empty_iff_forall_notMem.mpr
        intro ω hω
        have h := (A.W_mem I.positiveN (I.particles ω)).1
        exact (not_le_of_gt h) (by simpa using hω)
      rw [he, measureReal_empty]
      exact (exp_pos _).le
    · have ha : 1-s ∈ Ioo 0 1 := ⟨by linarith,by linarith⟩
      have hl := (H.part2 hn ht hc hs hs ha).2.2
      simp_rw [← A.W_eq_div] at hl
      apply hl.trans (exp_le_exp.mpr ?_)
      let r := sqrt (1-s)
      have hr := sqrt_nonneg (1-s)
      have hrr : r^2 = 1-s := sq_sqrt ha.1.le
      have hr1 : r ≤ 1 := by dsimp [r] at *; nlinarith
      have hsq : s^2 ≤ 4*(1-r)^2 := by
        have eqs : s = (1-r)*(1+r) := by nlinarith
        rw [eqs,mul_pow]
        have hbound : (1+r)^2 ≤ 4 := by
          have hr0 : 0 ≤ r := hr
          have hprod := mul_self_le_mul_self (by linarith : 0 ≤ 1+r) (by linarith : 1+r ≤ 2)
          nlinarith
        exact (mul_le_mul_of_nonneg_left hbound (sq_nonneg _)).trans_eq (mul_comm _ _)
      have hterm : (T : ℝ)*s^2 ≤ 4*(T+1)*(1-r)^2 := by
        nlinarith [mul_le_mul_of_nonneg_left hsq ht.le, sq_nonneg (1-r)]
      change -(N*F.c/T)*(1-r)^2 ≤ _
      field_simp
      nlinarith [mul_le_mul_of_nonneg_left hterm hnc]

end Dynamics

theorem integral_cauchy_schwarz {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (X Y : Ω → ℝ) (hX : MemLp X 2 P) (hY : MemLp Y 2 P) :
    |∫ ω, X ω * Y ω ∂P| ≤ sqrt (∫ ω, X ω^2 ∂P) * sqrt (∫ ω, Y ω^2 ∂P) := by
  have h := integral_mul_norm_le_Lp_mul_Lq (μ := P) (f := X) (g := Y)
    Real.HolderConjugate.two_two (by simpa using hX) (by simpa using hY)
  refine abs_integral_le_integral_abs.trans ?_
  simpa only [abs_mul, Real.norm_eq_abs, Real.rpow_two, sq_abs, ← Real.sqrt_eq_rpow] using h

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem integrable_terminal (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    (h : E ⊕ Pterm → ℝ) (k : ℝ → ℝ → ℝ) :
    Integrable (fun ω => k (A.W (I.particles ω)) (empirical (I.particles ω T) h)) P := by
  convert I.integrable_history (le_refl (T+1)) (fun hist =>
    k (F.M*A.flow.pastZ T hist.1) (empirical hist.2 h)) using 1
  funext ω
  simp [Flow.history, Flow.pastZ_history, W]

theorem bias (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : E ⊕ Pterm → ℝ)
    (hh : ∀ x, h x ∈ Icc 0 1) :
    |(∫ ω, empirical (I.particles ω T) h ∂P) - A.target h| ≤
      min ((1/2)*sqrt (V F.M T N)) (sqrt (V F.M T N*E₂ F.M T N)) := by
  let W := fun ω => A.W (I.particles ω)
  let Y := fun ω => empirical (I.particles ω T) h
  have hW : (∫ ω, W ω ∂P) = 1 := A.part1 I
  have hWY : (∫ ω, W ω*Y ω ∂P) = A.target h := A.part1_weighted I h
  have hi (g : ℝ → ℝ → ℝ) : Integrable (fun ω => g (W ω) (Y ω)) P := A.integrable_terminal I h g
  have var : (∫ ω, (1-W ω)^2 ∂P) ≤ V F.M T N := by
    have hv := A.part2_variance I
    change variance W P ≤ _ at hv
    rw [variance_eq_integral (hi (fun w _ => w)).aemeasurable, hW] at hv
    simpa only [sub_sq_comm (1 : ℝ)] using hv
  have cs (a : ℝ) : |(∫ ω, Y ω ∂P)-A.target h| ≤
      sqrt (V F.M T N)*sqrt (∫ ω, (Y ω-a)^2 ∂P) := by
    have hid : (∫ ω, (1-W ω)*(Y ω-a) ∂P) = (∫ ω, Y ω ∂P)-A.target h := by
      calc _ = ∫ ω, (Y ω-a)-(W ω*Y ω-W ω*a) ∂P := by
                     apply integral_congr_ae
                     exact ae_of_all _ fun _ => by ring
           _ = _ := by
             rw [integral_sub (hi (fun _ y => y-a)) (hi (fun w y => w*y-w*a)),
               integral_sub (hi (fun _ y => y)) (integrable_const _),
               integral_sub (hi (fun w y => w*y)) (hi (fun w _ => w*a)),
               integral_mul_const, hW, hWY]
             simp
    rw [← hid]
    refine (integral_cauchy_schwarz P (fun ω => 1-W ω) (fun ω => Y ω-a)
      ((memLp_two_iff_integrable_sq (hi (fun w _ => 1-w)).aestronglyMeasurable).2
        (hi (fun w _ => (1-w)^2)))
      ((memLp_two_iff_integrable_sq (hi (fun _ y => y-a)).aestronglyMeasurable).2
        (hi (fun _ y => (y-a)^2)))).trans ?_
    exact mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt var) (sqrt_nonneg _)
  refine le_min ?_ ?_
  · have half : (∫ ω, (Y ω-1/2)^2 ∂P) ≤ 1/4 := by
      have hbound (ω) : (Y ω-1/2)^2 ≤ 1/4 := by
        have hy : Y ω ∈ Icc 0 1 := empirical_mem I.positiveN _ hh
        nlinarith [mul_nonneg hy.1 (sub_nonneg.mpr hy.2)]
      simpa using integral_mono (hi (fun _ y => (y-1/2)^2)) (integrable_const (1/4 : ℝ)) hbound
    refine (cs (1/2)).trans ?_
    rw [mul_comm (1/2 : ℝ)]
    apply mul_le_mul_of_nonneg_left _ (sqrt_nonneg _)
    exact (sqrt_le_iff).2 ⟨by norm_num, by linarith⟩
  · refine (cs (A.target h)).trans ?_
    have hv : 0 ≤ V F.M T N := (integral_nonneg fun _ => sq_nonneg _).trans var
    rw [Real.sqrt_mul hv]
    exact mul_le_mul_of_nonneg_left (sqrt_le_sqrt (A.mse I h hh)) (sqrt_nonneg _)

end Dynamics

def pooled {Ω : Type*} {R : ℕ} (X : Fin R → Ω → ℝ) (ω : Ω) := (∑ i, X i ω) / R

theorem pooled_integral {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {R : ℕ}
    (X : Fin R → Ω → ℝ) (hi : ∀ i, Integrable (X i) P) :
    (∫ ω, pooled X ω ∂P) = (∑ i, ∫ ω, X i ω ∂P)/R := by
  simp only [pooled, div_eq_mul_inv, integral_mul_const, integral_finsetSum _ (fun i _ => hi i)]

theorem pooled_sq {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {R : ℕ} (hR : 0 < R)
    (X : Fin R → Ω → ℝ) {b : ℝ} (hi : ∀ i, Integrable (fun ω => X i ω^2) P)
    (hb : ∀ i, (∫ ω, X i ω^2 ∂P) ≤ b) : (∫ ω, (pooled X ω)^2 ∂P) ≤ b := by
  have hj (ω) : (pooled X ω)^2 ≤ pooled (fun i ω => X i ω^2) ω := by
    simpa [pooled] using (sum_div_card_sq_le_sum_sq_div_card (s := Finset.univ) (f := fun i => X i ω))
  have hgi : Integrable (pooled (fun i ω => X i ω^2)) P :=
    (integrable_finsetSum _ (fun i _ => hi i)).div_const _
  refine (integral_mono_of_nonneg (ae_of_all _ fun _ => sq_nonneg _) hgi (ae_of_all _ hj)).trans ?_
  rw [pooled_integral _ _ hi]
  apply (div_le_iff₀ (by exact_mod_cast hR : (0:ℝ) < R)).mpr
  simpa [nsmul_eq_mul, mul_comm] using Finset.sum_le_sum (s := Finset.univ) (fun i _ => hb i)

theorem pooled_bias {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) {R : ℕ} (hR : 0 < R)
    (X : Fin R → Ω → ℝ) {b : ℝ} (hi : ∀ i, Integrable (X i) P)
    (hb : ∀ i, |∫ ω, X i ω ∂P| ≤ b) : |∫ ω, pooled X ω ∂P| ≤ b := by
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  rw [pooled_integral _ _ hi, abs_div, abs_of_pos hr, div_le_iff₀ hr]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa [nsmul_eq_mul, mul_comm] using Finset.sum_le_sum (s := Finset.univ) (fun i _ => hb i)

theorem pooled_sub {Ω : Type*} {R : ℕ} (hR : 0 < R) (X : Fin R → Ω → ℝ) (a : ℝ) (ω : Ω) :
    pooled (fun i ω => X i ω-a) ω = pooled X ω-a := by
  simp [pooled, Finset.sum_sub_distrib, sub_div, nsmul_eq_mul, hR.ne']

theorem pooled_variance {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    {R : ℕ} (hR : 0 < R) (W : Fin R → Ω → ℝ) (V : ℝ) (hi : ∀ i, MemLp (W i) 2 P)
    (hm : ∀ i, (∫ ω, W i ω ∂P) = 1) (hv : ∀ i, variance (W i) P ≤ V) :
    variance (pooled W) P ≤ V := by
  have hmean : (∫ ω, pooled W ω ∂P) = 1 := by
    simp [pooled_integral _ _ (fun i => (hi i).integrable (by norm_num)), hm, hR.ne']
  have hmeas : AEMeasurable (pooled W) P :=
    (Finset.aemeasurable_fun_sum _ (fun i _ => (hi i).aemeasurable)).div_const _
  rw [variance_eq_integral hmeas, hmean]
  simp_rw [← pooled_sub hR W 1]
  apply pooled_sq _ hR
  · intro i
    exact ((hi i).sub (memLp_const _)).integrable_sq
  · intro i
    simpa only [variance_eq_integral (hi i).aemeasurable, hm] using hv i

theorem pooled_variance_indep {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    {R : ℕ} (hR : 0 < R) (W : Fin R → Ω → ℝ) (V : ℝ) (hi : ∀ i, MemLp (W i) 2 P)
    (hv : ∀ i, variance (W i) P ≤ V) (hind : iIndepFun W P) :
    variance (pooled W) P ≤ V/R := by
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  have he : pooled W = fun ω => (R:ℝ)⁻¹*(∑ i, W i) ω := by
    funext ω
    simp [pooled, div_eq_inv_mul]
  rw [he, variance_const_mul, IndepFun.variance_sum (fun i _ => hi i)
    (fun i _ j _ hij => hind.indepFun hij)]
  have hb : ∑ i, variance (W i) P ≤ R*V := by
    simpa [nsmul_eq_mul] using Finset.sum_le_sum (s := Finset.univ) (fun i _ => hv i)
  refine (mul_le_mul_of_nonneg_left hb (sq_nonneg _)).trans_eq ?_
  field_simp

theorem support_lower_tail {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (W : Ω → ℝ) {M a : ℝ} (hM : 1 ≤ M) (ha : a < 1)
    (hb : ∀ ω, W ω ≤ M) (hi : Integrable W P) (hmean : (∫ ω, W ω ∂P) = 1) :
    P.real {ω | W ω ≤ a} ≤ (M-1)/(M-a) := by
  have hm : 0 < M-a := by linarith
  have h := mul_meas_ge_le_integral_of_nonneg
    (ae_of_all P (fun ω => sub_nonneg.mpr (hb ω))) ((integrable_const M).sub hi) (M-a)
  have he : {ω | M-a ≤ M-W ω} = {ω | W ω ≤ a} := by ext ω; simp only [Set.mem_ofPred_eq]; constructor <;> intro hω <;> linarith
  change (M-a)*P.real {ω | M-a ≤ M-W ω} ≤ ∫ ω, M-W ω ∂P at h
  rw [he, integral_sub (integrable_const _) hi, hmean, integral_const] at h
  apply (le_div_iff₀ hm).mpr
  simpa [mul_comm] using h

/-- Embed typed particle arrays into the common disjoint union used by the
transition engine. No terminal value needs to be supplied for an interior slot. -/
def taggedPopulation {E B : Type u} {T N : ℕ} (interior : Fin T → Fin N → E)
    (terminal : Fin N → B) : Flow.Population (fun _ => E ⊕ B) N :=
  fun t i => if ht : t < T then .inl (interior ⟨t,ht⟩ i) else .inr (terminal i)

def terminalTest {E B : Type u} (f : B → ℝ) : E ⊕ B → ℝ := Sum.elim (fun _ => 0) f

@[simp] theorem empirical_terminal {E B : Type u} {T N : ℕ} (interior : Fin T → Fin N → E)
    (terminal : Fin N → B) (f : B → ℝ) :
    empirical (taggedPopulation interior terminal T) (terminalTest f) = empirical terminal f := by
  simp [empirical, taggedPopulation, terminalTest]

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N R p : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

def failure (A : Dynamics E Pterm F D) (I : Fin R → A.flow.Run N T Ω P)
    (h : Fin p → E ⊕ Pterm → ℝ) (i : Fin R × Fin (p+1) × Bool) (s : ℝ) : Set Ω :=
  Fin.cases (if i.2.2 then {ω | 1+s ≤ A.W ((I i.1).particles ω)}
             else {ω | A.W ((I i.1).particles ω) ≤ 1-s})
    (fun j => if i.2.2 then {ω | A.target (h j)+s < empirical ((I i.1).particles ω T) (h j)}
      else {ω | empirical ((I i.1).particles ω T) (h j) < A.target (h j)-s}) i.2.1

theorem simultaneous (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    (h : Fin p → E ⊕ Pterm → ℝ) (hh : ∀ j x, h j x ∈ Icc 0 1) {α : ℝ} (hα : α ∈ Ioo 0 1) :
    let L := log ((2*R*(p+1) : ℝ)/α)
    let s := epsilonStar (sqrt (L*F.M^2*(T+1)/(2*N))) (sqrt (L*4*(T+1)*F.M/N))
    1-α ≤ P.real (⋃ i, A.failure I h i s)ᶜ := by
  have hM := lt_of_lt_of_le zero_lt_one F.one_le_M
  have ci (s : ℝ) : -2*N*(F.c*s)^2/(T+1) = -2*N*s^2/(F.M^2*(T+1)) := by
    unfold Model.c
    field_simp
    <;> ring
  have cb (s : ℝ) : -(N*F.c)*s^2/(4*(T+1)) = -(N*s^2)/(4*(T+1)*F.M) := by
    unfold Model.c
    field_simp
    <;> ring
  apply part3 P hR (I ⟨0,hR⟩).positiveN hM hα (A.failure I h)
  · rintro ⟨r,j,b⟩ s
    have hw : Measurable (fun ω => A.W ((I r).particles ω)) :=
      measurable_const.mul (((I r).lem6_measurable (le_refl T) (fun _ => 1)).1.mono
        ((I r).filtration.le T) le_rfl)
    have hy (j : Fin p) : Measurable (fun ω => empirical ((I r).particles ω T) (h j)) :=
      ((I r).measurable_history (le_refl (T+1)) (fun past => empirical past.2 (h j))).mono
        ((I r).filtration.le _) le_rfl
    induction j using Fin.cases with
    | zero => cases b <;> first | exact measurableSet_le hw measurable_const | exact measurableSet_le measurable_const hw
    | succ j => cases b <;> first | exact measurableSet_lt (hy j) measurable_const | exact measurableSet_lt measurable_const (hy j)
  · rintro ⟨r,j,b⟩ s hs
    rw [← ci]
    induction j using Fin.cases with
    | zero =>
      obtain ⟨hu,hl⟩ := A.evidence_H (I r) hs
      cases b <;> first | exact hu | exact hl
    | succ j =>
      obtain ⟨hu,hl⟩ := A.lem10 (I r) (h j) (hh j) hs
      cases b <;> first | exact hu.trans (min_le_left _ _) | exact hl.trans (min_le_left _ _)
  · rintro ⟨r,j,b⟩ s hs hs1
    rw [← cb]
    induction j using Fin.cases with
    | zero =>
      obtain ⟨hu,hl⟩ := A.evidence_B (I r) hs hs1
      cases b <;> first | exact hu | exact hl
    | succ j =>
      obtain ⟨hu,hl⟩ := A.lem10 (I r) (h j) (hh j) hs
      cases b <;> first | exact hu.trans (min_le_right _ _) | exact hl.trans (min_le_right _ _)

end Dynamics

theorem Flow.back_supNorm {S : ℕ → Type u} [∀ t, Fintype (S t)] [∀ t, Nonempty (S t)]
    (F : Flow S) (t k : ℕ) (g : S (t+k) → ℝ) :
    Finset.univ.sup' Finset.univ_nonempty (fun a => |F.back t k g a|) ≤
      Finset.univ.sup' Finset.univ_nonempty (fun y => |g y|) := by
  let B := Finset.univ.sup' Finset.univ_nonempty (fun y => |g y|)
  have hb (y) : |g y| ≤ B := Finset.le_sup' (fun a => |g a|) (Finset.mem_univ y)
  let y : S (t+k) := Classical.arbitrary _
  have hp : 0 ≤ B := (abs_nonneg (g y)).trans (hb y)
  apply Finset.sup'_le
  intro a _
  exact F.back_abs_le t k g B hp hb a

namespace Model
variable {E : Type*} [Fintype E] [Nonempty E]

theorem pi_ratio (F : Model E) (x : E) :
    F.π.mass x / F.start.mass x = exp (F.d x) / F.start.mean (fun y => exp (F.d y)) := by
  have hx := F.positive x
  have hζ := F.start.mean_pos (fun y => exp_pos (F.d y))
  simp only [Model.π, q, weight, one_mul, exp_sub, zeta_one, c, M]
  field_simp [ne_of_gt (exp_pos F.b), hx.ne', hζ.ne']
  <;> ring

theorem ratio_le_M (F : Model E) (x : E) : F.π.mass x / F.start.mass x ≤ F.M := by
  rw [F.pi_ratio]
  exact div_le_div_of_nonneg_right (exp_le_exp.mpr (F.le_b x))
    (F.start.mean_pos fun _ => exp_pos _).le

end Model

theorem empirical_mul_left {A : Type*} {N : ℕ} (X : Fin N → A) (r : ℝ) (g : A → ℝ) :
    empirical X (fun a => r*g a) = r*empirical X g := by
  simp only [empirical, ← Finset.mul_sum]
  ring

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N R : ℕ} {F : Model E} {D : Grid T}

theorem raw_evidence (A : Dynamics E Pterm F D) (X : Fin T → Fin N → E) (Y : Fin N → Pterm)
    (n : ℕ) (hn : n ≤ T) :
    (∏ i ∈ Finset.range n, empirical (taggedPopulation X Y i)
      (Sum.elim (fun x => exp ((D.temp (i+1)-D.temp i)*F.d x)) (fun _ => 1))) =
      exp (D.temp n*F.b) * A.flow.z (taggedPopulation X Y) n := by
  induction n with
  | zero => simp [Flow.z]
  | succ n ih =>
    have ht : n < T := by omega
    have hpot (x : E) : exp ((D.temp (n+1)-D.temp n)*F.d x) =
        exp ((D.temp (n+1)-D.temp n)*F.b) * F.weight (D.temp (n+1)-D.temp n) x := by
      unfold Model.weight
      rw [← exp_add]
      congr 1
      ring
    rw [Finset.prod_range_succ, ih ht.le, Flow.z]
    simp only [taggedPopulation, dite_eq_left ht, Sum.elim_inl, flow, empirical, hpot,
      ← Finset.mul_sum, ← mul_div_assoc]
    have h := exp_add (D.temp n * F.b) ((D.temp (n+1) - D.temp n)*F.b)
    rw [show D.temp n*F.b + (D.temp (n+1)-D.temp n)*F.b = D.temp (n+1)*F.b by ring] at h
    rw [h]
    ring

variable {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem pooled_mse (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    (h : E ⊕ Pterm → ℝ) (hh : ∀ x, h x ∈ Icc 0 1) :
    (∫ ω, (pooled (fun r ω => empirical ((I r).particles ω T) h) ω - A.target h)^2 ∂P) ≤
      E₂ F.M T N := by
  simp_rw [← pooled_sub hR]
  apply pooled_sq _ hR
  · intro r
    exact A.integrable_terminal (I r) h (fun _ y => (y-A.target h)^2)
  · intro r
    exact A.mse (I r) h hh

theorem pooled_bias_bound (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    (h : E ⊕ Pterm → ℝ) (hh : ∀ x, h x ∈ Icc 0 1) :
    |(∫ ω, pooled (fun r ω => empirical ((I r).particles ω T) h) ω ∂P)-A.target h| ≤
      min ((1/2)*sqrt (V F.M T N)) (sqrt (V F.M T N*E₂ F.M T N)) := by
  let Y := fun r ω => empirical ((I r).particles ω T) h
  have hi (r) : Integrable (Y r) P := A.integrable_terminal (I r) h (fun _ y => y)
  have hbi (r) := (hi r).sub (integrable_const (A.target h))
  have hb (r) : |∫ ω, Y r ω - A.target h ∂P| ≤
      min ((1/2)*sqrt (V F.M T N)) (sqrt (V F.M T N*E₂ F.M T N)) := by
    rw [integral_sub (hi r) (integrable_const _)]
    simpa only [integral_const, probReal_univ, one_smul] using A.bias (I r) h hh
  have pooledHi : Integrable (pooled Y) P := (integrable_finsetSum _ (fun r _ => hi r)).div_const _
  simpa only [pooled_sub hR, integral_sub pooledHi (integrable_const _), integral_const,
    probReal_univ, one_smul] using pooled_bias P hR (fun r ω => Y r ω - A.target h) hbi hb

end Dynamics

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N R : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

def pooledW (A : Dynamics E Pterm F D) (I : Fin R → A.flow.Run N T Ω P) :=
  pooled (fun r ω => A.W ((I r).particles ω))

omit [IsProbabilityMeasure P] in
theorem pooled_W_mem (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    (ω : Ω) : A.pooledW I ω ∈ Ioc 0 F.M := by
  letI : NeZero R := ⟨hR.ne'⟩
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  refine ⟨div_pos (Finset.sum_pos (fun r _ => (A.W_mem (I r).positiveN ((I r).particles ω)).1)
    Finset.univ_nonempty) hr, (div_le_iff₀ hr).mpr ?_⟩
  simpa [nsmul_eq_mul, mul_comm] using Finset.sum_le_sum (s := Finset.univ)
    (fun r _ => (A.W_mem (I r).positiveN ((I r).particles ω)).2)

theorem W_L2 (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) :
    MemLp (fun ω => A.W (I.particles ω)) 2 P :=
  (memLp_two_iff_integrable_sq (A.integrable_terminal I (fun _ => 1)
    (fun w _ => w)).aestronglyMeasurable).mpr
      (A.integrable_terminal I (fun _ => 1) (fun w _ => w^2))

theorem pooled_part1 (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P) :
    (∫ ω, A.pooledW I ω ∂P) = 1 := by
  rw [pooledW, pooled_integral _ _ (fun r => (A.W_L2 (I r)).integrable (by norm_num))]
  simp [A.part1, hR.ne']

theorem pooled_part2_variance (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) :
    variance (A.pooledW I) P ≤ V F.M T N :=
  pooled_variance P hR _ _ (fun r => A.W_L2 (I r)) (fun r => A.part1 (I r))
    (fun r => A.part2_variance (I r))

theorem independent_variance (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) (hind : iIndepFun (fun r ω => A.W ((I r).particles ω)) P) :
    variance (A.pooledW I) P ≤ V F.M T N / R :=
  pooled_variance_indep P hR _ _ (fun r => A.W_L2 (I r)) (fun r => A.part2_variance (I r)) hind

theorem pooled_lower (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    {a : ℝ} (ha : a < 1) : P.real {ω | A.pooledW I ω ≤ a} ≤ (F.M-1)/(F.M-a) := by
  apply support_lower_tail P _ F.one_le_M ha (fun ω => (A.pooled_W_mem hR I ω).2) _ (A.pooled_part1 hR I)
  exact (integrable_finsetSum _ (fun r _ => (A.W_L2 (I r)).integrable (by norm_num))).div_const _

theorem pooled_tails (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    (hind : iIndepFun (fun r ω => A.flow.z ((I r).particles ω) T) P)
    {v δ a : ℝ} (hv : 0 < v) (hδ : 0 < δ) (ha : a ∈ Ioo 0 1) :
    P.real {ω | F.M*v ≤ |A.pooledW I ω-1|} ≤ 2*exp (-2*(R*N:ℝ)*v^2/T) ∧
    P.real {ω | 1+δ ≤ A.pooledW I ω} ≤ exp (-(2*(R*N:ℝ)*F.c/T)*(sqrt (1+δ)-1)^2) ∧
    P.real {ω | A.pooledW I ω ≤ a} ≤ exp (-((R*N:ℝ)*F.c/T)*(1-sqrt a)^2) := by
  let H := EvidenceMoments.pool hR (fun r => A.evidenceMoments (I r)) hind
  have hn : (0:ℝ) < N := by exact_mod_cast (I ⟨0,hR⟩).positiveN
  have hr : (0:ℝ) < R := by exact_mod_cast hR
  have ht : (0:ℝ) < T := by exact_mod_cast D.horizon_pos
  have he (ω) : empirical (fun r => A.flow.z ((I r).particles ω) T) id / F.c = A.pooledW I ω := by
    simp [pooledW, pooled, W, Model.c, empirical, ← Finset.mul_sum]
    ring
  have hv' : v/F.c = F.M*v := by simp [Model.c, div_eq_mul_inv, mul_comm]
  simpa only [hv', he] using H.part2 (mul_pos hr hn) ht F.c_mem.1 hv hδ ha

end Dynamics

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

omit [IsProbabilityMeasure P] in
/-- Conditional joint moments characterize the product law of the centered slots. -/
theorem lem6_centered_product (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ)
    (k : Fin N → ℝ → ℝ) :
    P[(fun ω => ∏ i, k i (g (I.particles ω t i) - F.phi (I.particles ω) t g)) |
      I.filtration t] =ᵐ[P] fun ω =>
        ∏ i, F.phi (I.particles ω) t (fun a => k i (g a - F.phi (I.particles ω) t g)) := by
  let test (h : Past S N (t+1)) := ∏ i, k i (g (h.2 i) - (F.proposal I.positiveN t h.1).mean g)
  have h := I.sample t ht test
  change P[(fun ω => ∏ i, k i (g (I.particles ω t i) -
    (F.proposal I.positiveN t (history (I.particles ω) t)).mean g)) | I.filtration t] =ᵐ[P] _ at h
  simp only [proposal_mean] at h
  refine h.trans (ae_of_all _ fun ω => ?_)
  let p := F.proposal I.positiveN t (history (I.particles ω) t)
  change (p.iid N).mean (fun x => ∏ i, k i (g (x i)-p.mean g)) = _
  rw [p.mean_product (fun i a => k i (g a-p.mean g))]
  simp [p, proposal_mean]

theorem lem8_zero_final (I : Run F N T Ω P) {t : ℕ} (ht : t+1 ≤ T) (g : S (t+1) → ℝ)
    {l u : ℝ} (hl : l ≤ 0) (hu : 0 ≤ u) (width : u-l ≤ 1) (hg : ∀ a, g a ∈ Icc l u)
    (h0 : ∀ᵐ ω ∂P, F.U (I.particles ω) (t+1) g = 0) (s : ℝ) :
    (∫ ω, exp (s*(I.post (t+1) g ω - F.gamma (t+1) g)) ∂P) ≤ exp ((t+1 : ℝ)*s^2/(8*N)) := by
  have hpre : I.post (t+1) g =ᵐ[P] I.post t (F.step t g) := by
    filter_upwards [h0] with ω hω
    rw [← I.pre_succ]
    change _ * _ = _ * _
    change _ * (_ - _) = 0 at hω
    linarith only [hω]
  refine le_trans (le_of_eq (integral_congr_ae ?_)) (I.lem8 (t := t) (by omega) (F.step t g)
    hl hu width (Q_bounds _ _ (fun a => ⟨(F.G_mem t a).1.le,(F.G_mem t a).2⟩) hl hu hg) s)
  filter_upwards [hpre] with ω hω
  change exp (s*(I.post (t+1) g ω - _)) = exp (s*(I.post t (F.step t g) ω - _))
  rw [hω, gamma]

theorem lem8_tails (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ)
    {l u : ℝ} (hl : l ≤ 0) (hu : 0 ≤ u) (width : u-l ≤ 1) (hg : ∀ a, g a ∈ Icc l u)
    {v : ℝ} (hv : 0 < v) :
    let D := fun ω => I.post t g ω - F.gamma t g
    let b := exp (-2*N*v^2/(t+1))
    P.real {ω | v ≤ D ω} ≤ b ∧ P.real {ω | D ω ≤ -v} ≤ b ∧ P.real {ω | v ≤ |D ω|} ≤ 2*b := by
  let D := fun ω => I.post t g ω - F.gamma t g
  have hn : (0:ℝ) < N := by exact_mod_cast I.positiveN
  have hk : 0 < (t+1 : ℝ) := by positivity
  have hi (s : ℝ) : Integrable (fun ω => exp (s*D ω)) P :=
    I.post_integrable ht g (fun x => exp (s*(x-F.gamma t g)))
  have hm (s : ℝ) := I.lem8 ht g hl hu width hg s
  have h₁ := gaussian_tail P D hk hn hv.le hi hm
  have h₂ := gaussian_tail P (fun ω => -D ω) hk hn hv.le
    (fun s => by simpa only [neg_mul,mul_neg] using hi (-s))
    (fun s => by simpa only [D, post, neg_sq, neg_mul, mul_neg] using hm (-s))
  have hlower : P.real {ω | D ω ≤ -v} ≤ exp (-2*N*v^2/(t+1)) := by simpa only [le_neg] using h₂
  refine ⟨h₁,hlower,?_⟩
  have hset : {ω | v ≤ |D ω|} ⊆ {ω | v ≤ D ω} ∪ {ω | D ω ≤ -v} := by
    intro ω hω
    rcases le_abs.mp (show v ≤ |D ω| from hω) with h | h
    · exact Or.inl h
    · exact Or.inr (show D ω ≤ -v by linarith)
  exact (measureReal_mono hset).trans ((measureReal_union_le _ _).trans (by linarith))

end Flow.Run

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T}

theorem evidence_ratio (A : Dynamics E Pterm F D) (X : Fin T → Fin N → E)
    (Y : Fin N → Pterm) :
    (∏ i ∈ Finset.range T, empirical (taggedPopulation X Y i)
      (Sum.elim (fun x => exp ((D.temp (i+1)-D.temp i)*F.d x)) (fun _ => 1))) /
      F.start.mean (fun x => exp (F.d x)) = A.W (taggedPopulation X Y) := by
  rw [A.raw_evidence X Y T le_rfl, D.temp_last, one_mul]
  unfold W Model.M
  ring

end Dynamics

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem variance_rec (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ)
    (hg : ∀ a, g a ∈ Icc 0 1) :
    let c := F.gamma t g
    variance (I.post t g) P ≤ (1-1/(N : ℝ))*variance (I.pre t g) P + c*(1-c)/N := by
  have hi := I.post_integrable ht g (fun x => x)
  have hj := I.pre_integrable ht g (fun x => x)
  have hpost : MemLp (I.post t g) 2 P := (memLp_two_iff_integrable_sq hi.aestronglyMeasurable).mpr
    (I.post_integrable ht g (fun x => x^2))
  have hpre : MemLp (I.pre t g) 2 P := (memLp_two_iff_integrable_sq hj.aestronglyMeasurable).mpr
    (I.pre_integrable ht g (fun x => x^2))
  have hm : (∫ ω, I.post t g ω ∂P) = F.gamma t g := I.weighted_mean ht g
  dsimp only
  rw [variance_eq_sub hpost, variance_eq_sub hpre, hm, I.pre_mean ht]
  change (∫ ω, I.post t g ω^2 ∂P) - _ ≤ (1-1/(N : ℝ))*((∫ ω, I.pre t g ω^2 ∂P)-_) + _
  exact (sub_le_sub_right (I.second_rec ht g hg) _).trans_eq (by ring)

end Flow.Run

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

omit [IsProbabilityMeasure P] in
theorem lem6_centered_slot (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (i : Fin N)
    (g : S t → ℝ) :
    P[(fun ω => g (I.particles ω t i) - F.phi (I.particles ω) t g) | I.filtration t] =ᵐ[P]
      fun _ => 0 := by
  let f (h : Past S N (t+1)) := g (h.2 i) - (F.proposal I.positiveN t h.1).mean g
  have hs := I.sample t ht f
  change P[(fun ω => g (I.particles ω t i) - (F.proposal I.positiveN t
    (history (I.particles ω) t)).mean g) | I.filtration t] =ᵐ[P] _ at hs
  simp only [proposal_mean] at hs
  refine hs.trans (ae_of_all _ fun ω => ?_)
  let p := F.proposal I.positiveN t (history (I.particles ω) t)
  change (p.iid N).mean (fun x => g (x i) - p.mean g) = 0
  rw [Law.mean_sub, Law.mean_coord, Law.mean_const, sub_self]

end Flow.Run

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T : ℕ} {F : Model E} {D : Grid T}

/-- Remove the first step from the backward composition. -/
theorem back_step (A : Dynamics E Pterm F D) (t k : ℕ) (g : E ⊕ Pterm → ℝ) :
    A.flow.back t (k+1) g = A.flow.step t (A.flow.back (t+1) k g) := by
  induction k generalizing g with
  | zero => simp [Flow.back]
  | succ k ih =>
    change A.flow.back t (k+1) (A.flow.step (t+(k+1)) g) =
      A.flow.step t (A.flow.back (t+1) k (A.flow.step (t+1+k) g))
    rw [ih, show t+(k+1) = t+1+k by omega]

end Dynamics

namespace Flow.Run
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N T : ℕ} {F : Flow S}
  {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

omit [IsProbabilityMeasure P] in
theorem lem6 (I : Run F N T Ω P) {t : ℕ} (ht : t ≤ T) (g : S t → ℝ) :
    (∀ ω, I.post t g ω - F.gamma t g = F.sumU (I.particles ω) t g) ∧
    (P[(fun ω => F.U (I.particles ω) t g) | I.filtration t] =ᵐ[P] fun _ => 0) ∧
    (P[(fun ω => (F.U (I.particles ω) t g)^2) | I.filtration t] =ᵐ[P] fun ω =>
      (F.z (I.particles ω) t^2/N) *
        (F.phi (I.particles ω) t (fun x => g x^2) - F.phi (I.particles ω) t g ^ 2)) :=
  ⟨fun ω => F.lem6_telescope I.positiveN (I.particles ω) t g, I.lem6_condMean ht g, I.lem6_condVar ht g⟩

end Flow.Run

namespace Flow
variable {S : ℕ → Type u} [∀ t, Fintype (S t)] {N : ℕ}

@[simp] theorem phi_one (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ) :
    F.phi X t (fun _ => 1) = 1 := by rw [← F.proposal_mean hN X]; exact Law.mean_const _ _

theorem U_one (F : Flow S) (hN : 0 < N) (X : Population S N) (t : ℕ) :
    F.U X t (fun _ => 1) = 0 := by simp [U, empirical_const hN, F.phi_one hN]

end Flow

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T}

theorem sumU_eq_sum (A : Dynamics E Pterm F D) (X : Flow.Population (fun _ => E ⊕ Pterm) N)
    (s : ℕ) (g : E ⊕ Pterm → ℝ) :
    A.flow.sumU X s g = ∑ r ∈ Finset.range (s+1), A.flow.U X r (A.flow.back r (s-r) g) := by
  induction s generalizing g with
  | zero => simp [Flow.sumU, Flow.back]
  | succ s ih =>
    rw [Flow.sumU, ih, Finset.sum_range_succ (n := s+1)]
    simp only [Nat.sub_self, Flow.back]
    congr 1
    apply Finset.sum_congr rfl
    intro r hr
    have hrs : r ≤ s := by simpa [Nat.lt_succ_iff] using Finset.mem_range.mp hr
    rw [show s+1-r = (s-r)+1 by omega, Flow.back, Nat.add_sub_of_le hrs]

end Dynamics

namespace Model
variable {E : Type*} [Fintype E] [Nonempty E]

theorem zeta_eq_tilt (F : Model E) (s : ℝ) :
    F.zeta s = exp (-s*F.b) * F.start.mean (fun x => exp (s*F.d x)) := by
  rw [← Law.mean_mul_left]
  unfold zeta
  congr 1
  funext x
  rw [← exp_add]
  unfold weight
  congr 1
  ring

end Model

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N R p : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω] {P : Measure Ω}

theorem simultaneous_bounds (A : Dynamics E Pterm F D) (hR : 0 < R)
    (I : Fin R → A.flow.Run N T Ω P) (h : Fin p → E ⊕ Pterm → ℝ) {s : ℝ} {ω : Ω}
    (good : ω ∉ ⋃ i, A.failure I h i s) :
    (∀ r, |A.W ((I r).particles ω)-1| < s) ∧
    (∀ r j, |empirical ((I r).particles ω T) (h j)-A.target (h j)| ≤ s) ∧
    |A.pooledW I ω-1| < s ∧
    ∀ j, |pooled (fun r ω => empirical ((I r).particles ω T) (h j)) ω - A.target (h j)| ≤ s := by
  have avoid (i) : ω ∉ A.failure I h i s := fun hi => good (Set.mem_iUnion.mpr ⟨i,hi⟩)
  have w (r : Fin R) : |A.W ((I r).particles ω)-1| < s := by
    have hu : ¬1+s ≤ A.W ((I r).particles ω) := avoid (r,0,true)
    have hl : ¬A.W ((I r).particles ω) ≤ 1-s := avoid (r,0,false)
    exact abs_lt.mpr ⟨by linarith,by linarith⟩
  have y (r : Fin R) (j : Fin p) : |empirical ((I r).particles ω T) (h j)-A.target (h j)| ≤ s := by
    have hu : ¬A.target (h j)+s < empirical ((I r).particles ω T) (h j) := avoid (r,j.succ,true)
    have hl : ¬empirical ((I r).particles ω T) (h j) < A.target (h j)-s := avoid (r,j.succ,false)
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  refine ⟨w,y,?_,?_⟩
  · letI : NeZero R := ⟨hR.ne'⟩
    have hr : (0:ℝ) < R := by exact_mod_cast hR
    let d := fun r ω => A.W ((I r).particles ω)-1
    change |pooled (fun r ω => A.W ((I r).particles ω)) ω-1| < s
    rw [← pooled_sub hR]
    change |(∑ r, d r ω)/R| < s
    rw [abs_div, abs_of_pos hr, div_lt_iff₀ hr]
    apply (Finset.abs_sum_le_sum_abs _ _).trans_lt
    have hpos := Finset.sum_pos (s := Finset.univ) (fun r _ => sub_pos.mpr (w r)) Finset.univ_nonempty
    simpa [Finset.sum_sub_distrib, nsmul_eq_mul, mul_comm, d, sub_pos] using hpos
  · intro j
    rw [← pooled_sub hR]
    exact abs_le.mpr (empirical_mem hR (fun r => r) (fun r => abs_le.mp (y r j)))

end Dynamics

namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N R : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem part2 (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P)
    {v δ a : ℝ} (hv : 0 < v) (hδ : 0 < δ) (ha : a ∈ Ioo 0 1) :
    P.real {ω | F.M*v ≤ |A.W (I.particles ω)-1|} ≤ 2*exp (-2*N*v^2/T) ∧
    P.real {ω | 1+δ ≤ A.W (I.particles ω)} ≤ exp (-(2*N*F.c/T)*(sqrt (1+δ)-1)^2) ∧
    P.real {ω | A.W (I.particles ω) ≤ a} ≤ exp (-(N*F.c/T)*(1-sqrt a)^2) := by
  have hn : (0:ℝ) < N := by exact_mod_cast I.positiveN
  have ht : (0:ℝ) < T := by exact_mod_cast D.horizon_pos
  have h := (A.evidenceMoments I).part2 hn ht F.c_mem.1 hv hδ ha
  have e : v/F.c = F.M*v := by simp [Model.c, div_eq_mul_inv, mul_comm]
  simpa only [e, ← A.W_eq_div] using h

theorem pooled_markov (A : Dynamics E Pterm F D) (hR : 0 < R) (I : Fin R → A.flow.Run N T Ω P)
    {a : ℝ} (ha : a ∈ Ioo 0 1) :
    P.real {ω | 1 < a * A.pooledW I ω} ≤ a ∧ P {ω | 1 < a * A.pooledW I ω} ≤ ENNReal.ofReal a := by
  have hi : Integrable (A.pooledW I) P :=
    (integrable_finsetSum _ (fun r _ => (A.W_L2 (I r)).integrable (by norm_num))).div_const _
  have h := mul_meas_ge_le_integral_of_nonneg (ae_of_all P fun ω =>
    (mul_pos ha.1 (A.pooled_W_mem hR I ω).1).le) (hi.const_mul a) 1
  simp only [one_mul, integral_const_mul, A.pooled_part1 hR I, mul_one] at h
  have he : {ω | 1 < a * A.pooledW I ω} ⊆ {ω | 1 ≤ a * A.pooledW I ω} :=
    fun ω (hω : 1 < a * A.pooledW I ω) => hω.le
  have hr := (measureReal_mono he).trans h
  exact ⟨hr, (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top _ _) ha.1.le).mpr hr⟩

end Dynamics

theorem Model.max_ratio {E : Type*} [Fintype E] [Nonempty E] (F : Model E) :
    Finset.univ.sup' Finset.univ_nonempty (fun x => F.π.mass x / F.start.mass x) = F.M := by
  apply le_antisymm (Finset.sup'_le _ _ fun x _ => F.ratio_le_M x)
  obtain ⟨x,hx,hd⟩ := Finset.exists_mem_eq_sup' (s := Finset.univ) Finset.univ_nonempty F.d
  have he : F.M = F.π.mass x / F.start.mass x := by
    rw [F.pi_ratio]
    unfold Model.M Model.b
    rw [hd]
  rw [he]
  exact Finset.le_sup' (fun x => F.π.mass x / F.start.mass x) hx


namespace Dynamics
variable {E Pterm : Type u} [Fintype E] [Nonempty E] [Fintype Pterm]
  {T N : ℕ} {F : Model E} {D : Grid T} {Ω : Type v} [MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P]

/-- Terminal functional of one island. On a tagged trajectory this is exactly the
empirical mean on the array of terminal records (`empirical_terminal`). -/
def estimate (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : Pterm → ℝ) (ω : Ω) :=
  empirical (I.particles ω T) (terminalTest h)

theorem terminal_weighted (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : Pterm → ℝ) :
    (∫ ω, A.W (I.particles ω) * A.estimate I h ω ∂P) = A.μT.mean h :=
  A.part1_weighted I (terminalTest h)

theorem terminal_error (A : Dynamics E Pterm F D) (I : A.flow.Run N T Ω P) (h : Pterm → ℝ)
    (hh : ∀ b, h b ∈ Icc 0 1) :
    (∫ ω, (A.estimate I h ω - A.μT.mean h)^2 ∂P) ≤ E₂ F.M T N ∧
    |(∫ ω, A.estimate I h ω ∂P) - A.μT.mean h| ≤
      min ((1/2)*sqrt (V F.M T N)) (sqrt (V F.M T N*E₂ F.M T N)) ∧
    min ((1/2)*sqrt (V F.M T N)) (sqrt (V F.M T N*E₂ F.M T N)) ≤ 3*(T+1)*F.M/N := by
  have he (x : E ⊕ Pterm) : terminalTest h x ∈ Icc 0 1 := by
    cases x with
    | inl x => exact ⟨le_rfl,zero_le_one⟩
    | inr b => exact hh b
  exact ⟨A.mse I _ he, A.bias I _ he, bias_rate F.M F.one_le_M T N I.positiveN⟩

end Dynamics


/-- A confidence interval avoiding one half fixes the median-probability decision. -/
theorem median_decision {x p ε : ℝ} (h : |x-p| ≤ ε) (gap : ε < |p-1/2|) :
    (1/2 < x ↔ 1/2 < p) ∧ (x < 1/2 ↔ p < 1/2) := by
  obtain ⟨hl,hu⟩ := abs_le.mp h
  rcases lt_abs.mp gap with hp | hp <;> constructor <;> constructor <;> intro _ <;> linarith

end SmcBvs.Thm4.AbstractFK
