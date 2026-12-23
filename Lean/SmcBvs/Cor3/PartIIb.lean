import SmcBvs.Cor3.PostCond
import SmcBvs.Cor3.Norms
import SmcBvs.Cor2.Proof
import SmcBvs.ThmS.Proof
import SmcBvs.Dist.Dist1.Noise
import SmcBvs.Dist.LemmaX.NoiseAux

/-!
# Corollary 3 (`cor:coef`), Part (II-b): coefficients under exact selection (W3-IIb)

Paper: `Manuscript/jrssb_draft/appendix/A5_cor3.tex`, §"Proof of (II-b)" (Steps 1–3, display `A5:tv`), with
Lemmas `A5:Q`, `A5:C`, `A5:N`; `Theory_work/Dept/cor3/COR3.md` Part C §C.7. Statement:
`sections/04_main_results.tex` (`cor:coef`); map `Lean/CP1_cor3.md` rows 29–33 (D-C3-7 … D-C3-10).

The main result `SmcBvs.Cor3.coef_IIb` has the statement of `SmcBvs.cor_coef_IIb` (`Cor3/Proof.lean`),
binders and body verbatim.

## Items
* **Item 1 (TV line, Step 1).** `postProb_sub_postProbCond_abs_le` (`Cor3/PostCond.lean`).
* **Item 2 (`1 − Π(S₀ ∣ D) = O_P(r_n)`).** Item 1(b) of `cor_many_select`, verbatim.
* **Item 3.** `R := RnCoef` (`PostCond.lean`, deviations D-PC1, D-PC2 there): `RnCoef_nonneg`,
  `postProb_stdNorm_le_RnCoef`, and `RnCoef_isBigO_one` (Step 2, below).
* **Item 4 (Step 3).** `coef_IIb_rates`, from items 2–3: `Π{‖·‖_st > a_n σ/√n} ≤ δ_n + R_n/a_n²`
  (`postProb_stdNorm_le_RnCoef`) and `Π{‖·‖_pr > a_n σ/√n} ≤ δ_n + |S₀| R_n/a_n²` (`iib_pr_le`, from the TV + Markov
  bound `postProb_le_tv_markov` and `‖δ‖_pr² ≤ |S₀| ‖δ‖_st²` on `S = S₀`, `predNorm_sq_le_card_mul_stdNorm_sq`).

## Step 2 (`R_n = O_P(1)`), chain of lemmas
* Reduction to unit noise: `RnCoef_affineY` (`R_n` is invariant under `yʳ ↦ (yʳ − α)/σ` together with
  `(α, β, σ) ↦ (0, β/σ, 1)`), with `iib_betaBar_affineY`, `iib_condMeanV_affineY`.
* Design event: Theorem 2's `𝒜_n = 𝓔⁺_des(q_n(1))` (`TS.PD.design_step`), giving on `𝒜_n`: no constant column,
  `½ ≤ ŝ_j²/Var(x_j) ≤ 2` (`E1`), `λ_min(G_{S₀}) ≥ (n−1)(φ/2)²` (A7′(a), paper (a) "Floor"),
  `‖μ‖² ≤ 2κ̄ n` (A6).
* Deterministic bound (paper (b), (d), and the deterministic halves of (c), (e)): `iib_core_bound` /
  `iib_det_bound`: on the design event and on the noise event below, `R_n ≤ Kdet(s_𝒞, 2κ̄, φ/2, t)`.
  Sub-lemmas: `iib_H_shift`, `iib_sq_le_of_floor`, `iib_z_bound` (the centre `θ̄ − θ°` through
  `H(θ̄ − θ°) = n Xᵀu − (G+I)θ°`, `A5:C`(iv) = `Hmat_mulVec_slabMean_sub`), `iib_meanW_le` (paper (b)),
  `iib_alg` (paper (f), arithmetic).
* Noise event (probabilistic halves of (c), (e)): `iibNoiseBad`, `iib_noise_le` (per design:
  constant response — null, `D1.const_y_null`; `‖Cε‖²` — `LX.tail_N1`; `(X_jᵀε)²` for `j ∈ S₀` —
  Gaussian tail `iib_dot_tail`), measurable in (design, noise) (`iib_measurableSet_noiseBad`).
* Tonelli over design × noise without measurability of `R_n`: `iib_iidLaw_le`.
* Assembly: `iib_red_bound`, `iib_Rn_tail`, `RnCoef_isBigO_one` (transfer to `P*` by `Cor2.pstar_setOf_le`).

## Route of the probability bound in Step 2 (constants only)
* **D-W3-1.** The paper now takes this route (noise event, tail `(2+2s_𝒞)e^{-t}`, majorant `K(t)`); only constants
  differ. The deterministic majorant of `R_n` (floor `λ_min(G_{S₀}) ≥ (n−1)φ²/4`,
  `E[σ² ∣ S₀, D] ≤ 2 s_y²`, sample-sd ratios `≤ 2`, prior-shrinkage term through `‖θ°‖² ≤ 2κ̄n/((n−1)φ²/4)`) is
  controlled on an explicit Gaussian event given the design: `(X_jᵀε)² ≤ 2t ‖X_j‖²` for the `|S₀| ≤ s_𝒞` columns
  of `S₀` and `‖Cε‖² ≤ 2(n−1) + 3t`, of conditional probability `≥ 1 − (2 + 2s_𝒞)e^{-t}` for every design. With
  `t = t(ε)` this gives `P*(R_n > K_R) ≤ ε/2 + P*(𝓔ᶜ)`, the same conclusion (`O_P(1)` with law-free `K_R`, `n_R`,
  starting index `max{n_{C_q+1}, n_R}`) from the same hypotheses (A3, the window A4, A6, A7′(a), A9′, A10; A7′(b)
  is not used). The operator-floor bound stands in for a trace identity (`A5:C`(ii) is an identity in the paper; only
  its order `O(1/λ_min)` is used, as in D-PC1). Reason: the tail route needs no measurability of `R_n` (a function of
  `λ_min`, matrix inverses and `s_y`) and no Gaussian second-moment computations, and reuses Theorem 2's
  infrastructure (`design_step`, `LX.tail_N1`, `stdGaussPi_map_dotProduct`).

All hypotheses are explicit binders; no `variable` blocks, no instances, no axioms.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs.Cor3

/-! ## 1. Vector inequalities -/

lemma iib_dot_self_nonneg {κ : Type*} [Fintype κ] (a : κ → ℝ) : 0 ≤ a ⬝ᵥ a :=
  Finset.sum_nonneg fun i _ => mul_self_nonneg (a i)

lemma iib_smul_dot_smul {κ : Type*} [Fintype κ] (c : ℝ) (a : κ → ℝ) :
    (c • a) ⬝ᵥ (c • a) = c ^ 2 * (a ⬝ᵥ a) := by
  rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
  ring

lemma iib_dot_sub_le {κ : Type*} [Fintype κ] (a b : κ → ℝ) :
    (a - b) ⬝ᵥ (a - b) ≤ 2 * (a ⬝ᵥ a) + 2 * (b ⬝ᵥ b) := by
  have h1 : (a - b) ⬝ᵥ (a - b) = a ⬝ᵥ a - 2 * (a ⬝ᵥ b) + b ⬝ᵥ b := by
    simp only [sub_dotProduct, dotProduct_sub]
    rw [dotProduct_comm b a]
    ring
  have h2 : 0 ≤ (a + b) ⬝ᵥ (a + b) := iib_dot_self_nonneg _
  have h3 : (a + b) ⬝ᵥ (a + b) = a ⬝ᵥ a + 2 * (a ⬝ᵥ b) + b ⬝ᵥ b := by
    simp only [add_dotProduct, dotProduct_add]
    rw [dotProduct_comm b a]
    ring
  linarith

lemma iib_dot_add_le {κ : Type*} [Fintype κ] (a b : κ → ℝ) :
    (a + b) ⬝ᵥ (a + b) ≤ 2 * (a ⬝ᵥ a) + 2 * (b ⬝ᵥ b) := by
  have h1 : (a + b) ⬝ᵥ (a + b) = a ⬝ᵥ a + 2 * (a ⬝ᵥ b) + b ⬝ᵥ b := by
    simp only [add_dotProduct, dotProduct_add]
    rw [dotProduct_comm b a]
    ring
  have h2 : 0 ≤ (a - b) ⬝ᵥ (a - b) := iib_dot_self_nonneg _
  have h3 : (a - b) ⬝ᵥ (a - b) = a ⬝ᵥ a - 2 * (a ⬝ᵥ b) + b ⬝ᵥ b := by
    simp only [sub_dotProduct, dotProduct_sub]
    rw [dotProduct_comm b a]
    ring
  linarith

/-- A precision floor `H ⪰ λ I` (`λ > 0`) and `H w = r` give `λ² ‖w‖² ≤ ‖r‖²`. -/
lemma iib_sq_le_of_floor {κ : Type*} [Fintype κ] (H : Matrix κ κ ℝ) {lam : ℝ} (hlam : 0 < lam)
    (hH : ∀ w : κ → ℝ, lam * (w ⬝ᵥ w) ≤ w ⬝ᵥ H *ᵥ w) (w r : κ → ℝ) (hw : H *ᵥ w = r) :
    lam ^ 2 * (w ⬝ᵥ w) ≤ r ⬝ᵥ r := by
  have h1 : lam * (w ⬝ᵥ w) ≤ w ⬝ᵥ r := by
    have := hH w
    rw [hw] at this
    exact this
  have h2 : 0 ≤ (lam • w - r) ⬝ᵥ (lam • w - r) := iib_dot_self_nonneg _
  have h3 : (lam • w - r) ⬝ᵥ (lam • w - r) = lam ^ 2 * (w ⬝ᵥ w) - 2 * lam * (w ⬝ᵥ r) + r ⬝ᵥ r := by
    simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [dotProduct_comm r w]
    ring
  have h4 : lam * (lam * (w ⬝ᵥ w)) ≤ lam * (w ⬝ᵥ r) := mul_le_mul_of_nonneg_left h1 hlam.le
  nlinarith [h2, h3, h4]

/-! ## 2. The posterior centre (paper Step 2 (b), (d); `A5:C`(iv)) -/

