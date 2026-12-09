import SmcBvs.ThmS.FD.Good
import SmcBvs.ThmS.FD.Threshold
import SmcBvs.Frame.Comp

/-!
# Theorem FD: Lemma `A2:ongood` (deterministic consequences of the good event `H`)

`A2_thm2.tex` Part C, Lemma `A2:ongood`, on `H = ℋ_{log n}(q)` (`Good`, `Good.lean`) and under all hypotheses of
Part C at `n` (`FDHyp`, `Frame.lean`; the `n₀` conditions are `NCond`):

* (a) `onGood_a`: `‖e_c‖² ≤ (3/2)N`, and `‖(I − P_D)e_c‖² ≥ N(1 − δ_n)` for `D ⊇ S₀`, `|D| ≤ q`
  (`δ_n ≤ ½` is `NCond.delta`).
* (b) `onGood_b`: the scale part of `A0r:noise` at `x = log n`, `d̄ = q`, `𝖡 = M` (`Frame.noiseEvent_scale`):
  `y_c ≠ 0` (`yʳ` non-constant), `b₋ ≤ b ≤ b₊` (`LX.Bev _ (3M/2)`), `𝗁 ≤ h̄`; and `N/2 ≤ a_D ≤ 2n` for
  `a_D = 2b + ‖(I − P_D)e_c‖²` (`aD`). `onGood_yc`: `N/2 ≤ ‖y_c‖² ≤ 3(M + 1)N`.
* (c) `onGood_c1` (`‖P_D e_c‖² ≤ τ_j`, `j = |D \ S₀| ≥ 1`), `onGood_c1J` (the same for `D = S₀ ∪ J`),
  `chiJ_le_tauJ` (`χ²_J ≤ ‖P_{S₀∪J}e_c‖² ≤ τ_{|J|}`), and `onGood_c2` (`‖P_D e_c‖² ≤ 4C_* log n` for
  `|D| ≤ min{q, s₀ + j₀}`).

Shared helpers `fd_*` (used by `Super`, `SuperExp`, `Under`, `UnderMass`, `Assembly`) are collected at the top.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-! ## Shared helpers -/

lemma fd_sq_nonneg (v : Fin n → ℝ) : 0 ≤ sq v := by
  unfold sq; exact dot_self_nonneg' v

