import SmcBvs.Cor3.PostCond
import SmcBvs.ThmM.Proof
import SmcBvs.ThmM.LimitsF2
import SmcBvs.ThmM.LIL
import SmcBvs.ThmS.Integrate
import SmcBvs.Dist.Dist1.Meas

/-!
# Corollary 3 (I-b): the `√n` rate for a fixed candidate set (W3-Ib)

Source: `Manuscript/jrssb_draft/appendix/A5_cor3.tex`, §"Proof of (I-b)" (l.371–426, Steps 1–4, display
`A5:mix`), Lemma `A5:SL` (l.308–345), Lemma `A5:C` (l.266–307), Lemma `A5:Q` (l.250–265);
`Theory_work/Dept/cor3/COR3.md` Part C §C.5; map `Lean/CP1_cor3.md` rows 12–14, D-C3-3.

The main theorem `SmcBvs.Cor3.coef_Ib` has the statement of `SmcBvs.cor_coef_Ib` (`Cor3/Statement.lean`) verbatim.

## Route (the paper's Steps 1–4)
* **Step 1 (`A5:mix`).** `postProb_le_mixture` (PostCond): `Π(E ∣ D) ≤ Π(S ⊉ T ∣ D) + ∑_{S ⊇ T} Π(S ∣ D) Π(E ∣ S, D)`
  with `T = S₀^𝒞`; the weights `Π(S ∣ D)` sum to at most `1` (`ib_postProb_le`).
* **Step 2 (spread)** and **Step 3 (centre)**, per model `S ⊇ T`, on a *good* data set (`IbGood`): Markov
  (`postProbCond_le_of_wsq`, PostCond, deviation D-PC1) with the precision floor
  `λ_H = (n+1)(n-1) λ_min(R)/2` (`ib_gram_quad` + `ThmM.quad_Hmat_ge`), and the deterministic bound
  `n · condWSq ≤ ibConst Q K` (`ib_model_bound`), where
  * the spread term is bounded by `32 k² C_inv Var(y)/λ_min(R)` (Lemma `A5:C`(i) = `condMeanV_le_two`, Step 2);
  * the centre term uses the data-level form of Lemma `A5:C`(iv) (`ib_ystd_eq`: on `S ⊇ T`,
    `ỹ = X_S θ° + ũ` with `θ°_j = d_j β^𝒞_j / s_y`, `ũ = P⊥u / s_y`, `u_i = ε_𝒞(z_i)`, from eq. `A5:exact`),
    the identity `H_S(θ̄_S - θ°) = n X_Sᵀũ - (G_S + I)θ°` (`Hmat_mulVec_slabMean_sub`, PostCond), the floor `H_S ⪰ λ_H I`
    (`ib_sq_le_of_Hmul`: `λ_H² ‖θ̄_S - θ°‖² ≤ ‖r‖²`), and `(n-1) ĉ_{Su}`-type sums
    `X_Sᵀ P⊥ u = D̂_S⁻¹ (∑_i x_{iS} u_i - x̄_S ∑_i u_i)` (`ib_cov_eq`) whose squares are at most `K n`
    on the Chebyshev event.
* **Step 3, probability (A8(b)).** Chebyshev for the i.i.d. mean-zero score sums `∑_{i<n} x_{ij} u_i` and
  `∑_{i<n} u_i` (`ib_cheb`; `E(x_j u) = 0`, `E u = 0` by eq. `A5:normal`, `E(x_j² u²) < ∞` by A8(b)):
  `P{|∑| ≥ √(K n)} ≤ v_o / K`.
* **Lemma `A5:SL` (strong law)** in the form needed: the good event `IbGood` (scales, `λ_min`, `|x̄ - m| ≤ 1`,
  non-exceptional, `Π(S ⊉ T ∣ D) ≤ η/2`) holds eventually on `Ω_inc ∩ Ω₀` (`ib_eventually_good`), where `Ω_inc`
  is the event of `thm_mis` (conclusion (1)(ii), used as a conclusion) and `Ω₀ = ThmM.Omega0` is the strong-law
  event; the good event is measurable (`ib_meas_good`), so `P{not good} → 0` (`ib_tendsto_bad`).
* **Step 4 (assembly).** `coef_Ib`.

## Deviations from the paper's text (constants and bookkeeping only)
* **D-Ib1 (centre, Step 3).** The paper bounds `‖A_n⁻¹ ĉ_{Su}‖` via `A_n⁻¹ → Σ_S⁻¹`. Here the same centre term is
  bounded through the normal equations `H_S(θ̄_S - θ°) = n X_Sᵀũ - (G_S + I)θ°` and the floor `H_S ⪰ λ_H I`
  (equivalent to `‖A_n⁻¹‖ ≤ 1/λ_min(A_n)` on the strong-law event). No convergence of inverses is used.
* **D-Ib2 (Chebyshev variables).** The paper centres `x_{iS}` at `m_S`; here the uncentred scores `x_{ij} u_i`
  (`ThmM.lilW`, `E(x_j u) = 0`) and `∑ u_i` are used, so `x̄_j ∑ u_i` replaces `n(x̄_S - m_S) ū` and is controlled by
  `|x̄_j| ≤ |m_j| + 1` on the strong-law event (constant `ibMx`). Same moments (A8(b), `σ_𝒞²`).
* **D-Ib3 (the `O_P`).** "`W_{n,S} = O_P(1)` and `Π(S ⊉ T ∣ D) → 0` a.s." is made explicit: for `ε > 0` the
  Chebyshev level is `K = 2(V + 1)/ε` (`V = ∑_o E W_o²`), the outer probability of `{¬ good}` tends to `0` (the good
  event is measurable), and `a_n² ≥ 2 |C(K)|/η` from some index on.
* Spread and Markov use the PostCond upper bound `condWSq` (D-PC1) with `λ = λ_H`, not the exact trace identity.

All binders explicit; no `variable`, no instances, no `axiom`/`sorry`.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Matrix
open scoped ENNReal BigOperators

namespace SmcBvs.Cor3

/-! ## 1. Real-number helpers -/

theorem ib_pos_of_sq_ge {x c : ℝ} (hx : 0 ≤ x) (hc : 0 < c) (h : c ≤ x ^ 2) : 0 < x := by
  rcases hx.lt_or_eq with h1 | h1
  · exact h1
  · rw [← h1] at h
    norm_num at h
    linarith

theorem ib_mul3_le {a b c a' b' c' : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h1 : a ≤ a') (h2 : b ≤ b') (h3 : c ≤ c') : a * b * c ≤ a' * b' * c' := by
  have hab : a * b ≤ a' * b' := mul_le_mul_of_nonneg' h1 h2 hb (ha.trans h1)
  exact mul_le_mul_of_nonneg' hab h3 hc (mul_nonneg (ha.trans h1) (hb.trans h2))

theorem ib_mul4_le {a b c d a' b' c' d' : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (h1 : a ≤ a') (h2 : b ≤ b') (h3 : c ≤ c') (h4 : d ≤ d') : a * b * c * d ≤ a' * b' * c' * d' := by
  have habc : a * b * c ≤ a' * b' * c' := ib_mul3_le ha hb hc h1 h2 h3
  exact mul_le_mul_of_nonneg' habc h4 hd
    (mul_nonneg (mul_nonneg (ha.trans h1) (hb.trans h2)) (hc.trans h3))

theorem ib_dcol_nonneg {n k : ℕ} (D : Data n k) (j : Fin k) : 0 ≤ dcol D j := by
  unfold dcol ssd
  exact Real.sqrt_nonneg _

theorem ib_sy_nonneg {n k : ℕ} (D : Data n k) : 0 ≤ sy D := by
  unfold sy ssd
  exact Real.sqrt_nonneg _

/-! ## 2. Lemma `A5:C`(iv) at the data level (eq. `A5:exact`) -/

theorem ib_smean_add {n : ℕ} (v w : Fin n → ℝ) :
    smean (fun i => v i + w i) = smean v + smean w := by
  unfold smean
  rw [Finset.sum_add_distrib, add_div]

theorem ib_smean_const {n : ℕ} (hn : 1 ≤ n) (c : ℝ) : smean (fun _ : Fin n => c) = c := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  unfold smean
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    mul_div_cancel_left₀ c hn']

theorem ib_smean_lin {n k : ℕ} (D : Data n k) (b : Fin k → ℝ) :
    smean (fun i => ∑ j, xcol D j i * b j) = ∑ j, xbar D j * b j := by
  unfold xbar smean
  rw [Finset.sum_comm, Finset.sum_div]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Finset.sum_mul]
  ring

/-- **`A5:C`(iv), data level.** If `yʳ_i = α + ∑_j xʳ_{ij} b_j + u_i` for all `i` and `b` vanishes off `S`, then the
standardised response is `ỹ = X_S θ° + P⊥u / s_y` with `θ°_j = d_j b_j / s_y`. -/
theorem ib_ystd_eq {n k : ℕ} (D : Data n k) (hn : 1 ≤ n) (hsy : 0 < sy D) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) (α : ℝ) (b : Fin k → ℝ) (hb : ∀ j, j ∉ S → b j = 0)
    (u : Fin n → ℝ) (hy : ∀ i, yraw D i = α + ∑ j, xcol D j i * b j + u i) :
    ystd D = Aof D S *ᵥ (fun j : S => dcol D j * b j / sy D) + fun i => (u i - smean u) / sy D := by
  have hyf : yraw D = fun i => (α + ∑ j, xcol D j i * b j) + u i := funext hy
  have hybar : ybar D = (α + ∑ j, xbar D j * b j) + smean u := by
    have h1 : ybar D = smean (fun i => (α + ∑ j, xcol D j i * b j) + u i) := by
      unfold ybar
      rw [hyf]
    rw [h1, ib_smean_add (fun i => α + ∑ j, xcol D j i * b j) u,
      ib_smean_add (fun _ => α) (fun i => ∑ j, xcol D j i * b j), ib_smean_const hn, ib_smean_lin]
  have hs0 : sy D ≠ 0 := hsy.ne'
  funext i
  rw [Pi.add_apply, ThmM.Aof_mulVec_apply]
  have hsub : ∑ j : Fin k, (xcol D j i - xbar D j) * b j = ∑ j ∈ S, (xcol D j i - xbar D j) * b j :=
    (Finset.sum_subset (Finset.subset_univ S) (fun j _ hj => by rw [hb j hj, mul_zero])).symm
  have hterm : ∀ j : S, (xcol D j i - xbar D j) * b j
      = Xstd D i j * (dcol D j * b j / sy D) * sy D := by
    intro j
    have hdj : dcol D j ≠ 0 := (hd j.1 j.2).ne'
    unfold Xstd
    calc (xcol D j i - xbar D j) * b j
        = (xcol D j i - xbar D j) * b j * (dcol D j / dcol D j) * (sy D / sy D) := by
          rw [div_self hdj, div_self hs0, mul_one, mul_one]
      _ = (xcol D j i - xbar D j) / dcol D j * (dcol D j * b j / sy D) * sy D := by ring
  have hnum : yraw D i - ybar D
      = (∑ j : S, Xstd D i j * (dcol D j * b j / sy D)) * sy D + (u i - smean u) := by
    rw [hy i, hybar, Finset.sum_mul]
    have e1 : ∑ j, xcol D j i * b j - ∑ j, xbar D j * b j
        = ∑ j : Fin k, (xcol D j i - xbar D j) * b j := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    have e2 : ∑ j : Fin k, (xcol D j i - xbar D j) * b j
        = ∑ j : S, Xstd D i j * (dcol D j * b j / sy D) * sy D := by
      rw [hsub, ← Finset.sum_coe_sort S]
      exact Finset.sum_congr rfl fun j _ => hterm j
    rw [← e2, ← e1]
    ring
  unfold ystd
  rw [hnum, add_div, mul_div_cancel_right₀ _ hs0]

