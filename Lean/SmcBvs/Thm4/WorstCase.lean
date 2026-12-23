import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.AbstractFeynmanKac
import SmcBvs.Thm4.WorstCaseCore

/-!
# Theorem 4, worst case: proof of `thm_smc_worst_case`

`thm_smc_worst_case_proof` proves the six conjuncts of `SmcBvs.thm_smc_worst_case` (`Proof.lean`).

* Conjuncts 1, 5, 6 (the whole class): an instance `inst : WorstCaseInstance E T` is turned into an
  `AbstractFK.Dynamics E E` (`dyn`), the finite history space `WCHist E T N` carries the discrete probability measure
  `histMeasure` with masses `wcPmf`, and `histRun` is an `AbstractFK.Flow.Run` of its flow on that space. Then
  `W = wcW` and `F.M = wcM`, and `AbstractFK.Dynamics.part1`, `part2_variance` and `evidence_B` give the claims.
  The conditional law of each generation (`Run.sample`) is the Markov property `markov` of the history law,
  proved from the tail-first factorisation `pathP_snoc` and the marginalisation `marginal`.
* Conjuncts 2, 3 (sharpness): `M = 1` uses a uniform two-point instance with `d = 0`; `1 < M` uses the two-state
  witness of `WorstCaseCore` (transported along `Fin 2 ≃ Bool`), whose `wcVar` and `wcProbLE` are identified with
  `WorstCaseCore.VarW` and `WorstCaseCore.probWle` by the head-first recursion `sum_headVal`.
* Conjunct 4: `WorstCaseCore.consequence_epsB`.
-/

noncomputable section

open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set Filter Topology

namespace SmcBvs.Thm4.WorstCase

/-! ## 1. Basic facts about the class -/

theorem nonempty_of_inst {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) :
    Nonempty E := by
  by_contra h
  rw [not_nonempty_iff] at h
  have h1 := inst.pi0_sum
  rw [Finset.univ_eq_empty, Finset.sum_empty] at h1
  exact zero_ne_one h1

theorem one_le_T {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) : 1 ≤ T := by
  rcases Nat.eq_zero_or_pos T with rfl | h
  · exfalso
    -- `Fin.last 0` and `0 : Fin 1` are definitionally equal; compare the two grid values directly.
    exact zero_ne_one (inst.grid.2.1.symm.trans inst.grid.2.2.1)
  · exact h

theorem wcG_pos {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x : E) :
    0 < wcG inst t x := Real.exp_pos _

/-! ## 2. The stage kernel and the tail-first factorisation of `wcPmf` -/

/-- One stage of a history: the ancestors and the moved population. -/
abbrev Step (E : Type) (N : ℕ) : Type := (Fin N → Fin N) × (Fin N → E)

/-- Multinomial resampling weights of stage `t + 1` on a population `x`. -/
def wts {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x : Fin N → E)
    (a : Fin N) : ℝ :=
  wcG inst (t + 1) (x a) / ∑ k, wcG inst (t + 1) (x k)

/-- The law of stage `t + 1` (ancestors, then moves by `K_{t+1}`) given the population `x`. -/
def kap {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x : Fin N → E)
    (s : Step E N) : ℝ :=
  ∏ i, wts inst t x (s.1 i) * inst.K (t + 1) (x (s.1 i)) (s.2 i)

theorem wts_nonneg {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ)
    (x : Fin N → E) (a : Fin N) : 0 ≤ wts inst t x a :=
  div_nonneg (wcG_pos inst _ _).le (Finset.sum_nonneg fun _ _ => (wcG_pos inst _ _).le)

