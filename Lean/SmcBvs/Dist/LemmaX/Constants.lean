import SmcBvs.Dist.LemmaX.Defs

/-!
# Lemma X: parameters, constants (X.md §0) and the `n₀` conditions

Source: `Theory_work/Wave3/W3-DIST/lemmas/X.md` §0 (l.28–59: the constants; l.61–78: `n₀` (a)–(g)).
Unit noise `σ = 1`, `κ₀ = ½` (so `n^{−κ₀} = n^{−1/2}`, `t ≤ √n`), `N = n − 1`, `B = M + M′`.
The constants depend only on the bundle `Par = (s, A, M, M′, c_D)`; never on the design.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs.LX

/-- The parameters `(s, A, M, M′, c_D)` of Lemma X, with the standing sign conditions. -/
structure Par where
  s : ℕ
  A : ℝ
  M : ℝ
  M' : ℝ
  cD : ℝ
  hA : 1 ≤ A
  hM : 0 ≤ M
  hM' : 0 ≤ M'
  hcD : 0 < cD

/-- `C_d = 34` (X.md l.37, [v0.4]). -/
def Cd : ℝ := 34

/-- The rate endpoints of `𝓑_n`: `b₋ = b₀σ²/2` ([P1] l.58; `σ = 1`). -/
def bminus : ℝ := b0 / 2

/-- `b₊ = b₀(2(σ² + M) + 1)` ([P1] l.58; `σ = 1`). -/
def bplus (M : ℝ) : ℝ := b0 * (2 * (1 + M) + 1)

/-- `κ = (b₊/b₋)^{0.51}` ([P1] l.58). -/
def kappa (M : ℝ) : ℝ := (bplus M / bminus) ^ (a0 + 1 / 2)

/-- `c_IG = min_{v∈[σ²,2σ²]} IG(v; 0.51, b₊)` ([P1] lem:den, l.324; `σ = 1`). -/
def cIG (M : ℝ) : ℝ := sInf ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 : ℝ) 2)

/-- `c♯ = κ² / (c_IG σ²)` (X.md l.27; `σ = 1`). -/
def csharp (M : ℝ) : ℝ := kappa M ^ 2 / cIG M

namespace Par
variable (P : Par)

/-- `B = M + M′`. -/
def B : ℝ := P.M + P.M'
/-- `C_A′ = 4A + 6`. -/
def CAp : ℝ := 4 * P.A + 6
/-- `C_m = 2s + 1 + (s(A+2)+5)/log 2`. -/
def Cm : ℝ := 2 * P.s + 1 + (P.s * (P.A + 2) + 5) / Real.log 2
/-- `C_x = (A+1) C_d + 2`. -/
def Cx : ℝ := (P.A + 1) * Cd + 2
/-- `C_P = C_A′ C_d + 4`. -/
def CP : ℝ := P.CAp * Cd + 4
/-- `Λ = max{32 C_x, 8 C_P, 8B/σ², 48/log 2}`. -/
def Lam : ℝ := max (max (32 * P.Cx) (8 * P.CP)) (max (8 * P.B) (48 / Real.log 2))
/-- `C_Q = C_P + 2√(2 C_x Λ) + Λ`. -/
def CQ : ℝ := P.CP + 2 * Real.sqrt (2 * P.Cx * P.Lam) + P.Lam
/-- `b̄ = 0.04 (M + σ²)`. -/
def bbar : ℝ := 0.04 * (P.M + 1)
/-- `C_β = b̄/σ² + 5 + C_Q`. -/
def Cbeta : ℝ := P.bbar + 5 + P.CQ
/-- `C_v = 2 (C_β + 6)`. -/
def Cv : ℝ := 2 * (P.Cbeta + 6)
/-- `C = max{4(2C_d + 4 + C_P + Λ), C_v}` (X.md l.39). -/
def C : ℝ := max (4 * (2 * Cd + 4 + P.CP + P.Lam)) P.Cv
/-- `λ = (4A+1)/(4A+2)`. -/
def lam : ℝ := (4 * P.A + 1) / (4 * P.A + 2)
/-- `C₅ = 2·4^{s+1} e^{3B/(2σ²)} (8A+4)^{s/2}` (X.md l.41, [v0.4]). -/
def C5 : ℝ := 2 * 4 ^ (P.s + 1) * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ ((P.s : ℝ) / 2)
/-- `M₀ = max{16, (A+1)s, log C₅}`. -/
def M0 : ℝ := max (max 16 ((P.A + 1) * P.s)) (Real.log P.C5)

end Par

/-- `ε₁ = 2√(t/N) + 2t/N`, `N = n − 1`. -/
def eps1 (n : ℕ) (t : ℝ) : ℝ := 2 * Real.sqrt (t / ((n : ℝ) - 1)) + 2 * t / ((n : ℝ) - 1)

/-- `ε₂ = ε₁ + (C_A′ C_m + 4) t log n / N`. -/
def eps2 (P : Par) (n : ℕ) (t : ℝ) : ℝ :=
  eps1 n t + (P.CAp * P.Cm + 4) * t * Real.log n / ((n : ℝ) - 1)

