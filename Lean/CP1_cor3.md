# Checkpoint 1: Corollary 3 statement (Lean)

**Note (2026-12-22).** There are six mains (`cor_coef_IIa_transfer` was added after the first signature), in `SmcBvs/Cor3/Proof.lean`; where
the text below says five or "planned", it is the CP1 record. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

**SIGNED WITH CONDITIONS by HQ, 2026-12-09** (Fable CP consultant + Astra), at commit `070efaa8b`, `Statement.lean` blob
`c79db2bf`: the five headers `cor_coef_Ia`, `cor_coef_Ib`, `cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb` are
**FROZEN**. HQ ruling on (II-a) / D-C3-5: add a sixth main, the transfer theorem `cor_coef_IIa_transfer` (§1.2, **CP1
delta, FROZEN by HQ 2026-12-09 at `0e292af7a`**), and prove the two signed (II-a) mains from it. Conditions 1–4 of the ruling are recorded
in rows 19, 21, 28, 35, 36, D-C3-11, §2 and §5. Compiled on NOTS (job 3165929, checkpoint mode): build record §5.
The helper files `Cor3/Norms.lean`, `Cor3/Hellinger.lean`, `Cor3/PostCond.lean` on the branch are **not** part of the
signed CP1; they count once compiled.

Signed text:
- `Theory_work/Dept/cor3/COR3.md` Part A §1.1–§1.3 (l.55–120), §1.5 notes 1–9 (l.143–), Part B (assumption table and
  ledger rows L-01 … L-10). SIGNED 2026-12-06 by HQ under owner delegation; REVISIT edits `REVISIT_T1.md`,
  `REVISIT_T3.md` (citations only).
- Proof: `COR3.md` Part C (C.0–C.10) and `Manuscript/jrssb_draft/appendix/A5_cor3.tex` (`\label{app:cor3}`).

Manuscript: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.330–423 (`sec:res-coef`, eqs. `norms` l.337–341,
`normrel` l.348–351, `\label{cor:coef}` l.354–423), `sections/03_assumptions.tex` l.143–191 (A8 l.148–164, A9′
l.167–177, A10), A4–A7′ (l.20–140).

Lean files: `Lean/SmcBvs/Cor3/Statement.lean` (definitions + 5 main declarations, proofs `sorry` at CP1; `St` below)
and `Lean/SmcBvs/Cor3/NonVacuity.lean` (witnesses, **0 `sorry`**; `NV` below).

## 0. The Lean statements

Definitions (`St` l.44–83):
- `euclidNorm {k} (δ : Fin k → ℝ) : ℝ := √(∑ j, δ j ^ 2)` (`St:46`): `‖δ‖₂`. Written out because Mathlib's `‖·‖` on
  `Fin k → ℝ` is the sup norm.
- `predNorm tr n δ := √(δ ⬝ᵥ covMat tr n *ᵥ δ)` (`St:50`): `‖δ‖_pr = {δᵀ Var(x_𝒞) δ}^{1/2}`, with `covMat`
  (`Cor2G/Statement.lean:44`) the population covariance under `tr.Px n = P_{x_𝒞}`.
- `stdNorm tr n δ := √(∑ j, tr.var n j * δ j ^ 2)` (`St:54`): `‖δ‖_st`, with `tr.var n j = Var(x_j)`
  (`Model/Truth.lean:47`).
- `CL L := 162 * L ^ 2` (`St:60`); `mM sC C1 M := 2 * sC + ⌈C1 * M⌉₊` (`St:63`) = `m_M`.
- `phiFamily tr n m` (`St:66`) = `{U ⊆ 𝒞 : S₀^𝒞 ⊆ U, 1 ≤ |U| ≤ m}`; `phiN tr n m` (`St:72`) = the minimum of
  `lambdaMin (corrMat tr n U)` over it (`Finset.inf'`), `0` on an empty family; `φ_n(M) = phiN tr n (mM sC C1 M)`.
- `postProbCond D S0 E` (`St:81`) = `Π(E ∣ S = S₀, D)` = `(postNum D (S = S₀ ∧ E) / postNum D (S = S₀)).toReal`.

Main theorems (all in namespace `SmcBvs`):
1. `SmcBvs.cor_coef_Ia` (`St:89`) — (I-a): binders `(k) {Ω : Type*} [MeasurableSpace Ω] (Q) (P) (Z) (hA8a :
   FixedCandA8a k Q P Z)` (those of `thm_mis`); conclusion `∃ Ω0, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0,
   (eventually ¬ Exceptional) ∧ ∀ ε > 0, Π{ε < ‖β - β^𝒞‖₂ ∨ ε < |σ² - σ_𝒞²|} → 0`.
2. `SmcBvs.cor_coef_Ib` (`St:104`) — (I-b): same binders + `(hA8b : FixedCandA8b Q)`; `∀ a, a → ∞ → ∀ η > 0,
   P {ω | Exceptional ∨ η < Π{a n / √n < ‖β - β^𝒞‖₂}} → 0`.
3. `SmcBvs.cor_coef_IIa` (`St:124`) — (II-a), in the form of `cor_many_dist`: `∃ C1 > 0` (before `L`), `∀ L ≥ 1`,
   `∃ cH > 0`, `∃ M0 ≥ 1`, `∀` law family (`tr Q Ω [_] Pstar DnC`), the hypotheses of Corollary 2(i) →
   `(∀ M ≥ M0, ∃ n1, ∀ n ≥ n1, 0 < φ_n(M) ∧ [prediction-norm display] ∧ [standardised display]) ∧
   (∀ η > 0, P*{Exc ∨ η < Π{C_L √M0 σ_𝒞 r_n < ‖β - β^𝒞‖_pr}} → 0)`.
4. `SmcBvs.cor_coef_IIa_window` (`St:162`) — (II-a) thresholds, in the form of `cor_many_dist_window`: law-free
   `N1 : ℝ → ℕ`; `∀ M ≥ M0, ∀ n ≥ N1 M`, `SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (…) n →
   0 < φ_n(M) ∧ [prediction-norm display] ∧ [standardised display]`.
6. `SmcBvs.cor_coef_IIa_transfer` — (II-a) transfer from Corollary 2(i), added at HQ's CP1 ruling (§1.2, row 36): pointwise
   in `n`; premises = A9′, A10, A3, the window A4 at `n`, the two explicit cutoffs at `n` and the display of
   Corollary 2(i) at `(C1, cH, M, n)`; conclusion = `0 < φ_n(M)` and the two (II-a) displays at `n`. (Listed last; in
   the file it precedes `cor_coef_IIa`. Line numbers `St:…` in this document refer to the signed blob `c79db2bf`.)
5. `SmcBvs.cor_coef_IIb` (`St:200`) — (II-b), binders those of `cor_many_select`; four conjuncts: (1) TV line,
   (2) `1 - Π(S₀^𝒞 ∣ D) = O_P(r_n)`, (3) `R_n` (Markov remainder) with its pointwise bound and `R_n = O_P(1)`,
   (4) convergence in `P*`-probability for every deterministic `a_n → ∞`, both norms.

Hygiene: **zero `variable` blocks, zero hidden instances, zero `[Fact …]`, zero `universe` declarations** in `St`.
Every outer binder of the five mains is explicit (`cor_coef_Ia`/`Ib`: one implicit `{Ω : Type*}` and one instance
binder `[MeasurableSpace Ω]`, exactly as `thm_mis`; Part II mains: 0 implicit, 0 inst-implicit). The only other
instance binder is `[∀ n, MeasurableSpace (Ω n)]` **inside** each Part II statement (a datum of the quantified law
family, as in `cor_many_*`). Universe levels: the Part I mains are universe-polymorphic in `Ω` through the
spec-mandated `{Ω : Type*}` (one auto-bound level, as `thm_mis`); the Part II mains have `levels []`
(`Ω : ℕ → Type`).

