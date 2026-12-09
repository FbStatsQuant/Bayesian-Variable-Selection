import SmcBvs.Cor2.Statement
import SmcBvs.ThmD.NonVacuity
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2 (`cor:many`): non-vacuity witnesses (`Lean/CP1_cor2.md` §3)

The hypotheses of the three mains of `Cor2/Statement.lean` are jointly satisfiable, by laws where the conclusions say
something real. Two explicit witnesses on the full model `p_full = 3`, with ambient space `Ω n = Data n 3`, `Pstar n`
the full i.i.d. law of `(x, y)`, and `DnC n = candProjectData C` for the embedding `C = ![0, 1] : Fin 2 ↪ Fin 3`
(`cor2Emb`). Both are built from `u = (u₀, u₁, u₂, e) ∼ N(0, I₄)` (`stdGaussPi 4`).

* **W-NULL** (`null_target_witness`; null target, `s_𝒞 = 0`): `x = (u₀, u₁, u₂)`, `y = x₂ + e`. The candidates
  `{x₀, x₁}` leave out the only active predictor: `ε_𝒞 = u₂ + e ∼ N(0, 2)` is independent of `x_𝒞`, `β^𝒞 = 0`,
  `σ_𝒞² = 2`, `S₀^𝒞 = ∅`. Candidate A10 holds for every `s_𝒞`, A3–A6 for every admissible constant.
* **W-OV** (`omitted_predictor_witness`; omitted predictor, all three mains incl. (ii)(a)–(b)): `x₂ = u₀/2 + (√3/2) u₂`,
  `y = x₀ + x₂ + e`. The candidates `{x₀, x₁}` leave out `x₂`: `ε_𝒞 = (√3/2) u₂ + e ∼ N(0, 7/4)` is independent of
  `(x₀, x₁)`, `β^𝒞 = (3/2, 0) ≠ β*_𝒞 = (1, 0)` (omitted-variable bias), `σ_𝒞² = 7/4`, `S₀^𝒞 = {0}`; candidate A7′(a)
  with `φ = 1` (`Corr(x_𝒞) = I`), and A7′(b) from some `n_β` for every `C_β` (`b^𝒞_0 = 3/√7 > 0`, `t_{n,𝒞} → 0`);
  `BoundedSNR` holds from `κ̄ = 9/7` (equality).

Both candidate truths are instances of the family `trGen β0 σ0` (`p = 2`, `Pₓ = N(0, I₂)`, `α = 0`, `β = β0`, `σ = σ0`),
for which A9′ (`residual_gen`) and the candidate assumptions are proved once. The `SubGaussian`, `NoNearCollinearity`
and `Dimension` proofs reuse the instance `nvTruth` of `ThmD/NonVacuity.lean`.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real Finset Matrix

namespace SmcBvs

/-- The candidate embedding `C : Fin 2 ↪ Fin 3` selecting the coordinates `{0, 1}`. -/
def cor2Emb : Fin 2 ↪ Fin 3 :=
  ⟨fun j => ⟨j.1, by have := j.2; omega⟩, fun _ _ h => Fin.ext (Fin.mk.inj h)⟩

namespace Cor2NV

/-- The first two coordinates of a vector in `ℝ⁴`, as a vector in `ℝ²`. -/
def first2 (u : Fin 4 → ℝ) : Fin 2 → ℝ := ![u 0, u 1]

lemma measurable_first2 : Measurable first2 := by
  refine measurable_pi_iff.2 fun j => ?_
  fin_cases j
  · exact measurable_pi_apply 0
  · exact measurable_pi_apply 1

