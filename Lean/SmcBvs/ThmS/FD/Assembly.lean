import SmcBvs.ThmS.FD.UnderMass
import SmcBvs.Frame.Test

/-!
# Theorem FD: sizes and the pointwise bounds (proof of Proposition `A2:FD`, first half)

`A2_thm2.tex` Part C, proof of `A2:FD`. Put `𝓛 = {S ∈ Ω : |S ∪ S₀| > q}` and `𝓤 = {S ∈ Ω : |S ∪ S₀| ≤ q, S ⊉ J°}`.

* *Sizes* (`sizes_expect_le`): `E_e[1_H π(𝓛)] ≤ D_n Σ_{S∈𝓛} w(|S|)` (`Frame.testing_model_set` with `G = H`, on
  which `y_c ≠ 0`, `b₋ ≤ b ≤ b₊`, `onGood_b`); `Σ_{S∈𝓛} w(|S|) ≤ 2^{s₀−q}` (`Frame.prior_tail_window`), and it is `0`
  when `q = p`; otherwise `2^q ≥ n^{s₀(A+1)+1}` (W), and with `Frame.Dn_le` and `(2p)^{s₀}(n+1)^{s₀/2} ≤ n^{s₀(A+1)}`
  (`u_pd_exp`) the bound is `(2^{s₀+1}κ²/c_den) n^{−1/2}`.
* *Pointwise* (`Ziv_pointwise`, `Zi_pointwise`), for a non-constant response:
  `Z^(iv) ≤ 1_H π(𝓛) + 1_{Hᶜ} + underTerm` and, if `J° = S₀`, `Z^(i) ≤ 1_H π(𝓛) + 1_{Hᶜ} + underTerm + e^{h̄} ups(0)`,
  from (C.1) (`postProb_mono`, `postProb_union_le`, `postProb_le_sum_lr`), `under_mass_le` and the window supersets
  (`a_superset_le`, `superset_sum_le` at `a = 0`). `underTerm` is the right side of `under_mass_le`.

