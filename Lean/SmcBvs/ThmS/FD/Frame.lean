import SmcBvs.ThmS.FD.Defs
import SmcBvs.Frame.Comp
import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.Ell
import SmcBvs.Dist.LemmaX.Retained
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.Prior.Lemmas
import SmcBvs.Dist.Dist1.Noise

/-!
# Theorem FD (`A2_thm2.tex` Part C): the frame of Part C

Notation shared by all Part C files (`ThmS/FD/*.lean`); interface frozen in
`Lean/tasks/P1B_THM12/SIGNATURES_R0R2.md` §3B.

**Contrast coordinates without `U`.** As in Lemma X (`Dist/LemmaX/Contrast.lean`), every quantity in the
contrast coordinates `Uᵀ(·) ∈ ℝ^N` is written as an `ℝⁿ` quantity of the *centred* vectors: `y_c` is
`ycen (noiseData X β ε) = μ + Cε` (`LX.ycen_noise`), `e_c` is `eC ε = Cε`, and the projection `P_T` onto
`col(X_{c,T})` is the `n × n` projection `PT X T = colProj (X_T)` onto the span of the centred standardised columns
(`U P_T^c Uᵀ = PT X T`, so all norms agree). `Q^c_T` is `LX.Qc D T = Qscore n (X_T) y_c`, `b = b₀ s_y²` is `bsc`,
`ℓ` is `LX.ell` (normalised prior `ϖ`; every ratio equals the paper's), `ℓ(S)/ℓ(T)` is `lr`.

**Sequences.** `𝖡_A`, `τ_j`, `c_D`, `h̄`, `δ_n`, `υ_n`, `ε_n`, `ϱ_n`, `c_ϱ` as printed in `A2_thm2.tex` Part C
(ll. 136–138); all deterministic in `(s₀, A, M, g₀, C_w)` and `n`. The shared frame constants `c_D`, `h̄` are those of
`SmcBvs.Frame` (`Frame/Comp.lean`) at `𝖡 = M`.

**The `n₀` conditions** are bundled in `NCond` (five printed conditions; `n ≥ max{5, M + 1}` is split into two
fields), and all hypotheses of Part C at a given `n` in `FDHyp`.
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

/-! ## Deterministic sequences and constants (functions of `(s₀, A, M, g₀, C_w)` and `n` only)

`A2_thm2.tex` Part C, ll. 136–138; `c_D` and `h̄` are those of the frame (`SmcBvs.Frame`) at `𝖡 = M`. -/

/-- `𝖡_A = (3A + 5)(s₀ + 1) + 3`. -/
def BA (s0 : ℕ) (A : ℝ) : ℝ := (3 * A + 5) * ((s0 : ℝ) + 1) + 3

/-- `τ_j = 𝖡_A j log n`. -/
def tauJ (s0 : ℕ) (A : ℝ) (n j : ℕ) : ℝ := BA s0 A * j * Real.log n

/-- `c_D = g₀/(1 + g₀)` (`A0r:comp`(e)). -/
def cDF (g0 : ℝ) : ℝ := Frame.cD g0

/-- `h̄ = 3(M + 1)(1 + 1/g₀)` (`A0r:noise`, last clause). -/
def hBar (M g0 : ℝ) : ℝ := Frame.hBar M g0

/-- `δ_n = 2√(log n/N) + [(3A + 5)C_w + 5](log n)²/N`. -/
def deltaN (A Cw : ℝ) (n : ℕ) : ℝ :=
  2 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) +
    ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 / ((n : ℝ) - 1)

/-- `υ_n = (n + 2a₀)/(N(1 − δ_n))`. -/
def upsN (A Cw : ℝ) (n : ℕ) : ℝ :=
  ((n : ℝ) + 2 * a0) / (((n : ℝ) - 1) * (1 - deltaN A Cw n))

/-- `ε_n = (υ_n − 1) 𝖡_A log n / 2`. -/
def epsN (s0 : ℕ) (A Cw : ℝ) (n : ℕ) : ℝ := (upsN A Cw n - 1) * BA s0 A * Real.log n / 2

/-- `ϱ_n = [e 𝖡_A log n /(4 c_D (n + 1)) e^{2ε_n}]^{1/2}`. -/
def rhoN (s0 : ℕ) (A g0 Cw : ℝ) (n : ℕ) : ℝ :=
  Real.sqrt (Real.exp 1 * BA s0 A * Real.log n / (4 * cDF g0 * ((n : ℝ) + 1)) *
    Real.exp (2 * epsN s0 A Cw n))

/-- `c_ϱ = √(e 𝖡_A / c_D)`. -/
def cRho (s0 : ℕ) (A g0 : ℝ) : ℝ := Real.sqrt (Real.exp 1 * BA s0 A / cDF g0)

theorem BA_pos (s0 : ℕ) {A : ℝ} (hA : 1 ≤ A) : 0 < BA s0 A := by
  unfold BA
  have hs : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have h1 : 0 < (3 * A + 5) * ((s0 : ℝ) + 1) := mul_pos (by linarith) (by linarith)
  linarith

theorem cDF_pos {g0 : ℝ} (hg0 : 0 < g0) : 0 < cDF g0 := Frame.cD_pos hg0

theorem hBar_nonneg {M g0 : ℝ} (hM : 0 ≤ M) (hg0 : 0 < g0) : 0 ≤ hBar M g0 := Frame.hBar_nonneg hM hg0

/-! ## The `n₀` conditions and the bundled hypotheses -/

/-- **The `n₀` conditions** (`A2_thm2.tex` "The threshold `n₀`"): `n ≥ max{5, M + 1}`, `δ_n ≤ ½`, `e^{2ε_n} ≤ 4`,
`ϱ_n ≤ ½`, `c log n ≤ 2n`. Each holds for all large `n` (`Threshold.exists_n0FD`). -/
structure NCond (s0 : ℕ) (A M g0 c Cw : ℝ) (n : ℕ) : Prop where
  n5 : 5 ≤ n
  nM : M + 1 ≤ n
  delta : deltaN A Cw n ≤ 1 / 2
  eps : Real.exp (2 * epsN s0 A Cw n) ≤ 4
  rho : rhoN s0 A g0 Cw n ≤ 1 / 2
  clog : c * Real.log n ≤ 2 * n

/-- All hypotheses of Part C at sample size `n`: the constants of Proposition FD, the `n₀` conditions,
`2 ≤ p ≤ n^A`, and the class `𝒳_n(p)`. -/
structure FDHyp (s0 : ℕ) (A M g0 c Cw : ℝ) (n p q : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (J : Finset (Fin p)) : Prop where
  hs0 : 1 ≤ s0
  hA : 1 ≤ A
  hM : 0 ≤ M
  hg0 : 0 < g0
  hCw : 1 ≤ Cw
  hc : Lstar s0 A < c
  nc : NCond s0 A M g0 c Cw n
  hp : 2 ≤ p
  hpA : (p : ℝ) ≤ (n : ℝ) ^ A
  cl : FDClass n p s0 q A M g0 c Cw X β J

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

/-- `y_c = μ + e_c`. -/
theorem yc_eq (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    yc X β ε = fun i => muVec (DX X) β i + eC ε i :=
  LX.ycen_noise X β ε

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
