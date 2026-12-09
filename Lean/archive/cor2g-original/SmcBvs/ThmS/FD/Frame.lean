import SmcBvs.ThmS.FD.Defs
import SmcBvs.Dist.LemmaX.Moment
import SmcBvs.Dist.LemmaX.SizeAux
import SmcBvs.Dist.LemmaX.NoiseAux
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.Prior.Lemmas
import SmcBvs.Dist.Dist1.Noise

/-!
# Theorem FD (`THM2.md` §4 Part C): the frame of Part C (W1, skeleton)

Notation shared by all Part C files (`ThmS/FD/*.lean`). Worker-fixed (W1): the definitions and statements of this
file are the interface the Part C proof files consume; change them only through the lead.

**Contrast coordinates without `U`.** As in Lemma X (`Dist/LemmaX/Contrast.lean`), every THM2 quantity in the
contrast coordinates `Uᵀ(·) ∈ ℝ^N` is written as an `ℝⁿ` quantity of the *centred* vectors: `y_c` is
`ycen (noiseData X β ε) = μ + Cε` (`LX.ycen_noise`), `e_c` is `eC ε = Cε`, and the projection `P_T` onto
`col(X_{c,T})` is the `n × n` projection `PT X T = colProj (X_T)` onto the span of the centred standardised columns
(`U P_T^c Uᵀ = PT X T`, so all norms agree). `Q^c_T` is `LX.Qc D T = Qscore n (X_T) y_c`, `b = b₀ s_y²` is `bsc`,
`ℓ` is `LX.ell` (normalised prior `ϖ`; every ratio equals THM2's), `ℓ(S)/ℓ(T)` is `lr`.

**`δ_n` is replaced by a `p`-free upper bound** (W1 route note): `deltaN s₀ A n = 3√(log n/N) + C_A C_m (log n)²/N`
with `C_m = CmF s₀ A` and `m♯ + s₀ ≤ C_m log n` (`msharp_add_le`); this is THM2's own bound on `δ_n` ("`δ_n log n`
… bounded by sequences that tend to 0"), used as the definition, so that `υ_n`, `ε_n`, `q_n` and all `n₀` conditions
depend only on `(s₀, A, M, φ₀, g₀, c)` and `n`. Lemma C.4(b) holds with it (it is larger than THM2's `δ_n`).
`C_m` is enlarged from THM2's `2s₀+1+(s₀A+(s₀+2)/2)/log 2` to absorb the `log(2p)`, `log(n+1)` of the R4 cutoff.

**The `n₀` conditions** are bundled in `NCond` (THM2 "The threshold `n₀`", with `δ_n`, `ε_n`, `q_n` as above), and
all hypotheses of Part C at a given `n` in `FDHyp`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (ell eC Qc ycen f0 mcB Bev Nm kappa bminus bplus cmarg)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-! ## Vectors, projections, scores -/

/-- `‖v‖²`. -/
def sq (v : Fin n → ℝ) : ℝ := v ⬝ᵥ v

/-- `X_T`: the columns `T` of the standardised design (centred, `‖x_j‖² = N` for non-constant columns). -/
def XT (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) : Matrix (Fin n) T ℝ := colSub (Xmat (DX X)) T

/-- `P_T`: the orthogonal projection of `ℝⁿ` onto `col(X_T)` (`P_∅ = 0`). -/
def PT (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) : Matrix (Fin n) (Fin n) ℝ := colProj (XT X T)

/-- `y_c = C yʳ` (response units; `= μ + Cε`, `LX.ycen_noise`). -/
def yc (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Fin n → ℝ := ycen (noiseData X β ε)

/-- `b = b₀ s_y²`. -/
def bsc (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ := b0 * sy (noiseData X β ε) ^ 2

/-- `t_T = y_cᵀ 𝖬_T y_c`. -/
def tS (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (T : Finset (Fin p)) : ℝ :=
  yc X β ε ⬝ᵥ Msmooth n (XT X T) *ᵥ yc X β ε

/-- `ℓ(S)/ℓ(T)` (`LX.ell`, normalised prior; the normalisation cancels). -/
def lr (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S T : Finset (Fin p)) : ℝ :=
  ell (noiseData X β ε) S / ell (noiseData X β ε) T

/-- `χ²_J = ‖(P_{S₀∪J} − P_{S₀}) e_c‖²`. -/
def chiJ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (J : Finset (Fin p)) : ℝ :=
  sq ((PT X (suppF β ∪ J) - PT X (suppF β)) *ᵥ eC ε)

/-- `N_S = ‖(P_{S'} − P_S) e_c‖²`, `S' = S ∪ S₀`. -/
def NS (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) : ℝ :=
  sq ((PT X (S ∪ suppF β) - PT X S) *ᵥ eC ε)

/-- `V_S = ‖(P_{S'} − P_S) y_c‖²`, `S' = S ∪ S₀`. -/
def VS (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) : ℝ :=
  sq ((PT X (S ∪ suppF β) - PT X S) *ᵥ yc X β ε)

/-- `Δ_S = ‖(I − P_S) μ_c‖²`. -/
def DeltaS (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p)) : ℝ :=
  sq ((1 - PT X S) *ᵥ muVec (DX X) β)

/-- `E_n = 2b + ‖e_c‖² + (2/(n+1)) ‖y_c‖²` (Lemma C.4(c)). -/
def En (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ :=
  2 * bsc X β ε + sq (eC ε) + 2 / ((n : ℝ) + 1) * sq (yc X β ε)

/-! ## Deterministic sequences and constants (functions of `(s₀, A, M, φ₀, g₀)` and `n` only) -/

/-- `C_A = 8 + 3A`. -/
def CAF (A : ℝ) : ℝ := 8 + 3 * A

/-- `τ_j = C_A j log n`. -/
def tauJ (A : ℝ) (n j : ℕ) : ℝ := CAF A * j * Real.log n

/-- `C_m` with `m♯ + s₀ ≤ C_m log n` (see the module docstring). -/
def CmF (s0 : ℕ) (A : ℝ) : ℝ := 4 * (s0 : ℝ) + 2 + ((s0 : ℝ) * A + ((s0 : ℝ) + 2) / 2) / Real.log 2

/-- `η_n = 1/((n+1) N φ₀²)`. -/
def etaN (φ0 : ℝ) (n : ℕ) : ℝ := 1 / (((n : ℝ) + 1) * (((n : ℝ) - 1) * φ0 ^ 2))

/-- `δ_n` (`p`-free form, module docstring) `= 3√(log n/N) + C_A C_m (log n)²/N`. -/
def deltaN (s0 : ℕ) (A : ℝ) (n : ℕ) : ℝ :=
  3 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) + CAF A * CmF s0 A * Real.log n ^ 2 / ((n : ℝ) - 1)

/-- `δ''_n = 3√(log n/N) + (12b₀+8)(M+1)/N`. -/
def delta2N (M : ℝ) (n : ℕ) : ℝ :=
  3 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) + (12 * b0 + 8) * (M + 1) / ((n : ℝ) - 1)

/-- `ρ_n = 8(M+1)/(N φ₀²)`. -/
def rhoN (M φ0 : ℝ) (n : ℕ) : ℝ := 8 * (M + 1) / (((n : ℝ) - 1) * φ0 ^ 2)

/-- `υ_n = (1 + (2a₀n+1)/(n²−1))/(1 − δ_n)` (`2a₀ = 0.02`). -/
def upsN (s0 : ℕ) (A : ℝ) (n : ℕ) : ℝ :=
  (1 + (2 * a0 * n + 1) / ((n : ℝ) ^ 2 - 1)) / (1 - deltaN s0 A n)

/-- `ε_n = (υ_n − 1) C_A log n / 2`. -/
def epsN (s0 : ℕ) (A : ℝ) (n : ℕ) : ℝ := (upsN s0 A n - 1) * CAF A * Real.log n / 2

/-- `q_n = [e C_A log n /(4(n+1)) (1 + 1/g₀) e^{2ε_n}]^{1/2}`. -/
def qN (s0 : ℕ) (A g0 : ℝ) (n : ℕ) : ℝ :=
  Real.sqrt (Real.exp 1 * CAF A * Real.log n / (4 * ((n : ℝ) + 1)) * (1 + 1 / g0) *
    Real.exp (2 * epsN s0 A n))

/-- `c_q = √(e C_A (1 + 1/g₀))`. -/
def cqF (A g0 : ℝ) : ℝ := Real.sqrt (Real.exp 1 * CAF A * (1 + 1 / g0))

/-! ## The `n₀` conditions and the bundled hypotheses -/

/-- **The `n₀` conditions** (THM2 "The threshold `n₀`"; `δ_n`, `ε_n`, `q_n` in the `p`-free form). Each holds for
all large `n` (`Main.exists_n0FD`). -/
structure NCond (s0 : ℕ) (A M φ0 g0 c : ℝ) (n : ℕ) : Prop where
  n16 : 16 ≤ n
  logN : 4 * Real.log n ≤ (n : ℝ) - 1
  sqrtLog : 3 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) ≤ 1
  delta : deltaN s0 A n ≤ 1 / 2
  floor1 : 1 ≤ ((n : ℝ) - 1) * φ0 ^ 2
  delta2 : delta2N M n ≤ 1
  rho : rhoN M φ0 n ≤ 1
  eps : Real.exp (2 * epsN s0 A n) ≤ 4
  q : qN s0 A g0 n ≤ 1 / 2
  /-- `n ≥ c/(c − L_*)`, i.e. `(1 − 1/n) c ≥ L_*` -/
  sig : Lstar s0 A ≤ (1 - 1 / (n : ℝ)) * c
  /-- `n/5 ≥ (s₀(A+1)+2) log n` -/
  prior : ((s0 : ℝ) * (A + 1) + 2) * Real.log n ≤ (n : ℝ) / 5

/-- All hypotheses of Part C at sample size `n`: the constants of Theorem FD, the `n₀` conditions, `2 ≤ p ≤ n^A`,
and the class `𝒳_n(p)`. -/
structure FDHyp (s0 : ℕ) (A M φ0 g0 c : ℝ) (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : Prop where
  hs0 : 1 ≤ s0
  hA : 1 ≤ A
  hM : 0 ≤ M
  hφ0 : 0 < φ0
  hφ1 : φ0 ≤ 1
  hg0 : 0 < g0
  hc : Lstar s0 A < c
  nc : NCond s0 A M φ0 g0 c n
  hp : 2 ≤ p
  hpA : (p : ℝ) ≤ (n : ℝ) ^ A
  cl : FDClass n p s0 A M φ0 g0 X β

/-! ## Basic facts of the frame -/

/-- The standardised design of the noise data is that of the raw design. -/
theorem Aof_noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (T : Finset (Fin p)) :
    Aof (noiseData X β ε) T = XT X T := by
  rfl

/-- `Ω` and `ϖ` of the noise data do not depend on the response. -/
theorem Omega_noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    Omega (noiseData X β ε) = Omega (DX X) ∧
      ∀ S, modelPrior (noiseData X β ε) S = modelPrior (DX X) S := by
  exact ⟨rfl, fun _ => rfl⟩

/-- With no constant column, `Ω = {S : |S| ≤ K}`. -/
theorem mem_Omega_iff {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (S : Finset (Fin p)) : S ∈ Omega (DX X) ↔ S.card ≤ capK n p := by
  classical
  have hret : retained (DX X) = Finset.univ := by
    unfold retained; exact Finset.filter_true_of_mem fun j _ => hnc j
  have hpret : pret (DX X) = p := by unfold pret; rw [hret]; simp
  unfold Omega
  rw [hret, hpret]
  simp

/-- `m♯ + s₀ ≤ C_m log n` (Lemma A.5(d) for the R4 cutoff; `p ≤ n^A`). -/
theorem msharp_add_le {s0 : ℕ} {A : ℝ} (hA : 1 ≤ A) (hn : 3 ≤ n) (hp : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) :
    ((msharp n p s0 : ℕ) : ℝ) + s0 ≤ CmF s0 A * Real.log n := by
  have hn3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hL1 : 1 ≤ Real.log n := by
    rw [Real.le_log_iff_exp_le (by linarith)]
    have := Real.exp_one_lt_d9; linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast (by omega : 1 ≤ p)
  have hlogp : Real.log p ≤ A * Real.log n := by
    have := Real.log_le_log hp0 hpA
    rwa [Real.log_rpow (by linarith)] at this
  have hlog2p : Real.log (2 * (p : ℝ)) = Real.log 2 + Real.log p :=
    Real.log_mul (by norm_num) hp0.ne'
  have hlogn1 : Real.log ((n : ℝ) + 1) ≤ Real.log 2 + Real.log n := by
    rw [← Real.log_mul (by norm_num) (by linarith)]
    exact Real.log_le_log (by linarith) (by linarith)
  have hs0 : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have hlp0 : 0 ≤ Real.log (2 * (p : ℝ)) := Real.log_nonneg (by linarith)
  have hln0 : 0 ≤ Real.log ((n : ℝ) + 1) := Real.log_nonneg (by linarith)
  set x : ℝ := ((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
    + 3 * 0) / Real.log 2 with hx
  have hx0 : 0 ≤ x := by
    rw [hx]
    apply div_nonneg _ hl2.le
    have : (0 : ℝ) ≤ ((s0 : ℝ) + 2) / 2 := by positivity
    have h1 := mul_nonneg hs0 hlp0
    have h2 := mul_nonneg this hln0
    linarith
  have hm : (msharp n p s0 : ℝ) ≤ s0 + x + 1 := by
    have h1 : msharp n p s0 ≤ s0 + ⌈x⌉₊ := by unfold msharp mcut; exact min_le_right _ _
    have h2 : (⌈x⌉₊ : ℝ) < x + 1 := Nat.ceil_lt_add_one hx0
    have h1' : (msharp n p s0 : ℝ) ≤ (s0 : ℝ) + (⌈x⌉₊ : ℝ) := by exact_mod_cast h1
    linarith
  set K : ℝ := ((s0 : ℝ) * A + ((s0 : ℝ) + 2) / 2) / Real.log 2 with hK
  have hxle : x ≤ (s0 : ℝ) + ((s0 : ℝ) + 2) / 2 + K * Real.log n := by
    rw [hx, div_le_iff₀ hl2, hlog2p]
    have e : ((s0 : ℝ) + ((s0 : ℝ) + 2) / 2 + K * Real.log n) * Real.log 2 =
        ((s0 : ℝ) + ((s0 : ℝ) + 2) / 2) * Real.log 2 +
          ((s0 : ℝ) * A + ((s0 : ℝ) + 2) / 2) * Real.log n := by
      rw [hK]; field_simp
    rw [e]
    have h1 := mul_le_mul_of_nonneg_left hlogp hs0
    have h2 := mul_le_mul_of_nonneg_left hlogn1 (by positivity : (0 : ℝ) ≤ ((s0 : ℝ) + 2) / 2)
    nlinarith
  have hK0 : 0 ≤ K := by
    rw [hK]; apply div_nonneg _ hl2.le
    have : 0 ≤ (s0 : ℝ) * A := mul_nonneg hs0 (by linarith)
    positivity
  unfold CmF
  rw [← hK]
  have h4 : (4 * (s0 : ℝ) + 2) * 1 ≤ (4 * (s0 : ℝ) + 2) * Real.log n :=
    mul_le_mul_of_nonneg_left hL1 (by positivity)
  nlinarith

/-- `y_c = μ + e_c`. -/
theorem yc_eq (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    yc X β ε = fun i => muVec (DX X) β i + eC ε i :=
  LX.ycen_noise X β ε

/-- `Q^c_T = ‖y_c‖² − t_T` (Lemma A.4(a)). -/
theorem Qc_eq_sub (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (T : Finset (Fin p)) :
    Qc (noiseData X β ε) T = sq (yc X β ε) - tS X β ε T := by
  rw [LX.Qc_eq_Qscore hn, Qscore_eq_dot, Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub]
  rfl

/-- `2b + Q^c_S > 0` when `s_y > 0`. -/
theorem twob_add_Qc_pos (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) (S : Finset (Fin p)) :
    0 < 2 * (b0 * sy D ^ 2) + Qc D S := by
  have h2 := b0_pos
  have h3 := QS_nonneg hn D S
  have hs2 : 0 < sy D ^ 2 := by positivity
  have h4 : 0 ≤ Qc D S := by unfold Qc; positivity
  positivity

/-- `ℓ(S) > 0` for `S ∈ Ω` when `s_y > 0`. -/
theorem ell_pos_of_mem (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) : 0 < ell D S := by
  have h1 := LX.modelPrior_pos_of_mem hS
  have h5 := DS_pos D S
  have h6 := twob_add_Qc_pos hn D hsy S
  unfold ell
  exact mul_pos (mul_pos h1 (Real.rpow_pos_of_pos h5 _)) (Real.rpow_pos_of_pos h6 _)

/-- `Σ_Ω ℓ > 0` when `s_y > 0`. -/
theorem sum_ell_pos (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) :
    0 < ∑ S ∈ Omega D, ell D S :=
  lt_of_lt_of_le (ell_pos_of_mem hn D hsy (SmcBvs.empty_mem_Omega D))
    (Finset.single_le_sum (fun S _ => LX.ell_nonneg hn D hsy S) (SmcBvs.empty_mem_Omega D))

/-- With no constant column, `ϖ(S) = w(|S|)/W_K` with `p_ret = p`. -/
theorem modelPrior_noiseData {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) :
    modelPrior (noiseData X β ε) S = wPrior p S.card / WK n p := by
  unfold modelPrior; rw [LX.pret_eq_of_nonconst ε hnc, varpi_eq]

theorem wPrior_card_pos (S : Finset (Fin p)) : 0 < wPrior p S.card := by
  apply wPrior_pos
  have := S.card_le_univ
  simp only [Fintype.card_fin] at this
  omega

/-- **(C.1), ratio form**: for `S, T` (inside `Ω` or not), with no constant column and `s_y > 0`,
`ℓ(S)/ℓ(T) = (w(|S|)/w(|T|)) (D_T/D_S)^{1/2} ((2b + Q^c_T)/(2b + Q^c_S))^ν`. -/
theorem lr_eq (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (β : Fin p → ℝ) (ε : Fin n → ℝ) (hy : ¬ IsConstVec (yraw (noiseData X β ε)))
    (S T : Finset (Fin p)) :
    lr X β ε S T = wPrior p S.card / wPrior p T.card *
      Real.sqrt (Dfac n (XT X T) / Dfac n (XT X S)) *
      ((2 * bsc X β ε + Qc (noiseData X β ε) T) / (2 * bsc X β ε + Qc (noiseData X β ε) S)) ^
        (nuPost n) := by
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  unfold lr
  rw [LX.ell_ratio_eq (by rw [modelPrior_noiseData hnc]; exact div_pos (wPrior_card_pos T) (WK_pos n p))
    (DS_pos _ S) (DS_pos _ T) (twob_add_Qc_pos hn1 _ hsy S) (twob_add_Qc_pos hn1 _ hsy T),
    modelPrior_noiseData hnc, modelPrior_noiseData hnc, div_div_div_cancel_right₀ (WK_pos n p).ne']
  rfl

/-- `ℓ > 0` (no constant column, `s_y > 0`; every `S ⊆ [p]` has `|S| ≤ p ≤ 2p − 1`). -/
theorem ell_pos (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (β : Fin p → ℝ) (ε : Fin n → ℝ) (hy : ¬ IsConstVec (yraw (noiseData X β ε)))
    (S : Finset (Fin p)) : 0 < ell (noiseData X β ε) S := by
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  have h1 : 0 < modelPrior (noiseData X β ε) S := by
    rw [modelPrior_noiseData hnc]; exact div_pos (wPrior_card_pos S) (WK_pos n p)
  have h5 := DS_pos (noiseData X β ε) S
  have h6 := twob_add_Qc_pos hn1 _ hsy S
  unfold ell
  exact mul_pos (mul_pos h1 (Real.rpow_pos_of_pos h5 _)) (Real.rpow_pos_of_pos h6 _)

/-- **(C.1), last part**: `π(𝒜) ≤ Σ_{S∈Ω, 𝒜(S)} ℓ(S)/ℓ(S₀)` for `S₀ ∈ Ω`. -/
theorem postProb_le_sum_lr (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega (DX X))
    (𝒜 : Finset (Fin p) → Prop) [DecidablePred 𝒜] :
    postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) ≤
      ∑ S ∈ (Omega (DX X)).filter 𝒜, lr X β ε S S0 := by
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  have hΩ : Omega (noiseData X β ε) = Omega (DX X) := (Omega_noiseData X β ε).1
  rw [LX.post_model_eq hn _ hsy, Finset.filter_congr_decidable, hΩ]
  have hS0' : S0 ∈ Omega (noiseData X β ε) := hΩ ▸ hS0
  have hell0 := ell_pos_of_mem hn1 _ hsy hS0'
  have hs : ell (noiseData X β ε) S0 ≤ ∑ S ∈ Omega (DX X), ell (noiseData X β ε) S := by
    rw [← hΩ]; exact Finset.single_le_sum (fun S _ => LX.ell_nonneg hn1 _ hsy S) hS0'
  calc (∑ S ∈ (Omega (DX X)).filter 𝒜, ell (noiseData X β ε) S) /
        ∑ S ∈ Omega (DX X), ell (noiseData X β ε) S
      ≤ (∑ S ∈ (Omega (DX X)).filter 𝒜, ell (noiseData X β ε) S) / ell (noiseData X β ε) S0 :=
        div_le_div_of_nonneg_left (Finset.sum_nonneg fun S _ => LX.ell_nonneg hn1 _ hsy S) hell0 hs
    _ = ∑ S ∈ (Omega (DX X)).filter 𝒜, lr X β ε S S0 := by rw [Finset.sum_div]; rfl

/-- `1 − π(S₀) = π(S ≠ S₀)` when the posterior is defined. -/
theorem one_sub_postModel (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S0 : Finset (Fin p)) :
    1 - postModel (noiseData X β ε) S0 = postProb (noiseData X β ε) (fun S _ _ => S ≠ S0) := by
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  unfold postModel
  rw [LX.post_model_eq hn _ hsy, LX.post_model_eq hn _ hsy]
  have hpos := sum_ell_pos hn1 (noiseData X β ε) hsy
  rw [Finset.sum_filter, Finset.sum_filter, eq_div_iff hpos.ne', sub_mul, one_mul,
    div_mul_cancel₀ _ hpos.ne', sub_eq_iff_eq_add, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun S _ => ?_
  split_ifs <;> simp_all

/-- Posterior probabilities lie in `[0, 1]`, and a model event's probability is monotone in the event. -/
theorem postProb_mono (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (𝒜 ℬ : Finset (Fin p) → Prop)
    (h : ∀ S ∈ Omega (DX X), 𝒜 S → ℬ S) :
    postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) ≤ postProb (noiseData X β ε) (fun S _ _ => ℬ S) := by
  classical
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  have hΩ : Omega (noiseData X β ε) = Omega (DX X) := (Omega_noiseData X β ε).1
  rw [LX.post_model_eq hn _ hsy, LX.post_model_eq hn _ hsy]
  refine div_le_div_of_nonneg_right ?_ (Finset.sum_nonneg fun S _ => LX.ell_nonneg hn1 _ hsy S)
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro S hS
    rw [Finset.mem_filter] at hS ⊢
    exact ⟨hS.1, h S (hΩ ▸ hS.1) hS.2⟩
  · intro S _ _; exact LX.ell_nonneg hn1 _ hsy S

/-- Subadditivity of the posterior over a finite union of model events. -/
theorem postProb_union_le (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (𝒜 ℬ : Finset (Fin p) → Prop) :
    postProb (noiseData X β ε) (fun S _ _ => 𝒜 S ∨ ℬ S) ≤
      postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) + postProb (noiseData X β ε) (fun S _ _ => ℬ S) := by
  have hn1 : 1 ≤ n := by omega
  have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst (by omega) hy
  rw [LX.post_model_eq hn _ hsy, LX.post_model_eq hn _ hsy, LX.post_model_eq hn _ hsy, ← add_div]
  refine div_le_div_of_nonneg_right ?_ (Finset.sum_nonneg fun S _ => LX.ell_nonneg hn1 _ hsy S)
  rw [Finset.sum_filter, Finset.sum_filter, Finset.sum_filter, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun S _ => ?_
  have := LX.ell_nonneg hn1 (noiseData X β ε) hsy S
  split_ifs <;> first | linarith | (exfalso; tauto)

end TS
end SmcBvs
