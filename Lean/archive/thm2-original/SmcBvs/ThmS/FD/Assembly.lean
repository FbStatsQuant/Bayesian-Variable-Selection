import SmcBvs.ThmS.FD.UnderMass
import SmcBvs.ThmS.FD.SizeTail
import SmcBvs.ThmS.FD.Good

/-!
# Theorem FD: pointwise bounds for `Z^(iv)` and `Z^(i)` (proof of Theorem FD, first half) (W1, skeleton)

`THM2.md` "Proof of Theorem FD": the signal bound (C.5) and the two displayed pointwise inequalities, for every noise
vector with a defined posterior (`y` not constant). Off `𝒢_n` they hold because `Z ≤ 1` and every other term is
`≥ 0`; on `𝒢_n` they follow from (C.1) (`postProb_le_sum_lr`, `postProb_union_le`, `postProb_mono`), Lemma C.6(a)
(`superset_sum_le`) and Lemma C.9 (`under_mass_le` with `κ = e^{ρ_n} n^{−2}` from `signal_kappa`), `ρ_n ≤ 1`,
`|J^samp| ≤ s₀`. The expectations are taken in `Main.lean`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-- **(C.5) The signal**: on `𝒢_n`, for `j ∈ J^samp` and underfitting `S ∌ j` with `|S| ≤ m♯`, `|J′(S)| ≤ j₀`:
`ℓ(S)/ℓ(S′) ≤ e^{ρ_n} n^{−2}` (Lemma C.8 with `L = L_*`; `NCond.sig`, `NCond.prior`). -/
theorem signal_kappa (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {j : Fin p}
    (hj : j ∈ Jsamp n c φ0 X β) {S : Finset (Fin p)} (hjS : j ∉ S) (hcard : S.card ≤ msharp n p s0)
    (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    lr X β ε S (S ∪ suppF β) ≤ Real.exp (rhoN M φ0 n) / (n : ℝ) ^ 2 := by
  classical
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast hn16
  have hn0 : (0 : ℝ) < n := by linarith
  have hlog0 : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hjm : j ∈ suppF β ∧ c * Real.log n / (n * φ0 ^ 2) ≤ thetaVec (DX X) β j ^ 2 := by
    unfold Jsamp at hj; exact Finset.mem_filter.1 hj
  have hu : ¬ suppF β ⊆ S := fun hsub => hjS (hsub hjm.1)
  have hL : 4 * Cstar s0 A ≤ Lstar s0 A := le_max_left _ _
  have hφ : φ0 ≠ 0 := h.hφ0.ne'
  have hΔ : Lstar s0 A * Real.log n ≤ DeltaS X β S := by
    have h1 := signal_lower (by omega) h.cl hJ'
    have hjmem : j ∈ suppF β \ S := Finset.mem_sdiff.2 ⟨hjm.1, hjS⟩
    have h2 : thetaVec (DX X) β j ^ 2 ≤ ∑ i ∈ suppF β \ S, thetaVec (DX X) β i ^ 2 :=
      Finset.single_le_sum (f := fun i => thetaVec (DX X) β i ^ 2) (fun i _ => sq_nonneg _) hjmem
    have hN : 0 ≤ ((n : ℝ) - 1) * φ0 ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
    have h3 : ((n : ℝ) - 1) * φ0 ^ 2 * (c * Real.log n / (n * φ0 ^ 2)) =
        (1 - 1 / (n : ℝ)) * c * Real.log n := by
      have hnne : (n : ℝ) ≠ 0 := hn0.ne'
      field_simp
    calc Lstar s0 A * Real.log n ≤ (1 - 1 / (n : ℝ)) * c * Real.log n :=
          mul_le_mul_of_nonneg_right h.nc.sig hlog0
      _ = ((n : ℝ) - 1) * φ0 ^ 2 * (c * Real.log n / (n * φ0 ^ 2)) := h3.symm
      _ ≤ ((n : ℝ) - 1) * φ0 ^ 2 * ∑ i ∈ suppF β \ S, thetaVec (DX X) β i ^ 2 :=
          mul_le_mul_of_nonneg_left (hjm.2.trans h2) hN
      _ ≤ DeltaS X β S := h1
  refine (under_ratio_signal h hy hG hu hcard hJ' hL hΔ).trans ?_
  have hmin : ((s0 : ℝ) * (A + 1) + 2) * Real.log n ≤
      min (Lstar s0 A * Real.log n / 32) ((n : ℝ) / 5) := by
    refine le_min ?_ h.nc.prior
    have : 32 * ((s0 : ℝ) * (A + 1) + 2) ≤ Lstar s0 A := le_max_right _ _
    rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 32)]
    nlinarith
  have hsq : Real.exp (2 * Real.log n) = (n : ℝ) ^ 2 := by
    rw [show (2 : ℝ) * Real.log n = Real.log ((n : ℝ) ^ 2) by rw [Real.log_pow]; norm_num,
      Real.exp_log (by positivity)]
  rw [← hsq, ← Real.exp_sub]
  exact Real.exp_le_exp.2 (by nlinarith)

/-- The common underfitting term `2^{s₀} e n^{−2} (1 + eΥ_n) + 2^{s₀} e (2p)^{s₀}(n+1)^{s₀/2} Υ_n^{>j₀}`. -/
def underTerm (s0 : ℕ) (A g0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ :=
  (2 : ℝ) ^ s0 * Real.exp 1 / (n : ℝ) ^ 2 * (1 + Real.exp 1 * ups s0 A g0 X β ε 0) +
    (2 : ℝ) ^ s0 * Real.exp 1 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
      ups s0 A g0 X β ε (j0sel A s0)


theorem a_underTerm_nonneg (hg0 : 0 < g0) (ε : Fin n → ℝ) : 0 ≤ underTerm s0 A g0 X β ε := by
  have hU0 := ups_nonneg (s0 := s0) (A := A) (X := X) (β := β) hg0 0 ε
  have hUj := ups_nonneg (s0 := s0) (A := A) (X := X) (β := β) hg0 (j0sel A s0) ε
  unfold underTerm
  have h1 : (0 : ℝ) ≤ 1 + Real.exp 1 * ups s0 A g0 X β ε 0 :=
    add_nonneg zero_le_one (mul_nonneg (Real.exp_pos 1).le hU0)
  exact add_nonneg (mul_nonneg (by positivity) h1) (mul_nonneg (by positivity) hUj)

/-- Lemma C.9 with `κ = e^{ρ_n} n^{−2}` (from (C.5)) and `ρ_n ≤ 1`: one family of underfitting models, each missing
some `j ∈ J^samp`, has `Σ ℓ(S)/ℓ(S₀) ≤ underTerm`. -/
theorem a_under_le (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε)
    (𝒰 : Finset (Finset (Fin p)))
    (h𝒰 : ∀ S ∈ 𝒰, S.card ≤ msharp n p s0 ∧ ∃ j ∈ Jsamp n c φ0 X β, j ∉ S) :
    ∑ S ∈ 𝒰, lr X β ε S (suppF β) ≤ underTerm s0 A g0 X β ε := by
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast h.nc.n16
  have hκ0 : 0 ≤ Real.exp (rhoN M φ0 n) / (n : ℝ) ^ 2 := by positivity
  have hu : ∀ S ∈ 𝒰, ¬ suppF β ⊆ S ∧ S.card ≤ msharp n p s0 := by
    intro S hS
    obtain ⟨hc, j, hj, hjS⟩ := h𝒰 S hS
    have hj0 : j ∈ suppF β := by unfold Jsamp at hj; exact (Finset.mem_filter.1 hj).1
    exact ⟨fun hsub => hjS (hsub hj0), hc⟩
  have hk : ∀ S ∈ 𝒰, (S \ suppF β).card ≤ j0sel A s0 →
      lr X β ε S (S ∪ suppF β) ≤ Real.exp (rhoN M φ0 n) / (n : ℝ) ^ 2 := by
    intro S hS hJ'
    obtain ⟨hc, j, hj, hjS⟩ := h𝒰 S hS
    exact signal_kappa h hy hG hj hjS hc hJ'
  refine (under_mass_le h hy hG 𝒰 hu hκ0 hk).trans ?_
  have hρ : Real.exp (rhoN M φ0 n) ≤ Real.exp 1 := Real.exp_le_exp.2 h.nc.rho
  have hU0 := ups_nonneg (s0 := s0) (A := A) (X := X) (β := β) h.hg0 0 ε
  have hUj := ups_nonneg (s0 := s0) (A := A) (X := X) (β := β) h.hg0 (j0sel A s0) ε
  unfold underTerm
  set U0 := ups s0 A g0 X β ε 0
  set Uj := ups s0 A g0 X β ε (j0sel A s0)
  have e1 : (2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
      Real.exp (rhoN M φ0 n) * Uj = ((2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 *
        ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * Uj) * Real.exp (rhoN M φ0 n) := by ring
  have e2 : (2 : ℝ) ^ s0 * Real.exp 1 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * Uj =
      ((2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * Uj) * Real.exp 1 := by
    ring
  have e3 : (2 : ℝ) ^ s0 * Real.exp 1 / (n : ℝ) ^ 2 * (1 + Real.exp 1 * U0) =
      2 ^ s0 * (Real.exp 1 / (n : ℝ) ^ 2) * (1 + Real.exp 1 * U0) := by ring
  rw [e1, e2, e3]
  refine add_le_add ?_ (mul_le_mul_of_nonneg_left hρ (mul_nonneg (by positivity) hUj))
  refine mul_le_mul (mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right hρ (by positivity)) (by positivity))
    (add_le_add le_rfl (mul_le_mul_of_nonneg_right hρ hU0))
    (add_nonneg zero_le_one (mul_nonneg (Real.exp_pos _).le hU0)) (by positivity)

/-- Sum over models each missing some `j ∈ J^samp`: `≤ s₀ · underTerm` (one family `𝒰_j` per `j ∈ J^samp`). -/
theorem a_sum_Jsamp (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε)
    (F : Finset (Finset (Fin p)))
    (hF : ∀ S ∈ F, S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S) :
    ∑ S ∈ F, lr X β ε S (suppF β) ≤ s0 * underTerm s0 A g0 X β ε := by
  classical
  have hn3 : 3 ≤ n := by have := h.nc.n16; omega
  have hnc := h.cl.nonconst
  have hf0 : ∀ S, 0 ≤ lr X β ε S (suppF β) := fun S => fd_lr_nonneg hn3 hnc hy S _
  calc ∑ S ∈ F, lr X β ε S (suppF β)
      ≤ ∑ S ∈ F, ∑ j ∈ Jsamp n c φ0 X β, if j ∉ S then lr X β ε S (suppF β) else 0 := by
        refine Finset.sum_le_sum fun S hS => ?_
        obtain ⟨j, hj, hjS⟩ := Finset.not_subset.1 (hF S hS).2
        have := Finset.single_le_sum (f := fun j => if j ∉ S then lr X β ε S (suppF β) else 0)
          (fun i _ => by
            show 0 ≤ (if i ∉ S then lr X β ε S (suppF β) else 0)
            split_ifs <;> first | exact hf0 S | exact le_rfl) hj
        calc lr X β ε S (suppF β) = if j ∉ S then lr X β ε S (suppF β) else 0 := (if_pos hjS).symm
          _ ≤ _ := this
    _ = ∑ j ∈ Jsamp n c φ0 X β, ∑ S ∈ F.filter (fun S => j ∉ S), lr X β ε S (suppF β) := by
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun j _ => (Finset.sum_filter _ _).symm
    _ ≤ ∑ _j ∈ Jsamp n c φ0 X β, underTerm s0 A g0 X β ε := by
        refine Finset.sum_le_sum fun j hj => a_under_le h hy hG _ fun S hS => ?_
        rw [Finset.mem_filter] at hS
        exact ⟨(hF S hS.1).1, j, hj, hS.2⟩
    _ = (Jsamp n c φ0 X β).card * underTerm s0 A g0 X β ε := by
        rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ s0 * underTerm s0 A g0 X β ε := by
        refine mul_le_mul_of_nonneg_right ?_ (a_underTerm_nonneg h.hg0 ε)
        have : (Jsamp n c φ0 X β).card ≤ s0 := by
          rw [← h.cl.card_S0]; unfold Jsamp; exact Finset.card_filter_le _ _
        exact_mod_cast this

/-- Supersets `S ⊋ S₀` with `|S| ≤ m♯`: `Σ ℓ(S)/ℓ(S₀) ≤ e Υ_n` (Lemma C.6(a) at `j₁ = 0`, `ρ_n ≤ 1`). -/
theorem a_superset_le (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε)
    (F : Finset (Finset (Fin p)))
    (hF : ∀ S ∈ F, S.card ≤ msharp n p s0 ∧ S ≠ suppF β ∧ suppF β ⊆ S) :
    ∑ S ∈ F, lr X β ε S (suppF β) ≤ Real.exp 1 * ups s0 A g0 X β ε 0 := by
  classical
  have hn3 : 3 ≤ n := by have := h.nc.n16; omega
  have hnc := h.cl.nonconst
  have hf0 : ∀ S, 0 ≤ lr X β ε S (suppF β) := fun S => fd_lr_nonneg hn3 hnc hy S _
  set S0 := suppF β
  set 𝒥 := (univ \ S0).powerset.filter (fun J => 0 < J.card ∧ J.card ≤ msharp n p s0)
  have hsub : F ⊆ 𝒥.image (fun J => S0 ∪ J) := by
    intro S hS
    obtain ⟨hc, hne, h0⟩ := hF S hS
    refine Finset.mem_image.2 ⟨S \ S0, ?_, Finset.union_sdiff_of_subset h0⟩
    refine Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.sdiff_subset_sdiff
      (Finset.subset_univ _) (Finset.Subset.refl _)), ?_, (Finset.card_le_card Finset.sdiff_subset).trans hc⟩
    refine Finset.card_pos.2 (Finset.sdiff_nonempty.2 fun hS' => hne ?_)
    exact Finset.Subset.antisymm hS' h0
  have hinj : Set.InjOn (fun J => S0 ∪ J) (𝒥 : Set (Finset (Fin p))) := by
    intro J1 h1 J2 h2 he
    have d : ∀ J ∈ 𝒥, Disjoint S0 J := fun J hJ =>
      Finset.disjoint_sdiff.mono_right (Finset.mem_powerset.1 (Finset.mem_filter.1 hJ).1)
    have he' : S0 ∪ J1 = S0 ∪ J2 := he
    have h' : (S0 ∪ J1) \ S0 = (S0 ∪ J2) \ S0 := by rw [he']
    rwa [Finset.union_sdiff_cancel_left (d J1 h1), Finset.union_sdiff_cancel_left (d J2 h2)] at h'
  calc ∑ S ∈ F, lr X β ε S S0
      ≤ ∑ S ∈ 𝒥.image (fun J => S0 ∪ J), lr X β ε S S0 :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub fun S _ _ => hf0 S
    _ = ∑ J ∈ 𝒥, lr X β ε (S0 ∪ J) S0 := Finset.sum_image hinj
    _ ≤ Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε 0 := superset_sum_le h hy hG 0
    _ ≤ Real.exp 1 * ups s0 A g0 X β ε 0 :=
        mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 h.nc.rho) (ups_nonneg h.hg0 0 ε)

open Classical in
/-- **Pointwise bound for `Z^(iv)`**: `Z^(iv) ≤ π(|S| > m♯) + 1_{𝒢ᶜ} + s₀·underTerm`. -/
theorem Ziv_pointwise (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) :
    Ziv n c φ0 X β ε ≤
      postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
        (if Good s0 A X β ε then 0 else 1) + s0 * underTerm s0 A g0 X β ε := by
  have hn3 : 3 ≤ n := by have := h.nc.n16; omega
  have hnc := h.cl.nonconst
  have hS0Ω : suppF β ∈ Omega (DX X) := S0_mem_Omega hnc (h.cl.card_S0 ▸ h.cl.S0_le_K)
  have hZ : Ziv n c φ0 X β ε = postProb (noiseData X β ε) fun S _ _ => ¬ Jsamp n c φ0 X β ⊆ S := by
    unfold Ziv; rw [if_neg hy]
  rw [hZ]
  have hT0 : 0 ≤ (s0 : ℝ) * underTerm s0 A g0 X β ε :=
    mul_nonneg (Nat.cast_nonneg _) (a_underTerm_nonneg h.hg0 ε)
  have hP0 : 0 ≤ postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) :=
    ENNReal.toReal_nonneg
  by_cases hG : Good s0 A X β ε
  · rw [if_pos hG, add_zero]
    have h1 : postProb (noiseData X β ε) (fun S _ _ => ¬ Jsamp n c φ0 X β ⊆ S) ≤
        postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card ∨
          (S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S)) :=
      postProb_mono hn3 X β ε hy (fun S => ¬ Jsamp n c φ0 X β ⊆ S)
        (fun S => msharp n p s0 < S.card ∨ (S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S))
        fun S _ hS => by
          by_cases hc : msharp n p s0 < S.card
          · exact Or.inl hc
          · exact Or.inr ⟨le_of_not_gt hc, hS⟩
    have h2 : postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card ∨
          (S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S)) ≤
        postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
          postProb (noiseData X β ε) (fun S _ _ => S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S) :=
      postProb_union_le hn3 X β ε hy (fun S => msharp n p s0 < S.card)
        (fun S => S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S)
    have h3 := postProb_le_sum_lr hn3 hnc β ε hy hS0Ω
      (fun S => S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S)
    have h4 := a_sum_Jsamp h hy hG
      ((Omega (DX X)).filter (fun S => S.card ≤ msharp n p s0 ∧ ¬ Jsamp n c φ0 X β ⊆ S))
      fun S hS => (Finset.mem_filter.1 hS).2
    linarith
  · rw [if_neg hG]
    have := postProb_le_one' (noiseData X β ε) (fun S _ _ => ¬ Jsamp n c φ0 X β ⊆ S)
    linarith