/-- `∑_i (x_i - x̄)(u_i - ū) = ∑_i x_i u_i - x̄ ∑_i u_i`. -/
theorem ib_cov_eq {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (j : Fin k) (u : Fin n → ℝ) :
    ∑ i, (xcol D j i - xbar D j) * (u i - smean u)
      = ∑ i, xcol D j i * u i - xbar D j * ∑ i, u i := by
  have h0 : ∑ i, (xcol D j i - xbar D j) = 0 := ThmM.sum_sub_smean hn (xcol D j)
  have e1 : ∑ i, (xcol D j i - xbar D j) * (u i - smean u)
      = ∑ i, (xcol D j i - xbar D j) * u i - smean u * ∑ i, (xcol D j i - xbar D j) := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have e2 : ∑ i, (xcol D j i - xbar D j) * u i = ∑ i, xcol D j i * u i - xbar D j * ∑ i, u i := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [e1, h0, mul_zero, sub_zero, e2]

/-! ## 3. Column norms, Cauchy–Schwarz bounds and the Gram floor -/

/-- `∑_i X_{ij}² = n - 1` for a retained column (`d_j > 0`). -/
theorem ib_sum_Xstd_sq {n k : ℕ} (D : Data n k) (hn : 2 ≤ n) (j : Fin k) (hd : 0 < dcol D j) :
    ∑ i, Xstd D i j ^ 2 = (n : ℝ) - 1 := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hd2 : dcol D j ^ 2 = (∑ i, (xcol D j i - xbar D j) ^ 2) / ((n : ℝ) - 1) := by
    unfold dcol ssd xbar
    exact Real.sq_sqrt (div_nonneg (Finset.sum_nonneg fun _ _ => sq_nonneg _) (by linarith))
  have hpos : 0 < dcol D j ^ 2 := pow_pos hd 2
  have e : ∑ i, Xstd D i j ^ 2 = (∑ i, (xcol D j i - xbar D j) ^ 2) / dcol D j ^ 2 := by
    unfold Xstd
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [div_pow]
  have hsum0 : (∑ i, (xcol D j i - xbar D j) ^ 2) ≠ 0 := by
    intro h0
    rw [hd2, h0, zero_div] at hpos
    exact lt_irrefl 0 hpos
  rw [e, hd2, div_div_eq_mul_div, mul_div_right_comm, div_self hsum0, one_mul]

/-- `‖X_Sᵀ w‖² ≤ |S| (n - 1) ‖w‖²`. -/
theorem ib_AofT_sq_le {n k : ℕ} (D : Data n k) (hn : 2 ≤ n) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) (w : Fin n → ℝ) :
    ((Aof D S)ᵀ *ᵥ w) ⬝ᵥ ((Aof D S)ᵀ *ᵥ w) ≤ ((S.card : ℝ) * ((n : ℝ) - 1)) * (w ⬝ᵥ w) := by
  have hcol : ∀ j : S, ((Aof D S)ᵀ *ᵥ w) j = ∑ i, Xstd D i j * w i := by
    intro j
    simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply, Aof, Matrix.of_apply]
  have hj : ∀ j : S, ((Aof D S)ᵀ *ᵥ w) j * ((Aof D S)ᵀ *ᵥ w) j ≤ ((n : ℝ) - 1) * (w ⬝ᵥ w) := by
    intro j
    rw [hcol j, ← sq]
    have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => Xstd D i j) w
    rw [ib_sum_Xstd_sq D hn j.1 (hd j.1 j.2)] at h
    have hww : ∑ i, w i ^ 2 = w ⬝ᵥ w := by simp only [dotProduct, sq]
    rw [hww] at h
    exact h
  calc ((Aof D S)ᵀ *ᵥ w) ⬝ᵥ ((Aof D S)ᵀ *ᵥ w)
      = ∑ j : S, ((Aof D S)ᵀ *ᵥ w) j * ((Aof D S)ᵀ *ᵥ w) j := rfl
    _ ≤ ∑ _j : S, ((n : ℝ) - 1) * (w ⬝ᵥ w) := Finset.sum_le_sum fun j _ => hj j
    _ = ((S.card : ℝ) * ((n : ℝ) - 1)) * (w ⬝ᵥ w) := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul]
        ring

/-- `‖X_S θ‖² ≤ |S| (n - 1) ‖θ‖²`. -/
theorem ib_Aof_sq_le {n k : ℕ} (D : Data n k) (hn : 2 ≤ n) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) (θ : S → ℝ) :
    (Aof D S *ᵥ θ) ⬝ᵥ (Aof D S *ᵥ θ) ≤ ((S.card : ℝ) * ((n : ℝ) - 1)) * (θ ⬝ᵥ θ) := by
  have hi : ∀ i, (Aof D S *ᵥ θ) i * (Aof D S *ᵥ θ) i ≤ (∑ j : S, Xstd D i j ^ 2) * (θ ⬝ᵥ θ) := by
    intro i
    rw [ThmM.Aof_mulVec_apply, ← sq]
    have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun j : S => Xstd D i j) θ
    have hθ : ∑ j : S, θ j ^ 2 = θ ⬝ᵥ θ := by simp only [dotProduct, sq]
    rw [hθ] at h
    exact h
  calc (Aof D S *ᵥ θ) ⬝ᵥ (Aof D S *ᵥ θ) = ∑ i, (Aof D S *ᵥ θ) i * (Aof D S *ᵥ θ) i := rfl
    _ ≤ ∑ i, (∑ j : S, Xstd D i j ^ 2) * (θ ⬝ᵥ θ) := Finset.sum_le_sum fun i _ => hi i
    _ = (∑ j : S, ∑ i, Xstd D i j ^ 2) * (θ ⬝ᵥ θ) := by rw [← Finset.sum_mul, Finset.sum_comm]
    _ = ((S.card : ℝ) * ((n : ℝ) - 1)) * (θ ⬝ᵥ θ) := by
        rw [Finset.sum_congr rfl
            (fun (j : S) (_ : j ∈ Finset.univ) => ib_sum_Xstd_sq D hn j.1 (hd j.1 j.2)),
          Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul]

