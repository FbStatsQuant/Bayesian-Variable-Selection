import SmcBvs.Thm5.Statement
import SmcBvs.Thm5.Design
import SmcBvs.Thm5.Scoring
import SmcBvs.Thm5.CertS0
import SmcBvs.Thm5.CertC2
import SmcBvs.Thm5.TransferT
import SmcBvs.Thm5.LargeSample
import SmcBvs.Thm5.Improve

/-!
# Theorem 5 (`thm:bridge`), Corollary 4 (`cor:visit`), Remark `rem:search`: main theorems

The 17 mains, stated with the definitions of `SmcBvs.Thm5.Statement`. Each is proved by the lemma of the same name in
the helper modules, or by a short combination of them. No `variable` blocks, no `[Fact …]`; every mathematical
hypothesis is an explicit argument. Fidelity map:
`Lean/CP1_thm5.md`.

* Part T at fixed data: `thm_bridge_T1` … `thm_bridge_T5`.
* Part T in large samples: `thm_bridge_T_large` (P4 or the general-`B_n` condition); at `z_n = S₀`:
  `thm_bridge_S0` (with C1(b) and the converse of C2(ii)).
* Part C: `thm_bridge_C1a`, `thm_bridge_C2i`, `thm_bridge_C2i_search` (C2(i′)), `thm_bridge_C2ii`.
* Guarded delivery: `thm_bridge_guarded`. Corollary 4: `cor_visit`. Remark `rem:search`: `rem_search`,
  `rem_search_P2`, `rem_search_SP`. Declared restriction D-T5-1 quantified: `thm_bridge_retained`.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

universe u

namespace SmcBvs

/-! ## Part T at fixed data (`04`, Part T) -/

/-- **Theorem 5, T(1) (evidence form), with Step 0.** Fixed valid data, frozen calibration, any `B`, `z ∈ Ω`, any
dependence between the islands. Pointwise: `D_r ≤ ē_r ∈ [0, 1]`, `D ≤ R⁻¹ ∑_r D_r`, and on `{min_r W_r ≥ a}`,
`D ≤ (aR)⁻¹ ∑_r W_r ē_r`. In mean: `E[W_r ē_r] ≤ (B + 5) δ_z`, `E D_r ≤ (B + 5) δ_z + E(1 - W_r)⁺`,
`P(D_r > θ, W_r ≥ a) ≤ (B + 5) δ_z / (aθ)`, `E D ≤ (B + 5) δ_z + R⁻¹ ∑_r E(1 - W_r)⁺`, and the pooled form
`P(D > θ, min_r W_r ≥ a) ≤ (B + 5) δ_z / (aθ)`. -/
theorem thm_bridge_T1 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (z : Finset (Fin p)) (hz : z ∈ Omega D) :
    -- Step 0 (every outcome)
    (∀ ω r, errIsland D ss c z (U ω) r ≤ eBar D ss c z (U ω r) ∧
      0 ≤ eBar D ss c z (U ω r) ∧ eBar D ss c z (U ω r) ≤ 1) ∧
    (∀ ω, errPool D ss c z (U ω) ≤ (∑ r, errIsland D ss c z (U ω) r) / R) ∧
    (∀ ω, ∀ a : ℝ, 0 < a → (∀ r, a ≤ Wr D ss c (U ω) r) →
      errPool D ss c z (U ω) ≤ (∑ r, Wr D ss c (U ω) r * eBar D ss c z (U ω r)) / (a * R)) ∧
    -- `E[W_r ē_r] ≤ (B + 5) δ_z`
    (∀ r, Integrable (fun ω => Wr D ss c (U ω) r * eBar D ss c z (U ω r)) P ∧
      ∫ ω, Wr D ss c (U ω) r * eBar D ss c z (U ω r) ∂P ≤ ((ss.B : ℝ) + 5) * deltaZ D z) ∧
    -- `E D_r ≤ (B + 5) δ_z + E(1 - W_r)⁺`
    (∀ r, Integrable (fun ω => errIsland D ss c z (U ω) r) P ∧
      Integrable (fun ω => max (1 - Wr D ss c (U ω) r) 0) P ∧
      ∫ ω, errIsland D ss c z (U ω) r ∂P
        ≤ ((ss.B : ℝ) + 5) * deltaZ D z + ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P) ∧
    -- `P(D_r > θ, W_r ≥ a) ≤ (B + 5) δ_z / (aθ)`
    (∀ r, ∀ a θ : ℝ, 0 < a → 0 < θ →
      P {ω | θ < errIsland D ss c z (U ω) r ∧ a ≤ Wr D ss c (U ω) r}
        ≤ ENNReal.ofReal (((ss.B : ℝ) + 5) * deltaZ D z / (a * θ))) ∧
    -- `E D ≤ (B + 5) δ_z + R⁻¹ ∑_r E(1 - W_r)⁺`
    (Integrable (fun ω => errPool D ss c z (U ω)) P ∧
      ∫ ω, errPool D ss c z (U ω) ∂P
        ≤ ((ss.B : ℝ) + 5) * deltaZ D z + (∑ r, ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P) / R) ∧
    -- pooled form
    (∀ a θ : ℝ, 0 < a → 0 < θ →
      P {ω | θ < errPool D ss c z (U ω) ∧ ∀ r, a ≤ Wr D ss c (U ω) r}
        ≤ ENNReal.ofReal (((ss.B : ℝ) + 5) * deltaZ D z / (a * θ))) :=
  T5.thm_bridge_T1 D hD ss c hR P hP U hU z hz