`Lean/scripts/check.sh` `MAINS` gains `"SmcBvs.cor_coef_Ia" "SmcBvs.cor_coef_Ib" "SmcBvs.cor_coef_IIa_transfer" "SmcBvs.cor_coef_IIa"
"SmcBvs.cor_coef_IIa_window" "SmcBvs.cor_coef_IIb"` (24 mains with the transfer main); no other line changes. `Lean/SmcBvs.lean` gains
`import SmcBvs.Cor3.Statement` and `import SmcBvs.Cor3.NonVacuity`. (Planned, as for Cor 2: at proof time the five
theorems move to `Cor3/Proof.lean` with byte-identical headers; `Statement.lean` keeps the definitions.)

## 1. Line-by-line fidelity map

`M` = `04_main_results.tex`, `As` = `03_assumptions.tex`, `C3` = `COR3.md`. Lean paths under `Lean/SmcBvs/`.

| # | Signed clause | Lean form | Deviation |
|---|---|---|---|
| 1 | C3 l.57–60, M l.332–334: the posterior is the exact posterior of the working model on the centred, sample-standardised candidate data | `postProb`, `postNum` (`Posterior/Basic.lean:44–50`) applied to the candidate data (`prefixData Z n ω` in Part I, `DnC n ω` in Part II) | `D3` (inherited) |
| 2 | C3 l.60–61, M l.332–333: a draw $(S,\beta,\sigma^2)$ in original units, $\beta_j=0$ off $S$ and on dropped columns | `betaOrig D S θ` (zero off `S`; `sy θ_j / dcol j` on `S`), `sigma2Orig D v = s_y² v` (`Posterior/Basic.lean:53–57`); draw events are `DrawEvent`s in `(S, θ_S, v)` | none |
| 3 | C3 l.61–62: $(\alpha_\Cc,\bC,\sigma^2_\Cc)$, $S_0^\Cc$, $f_0$ of [LS] §1 and Thm M | Part I: `alphaC Q`, `betaC Q`, `sigma2C Q`, `S0C Q` (`ThmM/Statement.lean:85–107`). Part II: `tr.α n`, `tr.β n`, `tr.σ n` (σ_𝒞 is a standard deviation), `tr.S0 n` (Cor 2 convention, `Cor2/Statement.lean` header) | `D-M1`, `D-M2` (Part I, inherited); `D-C2` (Part II, inherited) |
| 4 | C3 l.62–63: $r_n=\sqrt{\log n/n}$, $\epsilon_n=\sqrt{M\log n/n}$ | `rN n` (`ThmS/Statement.lean:48`), `epsN M n` (`Hellinger/Basic.lean:32`) | none |
| 5 | C3 l.63–64, M l.334–335: the posterior probability of a bad event is read as 1 on a data set with a constant response or fewer than two retained predictors | every probability event is `{ω \| Exceptional (D ω) ∨ …}` (`Model/Data.lean:52`); in (I-a) the pathwise limit is taken where eventually `¬ Exceptional` (an explicit conjunct, as `thm_mis`) | none |
| 6 | C3 l.66–68, M l.337–341 (eq. `norms`): $\norm\delta_{\rm pr}=\{\delta^\top\Var(x_\Cc)\delta\}^{1/2}$, $\norm\delta_{\rm st}=\{\sum_j\Var(x_j)\delta_j^2\}^{1/2}$ | `predNorm tr n δ = √(δ ⬝ᵥ covMat tr n *ᵥ δ)`, `stdNorm tr n δ = √(∑ j, tr.var n j * δ j ^ 2)` (`St:50,54`), `δ = fun j => betaOrig … j - tr.β n j` | **D-C3-1** |
| 7 | M l.361, l.365, C3 l.84–86: $\norm{\cdot}_2$ in Part I | `euclidNorm δ = √(∑ j, δ j ^ 2)` (`St:46`), `δ = fun j => betaOrig … j - betaC Q j` | **D-C3-1** |
| 8 | C3 l.69–77, M l.342–351: plain-English readings of the norms; invariances; relation (1.1)/`normrel` | not statement clauses (commentary and a lemma). (1.1) is Lemma `A5:N`, planned `Cor3/Norms.lean` | scope |
| 9 | C3 l.81, M l.357: Part I "Assume A8(a)" | `(hA8a : FixedCandA8a k Q P Z)` (`ThmM/Statement.lean:166`): one i.i.d. sequence `Z` with the fixed law `Q` on `(Ω, P)`, `2 ≤ k`, `E y² < ∞`, `E‖x‖² < ∞`, `Var(x_𝒞)` nonsingular, `σ_𝒞² > 0` (as the infimum, `D-M1`) | `D-M1` (inherited) |
| 10 | C3 l.83, M l.359: (I-a) "$\Ps$-almost surely (one null set for all $\epsilon$)" | `∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0, … ∀ ε : ℝ, 0 < ε → …` (`St:91–93`): `Ω0` chosen before `ε` | **D-C3-2** |
| 11 | C3 l.84, M l.361: $\Pi\{\norm{\beta-\bC}_2>\epsilon\text{ or }\abs{\sigma^2-\sigC^2}>\epsilon\mid\DnC\}\to0$ | `Tendsto (fun n => postProb (prefixData Z n ω) (fun S θ v => ε < euclidNorm (…) ∨ ε < \|sigma2Orig (prefixData Z n ω) v - sigma2C Q\|)) atTop (nhds 0)` (`St:94–98`) | none |
| 12 | C3 l.85, M l.363: (I-b) "If in addition A8(b) holds" | `(hA8b : FixedCandA8b Q)` (`ThmM/Statement.lean:194`: `∀ j, Integrable (x_j² ε_𝒞²) Q`) | `D-M3` (inherited) |
| 13 | C3 l.85–86, M l.363–365: "for every deterministic sequence $a_n\to\infty$, $\Pi\{\norm{\beta-\bC}_2>a_n/\sqrt n\mid\DnC\}\to0$ in $\Ps$-probability" | `∀ a : ℕ → ℝ, Tendsto a atTop atTop → ∀ η > 0, Tendsto (fun n => P {ω \| Exceptional (prefixData Z n ω) ∨ η < postProb (…) (fun S θ _ => a n / √n < euclidNorm (…))}) atTop (nhds 0)` (`St:107–113`) | **D-C3-3**, `D-S1` |
| 14 | C3 l.88, M l.368: "Both include $\SzC=\emptyset$" | no hypothesis excludes `S0C Q = ∅`; witness `cor3_w_p1_null` (§3) has `S0C Q = ∅` | none |
| 15 | C3 l.88–89, M l.368–369: the norms are equivalent for a fixed law | commentary; not a statement clause | scope |
| 16 | C3 l.93, M l.371: "Let $\Cc=\Cc_n$ be fixed before the data are seen" | `tr`, `Q` deterministic in `n`; `DnC n : Ω n → Data n (tr.p n)` with law `Q n ^ n` (`CandGaussianResidual.law`) | `D-C1` (inherited) |
| 17 | C3 l.93, M l.371–372: $2\le\abs\Cc\le n^A$, $A\ge1$ fixed | `Dimension tr A` (`Assumptions/Basic.lean:34`), `(hA : 1 ≤ A)` | `D1` (inherited) |
| 18 | C3 l.93–94, M l.372–373: "Assume A9′ and A10, and A4–A6 for the candidate problem (the hypotheses of Corollary 2(i))" | `CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →` (`St:130–131`), exactly the premises of `cor_many_dist`; `(hcψ : 0 < cψ) (hκ : 0 < κbar)`, `1 ≤ L` | `D-C2`, `D2` (inherited) |
| 19 | C3 l.96, M l.375–377: "$c_H$, $M_0$, $C_1$ the constants of Corollary 2(i), with $C_1$ … depending only on $(s_\Cc,A,c_\psi,\bar\kappa)$" | `∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L → ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∀ (tr) …` (`St:125–127`): the quantifier shape of `cor_many_dist`; `C1` bound before `L` and before the law, `cH`, `M0` before the law | **D-C3-11** |
| 20 | C3 l.96–97, M l.377–378: "There is a constant $C_L$, depending only on $L$ (one may take $C_L=162L^2$)" | `CL L = 162 * L ^ 2` (`St:60`) used directly | **D-C3-4** |
| 21 | C3 l.97, M l.378: "for every fixed $M\ge M_0$ and all $n\ge n_1(M)$" | `∀ M : ℝ, M0 ≤ M → ∃ n1 : ℕ, ∀ n : ℕ, n1 ≤ n →` (`St:132`), `n1` after the law (law-dependent through `n_c`, M l.421–422). The value of the starting index, `n₁(M) = max{n₀(M), n_ε(M), n_m(M)}`, is the transfer main `cor_coef_IIa_transfer` (row 36) | **D-C3-5**, **D-C3-11** |
| 22 | C3 l.98, M l.380–384: $\Ps[\Pi\{\norm{\beta-\bC}_{\rm pr}>C_L\sigC\epsilon_n\text{ or }\abs{\sigma^2/\sigC^2-1}>8\epsilon_n\text{ or }\abs S>\abs\SzC+C_1M\mid\DnC\}>n^{-c_HM}]\le n^{-c_HM}$ | `Pstar n {ω \| Exceptional (DnC n ω) ∨ (n:ℝ)^(-(cH*M)) < postProb (DnC n ω) (fun S θ v => CL L * tr.σ n * epsN M n < predNorm tr n (…) ∨ 8 * epsN M n < \|sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1\| ∨ ((tr.S0 n).card:ℝ) + C1 * M < (S.card:ℝ))} ≤ ENNReal.ofReal ((n:ℝ)^(-(cH*M)))` (`St:134–140`) | `D-S1` (inherited) |
| 23 | C3 l.99–100, M l.385–389: "In particular, with $C:=C_L\sqrt{M_0}$, $\Pi\{\norm{\beta-\bC}_{\rm pr}>C\sigC\sqrt{\log n/n}\mid\DnC\}\to0$ in $\Ps$-probability" | second conjunct (`St:148–154`): `∀ η > 0, Tendsto (fun n => Pstar n {ω \| Exceptional (DnC n ω) ∨ η < postProb (DnC n ω) (fun S θ _ => CL L * √M0 * tr.σ n * rN n < predNorm tr n (…))}) atTop (nhds 0)` | **D-C3-3** |
| 24 | C3 l.101, M l.390–391: "$m_M:=2s_\Cc+\lceil C_1M\rceil$" | `mM sC C1 M = 2 * sC + ⌈C1 * M⌉₊` (`St:63`); `C1 M > 0`, so `⌈·⌉₊` is the ceiling | none |
| 25 | C3 l.102, M l.392–394: $\phi_n(M):=\min\{\lmin\Corr(x_U):\SzC\subseteq U\subseteq\Cc,\ 1\le\abs U\le m_M\}$ | `phiN tr n (mM sC C1 M)` (`St:66–76`): `Finset.inf'` of `lambdaMin (corrMat tr n U)` over `phiFamily`; `lambdaMin` is the Rayleigh infimum | **D-C3-6**, `D2` (inherited) |
| 26 | C3 l.103–104, M l.395–396: "The first display holds with its first clause replaced by $\norm{\beta-\bC}_{\rm st}>C_L\sigC\epsilon_n/\sqrt{\phi_n(M)}$" | third conjunct of the `∀ M` block (`St:141–147`): the same event with `CL L * tr.σ n * epsN M n / √(phiN tr n (mM sC C1 M)) < stdNorm tr n (…)` as its first clause; the same `n1`, `cH`, `C1` | none |
| 27 | A5 C.6 "Standardised coefficients": "$\phi_n(M)>0$ because $\Var(x_\Cc)$ is nonsingular (A9′)" (the display divides by $\sqrt{\phi_n(M)}$) | conclusion `0 < phiN tr n (mM sC C1 M)` (`St:133`) | **D-C3-6** |
| 28 | C3 l.117–120, M l.418–422 (Thresholds): $n_1(M)$ = max of $n_0(M)$, the least $n$ with $\epsilon_n\le1/(29L^2)$, the least $n$ with $m_M\le(C_qM+1)\log n$ ($C_q$ at $s_\Cc$); depends on $M$, the fixed constants and the $n_c$ of A4–A5 | `cor_coef_IIa_window` (`St:162–185`): `∃ N1 : ℝ → ℕ` law-free, before the law; `∀ M ≥ M0, ∀ n ≥ N1 M, SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n →` the three conclusions. So `n₁(M) = max{N1 M, n_{C_q M+1}}`. That `n₁(M)` is the largest of `n₀(M)` and the two explicit least cutoffs is the transfer main `cor_coef_IIa_transfer` (row 36), from which this main is proved | **D-C3-5**, **D-C3-11** |
| 29 | C3 l.105–106, M l.397–399: (II-b) "Suppose also $\abs\SzC\ge1$ and A7′(a), A7′(b) for the candidate problem with a fixed $C_\beta>\Csel(s_\Cc,A)$ (the hypotheses of Corollary 2(ii)(b))" | binders `(sC) (A L cψ κbar φ Cβ) (hA) (hL) (hcψ) (hκ) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ)` (`St:200–201`) as `cor_many_select`; inside items 2–4: `(∀ n, 1 ≤ (tr.S0 n).card)`, `SmallSetFloor tr A φ`, `∀ nβ, (∀ n ≥ nβ, BetaMinAt tr φ Cβ n) →` (items 2, 4) | none (as Cor 2(ii)) |
| 30 | C3 l.109–111, M l.404–408: "on every data set with a defined posterior that gives $\SzC$ positive probability, $\sup_B\abs{\Pi(\beta\in B\mid\DnC)-\Pi(\beta\in B\mid S=\SzC,\DnC)}\le1-\Pi(\SzC\mid\DnC)$" | item 1 (`St:203–207`): `∀ tr n (D : Data n (tr.p n)), ¬ Exceptional D → 0 < postModel D (tr.S0 n) → ∀ B : Set (Fin (tr.p n) → ℝ), \|postProb D (β ∈ B) - postProbCond D (tr.S0 n) (β ∈ B)\| ≤ 1 - postModel D (tr.S0 n)` | **D-C3-7** |
| 31 | C3 l.111, l.114–115, M l.408, l.415–416: "$1-\Pi(\SzC\mid\DnC)=\OP(r_n)$", read as Thm S note 5 with the candidate $n_c$, $n_\beta$ | item 2 (`St:209–219`): `∀ ε > 0, ∃ Kε nε, ∀` law, hypotheses → `∀ nβ, (∀ n ≥ nβ, BetaMinAt) → ∀ n, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n → Pstar n {Exc ∨ Kε * rN n < 1 - postModel (DnC n ω) (tr.S0 n)} ≤ ε` — verbatim item 1(b) of `cor_many_select` | **D-C3-8** |
| 32 | C3 l.112–114, M l.410–414: "there is $R_n=\OP(1)$ with $\Pi\{\norm{\beta-\bC}_{\rm st}>M\sigC/\sqrt n\mid\DnC\}\le\{1-\Pi(\SzC\mid\DnC)\}+R_n/M^2$ for every $M>0$" | item 3 (`St:221–236`): `∃ R : ∀ tr n, Data n (tr.p n) → ℝ`, `R ≥ 0`, the inequality on every data set with `¬ Exceptional D` and `0 < tr.σ n`, for every `M > 0`; and `∀ ε > 0, ∃ KR nR`, law family, hypotheses → `∀ n, max (nWindow …) nR ≤ n → Pstar n {Exc ∨ KR < R tr n (DnC n ω)} ≤ ε` | **D-C3-9** |
| 33 | C3 l.107–109, M l.399–404: "for every deterministic $a_n\to\infty$, $\Pi\{\norm{\beta-\bC}_{\rm st}>a_n\sigC/\sqrt n\mid\DnC\}\to0$ in $\Ps$-probability, and the same holds for $\norm\cdot_{\rm pr}$" | item 4 (`St:238–255`): `∀ a, Tendsto a atTop atTop → ∀ η > 0, ∀ ε > 0, ∃ n0`, law family, hypotheses → `∀ nβ, … → ∀ n, max (nWindow …) (max nβ n0) ≤ n → Pstar n {Exc ∨ η < Π{a n σ_𝒞/√n < ‖·‖_st}} ≤ ε ∧ Pstar n {Exc ∨ η < Π{a n σ_𝒞/√n < ‖·‖_pr}} ≤ ε` | **D-C3-10** |
| 34 | C3 l.122–141, M l.425–434 (plain English, `\inwords`) | not encoded (commentary) | scope |
| 35 | C3 §1.1–§1.3 = M l.330–423 clause by clause (checked: setting, norms, Part I, Part II hypotheses, (II-a), standardised, (II-b), Thresholds); the only textual difference is the sequence name ($M_n$ in C3, $a_n$ in M) | rows 1–33 (`a`); the starting index of (II-a) (M l.418–422) is row 36 | none |
| 36 | M l.418–422 (Thresholds), A5 §"Proof of (II-a)" (l.443–445 and Steps 1–3, "Standardised coefficients"): $n_1(M)$ is the largest of $n_0(M)$ of Corollary 2(i), the least $n$ from which $\epsilon_n\le1/(29L^2)$, and the least $n$ with $m_M\le(C_qM+1)\log n$; for $n\ge n_1(M)$ the bad set of (II-a) is inside the bad set of Corollary 2(i) | **sixth main** `cor_coef_IIa_transfer` (§1.2): for any `C1 > 0`, `cH`, `M > 0`, any law with A9′, A10, candidate A3, and any `n`: window A4 at `c = Cq sC A * M + 1` at `n` → `epsN M n ≤ 1/(29 L²)` → `(mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * log n` → [display of Corollary 2(i) at `(C1, cH, M, n)`] → `0 < φ_n(M)` ∧ [prediction-norm display] ∧ [standardised display], same `C1`, `cH`, `M`, `C_L = 162 L²` | **D-C3-12** |