lemma fd_yc_add (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    yc X β ε = muVec (DX X) β + eC ε := by
  rw [yc_eq]; rfl

lemma fd_Qc_eq (h1 : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) : Qc (noiseData X β ε) S = Qscore n (XT X S) (yc X β ε) := by
  unfold yc
  rw [LX.Qc_eq_Qscore h1, Aof_noiseData]

theorem fd_wP_nonneg (p k : ℕ) : 0 ≤ wPrior p k := by unfold wPrior; positivity

theorem fd_Qc_nonneg (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) : 0 ≤ Qc (noiseData X β ε) S := by
  rw [fd_Qc_eq hn]; exact Qscore_nonneg hn _ _

theorem fd_bsc_nonneg (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : 0 ≤ bsc X β ε := by
  unfold bsc; exact mul_nonneg b0_pos.le (sq_nonneg _)

theorem fd_bsc_pos (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) : 0 < bsc X β ε := by
  have := LX.ssd_pos_of_nonconst hn hy
  unfold bsc sy
  exact mul_pos b0_pos (pow_pos this 2)

/-- `0 ≤ yᵀP_Ty ≤ ‖y‖²`. -/
theorem fd_quad_le (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (y : Fin n → ℝ) :
    0 ≤ y ⬝ᵥ PT X T *ᵥ y ∧ y ⬝ᵥ PT X T *ᵥ y ≤ sq y := by
  have h1 := dot_colProj (XT X T) y
  have h2 := dot_self_split (XT X T) y
  have h3 := dot_self_nonneg' (colProj (XT X T) *ᵥ y)
  have h4 := dot_self_nonneg' (y - colProj (XT X T) *ᵥ y)
  unfold PT sq
  constructor <;> linarith

/-- Pythagoras: `‖(I − P_T)v‖² = ‖v‖² − ‖P_T v‖²`. -/
theorem fd_resid_sq (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (v : Fin n → ℝ) :
    sq ((1 - PT X T) *ᵥ v) = sq v - sq (PT X T *ᵥ v) := by
  have hs := dot_self_split (XT X T) v
  rw [Matrix.sub_mulVec, Matrix.one_mulVec]
  unfold sq PT
  linarith

/-- `‖P_T v‖² ≤ ‖v‖²`. -/
theorem fd_proj_sq_le (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (v : Fin n → ℝ) :
    sq (PT X T *ᵥ v) ≤ sq v := by
  have h1 := fd_resid_sq X T v
  have h2 := fd_sq_nonneg ((1 - PT X T) *ᵥ v)
  linarith

/-- `P_T μ = μ` for `T ⊇ S₀` (`μ ∈ col X_T`). -/
lemma fd_proj_mu (h2 : 2 ≤ n) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} {T : Finset (Fin p)} (hT : suppF β ⊆ T) :
    PT X T *ᵥ muVec (DX X) β = muVec (DX X) β := by
  obtain ⟨θ, hθ⟩ := LX.muVec_mem h2 hnc hT
  rw [hθ]
  exact colProj_mulVec_col (XT X T) θ

/-- `√(N L) = N √(L/N)` for `N > 0`. -/
theorem fd_sqrt_mul_eq {N L : ℝ} (hN : 0 < N) : Real.sqrt (N * L) = N * Real.sqrt (L / N) := by
  have h : N * L = N ^ 2 * (L / N) := by
    rw [pow_two, mul_assoc, mul_comm N (L / N), div_mul_cancel₀ L hN.ne']
  rw [h, Real.sqrt_mul (sq_nonneg N), Real.sqrt_sq hN.le]

/-- `N δ_n = 2√(N log n) + [(3A + 5)C_w + 5](log n)²`. -/
theorem fd_N_deltaN (hn : 2 ≤ n) (A Cw : ℝ) :
    ((n : ℝ) - 1) * deltaN A Cw n =
      2 * Real.sqrt (((n : ℝ) - 1) * Real.log n) + ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have e : ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 / ((n : ℝ) - 1) * ((n : ℝ) - 1) =
      ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 := div_mul_cancel₀ _ hN.ne'
  unfold deltaN
  rw [fd_sqrt_mul_eq hN]
  linear_combination e

/-! ## Notation of the lemma -/

/-- `a_D = 2b + ‖(I − P_D)e_c‖²` (`A2:ongood`(b)). -/
def aD (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (D : Finset (Fin p)) : ℝ :=
  2 * bsc X β ε + sq ((1 - PT X D) *ᵥ eC ε)

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

/-- `n ≥ 5`, `log n ≥ 1`. -/
private lemma og_n (h : FDHyp s0 A M g0 c Cw n p q X β Jc) :
    5 ≤ n ∧ (5 : ℝ) ≤ n ∧ 1 ≤ Real.log n := by
  have h5 := h.nc.n5
  exact ⟨h5, by exact_mod_cast h5, log_ge_one (by omega)⟩

private lemma og_card_le_p (D : Finset (Fin p)) : D.card ≤ p := by
  have := D.card_le_univ
  rwa [Fintype.card_fin] at this

/-- `1 ≤ |D|` for `D ⊇ S₀`. -/
private lemma og_card_pos (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {D : Finset (Fin p)}
    (hD : suppF β ⊆ D) : 1 ≤ D.card := by
  have h1 := Finset.card_le_card hD
  rw [h.cl.card_S0] at h1
  have := h.hs0
  omega

/-- `K = (3A + 5)C_w + 5 ≥ 2`. -/
private lemma og_K (h : FDHyp s0 A M g0 c Cw n p q X β Jc) : 2 ≤ (3 * A + 5) * Cw + 5 := by
  have := mul_nonneg (by linarith [h.hA] : (0 : ℝ) ≤ 3 * A + 5) (by linarith [h.hCw] : (0 : ℝ) ≤ Cw)
  linarith

/-- (N2) of `H` for `D` with `1 ≤ |D| ≤ q`. -/
private lemma og_N2 {ε : Fin n → ℝ} (hG : Good A n X q ε) {D : Finset (Fin p)} (h1 : 1 ≤ D.card)
    (hq : D.card ≤ q) :
    sq (PT X D *ᵥ eC ε) ≤ (3 * A + 5) * (D.card : ℝ) * Real.log n + 3 * Real.log n := by
  have hG' : Frame.N1 n (Real.log n) ε ∧ Frame.N2 A n X q (Real.log n) ε := hG
  exact hG'.2 D h1 (le_min hq (og_card_le_p D))

/-- (N1) of `H`. -/
private lemma og_N1 {ε : Fin n → ℝ} (hG : Good A n X q ε) :
    |sq (eC ε) - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * Real.log n) + 2 * Real.log n := by
  have hG' : Frame.N1 n (Real.log n) ε ∧ Frame.N2 A n X q (Real.log n) ε := hG
  exact hG'.1

/-! ## (a) -/

/-- **`A2:ongood`(a)**: on `H`, `‖e_c‖² ≤ (3/2)N`, and `‖(I − P_D)e_c‖² ≥ N(1 − δ_n)` for every `D ⊇ S₀` with
`|D| ≤ q` (`δ_n ≤ ½` is `h.nc.delta`). -/
theorem onGood_a (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε) :
    sq (eC ε) ≤ 3 / 2 * ((n : ℝ) - 1) ∧
      ∀ D : Finset (Fin p), suppF β ⊆ D → D.card ≤ q →
        ((n : ℝ) - 1) * (1 - deltaN A Cw n) ≤ sq ((1 - PT X D) *ᵥ eC ε) := by
  obtain ⟨h5, h5R, hL1⟩ := og_n h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hNδ := fd_N_deltaN (by omega : 2 ≤ n) A Cw
  have hδ : ((n : ℝ) - 1) * deltaN A Cw n ≤ ((n : ℝ) - 1) * (1 / 2) :=
    mul_le_mul_of_nonneg_left h.nc.delta hN.le
  obtain ⟨hlo, hhi⟩ := abs_le.mp (og_N1 hG)
  have hK := og_K h
  have hL2 : Real.log n ≤ Real.log n ^ 2 := by nlinarith
  have hKL : 2 * Real.log n ^ 2 ≤ ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 :=
    mul_le_mul_of_nonneg_right hK (sq_nonneg _)
  refine ⟨by linarith, fun D hD hDq => ?_⟩
  have hL0 : 0 ≤ Real.log n := by linarith
  have hP := og_N2 hG (og_card_pos h hD) hDq
  have hcardR : (D.card : ℝ) ≤ Cw * Real.log n :=
    (by exact_mod_cast hDq : (D.card : ℝ) ≤ q).trans h.cl.window_hi.2
  have h1 : (3 * A + 5) * (D.card : ℝ) * Real.log n ≤ (3 * A + 5) * (Cw * Real.log n) * Real.log n :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hcardR (by linarith [h.hA])) hL0
  have hres := fd_resid_sq X D (eC ε)
  have e1 : ((n : ℝ) - 1) * (1 - deltaN A Cw n) = ((n : ℝ) - 1) - ((n : ℝ) - 1) * deltaN A Cw n := by ring
  rw [e1]
  linarith

/-! ## (b) -/

/-- The scale part of `A0r:noise` on `H` (`x = log n`, `d̄ = q`, `𝖡 = M`): its smallness condition follows from
`δ_n ≤ ½` and `s₀ ≤ q ≤ C_w log n`. -/
theorem onGood_scale (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε) :
    ((n : ℝ) - 1) / 2 ≤ sq (yc X β ε) ∧ sq (yc X β ε) ≤ 3 * (M + 1) * ((n : ℝ) - 1) ∧
      ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * M / 2) ∧
      Frame.hRem g0 n (yc X β ε) ≤ hBar M g0 := by
  obtain ⟨h5, h5R, hL1⟩ := og_n h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hL0 : 0 ≤ Real.log n := by linarith
  have hL2 : Real.log n ≤ Real.log n ^ 2 := by nlinarith
  have hs0 : (suppF β).card ≤ min q p :=
    le_min (by rw [h.cl.card_S0]; exact h.cl.window_lo) (og_card_le_p _)
  have hs0R : ((suppF β).card : ℝ) ≤ Cw * Real.log n := by
    rw [h.cl.card_S0]; exact (by exact_mod_cast h.cl.window_lo : (s0 : ℝ) ≤ q).trans h.cl.window_hi.2
  have h1 : (3 * A + 5) * ((suppF β).card : ℝ) * Real.log n ≤
      (3 * A + 5) * (Cw * Real.log n) * Real.log n :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hs0R (by linarith [h.hA])) hL0
  have hnum : (3 * A + 5) * ((suppF β).card : ℝ) * Real.log n + 5 * Real.log n ≤
      ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 := by linarith
  have hdiv := div_le_div_of_nonneg_right hnum hN.le
  have hδ : deltaN A Cw n ≤ 1 / 2 := h.nc.delta
  unfold deltaN at hδ
  have hcond : 2 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) +
      ((3 * A + 5) * ((suppF β).card : ℝ) * Real.log n + 5 * Real.log n) / ((n : ℝ) - 1) ≤ 1 / 2 := by
    linarith
  exact Frame.noiseEvent_scale (by omega) h.hA h.hM h.hg0 hL0 h.cl.nonconst h.cl.energy hs0 hcond hG

/-- **`A2:ongood`(b)**: on `H`, `y_c ≠ 0` (`yʳ` non-constant), `b₋ ≤ b ≤ b₊` (`LX.Bev _ (3M/2)`), `𝗁 ≤ h̄`, and
`N/2 ≤ a_D ≤ 2n` for every `D ⊇ S₀` with `|D| ≤ q`. -/
theorem onGood_b (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε) :
    ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * M / 2) ∧
      Frame.hRem g0 n (yc X β ε) ≤ hBar M g0 ∧
      ∀ D : Finset (Fin p), suppF β ⊆ D → D.card ≤ q →
        ((n : ℝ) - 1) / 2 ≤ aD X β ε D ∧ aD X β ε D ≤ 2 * (n : ℝ) := by
  obtain ⟨h5, h5R, hL1⟩ := og_n h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  obtain ⟨-, hhi, hy, hB, hR⟩ := onGood_scale h hG
  obtain ⟨he, hres⟩ := onGood_a h hG
  refine ⟨hy, hB, hR, fun D hD hDq => ?_⟩
  have hb0 := fd_bsc_nonneg X β ε
  have hδ : deltaN A Cw n ≤ 1 / 2 := h.nc.delta
  have hlow := hres D hD hDq
  have hlow' : ((n : ℝ) - 1) * (1 / 2) ≤ ((n : ℝ) - 1) * (1 - deltaN A Cw n) :=
    mul_le_mul_of_nonneg_left (by linarith) hN.le
  -- `b = b₀ ‖y_c‖²/N ≤ 3 b₀ (M + 1)`
  have hsy : sy (noiseData X β ε) ^ 2 ≤ 3 * (M + 1) := by
    rw [LX.sy_sq_eq (by omega) (noiseData X β ε)]
    exact (div_le_iff₀ hN).mpr hhi
  have hb0v : b0 = 1 / 100 := by unfold b0; norm_num
  have hbup : bsc X β ε ≤ b0 * (3 * (M + 1)) := mul_le_mul_of_nonneg_left hsy b0_pos.le
  rw [hb0v] at hbup
  have hnM : M + 1 ≤ (n : ℝ) := h.nc.nM
  have hPle := fd_proj_sq_le X D (eC ε)
  have hrs := fd_resid_sq X D (eC ε)
  have hP0 := fd_sq_nonneg (PT X D *ᵥ eC ε)
  unfold aD
  constructor <;> linarith

/-- On `H`, `N/2 ≤ ‖y_c‖² ≤ 3(M + 1)N` (`A2:ongood`(b), first display). -/
theorem onGood_yc (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε) :
    ((n : ℝ) - 1) / 2 ≤ sq (yc X β ε) ∧ sq (yc X β ε) ≤ 3 * (M + 1) * ((n : ℝ) - 1) :=
  ⟨(onGood_scale h hG).1, (onGood_scale h hG).2.1⟩

/-! ## (c) -/

/-- Core of (c), first case: `‖P_D e_c‖² ≤ τ_j` once `|D| ≤ (s₀ + 1) j`, `j ≥ 1`. -/
private lemma og_c1_core (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {D : Finset (Fin p)} (hD : suppF β ⊆ D) (hDq : D.card ≤ q) {j : ℕ} (hj1 : 1 ≤ j)
    (hDj : (D.card : ℝ) ≤ ((s0 : ℝ) + 1) * j) :
    sq (PT X D *ᵥ eC ε) ≤ tauJ s0 A n j := by
  obtain ⟨h5, h5R, hL1⟩ := og_n h
  have hL0 : 0 ≤ Real.log n := by linarith
  have hP := og_N2 hG (og_card_pos h hD) hDq
  have hjR : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have h1 : (3 * A + 5) * (D.card : ℝ) * Real.log n ≤ (3 * A + 5) * (((s0 : ℝ) + 1) * j) * Real.log n :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hDj (by linarith [h.hA])) hL0
  have h2 : 3 * Real.log n ≤ 3 * (j : ℝ) * Real.log n := by
    have := mul_le_mul_of_nonneg_right hjR hL0
    linarith
  unfold tauJ BA
  linarith

/-- **`A2:ongood`(c)**, first case, `D`-form: on `H`, `‖P_D e_c‖² ≤ τ_j` for `D ⊇ S₀`, `|D| ≤ q`,
`j = |D \ S₀| ≥ 1`. -/
theorem onGood_c1 (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {D : Finset (Fin p)} (hD : suppF β ⊆ D) (hDq : D.card ≤ q) (hj1 : 1 ≤ (D \ suppF β).card) :
    sq (PT X D *ᵥ eC ε) ≤ tauJ s0 A n (D \ suppF β).card := by
  refine og_c1_core h hG hD hDq hj1 ?_
  have hc := Finset.card_sdiff_add_card_eq_card hD
  rw [h.cl.card_S0] at hc
  have hcR : (D.card : ℝ) = ((D \ suppF β).card : ℝ) + s0 := by exact_mod_cast hc.symm
  have hjR : (1 : ℝ) ≤ (D \ suppF β).card := by exact_mod_cast hj1
  have hs : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have := mul_le_mul_of_nonneg_left hjR hs
  rw [hcR]
  nlinarith

/-- **`A2:ongood`(c)**, first case, `J`-form: on `H`, `‖P_{S₀∪J} e_c‖² ≤ τ_{|J|}` for `J ⊆ [p] \ S₀` with
`|J| ≥ 1` and `s₀ + |J| ≤ q`. -/
theorem onGood_c1J (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {J : Finset (Fin p)} (hJ : J ⊆ Finset.univ \ suppF β) (hj1 : 1 ≤ J.card) (hjq : s0 + J.card ≤ q) :
    sq (PT X (suppF β ∪ J) *ᵥ eC ε) ≤ tauJ s0 A n J.card := by
  have hdisj : Disjoint J (suppF β) := Finset.disjoint_of_subset_left hJ Finset.sdiff_disjoint
  have hcard : (suppF β ∪ J).card = s0 + J.card := by
    rw [Finset.card_union_of_disjoint hdisj.symm, h.cl.card_S0]
  refine og_c1_core h hG Finset.subset_union_left (by rw [hcard]; exact hjq) hj1 ?_
  have hcR : ((suppF β ∪ J).card : ℝ) = (s0 : ℝ) + J.card := by exact_mod_cast hcard
  have hjR : (1 : ℝ) ≤ J.card := by exact_mod_cast hj1
  have hs : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have := mul_le_mul_of_nonneg_left hjR hs
  rw [hcR]
  nlinarith

/-- `χ²_J ≤ ‖P_{S₀∪J} e_c‖²` (`P_{S₀∪J} − P_{S₀} ⪯ P_{S₀∪J}`). -/
theorem chiJ_le_sqPT (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (J : Finset (Fin p)) :
    chiJ X β ε J ≤ sq (PT X (suppF β ∪ J) *ᵥ eC ε) := by
  have h1 := chiJ_eq X β ε J
  have h2 := sqPT_eq X (suppF β ∪ J) ε
  have h3 := sqPT_eq X (suppF β) ε
  have h4 := fd_sq_nonneg (PT X (suppF β) *ᵥ eC ε)
  rw [Matrix.sub_mulVec, dotProduct_sub] at h1
  linarith

/-- **`A2:ongood`(c)** for the increments: on `H`, `χ²_J ≤ τ_{|J|}` for `J ⊆ [p] \ S₀` with `|J| ≥ 1` and
`s₀ + |J| ≤ q`. -/
theorem chiJ_le_tauJ (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {J : Finset (Fin p)} (hJ : J ⊆ Finset.univ \ suppF β) (hj1 : 1 ≤ J.card) (hjq : s0 + J.card ≤ q) :
    chiJ X β ε J ≤ tauJ s0 A n J.card :=
  (chiJ_le_sqPT X β ε J).trans (onGood_c1J h hG hJ hj1 hjq)

/-- `(3A + 5)(s₀ + j₀) + 3 ≤ 4C_*` (`5j₀ ≤ 5Aj₀`, `3As₀ ≤ Aj₀` as `j₀ ≥ 3s₀ + 1`). -/
theorem fd_Cstar_ge (s0 : ℕ) {A : ℝ} (hA : 1 ≤ A) :
    (3 * A + 5) * ((s0 : ℝ) + (j0sel A s0 : ℝ)) + 3 ≤ 4 * Cstar s0 A := by
  have hs : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have hj0 : (2 * A + 1) * (s0 : ℝ) + 1 ≤ (j0sel A s0 : ℝ) := by
    unfold j0sel
    push_cast
    linarith [Nat.le_ceil ((2 * A + 1) * (s0 : ℝ))]
  have h3 : 3 * (s0 : ℝ) ≤ (2 * A + 1) * (s0 : ℝ) :=
    mul_le_mul_of_nonneg_right (by linarith) hs
  have hj0n : (0 : ℝ) ≤ (j0sel A s0 : ℝ) := Nat.cast_nonneg _
  have hAs : A * (3 * (s0 : ℝ)) ≤ A * (j0sel A s0 : ℝ) :=
    mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  have hAj : 1 * (j0sel A s0 : ℝ) ≤ A * (j0sel A s0 : ℝ) := mul_le_mul_of_nonneg_right hA hj0n
  have hlog : 0 ≤ Real.log ((j0sel A s0 : ℝ) + 1) := Real.log_nonneg (by linarith)
  unfold Cstar
  linarith

/-- **`A2:ongood`(c)**, second case: on `H`, `‖P_D e_c‖² ≤ 4C_* log n` for `D ⊇ S₀` with
`|D| ≤ min{q, s₀ + j₀}`. -/
theorem onGood_c2 (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {D : Finset (Fin p)} (hD : suppF β ⊆ D) (hDq : D.card ≤ q) (hDj : D.card ≤ s0 + j0sel A s0) :
    sq (PT X D *ᵥ eC ε) ≤ 4 * Cstar s0 A * Real.log n := by
  obtain ⟨h5, h5R, hL1⟩ := og_n h
  have hL0 : 0 ≤ Real.log n := by linarith
  have hP := og_N2 hG (og_card_pos h hD) hDq
  have hDjR : (D.card : ℝ) ≤ (s0 : ℝ) + (j0sel A s0 : ℝ) := by exact_mod_cast hDj
  have h1 : (3 * A + 5) * (D.card : ℝ) * Real.log n ≤
      (3 * A + 5) * ((s0 : ℝ) + (j0sel A s0 : ℝ)) * Real.log n :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hDjR (by linarith [h.hA])) hL0
  have h2 : ((3 * A + 5) * ((s0 : ℝ) + (j0sel A s0 : ℝ)) + 3) * Real.log n ≤
      4 * Cstar s0 A * Real.log n :=
    mul_le_mul_of_nonneg_right (fd_Cstar_ge s0 h.hA) hL0
  linarith

end TS
end SmcBvs