/-- `slabMean` is linear in the response. -/
lemma iib_slabMean_smul {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (n : ℕ)
    (A : Matrix ι κ ℝ) (c : ℝ) (Y : ι → ℝ) :
    slabMean n A (c • Y) = c • slabMean n A Y := by
  unfold slabMean
  rw [Matrix.mulVec_smul, Matrix.mulVec_smul, smul_comm]

/-- The shift `w = z + θ/(n+1)`: if `H z = g − (G + I) θ` then `H w = g − (n/(n+1)) θ`
(`H = (n+1) G + I`, `G = AᵀA`). -/
lemma iib_H_shift {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (n : ℕ) (A : Matrix ι κ ℝ)
    (z θ g : κ → ℝ) (hz : Hmat n A *ᵥ z = g - (Aᵀ * A + 1) *ᵥ θ) :
    Hmat n A *ᵥ (z + (1 / ((n : ℝ) + 1)) • θ) = g - ((n : ℝ) / ((n : ℝ) + 1)) • θ := by
  have hc1 : 1 / ((n : ℝ) + 1) * ((n : ℝ) + 1) = 1 := one_div_mul_cancel (by positivity)
  rw [Matrix.mulVec_add, Matrix.mulVec_smul, hz]
  unfold Hmat
  simp only [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
  funext i
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  linear_combination (((Aᵀ * A) *ᵥ θ) i + θ i) * hc1

/-- **The centre bound** (paper Step 2 (c)–(d), deterministic part, operator-floor form): if `H ⪰ λ I` and
`H z = n g − (G + I) θ°`, then `λ² ‖z‖² ≤ 4 n² ‖g‖² + 4 ‖θ°‖² + 2 λ² ‖θ°‖²/(n+1)²`. -/
theorem iib_z_bound {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] (n : ℕ) (A : Matrix ι κ ℝ)
    (θ0 z g : κ → ℝ) {lam : ℝ} (hlam : 0 < lam)
    (hH : ∀ w : κ → ℝ, lam * (w ⬝ᵥ w) ≤ w ⬝ᵥ Hmat n A *ᵥ w)
    (hz : Hmat n A *ᵥ z = (n : ℝ) • g - (Aᵀ * A + 1) *ᵥ θ0) :
    lam ^ 2 * (z ⬝ᵥ z) ≤ 4 * (n : ℝ) ^ 2 * (g ⬝ᵥ g) + 4 * (θ0 ⬝ᵥ θ0)
        + 2 * lam ^ 2 * ((1 / ((n : ℝ) + 1)) ^ 2 * (θ0 ⬝ᵥ θ0)) := by
  have hw := iib_H_shift n A z θ0 ((n : ℝ) • g) hz
  have hW := iib_sq_le_of_floor (Hmat n A) hlam hH _ _ hw
  have hr := iib_dot_sub_le ((n : ℝ) • g) (((n : ℝ) / ((n : ℝ) + 1)) • θ0)
  rw [iib_smul_dot_smul, iib_smul_dot_smul] at hr
  have hcc : ((n : ℝ) / ((n : ℝ) + 1)) ^ 2 ≤ 1 := by
    have hn0 : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    rw [div_pow, div_le_one (pow_pos (by linarith) 2)]
    nlinarith [hn0]
  have hθ := iib_dot_self_nonneg θ0
  have hcθ := mul_le_mul_of_nonneg_right hcc hθ
  have hZ := iib_dot_sub_le (z + (1 / ((n : ℝ) + 1)) • θ0) ((1 / ((n : ℝ) + 1)) • θ0)
  rw [add_sub_cancel_right, iib_smul_dot_smul] at hZ
  have hZl := mul_le_mul_of_nonneg_left hZ (sq_nonneg lam)
  linarith [hW, hr, hcθ, hZl]

/-- **Paper Step 2 (b)**: on `S` (with `θ°_j = d_j β_j`, `s_y m_S = z + θ°`), the coefficient part of `R_n` is at most
`2 ‖z‖²` when `sd(x_j)² ≤ 2 d_j²` (`½ ≤ d_j²/Var(x_j)`). -/
theorem iib_meanW_le {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) (sd β : Fin p → ℝ)
    (θ0 z : S → ℝ) (hd : ∀ j, 0 < dcol D j) (hθ0 : ∀ j : S, θ0 j = dcol D j * β j)
    (hβ : ∀ j, j ∉ S → β j = 0) (hsd : ∀ j, sd j ^ 2 ≤ 2 * dcol D j ^ 2)
    (hcent : ∀ j : S, sy D * slabMean n (Aof D S) (ystd D) j = z j + θ0 j) :
    meanW D S sd β ≤ 2 * (z ⬝ᵥ z) := by
  classical
  have hoff : ∀ j ∈ (Finset.univ : Finset (Fin p)), j ∉ S →
      (sd j * (ThmM.betaBar D S j - β j)) ^ 2 = 0 := by
    intro j _ hj
    have hb0 : ThmM.betaBar D S j = 0 := by
      unfold ThmM.betaBar
      rw [dite_eq_right hj]
    rw [hb0, hβ j hj]
    simp
  unfold meanW
  rw [← Finset.sum_subset (Finset.subset_univ S) hoff, ← Finset.sum_coe_sort S]
  have h2 : 2 * (z ⬝ᵥ z) = ∑ j : S, 2 * (z j * z j) := Finset.mul_sum _ _ _
  rw [h2]
  refine Finset.sum_le_sum fun j _ => ?_
  have hdj : dcol D j ≠ 0 := (hd j).ne'
  have hbm : ThmM.betaBar D S j - β j = z j / dcol D j := by
    have hb : ThmM.betaBar D S j = sy D * slabMean n (Aof D S) (ystd D) j / dcol D j := by
      unfold ThmM.betaBar
      rw [dite_eq_left j.2]
    rw [hb, hcent j, hθ0 j, add_div, mul_div_cancel_left₀ _ hdj]
    ring
  rw [hbm, mul_div_assoc', div_pow, div_le_iff₀ (pow_pos (hd j) 2)]
  have h1 := mul_le_mul_of_nonneg_right (hsd j) (sq_nonneg (z j))
  calc (sd j * z j) ^ 2 = sd j ^ 2 * z j ^ 2 := by ring
    _ ≤ 2 * dcol D j ^ 2 * z j ^ 2 := h1
    _ = 2 * (z j * z j) * dcol D j ^ 2 := by ring

/-! ## 3. The arithmetic of paper Step 2 (f) -/

/-- The constant `K_R` of Step 2 (a function of `s_𝒞`, `M = 2κ̄`, `φ₀ = φ/2` and the noise level `t` only). -/
def Kdet (s : ℕ) (M φ0 t : ℝ) : ℝ :=
  (128 * (s : ℝ) * t * φ0 ^ 2 + 128 * M + 16 * M * (φ0 ^ 2) ^ 2
      + 16 * (s : ℝ) ^ 2 * (3 * M + 4 + 3 * t) * (φ0 ^ 2) ^ 2) / (φ0 ^ 2) ^ 3

lemma iib_div_sq_le {x X a η : ℝ} (hη : 0 < η) (hx0 : 0 ≤ x) (hx : x ≤ X)
    (ha : 1 + 2 * X / η ≤ a) : x / a ^ 2 ≤ η / 2 := by
  have hX0 : 0 ≤ X := hx0.trans hx
  have h2X : 0 ≤ 2 * X / η := div_nonneg (by linarith) hη.le
  have ha1 : 1 ≤ a := by linarith
  have ha0 : 0 < a := by linarith
  have hηX : η / 2 * (2 * X / η) = X := by
    calc η / 2 * (2 * X / η) = X * (η / η) := by ring
      _ = X := by rw [div_self hη.ne', mul_one]
  have h1 : η / 2 * (1 + 2 * X / η) ≤ η / 2 * a := mul_le_mul_of_nonneg_left ha (by linarith)
  have h2 : a * 1 ≤ a * a := mul_le_mul_of_nonneg_left ha1 ha0.le
  have h3 := mul_le_mul_of_nonneg_left h2 (by linarith : (0 : ℝ) ≤ η / 2)
  rw [div_le_iff₀ (pow_pos ha0 2)]
  have h4 : η / 2 * (1 + 2 * X / η) = η / 2 + η / 2 * (2 * X / η) := by ring
  linarith [h1, h3, hηX, h4]

lemma iib_alg_nc {n : ℝ} (hn : 3 ≤ n) : n * (1 / (n + 1)) ^ 2 ≤ 1 := by
  have hpos : 0 < (n + 1) ^ 2 := pow_pos (by linarith) 2
  rw [div_pow, one_pow, mul_one_div, div_le_one hpos]
  nlinarith [sq_nonneg n]

lemma iib_alg_lam {n q lam : ℝ} (hn : 3 ≤ n) (hq : 0 < q) (h5 : (n + 1) * ((n - 1) * q) ≤ lam) :
    n ^ 2 * q / 2 ≤ lam := by
  have h9 : 9 ≤ n ^ 2 := by nlinarith
  have h : 0 ≤ (n ^ 2 / 2 - 1) * q := mul_nonneg (by linarith) hq.le
  linarith

lemma iib_alg_qT {n q T M : ℝ} (hn : 3 ≤ n) (hM : 0 ≤ M) (h4 : (n - 1) * q * T ≤ n * M) :
    q * T ≤ 2 * M := by
  have hM2 : 0 ≤ M * (n - 2) := mul_nonneg hM (by linarith)
  have h : (n - 1) * (q * T) ≤ (n - 1) * (2 * M) := by linarith
  exact le_of_mul_le_mul_left h (by linarith)

/-- Replacing the precision floor `λ` by its lower bound `L ≤ λ` in `λ² Z ≤ G₄ + 4T + 2 λ² cT`. -/
lemma iib_alg_hc {L lam Z T G4 cT : ℝ} (hL : 0 ≤ L) (hLl : L ≤ lam) (_hcT : 0 ≤ cT) (hG4 : 0 ≤ G4)
    (h1 : lam ^ 2 * Z ≤ G4 + 4 * T + 2 * lam ^ 2 * cT) (hT0 : 0 ≤ T) :
    L ^ 2 * Z ≤ G4 + 4 * T + 2 * L ^ 2 * cT := by
  rcases le_or_gt Z (2 * cT) with hle | hlt
  · have := mul_le_mul_of_nonneg_left hle (sq_nonneg L)
    linarith
  · have hsq : L ^ 2 ≤ lam ^ 2 := pow_le_pow_left₀ hL hLl 2
    have hpos : 0 ≤ Z - 2 * cT := by linarith
    have := mul_le_mul_of_nonneg_right hsq hpos
    linarith

/-- `n ‖z‖² φ₀⁴ ≤ 32 k t + 16 ‖θ°‖² + 2 ‖θ°‖² φ₀⁴`. -/
lemma iib_alg_Z {n q Z T G k t c : ℝ} (hn : 3 ≤ n) (hk0 : 0 ≤ k) (ht : 0 ≤ t) (hT0 : 0 ≤ T)
    (_hq : 0 < q) (hnc : n * c ≤ 1)
    (hc : (n ^ 2 * q / 2) ^ 2 * Z ≤ 4 * n ^ 2 * G + 4 * T + 2 * (n ^ 2 * q / 2) ^ 2 * (c * T))
    (h3 : G ≤ k * (2 * t * (n - 1))) :
    n * Z * q ^ 2 ≤ 32 * k * t + 16 * T + 2 * T * q ^ 2 := by
  have hn0 : 0 < n := by linarith
  have hGn : G ≤ k * (2 * t * n) := h3.trans (mul_le_mul_of_nonneg_left (by linarith) hk0)
  have hG' : 16 * n ^ 2 * G ≤ 16 * n ^ 2 * (k * (2 * t * n)) :=
    mul_le_mul_of_nonneg_left hGn (by positivity)
  have hn3 : (1 : ℝ) ≤ n ^ 3 := one_le_pow₀ (by linarith)
  have hT' : T * 1 ≤ T * n ^ 3 := mul_le_mul_of_nonneg_left hn3 hT0
  have hq2T : 0 ≤ 2 * n ^ 3 * q ^ 2 * T :=
    mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) (pow_nonneg hn0.le 3)) (sq_nonneg q)) hT0
  have hc' : 2 * n ^ 3 * q ^ 2 * T * (n * c) ≤ 2 * n ^ 3 * q ^ 2 * T * 1 :=
    mul_le_mul_of_nonneg_left hnc hq2T
  have hd : n ^ 3 * (n * Z * q ^ 2) ≤ n ^ 3 * (32 * k * t + 16 * T + 2 * T * q ^ 2) := by
    linarith
  exact le_of_mul_le_mul_left hd (pow_pos hn0 3)

/-- The coefficient part of `n · condWSq`, times `φ₀⁶`. -/
lemma iib_alg_A {n s k t M q Z T mW : ℝ} (hn : 3 ≤ n) (hks : k ≤ s) (ht : 0 ≤ t) (hq : 0 < q)
    (h2 : mW ≤ 2 * Z) (hnZ : n * Z * q ^ 2 ≤ 32 * k * t + 16 * T + 2 * T * q ^ 2)
    (hqT : q * T ≤ 2 * M) :
    n * (2 * mW) * q ^ 3 ≤ 128 * s * t * q + 128 * M + 16 * M * q ^ 2 := by
  have hn0 : 0 < n := by linarith
  have e1 : 2 * n * q ^ 3 * mW ≤ 2 * n * q ^ 3 * (2 * Z) :=
    mul_le_mul_of_nonneg_left h2
      (mul_nonneg (mul_nonneg (by norm_num) hn0.le) (pow_nonneg hq.le 3))
  have e2 : 4 * (n * Z * q ^ 2) * q ≤ 4 * (32 * k * t + 16 * T + 2 * T * q ^ 2) * q :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hnZ (by norm_num)) hq.le
  have e3 : k * t * q ≤ s * t * q :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hks ht) hq.le
  have e4 : q * T * q ^ 2 ≤ 2 * M * q ^ 2 := mul_le_mul_of_nonneg_right hqT (sq_nonneg q)
  linarith