### 1.1 Deviations, complete list

Inherited (signed at earlier CP1s):
- **D1** `Dimension` (`2 ≤ p ≤ n^A`) for `n ≥ 2` only (Thm 1 CP1).
- **D2** `lambdaMin` is the Rayleigh infimum (proved equal to the least eigenvalue, `LinAlg/LambdaMinEig.lean`).
- **D3** The posterior is the Bayes-formula version, pointwise in the data (closed forms proved).
- **D-S1** `P*` of an event is the outer measure (`Pstar n S`, `P S` on arbitrary sets). Upper bounds on failure events
  need no measurability side condition.
- **D-C1**, **D-C2** (Cor 2 CP1): explicit sample spaces and candidate-data maps; A9′ in primitive form
  (`CandGaussianResidual`), from which `Q n = tr.rowLaw n`, `x ∈ L²`, `0 < tr.var n j` and the best-linear-predictor
  property of `(tr.α, tr.β)` are proved (`Cor2/LemmaR.lean`).
- **D-M1**, **D-M2**, **D-M3** (Thm 3 CP1): `σ_𝒞² > 0` as `0 < popRiskInf Q`; `β^𝒞` in closed form
  `Var(x)⁻¹ Cov(x, y)`; A8(b) as integrability.

New for Corollary 3 (none weakens the signed text):
- **D-C3-1 (norms as explicit definitions).** `‖·‖₂`, `‖·‖_pr`, `‖·‖_st` are `euclidNorm`, `predNorm`, `stdNorm`.
  `predNorm` uses `covMat tr n` (the `Var(x_𝒞)` of `CandGaussianResidual.cov_nonsing`) and `stdNorm` uses `tr.var n j`
  (Mathlib `variance` under `tr.Px n`); under A9′ both are the population moments of the paper (`x_𝒞 ∈ L²`). The
  posterior draw enters through `betaOrig` (zero off `S` and on dropped columns, row 2). Mathlib's `‖·‖` on
  `Fin k → ℝ` is the sup norm, hence the explicit Euclidean norm.
