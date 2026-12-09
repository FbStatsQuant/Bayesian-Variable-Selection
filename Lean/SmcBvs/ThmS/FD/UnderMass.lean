import SmcBvs.ThmS.FD.SuperExp
import SmcBvs.ThmS.FD.Under

/-!
# Theorem FD: the underfitting mass on `H` (proof of Proposition `A2:FD`, "Underfitting")

`A2_thm2.tex` Part C, proof of `A2:FD`, paragraph *Underfitting*, for a family `𝒰` of models `S` with `S ⊉ J°` whose
completion `D(S) = S ∪ S₀` fits the window (`|D(S)| ≤ q`). Write `ℓ(S)/ℓ(S₀) = (ℓ(S)/ℓ(D))·(ℓ(D)/ℓ(S₀))` with
`D = S₀ ∪ J'(S)` (`fd_lr_mul`). A completion arises from at most `2^{s₀}` models (`u_fibre_card`: `S ↦ S ∩ S₀`). If
`|J'(S)| ≤ j₀` the first factor is `≤ e^{2h̄} n^{−2}` on `H` (`sagainst`) and the second factors of the distinct
completions add up to `≤ 1 + e^{h̄} ups(0)` (the `1` for `J' = ∅`; `superset_sum_le` at `a = 0`). If `|J'(S)| > j₀`
the first factor is `≤ (2p)^{s₀}(n+1)^{s₀/2}` (`A0r:comp`(a), `u_ratio_crude`) and the second factors add up to
`≤ e^{h̄} ups(j₀)` (`superset_sum_le` at `a = j₀`). On `H` (`under_mass_le`):
`Σ_{S∈𝒰} ℓ(S)/ℓ(S₀) ≤ 2^{s₀} e^{2h̄} n^{−2} (1 + e^{h̄} ups(0)) + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2} e^{h̄} ups(j₀)`.
(The paper's `Ξ_{>a} ≤ e^{h̄} ups(a)` on `H`; the `e^{h̄}` is written out.)
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-! ## Helpers -/

/-- `S = (S ∩ S₀) ∪ (S \ S₀)`. -/
theorem u_inter_union_sdiff (S T : Finset (Fin p)) : S ∩ T ∪ S \ T = S := by
  ext x
  simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]
  tauto

/-- A fibre `{S ∈ 𝒰 : S \ S₀ = J}` has at most `2^{s₀}` members (`S ↦ S ∩ S₀` is injective on it). -/
theorem u_fibre_card {s0 : ℕ} {S0 : Finset (Fin p)} (hS0 : S0.card = s0) (𝒰 : Finset (Finset (Fin p)))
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