`Good` has no decidability instance: the `if Good … then … else …` are written under `open Classical in`, as in
`superset_expect_le`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- The underfitting term `2^{s₀}(e^{2h̄}/n²)(1 + e^{h̄} ups(0)) + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2} e^{h̄} ups(j₀)` (the right
side of `under_mass_le`). -/
def underTerm (s0 : ℕ) (A M g0 Cw : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (q : ℕ)
    (ε : Fin n → ℝ) : ℝ :=
  (2 : ℝ) ^ s0 * (Real.exp (2 * hBar M g0) / (n : ℝ) ^ 2) *
      (1 + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0) +
    (2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
      (Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε (j0sel A s0))

/-- Sums over a filter do not depend on the decidability instance of the filter. -/
theorem a_sum_filter_le {α : Type*} (s : Finset α) (P : α → Prop) [i2 : DecidablePred P] (f : α → ℝ)
    (i1 : DecidablePred P) {B : ℝ} (hB : ∑ x ∈ s.filter P, f x ≤ B) :
    ∑ x ∈ @Finset.filter α P i1 s, f x ≤ B := by
  obtain rfl : i1 = i2 := funext fun a => Subsingleton.elim _ _
  exact hB

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

theorem underTerm_nonneg (hg0 : 0 < g0) (ε : Fin n → ℝ) : 0 ≤ underTerm s0 A M g0 Cw X β q ε := by
  have hU0 := ups_nonneg (s0 := s0) (A := A) (Cw := Cw) (X := X) (β := β) (q := q) hg0 0 ε
  have hUj := ups_nonneg (s0 := s0) (A := A) (Cw := Cw) (X := X) (β := β) (q := q) hg0 (j0sel A s0) ε
  have h1 : (0 : ℝ) ≤ 1 + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0 :=
    add_nonneg zero_le_one (mul_nonneg (Real.exp_pos _).le hU0)
  unfold underTerm
  exact add_nonneg (mul_nonneg (by positivity) h1)
    (mul_nonneg (by positivity) (mul_nonneg (Real.exp_pos _).le hUj))

/-- `S₀ ∈ Ω` (no constant column, `s₀ ≤ K`). -/
theorem fd_S0_mem_Omega (h : FDHyp s0 A M g0 c Cw n p q X β Jc) (ε : Fin n → ℝ) :
    suppF β ∈ Omega (DX X) := by
  have hmem : suppF β ∈ Omega (noiseData X β ε) := by
    unfold Omega
    rw [Finset.mem_filter, Finset.mem_powerset,
      LX.retained_eq_univ_of_nonconst (β := β) ε h.cl.nonconst,
      LX.pret_eq_of_nonconst (β := β) ε h.cl.nonconst]
    exact ⟨Finset.subset_univ _, by rw [h.cl.card_S0]; exact h.cl.S0_le_K⟩
  rwa [(Omega_noiseData X β ε).1] at hmem

/-! ## Sizes -/

/-- `Σ_{S∈𝓛} w(|S|) ≤ 2^{s₀}/n^{s₀(A+1)+1}` (`0` if `q = p`; `2^{s₀−q}` and (W) otherwise). -/
theorem a_tail_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) :
    ∑ S ∈ (Omega (DX X)).filter (fun S => q < (S ∪ suppF β).card), wPrior p S.card ≤
      (2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) := by
  have hnR : (5 : ℝ) ≤ n := by exact_mod_cast h.nc.n5
  have hn0 : (0 : ℝ) < n := by linarith
  have hp1 : 1 ≤ p := by have := h.hp; omega
  have hS0q : (suppF β).card ≤ q := by rw [h.cl.card_S0]; exact h.cl.window_lo
  have hpos : 0 ≤ (2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) := by positivity
  rcases h.cl.window_tail with hqp | htail
  · have h0 : ∑ S ∈ (Omega (DX X)).filter (fun S => q < (S ∪ suppF β).card), wPrior p S.card = 0 := by
      refine Finset.sum_eq_zero fun S hS => ?_
      have h1 := (Finset.mem_filter.1 hS).2
      have h2 := Finset.card_le_univ (S ∪ suppF β)
      rw [Fintype.card_fin] at h2
      exact absurd h1 (by omega)
    rw [h0]; exact hpos
  · refine (Frame.prior_tail_window hp1 h.cl.nonconst (suppF β) hS0q).trans ?_
    rw [h.cl.card_S0]
    have hq : (2 : ℝ) ^ q = 2 ^ (q - s0) * 2 ^ s0 := by
      rw [← pow_add, Nat.sub_add_cancel h.cl.window_lo]
    have hNpos : 0 < (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) := Real.rpow_pos_of_pos hn0 _
    rw [le_div_iff₀ hNpos]
    calc (2 : ℝ)⁻¹ ^ (q - s0) * (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1)
        ≤ (2 : ℝ)⁻¹ ^ (q - s0) * 2 ^ q := mul_le_mul_of_nonneg_left htail (by positivity)
      _ = 2 ^ s0 := by
          rw [hq, ← mul_assoc, ← mul_pow, inv_mul_cancel₀ two_ne_zero, one_pow, one_mul]

/-- `√n · n^{E} / n^{E+1} = n^{−1/2}`. -/
theorem a_sqrt_rpow (hn0 : (0 : ℝ) < n) (E : ℝ) :
    Real.sqrt n * (n : ℝ) ^ E / (n : ℝ) ^ (E + 1) = (n : ℝ) ^ (-(1 : ℝ) / 2) := by
  have hsq : Real.sqrt n * Real.sqrt n = (n : ℝ) := Real.mul_self_sqrt hn0.le
  have hs0 : 0 < Real.sqrt n := Real.sqrt_pos.2 hn0
  have hnE : 0 < (n : ℝ) ^ E := Real.rpow_pos_of_pos hn0 _
  rw [Real.rpow_add_one hn0.ne', neg_div, Real.rpow_neg hn0.le, ← Real.sqrt_eq_rpow,
    div_eq_iff (mul_pos hnE hn0).ne']
  have hinv : (Real.sqrt n)⁻¹ * Real.sqrt n = 1 := inv_mul_cancel₀ hs0.ne'
  calc Real.sqrt n * (n : ℝ) ^ E = Real.sqrt n * (n : ℝ) ^ E * ((Real.sqrt n)⁻¹ * Real.sqrt n) := by
        rw [hinv, mul_one]
    _ = (Real.sqrt n)⁻¹ * ((n : ℝ) ^ E * (Real.sqrt n * Real.sqrt n)) := by ring
    _ = (Real.sqrt n)⁻¹ * ((n : ℝ) ^ E * n) := by rw [hsq]

open Classical in
/-- **Sizes** (proof of `A2:FD`): `E_e[1_H π(|S ∪ S₀| > q)] ≤ (2^{s₀+1} κ²/c_den) n^{−1/2}` (`A0r:test`(c) on
`G = H`, the prior tail on the window, (W), `Frame.Dn_le`). -/
theorem sizes_expect_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) :
    ∫⁻ ε, ENNReal.ofReal (if Good A n X q ε then
        postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card) else 0) ∂(stdGaussPi n) ≤
      ENNReal.ofReal ((2 ^ (s0 + 1) * Frame.kappaF M ^ 2 / Frame.cdenF M g0) *
        (n : ℝ) ^ (-(1 : ℝ) / 2)) := by
  have h5 := h.nc.n5
  have hn3 : 3 ≤ n := by omega
  have hp1 : 1 ≤ p := by have := h.hp; omega
  have hnR : (5 : ℝ) ≤ n := by exact_mod_cast h5
  have hn0 : (0 : ℝ) < n := by linarith
  have hnc := h.cl.nonconst
  have hs0K : (suppF β).card ≤ capK n p := by rw [h.cl.card_S0]; exact h.cl.S0_le_K
  have hS0q : (suppF β).card ≤ q := by rw [h.cl.card_S0]; exact h.cl.window_lo
  have hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ *
      colSub (Xmat (DX X)) (suppF β)) := fun hne => h.cl.floor (suppF β) hne hS0q
  have hGset : ∀ ε ∈ {ε : Fin n → ℝ | Good A n X q ε},
      ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * M / 2) :=
    fun ε hε => ⟨(onGood_b h hε).1, (onGood_b h hε).2.1⟩
  have hT := Frame.testing_model_set hn3 hp1 hnc hs0K h.hM h.hg0 h.cl.energy hfl
    {ε : Fin n → ℝ | Good A n X q ε} hGset (fun S => q < (S ∪ suppF β).card)
  have hcden := Frame.cdenF_pos h.hM h.hg0
  have hDn0 : 0 ≤ Frame.Dn n p s0 M g0 := by
    unfold Frame.Dn
    exact div_nonneg (by positivity) (mul_nonneg hcden.le (wPrior_nonneg p s0))
  have hDn : Frame.Dn n p s0 M g0 ≤ 2 * Frame.kappaF M ^ 2 * Real.sqrt n * (2 * (p : ℝ)) ^ s0 *
      ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / Frame.cdenF M g0 :=
    Frame.Dn_le hp1 (by have := h.cl.S0_le_K; have := capK_le n p; omega) h.hM h.hg0
  have hPD : (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤ (n : ℝ) ^ ((s0 : ℝ) * (A + 1)) := by
    refine (u_pd_exp h le_rfl).trans (le_of_eq ?_)
    rw [Real.rpow_def_of_pos hn0]; congr 1; ring
  have hT0 : 0 ≤ (2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) := by positivity
  have hK0 : 0 ≤ 2 * Frame.kappaF M ^ 2 / Frame.cdenF M g0 * Real.sqrt n :=
    mul_nonneg (div_nonneg (by positivity) hcden.le) (Real.sqrt_nonneg _)
  refine le_trans le_rfl (hT.trans ?_)
  apply ENNReal.ofReal_le_ofReal
  rw [h.cl.card_S0]
  have htail := mul_le_mul_of_nonneg_left (a_tail_le h) hDn0
  refine le_trans (le_of_eq_of_le ?_ htail) ?_
  · congr!
  calc Frame.Dn n p s0 M g0 * ((2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1))
      ≤ (2 * Frame.kappaF M ^ 2 * Real.sqrt n * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) /
          Frame.cdenF M g0) * ((2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1)) :=
        mul_le_mul_of_nonneg_right hDn hT0
    _ = 2 * Frame.kappaF M ^ 2 / Frame.cdenF M g0 * Real.sqrt n *
          ((2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2)) *
          ((2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1)) := by ring
    _ ≤ 2 * Frame.kappaF M ^ 2 / Frame.cdenF M g0 * Real.sqrt n * (n : ℝ) ^ ((s0 : ℝ) * (A + 1)) *
          ((2 : ℝ) ^ s0 / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1)) :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hPD hK0) hT0
    _ = 2 ^ (s0 + 1) * Frame.kappaF M ^ 2 / Frame.cdenF M g0 *
          (Real.sqrt n * (n : ℝ) ^ ((s0 : ℝ) * (A + 1)) / (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1)) := by
        ring
    _ = 2 ^ (s0 + 1) * Frame.kappaF M ^ 2 / Frame.cdenF M g0 * (n : ℝ) ^ (-(1 : ℝ) / 2) := by
        rw [a_sqrt_rpow hn0]