/-- The spread part of `n · condWSq`, times `φ₀⁶`. -/
lemma iib_alg_B {n s k t M q lam cW cm sy2 : ℝ} (hn : 3 ≤ n) (hk0 : 0 ≤ k) (hks : k ≤ s)
    (ht : 0 ≤ t) (hM : 0 ≤ M) (_hq : 0 < q) (hcW0 : 0 ≤ cW) (hcm0 : 0 ≤ cm)
    (hL0 : n ^ 2 * q / 2 ≤ lam) (hlam : 0 < lam) (h6 : cW ≤ 2 * k) (h7 : cm ≤ 2 * sy2)
    (h8 : (n - 1) * sy2 ≤ 2 * (n * M) + 2 * (2 * (n - 1) + 3 * t)) :
    n * (2 * cW * (k * n * cm / lam)) * q ^ 3 ≤ 16 * s ^ 2 * (3 * M + 4 + 3 * t) * q ^ 2 := by
  have hn0 : 0 < n := by linarith
  obtain ⟨Y, hY⟩ : ∃ Y : ℝ, Y = k * n * cm / lam := ⟨_, rfl⟩
  rw [← hY]
  have hY0 : 0 ≤ Y := by
    rw [hY]
    exact div_nonneg (mul_nonneg (mul_nonneg hk0 hn0.le) hcm0) hlam.le
  have hYl : Y * lam = k * n * cm := by
    rw [hY]
    exact div_mul_cancel₀ _ hlam.ne'
  have hYL : Y * (n ^ 2 * q / 2) ≤ k * n * cm := by
    calc Y * (n ^ 2 * q / 2) ≤ Y * lam := mul_le_mul_of_nonneg_left hL0 hY0
      _ = k * n * cm := hYl
  have hnY : n * Y * q ≤ 2 * k * cm := by
    have h : n * (n * Y * q) ≤ n * (2 * k * cm) := by linarith
    exact le_of_mul_le_mul_left h hn0
  have hsy2 : sy2 ≤ 3 * M + 4 + 3 * t := by
    have hM3 : 0 ≤ M * (n - 3) := mul_nonneg hM (by linarith)
    have ht3 : 0 ≤ t * (n - 3) := mul_nonneg ht (by linarith)
    have h : (n - 1) * sy2 ≤ (n - 1) * (3 * M + 4 + 3 * t) := by linarith
    exact le_of_mul_le_mul_left h (by linarith)
  have hcm2 : cm ≤ 2 * (3 * M + 4 + 3 * t) := by linarith
  have hK0 : 0 ≤ 3 * M + 4 + 3 * t := by linarith
  have h2k : (0 : ℝ) ≤ 2 * k := mul_nonneg (by norm_num) hk0
  have e1 : 2 * cW * (n * Y * q) ≤ 2 * cW * (2 * k * cm) :=
    mul_le_mul_of_nonneg_left hnY (mul_nonneg (by norm_num) hcW0)
  have e2 : 2 * cW * (2 * k * cm) ≤ 2 * (2 * k) * (2 * k * (2 * (3 * M + 4 + 3 * t))) :=
    mul_le_mul (mul_le_mul_of_nonneg_left h6 (by norm_num))
      (mul_le_mul_of_nonneg_left hcm2 h2k) (mul_nonneg h2k hcm0) (mul_nonneg (by norm_num) h2k)
  have e3 : k ^ 2 ≤ s ^ 2 := pow_le_pow_left₀ hk0 hks 2
  have e4 : 16 * k ^ 2 * (3 * M + 4 + 3 * t) ≤ 16 * s ^ 2 * (3 * M + 4 + 3 * t) :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left e3 (by norm_num)) hK0
  have e5 : n * (2 * cW * Y) * q ≤ 16 * s ^ 2 * (3 * M + 4 + 3 * t) := by linarith
  calc n * (2 * cW * Y) * q ^ 3 = (n * (2 * cW * Y) * q) * q ^ 2 := by ring
    _ ≤ 16 * s ^ 2 * (3 * M + 4 + 3 * t) * q ^ 2 := mul_le_mul_of_nonneg_right e5 (sq_nonneg q)

/-- **Paper Step 2 (f)**, arithmetic. With `Z = ‖z‖²`, `T = ‖θ°‖²`, `G = ‖Xᵀu‖²`, `λ = λ_{S₀}`, `q = φ₀²`, `k = |S₀|`,
`cW`, `cm = E[σ² ∣ S₀, D]`, `sy2 = s_y²`, `mW` the coefficient part: `n · condWSq ≤ Kdet`. -/
theorem iib_alg {n s k t M q Z T G lam cW cm sy2 mW : ℝ}
    (hn : 3 ≤ n) (hk0 : 0 ≤ k) (hks : k ≤ s) (ht : 0 ≤ t) (hM : 0 ≤ M) (hq : 0 < q)
    (hT0 : 0 ≤ T) (hG0 : 0 ≤ G) (hcW0 : 0 ≤ cW) (hcm0 : 0 ≤ cm)
    (h1 : lam ^ 2 * Z ≤ 4 * n ^ 2 * G + 4 * T + 2 * lam ^ 2 * ((1 / (n + 1)) ^ 2 * T))
    (h2 : mW ≤ 2 * Z) (h3 : G ≤ k * (2 * t * (n - 1))) (h4 : (n - 1) * q * T ≤ n * M)
    (h5 : (n + 1) * ((n - 1) * q) ≤ lam) (h6 : cW ≤ 2 * k) (h7 : cm ≤ 2 * sy2)
    (h8 : (n - 1) * sy2 ≤ 2 * (n * M) + 2 * (2 * (n - 1) + 3 * t)) :
    n * (2 * mW + 2 * cW * (k * n * cm / lam)) ≤
      (128 * s * t * q + 128 * M + 16 * M * q ^ 2 + 16 * s ^ 2 * (3 * M + 4 + 3 * t) * q ^ 2)
        / q ^ 3 := by
  have hn0 : 0 < n := by linarith
  have hnc2 := iib_alg_nc hn
  have hL0 := iib_alg_lam hn hq h5
  have hL0pos : 0 < n ^ 2 * q / 2 := div_pos (mul_pos (pow_pos hn0 2) hq) two_pos
  have hlam : 0 < lam := lt_of_lt_of_le hL0pos hL0
  have hqT := iib_alg_qT hn hM h4
  have hcT : 0 ≤ (1 / (n + 1)) ^ 2 * T := mul_nonneg (sq_nonneg _) hT0
  have hG4 : 0 ≤ 4 * n ^ 2 * G := mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg n)) hG0
  have hc := iib_alg_hc hL0pos.le hL0 hcT hG4 h1 hT0
  have hnZ := iib_alg_Z hn hk0 ht hT0 hq hnc2 hc h3
  have hA := iib_alg_A hn hks ht hq h2 hnZ hqT
  have hB := iib_alg_B hn hk0 hks ht hM hq hcW0 hcm0 hL0 hlam h6 h7 h8
  rw [le_div_iff₀ (pow_pos hq 3)]
  have hsplit : n * (2 * mW + 2 * cW * (k * n * cm / lam)) * q ^ 3
      = n * (2 * mW) * q ^ 3 + n * (2 * cW * (k * n * cm / lam)) * q ^ 3 := by ring
  rw [hsplit]
  linarith [hA, hB]

/-! ## 4. The deterministic bound on a data set (paper Step 2 (a)–(f)) -/

/-- **Paper Step 2, deterministic core** (generic data set `D`, generic `S`): if `s_y ystd = X_S θ° + u` with
`θ°_j = d_j β_j`, `β = 0` off `S`, `sd_j² ≤ 2 d_j²`, `λ_min(G_S) ≥ (n−1)φ₀²`, `‖X_S θ°‖² ≤ n M`,
`‖u‖² ≤ 2(n−1) + 3t` and `‖X_Sᵀ u‖² ≤ |S| · 2t(n−1)`, then `n · condWSq D S sd β λ_S ≤ Kdet s M φ₀ t`. -/
theorem iib_core_bound {n p : ℕ} (hn3 : 3 ≤ n) {s : ℕ} {M φ0 t : ℝ} (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (ht : 0 ≤ t) (D : Data n p) (hD : ¬ Exceptional D) (S : Finset (Fin p)) (hS : S.card ≤ s)
    (sd β : Fin p → ℝ) (θ0 : S → ℝ) (u : Fin n → ℝ) (hd : ∀ j, 0 < dcol D j)
    (hθ0 : ∀ j : S, θ0 j = dcol D j * β j) (hβ : ∀ j, j ∉ S → β j = 0)
    (hsd : ∀ j, sd j ^ 2 ≤ 2 * dcol D j ^ 2) (hY : Aof D S *ᵥ θ0 + u = sy D • ystd D)
    (hfl : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gram D S))
    (hmu : (Aof D S *ᵥ θ0) ⬝ᵥ (Aof D S *ᵥ θ0) ≤ (n : ℝ) * M)
    (hu : u ⬝ᵥ u ≤ 2 * ((n : ℝ) - 1) + 3 * t)
    (hg : ((Aof D S)ᵀ *ᵥ u) ⬝ᵥ ((Aof D S)ᵀ *ᵥ u) ≤ (S.card : ℝ) * (2 * t * ((n : ℝ) - 1))) :
    (n : ℝ) * condWSq D S sd β (lamS D S) ≤ Kdet s M φ0 t := by
  have hn2 : 2 ≤ n := by omega
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn3
  have hsy := c3_sy_pos D hD
  -- (b), (c), (d): the centre `z = s_y m_S − θ°`
  obtain ⟨z, hz⟩ : ∃ z : S → ℝ, z = slabMean n (Aof D S) (Aof D S *ᵥ θ0 + u) - θ0 := ⟨_, rfl⟩
  have hzH : Hmat n (Aof D S) *ᵥ z
      = (n : ℝ) • ((Aof D S)ᵀ *ᵥ u) - ((Aof D S)ᵀ * Aof D S + 1) *ᵥ θ0 := by
    rw [hz]
    exact Hmat_mulVec_slabMean_sub n (Aof D S) θ0 u
  have hZ := iib_z_bound n (Aof D S) θ0 z ((Aof D S)ᵀ *ᵥ u) (lamS_pos D S)
    (quad_Hmat_ge_lamS D S) hzH
  have hsm : slabMean n (Aof D S) (Aof D S *ᵥ θ0 + u) = sy D • slabMean n (Aof D S) (ystd D) := by
    rw [hY, iib_slabMean_smul]
  have hcent : ∀ j : S, sy D * slabMean n (Aof D S) (ystd D) j = z j + θ0 j := by
    intro j
    have h1 := congrFun hsm j
    rw [Pi.smul_apply, smul_eq_mul] at h1
    rw [← h1, hz, Pi.sub_apply]
    ring
  have hmW : meanW D S sd β ≤ 2 * (z ⬝ᵥ z) := iib_meanW_le D S sd β θ0 z hd hθ0 hβ hsd hcent
  -- (d): `‖θ°‖²` through the floor and the energy (A6)
  have hquad : θ0 ⬝ᵥ gram D S *ᵥ θ0 = (Aof D S *ᵥ θ0) ⬝ᵥ (Aof D S *ᵥ θ0) := by
    rw [gram_eq_Aof, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  have hT : ((n : ℝ) - 1) * φ0 ^ 2 * (θ0 ⬝ᵥ θ0) ≤ (n : ℝ) * M := by
    have h1 := gram_quad_max D S θ0
    rw [hquad] at h1
    have h2 : ((n : ℝ) - 1) * φ0 ^ 2 ≤ max 0 (lambdaMin (gram D S)) := hfl.trans (le_max_right _ _)
    have h3 := mul_le_mul_of_nonneg_right h2 (iib_dot_self_nonneg θ0)
    linarith
  -- (a): the precision floor `λ_S ≥ (n+1)(n−1)φ₀²`
  have hlam : ((n : ℝ) + 1) * (((n : ℝ) - 1) * φ0 ^ 2) ≤ lamS D S := by
    unfold lamS
    have h1 : ((n : ℝ) - 1) * φ0 ^ 2 ≤ max 0 (lambdaMin (gram D S)) := hfl.trans (le_max_right _ _)
    have h2 := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)
    linarith
  -- sample-sd ratios
  have hcW : cW D S sd ≤ 2 * (S.card : ℝ) := by
    unfold cW
    calc ∑ j : S, (sd j / dcol D j) ^ 2 ≤ ∑ _j : S, (2 : ℝ) :=
          Finset.sum_le_sum fun j _ => by
            rw [div_pow, div_le_iff₀ (pow_pos (hd j) 2)]
            exact hsd j
      _ = 2 * (S.card : ℝ) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul, mul_comm]
  -- (e): `E[σ² ∣ S, D] ≤ 2 s_y²` (`A5:C`(i)) and `s_y²` on the noise event
  have hcm : ThmM.condMeanV n D S ≤ 2 * sy D ^ 2 := condMeanV_le_two D hD hn3 S
  have hsy2 : ((n : ℝ) - 1) * sy D ^ 2 ≤ 2 * ((n : ℝ) * M) + 2 * (2 * ((n : ℝ) - 1) + 3 * t) := by
    have hYY : ystd D ⬝ᵥ ystd D = (n : ℝ) - 1 := by
      rw [← sum_ystd_sq D hn2 hsy]
      exact Finset.sum_congr rfl fun i _ => (sq (ystd D i)).symm
    have h1 : (sy D • ystd D) ⬝ᵥ (sy D • ystd D) = sy D ^ 2 * ((n : ℝ) - 1) := by
      rw [iib_smul_dot_smul, hYY]
    have h2 := iib_dot_add_le (Aof D S *ᵥ θ0) u
    rw [hY, h1] at h2
    linarith
  -- (f): assembly
  have hcond : condWSq D S sd β (lamS D S) = 2 * meanW D S sd β
      + 2 * cW D S sd * ((S.card : ℝ) * n * ThmM.condMeanV n D S / lamS D S) := rfl
  rw [hcond]
  have hks : (S.card : ℝ) ≤ (s : ℝ) := by exact_mod_cast hS
  exact iib_alg (s := (s : ℝ)) (k := (S.card : ℝ)) hnR (Nat.cast_nonneg _) hks ht hM
    (pow_pos hφ0 2) (iib_dot_self_nonneg θ0) (iib_dot_self_nonneg ((Aof D S)ᵀ *ᵥ u))
    (cW_nonneg D S sd) (condMeanV_nonneg D hD S) hZ hmW hg hT hlam hcW hcm hsy2