/-- **Theorem 5, T(2) (start form).** For every grid and every `N`: `E(1 - W_r)⁺ ≤ π(z) max{o₀(z), ρ_z}` and
`E|W_r - 1| ≤ 2 π(z) max{o₀(z), ρ_z}`. -/
theorem thm_bridge_T2 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (z : Finset (Fin p)) (hz : z ∈ Omega D) :
    (∀ r, Integrable (fun ω => max (1 - Wr D ss c (U ω) r) 0) P ∧
      ∫ ω, max (1 - Wr D ss c (U ω) r) 0 ∂P ≤ piPost D z * max (o0Z D ss z) (rhoZ D z)) ∧
    (∀ r, Integrable (fun ω => |Wr D ss c (U ω) r - 1|) P ∧
      ∫ ω, |Wr D ss c (U ω) r - 1| ∂P ≤ 2 * piPost D z * max (o0Z D ss z) (rhoZ D z)) :=
  T5.thm_bridge_T2 D hD ss c hR P hP U hU z hz

/-- **Theorem 5, T(3) (visit form)**, with the explicit `U = Uvis = (RN)⁻¹ ∑_{r,i} V_i e_i`: `0 ≤ U ≤ 1` and
`D ≤ ν + U` on every outcome; `E U ≤ (1 - E ν) min{1, (B + 5) ρ_z}`; `E[W_r ν_r] ≤ δ_z`. -/
theorem thm_bridge_T3 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (hP : IsProbabilityMeasure P)
    (U : Ω' → Fin R → ℕ → ℝ) (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r)
    (z : Finset (Fin p)) (hz : z ∈ Omega D) :
    (∀ ω, 0 ≤ Uvis D ss c z (U ω) ∧ Uvis D ss c z (U ω) ≤ 1) ∧
    (∀ ω, errPool D ss c z (U ω) ≤ nuPool D ss c z (U ω) + Uvis D ss c z (U ω)) ∧
    (Integrable (fun ω => Uvis D ss c z (U ω)) P ∧ Integrable (fun ω => nuPool D ss c z (U ω)) P ∧
      ∫ ω, Uvis D ss c z (U ω) ∂P
        ≤ (1 - ∫ ω, nuPool D ss c z (U ω) ∂P) * min 1 (((ss.B : ℝ) + 5) * rhoZ D z)) ∧
    (∀ r, Integrable (fun ω => Wr D ss c (U ω) r * nuIsland D ss c z (U ω r)) P ∧
      ∫ ω, Wr D ss c (U ω) r * nuIsland D ss c z (U ω r) ∂P ≤ deltaZ D z) :=
  T5.thm_bridge_T3 D hD ss c hR P hP U hU z hz

/-- **Theorem 5, T(4) (best model).** If `π(z) > 1/2` then `HPM = MPM = z`, and for any scored set `Sc ⊆ Ω` with
`≻`-largest element `Ĥ` (S5; the released or the augmented method): `Ĥ = z` iff `z ∈ Sc`. -/
theorem thm_bridge_T4 {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p))
    (hz : 1 / 2 < piPost D z) :
    hpmPost D = z ∧ mpmPost D = z ∧
      ∀ (Sc : Finset (Finset (Fin p))) (H : Finset (Fin p)), IsBestScored D Sc H → (H = z ↔ z ∈ Sc) :=
  T5.thm_bridge_T4 D hD z hz

