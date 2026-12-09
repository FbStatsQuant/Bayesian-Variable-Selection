import SmcBvs.Dist.LemmaX.Defs
import SmcBvs.Dist.LemmaX.Asymp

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

theorem bplus_pos {M : ℝ} (hM : 0 ≤ M) : 0 < bplus M := by
  unfold bplus b0; positivity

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
end Par

/-- `ε₁ = 2√(t/N) + 2t/N`, `N = n − 1`. -/
def eps1 (n : ℕ) (t : ℝ) : ℝ := 2 * Real.sqrt (t / ((n : ℝ) - 1)) + 2 * t / ((n : ℝ) - 1)

/-- `ε₂ = ε₁ + (C_A′ C_m + 4) t log n / N`. -/
def eps2 (P : Par) (n : ℕ) (t : ℝ) : ℝ :=
  eps1 n t + (P.CAp * P.Cm + 4) * t * Real.log n / ((n : ℝ) - 1)

/-- `1 + ε₃ = (n + 0.02) / (N (1 − ε₂))`. -/
def eps3 (P : Par) (n : ℕ) (t : ℝ) : ℝ :=
  ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - eps2 P n t)) - 1

/-- The `n₀` conditions (a)–(g) of X.md l.63–78: in (d) `c_D` is replaced by `min c_D 1` (X.md's "WLOG `c_D ≤ 1`", l.20; with `c_D > 1`, (d) alone
would not give `n ≥ 2s`); the `t`-dependent ones (b), (c), (e) are imposed for all
`t ∈ (0, √n]`, which is how "at `t = n^{1−κ₀}`, hence for all smaller `t`" is used (each is monotone in `t`). -/
def N0Cond (P : Par) (n : ℕ) : Prop :=
  Real.exp 8 ≤ n ∧
  (∀ t : ℝ, 0 < t → t ≤ Real.sqrt n →
    eps1 n t + 12 * t / ((n : ℝ) - 1) ≤ 1 / 2 ∧
    eps2 P n t < 1 ∧ eps3 P n t ≤ 1 / (8 * P.A + 2) ∧
    P.bbar + P.B + ((n : ℝ) - 1) * (1 + eps1 n t) ≤ 2 * ((n : ℝ) - 1) ∧
    t ≤ 8 * n / P.Lam) ∧
  Real.exp P.s * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * (min P.cD 1) ^ (-(1 : ℝ) / 2) ≤ (n : ℝ) ^ ((1 : ℝ) / 8) ∧
  P.Cv * (n : ℝ) ^ (-(1 : ℝ) / 4) ≤ 1 ∧
  2 * csharp P.M * Real.exp (1 + P.B / 2) ≤ Real.sqrt n

theorem Par.CAp_pos (P : Par) : 0 < P.CAp := by unfold Par.CAp; linarith [P.hA]

theorem Par.Cm_nonneg (P : Par) : 0 ≤ P.Cm := by
  unfold Par.Cm
  have hl := Real.log_pos (by norm_num : (1 : ℝ) < 2)
  have h1 : 0 ≤ (P.s : ℝ) * (P.A + 2) + 5 :=
    add_nonneg (mul_nonneg (Nat.cast_nonneg _) (by linarith [P.hA])) (by norm_num)
  positivity

theorem Par.Lam_pos (P : Par) : 0 < P.Lam := by
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  unfold Par.Lam
  exact lt_of_lt_of_le (by positivity : (0 : ℝ) < 48 / Real.log 2)
    (le_trans (le_max_right _ _) (le_max_right _ _))

theorem eps1_le {n : ℕ} (hn : 2 ≤ n) {t : ℝ} (ht : t ≤ Real.sqrt n) :
    eps1 n t ≤ 2 * Real.sqrt (2 * (1 / Real.sqrt n)) + 4 * (1 / Real.sqrt n) := by
  unfold eps1
  have h := t_div_N_le hn ht
  have h2 : 2 * t / ((n : ℝ) - 1) ≤ 2 * (2 * (1 / Real.sqrt n)) := by
    rw [mul_div_assoc]; linarith
  have h3 : Real.sqrt (t / ((n : ℝ) - 1)) ≤ Real.sqrt (2 * (1 / Real.sqrt n)) :=
    Real.sqrt_le_sqrt h
  linarith