theorem sum_wts {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ)
    (x : Fin N → E) (i : Fin N) : ∑ a, wts inst t x a = 1 := by
  have hpos : 0 < ∑ k, wcG inst (t + 1) (x k) :=
    Finset.sum_pos (fun k _ => wcG_pos inst _ _) ⟨i, Finset.mem_univ _⟩
  unfold wts
  rw [← Finset.sum_div, div_self hpos.ne']

theorem kap_nonneg {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ)
    (x : Fin N → E) (s : Step E N) : 0 ≤ kap inst t x s :=
  Finset.prod_nonneg fun _ _ => mul_nonneg (wts_nonneg inst _ _ _) (inst.K_nonneg _ _ _)

theorem kap_sum {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ)
    (x : Fin N → E) : ∑ s : Step E N, kap inst t x s = 1 := by
  calc ∑ s : Step E N, kap inst t x s
      = ∑ A : Fin N → Fin N, ∑ y : Fin N → E,
          ∏ i, (wts inst t x (A i) * inst.K (t + 1) (x (A i)) (y i)) :=
        Fintype.sum_prod_type _
    _ = ∑ A : Fin N → Fin N, ∏ i, wts inst t x (A i) := by
        refine Finset.sum_congr rfl fun A _ => ?_
        rw [WorstCaseCore.sum_prod_eq_prod_sum
          (fun i e => wts inst t x (A i) * inst.K (t + 1) (x (A i)) e)]
        refine Finset.prod_congr rfl fun i _ => ?_
        rw [← Finset.mul_sum, inst.K_row, mul_one]
    _ = ∏ _i : Fin N, ∑ a, wts inst t x a :=
        WorstCaseCore.sum_prod_eq_prod_sum (fun _ a => wts inst t x a)
    _ = 1 := Finset.prod_eq_one fun i _ => sum_wts inst t x i

/-- The product of the stage laws along `n` stages started at `x0`. -/
def pathP {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (x0 : Fin N → E) {n : ℕ}
    (w : Fin n → Step E N) : ℝ :=
  ∏ t : Fin n, kap inst t.1 (wcPop ((x0, w) : WCHist E n N) t.1) (w t)

theorem wcPmf_eq {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (h : WCHist E T N) :
    wcPmf inst h = (∏ i, inst.pi0 (h.1 i)) * pathP inst h.1 h.2 := rfl

theorem pathP_nonneg {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (x0 : Fin N → E) {n : ℕ} (w : Fin n → Step E N) : 0 ≤ pathP inst x0 w :=
  Finset.prod_nonneg fun _ _ => kap_nonneg inst _ _ _

theorem wcPop_snoc {E : Type} {n N : ℕ} (x0 : Fin N → E) (w : Fin n → Step E N) (b : Step E N)
    {t : ℕ} (ht : t ≤ n) :
    wcPop ((x0, (Fin.snoc w b : Fin (n + 1) → Step E N)) : WCHist E (n + 1) N) t =
      wcPop ((x0, w) : WCHist E n N) t := by
  by_cases h0 : t = 0
  · simp [wcPop, h0]
  · have h1 : t - 1 < n := by omega
    have h2 : t - 1 < n + 1 := by omega
    simp only [wcPop, h0, ite_false, dite_eq_left h1, dite_eq_left h2]
    have e : (⟨t - 1, h2⟩ : Fin (n + 1)) = Fin.castSucc ⟨t - 1, h1⟩ := Fin.ext rfl
    rw [e, Fin.snoc_castSucc]

theorem wcPop_snoc_last {E : Type} {n N : ℕ} (x0 : Fin N → E) (w : Fin n → Step E N)
    (b : Step E N) :
    wcPop ((x0, (Fin.snoc w b : Fin (n + 1) → Step E N)) : WCHist E (n + 1) N) (n + 1) = b.2 := by
  have h2 : n + 1 - 1 < n + 1 := by omega
  simp only [wcPop, Nat.add_one_ne_zero, ite_false, dite_eq_left h2]
  have e : (⟨n + 1 - 1, h2⟩ : Fin (n + 1)) = Fin.last n := Fin.ext (by simp)
  rw [e, Fin.snoc_last]

theorem pathP_snoc {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (x0 : Fin N → E) {n : ℕ} (w : Fin n → Step E N) (b : Step E N) :
    pathP inst x0 (Fin.snoc w b : Fin (n + 1) → Step E N) =
      pathP inst x0 w * kap inst n (wcPop ((x0, w) : WCHist E n N) n) b := by
  unfold pathP
  rw [Fin.prod_univ_castSucc]
  congr 1
  · refine Finset.prod_congr rfl fun t _ => ?_
    rw [Fin.val_castSucc, wcPop_snoc x0 w b t.2.le, Fin.snoc_castSucc]
  · rw [Fin.val_last, wcPop_snoc x0 w b le_rfl, Fin.snoc_last]

/-- The first `m` coordinates of a tuple. -/
def pre {α : Type} {n : ℕ} (m : ℕ) (h : m ≤ n) (w : Fin n → α) : Fin m → α :=
  fun i => w (Fin.castLE h i)

theorem sum_snoc {α : Type} [Fintype α] {n : ℕ} (F : (Fin (n + 1) → α) → ℝ) :
    ∑ w, F w = ∑ w : Fin n → α, ∑ b, F (Fin.snoc w b) := by
  rw [Finset.sum_comm, ← Fintype.sum_prod_type']
  exact (Fintype.sum_equiv (Fin.snocEquiv fun _ => α) _ _ fun _ => rfl).symm

theorem pre_snoc {α : Type} {m n : ℕ} (h : m ≤ n) (h' : m ≤ n + 1) (w : Fin n → α) (b : α) :
    pre m h' (Fin.snoc w b : Fin (n + 1) → α) = pre m h w := by
  funext i
  have e : Fin.castLE h' i = Fin.castSucc (Fin.castLE h i) := Fin.ext rfl
  simp only [pre]
  rw [e, Fin.snoc_castSucc]

/-- **Marginalisation.** Summing the later stages out of the path product. -/
theorem marginal {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (x0 : Fin N → E)
    (m : ℕ) : ∀ (n : ℕ) (h : m ≤ n) (f : (Fin m → Step E N) → ℝ),
      ∑ w : Fin n → Step E N, pathP inst x0 w * f (pre m h w) =
        ∑ v : Fin m → Step E N, pathP inst x0 v * f v := by
  intro n h
  induction n, h using Nat.le_induction with
  | base => intro f; rfl
  | succ n hmn ih =>
    intro f
    rw [sum_snoc]
    calc _ = ∑ w : Fin n → Step E N, pathP inst x0 w * f (pre m hmn w) *
            ∑ b, kap inst n (wcPop ((x0, w) : WCHist E n N) n) b := by
          refine Finset.sum_congr rfl fun w _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun b _ => ?_
          rw [pathP_snoc, pre_snoc hmn]
          ring
      _ = _ := by simp only [kap_sum, mul_one]; exact ih f

theorem pathP_sum {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (x0 : Fin N → E) (n : ℕ) : ∑ w : Fin n → Step E N, pathP inst x0 w = 1 := by
  have h := marginal inst x0 0 n (Nat.zero_le n) (fun _ => 1)
  simp only [mul_one] at h
  rw [h, Fintype.sum_unique]
  simp [pathP]

theorem wcPmf_nonneg {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (h : WCHist E T N) : 0 ≤ wcPmf inst h := by
  rw [wcPmf_eq]
  exact mul_nonneg (Finset.prod_nonneg fun i _ => (inst.pi0_pos _).le) (pathP_nonneg inst _ _)

/-- Sums over histories split into the start population and the stages. -/
theorem sum_wcPmf_mul {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (F : WCHist E T N → ℝ) :
    ∑ h : WCHist E T N, wcPmf inst h * F h =
      ∑ x0 : Fin N → E, (∏ i, inst.pi0 (x0 i)) *
        ∑ st : Fin T → Step E N, pathP inst x0 st * F (x0, st) := by
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun x0 _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun st _ => ?_
  rw [wcPmf_eq]
  ring

theorem wcPmf_sum {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) :
    ∑ h : WCHist E T N, wcPmf inst h = 1 := by
  have h := sum_wcPmf_mul (N := N) inst (fun _ => 1)
  simp only [mul_one, pathP_sum] at h
  rw [h]
  exact WorstCaseCore.sum_prod_eq_one _ inst.pi0_sum

/-! ## 3. The abstract dynamics of an instance -/

theorem law_ext {A : Type} [Fintype A] {p q : AbstractFK.Law A} (h : ∀ a, p.mass a = q.mass a) :
    p = q := by
  obtain ⟨mp, _, _⟩ := p
  obtain ⟨mq, _, _⟩ := q
  obtain rfl : mp = mq := funext h
  rfl

/-- `π₀` as a law. -/
def law0 {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) : AbstractFK.Law E :=
  ⟨inst.pi0, fun x => (inst.pi0_pos x).le, inst.pi0_sum⟩

/-- The tilt model `(π₀, d)` of an instance. -/
def model {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) : AbstractFK.Model E :=
  ⟨law0 inst, inst.pi0_pos, inst.d⟩

/-- The grid of an instance. -/
def grid' {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) : AbstractFK.Grid T :=
  ⟨one_le_T inst, inst.grid.1, inst.grid.2.1, inst.grid.2.2.1, inst.grid.2.2.2⟩

/-- The kernel `K_t(x, ·)` as a law. -/
def kerLaw {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x : E) :
    AbstractFK.Law E :=
  ⟨inst.K t x, inst.K_nonneg t x, inst.K_row t x⟩

theorem kerLaw_mass {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x y : E) :
    (kerLaw inst t x).mass y = inst.K t x y := rfl

theorem temp_eq {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) {t : ℕ} (ht : t ≤ T) :
    (grid' inst).temp t = gridAt inst.grid t := by
  unfold AbstractFK.Grid.temp gridAt
  rw [dite_eq_left (Nat.lt_succ_of_le ht)]
  exact congrArg inst.grid.1 (Fin.ext (Nat.min_eq_left ht))

theorem q_mass {E : Type} [Fintype E] [Nonempty E] {T : ℕ} (inst : WorstCaseInstance E T) (s : ℝ)
    (x : E) : ((model inst).q s).mass x = wcq inst.pi0 inst.d s x := by
  have e : ∀ y, Real.exp (s * (inst.d y - (model inst).b)) =
      Real.exp (s * inst.d y) * Real.exp (-(s * (model inst).b)) := by
    intro y; rw [← Real.exp_add]; congr 1; ring
  have hc : Real.exp (-(s * (model inst).b)) ≠ 0 := (Real.exp_pos _).ne'
  show inst.pi0 x * Real.exp (s * (inst.d x - (model inst).b)) /
      ∑ y, inst.pi0 y * Real.exp (s * (inst.d y - (model inst).b)) =
    inst.pi0 x * Real.exp (s * inst.d x) / ∑ y, inst.pi0 y * Real.exp (s * inst.d y)
  simp only [e, ← mul_assoc, ← Finset.sum_mul]
  exact mul_div_mul_right _ _ hc

/-- The instance as abstract dynamics: interior kernels `K_{i+1}`, terminal kernel `K_T`. -/
def dyn {E : Type} [Fintype E] [Nonempty E] {T : ℕ} (inst : WorstCaseInstance E T) :
    AbstractFK.Dynamics E E (model inst) (grid' inst) where
  K i := kerLaw inst (i.1 + 1)
  invariant i := by
    have hle : i.1 + 1 ≤ T := by have := i.2; omega
    apply law_ext
    intro y
    show ∑ x, ((model inst).q ((grid' inst).temp (i.1 + 1))).mass x * inst.K (i.1 + 1) x y =
      ((model inst).q ((grid' inst).temp (i.1 + 1))).mass y
    simp only [q_mass, temp_eq inst hle]
    exact inst.K_inv (i.1 + 1) (by omega) hle y
  KT := kerLaw inst T

/-- The tag of generation `s`: interior (`inl`) before the horizon, terminal (`inr`) after. -/
def tagAt {E : Type} (T s : ℕ) (e : E) : E ⊕ E := if s < T then Sum.inl e else Sum.inr e

/-- The particle trajectory of a history. -/
def parts {E : Type} {T N : ℕ} (ω : WCHist E T N) : AbstractFK.Flow.Population (fun _ => E ⊕ E) N :=
  fun t i => tagAt T t (wcPop ω t i)

theorem G_inl {E : Type} [Fintype E] [Nonempty E] {T : ℕ} (inst : WorstCaseInstance E T) {t : ℕ}
    (ht : t < T) (e : E) :
    (dyn inst).flow.G t (Sum.inl e) =
      Real.exp (-((model inst).b * (gridAt inst.grid (t + 1) - gridAt inst.grid t))) *
        wcG inst (t + 1) e := by
  show Real.exp (((grid' inst).temp (t + 1) - (grid' inst).temp t) * (inst.d e - (model inst).b)) = _
  rw [temp_eq inst (Nat.succ_le_of_lt ht), temp_eq inst ht.le]
  unfold wcG
  rw [← Real.exp_add, Nat.add_sub_cancel]
  congr 1
  ring

theorem K_inl {E : Type} [Fintype E] [Nonempty E] {T : ℕ} (inst : WorstCaseInstance E T) {t : ℕ}
    (ht : t < T) (e : E) :
    (dyn inst).flow.K t (Sum.inl e) = (kerLaw inst (t + 1) e).map (tagAt T (t + 1)) := by
  show (if hi : t < T - 1 then ((dyn inst).K ⟨t, hi⟩ e).map Sum.inl
    else ((dyn inst).KT e).map Sum.inr) = _
  split_ifs with hi
  · have htag : tagAt (E := E) T (t + 1) = Sum.inl := funext fun e' => ite_eq_left (by omega)
    rw [htag]
    rfl
  · have hT : t + 1 = T := by omega
    have htag : tagAt (E := E) T (t + 1) = Sum.inr := funext fun e' => ite_eq_right (by omega)
    rw [htag]
    show (kerLaw inst T e).map Sum.inr = (kerLaw inst (t + 1) e).map Sum.inr
    rw [hT]

theorem z_parts {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (ω : WCHist E T N) : ∀ n, n ≤ T → (dyn inst).flow.z (parts ω) n =
      Real.exp (-((model inst).b * gridAt inst.grid n)) *
        ∏ t ∈ Finset.range n, (∑ l, wcG inst (t + 1) (wcPop ω t l)) / N
  | 0, _ => by
    have h0 : gridAt inst.grid 0 = 0 := by
      rw [← temp_eq inst (Nat.zero_le T)]; exact AbstractFK.Grid.temp_zero _
    simp [AbstractFK.Flow.z, h0]
  | n + 1, hn => by
    have hlt : n < T := hn
    rw [AbstractFK.Flow.z, z_parts inst ω n hlt.le, Finset.prod_range_succ]
    have hemp : AbstractFK.empirical (parts ω n) ((dyn inst).flow.G n) =
        Real.exp (-((model inst).b * (gridAt inst.grid (n + 1) - gridAt inst.grid n))) *
          ((∑ l, wcG inst (n + 1) (wcPop ω n l)) / N) := by
      unfold AbstractFK.empirical
      rw [← mul_div_assoc, Finset.mul_sum]
      congr 1
      refine Finset.sum_congr rfl fun l _ => ?_
      show (dyn inst).flow.G n (tagAt T n (wcPop ω n l)) = _
      rw [tagAt, ite_eq_left hlt, G_inl inst hlt]
    rw [hemp]
    have hx : Real.exp (-((model inst).b * gridAt inst.grid (n + 1))) =
        Real.exp (-((model inst).b * gridAt inst.grid n)) *
          Real.exp (-((model inst).b * (gridAt inst.grid (n + 1) - gridAt inst.grid n))) := by
      rw [← Real.exp_add]; congr 1; ring
    rw [hx]
    ring

theorem Z_pos {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) [Nonempty E] :
    0 < ∑ x, inst.pi0 x * Real.exp (inst.d x) :=
  Finset.sum_pos (fun x _ => mul_pos (inst.pi0_pos x) (Real.exp_pos _)) Finset.univ_nonempty

theorem W_parts {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (ω : WCHist E T N) : (dyn inst).W (parts ω) = wcW inst ω := by
  have hT : gridAt inst.grid T = 1 := by
    rw [← temp_eq inst le_rfl]; exact AbstractFK.Grid.temp_last _
  have hZ := Z_pos inst
  have hb := (Real.exp_pos (model inst).b).ne'
  unfold AbstractFK.Dynamics.W
  rw [z_parts inst ω T le_rfl, hT, mul_one]
  unfold wcW
  rw [Fin.prod_univ_eq_prod_range (fun t => (∑ l, wcG inst (t + 1) (wcPop ω t l)) / N) T]
  show Real.exp (model inst).b / (∑ x, inst.pi0 x * Real.exp (inst.d x)) *
      (Real.exp (-(model inst).b) * _) = _
  rw [Real.exp_neg]
  field_simp

theorem M_eq {E : Type} [Fintype E] [Nonempty E] {T : ℕ} (inst : WorstCaseInstance E T) :
    (model inst).M = wcM inst := by
  have hZ := Z_pos inst
  show Real.exp (model inst).b / (∑ y, inst.pi0 y * Real.exp (inst.d y)) =
    ⨆ x, Real.exp (inst.d x) / ∑ y, inst.pi0 y * Real.exp (inst.d y)
  apply le_antisymm
  · obtain ⟨x, -, hx⟩ := Finset.exists_mem_eq_sup' (s := Finset.univ) Finset.univ_nonempty inst.d
    have hb : (model inst).b = inst.d x := hx
    rw [hb]
    exact le_ciSup (f := fun x => Real.exp (inst.d x) / ∑ y, inst.pi0 y * Real.exp (inst.d y))
      (Set.finite_range _).bddAbove x
  · exact ciSup_le fun x =>
      div_le_div_of_nonneg_right (Real.exp_le_exp.mpr ((model inst).le_b x)) hZ.le

/-! ## 4. Laws on finite types -/

theorem map_mass {B C : Type} [Fintype B] [Fintype C] [DecidableEq C] (q : AbstractFK.Law B)
    (f : B → C) (c : C) : (q.map f).mass c = ∑ b, q.mass b * (if c = f b then 1 else 0) := by
  show ∑ b, q.mass b * (AbstractFK.Law.point (f b)).mass c = _
  refine Finset.sum_congr rfl fun b _ => ?_
  congr 1
  rcases eq_or_ne c (f b) with h | h
  · rw [ite_eq_left h]; simp [AbstractFK.Law.point, h]
  · rw [ite_eq_right h]; simp [AbstractFK.Law.point, h]

theorem sum_indicator_eq {C : Type} [Fintype C] [DecidableEq C] {N : ℕ} (z : Fin N → C)
    (g : (Fin N → C) → ℝ) :
    ∑ x : Fin N → C, (∏ i, if x i = z i then (1 : ℝ) else 0) * g x = g z := by
  have h : ∀ x : Fin N → C, (∏ i, if x i = z i then (1 : ℝ) else 0) = if x = z then 1 else 0 := by
    intro x
    by_cases hx : x = z
    · subst hx; simp
    · obtain ⟨i, hi⟩ : ∃ i, x i ≠ z i := by
        by_contra hcon
        push Not at hcon
        exact hx (funext hcon)
      rw [ite_eq_right hx]
      exact Finset.prod_eq_zero (Finset.mem_univ i) (ite_eq_right hi)
  simp only [h, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

theorem iid_map_mean {B C : Type} [Fintype B] [Fintype C] [DecidableEq C] (q : AbstractFK.Law B)
    (f : B → C) (N : ℕ) (g : (Fin N → C) → ℝ) :
    ((q.map f).iid N).mean g = ∑ y : Fin N → B, (∏ i, q.mass (y i)) * g (fun i => f (y i)) := by
  show ∑ x : Fin N → C, (∏ i, (q.map f).mass (x i)) * g x = _
  simp only [map_mass]
  calc _ = ∑ x : Fin N → C, ∑ y : Fin N → B,
        (∏ i, q.mass (y i)) * ((∏ i, if x i = f (y i) then (1 : ℝ) else 0) * g x) := by
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Fintype.prod_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun y _ => ?_
        rw [Finset.prod_mul_distrib]
        ring
    _ = ∑ y : Fin N → B, (∏ i, q.mass (y i)) *
          ∑ x : Fin N → C, (∏ i, if x i = f (y i) then (1 : ℝ) else 0) * g x := by
        rw [Finset.sum_comm]
        simp only [Finset.mul_sum]
    _ = _ := Finset.sum_congr rfl fun y _ => by rw [sum_indicator_eq (fun i => f (y i)) g]

theorem kap_marg {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ)
    (p : Fin N → E) (G : (Fin N → E) → ℝ) :
    ∑ b : Step E N, kap inst t p b * G b.2 =
      ∑ y : Fin N → E, (∏ i, ∑ a, wts inst t p a * inst.K (t + 1) (p a) (y i)) * G y := by
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun y _ => ?_
  dsimp only
  rw [← Finset.sum_mul]
  congr 1
  exact WorstCaseCore.sum_prod_eq_prod_sum (fun i a => wts inst t p a * inst.K (t + 1) (p a) (y i))

/-! ## 5. The Markov property of the history law -/

theorem history_congr {S : ℕ → Type} [∀ t, Fintype (S t)] {N : ℕ}
    (X X' : AbstractFK.Flow.Population S N) :
    ∀ n, (∀ s < n, X s = X' s) → AbstractFK.Flow.history X n = AbstractFK.Flow.history X' n
  | 0, _ => rfl
  | n + 1, h => by
    show (AbstractFK.Flow.history X n, X n) = (AbstractFK.Flow.history X' n, X' n)
    rw [history_congr X X' n (fun s hs => h s (by omega)), h n (by omega)]

/-- A default stage. -/
def dflt (E : Type) [Nonempty E] (N : ℕ) : Step E N := (id, fun _ => Classical.arbitrary E)

/-- Extension of the first `k` stages to `T` stages. -/
def extend {E : Type} [Nonempty E] {N : ℕ} (T : ℕ) {k : ℕ} (v : Fin k → Step E N) :
    Fin T → Step E N :=
  fun i => if h : i.1 < k then v ⟨i.1, h⟩ else dflt E N

theorem wcPop_agree {E : Type} {T N : ℕ} (x0 : Fin N → E) (st st' : Fin T → Step E N) (k : ℕ)
    (h : ∀ i : Fin T, i.1 < k → st i = st' i) {s : ℕ} (hs : s ≤ k) :
    wcPop ((x0, st) : WCHist E T N) s = wcPop ((x0, st') : WCHist E T N) s := by
  by_cases h0 : s = 0
  · simp [wcPop, h0]
  · simp only [wcPop, h0, ite_false]
    by_cases h1 : s - 1 < T
    · rw [dite_eq_left h1, dite_eq_left h1, h ⟨s - 1, h1⟩ (show s - 1 < k by omega)]
    · rw [dite_eq_right h1, dite_eq_right h1]

theorem wcPop_extend {E : Type} [Nonempty E] {T N k : ℕ} (hk : k ≤ T) (x0 : Fin N → E)
    (v : Fin k → Step E N) {s : ℕ} (hs : s ≤ k) :
    wcPop ((x0, extend T v) : WCHist E T N) s = wcPop ((x0, v) : WCHist E k N) s := by
  by_cases h0 : s = 0
  · simp [wcPop, h0]
  · have h1 : s - 1 < k := by omega
    have h2 : s - 1 < T := by omega
    simp only [wcPop, h0, ite_false, dite_eq_left h1, dite_eq_left h2, extend]

theorem hist_agree {E : Type} [Fintype E] {T N : ℕ} (x0 : Fin N → E) (st st' : Fin T → Step E N)
    (k : ℕ) (h : ∀ i : Fin T, i.1 < k → st i = st' i) :
    AbstractFK.Flow.history (parts ((x0, st) : WCHist E T N)) (k + 1) =
      AbstractFK.Flow.history (parts ((x0, st') : WCHist E T N)) (k + 1) := by
  apply history_congr
  intro s hs
  funext i
  simp only [parts]
  rw [wcPop_agree x0 st st' k h (by omega : s ≤ k)]

/-- The history up to generation `n` of the extension of `k` stages. -/
def histOf {E : Type} [Fintype E] [Nonempty E] {N : ℕ} (T : ℕ) (x0 : Fin N → E) {k : ℕ}
    (v : Fin k → Step E N) (n : ℕ) : AbstractFK.Flow.Past (fun _ => E ⊕ E) N n :=
  AbstractFK.Flow.history (parts ((x0, extend T v) : WCHist E T N)) n

theorem hist_pre {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (x0 : Fin N → E)
    (st : Fin T → Step E N) (k : ℕ) (hk : k ≤ T) :
    AbstractFK.Flow.history (parts ((x0, st) : WCHist E T N)) (k + 1) =
      histOf T x0 (pre k hk st) (k + 1) := by
  apply hist_agree
  intro i hi
  show st i = (if h : i.1 < k then pre k hk st ⟨i.1, h⟩ else dflt E N)
  rw [dite_eq_left hi]
  rfl

theorem histOf_succ_snoc {E : Type} [Fintype E] [Nonempty E] {T N t : ℕ} (x0 : Fin N → E)
    (v : Fin t → Step E N) (b : Step E N) (ht : t + 1 ≤ T) :
    histOf T x0 (Fin.snoc v b : Fin (t + 1) → Step E N) (t + 1 + 1) =
      (histOf T x0 v (t + 1), fun i => tagAt T (t + 1) (b.2 i)) := by
  show (histOf T x0 (Fin.snoc v b : Fin (t + 1) → Step E N) (t + 1),
      parts ((x0, extend T (Fin.snoc v b : Fin (t + 1) → Step E N)) : WCHist E T N) (t + 1)) = _
  congr 1
  · show AbstractFK.Flow.history
        (parts ((x0, extend T (Fin.snoc v b : Fin (t + 1) → Step E N)) : WCHist E T N)) (t + 1) =
      AbstractFK.Flow.history (parts ((x0, extend T v) : WCHist E T N)) (t + 1)
    apply hist_agree
    intro i hi
    have h1 : i.1 < t + 1 := by omega
    simp only [extend, dite_eq_left hi, dite_eq_left h1]
    have e : (⟨i.1, h1⟩ : Fin (t + 1)) = Fin.castSucc ⟨i.1, hi⟩ := Fin.ext rfl
    rw [e, Fin.snoc_castSucc]
  · funext i
    show tagAt T (t + 1)
      (wcPop ((x0, extend T (Fin.snoc v b : Fin (t + 1) → Step E N)) : WCHist E T N) (t + 1) i) = _
    rw [wcPop_extend ht x0 _ le_rfl, wcPop_snoc_last]

/-- **One generation.** The conditional law of a new generation given the history is the stage law. -/
theorem stage {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hN : 0 < N) {t : ℕ} (ht : t < T) (H : AbstractFK.Flow.Past (fun _ => E ⊕ E) N (t + 1))
    (p : Fin N → E) (hH : H.2 = fun i => Sum.inl (p i))
    (Φ : AbstractFK.Flow.Past (fun _ => E ⊕ E) N (t + 1 + 1) → ℝ) :
    (((dyn inst).flow.proposal hN (t + 1) H).iid N).mean (fun x => Φ (H, x)) =
      ∑ b : Step E N, kap inst t p b * Φ (H, fun i => tagAt T (t + 1) (b.2 i)) := by
  classical
  let mix : AbstractFK.Law (Fin N) := ⟨wts inst t p, wts_nonneg inst t p, sum_wts inst t p ⟨0, hN⟩⟩
  let L : AbstractFK.Law E := mix.bind (fun a => kerLaw inst (t + 1) (p a))
  have hprop : (dyn inst).flow.proposal hN (t + 1) H = L.map (tagAt T (t + 1)) := by
    apply law_ext
    intro z
    calc _ = ∑ i, wts inst t p i *
          ∑ e, inst.K (t + 1) (p i) e * (if z = tagAt T (t + 1) e then (1 : ℝ) else 0) := by
          show ∑ i, ((dyn inst).flow.G t (H.2 i) / ∑ j, (dyn inst).flow.G t (H.2 j)) *
            ((dyn inst).flow.K t (H.2 i)).mass z = _
          simp only [hH, G_inl inst ht, K_inl inst ht, map_mass, kerLaw_mass]
          refine Finset.sum_congr rfl fun i _ => ?_
          congr 1
          rw [← Finset.mul_sum, mul_div_mul_left _ _ (Real.exp_pos _).ne']
          rfl
      _ = ∑ e, (∑ a, wts inst t p a * inst.K (t + 1) (p a) e) *
            (if z = tagAt T (t + 1) e then (1 : ℝ) else 0) := by
          simp only [Finset.mul_sum, Finset.sum_mul]
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun e _ => Finset.sum_congr rfl fun a _ => by ring
      _ = _ := (map_mass L _ z).symm
  rw [hprop, iid_map_mean]
  exact (kap_marg inst t p (fun y => Φ (H, fun i => tagAt T (t + 1) (y i)))).symm

theorem markov0 {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hN : 0 < N) (Φ : AbstractFK.Flow.Past (fun _ => E ⊕ E) N 1 → ℝ) :
    ∑ ω : WCHist E T N, wcPmf inst ω * Φ (AbstractFK.Flow.history (parts ω) 1) =
      ∑ ω : WCHist E T N, wcPmf inst ω *
        (((dyn inst).flow.proposal hN 0 (AbstractFK.Flow.history (parts ω) 0)).iid N).mean
          (fun x => Φ (AbstractFK.Flow.history (parts ω) 0, x)) := by
  classical
  have hT := one_le_T inst
  have hC : ∀ ω : WCHist E T N,
      (((dyn inst).flow.proposal hN 0 (AbstractFK.Flow.history (parts ω) 0)).iid N).mean
          (fun x => Φ (AbstractFK.Flow.history (parts ω) 0, x)) =
        ∑ y : Fin N → E, (∏ i, inst.pi0 (y i)) * Φ (PUnit.unit, fun i => Sum.inl (y i)) :=
    fun ω => iid_map_mean (law0 inst) Sum.inl N _
  have h1 : ∀ ω : WCHist E T N,
      AbstractFK.Flow.history (parts ω) 1 = (PUnit.unit, fun i => Sum.inl (ω.1 i)) := by
    intro ω
    show (PUnit.unit, parts ω 0) = _
    congr 1
    funext i
    simp [parts, tagAt, wcPop, (by omega : 0 < T)]
  simp only [hC, h1, ← Finset.sum_mul, wcPmf_sum, one_mul]
  rw [sum_wcPmf_mul]
  refine Finset.sum_congr rfl fun x0 _ => ?_
  dsimp only
  rw [← Finset.sum_mul, pathP_sum, one_mul]
  -- the two sides agree up to unfolding `AbstractFK.Flow.Past` (not reducible), so close by `rfl`
  rfl

theorem markovS {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hN : 0 < N) (t : ℕ) (ht : t + 1 ≤ T)
    (Φ : AbstractFK.Flow.Past (fun _ => E ⊕ E) N (t + 1 + 1) → ℝ) :
    ∑ ω : WCHist E T N, wcPmf inst ω * Φ (AbstractFK.Flow.history (parts ω) (t + 1 + 1)) =
      ∑ ω : WCHist E T N, wcPmf inst ω *
        (((dyn inst).flow.proposal hN (t + 1) (AbstractFK.Flow.history (parts ω) (t + 1))).iid N).mean
          (fun x => Φ (AbstractFK.Flow.history (parts ω) (t + 1), x)) := by
  classical
  have htT : t < T := ht
  rw [sum_wcPmf_mul, sum_wcPmf_mul]
  refine Finset.sum_congr rfl fun x0 _ => ?_
  congr 1
  have hstage : ∀ v : Fin t → Step E N,
      (((dyn inst).flow.proposal hN (t + 1) (histOf T x0 v (t + 1))).iid N).mean
          (fun x => Φ (histOf T x0 v (t + 1), x)) =
        ∑ b : Step E N, kap inst t (wcPop ((x0, v) : WCHist E t N) t) b *
          Φ (histOf T x0 v (t + 1), fun i => tagAt T (t + 1) (b.2 i)) := by
    intro v
    apply stage inst hN htT
    funext i
    show tagAt T t (wcPop ((x0, extend T v) : WCHist E T N) t i) = _
    rw [wcPop_extend (by omega) x0 v le_rfl, tagAt, ite_eq_left htT]
  calc ∑ st : Fin T → Step E N, pathP inst x0 st *
        Φ (AbstractFK.Flow.history (parts ((x0, st) : WCHist E T N)) (t + 1 + 1))
      = ∑ st : Fin T → Step E N, pathP inst x0 st *
          (fun v : Fin (t + 1) → Step E N => Φ (histOf T x0 v (t + 1 + 1))) (pre (t + 1) ht st) :=
        Finset.sum_congr rfl fun st _ => by rw [hist_pre x0 st (t + 1) ht]
    _ = ∑ v : Fin (t + 1) → Step E N, pathP inst x0 v * Φ (histOf T x0 v (t + 1 + 1)) :=
        marginal inst x0 (t + 1) T ht (fun v => Φ (histOf T x0 v (t + 1 + 1)))
    _ = ∑ v : Fin t → Step E N, ∑ b : Step E N,
          pathP inst x0 (Fin.snoc v b : Fin (t + 1) → Step E N) *
            Φ (histOf T x0 (Fin.snoc v b : Fin (t + 1) → Step E N) (t + 1 + 1)) := sum_snoc _
    _ = ∑ v : Fin t → Step E N, pathP inst x0 v *
          ∑ b : Step E N, kap inst t (wcPop ((x0, v) : WCHist E t N) t) b *
            Φ (histOf T x0 v (t + 1), fun i => tagAt T (t + 1) (b.2 i)) := by
        refine Finset.sum_congr rfl fun v _ => ?_
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [pathP_snoc, histOf_succ_snoc x0 v b ht, mul_assoc]
    _ = ∑ v : Fin t → Step E N, pathP inst x0 v *
          (((dyn inst).flow.proposal hN (t + 1) (histOf T x0 v (t + 1))).iid N).mean
            (fun x => Φ (histOf T x0 v (t + 1), x)) := by
        simp only [hstage]
    _ = ∑ st : Fin T → Step E N, pathP inst x0 st *
          (fun v : Fin t → Step E N =>
            (((dyn inst).flow.proposal hN (t + 1) (histOf T x0 v (t + 1))).iid N).mean
              (fun x => Φ (histOf T x0 v (t + 1), x))) (pre t (by omega) st) :=
        (marginal inst x0 t T (by omega) _).symm
    _ = _ := Finset.sum_congr rfl fun st _ => by rw [hist_pre x0 st t (by omega)]

/-- **Markov property** of the history law, in the form required by `Run.sample`. -/
theorem markov {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hN : 0 < N) (t : ℕ) (ht : t ≤ T) (Φ : AbstractFK.Flow.Past (fun _ => E ⊕ E) N (t + 1) → ℝ) :
    ∑ ω : WCHist E T N, wcPmf inst ω * Φ (AbstractFK.Flow.history (parts ω) (t + 1)) =
      ∑ ω : WCHist E T N, wcPmf inst ω *
        (((dyn inst).flow.proposal hN t (AbstractFK.Flow.history (parts ω) t)).iid N).mean
          (fun x => Φ (AbstractFK.Flow.history (parts ω) t, x)) := by
  cases t with
  | zero => exact markov0 inst hN Φ
  | succ t => exact markovS inst hN t ht Φ

/-! ## 6. The history space as a probability space and the run -/

/-- The history space, with the discrete σ-algebra. -/
def HSpace (E : Type) (T N : ℕ) : Type := WCHist E T N

instance instFintypeHSpace (E : Type) [Fintype E] (T N : ℕ) : Fintype (HSpace E T N) :=
  inferInstanceAs (Fintype (WCHist E T N))

instance instMeasurableSpaceHSpace (E : Type) (T N : ℕ) : MeasurableSpace (HSpace E T N) := ⊤

instance instMeasurableSingletonClassHSpace (E : Type) (T N : ℕ) :
    MeasurableSingletonClass (HSpace E T N) :=
  ⟨fun _ => MeasurableSpace.measurableSet_top⟩

theorem hmeas {E : Type} {T N : ℕ} (s : Set (HSpace E T N)) : MeasurableSet s :=
  MeasurableSpace.measurableSet_top

/-- The law `wcPmf` of a history. -/
def histLaw {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ) :
    AbstractFK.Law (HSpace E T N) :=
  ⟨fun h => wcPmf inst h, fun h => wcPmf_nonneg inst h, wcPmf_sum inst⟩

/-- The discrete probability measure `∑_h wcPmf(h) δ_h` on histories. -/
def histMeasure {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ) :
    Measure (HSpace E T N) :=
  (histLaw inst N).pmf.toMeasure

instance instIsProbabilityMeasureHist {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T)
    (N : ℕ) : IsProbabilityMeasure (histMeasure inst N) := by
  unfold histMeasure; infer_instance

theorem integral_hist {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ)
    (f : HSpace E T N → ℝ) :
    ∫ ω, f ω ∂(histMeasure inst N) = ∑ ω : WCHist E T N, wcPmf inst ω * f ω :=
  AbstractFK.Law.integral_pmf _ f

/-- The natural filtration: generation `t` has seen `X_0, …, X_{t-1}`. -/
def histFilt (E : Type) [Fintype E] (T N : ℕ) : Filtration ℕ (instMeasurableSpaceHSpace E T N) where
  seq t := MeasurableSpace.comap
    (fun ω : HSpace E T N => AbstractFK.Flow.history (parts (ω : WCHist E T N)) t) ⊤
  mono' := monotone_nat_of_le_succ fun t => by
    rintro s ⟨A, -, rfl⟩
    exact ⟨Prod.fst ⁻¹' A, MeasurableSpace.measurableSet_top, rfl⟩
  le' _ := fun _ _ => MeasurableSpace.measurableSet_top

theorem histFilt_zero (E : Type) [Fintype E] (T N : ℕ) : histFilt E T N 0 = ⊥ := by
  refine le_antisymm ?_ bot_le
  rintro s ⟨A, -, rfl⟩
  rw [MeasurableSpace.measurableSet_bot_iff]
  by_cases hA : A.Nonempty
  · right
    obtain ⟨a, ha⟩ := hA
    ext ω
    simp only [Set.mem_preimage, Set.mem_univ, iff_true]
    exact ha
  · left
    ext ω
    simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false]
    exact fun h => hA ⟨_, h⟩

theorem sample_hist {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hN : 0 < N) (t : ℕ) (ht : t ≤ T) (g : AbstractFK.Flow.Past (fun _ => E ⊕ E) N (t + 1) → ℝ) :
    (histMeasure inst N)[(fun ω : HSpace E T N =>
        g (AbstractFK.Flow.history (parts (ω : WCHist E T N)) (t + 1))) | histFilt E T N t]
      =ᵐ[histMeasure inst N] fun ω =>
        let past := AbstractFK.Flow.history (parts (ω : WCHist E T N)) t
        (((dyn inst).flow.proposal hN t past).iid N).mean (fun x => g (past, x)) := by
  classical
  let φ : AbstractFK.Flow.Past (fun _ => E ⊕ E) N t → ℝ :=
    fun past => (((dyn inst).flow.proposal hN t past).iid N).mean (fun x => g (past, x))
  have hmeasφ : Measurable[histFilt E T N t]
      (fun ω : HSpace E T N => φ (AbstractFK.Flow.history (parts (ω : WCHist E T N)) t)) :=
    fun s _ => ⟨φ ⁻¹' s, MeasurableSpace.measurableSet_top, rfl⟩
  refine (ae_eq_condExp_of_forall_setIntegral_eq ((histFilt E T N).le t) Integrable.of_finite
    (fun s _ _ => Integrable.of_finite.integrableOn) ?_
    hmeasφ.stronglyMeasurable.aestronglyMeasurable).symm
  rintro s ⟨A, -, rfl⟩ -
  rw [← integral_indicator (hmeas _), ← integral_indicator (hmeas _), integral_hist, integral_hist]
  have key := markov inst hN t ht (fun p => (if p.1 ∈ A then (1 : ℝ) else 0) * g p)
  calc _ = ∑ ω : WCHist E T N, wcPmf inst ω *
        (((dyn inst).flow.proposal hN t (AbstractFK.Flow.history (parts ω) t)).iid N).mean
          (fun x => (if AbstractFK.Flow.history (parts ω) t ∈ A then (1 : ℝ) else 0) *
            g (AbstractFK.Flow.history (parts ω) t, x)) := by
        refine Finset.sum_congr rfl fun ω _ => ?_
        congr 1
        rw [AbstractFK.Law.mean_mul_left]
        simp only [Set.indicator]
        -- `ω ∈ (fun ω => history (parts ω) t) ⁻¹' A` is definitionally `history (parts ω) t ∈ A`;
        -- the two mixed branches are closed by that definitional contradiction.
        split_ifs <;> first
          | (simp [φ]; done)
          | (rename_i h₁ h₂; first | exact absurd h₁ h₂ | exact absurd h₂ h₁)
    _ = ∑ ω : WCHist E T N, wcPmf inst ω *
        ((if AbstractFK.Flow.history (parts ω) t ∈ A then (1 : ℝ) else 0) *
          g (AbstractFK.Flow.history (parts ω) (t + 1))) := key.symm
    _ = _ := by
        refine Finset.sum_congr rfl fun ω _ => ?_
        congr 1
        simp only [Set.indicator]
        split_ifs <;> first
          | (simp; done)
          | (rename_i h₁ h₂; first | exact absurd h₁ h₂ | exact absurd h₂ h₁)

/-- The run of an instance on its history space. -/
def histRun {E : Type} [Fintype E] [Nonempty E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hN : 0 < N) : (dyn inst).flow.Run N T (HSpace E T N) (histMeasure inst N) where
  positiveN := hN
  filtration := histFilt E T N
  initial := histFilt_zero E T N
  particles ω := parts (ω : WCHist E T N)
  observed _ _ := comap_measurable _
  sample t ht g := sample_hist inst hN t ht g

/-! ## 7. Conjuncts 1, 4, 5, 6 -/

theorem hmeasurable {E : Type} {T N : ℕ} (f : HSpace E T N → ℝ) : Measurable f :=
  fun _ _ => MeasurableSpace.measurableSet_top

theorem wcMean_eq_one {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) {N : ℕ}
    (hN : 0 < N) : wcMean inst N = 1 := by
  have := nonempty_of_inst inst
  have h1 := (dyn inst).part1 (histRun inst hN)
  rw [integral_hist] at h1
  rw [← h1]
  exact Finset.sum_congr rfl fun ω _ => by
    show wcPmf inst ω * wcW inst ω = wcPmf inst ω * (dyn inst).W (parts ω)
    rw [W_parts]

theorem wcM_ge_one {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) : 1 ≤ wcM inst := by
  have := nonempty_of_inst inst
  rw [← M_eq inst]
  exact (model inst).one_le_M

theorem wcVar_le {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) {N : ℕ}
    (hN : 0 < N) : wcVar inst N ≤ Vbound (wcM inst) N T := by
  have := nonempty_of_inst inst
  have h2 := (dyn inst).part2_variance (histRun inst hN)
  rw [variance_eq_integral (hmeasurable _).aemeasurable, (dyn inst).part1 (histRun inst hN),
    integral_hist, M_eq] at h2
  have hm := wcMean_eq_one inst hN
  calc wcVar inst N = ∑ ω : WCHist E T N,
        wcPmf inst ω * ((dyn inst).W ((histRun inst hN).particles ω) - 1) ^ 2 :=
        Finset.sum_congr rfl fun ω _ => by
          show wcPmf inst ω * (wcW inst ω - wcMean inst N) ^ 2 =
            wcPmf inst ω * ((dyn inst).W (parts ω) - 1) ^ 2
          rw [W_parts, hm]
    _ ≤ _ := h2

/-- **Lemma 10(B) tails on the class** (`D-T4-13`, first form). -/
theorem tail_wc {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ) (α s : ℝ)
    (hα0 : 0 < α) (_hα1 : α < 1) (hs0 : 0 < s) (hs1 : s ≤ 1) (hN : 1 ≤ N)
    (hNs : 4 * (T + 1) * wcM inst * Real.log (2 / α) / s ^ 2 ≤ N) :
    wcProbAbsGt inst N s ≤ α := by
  classical
  have := nonempty_of_inst inst
  have hN0 : 0 < N := hN
  obtain ⟨hu, hl⟩ := (dyn inst).evidence_B (histRun inst hN0) hs0 hs1
  have hM : (model inst).M = wcM inst := M_eq inst
  have hMpos : 0 < wcM inst := lt_of_lt_of_le one_pos (wcM_ge_one inst)
  have hb : Real.exp (-((N : ℝ) * (model inst).c) * s ^ 2 / (4 * ((T : ℝ) + 1))) ≤ α / 2 := by
    have hc : (model inst).c = 1 / wcM inst := by
      unfold AbstractFK.Model.c; rw [hM]
    rw [hc]
    have hT1 : (0 : ℝ) < 4 * ((T : ℝ) + 1) := by positivity
    have h1 : 4 * ((T : ℝ) + 1) * wcM inst * Real.log (2 / α) ≤ N * s ^ 2 := by
      have := (div_le_iff₀ (by positivity : (0 : ℝ) < s ^ 2)).mp hNs
      linarith
    have hlog : Real.log (2 / α) ≤ (N : ℝ) * (1 / wcM inst) * s ^ 2 / (4 * ((T : ℝ) + 1)) := by
      rw [le_div_iff₀ hT1, show (N : ℝ) * (1 / wcM inst) * s ^ 2 = N * s ^ 2 / wcM inst by ring,
        le_div_iff₀ hMpos]
      nlinarith [h1]
    calc Real.exp (-((N : ℝ) * (1 / wcM inst)) * s ^ 2 / (4 * ((T : ℝ) + 1)))
        = Real.exp (-((N : ℝ) * (1 / wcM inst) * s ^ 2 / (4 * ((T : ℝ) + 1)))) := by
          congr 1; ring
      _ ≤ Real.exp (-Real.log (2 / α)) := Real.exp_le_exp.mpr (neg_le_neg hlog)
      _ = α / 2 := by rw [Real.exp_neg, Real.exp_log (by positivity), inv_div]
  have hreal : ∀ S : Set (HSpace E T N), (histMeasure inst N).real S =
      ∑ ω : WCHist E T N, wcPmf inst ω * S.indicator 1 ω := by
    intro S
    rw [← integral_indicator_one (hmeas S), integral_hist]
  rw [hreal] at hu hl
  calc wcProbAbsGt inst N s
      ≤ ∑ ω : WCHist E T N,
          (wcPmf inst ω * Set.indicator {ω : HSpace E T N |
              1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)} 1 ω +
            wcPmf inst ω * Set.indicator {ω : HSpace E T N |
              (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s} 1 ω) := by
        unfold wcProbAbsGt
        refine Finset.sum_le_sum fun ω _ => ?_
        have hW : (dyn inst).W ((histRun inst hN0).particles ω) = wcW inst ω := W_parts inst ω
        have hp := wcPmf_nonneg inst ω
        have i1 : (0 : ℝ) ≤ Set.indicator {ω : HSpace E T N |
            1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)} 1 ω :=
          Set.indicator_nonneg (fun _ _ => zero_le_one) _
        have i2 : (0 : ℝ) ≤ Set.indicator {ω : HSpace E T N |
            (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s} 1 ω :=
          Set.indicator_nonneg (fun _ _ => zero_le_one) _
        split_ifs with h
        · -- `ω : WCHist E T N` sits in an `HSpace E T N` slot (defeq, not reducibly), so the indicator
          -- values are computed in term mode and inserted via default-transparency `calc` steps.
          rcases lt_abs.mp h with h' | h'
          · have e1 : Set.indicator {ω : HSpace E T N |
                1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)} (1 : HSpace E T N → ℝ) ω =
                  (1 : ℝ) :=
              Set.indicator_of_mem (show ω ∈ {ω : HSpace E T N |
                1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)} by
                  show 1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)
                  linarith [hW]) (1 : HSpace E T N → ℝ)
            calc wcPmf inst ω
                = wcPmf inst ω * Set.indicator {ω : HSpace E T N |
                    1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)} (1 : HSpace E T N → ℝ) ω :=
                  ((congrArg (fun x : ℝ => wcPmf inst ω * x) e1).trans (mul_one _)).symm
              _ ≤ _ := le_add_of_nonneg_right (mul_nonneg hp i2)
          · have e2 : Set.indicator {ω : HSpace E T N |
                (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s} (1 : HSpace E T N → ℝ) ω =
                  (1 : ℝ) :=
              Set.indicator_of_mem (show ω ∈ {ω : HSpace E T N |
                (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s} by
                  show (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s
                  linarith [hW]) (1 : HSpace E T N → ℝ)
            calc wcPmf inst ω
                = wcPmf inst ω * Set.indicator {ω : HSpace E T N |
                    (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s} (1 : HSpace E T N → ℝ) ω :=
                  ((congrArg (fun x : ℝ => wcPmf inst ω * x) e2).trans (mul_one _)).symm
              _ ≤ _ := le_add_of_nonneg_left (mul_nonneg hp i1)
        · exact add_nonneg (mul_nonneg hp i1) (mul_nonneg hp i2)
    _ = (∑ ω : WCHist E T N, wcPmf inst ω * Set.indicator {ω : HSpace E T N |
              1 + s ≤ (dyn inst).W ((histRun inst hN0).particles ω)} 1 ω) +
          ∑ ω : WCHist E T N, wcPmf inst ω * Set.indicator {ω : HSpace E T N |
              (dyn inst).W ((histRun inst hN0).particles ω) ≤ 1 - s} 1 ω :=
        Finset.sum_add_distrib
    _ ≤ α / 2 + α / 2 := add_le_add (hu.trans hb) (hl.trans hb)
    _ = α := by ring

theorem log_le_ellA {R p : ℕ} {α : ℝ} (hα0 : 0 < α) (hR : 1 ≤ R) :
    Real.log (2 / α) ≤ ellA R p α := by
  unfold ellA
  apply Real.log_le_log (by positivity)
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hp : (1 : ℝ) ≤ (p : ℝ) + 1 := by
    have : (0 : ℝ) ≤ p := Nat.cast_nonneg p
    linarith
  apply div_le_div_of_nonneg_right _ hα0.le
  nlinarith [mul_le_mul hR' hp zero_le_one (by linarith : (0 : ℝ) ≤ R)]

/-- **Lemma 10(B) tails on the class** (`D-T4-13`, second form). -/
theorem tail_wc_ell {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N R p : ℕ)
    (α s : ℝ) (hα0 : 0 < α) (hα1 : α < 1) (hR : 1 ≤ R) (hs0 : 0 < s) (hs1 : s ≤ 1) (hN : 1 ≤ N)
    (hNs : 4 * (T + 1) * wcM inst * ellA R p α / s ^ 2 ≤ N) : wcProbAbsGt inst N s ≤ α := by
  apply tail_wc inst N α s hα0 hα1 hs0 hs1 hN
  refine le_trans ?_ hNs
  apply div_le_div_of_nonneg_right _ (sq_nonneg s)
  apply mul_le_mul_of_nonneg_left (log_le_ellA hα0 hR)
  exact mul_nonneg (by positivity) (by linarith [wcM_ge_one inst])

theorem epsB_le (M : ℝ) (T N R p : ℕ) (α s : ℝ) (hM : 1 ≤ M) (hα0 : 0 < α) (hα1 : α < 1)
    (hR : 1 ≤ R) (hs0 : 0 < s) (hs1 : s ≤ 1)
    (h : 4 * (T + 1) * M * ellA R p α / s ^ 2 ≤ N) : epsB M T N (ellA R p α) ≤ s := by
  have hℓ : 0 < ellA R p α := by
    have h1 := log_le_ellA (p := p) hα0 hR
    have h2 : 0 < Real.log (2 / α) := Real.log_pos (by rw [one_lt_div hα0]; linarith)
    linarith
  exact WorstCaseCore.consequence_epsB (by linarith) hℓ hs0 hs1 h

/-! ## 8. Two-point instances with identity moves -/

/-- A two-point instance with identity kernels. -/
def twoInst (T : ℕ) (g : GridSpace T) (p0 d : Fin 2 → ℝ) (hp : ∀ x, 0 < p0 x)
    (hs : ∑ x, p0 x = 1) : WorstCaseInstance (Fin 2) T where
  pi0 := p0
  pi0_pos := hp
  pi0_sum := hs
  d := d
  grid := g
  K _ x y := if y = x then 1 else 0
  K_nonneg _ x y := by by_cases h : y = x <;> simp [h]
  K_row _ x := by simp
  K_inv _ _ _ y := by simp

/-- The grid `ξ_t = t ε` (`t < T`), `ξ_T = 1` of `WorstCaseCore`. -/
def wgrid (T : ℕ) (hT : 1 ≤ T) (ε : ℝ) (hε0 : 0 < ε) (hε : ε < 1 / T) : GridSpace T :=
  ⟨fun i => WorstCaseCore.grid T ε i.1,
    by simpa using WorstCaseCore.grid_zero hT ε,
    by simpa using WorstCaseCore.grid_last T ε,
    by
      rw [Fin.strictMono_iff_lt_succ]
      intro i
      simp only [Fin.val_castSucc, Fin.val_succ, WorstCaseCore.grid, ite_eq_left i.2]
      split_ifs with h
      · push_cast
        nlinarith
      · have hi : i.1 = T - 1 := by omega
        rw [hi]
        exact WorstCaseCore.grid_lt_one hT hε0.le hε⟩

theorem gridAt_wgrid {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / T) {s : ℕ}
    (hs : s ≤ T) : gridAt (wgrid T hT ε hε0 hε) s = WorstCaseCore.grid T ε s := by
  unfold gridAt
  rw [dite_eq_left (Nat.lt_succ_of_le hs)]
  rfl

/-- The uniform instance with `d = 0` (`M = 1`). -/
def unifInst (T : ℕ) (g : GridSpace T) : WorstCaseInstance (Fin 2) T :=
  twoInst T g (fun _ => 1 / 2) (fun _ => 0) (fun _ => by norm_num)
    (by rw [Fin.sum_univ_two]; norm_num)

theorem unif_W {T : ℕ} (g : GridSpace T) {N : ℕ} (hN : 0 < N) (h : WCHist (Fin 2) T N) :
    wcW (unifInst T g) h = 1 := by
  have hN' : (N : ℝ) ≠ 0 := by positivity
  have h1 : ∀ t x, wcG (unifInst T g) t x = 1 := fun t x => by
    simp [wcG, unifInst, twoInst]
  unfold wcW
  simp only [h1, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one,
    div_self hN', Finset.prod_const_one]
  show 1 / ∑ x : Fin 2, (1 / 2 : ℝ) * Real.exp 0 = 1
  rw [Fin.sum_univ_two]
  norm_num

theorem unif_M {T : ℕ} (g : GridSpace T) : wcM (unifInst T g) = 1 := by
  show ⨆ x : Fin 2, Real.exp 0 / ∑ y : Fin 2, (1 / 2 : ℝ) * Real.exp 0 = 1
  rw [Fin.sum_univ_two]
  norm_num

theorem unif_var {T : ℕ} (g : GridSpace T) {N : ℕ} (hN : 0 < N) :
    wcVar (unifInst T g) N = 0 := by
  have hW := unif_W g hN
  have hm : wcMean (unifInst T g) N = 1 := by
    unfold wcMean
    simp only [hW, mul_one]
    exact wcPmf_sum _
  unfold wcVar
  simp [hW, hm]

/-- The two-state witness of `WorstCaseCore` on `Fin 2 ≃ Bool` (`1 < M`). -/
def witInst (T : ℕ) (g : GridSpace T) (a M : ℝ) (ha1 : a < 1) (hM : 1 < M) :
    WorstCaseInstance (Fin 2) T :=
  twoInst T g (fun x => WorstCaseCore.pi0 a M (finTwoEquiv x))
    (fun x => WorstCaseCore.dW a M (finTwoEquiv x)) (fun x => WorstCaseCore.pi0_pos ha1 hM _)
    (by
      rw [Fintype.sum_equiv finTwoEquiv _ (WorstCaseCore.pi0 a M) (fun _ => rfl)]
      exact WorstCaseCore.sum_pi0 a M)

theorem witZ {T : ℕ} (g : GridSpace T) {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 < M) :
    ∑ y, (witInst T g a M ha1 hM).pi0 y * Real.exp ((witInst T g a M ha1 hM).d y) = 1 := by
  show ∑ y : Fin 2, WorstCaseCore.pi0 a M (finTwoEquiv y) *
      Real.exp (WorstCaseCore.dW a M (finTwoEquiv y)) = 1
  rw [Fintype.sum_equiv finTwoEquiv _
    (fun b => WorstCaseCore.pi0 a M b * Real.exp (WorstCaseCore.dW a M b)) (fun _ => rfl)]
  exact WorstCaseCore.Z0_eq_one ha0 ha1 hM.le

theorem wit_M {T : ℕ} (g : GridSpace T) {a M : ℝ} (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 < M) :
    wcM (witInst T g a M ha1 hM) = M := by
  unfold wcM
  rw [witZ g ha0 ha1 hM]
  simp only [div_one]
  show ⨆ x : Fin 2, Real.exp (WorstCaseCore.dW a M (finTwoEquiv x)) = M
  simp only [WorstCaseCore.exp_dW ha0 (by linarith : (0 : ℝ) < M)]
  rw [finTwoEquiv.iSup_comp (g := WorstCaseCore.wt a M)]
  exact (iSup_congr fun b => (WorstCaseCore.ratio_eq ha1 hM b).symm).trans
    (WorstCaseCore.iSup_ratio ha1 hM)

theorem wcG_wit_mid {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / T) {a M : ℝ}
    (ha1 : a < 1) (hM : 1 < M) {t : ℕ} (ht : t + 1 < T) (z : Fin 2) :
    wcG (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) (t + 1) z =
      WorstCaseCore.gPot a M ε (finTwoEquiv z) := by
  unfold wcG
  show Real.exp ((gridAt (wgrid T hT ε hε0 hε) (t + 1) - gridAt (wgrid T hT ε hε0 hε) (t + 1 - 1)) *
      WorstCaseCore.dW a M (finTwoEquiv z)) = WorstCaseCore.gPot a M ε (finTwoEquiv z)
  rw [gridAt_wgrid hT hε0 hε ht.le, gridAt_wgrid hT hε0 hε (by omega),
    WorstCaseCore.grid_incr ε (by omega) ht]
  rfl

theorem wcG_wit_last {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / T) {a M : ℝ}
    (ha1 : a < 1) (hM : 1 < M) (z : Fin 2) :
    wcG (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) T z =
      WorstCaseCore.fPot a M T ε (finTwoEquiv z) := by
  unfold wcG
  show Real.exp ((gridAt (wgrid T hT ε hε0 hε) T - gridAt (wgrid T hT ε hε0 hε) (T - 1)) *
      WorstCaseCore.dW a M (finTwoEquiv z)) = WorstCaseCore.fPot a M T ε (finTwoEquiv z)
  rw [gridAt_wgrid hT hε0 hε le_rfl, gridAt_wgrid hT hε0 hε (by omega),
    WorstCaseCore.grid_incr_last hT ε]
  rfl

/-! ## 9. Head-first recursion along the stages (identity moves) -/

theorem wcPop_zero {E : Type} {n N : ℕ} (h : WCHist E n N) : wcPop h 0 = h.1 := by
  simp [wcPop]

theorem wcPop_succ {E : Type} {n N : ℕ} (h : WCHist E n N) {t : ℕ} (ht : t < n) :
    wcPop h (t + 1) = (h.2 ⟨t, ht⟩).2 := by
  simp [wcPop, ht]

theorem wcPop_cons {E : Type} {n N : ℕ} (x : Fin N → E) (s : Step E N) (rest : Fin n → Step E N)
    (t : Fin n) :
    wcPop ((x, (Fin.cons s rest : Fin (n + 1) → Step E N)) : WCHist E (n + 1) N) (t.1 + 1) =
      wcPop ((s.2, rest) : WCHist E n N) t.1 := by
  rw [wcPop_succ _ (by omega : t.1 < n + 1)]
  rcases t with ⟨k, hk⟩
  cases k with
  | zero => rw [wcPop_zero]; rfl
  | succ j =>
    rw [wcPop_succ _ (by omega : j < n)]
    show ((Fin.cons s rest : Fin (n + 1) → Step E N) (Fin.succ ⟨j, by omega⟩)).2 = _
    rw [Fin.cons_succ]

/-- Head-first value of a multiplicative functional along the stages. -/
def headVal {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (φ : ℕ → (Fin N → E) → ℝ) : ℕ → ℕ → (Fin N → E) → ℝ
  | 0, _, _ => 1
  | n + 1, off, x => φ off x * ∑ s : Step E N, kap inst off x s * headVal inst φ n (off + 1) s.2

theorem sum_head {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (φ : ℕ → (Fin N → E) → ℝ) : ∀ (n off : ℕ) (x : Fin N → E),
      ∑ st : Fin n → Step E N,
        (∏ t : Fin n, kap inst (off + t.1) (wcPop ((x, st) : WCHist E n N) t.1) (st t)) *
          ∏ t : Fin n, φ (off + t.1) (wcPop ((x, st) : WCHist E n N) t.1) =
        headVal inst φ n off x
  | 0, off, x => by simp [headVal]
  | n + 1, off, x => by
    -- oriented `off + 1 + t ↦ off + (t + 1)`: the reverse orientation loops in `simp` (it fires on
    -- `off + 1` itself via `1 = 0 + 1`, and `add_zero` undoes it)
    have hoff : ∀ t : ℕ, off + 1 + t = off + (t + 1) := fun t => by omega
    rw [WorstCaseCore.sum_fin_succ_pi]
    simp only [Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ, Fin.val_zero, Fin.val_succ,
      wcPop_cons, wcPop_zero, add_zero]
    rw [headVal, Finset.mul_sum]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [← sum_head inst φ n (off + 1) s.2, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun rest _ => ?_
    simp only [hoff]
    ring

/-- Identity moves: summing a stage against a function of the moved population. -/
theorem kap_id {E : Type} [Fintype E] [DecidableEq E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hK : ∀ t x y, inst.K t x y = if y = x then 1 else 0) (t : ℕ) (x : Fin N → E)
    (V : (Fin N → E) → ℝ) :
    ∑ s : Step E N, kap inst t x s * V s.2 =
      ∑ A : Fin N → Fin N, (∏ i, wts inst t x (A i)) * V (fun i => x (A i)) := by
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun A _ => ?_
  have hk : ∀ y : Fin N → E, kap inst t x (A, y) =
      (∏ i, wts inst t x (A i)) * ∏ i, (if y i = x (A i) then (1 : ℝ) else 0) := by
    intro y
    unfold kap
    rw [← Finset.prod_mul_distrib]
    simp only [hK]
  simp only [hk, mul_assoc, ← Finset.mul_sum]
  congr 1
  exact sum_indicator_eq (fun i => x (A i)) V

/-- The squared stage factor `(N⁻¹ ∑_l e^{Δ_{t+1} d(x_l)})²`. -/
def sqFac {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T) (t : ℕ) (x : Fin N → E) :
    ℝ :=
  ((∑ l, wcG inst (t + 1) (x l)) / N) ^ 2

/-- `E[W_ε² | X_0 = y]` for the witness of `WorstCaseCore` (head-first). -/
def Rsq (a M : ℝ) (T N : ℕ) (ε : ℝ) (n : ℕ) (y : Fin N → Bool) : ℝ :=
  ∑ As : Fin n → Fin N → Fin N, WorstCaseCore.pathProb (WorstCaseCore.gPot a M ε) n y As *
    WorstCaseCore.pathEvid (WorstCaseCore.gPot a M ε) (WorstCaseCore.fPot a M T ε) n y As ^ 2

theorem Rsq_zero (a M : ℝ) (T N : ℕ) (ε : ℝ) (y : Fin N → Bool) :
    Rsq a M T N ε 0 y = WorstCaseCore.empMean y (WorstCaseCore.fPot a M T ε) ^ 2 := by
  simp [Rsq, WorstCaseCore.pathProb, WorstCaseCore.pathEvid]

theorem Rsq_succ (a M : ℝ) (T N : ℕ) (ε : ℝ) (n : ℕ) (y : Fin N → Bool) :
    Rsq a M T N ε (n + 1) y = WorstCaseCore.empMean y (WorstCaseCore.gPot a M ε) ^ 2 *
      ∑ A : Fin N → Fin N, WorstCaseCore.stepProb (WorstCaseCore.gPot a M ε) y A *
        Rsq a M T N ε n (y ∘ A) := by
  unfold Rsq
  rw [WorstCaseCore.sum_fin_succ_pi, Finset.mul_sum]
  refine Finset.sum_congr rfl fun A _ => ?_
  simp only [WorstCaseCore.pathProb, WorstCaseCore.pathEvid, Fin.cons_zero, Fin.tail_cons,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun As _ => ?_
  ring

theorem headVal_wit {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / T) {a M : ℝ}
    (ha1 : a < 1) (hM : 1 < M) {N : ℕ} : ∀ n, n + 1 ≤ T → ∀ x : Fin N → Fin 2,
      headVal (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM)
          (sqFac (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM)) (n + 1) (T - 1 - n) x =
        Rsq a M T N ε n (fun i => finTwoEquiv (x i))
  | 0, hn, x => by
    rw [headVal, Rsq_zero]
    simp only [headVal, mul_one, kap_sum]
    show ((∑ l, wcG (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) (T - 1 - 0 + 1) (x l)) / N) ^ 2 = _
    rw [show T - 1 - 0 + 1 = T by omega]
    simp only [wcG_wit_last hT hε0 hε ha1 hM]
    rfl
  | n + 1, hn, x => by
    rw [headVal, Rsq_succ, show T - 1 - (n + 1) + 1 = T - 1 - n by omega,
      kap_id (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) (fun _ _ _ => rfl) _ x
        (headVal (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM)
          (sqFac (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM)) (n + 1) (T - 1 - n))]
    simp only [headVal_wit hT hε0 hε ha1 hM n (by omega)]
    have hmid : T - 1 - (n + 1) + 1 < T := by omega
    congr 1
    · unfold sqFac
      simp only [wcG_wit_mid hT hε0 hε ha1 hM hmid]
      all_goals rfl
    · refine Finset.sum_congr rfl fun A _ => ?_
      unfold wts WorstCaseCore.stepProb
      simp only [wcG_wit_mid hT hε0 hε ha1 hM hmid]
      all_goals rfl

theorem wcW_sq_eq {E : Type} [Fintype E] {T N : ℕ} (inst : WorstCaseInstance E T)
    (hZ : ∑ x, inst.pi0 x * Real.exp (inst.d x) = 1) (h : WCHist E T N) :
    wcW inst h ^ 2 = ∏ t : Fin T, sqFac inst t.1 (wcPop h t.1) := by
  unfold wcW
  rw [hZ, div_one, ← Finset.prod_pow]
  rfl

theorem E2_wit {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / T) {a M : ℝ}
    (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 < M) {N : ℕ} :
    ∑ h : WCHist (Fin 2) T N, wcPmf (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) h *
        wcW (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) h ^ 2 = WorstCaseCore.EW2 a M T N ε := by
  set inst := witInst T (wgrid T hT ε hε0 hε) a M ha1 hM with hinst
  have hZ : ∑ x, inst.pi0 x * Real.exp (inst.d x) = 1 := witZ _ ha0 ha1 hM
  have h1 : ∀ x0 : Fin N → Fin 2, ∑ st : Fin T → Step (Fin 2) N,
      pathP inst x0 st * wcW inst (x0, st) ^ 2 = headVal inst (sqFac inst) T 0 x0 := by
    intro x0
    have := sum_head inst (sqFac inst) T 0 x0
    simp only [zero_add] at this
    rw [← this]
    refine Finset.sum_congr rfl fun st _ => ?_
    rw [wcW_sq_eq inst hZ]
    rfl
  have h2 : ∀ x0 : Fin N → Fin 2, headVal inst (sqFac inst) T 0 x0 =
      Rsq a M T N ε (T - 1) (fun i => finTwoEquiv (x0 i)) := by
    intro x0
    have := headVal_wit hT hε0 hε ha1 hM (T - 1) (by omega) x0
    rwa [show T - 1 + 1 = T by omega, show T - 1 - (T - 1) = 0 by omega] at this
  calc ∑ h : WCHist (Fin 2) T N, wcPmf inst h * wcW inst h ^ 2
      = ∑ x0 : Fin N → Fin 2, (∏ i, inst.pi0 (x0 i)) *
          Rsq a M T N ε (T - 1) (fun i => finTwoEquiv (x0 i)) := by
        rw [sum_wcPmf_mul]
        refine Finset.sum_congr rfl fun x0 _ => ?_
        rw [h1, h2]
    _ = ∑ y : Fin N → Bool, (∏ i, WorstCaseCore.pi0 a M (y i)) * Rsq a M T N ε (T - 1) y :=
        Fintype.sum_equiv (Equiv.arrowCongr (Equiv.refl (Fin N)) finTwoEquiv) _ _ (fun _ => rfl)
    _ = WorstCaseCore.EW2 a M T N ε := by
        unfold WorstCaseCore.EW2
        rw [Fintype.sum_prod_type]
        refine Finset.sum_congr rfl fun y _ => ?_
        unfold Rsq
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun As _ => ?_
        simp only [WorstCaseCore.histProb, WorstCaseCore.W_eps, WorstCaseCore.Z0_eq_one ha0 ha1 hM.le,
          div_one]
        ring

theorem wcVar_eq {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) {N : ℕ}
    (hN : 0 < N) : wcVar inst N = ∑ h : WCHist E T N, wcPmf inst h * wcW inst h ^ 2 - 1 := by
  have hm := wcMean_eq_one inst hN
  have h0 := wcPmf_sum inst (N := N)
  have hW1 : ∑ h : WCHist E T N, wcPmf inst h * wcW inst h = 1 := hm
  unfold wcVar
  rw [hm]
  have e : ∀ h : WCHist E T N, wcPmf inst h * (wcW inst h - 1) ^ 2 =
      wcPmf inst h * wcW inst h ^ 2 - 2 * (wcPmf inst h * wcW inst h) + wcPmf inst h :=
    fun h => by ring
  rw [Finset.sum_congr rfl fun h _ => e h, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, hW1, h0]
  ring

theorem wcVar_wit {T : ℕ} (hT : 1 ≤ T) {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / T) {a M : ℝ}
    (ha0 : 0 < a) (ha1 : a < 1) (hM : 1 < M) {N : ℕ} (hN : 0 < N) :
    wcVar (witInst T (wgrid T hT ε hε0 hε) a M ha1 hM) N = WorstCaseCore.VarW a M T N ε := by
  rw [wcVar_eq _ hN, E2_wit hT hε0 hε ha0 ha1 hM]
  unfold WorstCaseCore.VarW
  rw [WorstCaseCore.EW_eq_one ha0 ha1 hM.le T hN ε]
  ring

theorem probLE_wit (g : GridSpace 1) (hg : gridAt g 1 - gridAt g 0 = 1) {a M : ℝ} (ha0 : 0 < a)
    (ha1 : a < 1) (hM : 1 < M) {N : ℕ} (hN : 0 < N) (ε : ℝ) :
    wcProbLE (witInst 1 g a M ha1 hM) N a = WorstCaseCore.probWle a M N ε := by
  classical
  set inst := witInst 1 g a M ha1 hM with hinst
  have hZ : ∑ x, inst.pi0 x * Real.exp (inst.d x) = 1 := witZ _ ha0 ha1 hM
  have hW : ∀ h : WCHist (Fin 2) 1 N, wcW inst h =
      WorstCaseCore.empMean (fun i => finTwoEquiv (h.1 i)) (WorstCaseCore.wt a M) := by
    intro h
    unfold wcW
    rw [hZ, div_one, Fin.prod_univ_one]
    unfold WorstCaseCore.empMean
    congr 1
    refine Finset.sum_congr rfl fun l _ => ?_
    show Real.exp ((gridAt g (0 + 1) - gridAt g (0 + 1 - 1)) *
      WorstCaseCore.dW a M (finTwoEquiv (wcPop h 0 l))) = _
    rw [show (0 : ℕ) + 1 = 1 from rfl, show (1 : ℕ) - 1 = 0 from rfl, hg, one_mul, wcPop_zero,
      WorstCaseCore.exp_dW ha0 (by linarith)]
  have hL : wcProbLE inst N a = ∑ x0 : Fin N → Fin 2, (∏ i, inst.pi0 (x0 i)) *
      (if WorstCaseCore.empMean (fun i => finTwoEquiv (x0 i)) (WorstCaseCore.wt a M) ≤ a
        then (1 : ℝ) else 0) := by
    unfold wcProbLE
    rw [show (∑ h : WCHist (Fin 2) 1 N, if wcW inst h ≤ a then wcPmf inst h else 0) =
        ∑ h : WCHist (Fin 2) 1 N, wcPmf inst h * (if wcW inst h ≤ a then (1 : ℝ) else 0) from
      Finset.sum_congr rfl fun h _ => by split_ifs <;> simp]
    rw [sum_wcPmf_mul]
    refine Finset.sum_congr rfl fun x0 _ => ?_
    simp only [hW]
    rw [← Finset.sum_mul, pathP_sum, one_mul]
  have hR : WorstCaseCore.probWle a M N ε = ∑ y : Fin N → Bool,
      (∏ i, WorstCaseCore.pi0 a M (y i)) *
        (if WorstCaseCore.empMean y (WorstCaseCore.wt a M) ≤ a then (1 : ℝ) else 0) := by
    unfold WorstCaseCore.probWle
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun y _ => ?_
    have e : ∀ As : Fin (1 - 1) → Fin N → Fin N,
        WorstCaseCore.histProb a M 1 N ε (y, As) *
            (if WorstCaseCore.W_eps a M 1 N ε (y, As) ≤ a then (1 : ℝ) else 0) =
          ((∏ i, WorstCaseCore.pi0 a M (y i)) *
            (if WorstCaseCore.empMean y (WorstCaseCore.wt a M) ≤ a then (1 : ℝ) else 0)) *
            WorstCaseCore.pathProb (WorstCaseCore.gPot a M ε) (1 - 1) y As := by
      intro As
      rw [WorstCaseCore.W_eps_T1 ha0 ha1 hM.le ε]
      simp only [WorstCaseCore.histProb]
      ring
    rw [Finset.sum_congr rfl fun As _ => e As, ← Finset.mul_sum,
      WorstCaseCore.sum_pathProb _ (WorstCaseCore.hS_gPot hN) (1 - 1) y, mul_one]
  rw [hL, hR]
  exact Fintype.sum_equiv (Equiv.arrowCongr (Equiv.refl (Fin N)) finTwoEquiv) _ _ (fun _ => rfl)

theorem probLE_nonneg {E : Type} [Fintype E] {T : ℕ} (inst : WorstCaseInstance E T) (N : ℕ)
    (a : ℝ) : 0 ≤ wcProbLE inst N a := by
  classical
  unfold wcProbLE
  exact Finset.sum_nonneg fun h _ => by split_ifs <;> simp [wcPmf_nonneg inst h]

theorem wgrid_one_incr (h0 : (0 : ℝ) < 1 / 2) (h1 : (1 / 2 : ℝ) < 1 / ((1 : ℕ) : ℝ)) :
    gridAt (wgrid 1 le_rfl (1 / 2) h0 h1) 1 - gridAt (wgrid 1 le_rfl (1 / 2) h0 h1) 0 = 1 := by
  rw [gridAt_wgrid le_rfl h0 h1 le_rfl, gridAt_wgrid le_rfl h0 h1 (Nat.zero_le 1),
    WorstCaseCore.grid_last, WorstCaseCore.grid_zero le_rfl]
  norm_num

/-! ## 10. Conjuncts 2, 3 -/

theorem sharp_var (T N : ℕ) (hT : 1 ≤ T) (hN : 1 ≤ N) (M : ℝ) (hM : 1 ≤ M) (η : ℝ) (hη : 0 < η) :
    ∃ inst : WorstCaseInstance (Fin 2) T, wcM inst = M ∧ Vbound M N T - η < wcVar inst N := by
  have hN0 : 0 < N := hN
  have hTr : (0 : ℝ) < T := by exact_mod_cast hT
  rcases eq_or_lt_of_le hM with rfl | hM1
  · let g := wgrid T hT (1 / (2 * T)) (by positivity)
      (one_div_lt_one_div_of_lt hTr (by linarith))
    refine ⟨unifInst T g, unif_M g, ?_⟩
    rw [unif_var g hN0]
    simp only [Vbound, sub_self, zero_mul]
    linarith
  · obtain ⟨a, ε, ha0, ha1, hε0, hε1, hV⟩ := WorstCaseCore.claim1_sharpness hM hN hT (half_pos hη)
    refine ⟨witInst T (wgrid T hT ε hε0 hε1) a M ha1 hM1, wit_M _ ha0 ha1 hM1, ?_⟩
    rw [wcVar_wit hT hε0 hε1 ha0 ha1 hM1 hN0]
    unfold Vbound
    linarith

theorem sharp_tail (N : ℕ) (hN : 1 ≤ N) (M a : ℝ) (hM : 1 ≤ M) (ha0 : 0 < a) (ha1 : a < 1) :
    ∃ inst : WorstCaseInstance (Fin 2) 1, wcM inst = M ∧
      1 - N * (1 - a) / (M - a) ≤ wcProbLE inst N a ∧
      ((N : ℝ) ≤ (M - a) / (2 * (1 - a)) → 1 / 2 ≤ wcProbLE inst N a) := by
  have hN0 : 0 < N := hN
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have h1a : (1 : ℝ) - a ≠ 0 := by linarith
  have hg0 : (0 : ℝ) < 1 / 2 := by norm_num
  have hg1 : (1 / 2 : ℝ) < 1 / ((1 : ℕ) : ℝ) := by norm_num
  rcases eq_or_lt_of_le hM with rfl | hM1
  · refine ⟨unifInst 1 (wgrid 1 le_rfl (1 / 2) hg0 hg1), unif_M _, ?_, ?_⟩
    · have h0 := probLE_nonneg (unifInst 1 (wgrid 1 le_rfl (1 / 2) hg0 hg1)) N a
      have e : (1 : ℝ) - N * (1 - a) / (1 - a) = 1 - N := by
        rw [mul_div_assoc, div_self h1a, mul_one]
      rw [e]
      linarith
    · intro h
      exfalso
      have e : (1 - a) / (2 * (1 - a)) = (1 : ℝ) / 2 := by
        rw [div_eq_iff (mul_ne_zero two_ne_zero h1a)]; ring
      rw [e] at h
      linarith
  · have hP := probLE_wit (wgrid 1 le_rfl (1 / 2) hg0 hg1) (wgrid_one_incr hg0 hg1) ha0 ha1 hM1
      hN0 (1 / 2)
    refine ⟨witInst 1 (wgrid 1 le_rfl (1 / 2) hg0 hg1) a M ha1 hM1, wit_M _ ha0 ha1 hM1, ?_, ?_⟩
    · rw [hP]
      exact WorstCaseCore.claim2 ha0 ha1 hM hN0 _
    · intro h
      rw [hP]
      exact WorstCaseCore.consequence_half ha0 ha1 hM hN0 _ h

/-! ## 11. The theorem -/

/-- **Theorem 4, worst case** (all six conjuncts of `SmcBvs.thm_smc_worst_case`). -/
theorem thm_smc_worst_case_proof :
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N : ℕ), 1 ≤ N →
      wcMean inst N = 1 ∧ wcVar inst N ≤ Vbound (wcM inst) N T) ∧
    (∀ (T N : ℕ), 1 ≤ T → 1 ≤ N → ∀ M : ℝ, 1 ≤ M → ∀ ε : ℝ, 0 < ε →
      ∃ inst : WorstCaseInstance (Fin 2) T, wcM inst = M ∧ Vbound M N T - ε < wcVar inst N) ∧
    (∀ N : ℕ, 1 ≤ N → ∀ M a : ℝ, 1 ≤ M → 0 < a → a < 1 →
      ∃ inst : WorstCaseInstance (Fin 2) 1, wcM inst = M ∧
        1 - N * (1 - a) / (M - a) ≤ wcProbLE inst N a ∧
        ((N : ℝ) ≤ (M - a) / (2 * (1 - a)) → 1 / 2 ≤ wcProbLE inst N a)) ∧
    (∀ (M : ℝ) (T N R p : ℕ) (α s : ℝ), 1 ≤ M → 0 < α → α < 1 → 1 ≤ R → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * M * ellA R p α / s ^ 2 ≤ N → epsB M T N (ellA R p α) ≤ s) ∧
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N : ℕ) (α s : ℝ),
      0 < α → α < 1 → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * wcM inst * Real.log (2 / α) / s ^ 2 ≤ N →
      wcProbAbsGt inst N s ≤ α) ∧
    (∀ (E : Type) [Fintype E] (T : ℕ) (inst : WorstCaseInstance E T) (N R p : ℕ) (α s : ℝ),
      0 < α → α < 1 → 1 ≤ R → 0 < s → s ≤ 1 → 1 ≤ N →
      4 * (T + 1) * wcM inst * ellA R p α / s ^ 2 ≤ N →
      wcProbAbsGt inst N s ≤ α) :=
  ⟨fun _ _ _ inst _ hN => ⟨wcMean_eq_one inst hN, wcVar_le inst hN⟩,
    fun T N hT hN M hM ε hε => sharp_var T N hT hN M hM ε hε,
    fun N hN M a hM ha0 ha1 => sharp_tail N hN M a hM ha0 ha1,
    fun M T N R p α s hM hα0 hα1 hR hs0 hs1 _ h => epsB_le M T N R p α s hM hα0 hα1 hR hs0 hs1 h,
    fun _ _ _ inst N α s hα0 hα1 hs0 hs1 hN h => tail_wc inst N α s hα0 hα1 hs0 hs1 hN h,
    fun _ _ _ inst N R p α s hα0 hα1 hR hs0 hs1 hN h =>
      tail_wc_ell inst N R p α s hα0 hα1 hR hs0 hs1 hN h⟩

end SmcBvs.Thm4.WorstCase
