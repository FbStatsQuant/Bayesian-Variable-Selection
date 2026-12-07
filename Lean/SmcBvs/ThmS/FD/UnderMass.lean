import SmcBvs.ThmS.FD.SuperExp
import SmcBvs.ThmS.FD.Under

/-!
# Theorem FD: Lemma C.9 (assembling the underfitting mass) (W1 skeleton; proofs W10)

`THM2.md` Lemma C.9. `κ_n(𝒰)` is passed as any `κ ≥ 0` bounding `ℓ(S)/ℓ(S′)` on the members with `|J′(S)| ≤ j₀`.
Route: `ℓ(S)/ℓ(S₀) = (ℓ(S)/ℓ(S′))(ℓ(S′)/ℓ(S₀))`; `S ↦ (J′(S), S ∩ S₀)` is injective with `S ∩ S₀ ⊊ S₀`
(`< 2^{s₀}` underfitting `S` per `S′`); `|J′(S)| ≤ |S| ≤ m♯`; for `|J′| ≤ j₀`: factor `≤ κ`, and `Σ_{S′} ℓ(S′)/ℓ(S₀)`
is `1` (`J′ = ∅`) plus `superset_sum_le` at `j₁ = 0`; for `|J′| > j₀`: `under_ratio_crude'` and `superset_sum_le`
at `j₁ = j₀`. Expectation: `ups_expect` at `j₁ = j₀`, `qN_le_rN`, `(2p)^{s₀} ≤ 2^{s₀}n^{As₀}`, `(n+1)^{s₀/2} ≤ (2n)^{s₀/2}`,
and `(j₀+1)/2 ≥ s₀(A+½) + 1`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-! ## Helpers (W10) -/

/-- `S = (S ∩ S₀) ∪ (S \ S₀)`. -/
theorem u_inter_union_sdiff (S T : Finset (Fin p)) : S ∩ T ∪ S \ T = S := by
  ext x
  simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]
  tauto

/-- A fibre `{S ∈ 𝒰 : S \ S₀ = J}` has at most `2^{s₀}` members (`S ↦ S ∩ S₀` is injective on it). -/
theorem u_fibre_card {S0 : Finset (Fin p)} (hS0 : S0.card = s0) (𝒰 : Finset (Finset (Fin p)))
    (J : Finset (Fin p)) : (𝒰.filter fun S => S \ S0 = J).card ≤ 2 ^ s0 := by
  classical
  have hsub : 𝒰.filter (fun S => S \ S0 = J) ⊆ S0.powerset.image (· ∪ J) := by
    intro S hS
    rw [Finset.mem_filter] at hS
    rw [Finset.mem_image]
    refine ⟨S ∩ S0, Finset.mem_powerset.mpr Finset.inter_subset_right, ?_⟩
    rw [← hS.2]
    exact u_inter_union_sdiff S S0
  calc _ ≤ _ := Finset.card_le_card hsub
    _ ≤ S0.powerset.card := Finset.card_image_le
    _ = 2 ^ s0 := by rw [Finset.card_powerset, hS0]

/-! ## Lemma C.9 -/

