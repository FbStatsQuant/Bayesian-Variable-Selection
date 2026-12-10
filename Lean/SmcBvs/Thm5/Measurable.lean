import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.ListCatCore
import SmcBvs.Dist.Dist1.Meas

/-!
# Theorem 5, module C1 (part 1): scores measurable in the data; discrete measurability; `Calib` pieces

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, paragraph "Joint measurability used in Lemma `A7:lemM`"
(l.91–108), extending Lemma `A6:lem12` (`appendix/A6_thm4.tex`) from (calibration, stream) at fixed data to
(data, calibration, stream). The run itself is treated in `Thm5/MeasurableRun.lean`.

## Interface (exported; namespace `SmcBvs.T5`)
* `DMeas f` — `f : Ω → α` has countable range and measurable fibres (measurability for the discrete σ-algebra
  on the values actually taken). Closure: `DMeas.const`, `.comp`, `.prod`, `.bind`, `.measurable_bind`,
  `.of_measurable`, `.measurable`, `.preimage`, `.congr`.
* **Scores (Target 1).** `measurable_mS`, `measurable_rRatio`, `measurable_modelPrior`, `measurable_gamma0`,
  `measurable_Z0bar`, `measurable_pi0`, `measurable_dFunc`, `measurable_gammaPhi` (jointly in `(D, φ)`),
  `measurable_oProb` (jointly in `(D, φ)`), `measurable_piPost`, `measurable_pipPost`, `measurable_Zev`,
  `measurable_Kc`, `measurable_wPrior_pret`, `measurable_eBlock`, `measurable_FTable`, `measurable_D0Table`,
  `measurable_hRec`, `measurableSet_mem_Omega`, `measurableSet_validData`.
* **`Calib` pieces.** `mkCal ξ L N hN : Calib`, `measurable_mkCal`, `measurable_calT`, `measurable_calL`,
  `measurable_calN`, and the gluing theorem `measurable_of_pieces`: a map on `X × Calib × (ℕ → ℝ)` is measurable
  as soon as its restriction to each piece `T = k+1`, `L`, `N = N'+1` (parametrised by the grid `ξ`) is.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory Finset

namespace SmcBvs
namespace T5

/-! ## 0. Discrete measurability -/

