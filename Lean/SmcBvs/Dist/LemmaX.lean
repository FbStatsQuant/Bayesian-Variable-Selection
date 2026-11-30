import SmcBvs.Dist.LemmaX.Defs
import SmcBvs.Dist.LemmaX.Good

/-!
# Lemma X: in-sample exponential core, fixed design (W3-DIST `lemmas/X.md` v0.4)

Source: `Theory_work/Wave3/W3-DIST/STATEMENT.md` §3 "Lemma X" and its proof `lemmas/X.md` §0–§7 (self-contained
modulo the locked [P1] T01 proof). Fixed design, Gaussian noise; under (E; M), (C; M′), (ND; c_D, m_n(t)) there are
`c, C, C′, M₀` and one `n₀` valid for every `t` in the range such that for `n ≥ n₀`, `M₀ log n ≤ t ≤ n^{1−κ₀}`, with
`d_t = s₀ + ⌈C′t/log n⌉`:
`P_ε[ Π(‖μ̂ − μ‖² > Cσ²t or |v/σ² − 1| > C√(t/n) or |S| > d_t | y) > e^{−ct} ] ≤ 2e^{−ct}`,
with `c = ½`, `C′ = 32` (X.md §7).

Lean form (lead-fixed statement, CP3; DECISIONS L-9):
* the instance used by DIST-1 (PROOF.md (R-d)): unit noise `σ* = 1`, zero intercept `α* = 0`, `κ₀ = ½`
  (so `t ≤ √n`); the data are `noiseData X β ε` (`yʳ = Xʳβ + ε`, `ε ∼ N_n(0, I)` = `stdGaussPi n`);
* no column of the design is constant in the sample (`p_ret = p`), the case DIST-1 uses on the design event;
  then `S₀ = supp θ* = supp β*` and the model space is over all `p` columns;
* a posterior draw is in the Lean standardised coordinates `(S, θ, v)` of `postProb`; in the response units of
  X.md, `μ̂ = s_y X_S θ` (`fitCent`) and the variance is `s_y² v` (`sigma2Orig`);
* constants depend only on `(s, A, M, M′, c_D)` (σ² = 1, κ₀ = ½ fixed), never on the design (uniform over
  designs: the quantifier over `p, X, β` is inside `∃ C M₀ n₀`);
* `P_ε` of the bad set is its outer measure (D3 convention).

Route (X.md): §1 Lemma V(a); §2 X1 noise event (N1)–(N3), consequences (E1)–(E4); §3 X4(b),(c) fractional
moment `λ = (4A+1)/(4A+2)` of the Bayes factors under (ND), Markov; §4 X4(a) sizes above `m_n(t)` ([P1] lem:num,
thm:Ta, proof of lem:den; contrast basis `U`, density `f₀`); §5 X3 small far models; §6 X2 good models (conditional
inverse-gamma law of `v`, conditional Gaussian law of `θ`); §7 assembly.

Structure (CP3 X0 skeleton).  The definitions `noiseData`, `suppF`, `badX` live in `Dist/LemmaX/Defs.lean`
(moved verbatim, to avoid an import cycle).  The sub-lemmas (all `sorry` except where stated) are in
`Dist/LemmaX/`: `Constants` (`Par`, §0 constants, `n₀` (a)–(g), `Setting`), `Contrast`, `Noise` (§2), `CondLaw`,
`P1` ([P1] results), `Moment` (§3), `SizeTail` (§4), `Far` (§5), `Good` (§6).  Below, `lemmaX` is proved from them
(§7 assembly: class partition of `Ω`, per-model slices `modelMass`, union bound for the outer measure).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs.LX

variable {n p : ℕ}

/-! ### Plumbing: model slices -/