/-- `1 + ε₃ = (n + 0.02) / (N (1 − ε₂))`. -/
def eps3 (P : Par) (n : ℕ) (t : ℝ) : ℝ :=
  ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - eps2 P n t)) - 1

/-- The `n₀` conditions (a)–(g) of X.md l.63–78: the `t`-dependent ones (b), (c), (e) are imposed for all
`t ∈ (0, √n]`, which is how "at `t = n^{1−κ₀}`, hence for all smaller `t`" is used (each is monotone in `t`). -/
def N0Cond (P : Par) (n : ℕ) : Prop :=
  Real.exp 8 ≤ n ∧
  (∀ t : ℝ, 0 < t → t ≤ Real.sqrt n →
    eps1 n t + 12 * t / ((n : ℝ) - 1) ≤ 1 / 2 ∧
    eps2 P n t < 1 ∧ eps3 P n t ≤ 1 / (8 * P.A + 2) ∧
    P.bbar + P.B + ((n : ℝ) - 1) * (1 + eps1 n t) ≤ 2 * ((n : ℝ) - 1) ∧
    t ≤ 8 * n / P.Lam) ∧
  Real.exp P.s * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * P.cD ^ (-(1 : ℝ) / 2) ≤ (n : ℝ) ^ ((1 : ℝ) / 8) ∧
  P.Cv * (n : ℝ) ^ (-(1 : ℝ) / 4) ≤ 1 ∧
  2 * csharp P.M * Real.exp (1 + P.B / 2) ≤ Real.sqrt n

/-- Existence of `n₀` ("such an `n₀` exists because each condition holds for all large `n`", X.md l.62).
**Sorry**: each of (a)–(g) is an elementary `n → ∞` statement; the `t`-uniform ones are monotone in `t`. -/
theorem exists_n0 (P : Par) : ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n → N0Cond P n := by
  sorry

/-- The (single) `n₀`. -/
def Par.n0 (P : Par) : ℕ := Classical.choose (exists_n0 P)

theorem Par.n0_spec (P : Par) {n : ℕ} (h : P.n0 ≤ n) : N0Cond P n :=
  Classical.choose_spec (exists_n0 P) n h

theorem Par.C_pos (P : Par) : 0 < P.C := by
  have h1 : (0 : ℝ) < Cd := by unfold Cd; norm_num
  have hA : 0 < P.A := by linarith [P.hA]
  have hCAp : 0 < P.CAp := by unfold Par.CAp; linarith
  have hCP : 0 < P.CP := by unfold Par.CP; positivity
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hLam : 0 < P.Lam := by
    unfold Par.Lam
    exact lt_of_lt_of_le (by positivity : (0 : ℝ) < 48 / Real.log 2)
      (le_trans (le_max_right _ _) (le_max_right _ _))
  unfold Par.C
  exact lt_of_lt_of_le (by positivity) (le_max_left _ _)

theorem Par.M0_ge (P : Par) : 16 ≤ P.M0 :=
  le_trans (le_max_left _ _) (le_max_left _ _)

/-- `d_t = s₀ + ⌈32 t / log n⌉` (`C′ = 32`). -/
def dt (n s0 : ℕ) (t : ℝ) : ℕ := s0 + ⌈32 * t / Real.log n⌉₊

/-- The size cut `m_n(t)` of the instance (`K = capK n p`). -/
def mn (n p : ℕ) (β : Fin p → ℝ) (t : ℝ) : ℕ := mcut n p (supSize β) (capK n p) t

/-- The hypotheses of Lemma X as one bundle (design side, range of `(n, t)`), shared by all sub-lemmas.
The fields are exactly the hypotheses of the lead-fixed `lemmaX`; `n₀`, `M₀` are those of `Par`. -/
structure Setting (P : Par) (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) : Prop where
  n0_le : P.n0 ≤ n
  t_lo : P.M0 * Real.log n ≤ t
  t_hi : t ≤ Real.sqrt n
  two_le_p : 2 ≤ p
  p_le : (p : ℝ) ≤ (n : ℝ) ^ P.A
  supp_le : supSize β ≤ P.s
  nonconst : ∀ j, ¬ IsConstVec (xcol (DX X) j)
  mu_le : ∑ i, muVec (DX X) β i ^ 2 ≤ n * P.M
  theta_le : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * P.M'
  nd : NDAvg n (Xmat (DX X)) (suppF β) P.cD (mn n p β t)

/-- **Sorry (X.md imprecision, flagged).** `S₀ = supp β ∈ Ω`: X.md uses `S₀ ∈ Ω` (e.g. §3 Step 4, §4
"`S₀ ∈ Ω`") without saying where `s₀ ≤ K = min(p, ⌊n/2⌋)` comes from; it follows from (a), (d) (`n^{1/8} ≥ e^s`
gives `n ≥ e^{8s} ≥ 2s`) and `s₀ ≤ s`, `s₀ ≤ p`. -/
theorem Setting.suppF_mem_Omega {P : Par} {n p : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) (ε : Fin n → ℝ) : suppF β ∈ Omega (noiseData X β ε) := by
  sorry

end SmcBvs.LX