theorem eps2_le (P : Par) {n : ℕ} (hn : 2 ≤ n) {t : ℝ} (ht : t ≤ Real.sqrt n) :
    eps2 P n t ≤ 2 * Real.sqrt (2 * (1 / Real.sqrt n)) + 4 * (1 / Real.sqrt n)
      + (P.CAp * P.Cm + 4) * 2 * (Real.log n / Real.sqrt n) := by
  unfold eps2
  have h1 := eps1_le hn ht
  have h := t_div_N_le hn ht
  have hK : 0 ≤ P.CAp * P.Cm + 4 := by
    have := P.CAp_pos; have := P.Cm_nonneg; positivity
  have hlog : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have : (P.CAp * P.Cm + 4) * t * Real.log n / ((n : ℝ) - 1)
      = (P.CAp * P.Cm + 4) * (t / ((n : ℝ) - 1)) * Real.log n := by ring
  rw [this]
  have h4 : (P.CAp * P.Cm + 4) * (t / ((n : ℝ) - 1)) * Real.log n
      ≤ (P.CAp * P.Cm + 4) * (2 * (1 / Real.sqrt n)) * Real.log n :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h hK) hlog
  have h5 : (P.CAp * P.Cm + 4) * (2 * (1 / Real.sqrt n)) * Real.log n
      = (P.CAp * P.Cm + 4) * 2 * (Real.log n / Real.sqrt n) := by ring
  linarith

