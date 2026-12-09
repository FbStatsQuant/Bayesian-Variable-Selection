import SmcBvs.ThmS.FD.Defs

/-!
# Theorem 2: constants, the rate `r_n`, and Corollary 1 (i)

Deterministic real-analysis facts used by Parts C and D of `THM2.md`:
`L_* ≤ c₀(s,A)` (Part D Step 5), `c₀ < C_β²/16` (from `C_sel < C_β`), `log(p√n) ≤ (A+½) log n`,
monotonicity and the limit of `r_n`, and Corollary 1 (i) (`THM2.md` Step 7).
-/

noncomputable section
open Filter

namespace SmcBvs
namespace TS

/-- `L_*(s₀,A) ≤ c₀(s,A)` for `1 ≤ s₀ ≤ s`. -/
theorem Lstar_le_c0sel {s s0 : ℕ} {A : ℝ} (hA : 0 ≤ A) (h1 : 1 ≤ s0) (h2 : s0 ≤ s) :
    TS.Lstar s0 A ≤ c0sel s A := by
  unfold c0sel
  rw [Finset.le_fold_max]
  right
  exact ⟨s0, Finset.mem_Icc.mpr ⟨h1, h2⟩, le_rfl⟩

lemma c0sel_nonneg (s : ℕ) (A : ℝ) : 0 ≤ c0sel s A := by
  unfold c0sel
  rw [Finset.le_fold_max]
  left
  exact le_rfl

/-- `C_sel < C_β` gives `c₀ < C_β²/16` (and `C_β > 0`). -/
theorem c0sel_lt_of_Csel_lt {s : ℕ} {A Cβ : ℝ} (hA : 0 ≤ A) (h : Csel s A < Cβ) :
    c0sel s A < Cβ ^ 2 / 16 := by
  have h0 := c0sel_nonneg s A
  have hs : 0 ≤ Real.sqrt (c0sel s A) := Real.sqrt_nonneg _
  have h' : Real.sqrt (c0sel s A) < Cβ / 4 := by unfold Csel at h; linarith
  have e := Real.sq_sqrt h0
  calc c0sel s A = (Real.sqrt (c0sel s A)) ^ 2 := e.symm
    _ < (Cβ / 4) ^ 2 := by gcongr
    _ = Cβ ^ 2 / 16 := by ring

/-- `log(p √n) ≤ (A + ½) log n` when `p ≤ n^A`. -/
theorem log_p_sqrt_le {n p : ℕ} {A : ℝ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) :
    Real.log ((p : ℝ) * Real.sqrt n) ≤ (A + 1 / 2) * Real.log n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  have hs0 : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  rw [Real.log_mul hp0.ne' hs0.ne', Real.log_sqrt hn0.le]
  have h : Real.log p ≤ A * Real.log n :=
    calc Real.log p ≤ Real.log ((n : ℝ) ^ A) := Real.log_le_log hp0 hpA
      _ = A * Real.log n := Real.log_rpow hn0 A
  linarith