- **D-C3-2 (one null set, pathwise).** "Almost surely, one null set for all ε" is one measurable `Ω0` with `P Ω0 = 1`
  chosen before `ε`, exactly as `thm_mis` (1). The added conjunct "eventually `¬ Exceptional`" makes the reading of
  row 5 explicit along the path (it is a conclusion of Thm 3 on the same event); it adds information.
- **D-C3-3 (convergence in probability).** "`Π{bad ∣ D_n} → 0` in `P*`-probability" is: for every `η > 0`, the outer
  probability of `{posterior undefined, or Π{bad} > η}` tends to `0` (`Tendsto … (nhds 0)` in `ℝ≥0∞`). Data sets without
  a defined posterior are failures (row 5). Used in (I-b) and in the "in particular" of (II-a).
- **D-C3-4 (`C_L` explicit).** The paper's "there is a constant `C_L` depending only on `L` (one may take
  `C_L = 162 L²`)" is stated with the explicit value `CL L = 162 L²`. This is a specialisation of the existential to
  the value the paper itself names (stronger; the proof, A5 Lemma `A5:HL`, gives this value).
- **D-C3-5 (`n₁(M)`).** In `cor_coef_IIa` `n₁(M)` is `∃ n1` after the law (as `cor_many_dist`'s `n0`). The Thresholds
  paragraph (its dependence on `M`, the fixed constants and the A4–A5 onsets only) is the companion
  `cor_coef_IIa_window`: a law-free `N1 : ℝ → ℕ` such that the conclusions hold at every `n ≥ N1 M` at which candidate
  A4 and A5 hold on the window `c = C_q(s_𝒞, A) M + 1`, the form of `cor_many_dist_window`. `N1` absorbs the law-free
  parts of `n₁(M)` (the least `n` with `ε_n ≤ 1/(29 L²)`, the least `n` with `m_M ≤ (C_q M + 1) log n`, `n ≥ 2`, and
  the law-free part of `n₀(M)`). The window premises replace `SubGaussian tr L` and `NoNearCollinearity tr cψ`; the
  first sentence of A4 (finite, positive variances) is a consequence of A9′ (`x_memLp`, `cov_nonsing`), as in
  `cor_many_dist_window` (Cor 2 CP1 D-C2).
- **D-C3-6 (`φ_n(M)` and its positivity).** `phiN` is the minimum over the finite family `phiFamily` via
  `Finset.inf'`; on an empty family it is `0` by convention. Under the hypotheses of (II-a) the family is nonempty
  for `n ≥ 2` (`m_M ≥ 1` since `C₁ M > 0`; take `S₀^𝒞` if nonempty, a single candidate otherwise; `|S₀^𝒞| ≤ s_𝒞 ≤ m_M`),
  so the convention is never used there, and the statement asserts `0 < φ_n(M)` explicitly as a conclusion (A5 C.6,
  "Standardised coefficients": `φ_n(M) > 0` because `Var(x_𝒞)` is nonsingular). This makes the division by
  `√φ_n(M)` in the standardised display meaningful and is strictly more than the displayed text.
- **D-C3-7 (TV line over all sets).** `sup_B` is `∀ B : Set (Fin |𝒞| → ℝ)` (every set, not only Borel sets), with
  `Π(β ∈ B ∣ S = S₀^𝒞, D) = postProbCond D S₀^𝒞 (β ∈ B)` (the ratio of the unnormalised masses of `{S = S₀^𝒞, β ∈ B}`
  and `{S = S₀^𝒞}`). "A data set with a defined posterior that gives `S₀^𝒞` positive probability" is
  `¬ Exceptional D ∧ 0 < postModel D S₀^𝒞`. The inequality holds for every set because `postNum` is a finite sum over
  models of per-model integrals: the mass of `{β ∈ B}` splits exactly into the `S₀^𝒞` term and the other models, and
  only monotonicity of each per-model integral is used. Stronger than the Borel `sup`.
- **D-C3-8 (`= O_P(r_n)`).** Read as in Corollary 2(ii) item 1(b) (`cor_many_select`): `K_ε`, `n_ε` law-free, starting
  index `max{n_{C_q+1}, n_β, n_ε}` with `n_{C_q+1} = nWindow tr sC A L cψ` and any valid `n_β` (M l.415–416: "read as in
  Theorem `thm:select`, with the candidate problem's `n_c` and `n_β`"). Verbatim the Cor 2(ii) clause.
- **D-C3-9 (the remainder `R_n`).** `R_n` is a statistic: `R tr n (D_n^𝒞)` for one function
  `R : ∀ tr n, Data n (tr.p n) → ℝ` (A5 eq. `A5:tv`: `R_n = (n/σ_𝒞²) E[‖β - β^𝒞‖_st² ∣ S = S₀^𝒞, D_n]`, `0` off the
  defined posteriors), with `R ≥ 0`. The inequality is required on every data set with a defined posterior (and
  `σ_𝒞 > 0`, part of A9′), for every `M > 0`. `R_n = O_P(1)` is uniform: `K_R`, `n_R` law-free, starting index
  `max{n_{C_q+1}, n_R}`. The index `n_β` is **not** included: the proof of `R_n = O_P(1)` (A5 C.7 Step 2, C3 C.7) uses
  A3, the window A4, A6, A7′(a), A9′ and A10 only, never A7′(b); so the stated form is at least as strong as the
  "starting indices as in Theorem 2" reading. (The pointwise bound needs `E[v ∣ S₀^𝒞, D] < ∞`, true on every
  non-exceptional data set: the conditional posterior of `v` is `IG(a₀ + n/2, ·)` with `a₀ + n/2 > 1` since `n ≥ 2`
  there; `Posterior/ClosedForm.lean:217`.)
- **D-C3-10 (rates in probability, (II-b)).** "For every deterministic `a_n → ∞`, … → 0 in `P*`-probability, and the
  same for `‖·‖_pr`" is stated in the `ε`–`n₀` form with the starting index of row 31: for every `a`, `η > 0`,
  `ε > 0` there is a law-free `n₀` such that, for every law satisfying the hypotheses and every valid `n_β`, both
  failure probabilities are at most `ε` from `max{n_{C_q+1}, n_β, n₀}` on. For each fixed law this implies
  `Tendsto … (nhds 0)`; the uniform starting index is what the paper's "starting indices are read as in Theorem 2"
  asserts (A5 C.7 Step 3: "the starting indices are those of the input and of Step 2").

- **D-C3-11 (constants quantified afresh; HQ condition 1).** In `cor_coef_IIa` and `cor_coef_IIa_window`, `C1`, `cH`,
  `M0` (and `N1`) are quantified afresh, not identified with those of `cor_many_dist`; common constants follow by
  monotonicity. (The paper's "the constants of Corollary 2(i)" is carried by the transfer main, row 36: it holds for
  *any* constants for which the display of Corollary 2(i) holds, in particular for Corollary 2(i)'s own.)
- **D-C3-12 (the transfer main, pointwise in `n`).** The Thresholds sentence "`n₁(M)` is the largest of `n₀(M)`, the
  least `n` from which `ε_n ≤ 1/(29 L²)`, and the least `n` with `m_M ≤ (C_q M + 1) log n`" is stated pointwise: at
  every `n` at which (a) the display of Corollary 2(i) holds for the given `C1`, `cH`, `M`, (b) `ε_n ≤ 1/(29 L²)`,
  (c) `m_M ≤ (C_q M + 1) log n`, and (d) the candidate A4 holds on the window `c = C_q M + 1`. For witnesses
  `C1`, `cH`, `M0`, `n₀(M)` of Corollary 2(i): (a) holds for `n ≥ n₀(M)`; (b) for `n ≥ n_ε(M)` ("from which"); (c) for
  `n ≥ n_m(M)` (`log` is increasing); so both bounds hold for `n ≥ max{n₀(M), n_ε(M), n_m(M)}`. Premise (d) is the
  paper's Step 1 ("`n ≥ n₀(M)` implies `n ≥ n_{C_q M + 1}`", a property of the threshold of Theorem 1): for arbitrary
  witnesses it cannot be derived from (a), so it is an explicit premise (it is exactly the window premise of
  `cor_many_dist_window`). The pointwise form implies the "for all `n ≥ n₁(M)`" form and is stronger. `M > 0` suffices
  (`M ≥ M₀ ≥ 1` in the paper); A5 and A6 are not premises (they enter only through Corollary 2(i), A5 "Where the
  hypotheses enter").

### 1.2 CP1 delta: the sixth main (FROZEN by HQ 2026-12-09 at `0e292af7a`, header only)

HQ freeze note: premise (d), the window A4 at `n`, stays as written; dropping A5, A6 and `M ≥ M₀` is accepted.
Starting index for arbitrary witnesses `C1, cH, M, n₀(M)` of the display of Corollary 2(i): both bounds hold from
`max{n₀(M), n_{C_q M + 1}, n_ε(M), n_m(M)}` on, with `n_{C_q M + 1}` the onset of the candidate A4 on the window
`c = C_q M + 1`; for Corollary 2(i)'s own witnesses `n₀(M) ≥ n_{C_q M + 1}`, which gives the paper's
`n₁(M) = max{n₀(M), n_ε(M), n_m(M)}` (comment-only fix asked by the Fable consultant; also in the docstring).

```lean
theorem cor_coef_IIa_transfer (sC : ℕ) (A L C1 cH M : ℝ) (hL : 1 ≤ L) (hC1 : 0 < C1) (hM : 0 < M) :
    ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
      (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
      (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
      CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A →
      ∀ n : ℕ, SubGaussianAt tr L (Cq sC A * M + 1) n →
        epsN M n ≤ 1 / (29 * L ^ 2) →
        (mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * Real.log n →
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
              ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) →
        0 < phiN tr n (mM sC C1 M) ∧
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
              CL L * tr.σ n * epsN M n <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
              CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                  stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))
```

- **Shape.** Outer binders explicit (`sC A L C1 cH M` and three order hypotheses); the law family is quantified inside,
  as in the signed Part II mains; the fourth premise is the display of `cor_many_dist` / `cor_many_dist_window`
  character for character (`Cor2/Proof.lean:207–210`, `227–230`); the three conclusions are the three conclusions of
  the signed `cor_coef_IIa_window` character for character. No `variable`, hidden instance or `[Fact …]`.
- **Map.** Row 36; deviation D-C3-12. It is A5 §"Proof of (II-a)" Steps 1–3 and "Standardised coefficients" stated as
  a theorem: the display of Corollary 2(i) "is used as a conclusion; nothing inside its proof is used".
- **Use.** `cor_coef_IIa_window` := the witnesses `C1, cH, M0, N` of `cor_many_dist_window`, with
  `N1 M := max{N M, n_ε(M), n_m(M)}`, then the transfer main. `cor_coef_IIa` := `cor_coef_IIa_window` at
  `n1 := max{N1 M, n_{C_q M + 1}}` (the A4, A5 onsets of `SubGaussian`, `NoNearCollinearity`), and the headline at
  `M = M0`.
- **Witness note.** The premises are jointly satisfiable, for the constants of Corollary 2(i) itself: for the
  omitted-predictor law `trOV` (`cor3_ov_witness`: A9′, A10 with `s_𝒞 = 1`, candidate A3) take `C1, cH, M0` from
  `cor_many_dist` and `M = M0`; the display of Corollary 2(i) holds from its `n0` on, the window A4 holds from some
  index on (`cor3_window_of_global`), and `ε_n ≤ 1/(29 L²)`, `m_M ≤ (C_q M + 1) log n` hold for all large `n`; any `n`
  beyond the four indices satisfies every premise. The same holds for the null law `trNull` (`s_𝒞 = 0`). The formal
  lemma is `SmcBvs.cor3_transfer_witness` (`Cor3/NonVacuity.lean`, 0 `sorry`; added 2026-12-09, compiles on the warm
  NOTS job, request r09): `∃ C1 cH M n`, `0 < C1`, `0 < M`, and all premises of the transfer main for `trOV` with
  `s_𝒞 = 1`, `A = 1`, `L = 1`, the constants being those of `cor_many_dist 1 1 1 (9/7)` at `M = M0`.

## 2. Scope and non-claims checklist (C3 §1.5 notes 1–9)

| Note / item | Source | Lean status |
|---|---|---|
| Map row 8: eq. `normrel` (1.1), `λ_min(R_U) ‖δ‖_st² ≤ ‖δ‖_pr² ≤ \|U\| ‖δ‖_st²` and `sd(x_j)\|δ_j\| ≤ ‖δ‖_st`, and the invariance remarks | M l.342–351 | Not a clause of any main. It is Lemma `A5:N`(a),(b), a helper (`Cor3/Norms.lean`: `normrel`, `sd_mul_abs_le_stdNorm`), used in the proofs of (II-a) and (II-b); not claimed at CP1. |
| Map row 15: for a fixed law the three norms are equivalent | M l.368–369 | Not a clause of any main. Lemma `A5:N`(c), a helper (`Cor3/Norms.lean`: `pop_euclid_equiv_pred`, `pop_diag_euclid_equiv`); Part I is stated in `euclidNorm` only, and no Part I main in `predNorm` / `stdNorm` is claimed. |
| Note 1: why not raw units in Part II (`x₁ = z₁/√n` example) | C3 l.145–151 | No Part II main uses `euclidNorm`; Part II is stated in `predNorm` / `stdNorm` only. Part I (fixed law) uses `euclidNorm`. |
| Note 2: individual standardised coefficients in (II-a), `sd(x_j)\|β_j - β^𝒞_j\| ≤ C_L σ_𝒞 ε_n/√φ_n(M)` on the same event | C3 l.152–157 | Not a separate clause: a consequence of the standardised display via (1.1) (`sd(x_j)\|δ_j\| ≤ ‖δ‖_st`, Lemma `A5:N`, planned `Cor3/Norms.lean`). No floor on `φ_n(M)` is assumed: `phiN` may tend to `0`. |
| Note 3: the rate of (II-a) cannot be improved without a signal condition (Proposition SH) | C3 l.158–164 | Outside the statement ("Outside the statement"); not encoded. No lower bound and no minimax claim. |
| Note 4: `n^{-1/2}` rates; `a_n` must diverge; (I-b) not claimed under A8(a) alone | C3 l.165–167 | `cor_coef_Ib` has `hA8b`; `a` diverges (`Tendsto a atTop atTop`) in (I-b) and (II-b) item 4. |
| Note 5: no calibrated uncertainty / coverage of credible sets | C3 l.168–174 | Absent: no statement about credible sets, posterior spread, or the sandwich covariance. |
| Note 6.1: no general response law with many candidates (that is B1) | C3 note 6 | Part II mains assume `CandGaussianResidual` (A9′: Gaussian residual independent of `x_𝒞`). |
| Note 6.2: `S₀^𝒞 = ∅` not covered in (II-b) ((II-a) covers it) | C3 note 6 | (II-b) items 2–4 assume `∀ n, 1 ≤ (tr.S0 n).card`; item 1 (TV line) is a data-set identity and needs no such premise. (II-a) has no such premise; witness `cor3_null_witness` (`sC = 0`). |
| Note 6.3: nothing about `β*` where it differs from `β^𝒞` | C3 note 6 | The targets are `betaC Q` (Part I) and `tr.β n` = `β^𝒞` (Part II); `β*` does not appear. Witness `cor3_ov_witness` has `β^𝒞 ≠ β*_𝒞`. |
| Note 6.4: no bound uniform over laws at a single `n` in (I-b), (II-b) | C3 note 6 | (I-b): no uniformity (a single law). (II-b): `Kε, nε, KR, nR, n0` are law-free, but every starting index contains the law-dependent `nWindow tr …` (and `nβ`), as in Cor 2(ii). |
| Note 7: optional LIL addendum to (I-b) | C3 note 7 | Not stated. |
| Note 8: the intercept (fitted intercept `ȳ - x̄ᵀβ`) | C3 note 8 | Not in the displays (as in the paper); not encoded. |
| Note 9: the signal hypothesis of (II-b) is Theorem 2's, `C_sel ≥ 45.25` is a proof constant | C3 note 9 | `hCβ : Csel sC A < Cβ` (strict; `Csel` of `ThmS/Statement.lean:45`); no sharpness claim. (II-a) has no signal hypothesis. |

## 3. Explicit non-vacuity witnesses (`Lean/SmcBvs/Cor3/NonVacuity.lean`, 0 `sorry`)

All hypotheses of all five mains are jointly satisfiable, by laws where the conclusions say something real.

**Part I.** `k = 2`, `Ω = ℕ → (Fin 2 → ℝ) × ℝ`, `P = Measure.infinitePi (fun _ => Q)` (`Cor3NV.seqP`),
`Z i ω = ω i` (`Cor3NV.seqZ`). The row law `Q = Cor3NV.lawK κ` is the law of `((r₁, r₂), κ r₁ + r₃)` for `r₁, r₂, r₃`
i.i.d. Rademacher, written as the finite sum `∑_{s ∈ Fin 2³} 8⁻¹ δ_{pt s}` (`Cor3NV.law8`), so every integral is an
explicit eight-term average (`Cor3NV.law8_integral`), every function is integrable and in `L²`
(`law8_integrable`, `law8_memLp`). Sampling clause: `iIndepFun_infinitePi`, `Measure.infinitePi_map_eval`.
Moments (`Cor3NV.meanX_K`, `meanY_K`, `covX_K`, `covXY_K`, `risk_K`): `E x = 0`, `E y = 0`, `Var(x) = I₂`,
`Cov(x, y) = (κ, 0)`, `E(y - a - xᵀb)² = a² + (κ - b₀)² + b₁² + 1`; hence `β^𝒞 = (κ, 0)`, `α_𝒞 = 0`, `σ_𝒞² = 1`,
`popRiskInf Q ≥ 1 > 0`, `det Var(x) = 1 ≠ 0` (`Cor3NV.fixedCandA8a_K`), and A8(b) (`Cor3NV.fixedCandA8b_K`).
- **W-P1-NONNULL** — `SmcBvs.cor3_w_p1_nonnull` (`κ = 1`, `y = x₁ + e`):
  `FixedCandA8a 2 Q P Z ∧ FixedCandA8b Q ∧ S0C Q = {0} ∧ betaC Q = ![1, 0] ∧ alphaC Q = 0 ∧ sigma2C Q = 1`.
  (I-a) says the coefficients settle on `(1, 0)` and the variance on `1`; (I-b) gives the `a_n/√n` rate.
- **W-P1-NULL** — `SmcBvs.cor3_w_p1_null` (`κ = 0`, `y = e` independent of `x`):
  `FixedCandA8a 2 Q P Z ∧ FixedCandA8b Q ∧ S0C Q = ∅ ∧ betaC Q = ![0, 0] ∧ alphaC Q = 0 ∧ sigma2C Q = 1`
  (the null target, "Both include `S₀^𝒞 = ∅`"). The response law is discrete, so no Gaussian linear law fits it
  (`f₀` is a working law only), and the conclusions are non-trivial: `Π{‖β‖₂ > ε} → 0`.

**Part II** (re-using `Cor2/NonVacuity.lean`).
- **W-OV** — `SmcBvs.cor3_ov_witness` (omitted predictor; non-vacuity of `cor_coef_IIa`, `cor_coef_IIa_window`,
  `cor_coef_IIb`): A9′ (`ov_candGaussianResidual`), A10 for every `s_𝒞 ≥ 1`, `∀ n, 1 ≤ |S₀^𝒞|` and `|S₀^𝒞| = 1`,
  candidate A3 (`A ≥ 1`), A4 (`L ≥ 1`), A5 (`cψ > 0`), A6 (`κ̄ ≥ 9/7`), A7′(a) with `φ = 1` (every `A`), A7′(b) from some
  `n_β` for every `C_β` (in particular every `C_β > C_sel(s_𝒞, A)`), and the window premises of `cor_coef_IIa_window`
  from some index on for every window `c > 0` (`SmcBvs.cor3_window_of_global`). The target is not the full-model
  coefficient: `β^𝒞 = (3/2, 0)` (`trOV.β n 0 = 3/2 ≠ 1 = β*_0`, `trOV.β n 1 = 0`) and `σ_𝒞² = 7/4 > 1 = σ*²`.
- **W-NULL** — `SmcBvs.cor3_null_witness` (null target; non-vacuity of `cor_coef_IIa`, `cor_coef_IIa_window` with
  `s_𝒞 = 0`): A9′ (`null_candGaussianResidual`), `Sparsity trNull 0`, `∀ n, trNull.S0 n = ∅`, candidate A3–A6 for every
  admissible constant, and the window premises from some index on. (II-b) is not claimed here (note 6.2).

## 4. Proof plan (black-box reduction; same route as A5 / C3 Part C)

Modules (`Lean/tasks/COR3/PLAN.md` §2):
1. `Cor3/Norms.lean` — Lemma `A5:N` ((1.1): `λ_min(R_U) ‖δ‖_st² ≤ ‖δ‖_pr² ≤ |U| ‖δ‖_st²`, `sd(x_j)|δ_j| ≤ ‖δ‖_st`), norm
   equivalence for a fixed law, `phiN_pos` (from `cov_nonsing` via `Cor2G/DetFacts.lean`) and
   `phiN_le_lambdaMin` for `U ∈ phiFamily`.
2. `Cor3/Hellinger.lean` — Lemmas `A5:A`, `A5:V`, `A5:PZ`, `A5:M4`, `A5:HL` (Hellinger lower bound on sparse directions,
   A4; gives `C_L = 162 L²` and the factor `8`), `A5:SB`, `A5:ID` (identifiability for a fixed law, A8(a)).
3. `Cor3/PostCond.lean` — Lemmas `A5:Q`, `A5:C` (conditional posterior in original units, IG moments
   `ThmM.PostP.ig_moment_one`), the mixture bound (`A5:mix`), the TV identity (item 1 of (II-b)), and the Markov bound
   defining `R` (item 3, pointwise part).
4. `Cor3/PartIa.lean` — (I-a): `thm_mis` (1) as a black box (event `Ω₀`, `Π{d_H > η} → 0`) + Lemma `A5:ID`
   (`{‖β - β^𝒞‖₂ > ε ∨ |σ² - σ_𝒞²| > ε} ⊆ {d_H > η(ε)}` draw by draw).
5. `Cor3/PartIb.lean` — (I-b): `thm_mis` (1)(ii) (inclusion) + Lemma `A5:SL` (strong-law event, `ThmM.LimitsF2`) +
   A8(b) Chebyshev for the centre + Markov (C3 C.5 Steps 1–4).
6. `Cor3/PartIIa.lean` — (II-a): `cor_many_dist_window` / `cor_many_dist` as black boxes; draw-by-draw inclusion of the
   (II-a) bad set (both displays) in the Corollary 2(i) bad set by Lemma `A5:HL` on `U = S ∪ S₀^𝒞` (`|U| ≤ m_M`, in the
   window) and `A5:N`; `φ_n(M) > 0`; the "in particular" at `M = M₀`.
7. `Cor3/PartIIb.lean` — (II-b): item 2 = `cor_many_select` item 1(b) verbatim; item 1 and item 3 (pointwise) from
   `PostCond`; item 3 (`O_P(1)`) by the design event `Design.BR` (`EdesPlus`, `ldes_window`), `λ_min(G_T) ≥ n φ²/4`,
   the expectation bound `E[R_n 1_𝓔] ≤ C_R` and Markov (A5 C.7 Step 2), transferred to `P*` by
   `Cor2.pstar_setOf_le`; item 4 from items 2–3 and `‖δ‖_pr ≤ √s_𝒞 ‖δ‖_st` on `S = S₀^𝒞` (A5 C.7 Step 3).
8. `Cor3/Proof.lean` — the five mains with byte-identical CP1 headers, by delegation.

## 5. Build record

NOTS job **3165929** (`smclean-cor3-chk`, 16 cores, staged cold build), commit
`070efaa8b66b2d895aa8c1a1cefcc0d5f161e576`, `check.sh --allow-sorry`; log
`/scratch/fb31/smc_lean/logs/cor3-cp1-3165929.out`. `SUMMARY cp1 070efaa8… base=PASS check=PASS extra=PASS`.
- **Protected files:** zero diffs on the 18 verified mains and their dependencies vs `origin/main` (`daa0cf7f`).
- **Build:** `Build completed successfully (9068 jobs)`; the only warnings in `Cor3/` are the five
  `declaration uses sorry` on the mains (`Statement.lean:89, 104, 124, 162, 200`).
- **Source audit:** `sorry` 5 (all in `Cor3/Statement.lean`), `admit` 0, `native_decide` 0, `axiom` 0.
  `Cor3/NonVacuity.lean` compiles with 0 `sorry`.
- **Axioms:** the 18 verified mains = `[propext, Classical.choice, Quot.sound]`; the five `cor_coef_*` mains =
  `[propext, sorryAx, Classical.choice, Quot.sound]` (checkpoint mode, as expected).
- **`#check`** of the five mains elaborates to the statements of §0 (same log).
- History: job 3165885 at `3592e930c` failed only in `NonVacuity.lean` (numerals `0`, `1` in `Fin (trOV.p n)`, where
  `trOV.p n` is not a literal); fixed in `070efaa8b` with explicit `Fin` indices. `Statement.lean` is unchanged since
  `3592e930c`.
- `#print axioms` of the witnesses (HQ condition 3): NOTS job **3167986** (cold, `e4097ebaa`, `check.sh --allow-sorry`,
  log `/scratch/fb31/smc_lean/logs/cor3-cp2-3167986.out`): `cor3_w_p1_nonnull`, `cor3_w_p1_null`,
  `cor3_window_of_global`, `cor3_ov_witness`, `cor3_null_witness` = `[propext, Classical.choice, Quot.sound]`.
- The sixth main `cor_coef_IIa_transfer` (§1.2) was added after job 3165929; it compiles in job 3167986 and in the
  FINAL job below.

### 5.1 FINAL gate (proof stage)

NOTS job **3168256** (`smclean-cor3-chk`, 16 cores, staged cold build on `bc12u29n4`, 2026-12-09 18:12–18:31 CST),
commit `41ab0e02fb8d7fbd03b9543ee8495d85f23bf8c3` = `lean/cor3` merged with main `8701b9401` (the current main at the
time of the run and of this record), `check.sh` in FINAL mode (no `--allow-sorry`); log
`/scratch/fb31/smc_lean/logs/cor3-final-3168256.out` (build log `cor3-final-3168256-check_build.log`).
`SUMMARY final 41ab0e02… base=PASS check=PASS extra=PASS`; `CHECK PASSED (final mode)`.
- **Mathlib:** up to date, no rebuild (staged mode); Lean 4.35.0-rc2.
- **Protected files:** zero diffs on the 18 verified mains and their dependencies vs `origin/main`.
- **Build:** `Build completed successfully (9076 jobs)`; no error in the build log.
- **Source audit (comments stripped):** `sorry` 0, `admit` 0, `native_decide` 0, `axiom` 0.
- **Axioms, all 24 mains** (the 18 verified ones and `cor_coef_Ia`, `cor_coef_Ib`, `cor_coef_IIa_transfer`,
  `cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb`): each `[propext, Classical.choice, Quot.sound]`.
- **Axioms, six witnesses** (`cor3_w_p1_nonnull`, `cor3_w_p1_null`, `cor3_window_of_global`, `cor3_ov_witness`,
  `cor3_null_witness`, `cor3_transfer_witness`): each `[propext, Classical.choice, Quot.sound]`.
- **`#check`** of the six mains elaborates (same log).
- Commits on `lean/cor3` after `41ab0e02f` change documentation only (`Lean/CP1_cor3.md`, `Lean/tasks/COR3/*`).

## 6. Proof stage: files, and deviations of the proof route (accepted by HQ, 2026-12-09)

Files (`Lean/SmcBvs/Cor3/`): `Statement.lean` (definitions only), `Norms.lean` (Lemma `A5:N`), `Hellinger.lean` (Lemmas
`A5:A`, `A5:V`, `A5:PZ`, `A5:M4`, `A5:HL`, `A5:SB`, `A5:ID`), `PostCond.lean` (Lemmas `A5:Q`, `A5:C`, `A5:mix`, the TV
line, `RnCoef`), `PartIa.lean`, `PartIb.lean`, `PartIIa.lean`, `PartIIb.lean` (one theorem `Cor3.coef_*` per main, same
statement), `Proof.lean` (the six mains, CP1 headers byte for byte, each closed by `Cor3.coef_*`), `NonVacuity.lean`
(witnesses, including `cor3_transfer_witness`).

The proofs follow the skeleton of `A5_cor3.tex` (same steps, same lemmas in the same roles, same hypotheses, same
conclusions). Three places close a bound differently from the paper's text. HQ ruling (2026-12-09, with its Fable and
Astra consultants): all ACCEPTED, no extra Lean round; for D-W3-1 the paper is aligned to the Lean route (Theory Pod 5,
commit B at the Cor 3 freeze); the signed statements are untouched. Condition: the final-gate verifier (a fresh
non-author Fable) checks that the tail route of D-W3-1 proves exactly the paper's claim with the same hypotheses,
constants and starting index.

- **D-W3-1 ((II-b) Step 2, `R_n = O_P(1)`; `PartIIb.lean`).** *(Paper aligned since: it now follows the Lean route.)*
  Old paper text: `E[R_n 1_𝓔 | design] ≤ C_R` (Gaussian
  conditional second moments, mean of `s_y²`), then Markov. Lean: the same design event (Theorem 2's `design_step`,
  floor `λ_min(G_{S₀}) ≥ (n−1)φ²/4`) and the same deterministic sub-bounds (a)–(f), with the noise handled by an
  explicit Gaussian tail event given the design (`(X_jᵀε)² ≤ 2t‖X_j‖²` for `j ∈ S₀^𝒞`, `‖Cε‖² ≤ 2(n−1) + 3t`, non-constant
  response), of conditional probability at least `1 − (2 + 2s_𝒞)e^{−t}` for every design; on both events
  `R_n ≤ K_det(s_𝒞, 2κ̄, φ/2, t)`. Same hypotheses (A3, window A4, A6, A7′(a), A9′, A10; A7′(b) not used), same law-free
  `K_R`, `n_R`, same starting index `max{n_{C_q+1}, n_R}`. Reason: no measurability of `R_n` and no conditional-moment
  lemmas are needed; verified Theorem 2 lemmas are reused. Memo for the paper rewrite:
  `Lean/tasks/COR3/MEMO_IIb_STEP2.md`.
- **D-Ib1, D-Ib2 ((I-b) Step 3, centre term; `PartIb.lean`).** *(Paper aligned since: it now follows the Lean route.)*
  Old paper text: `‖A_n⁻¹ ĉ_{Su}‖` through `A_n⁻¹ → Σ_S⁻¹`, scores
  centred at `m_S`. Lean: the normal equations `H_S(θ̄_S − θ°) = n X_Sᵀũ − (G_S + I)θ°` with the floor `H_S ⪰ λ_H I`,
  and Chebyshev on the uncentred scores `x_{ij} u_i` and `∑ u_i` (`x̄_j ∑ u_i` controlled by `|x̄_j − m_j| ≤ 1` on the
  strong-law event). Same A8(b) moments, same Chebyshev, same strong-law event. D-Ib3: the `O_P` made explicit
  (`K = 2(V+1)/ε`). Bookkeeping (constants only).
- **D-PC1, D-PC2, D-PC3 (`PostCond.lean`).** Lemma `A5:C`(ii) is used as an upper bound `condWSq` with a precision
  floor `H_S ⪰ λ I`, not as the exact trace identity (order `O(1/λ)` kept); the `R` of `cor_coef_IIb` item 3 is that
  upper bound, `RnCoef` (the statement has `∃ R`); the mixture inequality keeps the weights `Π(S ∣ D)` and does not
  drop `S = ∅`. Bookkeeping (constants only).

Two one-line compile fixes were made by the lead, not by an author: `PartIIa.lean` l.276 (`zero_le _` → `zero_le`)
and `PartIIb.lean` `iib_pr_le` (`div_div_eq_mul_div` twice before `ring`).