/-- **Gram floor** (Lemma `A5:SL`(c), from entrywise closeness of the sample correlation matrix): if
`∑_{a,b} |R̂_{ab} - R_{ab}| ≤ λ_min(R)/2` then `G_S ⪰ (n - 1) λ_min(R)/2 · I` for every `S`. -/
theorem ib_gram_quad {n k : ℕ} (hn : 2 ≤ n) (hk : 0 < k) (D : Data n k) (S : Finset (Fin k))
    (R : Matrix (Fin k) (Fin k) ℝ) (hR : R.IsHermitian)
    (hclose : ∑ a, ∑ b, |ThmM.sampleCorrX D a b - R a b| ≤ lambdaMin R / 2) (w : S → ℝ) :
    ((n : ℝ) - 1) * (lambdaMin R / 2) * (w ⬝ᵥ w) ≤ w ⬝ᵥ gram D S *ᵥ w := by
  haveI : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  have hnR : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have h1 := ThmM.quad_ge_of_near R (ThmM.sampleCorrX D) hR (padVec Subtype.val w)
  have h2 : w ⬝ᵥ gram D S *ᵥ w
      = ((n : ℝ) - 1) * (padVec Subtype.val w ⬝ᵥ ThmM.sampleCorrX D *ᵥ padVec Subtype.val w) := by
    rw [ThmM.pad_quad Subtype.val_injective]
    have hG : gram D S = ((n : ℝ) - 1) • (ThmM.sampleCorrX D).submatrix Subtype.val Subtype.val := by
      ext a b
      rw [Matrix.smul_apply, Matrix.submatrix_apply, smul_eq_mul, ThmM.gram_apply_eq hn]
    rw [hG, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
  have h3 : padVec Subtype.val w ⬝ᵥ padVec Subtype.val w = w ⬝ᵥ w := pad_dot Subtype.val_injective w
  have hww : 0 ≤ w ⬝ᵥ w := Finset.sum_nonneg fun i _ => mul_self_nonneg (w i)
  rw [h3] at h1
  rw [h2]
  have h4 : lambdaMin R / 2 * (w ⬝ᵥ w)
      ≤ (lambdaMin R - ∑ a, ∑ b, |ThmM.sampleCorrX D a b - R a b|) * (w ⬝ᵥ w) :=
    mul_le_mul_of_nonneg_right (by linarith) hww
  have h5 := h4.trans h1
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by linarith
  calc ((n : ℝ) - 1) * (lambdaMin R / 2) * (w ⬝ᵥ w)
      = ((n : ℝ) - 1) * (lambdaMin R / 2 * (w ⬝ᵥ w)) := by ring
    _ ≤ ((n : ℝ) - 1) * (padVec Subtype.val w ⬝ᵥ ThmM.sampleCorrX D *ᵥ padVec Subtype.val w) :=
        mul_le_mul_of_nonneg_left h5 hn1

/-! ## 4. The centre: `H δ = r`, `H ⪰ λ I` gives `λ² ‖δ‖² ≤ ‖r‖²` -/

theorem ib_sq_le_of_Hmul {κ : Type*} [Fintype κ] (H : Matrix κ κ ℝ) (δ r : κ → ℝ) {lam : ℝ}
    (hlam : 0 < lam) (hH : lam * (δ ⬝ᵥ δ) ≤ δ ⬝ᵥ H *ᵥ δ) (hr : H *ᵥ δ = r) :
    lam ^ 2 * (δ ⬝ᵥ δ) ≤ r ⬝ᵥ r := by
  rw [hr] at hH
  have e : lam ^ 2 * (δ ⬝ᵥ δ) + r ⬝ᵥ r - 2 * lam * (δ ⬝ᵥ r) = ∑ i, (lam * δ i - r i) ^ 2 := by
    simp only [dotProduct]
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hs : 0 ≤ ∑ i, (lam * δ i - r i) ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  have h3 := mul_le_mul_of_nonneg_left hH (by linarith : (0 : ℝ) ≤ 2 * lam)
  linarith [h3, hs, e]

/-- `‖c a - (g + θ)‖² ≤ 3 c² ‖a‖² + 3 ‖g‖² + 3 ‖θ‖²`. -/
theorem ib_r_sq_le {κ : Type*} [Fintype κ] (c : ℝ) (a g θ : κ → ℝ) :
    (c • a - (g + θ)) ⬝ᵥ (c • a - (g + θ))
      ≤ 3 * c ^ 2 * (a ⬝ᵥ a) + 3 * (g ⬝ᵥ g) + 3 * (θ ⬝ᵥ θ) := by
  simp only [dotProduct, Pi.sub_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul]
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun i _ => by
    linarith [sq_nonneg (c * a i + g i), sq_nonneg (c * a i + θ i), sq_nonneg (g i - θ i)]

/-! ## 5. The good data sets (Lemma `A5:SL`) and the constants -/

/-- **Good data set** (the deterministic content of Lemma `A5:SL`(a)–(c) used by (I-b), plus the selection
inclusion of Theorem 3(ii) at level `η/2`): `n ≥ 4`; a defined posterior; `Π(S ⊉ S₀^𝒞 ∣ D) ≤ η/2`;
`d̂_j² ∈ [Σ_jj/2, 2Σ_jj]`; `s_y² ∈ [Var(y)/2, 2Var(y)]`; `∑_{a,b} |R̂_{ab} - R_{ab}| ≤ λ_min(R)/2`;
`|x̄_j - m_j| ≤ 1`. -/
def IbGood {n k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (η : ℝ) (D : Data n k) : Prop :=
  4 ≤ n ∧ ¬ Exceptional D ∧ postProb D (fun S _ _ => ¬ S0C Q ⊆ S) ≤ η / 2 ∧
    (∀ j : Fin k, popCovX Q j j / 2 ≤ dcol D j ^ 2 ∧ dcol D j ^ 2 ≤ 2 * popCovX Q j j) ∧
    (popVarY Q / 2 ≤ sy D ^ 2 ∧ sy D ^ 2 ≤ 2 * popVarY Q) ∧
    ∑ a, ∑ b, |ThmM.sampleCorrX D a b - ThmM.popCorrX Q a b| ≤ lambdaMin (ThmM.popCorrX Q) / 2 ∧
    ∀ j : Fin k, |xbar D j - popMeanX Q j| ≤ 1

/-- `∑_j 2/Σ_jj` (bounds every `1/d̂_j²` on a good data set). -/
def ibCinv {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∑ j : Fin k, 2 / popCovX Q j j

/-- `∑_j 2 Σ_jj` (bounds every `d̂_j²` on a good data set). -/
def ibCd {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∑ j : Fin k, 2 * popCovX Q j j

/-- `‖β^𝒞‖₂²`. -/
def ibB2 {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∑ j : Fin k, betaC Q j ^ 2

/-- `∑_j (|m_j| + 1)²` (bounds every `x̄_j²` on a good data set). -/
def ibMx {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∑ j : Fin k, (|popMeanX Q j| + 1) ^ 2

/-- The bound `‖r‖² ≤ n³ · ibRc` of the centre residual (Chebyshev level `K`). -/
def ibRc {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (K : ℝ) : ℝ :=
  12 * (k : ℝ) * K * (1 + ibMx Q) * ibCinv Q / popVarY Q
    + 3 * ((k : ℝ) ^ 2 + 1) * (2 * ibCd Q * ibB2 Q / popVarY Q)

/-- The constant `C(K)` with `n · condWSq ≤ C(K)` on good data sets at Chebyshev level `K`
(spread term + centre term). -/
def ibConst {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (K : ℝ) : ℝ :=
  32 * (k : ℝ) ^ 2 * ibCinv Q * popVarY Q / lambdaMin (ThmM.popCorrX Q)
    + 64 * popVarY Q * ibCinv Q * ibRc Q K / lambdaMin (ThmM.popCorrX Q) ^ 2

theorem ib_const_nonneg {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : ThmM.PopA8 Q) (hk : 0 < k)
    {K : ℝ} (hK : 0 ≤ K) : 0 ≤ ibConst Q K := by
  have hR := ThmM.lambdaMin_popCorrX_pos Q hQ hk
  have hVy := ThmM.popVarY_pos Q hQ
  have hdiag := ThmM.popCovX_diag_pos Q hQ
  have h1 : 0 ≤ ibCinv Q := Finset.sum_nonneg fun j _ => (div_pos two_pos (hdiag j)).le
  have h2 : 0 ≤ ibCd Q := Finset.sum_nonneg fun j _ => (mul_pos two_pos (hdiag j)).le
  have h3 : 0 ≤ ibB2 Q := Finset.sum_nonneg fun j _ => sq_nonneg _
  have h4 : 0 ≤ ibMx Q := Finset.sum_nonneg fun j _ => sq_nonneg _
  have hk' : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hRc : 0 ≤ ibRc Q K := by
    unfold ibRc
    have a1 : 0 ≤ 12 * (k : ℝ) * K * (1 + ibMx Q) * ibCinv Q / popVarY Q := by
      refine div_nonneg ?_ hVy.le
      exact mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hk') hK) (by linarith)) h1
    have a2 : 0 ≤ 3 * ((k : ℝ) ^ 2 + 1) * (2 * ibCd Q * ibB2 Q / popVarY Q) := by
      refine mul_nonneg (mul_nonneg (by norm_num) (by positivity)) ?_
      exact div_nonneg (mul_nonneg (mul_nonneg (by norm_num) h2) h3) hVy.le
    linarith
  unfold ibConst
  have b1 : 0 ≤ 32 * (k : ℝ) ^ 2 * ibCinv Q * popVarY Q / lambdaMin (ThmM.popCorrX Q) :=
    div_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) h1) hVy.le) hR.le
  have b2 : 0 ≤ 64 * popVarY Q * ibCinv Q * ibRc Q K / lambdaMin (ThmM.popCorrX Q) ^ 2 :=
    div_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hVy.le) h1) hRc) (sq_nonneg _)
  linarith

/-! ## 6. Steps 2–3, deterministic: `n · condWSq ≤ C(K)` for every `S ⊇ S₀^𝒞` on a good data set -/

/-- **Steps 2–3 (deterministic part).** On a good data set at which the score sums satisfy
`(∑_i x_{ij} u_i)² ≤ K n` and `(∑_i u_i)² ≤ K n` (`u_i = ε_𝒞(z_i)`), for every `S ⊇ S₀^𝒞`:
`n · condWSq D S 1 β^𝒞 λ_H ≤ ibConst Q K`, with `λ_H = (n+1)(n-1) λ_min(R)/2`. -/
theorem ib_model_bound {n k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : ThmM.PopA8 Q) (hk : 2 ≤ k)
    {η K : ℝ} (hK : 0 ≤ K) (D : Data n k) (hG : IbGood Q η D)
    (hW : ∀ o : Option (Fin k), (∑ i : Fin n, ThmM.lilG Q o (D i)) ^ 2 ≤ K * n)
    (S : Finset (Fin k)) (hTS : S0C Q ⊆ S) :
    (n : ℝ) * condWSq D S (fun _ => 1) (betaC Q)
        (((n : ℝ) + 1) * (((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2))) ≤ ibConst Q K := by
  obtain ⟨hn4, hD, -, hdcol, hsy, hclose, hxbar⟩ := hG
  have hk0 : 0 < k := by omega
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hn3 : 3 ≤ n := by omega
  have hnR : (4 : ℝ) ≤ n := by exact_mod_cast hn4
  have hGq0 : ∀ w : S → ℝ, ((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2) * (w ⬝ᵥ w)
      ≤ w ⬝ᵥ gram D S *ᵥ w := fun w =>
    ib_gram_quad hn2 hk0 D S (ThmM.popCorrX Q)
      (ThmM.isHermitian_of_transpose_eq (ThmM.popCorrX_transpose Q)) hclose w
  have hR0 : 0 < lambdaMin (ThmM.popCorrX Q) := ThmM.lambdaMin_popCorrX_pos Q hQ hk0
  have hCdef : ibConst Q K = 32 * (k : ℝ) ^ 2 * ibCinv Q * popVarY Q / lambdaMin (ThmM.popCorrX Q)
      + 64 * popVarY Q * ibCinv Q * ibRc Q K / lambdaMin (ThmM.popCorrX Q) ^ 2 := rfl
  rw [hCdef]
  generalize hlR : lambdaMin (ThmM.popCorrX Q) = lR at hGq0 hR0 ⊢
  have hVy : 0 < popVarY Q := ThmM.popVarY_pos Q hQ
  have hdiag : ∀ j, 0 < popCovX Q j j := ThmM.popCovX_diag_pos Q hQ
  -- scales on a good data set
  have hd : ∀ j, 0 < dcol D j := fun j =>
    ib_pos_of_sq_ge (ib_dcol_nonneg D j) (half_pos (hdiag j)) (hdcol j).1
  have hsy0 : 0 < sy D := ib_pos_of_sq_ge (ib_sy_nonneg D) (half_pos hVy) hsy.1
  have hinvd : ∀ j, 1 / dcol D j ^ 2 ≤ ibCinv Q := by
    intro j
    have h1 : 1 / dcol D j ^ 2 ≤ 1 / (popCovX Q j j / 2) :=
      one_div_le_one_div_of_le (half_pos (hdiag j)) (hdcol j).1
    rw [one_div_div] at h1
    exact h1.trans (Finset.single_le_sum (f := fun l => 2 / popCovX Q l l)
      (fun l _ => (div_pos two_pos (hdiag l)).le) (Finset.mem_univ j))
  have hdsq : ∀ j, dcol D j ^ 2 ≤ ibCd Q := fun j =>
    (hdcol j).2.trans (Finset.single_le_sum (f := fun l => 2 * popCovX Q l l)
      (fun l _ => (mul_pos two_pos (hdiag l)).le) (Finset.mem_univ j))
  have hinvs : 1 / sy D ^ 2 ≤ 2 / popVarY Q := by
    have h1 : 1 / sy D ^ 2 ≤ 1 / (popVarY Q / 2) := one_div_le_one_div_of_le (half_pos hVy) hsy.1
    rwa [one_div_div] at h1
  have hCinv0 : 0 ≤ ibCinv Q := Finset.sum_nonneg fun j _ => (div_pos two_pos (hdiag j)).le
  have hCd0 : 0 ≤ ibCd Q := Finset.sum_nonneg fun j _ => (mul_pos two_pos (hdiag j)).le
  have hB20 : 0 ≤ ibB2 Q := Finset.sum_nonneg fun j _ => sq_nonneg _
  have hMx0 : 0 ≤ ibMx Q := Finset.sum_nonneg fun j _ => sq_nonneg _
  -- the precision floor `H_S ⪰ λ_H I`
  obtain ⟨lamH, hlamH⟩ : ∃ l : ℝ, l = ((n : ℝ) + 1) * (((n : ℝ) - 1) * (lR / 2)) := ⟨_, rfl⟩
  rw [← hlamH]
  have hlamH_pos : 0 < lamH := by
    rw [hlamH]
    exact mul_pos (by linarith) (mul_pos (by linarith) (half_pos hR0))
  have hlamH_ge : (n : ℝ) ^ 2 * lR / 4 ≤ lamH := by
    rw [hlamH]
    have h44 : (4 : ℝ) * 4 ≤ (n : ℝ) * n := mul_le_mul_of_nonneg' hnR hnR (by norm_num) (by linarith)
    have h16 : (16 : ℝ) ≤ (n : ℝ) ^ 2 := by rw [sq]; linarith
    have h16' := mul_le_mul_of_nonneg_right h16 hR0.le
    linarith
  have hH : ∀ w : S → ℝ, lamH * (w ⬝ᵥ w) ≤ w ⬝ᵥ Hmat n (Aof D S) *ᵥ w := by
    intro w
    rw [hlamH]
    exact ThmM.quad_Hmat_ge D S hGq0 w
  ------------------------------------------------------------------------------------------------
  -- Step 2: the spread term
  have hcmv := condMeanV_le_two D hD hn3 S
  have hcmv0 := condMeanV_nonneg D hD S
  have hcard : (S.card : ℝ) ≤ k := by
    have h := Finset.card_le_univ S
    rw [Fintype.card_fin] at h
    exact_mod_cast h
  have hcW : cW D S (fun _ => 1) ≤ (k : ℝ) * ibCinv Q := by
    unfold cW
    refine le_trans (Finset.sum_le_sum (g := fun _ => ibCinv Q) fun j _ => ?_) ?_
    · show (1 / dcol D j) ^ 2 ≤ ibCinv Q
      rw [div_pow, one_pow]
      exact hinvd j
    · rw [Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right hcard hCinv0
  have hn2lam : (n : ℝ) ^ 2 / lamH ≤ 4 / lR := by
    rw [div_le_div_iff₀ hlamH_pos hR0]
    linarith
  have hspread : (n : ℝ) * (2 * cW D S (fun _ => 1) * ((S.card : ℝ) * n * ThmM.condMeanV n D S / lamH))
      ≤ 32 * (k : ℝ) ^ 2 * ibCinv Q * popVarY Q / lR := by
    have e : (n : ℝ) * (2 * cW D S (fun _ => 1) * ((S.card : ℝ) * n * ThmM.condMeanV n D S / lamH))
        = 2 * cW D S (fun _ => 1) * (S.card : ℝ) * ThmM.condMeanV n D S * ((n : ℝ) ^ 2 / lamH) := by
      ring
    rw [e]
    have hb := ib_mul4_le (mul_nonneg zero_le_two (cW_nonneg D S _)) (Nat.cast_nonneg S.card) hcmv0
      (div_nonneg (sq_nonneg _) hlamH_pos.le) (mul_le_mul_of_nonneg_left hcW zero_le_two) hcard
      (show ThmM.condMeanV n D S ≤ 4 * popVarY Q by linarith [hsy.2]) hn2lam
    calc _ ≤ 2 * ((k : ℝ) * ibCinv Q) * (k : ℝ) * (4 * popVarY Q) * (4 / lR) := hb
      _ = 32 * (k : ℝ) ^ 2 * ibCinv Q * popVarY Q / lR := by ring
  ------------------------------------------------------------------------------------------------
  -- Step 3: the centre term. The exact representation on `S ⊇ S₀^𝒞` (eq. `A5:exact`).
  have hdS : ∀ j ∈ S, 0 < dcol D j := fun j _ => hd j
  have hbS : ∀ j, j ∉ S → betaC Q j = 0 := by
    intro j hj
    by_contra hne
    exact hj (hTS ((ThmM.mem_S0C Q j).mpr hne))
  obtain ⟨u, hu⟩ : ∃ u : Fin n → ℝ, u = fun i => epsC Q (D i) := ⟨_, rfl⟩
  have hy : ∀ i, yraw D i = alphaC Q + ∑ j, xcol D j i * betaC Q j + u i := by
    intro i
    rw [hu]
    simp only [yraw, xcol, epsC]
    ring
  have hY := ib_ystd_eq D hn1 hsy0 S hdS (alphaC Q) (betaC Q) hbS u hy
  obtain ⟨θ0, hθ0⟩ : ∃ θ : S → ℝ, θ = fun j : S => dcol D j * betaC Q j / sy D := ⟨_, rfl⟩
  obtain ⟨ut, hut⟩ : ∃ v : Fin n → ℝ, v = fun i => (u i - smean u) / sy D := ⟨_, rfl⟩
  have hY' : ystd D = Aof D S *ᵥ θ0 + ut := by
    rw [hθ0, hut]
    exact hY
  obtain ⟨δ, hδ⟩ : ∃ δ : S → ℝ, δ = slabMean n (Aof D S) (ystd D) - θ0 := ⟨_, rfl⟩
  have hr : Hmat n (Aof D S) *ᵥ δ
      = (n : ℝ) • ((Aof D S)ᵀ *ᵥ ut) - ((Aof D S)ᵀ * Aof D S + 1) *ᵥ θ0 := by
    rw [hδ, hY']
    exact Hmat_mulVec_slabMean_sub n (Aof D S) θ0 ut
  have hrsplit : ((Aof D S)ᵀ * Aof D S + 1) *ᵥ θ0 = (Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0) + θ0 := by
    rw [Matrix.add_mulVec, Matrix.one_mulVec, Matrix.mulVec_mulVec]
  rw [hrsplit] at hr
  have hδδ0 : 0 ≤ δ ⬝ᵥ δ := Finset.sum_nonneg fun i _ => mul_self_nonneg (δ i)
  have hδr := ib_sq_le_of_Hmul (Hmat n (Aof D S)) δ _ hlamH_pos (hH δ) hr
  have hrr := ib_r_sq_le (n : ℝ) ((Aof D S)ᵀ *ᵥ ut) ((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0)) θ0
  -- the score sums on the Chebyshev event
  have hAj : ∀ j : Fin k, (∑ i, xcol D j i * u i) ^ 2 ≤ K * n := by
    intro j
    have h := hW (some j)
    rw [hu]
    simpa only [ThmM.lilG_some, xcol] using h
  have hUs : (∑ i, u i) ^ 2 ≤ K * n := by
    have h := hW none
    rw [ThmM.lilG_none] at h
    rw [hu]
    exact h
  have hxb2 : ∀ j : Fin k, xbar D j ^ 2 ≤ ibMx Q := by
    intro j
    have h1 := abs_le.mp (hxbar j)
    have h2 : -(|popMeanX Q j| + 1) ≤ xbar D j := by
      have := neg_abs_le (popMeanX Q j)
      linarith [h1.1]
    have h3 : xbar D j ≤ |popMeanX Q j| + 1 := by
      have := le_abs_self (popMeanX Q j)
      linarith [h1.2]
    exact (sq_le_sq' h2 h3).trans (Finset.single_le_sum (f := fun l => (|popMeanX Q l| + 1) ^ 2)
      (fun l _ => sq_nonneg _) (Finset.mem_univ j))
  -- `‖X_Sᵀ ũ‖²`
  have hB0 : 0 ≤ 4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q :=
    div_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hK) (Nat.cast_nonneg n))
      (by linarith)) hCinv0) hVy.le
  have ha : ∀ j : S, ((Aof D S)ᵀ *ᵥ ut) j * ((Aof D S)ᵀ *ᵥ ut) j
      ≤ 4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q := by
    intro j
    have hc : ((Aof D S)ᵀ *ᵥ ut) j
        = (∑ i, xcol D j i * u i - xbar D j * ∑ i, u i) / (dcol D j * sy D) := by
      rw [hut, ← ib_cov_eq hn1 D j.1 u]
      simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply, Aof, Matrix.of_apply, Xstd]
      rw [Finset.sum_div]
      exact Finset.sum_congr rfl fun i _ => div_mul_div_comm _ _ _ _
    rw [hc, ← sq]
    have hxU : (xbar D j * ∑ i, u i) ^ 2 ≤ ibMx Q * (K * n) := by
      rw [mul_pow]
      exact mul_le_mul_of_nonneg' (hxb2 j) hUs (sq_nonneg _) hMx0
    have hc2 : (∑ i, xcol D j i * u i - xbar D j * ∑ i, u i) ^ 2 ≤ 2 * (K * n) * (1 + ibMx Q) := by
      linarith [sq_nonneg (∑ i, xcol D j i * u i + xbar D j * ∑ i, u i), hAj j, hxU]
    have e : ((∑ i, xcol D j i * u i - xbar D j * ∑ i, u i) / (dcol D j * sy D)) ^ 2
        = (∑ i, xcol D j i * u i - xbar D j * ∑ i, u i) ^ 2 * (1 / dcol D j ^ 2) * (1 / sy D ^ 2) := by
      ring
    rw [e]
    have hb := ib_mul3_le (sq_nonneg _) (by positivity) (by positivity) hc2 (hinvd j) hinvs
    calc _ ≤ 2 * (K * n) * (1 + ibMx Q) * ibCinv Q * (2 / popVarY Q) := hb
      _ = 4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q := by ring
  have haa : ((Aof D S)ᵀ *ᵥ ut) ⬝ᵥ ((Aof D S)ᵀ *ᵥ ut)
      ≤ (k : ℝ) * (4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q) := by
    calc ((Aof D S)ᵀ *ᵥ ut) ⬝ᵥ ((Aof D S)ᵀ *ᵥ ut)
        = ∑ j : S, ((Aof D S)ᵀ *ᵥ ut) j * ((Aof D S)ᵀ *ᵥ ut) j := rfl
      _ ≤ ∑ _j : S, 4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q :=
          Finset.sum_le_sum fun j _ => ha j
      _ = (S.card : ℝ) * (4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_coe, nsmul_eq_mul]
      _ ≤ (k : ℝ) * (4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q) :=
          mul_le_mul_of_nonneg_right hcard hB0
  -- `‖θ°‖²`
  have hθθ : θ0 ⬝ᵥ θ0 ≤ 2 * ibCd Q * ibB2 Q / popVarY Q := by
    have hpt : ∀ j : S, θ0 j * θ0 j ≤ ibCd Q * (2 / popVarY Q) * betaC Q j ^ 2 := by
      intro j
      have hθj : θ0 j = dcol D j * betaC Q j / sy D := by rw [hθ0]
      rw [hθj]
      have e : dcol D j * betaC Q j / sy D * (dcol D j * betaC Q j / sy D)
          = dcol D j ^ 2 * (1 / sy D ^ 2) * betaC Q j ^ 2 := by ring
      rw [e]
      exact ib_mul3_le (sq_nonneg _) (by positivity) (sq_nonneg _) (hdsq j) hinvs le_rfl
    calc θ0 ⬝ᵥ θ0 = ∑ j : S, θ0 j * θ0 j := rfl
      _ ≤ ∑ j : S, ibCd Q * (2 / popVarY Q) * betaC Q j ^ 2 := Finset.sum_le_sum fun j _ => hpt j
      _ = ibCd Q * (2 / popVarY Q) * ∑ j ∈ S, betaC Q j ^ 2 := by
          rw [← Finset.mul_sum, Finset.sum_coe_sort S (fun j => betaC Q j ^ 2)]
      _ ≤ ibCd Q * (2 / popVarY Q) * ibB2 Q := by
          refine mul_le_mul_of_nonneg_left ?_ (mul_nonneg hCd0 (div_pos two_pos hVy).le)
          exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) (fun j _ _ => sq_nonneg _)
      _ = 2 * ibCd Q * ibB2 Q / popVarY Q := by ring
  obtain ⟨T, hT⟩ : ∃ T : ℝ, T = 2 * ibCd Q * ibB2 Q / popVarY Q := ⟨_, rfl⟩
  rw [← hT] at hθθ
  have hT0 : 0 ≤ T := by
    rw [hT]
    exact div_nonneg (mul_nonneg (mul_nonneg zero_le_two hCd0) hB20) hVy.le
  -- `‖G_S θ°‖²`
  have hθ0' : 0 ≤ θ0 ⬝ᵥ θ0 := Finset.sum_nonneg fun i _ => mul_self_nonneg (θ0 i)
  have hcS0 : (0 : ℝ) ≤ (S.card : ℝ) * ((n : ℝ) - 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  have hcSle : (S.card : ℝ) * ((n : ℝ) - 1) ≤ (k : ℝ) * n :=
    mul_le_mul_of_nonneg' hcard (by linarith) (by linarith) (Nat.cast_nonneg _)
  have hgg : ((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0)) ⬝ᵥ ((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0))
      ≤ ((k : ℝ) * n) ^ 2 * (θ0 ⬝ᵥ θ0) := by
    have h1 := ib_AofT_sq_le D hn2 S hdS (Aof D S *ᵥ θ0)
    have h2 := ib_Aof_sq_le D hn2 S hdS θ0
    calc _ ≤ ((S.card : ℝ) * ((n : ℝ) - 1)) * ((Aof D S *ᵥ θ0) ⬝ᵥ (Aof D S *ᵥ θ0)) := h1
      _ ≤ ((S.card : ℝ) * ((n : ℝ) - 1)) * (((S.card : ℝ) * ((n : ℝ) - 1)) * (θ0 ⬝ᵥ θ0)) :=
          mul_le_mul_of_nonneg_left h2 hcS0
      _ ≤ ((k : ℝ) * n) * (((k : ℝ) * n) * (θ0 ⬝ᵥ θ0)) :=
          mul_le_mul_of_nonneg' hcSle (mul_le_mul_of_nonneg_right hcSle hθ0') (mul_nonneg hcS0 hθ0')
            (by positivity)
      _ = ((k : ℝ) * n) ^ 2 * (θ0 ⬝ᵥ θ0) := by ring
  -- `‖r‖² ≤ n³ ibRc`
  have hn1R : (1 : ℝ) ≤ n := by linarith
  have hn23 : (n : ℝ) ^ 2 ≤ (n : ℝ) ^ 3 := by
    have h := mul_le_mul_of_nonneg_left hn1R (sq_nonneg (n : ℝ))
    rw [mul_one] at h
    calc (n : ℝ) ^ 2 ≤ (n : ℝ) ^ 2 * n := h
      _ = (n : ℝ) ^ 3 := by ring
  have hn3pos : (1 : ℝ) ≤ (n : ℝ) ^ 3 := by
    have h1 : (1 : ℝ) ≤ (n : ℝ) ^ 2 := by
      have h := mul_le_mul_of_nonneg' hn1R hn1R zero_le_one (by linarith)
      rw [one_mul] at h
      rw [sq]
      exact h
    linarith
  have hrr2 : ((n : ℝ) • ((Aof D S)ᵀ *ᵥ ut) - ((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0) + θ0))
        ⬝ᵥ ((n : ℝ) • ((Aof D S)ᵀ *ᵥ ut) - ((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0) + θ0))
      ≤ (n : ℝ) ^ 3 * ibRc Q K := by
    have h1 : 3 * (n : ℝ) ^ 2 * (((Aof D S)ᵀ *ᵥ ut) ⬝ᵥ ((Aof D S)ᵀ *ᵥ ut))
        ≤ 3 * (n : ℝ) ^ 2 * ((k : ℝ) * (4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q)) :=
      mul_le_mul_of_nonneg_left haa (by positivity)
    have h2 : 3 * (((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0)) ⬝ᵥ ((Aof D S)ᵀ *ᵥ (Aof D S *ᵥ θ0)))
        ≤ 3 * (((k : ℝ) * n) ^ 2 * T) := by
      have := mul_le_mul_of_nonneg_left hθθ (sq_nonneg ((k : ℝ) * n))
      linarith [hgg]
    have h3 : ((k : ℝ) * n) ^ 2 * T ≤ (k : ℝ) ^ 2 * (n : ℝ) ^ 3 * T := by
      have := mul_le_mul_of_nonneg_left hn23 (mul_nonneg (sq_nonneg (k : ℝ)) hT0)
      have e1 : ((k : ℝ) * n) ^ 2 * T = (k : ℝ) ^ 2 * T * (n : ℝ) ^ 2 := by ring
      have e2 : (k : ℝ) ^ 2 * (n : ℝ) ^ 3 * T = (k : ℝ) ^ 2 * T * (n : ℝ) ^ 3 := by ring
      rw [e1, e2]
      exact this
    have h4 : T ≤ (n : ℝ) ^ 3 * T := by
      have := mul_le_mul_of_nonneg_right hn3pos hT0
      linarith
    have e : (n : ℝ) ^ 3 * ibRc Q K
        = 3 * (n : ℝ) ^ 2 * ((k : ℝ) * (4 * K * n * (1 + ibMx Q) * ibCinv Q / popVarY Q))
          + 3 * ((k : ℝ) ^ 2 * (n : ℝ) ^ 3 * T) + 3 * ((n : ℝ) ^ 3 * T) := by
      unfold ibRc
      rw [← hT]
      ring
    rw [e]
    linarith [hrr, h1, h2, h3, h4, hθθ]
  -- `n ‖δ‖² ≤ 16 ibRc / λ²`
  have hnδ : (n : ℝ) * (δ ⬝ᵥ δ) ≤ 16 * ibRc Q K / lR ^ 2 := by
    have hl0 : 0 ≤ (n : ℝ) ^ 2 * lR / 4 := div_nonneg (mul_nonneg (sq_nonneg _) hR0.le) (by norm_num)
    have hl2 : ((n : ℝ) ^ 2 * lR / 4) ^ 2 ≤ lamH ^ 2 := pow_le_pow_left₀ hl0 hlamH_ge 2
    have h1 : ((n : ℝ) ^ 2 * lR / 4) ^ 2 * (δ ⬝ᵥ δ) ≤ (n : ℝ) ^ 3 * ibRc Q K :=
      (mul_le_mul_of_nonneg_right hl2 hδδ0).trans (hδr.trans hrr2)
    have hn3 : (0 : ℝ) < (n : ℝ) ^ 3 := pow_pos (by linarith) 3
    have h2 : (n : ℝ) ^ 3 * (lR ^ 2 / 16 * ((n : ℝ) * (δ ⬝ᵥ δ))) ≤ (n : ℝ) ^ 3 * ibRc Q K := by
      have e : ((n : ℝ) ^ 2 * lR / 4) ^ 2 * (δ ⬝ᵥ δ)
          = (n : ℝ) ^ 3 * (lR ^ 2 / 16 * ((n : ℝ) * (δ ⬝ᵥ δ))) := by ring
      rw [← e]
      exact h1
    have h3 : lR ^ 2 / 16 * ((n : ℝ) * (δ ⬝ᵥ δ)) ≤ ibRc Q K := le_of_mul_le_mul_left h2 hn3
    rw [le_div_iff₀ (pow_pos hR0 2)]
    linarith [h3]
  -- `meanW ≤ 2 Var(y) C_inv ‖δ‖²`
  have hmeanW : meanW D S (fun _ => 1) (betaC Q) ≤ 2 * popVarY Q * ibCinv Q * (δ ⬝ᵥ δ) := by
    have hpt : ∀ j : Fin k, (1 * (ThmM.betaBar D S j - betaC Q j)) ^ 2
        ≤ 2 * popVarY Q * ibCinv Q * (padVec Subtype.val δ j * padVec Subtype.val δ j) := by
      intro j
      by_cases hj : j ∈ S
      · have hp : padVec Subtype.val δ j = δ ⟨j, hj⟩ := padVec_apply Subtype.val_injective δ ⟨j, hj⟩
        have hbb : ThmM.betaBar D S j = sy D * slabMean n (Aof D S) (ystd D) ⟨j, hj⟩ / dcol D j := by
          simp only [ThmM.betaBar, hj, ↓reduceDIte]
        have hδj : δ ⟨j, hj⟩
            = slabMean n (Aof D S) (ystd D) ⟨j, hj⟩ - dcol D j * betaC Q j / sy D := by
          simp only [hδ, hθ0, Pi.sub_apply, Subtype.coe_mk]
        rw [hp, hbb, hδj]
        have hdj : dcol D j ≠ 0 := (hd j).ne'
        have hs0 : sy D ≠ 0 := hsy0.ne'
        obtain ⟨m, hm⟩ : ∃ m : ℝ, m = slabMean n (Aof D S) (ystd D) ⟨j, hj⟩ := ⟨_, rfl⟩
        rw [← hm]
        have e : 1 * (sy D * m / dcol D j - betaC Q j)
            = sy D / dcol D j * (m - dcol D j * betaC Q j / sy D) := by
          calc 1 * (sy D * m / dcol D j - betaC Q j)
              = sy D * m / dcol D j - betaC Q j * (dcol D j / dcol D j) * (sy D / sy D) := by
                rw [div_self hdj, div_self hs0]
                ring
            _ = sy D / dcol D j * (m - dcol D j * betaC Q j / sy D) := by ring
        rw [e, mul_pow]
        have hsd : (sy D / dcol D j) ^ 2 ≤ 2 * popVarY Q * ibCinv Q := by
          have e2 : (sy D / dcol D j) ^ 2 = sy D ^ 2 * (1 / dcol D j ^ 2) := by ring
          rw [e2]
          exact mul_le_mul_of_nonneg' hsy.2 (hinvd j) (by positivity) (by linarith)
        have hsq : (m - dcol D j * betaC Q j / sy D) ^ 2
            = (m - dcol D j * betaC Q j / sy D) * (m - dcol D j * betaC Q j / sy D) := sq _
        rw [hsq]
        exact mul_le_mul_of_nonneg_right hsd (mul_self_nonneg _)
      · have hj' : j ∉ Set.range (Subtype.val : S → Fin k) := by
          rintro ⟨x, rfl⟩
          exact hj x.2
        have hp : padVec Subtype.val δ j = 0 := padVec_apply_of_notMem δ hj'
        have hbb : ThmM.betaBar D S j = 0 := by simp only [ThmM.betaBar, hj, ↓reduceDIte]
        rw [hp, hbb, hbS j hj]
        simp
    calc meanW D S (fun _ => 1) (betaC Q) = ∑ j, (1 * (ThmM.betaBar D S j - betaC Q j)) ^ 2 := rfl
      _ ≤ ∑ j, 2 * popVarY Q * ibCinv Q * (padVec Subtype.val δ j * padVec Subtype.val δ j) :=
          Finset.sum_le_sum fun j _ => hpt j
      _ = 2 * popVarY Q * ibCinv Q * (δ ⬝ᵥ δ) := by
          rw [← Finset.mul_sum]
          congr 1
          exact pad_dot Subtype.val_injective δ
  have hcentre : (n : ℝ) * (2 * meanW D S (fun _ => 1) (betaC Q))
      ≤ 64 * popVarY Q * ibCinv Q * ibRc Q K / lR ^ 2 := by
    have h1 : (n : ℝ) * (2 * meanW D S (fun _ => 1) (betaC Q))
        ≤ 4 * popVarY Q * ibCinv Q * ((n : ℝ) * (δ ⬝ᵥ δ)) := by
      have := mul_le_mul_of_nonneg_left hmeanW (by positivity : (0 : ℝ) ≤ 2 * n)
      have e1 : (n : ℝ) * (2 * meanW D S (fun _ => 1) (betaC Q))
          = 2 * n * meanW D S (fun _ => 1) (betaC Q) := by ring
      have e2 : 4 * popVarY Q * ibCinv Q * ((n : ℝ) * (δ ⬝ᵥ δ))
          = 2 * n * (2 * popVarY Q * ibCinv Q * (δ ⬝ᵥ δ)) := by ring
      rw [e1, e2]
      exact this
    have h2 := mul_le_mul_of_nonneg_left hnδ
      (mul_nonneg (mul_nonneg (by norm_num) hVy.le) hCinv0 : (0 : ℝ) ≤ 4 * popVarY Q * ibCinv Q)
    calc _ ≤ _ := h1
      _ ≤ 4 * popVarY Q * ibCinv Q * (16 * ibRc Q K / lR ^ 2) := h2
      _ = 64 * popVarY Q * ibCinv Q * ibRc Q K / lR ^ 2 := by ring
  ------------------------------------------------------------------------------------------------
  unfold condWSq
  rw [mul_add]
  linarith [hspread, hcentre]

/-! ## 7. Steps 1 + 4, deterministic: the posterior bound on a good data set -/

/-- On a good data set with score sums at Chebyshev level `K`, for every `t > 0`:
`Π{‖β - β^𝒞‖₂ > t ∣ D} ≤ η/2 + C(K)/(n t²)` (`A5:mix` + Markov given `S`, weights summing to `≤ 1`). -/
theorem ib_postProb_le {n k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : ThmM.PopA8 Q) (hk : 2 ≤ k)
    {η K : ℝ} (hK : 0 ≤ K) (D : Data n k) (hG : IbGood Q η D)
    (hW : ∀ o : Option (Fin k), (∑ i : Fin n, ThmM.lilG Q o (D i)) ^ 2 ≤ K * n)
    {t : ℝ} (ht : 0 < t) :
    postProb D (fun S θ _ => t < euclidNorm (fun j => betaOrig D S θ j - betaC Q j))
      ≤ η / 2 + ibConst Q K / ((n : ℝ) * t ^ 2) := by
  have hD : ¬ Exceptional D := hG.2.1
  have hsel : postProb D (fun S _ _ => ¬ S0C Q ⊆ S) ≤ η / 2 := hG.2.2.1
  have hn4 : 4 ≤ n := hG.1
  have hnR : (4 : ℝ) ≤ n := by exact_mod_cast hn4
  have hnpos : (0 : ℝ) < n := by linarith
  have hk0 : 0 < k := by omega
  have hR : 0 < lambdaMin (ThmM.popCorrX Q) := ThmM.lambdaMin_popCorrX_pos Q hQ hk0
  have hnt : 0 < (n : ℝ) * t ^ 2 := mul_pos hnpos (pow_pos ht 2)
  have hC0 : 0 ≤ ibConst Q K / ((n : ℝ) * t ^ 2) := div_nonneg (ib_const_nonneg Q hQ hk0 hK) hnt.le
  have hcond : ∀ S ∈ (Omega D).filter (fun S => S0C Q ⊆ S),
      postProbCond D S (fun S θ _ => t < euclidNorm (fun j => betaOrig D S θ j - betaC Q j))
        ≤ ibConst Q K / ((n : ℝ) * t ^ 2) := by
    intro S hS
    obtain ⟨hSΩ, hTS⟩ := Finset.mem_filter.mp hS
    have hGq : ∀ w : S → ℝ, ((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2) * (w ⬝ᵥ w)
        ≤ w ⬝ᵥ gram D S *ᵥ w := fun w =>
      ib_gram_quad (by omega) hk0 D S (ThmM.popCorrX Q)
        (ThmM.isHermitian_of_transpose_eq (ThmM.popCorrX_transpose Q)) hG.2.2.2.2.2.1 w
    have hlam : 0 < ((n : ℝ) + 1) * (((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2)) :=
      mul_pos (by linarith) (mul_pos (by linarith) (half_pos hR))
    have hH : ∀ w : S → ℝ,
        ((n : ℝ) + 1) * (((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2)) * (w ⬝ᵥ w)
          ≤ w ⬝ᵥ Hmat n (Aof D S) *ᵥ w := fun w => ThmM.quad_Hmat_ge D S hGq w
    have hE : ∀ (θ : S → ℝ) (v : ℝ),
        t < euclidNorm (fun j => betaOrig D S θ j - betaC Q j) →
          t ^ 2 < ∑ j, ((fun _ => (1 : ℝ)) j * (betaOrig D S θ j - betaC Q j)) ^ 2 := by
      intro θ v h
      have h1 : t ^ 2 < ∑ j, (betaOrig D S θ j - betaC Q j) ^ 2 := (Real.lt_sqrt ht.le).mp h
      simpa only [one_mul] using h1
    have hc := postProbCond_le_of_wsq D hD hSΩ (fun _ => 1) (betaC Q) hlam hH (pow_pos ht 2)
      (fun S θ _ => t < euclidNorm (fun j => betaOrig D S θ j - betaC Q j)) hE
    have hb := ib_model_bound Q hQ hk hK D hG hW S hTS
    calc _ ≤ condWSq D S (fun _ => 1) (betaC Q)
            (((n : ℝ) + 1) * (((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2))) / t ^ 2 := hc
      _ = (n : ℝ) * condWSq D S (fun _ => 1) (betaC Q)
            (((n : ℝ) + 1) * (((n : ℝ) - 1) * (lambdaMin (ThmM.popCorrX Q) / 2)))
            / ((n : ℝ) * t ^ 2) := by
          rw [mul_div_mul_left _ _ hnpos.ne']
      _ ≤ ibConst Q K / ((n : ℝ) * t ^ 2) := div_le_div_of_nonneg_right hb hnt.le
  have hsum1 : ∑ S ∈ (Omega D).filter (fun S => S0C Q ⊆ S), postModel D S ≤ 1 :=
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      (fun S _ _ => (postProb_mem_Icc (c3_one_le D hD) D _).1)).trans_eq (sum_postModel_eq_one D hD)
  calc postProb D (fun S θ _ => t < euclidNorm (fun j => betaOrig D S θ j - betaC Q j))
      ≤ postProb D (fun S _ _ => ¬ S0C Q ⊆ S) + ∑ S ∈ (Omega D).filter (fun S => S0C Q ⊆ S),
          postModel D S * postProbCond D S
            (fun S θ _ => t < euclidNorm (fun j => betaOrig D S θ j - betaC Q j)) :=
        postProb_le_mixture D hD (S0C Q) _
    _ ≤ η / 2 + ∑ S ∈ (Omega D).filter (fun S => S0C Q ⊆ S),
          postModel D S * (ibConst Q K / ((n : ℝ) * t ^ 2)) := by
        refine add_le_add hsel (Finset.sum_le_sum fun S hS => ?_)
        exact mul_le_mul_of_nonneg_left (hcond S hS) (postProb_mem_Icc (c3_one_le D hD) D _).1
    _ = η / 2 + (∑ S ∈ (Omega D).filter (fun S => S0C Q ⊆ S), postModel D S)
          * (ibConst Q K / ((n : ℝ) * t ^ 2)) := by
        rw [Finset.sum_mul]
    _ ≤ η / 2 + 1 * (ibConst Q K / ((n : ℝ) * t ^ 2)) :=
        add_le_add le_rfl (mul_le_mul_of_nonneg_right hsum1 hC0)
    _ = η / 2 + ibConst Q K / ((n : ℝ) * t ^ 2) := by rw [one_mul]

/-! ## 8. Probability: the good event (Lemma `A5:SL`) and Chebyshev (A8(b)) -/

/-- A measurable "bad" event that, on a full-measure set, eventually fails, has probability `→ 0`. -/
theorem ib_tendsto_measure_of_eventually {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (hP : IsFiniteMeasure P) (B : ℕ → Set Ω) (hB : ∀ n, MeasurableSet (B n)) (G : Set Ω)
    (hG : P Gᶜ = 0) (h : ∀ ω ∈ G, ∀ᶠ n in Filter.atTop, ω ∉ B n) :
    Filter.Tendsto (fun n => P (B n)) Filter.atTop (nhds 0) := by
  haveI := hP
  have hmeas : ∀ N : ℕ, NullMeasurableSet (⋃ m : ℕ, ⋃ (_ : N ≤ m), B m) P := fun N =>
    (MeasurableSet.iUnion fun m => MeasurableSet.iUnion fun _ => hB m).nullMeasurableSet
  have hanti : Antitone fun N : ℕ => ⋃ m : ℕ, ⋃ (_ : N ≤ m), B m := by
    intro N M hNM ω hω
    simp only [Set.mem_iUnion] at hω ⊢
    obtain ⟨m, hm, hωm⟩ := hω
    exact ⟨m, le_trans hNM hm, hωm⟩
  have hlim := tendsto_measure_iInter_atTop (μ := P) hmeas hanti ⟨0, measure_ne_top P _⟩
  have hI : P (⋂ N : ℕ, ⋃ m : ℕ, ⋃ (_ : N ≤ m), B m) = 0 := by
    refine measure_mono_null (fun ω hω => ?_) hG
    intro hωG
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (h ω hωG)
    have h1 := Set.mem_iInter.mp hω N
    simp only [Set.mem_iUnion] at h1
    obtain ⟨m, hm, hωm⟩ := h1
    exact hN m hm hωm
  rw [hI] at hlim
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim (fun _ => zero_le)
    (fun n => ?_)
  show P (B n) ≤ P (⋃ m : ℕ, ⋃ (_ : n ≤ m), B m)
  exact measure_mono (fun ω hω => Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨le_rfl, hω⟩⟩)

theorem ib_meas_sampleCovX {n k : ℕ} (j l : Fin k) :
    Measurable fun D : Data n k => ThmM.sampleCovX D j l := by
  have h : Measurable fun D : Data n k =>
      (∑ i : Fin n, (xcol D j i - xbar D j) * (xcol D l i - xbar D l)) / ((n : ℝ) - 1) :=
    (Finset.measurable_sum _ fun i _ => ((D1.meas_xcol i j).sub (D1.meas_xbar j)).mul
      ((D1.meas_xcol i l).sub (D1.meas_xbar l))).div_const _
  exact h

theorem ib_meas_sampleCorrX {n k : ℕ} (j l : Fin k) :
    Measurable fun D : Data n k => ThmM.sampleCorrX D j l := by
  have h : Measurable fun D : Data n k => ThmM.sampleCovX D j l / (dcol D j * dcol D l) :=
    (ib_meas_sampleCovX j l).div ((D1.meas_dcol j).mul (D1.meas_dcol l))
  exact h

/-- The good event is measurable (in the data). -/
theorem ib_meas_good {n k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (η : ℝ) :
    MeasurableSet {D : Data n k | IbGood Q η D} := by
  have h1 : MeasurableSet {_D : Data n k | 4 ≤ n} := MeasurableSet.const _
  have h2 : MeasurableSet {D : Data n k | ¬ Exceptional D} := TS.PD.meas_exceptional.compl
  have h3 : MeasurableSet {D : Data n k | postProb D (fun S _ _ => ¬ S0C Q ⊆ S) ≤ η / 2} :=
    measurableSet_le (TS.PD.meas_postProb_model (fun S => ¬ S0C Q ⊆ S)) measurable_const
  have h4 : MeasurableSet {D : Data n k |
      ∀ j : Fin k, popCovX Q j j / 2 ≤ dcol D j ^ 2 ∧ dcol D j ^ 2 ≤ 2 * popCovX Q j j} := by
    simp only [Set.ofPred_forall]
    exact MeasurableSet.iInter fun j =>
      (measurableSet_le measurable_const ((D1.meas_dcol j).pow_const 2)).inter
        (measurableSet_le ((D1.meas_dcol j).pow_const 2) measurable_const)
  have h5 : MeasurableSet {D : Data n k | popVarY Q / 2 ≤ sy D ^ 2 ∧ sy D ^ 2 ≤ 2 * popVarY Q} :=
    (measurableSet_le measurable_const (D1.meas_sy.pow_const 2)).inter
      (measurableSet_le (D1.meas_sy.pow_const 2) measurable_const)
  have hf6 : Measurable fun D : Data n k =>
      ∑ a, ∑ b, |ThmM.sampleCorrX D a b - ThmM.popCorrX Q a b| :=
    Finset.measurable_sum _ fun a _ => Finset.measurable_sum _ fun b _ =>
      continuous_abs.measurable.comp ((ib_meas_sampleCorrX a b).sub measurable_const)
  have h6 : MeasurableSet {D : Data n k |
      ∑ a, ∑ b, |ThmM.sampleCorrX D a b - ThmM.popCorrX Q a b| ≤ lambdaMin (ThmM.popCorrX Q) / 2} :=
    measurableSet_le hf6 measurable_const
  have h7 : MeasurableSet {D : Data n k | ∀ j : Fin k, |xbar D j - popMeanX Q j| ≤ 1} := by
    simp only [Set.ofPred_forall]
    exact MeasurableSet.iInter fun j =>
      measurableSet_le (continuous_abs.measurable.comp ((D1.meas_xbar j).sub measurable_const))
        measurable_const
  exact h1.inter (h2.inter (h3.inter (h4.inter (h5.inter (h6.inter h7)))))

/-- **Lemma `A5:SL` (the part used by (I-b)) + Theorem 3(ii).** On `Ω₀` (strong law), along a path on which
eventually the posterior is defined and `Π(S ⊇ S₀^𝒞 ∣ D) → 1`, the data sets are eventually good. -/
theorem ib_eventually_good (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {η : ℝ} (hη : 0 < η)
    {ω : Ω} (hω0 : ω ∈ ThmM.Omega0 Q P Z hA8a)
    (hexc : ∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω))
    (hincl : Filter.Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
      Filter.atTop (nhds 1)) :
    ∀ᶠ n : ℕ in Filter.atTop, IbGood Q η (prefixData Z n ω) := by
  have hQ := ThmM.PopA8.of_A8a k Q P Z hA8a
  have hk0 : 0 < k := by have := hA8a.k_ge_two; omega
  have hR := ThmM.lambdaMin_popCorrX_pos Q hQ hk0
  obtain ⟨N0, hN0⟩ := ThmM.lemma_F2_a Q P Z hA8a hω0
  have E1 : ∀ᶠ n : ℕ in Filter.atTop, 4 ≤ n := Filter.eventually_ge_atTop 4
  have E2 : ∀ᶠ n : ℕ in Filter.atTop, N0 ≤ n := Filter.eventually_ge_atTop N0
  have E3 : ∀ᶠ n : ℕ in Filter.atTop,
      1 - η / 2 < postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S) :=
    hincl.eventually (lt_mem_nhds (by linarith))
  have E4 : ∀ᶠ n : ℕ in Filter.atTop,
      ∑ a, ∑ b, |ThmM.sampleCorrX (prefixData Z n ω) a b - ThmM.popCorrX Q a b|
        < lambdaMin (ThmM.popCorrX Q) / 2 :=
    (ThmM.tendsto_sum_abs_sub (ThmM.tendsto_sampleCorrX_apply Q P Z hA8a hω0)).eventually
      (gt_mem_nhds (half_pos hR))
  have E5 : ∀ᶠ n : ℕ in Filter.atTop, ∀ j : Fin k, |xbar (prefixData Z n ω) j - popMeanX Q j| ≤ 1 := by
    refine Filter.eventually_all.2 fun j => ?_
    have h := tendsto_pi_nhds.1 (ThmM.lemma_F2_lim Q P Z hA8a hω0).1 j
    filter_upwards [h.eventually (Ioo_mem_nhds (show popMeanX Q j - 1 < popMeanX Q j by linarith)
      (show popMeanX Q j < popMeanX Q j + 1 by linarith))] with n hn
    rw [abs_le]
    constructor
    · linarith [hn.1]
    · linarith [hn.2]
  filter_upwards [E1, E2, E3, E4, E5, hexc] with n h1 h2 h3 h4 h5 h6
  obtain ⟨-, hd, hs, -⟩ := hN0 n h2
  refine ⟨h1, h6, ?_, hd, hs, h4.le, h5⟩
  have := postProb_not_add (prefixData Z n ω) h6 (S0C Q)
  linarith

/-- The outer probability that the candidate data set is not good tends to `0`. -/
theorem ib_tendsto_bad (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {η : ℝ} (hη : 0 < η) :
    Filter.Tendsto (fun n : ℕ => P {ω | ¬ IbGood Q η (prefixData Z n ω)}) Filter.atTop (nhds 0) := by
  haveI := hA8a.P_prob
  obtain ⟨-, ⟨Ωinc, hmeasI, hPI, hΩinc⟩, -⟩ := thm_mis k Q P Z hA8a
  have hpre : ∀ n : ℕ, Measurable fun ω => prefixData Z n ω := fun n =>
    measurable_pi_iff.2 fun (i : Fin n) => hA8a.Z_meas i.val
  have hB : ∀ n : ℕ, MeasurableSet {ω | ¬ IbGood Q η (prefixData Z n ω)} := fun n =>
    hpre n (ib_meas_good Q η).compl
  have hG : P (Ωinc ∩ ThmM.Omega0 Q P Z hA8a)ᶜ = 0 := by
    rw [Set.compl_inter]
    exact measure_union_null ((prob_compl_eq_zero_iff hmeasI).mpr hPI)
      ((prob_compl_eq_zero_iff (ThmM.measurableSet_Omega0 Q P Z hA8a)).mpr
        (ThmM.measure_Omega0 Q P Z hA8a))
  refine ib_tendsto_measure_of_eventually P inferInstance _ hB _ hG fun ω hω => ?_
  obtain ⟨hexc, -, hincl⟩ := hΩinc ω hω.1
  filter_upwards [ib_eventually_good k Q P Z hA8a hη hω.2 hexc hincl] with n hn
  exact fun h => h hn

/-- **Chebyshev for the score sums (Step 3; uses A8(b)).** For `W_{i,o} = Z_{i,o} ε_𝒞(z_i)` (`o = none`: `u_i`;
`o = some j`: `x_{ij} u_i`), i.i.d., mean zero (eq. `A5:normal`) and square-integrable (A8(b)):
`P{|∑_{i<n} W_{i,o}| ≥ c} ≤ n E W_{1,o}² / c²`. -/
theorem ib_cheb (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (hA8b : FixedCandA8b Q) (o : Option (Fin k)) (n : ℕ) {c : ℝ} (hc : 0 < c) :
    P {ω | c ≤ |∑ i ∈ Finset.range n, ThmM.lilW Q Z o i ω|}
      ≤ ENNReal.ofReal ((n : ℝ) * ThmM.lilV Q P Z o / c ^ 2) := by
  haveI := hA8a.P_prob
  have hQ := ThmM.PopA8.of_A8a k Q P Z hA8a
  have hg := ThmM.measurable_lilG Q o
  have hmem : ∀ i, MemLp (ThmM.lilW Q Z o i) 2 P := by
    intro i
    have h : MemLp (ThmM.lilG Q o) 2 (P.map (Z i)) := by
      rw [hA8a.Z_law i]
      exact ThmM.memLp_lilG Q hA8b hQ.toPopMoments o
    exact (memLp_map_measure_iff hg.aestronglyMeasurable (hA8a.Z_meas i).aemeasurable).mp h
  have hmean : ∀ i, ∫ ω, ThmM.lilW Q Z o i ω ∂P = 0 := by
    intro i
    have h := integral_map (μ := P) (hA8a.Z_meas i).aemeasurable hg.aestronglyMeasurable
    rw [hA8a.Z_law i] at h
    exact h.symm.trans (ThmM.integral_lilG Q hQ o)
  have hsq : ∀ i, ∫ ω, (ThmM.lilW Q Z o i ^ 2) ω ∂P = ThmM.lilV Q P Z o := by
    intro i
    have hg2 : Measurable fun z : (Fin k → ℝ) × ℝ => (ThmM.lilG Q o z) ^ 2 := hg.pow_const 2
    have h := integral_map (μ := P) (hA8a.Z_meas i).aemeasurable hg2.aestronglyMeasurable
    rw [hA8a.Z_law i] at h
    rw [ThmM.lilV_eq Q P Z hA8a o]
    exact h.symm
  have hindep : iIndepFun (ThmM.lilW Q Z o) P :=
    hA8a.Z_indep.comp (fun _ => ThmM.lilG Q o) (fun _ => hg)
  have hvar : variance (∑ i ∈ Finset.range n, ThmM.lilW Q Z o i) P ≤ (n : ℝ) * ThmM.lilV Q P Z o := by
    rw [IndepFun.variance_sum (fun i _ => hmem i) (fun i _ j _ hij => hindep.indepFun hij)]
    calc ∑ i ∈ Finset.range n, variance (ThmM.lilW Q Z o i) P
        ≤ ∑ _i ∈ Finset.range n, ThmM.lilV Q P Z o :=
          Finset.sum_le_sum fun i _ =>
            (variance_le_expectation_sq (hmem i).aestronglyMeasurable).trans (le_of_eq (hsq i))
      _ = (n : ℝ) * ThmM.lilV Q P Z o := by
          rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hmemS : MemLp (∑ i ∈ Finset.range n, ThmM.lilW Q Z o i) 2 P :=
    memLp_finsetSum' _ fun i _ => hmem i
  have hmeanS : ∫ ω, (∑ i ∈ Finset.range n, ThmM.lilW Q Z o i) ω ∂P = 0 := by
    simp only [Finset.sum_apply]
    rw [integral_finsetSum _ fun i _ => (hmem i).integrable one_le_two]
    exact Finset.sum_eq_zero fun i _ => hmean i
  have hcheb := meas_ge_le_variance_div_sq hmemS hc
  refine le_trans (measure_mono fun ω hω => ?_) (hcheb.trans ?_)
  · show c ≤ |(∑ i ∈ Finset.range n, ThmM.lilW Q Z o i) ω
        - ∫ x, (∑ i ∈ Finset.range n, ThmM.lilW Q Z o i) x ∂P|
    rw [hmeanS, sub_zero, Finset.sum_apply]
    exact hω
  · exact ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_right hvar (sq_nonneg c))

/-! ## 9. Step 4: assembly -/

/-- **Corollary 3 (I-b), rate.** Assume A8(a) and A8(b). For every deterministic sequence `a_n → ∞`,
`Π{‖β - β^𝒞‖₂ > a_n / √n ∣ D_n^𝒞} → 0` in `P`-probability: for every `η > 0`, the outer probability that the
posterior is undefined or gives this event more than `η` tends to `0`. `S₀^𝒞 = ∅` is covered.
(Statement of `SmcBvs.cor_coef_Ib`, verbatim.) -/
theorem coef_Ib (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (hA8b : FixedCandA8b Q) :
    ∀ (a : ℕ → ℝ), Filter.Tendsto a Filter.atTop Filter.atTop → ∀ η : ℝ, 0 < η →
      Filter.Tendsto
        (fun n : ℕ => P {ω | Exceptional (prefixData Z n ω) ∨
          η < postProb (prefixData Z n ω)
            (fun S θ _ => a n / Real.sqrt (n : ℝ) <
              euclidNorm (fun j => betaOrig (prefixData Z n ω) S θ j - betaC Q j))})
        Filter.atTop (nhds 0) := by
  intro a ha η hη
  haveI := hA8a.P_prob
  have hQ := ThmM.PopA8.of_A8a k Q P Z hA8a
  have hk := hA8a.k_ge_two
  have hbad := ib_tendsto_bad k Q P Z hA8a hη
  rw [ENNReal.tendsto_atTop_zero]
  intro ε hε
  obtain ⟨e, -, he0, heε⟩ := ENNReal.lt_iff_exists_real_btwn.mp hε
  have he : 0 < e := ENNReal.ofReal_pos.mp he0
  -- the Chebyshev level `K = 2(V + 1)/e`
  obtain ⟨V, hV⟩ : ∃ V : ℝ, V = ∑ o : Option (Fin k), ThmM.lilV Q P Z o := ⟨_, rfl⟩
  have hV0 : 0 ≤ V := by
    rw [hV]
    exact Finset.sum_nonneg fun o _ => ThmM.lilV_nonneg Q P Z o
  obtain ⟨K, hKdef⟩ : ∃ K : ℝ, K = 2 * (V + 1) / e := ⟨_, rfl⟩
  have hK : 0 < K := by
    rw [hKdef]
    exact div_pos (by linarith) he
  have hVK : V / K ≤ e / 2 := by
    rw [hKdef, div_div_eq_mul_div, div_le_div_iff₀ (by linarith) two_pos]
    have e1 : V * e * 2 = 2 * (V * e) := by ring
    have e2 : e * (2 * (V + 1)) = 2 * (V * e) + 2 * e := by ring
    rw [e1, e2]
    linarith
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ibConst Q K := ⟨_, rfl⟩
  -- the indices
  obtain ⟨N1, hN1⟩ := (ENNReal.tendsto_atTop_zero.mp hbad) (ENNReal.ofReal (e / 2))
    (ENNReal.ofReal_pos.mpr (half_pos he))
  obtain ⟨N2, hN2⟩ := Filter.eventually_atTop.mp (ha.eventually_ge_atTop (max 1 (2 * |C| / η)))
  refine ⟨max (max N1 N2) 1, fun n hn => ?_⟩
  have hn1 : N1 ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hn
  have hn2 : N2 ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hn
  have hnpos : 1 ≤ n := le_trans (le_max_right _ _) hn
  have han : max 1 (2 * |C| / η) ≤ a n := hN2 n hn2
  have ha1 : 1 ≤ a n := le_trans (le_max_left _ _) han
  have haC : 2 * |C| / η ≤ a n := le_trans (le_max_right _ _) han
  have hnR : (0 : ℝ) < n := by exact_mod_cast hnpos
  have hsq : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.mpr hnR
  have ht : 0 < a n / Real.sqrt (n : ℝ) := div_pos (by linarith) hsq
  have hnt : (n : ℝ) * (a n / Real.sqrt (n : ℝ)) ^ 2 = a n ^ 2 := by
    rw [div_pow, Real.sq_sqrt hnR.le]
    calc (n : ℝ) * (a n ^ 2 / n) = a n ^ 2 * ((n : ℝ) / n) := by ring
      _ = a n ^ 2 := by rw [div_self hnR.ne', mul_one]
  have hCa : ibConst Q K / ((n : ℝ) * (a n / Real.sqrt (n : ℝ)) ^ 2) ≤ η / 2 := by
    rw [hnt, ← hC, div_le_iff₀ (pow_pos (by linarith) 2)]
    have h2 : 2 * |C| ≤ a n * η := by
      rw [div_le_iff₀ hη] at haC
      exact haC
    have h3 : a n ≤ a n ^ 2 := by
      have h := mul_le_mul_of_nonneg_left ha1 (le_trans zero_le_one ha1)
      rw [mul_one, ← sq] at h
      exact h
    have h4 := mul_le_mul_of_nonneg_right h3 hη.le
    have h5 := le_abs_self C
    have e1 : η / 2 * a n ^ 2 = (a n ^ 2 * η) / 2 := by ring
    rw [e1]
    linarith
  -- Steps 1–3 on the good event intersected with the Chebyshev event
  have hsub : {ω | Exceptional (prefixData Z n ω) ∨ η < postProb (prefixData Z n ω)
        (fun S θ _ => a n / Real.sqrt (n : ℝ) <
          euclidNorm (fun j => betaOrig (prefixData Z n ω) S θ j - betaC Q j))}
      ⊆ {ω | ¬ IbGood Q η (prefixData Z n ω)} ∪
          ⋃ o : Option (Fin k),
            {ω | Real.sqrt (K * n) ≤ |∑ i ∈ Finset.range n, ThmM.lilW Q Z o i ω|} := by
    intro ω hω
    by_contra hcon
    simp only [Set.mem_union, Set.mem_setOf_eq, Set.mem_iUnion, not_or, not_exists, not_le,
      not_not] at hcon
    obtain ⟨hgood, hcheb⟩ := hcon
    have hW : ∀ o : Option (Fin k), (∑ i : Fin n, ThmM.lilG Q o (prefixData Z n ω i)) ^ 2 ≤ K * n := by
      intro o
      have e : (∑ i : Fin n, ThmM.lilG Q o (prefixData Z n ω i))
          = ∑ i ∈ Finset.range n, ThmM.lilW Q Z o i ω :=
        Fin.sum_univ_eq_sum_range (fun i => ThmM.lilW Q Z o i ω) n
      rw [e]
      have h1 := abs_lt.mp (hcheb o)
      have h2 := sq_lt_sq' h1.1 h1.2
      rw [Real.sq_sqrt (mul_pos hK hnR).le] at h2
      exact h2.le
    have hpp := ib_postProb_le Q hQ hk hK.le (prefixData Z n ω) hgood hW ht
    simp only [Set.mem_setOf_eq] at hω
    rcases hω with hexc | hlt
    · exact hgood.2.1 hexc
    · linarith [hpp, hCa]
  calc P {ω | Exceptional (prefixData Z n ω) ∨ η < postProb (prefixData Z n ω)
        (fun S θ _ => a n / Real.sqrt (n : ℝ) <
          euclidNorm (fun j => betaOrig (prefixData Z n ω) S θ j - betaC Q j))}
      ≤ P ({ω | ¬ IbGood Q η (prefixData Z n ω)} ∪
          ⋃ o : Option (Fin k),
            {ω | Real.sqrt (K * n) ≤ |∑ i ∈ Finset.range n, ThmM.lilW Q Z o i ω|}) :=
        measure_mono hsub
    _ ≤ P {ω | ¬ IbGood Q η (prefixData Z n ω)} + P (⋃ o : Option (Fin k),
            {ω | Real.sqrt (K * n) ≤ |∑ i ∈ Finset.range n, ThmM.lilW Q Z o i ω|}) :=
        measure_union_le _ _
    _ ≤ ENNReal.ofReal (e / 2) + ∑ o : Option (Fin k),
            P {ω | Real.sqrt (K * n) ≤ |∑ i ∈ Finset.range n, ThmM.lilW Q Z o i ω|} :=
        add_le_add (hN1 n hn1) (measure_iUnion_fintype_le P _)
    _ ≤ ENNReal.ofReal (e / 2) + ∑ o : Option (Fin k), ENNReal.ofReal (ThmM.lilV Q P Z o / K) := by
        refine add_le_add le_rfl (Finset.sum_le_sum fun o _ => ?_)
        have hc : 0 < Real.sqrt (K * n) := Real.sqrt_pos.mpr (mul_pos hK hnR)
        refine (ib_cheb k Q P Z hA8a hA8b o n hc).trans (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
        rw [Real.sq_sqrt (mul_pos hK hnR).le, mul_comm K (n : ℝ), mul_div_mul_left _ _ hnR.ne']
    _ = ENNReal.ofReal (e / 2) + ENNReal.ofReal (V / K) := by
        rw [hV, Finset.sum_div,
          ENNReal.ofReal_sum_of_nonneg (fun o _ => div_nonneg (ThmM.lilV_nonneg Q P Z o) hK.le)]
    _ ≤ ENNReal.ofReal (e / 2) + ENNReal.ofReal (e / 2) :=
        add_le_add le_rfl (ENNReal.ofReal_le_ofReal hVK)
    _ = ENNReal.ofReal e := by
        rw [← ENNReal.ofReal_add (half_pos he).le (half_pos he).le, add_halves]
    _ ≤ ε := heε.le

end SmcBvs.Cor3