theorem modelMass_mono (D : Data n p) (S : Finset (Fin p)) {E E' : DrawEvent p}
    (h : ∀ θ v, E S θ v → E' S θ v) : modelMass D S E ≤ modelMass D S E' := by
  classical
  unfold modelMass
  refine lintegral_mono fun v => lintegral_mono fun θ => ?_
  by_cases hE : E S θ v
  · simp [hE, h θ v hE]
  · simp [hE]

open Classical in
theorem modelMass_model_event (D : Data n p) (S : Finset (Fin p)) (φ : Finset (Fin p) → Prop) :
    modelMass D S (fun S' _ _ => φ S') = if φ S then modelMass D S (fun _ _ _ => True) else 0 := by
  classical
  by_cases hφ : φ S <;> simp [modelMass, hφ]

theorem postNum_le_univ (D : Data n p) (E : DrawEvent p) :
    postNum D E ≤ postNum D (fun _ _ _ => True) := by
  rw [postNum_eq_sum, postNum_eq_sum]
  exact Finset.sum_le_sum fun S _ => modelMass_mono D S fun _ _ _ => trivial

/-- `postProb` is subadditive over a four-fold cover, up to the good-model slice. -/
theorem postProb_le_of_slices (hn : 1 ≤ n) (D : Data n p) (E EH EM EF : DrawEvent p) {c : ℝ}
    (hc : 0 ≤ c)
    (h : ∀ S ∈ Omega D, modelMass D S E ≤ modelMass D S EH + modelMass D S EM + modelMass D S EF
        + ENNReal.ofReal c * modelMass D S (fun _ _ _ => True)) :
    postProb D E ≤ postProb D EH + postProb D EM + postProb D EF + c := by
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  set Z := postNum D (fun _ _ _ => True) with hZ
  have hsum : postNum D E ≤ postNum D EH + postNum D EM + postNum D EF + ENNReal.ofReal c * Z := by
    rw [postNum_eq_sum, postNum_eq_sum, postNum_eq_sum, postNum_eq_sum, hZ, postNum_eq_sum,
      Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum h
  have hdiv : postNum D E / Z ≤ postNum D EH / Z + postNum D EM / Z + postNum D EF / Z
      + ENNReal.ofReal c := by
    calc postNum D E / Z ≤ (postNum D EH + postNum D EM + postNum D EF + ENNReal.ofReal c * Z) / Z :=
          ENNReal.div_le_div_right hsum Z
      _ = _ := by
          rw [ENNReal.add_div, ENNReal.add_div, ENNReal.add_div,
            ENNReal.mul_div_cancel_right hpos.ne' hlt.ne]
  have hfin : ∀ E' : DrawEvent p, postNum D E' / Z ≠ ⊤ := fun E' => by
    refine ne_of_lt (lt_of_le_of_lt (ENNReal.div_le_div_right (postNum_le_univ D E') Z) ?_)
    rw [ENNReal.div_self hpos.ne' hlt.ne]; exact ENNReal.one_lt_top
  unfold postProb
  have h1 := ENNReal.toReal_mono (by
    exact ENNReal.add_ne_top.mpr ⟨ENNReal.add_ne_top.mpr ⟨ENNReal.add_ne_top.mpr
      ⟨hfin EH, hfin EM⟩, hfin EF⟩, ENNReal.ofReal_ne_top⟩) hdiv
  rwa [ENNReal.toReal_add (ENNReal.add_ne_top.mpr ⟨ENNReal.add_ne_top.mpr ⟨hfin EH, hfin EM⟩, hfin EF⟩)
    ENNReal.ofReal_ne_top, ENNReal.toReal_add (ENNReal.add_ne_top.mpr ⟨hfin EH, hfin EM⟩) (hfin EF),
    ENNReal.toReal_add (hfin EH) (hfin EM), ENNReal.toReal_ofReal hc] at h1

theorem supSize_eq_card (β : Fin p → ℝ) : supSize β = (suppF β).card := rfl

/-- **§7, deterministic part**: on `𝓔_t ∩ 𝓕₁ ∩ 𝓕₂`, `Π(Bad | y) ≤ e^{−1.5t} + e^{−t} + e^{−t} + 3e^{−t}`. -/
theorem postProb_bad_le {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hn1 : 1 ≤ n) (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) (hF1 : F1ev n p X β t ε) (hF2 : F2ev n p X β t ε) :
    postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) P.C 32 t) ≤
      Real.exp (-(3 / 2) * t) + Real.exp (-t) + Real.exp (-t) + 3 * Real.exp (-t) := by
  set D := noiseData X β ε with hD
  have hn3 : 3 ≤ n := by
    have h8 := (P.n0_spec h.n0_le).1
    have : (9 : ℝ) ≤ n := le_trans (by linarith [Real.add_one_le_exp (8 : ℝ)]) h8
    exact_mod_cast (by linarith : (3 : ℝ) ≤ n)
  have hsy : 0 < sy D := by
    have h2 := hC.E2.1
    by_contra hneg
    have h0 : sy D = 0 := le_antisymm (not_lt.mp hneg) (Real.sqrt_nonneg _)
    rw [h0] at h2; norm_num at h2
  set EH : DrawEvent p := fun S _ _ => mn n p β t < S.card with hEH
  set EM : DrawEvent p := fun S _ _ => (suppF β).card + ⌈32 * t / Real.log n⌉₊ < S.card ∧
    S.card ≤ mn n p β t with hEM
  set EF : DrawEvent p := fun S _ _ => S.card ≤ dt n (supSize β) t ∧ P.Lam * t < Lpop X β S with hEF
  have hH := sizeTail_det h hE hC hF1
  have hM : postProb D EM ≤ Real.exp (-t) := by
    have h1 := mid_det hn3 D hsy h.two_le_p (fun j => h.nonconst j) (h.suppF_mem_Omega ε)
      ⌈32 * t / Real.log n⌉₊ (mn n p β t) (min_le_left _ _)
    refine le_trans h1 ?_
    unfold F2ev at hF2
    rw [supSize_eq_card] at hF2
    exact hF2
  have hF := far_det h hE hC
  have hbad := postProb_le_of_slices hn1 D (badX D β (supSize β) P.C 32 t) EH EM EF
    (c := 3 * Real.exp (-t)) (by positivity) (by
      intro S hS
      have hmono : ∀ E' : DrawEvent p, (∀ θ v, badX D β (supSize β) P.C 32 t S θ v → E' S θ v) →
          modelMass D S (badX D β (supSize β) P.C 32 t) ≤ modelMass D S E' :=
        fun E' hE' => modelMass_mono D S hE'
      have hT : modelMass D S (badX D β (supSize β) P.C 32 t) ≤ modelMass D S (fun _ _ _ => True) :=
        modelMass_mono D S fun _ _ _ => trivial
      by_cases hd : S.card ≤ dt n (supSize β) t
      · by_cases hl : P.Lam * t < Lpop X β S
        · have hφ : S.card ≤ dt n (supSize β) t ∧ P.Lam * t < Lpop X β S := ⟨hd, hl⟩
          have : modelMass D S EF = modelMass D S (fun _ _ _ => True) := by
            rw [hEF, modelMass_model_event (φ := fun S' => S'.card ≤ dt n (supSize β) t ∧
              P.Lam * t < Lpop X β S') D S, if_pos hφ]
          exact le_add_right (le_add_left (this ▸ hT))
        · exact le_add_left (good_cond h hE hC hS hd (not_lt.mp hl))
      · by_cases hm : mn n p β t < S.card
        · have : modelMass D S EH = modelMass D S (fun _ _ _ => True) := by
            rw [hEH, modelMass_model_event (φ := fun S' => mn n p β t < S'.card) D S, if_pos hm]
          exact le_add_right (le_add_right (le_add_right (this ▸ hT)))
        · have hd' : (suppF β).card + ⌈32 * t / Real.log n⌉₊ < S.card := by
            have := not_le.mp hd; unfold dt at this; rwa [← supSize_eq_card]
          have hφ : (suppF β).card + ⌈32 * t / Real.log n⌉₊ < S.card ∧ S.card ≤ mn n p β t :=
            ⟨hd', not_lt.mp hm⟩
          have : modelMass D S EM = modelMass D S (fun _ _ _ => True) := by
            rw [hEM, modelMass_model_event (φ := fun S' => (suppF β).card + ⌈32 * t / Real.log n⌉₊ <
              S'.card ∧ S'.card ≤ mn n p β t) D S, if_pos hφ]
          exact le_add_right (le_add_right (le_add_left (this ▸ hT))))
  linarith [hbad]

/-- The assembly of `lemmaX` for `(n, p, X, β, t)` in the range: the measure bound. -/
theorem lemmaX_setting {P : Par} {n p : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    stdGaussPi n {ε | Real.exp (-(t / 2)) <
        postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) P.C 32 t)}
      ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
  have hN := P.n0_spec h.n0_le
  have h8 : Real.exp 8 ≤ n := hN.1
  have hn9 : (9 : ℝ) ≤ n := le_trans (by linarith [Real.add_one_le_exp (8 : ℝ)]) h8
  have hn1 : 1 ≤ n := by exact_mod_cast (by linarith : (1 : ℝ) ≤ n)
  have hlog : 1 ≤ Real.log n := by
    rw [Real.le_log_iff_exp_le (by linarith)]
    have := Real.exp_one_lt_d9
    linarith
  have ht16 : 16 ≤ t := by
    have := h.t_lo
    nlinarith [P.M0_ge]
  -- the three probability bounds
  have h1 := noise_prob h
  have h2 := F1_prob h
  have h3 := mid_prob h
  have hsub : {ε | Real.exp (-(t / 2)) <
        postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) P.C 32 t)} ⊆
      {ε | ¬ NoiseEv P n p X β t ε} ∪
        ({ε | ¬ F1ev n p X β t ε} ∪ {ε | NoiseEv P n p X β t ε ∧ ¬ F2ev n p X β t ε}) := by
    intro ε hε
    by_contra hnot
    simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_not, not_and] at hnot
    obtain ⟨hE, hF1, hF2⟩ := hnot
    have hF2' : F2ev n p X β t ε := hF2 hE
    have hC := noise_consequences h hE
    have := postProb_bad_le h hn1 hE hC hF1 hF2'
    have hexp : Real.exp (-(3 / 2) * t) ≤ Real.exp (-t) :=
      Real.exp_le_exp.mpr (by linarith)
    have h6 : 6 * Real.exp (-t) ≤ Real.exp (-(t / 2)) := by
      have e1 : Real.exp (-t) = Real.exp (-(t / 2)) * Real.exp (-(t / 2)) := by
        rw [← Real.exp_add]; congr 1; ring
      have e2 : Real.exp (-(t / 2)) ≤ Real.exp (-8) := Real.exp_le_exp.mpr (by linarith)
      have e3 : Real.exp (-8) * Real.exp 8 = 1 := by rw [← Real.exp_add]; simp
      have e4 : Real.exp (-8) ≤ 1 / 9 := by
        have : 0 < Real.exp (-8) := Real.exp_pos _
        have h9 : (9 : ℝ) ≤ Real.exp 8 := by linarith [Real.add_one_le_exp (8 : ℝ)]
        nlinarith
      have e5 := Real.exp_pos (-(t / 2))
      rw [e1]; nlinarith
    have hε' : Real.exp (-(t / 2)) <
        postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) P.C 32 t) := hε
    linarith
  calc stdGaussPi n _ ≤ stdGaussPi n ({ε | ¬ NoiseEv P n p X β t ε} ∪
        ({ε | ¬ F1ev n p X β t ε} ∪ {ε | NoiseEv P n p X β t ε ∧ ¬ F2ev n p X β t ε})) :=
        measure_mono hsub
    _ ≤ stdGaussPi n {ε | ¬ NoiseEv P n p X β t ε} + (stdGaussPi n {ε | ¬ F1ev n p X β t ε} +
          stdGaussPi n {ε | NoiseEv P n p X β t ε ∧ ¬ F2ev n p X β t ε}) :=
        (measure_union_le _ _).trans (add_le_add le_rfl (measure_union_le _ _))
    _ ≤ ENNReal.ofReal (5 * Real.exp (-t)) + (ENNReal.ofReal (Real.exp (-t)) +
          ENNReal.ofReal (Real.exp (-t))) := add_le_add h1 (add_le_add h2 h3)
    _ = ENNReal.ofReal (7 * Real.exp (-t)) := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity)]; congr 1; ring
    _ ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
        apply ENNReal.ofReal_le_ofReal
        have e1 : Real.exp (-t) = Real.exp (-(t / 2)) * Real.exp (-(t / 2)) := by
          rw [← Real.exp_add]; congr 1; ring
        have e2 : Real.exp (-(t / 2)) ≤ Real.exp (-8) := Real.exp_le_exp.mpr (by linarith)
        have e3 : Real.exp (-8) * Real.exp 8 = 1 := by rw [← Real.exp_add]; simp
        have e4 : Real.exp (-8) ≤ 1 / 9 := by
          have : 0 < Real.exp (-8) := Real.exp_pos _
          have h9 : (9 : ℝ) ≤ Real.exp 8 := by linarith [Real.add_one_le_exp (8 : ℝ)]
          nlinarith
        have e5 := Real.exp_pos (-(t / 2))
        rw [e1]; nlinarith