/-! ## 5. The noise data of a fixed design -/

/-- Column `j` of the standardised design of the raw design `X`. -/
def iibCol {n p : ℕ} (X : Fin n → Fin p → ℝ) (j : Fin p) : Fin n → ℝ := fun i => Xstd (DX X) i j

lemma iib_beta_zero_of_not_mem_suppF {p : ℕ} (β : Fin p → ℝ) (j : Fin p) (hj : j ∉ suppF β) :
    β j = 0 := by
  classical
  by_contra h
  apply hj
  unfold suppF
  exact Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩

lemma iib_beta_zero_of_not_mem_S0 (tr : TruthSeq) (n : ℕ) (j : Fin (tr.p n)) (hj : j ∉ tr.S0 n) :
    tr.β n j = 0 := by
  rw [TS.PD.S0_eq_suppF] at hj
  exact iib_beta_zero_of_not_mem_suppF _ j hj

/-- `‖X_j‖² = n − 1` for a non-constant column. -/
lemma iib_col_dot_self {n p : ℕ} (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (j : Fin p)
    (hj : ¬ IsConstVec (xcol (DX X) j)) : iibCol X j ⬝ᵥ iibCol X j = (n : ℝ) - 1 := by
  have hd : 0 < dcol (DX X) j := c3_ssd_pos hn hj
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (n : ℝ) - 1 ≠ 0 := by linarith
  have hsq : dcol (DX X) j ^ 2 = (∑ i, (xcol (DX X) j i - xbar (DX X) j) ^ 2) / ((n : ℝ) - 1) :=
    ssd_sq_eq hn _
  have hsum : (∑ i, (xcol (DX X) j i - xbar (DX X) j) ^ 2) = ((n : ℝ) - 1) * dcol (DX X) j ^ 2 := by
    rw [hsq, mul_div_cancel₀ _ hn1]
  have hd2 : dcol (DX X) j ^ 2 ≠ 0 := (pow_pos hd 2).ne'
  have e : iibCol X j ⬝ᵥ iibCol X j
      = (∑ i, (xcol (DX X) j i - xbar (DX X) j) ^ 2) / dcol (DX X) j ^ 2 := by
    show ∑ i, (xcol (DX X) j i - xbar (DX X) j) / dcol (DX X) j
        * ((xcol (DX X) j i - xbar (DX X) j) / dcol (DX X) j) = _
    rw [Finset.sum_div]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [e, hsum, mul_div_assoc, div_self hd2, mul_one]

/-- `(X_S θ°)_i = μ_i` with `θ°_j = d_j β_j` (`β = 0` off `S = supp β`). -/
lemma iib_Aof_theta {n p : ℕ} (hn2 : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (e : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (i : Fin n) :
    (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j) i
      = muVec (DX X) β i := by
  classical
  have h1 : (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j) i
      = ∑ j ∈ suppF β, β j * (xcol (noiseData X β e) j i - xbar (noiseData X β e) j) := by
    rw [← Finset.sum_coe_sort (suppF β)
      (fun j => β j * (xcol (noiseData X β e) j i - xbar (noiseData X β e) j))]
    simp only [Matrix.mulVec, dotProduct]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hd : dcol (noiseData X β e) j ≠ 0 := (c3_ssd_pos hn2 (hnc j)).ne'
    simp only [Aof, Matrix.of_apply, Xstd]
    rw [div_mul_eq_mul_div, eq_comm, eq_div_iff hd]
    ring
  rw [h1]
  show ∑ j ∈ suppF β, β j * (xcol (noiseData X β e) j i - xbar (noiseData X β e) j)
    = ∑ j, β j * (xcol (noiseData X β e) j i - xbar (noiseData X β e) j)
  refine Finset.sum_subset (Finset.subset_univ _) fun j _ hj => ?_
  rw [iib_beta_zero_of_not_mem_suppF β j hj, zero_mul]

/-- The response of the noise data: `s_y ystd = X_S θ° + Cε` (`A5:C`(iv) with `A5:exact`). -/
lemma iib_noise_Y {n p : ℕ} (hn2 : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (e : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hsy : 0 < sy (noiseData X β e)) :
    (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j)
        + LX.eC e = sy (noiseData X β e) • ystd (noiseData X β e) := by
  funext i
  have h := congrFun (LX.ycen_noise X β e) i
  simp only [LX.ycen] at h
  rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul, iib_Aof_theta hn2 X β e hnc i]
  show muVec (DX X) β i + LX.eC e i = sy (noiseData X β e)
    * ((yraw (noiseData X β e) i - ybar (noiseData X β e)) / sy (noiseData X β e))
  rw [mul_div_cancel₀ _ hsy.ne']
  exact h.symm

/-- `(X_Sᵀ Cε)_j = X_jᵀ ε` (the columns are centred). -/
lemma iib_At_eC {n p : ℕ} (hn1 : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (e : Fin n → ℝ)
    (S : Finset (Fin p)) (j : S) :
    ((Aof (noiseData X β e) S)ᵀ *ᵥ LX.eC e) j = iibCol X j ⬝ᵥ e := by
  have h0 := LX.sum_Xstd (noiseData X β e) hn1 j
  show ∑ i, Xstd (noiseData X β e) i j * (e i - (∑ k, e k) / n)
    = ∑ i, Xstd (noiseData X β e) i j * e i
  have e1 : (∑ i, Xstd (noiseData X β e) i j * (e i - (∑ k, e k) / n))
      = ∑ i, Xstd (noiseData X β e) i j * e i
        - (∑ i, Xstd (noiseData X β e) i j) * ((∑ k, e k) / n) := by
    rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [e1, h0, zero_mul, sub_zero]

/-- `|x − (n−1)| ≤ 2√((n−1)t) + 2t ⇒ x ≤ 2(n−1) + 3t`. -/
lemma iib_u_bound {n : ℕ} (hn : 1 ≤ n) {t : ℝ} (ht : 0 ≤ t) {x : ℝ}
    (hx : |x - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t) :
    x ≤ 2 * ((n : ℝ) - 1) + 3 * t := by
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hr0 := Real.sqrt_nonneg (((n : ℝ) - 1) * t)
  have hr2 : Real.sqrt (((n : ℝ) - 1) * t) ^ 2 = ((n : ℝ) - 1) * t := Real.sq_sqrt (mul_nonneg hn1 ht)
  have hamgm : 2 * Real.sqrt (((n : ℝ) - 1) * t) ≤ ((n : ℝ) - 1) + t := by
    refine (pow_le_pow_iff_left₀ (by positivity) (by linarith) two_ne_zero).1 ?_
    nlinarith [sq_nonneg (((n : ℝ) - 1) - t)]
  have := (abs_le.1 hx).2
  linarith

/-- **Step 2 on one data set**: on a design with no constant column, the floor, the energy bound and `E₁`, and on
the noise event, `¬ Exceptional` and `n · condWSq ≤ Kdet` (that is, `R_n ≤ Kdet` for the unit-noise truth). -/
theorem iib_det_bound {n p : ℕ} (hn3 : 3 ≤ n) (hp2 : 2 ≤ p) {s : ℕ} {M φ0 t : ℝ} (hM : 0 ≤ M)
    (hφ0 : 0 < φ0) (ht : 0 ≤ t) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (e : Fin n → ℝ)
    (sd : Fin p → ℝ) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hS : (suppF β).card ≤ s)
    (hen : ∑ i, muVec (DX X) β i ^ 2 ≤ (n : ℝ) * M)
    (hfl : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gram (noiseData X β e) (suppF β)))
    (hE1 : E1 sd (DX X)) (hny : ¬ IsConstVec (yraw (noiseData X β e)))
    (hb : LX.eC e ⬝ᵥ LX.eC e ≤ 2 * ((n : ℝ) - 1) + 3 * t)
    (hc : ∀ j ∈ suppF β, (iibCol X j ⬝ᵥ e) ^ 2 ≤ 2 * t * ((n : ℝ) - 1)) :
    ¬ Exceptional (noiseData X β e) ∧
      (n : ℝ) * condWSq (noiseData X β e) (suppF β) sd β (lamS (noiseData X β e) (suppF β))
        ≤ Kdet s M φ0 t := by
  classical
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hD : ¬ Exceptional (noiseData X β e) := fun h =>
    hny ((TS.PD.exceptional_noiseData_iff X β e hnc hp2).1 h)
  refine ⟨hD, ?_⟩
  have hsy := c3_sy_pos (noiseData X β e) hD
  have hd : ∀ j, 0 < dcol (noiseData X β e) j := fun j => c3_ssd_pos hn2 (hnc j)
  have hsd : ∀ j, sd j ^ 2 ≤ 2 * dcol (noiseData X β e) j ^ 2 := by
    intro j
    have h := (hE1 j).1
    show sd j ^ 2 ≤ 2 * dcol (DX X) j ^ 2
    linarith
  have hmu : (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j)
        ⬝ᵥ (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j)
      ≤ (n : ℝ) * M := by
    show ∑ i, (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j) i
        * (Aof (noiseData X β e) (suppF β) *ᵥ fun j : suppF β => dcol (noiseData X β e) j * β j) i
      ≤ (n : ℝ) * M
    calc _ = ∑ i, muVec (DX X) β i ^ 2 :=
          Finset.sum_congr rfl fun i _ => by rw [iib_Aof_theta hn2 X β e hnc i, sq]
      _ ≤ (n : ℝ) * M := hen
  have hg : ((Aof (noiseData X β e) (suppF β))ᵀ *ᵥ LX.eC e)
        ⬝ᵥ ((Aof (noiseData X β e) (suppF β))ᵀ *ᵥ LX.eC e)
      ≤ ((suppF β).card : ℝ) * (2 * t * ((n : ℝ) - 1)) := by
    show ∑ j : suppF β, ((Aof (noiseData X β e) (suppF β))ᵀ *ᵥ LX.eC e) j
        * ((Aof (noiseData X β e) (suppF β))ᵀ *ᵥ LX.eC e) j ≤ _
    calc _ ≤ ∑ _j : suppF β, 2 * t * ((n : ℝ) - 1) :=
          Finset.sum_le_sum fun j _ => by
            rw [iib_At_eC hn1 X β e (suppF β) j, ← sq]
            exact hc j j.2
      _ = ((suppF β).card : ℝ) * (2 * t * ((n : ℝ) - 1)) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul]
  exact iib_core_bound hn3 hM hφ0 ht (noiseData X β e) hD (suppF β) hS sd β
    (fun j : suppF β => dcol (noiseData X β e) j * β j) (LX.eC e) hd (fun _ => rfl)
    (iib_beta_zero_of_not_mem_suppF β) hsd (iib_noise_Y hn2 X β e hnc hsy) hfl hmu hb hg

/-! ## 6. The noise event and its probability (paper Step 2 (c), (e), probabilistic halves) -/

/-- The noise event, as a failure predicate of `(design, noise)`: a constant response, `‖Cε‖²` far from `n − 1`, or
`(X_jᵀε)² > 2t ‖X_j‖²` for some `j ∈ S`. -/
def iibNoiseBad {n p : ℕ} (β : Fin p → ℝ) (S : Finset (Fin p)) (t : ℝ) (X : Fin n → Fin p → ℝ)
    (e : Fin n → ℝ) : Prop :=
  IsConstVec (yraw (noiseData X β e)) ∨
    2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t < |LX.eC e ⬝ᵥ LX.eC e - ((n : ℝ) - 1)| ∨
    ∃ j ∈ S, 2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2

/-- Gaussian tail of a linear form: `P((aᵀε)² > 2t ‖a‖²) ≤ 2 e^{-t}` under `N_n(0, I)`. -/
theorem iib_dot_tail {n : ℕ} (a : Fin n → ℝ) {t : ℝ} (ht : 0 < t) :
    stdGaussPi n {e | 2 * t * (a ⬝ᵥ a) < (a ⬝ᵥ e) ^ 2} ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
  by_cases h0 : a ⬝ᵥ a = 0
  · have ha : a = 0 := dotProduct_self_eq_zero.1 h0
    have hempty : {e : Fin n → ℝ | 2 * t * (a ⬝ᵥ a) < (a ⬝ᵥ e) ^ 2} = ∅ := by
      ext e
      simp [ha]
    rw [hempty, measure_empty]
    exact zero_le
  · have hpos : 0 < a ⬝ᵥ a := lt_of_le_of_ne (iib_dot_self_nonneg a) (Ne.symm h0)
    have hσ0 : 0 < Real.sqrt (a ⬝ᵥ a) := Real.sqrt_pos.2 hpos
    have hσsq : Real.sqrt (a ⬝ᵥ a) ^ 2 = a ⬝ᵥ a := Real.sq_sqrt hpos.le
    have hsub : {e : Fin n → ℝ | 2 * t * (a ⬝ᵥ a) < (a ⬝ᵥ e) ^ 2} ⊆
        (fun e => a ⬝ᵥ e) ⁻¹' {x | Real.sqrt (a ⬝ᵥ a) * Real.sqrt (2 * t) < |x|} := by
      intro e he
      have he' : 2 * t * (a ⬝ᵥ a) < (a ⬝ᵥ e) ^ 2 := he
      show Real.sqrt (a ⬝ᵥ a) * Real.sqrt (2 * t) < |a ⬝ᵥ e|
      have hlhs : Real.sqrt (a ⬝ᵥ a) * Real.sqrt (2 * t) = Real.sqrt (2 * t * (a ⬝ᵥ a)) := by
        rw [Real.sqrt_mul (show (0 : ℝ) ≤ 2 * t by linarith) (a ⬝ᵥ a),
          mul_comm (Real.sqrt (a ⬝ᵥ a))]
      rw [hlhs]
      have hab : 0 < |a ⬝ᵥ e| := by
        have h2 : 0 < (a ⬝ᵥ e) ^ 2 :=
          lt_of_le_of_lt (mul_nonneg (by linarith) (iib_dot_self_nonneg a)) he'
        have hne : a ⬝ᵥ e ≠ 0 := fun h => by
          rw [h] at h2
          norm_num at h2
        exact abs_pos.2 hne
      rw [Real.sqrt_lt' hab, sq_abs]
      exact he'
    have hNN : NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)
        = NNReal.mk (Real.sqrt (a ⬝ᵥ a) ^ 2) (sq_nonneg _) :=
      NNReal.eq (show a ⬝ᵥ a = Real.sqrt (a ⬝ᵥ a) ^ 2 from hσsq.symm)
    calc stdGaussPi n {e | 2 * t * (a ⬝ᵥ a) < (a ⬝ᵥ e) ^ 2}
        ≤ stdGaussPi n ((fun e => a ⬝ᵥ e) ⁻¹' {x | Real.sqrt (a ⬝ᵥ a) * Real.sqrt (2 * t) < |x|}) :=
          measure_mono hsub
      _ ≤ (stdGaussPi n).map (fun e => a ⬝ᵥ e)
            {x | Real.sqrt (a ⬝ᵥ a) * Real.sqrt (2 * t) < |x|} :=
          Measure.le_map_apply (D1.meas_dot a).aemeasurable _
      _ = gaussianReal 0 (NNReal.mk (Real.sqrt (a ⬝ᵥ a) ^ 2) (sq_nonneg _))
            {x | Real.sqrt (a ⬝ᵥ a) * Real.sqrt (2 * t) < |x|} := by
          rw [stdGaussPi_map_dotProduct, hNN]
      _ ≤ ENNReal.ofReal (2 * Real.exp (-t)) := gaussianReal_abs_gt_le_sigma hσ0 ht.le

/-- **The noise event has conditional probability `≥ 1 − (2 + 2s) e^{-t}`, for every design.** -/
theorem iib_noise_le {n p : ℕ} (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (S : Finset (Fin p)) {s : ℕ} (hS : S.card ≤ s) {t : ℝ} (ht : 0 < t) :
    stdGaussPi n (Prod.mk X ⁻¹'
        {z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) | iibNoiseBad β S t z.1 z.2})
      ≤ ENNReal.ofReal ((2 + 2 * (s : ℝ)) * Real.exp (-t)) := by
  have hpre : Prod.mk X ⁻¹' {z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) | iibNoiseBad β S t z.1 z.2}
      = {e | iibNoiseBad β S t X e} := rfl
  rw [hpre]
  have hsub : {e | iibNoiseBad β S t X e} ⊆
      ({e | IsConstVec (yraw (noiseData X β e))} ∪
        {ε : Fin n → ℝ | ¬ (|(LX.eC ε ⬝ᵥ LX.eC ε) - ((n : ℝ) - 1)|
          ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)}) ∪
        ⋃ j ∈ S, {e : Fin n → ℝ | 2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2} := by
    intro e he
    have he' : iibNoiseBad β S t X e := he
    unfold iibNoiseBad at he'
    rcases he' with h | h | ⟨j, hj, h⟩
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr (not_le.2 h))
    · exact Or.inr (Set.mem_iUnion₂.2 ⟨j, hj, h⟩)
  have h1 : stdGaussPi n {e | IsConstVec (yraw (noiseData X β e))} = 0 := D1.const_y_null hn X β
  have h2 := LX.tail_N1 hn ht
  have hexp : 0 ≤ 2 * Real.exp (-t) := by positivity
  have h3 : stdGaussPi n
        (⋃ j ∈ S, {e : Fin n → ℝ | 2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2})
      ≤ ENNReal.ofReal ((s : ℝ) * (2 * Real.exp (-t))) := by
    refine (measure_biUnion_finset_le S _).trans ?_
    calc ∑ j ∈ S, stdGaussPi n
            {e : Fin n → ℝ | 2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2}
        ≤ ∑ _j ∈ S, ENNReal.ofReal (2 * Real.exp (-t)) :=
          Finset.sum_le_sum fun j _ => iib_dot_tail (iibCol X j) ht
      _ = ENNReal.ofReal (∑ _j ∈ S, 2 * Real.exp (-t)) :=
          (ENNReal.ofReal_sum_of_nonneg fun _ _ => hexp).symm
      _ = ENNReal.ofReal ((S.card : ℝ) * (2 * Real.exp (-t))) := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ ENNReal.ofReal ((s : ℝ) * (2 * Real.exp (-t))) :=
          ENNReal.ofReal_le_ofReal
            (mul_le_mul_of_nonneg_right (by exact_mod_cast hS) hexp)
  calc stdGaussPi n {e | iibNoiseBad β S t X e}
      ≤ stdGaussPi n (({e | IsConstVec (yraw (noiseData X β e))} ∪
          {ε : Fin n → ℝ | ¬ (|(LX.eC ε ⬝ᵥ LX.eC ε) - ((n : ℝ) - 1)|
            ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)}) ∪
          ⋃ j ∈ S, {e : Fin n → ℝ | 2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2}) :=
        measure_mono hsub
    _ ≤ (stdGaussPi n {e | IsConstVec (yraw (noiseData X β e))}
          + stdGaussPi n {ε : Fin n → ℝ | ¬ (|(LX.eC ε ⬝ᵥ LX.eC ε) - ((n : ℝ) - 1)|
            ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)})
        + stdGaussPi n
          (⋃ j ∈ S, {e : Fin n → ℝ | 2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2}) :=
        (measure_union_le _ _).trans (add_le_add (measure_union_le _ _) le_rfl)
    _ ≤ (0 + ENNReal.ofReal (2 * Real.exp (-t))) + ENNReal.ofReal ((s : ℝ) * (2 * Real.exp (-t))) := by
        rw [h1]
        exact add_le_add (add_le_add le_rfl h2) h3
    _ = ENNReal.ofReal ((2 + 2 * (s : ℝ)) * Real.exp (-t)) := by
        rw [zero_add, ← ENNReal.ofReal_add hexp (by positivity)]
        congr 1
        ring

/-- The noise event is a measurable set of `(design, noise)`. -/
theorem iib_measurableSet_noiseBad {n p : ℕ} (β : Fin p → ℝ) (S : Finset (Fin p)) (t : ℝ) :
    MeasurableSet {z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) | iibNoiseBad β S t z.1 z.2} := by
  have hC : MeasurableSet {D : Data n p | IsConstVec (yraw D)} := by
    have e : {D : Data n p | IsConstVec (yraw D)} = ⋂ i, ⋂ k, {D | yraw D i = yraw D k} := by
      ext D
      simp [IsConstVec]
    rw [e]
    exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun k =>
      measurableSet_eq_fun (D1.meas_yraw i) (D1.meas_yraw k)
  have h1 : Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) =>
      IsConstVec (yraw (noiseData z.1 β z.2)) := by
    have hm : MeasurableSet {z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) |
        IsConstVec (yraw (noiseData z.1 β z.2))} := (D1.noiseEquiv (n := n) β).measurable hC
    exact measurableSet_setOfPred.1 hm
  have hE : Continuous fun e : Fin n → ℝ => LX.eC e := by
    refine continuous_pi fun i => ?_
    simp only [LX.eC]
    exact (continuous_apply i).sub ((continuous_finsetSum _ fun k _ => continuous_apply k).div_const _)
  have h2 : Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) =>
      2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t < |LX.eC z.2 ⬝ᵥ LX.eC z.2 - ((n : ℝ) - 1)| := by
    have hf : Continuous fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) =>
        |LX.eC z.2 ⬝ᵥ LX.eC z.2 - ((n : ℝ) - 1)| :=
      (((hE.comp continuous_snd).dotProduct (hE.comp continuous_snd)).sub continuous_const).abs
    exact measurableSet_setOfPred.1 (measurableSet_lt measurable_const hf.measurable)
  have hDX : Measurable fun X : Fin n → Fin p → ℝ => DX X :=
    measurable_pi_iff.mpr fun i => (measurable_pi_apply i).prodMk measurable_const
  have hcol : ∀ (j : Fin p) (i : Fin n),
      Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => iibCol z.1 j i := by
    intro j i
    exact ((D1.meas_Xstd i j).comp hDX).comp measurable_fst
  have h3 : ∀ j : Fin p, Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) =>
      2 * t * (iibCol z.1 j ⬝ᵥ iibCol z.1 j) < (iibCol z.1 j ⬝ᵥ z.2) ^ 2 := by
    intro j
    have hdd : Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) =>
        iibCol z.1 j ⬝ᵥ iibCol z.1 j := by
      unfold dotProduct
      exact Finset.measurable_sum _ fun i _ => (hcol j i).mul (hcol j i)
    have hde : Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => iibCol z.1 j ⬝ᵥ z.2 := by
      unfold dotProduct
      exact Finset.measurable_sum _ fun i _ =>
        (hcol j i).mul ((measurable_pi_apply i).comp measurable_snd)
    exact measurableSet_setOfPred.1 (measurableSet_lt (measurable_const.mul hdd) (hde.pow_const 2))
  have h4 : Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) =>
      ∃ j, j ∈ S ∧ 2 * t * (iibCol z.1 j ⬝ᵥ iibCol z.1 j) < (iibCol z.1 j ⬝ᵥ z.2) ^ 2 :=
    Measurable.exists fun j =>
      (measurable_const : Measurable fun _ : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => j ∈ S).and (h3 j)
  exact measurableSet_setOfPred.2 (h1.or (h2.or h4))

