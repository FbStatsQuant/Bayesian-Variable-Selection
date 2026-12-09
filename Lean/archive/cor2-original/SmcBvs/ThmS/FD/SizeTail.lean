import SmcBvs.ThmS.FD.SizeDen
import SmcBvs.ThmS.FD.SizeScale

/-!
# Theorem FD: Lemma C.2, the size tail in expectation (W1, skeleton)

`THM2.md` Lemma C.2: `E_e π(|S| > m) ≤ (κ²/c_den) R_m √D_{S₀} √n + P(bad scale)`, and at the R4 cutoff
`m♯ = mcut n p s₀ K 0`: `E_e π(|S| > m♯) ≤ C_T n^{−1/2}`.

* `prior_tail_msharp` (Lemma A.5(d) for the R4 cutoff): `Σ_{S∈Ω, |S|>m♯} ϖ(S) ≤ ϖ(S₀) n^{−(s₀+2)/2}`; route:
  `LX.prior_tail_le` (its proof uses only non-constant columns and `S₀ ∈ Ω`: restate without `Setting`) gives
  `ϖ(S₀)·2(2p)^{s₀}2^{−m♯}`; if `m♯ = K` the sum is empty, else `2^{−m♯} ≤ 2^{−s₀}(2p)^{−s₀}(n+1)^{−(s₀+2)/2}`.
* `sizeTail_general` (the displayed inequality of C.2, scale term by R2): on `SG` (`SG_imp`: `𝓑_n` and `E′ ≤ 2N`),
  `LX.thmTa` (envelope (C.3)) and `den_sign` (C.4) give `π ≤ (κ²/c_den) √D_{S₀} √n N_𝒜/ϖ(S₀)` with
  `N_𝒜 = LX.Nm`; `LX.lemNum` gives `E N_𝒜 = ϖ(𝒜)`, `LX.Nm_measurable` the measurability; off `SG`, `π ≤ 1` and
  `SG_bad_le`; the null event `{y constant}` by `D1.const_y_null`.
* `sizeTail_msharp`: `D_{S₀} ≤ (n+1)^{s₀}` (`Dfac_le_pow_card`), `(1+1/n)^{s₀/2} ≤ 2^{s₀/2}`, `1/n ≤ n^{−1/2}`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC kappa f0 mcB Qc bplus)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- `C_T = 2^{s₀/2} κ²/c_den + C_B(M)`. -/
def CT (s0 : ℕ) (M φ0 : ℝ) : ℝ := (2 : ℝ) ^ ((s0 : ℝ) / 2) * kappa M ^ 2 / cden M φ0 + CB M

/-- `S₀ ∈ Ω` (no constant column, `|S₀| ≤ K`). -/
theorem S0_mem_Omega {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hK : (suppF β).card ≤ capK n p) : suppF β ∈ Omega (DX X) := by
  classical
  change suppF β ∈ Omega (noiseData X β 0)
  unfold Omega
  rw [LX.retained_eq_univ_of_nonconst (β := β) 0 hnc, LX.pret_eq_of_nonconst (β := β) 0 hnc,
    Finset.mem_filter, Finset.mem_powerset]
  exact ⟨Finset.subset_univ _, hK⟩

/-- Posterior probabilities are at most `1`. -/
theorem postProb_le_one' (D : Data n p) (E : DrawEvent p) : postProb D E ≤ 1 := by
  classical
  unfold postProb
  have hle : postNum D E ≤ postNum D (fun _ _ _ => True) := by
    unfold postNum
    refine Finset.sum_le_sum fun S _ => lintegral_mono fun v => lintegral_mono fun θ => ?_
    split_ifs <;> simp_all
  have h1 : postNum D E / postNum D (fun _ _ _ => True) ≤ 1 :=
    ENNReal.div_le_of_le_mul (by rw [one_mul]; exact hle)
  exact ENNReal.toReal_le_of_le_ofReal zero_le_one (by rwa [ENNReal.ofReal_one])