/-- **Theorem 5, T(5) (list outputs, P1).** For a list `T ⊆ Ω` containing `z` (list outputs: the exact
renormalisation of `γ` on `T`): `|PIP^list_j - PIP_j| ≤ 1 - π(T) ≤ δ_z`, `|PIP^list_j - 1{j ∈ z}| ≤ δ_z`,
`1 - δ_z ≤ Z_list / Z ≤ 1`, and `MPM^list = z` if `π(z) > 1/2`. If `z ∈ Sc ⊆ Ω`, `π(z) > 1/2` and `T` is the top
store of `Sc`, then `z ∈ T`. -/
theorem thm_bridge_T5 {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p)) :
    (∀ T : Finset (Finset (Fin p)), T ⊆ Omega D → z ∈ T →
      (∀ j, |pipList D T j - pipPost D j| ≤ 1 - piSet D T) ∧ 1 - piSet D T ≤ deltaZ D z ∧
      (∀ j, |pipList D T j - indZ z j| ≤ deltaZ D z) ∧
      1 - deltaZ D z ≤ zList D T / Zev D ∧ zList D T / Zev D ≤ 1 ∧
      (1 / 2 < piPost D z → mpmList D T = z)) ∧
    (∀ Sc T : Finset (Finset (Fin p)), Sc ⊆ Omega D → z ∈ Sc → 1 / 2 < piPost D z → IsTopStore D Sc T →
      z ∈ T) :=
  T5.thm_bridge_T5 D hD z

/-! ## Part T in large samples (`04`, "Large samples") -/

/-- **Theorem 5, Part T, large samples.** A sequence of joint experiments (`n ↦ (Ps n, E n)`, `R n` islands, possibly
growing), outputs satisfying S5 on the launch event (P1 only for the list bullet), a measurable target `z_n = zOf n (data, calibration)` with
`Π(z_n ∣ D_n) → 1` in probability (on `𝓛_n`), and either `B_n ≤ 16` (P4) or `(B_n + 5) ρ_{z_n} = o_P(1)`. Then, with
`D, D_r, ν` at `z = z_n` and every probability taken on `𝓛_n`:
* T(4), T(5): `P(z_n ∈ Sc, HPM̂ ≠ z_n) → 0`; on `{z_n ∈ Tlist}` the list errors are at most `δ_{z_n}`;
* T(1): `P(D_r > θ, W_r ≥ a) → 0` (every island index sequence), `P(D > θ, min_r W_r ≥ a) → 0`,
  `P(min_r W_r ≥ a, MPM̂ ≠ z_n) → 0`;
* T(3): `P(D > ν + ε) → 0`, `P(ν ≤ 1/2 - ε, MPM̂ ≠ z_n) → 0`;
* T(2): if `o₀(z_n) → 0` in probability then `P(|W_r - 1| > ε) → 0` and `P(D > ε) → 0`. -/
theorem thm_bridge_T_large {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (p n) (R n) (Ω' n)) (hLaw : ∀ n, RunLaw (Ps n) (E n))
    (hR : ∀ n, 1 ≤ R n) (out : ∀ n, Ω' n → RunOut (p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))) (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf)
    (hmove : (∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) ∨
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < ((((E n).ss ω).B : ℝ) + 5) * (E n).rho (zOf n) ω) :
    -- T(4), T(5)
    LaunchNull Ps E (fun n ω => (E n).tgt (zOf n) ω ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ (E n).tgt (zOf n) ω) ∧
    ((∀ n, StoreSpec (E n) (out n)) →
      ∀ n, ∀ ω ∈ (E n).launch, (E n).tgt (zOf n) ω ∈ (out n ω).Tlist →
        (∀ j, |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ ((E n).tgt (zOf n) ω) j| ≤ (E n).delta (zOf n) ω) ∧
        |zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) - 1| ≤ (E n).delta (zOf n) ω) ∧
    -- T(1)
    (∀ (rs : ∀ n, Fin (R n)) (a θ : ℝ), 0 < a → 0 < θ →
      LaunchNull Ps E fun n ω => θ < (E n).errR (zOf n) ω (rs n) ∧ a ≤ (E n).W ω (rs n)) ∧
    (∀ a θ : ℝ, 0 < a → 0 < θ →
      LaunchNull Ps E fun n ω => θ < (E n).err (zOf n) ω ∧ ∀ r, a ≤ (E n).W ω r) ∧
    (∀ a : ℝ, 0 < a →
      LaunchNull Ps E fun n ω => (∀ r, a ≤ (E n).W ω r) ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    -- T(3)
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω + ε < (E n).err (zOf n) ω) ∧
    (∀ ε : ℝ, 0 < ε →
      LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧ (E n).mpm ω ≠ (E n).tgt (zOf n) ω) ∧
    -- T(2)
    ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).o0 (zOf n) ω) →
      (∀ (rs : ∀ n, Fin (R n)) (ε : ℝ), 0 < ε → LaunchNull Ps E fun n ω => ε < |(E n).W ω (rs n) - 1|) ∧
      ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ε < (E n).err (zOf n) ω) :=
  T5.thm_bridge_T_large Ps E hLaw hR out hOut zOf hzm hconc hmove