/-- `½ log n ≤ log(p √n)` for `p ≥ 1`. -/
theorem half_log_le_log_p_sqrt {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) :
    Real.log n / 2 ≤ Real.log ((p : ℝ) * Real.sqrt n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  have hs0 : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  rw [Real.log_mul hp0.ne' hs0.ne', Real.log_sqrt hn0.le]
  have : 0 ≤ Real.log p := Real.log_nonneg (by exact_mod_cast hp)
  linarith

/-- `log n / n` decreases on `n ≥ 3`. -/
theorem logdiv_antitone {m n : ℕ} (hm : 3 ≤ m) (hmn : m ≤ n) :
    Real.log n / n ≤ Real.log m / m := by
  have he : Real.exp 1 ≤ 3 := by
    have := Real.exp_one_lt_d9
    linarith
  have hm' : (3 : ℝ) ≤ m := by exact_mod_cast hm
  have hmn' : (m : ℝ) ≤ n := by exact_mod_cast hmn
  exact Real.log_div_self_antitoneOn (Set.mem_Ici.mpr (he.trans hm'))
    (Set.mem_Ici.mpr (he.trans (hm'.trans hmn'))) hmn'

theorem rN_antitone : ∀ {m n : ℕ}, 3 ≤ m → m ≤ n → rN n ≤ rN m := by
  intro m n hm hmn
  unfold rN
  exact Real.sqrt_le_sqrt (logdiv_antitone hm hmn)

theorem rN_pos {n : ℕ} (hn : 2 ≤ n) : 0 < rN n := by
  unfold rN
  have h1 : (1 : ℝ) < n := by exact_mod_cast (by omega : 1 < n)
  have h0 : (0 : ℝ) < n := by linarith
  exact Real.sqrt_pos.mpr (div_pos (Real.log_pos h1) h0)

theorem tendsto_logdiv : Tendsto (fun n : ℕ => Real.log n / n) atTop (nhds 0) := by
  have h := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
  exact h.comp tendsto_natCast_atTop_atTop

theorem tendsto_rN : Tendsto (fun n : ℕ => rN n) atTop (nhds 0) := by
  have h := (Real.continuous_sqrt.tendsto 0).comp tendsto_logdiv
  simpa [rN, Function.comp_def] using h

/-- **Corollary 1 (i).** (`THM2.md` Step 7.) -/
theorem cor_item1 (s : ℕ) (A φ : ℝ) (hA : 1 ≤ A) (hφ0 : 0 < φ) :
    ∀ bl : ℝ, 0 < bl → ∀ (tr : TruthSeq), Dimension tr A →
      (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
      ∀ n : ℕ, nStar s A φ bl ≤ n → BetaMinAt tr φ (Csel s A + 1) n := by
  intro bl hbl tr hdim hb n hn
  have hC : 0 ≤ Csel s A := by unfold Csel; positivity
  have hC1 : 0 < Csel s A + 1 := by linarith
  have hA0 : 0 < A + 1 / 2 := by linarith
  have hne : {n : ℕ | 3 ≤ n ∧ (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log n / n) ≤ φ * bl}.Nonempty := by
    have h := tendsto_rN.const_mul ((Csel s A + 1) * Real.sqrt (A + 1 / 2))
    rw [mul_zero] at h
    have hpos : 0 < φ * bl := mul_pos hφ0 hbl
    obtain ⟨m, hm1, hm2⟩ := ((h.eventually (gt_mem_nhds hpos)).and (eventually_ge_atTop 3)).exists
    refine ⟨m, hm2, ?_⟩
    have e : (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log m / m)
        = (Csel s A + 1) * Real.sqrt (A + 1 / 2) * rN m := by
      rw [mul_div_assoc, Real.sqrt_mul hA0.le]
      unfold rN
      ring
    rw [e]
    exact hm1.le
  have h0 : nStar s A φ bl ∈ {n : ℕ | 3 ≤ n ∧
      (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log n / n) ≤ φ * bl} := Nat.sInf_mem hne
  obtain ⟨h3, h0le⟩ := h0
  have hn3 : 3 ≤ n := h3.trans hn
  have hmono : (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log n / n) ≤ φ * bl := by
    refine le_trans ?_ h0le
    refine mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ?_) hC1.le
    rw [mul_div_assoc, mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (logdiv_antitone h3 hn) hA0.le
  intro j hj
  have hn2 : 2 ≤ n := by omega
  obtain ⟨hp2, hpA⟩ := hdim.bounds n hn2
  have ht : tNp n (tr.p n) ≤ Real.sqrt ((A + 1 / 2) * Real.log n / n) := by
    unfold tNp
    apply Real.sqrt_le_sqrt
    have := log_p_sqrt_le (by omega) (by omega) hpA
    gcongr
  calc (Csel s A + 1) * tNp n (tr.p n)
      ≤ (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log n / n) :=
        mul_le_mul_of_nonneg_left ht hC1.le
    _ ≤ φ * bl := hmono
    _ ≤ φ * tr.beff n j := mul_le_mul_of_nonneg_left (hb n j hj) hφ0.le

end TS
end SmcBvs
