import SmcBvs.ThmD.Companion
import SmcBvs.ThmD.Numeric
import SmcBvs.Dist.Dist1
import SmcBvs.Design.LDes
import SmcBvs.Design.BR
import SmcBvs.Scale.Basic

/-!
# Proof of Theorem 1 (`PROOF.md` §3–§6; signed `THM1.md` C.4) and of its `n₀(M)` companion

**Size clause (THM1_SIZE, 2026-12-07; `THM1.md` L-Δ1 … L-Δ10).** The draw event is `d_H > εₙ ∨ |S| > s₀ + C₁M` with
`C₁ = 33 / C⋆²` (`= 132 c_H`), bound before `L` (`C⋆` comes from `dist1_good`, which does not take `L`). Step 1 runs
on the joint predicate (`postProb_affineY`, `dH_affine`, `S0_affine`: the size half does not involve `(θ, v)` or the
response); Step 3 is the identity `C₁ M = 33 t / log n`; Steps 4–5 are unchanged. The density-only forms
`thm_th_dist_density`, `thm_th_dist_window_density` (the statements of tag `lean-thm1-v1-presize`) follow by
monotonicity of the posterior in the event (`density_failure_subset`; `THM1.md` note 3, L-Δ3).

Both statements were moved here (2026-11-30), text unchanged at the time, from `ThmD/Statement.lean` and
`ThmD/Companion.lean` (a Lean theorem is proved in the file that states it). Since THM1_SIZE (2026-12-07) they carry
the signed size clause below; the pre-size statements are the `_density` forms.

**Companion (`thm_th_dist_window`).** Constants (`PROOF.md` v1.1 §3.3, §6): `dist1_good` at `σ = 1`,
`M_E = 2κ̄`, `M_C = M_E/g₀ = 16κ̄/c_ψ` (L-DES(iv)′, BRIDGE Lemma BR; LOCK v1.1), `c_D = c_D(c_ψ/8)` gives `C⋆ ≥ 1`,
`M₀⋆`, `n₀⋆`; then `C₁ = 33/C⋆²` (before `L`), `c_H = 1/(4 C⋆²)`, `M₀ = max{1, C⋆² M₀⋆}` and
`N(M)` is the maximum of `n₀⋆`, `n_B(s,A,L)`, the three onsets of `ThmD/Numeric.lean` (`⌈6^{1/c_H}⌉`, `n_R`, `n_M`).
For `n ≥ N(M)` the proof is `PROOF.md` §6: Step 1 reduces by L-SCALE (`TruthSeq.affine tr tr.α tr.σ`) to `α = 0`,
`σ = 1` (the affine truth satisfies `a:th-bs` with the same `κ̄`: `Var(xᵀβ̃) = Var(xᵀβ*)/σ*²`); Step 2 takes
`t = M log n / C⋆²`; Step 3 `C⋆ √(t/n) = ε_n`, `e^{-t/2} = n^{-2 c_H M}`; Step 4 gives the design event
`𝓔⁺_des(q_n(M)) = 𝓔_des ∩ 𝓔₀` by `ldes_window` (`Design/BR.lean`) and feeds `dist1_good`; Step 5 counts the design failure once,
`3 n^{-2 c_H M} + 5 p e^{-c₂ n/L⁴} ≤ n^{-c_H M}`.

**Theorem 1 (`thm_th_dist`)** follows from the companion with `n₀ = max(N(M), n_{C_q M+1})`, the onsets of
`SubGaussian.mgf_le`, `NoNearCollinearity.lmin_ge` at `c = C_q M + 1`.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs

