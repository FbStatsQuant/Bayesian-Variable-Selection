import SmcBvs.ThmM.Statement
import SmcBvs.ThmM.PopM0
import SmcBvs.ThmM.ScoreF1
import SmcBvs.ThmM.LimitsF2
import SmcBvs.ThmM.PostP
import SmcBvs.ThmS.Summaries

/-!
# Theorem 3 (`thm:mis`), Part (i): posterior Hellinger consistency, given Part (ii)

Source: `Manuscript/jrssb_draft/appendix/A3_thm3.tex`, §`A3:sec-i` ("Proof of (i)", l.355–426).

* `gram_quad_of_univ`: `g ≤ λ_min(G_𝒞)` gives `G_S ⪰ g I` for every `S ⊆ 𝒞` (zero padding; the `g`-version of
  `gram_rayleigh`), the design condition of `postProb_slice_hellinger_le`.
* `postProb_hellinger_le_split`: eq. `A3:split` (l.357) for a regular data set:
  `Π{d_H > ε | Dₙ} ≤ Π(S ⊉ S₀ | Dₙ) + Σ_{S ⊇ S₀} Π{S, d_H > ε | Dₙ}`, written with `1 - Π(S ⊇ S₀ | Dₙ)`.
* The constants of Steps 1–3: `LcC Q = tr Σ` (`E_x((x-m)ᵀu)² ≤ tr Σ ‖u‖²`, the role of `λ_max(Σ)`),
  `dmC Q = min_j Σ_jj / 2` (`d̂_j² ≥ dmC` for `n ≥ N₀`), `gN Q n = (n-1) λ_min(R)/2` (`λ_min(G_𝒞) ≥ gN` for `n ≥ N₀`),
  all from Lemma `A3:F2`(a).
* Step 2: `tendsto_condMeanV` (`E[v|S] → σ_𝒞²`), `tendsto_condVarV` (`Var[v|S] → 0`).
  Step 1: `tendsto_eN` (`e_n → 0`), `tendsto_kappaN` (`κ_n → tr Σ`).
  Step 3: `tendsto_betaBar_S` (eq. l.404 with `E_n = D̂_S²/((n+1)(n-1)) → 0`, Lemma `A3:F2`(c), `A3:M0`(c)),
  `tendsto_meanErr` (Mean), `tendsto_spread` (Spread).
* Step 4: `tendsto_hellMeanBound_zero` (eq. `A3:hellmean`), `tendsto_postProb_slice_hellinger_zero`
  (Markov on each slice `S ⊇ S₀`), and `thm_mis_partI_of_partII` (assembly with eq. `A3:split`; the event `Ω₀` is
  fixed before `ε`, and Part (ii) enters as the explicit hypothesis `hPartII`).

All hypotheses are explicit binders; no `variable` blocks, no instance binders other than `[MeasurableSpace Ω]`.

Deviations (constants only, same roles as in the paper): `λ_max(Σ)` is replaced by `tr Σ ≥ λ_max(Σ)` and
`min_j Σ_jj / 4` (paper, Spread) by `min_j Σ_jj / 2` (Lemma `A3:F2`(a) gives `d̂_j² ≥ Σ_jj/2`).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Filter Matrix

namespace SmcBvs.ThmM

/-! ## 1. The design condition `G_S ⪰ g I` from `g ≤ λ_min(G_𝒞)` -/

/-- `g ≤ λ_min(G_𝒞)` gives `g ‖u‖² ≤ uᵀ G_S u` for every `S ⊆ 𝒞` (`S = ∅` included), by zero padding. -/
theorem gram_quad_of_univ {n k : ℕ} (D : Data n k) (hk : 1 ≤ k) {g : ℝ}
    (hgl : g ≤ lambdaMin (gram D Finset.univ)) (S : Finset (Fin k)) (u : S → ℝ) :
    g * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D S *ᵥ u := by
  have : Nonempty (↥(Finset.univ : Finset (Fin k))) :=
    ⟨⟨⟨0, by omega⟩, Finset.mem_univ _⟩⟩
  have hHerm : (gram D Finset.univ).IsHermitian := by
    rw [gram_eq_Aof]
    exact isHermitian_gram _
  have hU := (le_lambdaMin_iff hHerm g).mp hgl
  have e := inclSub_injective (Finset.subset_univ S)
  have h := hU (padVec (inclSub (Finset.subset_univ S)) u)
  rw [pad_dot e, gram_eq_Aof, quad_G, pad_mulVec e] at h
  have hsub : (Aof D Finset.univ).submatrix id (inclSub (Finset.subset_univ S)) = Aof D S := rfl
  rw [hsub] at h
  rw [gram_eq_Aof, quad_G]
  exact h

/-! ## 2. Eq. `A3:split` -/