/-- Existence of `n₀` ("such an `n₀` exists because each condition holds for all large `n`", X.md l.62).
Each of (a)–(g) is an elementary `n → ∞` statement; the `t`-uniform ones are bounded using `t ≤ √n`. -/
theorem exists_n0 (P : Par) : ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n → N0Cond P n := by
  have hK : 0 ≤ P.CAp * P.Cm + 4 := by
    have := P.CAp_pos; have := P.Cm_nonneg; positivity
  set K2 := P.CAp * P.Cm + 4 with hK2
  set a : ℕ → ℝ := fun n => 2 * Real.sqrt (2 * (1 / Real.sqrt n)) + 4 * (1 / Real.sqrt n) with ha_def
  set b : ℕ → ℝ := fun n => a n + K2 * 2 * (Real.log n / Real.sqrt n) with hb_def
  have hr := tendsto_inv_sqrt_nat
  have ha : Filter.Tendsto a Filter.atTop (nhds 0) := by
    have h1 := (tendsto_const_nhds (x := (2 : ℝ))).mul hr
    have h2 := h1.sqrt
    have h3 := ((tendsto_const_nhds (x := (2 : ℝ))).mul h2).add
      ((tendsto_const_nhds (x := (4 : ℝ))).mul hr)
    rw [show (2 : ℝ) * Real.sqrt (2 * 0) + 4 * 0 = 0 by simp] at h3
    exact h3
  have hb : Filter.Tendsto b Filter.atTop (nhds 0) := by
    have := ha.add ((tendsto_const_nhds (x := K2 * 2)).mul tendsto_log_div_sqrt_nat)
    simpa using this
  have ha24 : Filter.Tendsto (fun n : ℕ => a n + 24 * (1 / Real.sqrt n)) Filter.atTop (nhds 0) := by
    simpa using ha.add ((tendsto_const_nhds (x := (24 : ℝ))).mul hr)
  set η : ℝ := 1 / (8 * P.A + 2) with hη
  have hηpos : 0 < η := by rw [hη]; have := P.hA; positivity
  have hF : Filter.Tendsto
      (fun n : ℕ => ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - b n)) - 1) Filter.atTop (nhds 0) := by
    have hN : Filter.Tendsto (fun n : ℕ => (n : ℝ) - 1) Filter.atTop Filter.atTop := by
      simpa [sub_eq_add_neg] using
        Filter.tendsto_atTop_add_const_right Filter.atTop (-1 : ℝ) tendsto_natCast_atTop_atTop
    have hq : Filter.Tendsto (fun n : ℕ => ((n : ℝ) + 0.02) / ((n : ℝ) - 1)) Filter.atTop (nhds 1) := by
      have h1 : Filter.Tendsto (fun n : ℕ => 1 + 1.02 * (1 / ((n : ℝ) - 1))) Filter.atTop
          (nhds (1 + 1.02 * 0)) :=
        tendsto_const_nhds.add (tendsto_const_nhds.mul (tendsto_const_nhds.div_atTop hN))
      rw [mul_zero, add_zero] at h1
      refine h1.congr' ?_
      filter_upwards [Filter.eventually_ge_atTop 2] with n hn
      have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
      have : (n : ℝ) - 1 ≠ 0 := by linarith
      field_simp
      ring
    have h2 := hq.div ((tendsto_const_nhds (x := (1 : ℝ))).sub hb) (by norm_num)
    have h3 := h2.sub_const 1
    refine (by simpa using h3 : Filter.Tendsto _ _ _).congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 2] with n hn
    have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have : (n : ℝ) - 1 ≠ 0 := by linarith
    rw [div_div]
  have e0 : ∀ᶠ n : ℕ in Filter.atTop, 2 ≤ n := Filter.eventually_ge_atTop 2
  have ea : ∀ᶠ n : ℕ in Filter.atTop, Real.exp 8 ≤ (n : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_ge_atTop _
  have e1 : ∀ᶠ n : ℕ in Filter.atTop, a n + 24 * (1 / Real.sqrt n) ≤ 1 / 2 :=
    ha24.eventually (Iic_mem_nhds (by norm_num))
  have e2 : ∀ᶠ n : ℕ in Filter.atTop, b n ≤ 1 / 2 := hb.eventually (Iic_mem_nhds (by norm_num))
  have e3 : ∀ᶠ n : ℕ in Filter.atTop, ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - b n)) - 1 ≤ η :=
    hF.eventually (Iic_mem_nhds hηpos)
  have e5 : ∀ᶠ n : ℕ in Filter.atTop, 2 * (P.bbar + P.B) + 1 ≤ (n : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_ge_atTop _
  have e6 : ∀ᶠ n : ℕ in Filter.atTop, P.Lam / 8 ≤ Real.sqrt n := tendsto_sqrt_nat.eventually_ge_atTop _
  have e7 : ∀ᶠ n : ℕ in Filter.atTop,
      Real.exp P.s * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * (min P.cD 1) ^ (-(1 : ℝ) / 2) ≤ (n : ℝ) ^ ((1 : ℝ) / 8) :=
    (tendsto_rpow_nat (by norm_num : (0 : ℝ) < 1 / 8)).eventually_ge_atTop _
  have e8 : ∀ᶠ n : ℕ in Filter.atTop, P.Cv * (n : ℝ) ^ (-(1 : ℝ) / 4) ≤ 1 := by
    have h := (tendsto_rpow_neg_nat (by norm_num : (0 : ℝ) < 1 / 4)).const_mul P.Cv
    rw [mul_zero] at h
    filter_upwards [h.eventually (Iic_mem_nhds (by norm_num : (0 : ℝ) < 1))] with n hn
    have : (-(1 : ℝ) / 4) = -(1 / 4) := by ring
    rw [this]; exact hn
  have e9 : ∀ᶠ n : ℕ in Filter.atTop, 2 * csharp P.M * Real.exp (1 + P.B / 2) ≤ Real.sqrt n :=
    tendsto_sqrt_nat.eventually_ge_atTop _
  obtain ⟨n0, h⟩ := Filter.eventually_atTop.mp
    (e0.and (ea.and (e1.and (e2.and (e3.and (e5.and (e6.and (e7.and (e8.and e9)))))))))
  refine ⟨n0, fun n hn => ?_⟩
  obtain ⟨h0, hea, h1, h2, h3, h5, h6, h7, h8, h9⟩ := h n hn
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast h0
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have hrn : 0 ≤ 1 / Real.sqrt (n : ℝ) := by positivity
  have hsq : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr (by linarith)
  refine ⟨hea, fun t ht0 htn => ?_, h7, h8, h9⟩
  have hε1 := eps1_le h0 htn
  have hε2 := eps2_le P h0 htn
  have htN := t_div_N_le h0 htn
  have hε2b : eps2 P n t ≤ b n := hε2
  have hab : a n ≤ 1 / 2 := by linarith
  have hε2lt : eps2 P n t < 1 := by linarith
  refine ⟨?_, hε2lt, ?_, ?_, ?_⟩
  · have : 12 * t / ((n : ℝ) - 1) = 12 * (t / ((n : ℝ) - 1)) := by ring
    rw [this]
    have : eps1 n t ≤ a n := hε1
    linarith
  · have hden : ((n : ℝ) - 1) * (1 - b n) ≤ ((n : ℝ) - 1) * (1 - eps2 P n t) :=
      mul_le_mul_of_nonneg_left (by linarith) hN.le
    have hpos : 0 < ((n : ℝ) - 1) * (1 - b n) := mul_pos hN (by linarith)
    have : ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - eps2 P n t))
        ≤ ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - b n)) :=
      div_le_div_of_nonneg_left (by linarith) hpos hden
    unfold eps3
    linarith
  · have : eps1 n t ≤ a n := hε1
    have h5' : P.bbar + P.B ≤ ((n : ℝ) - 1) / 2 := by linarith
    have : ((n : ℝ) - 1) * eps1 n t ≤ ((n : ℝ) - 1) * (1 / 2) :=
      mul_le_mul_of_nonneg_left (by linarith) hN.le
    nlinarith
  · have hss : Real.sqrt (n : ℝ) * Real.sqrt n = n := Real.mul_self_sqrt (by linarith)
    have hL := P.Lam_pos
    rw [le_div_iff₀ hL]
    have : Real.sqrt (n : ℝ) * P.Lam ≤ Real.sqrt n * (8 * Real.sqrt n) :=
      mul_le_mul_of_nonneg_left (by linarith) hsq.le
    nlinarith

/-- The (single) `n₀`. -/
def Par.n0 (P : Par) : ℕ := Classical.choose (exists_n0 P)

end SmcBvs.LX