/-- **O1a transport** (`CPA_PLAN` §11): on `E₂(q)`, stated in population-standardised coordinates, every affine
draw `a + uᵀx` with `|supp u| ≤ q` has `E(a + uᵀx)² ≤ (2/n) Σᵢ (a + uᵀxᵢ)²`: with `ã = a + Σⱼ uⱼ mⱼ` and
`wⱼ = sd(xⱼ) uⱼ`, `a + uᵀx = ã + wᵀζ(x)` and `E(ã + wᵀζ)² = ã² + wᵀΓw` (`integral_shift_sq`). -/
lemma E2_raw {tr : TruthSeq} {n q : ℕ} (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) {X : Fin n → Fin (tr.p n) → ℝ}
    (hE2 : E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q (DX X))
    (a : ℝ) (u : Fin (tr.p n) → ℝ) (hu : supSize u ≤ q) :
    ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2 := by
  have hsd : ∀ j, tr.sd n j ≠ 0 := fun j => (Real.sqrt_pos.2 (hvar j)).ne'
  set w : Fin (tr.p n) → ℝ := fun j => tr.sd n j * u j with hw
  set a' : ℝ := a + ∑ j, u j * tr.mean n j with ha'
  have hx : ∀ x : Fin (tr.p n) → ℝ, a + u ⬝ᵥ x = a' + wzs (tr.Px n) w x := by
    intro x
    have h : ∀ j, u j * x j = u j * tr.mean n j + w j * zstd (tr.Px n) j x := by
      intro j
      show u j * x j = u j * tr.mean n j + tr.sd n j * u j * ((x j - tr.mean n j) / tr.sd n j)
      field_simp [hsd j] <;> ring
    simp only [dotProduct, wzs, h, Finset.sum_add_distrib, ha']
    ring
  have hsupp : supSize w ≤ q := by
    refine le_trans (le_of_eq ?_) hu
    unfold supSize; congr 1; ext j; simp [hw, hsd j]
  have h := hE2 a' w hsupp
  calc ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) = ∫ x, (a' + wzs (tr.Px n) w x) ^ 2 ∂(tr.Px n) := by
        simp only [hx]
    _ = a' ^ 2 + w ⬝ᵥ Gam (tr.Px n) *ᵥ w := integral_shift_sq hL2 a' w
    _ ≤ 2 * ((n : ℝ)⁻¹ * ∑ i, (a' + ∑ j, w j * zrow (tr.mean n) (tr.sd n) (DX X) i j) ^ 2) := by
        rw [Gam_eq]; linarith
    _ = 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2 := by
        rw [div_eq_mul_inv, mul_assoc]
        congr 2
        exact Finset.sum_congr rfl fun i _ => by rw [hx (X i)] <;> rfl

/-- **O1a window**: for `log n ≥ 3`, `M ≥ 1`, `t ≤ M log n`, the support bound of a draw outside Lemma X's bad
set, `2s + ⌈32t/log n⌉`, is at most `⌈C_q M log n⌉` (`C_q ≥ (4s+8)/log 2`, `log 2 < 7/10`). -/
lemma window_O1 {n s : ℕ} {A M t : ℝ} (hA : 0 ≤ A) (hM : 1 ≤ M) (hL : 3 ≤ Real.log n) (ht0 : 0 ≤ t)
    (ht : t ≤ M * Real.log n) : 2 * s + ⌈32 * t / Real.log n⌉₊ ≤ ⌈Cq s A * M * Real.log n⌉₊ := by
  have hL0 : 0 < Real.log n := by linarith
  have hl20 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl2 : Real.log 2 < 7 / 10 := by have := Real.log_two_lt_d9; norm_num at this ⊢; linarith
  have hc0 := Cq_pos s hA
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have hc : 4 * (s : ℝ) + 8 ≤ Cq s A * Real.log 2 := by
    unfold Cq; rw [div_mul_cancel₀ _ hl20.ne']; nlinarith [mul_nonneg hs0 hA]
  have hcl : Cq s A * Real.log 2 < Cq s A * (7 / 10) := mul_lt_mul_of_pos_left hl2 hc0
  have hc7 : (40 * (s : ℝ) + 80) / 7 ≤ Cq s A := by linarith
  have h3 : 3 * (Cq s A * M) ≤ Cq s A * M * Real.log n :=
    by nlinarith [mul_pos hc0 (by linarith : (0 : ℝ) < M)]
  have h4 : (40 * (s : ℝ) + 80) / 7 * M ≤ Cq s A * M := mul_le_mul_of_nonneg_right hc7 (by linarith)
  have hsM : (s : ℝ) ≤ s * M := by nlinarith
  have h1 : (⌈32 * t / Real.log n⌉₊ : ℝ) < 32 * M + 1 := by
    have h := Nat.ceil_lt_add_one (show 0 ≤ 32 * t / Real.log n by positivity)
    have : 32 * t / Real.log n ≤ 32 * M := by rw [div_le_iff₀ hL0]; linarith
    linarith
  have : ((2 * s + ⌈32 * t / Real.log n⌉₊ : ℕ) : ℝ) ≤ (⌈Cq s A * M * Real.log n⌉₊ : ℝ) := by
    push_cast
    linarith [Nat.le_ceil (Cq s A * M * Real.log n)]
  exact_mod_cast this

/-- **Companion to Theorem 1**: `n₀(M)` depends on the sequence of laws only through the threshold of
`a:th-subg`–`a:th-nec` at the window `c = C_q M + 1`. Paper `03_theory.tex` l.84–92, l.241–244; see the module
docstring of `ThmD/Companion.lean` (PAPER_DELTA S1). Size clause: `THM1.md` §1.2, L-Δ1 … L-Δ10. -/
theorem thm_th_dist_window (s : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N : ℝ → ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A →
        (hL2 : ∀ n j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) →
        (hvar : ∀ n j, 0 < tr.var n j) → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N M ≤ n →
          SubGaussianAt tr L (Cq s A * M + 1) n → NoNearCollinearityAt tr cψ (Cq s A * M + 1) n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  classical
  have hA0 : (0 : ℝ) ≤ A := by linarith
  have hcD : 0 < cD (cψ / 8) := by unfold cD; positivity
  obtain ⟨Cs, M0s, hCs, hM0s, n0s, hDist⟩ := dist1_good s (A := A) (M := 2 * κbar)
    (M' := 16 * κbar / cψ) (cD := cD (cψ / 8)) hA (by positivity) (by positivity) hcD
  have hCs0 : 0 < Cs := by linarith
  -- the size witness `C₁ = 33 / C⋆²` (THM1.md L-Δ7): chosen before `L`
  refine ⟨33 / Cs ^ 2, by positivity, fun L hL => ?_⟩
  have hL0 : 0 < L := by linarith
  set cH : ℝ := 1 / (4 * Cs ^ 2) with hcH
  have hcH0 : 0 < cH := by positivity
  obtain ⟨N6, h6⟩ := exists_onset_six hcH0
  obtain ⟨NR, hR⟩ := exists_onset_design (c := cH) (A := A) (L := L) hcH0 hA0 hL0
  choose NM hNM using exists_window_onset
  obtain ⟨hnB3, -⟩ := nB_spec s hA hL0
  refine ⟨cH, hcH0, max 1 (Cs ^ 2 * M0s), le_max_left _ _,
    fun M => max n0s (max (nB s A L) (max N6 (max NR (NM M)))), ?_⟩
  intro tr P hGL hSp hDim hL2 hvar hSNR M hM n hn hSG hNC
  have hM1 : 1 ≤ M := le_trans (le_max_left _ _) hM
  have hMCs : Cs ^ 2 * M0s ≤ M := le_trans (le_max_right _ _) hM
  have hn0s : n0s ≤ n := le_trans (le_max_left _ _) hn
  have hnB : nB s A L ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn6 : N6 ≤ n := le_trans (le_trans (le_max_left _ _)
    (le_trans (le_max_right _ _) (le_max_right _ _))) hn
  have hnR : NR ≤ n := le_trans (le_trans (le_max_left _ _)
    (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_max_right _ _)))) hn
  have hnM : NM M ≤ n := le_trans (le_trans (le_max_right _ _)
    (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_max_right _ _)))) hn
  have hn3 : 3 ≤ n := le_trans (hNM M).1 hnM
  have hnR0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hlog1 : 1 ≤ Real.log n := log_ge_one hn3
  have hlog0 : 0 < Real.log n := by linarith
  have hMlog : M * Real.log n ≤ Real.sqrt n := (hNM M).2 n hnM
  have hMn : M ≤ Real.sqrt n / Real.log n := by rw [le_div_iff₀ hlog0]; exact hMlog
  have hσ : ∀ m, 0 < tr.σ m := hGL.σ_pos
  -- Step 1: L-SCALE reduction to `α = 0`, `σ = 1`
  have hα' : (tr.affine tr.α tr.σ).α n = 0 := by
    show (tr.α n - tr.α n) / tr.σ n = 0
    rw [sub_self, zero_div]
  have hσ' : (tr.affine tr.α tr.σ).σ n = 1 := by
    show tr.σ n / tr.σ n = 1
    exact div_self (hσ n).ne'
  have hGL' : GaussianLinearModel (tr.affine tr.α tr.σ) (fun m => (tr.affine tr.α tr.σ).iidLaw m) :=
    ⟨fun m => div_pos (hσ m) (hσ m), fun _ => rfl⟩
  have hDim' : Dimension (tr.affine tr.α tr.σ) A := ⟨fun m hm => hDim.bounds m hm⟩
  have hSp' : Sparsity (tr.affine tr.α tr.σ) s :=
    ⟨fun m => by rw [S0_affine tr tr.α tr.σ m (hσ m).ne']; exact hSp.card_S0_le m⟩
  have hSNR' : BoundedSNR (tr.affine tr.α tr.σ) κbar := by
    refine ⟨fun m => ?_⟩
    have e : (tr.affine tr.α tr.σ).signal m = fun x => (tr.σ m)⁻¹ * tr.signal m x := by
      funext x
      simp only [TruthSeq.signal, TruthSeq.affine, Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by ring
    have hσ2 : (tr.affine tr.α tr.σ).σ m = 1 := div_self (hσ m).ne'
    rw [hσ2, one_pow, mul_one, e]
    change evariance (fun x : Fin (tr.p m) → ℝ => (tr.σ m)⁻¹ * tr.signal m x) (tr.Px m) ≤ _
    rw [evariance_mul]
    calc ENNReal.ofReal ((tr.σ m)⁻¹ ^ 2) * evariance (tr.signal m) (tr.Px m)
        ≤ ENNReal.ofReal ((tr.σ m)⁻¹ ^ 2) * ENNReal.ofReal (κbar * tr.σ m ^ 2) :=
          mul_le_mul' le_rfl (hSNR.var_le m)
      _ = ENNReal.ofReal κbar := by
          rw [← ENNReal.ofReal_mul (by positivity)]
          congr 1
          field_simp [(hσ m).ne']
  -- Step 4: the design event
  have hW := ldes_window (tr := tr.affine tr.α tr.σ) (P := fun m => (tr.affine tr.α tr.σ).iidLaw m)
    hL hA hcψ hκ.le hM1 hGL' hDim' hSp' hSNR' n (hL2 n) (hvar n) hSG hNC hnB hMn
  -- Step 2: the level `t`
  set t : ℝ := M * Real.log n / Cs ^ 2 with ht
  have hCs2 : 1 ≤ Cs ^ 2 := by nlinarith
  have ht1 : M0s * Real.log n ≤ t := by
    rw [ht, le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right hMCs hlog0.le]
  have htM : t ≤ M * Real.log n := by
    rw [ht]
    exact div_le_self (mul_nonneg (by linarith) hlog0.le) hCs2
  have ht2 : t ≤ Real.sqrt n := htM.trans hMlog
  obtain ⟨hp2, hpA⟩ := hDim.bounds n (by omega)
  have hS0' : ((tr.affine tr.α tr.σ).S0 n).card ≤ s := hSp'.card_S0_le n
  -- O1a: the support bound of a draw outside Lemma X's bad set lies in the window `q_n(M)` (`log n ≥ 3`)
  have hlog3 : 3 ≤ Real.log n := by
    have h16 : 16 ≤ Real.sqrt n := by nlinarith [mul_le_mul_of_nonneg_right hM0s hlog0.le]
    have h256 : (256 : ℝ) ≤ n := by nlinarith [Real.sq_sqrt hnR0.le]
    have e : Real.log 256 = 8 * Real.log 2 := by
      rw [show (256 : ℝ) = 2 ^ 8 by norm_num, Real.log_pow]; norm_num
    have := Real.log_le_log (by norm_num) h256
    have := Real.log_two_gt_d9
    linarith
  have hwin := window_O1 (n := n) (s := s) hA0 hM1 hlog3 (by positivity) htM
  -- the good designs
  have hG : ∀ X ∈ {X : Fin n → Fin ((tr.affine tr.α tr.σ).p n) → ℝ |
      EdesPlus (tr.affine tr.α tr.σ) (qwin n ((tr.affine tr.α tr.σ).p n) s A M) n (DX X)},
      (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧
        ∑ i, muVec (DX X) ((tr.affine tr.α tr.σ).β n) i ^ 2 ≤ n * (2 * κbar) ∧
        ∑ j, thetaVec (DX X) ((tr.affine tr.α tr.σ).β n) j ^ 2 ≤ n * (16 * κbar / cψ) ∧
        NDAvg n (Xmat (DX X)) ((tr.affine tr.α tr.σ).S0 n) (cD (cψ / 8))
          (mcut n ((tr.affine tr.α tr.σ).p n) ((tr.affine tr.α tr.σ).S0 n).card
            (capK n ((tr.affine tr.α tr.σ).p n)) t) ∧
        ∀ (a : ℝ) (u : Fin ((tr.affine tr.α tr.σ).p n) → ℝ), supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ →
          ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂((tr.affine tr.α tr.σ).Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2 := by
    intro X hX
    obtain ⟨⟨-, hret, -, -, -⟩, hE2, -, ⟨-, hmu, -, hth, -⟩, -, -, hWc⟩ := hW.2 (DX X) hX
    refine ⟨fun j hj => ?_, ?_, ?_, hWc _ _ t hS0' htM, fun a u hu => E2_raw (hL2 n) (hvar n) hE2 a u ?_⟩
    · have hj' : j ∈ retained (DX X) := by rw [hret]; exact Finset.mem_univ j
      exact (Finset.mem_filter.1 hj').2 hj
    · rw [hσ'] at hmu; linarith
    · rw [hσ'] at hth; linarith
    · refine le_min ?_ (hu.trans hwin)
      unfold supSize
      exact (Finset.card_filter_le _ _).trans (by simp)
  have hmain := hDist n hn0s t ht1 ht2 (tr.affine tr.α tr.σ) hα' hσ' hp2 hpA hS0' (hL2 n) _ hG
  -- Step 3: rate and level
  set u : ℝ := (n : ℝ) ^ (-(cH * M)) with hu
  have hu0 : 0 < u := Real.rpow_pos_of_pos hnR0 _
  have hu' : u = Real.exp (-(cH * M * Real.log n)) := by
    rw [hu, Real.rpow_def_of_pos hnR0]; ring_nf
  have hexp : Real.exp (-(t / 2)) = u ^ 2 := by
    rw [hu', ← Real.exp_nat_mul]
    congr 1
    rw [ht, hcH]
    push_cast
    field_simp
    ring
  have heps : epsN M n = Cs * Real.sqrt (t / n) := by
    unfold epsN
    rw [ht, show M * Real.log n / Cs ^ 2 / n = (M * Real.log n / n) / Cs ^ 2 by ring,
      show Cs * Real.sqrt ((M * Real.log n / n) / Cs ^ 2)
        = Real.sqrt (Cs ^ 2) * Real.sqrt ((M * Real.log n / n) / Cs ^ 2) by
        rw [Real.sqrt_sq hCs0.le],
      ← Real.sqrt_mul (sq_nonneg _), mul_div_cancel₀ _ (by positivity : Cs ^ 2 ≠ 0)]
  have h6' : 6 * u ≤ 1 := h6 n hn6 M hM1
  have hR' : 10 * (n : ℝ) ^ A * Real.exp (-(c2 * n / L ^ 4)) ≤ u := hR n hnR M hMlog
  have hu1 : u ≤ 1 := by linarith
  -- event inclusion (`dH_affine`, `postProb_affineY`, `exceptional_affineY`)
  have hn0 : n ≠ 0 := by omega
  have hincl : {D : Data n (tr.p n) | Exceptional D ∨ u < postProb D (fun S θ v =>
        epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + 33 / Cs ^ 2 * M < (S.card : ℝ))} ⊆
      (fun D i => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
        {D : Data n ((tr.affine tr.α tr.σ).p n) | Exceptional D ∨
          Real.exp (-(t / 2)) < postProb D (fun S θ v =>
            Cs * Real.sqrt (t / n) < dH (tr.affine tr.α tr.σ) n D S θ v ∨
              (((tr.affine tr.α tr.σ).S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))} := by
    intro D hD
    have hDeq : affineY (tr.α n) (tr.σ n) (scaleY (tr.α n) (tr.σ n) D) = D :=
      affineY_scaleY (hσ n).ne' _ D
    show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨ _
    rcases hD with hD | hD
    · left
      rw [← exceptional_affineY (hσ n) (tr.α n), hDeq]; exact hD
    · right
      have hC1M : 33 / Cs ^ 2 * M = 33 * t / Real.log n := by
        rw [ht]; field_simp
      -- Step 1 for the joint predicate: the size half involves neither `(θ, v)` nor the response
      have key := postProb_affineY hn0 (hσ n) (tr.α n) (scaleY (tr.α n) (tr.σ n) D)
        (fun S θ v => epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + 33 / Cs ^ 2 * M < (S.card : ℝ))
      rw [hDeq] at key
      have hd := dH_affine tr tr.α tr.σ n hn0 (hσ n) (scaleY (tr.α n) (tr.σ n) D)
      rw [hDeq] at hd
      have e2 : (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) =>
            epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + 33 / Cs ^ 2 * M < (S.card : ℝ)) =
          fun S θ v => Cs * Real.sqrt (t / n) <
            dH (tr.affine tr.α tr.σ) n (scaleY (tr.α n) (tr.σ n) D) S θ v ∨
              (((tr.affine tr.α tr.σ).S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ) := by
        funext S θ v
        rw [heps, hd S θ v, hC1M, S0_affine tr tr.α tr.σ n (hσ n).ne']
        rfl
      have key' : postProb D (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) =>
          epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + 33 / Cs ^ 2 * M < (S.card : ℝ)) =
          postProb (scaleY (tr.α n) (tr.σ n) D) (fun S θ v =>
            Cs * Real.sqrt (t / n) < dH (tr.affine tr.α tr.σ) n (scaleY (tr.α n) (tr.σ n) D) S θ v ∨
              (((tr.affine tr.α tr.σ).S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)) := by
        rw [key, e2]
        rfl
      have hlt : Real.exp (-(t / 2)) < postProb D (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) =>
          epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + 33 / Cs ^ 2 * M < (S.card : ℝ)) :=
        calc Real.exp (-(t / 2)) = u ^ 2 := hexp
          _ ≤ u := by nlinarith
          _ < _ := hD
      rw [key'] at hlt
      exact hlt
  -- the measure chain
  have hmeas : Measurable (fun (D : Data n (tr.p n)) (i : Fin n) =>
      ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) := by fun_prop
  have h1 : tr.iidLaw n {D : Data n (tr.p n) | Exceptional D ∨
      u < postProb D (fun S θ v => epsN M n < dH tr n D S θ v ∨
        ((tr.S0 n).card : ℝ) + 33 / Cs ^ 2 * M < (S.card : ℝ))} ≤
      (tr.affine tr.α tr.σ).iidLaw n {D : Data n ((tr.affine tr.α tr.σ).p n) | Exceptional D ∨
        Real.exp (-(t / 2)) < postProb D (fun S θ v =>
          Cs * Real.sqrt (t / n) < dH (tr.affine tr.α tr.σ) n D S θ v ∨
            (((tr.affine tr.α tr.σ).S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))} :=
    calc _ ≤ tr.iidLaw n _ := measure_mono hincl
      _ ≤ (tr.iidLaw n).map (fun D i => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) _ :=
          Measure.le_map_apply hmeas.aemeasurable _
      _ = _ := by rw [iidLaw_affine tr tr.α tr.σ n (hσ n)]; rfl
  have hP : P n = tr.iidLaw n := hGL.law n
  have hsub : {D : Data n ((tr.affine tr.α tr.σ).p n) | (fun i => (D i).1) ∉
      {X : Fin n → Fin ((tr.affine tr.α tr.σ).p n) → ℝ |
        EdesPlus (tr.affine tr.α tr.σ) (qwin n ((tr.affine tr.α tr.σ).p n) s A M) n (DX X)}} ⊆
      {D | ¬ EdesPlus (tr.affine tr.α tr.σ) (qwin n ((tr.affine tr.α tr.σ).p n) s A M) n D} :=
    fun D hD => hD
  have hdes := (measure_mono hsub).trans hW.1
  -- Step 5: the numerics
  have hpA' : (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4)) ≤
      (n : ℝ) ^ A * Real.exp (-(c2 * n / L ^ 4)) :=
    mul_le_mul_of_nonneg_right hpA (Real.exp_pos _).le
  have hnum : 3 * Real.exp (-(t / 2)) + 5 * ((tr.p n : ℕ) : ℝ) * Real.exp (-(c2 * n / L ^ 4)) ≤ u := by
    rw [hexp]
    have h3 : 3 * u ^ 2 ≤ u / 2 := by nlinarith
    nlinarith
  rw [hP]
  calc _ ≤ _ := h1
    _ ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) +
        ENNReal.ofReal (5 * ((tr.p n : ℕ) : ℝ) * Real.exp (-(c2 * n / L ^ 4))) :=
      hmain.trans (add_le_add le_rfl hdes)
    _ = ENNReal.ofReal (3 * Real.exp (-(t / 2)) +
        5 * ((tr.p n : ℕ) : ℝ) * Real.exp (-(c2 * n / L ^ 4))) :=
      (ENNReal.ofReal_add (by positivity) (by positivity)).symm
    _ ≤ ENNReal.ofReal u := ENNReal.ofReal_le_ofReal hnum

/-- **Theorem 1 (`thm:th-dist`), consistency of the fitted density, with the model size.** Signed statement
`Theory_work/Dept/t1/THM1.md` §1.2 (SIGNED 2026-12-06; Lean delta L-Δ1 … L-Δ10); quotation and reading conventions
in the module docstring of `ThmD/Statement.lean`; line-by-line map in `Lean/CP1_thm1_size.md`. The witness `C1` is
bound before `L`: "`C₁` can be taken to depend on `(s, A, c_ψ, κ̄)` only"; `cH`, `M0` follow `L` as in the text. -/
theorem thm_th_dist (s : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  classical
  obtain ⟨C1, hC1, hW⟩ := thm_th_dist_window s A cψ κbar hA hcψ hκ
  refine ⟨C1, hC1, fun L hL => ?_⟩
  obtain ⟨cH, hcH, M0, hM0, N, hN⟩ := hW L hL
  refine ⟨cH, hcH, M0, hM0, fun tr P hGL hSp hDim hSG hNC hSNR M hM => ?_⟩
  have hC := Cq_pos s (by linarith : 0 ≤ A)
  have hM1 : 1 ≤ M := hM0.trans hM
  have hpos : 0 < Cq s A * M + 1 := by
    have := mul_pos hC (by linarith : (0 : ℝ) < M)
    linarith
  obtain ⟨nc1, h1⟩ := hSG.mgf_le (Cq s A * M + 1) hpos
  obtain ⟨nc2, h2⟩ := hNC.lmin_ge (Cq s A * M + 1) hpos
  refine ⟨max (N M) (max nc1 nc2), fun n hn => ?_⟩
  exact hN tr P hGL hSp hDim (fun n j => hSG.memLp_two n j) (fun n j => hSG.var_pos n j) hSNR M hM n
    (le_trans (le_max_left _ _) hn)
    (h1 n (le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn))
    (h2 n (le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn))

/-- The density part of the event is a sub-event of the joint one, so its failure set is smaller
(THM1.md note 3, L-Δ3): `{Exc ∨ u < Π(d_H > ε)} ⊆ {Exc ∨ u < Π(d_H > ε ∨ size)}`. -/
lemma density_failure_subset {n : ℕ} (tr : TruthSeq) (u r : ℝ) (Q : Finset (Fin (tr.p n)) → Prop) :
    {D : Data n (tr.p n) | Exceptional D ∨ u < postProb D (fun S θ v => r < dH tr n D S θ v)} ⊆
      {D | Exceptional D ∨ u < postProb D (fun S θ v => r < dH tr n D S θ v ∨ Q S)} := by
  intro D hD
  rcases hD with hD | hD
  · exact Or.inl hD
  · exact Or.inr (lt_of_lt_of_le hD (D1.postProb_mono D fun _ _ _ _ h => Or.inl h))

/-- **Companion, density-only form** (the statement of `lean-thm1-v1-presize`, [LS] v1.1; THM1.md note 3, L-Δ3):
the same `cH`, `M0`, `N` as `thm_th_dist_window`. -/
theorem thm_th_dist_window_density (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N : ℝ → ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A →
        (hL2 : ∀ n j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) →
        (hvar : ∀ n j, 0 < tr.var n j) → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N M ≤ n →
          SubGaussianAt tr L (Cq s A * M + 1) n → NoNearCollinearityAt tr cψ (Cq s A * M + 1) n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  obtain ⟨C1, -, hW⟩ := thm_th_dist_window s A cψ κbar hA hcψ hκ
  obtain ⟨cH, hcH, M0, hM0, N, hN⟩ := hW L hL
  refine ⟨cH, hcH, M0, hM0, N, fun tr P hGL hSp hDim hL2 hvar hSNR M hM n hn hSG hNC => ?_⟩
  exact le_trans (measure_mono (density_failure_subset tr _ _ _))
    (hN tr P hGL hSp hDim hL2 hvar hSNR M hM n hn hSG hNC)

/-- **Theorem 1, density-only form** (the statement of `lean-thm1-v1-presize`, [LS] v1.1; THM1.md note 3, L-Δ3):
the same `cH`, `M0`, `n0` as `thm_th_dist`. -/
theorem thm_th_dist_density (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  obtain ⟨C1, -, hW⟩ := thm_th_dist s A cψ κbar hA hcψ hκ
  obtain ⟨cH, hcH, M0, hM0, hT⟩ := hW L hL
  refine ⟨cH, hcH, M0, hM0, fun tr P hGL hSp hDim hSG hNC hSNR M hM => ?_⟩
  obtain ⟨n0, hn0⟩ := hT tr P hGL hSp hDim hSG hNC hSNR M hM
  exact ⟨n0, fun n hn => le_trans (measure_mono (density_failure_subset tr _ _ _)) (hn0 n hn)⟩

end SmcBvs