/-- **Lemma C.9**: on `𝒢_n`, for a collection `𝒰` of underfitting models with `|S| ≤ m♯` and `κ ≥ 0` bounding
`ℓ(S)/ℓ(S′)` on its members with `|J′(S)| ≤ j₀`,
`Σ_{S∈𝒰} ℓ(S)/ℓ(S₀) ≤ 2^{s₀}κ(1 + e^{ρ_n}Υ_n) + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2} e^{ρ_n} Υ_n^{>j₀}`. -/
theorem under_mass_le (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε)
    (𝒰 : Finset (Finset (Fin p))) (h𝒰 : ∀ S ∈ 𝒰, ¬ suppF β ⊆ S ∧ S.card ≤ msharp n p s0)
    {κ : ℝ} (hκ0 : 0 ≤ κ)
    (hκ : ∀ S ∈ 𝒰, (S \ suppF β).card ≤ j0sel A s0 → lr X β ε S (S ∪ suppF β) ≤ κ) :
    ∑ S ∈ 𝒰, lr X β ε S (suppF β) ≤
      (2 : ℝ) ^ s0 * κ * (1 + Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε 0) +
        (2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε (j0sel A s0) := by
  classical
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hnc := h.cl.nonconst
  have hC0 : 0 ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by positivity
  have ha0 : ∀ J : Finset (Fin p), 0 ≤ lr X β ε (suppF β ∪ J) (suppF β) :=
    fun J => fd_lr_nonneg hn3 hnc hy _ _
  set 𝒥 := (univ \ suppF β).powerset.filter (fun J => J.card ≤ msharp n p s0) with h𝒥
  have hmaps : ∀ S ∈ 𝒰, S \ suppF β ∈ 𝒥 := by
    intro S hS
    rw [h𝒥, Finset.mem_filter, Finset.mem_powerset]
    exact ⟨Finset.sdiff_subset_sdiff (Finset.subset_univ _) le_rfl,
      (Finset.card_le_card Finset.sdiff_subset).trans (h𝒰 S hS).2⟩
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  -- one fibre
  have hfib : ∀ J ∈ 𝒥, ∑ S ∈ 𝒰 with S \ suppF β = J, lr X β ε S (suppF β) ≤
      2 ^ s0 * (if J.card ≤ j0sel A s0 then κ * lr X β ε (suppF β ∪ J) (suppF β)
        else (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * lr X β ε (suppF β ∪ J) (suppF β)) := by
    intro J _
    have hterm : ∀ S ∈ 𝒰.filter (fun S => S \ suppF β = J), lr X β ε S (suppF β) ≤
        (if J.card ≤ j0sel A s0 then κ * lr X β ε (suppF β ∪ J) (suppF β)
          else (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
            lr X β ε (suppF β ∪ J) (suppF β)) := by
      intro S hS
      rw [Finset.mem_filter] at hS
      obtain ⟨hS𝒰, hSJ⟩ := hS
      have hS' : S ∪ suppF β = suppF β ∪ J := by
        rw [← hSJ, Finset.union_sdiff_self_eq_union, Finset.union_comm]
      have e : lr X β ε (S ∪ suppF β) (suppF β) = lr X β ε (suppF β ∪ J) (suppF β) := by rw [hS']
      rw [fd_lr_mul hn3 hnc hy S (S ∪ suppF β) (suppF β), e]
      split_ifs with hj
      · exact mul_le_mul_of_nonneg_right (hκ S hS𝒰 (hSJ ▸ hj)) (ha0 J)
      · exact mul_le_mul_of_nonneg_right (under_ratio_crude' hn3 hnc h.cl.card_S0 hy S) (ha0 J)
    have hnn : 0 ≤ (if J.card ≤ j0sel A s0 then κ * lr X β ε (suppF β ∪ J) (suppF β)
        else (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * lr X β ε (suppF β ∪ J) (suppF β)) := by
      split_ifs
      · exact mul_nonneg hκ0 (ha0 J)
      · exact mul_nonneg hC0 (ha0 J)
    calc _ ≤ (𝒰.filter fun S => S \ suppF β = J).card •
          (if J.card ≤ j0sel A s0 then κ * lr X β ε (suppF β ∪ J) (suppF β)
            else (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
              lr X β ε (suppF β ∪ J) (suppF β)) := Finset.sum_le_card_nsmul _ _ _ hterm
      _ ≤ _ := by
        rw [nsmul_eq_mul]
        refine mul_le_mul_of_nonneg_right ?_ hnn
        exact_mod_cast u_fibre_card h.cl.card_S0 𝒰 J
  -- the two superset sums
  have hsum1 : ∑ J ∈ 𝒥.filter (fun J => J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β) ≤
      1 + Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε 0 := by
    refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      fun J _ _ => ha0 J) ?_
    rw [← Finset.sum_filter_add_sum_filter_not 𝒥 (fun J => J.card = 0)]
    have hz : ∑ J ∈ 𝒥.filter (fun J => J.card = 0), lr X β ε (suppF β ∪ J) (suppF β) ≤ 1 := by
      have hsub : 𝒥.filter (fun J => J.card = 0) ⊆ {∅} := by
        intro J hJ
        rw [Finset.mem_filter, Finset.card_eq_zero] at hJ
        rw [Finset.mem_singleton]; exact hJ.2
      refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg hsub fun J _ _ => ha0 J) ?_
      rw [Finset.sum_singleton, Finset.union_empty, fd_lr_self hn3 hnc hy]
    have hpos : 𝒥.filter (fun J => ¬ J.card = 0) =
        (univ \ suppF β).powerset.filter (fun J => 0 < J.card ∧ J.card ≤ msharp n p s0) := by
      rw [h𝒥, Finset.filter_filter]
      exact Finset.filter_congr fun J _ => ⟨fun hh => ⟨by omega, hh.1⟩, fun hh => ⟨hh.2, by omega⟩⟩
    rw [hpos]
    linarith [superset_sum_le h hy hG 0]
  have hsum2 : ∑ J ∈ 𝒥.filter (fun J => ¬ J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β) ≤
      Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε (j0sel A s0) := by
    have hbig : 𝒥.filter (fun J => ¬ J.card ≤ j0sel A s0) =
        (univ \ suppF β).powerset.filter (fun J => j0sel A s0 < J.card ∧ J.card ≤ msharp n p s0) := by
      rw [h𝒥, Finset.filter_filter]
      exact Finset.filter_congr fun J _ => ⟨fun hh => ⟨by omega, hh.1⟩, fun hh => ⟨hh.2, by omega⟩⟩
    rw [hbig]
    exact superset_sum_le h hy hG (j0sel A s0)
  calc _ ≤ ∑ J ∈ 𝒥, 2 ^ s0 * (if J.card ≤ j0sel A s0 then κ * lr X β ε (suppF β ∪ J) (suppF β)
        else (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * lr X β ε (suppF β ∪ J) (suppF β)) :=
        Finset.sum_le_sum hfib
    _ = 2 ^ s0 * (κ * ∑ J ∈ 𝒥.filter (fun J => J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β) +
        (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          ∑ J ∈ 𝒥.filter (fun J => ¬ J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β)) := by
        rw [← Finset.mul_sum, Finset.sum_ite, ← Finset.mul_sum, ← Finset.mul_sum]
    _ ≤ 2 ^ s0 * (κ * (1 + Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε 0) +
        (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          (Real.exp (rhoN M φ0 n) * ups s0 A g0 X β ε (j0sel A s0))) :=
        mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_left hsum1 hκ0)
          (mul_le_mul_of_nonneg_left hsum2 hC0)) (by positivity)
    _ = _ := by ring

/-- `(2p)^{s₀}(n+1)^{s₀/2} ≤ 2^{3s₀/2} n^{As₀ + s₀/2}` for `p ≤ n^A`. -/
theorem u_C_le (h : FDHyp s0 A M φ0 g0 c n p X β) :
    (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤
      (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) := by
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast h.nc.n16
  have hn0 : (0 : ℝ) < n := by linarith
  have h1 : (2 * (p : ℝ)) ^ s0 ≤ (2 : ℝ) ^ (s0 : ℝ) * (n : ℝ) ^ (A * s0) := by
    rw [Real.rpow_natCast, Real.rpow_mul_natCast hn0.le, ← mul_pow]
    exact pow_le_pow_left₀ (by positivity) (by linarith [h.hpA]) s0
  have h2 : ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤ (2 : ℝ) ^ ((s0 : ℝ) / 2) * (n : ℝ) ^ ((s0 : ℝ) / 2) := by
    rw [← Real.mul_rpow (by norm_num) hn0.le]
    exact Real.rpow_le_rpow (by positivity) (by linarith) (by positivity)
  have e2 : (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) = (2 : ℝ) ^ (s0 : ℝ) * (2 : ℝ) ^ ((s0 : ℝ) / 2) := by
    rw [← Real.rpow_add (by norm_num)]; congr 1; ring
  have en : (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) = (n : ℝ) ^ (A * s0) * (n : ℝ) ^ ((s0 : ℝ) / 2) :=
    Real.rpow_add hn0 _ _
  rw [e2, en]
  calc (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2)
      ≤ ((2 : ℝ) ^ (s0 : ℝ) * (n : ℝ) ^ (A * s0)) *
          ((2 : ℝ) ^ ((s0 : ℝ) / 2) * (n : ℝ) ^ ((s0 : ℝ) / 2)) :=
        mul_le_mul h1 h2 (by positivity) (by positivity)
    _ = _ := by ring

/-- **Lemma C.9**, expectation of the tail term:
`E_e[(2p)^{s₀}(n+1)^{s₀/2} Υ_n^{>j₀}] ≤ 2K_{s₀,j₀} 2^{3s₀/2} c_q^{j₀+1} (log n)^{(j₀+1)/2} / n`. -/
theorem under_tail_expect (h : FDHyp s0 A M φ0 g0 c n p X β) :
    ∫⁻ ε, ENNReal.ofReal ((2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
        ups s0 A g0 X β ε (j0sel A s0)) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) *
        cqF A g0 ^ (j0sel A s0 + 1) * Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / n) := by
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast h.nc.n16
  have hn0 : (0 : ℝ) < n := by linarith
  have hC0 : 0 ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by positivity
  simp_rw [ENNReal.ofReal_mul hC0]
  rw [lintegral_const_mul _ (ups_measurable (s0 := s0) (A := A) (g0 := g0) (X := X) (β := β)
    (j0sel A s0)).ennreal_ofReal]
  refine (mul_le_mul_of_nonneg_left (ups_expect h (j0sel A s0)) zero_le).trans ?_
  rw [← ENNReal.ofReal_mul hC0]
  apply ENNReal.ofReal_le_ofReal
  -- the real inequality
  set m : ℕ := j0sel A s0 + 1 with hm
  have hlog0 : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hK : 0 ≤ 2 * KS s0 (j0sel A s0) := mul_nonneg (by norm_num) (KS_nonneg _ _)
  have hcq : 0 ≤ cqF A g0 := Real.sqrt_nonneg _
  have hq0 : 0 ≤ qN s0 A g0 n := Real.sqrt_nonneg _
  have hq := qN_le_rN h.hA h.hg0 h.nc
  have hmR : ((m : ℕ) : ℝ) = (j0sel A s0 : ℝ) + 1 := by rw [hm, Nat.cast_add, Nat.cast_one]
  -- `q^m ≤ c_q^m (log n)^{m/2} / n^{m/2}`
  have hrN : rN n ^ m = Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2) := by
    unfold rN
    rw [← fd_sq_rpow_half (Real.sqrt_nonneg _) m, Real.sq_sqrt (div_nonneg hlog0 hn0.le),
      Real.div_rpow hlog0 hn0.le, hmR]
  have hqb : qN s0 A g0 n ^ m ≤ cqF A g0 ^ m *
      (Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2)) := by
    rw [← hrN, ← mul_pow]
    exact pow_le_pow_left₀ hq0 hq m
  -- `n^{As₀ + s₀/2} / n^{m/2} ≤ 1/n`
  have hexp : A * s0 + (s0 : ℝ) / 2 + 1 ≤ ((j0sel A s0 : ℝ) + 1) / 2 := by
    have hc := Nat.le_ceil ((2 * A + 1) * (s0 : ℝ))
    have : (j0sel A s0 : ℝ) = (⌈(2 * A + 1) * (s0 : ℝ)⌉₊ : ℝ) + 1 := by
      unfold j0sel; rw [Nat.cast_add, Nat.cast_one]
    rw [this]
    linarith
  have hnb : (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2) ≤ 1 / n := by
    rw [div_le_div_iff₀ (Real.rpow_pos_of_pos hn0 _) hn0, one_mul, ← Real.rpow_add_one hn0.ne']
    exact Real.rpow_le_rpow_of_exponent_le (by linarith) hexp
  have hCb := u_C_le h
  calc (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
        (2 * KS s0 (j0sel A s0) * qN s0 A g0 n ^ m)
      ≤ ((2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * (n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2)) *
        (2 * KS s0 (j0sel A s0) * (cqF A g0 ^ m *
          (Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2)))) :=
        mul_le_mul hCb (mul_le_mul_of_nonneg_left hqb hK) (mul_nonneg hK (pow_nonneg hq0 _))
          (by positivity)
    _ = 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cqF A g0 ^ m *
          Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) *
          ((n : ℝ) ^ (A * s0 + (s0 : ℝ) / 2) / (n : ℝ) ^ (((j0sel A s0 : ℝ) + 1) / 2)) := by ring
    _ ≤ 2 * KS s0 (j0sel A s0) * (2 : ℝ) ^ (3 * (s0 : ℝ) / 2) * cqF A g0 ^ m *
          Real.log n ^ (((j0sel A s0 : ℝ) + 1) / 2) * (1 / n) :=
        mul_le_mul_of_nonneg_left hnb (mul_nonneg (mul_nonneg (mul_nonneg hK (by positivity))
          (pow_nonneg hcq _)) (Real.rpow_nonneg hlog0 _))
    _ = _ := by ring

end TS
end SmcBvs