/-- `ϖ(|S| > m) ≤ ϖ(S₀) · 2(2p)^{s₀} 2^{−m}` (`LX.prior_tail_le` without `Setting`: its proof uses only
non-constant columns and `|S₀| ≤ K`). -/
theorem prior_tail_gen (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hs0 : (suppF β).card ≤ capK n p) (m : ℕ) :
    ∑ S ∈ (Omega (DX X)).filter (fun S => m < S.card), modelPrior (DX X) S
      ≤ modelPrior (DX X) (suppF β) * (2 * (2 * (p : ℝ)) ^ (suppF β).card * (2⁻¹ : ℝ) ^ m) := by
  classical
  change ∑ S ∈ (Omega (noiseData X β 0)).filter (fun S => m < S.card), modelPrior (noiseData X β 0) S
      ≤ modelPrior (noiseData X β 0) (suppF β) * (2 * (2 * (p : ℝ)) ^ (suppF β).card * (2⁻¹ : ℝ) ^ m)
  have hpret := LX.pret_eq_of_nonconst (β := β) (0 : Fin n → ℝ) hnc
  have hmp : ∀ S, modelPrior (noiseData X β 0) S = varpi n p S.card := fun S => by
    unfold modelPrior; rw [hpret]
  simp_rw [hmp]
  rw [LX.sum_Omega_filter_card 0 hnc m (varpi n p)]
  have hK : capK n p ≤ p := min_le_left _ _
  have hs0' : (suppF β).card ≤ 2 * p - 1 := by omega
  obtain ⟨-, hW1, -⟩ := lem_prior_a_WK (p := p) n hp
  have hWpos : 0 < WK n p := by linarith
  have h1 : ∀ k, (Nat.choose p k : ℝ) * varpi n p k = qPrior p k / WK n p := by
    intro k; rw [varpi_eq]; unfold qPrior; ring
  simp_rw [h1]
  rw [← Finset.sum_div]
  have h3 := lem_prior_c_tail hp m
  have h2 : ∑ k ∈ (Finset.range (capK n p + 1)).filter (fun k => m < k), qPrior p k
      ≤ ∑ k ∈ (Finset.range (p + 1)).filter (fun k => m < k), qPrior p k := by
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro k hk; simp only [Finset.mem_filter, Finset.mem_range] at hk ⊢; omega
    · intro k _ _; exact qPrior_nonneg p k
  have hw := wPrior_ge hp hs0'
  have hpow : (0 : ℝ) < (2 * (p : ℝ)) ^ (suppF β).card := by
    have : (0 : ℝ) < p := by exact_mod_cast hp
    positivity
  rw [varpi_eq]
  rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hWpos]
  have h4 : ∑ k ∈ (Finset.range (capK n p + 1)).filter (fun k => m < k), qPrior p k ≤ (2 : ℝ)⁻¹ ^ m :=
    h2.trans h3
  have h5 : 1 ≤ wPrior p (suppF β).card * (2 * (2 * (p : ℝ)) ^ (suppF β).card) := by
    exact (div_le_iff₀ (by positivity : (0 : ℝ) < 2 * (2 * (p : ℝ)) ^ (suppF β).card)).1 hw
  have h6 : (0 : ℝ) ≤ (2 : ℝ)⁻¹ ^ m := by positivity
  nlinarith