/-- **Theorem 5 at the true model `z_n = S₀`: the input from Theorem 2, the scored-truth bounds, C1(b), and the
converse of C2(ii).** Fixed constants as in Theorem 2(b) (`C_β > C_sel(s, A)`). There are `C_E`, `n_E`, chosen before
the law, such that for every law of the data satisfying the hypotheses of Theorem 2(b) (A7′(b) from `n_β`):
(IN) `E*{1 - Π(S₀ ∣ D_n)} ≤ C_E r_n` from `max{n_{C_q+1}, n_β, n_E}` on (the constants of `thm_th_select`, item 4);
and for every joint experiment with this data law and outputs satisfying S5 on `𝓛_n` (released or augmented method,
any calibration, all `N, R, T, L`): `Π(S₀ ∣ D_n) → 1` and `δ_{S₀} = O_P(r_n)` on `𝓛_n`, and for
`n ≥ max{n_{C_q+1}, n_β, n_E}` and every tolerance `t ≥ 0`:
`P(S₀ ∈ Sc, HPM̂ ≠ S₀) ≤ 2 C_E r_n`; the three bounds of C1(b) (at `Ĥ = HPM̂`, `D` at `S₀`); and
`P(S₀ ∈ CH, s₀ ≤ 16, (H) fails at S₀) ≤ 2 C_E r_n`. -/
theorem thm_bridge_S0 (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    ∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
      ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
        -- (IN): `C_E`, `n_E` are constants of Theorem 2(b)
        (∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
          OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n))) ∧
        ∀ (R : ℕ → ℕ) (Ω' : ℕ → Type u) [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
          (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (out : ∀ n, Ω' n → RunOut (tr.p n) (R n)),
          (∀ n, Measurable (E n).Dat) → (∀ n, (Ps n).map (E n).Dat = P n) →
          (∀ n, RunOutSpec (E n) (out n)) →
          -- concentration at `S₀`, and `δ_{S₀} = O_P(r_n)`, on `𝓛_n`
          LaunchConc Ps E (fun n _ _ => tr.S0 n) ∧
          (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
            Ps n {ω | ω ∈ (E n).launch ∧ K * rN n < deltaZ ((E n).Dat ω) (tr.S0 n)} ≤ ENNReal.ofReal ε) ∧
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            -- T(4) at `S₀`
            Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧ (out n ω).hpm ≠ tr.S0 n}
              ≤ ENNReal.ofReal (2 * CE * rN n) ∧
            -- C1(b), (AG-M)
            Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧
                passAGM ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm ∧
                (E n).mpm ω ≠ tr.S0 n}
              ≤ ENNReal.ofReal (2 * CE * rN n) ∧
            -- C1(b), (AG-P)_t
            (∀ t : ℝ, 0 ≤ t →
              Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧
                  passAGP ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm t ∧
                  t < (E n).err (fun _ _ => tr.S0 n) ω}
                ≤ ENNReal.ofReal (2 * CE * rN n)) ∧
            -- C1(b), (EV)_t
            (∀ t : ℝ, 0 ≤ t →
              Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).Sc ∧
                  passEV ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm t ∧
                  t + deltaZ ((E n).Dat ω) (tr.S0 n) < |(E n).Zhat ω / Zev ((E n).Dat ω) - 1|}
                ≤ ENNReal.ofReal (2 * CE * rN n)) ∧
            -- converse of C2(ii) (joint form)
            Ps n {ω | ω ∈ (E n).launch ∧ tr.S0 n ∈ (out n ω).CH ∧ (tr.S0 n).card ≤ uCap ∧
                ¬ PassH ((E n).Dat ω) (tr.S0 n)}
              ≤ ENNReal.ofReal (2 * CE * rN n) :=
  T5.thm_bridge_S0 s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ

/-! ## Part C (`04`, Part C) -/