/-! ## Supersets on the window -/

/-- Supersets `S ⊋ S₀` with `|S| ≤ q`: `Σ ℓ(S)/ℓ(S₀) ≤ e^{h̄} ups(0)` on `H` (`superset_sum_le` at `a = 0`). -/
theorem a_superset_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    (F : Finset (Finset (Fin p)))
    (hF : ∀ S ∈ F, (S ∪ suppF β).card ≤ q ∧ S ≠ suppF β ∧ suppF β ⊆ S) :
    ∑ S ∈ F, lr X β ε S (suppF β) ≤ Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0 := by
  classical
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hnc := h.cl.nonconst
  have hy : ¬ IsConstVec (yraw (noiseData X β ε)) := (onGood_b h hG).1
  have hf0 : ∀ S, 0 ≤ lr X β ε S (suppF β) := fun S => fd_lr_nonneg hn3 hnc hy S _
  have hsub : F ⊆ ((univ \ suppF β).powerset.filter
      (fun J => 0 < J.card ∧ s0 + J.card ≤ q)).image (fun J => suppF β ∪ J) := by
    intro S hS
    obtain ⟨hc, hne, h0⟩ := hF S hS
    refine Finset.mem_image.2 ⟨S \ suppF β, ?_, Finset.union_sdiff_of_subset h0⟩
    have hcard := Finset.card_sdiff_add_card_eq_card h0
    have hSU : S ∪ suppF β = S := Finset.union_eq_left.2 h0
    rw [hSU] at hc
    rw [h.cl.card_S0] at hcard
    refine Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.sdiff_subset_sdiff
      (Finset.subset_univ _) (Finset.Subset.refl _)), ?_, by omega⟩
    refine Finset.card_pos.2 (Finset.sdiff_nonempty.2 fun hS' => hne ?_)
    exact Finset.Subset.antisymm hS' h0
  have hinj : Set.InjOn (fun J => suppF β ∪ J)
      (((univ \ suppF β).powerset.filter (fun J => 0 < J.card ∧ s0 + J.card ≤ q) :
        Finset (Finset (Fin p))) : Set (Finset (Fin p))) := by
    intro J1 h1 J2 h2 he
    have d : ∀ J ∈ (univ \ suppF β).powerset.filter (fun J => 0 < J.card ∧ s0 + J.card ≤ q),
        Disjoint (suppF β) J := fun J hJ =>
      Finset.disjoint_sdiff.mono_right (Finset.mem_powerset.1 (Finset.mem_filter.1 hJ).1)
    have he' : suppF β ∪ J1 = suppF β ∪ J2 := he
    have h' : (suppF β ∪ J1) \ suppF β = (suppF β ∪ J2) \ suppF β := by rw [he']
    rwa [Finset.union_sdiff_cancel_left (d J1 h1), Finset.union_sdiff_cancel_left (d J2 h2)] at h'
  calc ∑ S ∈ F, lr X β ε S (suppF β)
      ≤ ∑ S ∈ ((univ \ suppF β).powerset.filter
          (fun J => 0 < J.card ∧ s0 + J.card ≤ q)).image (fun J => suppF β ∪ J),
          lr X β ε S (suppF β) :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub fun S _ _ => hf0 S
    _ = ∑ J ∈ (univ \ suppF β).powerset.filter (fun J => 0 < J.card ∧ s0 + J.card ≤ q),
          lr X β ε (suppF β ∪ J) (suppF β) := Finset.sum_image hinj
    _ ≤ Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0 := superset_sum_le h hG 0