/-! ## 7. Tonelli over design × noise (no measurability of the failure set) -/

/-- For the unit-noise truth at `n`: if every design of `G` and every noise outside a measurable `N` give a data set
outside `Bad`, and every design section of `N` has `N(0, I)`-measure `≤ c`, then
`P(Bad) ≤ P(design ∉ G) + c` (outer measures). -/
theorem iib_iidLaw_le (tr : TruthSeq) (n : ℕ) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (Bad : Data n (tr.p n) → Prop) (G : Set (Fin n → Fin (tr.p n) → ℝ))
    (N : Set ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ))) (hN : MeasurableSet N) (c : ℝ≥0∞)
    (hc : ∀ X, stdGaussPi n (Prod.mk X ⁻¹' N) ≤ c)
    (hgood : ∀ X ∈ G, ∀ e, (X, e) ∉ N → ¬ Bad (noiseData X (tr.β n) e)) :
    tr.iidLaw n {D | Bad D} ≤ tr.iidLaw n {D | (fun i => (D i).1) ∉ G} + c := by
  classical
  have : IsProbabilityMeasure (Measure.pi fun _ : Fin n => tr.Px n) := inferInstance
  have hrem : tr.iidLaw n {D | (fun i => (D i).1) ∉ G}
      = (Measure.pi fun _ : Fin n => tr.Px n) {X | X ∉ G} := by
    rw [D1.iidLaw_apply tr n hα hσ]
    have e : (D1.noiseEquiv (n := n) (tr.β n)) ⁻¹' {D | (fun i => (D i).1) ∉ G}
        = {X | X ∉ G} ×ˢ Set.univ := by
      ext z
      simp [D1.noiseEquiv_apply, noiseData]
    rw [e, Measure.prod_prod, measure_univ, mul_one]
  rw [hrem, D1.iidLaw_apply tr n hα hσ]
  have hsub : (D1.noiseEquiv (n := n) (tr.β n)) ⁻¹' {D | Bad D} ⊆ ({X | X ∉ G} ×ˢ Set.univ) ∪ N := by
    rintro ⟨X, e⟩ hz
    by_cases hX : X ∈ G
    · right
      by_contra hN'
      exact hgood X hX e hN' hz
    · left
      exact ⟨hX, Set.mem_univ _⟩
  calc ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n))
        ((D1.noiseEquiv (n := n) (tr.β n)) ⁻¹' {D | Bad D})
      ≤ ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n))
          (({X | X ∉ G} ×ˢ Set.univ) ∪ N) := measure_mono hsub
    _ ≤ ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)) ({X | X ∉ G} ×ˢ Set.univ)
        + ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)) N := measure_union_le _ _
    _ ≤ (Measure.pi fun _ : Fin n => tr.Px n) {X | X ∉ G} + c := by
        rw [Measure.prod_prod, measure_univ, mul_one, Measure.prod_apply hN]
        refine add_le_add le_rfl ?_
        calc ∫⁻ X, stdGaussPi n (Prod.mk X ⁻¹' N) ∂(Measure.pi fun _ : Fin n => tr.Px n)
            ≤ ∫⁻ _X, c ∂(Measure.pi fun _ : Fin n => tr.Px n) := lintegral_mono fun X => hc X
          _ = c := by rw [lintegral_const, measure_univ, mul_one]

/-! ## 8. Reduction to unit noise -/

lemma iib_betaBar_affineY {n p : ℕ} (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p)
    (S : Finset (Fin p)) (j : Fin p) :
    ThmM.betaBar (affineY a c D) S j = c * ThmM.betaBar D S j := by
  unfold ThmM.betaBar
  by_cases h : j ∈ S
  · rw [dite_eq_left h, dite_eq_left h, sy_affineY hn hc, ystd_affineY hn hc]
    show c * sy D * slabMean n (Aof D S) (ystd D) ⟨j, h⟩ / dcol D j
      = c * (sy D * slabMean n (Aof D S) (ystd D) ⟨j, h⟩ / dcol D j)
    ring
  · rw [dite_eq_right h, dite_eq_right h, mul_zero]

lemma iib_condMeanV_affineY {n p : ℕ} (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p)
    (S : Finset (Fin p)) :
    ThmM.condMeanV n (affineY a c D) S = c ^ 2 * ThmM.condMeanV n D S := by
  have hQ : QS (affineY a c D) S = QS D S := by
    show Qscore n (Aof D S) (ystd (affineY a c D)) = Qscore n (Aof D S) (ystd D)
    rw [ystd_affineY hn hc]
  unfold ThmM.condMeanV ThmM.BS bPost
  rw [hQ, sy_affineY hn hc]
  ring

/-- The algebra of `RnCoef_affineY`: the factor `σ²` of the coefficient and spread parts cancels `n/σ²`. -/
lemma iib_scale_alg {n σ m w k c l : ℝ} (hσ : σ ≠ 0) :
    n / σ ^ 2 * (2 * (σ ^ 2 * m) + 2 * w * (k * n * (σ ^ 2 * c) / l))
      = n / 1 ^ 2 * (2 * m + 2 * w * (k * n * c / l)) := by
  calc n / σ ^ 2 * (2 * (σ ^ 2 * m) + 2 * w * (k * n * (σ ^ 2 * c) / l))
      = (n / σ ^ 2 * σ ^ 2) * (2 * m + 2 * w * (k * n * c / l)) := by ring
    _ = n * (2 * m + 2 * w * (k * n * c / l)) := by rw [div_mul_cancel₀ _ (pow_ne_zero 2 hσ)]
    _ = n / 1 ^ 2 * (2 * m + 2 * w * (k * n * c / l)) := by ring

/-- **`R_n` is invariant under the unit-noise reduction** (`TS.PD.red`): for `σ > 0`,
`R_n(tr, α + σ D') = R_n(red tr, D')`. -/
theorem RnCoef_affineY (tr : TruthSeq) (n : ℕ) (hn : n ≠ 0) (hσ : 0 < tr.σ n)
    (D : Data n (tr.p n)) :
    RnCoef tr n (affineY (tr.α n) (tr.σ n) D) = RnCoef (TS.PD.red tr) n D := by
  have hE := exceptional_affineY hσ (tr.α n) D
  have hσ' : (TS.PD.red tr).σ n = 1 := TS.PD.red_σ tr hσ
  unfold RnCoef
  by_cases hD : Exceptional D
  · rw [ite_eq_right (fun h => h.1 (hE.2 hD)), ite_eq_right (fun h => h.1 hD)]
  · rw [ite_eq_left ⟨fun h => hD (hE.1 h), hσ⟩, ite_eq_left ⟨hD, by rw [hσ']; exact one_pos⟩, hσ',
      TS.PD.red_S0 tr hσ]
    change (n : ℝ) / tr.σ n ^ 2 * condWSq (affineY (tr.α n) (tr.σ n) D) (tr.S0 n) (tr.sd n) (tr.β n)
        (lamS (affineY (tr.α n) (tr.σ n) D) (tr.S0 n))
      = (n : ℝ) / 1 ^ 2 * condWSq D (tr.S0 n) (tr.sd n) (fun j => tr.β n j / tr.σ n)
        (lamS D (tr.S0 n))
    have hmW : meanW (affineY (tr.α n) (tr.σ n) D) (tr.S0 n) (tr.sd n) (tr.β n)
        = tr.σ n ^ 2 * meanW D (tr.S0 n) (tr.sd n) (fun j => tr.β n j / tr.σ n) := by
      unfold meanW
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [iib_betaBar_affineY hn hσ (tr.α n) D (tr.S0 n) j]
      have hsplit : tr.σ n * ThmM.betaBar D (tr.S0 n) j - tr.β n j
          = tr.σ n * (ThmM.betaBar D (tr.S0 n) j - tr.β n j / tr.σ n) := by
        rw [mul_sub, mul_div_cancel₀ _ hσ.ne']
      show (tr.sd n j * (tr.σ n * ThmM.betaBar D (tr.S0 n) j - tr.β n j)) ^ 2
        = tr.σ n ^ 2 * (tr.sd n j * (ThmM.betaBar D (tr.S0 n) j - tr.β n j / tr.σ n)) ^ 2
      rw [hsplit]
      ring
    have hcm := iib_condMeanV_affineY hn hσ (tr.α n) D (tr.S0 n)
    have hcW : cW (affineY (tr.α n) (tr.σ n) D) (tr.S0 n) (tr.sd n) = cW D (tr.S0 n) (tr.sd n) := rfl
    have hlam : lamS (affineY (tr.α n) (tr.σ n) D) (tr.S0 n) = lamS D (tr.S0 n) := rfl
    unfold condWSq
    rw [hmW, hcm, hcW, hlam]
    exact iib_scale_alg hσ.ne'

/-! ## 9. Assembly of Step 2: `R_n = O_P(1)` -/

/-- **Step 2 for the unit-noise truth** at one `n` (from `max{n_{C_q+1}, n_B, 2s}` on): `P(Exc ∨ R_n > K)` is at most
`P(𝒜_nᶜ) + (2 + 2s_𝒞) e^{-t}`. -/
theorem iib_red_bound (sC : ℕ) {A L cψ κbar φ : ℝ} (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (tr : TruthSeq)
    (hSel : SelAssumptions tr (fun m => tr.iidLaw m) sC A L cψ κbar φ) (n : ℕ)
    (hnW : nWindow tr sC A L cψ ≤ n) (hnB : nB sC A L ≤ n) (hn2s : 2 * sC ≤ n) {t : ℝ}
    (ht : 0 < t) :
    (TS.PD.red tr).iidLaw n
        {D | Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef (TS.PD.red tr) n D}
      ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4)))
        + ENNReal.ofReal ((2 + 2 * (sC : ℝ)) * Real.exp (-t)) := by
  classical
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, -⟩ := nB_spec sC hA hL0
  have hn3 : 3 ≤ n := hnB3.trans hnB
  have hσ : 0 < tr.σ n := hSel.gl.σ_pos n
  have hSel' := TS.PD.selAssumptions_red hSel
  have hα' : (TS.PD.red tr).α n = 0 := TS.PD.red_α tr n
  have hσ' : (TS.PD.red tr).σ n = 1 := TS.PD.red_σ tr hσ
  obtain ⟨hPdes, hgood⟩ := TS.PD.design_step hSel' hA hL hcψ hκ hφ0 n hσ' hnW hnB hn2s
  obtain ⟨hp2, -⟩ := hSel.dim.bounds n (by omega)
  have hp2' : 2 ≤ (TS.PD.red tr).p n := hp2
  have hcard : (suppF ((TS.PD.red tr).β n)).card ≤ sC := by
    rw [← TS.PD.S0_eq_suppF]
    exact hSel'.sparse.card_S0_le n
  refine (iib_iidLaw_le (TS.PD.red tr) n hα' hσ'
    (fun D => Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef (TS.PD.red tr) n D)
    (TS.PD.Agood (TS.PD.red tr) sC A n)
    {z | iibNoiseBad ((TS.PD.red tr).β n) (suppF ((TS.PD.red tr).β n)) t z.1 z.2}
    (iib_measurableSet_noiseBad _ _ _)
    (ENNReal.ofReal ((2 + 2 * (sC : ℝ)) * Real.exp (-t)))
    (fun X => iib_noise_le (by omega) X _ _ hcard ht) ?_).trans ?_
  · intro X hX e hN
    have hN' : ¬ iibNoiseBad ((TS.PD.red tr).β n) (suppF ((TS.PD.red tr).β n)) t X e := hN
    unfold iibNoiseBad at hN'
    have hny : ¬ IsConstVec (yraw (noiseData X ((TS.PD.red tr).β n) e)) := fun h => hN' (Or.inl h)
    have hb : ¬ (2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t < |LX.eC e ⬝ᵥ LX.eC e - ((n : ℝ) - 1)|) :=
      fun h => hN' (Or.inr (Or.inl h))
    have hc : ∀ j ∈ suppF ((TS.PD.red tr).β n),
        ¬ (2 * t * (iibCol X j ⬝ᵥ iibCol X j) < (iibCol X j ⬝ᵥ e) ^ 2) :=
      fun j hj h => hN' (Or.inr (Or.inr ⟨j, hj, h⟩))
    obtain ⟨hcl, -, -⟩ := hgood X hX
    have hE1 : E1 ((TS.PD.red tr).sd n) (DX X) := hX.1.1
    have hfl0 := hcl.floor_lam ∅ (Finset.disjoint_empty_left _)
      (by rw [Finset.card_empty]; exact Nat.zero_le _)
    rw [Finset.union_empty] at hfl0
    have hgram : gram (noiseData X ((TS.PD.red tr).β n) e) (suppF ((TS.PD.red tr).β n))
        = TS.gramT X (suppF ((TS.PD.red tr).β n)) := (gram_eq_Aof _ _).trans rfl
    have hfl : ((n : ℝ) - 1) * (φ / 2) ^ 2
        ≤ lambdaMin (gram (noiseData X ((TS.PD.red tr).β n) e) (suppF ((TS.PD.red tr).β n))) := by
      rw [hgram]
      exact hfl0
    have hu : LX.eC e ⬝ᵥ LX.eC e ≤ 2 * ((n : ℝ) - 1) + 3 * t :=
      iib_u_bound (by omega) ht.le (not_lt.1 hb)
    have hcc : ∀ j ∈ suppF ((TS.PD.red tr).β n), (iibCol X j ⬝ᵥ e) ^ 2 ≤ 2 * t * ((n : ℝ) - 1) := by
      intro j hj
      have h := not_lt.1 (hc j hj)
      rwa [iib_col_dot_self (by omega) X j (hcl.nonconst j)] at h
    obtain ⟨hD, hbound⟩ := iib_det_bound hn3 hp2' (by linarith : (0 : ℝ) ≤ 2 * κbar)
      (by linarith : (0 : ℝ) < φ / 2) ht.le X ((TS.PD.red tr).β n) e ((TS.PD.red tr).sd n)
      hcl.nonconst hcard hcl.energy hfl hE1 hny hu hcc
    intro hbad
    rcases hbad with hex | hlt
    · exact hD hex
    · have hR : RnCoef (TS.PD.red tr) n (noiseData X ((TS.PD.red tr).β n) e)
          = (n : ℝ) * condWSq (noiseData X ((TS.PD.red tr).β n) e) (suppF ((TS.PD.red tr).β n))
              ((TS.PD.red tr).sd n) ((TS.PD.red tr).β n)
              (lamS (noiseData X ((TS.PD.red tr).β n) e) (suppF ((TS.PD.red tr).β n))) := by
        unfold RnCoef
        rw [ite_eq_left ⟨hD, by rw [hσ']; exact one_pos⟩, hσ', TS.PD.S0_eq_suppF]
        ring
      rw [hR] at hlt
      exact lt_irrefl _ (lt_of_lt_of_le hlt hbound)
  · exact add_le_add hPdes le_rfl

/-- **Step 2 at one `n`**, original scale: `P(Exc ∨ R_n > K) ≤ 5p e^{-c₂n/L⁴} + (2 + 2s_𝒞) e^{-t}` from
`max{n_{C_q+1}, n_B, 2s_𝒞}` on. -/
theorem iib_Rn_tail (sC : ℕ) {A L cψ κbar φ : ℝ} (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (tr : TruthSeq)
    (hSel : SelAssumptions tr (fun m => tr.iidLaw m) sC A L cψ κbar φ) (n : ℕ)
    (hnW : nWindow tr sC A L cψ ≤ n) (hnB : nB sC A L ≤ n) (hn2s : 2 * sC ≤ n) {t : ℝ}
    (ht : 0 < t) :
    tr.iidLaw n {D | Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef tr n D}
      ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4)))
        + ENNReal.ofReal ((2 + 2 * (sC : ℝ)) * Real.exp (-t)) := by
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, -⟩ := nB_spec sC hA hL0
  have hn0 : n ≠ 0 := by omega
  have hσ : 0 < tr.σ n := hSel.gl.σ_pos n
  have hsub : {D : Data n (tr.p n) | Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef tr n D}
      ⊆ scaleY (tr.α n) (tr.σ n) ⁻¹'
        {D' : Data n (tr.p n) | Exceptional D' ∨
          Kdet sC (2 * κbar) (φ / 2) t < RnCoef (TS.PD.red tr) n D'} := by
    intro D hD
    have hE := TS.PD.exceptional_scaleY hσ (tr.α n) D
    have hR := RnCoef_affineY tr n hn0 hσ (scaleY (tr.α n) (tr.σ n) D)
    rw [affineY_scaleY hσ.ne'] at hR
    rcases hD with h | h
    · exact Or.inl (hE.2 h)
    · exact Or.inr (lt_of_lt_of_eq h hR)
  have hmeas : Measurable (scaleY (n := n) (p := tr.p n) (tr.α n) (tr.σ n)) :=
    TS.PD.measurable_scaleY _ _
  calc tr.iidLaw n {D | Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef tr n D}
      ≤ tr.iidLaw n (scaleY (tr.α n) (tr.σ n) ⁻¹'
          {D' : Data n (tr.p n) | Exceptional D' ∨
            Kdet sC (2 * κbar) (φ / 2) t < RnCoef (TS.PD.red tr) n D'}) := measure_mono hsub
    _ ≤ (tr.iidLaw n).map (scaleY (tr.α n) (tr.σ n))
          {D' : Data n (tr.p n) | Exceptional D' ∨
            Kdet sC (2 * κbar) (φ / 2) t < RnCoef (TS.PD.red tr) n D'} :=
        Measure.le_map_apply hmeas.aemeasurable _
    _ = (TS.PD.red tr).iidLaw n
          {D' : Data n (tr.p n) | Exceptional D' ∨
            Kdet sC (2 * κbar) (φ / 2) t < RnCoef (TS.PD.red tr) n D'} := by
        rw [TS.PD.iidLaw_red_eq tr hσ]
        rfl
    _ ≤ _ := iib_red_bound sC hA hL hcψ hκ hφ0 tr hSel n hnW hnB hn2s ht

/-- The noise level `t = t(ε)`: `(2 + 2s) e^{-t} ≤ ε/2`. -/
lemma iib_exists_t (sC : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ t : ℝ, 0 < t ∧ (2 + 2 * (sC : ℝ)) * Real.exp (-t) ≤ ε / 2 := by
  have ha0 : 0 < 4 * ((sC : ℝ) + 1) / ε := by positivity
  refine ⟨max 1 (Real.log (4 * ((sC : ℝ) + 1) / ε)), lt_of_lt_of_le one_pos (le_max_left _ _), ?_⟩
  have h1 : Real.exp (-(max 1 (Real.log (4 * ((sC : ℝ) + 1) / ε))))
      ≤ Real.exp (-(Real.log (4 * ((sC : ℝ) + 1) / ε))) :=
    Real.exp_le_exp.2 (neg_le_neg (le_max_right _ _))
  rw [Real.exp_neg (Real.log (4 * ((sC : ℝ) + 1) / ε)), Real.exp_log ha0, inv_div] at h1
  have h3 : 0 ≤ 2 + 2 * (sC : ℝ) := by positivity
  have h2 : (2 + 2 * (sC : ℝ)) * (ε / (4 * ((sC : ℝ) + 1))) = ε / 2 := by
    rw [mul_div_assoc', div_eq_div_iff (by positivity) (by norm_num)]
    ring
  calc (2 + 2 * (sC : ℝ)) * Real.exp (-(max 1 (Real.log (4 * ((sC : ℝ) + 1) / ε))))
      ≤ (2 + 2 * (sC : ℝ)) * (ε / (4 * ((sC : ℝ) + 1))) := mul_le_mul_of_nonneg_left h1 h3
    _ = ε / 2 := h2

/-- The design onset: `5 p e^{-c₂n/L⁴} ≤ ε/2` for `p ≤ n^A`, from a law-free index on. -/
lemma iib_exists_design_onset {A L ε : ℝ} (hA : 0 ≤ A) (hL : 0 < L) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ p : ℕ, (p : ℝ) ≤ (n : ℝ) ^ A →
      5 * (p : ℝ) * Real.exp (-(c2 * n / L ^ 4)) ≤ ε / 2 := by
  obtain ⟨N, hN⟩ := exists_onset_design (c := 1) (A := A) (L := L) one_pos hA hL
  refine ⟨max 3 (max N (⌈2 / ε⌉₊ + 1)), fun n hn p hp => ?_⟩
  simp only [max_le_iff] at hn
  obtain ⟨hn3, hnN, hnε⟩ := hn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have h1 := hN n hnN 1 (by rw [one_mul]; exact TS.PD.log_le_sqrt_self hn0)
  have h2 : (n : ℝ) ^ (-((1 : ℝ) * 1)) = (n : ℝ)⁻¹ := by rw [one_mul, Real.rpow_neg_one]
  rw [h2] at h1
  have hexp := Real.exp_pos (-(c2 * n / L ^ 4))
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  have h3 : 5 * (p : ℝ) * Real.exp (-(c2 * n / L ^ 4))
      ≤ 10 * (n : ℝ) ^ A * Real.exp (-(c2 * n / L ^ 4)) := by
    have := mul_le_mul_of_nonneg_right hp hexp.le
    nlinarith
  have h4 : (n : ℝ)⁻¹ ≤ ε / 2 := by
    have hc := Nat.le_ceil (2 / ε)
    have hnε' : ((⌈2 / ε⌉₊ : ℕ) : ℝ) + 1 ≤ n := by exact_mod_cast hnε
    have h5 : 2 / ε < n := by linarith
    rw [div_lt_iff₀ hε] at h5
    rw [inv_eq_one_div, div_le_iff₀ hn0]
    linarith
  linarith

/-- **Item 3, third clause: `R_n = O_P(1)`** (paper Step 2), with `R := RnCoef`; `K_R`, `n_R` law-free, starting
index `max{n_{C_q+1}, n_R}`. A7′(b) is not used. -/
theorem RnCoef_isBigO_one (sC : ℕ) (A L cψ κbar φ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (_hφ1 : φ ≤ 1) :
    ∀ ε : ℝ, 0 < ε → ∃ KR : ℝ, ∃ nR : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ n : ℕ, max (nWindow tr sC A L cψ) nR ≤ n →
          Pstar n {ω | Exceptional (DnC n ω) ∨ KR < RnCoef tr n (DnC n ω)} ≤ ENNReal.ofReal ε := by
  intro ε hε
  have hA0 : (0 : ℝ) ≤ A := by linarith
  have hL0 : 0 < L := by linarith
  obtain ⟨t, ht0, htε⟩ := iib_exists_t sC hε
  obtain ⟨ND, hND⟩ := iib_exists_design_onset hA0 hL0 hε
  refine ⟨Kdet sC (2 * κbar) (φ / 2) t, max (2 * sC) (max (nB sC A L) ND), ?_⟩
  intro tr Q Ω _ Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl n hn
  simp only [max_le_iff] at hn
  obtain ⟨hnW, hn2s, hnB, hnND⟩ := hn
  have hSel := hA9.toSelAssumptions hSp hs0 hDim hSG hNC hSNR hFl
  obtain ⟨hnB3, -⟩ := nB_spec sC hA hL0
  obtain ⟨-, hpA⟩ := hDim.bounds n (by omega)
  refine Cor2.pstar_setOf_le hA9 n
    (fun D => Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef tr n D) ?_
  calc tr.iidLaw n {D | Exceptional D ∨ Kdet sC (2 * κbar) (φ / 2) t < RnCoef tr n D}
      ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4)))
        + ENNReal.ofReal ((2 + 2 * (sC : ℝ)) * Real.exp (-t)) :=
        iib_Rn_tail sC hA hL hcψ hκ hφ0 tr hSel n hnW hnB hn2s ht0
    _ ≤ ENNReal.ofReal (ε / 2) + ENNReal.ofReal (ε / 2) :=
        add_le_add (ENNReal.ofReal_le_ofReal (hND n hnND (tr.p n) hpA))
          (ENNReal.ofReal_le_ofReal htε)
    _ = ENNReal.ofReal ε := by
        rw [← ENNReal.ofReal_add (by linarith) (by linarith), add_halves]

/-! ## 10. Step 3: rates in both norms -/

lemma iib_stdNorm_sq (tr : TruthSeq) (n : ℕ) (δ : Fin (tr.p n) → ℝ) :
    stdNorm tr n δ ^ 2 = ∑ j, (tr.sd n j * δ j) ^ 2 := by
  have hv : ∀ j, 0 ≤ tr.var n j := fun j => ProbabilityTheory.variance_nonneg _ _
  unfold stdNorm
  rw [Real.sq_sqrt (Finset.sum_nonneg fun j _ => mul_nonneg (hv j) (sq_nonneg _))]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hs : tr.sd n j ^ 2 = tr.var n j := Real.sq_sqrt (hv j)
  rw [mul_pow, hs]

/-- **Step 3, prediction norm** (pointwise): on `S = S₀` the prediction error is supported on `S₀` and
`‖δ‖_pr² ≤ |S₀| ‖δ‖_st²`, so `Π{‖β − β^𝒞‖_pr > cσ/√n ∣ D} ≤ {1 − Π(S₀ ∣ D)} + |S₀| R_n/c²`. -/
theorem iib_pr_le (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (hD : ¬ Exceptional D)
    (hσ : 0 < tr.σ n) (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hs0 : 1 ≤ (tr.S0 n).card) (c : ℝ) (hc : 0 < c) :
    postProb D (fun S θ _ => c * tr.σ n / Real.sqrt (n : ℝ) <
        predNorm tr n (fun j => betaOrig D S θ j - tr.β n j))
      ≤ (1 - postModel D (tr.S0 n)) + ((tr.S0 n).card : ℝ) * RnCoef tr n D / c ^ 2 := by
  have hn1 := c3_one_le D hD
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn1
  have hsq : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr hnpos
  have hk0 : (0 : ℝ) < ((tr.S0 n).card : ℝ) := by exact_mod_cast hs0
  have hc' : 0 < c * tr.σ n / Real.sqrt (n : ℝ) := div_pos (mul_pos hc hσ) hsq
  have hτ : 0 < (c * tr.σ n / Real.sqrt (n : ℝ)) ^ 2 / ((tr.S0 n).card : ℝ) :=
    div_pos (pow_pos hc' 2) hk0
  have hE : ∀ (θ : (tr.S0 n) → ℝ) (v : ℝ),
      (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (_ : ℝ) => c * tr.σ n / Real.sqrt (n : ℝ) <
        predNorm tr n (fun j => betaOrig D S θ j - tr.β n j)) (tr.S0 n) θ v →
      (c * tr.σ n / Real.sqrt (n : ℝ)) ^ 2 / ((tr.S0 n).card : ℝ)
        < ∑ j, (tr.sd n j * (betaOrig D (tr.S0 n) θ j - tr.β n j)) ^ 2 := by
    intro θ v hθ
    have hθ' : c * tr.σ n / Real.sqrt (n : ℝ)
        < predNorm tr n (fun j => betaOrig D (tr.S0 n) θ j - tr.β n j) := hθ
    have hsupp : ∀ j, j ∉ tr.S0 n → (fun j => betaOrig D (tr.S0 n) θ j - tr.β n j) j = 0 := by
      intro j hj
      have h1 : betaOrig D (tr.S0 n) θ j = 0 := by
        unfold betaOrig
        rw [dite_eq_right hj]
      show betaOrig D (tr.S0 n) θ j - tr.β n j = 0
      rw [h1, iib_beta_zero_of_not_mem_S0 tr n j hj, sub_zero]
    have h1 := predNorm_sq_le_card_mul_stdNorm_sq tr n hL2 (tr.S0 n) _ hsupp
    have h2 : (c * tr.σ n / Real.sqrt (n : ℝ)) ^ 2
        < predNorm tr n (fun j => betaOrig D (tr.S0 n) θ j - tr.β n j) ^ 2 := by
      nlinarith [hθ', hc'.le]
    rw [iib_stdNorm_sq] at h1
    rw [div_lt_iff₀ hk0]
    nlinarith [h1, h2]
  have h := postProb_le_tv_markov D hD (tr.S0 n) (tr.sd n) (tr.β n) hτ
    (fun S θ _ => c * tr.σ n / Real.sqrt (n : ℝ) <
      predNorm tr n (fun j => betaOrig D S θ j - tr.β n j)) hE
  have hval : condWSq D (tr.S0 n) (tr.sd n) (tr.β n) (lamS D (tr.S0 n))
        / ((c * tr.σ n / Real.sqrt (n : ℝ)) ^ 2 / ((tr.S0 n).card : ℝ))
      = ((tr.S0 n).card : ℝ) * RnCoef tr n D / c ^ 2 := by
    unfold RnCoef
    rw [ite_eq_left (And.intro hD hσ), div_pow, mul_pow, Real.sq_sqrt hnpos.le, div_div_eq_mul_div,
      div_div_eq_mul_div]
    ring
  rw [hval] at h
  exact h

lemma iib_measure_le_of_subset {α : Type*} [MeasurableSpace α] (μ : Measure α) {s t1 t2 : Set α}
    {b : ℝ} (hb : 0 ≤ b) (h : s ⊆ t1 ∪ t2) (h1 : μ t1 ≤ ENNReal.ofReal (b / 2))
    (h2 : μ t2 ≤ ENNReal.ofReal (b / 2)) : μ s ≤ ENNReal.ofReal b := by
  calc μ s ≤ μ (t1 ∪ t2) := measure_mono h
    _ ≤ μ t1 + μ t2 := measure_union_le _ _
    _ ≤ ENNReal.ofReal (b / 2) + ENNReal.ofReal (b / 2) := add_le_add h1 h2
    _ = ENNReal.ofReal b := by
        rw [← ENNReal.ofReal_add (by linarith) (by linarith), add_halves]

/-- **Step 3, pointwise**: outside the two failure events of items 2 and 3, and for `a_n` beyond the threshold of
`K_R`, both posterior tail probabilities are `< η`. -/
theorem iib_rates_pointwise (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (hσ : 0 < tr.σ n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hs0 : 1 ≤ (tr.S0 n).card)
    {sC : ℕ} (hsC : (tr.S0 n).card ≤ sC) {η Kε KR c : ℝ} (hη : 0 < η)
    (hc : 1 + 2 * ((sC : ℝ) * |KR|) / η ≤ c) (hrn : Kε * rN n < η / 2)
    (h1 : ¬ (Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)))
    (h2 : ¬ (Exceptional D ∨ KR < RnCoef tr n D)) :
    ¬ (Exceptional D ∨ η < postProb D (fun S θ _ => c * tr.σ n / Real.sqrt (n : ℝ) <
        stdNorm tr n (fun j => betaOrig D S θ j - tr.β n j))) ∧
    ¬ (Exceptional D ∨ η < postProb D (fun S θ _ => c * tr.σ n / Real.sqrt (n : ℝ) <
        predNorm tr n (fun j => betaOrig D S θ j - tr.β n j))) := by
  rw [not_or, not_lt] at h1 h2
  obtain ⟨hD, hπ⟩ := h1
  obtain ⟨-, hR⟩ := h2
  have hR0 := RnCoef_nonneg tr n D
  have hk1 : (1 : ℝ) ≤ (tr.S0 n).card := by exact_mod_cast hs0
  have hks : ((tr.S0 n).card : ℝ) ≤ sC := by exact_mod_cast hsC
  have hRa : RnCoef tr n D ≤ |KR| := hR.trans (le_abs_self KR)
  have hKR : RnCoef tr n D ≤ (sC : ℝ) * |KR| := by
    have := mul_le_mul_of_nonneg_right (hk1.trans hks) (abs_nonneg KR)
    linarith
  have hkR : ((tr.S0 n).card : ℝ) * RnCoef tr n D ≤ (sC : ℝ) * |KR| :=
    mul_le_mul hks hRa hR0 (by linarith)
  have hX0 : 0 ≤ 2 * ((sC : ℝ) * |KR|) / η :=
    div_nonneg (by have := abs_nonneg KR; positivity) hη.le
  have hc0 : 0 < c := by linarith
  have hsm1 := iib_div_sq_le hη hR0 hKR hc
  have hsm2 := iib_div_sq_le hη (mul_nonneg (by positivity) hR0) hkR hc
  have hst := postProb_stdNorm_le_RnCoef tr n D hD hσ c hc0
  have hpr := iib_pr_le tr n D hD hσ hL2 hs0 c hc0
  constructor
  · rw [not_or, not_lt]
    exact ⟨hD, by linarith⟩
  · rw [not_or, not_lt]
    exact ⟨hD, by linarith⟩

/-- **Item 4 (paper Step 3)**: for every deterministic `a_n → ∞`, both posterior tail probabilities tend to `0` in
`P*`-probability, with law-free `n₀` and starting index `max{n_{C_q+1}, n_β, n₀}`. -/
theorem coef_IIb_rates (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) :
    ∀ (a : ℕ → ℝ), Filter.Tendsto a Filter.atTop Filter.atTop → ∀ η : ℝ, 0 < η →
      ∀ ε : ℝ, 0 < ε → ∃ n0 : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ n0) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨
                η < postProb (DnC n ω) (fun S θ _ => a n * tr.σ n / Real.sqrt (n : ℝ) <
                  stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))}
              ≤ ENNReal.ofReal ε ∧
            Pstar n {ω | Exceptional (DnC n ω) ∨
                η < postProb (DnC n ω) (fun S θ _ => a n * tr.σ n / Real.sqrt (n : ℝ) <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))}
              ≤ ENNReal.ofReal ε := by
  intro a ha η hη ε hε
  have hε2 : 0 < ε / 2 := by linarith
  have hη2 : 0 < η / 2 := by linarith
  obtain ⟨Kε, nε, hK⟩ :=
    (cor_many_select sC A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ).1 (ε / 2) hε2
  obtain ⟨KR, nR, hR⟩ := RnCoef_isBigO_one sC A L cψ κbar φ hA hL hcψ hκ hφ0 hφ1 (ε / 2) hε2
  have hrt : Filter.Tendsto (fun n : ℕ => Kε * rN n) Filter.atTop (nhds 0) := by
    have h := TS.tendsto_rN.const_mul Kε
    rw [mul_zero] at h
    exact h
  obtain ⟨N1, hN1⟩ := Filter.eventually_atTop.1 ((tendsto_order.1 hrt).2 (η / 2) hη2)
  obtain ⟨N2, hN2⟩ := Filter.eventually_atTop.1
    (Filter.tendsto_atTop.1 ha (1 + 2 * ((sC : ℝ) * |KR|) / η))
  refine ⟨max nε (max nR (max N1 N2)), ?_⟩
  intro tr Q Ω _ Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl nβ hβ n hn
  have hn' := hn
  simp only [max_le_iff] at hn'
  obtain ⟨hnW, hnβ, hnε, hnR, hnN1, hnN2⟩ := hn'
  have hE1 := (hK tr Q Ω Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl).2 nβ hβ n
    (max_le hnW (max_le hnβ hnε))
  have hE2 := hR tr Q Ω Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl n (max_le hnW hnR)
  have hσ : 0 < tr.σ n := hA9.σ_pos n
  have hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n) := fun j => hSG.memLp_two n j
  have hrn := hN1 n hnN1
  have han := hN2 n hnN2
  constructor
  · refine iib_measure_le_of_subset (Pstar n) hε.le ?_ hE1 hE2
    intro ω hω
    by_contra hnot
    rw [Set.mem_union, not_or] at hnot
    exact (iib_rates_pointwise tr n (DnC n ω) hσ hL2 (hs0 n) (hSp.card_S0_le n) hη han hrn
      hnot.1 hnot.2).1 hω
  · refine iib_measure_le_of_subset (Pstar n) hε.le ?_ hE1 hE2
    intro ω hω
    by_contra hnot
    rw [Set.mem_union, not_or] at hnot
    exact (iib_rates_pointwise tr n (DnC n ω) hσ hL2 (hs0 n) (hSp.card_S0_le n) hη han hrn
      hnot.1 hnot.2).2 hω

/-! ## 11. Corollary 3 (II-b) -/

/-- **Corollary 3 (II-b), under exact selection** — the statement of `SmcBvs.cor_coef_IIb` (binders and body
verbatim). Item 1: `postProb_sub_postProbCond_abs_le`. Item 2: `cor_many_select` item 1(b). Item 3: `R := RnCoef`
with `RnCoef_nonneg`, `postProb_stdNorm_le_RnCoef`, `RnCoef_isBigO_one`. Item 4: `coef_IIb_rates`. -/
theorem coef_IIb (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) :
    -- 1. total-variation line, on every data set with a defined posterior giving `S₀^𝒞` positive mass
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D → 0 < postModel D (tr.S0 n) →
      ∀ B : Set (Fin (tr.p n) → ℝ),
        |postProb D (fun S θ _ => betaOrig D S θ ∈ B) -
            postProbCond D (tr.S0 n) (fun S θ _ => betaOrig D S θ ∈ B)|
          ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 2. `1 - Π(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_n)`
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨ Kε * rN n < 1 - postModel (DnC n ω) (tr.S0 n)}
              ≤ ENNReal.ofReal ε) ∧
    -- 3. the Markov remainder `R_n = O_P(1)`
    (∃ R : ∀ (tr : TruthSeq) (n : ℕ), Data n (tr.p n) → ℝ,
      (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), 0 ≤ R tr n D) ∧
      (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D → 0 < tr.σ n →
        ∀ M : ℝ, 0 < M →
          postProb D (fun S θ _ => M * tr.σ n / Real.sqrt (n : ℝ) <
              stdNorm tr n (fun j => betaOrig D S θ j - tr.β n j))
            ≤ (1 - postModel D (tr.S0 n)) + R tr n D / M ^ 2) ∧
      (∀ ε : ℝ, 0 < ε → ∃ KR : ℝ, ∃ nR : ℕ,
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
          (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
          CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
          Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
          SmallSetFloor tr A φ →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) nR ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨ KR < R tr n (DnC n ω)} ≤ ENNReal.ofReal ε)) ∧
    -- 4. convergence in `P*`-probability for every deterministic `a_n → ∞`, both norms
    (∀ (a : ℕ → ℝ), Filter.Tendsto a Filter.atTop Filter.atTop → ∀ η : ℝ, 0 < η →
      ∀ ε : ℝ, 0 < ε → ∃ n0 : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ n0) ≤ n →
            Pstar n {ω | Exceptional (DnC n ω) ∨
                η < postProb (DnC n ω) (fun S θ _ => a n * tr.σ n / Real.sqrt (n : ℝ) <
                  stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))}
              ≤ ENNReal.ofReal ε ∧
            Pstar n {ω | Exceptional (DnC n ω) ∨
                η < postProb (DnC n ω) (fun S θ _ => a n * tr.σ n / Real.sqrt (n : ℝ) <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))}
              ≤ ENNReal.ofReal ε) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro tr n D hD hpos B
    exact postProb_sub_postProbCond_abs_le D hD (tr.S0 n) hpos _
  · intro ε hε
    obtain ⟨Kε, nε, hK⟩ :=
      (cor_many_select sC A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ).1 ε hε
    refine ⟨Kε, nε, ?_⟩
    intro tr Q Ω _ Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl
    exact (hK tr Q Ω Pstar DnC hA9 hSp hs0 hDim hSG hNC hSNR hFl).2
  · exact ⟨RnCoef, RnCoef_nonneg, fun tr n D hD hσ M hM => postProb_stdNorm_le_RnCoef tr n D hD hσ M hM,
      RnCoef_isBigO_one sC A L cψ κbar φ hA hL hcψ hκ hφ0 hφ1⟩
  · exact coef_IIb_rates sC A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ

end SmcBvs.Cor3