lemma postProb_nonneg {n k : ℕ} (D : Data n k) (E : DrawEvent k) : 0 ≤ postProb D E :=
  ENNReal.toReal_nonneg

lemma postNum_le_postNum_univ {n k : ℕ} (D : Data n k) (E : DrawEvent k) :
    postNum D E ≤ postNum D (fun _ _ _ => True) := by
  unfold postNum
  refine Finset.sum_le_sum fun S _ => ?_
  refine lintegral_mono fun v => lintegral_mono fun θ => ?_
  by_cases h : E S θ v <;> simp [h]

/-- Division of a numerator bound by the normalising constant. -/
lemma postProb_le_add_sum {n k : ℕ} (D : Data n k) (hn : 1 ≤ n) (E A : DrawEvent k) {ι : Type*}
    (s : Finset ι) (B : ι → DrawEvent k)
    (h : postNum D E ≤ postNum D A + ∑ i ∈ s, postNum D (B i)) :
    postProb D E ≤ postProb D A + ∑ i ∈ s, postProb D (B i) := by
  obtain ⟨hTpos, hTlt⟩ := postNum_univ_pos_lt_top hn D
  have hfin : ∀ E' : DrawEvent k, postNum D E' ≠ ∞ := fun E' =>
    ne_top_of_le_ne_top hTlt.ne (postNum_le_postNum_univ D E')
  have hdf : ∀ E' : DrawEvent k, postNum D E' / postNum D (fun _ _ _ => True) ≠ ∞ := fun E' =>
    ENNReal.div_ne_top (hfin E') hTpos.ne'
  have hsum : ∑ i ∈ s, postProb D (B i)
      = (∑ i ∈ s, postNum D (B i) / postNum D (fun _ _ _ => True)).toReal := by
    unfold postProb
    exact (ENNReal.toReal_sum fun i _ => hdf (B i)).symm
  have hrhs : postProb D A + ∑ i ∈ s, postProb D (B i)
      = ((postNum D A + ∑ i ∈ s, postNum D (B i)) / postNum D (fun _ _ _ => True)).toReal := by
    rw [hsum, ENNReal.add_div, ENNReal.sum_div,
      ENNReal.toReal_add (hdf A) (ENNReal.sum_ne_top.mpr fun i _ => hdf (B i))]
    rfl
  rw [hrhs]
  unfold postProb
  exact ENNReal.toReal_mono (ENNReal.div_ne_top (ENNReal.add_ne_top.mpr
    ⟨hfin A, ENNReal.sum_ne_top.mpr fun i _ => hfin (B i)⟩) hTpos.ne') (ENNReal.div_le_div_right h _)

/-- **Eq. `A3:split`** (l.357): for a regular data set (so `Ω = 2^{[k]}`),
`Π{d_H > ε | Dₙ} ≤ Π(S ⊉ S₀ | Dₙ) + Σ_{S ⊇ S₀} Π{S, d_H > ε | Dₙ}`, with
`Π(S ⊉ S₀ | Dₙ) ≤ 1 - Π(S ⊇ S₀ | Dₙ)`. -/
theorem postProb_hellinger_le_split {n k : ℕ} (D : Data n k) (hreg : IsRegular D)
    (Q : Measure ((Fin k → ℝ) × ℝ)) {ε : ℝ} :
    postProb D (fun S θ v => ε < dH_mis Q D S θ v)
      ≤ (1 - postProb D (fun S _ _ => S0C Q ⊆ S))
        + ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S),
            postProb D (fun S' θ v => S' = S ∧ ε < dH_mis Q D S' θ v) := by
  have hn4 : 4 ≤ n := le_trans (le_max_left _ _) hreg.1
  have hn1 : 1 ≤ n := by omega
  have hΩ : Omega D = Finset.univ := by rw [isRegular_Omega hreg, Finset.powerset_univ]
  -- the slice of a model `S`
  have hslice : ∀ S : Finset (Fin k),
      postNum D (fun S' θ v => S' = S ∧ ε < dH_mis Q D S' θ v)
        = SmcBvs.LX.modelMass D S (fun S' θ v => ε < dH_mis Q D S' θ v) := by
    intro S
    rw [SmcBvs.LX.postNum_eq_sum D (fun S' θ v => S' = S ∧ ε < dH_mis Q D S' θ v), hΩ,
      Finset.sum_eq_single_of_mem S (Finset.mem_univ S)]
    · unfold SmcBvs.LX.modelMass
      refine lintegral_congr fun v => lintegral_congr fun θ => ?_
      by_cases h : ε < dH_mis Q D S θ v <;> simp [h]
    · intro S' _ hne
      unfold SmcBvs.LX.modelMass
      simp [hne]
  -- the models `S ⊉ S₀`
  have hnot : ∀ S ∈ Finset.univ.filter (fun S => ¬ S0C Q ⊆ S),
      SmcBvs.LX.modelMass D S (fun S' θ v => ε < dH_mis Q D S' θ v)
        ≤ SmcBvs.LX.modelMass D S (fun S' _ _ => ¬ S0C Q ⊆ S') := by
    intro S hS
    have hS' : ¬ S0C Q ⊆ S := (Finset.mem_filter.mp hS).2
    unfold SmcBvs.LX.modelMass
    refine lintegral_mono fun v => lintegral_mono fun θ => ?_
    by_cases h : ε < dH_mis Q D S θ v <;> simp [h, hS']
  have hnotsum : ∑ S ∈ Finset.univ.filter (fun S => ¬ S0C Q ⊆ S),
      SmcBvs.LX.modelMass D S (fun S' θ v => ε < dH_mis Q D S' θ v)
        ≤ postNum D (fun S _ _ => ¬ S0C Q ⊆ S) := by
    rw [SmcBvs.LX.postNum_eq_sum D (fun S _ _ => ¬ S0C Q ⊆ S), hΩ]
    exact (Finset.sum_le_sum hnot).trans
      (Finset.sum_le_sum_of_subset (Finset.filter_subset _ _))
  have hnum : postNum D (fun S θ v => ε < dH_mis Q D S θ v)
      ≤ postNum D (fun S _ _ => ¬ S0C Q ⊆ S)
        + ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S),
            postNum D (fun S' θ v => S' = S ∧ ε < dH_mis Q D S' θ v) := by
    rw [SmcBvs.LX.postNum_eq_sum D (fun S θ v => ε < dH_mis Q D S θ v), hΩ,
      ← Finset.sum_filter_add_sum_filter_not Finset.univ (fun S => S0C Q ⊆ S),
      add_comm (postNum D (fun S _ _ => ¬ S0C Q ⊆ S))]
    exact add_le_add (le_of_eq (Finset.sum_congr rfl fun S _ => (hslice S).symm)) hnotsum
  have hle : postProb D (fun S θ v => ε < dH_mis Q D S θ v)
      ≤ postProb D (fun S _ _ => ¬ S0C Q ⊆ S)
        + ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S),
            postProb D (fun S' θ v => S' = S ∧ ε < dH_mis Q D S' θ v) :=
    postProb_le_add_sum D hn1 _ _ _ (fun S S' θ v => S' = S ∧ ε < dH_mis Q D S' θ v) hnum
  have hadd : postProb D (fun S _ _ => ¬ S0C Q ⊆ S) + postProb D (fun S _ _ => S0C Q ⊆ S) ≤ 1 :=
    SmcBvs.TS.postProb_model_add_le hn1 D (fun S => ¬ S0C Q ⊆ S) (fun S => S0C Q ⊆ S)
      (fun _ h1 h2 => h1 h2)
  linarith

/-! ## 3. The constants of Steps 1–3 -/

/-- `L_c = tr Σ = Σ_j Σ_jj` (it bounds `λ_max(Σ)`; the role of `λ_max(Σ)` in Step 1). -/
def LcC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := ∑ j : Fin k, popCovX Q j j

/-- `min_j Σ_jj / 2` (a lower bound on `d̂_j²` for `n ≥ N₀`, Lemma `A3:F2`(a)). -/
def dmC {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ := (⨅ j : Fin k, popCovX Q j j) / 2

/-- `g_n = (n - 1) λ_min(R) / 2` (a lower bound on `λ_min(G_𝒞)` for `n ≥ N₀`, Lemma `A3:F2`(a)). -/
def gN {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (n : ℕ) : ℝ :=
  ((n : ℝ) - 1) * lambdaMin (popCorrX Q) / 2

theorem isProb_Px {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopMoments Q) :
    IsProbabilityMeasure (Q.map Prod.fst) :=
  (Measure.isProbabilityMeasure_map_iff measurable_fst.aemeasurable).mpr hQ.prob

theorem memLp_Px {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopMoments Q) (j : Fin k) :
    MemLp (fun x : Fin k → ℝ => x j) 2 (Q.map Prod.fst) :=
  (memLp_map_measure_iff
    (continuous_apply j : Continuous fun x : Fin k → ℝ => x j).aestronglyMeasurable
    measurable_fst.aemeasurable).mpr (hQ.x_memLp j)

theorem integral_Px {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (f : (Fin k → ℝ) → ℝ) (hf : Continuous f) :
    ∫ x, f x ∂(Q.map Prod.fst) = ∫ z, f z.1 ∂Q :=
  integral_map measurable_fst.aemeasurable hf.aestronglyMeasurable

theorem popMeanX_eq_Px {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j : Fin k) :
    popMeanX Q j = ∫ x, x j ∂(Q.map Prod.fst) :=
  (integral_Px Q (fun x => x j) (continuous_apply j)).symm

theorem LcC_nonneg {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopA8 Q) : 0 ≤ LcC Q :=
  Finset.sum_nonneg fun j _ => (popCovX_diag_pos Q hQ j).le

/-- **Step 1, the `λ_max` bound** (with `tr Σ`): `E_x((x - m)ᵀu)² ≤ tr Σ ‖u‖²` (Cauchy–Schwarz, pointwise). -/
theorem Px_quad_le {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopMoments Q) (u : Fin k → ℝ) :
    ∫ x, (∑ j, (x j - popMeanX Q j) * u j) ^ 2 ∂(Q.map Prod.fst) ≤ LcC Q * ∑ j, u j ^ 2 := by
  have := isProb_Px Q hQ
  have hsq : ∀ j, Integrable (fun x : Fin k → ℝ => (x j - popMeanX Q j) ^ 2) (Q.map Prod.fst) :=
    fun j => ((memLp_Px Q hQ j).sub (memLp_const (popMeanX Q j))).integrable_sq
  have hint : Integrable (fun x : Fin k → ℝ => (∑ j, (x j - popMeanX Q j) ^ 2) * ∑ j, u j ^ 2)
      (Q.map Prod.fst) :=
    (integrable_finsetSum _ fun j _ => hsq j).mul_const _
  calc ∫ x, (∑ j, (x j - popMeanX Q j) * u j) ^ 2 ∂(Q.map Prod.fst)
      ≤ ∫ x, (∑ j, (x j - popMeanX Q j) ^ 2) * ∑ j, u j ^ 2 ∂(Q.map Prod.fst) :=
        integral_mono_of_nonneg (Eventually.of_forall fun x => sq_nonneg _) hint
          (Eventually.of_forall fun x => Finset.sum_mul_sq_le_sq_mul_sq _ _ _)
    _ = (∑ j, ∫ x, (x j - popMeanX Q j) ^ 2 ∂(Q.map Prod.fst)) * ∑ j, u j ^ 2 := by
        rw [integral_mul_const, integral_finsetSum _ fun j _ => hsq j]
    _ = LcC Q * ∑ j, u j ^ 2 := by
        congr 1
        unfold LcC
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [integral_Px Q (fun x => (x j - popMeanX Q j) ^ 2) (by fun_prop)]
        simp only [popCovX, Matrix.of_apply, sq]

theorem dmC_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopA8 Q) (hk : 0 < k) : 0 < dmC Q := by
  have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  obtain ⟨j, -, hj⟩ := Finset.exists_min_image Finset.univ (fun j : Fin k => popCovX Q j j)
    Finset.univ_nonempty
  have hle : popCovX Q j j ≤ ⨅ l : Fin k, popCovX Q l l :=
    le_ciInf fun l => hj l (Finset.mem_univ l)
  have hpos := popCovX_diag_pos Q hQ j
  unfold dmC
  linarith

theorem dmC_le {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j : Fin k) : dmC Q ≤ popCovX Q j j / 2 := by
  unfold dmC
  exact div_le_div_of_nonneg_right (Finite.ciInf_le (fun l : Fin k => popCovX Q l l) j) (by norm_num)

theorem gN_pos {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopA8 Q) (hk : 0 < k) {n : ℕ}
    (hn : 2 ≤ n) : 0 < gN Q n := by
  have hR := lambdaMin_popCorrX_pos Q hQ hk
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have h1 : 0 < (n : ℝ) - 1 := by linarith
  unfold gN
  exact div_pos (mul_pos h1 hR) two_pos

/-! ## 4. Steps 1–3: the limits on `Ω₀` -/

theorem tendsto_one_div_sub_one : Tendsto (fun n : ℕ => 1 / ((n : ℝ) - 1)) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop tendsto_sub_one_atTop

/-- **Step 2, mean**: `E[v | S] = B_S/(ν - 1) → τ_y²(1 - ρ_S²) = σ_S² = σ_𝒞²` for `S ⊇ S₀`. -/
theorem tendsto_condMeanV {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) (hS : S0C Q ⊆ S) :
    Tendsto (fun n => condMeanV n (prefixData Z n ω) S) atTop (𝓝 (sigma2C Q)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hτ := popVarY_pos Q hQ
  have hsy2 := (lemma_F2_lim Q P Z hA8a hω).2.2.2.2.1
  have hQS := (lemma_F2_b Q P Z hA8a hω S).2.2
  have hinv := tendsto_one_div_sub_one
  have hA : Tendsto (fun n : ℕ => sy (prefixData Z n ω) ^ 2 * (b0 * (1 / ((n : ℝ) - 1))
      + QS (prefixData Z n ω) S / ((n : ℝ) - 1) / 2)) atTop
      (𝓝 (popVarY Q * (b0 * 0 + (1 - rho2S Q S) / 2))) :=
    hsy2.mul ((hinv.const_mul b0).add (hQS.div_const 2))
  have hB : Tendsto (fun n : ℕ => 1 / 2 + (a0 - 1 / 2) * (1 / ((n : ℝ) - 1))) atTop
      (𝓝 (1 / 2 + (a0 - 1 / 2) * 0)) :=
    tendsto_const_nhds.add (hinv.const_mul _)
  have hlim := hA.div hB (by norm_num)
  have hval : popVarY Q * (b0 * 0 + (1 - rho2S Q S) / 2) / (1 / 2 + (a0 - 1 / 2) * 0)
      = sigma2C Q := by
    rw [(lemma_M0_c Q hQ S hS).2.2.2]
    have hτ0 : popVarY Q ≠ 0 := hτ.ne'
    simp only [mul_zero, zero_add, add_zero, sub_sub_cancel]
    field_simp
  rw [hval] at hlim
  refine hlim.congr' ?_
  filter_upwards [eventually_ge_atTop 2] with n hn
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (n : ℝ) - 1 ≠ 0 := by linarith
  have hnum : sy (prefixData Z n ω) ^ 2 * (b0 * (1 / ((n : ℝ) - 1))
      + QS (prefixData Z n ω) S / ((n : ℝ) - 1) / 2) = BS (prefixData Z n ω) S / ((n : ℝ) - 1) := by
    unfold BS bPost
    ring
  have hden : 1 / 2 + (a0 - 1 / 2) * (1 / ((n : ℝ) - 1)) = (nuPost n - 1) / ((n : ℝ) - 1) := by
    unfold nuPost
    rw [eq_div_iff hn1, add_mul, mul_assoc, one_div_mul_cancel hn1]
    ring
  simp only [Pi.div_apply]
  rw [hnum, hden, div_div_div_cancel_right₀ hn1]
  rfl

/-- **Step 2, variance**: `Var[v | S] = E[v | S]²/(ν - 2) → 0`. -/
theorem tendsto_condVarV {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) (hS : S0C Q ⊆ S) :
    Tendsto (fun n => condVarV n (prefixData Z n ω) S) atTop (𝓝 0) := by
  have hM := tendsto_condMeanV Q P Z hA8a hω S hS
  have hν : Tendsto (fun n : ℕ => nuPost n - 2) atTop atTop := by
    have h := tendsto_atTop_add_const_right atTop (a0 - 2)
      (tendsto_natCast_atTop_atTop.atTop_div_const (by norm_num : (0 : ℝ) < 2))
    refine h.congr fun n => ?_
    unfold nuPost
    ring
  have hinv : Tendsto (fun n : ℕ => 1 / (nuPost n - 2)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hν
  have h := (hM.pow 2).mul hinv
  rw [mul_zero] at h
  refine h.congr fun n => ?_
  unfold condVarV condMeanV
  rw [div_pow, mul_one_div, div_div]

theorem tendsto_sumsq_xbar {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) :
    Tendsto (fun n => ∑ j, (xbar (prefixData Z n ω) j - popMeanX Q j) ^ 2) atTop (𝓝 0) := by
  have hx := (lemma_F2_lim Q P Z hA8a hω).1
  have h : Tendsto (fun n => ∑ j, (xbar (prefixData Z n ω) j - popMeanX Q j) ^ 2) atTop
      (𝓝 (∑ j : Fin k, (popMeanX Q j - popMeanX Q j) ^ 2)) :=
    tendsto_finsetSum _ fun j _ => ((tendsto_pi_nhds.1 hx j).sub_const _).pow 2
  rwa [show (∑ j : Fin k, (popMeanX Q j - popMeanX Q j) ^ 2) = 0 by simp] at h

/-- **Step 1**: `e_n → 0` (`ȳ - α_𝒞 - mᵀβ^𝒞 = ȳ - E y`, Lemma `A3:M0`(a)). -/
theorem tendsto_eN {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) :
    Tendsto (fun n => eN (prefixData Z n ω) (popMeanX Q) (alphaC Q) (betaC Q)) atTop (𝓝 0) := by
  have hy := (lemma_F2_lim Q P Z hA8a hω).2.1
  have h1 : Tendsto (fun n => ybar (prefixData Z n ω) - alphaC Q - ∑ j, popMeanX Q j * betaC Q j)
      atTop (𝓝 (popMeanY Q - alphaC Q - ∑ j, popMeanX Q j * betaC Q j)) :=
    (hy.sub_const _).sub_const _
  rw [show popMeanY Q - alphaC Q - ∑ j, popMeanX Q j * betaC Q j = 0 by unfold alphaC; ring] at h1
  have h2 := tendsto_sumsq_xbar Q P Z hA8a hω
  have h : Tendsto (fun n => eN (prefixData Z n ω) (popMeanX Q) (alphaC Q) (betaC Q)) atTop
      (𝓝 (2 * 0 ^ 2 + 4 * 0 * ∑ j, betaC Q j ^ 2)) :=
    ((h1.pow 2).const_mul 2).add ((h2.const_mul 4).mul_const _)
  rwa [show (2 : ℝ) * 0 ^ 2 + 4 * 0 * ∑ j, betaC Q j ^ 2 = 0 by ring] at h

/-- **Step 1**: `κ_n → tr Σ`. -/
theorem tendsto_kappaN {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) :
    Tendsto (fun n => kappaN (prefixData Z n ω) (popMeanX Q) (LcC Q)) atTop (𝓝 (LcC Q)) := by
  have h : Tendsto (fun n => kappaN (prefixData Z n ω) (popMeanX Q) (LcC Q)) atTop
      (𝓝 (4 * 0 + LcC Q)) :=
    ((tendsto_sumsq_xbar Q P Z hA8a hω).const_mul 4).add_const _
  rwa [show (4 : ℝ) * 0 + LcC Q = LcC Q by ring] at h

/-- **Step 3, Mean** (eq. l.404): `b̄_S = n/(n+1) (Σ̂_S + D̂_S²/((n+1)(n-1)))⁻¹ ĉ_{Sy} → β^S` on `Ω₀`, by
Lemma `A3:F2`(c) with `E_n = D̂_S²/((n+1)(n-1)) → 0`. -/
theorem tendsto_betaBar_S {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) :
    Tendsto (fun n => (fun j : S => betaBar (prefixData Z n ω) S j)) atTop (𝓝 (betaS Q S)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have hinv1 : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop)
  have hc : Tendsto (fun n : ℕ => 1 / (((n : ℝ) + 1) * ((n : ℝ) - 1))) atTop (𝓝 0) := by
    have h := hinv1.mul tendsto_one_div_sub_one
    rw [mul_zero] at h
    refine h.congr fun n => ?_
    rw [one_div_mul_one_div]
  have hd : Tendsto (fun n => Matrix.diagonal (fun j : S => dcol (prefixData Z n ω) j ^ 2)) atTop
      (𝓝 (Matrix.diagonal (fun j : S => popCovX Q j j))) := by
    have hv : Tendsto (fun n => fun j : S => dcol (prefixData Z n ω) j ^ 2) atTop
        (𝓝 (fun j : S => popCovX Q j j)) := by
      refine tendsto_pi_nhds.2 fun j => ?_
      have h := (tendsto_dcol Q P Z hA8a hω j.1).pow 2
      rwa [Real.sq_sqrt (popCovX_diag_pos Q hQ j.1).le] at h
    exact ((continuous_id.matrix_diagonal).tendsto _).comp hv
  have hE : Tendsto (fun n : ℕ => (1 / (((n : ℝ) + 1) * ((n : ℝ) - 1)))
      • Matrix.diagonal (fun j : S => dcol (prefixData Z n ω) j ^ 2)) atTop (𝓝 0) := by
    have h := hc.smul hd
    rwa [zero_smul] at h
  have hF := lemma_F2_c Q P Z hA8a hω S _ hE
  have hs : Tendsto (fun n : ℕ => (n : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 1) :=
    tendsto_natCast_div_add_atTop (1 : ℝ)
  have h := hs.smul hF
  rw [one_smul] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop N0] with n hn
  obtain ⟨hreg, -⟩ := hN0 n hn
  have hn4 : 4 ≤ n := le_trans (le_max_left _ _) hreg.1
  exact (betaBar_eq hn4 (prefixData Z n ω) hreg.2.1 S fun j _ => hreg.2.2 j).symm

/-- **Step 3, Mean, coordinatewise**: for `S ⊇ S₀`, `b̄_{S,j} → β^𝒞_j` for every `j` (`b̄_{S,j} = 0 = β^𝒞_j` off `S`;
on `S`, `β^S = β^𝒞_S` by Lemma `A3:M0`(c)). -/
theorem tendsto_betaBar_apply {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) (hS : S0C Q ⊆ S) (j : Fin k) :
    Tendsto (fun n => betaBar (prefixData Z n ω) S j) atTop (𝓝 (betaC Q j)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  by_cases hj : j ∈ S
  · have h := tendsto_pi_nhds.1 (tendsto_betaBar_S Q P Z hA8a hω S) ⟨j, hj⟩
    rw [(lemma_M0_c Q hQ S hS).2.1 ⟨j, hj⟩] at h
    exact h
  · have h0 : betaC Q j = 0 := by
      by_contra hne
      exact hj (hS ((mem_S0C Q j).mpr hne))
    rw [h0]
    refine tendsto_const_nhds.congr fun n => ?_
    simp [betaBar, hj]

/-- **Step 3, Mean**: `‖b̄_S - β^𝒞‖² → 0`. -/
theorem tendsto_meanErr {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) (hS : S0C Q ⊆ S) :
    Tendsto (fun n => meanErr (prefixData Z n ω) S (betaC Q)) atTop (𝓝 0) := by
  have h : Tendsto (fun n => ∑ j, (betaBar (prefixData Z n ω) S j - betaC Q j) ^ 2) atTop
      (𝓝 (∑ j : Fin k, (betaC Q j - betaC Q j) ^ 2)) :=
    tendsto_finsetSum _ fun j _ => ((tendsto_betaBar_apply Q P Z hA8a hω S hS j).sub_const _).pow 2
  rw [show (∑ j : Fin k, (betaC Q j - betaC Q j) ^ 2) = 0 by simp] at h
  exact h

/-- **Step 3, Spread**: `|S| n E[v|S] / ((n+1) g_n dm) → 0` (`g_n = (n-1)λ_min(R)/2`). -/
theorem tendsto_spread {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) (hS : S0C Q ⊆ S) :
    Tendsto (fun n : ℕ => (S.card : ℝ) * n * condMeanV n (prefixData Z n ω) S
      / (((n : ℝ) + 1) * gN Q n * dmC Q)) atTop (𝓝 0) := by
  have hM := tendsto_condMeanV Q P Z hA8a hω S hS
  have hs : Tendsto (fun n : ℕ => (n : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 1) :=
    tendsto_natCast_div_add_atTop (1 : ℝ)
  have h : Tendsto (fun n : ℕ => (S.card : ℝ) * condMeanV n (prefixData Z n ω) S
      * ((n : ℝ) / ((n : ℝ) + 1)) * (1 / ((n : ℝ) - 1)) * (2 / (lambdaMin (popCorrX Q) * dmC Q)))
      atTop (𝓝 ((S.card : ℝ) * sigma2C Q * 1 * 0 * (2 / (lambdaMin (popCorrX Q) * dmC Q)))) :=
    (((hM.const_mul _).mul hs).mul tendsto_one_div_sub_one).mul_const _
  rw [show (S.card : ℝ) * sigma2C Q * 1 * 0 * (2 / (lambdaMin (popCorrX Q) * dmC Q)) = 0 by ring] at h
  refine h.congr fun n => ?_
  unfold gN
  have e : ((n : ℝ) + 1) * (((n : ℝ) - 1) * lambdaMin (popCorrX Q) / 2) * dmC Q
      = ((n : ℝ) + 1) * ((n : ℝ) - 1) * (lambdaMin (popCorrX Q) * dmC Q) / 2 := by ring
  rw [e, div_div_eq_mul_div, ← mul_div_assoc, div_mul_div_comm, div_mul_div_comm]
  congr 1
  ring

/-! ## 5. Step 4: eq. `A3:hellmean` and Markov on each slice -/

/-- **Eq. `A3:hellmean`**: on `Ω₀`, for every `S ⊇ S₀`, the bound on `E[d_H² | S, Dₙ]` tends to `0`
(Step 2 for the variance term, Steps 1 and 3 for the coefficient term). It does not involve `ε`. -/
theorem tendsto_hellMeanBound_zero {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k))
    (hS : S0C Q ⊆ S) :
    Tendsto (fun n => hellMeanBound (prefixData Z n ω) S (gN Q n) (dmC Q) (LcC Q) (sigma2C Q)
      (popMeanX Q) (alphaC Q) (betaC Q)) atTop (𝓝 0) := by
  have hV := tendsto_condVarV Q P Z hA8a hω S hS
  have hM := tendsto_condMeanV Q P Z hA8a hω S hS
  have he := tendsto_eN Q P Z hA8a hω
  have hk := tendsto_kappaN Q P Z hA8a hω
  have hme := tendsto_meanErr Q P Z hA8a hω S hS
  have hsp := tendsto_spread Q P Z hA8a hω S hS
  have h : Tendsto (fun n => hellMeanBound (prefixData Z n ω) S (gN Q n) (dmC Q) (LcC Q) (sigma2C Q)
      (popMeanX Q) (alphaC Q) (betaC Q)) atTop
      (𝓝 ((0 + (sigma2C Q - sigma2C Q) ^ 2) / sigma2C Q ^ 2
        + (0 + LcC Q * (2 * 0 + 2 * 0)) / (4 * sigma2C Q))) :=
    ((hV.add ((hM.sub_const _).pow 2)).div_const _).add
      ((he.add (hk.mul ((hme.const_mul 2).add (hsp.const_mul 2)))).div_const _)
  rwa [show ((0 : ℝ) + (sigma2C Q - sigma2C Q) ^ 2) / sigma2C Q ^ 2
      + (0 + LcC Q * (2 * 0 + 2 * 0)) / (4 * sigma2C Q) = 0 by simp] at h

/-- **Step 4, one slice**: on `Ω₀`, for every `S ⊇ S₀` and `ε > 0`, `Π{S, d_H(f, f₀) > ε | Dₙ} → 0`
(Markov, `postProb_slice_hellinger_le`, and eq. `A3:hellmean`). -/
theorem tendsto_postProb_slice_hellinger_zero {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k))
    (hS : S0C Q ⊆ S) {ε : ℝ} (hε : 0 < ε) :
    Tendsto (fun n : ℕ => postProb (prefixData Z n ω)
      (fun S' θ v => S' = S ∧ ε < dH_mis Q (prefixData Z n ω) S' θ v)) atTop (𝓝 0) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hk2 := hA8a.k_ge_two
  have hk0 : 0 < k := by omega
  have hσ := sigma2C_pos Q hQ
  have hup : Tendsto (fun n => hellMeanBound (prefixData Z n ω) S (gN Q n) (dmC Q) (LcC Q) (sigma2C Q)
      (popMeanX Q) (alphaC Q) (betaC Q) / ε ^ 2) atTop (𝓝 0) := by
    have h := (tendsto_hellMeanBound_zero Q P Z hA8a hω S hS).div_const (ε ^ 2)
    rwa [zero_div] at h
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup
    (Eventually.of_forall fun n => postProb_nonneg _ _) ?_
  filter_upwards [eventually_ge_atTop N0] with n hn
  obtain ⟨hreg, hdcol, -, hgram, -, -⟩ := hN0 n hn
  have hn4 : 4 ≤ n := le_trans (le_max_left _ _) hreg.1
  exact postProb_slice_hellinger_le hn4 (prefixData Z n ω) hreg.2.1 S (gN_pos Q hQ hk0 (by omega))
    (fun u => gram_quad_of_univ (prefixData Z n ω) (by omega) hgram S u) (dmC_pos Q hQ hk0)
    (fun j _ => (dmC_le Q j).trans (hdcol j).1) (Q.map Prod.fst) (isProb_Px Q hQ.toPopMoments)
    (memLp_Px Q hQ.toPopMoments) (popMeanX Q) (popMeanX_eq_Px Q) (LcC_nonneg Q hQ)
    (Px_quad_le Q hQ.toPopMoments) (alphaC Q) (betaC Q) hσ hε

/-! ## 6. Part (i), given Part (ii) -/

/-- **Theorem 3 (i), given (ii)** (`A3:sec-i`, l.355–426). On `Ω₀` (fixed before `ε`): if
`Π(S ⊇ S₀^𝒞 | Dₙ) → 1` (Part (ii), hypothesis `hPartII`), then `Π{d_H(f, f₀) > ε | Dₙ} → 0` for every `ε > 0`. -/
theorem thm_mis_partI_of_partII {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a)
    (hPartII : Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
      atTop (𝓝 1)) :
    ∀ ε : ℝ, 0 < ε →
      Tendsto
        (fun n : ℕ => postProb (prefixData Z n ω)
          (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v))
        atTop (𝓝 0) := by
  intro ε hε
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have hsum : Tendsto (fun n : ℕ => ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S),
      postProb (prefixData Z n ω) (fun S' θ v => S' = S ∧ ε < dH_mis Q (prefixData Z n ω) S' θ v))
      atTop (𝓝 (∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S), (0 : ℝ))) :=
    tendsto_finsetSum _ fun S hS =>
      tendsto_postProb_slice_hellinger_zero Q P Z hA8a hω S (Finset.mem_filter.mp hS).2 hε
  have hup : Tendsto (fun n : ℕ => (1 - postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S))
      + ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S),
        postProb (prefixData Z n ω) (fun S' θ v => S' = S ∧ ε < dH_mis Q (prefixData Z n ω) S' θ v))
      atTop (𝓝 ((1 - 1) + ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S), (0 : ℝ))) :=
    (tendsto_const_nhds.sub hPartII).add hsum
  rw [show ((1 : ℝ) - 1) + ∑ S ∈ Finset.univ.filter (fun S => S0C Q ⊆ S), (0 : ℝ) = 0 by simp] at hup
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup
    (Eventually.of_forall fun n => postProb_nonneg _ _) ?_
  filter_upwards [eventually_ge_atTop N0] with n hn
  exact postProb_hellinger_le_split (prefixData Z n ω) (hN0 n hn).1 Q

end SmcBvs.ThmM
