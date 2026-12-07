import SmcBvs.ThmD.Companion
import SmcBvs.ThmD.Numeric
import SmcBvs.Dist.Dist1
import SmcBvs.Design.LDes
import SmcBvs.Design.BR
import SmcBvs.Scale.Basic

/-!
# Proof of Theorem 1 (`PROOF.md` §3–§6) and of its `n₀(M)` companion

Both statements are moved here, text unchanged, from `ThmD/Statement.lean` and `ThmD/Companion.lean`
(a Lean theorem is proved in the file that states it; names and namespace are unchanged).

**Companion (`thm_th_dist_window`).** Constants (`PROOF.md` v1.1 §3.3, §6): `dist1_good` at `σ = 1`,
`M_E = 2κ̄`, `M_C = M_E/g₀ = 16κ̄/c_ψ` (L-DES(iv)′, BRIDGE Lemma BR; LOCK v1.1), `c_D = c_D(c_ψ/8)` gives `C⋆ ≥ 1`,
`M₀⋆`, `n₀⋆`; then `c_H = 1/(4 C⋆²)`, `M₀ = max{1, C⋆² M₀⋆}` and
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
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-- **Companion to Theorem 1**: `n₀(M)` depends on the sequence of laws only through the threshold of
`a:th-subg`–`a:th-nec` at the window `c = C_q M + 1`. Paper `03_theory.tex` l.84–92, l.241–244; see the module
docstring of `ThmD/Companion.lean` (PAPER_DELTA S1). -/
theorem thm_th_dist_window (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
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
  classical
  have hA0 : (0 : ℝ) ≤ A := by linarith
  have hL0 : 0 < L := by linarith
  have hcD : 0 < cD (cψ / 8) := by unfold cD; positivity
  obtain ⟨Cs, M0s, hCs, hM0s, n0s, hDist⟩ := dist1_good s (A := A) (M := 2 * κbar)
    (M' := 16 * κbar / cψ) (cD := cD (cψ / 8)) hA (by positivity) (by positivity) hcD
  have hCs0 : 0 < Cs := by linarith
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
  -- the good designs
  have hG : ∀ X ∈ {X : Fin n → Fin ((tr.affine tr.α tr.σ).p n) → ℝ |
      EdesPlus (tr.affine tr.α tr.σ) (qwin n ((tr.affine tr.α tr.σ).p n) s A M) n (DX X)},
      (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧
        ∑ i, muVec (DX X) ((tr.affine tr.α tr.σ).β n) i ^ 2 ≤ n * (2 * κbar) ∧
        ∑ j, thetaVec (DX X) ((tr.affine tr.α tr.σ).β n) j ^ 2 ≤ n * (16 * κbar / cψ) ∧
        NDAvg n (Xmat (DX X)) ((tr.affine tr.α tr.σ).S0 n) (cD (cψ / 8))
          (mcut n ((tr.affine tr.α tr.σ).p n) ((tr.affine tr.α tr.σ).S0 n).card
            (capK n ((tr.affine tr.α tr.σ).p n)) t) := by
    intro X hX
    obtain ⟨⟨-, hret, -, -, -⟩, -, -, ⟨-, hmu, -, hth, -⟩, -, -, hWc⟩ := hW.2 (DX X) hX
    refine ⟨fun j hj => ?_, ?_, ?_, hWc _ _ t hS0' htM⟩
    · have hj' : j ∈ retained (DX X) := by rw [hret]; exact Finset.mem_univ j
      exact (Finset.mem_filter.1 hj').2 hj
    · rw [hσ'] at hmu; linarith
    · rw [hσ'] at hth; linarith
  have hmain := hDist n hn0s t ht1 ht2 (tr.affine tr.α tr.σ) hα' hσ' hp2 hpA hS0' _ hG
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
  have hincl : {D : Data n (tr.p n) | Exceptional D ∨ u < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)} ⊆
      (fun D i => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
        {D : Data n ((tr.affine tr.α tr.σ).p n) | Exceptional D ∨
          Real.exp (-(t / 2)) < postProb D (fun S θ v =>
            Cs * Real.sqrt (t / n) < dH (tr.affine tr.α tr.σ) n D S θ v)} := by
    intro D hD
    have hDeq : affineY (tr.α n) (tr.σ n) (scaleY (tr.α n) (tr.σ n) D) = D :=
      affineY_scaleY (hσ n).ne' _ D
    show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨ _
    rcases hD with hD | hD
    · left
      rw [← exceptional_affineY (hσ n) (tr.α n), hDeq]; exact hD
    · right
      have key := postProb_affineY hn0 (hσ n) (tr.α n) (scaleY (tr.α n) (tr.σ n) D)
        (fun S θ v => epsN M n < dH tr n D S θ v)
      rw [hDeq] at key
      have hd := dH_affine tr tr.α tr.σ n hn0 (hσ n) (scaleY (tr.α n) (tr.σ n) D)
      rw [hDeq] at hd
      have e2 : (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) => epsN M n < dH tr n D S θ v) =
          fun S θ v => Cs * Real.sqrt (t / n) <
            dH (tr.affine tr.α tr.σ) n (scaleY (tr.α n) (tr.σ n) D) S θ v := by
        funext S θ v
        rw [heps, hd S θ v]
        rfl
      have key' : postProb D (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) =>
          epsN M n < dH tr n D S θ v) = postProb (scaleY (tr.α n) (tr.σ n) D) (fun S θ v =>
            Cs * Real.sqrt (t / n) < dH (tr.affine tr.α tr.σ) n (scaleY (tr.α n) (tr.σ n) D) S θ v) := by
        rw [key, e2]
        rfl
      have hlt : Real.exp (-(t / 2)) < postProb D (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) =>
          epsN M n < dH tr n D S θ v) :=
        calc Real.exp (-(t / 2)) = u ^ 2 := hexp
          _ ≤ u := by nlinarith
          _ < _ := hD
      rw [key'] at hlt
      exact hlt
  -- the measure chain
  have hmeas : Measurable (fun (D : Data n (tr.p n)) (i : Fin n) =>
      ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) := by fun_prop
  have h1 : tr.iidLaw n {D : Data n (tr.p n) | Exceptional D ∨
      u < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)} ≤
      (tr.affine tr.α tr.σ).iidLaw n {D : Data n ((tr.affine tr.α tr.σ).p n) | Exceptional D ∨
        Real.exp (-(t / 2)) < postProb D (fun S θ v =>
          Cs * Real.sqrt (t / n) < dH (tr.affine tr.α tr.σ) n D S θ v)} :=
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

/-- **Theorem 1 (`thm:th-dist`), consistency of the fitted density.** Paper `03_theory.tex` (954a81f1) l.229–237;
quotation and reading conventions in the module docstring of `ThmD/Statement.lean`. Statement frozen at e91b0c75;
LOCK v1.1 (`a:th-bs` = `BoundedSNR`, constant `κ̄` in place of `b̄`): see `Lean/CP1_v1.1.md`. -/
theorem thm_th_dist (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  classical
  obtain ⟨cH, hcH, M0, hM0, N, hN⟩ := thm_th_dist_window s A L cψ κbar hA hL hcψ hκ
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

end SmcBvs