end SmcBvs.LX

namespace SmcBvs

variable {n p : ℕ}

/-- **Lemma X** (`STATEMENT.md` §3; X.md §0–§7), unit-noise instance, `c = ½`, `C′ = 32`. -/
theorem lemmaX (s : ℕ) {A M M' cD : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hM' : 0 ≤ M') (hcD : 0 < cD) :
    ∃ C M0 : ℝ, 0 < C ∧ 16 ≤ M0 ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      ∀ t : ℝ, M0 * Real.log n ≤ t → t ≤ Real.sqrt n →
      ∀ (p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ),
        2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A → supSize β ≤ s →
        (∀ j, ¬ IsConstVec (xcol (DX X) j)) →
        ∑ i, muVec (DX X) β i ^ 2 ≤ n * M →
        ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * M' →
        NDAvg n (Xmat (DX X)) (suppF β) cD (mcut n p (supSize β) (capK n p) t) →
        stdGaussPi n {ε | Real.exp (-(t / 2)) <
            postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) C 32 t)}
          ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
  let P : LX.Par := ⟨s, A, M, M', cD, hA, hM, hM', hcD⟩
  refine ⟨P.C, P.M0, P.C_pos, P.M0_ge, P.n0, fun n hn t ht0 ht1 p X β hp hpn hs hnc hmu hth hnd => ?_⟩
  exact LX.lemmaX_setting ⟨hn, ht0, ht1, hp, hpn, hs, hnc, hmu, hth, hnd⟩

end SmcBvs