open Classical in
/-- **Pointwise bound for `Z^(i)` under BM(c)**: `Z^(i) ≤ π(|S| > m♯) + 1_{𝒢ᶜ} + eΥ_n + underTerm`. -/
theorem Zi_pointwise (h : FDHyp s0 A M φ0 g0 c n p X β) (hBM : BM n c φ0 X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) :
    Zi X β ε ≤
      postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
        (if Good s0 A X β ε then 0 else 1) + Real.exp 1 * ups s0 A g0 X β ε 0 +
        underTerm s0 A g0 X β ε := by
  have hn3 : 3 ≤ n := by have := h.nc.n16; omega
  have hnc := h.cl.nonconst
  have hS0Ω : suppF β ∈ Omega (DX X) := S0_mem_Omega hnc (h.cl.card_S0 ▸ h.cl.S0_le_K)
  have hT0 := a_underTerm_nonneg (s0 := s0) (A := A) (X := X) (β := β) h.hg0 ε
  have hU0 : 0 ≤ Real.exp 1 * ups s0 A g0 X β ε 0 :=
    mul_nonneg (Real.exp_pos 1).le (ups_nonneg h.hg0 0 ε)
  have hP0 : 0 ≤ postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) :=
    ENNReal.toReal_nonneg
  have hZ : Zi X β ε = postProb (noiseData X β ε) fun S _ _ => S ≠ suppF β := by
    unfold Zi; rw [if_neg hy]; exact one_sub_postModel hn3 X β ε hy _
  rw [hZ]
  by_cases hG : Good s0 A X β ε
  · rw [if_pos hG, add_zero]
    have h1 : postProb (noiseData X β ε) (fun S _ _ => S ≠ suppF β) ≤
        postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card ∨
          (S.card ≤ msharp n p s0 ∧ S ≠ suppF β)) :=
      postProb_mono hn3 X β ε hy (fun S => S ≠ suppF β)
        (fun S => msharp n p s0 < S.card ∨ (S.card ≤ msharp n p s0 ∧ S ≠ suppF β))
        fun S _ hS => by
          by_cases hc : msharp n p s0 < S.card
          · exact Or.inl hc
          · exact Or.inr ⟨le_of_not_gt hc, hS⟩
    have h2 : postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card ∨
          (S.card ≤ msharp n p s0 ∧ S ≠ suppF β)) ≤
        postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card) +
          postProb (noiseData X β ε) (fun S _ _ => S.card ≤ msharp n p s0 ∧ S ≠ suppF β) :=
      postProb_union_le hn3 X β ε hy (fun S => msharp n p s0 < S.card)
        (fun S => S.card ≤ msharp n p s0 ∧ S ≠ suppF β)
    have h3 := postProb_le_sum_lr hn3 hnc β ε hy hS0Ω
      (fun S => S.card ≤ msharp n p s0 ∧ S ≠ suppF β)
    set F := (Omega (DX X)).filter (fun S => S.card ≤ msharp n p s0 ∧ S ≠ suppF β)
    have hsplit := (Finset.sum_filter_add_sum_filter_not F (fun S => suppF β ⊆ S)
      (fun S => lr X β ε S (suppF β))).symm
    have h4 := a_superset_le h hy hG (F.filter fun S => suppF β ⊆ S) fun S hS => by
      have h' := Finset.mem_filter.1 hS
      exact ⟨(Finset.mem_filter.1 h'.1).2.1, (Finset.mem_filter.1 h'.1).2.2, h'.2⟩
    have h5 := a_under_le h hy hG (F.filter fun S => ¬ suppF β ⊆ S) fun S hS => by
      have h' := Finset.mem_filter.1 hS
      obtain ⟨j, hj, hjS⟩ := Finset.not_subset.1 h'.2
      refine ⟨(Finset.mem_filter.1 h'.1).2.1, j, ?_, hjS⟩
      unfold Jsamp; exact Finset.mem_filter.2 ⟨hj, hBM j hj⟩
    linarith
  · rw [if_neg hG]
    have := postProb_le_one' (noiseData X β ε) (fun S _ _ => S ≠ suppF β)
    linarith

end TS
end SmcBvs