/-- `A0r:comp`(a), uniform form: `ℓ(S)/ℓ(S ∪ S₀) ≤ (2p)^{s₀}(n+1)^{s₀/2}` when `|S₀| = s₀`, `p ≥ 1`, for every data
set with a non-constant response (`Frame.comp_a`, `|S₀ \ S| ≤ s₀`). -/
theorem u_ratio_crude {s0 : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (hn : 3 ≤ n) (hp : 1 ≤ p)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hS0 : (suppF β).card = s0) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) :
    lr X β ε S (S ∪ suppF β) ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by
  have h1 : lr X β ε S (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) :=
    Frame.comp_a hn hnc β ε hy S
  refine h1.trans ?_
  have hj : (suppF β \ S).card ≤ s0 := hS0 ▸ Finset.card_le_card Finset.sdiff_subset
  have hp1 : (1 : ℝ) ≤ 2 * p := by
    have : (1 : ℝ) ≤ p := by exact_mod_cast hp
    linarith
  refine mul_le_mul (pow_le_pow_right₀ hp1 hj) ?_ (Real.rpow_nonneg (by positivity) _)
    (pow_nonneg (by linarith) _)
  exact Real.rpow_le_rpow_of_exponent_le (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
    (div_le_div_of_nonneg_right (by exact_mod_cast hj) (by norm_num))

/-! ## The underfitting mass -/

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

/-- **Underfitting mass on `H`** (proof of `A2:FD`): for a family `𝒰` of models with `S ⊉ J°` and
`|S ∪ S₀| ≤ q`, on `H`,
`Σ_{S∈𝒰} ℓ(S)/ℓ(S₀) ≤ 2^{s₀}(e^{2h̄}/n²)(1 + e^{h̄} ups(0)) + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2} e^{h̄} ups(j₀)`. -/
theorem under_mass_le (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    (𝒰 : Finset (Finset (Fin p))) (h𝒰 : ∀ S ∈ 𝒰, ¬ Jc ⊆ S ∧ (S ∪ suppF β).card ≤ q) :
    ∑ S ∈ 𝒰, lr X β ε S (suppF β) ≤
      (2 : ℝ) ^ s0 * (Real.exp (2 * hBar M g0) / (n : ℝ) ^ 2) *
          (1 + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0) +
        (2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          (Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε (j0sel A s0)) := by
  classical
  have hn3 : 3 ≤ n := by have := h.nc.n5; omega
  have hp1 : 1 ≤ p := by have := h.hp; omega
  have hnc := h.cl.nonconst
  have hy : ¬ IsConstVec (yraw (noiseData X β ε)) := (onGood_b h hG).1
  set κ : ℝ := Real.exp (2 * hBar M g0) / (n : ℝ) ^ 2 with hκdef
  have hκ0 : 0 ≤ κ := by rw [hκdef]; positivity
  have hC0 : 0 ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by positivity
  have ha0 : ∀ J : Finset (Fin p), 0 ≤ lr X β ε (suppF β ∪ J) (suppF β) :=
    fun J => fd_lr_nonneg hn3 hnc hy _ _
  set 𝒥 := (univ \ suppF β).powerset.filter (fun J => s0 + J.card ≤ q) with h𝒥
  have hmaps : ∀ S ∈ 𝒰, S \ suppF β ∈ 𝒥 := by
    intro S hS
    rw [h𝒥, Finset.mem_filter, Finset.mem_powerset]
    refine ⟨Finset.sdiff_subset_sdiff (Finset.subset_univ _) le_rfl, ?_⟩
    have e : S \ suppF β ∪ suppF β = S ∪ suppF β := Finset.sdiff_union_self_eq_union
    have hc := Finset.card_union_of_disjoint (Finset.sdiff_disjoint : Disjoint (S \ suppF β) (suppF β))
    rw [e, h.cl.card_S0] at hc
    have := (h𝒰 S hS).2
    omega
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
      · have hk : lr X β ε S (S ∪ suppF β) ≤ κ :=
          le_of_le_of_eq (sagainst h hG (h𝒰 S hS𝒰).1 (hSJ ▸ hj) (h𝒰 S hS𝒰).2) hκdef.symm
        exact mul_le_mul_of_nonneg_right hk (ha0 J)
      · exact mul_le_mul_of_nonneg_right (u_ratio_crude hn3 hp1 hnc h.cl.card_S0 hy S) (ha0 J)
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
      1 + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0 := by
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
        (univ \ suppF β).powerset.filter (fun J => 0 < J.card ∧ s0 + J.card ≤ q) := by
      rw [h𝒥, Finset.filter_filter]
      exact Finset.filter_congr fun J _ => ⟨fun hh => ⟨by omega, hh.1⟩, fun hh => ⟨hh.2, by omega⟩⟩
    rw [hpos]
    linarith [superset_sum_le h hG 0]
  have hsum2 : ∑ J ∈ 𝒥.filter (fun J => ¬ J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β) ≤
      Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε (j0sel A s0) := by
    have hbig : 𝒥.filter (fun J => ¬ J.card ≤ j0sel A s0) =
        (univ \ suppF β).powerset.filter (fun J => j0sel A s0 < J.card ∧ s0 + J.card ≤ q) := by
      rw [h𝒥, Finset.filter_filter]
      exact Finset.filter_congr fun J _ => ⟨fun hh => ⟨by omega, hh.1⟩, fun hh => ⟨hh.2, by omega⟩⟩
    rw [hbig]
    exact superset_sum_le h hG (j0sel A s0)
  calc _ ≤ ∑ J ∈ 𝒥, 2 ^ s0 * (if J.card ≤ j0sel A s0 then κ * lr X β ε (suppF β ∪ J) (suppF β)
        else (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) * lr X β ε (suppF β ∪ J) (suppF β)) :=
        Finset.sum_le_sum hfib
    _ = 2 ^ s0 * (κ * ∑ J ∈ 𝒥.filter (fun J => J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β) +
        (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          ∑ J ∈ 𝒥.filter (fun J => ¬ J.card ≤ j0sel A s0), lr X β ε (suppF β ∪ J) (suppF β)) := by
        rw [← Finset.mul_sum, Finset.sum_ite, ← Finset.mul_sum, ← Finset.mul_sum]
    _ ≤ 2 ^ s0 * (κ * (1 + Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε 0) +
        (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) *
          (Real.exp (hBar M g0) * ups s0 A g0 Cw X β q ε (j0sel A s0))) :=
        mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_left hsum1 hκ0)
          (mul_le_mul_of_nonneg_left hsum2 hC0)) (by positivity)
    _ = _ := by ring

end TS
end SmcBvs