/-- `f` takes countably many values, each on a measurable set: `f` is measurable for the discrete σ-algebra
on its (countable) range. This is the form in which the discrete history of the run is measurable. -/
def DMeas {Ω α : Type*} [MeasurableSpace Ω] (f : Ω → α) : Prop :=
  (Set.range f).Countable ∧ ∀ a, MeasurableSet (f ⁻¹' {a})

namespace DMeas

theorem preimage {Ω α : Type*} [MeasurableSpace Ω] {f : Ω → α} (hf : DMeas f) (s : Set α) :
    MeasurableSet (f ⁻¹' s) := by
  have e : f ⁻¹' s = ⋃ a ∈ (Set.range f ∩ s), f ⁻¹' {a} := by
    ext ω
    simp only [Set.mem_preimage, Set.mem_iUnion, Set.mem_singleton_iff, Set.mem_inter_iff, Set.mem_range,
      exists_prop]
    constructor
    · intro h; exact ⟨f ω, ⟨⟨ω, rfl⟩, h⟩, rfl⟩
    · rintro ⟨a, ⟨-, ha⟩, rfl⟩; exact ha
  rw [e]
  exact MeasurableSet.biUnion (hf.1.mono Set.inter_subset_left) fun a _ => hf.2 a

theorem measurable {Ω α : Type*} [MeasurableSpace Ω] [MeasurableSpace α] {f : Ω → α} (hf : DMeas f) :
    Measurable f :=
  fun s _ => hf.preimage s

theorem of_measurable {Ω α : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSingletonClass α]
    [Countable α] {f : Ω → α} (hf : Measurable f) : DMeas f :=
  ⟨Set.to_countable _, fun a => hf (measurableSet_singleton a)⟩

theorem const {Ω α : Type*} [MeasurableSpace Ω] (a : α) : DMeas fun _ : Ω => a := by
  classical
  refine ⟨(Set.countable_singleton a).mono Set.range_const_subset, fun b => ?_⟩
  rw [Set.preimage_const]
  split_ifs
  · exact MeasurableSet.univ
  · exact MeasurableSet.empty

theorem congr {Ω α : Type*} [MeasurableSpace Ω] {f g : Ω → α} (hf : DMeas f) (h : ∀ ω, f ω = g ω) :
    DMeas g := by
  have : f = g := funext h
  exact this ▸ hf

theorem comp {Ω α β : Type*} [MeasurableSpace Ω] {f : Ω → α} (hf : DMeas f) (g : α → β) :
    DMeas fun ω => g (f ω) :=
  ⟨(hf.1.image g).mono (by rintro _ ⟨ω, rfl⟩; exact ⟨f ω, ⟨ω, rfl⟩, rfl⟩),
    fun b => hf.preimage (g ⁻¹' {b})⟩

theorem prod {Ω α β : Type*} [MeasurableSpace Ω] {f : Ω → α} {g : Ω → β} (hf : DMeas f) (hg : DMeas g) :
    DMeas fun ω => (f ω, g ω) := by
  refine ⟨(hf.1.prod hg.1).mono (by rintro _ ⟨ω, rfl⟩; exact ⟨⟨ω, rfl⟩, ⟨ω, rfl⟩⟩), fun ab => ?_⟩
  have e : (fun ω => (f ω, g ω)) ⁻¹' {ab} = f ⁻¹' {ab.1} ∩ g ⁻¹' {ab.2} := by
    ext ω
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_inter_iff, Prod.ext_iff]
  rw [e]
  exact (hf.2 _).inter (hg.2 _)

private theorem preimage_bind {Ω α β : Type*} (f : Ω → α) (h : α → Ω → β) (s : Set β) :
    (fun ω => h (f ω) ω) ⁻¹' s = ⋃ a ∈ Set.range f, f ⁻¹' {a} ∩ h a ⁻¹' s := by
  ext ω
  simp only [Set.mem_preimage, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_singleton_iff, Set.mem_range,
    exists_prop]
  constructor
  · intro hω; exact ⟨f ω, ⟨ω, rfl⟩, rfl, hω⟩
  · rintro ⟨a, -, rfl, hω⟩; exact hω

/-- Composition along a discretely measurable selector: the draw `h a` used depends on the discrete value
`a = f ω` (the history), and is measurable for each fixed `a`. -/
theorem bind {Ω α β : Type*} [MeasurableSpace Ω] {f : Ω → α} (hf : DMeas f) (h : α → Ω → β)
    (hh : ∀ a, DMeas (h a)) : DMeas fun ω => h (f ω) ω := by
  refine ⟨(hf.1.biUnion fun a _ => (hh a).1).mono ?_, fun b => ?_⟩
  · rintro _ ⟨ω, rfl⟩
    exact Set.mem_iUnion₂.2 ⟨f ω, ⟨ω, rfl⟩, ⟨ω, rfl⟩⟩
  · rw [preimage_bind]
    exact MeasurableSet.biUnion hf.1 fun a _ => (hf.2 a).inter ((hh a).2 b)

theorem measurable_bind {Ω α γ : Type*} [MeasurableSpace Ω] [MeasurableSpace γ] {f : Ω → α} (hf : DMeas f)
    (h : α → Ω → γ) (hh : ∀ a, Measurable (h a)) : Measurable fun ω => h (f ω) ω := by
  intro s hs
  rw [preimage_bind]
  exact MeasurableSet.biUnion hf.1 fun a _ => (hf.2 a).inter (hh a hs)

end DMeas

/-- A finite list sum of measurable functions. -/
theorem measurable_list_sum_map {Ω β : Type*} [MeasurableSpace Ω] (l : List β) (g : β → Ω → ℝ)
    (hg : ∀ b, Measurable (g b)) : Measurable fun ω => (l.map fun b => g b ω).sum := by
  induction l with
  | nil => simpa using (measurable_const : Measurable fun _ : Ω => (0 : ℝ))
  | cons b l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Measurable.add (hg b) ih

/-- Measurability by a countable measurable cover on whose pieces the map agrees with measurable maps. -/
theorem measurable_of_cover {Ω γ ι : Type*} [MeasurableSpace Ω] [MeasurableSpace γ] [Countable ι]
    (P : ι → Set Ω) (hP : ∀ i, MeasurableSet (P i)) (hcov : ∀ ω, ∃ i, ω ∈ P i) (f : Ω → γ)
    (g : ι → Ω → γ) (hg : ∀ i, Measurable (g i)) (hfg : ∀ i ω, ω ∈ P i → f ω = g i ω) : Measurable f := by
  intro s hs
  have e : f ⁻¹' s = ⋃ i, P i ∩ g i ⁻¹' s := by
    ext ω
    simp only [Set.mem_preimage, Set.mem_iUnion, Set.mem_inter_iff]
    constructor
    · intro h
      obtain ⟨i, hi⟩ := hcov ω
      exact ⟨i, hi, hfg i ω hi ▸ h⟩
    · rintro ⟨i, hi, h⟩
      exact (hfg i ω hi).symm ▸ h
  rw [e]
  exact MeasurableSet.iUnion fun i => (hP i).inter (hg i hs)

/-! ## 1. Scores are measurable in the data -/

section Matrices

private theorem meas_mul_entry {α : Type*} [MeasurableSpace α] {l m k : Type*} [Fintype m]
    (A : α → Matrix l m ℝ) (B : α → Matrix m k ℝ) (hA : ∀ i j, Measurable fun x => A x i j)
    (hB : ∀ i j, Measurable fun x => B x i j) : ∀ i j, Measurable fun x => (A x * B x) i j := fun i j => by
  simp only [Matrix.mul_apply]
  exact Finset.measurable_sum _ fun r _ => (hA i r).mul (hB r j)

private theorem meas_mulVec {α : Type*} [MeasurableSpace α] {m k : Type*} [Fintype k]
    (M : α → Matrix m k ℝ) (v : α → k → ℝ) (hM : ∀ i j, Measurable fun x => M x i j)
    (hv : ∀ j, Measurable fun x => v x j) : ∀ i, Measurable fun x => (M x *ᵥ v x) i := fun i => by
  simp only [Matrix.mulVec, dotProduct]
  exact Finset.measurable_sum _ fun j _ => (hM i j).mul (hv j)

private theorem meas_dot {α : Type*} [MeasurableSpace α] {k : Type*} [Fintype k] (v w : α → k → ℝ)
    (hv : ∀ j, Measurable fun x => v x j) (hw : ∀ j, Measurable fun x => w x j) :
    Measurable fun x => v x ⬝ᵥ w x := by
  simp only [dotProduct]
  exact Finset.measurable_sum _ fun j _ => (hv j).mul (hw j)

private theorem meas_inv_entry {α : Type*} [MeasurableSpace α] {m : Type*} [Fintype m] [DecidableEq m]
    (M : α → Matrix m m ℝ) (h : ∀ a b, Measurable fun x => M x a b) :
    ∀ a b, Measurable fun x => (M x)⁻¹ a b := fun a b => by
  simp only [Matrix.inv_def, Matrix.smul_apply, smul_eq_mul, Ring.inverse_eq_inv, Matrix.adjugate_apply]
  refine (D1.meas_det M h).inv.mul (D1.meas_det _ fun i j => ?_)
  simp only [Matrix.updateRow_apply]
  by_cases hi : i = b
  · simp only [if_pos hi]; exact measurable_const
  · simp only [if_neg hi]; exact h i j

end Matrices

variable {n p : ℕ}

theorem measurableSet_mem_Omega (S : Finset (Fin p)) : MeasurableSet {D : Data n p | S ∈ Omega D} :=
  D1.meas_mem_Omega S

theorem measurable_modelPrior (S : Finset (Fin p)) : Measurable fun D : Data n p => modelPrior D S :=
  D1.meas_modelPrior S

theorem measurable_pret : Measurable fun D : Data n p => pret D := D1.meas_pret

theorem measurable_Kc : Measurable fun D : Data n p => Kc D :=
  (measurable_from_nat (f := fun k : ℕ => capK n k)).comp D1.meas_pret

theorem measurable_wPrior_pret (k : ℕ) : Measurable fun D : Data n p => wPrior (pret D) k :=
  (measurable_from_nat (f := fun q : ℕ => wPrior q k)).comp D1.meas_pret

/-- The ridge determinant ratio `D_S` is measurable in the data. -/
theorem measurable_DS (S : Finset (Fin p)) : Measurable fun D : Data n p => DS D S := by
  have hA : ∀ i a, Measurable fun D : Data n p => Aof D S i a := fun i a => by
    simpa [Aof] using D1.meas_Xstd (n := n) i (a : Fin p)
  have hAt : ∀ a i, Measurable fun D : Data n p => (Aof D S)ᵀ a i := fun a i => by
    simpa [Matrix.transpose_apply] using hA i a
  have hG := meas_mul_entry (fun D : Data n p => (Aof D S)ᵀ) (fun D => Aof D S) hAt hA
  have hH : ∀ a b, Measurable fun D : Data n p => Hmat n (Aof D S) a b := fun a b => by
    simp only [Hmat, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    exact (measurable_const.mul (hG a b)).add measurable_const
  have hG1 : ∀ a b, Measurable fun D : Data n p => ((Aof D S)ᵀ * Aof D S + (1 : Matrix S S ℝ)) a b :=
    fun a b => by
    simp only [Matrix.add_apply]
    exact (hG a b).add measurable_const
  unfold DS Dfac
  exact (D1.meas_det _ hH).div (D1.meas_det _ hG1)

/-- The residual score `Q_S` is measurable in the data. -/
theorem measurable_QS (S : Finset (Fin p)) : Measurable fun D : Data n p => QS D S := by
  have hA : ∀ i a, Measurable fun D : Data n p => Aof D S i a := fun i a => by
    simpa [Aof] using D1.meas_Xstd (n := n) i (a : Fin p)
  have hAt : ∀ a i, Measurable fun D : Data n p => (Aof D S)ᵀ a i := fun a i => by
    simpa [Matrix.transpose_apply] using hA i a
  have hG := meas_mul_entry (fun D : Data n p => (Aof D S)ᵀ) (fun D => Aof D S) hAt hA
  have hH : ∀ a b, Measurable fun D : Data n p => Hmat n (Aof D S) a b := fun a b => by
    simp only [Hmat, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    exact (measurable_const.mul (hG a b)).add measurable_const
  have hHi := meas_inv_entry (fun D : Data n p => Hmat n (Aof D S)) hH
  have hY : ∀ i, Measurable fun D : Data n p => ystd D i := fun i => D1.meas_ystd i
  have hv := meas_mulVec (fun D : Data n p => (Aof D S)ᵀ) (fun D => ystd D) hAt hY
  have hw := meas_mulVec (fun D : Data n p => (Hmat n (Aof D S))⁻¹) (fun D => (Aof D S)ᵀ *ᵥ ystd D) hHi hv
  unfold QS Qscore
  exact (meas_dot _ _ hY hY).sub (measurable_const.mul (meas_dot _ _ hv hw))

/-- **`D ↦ m(S)` is measurable** (from the closed form `prop:closed`: ridge determinant and residual score). -/
theorem measurable_mS (S : Finset (Fin p)) : Measurable fun D : Data n p => mS D S := by
  unfold mS
  exact (measurable_const.mul ((measurable_DS S).pow_const _)).mul
    ((measurable_const.add (measurable_QS S)).pow_const _)

theorem measurable_rRatio (U : Finset (Fin p)) : Measurable fun D : Data n p => rRatio D U := by
  unfold rRatio
  exact (measurable_mS U).div (measurable_mS ∅)

/-- A sum over the data-dependent model space `Ω(D)` of measurable summands is measurable. -/
theorem measurable_sum_Omega (f : Data n p → Finset (Fin p) → ℝ) (hf : ∀ S, Measurable fun D => f D S) :
    Measurable fun D : Data n p => ∑ S ∈ Omega D, f D S := by
  classical
  have e : (fun D : Data n p => ∑ S ∈ Omega D, f D S) =
      fun D => ∑ S : Finset (Fin p), if S ∈ Omega D then f D S else 0 := by
    funext D
    rw [Finset.sum_ite_mem, Finset.univ_inter]
  rw [e]
  exact Finset.measurable_sum _ fun S _ => Measurable.ite (D1.meas_mem_Omega S) (hf S) measurable_const

theorem measurable_gamma0 (ss : SamplerSettings p) (S : Finset (Fin p)) :
    Measurable fun D : Data n p => gamma0 D ss S := by
  unfold gamma0
  exact (D1.meas_modelPrior S).mul (Finset.measurable_prod _ fun b _ => measurable_rRatio _)

theorem measurable_Z0bar (ss : SamplerSettings p) : Measurable fun D : Data n p => Z0bar D ss := by
  unfold Z0bar
  exact measurable_sum_Omega _ fun S => measurable_gamma0 ss S

theorem measurable_pi0 (ss : SamplerSettings p) (S : Finset (Fin p)) :
    Measurable fun D : Data n p => pi0 D ss S := by
  unfold pi0
  exact Measurable.ite (D1.meas_mem_Omega S) ((measurable_gamma0 ss S).div (measurable_Z0bar ss))
    measurable_const

theorem measurable_dFunc (ss : SamplerSettings p) (S : Finset (Fin p)) :
    Measurable fun D : Data n p => dFunc D ss S := by
  unfold dFunc
  exact (measurable_rRatio S).log.sub (Finset.measurable_sum _ fun b _ => (measurable_rRatio _).log)

/-- `γ_φ(S)` along measurable data and temperature maps. -/
theorem measurable_gammaPhi_comp {α : Type*} [MeasurableSpace α] (ss : SamplerSettings p) (S : Finset (Fin p))
    {Dw : α → Data n p} {φ : α → ℝ} (hD : Measurable Dw) (hφ : Measurable φ) :
    Measurable fun a => gammaPhi (Dw a) ss (φ a) S := by
  unfold gammaPhi
  exact Measurable.ite (hD (D1.meas_mem_Omega S)) (((measurable_gamma0 ss S).comp hD).mul
    (hφ.mul ((measurable_dFunc ss S).comp hD)).exp) measurable_const

/-- `o_j(S, φ)` along measurable data and temperature maps. -/
theorem measurable_oProb_comp {α : Type*} [MeasurableSpace α] (ss : SamplerSettings p) (j : Fin p)
    (S : Finset (Fin p)) {Dw : α → Data n p} {φ : α → ℝ} (hD : Measurable Dw) (hφ : Measurable φ) :
    Measurable fun a => oProb (Dw a) ss (φ a) j S := by
  unfold oProb
  exact (measurable_gammaPhi_comp ss _ hD hφ).div
    ((measurable_gammaPhi_comp ss _ hD hφ).add (measurable_gammaPhi_comp ss _ hD hφ))

/-- `γ_φ(S)` is jointly measurable in `(D, φ)`. -/
theorem measurable_gammaPhi (ss : SamplerSettings p) (S : Finset (Fin p)) :
    Measurable fun x : Data n p × ℝ => gammaPhi x.1 ss x.2 S :=
  measurable_gammaPhi_comp ss S measurable_fst measurable_snd

/-- `o_j(S, φ)` is jointly measurable in `(D, φ)`. -/
theorem measurable_oProb (ss : SamplerSettings p) (j : Fin p) (S : Finset (Fin p)) :
    Measurable fun x : Data n p × ℝ => oProb x.1 ss x.2 j S :=
  measurable_oProb_comp ss j S measurable_fst measurable_snd

theorem measurable_Zev : Measurable fun D : Data n p => Zev D := by
  unfold Zev
  exact measurable_sum_Omega _ fun S => (D1.meas_modelPrior S).mul (measurable_mS S)

/-- The posterior mass of any fixed predicate on models (e.g. `piPost`, `pipPost`). -/
theorem measurable_postProb_model (B : Finset (Fin p) → Prop) :
    Measurable fun D : Data n p => postProb D (fun S _ _ => B S) := by
  unfold postProb
  have h1 := D1.meas_postNum (n := n) (fun _ => fun S (_ : _ → ℝ) (_ : ℝ) => B S)
    (fun S => MeasurableSet.const (B S))
  have h2 := D1.meas_postNum (n := n) (fun _ => fun (_ : Finset (Fin p)) (_ : _ → ℝ) (_ : ℝ) => True)
    (fun S => by simp)
  exact (h1.div h2).ennreal_toReal

theorem measurable_piPost (S : Finset (Fin p)) : Measurable fun D : Data n p => piPost D S :=
  measurable_postProb_model (fun S' => S' = S)

theorem measurable_pipPost (j : Fin p) : Measurable fun D : Data n p => pipPost D j :=
  measurable_postProb_model (fun S => j ∈ S)

theorem measurable_eBlock (ss : SamplerSettings p) (b j : ℕ) :
    Measurable fun D : Data n p => eBlock D ss b j := by
  unfold eBlock
  have hs : MeasurableSet {D : Data n p | j ≤ Kc D} :=
    measurable_Kc (MeasurableSet.of_discrete (s := {k : ℕ | j ≤ k}))
  exact Measurable.ite hs (Finset.measurable_sum _ fun U _ => measurable_rRatio U) measurable_const

theorem measurable_FTable (ss : SamplerSettings p) :
    ∀ b k : ℕ, Measurable fun D : Data n p => FTable D ss b k
  | 0, k => by simp only [FTable]; exact measurable_const
  | b + 1, k => by
    simp only [FTable]
    exact Finset.measurable_sum _ fun j _ => (measurable_eBlock ss b j).mul (measurable_FTable ss b _)

theorem measurable_D0Table (ss : SamplerSettings p) : Measurable fun D : Data n p => D0Table D ss := by
  unfold D0Table
  exact (DMeas.of_measurable (measurable_Kc (n := n) (p := p))).measurable_bind
    (fun K D => ∑ k ∈ range (K + 1), wPrior (pret D) k * FTable D ss ss.J k)
    fun K => Finset.measurable_sum _ fun k _ => (measurable_wPrior_pret k).mul (measurable_FTable ss _ _)

/-- The recorded mark `h_j` of a fixed terminal record is measurable in the data. -/
theorem measurable_hRec (ss : SamplerSettings p) (L : ℕ) (j : Fin p)
    (ρs : TerminalRecord p (mStar p ss.B) L) : Measurable fun D : Data n p => hRec D ss L j ρs := by
  have h1 : ∀ S, Measurable fun D : Data n p => oProb D ss 1 j S := fun S =>
    measurable_oProb_comp ss j S measurable_id measurable_const
  have h2 : Measurable fun D : Data n p => ∑ v : Fin 4,
      oProb D ss 1 j (enterState (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j)) :=
    Finset.measurable_sum _ fun v _ => h1 _
  exact h2.const_mul (1 / 4 : ℝ)

theorem measurableSet_isConstVec_y : MeasurableSet {D : Data n p | IsConstVec (yraw D)} := by
  unfold IsConstVec
  simp only [Set.ofPred_forall]
  exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun k =>
    measurableSet_eq_fun (D1.meas_yraw i) (D1.meas_yraw k)

/-- Condition D is a measurable property of the data. -/
theorem measurableSet_validData : MeasurableSet {D : Data n p | ValidData D} := by
  unfold ValidData
  refine measurableSet_setOfPred.2 ?_
  refine Measurable.and measurable_const (Measurable.and measurable_const (Measurable.and ?_ ?_))
  · exact (measurableSet_setOfPred.1 measurableSet_isConstVec_y).not
  · exact Measurable.forall fun j => (measurableSet_setOfPred.1 (D1.meas_isConstVec j)).not

/-! ## 2. `Calib` and its countably many pieces -/

theorem measurable_sigma_mk {ι : Type*} {β : ι → Type*} [∀ i, MeasurableSpace (β i)] (i : ι) :
    Measurable (Sigma.mk (β := β) i) :=
  fun _ hs => MeasurableSpace.measurableSet_iInf.1 hs i

theorem measurable_of_sigma {ι : Type*} {β : ι → Type*} [∀ i, MeasurableSpace (β i)] {γ : Type*}
    [MeasurableSpace γ] {f : Sigma β → γ} (hf : ∀ i, Measurable fun b : β i => f ⟨i, b⟩) : Measurable f :=
  fun _ hs => MeasurableSpace.measurableSet_iInf.2 fun i => hf i hs

/-- The calibration with `T` stages, grid `ξ`, `L` burn-in rounds and `N` particles. -/
def mkCal {T : ℕ} (ξ : GridSpace T) (L N : ℕ) (hN : 1 ≤ N) : Calib := (⟨T, (ξ, L)⟩, ⟨N, hN⟩)

theorem measurable_mkCal (T L N : ℕ) (hN : 1 ≤ N) : Measurable fun ξ : GridSpace T => mkCal ξ L N hN :=
  ((measurable_sigma_mk (β := fun T : ℕ => GridSpace T × ℕ) T).comp
    (measurable_id.prodMk measurable_const)).prodMk measurable_const

theorem measurable_calT : Measurable fun c : Calib => calT c :=
  (measurable_of_sigma (β := fun T : ℕ => GridSpace T × ℕ) (f := fun g : GridL => glT g)
    fun i => (measurable_const : Measurable fun _ : GridSpace i × ℕ => i)).comp measurable_fst

theorem measurable_calL : Measurable fun c : Calib => calL c :=
  (measurable_of_sigma (β := fun T : ℕ => GridSpace T × ℕ) (f := fun g : GridL => glL g)
    fun i => (measurable_snd : Measurable fun b : GridSpace i × ℕ => b.2)).comp measurable_fst

theorem measurable_calN : Measurable fun c : Calib => calN c :=
  measurable_subtype_coe.comp measurable_snd

theorem measurable_gridAt (T t : ℕ) : Measurable fun ξ : GridSpace T => gridAt ξ t := by
  unfold gridAt
  by_cases h : t < T + 1
  · simp only [dif_pos h]
    exact (measurable_pi_apply _).comp measurable_subtype_coe
  · simp only [dif_neg h]
    exact measurable_const

/-- The uniform grid `ξ_t = t/(k+1)` (a point of `𝖦_{k+1}`). -/
def linGrid (k : ℕ) : GridSpace (k + 1) :=
  ⟨fun t => ((t : ℕ) : ℝ) / ((k : ℝ) + 1), by simp, by
    simp only [Fin.val_last]; push_cast; exact div_self (by positivity), fun a b hab => by
    exact (div_lt_div_iff_of_pos_right (by positivity)).2 (Nat.cast_lt.2 hab)⟩

/-- The grid of `g` if it has `T` stages, `ξ0` otherwise (the retraction onto the piece with `T` stages). -/
def gridRetract (T : ℕ) (ξ0 : GridSpace T) (g : GridL) : GridSpace T :=
  if h : g.1 = T then cast (congrArg GridSpace h) g.2.1 else ξ0

theorem gridRetract_self (T : ℕ) (ξ0 ξ : GridSpace T) (L : ℕ) : gridRetract T ξ0 ⟨T, (ξ, L)⟩ = ξ := by
  unfold gridRetract
  rw [dif_pos rfl]
  rfl

theorem measurable_gridRetract (T : ℕ) (ξ0 : GridSpace T) : Measurable (gridRetract T ξ0) := by
  refine measurable_of_sigma (β := fun T : ℕ => GridSpace T × ℕ) fun i => ?_
  by_cases h : i = T
  · have e : (fun b : GridSpace i × ℕ => gridRetract T ξ0 ⟨i, b⟩) =
        fun b => cast (congrArg GridSpace h) b.1 := by
      funext b
      exact dif_pos h
    rw [e]
    subst h
    exact measurable_fst
  · have e : (fun b : GridSpace i × ℕ => gridRetract T ξ0 ⟨i, b⟩) = fun _ => ξ0 := by
      funext b
      unfold gridRetract
      exact dif_neg h
    rw [e]
    exact measurable_const

/-- There is no grid with `0` stages, so every calibration has `T ≥ 1`. -/
theorem one_le_calT (c : Calib) : 1 ≤ calT c := by
  obtain ⟨⟨T, ξ, L⟩, N⟩ := c
  change 1 ≤ T
  rcases Nat.eq_zero_or_pos T with h | h
  · subst h
    exfalso
    have h0 := ξ.2.1
    have h1 := ξ.2.2.1
    have e : ξ.1 (Fin.last 0) = ξ.1 0 := rfl
    rw [e, h0] at h1
    exact zero_ne_one h1
  · exact h

/-- **Gluing over the pieces of `Calib`** (paper: "countable union of the pieces"). A map on
`X × Calib × (ℕ → ℝ)` is measurable if, for each `T = k+1`, `L` and `N = N'+1`, its restriction to the piece,
parametrised by the grid `ξ ∈ 𝖦_T`, is measurable in `(x, ξ, u)`. -/
theorem measurable_of_pieces {X γ : Type*} [MeasurableSpace X] [MeasurableSpace γ]
    (Φ : X × Calib × (ℕ → ℝ) → γ)
    (h : ∀ k L N : ℕ, Measurable fun q : X × GridSpace (k + 1) × (ℕ → ℝ) =>
      Φ (q.1, mkCal q.2.1 L (N + 1) (Nat.le_add_left 1 N), q.2.2)) : Measurable Φ := by
  have h1 : Measurable fun q : X × Calib × (ℕ → ℝ) => calT q.2.1 := measurable_calT.comp measurable_snd.fst
  have h2 : Measurable fun q : X × Calib × (ℕ → ℝ) => calL q.2.1 := measurable_calL.comp measurable_snd.fst
  have h3 : Measurable fun q : X × Calib × (ℕ → ℝ) => calN q.2.1 := measurable_calN.comp measurable_snd.fst
  refine measurable_of_cover (ι := ℕ × ℕ × ℕ)
    (fun i => (fun q : X × Calib × (ℕ → ℝ) => calT q.2.1) ⁻¹' {i.1 + 1} ∩
      ((fun q : X × Calib × (ℕ → ℝ) => calL q.2.1) ⁻¹' {i.2.1} ∩
        (fun q : X × Calib × (ℕ → ℝ) => calN q.2.1) ⁻¹' {i.2.2 + 1}))
    (fun i => (h1 (measurableSet_singleton _)).inter ((h2 (measurableSet_singleton _)).inter
      (h3 (measurableSet_singleton _)))) (fun q => ?_) Φ
    (fun i q => Φ (q.1, mkCal (gridRetract (i.1 + 1) (linGrid i.1) q.2.1.1) i.2.1 (i.2.2 + 1)
      (Nat.le_add_left 1 _), q.2.2))
    (fun i => ?_) (fun i q hq => ?_)
  · refine ⟨(calT q.2.1 - 1, calL q.2.1, calN q.2.1 - 1), ?_, ?_, ?_⟩
    · have := one_le_calT q.2.1
      change calT q.2.1 = calT q.2.1 - 1 + 1
      omega
    · change calL q.2.1 = calL q.2.1
      rfl
    · have := q.2.1.2.2
      change 1 ≤ calN q.2.1 at this
      change calN q.2.1 = calN q.2.1 - 1 + 1
      omega
  · exact (h i.1 i.2.1 i.2.2).comp (measurable_fst.prodMk
      (((measurable_gridRetract _ _).comp measurable_snd.fst.fst).prodMk measurable_snd.snd))
  · obtain ⟨k, L, N⟩ := i
    obtain ⟨x, ⟨⟨T, ξ, L'⟩, ⟨N', hN'⟩⟩, u⟩ := q
    obtain ⟨hT, hL, hN⟩ := hq
    change T = k + 1 at hT
    change L' = L at hL
    change N' = N + 1 at hN
    subst hT hL hN
    simp only [gridRetract_self, mkCal]

end T5
end SmcBvs