open Classical in
/-- **Lemma A.5(d), R4 cutoff**: `Σ_{S∈Ω, |S|>m♯} ϖ(S) ≤ ϖ(S₀) n^{−(s₀+2)/2}`. -/
theorem prior_tail_msharp (hn : 3 ≤ n) (hp : 2 ≤ p) {s0 : ℕ} (hs0 : 1 ≤ s0) {X : Fin n → Fin p → ℝ}
    {β : Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hS0 : (suppF β).card = s0)
    (hK : s0 ≤ capK n p) :
    ∑ S ∈ (Omega (DX X)).filter (fun S => msharp n p s0 < S.card), modelPrior (DX X) S ≤
      modelPrior (DX X) (suppF β) * (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) := by
  have hp1 : 1 ≤ p := by omega
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hRpos : 0 ≤ modelPrior (DX X) (suppF β) * (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) :=
    mul_nonneg (modelPrior_nonneg _ _) (by positivity)
  unfold msharp mcut
  rcases le_total (capK n p) (s0 + ⌈((s0 : ℝ) * Real.log (2 * p) +
      (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) + 3 * 0) / Real.log 2⌉₊) with hc | hc
  · rw [min_eq_left hc]
    have hemp : (Omega (DX X)).filter (fun S => capK n p < S.card) = ∅ := by
      apply Finset.filter_eq_empty_iff.2
      intro S hS
      have := LX.card_le_capK_of_mem (β := β) (0 : Fin n → ℝ) hnc (S := S) hS
      omega
    rw [hemp, Finset.sum_empty]; exact hRpos
  · rw [min_eq_right hc]
    refine (prior_tail_gen hp1 hnc (hS0 ▸ hK) _).trans ?_
    rw [hS0]
    apply mul_le_mul_of_nonneg_left _ (modelPrior_nonneg _ _)
    set c := ⌈((s0 : ℝ) * Real.log (2 * p) +
      (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) + 3 * 0) / Real.log 2⌉₊ with hcdef
    have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp1
    have hxc : (s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) + 3 * 0 ≤
        (c : ℝ) * Real.log 2 := by
      have := Nat.le_ceil (((s0 : ℝ) * Real.log (2 * p) +
        (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) + 3 * 0) / Real.log 2)
      rw [← hcdef, div_le_iff₀ hl2] at this
      exact this
    have hpow : (2 * (p : ℝ)) ^ s0 = Real.exp ((s0 : ℝ) * Real.log (2 * p)) := by
      rw [Real.exp_nat_mul, Real.exp_log (by linarith)]
    have hinv : (2⁻¹ : ℝ) ^ c = Real.exp ((c : ℝ) * -Real.log 2) := by
      rw [Real.exp_nat_mul, Real.exp_neg, Real.exp_log (by norm_num)]
    have h22 : 2 * (2⁻¹ : ℝ) ^ s0 ≤ 1 := by
      have : (2⁻¹ : ℝ) ^ s0 ≤ (2⁻¹ : ℝ) ^ 1 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hs0
      linarith [show (2⁻¹ : ℝ) ^ 1 = 1 / 2 by norm_num]
    calc 2 * (2 * (p : ℝ)) ^ s0 * (2⁻¹ : ℝ) ^ (s0 + c)
        = (2 * (2⁻¹ : ℝ) ^ s0) * Real.exp ((s0 : ℝ) * Real.log (2 * p) + (c : ℝ) * -Real.log 2) := by
          rw [pow_add, hpow, hinv, Real.exp_add]; ring
      _ ≤ 1 * Real.exp (Real.log ((n : ℝ) + 1) * (-((s0 : ℝ) + 2) / 2)) := by
          apply mul_le_mul h22 (Real.exp_le_exp.2 (by nlinarith)) (Real.exp_pos _).le (by norm_num)
      _ = ((n : ℝ) + 1) ^ (-((s0 : ℝ) + 2) / 2) := by
          rw [one_mul, Real.rpow_def_of_pos (by positivity)]
      _ ≤ (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) :=
          Real.rpow_le_rpow_of_nonpos (by positivity) (by linarith) (by
            have : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
            linarith)