/-- Marginal of the first two coordinates of `N(0, I₄)` is `N(0, I₂)`. -/
lemma map_first2 : (stdGaussPi 4).map first2 = stdGaussPi 2 := by
  refine (Measure.pi_eq (μ := fun _ : Fin 2 => gaussianReal 0 (1 : NNReal))
    (μ' := (stdGaussPi 4).map first2) fun s hs => ?_).symm
  rw [Measure.map_apply measurable_first2 (MeasurableSet.univ_pi hs)]
  have hpre : first2 ⁻¹' (Set.univ.pi s) = Set.univ.pi (![s 0, s 1, Set.univ, Set.univ] : Fin 4 → Set ℝ) := by
    ext u
    simp only [Set.mem_preimage, Set.mem_pi, Set.mem_univ, true_implies, Fin.forall_fin_succ, first2]
    simp
  rw [hpre, stdGaussPi, Measure.pi_pi]
  simp [Fin.prod_univ_four, Fin.prod_univ_two]

/-- `(u₀, u₁)` is independent of `d u₂ + u₃` under `N(0, I₄)`. -/
lemma indep_first2_lin (d : ℝ) :
    IndepFun first2 (fun u : Fin 4 → ℝ => d * u 2 + u 3) (stdGaussPi 4) := by
  have hI : iIndepFun (fun (i : Fin 4) (u : Fin 4 → ℝ) => u i) (stdGaussPi 4) :=
    iIndepFun_pi (μ := fun _ : Fin 4 => gaussianReal 0 (1 : NNReal)) (X := fun _ y => y)
      (fun _ => measurable_id.aemeasurable)
  have h := hI.indepFun_finset ({0, 1} : Finset (Fin 4)) {2, 3} (by decide)
    (fun i => measurable_pi_apply i)
  have hφ : Measurable (fun g : ({0, 1} : Finset (Fin 4)) → ℝ =>
      (![g ⟨0, by simp⟩, g ⟨1, by simp⟩] : Fin 2 → ℝ)) := by
    refine measurable_pi_iff.2 fun j => ?_
    fin_cases j
    · exact measurable_pi_apply _
    · exact measurable_pi_apply _
  have hψ : Measurable (fun g : ({2, 3} : Finset (Fin 4)) → ℝ => d * g ⟨2, by simp⟩ + g ⟨3, by simp⟩) := by
    have h2 : Measurable (fun g : ({2, 3} : Finset (Fin 4)) → ℝ => g ⟨2, by simp⟩) := measurable_pi_apply _
    have h3 : Measurable (fun g : ({2, 3} : Finset (Fin 4)) → ℝ => g ⟨3, by simp⟩) := measurable_pi_apply _
    exact (h2.const_mul d).add h3
  exact h.comp hφ hψ


/-! ## The full row, the candidate row, and the candidate truth -/

/-- A full row `(x, y)` built from `u = (u₀, u₁, u₂, e) ∼ N(0, I₄)`:
`x = (u₀, u₁, a u₀ + b u₂)`, `y = γ x₀ + x₂ + e` (so `β* = (γ, 0, 1)`, `σ* = 1`). -/
def fullRow (γ a b : ℝ) (u : Fin 4 → ℝ) : (Fin 3 → ℝ) × ℝ :=
  (![u 0, u 1, a * u 0 + b * u 2], γ * u 0 + (a * u 0 + b * u 2) + u 3)

/-- The candidate row `(x_𝒞, y) = ((u₀, u₁), c u₀ + d u₂ + e)`. -/
def candRow (c d : ℝ) (u : Fin 4 → ℝ) : (Fin 2 → ℝ) × ℝ := (first2 u, c * u 0 + d * u 2 + u 3)

/-- The law of a full row. -/
def QFull (γ a b : ℝ) : Measure ((Fin 3 → ℝ) × ℝ) := (stdGaussPi 4).map (fullRow γ a b)

/-- The law of a candidate row. -/
def QGen (c d : ℝ) : Measure ((Fin 2 → ℝ) × ℝ) := (stdGaussPi 4).map (candRow c d)

lemma measurable_fullRow (γ a b : ℝ) : Measurable (fullRow γ a b) := by
  unfold fullRow
  refine Measurable.prodMk ?_ (by fun_prop)
  refine measurable_pi_iff.2 fun j => ?_
  fin_cases j
  · exact measurable_pi_apply 0
  · exact measurable_pi_apply 1
  · show Measurable fun u : Fin 4 → ℝ => a * u 0 + b * u 2
    fun_prop

lemma measurable_candRow (c d : ℝ) : Measurable (candRow c d) := by
  unfold candRow
  exact measurable_first2.prodMk (by fun_prop)

instance (γ a b : ℝ) : IsProbabilityMeasure (QFull γ a b) :=
  by unfold QFull; infer_instance

instance (c d : ℝ) : IsProbabilityMeasure (QGen c d) :=
  by unfold QGen; infer_instance

/-- The projection of a full row to the candidate row. -/
def projRow (z : (Fin 3 → ℝ) × ℝ) : (Fin 2 → ℝ) × ℝ := (fun j => z.1 (cor2Emb j), z.2)

lemma measurable_projRow : Measurable projRow := by
  unfold projRow
  refine Measurable.prodMk ?_ measurable_snd
  refine measurable_pi_iff.2 fun j => ?_
  exact (measurable_pi_apply (cor2Emb j)).comp measurable_fst

lemma projRow_fullRow (γ a b c : ℝ) (hc : γ + a = c) : projRow ∘ fullRow γ a b = candRow c b := by
  subst hc
  funext u
  refine Prod.ext ?_ ?_
  · funext j
    fin_cases j <;> rfl
  · simp [projRow, fullRow, candRow]; ring

lemma map_projRow (γ a b c : ℝ) (hc : γ + a = c) : (QFull γ a b).map projRow = QGen c b := by
  rw [QFull, Measure.map_map measurable_projRow (measurable_fullRow γ a b), projRow_fullRow γ a b c hc]
  rfl

/-- The full i.i.d. law of a data set. -/
def PstarGen (γ a b : ℝ) : ∀ n, Measure (Data n 3) := fun n => Measure.pi fun _ : Fin n => QFull γ a b

lemma law_gen (γ a b c : ℝ) (hc : γ + a = c) (n : ℕ) :
    (PstarGen γ a b n).map (candProjectData cor2Emb) = Measure.pi (fun _ : Fin n => QGen c b) := by
  have h := (measurePreserving_pi (fun _ : Fin n => QFull γ a b) (fun _ : Fin n => QGen c b)
    (f := fun _ => projRow) (fun _ => ⟨measurable_projRow, map_projRow γ a b c hc⟩)).map_eq
  exact h


lemma measurable_candProjectData {n pC pFull : ℕ} (C : Fin pC ↪ Fin pFull) :
    Measurable (candProjectData (n := n) C) := by
  refine measurable_pi_iff.2 fun i => Measurable.prodMk ?_ ?_
  · exact measurable_pi_iff.2 fun j =>
      (measurable_pi_apply (C j)).comp (measurable_fst.comp (measurable_pi_apply i))
  · exact measurable_snd.comp (measurable_pi_apply i)

lemma memLp_coord (j : Fin 2) : MemLp (fun x : Fin 2 → ℝ => x j) 2 (stdGaussPi 2) :=
  (nv_subGaussian (le_refl (1 : ℝ))).memLp_two 0 j

/-! ## The candidate residual, in the `Fin 2` world -/

/-- `ε_𝒞 = y - c x₀` on a candidate row. -/
def resC (c : ℝ) (z : (Fin 2 → ℝ) × ℝ) : ℝ := z.2 - c * z.1 0

lemma measurable_resC (c : ℝ) : Measurable (resC c) := by
  unfold resC; fun_prop

lemma resC_candRow (c d : ℝ) (u : Fin 4 → ℝ) : resC c (candRow c d u) = d * u 2 + u 3 := by
  simp [resC, candRow, first2]
  ring

lemma indep_resC (c d : ℝ) : IndepFun (Prod.fst : (Fin 2 → ℝ) × ℝ → Fin 2 → ℝ) (resC c) (QGen c d) := by
  have hI := indep_first2_lin d
  rw [indepFun_iff_map_prod_eq_prod_map_map measurable_first2.aemeasurable (by fun_prop)] at hI
  rw [indepFun_iff_map_prod_eq_prod_map_map measurable_fst.aemeasurable (measurable_resC c).aemeasurable]
  unfold QGen
  rw [Measure.map_map (measurable_fst.prodMk (measurable_resC c)) (measurable_candRow c d),
    Measure.map_map measurable_fst (measurable_candRow c d),
    Measure.map_map (measurable_resC c) (measurable_candRow c d)]
  have e1 : ((fun z => (z.1, resC c z)) ∘ candRow c d) = fun u => (first2 u, d * u 2 + u 3) := by
    funext u
    show (first2 u, resC c (candRow c d u)) = (first2 u, d * u 2 + u 3)
    rw [resC_candRow]
  have e3 : resC c ∘ candRow c d = fun u => d * u 2 + u 3 := by
    funext u
    simp only [Function.comp, resC_candRow]
  rw [e1, e3]
  exact hI

lemma map_resC (c d : ℝ) :
    (QGen c d).map (resC c) = gaussianReal 0 (NNReal.mk (d ^ 2 + 1) (by positivity)) := by
  unfold QGen
  rw [Measure.map_map (measurable_resC c) (measurable_candRow c d)]
  have e : resC c ∘ candRow c d = fun u => (![0, 0, d, 1] : Fin 4 → ℝ) ⬝ᵥ u := by
    funext u
    simp [Function.comp, resC_candRow, dotProduct, Fin.sum_univ_four]
  rw [e, stdGaussPi_map_dotProduct]
  congr 1
  apply NNReal.eq
  simp [dotProduct, Fin.sum_univ_four]
  ring

lemma map_fst_QGen (c d : ℝ) : (QGen c d).map Prod.fst = stdGaussPi 2 := by
  unfold QGen
  rw [Measure.map_map measurable_fst (measurable_candRow c d)]
  exact map_first2

/-! ## The candidate truth `trGen` -/

/-- Candidate truth with `p = 2`, `Pₓ = N(0, I₂)`, `α = 0`, `β = β0`, `σ = σ0`. -/
def trGen (β0 : Fin 2 → ℝ) (σ0 : ℝ) : TruthSeq where
  p := fun _ => 2
  Px := fun _ => stdGaussPi 2
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun _ => β0
  σ := fun _ => σ0

section Gen
variable (β0 : Fin 2 → ℝ) (σ0 : ℝ)

lemma mean_gen (n : ℕ) (j : Fin ((trGen β0 σ0).p n)) : (trGen β0 σ0).mean n j = 0 := integral_coord j

lemma covMat_gen (n : ℕ) : covMat (trGen β0 σ0) n = 1 := by
  ext j k
  simp only [covMat, Matrix.of_apply, Matrix.one_apply, mean_gen, sub_zero]
  split_ifs with h
  · subst h
    have h : ∫ x, x j * x j ∂(stdGaussPi ((trGen β0 σ0).p n)) = 1 := by
      simpa [sq] using integral_coord_sq (N := (trGen β0 σ0).p n) j
    exact h
  · exact integral_coord_mul j k h

lemma candRes_gen (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) (n : ℕ) :
    candRes (trGen β0 σ0) n = resC c := by
  refine funext fun (z : (Fin 2 → ℝ) × ℝ) => ?_
  show z.2 - (0 + ∑ j : Fin 2, z.1 j * β0 j) = z.2 - c * z.1 0
  simp [hβ]
  ring

/-- **A9′ for the witnesses.** -/
lemma residual_gen (γ a b c : ℝ) (hc : γ + a = c) (hβ : ∀ j, β0 j = if j = 0 then c else 0)
    (hσ0 : 0 < σ0) (hσ : σ0 ^ 2 = b ^ 2 + 1) :
    CandGaussianResidual (trGen β0 σ0) (fun _ => QGen c b) (fun n => Data n 3) (PstarGen γ a b)
      (fun _ => candProjectData cor2Emb) := by
  refine ⟨fun _ => (inferInstance : IsProbabilityMeasure (QGen c b)),
    fun _ => measurable_candProjectData cor2Emb, fun n => law_gen γ a b c hc n,
    fun _ => map_fst_QGen c b, fun n j => ?_, fun n => ?_, fun _ => hσ0, fun n => ?_, fun n => ?_⟩
  · refine (memLp_map_measure_iff (g := fun x : Fin 2 → ℝ => x j) ?_ measurable_fst.aemeasurable).1 ?_
    · rw [map_fst_QGen]; exact (measurable_pi_apply j).aestronglyMeasurable
    · rw [map_fst_QGen]; exact memLp_coord j
  · rw [covMat_gen]; simp
  · rw [candRes_gen β0 σ0 c hβ]
    exact indep_resC c b
  · rw [candRes_gen β0 σ0 c hβ]
    refine (map_resC c b).trans ?_
    congr 1
    apply NNReal.eq
    have h0 : (trGen β0 σ0).σ n = σ0 := rfl
    simp [h0, hσ]
    positivity


lemma dimension_gen {A : ℝ} (hA : 1 ≤ A) : Dimension (trGen β0 σ0) A :=
  ⟨fun n hn => (nv_dimension hA).bounds n hn⟩

lemma subGaussian_gen {L : ℝ} (hL : 1 ≤ L) : SubGaussian (trGen β0 σ0) L :=
  let h := nv_subGaussian hL
  ⟨h.memLp_two, h.var_pos, h.mgf_le⟩

lemma noNearCollinearity_gen {cψ : ℝ} : NoNearCollinearity (trGen β0 σ0) cψ :=
  ⟨(nv_noNearCollinearity (cψ := cψ)).lmin_ge⟩

lemma sd_gen (n : ℕ) (j : Fin ((trGen β0 σ0).p n)) : (trGen β0 σ0).sd n j = 1 := nv_sd n j

lemma signal_gen (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) (n : ℕ) :
    (trGen β0 σ0).signal n = fun x : Fin 2 → ℝ => c * x 0 := by
  refine funext fun (x : Fin 2 → ℝ) => ?_
  show ∑ j : Fin 2, x j * β0 j = c * x 0
  simp [hβ]
  ring

/-- `a:th-bs`: `Var(xᵀβ) = c² ≤ κ̄ σ²`. -/
lemma boundedSNR_gen (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) {κbar : ℝ}
    (hκ : c ^ 2 ≤ κbar * σ0 ^ 2) : BoundedSNR (trGen β0 σ0) κbar := by
  refine ⟨fun n => ?_⟩
  have hm : MemLp (fun x : Fin 2 → ℝ => c * x 0) 2 (stdGaussPi 2) := (memLp_coord 0).const_mul c
  have h1 : variance (fun x : Fin 2 → ℝ => x 0) (stdGaussPi 2) = 1 := nv_var 0 (0 : Fin 2)
  have hv : variance (fun x : Fin 2 → ℝ => c * x 0) (stdGaussPi 2) = c ^ 2 := by
    rw [variance_const_mul, h1, mul_one]
  rw [signal_gen β0 σ0 c hβ n]
  show evariance (fun x : Fin 2 → ℝ => c * x 0) (stdGaussPi 2) ≤ ENNReal.ofReal (κbar * σ0 ^ 2)
  rw [← hm.ofReal_variance_eq, hv]
  exact ENNReal.ofReal_le_ofReal hκ

/-- The support of `β0`, as a `Finset (Fin 2)`. -/
def S0two (β0 : Fin 2 → ℝ) : Finset (Fin 2) := by classical exact Finset.univ.filter fun j => β0 j ≠ 0

lemma S0_gen (n : ℕ) : (trGen β0 σ0).S0 n = S0two β0 := rfl

lemma S0_gen_zero (hβ : ∀ j, β0 j = 0) (n : ℕ) : (trGen β0 σ0).S0 n = ∅ := by
  have h : S0two β0 = ∅ := by
    classical
    refine Finset.eq_empty_iff_forall_notMem.2 fun j hj => ?_
    simp [S0two, hβ] at hj
  exact (S0_gen β0 σ0 n).trans h

lemma S0_gen_one (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) (hc : c ≠ 0) (n : ℕ) :
    (trGen β0 σ0).S0 n = ({0} : Finset (Fin 2)) := by
  have h : S0two β0 = ({0} : Finset (Fin 2)) := by
    classical
    ext j
    simp only [S0two, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, hβ]
    by_cases h : j = 0 <;> simp [h, hc]
  exact (S0_gen β0 σ0 n).trans h

lemma card_S0_gen_one (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) (hc : c ≠ 0) (n : ℕ) :
    ((trGen β0 σ0).S0 n).card = 1 := by
  rw [S0_gen_one β0 σ0 c hβ hc n]; rfl

lemma corr_gen (n : ℕ) (j k : Fin ((trGen β0 σ0).p n)) :
    (trGen β0 σ0).corr n j k = if j = k then 1 else 0 := by
  unfold TruthSeq.corr
  simp only [mean_gen, sd_gen, sub_zero, mul_one, div_one]
  split_ifs with h
  · subst h
    have h : ∫ x, x j * x j ∂(stdGaussPi ((trGen β0 σ0).p n)) = 1 := by
      simpa [sq] using integral_coord_sq (N := (trGen β0 σ0).p n) j
    exact h
  · exact integral_coord_mul j k h

lemma corrMat_gen (n : ℕ) (T : Finset (Fin ((trGen β0 σ0).p n))) : corrMat (trGen β0 σ0) n T = 1 := by
  ext j k
  simp only [corrMat, Matrix.of_apply, Matrix.one_apply, corr_gen]
  by_cases h : j = k
  · subst h; simp only [ite_true]
  · have h' : (j : Fin ((trGen β0 σ0).p n)) ≠ k := fun e => h (Subtype.ext e)
    simp [h, h']

lemma one_le_lambdaMin_gen (n : ℕ) (T : Finset (Fin ((trGen β0 σ0).p n))) (hT : T.Nonempty) :
    1 ≤ lambdaMin (corrMat (trGen β0 σ0) n T) := by
  have : Nonempty T := hT.to_subtype
  rw [corrMat_gen, le_lambdaMin_iff Matrix.isHermitian_one]
  intro w
  simp

lemma smallSetFloor_gen (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) (hc : c ≠ 0) (A : ℝ) :
    SmallSetFloor (trGen β0 σ0) A 1 := by
  refine ⟨fun n J _ _ => ?_⟩
  have hne : ((trGen β0 σ0).S0 n ∪ J).Nonempty := by
    have : 0 < ((trGen β0 σ0).S0 n).card := by rw [card_S0_gen_one β0 σ0 c hβ hc n]; norm_num
    exact (Finset.card_pos.1 this).mono Finset.subset_union_left
  simpa using one_le_lambdaMin_gen β0 σ0 n _ hne

end Gen

/-- `t_{n,2} → 0`: for every `C_β` and `b > 0` there is `n_β` with `C_β t_{n,2} ≤ b` for all `n ≥ n_β`. -/
lemma tNp_two_small (Cβ b : ℝ) (hb : 0 < b) : ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → Cβ * tNp n 2 ≤ b := by
  refine ⟨⌈(2 * Cβ ^ 2 / b ^ 2) ^ 2⌉₊ + 1, fun n hn => ?_⟩
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hn0 : (0 : ℝ) < n := by linarith
  have hnle : (2 * Cβ ^ 2 / b ^ 2) ^ 2 ≤ (n : ℝ) := by
    have h1 := Nat.le_ceil ((2 * Cβ ^ 2 / b ^ 2) ^ 2)
    have h2 : ((⌈(2 * Cβ ^ 2 / b ^ 2) ^ 2⌉₊ : ℕ) : ℝ) ≤ n := by
      exact_mod_cast (by omega : ⌈(2 * Cβ ^ 2 / b ^ 2) ^ 2⌉₊ ≤ n)
    linarith
  set s := Real.sqrt n with hs
  have hs_pos : 0 < s := Real.sqrt_pos.2 hn0
  have hss : s * s = n := Real.mul_self_sqrt hn0.le
  have hs_ge : 2 * Cβ ^ 2 / b ^ 2 ≤ s :=
    (le_abs_self _).trans (Real.abs_le_sqrt hnle)
  have htn : tNp n 2 = Real.sqrt (Real.log (2 * s) / n) := by simp [tNp, hs]
  have hq0 : 0 ≤ Real.log (2 * s) / n := by
    have : 1 ≤ 2 * s := by
      have : (1 : ℝ) ≤ s := by rw [hs]; exact Real.one_le_sqrt.2 hn1
      linarith
    exact div_nonneg (Real.log_nonneg this) hn0.le
  rw [htn]
  by_cases hC : Cβ ≤ 0
  · have : Cβ * Real.sqrt (Real.log (2 * s) / n) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hC (Real.sqrt_nonneg _)
    linarith
  · push Not at hC
    have hq : Real.log (2 * s) / n ≤ 2 / s := by
      rw [div_le_div_iff₀ hn0 hs_pos]
      have hlog := Real.log_le_sub_one_of_pos (by linarith : 0 < 2 * s)
      nlinarith [mul_le_mul_of_nonneg_right hlog hs_pos.le]
    have hcore : Cβ ^ 2 * (Real.log (2 * s) / n) ≤ b ^ 2 := by
      calc Cβ ^ 2 * (Real.log (2 * s) / n) ≤ Cβ ^ 2 * (2 / s) :=
            mul_le_mul_of_nonneg_left hq (sq_nonneg _)
        _ ≤ b ^ 2 := by
            rw [← mul_div_assoc, div_le_iff₀ hs_pos]
            have := (div_le_iff₀ (by positivity : (0 : ℝ) < b ^ 2)).1 hs_ge
            linarith
    have e : Cβ * Real.sqrt (Real.log (2 * s) / n) = Real.sqrt (Cβ ^ 2 * (Real.log (2 * s) / n)) := by
      rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hC.le]
    rw [e]
    calc Real.sqrt (Cβ ^ 2 * (Real.log (2 * s) / n)) ≤ Real.sqrt (b ^ 2) := Real.sqrt_le_sqrt hcore
      _ = b := Real.sqrt_sq hb.le

section Gen2
variable (β0 : Fin 2 → ℝ) (σ0 : ℝ)

lemma betaMinAt_gen (c : ℝ) (hβ : ∀ j, β0 j = if j = 0 then c else 0) (hc : 0 < c) (hσ0 : 0 < σ0)
    (Cβ : ℝ) : ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (trGen β0 σ0) 1 Cβ n := by
  obtain ⟨nβ, h⟩ := tNp_two_small Cβ (c / σ0) (div_pos hc hσ0)
  refine ⟨nβ, fun n hn j hj => ?_⟩
  have hj0 : j = (0 : Fin 2) := by
    rw [S0_gen_one β0 σ0 c hβ hc.ne' n] at hj
    exact Finset.mem_singleton.1 hj
  subst hj0
  have hbeff : (trGen β0 σ0).beff n (0 : Fin 2) = c / σ0 := by
    show |β0 0| * (trGen β0 σ0).sd n (0 : Fin 2) / σ0 = c / σ0
    have h := sd_gen β0 σ0 n (0 : Fin 2)
    simp only [h, hβ 0]
    simp [abs_of_pos hc]
  rw [hbeff, one_mul]
  exact h n hn

end Gen2

end Cor2NV


open Cor2NV

/-! ## W-NULL: a null target (`S₀^𝒞 = ∅`, `s_𝒞 = 0`)

Full model `p_full = 3`: `(x₁, x₂, x₃)` i.i.d. `N(0, 1)`, `y = x₃ + ε`, `ε ∼ N(0, 1)` independent of `x`
(`fullRow 0 0 1`). Candidates `𝒞 = {1, 2}` (`cor2Emb`): `ε_𝒞 = x₃ + ε ∼ N(0, 2)` is independent of `x_𝒞`,
`β^𝒞 = 0`, `σ_𝒞² = 2`. -/

/-- The candidate truth of W-NULL: `p = 2`, `Pₓ = N(0, I₂)`, `α = 0`, `β = 0`, `σ = √2`. -/
def trNull : TruthSeq where
  p := fun _ => 2
  Px := fun _ => stdGaussPi 2
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun _ _ => 0
  σ := fun _ => Real.sqrt 2

/-- The candidate row law of W-NULL: the law of `((x₁, x₂), y)`. -/
def QNull : ∀ n, Measure ((Fin (trNull.p n) → ℝ) × ℝ) := fun _ => QGen 0 1

/-- The full i.i.d. law of W-NULL on `Data n 3`. -/
def PstarNull : ∀ n, Measure (Data n 3) := PstarGen 0 0 1

lemma trNull_beta : ∀ j : Fin 2, (fun _ : Fin 2 => (0 : ℝ)) j = if j = 0 then (0 : ℝ) else 0 := fun j => by simp

lemma trNull_sigma : Real.sqrt 2 ^ 2 = 1 ^ 2 + 1 := by
  rw [Real.sq_sqrt (by norm_num)]; norm_num

lemma trNull_S0 (n : ℕ) : trNull.S0 n = ∅ :=
  S0_gen_zero (fun _ => (0 : ℝ)) (Real.sqrt 2) (fun _ => rfl) n

/-- **A9′ for W-NULL**, with the full i.i.d. law as ambient space and `DnC = candProjectData C`. -/
theorem null_candGaussianResidual :
    CandGaussianResidual trNull QNull (fun n => Data n 3) PstarNull (fun _ => candProjectData cor2Emb) :=
  residual_gen (fun _ => (0 : ℝ)) (Real.sqrt 2) 0 0 1 0 (by norm_num) trNull_beta (by positivity) trNull_sigma

/-- **W-NULL (non-vacuity of `cor_many_dist`, `cor_many_dist_window` with `s_𝒞 = 0`).** The candidate
Gaussian-residual assumption A9′ holds with a null candidate target (`S₀^𝒞 = ∅`, so `s_𝒞 = 0` and
`|S₀^𝒞| = 0`), and candidate A10, A3–A6 hold for every admissible constant. -/
theorem null_target_witness :
    CandGaussianResidual trNull QNull (fun n => Data n 3) PstarNull (fun _ => candProjectData cor2Emb) ∧
    (∀ sC : ℕ, Sparsity trNull sC) ∧ (∀ n : ℕ, (trNull.S0 n).card = 0) ∧
    (∀ A : ℝ, 1 ≤ A → Dimension trNull A) ∧ (∀ L : ℝ, 1 ≤ L → SubGaussian trNull L) ∧
    (∀ cψ : ℝ, 0 < cψ → NoNearCollinearity trNull cψ) ∧
    (∀ κbar : ℝ, 0 < κbar → BoundedSNR trNull κbar) := by
  refine ⟨null_candGaussianResidual, fun sC => ⟨fun n => ?_⟩, fun n => ?_, fun A hA => ?_,
    fun L hL => ?_, fun cψ _ => ?_, fun κbar hκ => ?_⟩
  · rw [trNull_S0]; simp
  · rw [trNull_S0]; simp
  · exact ⟨fun n hn => (dimension_gen (fun _ => (0 : ℝ)) (Real.sqrt 2) hA).bounds n hn⟩
  · have h := subGaussian_gen (fun _ => (0 : ℝ)) (Real.sqrt 2) hL
    exact ⟨h.memLp_two, h.var_pos, h.mgf_le⟩
  · exact ⟨(noNearCollinearity_gen (fun _ => (0 : ℝ)) (Real.sqrt 2) (cψ := cψ)).lmin_ge⟩
  · refine ⟨(boundedSNR_gen (fun _ => (0 : ℝ)) (Real.sqrt 2) 0 trNull_beta (κbar := κbar) ?_).var_le⟩
    rw [Real.sq_sqrt (by norm_num)]
    nlinarith

/-! ## W-OV: an omitted predictor (`β^𝒞 ≠ β*_𝒞`)

Full model `p_full = 3`: `u = (u₀, u₁, u₂, e) ∼ N(0, I₄)`, `x₀ = u₀`, `x₁ = u₁`, `x₂ = u₀/2 + (√3/2) u₂`
(so `Corr(x₀, x₂) = 1/2`, unit variances, `x₁` independent of `(x₀, x₂)`), `y = x₀ + x₂ + e`
(`fullRow 1 (1/2) (√3/2)`; `β* = (1, 0, 1)`, `σ* = 1`, `S₀ = {0, 2}`). Candidates `𝒞 = {0, 1}` (`cor2Emb`, `x₂`
left out): `E[x₂ ∣ x₀, x₁] = x₀/2`, so `ε_𝒞 = (√3/2) u₂ + e ∼ N(0, 7/4)` is independent of `(x₀, x₁)` and
`β^𝒞 = (3/2, 0) ≠ β*_𝒞 = (1, 0)` (omitted-variable bias), `σ_𝒞² = 7/4`, `S₀^𝒞 = {0}`. -/

/-- The candidate truth of W-OV: `p = 2`, `Pₓ = N(0, I₂)`, `α = 0`, `β = (3/2, 0)`, `σ = √7/2`. -/
def trOV : TruthSeq where
  p := fun _ => 2
  Px := fun _ => stdGaussPi 2
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun _ j => if j = 0 then 3 / 2 else 0
  σ := fun _ => Real.sqrt 7 / 2

/-- The candidate row law of W-OV: the law of `((x₀, x₁), y)`. -/
def QOV : ∀ n, Measure ((Fin (trOV.p n) → ℝ) × ℝ) := fun _ => QGen (3 / 2) (Real.sqrt 3 / 2)

/-- The full i.i.d. law of W-OV on `Data n 3`. -/
def PstarOV : ∀ n, Measure (Data n 3) := PstarGen 1 (1 / 2) (Real.sqrt 3 / 2)

lemma trOV_beta : ∀ j : Fin 2, (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) j = if j = 0 then 3 / 2 else 0 :=
  fun _ => rfl

lemma trOV_sigma : (Real.sqrt 7 / 2) ^ 2 = (Real.sqrt 3 / 2) ^ 2 + 1 := by
  rw [div_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num

lemma trOV_S0 (n : ℕ) : trOV.S0 n = ({0} : Finset (Fin 2)) :=
  S0_gen_one (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) (Real.sqrt 7 / 2) (3 / 2) trOV_beta
    (by norm_num) n

/-- **A9′ for W-OV**, with the full i.i.d. law as ambient space and `DnC = candProjectData C`. -/
theorem ov_candGaussianResidual :
    CandGaussianResidual trOV QOV (fun n => Data n 3) PstarOV (fun _ => candProjectData cor2Emb) :=
  residual_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) (Real.sqrt 7 / 2) 1 (1 / 2)
    (Real.sqrt 3 / 2) (3 / 2) (by norm_num) trOV_beta (by positivity) trOV_sigma

/-- **W-OV (non-vacuity of all three mains, including (ii)(a), (ii)(b)).** -/
theorem omitted_predictor_witness :
    CandGaussianResidual trOV QOV (fun n => Data n 3) PstarOV (fun _ => candProjectData cor2Emb) ∧
    (∀ sC : ℕ, 1 ≤ sC → Sparsity trOV sC) ∧ (∀ n : ℕ, (trOV.S0 n).card = 1) ∧
    (∀ A : ℝ, 1 ≤ A → Dimension trOV A) ∧ (∀ L : ℝ, 1 ≤ L → SubGaussian trOV L) ∧
    (∀ cψ : ℝ, 0 < cψ → NoNearCollinearity trOV cψ) ∧
    (∀ κbar : ℝ, 9 / 7 ≤ κbar → BoundedSNR trOV κbar) ∧
    (∀ A : ℝ, SmallSetFloor trOV A 1) ∧
    (∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt trOV 1 Cβ n) := by
  have hcard : ∀ n : ℕ, (trOV.S0 n).card = 1 := fun n => by rw [trOV_S0]; rfl
  refine ⟨ov_candGaussianResidual, fun sC hsC => ⟨fun n => (hcard n).le.trans hsC⟩, hcard,
    fun A hA => ?_, fun L hL => ?_, fun cψ _ => ?_, fun κbar hκ => ?_, fun A => ?_, fun Cβ => ?_⟩
  · exact ⟨fun n hn => (dimension_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0)
      (Real.sqrt 7 / 2) hA).bounds n hn⟩
  · have h := subGaussian_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) (Real.sqrt 7 / 2) hL
    exact ⟨h.memLp_two, h.var_pos, h.mgf_le⟩
  · exact ⟨(noNearCollinearity_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0)
      (Real.sqrt 7 / 2) (cψ := cψ)).lmin_ge⟩
  · refine ⟨(boundedSNR_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) (Real.sqrt 7 / 2) (3 / 2)
      trOV_beta (κbar := κbar) ?_).var_le⟩
    have h7 : (Real.sqrt 7 / 2) ^ 2 = 7 / 4 := by
      rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
    rw [h7]
    nlinarith
  · exact smallSetFloor_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) (Real.sqrt 7 / 2) (3 / 2)
      trOV_beta (by norm_num) A
  · exact betaMinAt_gen (fun j : Fin 2 => if j = 0 then (3 / 2 : ℝ) else 0) (Real.sqrt 7 / 2) (3 / 2)
      trOV_beta (by norm_num) (by positivity) Cβ

/-- `BoundedSNR trOV (9/7)`: `Var(xᵀβ^𝒞) = 9/4 = (9/7) σ_𝒞²` (equality). -/
theorem boundedSNR_OV : BoundedSNR trOV (9 / 7) := omitted_predictor_witness.2.2.2.2.2.2.1 _ le_rfl

end SmcBvs