/-! ## The pointwise bounds -/

open Classical in
/-- **Pointwise bound for `Z^(iv)`** (non-constant response):
`Z^(iv) ≤ 1_H π(|S ∪ S₀| > q) + 1_{Hᶜ} + underTerm`. -/
theorem Ziv_pointwise (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) :
    Ziv X β Jc ε ≤
      (if Good A n X q ε then postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card)
        else 0) + (if Good A n X q ε then 0 else 1) + underTerm s0 A M g0 Cw X β q ε := by
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hnc := h.cl.nonconst
  have hZ : Ziv X β Jc ε = postProb (noiseData X β ε) fun S _ _ => ¬ Jc ⊆ S := by
    unfold Ziv; rw [if_neg hy]
  rw [hZ]
  have hT0 := underTerm_nonneg (s0 := s0) (A := A) (M := M) (Cw := Cw) (X := X) (β := β) (q := q)
    h.hg0 ε
  by_cases hG : Good A n X q ε
  · rw [if_pos hG, if_pos hG, add_zero]
    have h1 := postProb_mono hn3 X β ε hy (fun S => ¬ Jc ⊆ S)
      (fun S => q < (S ∪ suppF β).card ∨ ((S ∪ suppF β).card ≤ q ∧ ¬ Jc ⊆ S)) fun S _ hS => by
        by_cases hc : q < (S ∪ suppF β).card
        · exact Or.inl hc
        · exact Or.inr ⟨by omega, hS⟩
    have h2 := postProb_union_le hn3 X β ε hy (fun S => q < (S ∪ suppF β).card)
      (fun S => (S ∪ suppF β).card ≤ q ∧ ¬ Jc ⊆ S)
    have h3 := postProb_le_sum_lr hn3 hnc β ε hy (fd_S0_mem_Omega h ε)
      (fun S => (S ∪ suppF β).card ≤ q ∧ ¬ Jc ⊆ S)
    have h4 : ∑ S ∈ (Omega (DX X)).filter (fun S => (S ∪ suppF β).card ≤ q ∧ ¬ Jc ⊆ S),
        lr X β ε S (suppF β) ≤ underTerm s0 A M g0 Cw X β q ε :=
      under_mass_le h hG _ fun S hS => ⟨(Finset.mem_filter.1 hS).2.2, (Finset.mem_filter.1 hS).2.1⟩
    linarith
  · rw [if_neg hG, if_neg hG]
    have := (postProb_mem_Icc (by omega) (noiseData X β ε) (fun S _ _ => ¬ Jc ⊆ S)).2
    linarith