open Classical in
/-- **Lemma C.2** (general `m`; scale term by R2): for `n ≥ 16`, no constant column, `|S₀| ≤ K`, (E) and
`λ_min(G_{S₀}) ≥ Nφ₀²`,
`E_e π(|S| > m) ≤ (κ²/c_den) R_m √D_{S₀} √n + C_B(M)/n`, `R_m = Σ_{S∈Ω,|S|>m} ϖ(S)/ϖ(S₀)`. -/
theorem sizeTail_general (hn : 16 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M φ0 : ℝ} (hM : 0 ≤ M)
    (hφ0 : 0 < φ0) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hK : (suppF β).card ≤ capK n p)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M)
    (hlam : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β))) (m : ℕ) :
    ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => m < S.card)) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (kappa M ^ 2 / cden M φ0 *
        ((∑ S ∈ (Omega (DX X)).filter (fun S => m < S.card), modelPrior (DX X) S) /
          modelPrior (DX X) (suppF β)) *
        Real.sqrt (Dfac n (XT X (suppF β))) * Real.sqrt n + CB M / n) := by
  have hn3 : 3 ≤ n := by omega
  have hn' : (16 : ℝ) ≤ n := by exact_mod_cast hn
  have hb0 := b0_pos
  have hS0Ω := S0_mem_Omega hnc hK
  have hπ0 : 0 < modelPrior (DX X) (suppF β) := LX.modelPrior_pos_of_mem hS0Ω
  have hcd := cden_pos (φ0 := φ0) hM
  have hDpos : 0 < Dfac n (XT X (suppF β)) := by
    have := DS_pos (noiseData X β 0) (suppF β)
    unfold DS at this; rwa [LX.Aof_noiseData, Aof_DX_eq] at this
  have hsD : 0 < Real.sqrt (Dfac n (XT X (suppF β))) := Real.sqrt_pos.2 hDpos
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
  set c : ℝ := kappa M ^ 2 / cden M φ0 * Real.sqrt (Dfac n (XT X (suppF β))) * Real.sqrt n /
    modelPrior (DX X) (suppF β) with hc
  have hc0 : 0 ≤ c := by rw [hc]; positivity
  -- the pointwise bound: on `SG` by (C.3) and (C.4), off `SG` by `π ≤ 1`
  have hpt : ∀ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => m < S.card)) ≤
      ENNReal.ofReal c * ENNReal.ofReal (LX.Nm (noiseData X β ε) ε (fun S => m < S.card)) +
        {ε | ¬ SG X β ε}.indicator (fun _ => (1 : ℝ≥0∞)) ε := by
    intro ε
    by_cases hG : SG X β ε
    · have hind : {ε | ¬ SG X β ε}.indicator (fun _ => (1 : ℝ≥0∞)) ε = 0 := by simp [hG]
      rw [hind, add_zero, ← ENNReal.ofReal_mul hc0]
      apply ENNReal.ofReal_le_ofReal
      obtain ⟨hB, hE⟩ := SG_imp hn3 hM hmu hG
      have hsy : 0 < sy (noiseData X β ε) := by
        have h1 := hB.1
        unfold LX.bminus at h1
        have h2 : (1 : ℝ) / 2 ≤ sy (noiseData X β ε) ^ 2 := by nlinarith
        have h3 : 0 ≤ sy (noiseData X β ε) := Real.sqrt_nonneg _
        nlinarith
      have hy : ¬ IsConstVec (yraw (noiseData X β ε)) := fun h => by
        have : sy (noiseData X β ε) = 0 := ssd_const _ h
        linarith
      have hTa := LX.thmTa hn3 (noiseData X β ε) hsy hB (S0 := suppF β) hS0Ω (fun S => m < S.card)
      have hden := den_sign hn hM hφ0 hnc hmu hlam ε hy hE
      have hf0 : 0 < f0 n ε := by unfold f0; positivity
      have hbp := LX.bplus_pos hM
      have hmc : 0 < mcB (noiseData X β ε) (bplus M) (suppF β) := by
        have h2 := a0_pos
        have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
        have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
        have h5 := DS_pos (noiseData X β ε) (suppF β)
        have hQ : 0 ≤ Qc (noiseData X β ε) (suppF β) := by
          have := QS_nonneg (by omega) (noiseData X β ε) (suppF β); unfold Qc; positivity
        have : 0 < 2 * bplus M + Qc (noiseData X β ε) (suppF β) := by linarith
        unfold mcB LX.cmarg; positivity
      have hπ0' : modelPrior (noiseData X β ε) (suppF β) = modelPrior (DX X) (suppF β) := rfl
      rw [hπ0'] at hTa
      have hnum : ∀ (𝒜 : Finset (Fin p) → Prop) (_ : DecidablePred 𝒜), 0 ≤
          ∑ S ∈ (Omega (noiseData X β ε)).filter 𝒜,
            modelPrior (noiseData X β ε) S * mcB (noiseData X β ε) LX.bminus S := by
        intro 𝒜 _
        refine Finset.sum_nonneg fun S _ => ?_
        have := modelPrior_nonneg (noiseData X β ε) S
        have hbm : 0 < LX.bminus := by unfold LX.bminus; positivity
        have h2 := a0_pos
        have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
        have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
        have h5 := DS_pos (noiseData X β ε) S
        have hQ : 0 ≤ Qc (noiseData X β ε) S := by
          have := QS_nonneg (by omega) (noiseData X β ε) S; unfold Qc; positivity
        have : 0 < 2 * LX.bminus + Qc (noiseData X β ε) S := by linarith
        have : 0 ≤ mcB (noiseData X β ε) LX.bminus S := by unfold mcB LX.cmarg; positivity
        positivity
      obtain ⟨I, hTa, hNm, hI0⟩ : ∃ I, postProb (noiseData X β ε) (fun S _ _ => m < S.card) ≤
          kappa M ^ 2 * I / (modelPrior (DX X) (suppF β) * mcB (noiseData X β ε) (bplus M) (suppF β)) ∧
          LX.Nm (noiseData X β ε) ε (fun S => m < S.card) = I / f0 n ε ∧ 0 ≤ I :=
        ⟨_, hTa, rfl, hnum _ _⟩
      have hrD : Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) = (Real.sqrt (Dfac n (XT X (suppF β))))⁻¹ := by
        rw [show (-(1 : ℝ)) / 2 = -(1 / 2) by norm_num, Real.rpow_neg hDpos.le, Real.sqrt_eq_rpow]
      have hrn : (n : ℝ) ^ (-(1 : ℝ) / 2) = (Real.sqrt n)⁻¹ := by
        rw [show (-(1 : ℝ)) / 2 = -(1 / 2) by norm_num, Real.rpow_neg (by positivity),
          Real.sqrt_eq_rpow]
      rw [hrD, hrn] at hden
      set L := cden M φ0 * (Real.sqrt (Dfac n (XT X (suppF β))))⁻¹ * (Real.sqrt n)⁻¹ with hL
      have hLpos : 0 < L := by rw [hL]; positivity
      calc postProb (noiseData X β ε) (fun S _ _ => m < S.card)
          ≤ kappa M ^ 2 * I / (modelPrior (DX X) (suppF β) * mcB (noiseData X β ε) (bplus M) (suppF β)) :=
            hTa
        _ = kappa M ^ 2 * (I / f0 n ε) /
              (modelPrior (DX X) (suppF β) * (mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε)) := by
            field_simp
        _ ≤ kappa M ^ 2 * (I / f0 n ε) / (modelPrior (DX X) (suppF β) * L) := by
            apply div_le_div_of_nonneg_left (by positivity) (by positivity)
            exact mul_le_mul_of_nonneg_left hden hπ0.le
        _ = c * LX.Nm (noiseData X β ε) ε (fun S => m < S.card) := by
            rw [hNm, hc, hL]
            field_simp
    · have hind : {ε | ¬ SG X β ε}.indicator (fun _ => (1 : ℝ≥0∞)) ε = 1 := by simp [hG]
      rw [hind]
      exact (ENNReal.ofReal_le_one.2 (postProb_le_one' _ _)).trans le_add_self
  have hmeas := LX.Nm_measurable hn3 X β (fun S => m < S.card)
  have hR0 : 0 ≤ ∑ S ∈ (Omega (DX X)).filter (fun S => m < S.card), modelPrior (DX X) S :=
    Finset.sum_nonneg fun S _ => modelPrior_nonneg _ _
  calc ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => m < S.card)) ∂(stdGaussPi n)
      ≤ ∫⁻ ε, (ENNReal.ofReal c * ENNReal.ofReal (LX.Nm (noiseData X β ε) ε (fun S => m < S.card)) +
          {ε | ¬ SG X β ε}.indicator (fun _ => (1 : ℝ≥0∞)) ε) ∂(stdGaussPi n) := lintegral_mono hpt
    _ = ENNReal.ofReal c * ∫⁻ ε, ENNReal.ofReal (LX.Nm (noiseData X β ε) ε (fun S => m < S.card))
          ∂(stdGaussPi n) +
        ∫⁻ ε, {ε | ¬ SG X β ε}.indicator (fun _ => (1 : ℝ≥0∞)) ε ∂(stdGaussPi n) := by
          rw [lintegral_add_left (hmeas.const_mul _), lintegral_const_mul _ hmeas]
    _ ≤ ENNReal.ofReal c *
          ENNReal.ofReal (∑ S ∈ (Omega (DX X)).filter (fun S => m < S.card), modelPrior (DX X) S) +
        ENNReal.ofReal (CB M / n) := by
          rw [LX.lemNum hn3 X β]
          refine add_le_add (le_of_eq ?_) ((lintegral_indicator_const_le _ _).trans ?_)
          · congr 2
            exact Finset.sum_congr (by ext S; simp only [Finset.mem_filter]; exact Iff.rfl)
              fun S _ => rfl
          · rw [one_mul]
            exact SG_bad_le hn3 hM hmu
    _ = _ := by
          have hCB : 0 ≤ CB M / n := div_nonneg (by unfold CB; nlinarith) (Nat.cast_nonneg _)
          rw [← ENNReal.ofReal_mul hc0, ← ENNReal.ofReal_add (mul_nonneg hc0 hR0) hCB]
          congr 1
          rw [hc]
          ring