/-- **Theorem 5, C1(a) (any data).** Fixed valid data, any calibration and streams, `z ∈ Ω`, `t ∈ ℝ`; on
`{Ĥ = z}` (here `Ĥ := z`): (AG-M) gives `MPM̂ = z`; (AG-P)_t gives `D ≤ t`; (EV)_t gives
`π(z)(1 - t) ≤ Ẑ/Z ≤ π(z)(1 + t)`, hence `|Ẑ/Z - 1| ≤ t + δ_z`. -/
theorem thm_bridge_C1a {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (u : Fin R → ℕ → ℝ) (z : Finset (Fin p)) (hz : z ∈ Omega D) (t : ℝ) :
    (passAGM D ss c u z → mpmHat D ss c u = z) ∧
    (passAGP D ss c u z t → errPool D ss c z u ≤ t) ∧
    (passEV D ss c u z t →
      piPost D z * (1 - t) ≤ ZhatPool D ss c u / Zev D ∧ ZhatPool D ss c u / Zev D ≤ piPost D z * (1 + t) ∧
      |ZhatPool D ss c u / Zev D - 1| ≤ t + deltaZ D z) :=
  T5.thm_bridge_C1a D hD ss c u z hz t

/-- **Theorem 5, C2(i) (containment; a property of the posterior).** A1–A4, A6 with `1 ≤ s₀ ≤ s`, the floor of
A7′(a) on the window `u = 16`, A7′(b) from `n_β` with `C_β > C_cert/φ` (A5 not assumed). Then the probability that
some `S ∈ Ω` with `|S| ≤ 16`, `S ⊉ S₀` is add-stationary tends to zero (law of the data). Hence, for every list of
candidates `CH ⊆ Ω` chosen in any way from the data and the run, `P((H) passes at some Ŝ ∈ CH with Ŝ ⊉ S₀) → 0`,
and `P(s₀ > 16, (H) passes at some Ŝ ∈ CH) → 0`. -/
theorem thm_bridge_C2i (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (s : ℕ) (A L κbar φ Cβ : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1)
    (hA1 : GaussianLinearModel tr P) (hA2 : Sparsity tr s) (hs0 : ∀ n, 1 ≤ (tr.S0 n).card)
    (hA3 : Dimension tr A) (hA4 : SubGaussian tr L) (hA6 : BoundedSNR tr κbar)
    (hfloor : WindowFloor tr φ fun _ => uCap) (hCβ : Ccert / φ < Cβ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) :
    Tendsto (fun n => P n {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S}) atTop (𝓝 0) ∧
    ∀ (R : ℕ → ℕ) (Ω' : ℕ → Type u) [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
      (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (CH : ∀ n, Ω' n → Finset (Finset (Fin (tr.p n)))),
      (∀ n, Measurable (E n).Dat) → (∀ n, (Ps n).map (E n).Dat = P n) →
      (∀ n, ∀ ω ∈ (E n).launch, CH n ω ⊆ Omega ((E n).Dat ω)) →
      LaunchNull Ps E (fun n ω => ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S ∧ ¬ tr.S0 n ⊆ S) ∧
      LaunchNull Ps E (fun n ω => uCap < (tr.S0 n).card ∧ ∃ S ∈ CH n ω, PassH ((E n).Dat ω) S) :=
  have disp := T5.c2i_display tr P s A L κbar φ Cβ hA hL hκ hφ0 hφ1 hA1 hA2 hs0 hA3 hA4 hA6 hfloor hCβ nβ hβ
  ⟨disp, T5.c2i_lists tr P disp⟩

/-- **Declared restriction D-T5-1, quantified (Lemma `A7:design`(i)).** Under A1, A3, A4 there is an index `n_D` such
that for `n ≥ n_D` the probability that some raw column is constant in the sample is at most `4/n`. So the data sets
excluded from the launch event by `ValidData` (a constant column) have probability `≤ 4/n = o(r_n)` at `S₀`. -/
theorem thm_bridge_retained (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (A L : ℝ)
    (hA1 : GaussianLinearModel tr P) (hA3 : Dimension tr A) (hA4 : SubGaussian tr L) :
    ∃ nD : ℕ, ∀ n : ℕ, nD ≤ n →
      P n {D | ∃ j : Fin (tr.p n), IsConstVec (xcol D j)} ≤ ENNReal.ofReal (4 / (n : ℝ)) :=
  T5.const_column_prob tr P A L hA1 hA3 hA4

/-- **Theorem 5, C2(i′) (released implementation; condition P5).** Under the assumptions of C2(i), the probability that
a local search of the final run ends with `no_improvement` at a model `S̃` with `|S̃| ≤ 16` and `S̃ ⊉ S₀` tends to
zero. `LS n ω` is the set of such endpoints; P5 is `NoImprovementAt` on `𝓛_n`. -/
theorem thm_bridge_C2i_search (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (s : ℕ) (A L κbar φ Cβ : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1)
    (hA1 : GaussianLinearModel tr P) (hA2 : Sparsity tr s) (hs0 : ∀ n, 1 ≤ (tr.S0 n).card)
    (hA3 : Dimension tr A) (hA4 : SubGaussian tr L) (hA6 : BoundedSNR tr κbar)
    (hfloor : WindowFloor tr φ fun _ => uCap) (hCβ : Ccert / φ < Cβ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n)
    {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (hDat : ∀ n, Measurable (E n).Dat)
    (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    (LS : ∀ n, Ω' n → Finset (Finset (Fin (tr.p n))))
    (hP5 : ∀ n, ∀ ω ∈ (E n).launch, NoImprovementAt ((E n).Dat ω) (LS n ω)) :
    LaunchNull Ps E (fun n ω => ∃ S ∈ LS n ω, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S) :=
  T5.c2i_search tr P Ps E hDat hmap LS hP5
    (thm_bridge_C2i.{0} tr P s A L κbar φ Cβ hA hL hκ hφ0 hφ1 hA1 hA2 hs0 hA3 hA4 hA6 hfloor hCβ nβ hβ).1

/-- **Theorem 5, C2(ii) (best model; augmented method, condition AM).** The hypotheses of Theorem 2(b), the floor of
A7′(a) on the window `max{j₀, 16}`, A7′(b) from `n_β` with `C_β > max{C_sel(s, A), C_cert/φ}`. For every calibration
and all `N, R, T, L`, in the uninterrupted run of the augmented method (outputs `out`: S5 for the enlarged scored set,
AM's subset closure): `P((H) passes at some Ŝ ∈ CH, Ĥ ≠ S₀) → 0`; hence the three bounds of C1(b) hold with
"(H) passes at some `Ŝ ∈ CH`" in place of "`S₀ ∈ Sc`" and `o(1)` in place of `2 C_E r_n` (every `t_n ≥ 0`). -/
theorem thm_bridge_C2ii (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : max (Csel s A) (Ccert / φ) < Cβ)
    (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (hSel : SelAssumptions tr P s A L cψ κbar φ)
    (hfloor : WindowFloor tr φ fun n => max (j0sel A (tr.S0 n).card) uCap)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n)
    {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (hDat : ∀ n, Measurable (E n).Dat)
    (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    (out : ∀ n, Ω' n → RunOut (tr.p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hAM : ∀ n, AMSpec (E n) (out n)) :
    LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧ (out n ω).hpm ≠ tr.S0 n) ∧
    LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧
      passAGM ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm ∧ (E n).mpm ω ≠ tr.S0 n) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) →
      LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧
        passAGP ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
        t n < (E n).err (fun _ _ => tr.S0 n) ω)) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) →
      LaunchNull Ps E (fun n ω => (∃ S ∈ (out n ω).CH, PassH ((E n).Dat ω) S) ∧
        passEV ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
        t n + deltaZ ((E n).Dat ω) (tr.S0 n) < |(E n).Zhat ω / Zev ((E n).Dat ω) - 1|)) :=
  T5.c2ii s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ tr P hSel nβ hβ Ps E hDat hmap out hOut hAM
    (thm_bridge_C2i.{0} tr P s A L κbar φ Cβ hA hL hκ hφ0 hφ1 hSel.gl hSel.sparse hSel.s0_pos hSel.dim hSel.subg
      hSel.snr (fun n J hJ hc => hfloor n J hJ (le_trans hc (le_max_right _ _)))
      (lt_of_le_of_lt (le_max_right _ _) hCβ) nβ hβ).1

/-! ## Guarded delivery (`04`, "Guarded delivery") -/

/-- **Theorem 5, guarded delivery.** With `Cev` the completion event of the guarded call (S6: on `𝓛_n ∩ Cev` the
delivered outputs `outG` are the uninterrupted outputs `out`), for every event `Φ` read on the outputs (it may also
involve the data, the calibration and any quantity of the uninterrupted run): `P(𝓛_n ∩ Cev ∩ E^g) ≤ P(𝓛_n ∩ E)`. The
same for the augmented method, whose outputs are a deterministic post-processing `aug` (AM) of the data and of the
released outputs. Nothing is claimed conditionally on completion. -/
theorem thm_bridge_guarded {n p R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] (Ps : Measure Ω')
    (E : RunSetup n p R Ω') {α β : Type*} (out outG : Ω' → α) (Cev : Set Ω')
    (hS6 : RunGuardedSpec E Cev out outG) (aug : Data n p → α → β) :
    (∀ Φ : Ω' → α → Prop,
      Ps {ω | ω ∈ E.launch ∧ ω ∈ Cev ∧ Φ ω (outG ω)} ≤ Ps {ω | ω ∈ E.launch ∧ Φ ω (out ω)}) ∧
    (∀ Φ : Ω' → β → Prop,
      Ps {ω | ω ∈ E.launch ∧ ω ∈ Cev ∧ Φ ω (aug (E.Dat ω) (outG ω))}
        ≤ Ps {ω | ω ∈ E.launch ∧ Φ ω (aug (E.Dat ω) (out ω))}) :=
  T5.thm_bridge_guarded Ps E out outG Cev hS6 aug

/-! ## Corollary 4 (`cor:visit`) -/

/-- **Corollary 4 (visits).** Standing conditions, P3 (occupied models scored), `Π(z_n ∣ D_n) → 1` in probability and
`B_n ≤ 16` (P4); `D, ν` at `z = z_n`. Then `D ≤ ν + U` with `U = O_P(ρ_{z_n})`, and
`P(ν ≤ 1/2 - ε, {MPM̂ ≠ z_n} ∪ {HPM̂ ≠ z_n}) → 0`. Therefore, for every sequence of events `C_n` (in particular the
completion events, or the whole experiment): under (V½) `P(C_n, {MPM̂ ≠ z_n} ∪ {HPM̂ ≠ z_n}) → 0`; under (V0)
`P(C_n, D > ε) → 0`. With `C_n` the completion event of the guarded call (S6), the same holds for the delivered
outputs. -/
theorem cor_visit {p R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (p n) (R n) (Ω' n)) (hLaw : ∀ n, RunLaw (Ps n) (E n))
    (hR : ∀ n, 1 ≤ R n) (out : ∀ n, Ω' n → RunOut (p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hP3 : ∀ n, OccupiedScored (E n) (out n))
    (zOf : ∀ n, Data n (p n) → Calib → Finset (Fin (p n))) (hzm : ∀ n, TargetMeasurable (zOf n))
    (hconc : LaunchConc Ps E zOf) (hP4 : ∀ n, ∀ ω ∈ (E n).launch, ((E n).ss ω).B ≤ 16) :
    -- `D ≤ ν + U`, `U = O_P(ρ_{z_n})`
    (∀ n, ∀ ω ∈ (E n).launch, (E n).err (zOf n) ω ≤ (E n).nu (zOf n) ω + (E n).Uv (zOf n) ω) ∧
    (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧ K * (E n).rho (zOf n) ω < (E n).Uv (zOf n) ω} ≤ ENNReal.ofReal ε) ∧
    -- the display
    (∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => (E n).nu (zOf n) ω ≤ 1 / 2 - ε ∧
      ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
    -- (V½) and (V0) for any events `C_n`
    (∀ C : ∀ n, Set (Ω' n),
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ C n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ C n ∧
          ((E n).mpm ω ≠ (E n).tgt (zOf n) ω ∨ (out n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ C n ∧ ε < (E n).err (zOf n) ω)) ∧
    -- delivered outputs on the completion events
    (∀ (Cev : ∀ n, Set (Ω' n)) (outG : ∀ n, Ω' n → RunOut (p n) (R n)),
      (∀ n, RunGuardedSpec (E n) (Cev n) (out n) (outG n)) →
      ((∃ ε : ℝ, 0 < ε ∧ LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ 1 / 2 - ε < (E n).nu (zOf n) ω) →
        LaunchNull Ps E fun n ω => ω ∈ Cev n ∧
          ((outG n ω).mpmOf ≠ (E n).tgt (zOf n) ω ∨ (outG n ω).hpm ≠ (E n).tgt (zOf n) ω)) ∧
      ((∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ ε < (E n).nu (zOf n) ω) →
        ∀ ε : ℝ, 0 < ε → LaunchNull Ps E fun n ω => ω ∈ Cev n ∧ ε < (outG n ω).errOf ((E n).tgt (zOf n) ω))) :=
  T5.cor_visit Ps E hLaw hR out hOut hP3 zOf hzm hconc hP4

/-! ## Remark `rem:search` -/

/-- **Remark `rem:search` (recovery of the best model by search; scoring only).** The hypotheses of Theorem 2(b),
condition P1 and the search property (SP) `P(S₀ ∉ Sc) → 0` (on `𝓛_n`). Then
`P(HPM̂ ≠ S₀ or MPM^list ≠ S₀ or max_j |PIP^list_j - 1{j ∈ S₀}| > 1 - Π(S₀ ∣ D_n) or Z_list/Z < Π(S₀ ∣ D_n)) → 0`;
for every `ε > 0` there is `K_ε` with `P(max_j |PIP^list_j - 1{j ∈ S₀}| > K_ε r_n) ≤ ε` and
`P(|Z_list/Z - 1| > K_ε r_n) ≤ ε` for all large `n`; and C1(b) holds without the event `{S₀ ∈ Sc}`, with `o(1)` in
place of `2 C_E r_n`. -/
theorem rem_search (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ)
    (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (hSel : SelAssumptions tr P s A L cψ κbar φ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n)
    {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)] (Ps : ∀ n, Measure (Ω' n))
    (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n)) (hDat : ∀ n, Measurable (E n).Dat)
    (hmap : ∀ n, (Ps n).map (E n).Dat = P n)
    (out : ∀ n, Ω' n → RunOut (tr.p n) (R n)) (hOut : ∀ n, RunOutSpec (E n) (out n))
    (hP1 : ∀ n, StoreSpec (E n) (out n))
    (hSP : LaunchNull Ps E fun n ω => tr.S0 n ∉ (out n ω).Sc) :
    LaunchNull Ps E (fun n ω => (out n ω).hpm ≠ tr.S0 n ∨ mpmList ((E n).Dat ω) (out n ω).Tlist ≠ tr.S0 n ∨
      (∃ j, deltaZ ((E n).Dat ω) (tr.S0 n) < |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ (tr.S0 n) j|) ∨
      zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) < piPost ((E n).Dat ω) (tr.S0 n)) ∧
    (∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      Ps n {ω | ω ∈ (E n).launch ∧
          ∃ j, K * rN n < |pipList ((E n).Dat ω) (out n ω).Tlist j - indZ (tr.S0 n) j|} ≤ ENNReal.ofReal ε ∧
      Ps n {ω | ω ∈ (E n).launch ∧
          K * rN n < |zList ((E n).Dat ω) (out n ω).Tlist / Zev ((E n).Dat ω) - 1|} ≤ ENNReal.ofReal ε) ∧
    LaunchNull Ps E (fun n ω =>
      passAGM ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm ∧ (E n).mpm ω ≠ tr.S0 n) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) → LaunchNull Ps E (fun n ω =>
      passAGP ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
      t n < (E n).err (fun _ _ => tr.S0 n) ω)) ∧
    (∀ t : ℕ → ℝ, (∀ n, 0 ≤ t n) → LaunchNull Ps E (fun n ω =>
      passEV ((E n).Dat ω) ((E n).ss ω) ((E n).Cal ω) ((E n).U ω) (out n ω).hpm (t n) ∧
      t n + deltaZ ((E n).Dat ω) (tr.S0 n) < |(E n).Zhat ω / Zev ((E n).Dat ω) - 1|)) :=
  T5.rem_search s A L cψ κbar φ Cβ hA hL hcψ hκ hφ0 hφ1 hCβ tr P hSel nβ hβ Ps E hDat hmap out hOut hP1 hSP

/-- **Remark `rem:search`, when (SP) holds (condition P2).** At valid data with every block submodel of size at most
`K` scored (P2): a model inside one block with `2|S| ≤ n` (so `|S| ≤ K`) is scored; in particular every model of size
one is scored when `n ≥ 2` (for `s₀ = 1` this gives (SP) on `𝓛_n`). -/
theorem rem_search_P2 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (Sc : Finset (Finset (Fin p))) (hP2 : BlocksScored D ss Sc) (S : Finset (Fin p)) :
    ((∃ b : Fin ss.J, S ⊆ ss.blocks.block b) → 2 * S.card ≤ n → S ∈ Sc) ∧
    (S.card = 1 → 2 ≤ n → S ∈ Sc) :=
  T5.rem_search_P2 D hD ss Sc hP2 S

/-- **Remark `rem:search`, "(SP) holds" for `s₀ = 1` (joint form; condition P2).** If on the launch event every block
submodel of size at most `K` is scored (P2) and the true model has one predictor, then `P(S₀ ∉ Sc) → 0` on `𝓛_n`
(the search property (SP)). On `𝓛_n` every column is retained (D-T5-1), so the event is empty for `n ≥ 2`; the
paper's bound `4/n` for a non-retained true column is `thm_bridge_retained`. -/
theorem rem_search_SP (tr : TruthSeq) {R : ℕ → ℕ} {Ω' : ℕ → Type*} [∀ n, MeasurableSpace (Ω' n)]
    (Ps : ∀ n, Measure (Ω' n)) (E : ∀ n, RunSetup n (tr.p n) (R n) (Ω' n))
    (out : ∀ n, Ω' n → RunOut (tr.p n) (R n))
    (hP2 : ∀ n, ∀ ω ∈ (E n).launch, BlocksScored ((E n).Dat ω) ((E n).ss ω) (out n ω).Sc)
    (hs0 : ∀ n, (tr.S0 n).card = 1) :
    LaunchNull Ps E (fun n ω => tr.S0 n ∉ (out n ω).Sc) :=
  T5.rem_search_SP tr Ps E out hP2 hs0

end SmcBvs