open Classical in
/-- **Pointwise bound for `Z^(i)`** when `J° = S₀` (non-constant response):
`Z^(i) ≤ 1_H π(|S ∪ S₀| > q) + 1_{Hᶜ} + (underTerm + e^{h̄} ups(0))`. -/
theorem Zi_pointwise (h : FDHyp s0 A M g0 c Cw n p q X β Jc) (hJ : Jc = suppF β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) :
    Zi X β ε ≤
      (if Good A n X q ε then postProb (noiseData X β ε) (fun S _ _ => q < (S ∪ suppF β).card)
        else 0) + (if Good A n X q ε then 0 else 1) +
        (underTerm s0 A M g0 Cw X β q ε + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0) := by
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hnc := h.cl.nonconst
  have hZ : Zi X β ε = postProb (noiseData X β ε) fun S _ _ => S ≠ suppF β := by
    unfold Zi; rw [if_neg hy]; exact one_sub_postModel hn3 X β ε hy _
  rw [hZ]
  have hT0 := underTerm_nonneg (s0 := s0) (A := A) (M := M) (Cw := Cw) (X := X) (β := β) (q := q)
    h.hg0 ε
  have hU0 : 0 ≤ Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0 :=
    mul_nonneg (Real.exp_pos _).le (ups_nonneg h.hg0 0 ε)
  by_cases hG : Good A n X q ε
  · rw [if_pos hG, if_pos hG, add_zero]
    have h1 := postProb_mono hn3 X β ε hy (fun S => S ≠ suppF β)
      (fun S => q < (S ∪ suppF β).card ∨ ((S ∪ suppF β).card ≤ q ∧ S ≠ suppF β)) fun S _ hS => by
        by_cases hc : q < (S ∪ suppF β).card
        · exact Or.inl hc
        · exact Or.inr ⟨by omega, hS⟩
    have h2 := postProb_union_le hn3 X β ε hy (fun S => q < (S ∪ suppF β).card)
      (fun S => (S ∪ suppF β).card ≤ q ∧ S ≠ suppF β)
    have h3 := postProb_le_sum_lr hn3 hnc β ε hy (fd_S0_mem_Omega h ε)
      (fun S => (S ∪ suppF β).card ≤ q ∧ S ≠ suppF β)
    have hsplit := (Finset.sum_filter_add_sum_filter_not
      ((Omega (DX X)).filter (fun S => (S ∪ suppF β).card ≤ q ∧ S ≠ suppF β))
      (fun S => suppF β ⊆ S) (fun S => lr X β ε S (suppF β))).symm
    have h4 := a_superset_le h hG
      (((Omega (DX X)).filter (fun S => (S ∪ suppF β).card ≤ q ∧ S ≠ suppF β)).filter
        fun S => suppF β ⊆ S) fun S hS => by
      have h' := Finset.mem_filter.1 hS
      have h'' := Finset.mem_filter.1 h'.1
      exact ⟨h''.2.1, h''.2.2, h'.2⟩
    have h5 : ∑ S ∈ ((Omega (DX X)).filter (fun S => (S ∪ suppF β).card ≤ q ∧ S ≠ suppF β)).filter
        (fun S => ¬ suppF β ⊆ S), lr X β ε S (suppF β) ≤ underTerm s0 A M g0 Cw X β q ε :=
      under_mass_le h hG _ fun S hS => by
        have h' := Finset.mem_filter.1 hS
        have h'' := Finset.mem_filter.1 h'.1
        exact ⟨by rw [hJ]; exact h'.2, h''.2.1⟩
    linarith
  · rw [if_neg hG, if_neg hG]
    have := (postProb_mem_Icc (by omega) (noiseData X β ε) (fun S _ _ => S ≠ suppF β)).2
    linarith

end TS
end SmcBvs