/-- **Lemma C.2 at `m♯`**: `E_e π(|S| > m♯) ≤ C_T n^{−1/2}` for `n ≥ 16`, `s₀ ≥ 1`, `p ≥ 2`, the class. -/
theorem sizeTail_msharp (hn : 16 ≤ n) (hp : 2 ≤ p) {s0 : ℕ} (hs0 : 1 ≤ s0) {A M φ0 g0 : ℝ}
    (hM : 0 ≤ M) (hφ0 : 0 < φ0) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hcl : FDClass n p s0 A M φ0 g0 X β) :
    ∫⁻ ε, ENNReal.ofReal (postProb (noiseData X β ε) (fun S _ _ => msharp n p s0 < S.card))
        ∂(stdGaussPi n) ≤ ENNReal.ofReal (CT s0 M φ0 / Real.sqrt n) := by
  have hn' : (16 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hnc := hcl.nonconst
  have hK : (suppF β).card ≤ capK n p := hcl.card_S0 ▸ hcl.S0_le_K
  have hlam : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β)) := by
    have := hcl.floor_lam ∅ (Finset.disjoint_empty_left _) (by simp)
    rwa [Finset.union_empty] at this
  have h1 := sizeTail_general hn hM hφ0 hnc hK hcl.energy hlam (msharp n p s0)
  have h2 := prior_tail_msharp (by omega) hp hs0 hnc hcl.card_S0 hcl.S0_le_K
  refine h1.trans (ENNReal.ofReal_le_ofReal ?_)
  have hπ0 : 0 < modelPrior (DX X) (suppF β) := LX.modelPrior_pos_of_mem (S0_mem_Omega hnc hK)
  have hcd := cden_pos (φ0 := φ0) hM
  set T : ℝ := kappa M ^ 2 / cden M φ0 with hT
  have hT0 : 0 ≤ T := by rw [hT]; positivity
  set R := (∑ S ∈ (Omega (DX X)).filter (fun S => msharp n p s0 < S.card), modelPrior (DX X) S) /
    modelPrior (DX X) (suppF β) with hR
  have hR0 : 0 ≤ R := by
    rw [hR]; exact div_nonneg (Finset.sum_nonneg fun S _ => modelPrior_nonneg _ _) hπ0.le
  have hRle : R ≤ (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) := by
    rw [hR, div_le_iff₀ hπ0, mul_comm]; exact h2
  set a : ℝ := (s0 : ℝ) / 2 with ha
  have ha0 : 0 ≤ a := by rw [ha]; positivity
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.2 hn0
  have hsnn : Real.sqrt n * Real.sqrt n = n := Real.mul_self_sqrt hn0.le
  -- `√D_{S₀} ≤ (n+1)^{s₀/2}`
  have hD : Real.sqrt (Dfac n (XT X (suppF β))) ≤ ((n : ℝ) + 1) ^ a := by
    have h := Dfac_le_pow_card n (XT X (suppF β))
    rw [Fintype.card_coe, hcl.card_S0] at h
    calc Real.sqrt (Dfac n (XT X (suppF β))) ≤ Real.sqrt (((n : ℝ) + 1) ^ s0) := Real.sqrt_le_sqrt h
      _ = ((n : ℝ) + 1) ^ a := by
          rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul (by positivity), ha]
          congr 1; ring
  have hsD0 : 0 ≤ Real.sqrt (Dfac n (XT X (suppF β))) := Real.sqrt_nonneg _
  -- `n^{−(s₀+2)/2} (n+1)^{s₀/2} √n ≤ 2^{s₀/2}/√n`
  have hkey : (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) * ((n : ℝ) + 1) ^ a * Real.sqrt n ≤
      (2 : ℝ) ^ a / Real.sqrt n := by
    have hx : -((s0 : ℝ) + 2) / 2 = -(a + 1) := by rw [ha]; ring
    rw [hx, Real.rpow_neg hn0.le, Real.rpow_add hn0, Real.rpow_one]
    have h21 : ((n : ℝ) + 1) ^ a ≤ (2 : ℝ) ^ a * (n : ℝ) ^ a := by
      rw [← Real.mul_rpow (by norm_num) hn0.le]
      exact Real.rpow_le_rpow (by positivity) (by linarith) ha0
    have hna : 0 < (n : ℝ) ^ a := by positivity
    rw [inv_mul_eq_div, div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) hsn]
    have := mul_le_mul_of_nonneg_right h21 hn0.le
    nlinarith
  have hfirst : T * R * Real.sqrt (Dfac n (XT X (suppF β))) * Real.sqrt n ≤ T * ((2 : ℝ) ^ a / Real.sqrt n) := by
    calc T * R * Real.sqrt (Dfac n (XT X (suppF β))) * Real.sqrt n
        ≤ T * ((n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) * ((n : ℝ) + 1) ^ a * Real.sqrt n) := by
          have h3 : R * Real.sqrt (Dfac n (XT X (suppF β))) ≤
              (n : ℝ) ^ (-((s0 : ℝ) + 2) / 2) * ((n : ℝ) + 1) ^ a :=
            mul_le_mul hRle hD hsD0 (by positivity)
          have h4 := mul_le_mul_of_nonneg_right h3 hsn.le
          have h5 := mul_le_mul_of_nonneg_left h4 hT0
          linarith
      _ ≤ T * ((2 : ℝ) ^ a / Real.sqrt n) := mul_le_mul_of_nonneg_left hkey hT0
  have hsecond : CB M / n ≤ CB M / Real.sqrt n := by
    have hCB : 0 ≤ CB M := by unfold CB; nlinarith
    apply div_le_div_of_nonneg_left hCB hsn
    nlinarith
  have hCT : CT s0 M φ0 / Real.sqrt n = T * ((2 : ℝ) ^ a / Real.sqrt n) + CB M / Real.sqrt n := by
    rw [hT, ha]; unfold CT; ring
  rw [hCT]
  linarith

end TS
end SmcBvs
