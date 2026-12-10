# Corollary 3 (`cor:coef`): THEORY LOCKS for Theory Pod 5

Written 2026-12-09 at commit `0e292af7a` (branch `lean/cor3`). All `.tex` line numbers are as of this commit.
Sources read: `Lean/CP1_cor3.md` (all), `Lean/SmcBvs/Cor3/Statement.lean` (all), headers and docstrings of
`Cor3/{Norms,Hellinger,PostCond}.lean`, `Lean/tasks/COR3/{PLAN,STATUS,SORRY_LIST,BRIEF}.md`,
`Manuscript/jrssb_draft/appendix/A5_cor3.tex` (all), `sections/04_main_results.tex` l.23–58, l.133–225, l.330–423,
`sections/03_assumptions.tex` l.20–191.

Abbreviations. `M` = `sections/04_main_results.tex`; `As` = `sections/03_assumptions.tex`; `A5` = `appendix/A5_cor3.tex`;
`St` = `Cor3/Statement.lean`; `Nm` = `Cor3/Norms.lean`; `Hl` = `Cor3/Hellinger.lean`; `Pc` = `Cor3/PostCond.lean`;
`CP1` = `Lean/CP1_cor3.md`; `PLAN` = `Lean/tasks/COR3/PLAN.md`. "Keep" = what a Theory edit must keep.
`C.n` = `Theory_work/Dept/cor3/COR3.md` Part C (the Lean documents cite it for A5 steps; C.5 = (I-b), C.6 = (II-a),
C.7 = (II-b)). Planned, not yet written: `Cor3/PartIa.lean`, `PartIb.lean`, `PartIIa.lean`, `PartIIb.lean`, `Proof.lean`.
Frozen Lean statements: the five headers signed by HQ 2026-12-09 (`cor_coef_Ia`, `cor_coef_Ib`, `cor_coef_IIa`,
`cor_coef_IIa_window`, `cor_coef_IIb`) and the sixth, `cor_coef_IIa_transfer` (pending HQ freeze).

**Lead review (COR3 lead, 2026-12-09 ~17:30 CST).** Reviewed and adopted as the lock list. Three notes for the pod:
1. The locks hold until the Lean freeze of Corollary 3 (final gate on `lean/cor3`); the lead announces it.
2. Lean is being written against A5 as of commit `0e292af7a`. A label-stable edit that changes a hypothesis list,
   a constant of §1.3, or the role of a lemma of §1.4 is NOT safe even if the label survives; ask the lead first.
3. Part 2 lists where Lean already differs. In those places (R01–R03, R15–R20) the paper may keep its own argument;
   nothing needs to change in A5 for the Lean proof. Open points U1–U8 are the Lean side's to resolve, not the pod's.

---

# Part 1. LOCK LIST

## 1.1 Paper labels

### 1.1a Statement and assumptions (`04_main_results.tex`, `03_assumptions.tex`)

| # | Label / item | Line | What it is | Cited by (Lean) | Keep |
|---|---|---|---|---|---|
| L01 | `cor:coef` | M 354–423 | Corollary 3 (statement) | CP1 §0–§1 (rows 9–36), `St` header and all docstrings, PLAN header | label name; every clause (see §1.5) |
| L02 | `sec:res-coef` | M 331 | subsubsection holding eqs. `norms`, `normrel` and `cor:coef` | CP1 l.17 | label name |
| L03 | `eq:norms` | M 338–341 | definition of `‖δ‖_pr`, `‖δ‖_st` | CP1 row 6, §0 (`predNorm`, `stdNorm`), `St` l.48–55 | label name; `‖δ‖_pr = {δᵀ Var(x_𝒞) δ}^{1/2}`, `‖δ‖_st = {Σ_j Var(x_j) δ_j²}^{1/2}` |
| L04 | `eq:normrel` | M 348–351 | `λ_min{Corr(x_U)} ‖δ‖_st² ≤ ‖δ‖_pr² ≤ \|U\| ‖δ‖_st²`, `sd(x_j)\|δ_j\| ≤ ‖δ‖_st` for `δ` supported on `U` | CP1 row 8 and §2 (map row 8), `Nm` (`normrel`, `sd_mul_abs_le_stdNorm`) | label name; both inequalities exactly as stated (constants `λ_min`, `\|U\|`) |
| L05 | `thm:mis` (Theorem 3) | M 133 | fitted-law consistency, fixed candidates | CP1 rows 9, 12; PLAN §1; A5 l.14, 348, 373 | label name; (i) and (ii) as conclusions (see §1.4) |
| L06 | `thm:dist` (Theorem 1) | M 23 | density and model size | CP1 row 36 (Thresholds); A5 l.436, 448 | label name; `n_0(M)` depends on `n_{C_qM+1}`, `C_q` at `s_𝒞` (M 31–34) |
| L07 | `thm:select` (Theorem 2) | M 60 | selection consistency | CP1 D-C3-8, row 31; A5 l.500–501 | label name; reading of `O_P` and starting indices |
| L08 | `cor:many` (Corollary 2) | M 167 | many candidates; (i) l.172–184, (ii) l.185–224, item (b) l.203–217, meaning of `O_P` l.218–224 | CP1 rows 18, 19, 31; `St` | label name; item lettering (i), (ii)(a), (ii)(b) |
| L09 | `eq:cor2i` | M 176 | display of Corollary 2(i) | A5 l.15, 430; CP1 §1.2, D-C3-12; transfer main premise 4 | label name; display with `d_H(f,f_0) > ε_n` or `\|S\| > \|S₀^𝒞\| + C₁M`, prob. bound `n^{-c_H M}` |
| L10 | `eq:csel` | M 49–55 | `C_*`, `c_0`, `Csel(s,A)`, `C_q := 2{s(A+2)+4}/log 2` | M 419–420; CP1 rows 28, 29; Lean `Csel` (`ThmS/Statement.lean:45`), `Cq` (`Design/B2.lean:33`) | label name; formula of `C_q` and `Csel` |
| L11 | A3 | As 43 | `2 ≤ p ≤ n^A`, `A ≥ 1` | CP1 rows 17, 18 (`Dimension tr A`); `Nm` `phiFamily_nonempty` (uses `2 ≤ p`) | name; `2 ≤ p ≤ n^A` for `A ≥ 1` |
| L12 | A4 | As 59 | sub-Gaussian directions on sets of ≤ `c log n` predictors, `n ≥ n_c`, constant `L ≥ 1` | CP1 rows 18, 28, 36; `St` (`SubGaussian`, `SubGaussianAt`); `Hl` `lemma_A5_HL` hypothesis `hSG` | name; MGF form `E exp(t wᵀζ) ≤ exp{L² t² Var(wᵀζ)/2}`; "every fixed `c`, there is `n_c`" |
| L13 | A5 | As 74 | `n λ_min{Corr(x_T)} ≥ c_ψ` for `\|T\| ≤ c log n` | CP1 rows 18, 28; `St` (`NoNearCollinearity`, `NoNearCollinearityAt`) | name; same form |
| L14 | A6 | As 91 | `Var(xᵀβ) ≤ κ̄ σ²` | CP1 row 18 (`BoundedSNR`) | name; form |
| L15 | A7′(a), A7′(b) | As 106–123 (a: floor `λ_min{Corr(x_{S₀∪J})} ≥ φ²`, `\|J\| ≤ j_0`, `j_0 = ⌈(2A+1) s⌉ + 1`; b: `φ b_min ≥ C_β √{log(p√n)/n}`, `n_β`) | candidate versions | CP1 row 29, D-C3-8..10 (`SmallSetFloor`, `BetaMinAt`); A5 l.498 (II-b) | letters (a), (b); `φ ∈ (0,1]`; `C_β > Csel(s_𝒞,A)`; definition of `n_β` as least index from which (b) holds |
| L16 | A8(a), A8(b) | As 148–156, remarks to 164 (a: `E y² < ∞`, `E‖x‖² < ∞`, `Var(x_𝒞)` nonsingular, `σ_𝒞² > 0`; b: `E(x_j² ε_𝒞²) < ∞`) | Part I hypotheses | CP1 rows 9, 12 (`FixedCandA8a`, `FixedCandA8b`); A5 l.31, 348, 373, 410 | letters (a), (b); clause (b) = integrability of `x_j² ε_𝒞²` for every `j ∈ 𝒞` |
| L17 | A9′ | As 167–171 | Gaussian residual independent of `x_𝒞`, `Var(x_𝒞)` nonsingular, `σ_𝒞² > 0` | CP1 rows 18, 27 (`CandGaussianResidual`); A5 l.31–35, 549, 606; `Nm` `phiN_pos` | name (`A9′`); the three clauses |
| L18 | A10 | As 182–183 | `\|S₀^𝒞\| ≤ s_𝒞` | CP1 rows 18, 29 (`Sparsity tr sC`); A5 l.454, 555, 587 | name; `\|S₀^𝒞\| ≤ s_𝒞` |
| L19 | `eq:pseudo`, `sec:set-cand`, `sec:set-post` | `02_model_method.tex` 185, 179, 52 | target `(α_𝒞, β^𝒞, σ_𝒞², ε_𝒞, S₀^𝒞)`; candidate sets; posterior and original-unit draw | BRIEF "Target & Sources"; CP1 rows 1–3 | label names; definitions of the target and of the draw `(S, β, σ²)` in original units, `β_j = 0` off `S` and on dropped columns |

### 1.1b Appendix `A5_cor3.tex`

| # | Label | Line | What it is | Cited by (Lean) | Keep |
|---|---|---|---|---|---|
| L20 | `app:cor3` | 7 | subsection "Proof of Corollary 3" | CP1 l.15, `St` header, BRIEF, PLAN | label name |
| L21 | `A5:conv` | 25 | "Conventions and objects" (population, sample, posterior (P1)–(P4), convention on data sets without a defined posterior l.72–75) | brief; CP1 rows 1, 5 (row 5 = the convention of l.72–75) | label name; (P1)–(P4); the convention "probability of a bad event read as 1; `1 − Π(S₀^𝒞 ∣ D)` read as 1" |
| L22 | `A5:normal` | 33 | `E u = 0`, `E(x_j u) = 0`, `E u² = σ_𝒞² > 0` | brief only; not cited by name in the Lean documents read | label name; the three identities |
| L23 | `A5:exact` | 38 | `y_i = α_𝒞 + x_{iS}ᵀ β^𝒞_S + u_i` for `S ⊇ T` | brief only; not cited by name in the Lean documents read. The data-level form is the hypothesis `ỹ = X_S θ° + u` of `Pc.Hmat_mulVec_slabMean_sub` | label name; the identity for every `S ⊇ S₀^𝒞` |
| L24 | `A5:norms` | 81 | subsubsection "Norms" | brief; PLAN cites it as "§A.6.1" | label name |
| L25 | `A5:N` | 83–113 | Lemma "Relation between the norms" | CP1 rows 8, 36, §2, §4; `Nm` header (cites l.87–117), PLAN | label name; items (a), (b), (c) (see §1.2) |
| L26 | `A5:hell` | 115 | subsubsection "Hellinger lemmas (deterministic)" | brief; PLAN "§A.6.2" | label name |
| L27 | `A5:A` | 117–138 | Lemma "Affinity" | CP1 §4 item 2; `Hl` `lemma_A5_A` | label name; display `A5:aff`; the two lower bounds `d_H² ≥ 1 − a_σ`, `d_H² ≥ E_x{1 − a_μ(x)}` |
| L28 | `A5:aff` | 120 | equation `1 − d_H²(g,f_0) = a_σ E_x a_μ(x)`, `a_σ = {2√(vσ²)/(v+σ²)}^{1/2}`, `a_μ = exp{−Δ²/(4(v+σ²))}` | `Hl` `lemma_A5_A` (conclusion 1: `affA v s · ∫ affB`) | label name; the formula |
| L29 | `A5:V` | 142–154 | Lemma "Variance" | CP1 §4 item 2 (gives the factor 8); `Hl` `lemma_A5_V` | label name; hypothesis `d_H ≤ ε ≤ 1/4` (Lean: `1 − affA ≤ ε²`, `0 ≤ ε ≤ 1/4`); conclusions `\|v/σ² − 1\| ≤ 8ε` and `v + σ² ≤ 4σ²` |
| L30 | `A5:PZ` | 156–163 | Lemma Paley–Zygmund | `Hl` `lemma_A5_PZ` | label name; `P(Y > ½ E Y) ≥ (E Y)²/(4 E Y²)` |
| L31 | `A5:M4` | 165–176 | Lemma "Fourth moment under sub-Gaussianity" | `Hl` `lemma_A5_M4`, `subG_fourth` | label name; `E(a+ξ)⁴ ≤ 128 L⁴ {E(a+ξ)²}²`, `L ≥ 1` |
| L32 | `A5:HL` | 178–201 | Lemma "Hellinger lower bound on sparse directions; uses A4" | CP1 rows 20, 22, §4 item 2, 6; `Hl` `lemma_A5_HL`, PLAN | label name; hypothesis `ε ≤ 1/(29 L²)`; `C_L = 162 L²`; conclusion `E_xΔ² = (a − α + mᵀδ)² + ‖δ‖_pr² ≤ C_L² σ_𝒞² ε²` and `\|v/σ² − 1\| ≤ 8ε`; support `supp(b − β^𝒞) ⊆ U` with sub-Gaussian MGF for `w` supported on `U` |
| L33 | `A5:SB` | 203–219 | Lemma "Small ball under second moments" | `Hl` `lemma_A5_SB`, CP1 §4, PLAN | label name; `Γ ≻ 0`; `∃ t₀ > 0, p₀ ∈ (0,1]`, `P(\|hᵀZ\| ≥ t₀‖h‖) ≥ p₀` for all `h` |
| L34 | `A5:ID` | 221–243 | Lemma "Identifiability for a fixed law; uses A8(a)" | CP1 §4 item 4, PLAN; `Hl` `lemma_A5_ID` | label name; for each `ε > 0` an `η(ε) > 0` such that `d_H ≤ η(ε)` implies `‖b − β^𝒞‖₂ ≤ ε` and `\|v − σ_𝒞²\| ≤ ε` (the paper also gives `\|a − α_𝒞\| ≤ ε`) |
| L35 | `A5:post` | 248 | subsubsection "Posterior lemmas" | brief; PLAN "§A.6.3" | label name |
| L36 | `A5:Q` | 250–264 | Lemma "Ridge sandwich" | `Pc` header (cites l.252–265), CP1 §4 item 3 | label name; `‖(I−P_S)ỹ‖² ≤ Q_S ≤ ‖(I−P_S)ỹ‖² + (1+1/g)/(n+1) ‖P_S ỹ‖²` for `λ_min(G_S) ≥ g > 0` |
| L37 | `A5:C` | 266–306 | Lemma "Conditional posterior in original units" | `Pc` header (cites l.267–311), CP1 §4 item 3, D-C3-9, PLAN | label name; items (i)–(iv) (see §1.2); `n ≥ 4` for the paper statement |
| L38 | `A5:SL` | 308–344 | Lemma "Strong-law facts; uses A8(a)" | CP1 §4 item 5, PLAN (`ThmM.LimitsF2`) | label name; items (a)–(e); event `𝒪₀` and `N_0(ω)` |
| L39 | `A5:Ia` | 346 | "Proof of (I-a)" | PLAN (PartIa) | label name |
| L40 | `A5:Ib` | 371 | "Proof of (I-b)" (Steps 1–4, l.376–425) | PLAN (PartIb) | label name |
| L41 | `A5:mix` | 377 | mixture inequality (Step 1 of (I-b)) | `Pc` header, `Pc.postProb_le_mixture`, CP1 §4 | label name; `Π{‖β−β^𝒞‖₂ > t ∣ D} ≤ Π(S ⊉ T ∣ D) + Σ_{S ∈ Ω, S ⊇ T} Π{‖β_S − β^𝒞_S‖₂ > t ∣ S, D}` (see §3 on the Lean weights) |
| L42 | `A5:IIa` | 427 | "Proof of (II-a)" (hypotheses l.429–440, Steps 1–3 l.447–467, "In particular" l.469, "Standardised coefficients" l.473, "Constants" l.482, "Where the hypotheses enter" l.491) | CP1 row 36, D-C3-12, `St` transfer docstring ("A5 §Proof of (II-a), Steps 1–3 and Standardised coefficients"), PLAN | label name; the step structure of §1.2 |
| L43 | `A5:fit` | 456 | display `‖β−β^𝒞‖_pr² ≤ E_xΔ² ≤ C_L² σ_𝒞² ε_n²`, `\|v/σ_𝒞² − 1\| ≤ 8ε_n` | `Hl` docstring "A5:HL (A5:fit)", CP1 §4 item 6 | label name; the display |
| L44 | `A5:IIb` | 496 | "Proof of (II-b)" (Steps 1–3 at l.503, 516, 584; Step 2 items (a)–(f) at l.533–568) | CP1 rows 31–33, D-C3-9, D-C3-10, §4 item 7, PLAN | label name; step structure of §1.2 |
| L45 | `A5:tv` | 510 | `Π{‖β−β^𝒞‖_st > Mσ_𝒞/√n ∣ D} ≤ δ_n + R_n/M²`, `R_n := (n/σ_𝒞²) E[‖β−β^𝒞‖_st² ∣ S=T, D]` | `Pc` header (cites l.503–515), `Pc.postProb_le_tv_markov`, D-C3-9, CP1 row 32 | label name; the inequality for every `M > 0`; definition of `R_n` (and `R_n := 0` where `δ_n = 1`, l.514) |
| L46 | `A5:SH` | 717 | Proposition: rate of (II-a) cannot be improved | CP1 §2 note 3 ("Proposition SH"): not encoded, non-claim | label name only (no Lean content depends on its proof) |
| L47 | `A5:rem` | 593 | "The readings in words, and the remarks" | CP1 §2 notes 1–9 (as C3 §1.5), no Lean declaration | none (not used by the Lean proof) |

Labels in `A5_cor3.tex` that no Lean document cites by name: `A5:conv-rem` (362), `A5:N2` (680), `A5:fitted` (762), `A5:N4` (797), `A5:N5` (837).
After Pod 5 commit A (`7a667e7e9`): `A5:conv-rem` is deleted (not cited by Lean; no Lean change). The paper proof of `A5:Q` is now a citation of `A0t:ridgefit` with the statement unchanged; Lean keeps its own proof in `PostCond.lean` (S12), no Lean change. Line numbers in this file are those before commit A.

### 1.1c Labels outside `A5` that the A5 proof cites (the Lean plan reaches them only through black boxes)

| # | Label | Line | A5 use | Lean counterpart named in PLAN/CP1 | Keep |
|---|---|---|---|---|---|
| L48 | `lem:B-score` | `A0c_tools.tex` 17 | (P1)–(P4), A5 l.56 | `Posterior/ClosedForm` (PLAN §1) | label name; parts (a), (c), (g), (h) as used at A5 l.56 |
| L49 | `lem:B-hell` | `A0c_tools.tex` 97 | A5:A, l.135, part (a) | `Hellinger.Reduction` (PLAN §1) | label name; part (a) |
| L50 | `lem:B-des` | `A0e_design.tex` 75 | (II-b) Step 2, l.516–521 (parts (P), (P⁺), (i), (ii), (iv)) | `Design.BR` `EdesPlus`, `ldes_window` (PLAN §1, §2 PartIIb) | label name; parts (P⁺), (i), (ii), (iv); hypotheses as A5 l.518–521 |
| L51 | `A3:M0` | `A3_thm3.tex` 155 | population least squares, A5 l.32 | `ThmM.PopM0` (PLAN §1) | label name; parts (a), (b) |
| L52 | `A3:R` | `A3_thm3.tex` 574 | candidate problem, A5 l.530, 607 | `Cor2.LemmaR` (PLAN §1) | label name; part (a) |
| L53 | `T1s:null` | `A1_thm1.tex` 418 | response constant with probability 0, A5 l.530 | not named in Lean documents read | label name |
| L54 | `lem:B-window` | `A0e_design.tex` 27 | cited from `A1_thm1.tex` l.350, 374 for `n_0(M)` (A5 l.447–449 refers to "Theorem `thm:dist`, Remark 2") | not named | label name (see Unresolved U3) |

## 1.2 Item letters and step numbers

| # | Item | Where | Cited by | Keep |
|---|---|---|---|---|
| I01 | (I-a), (I-b) | M 359–362, 363–366 | `St` names `cor_coef_Ia`, `cor_coef_Ib`; CP1 rows 10–13 | letters and order; (I-a) = consistency (one null set for all `ε`), (I-b) = rate under A8(b) for deterministic `a_n → ∞` |
| I02 | (II-a), (II-b) | M 375–396, 397–416 | `St` names `cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIa_transfer`, `cor_coef_IIb`; CP1 rows 19–33 | letters; (II-a) = no signal condition, (II-b) = under exact selection |
| I03 | "In particular" of (II-a) | M 385–389; A5 l.469 | CP1 row 23 (second conjunct of `cor_coef_IIa`) | its position inside (II-a); `C := C_L √M₀`; rate `σ_𝒞 √(log n/n)` |
| I04 | "Standardised coefficients" of (II-a) | M 390–396; A5 l.473–480 | CP1 rows 25–27, 36; `St` | its position inside (II-a); definitions of `m_M`, `φ_n(M)`; the first clause replaced by `‖β−β^𝒞‖_st > C_L σ_𝒞 ε_n/√φ_n(M)` |
| I05 | "Thresholds" paragraph | M 418–422 | CP1 rows 21, 28, 36, D-C3-5, D-C3-12; `St` transfer docstring | the three-term maximum defining `n₁(M)` (see §1.3) |
| I06 | A5:N (a) | A5 l.86–88: `λ_min(R_U) ‖δ‖_st² ≤ ‖δ‖_pr² ≤ \|U\| ‖δ‖_st²`, `sd(x_j)\|δ_j\| ≤ ‖δ‖_st`, `δ` supported on nonempty `U` | CP1 rows 8, 36, §2 (notes 2, map row 8), §4; `Nm` (`normrel`, `sd_mul_abs_le_stdNorm`, `phiN_mul_stdNorm_sq_le_predNorm_sq`) | letter (a); the three inequalities |
| I07 | A5:N (b) | A5 l.89–90 (invariance under rescaling of predictors and response) | CP1 row 8 ("invariances", commentary); no Lean declaration | letter (b) (not formalised) |
| I08 | A5:N (c) | A5 l.91–93 (fixed law: `λ_min(Σ)‖δ‖₂² ≤ ‖δ‖_pr² ≤ λ_max(Σ)‖δ‖₂²`, `min_jΣ_jj‖δ‖₂² ≤ ‖δ‖_st² ≤ max_jΣ_jj‖δ‖₂²`) | CP1 §2 map row 15; `Nm` (`pop_euclid_equiv_pred`, `pop_diag_euclid_equiv`); PLAN | letter (c) |
| I09 | A5:C (i) | A5 l.269–270: `E[v∣S,D] = B_S/(ν−1) ≤ 2 s_y²`, `Var[v∣S,D] = E[v∣S,D]²/(ν−2)`, also for `S = ∅` | `Pc` `condMeanV_le_two`, `condVarV_eq`; CP1 D-C3-9 | letter (i); the bound `2 s_y²` (needs `n ≥ 3`; `ν > 2` needs `n ≥ 4`) |
| I10 | A5:C (ii) | A5 l.271–277: `E[‖β_S − b°‖₂² ∣ S,D] = ‖D̂_S⁻¹θ̄_S − b°‖² + E[v∣S,D] n tr(D̂_S⁻¹H_S⁻¹D̂_S⁻¹)`; covariance formula; same for `θ` | `Pc` `postProbCond_le_of_wsq` (upper bound only, D-PC1); PLAN | letter (ii) |
| I11 | A5:C (iii) | A5 l.278: `D̂_S⁻¹θ̄_S = n/(n+1) A_n⁻¹ ĉ_{Sy}` | `Pc` `betaBar_eq_of_mem` | letter (iii) |
| I12 | A5:C (iv) | A5 l.279–285: centred-residual decomposition of `θ̄_S − θ°` and of `D̂_S⁻¹θ̄_S − b°` | `Pc` `Hmat_mulVec_slabMean_sub` (θ-level identity only); CP1 §4 | letter (iv); both displays |
| I13 | A5:SL (a)–(e) | A5 l.311–321: (a) limits of sample moments; (b) `ū → 0`, `n⁻¹Σu_i² → σ_𝒞²`, `ĉ_{Su} → 0`; (c) `N_0(ω)`, retained columns, `ŝ_j² ∈ [Σ_jj/2, 2Σ_jj]`, `λ_min(G_S) ≥ nλ_min(R)/2`; (d) `RSS_S/n → σ_𝒞²` etc. for `S ⊇ T`; (e) `A_n → Σ_S`, `n²D̂_S⁻¹H_S⁻¹D̂_S⁻¹ → Σ_S⁻¹` | PLAN (PartIb, `ThmM.LimitsF2`): lemma cited as a whole; letters not cited by the Lean documents | letters (a)–(e) (the paper's (I-b) Step 2 cites (c); Step 3 cites the limits of `A_n⁻¹` and `D̂_S²`) |
| I14 | (I-a) proof | A5 l.346–360 (no steps) | PLAN PartIa | single argument: `thm_mis`(i) + `A5:ID` |
| I15 | (I-b) Step 1 (mixture) | A5 l.376–384 | `Pc` header "(I-b) Step 1"; CP1 §4; C.5 Step 1 | step number and content |
| I16 | (I-b) Step 2 (spread) | A5 l.386–396 | PLAN (PartIb); C.5 Step 2 | step number |
| I17 | (I-b) Step 3 (centre; where A8(b) enters) | A5 l.398–414 | PLAN ("A8(b) Chebyshev for the centre"); C.5 Step 3 | step number; A8(b) enters only here |
| I18 | (I-b) Step 4 (assembly) | A5 l.416–425 | PLAN; C.5 Step 4 | step number |
| I19 | (II-a) Step 1 | A5 l.447–450: "`n ≥ n₀(M)` implies `n ≥ n_{C_qM+1}`; A4 holds on every `U` with `\|U\| ≤ m_M`" | CP1 D-C3-12 (premise (d)), row 36, `St` transfer docstring | step number; this implication |
| I20 | (II-a) Step 2 | A5 l.452–462: deterministic inclusion, `U = S ∪ S₀^𝒞`, `\|U\| ≤ 2\|S₀^𝒞\| + C₁M ≤ 2s_𝒞 + C₁M ≤ m_M` | CP1 row 36, §4 item 6, `St` | step number; `U = S ∪ S₀^𝒞` |
| I21 | (II-a) Step 3 | A5 l.464–467: probability | CP1 row 36 | step number |
| I22 | (II-b) Step 1 | A5 l.503–514: TV line and mixture; Markov given `S = T`; `A5:tv` | `Pc` header; CP1 rows 30, 32, §4 item 3 | step number |
| I23 | (II-b) Step 2 | A5 l.516–582: `R_n = O_P(1)`; items (a) Floor, (b) Reduction, (c) Sampling error, (d) Prior shrinkage, (e) Spread, (f) Together | CP1 D-C3-9 ("A5 C.7 Step 2"), §4 item 7, PLAN PartIIb | step number; items (a)–(f); the hypotheses A3, A4 (window), A6, A7′(a), A9′, A10 and **not** A7′(b) |
| I24 | (II-b) Step 3 | A5 l.584–591: conclusions; `‖δ‖_pr ≤ √s_𝒞 ‖δ‖_st` on `S = T`; "starting indices are those of the input and of Step 2" | CP1 D-C3-10 ("A5 C.7 Step 3"), §4 item 7 | step number; the sentence on starting indices |

## 1.3 Constants and thresholds

| # | Item | Value / definition as the Lean statements use it | Where in the paper | Keep |
|---|---|---|---|---|
| K01 | `C_L` | `CL L = 162 * L ^ 2` (`St` l.60); used directly in all three (II-a) displays and the headline | M 377–378 ("one may take"); A5 l.184, 482 | `C_L = 162 L²` (value; dependence on `L` only) |
| K02 | factor `8` | `8 * epsN M n < \|sigma2Orig D v / tr.σ n ^ 2 − 1\|` in both displays | M 382; A5 l.143, 458 | the factor `8` in `\|σ²/σ_𝒞² − 1\| > 8ε_n` |
| K03 | `1/(29 L²)` | premise `epsN M n ≤ 1 / (29 * L ^ 2)` of `cor_coef_IIa_transfer`; `Hl.lemma_A5_HL` hypothesis `ε ≤ 1/(29 L²)` | M 419; A5 l.180, 444 | `ε ≤ 1/(29 L²)` in A5:HL and in the Thresholds |
| K04 | `A5:V` bound `ε ≤ 1/4` and `v + σ² ≤ 4σ²` | `Hl.lemma_A5_V` | A5 l.143 | `1/4`, `4`, `8` |
| K05 | `m_M` | `mM sC C1 M = 2 * sC + ⌈C1 * M⌉₊` (`St` l.63) | M 391; A5 l.445 | `m_M := 2 s_𝒞 + ⌈C₁M⌉` |
| K06 | `φ_n(M)` and its family | `phiN tr n (mM sC C1 M)` = min of `lambdaMin (corrMat tr n U)` over `{U ⊆ 𝒞 : S₀^𝒞 ⊆ U, 1 ≤ \|U\| ≤ m_M}` (`phiFamily`, `St` l.66–75); `0` on an empty family (D-C3-6) | M 392–394; A5 l.473–476 | the family `{S₀^𝒞 ⊆ U ⊆ 𝒞, 1 ≤ \|U\| ≤ m_M}`; `1 ≤ \|U\|`; the minimum of `λ_min Corr(x_U)`; `φ_n(M) > 0` from `Var(x_𝒞)` nonsingular (A9′), no `n`-uniform lower bound |
| K07 | window constant `c` | `c = Cq sC A * M + 1` in `SubGaussianAt`, `NoNearCollinearityAt`, and in premise `mM ≤ (Cq sC A * M + 1) * Real.log n` | M 419–420; A5 l.437, 447–449 | `c = C_q M + 1`, `C_q` at `s_𝒞` (`C_q = 2{s(A+2)+4}/log 2`, M 54) |
| K08 | `ε_n`, `r_n` | `epsN M n = √(M log n / n)` (`Hellinger/Basic.lean:32`), `rN n = √(log n / n)` (`ThmS/Statement.lean:48`) | M 379; A5 l.434 | `ε_n = √(M log n/n)`, `r_n = √(log n/n)` |
| K09 | probability bound | `(n:ℝ) ^ (-(cH * M))` in `postProb ... >` and `≤ ofReal ((n:ℝ) ^ (-(cH*M)))` | M 383 | both occurrences of `n^{-c_H M}` |
| K10 | size clause | `((tr.S0 n).card : ℝ) + C1 * M < S.card` | M 383; A5 l.434 | `\|S\| > \|S₀^𝒞\| + C₁ M` (centred at `\|S₀^𝒞\|`, not `s_𝒞`) |
| K11 | constants of Corollary 2(i) | `C₁, c_H, M₀` quantified as in `cor_many_dist`: `∃ C1 > 0` before `L`, then `∃ cH > 0`, `∃ M0 ≥ 1`, then the law (`St` l.164–168); `C₁` depends only on `(s_𝒞, A, c_ψ, κ̄)`; `c_H, M₀` also on `L` | M 375–377; A5 l.431–432 | the dependence statement for `C₁` (not on `L`); `M₀ ≥ 1`; `c_H > 0` |
| K12 | `n₁(M)` | `n₁(M) = max{n₀(M), n_ε(M), n_m(M)}` with `n_ε(M)` = least `n` from which `ε_n ≤ 1/(29L²)`, `n_m(M)` = least `n` with `m_M ≤ (C_qM+1) log n` (CP1 D-C3-12, row 36). Sixth main `cor_coef_IIa_transfer` takes these as pointwise premises at `n`: `epsN M n ≤ 1/(29 L²)`, `(mM sC C1 M) ≤ (Cq sC A * M + 1) * log n`, the window A4 at `n` (`SubGaussianAt tr L (Cq sC A * M + 1) n`), and the display of Corollary 2(i) at `(C1, cH, M, n)` for **any** `C1 > 0`, `cH`, `M > 0` (witnesses) | M 418–422; A5 l.443–445 | the three-term maximum; "least `n` from which" for `n_ε`; "least `n` with" for `n_m`; `n₀(M)` = threshold of Corollary 2(i) |
| K13 | `n₁(M)` dependence | "depends on `M`, on the fixed constants and on the thresholds `n_c` of A4–A5" | M 421–422; A5 l.483–484 | this dependence list |
| K14 | Step 1 implication | `n ≥ n₀(M)` implies `n ≥ n_{C_qM+1}` (the onset of candidate A4 at the window `c = C_qM+1`); in Lean the window A4 at `n` is an explicit premise of the transfer main (D-C3-12 (d)) | A5 l.447–449 | this implication (a property of the threshold of Theorem 1, `thm:dist`, whose `n₀(M)` contains `n_{C_qM+1}`, M 31–34 and `A1_thm1.tex` l.348) |
| K15 | `m_M` bound used in Step 2 | `\|U\| ≤ 2\|S₀^𝒞\| + C₁M ≤ 2s_𝒞 + C₁M ≤ m_M` (A10); `s_𝒞 ≤ m_M` (`Nm.le_mM`); `1 ≤ m_M` for `C₁ M > 0` (`Nm.one_le_mM`) | A5 l.453–454, 475 | the chain of inequalities and its use of A10 |
| K16 | `C_β` | `hCβ : Csel sC A < Cβ` (strict) in `cor_coef_IIb` | M 398; A5 l.499 | `C_β > C_sel(s_𝒞, A)`, a fixed constant |
| K17 | floor `φ` | `hφ0 : 0 < φ`, `hφ1 : φ ≤ 1`; `SmallSetFloor tr A φ`; `BetaMinAt tr φ Cβ n` | A7′ (As 106–123); M 397–399 | `φ ∈ (0,1]` |
| K18 | starting index of (II-b) item 2 | `max (nWindow tr sC A L cψ) (max nβ nε)`, i.e. `max{n_{C_q+1}, n_β, n'_ε}`, `K_ε, n_ε` law-free, `n_β` any valid index | M 415–416 and l.218–224 (Corollary 2(ii) "Meaning of `O_P`", (b)); A5 l.500–501 | the starting-index list `max{n_{C_q+1}, n_β, n'_ε}` as in Corollary 2(ii)(b) |
| K19 | starting index of (II-b) item 3 | `max (nWindow tr sC A L cψ) nR`, i.e. `max{n_{C_q+1}, n_R}`; `K_R, n_R` law-free; **no `n_β`** | A5 l.516–521, 579–582 (Step 2 uses A3, A4 window, A6, A7′(a), A9′, A10; never A7′(b)) | `R_n = O_P(1)` proved without A7′(b); starting index `max{n_{C_q+1}, n_R}` |
| K20 | starting index of (II-b) item 4 | `max (nWindow tr sC A L cψ) (max nβ n0)`, i.e. `max{n_{C_q+1}, n_β, n₀}`; `n₀` law-free, depends on `a_n, η, ε` | A5 l.588–590 ("starting indices are those of the input and of Step 2") | the list `{n_{C_q+1}, n_β, indices depending on the fixed constants}` |
| K21 | form of `R_n` | `R_n = (n/σ_𝒞²) E[‖β−β^𝒞‖_st² ∣ S = S₀^𝒞, D_n]`, `R_n = 0` off defined posteriors or `π(S₀^𝒞) = 0`; Lean statement: item 3 asserts `∃ R, R ≥ 0`, the inequality `Π{‖β−β^𝒞‖_st > Mσ_𝒞/√n} ≤ {1 − Π(S₀^𝒞∣D)} + R/M²` on every defined posterior with `σ_𝒞 > 0`, for every `M > 0`, and `R_n = O_P(1)` | A5 l.510–514 (`A5:tv`); M 410–414 | the inequality, `R_n ≥ 0`, `R_n` a statistic of `D_n^𝒞`, `R_n = O_P(1)` |
| K22 | `C_R`, `K_ε` of Step 2 | `C_R = ((24+32κ̄) s_𝒞 + 4κ̄)/φ²`; `E[R_n 1_ℰ] ≤ C_R`; `K_ε = 2C_R/ε`; `P*(ℰ^c) ≤ 5\|𝒞\| e^{−c₂n/L⁴} ≤ 5n^A e^{−c₂n/L⁴}`; `n ≥ max{5, 2s_𝒞, n_B(s_𝒞,A,L), n_{C_q+1}, 4/φ²}`; `q_n(1) = min{\|𝒞\|, ⌈C_q log n⌉}` | A5 l.516–521, 523, 576–581 | the form `C_R` depends only on `(s_𝒞, κ̄, φ)`; `E[R_n 1_ℰ] ≤ C_R`; design event `ℰ = ℰ⁺_des(q_n(1))`; `λ_min(G_T) ≥ nφ²/4` (A5 l.536–538); the Markov step `P*(R_n > K) ≤ C_R/K + P*(ℰ^c)` |
| K23 | "in particular" threshold | `C_L √M₀ σ_𝒞 √(log n/n)`, i.e. `CL L * Real.sqrt M0 * tr.σ n * rN n` | M 385–389; A5 l.469–471 | `C := C_L √M₀` |
| K24 | rate for (I-b), (II-b) item 4 | `a n / √n` (Part I); `a n * tr.σ n / √n` (Part II); for deterministic `a_n → ∞` | M 363–365, 401–403 | `a_n/√n`; `a_nσ_𝒞/√n` |
| K25 | `‖δ‖_pr ≤ √s_𝒞 ‖δ‖_st` | used in Step 3 of (II-b) on `S = T` (A5:N(a) with `U = T`, A10); paper gives `δ_n + s_𝒞 R_n/a_n²` for the prediction norm | A5 l.586–588 | the constant `s_𝒞` in the pr-norm bound |
| K26 | A5:HL / A5:V internal numerals visible in the Lean proofs | `Hl.lemma_A5_V` proof uses `r ≤ 17/10`, `\|r−1\| ≤ (29/10) ε`, factor `27/10`; `Hl.lemma_A5_HL` proof uses `512/810`, `810 L⁴ ε² < 1` (from `ε ≤ 1/(29L²)`) | A5 l.147–153 (`[0.589, 1.697]`, `2.79`, `2.697`), 192–200 (`512`, `1.582`, `810`, `1620`, `25920`) | only the final values (`8`, `4`, `C_L = 162 L²`, `1/(29L²)`, `1/4`) are cited by the Lean documents; the intermediate numerals are internal to the proofs (listed for reference) |

## 1.4 Intermediate statements the Lean proof uses in a fixed role

### 1.4a Paper lemmas

| # | Paper item | Statement in words | Hypotheses | Lean declaration playing its role |
|---|---|---|---|---|
| S01 | A5:N (a) | for `δ` supported on `U`: `λ_min(R_U)‖δ‖_st² ≤ ‖δ‖_pr² ≤ \|U\|‖δ‖_st²`; `sd(x_j)\|δ_j\| ≤ ‖δ‖_st` | `U` nonempty; `x_j ∈ L²`, `Var(x_j) > 0` | `Nm.normrel`, `lambdaMin_corrMat_mul_stdNorm_sq_le_predNorm_sq`, `predNorm_sq_le_card_mul_stdNorm_sq`, `sd_mul_abs_le_stdNorm`; combination `phiN_mul_stdNorm_sq_le_predNorm_sq` (for `U` in the family of `φ_n`) |
| S02 | A5:N (b) | invariance of both norms under rescaling | | none (CP1 row 8: commentary) |
| S03 | A5:N (c) | fixed-law equivalence of `‖·‖₂, ‖·‖_pr, ‖·‖_st` | `PopA8 Q` | `Nm.pop_euclidNorm_sq_le_pred`, `pop_pred_sq_le_euclid`, `pop_euclid_equiv_pred`, `pop_diag_euclid_equiv`, `pop_lambdaMin_pos`, `pop_diag_pos` |
| S04 | design quantity `φ_n(M) > 0` | positivity and lower bound `φ_n ≤ λ_min Corr(x_U)` | A9′ (`hR`), A10 (`hSp`), A3 (`hDim`), `n ≥ 2`, `C₁ > 0`, `M > 0` | `Nm.phiN_pos`, `phiN_pos_of_posDef`, `phiFamily_nonempty`, `phiN_le_lambdaMin`, `one_le_mM`, `le_mM` |
| S05 | A5:A | exact affinity formula and its two lower bounds | `v > 0`, `s = σ_𝒞² > 0`, measurable means | `Hl.lemma_A5_A` (uses `Hellinger.Reduction`) |
| S06 | A5:V | `d_H`-deficit controls `v/σ_𝒞²`; `v + σ² ≤ 4σ²` | `0 ≤ ε ≤ 1/4`, `1 − affA ≤ ε²` | `Hl.lemma_A5_V` |
| S07 | A5:PZ | Paley–Zygmund | `Y ≥ 0`, `Y ∈ L²`, `E Y² > 0` | `Hl.lemma_A5_PZ` |
| S08 | A5:M4 | `E(a+ξ)⁴ ≤ 128 L⁴ {E(a+ξ)²}²` | sub-Gaussian `ξ`, `L ≥ 1` | `Hl.lemma_A5_M4`, `Hl.subG_fourth` |
| S09 | A5:HL | on sparse directions `E_xΔ² ≤ C_L² σ_𝒞² ε²` and `\|v/σ² − 1\| ≤ 8ε` | `U` with the A4 MGF for directions supported on `U`; `supp(b − β^𝒞) ⊆ U`; `ε ≤ 1/(29L²)`; `L ≥ 1`; `v > 0`, `σ_𝒞 > 0` | `Hl.lemma_A5_HL` (returns the triple: `c² + ‖δ‖_pr² ≤ (C_L σ ε)²`, `‖δ‖_pr ≤ C_L σ ε`, `\|v/σ²−1\| ≤ 8ε`) |
| S10 | A5:SB | small-ball probability for all `h` | `E‖x‖² < ∞`, `Σ` nonsingular (`PopA8 Q`) | `Hl.lemma_A5_SB`, with `augmented_gram_posDef`, `exists_energy_tail_radius` |
| S11 | A5:ID | fixed-law identifiability | A8(a) (`PopA8 Q`) | `Hl.lemma_A5_ID` (for each `ε > 0` a radius `η`; conclusion `‖b − β^𝒞‖₂ ≤ ε` and `\|v − σ_𝒞²\| ≤ ε`) |
| S12 | A5:Q | ridge sandwich | defined posterior, `λ_min(G_S) ≥ g > 0` | `Pc.QS_ge_proj'`, `QS_le_split'`, `QS_empty`, `sum_ystd_sq`, `QS_le_n_sub_one` |
| S13 | A5:C (i) | `E[v∣S,D] ≤ 2s_y²`, `Var = E²/(ν−2)` | defined posterior, `n ≥ 3` (Lean) / `n ≥ 4` (paper), all `S` | `Pc.condMeanV_le_two`, `condMeanV_pos`, `condVarV_eq` |
| S14 | A5:C (ii) | conditional second moment of `β_S − b°` | `S ∈ Ω` | `Pc.postProbCond_le_of_wsq` (Markov form, upper bound; D-PC1), `condWSq`, `meanW`, `cW`, `lamS`, `quad_Hmat_ge_lamS`, `theta_lintegral_le_H` |
| S15 | A5:C (iii) | `D̂_S⁻¹θ̄_S = n/(n+1) A_n⁻¹ ĉ_{Sy}` | `n ≥ 4`, `S ∈ Ω` | `Pc.betaBar_eq_of_mem` |
| S16 | A5:C (iv) | centred decomposition of `θ̄_S − θ°` | `ỹ = X_S θ° + u` | `Pc.Hmat_mulVec_slabMean_sub` (θ-level; the data-level centring and the `A_n⁻¹ĉ_{Su}` display are not formalised, see §3) |
| S17 | A5:SL | strong-law event and sample limits | A8(a) | PLAN: `ThmM.LimitsF2` (`Omega0`, `measurableSet_Omega0`, `measure_Omega0`, `tendsto_*`), consumed by planned `PartIb.lean` |
| S18 | `A5:mix` | mixture inequality | defined posterior, `T ⊆ 𝒞` | `Pc.postProb_le_mixture`, `postProb_not_add` |
| S19 | `A5:fit` | `‖β−β^𝒞‖_pr² ≤ E_xΔ² ≤ C_L²σ_𝒞²ε_n²`, `\|v/σ_𝒞²−1\| ≤ 8ε_n` | Step 1 + Step 2 of (II-a) | `Hl.lemma_A5_HL` applied on `U = S ∪ S₀^𝒞` (planned in `PartIIa.lean`) |
| S20 | `A5:tv` + TV line | TV bound `\|Π(B∣D) − Π(B∣S₀,D)\| ≤ 1 − Π(S₀∣D)`; Markov given `S = S₀` | defined posterior, `Π(S₀∣D) > 0` for the TV line | `Pc.postProb_sub_postProbCond_abs_le` (every event), `postProb_le_tv_markov`, `postProb_stdNorm_le_RnCoef`, `RnCoef`, `RnCoef_nonneg`; `St.postProbCond` |
| S21 | (I-a) proof | `{‖β−β^𝒞‖₂ > ε ∨ \|σ²−σ_𝒞²\| > ε} ⊆ {d_H > η(ε)}` draw by draw, then `thm_mis`(i) | A8(a) | planned `PartIa.lean`: `thm_mis` (1) + `Hl.lemma_A5_ID` |
| S22 | (I-b) proof | Steps 1–4 | A8(a), A8(b) | planned `PartIb.lean`: `thm_mis` (1)(ii) + `A5:SL` + A8(b) Chebyshev + Markov; `Pc.postProb_le_mixture`, `Pc.postProbCond_le_of_wsq` |
| S23 | (II-a) proof | Steps 1–3, "In particular", "Standardised coefficients" | A9′, A10, A3, candidate A4–A6 | the sixth main `St.cor_coef_IIa_transfer` (statement; proof in planned `PartIIa.lean`), then `cor_coef_IIa_window` from it and `cor_coef_IIa` from the window form; black boxes `cor_many_dist_window` / `cor_many_dist` |
| S24 | (II-b) proof | Steps 1–3 | A9′, A10, A3–A6, A7′(a), A7′(b), `\|S₀^𝒞\| ≥ 1` | planned `PartIIb.lean`: item 1 and pointwise part of item 3 from `Pc`; item 2 = `cor_many_select` item 1(b); `O_P(1)` of item 3 by `Design.BR` (`EdesPlus`, `ldes_window`), `E[R_n 1_ℰ] ≤ C_R`, Markov, transfer by `Cor2.pstar_setOf_le`; item 4 from items 2–3 and `‖δ‖_pr ≤ √s_𝒞 ‖δ‖_st` |

### 1.4b External inputs used as black boxes

| # | Input | Conclusion used | Used for | Lean name | Keep |
|---|---|---|---|---|---|
| X01 | Theorem 3 (`thm:mis`) conclusion (i) | there is an event `𝒪_M` of probability one on which `Π{d_H(f,f_0) > η ∣ D_n^𝒞} → 0` for every `η > 0` (one null set for all `η`) | (I-a) | `thm_mis` conclusion (1) (`ThmM.Proof`), PLAN item 4 | A5 l.348–349; "one null set for all `ε`" in the statement of Theorem 3 (M 133–135); (i) = Density |
| X02 | Theorem 3 conclusion (ii) (CP1/PLAN write "(1)(ii)") | event `𝒪_inc` of probability one on which `Π(S ⊇ S₀^𝒞 ∣ D_n^𝒞) → 1` | (I-b) Step 4 | `thm_mis` (1) part (ii), PLAN item 5 | A5 l.373–374; item (ii) "Inclusion" of Theorem 3 |
| X03 | Corollary 2(i), display `eq:cor2i`, conclusion only; window form via `cor_many_dist_window` | for `M ≥ M₀`, `n ≥ n₀(M)`: `P*[Π{d_H(f,f_0) > ε_n or \|S\| > \|S₀^𝒞\| + C₁M ∣ D} > n^{−c_HM}] ≤ n^{−c_HM}` | (II-a) | `cor_many_dist`, `cor_many_dist_window`; premise 4 of `cor_coef_IIa_transfer` for any witnesses `C₁, c_H, M, n` | A5 l.429–440; M 172–184 |
| X04 | Corollary 2(ii) item (b), conclusion `1 − Π(S₀^𝒞 ∣ D) = O_P(r_n)` | `δ_n = O_P(r_n)` read as in Theorem 2 with the candidate `n_{C_q+1}`, `n_β` | (II-b) item 2 (verbatim) and Step 3 | `cor_many_select` item 1(b) (`Cor2/Proof.lean`); `nWindow` | A5 l.499–501; M 203–224 |
| X05 | Theorem 2's design event | `ℰ⁺_des(q_n(1))` of `lem:B-des`, parts (P⁺), (i), (ii), (iv): `P*(ℰ^c) ≤ 5\|𝒞\|e^{−c₂n/L⁴}`; on `ℰ` all columns retained, `½ ≤ ŝ_j²/Var(x_j) ≤ 2`, `n⁻¹Σ(c_a + wᵀζ_i)² ≥ ½{c_a² + Var(wᵀζ)}` for `w` supported on `T`, `‖μ‖² ≤ 2(n−1)κ̄σ_𝒞²` | (II-b) Step 2 | `Design.BR` `EdesPlus`, `DesConclusions`, `ldes_window`, `qwin` (PLAN §1) | A5 l.516–528 |

## 1.5 Statement text of `cor:coef` (M 354–423): every clause is frozen

The five Lean headers were signed 2026-12-09 and a sixth (`cor_coef_IIa_transfer`) is pending, so no clause below may change in content, hypotheses, constants or conclusions.

| # | Clause | M lines | Lean | Keep |
|---|---|---|---|---|
| T01 | Part I setting: "Assume A8(a)" | 357 | `FixedCandA8a` (`cor_coef_Ia`, `cor_coef_Ib`) | hypothesis |
| T02 | (I-a): `P*`-a.s. (one null set for all `ε`); for every fixed `ε > 0`, `Π{‖β−β^𝒞‖₂ > ε or \|σ²−σ_𝒞²\| > ε ∣ D_n^𝒞} → 0` | 359–362 | `cor_coef_Ia` (one measurable `Ω0` chosen before `ε`, plus "eventually `¬ Exceptional`", D-C3-2) | whole clause; `‖·‖₂`; the absolute (not relative) variance clause |
| T03 | (I-b): if in addition A8(b); every deterministic `a_n → ∞`: `Π{‖β−β^𝒞‖₂ > a_n/√n ∣ D_n^𝒞} → 0` in `P*`-probability | 363–366 | `cor_coef_Ib` (`hA8b`; `∀ η > 0, P{Exceptional ∨ η < Π{…}} → 0`) | whole clause |
| T04 | "Both include `S₀^𝒞 = ∅`" and equivalence of the three norms for a fixed law | 368–369 | CP1 rows 14, 15 (no Part I hypothesis excludes `S₀^𝒞 = ∅`; equivalence = A5:N(c), commentary) | the sentence and its truth |
| T05 | Part II setting: `𝒞 = 𝒞_n` fixed before the data; `2 ≤ \|𝒞\| ≤ n^A`, fixed `A ≥ 1`; A9′, A10, candidate A4–A6 ("the hypotheses of Corollary 2(i)") | 371–373 | binders of the Part II mains (`CandGaussianResidual`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`) | hypothesis list, exactly the hypotheses of Corollary 2(i) |
| T06 | (II-a) constants: `c_H, M₀, C₁` of Corollary 2(i), `C₁` depending only on `(s_𝒞, A, c_ψ, κ̄)`; `C_L` depending only on `L` ("one may take `C_L = 162L²`") | 375–378 | `cor_coef_IIa` quantifier shape (D-C3-11); `CL L` (D-C3-4) | constants, dependence, value `162L²` |
| T07 | (II-a) first display: for every fixed `M ≥ M₀`, all `n ≥ n₁(M)`, `ε_n = √(M log n/n)`, `P*[Π{‖β−β^𝒞‖_pr > C_Lσ_𝒞ε_n or \|σ²/σ_𝒞² − 1\| > 8ε_n or \|S\| > \|S₀^𝒞\| + C₁M ∣ D} > n^{−c_HM}] ≤ n^{−c_HM}` | 378–384 | conjunct 2 of the `∀ M` block in `cor_coef_IIa`; conclusion 2 of `cor_coef_IIa_window` and of `cor_coef_IIa_transfer` | the three clauses of the event, the norm `‖·‖_pr`, the values `C_L σ_𝒞 ε_n`, `8ε_n`, `\|S₀^𝒞\| + C₁M`, both `n^{−c_HM}` |
| T08 | "In particular", `C := C_L√M₀`, convergence in `P*`-probability of `Π{‖β−β^𝒞‖_pr > Cσ_𝒞√(log n/n) ∣ D} → 0` | 385–389 | conjunct 2 of `cor_coef_IIa` | `C = C_L√M₀`; the rate |
| T09 | Standardised coefficients (same event, no further assumption): `m_M`, `φ_n(M)`, first clause replaced by `‖β−β^𝒞‖_st > C_Lσ_𝒞ε_n/√φ_n(M)` | 390–396 | conjunct 3 of the `∀ M` block; conclusion 3 of the window and transfer mains; `0 < φ_n(M)` (D-C3-6) | definitions; "no further assumption"; the replaced clause |
| T10 | (II-b) hypotheses: `\|S₀^𝒞\| ≥ 1`; A7′(a), A7′(b) for the candidate problem with a fixed `C_β > Csel(s_𝒞, A)` ("the hypotheses of Corollary 2(ii)(b)") | 397–399 | binders of `cor_coef_IIb` (`hφ0`, `hφ1`, `hCβ`, `SmallSetFloor`, `BetaMinAt`, `∀ n, 1 ≤ (tr.S0 n).card`) | hypothesis list |
| T11 | (II-b) conclusion A: for every deterministic `a_n → ∞`, `Π{‖β−β^𝒞‖_st > a_nσ_𝒞/√n ∣ D} → 0` in `P*`-probability, and the same for `‖·‖_pr` | 399–403 | item 4 of `cor_coef_IIb` (D-C3-10) | both norms; `a_nσ_𝒞/√n` |
| T12 | (II-b) conclusion B: on every data set with a defined posterior that gives `S₀^𝒞` positive probability, `sup_B \|Π(β∈B∣D) − Π(β∈B∣S=S₀^𝒞,D)\| ≤ 1 − Π(S₀^𝒞∣D)`, and `1 − Π(S₀^𝒞∣D) = O_P(r_n)` | 404–409 | items 1 (TV line, every set `B`, D-C3-7) and 2 (D-C3-8) | "every data set with a defined posterior that gives `S₀^𝒞` positive probability"; `sup_B`; `O_P(r_n)` |
| T13 | (II-b) conclusion C: there is `R_n = O_P(1)` with `Π{‖β−β^𝒞‖_st > Mσ_𝒞/√n ∣ D} ≤ {1 − Π(S₀^𝒞∣D)} + R_n/M²` for every `M > 0` | 410–414 | item 3 (D-C3-9) | `R_n = O_P(1)`; "for every `M > 0`"; the inequality |
| T14 | Reading of `O_P` and starting indices "as in Theorem `thm:select`, with the candidate problem's `n_c` and `n_β`" | 415–416 | D-C3-8..10; `nWindow`, `nβ` in items 2–4 | the sentence |
| T15 | Thresholds: `n₁(M)` = largest of `n₀(M)`, least `n` from which `ε_n ≤ 1/(29L²)`, least `n` with `m_M ≤ (C_qM+1) log n`, `C_q` of `eq:csel` at `s_𝒞`; dependence on `M`, the fixed constants and `n_c` of A4–A5 | 418–422 | `cor_coef_IIa_window`, `cor_coef_IIa_transfer`; CP1 rows 21, 28, 36 | the three-term maximum; `C_q` at `s_𝒞`; dependence list |
| T16 | Equations `eq:norms`, `eq:normrel` and the sentences l.342–347 preceding them (readings of the norms; invariance) | 337–351 | CP1 rows 6–8 | formulas (L03, L04) |
| T17 | Convention l.336: "the posterior probability of a bad event is read as 1 on a data set without a defined posterior" | 336–337 (also A5 l.72–75) | `Exceptional` disjunct in every event (CP1 row 5) | the convention |

---

# Part 2. Heavy steps and shorter Lean routes (draft; stated from the Lean documents only)

## 2.1 Heavy steps foreseen (PLAN §2, STATUS, CP1 §4)

| # | Step | What the Lean documents say |
|---|---|---|
| H01 | (II-b) Step 2, `R_n = O_P(1)` (planned `PartIIb.lean`) | PLAN §2 PartIIb: "`ldes_window` design event, `λ_min(G_T) ≥ nφ²/4`, Tonelli expectation `E[R_n · 1_ℰ] ≤ C_R`, Markov uniform `O_P(1)`, black-box `cor_many_select` item 1". CP1 §4 item 7: design event `Design.BR` (`EdesPlus`, `ldes_window`), expectation bound `E[R_n 1_ℰ] ≤ C_R`, Markov, transfer to `P*` by `Cor2.pstar_setOf_le`. STATUS: the `O_P(1)` proof must bound `RnCoef` as defined (D-PC2). |
| H02 | (I-b) strong-law event (`A5:SL`) | PLAN: `ThmM.LimitsF2` (`Omega0`, `measurableSet_Omega0`, `measure_Omega0`, `tendsto_*`) and "`Omega0` spread bound". CP1 §4 item 5: `A5:SL` via `ThmM.LimitsF2`. |
| H03 | (I-b) centre rate from A8(b) | PLAN PartIb: "A8(b) `L²`/Chebyshev centre rate"; CP1 §4 item 5: "A8(b) Chebyshev for the centre + Markov (C3 C.5 Steps 1–4)". |
| H04 | (I-b) mixture bound | `Pc.postProb_le_mixture` (A5:mix). |
| H05 | Draw-by-draw inclusions | CP1 §4 item 4: `{‖β−β^𝒞‖₂ > ε ∨ \|σ²−σ_𝒞²\| > ε} ⊆ {d_H > η(ε)}` draw by draw (I-a); item 6: inclusion of the (II-a) bad set (both displays) in the Corollary 2(i) bad set by `A5:HL` on `U = S ∪ S₀^𝒞` (`\|U\| ≤ m_M`, in the window) and `A5:N`. Exceptional data sets are failures in every event (CP1 row 5; `Exceptional` disjunct). Draws with `v ≤ 0`: see Unresolved U1. |
| H06 | Not done in `PostCond.lean`, handed to Wave 3 | STATUS: `(H⁻¹)_jj ≤ 1/((n+1)g+1)`; the data-level part of `A5:C(iv)`; `0 < modelNum` on `Ω` (positivity of `Π(S ∣ D)` for `S ∈ Ω`); the `s_y²`-scaled sandwich; relating `RnCoef` to the response-scale bound. `Pc` header: also the `A_n⁻¹ĉ_{Su}` display. |
| H07 | Compile status | STATUS: `Norms`, `Hellinger`, `PostCond` have 0 `sorry` and "never compiled" at the time of the document (first NOTS compile job submitted 2026-12-09 ~17:05 CT); `PartIa`–`PartIIb`, `Proof.lean` pending. |

## 2.2 Places where Lean takes a shorter or different route than the paper

| # | Id | Lean route | Paper |
|---|---|---|---|
| R01 | D-PC1 | `A5:C(ii)` used as an upper bound `condWSq D S w b λ = 2 meanW + 2 cW · \|S\| n E[v∣S,D]/λ` with a precision floor `H_S ⪰ λ I` (`(a+b)² ≤ 2a² + 2b²`, `ThmM.lintegral_sqnorm_gauss_le`), not the exact `n E[v] tr(D̂_S⁻¹H_S⁻¹D̂_S⁻¹)` trace identity; doubles both terms; order `O(1/g)` kept (`Pc` header) | A5 l.271–277 (identity with the trace) |
| R02 | D-PC2 | `RnCoef tr n D = (n/σ_𝒞²) condWSq D S₀ (sd) (β^𝒞) (lamS D S₀)` on defined posteriors with `σ_𝒞 > 0`, else `0`; it is at least the paper's `R_n`; `cor_coef_IIb` item 3 states `∃ R`, so the statement is not touched | A5 l.510–514 (`R_n` = exact conditional expectation) |
| R03 | D-PC3 | `postProb_le_mixture` keeps the weights `Π(S ∣ D)` and `Π(E ∣ S, D)` and does not exclude `S = ∅` from the sum (it contributes `Π(∅∣D) Π(E∣∅,D)`, which is 0 for the events used) | A5 l.379–384 (weights dropped, `≤ 1`; summand 0 if `S = ∅`) |
| R04 | D-C3-12 | the transfer theorem `cor_coef_IIa_transfer` is pointwise in `n`; the window A4 at `n` is an explicit premise (the paper's Step 1 "`n ≥ n₀(M)` implies `n ≥ n_{C_qM+1}`" cannot be derived from the display for arbitrary witnesses); `M > 0` suffices; A5 and A6 are not premises | A5 l.443–449 |
| R05 | D-C3-5, D-C3-11 | the global `cor_coef_IIa` is derived from the window form: `cor_coef_IIa` := `cor_coef_IIa_window` at `n1 := max{N1 M, n_{C_qM+1}}`, the headline at `M = M₀`; `cor_coef_IIa_window` := witnesses `C1, cH, M0, N` of `cor_many_dist_window` with `N1 M := max{N M, n_ε(M), n_m(M)}`, then the transfer main (CP1 §1.2 "Use") | A5 l.443–484 (one argument) |
| R06 | D-C3-7 | the TV line holds for every `B : Set (Fin \|𝒞\| → ℝ)` (no measurability); `postProb_sub_postProbCond_abs_le` uses only monotonicity of per-model integrals (`modelNum_le_true`) | A5 l.503–508 ("every measurable `B`") |
| R07 | D-C3-4 | `C_L` explicit (`162 L²`) instead of "there is a constant `C_L` depending only on `L`" | M 377–378 |
| R08 | D-C3-8 | (II-b) item 2 is Corollary 2(ii) item 1(b) verbatim (`cor_many_select`), with starting index `max{n_{C_q+1}, n_β, n_ε}` | A5 l.499–501 |
| R09 | D-C3-9 | `R_n = O_P(1)` uniform with `K_R, n_R` law-free, starting index `max{n_{C_q+1}, n_R}` (no `n_β`); `R` is a single function `R : ∀ tr n, Data n (tr.p n) → ℝ`, `R ≥ 0`, inequality on every defined posterior with `σ_𝒞 > 0` for every `M > 0` (needs `E[v ∣ S₀^𝒞, D] < ∞`, `Posterior/ClosedForm.lean:217`) | A5 l.516–582, 584–591 |
| R10 | D-C3-10 | rate-in-probability of (II-b) item 4 in the `ε`–`n₀` form with a law-free `n₀` and starting index `max{n_{C_q+1}, n_β, n₀}` | A5 l.584–591 |
| R11 | D-C3-2, D-C3-3 | (I-a) = one measurable `Ω0` with `P Ω0 = 1` chosen before `ε`, plus the conjunct "eventually `¬ Exceptional`"; "→ 0 in probability" = for every `η > 0` the outer probability of `{Exceptional ∨ Π{bad} > η}` tends to 0 | M 359–366 |
| R12 | D-C3-1 | `euclidNorm`, `predNorm`, `stdNorm` as explicit definitions (`predNorm` via `covMat tr n`, `stdNorm` via `tr.var n j`), draw via `betaOrig` | M 338–341 |
| R13 | D-C3-6 | `phiN` via `Finset.inf'`, `0` on an empty family; `0 < φ_n(M)` asserted as a conclusion of every (II-a) main | M 392–396; A5 l.473–476 |
| R14 | D-S1 | `P*` is the outer measure on arbitrary events (no measurability side conditions) | — |
| R15 | `Nm` A5:N (a), upper bound | elementary Cauchy–Schwarz argument in `L²(P_x)` (no `λ_max`); the paper bounds `w_Uᵀ R_U w_U ≤ λ_max(R_U)‖w‖² ≤ tr(R_U)‖w‖²` | A5 l.100 |
| R16 | `Nm` A5:N (c), upper bound | `δᵀΣδ ≤ tr(Σ)‖δ‖₂²` (Cauchy–Schwarz in `L²(Q)`), not `λ_max(Σ)` | A5 l.92 |
| R17 | `Hl` A5:PZ | stated for non-Borel representatives in `L²` (measurable hull has the outer probability) | A5 l.156–158 |
| R18 | `Hl` A5:ID | the Lean lemma returns `‖b−β^𝒞‖₂ ≤ ε` and `\|v−σ_𝒞²\| ≤ ε` for a radius `η` depending on `ε` and the law; no intercept clause `\|a − α_𝒞\| ≤ ε`, no explicit `η₀`, `K₀` | A5 l.223–230 (explicit `η₀`, `K₀`, `η(ε) = min{η₀, ε/K₀, ε/(8σ_𝒞²)}`, intercept included) |
| R19 | `Hl` A5:V numerals | uses `r ≤ 17/10`, `(29/10) ε`, `27/10` for `ρ = √(v/σ_𝒞²)` (final bounds `8ε`, `4σ²` as in the paper) | A5 l.147–153 (`[0.589, 1.697]`, `2.79`, `2.697`) |
| R20 | `Hl` A5:HL | returns three conclusions at once (`c² + ‖δ‖_pr² ≤ (C_Lσε)²`, `‖δ‖_pr ≤ C_Lσε`, `\|v/σ²−1\| ≤ 8ε`); the sub-Gaussian MGF hypothesis is required only for `w` supported on `U` (`hSG`) | A5 l.178–200 |

---

# Unresolved

| # | Item | Why |
|---|---|---|
| U1 | Treatment of draws with `v ≤ 0` in the draw-by-draw inclusions | `Hl` lemmas (`lemma_A5_V`, `lemma_A5_HL`, `lemma_A5_ID`) assume `0 < v`; `Pc.modelNum` integrates `∫_{v>0}`. The documents read do not say how the `DrawEvent` inclusion treats `v ≤ 0` (PartIa/PartIIa are not written). |
| U2 | PLAN's section numbers "§A.6.1 … §A.6.7" | These are compiled section numbers of `appendix/A5_cor3.tex`; the `.tex` has labels `A5:norms` (81), `A5:hell` (115), `A5:post` (248), `A5:Ia` (346), `A5:Ib` (371), `A5:IIa` (427), `A5:IIb` (496), `A5:rem` (593) but no number. Which compiled number each carries was not checked (no compile). PLAN also cites "§A.6.3–A.6.5" for (I-b) and "§A.6.3" for the posterior lemmas, which overlap. |
| U3 | "Theorem `thm:dist`, Remark 2" (A5 l.448) | No `\label` or `Remark` of that name found in `04_main_results.tex` l.23–58; the onset facts are in `A1_thm1.tex` l.348–374 (`lem:B-window`). Not traced to a single item. **CLOSED 2026-12-09** by Theory Pod 5 commit A (`7a667e7e9`, `theory/p1b-cor3`, edit F1): the pointer now cites `A1:sec:const` (definition of `n_0(M)`) through `cor:many`(i), and remark 2 in `app:rem-thm1`; the input paragraph says "is at least". The implication, the window `c = C_q M + 1` and the Thresholds paragraph are unchanged (lead checked the two F1 lines in the commit). |
| U4 | `COR3.md` (`Theory_work/Dept/cor3/COR3.md`) steps C.1–C.10 and rows L-01 … L-10 | Cited by the Lean documents as source text; the file is not in this worktree's scope for this task and was not read. The C.5/C.6/C.7 correspondence in §0 is inferred from CP1 D-C3-9, D-C3-10 and §4 text ("C3 C.5 Steps 1–4", "A5 C.6", "A5 C.7 Step 2/3"). |
| U5 | Line numbers cited inside Lean headers | `Nm` cites A5 l.87–117 (now 83–113); `Pc` cites A5:Q l.252–265, A5:C l.267–311, mix l.376–391, tv l.503–515 (now 250–264, 266–306, 376–384, 503–514). `CP1` cites M l.330–423 (now `sec:res-coef` at 331). These are stale by 1–5 lines; the content matches. |
| U6 | `A5:normal` and `A5:exact` | Not cited by name in any Lean document read; the dependency of the Lean plan on them was not found (only the hypothesis shape of `Pc.Hmat_mulVec_slabMean_sub`). Listed as locked because the brief names them. |
| U7 | Exact statements of `Hl.lemma_A5_M4` and `Hl.lemma_A5_PZ` | Only docstrings and the first lines were read; the hypotheses in §1.4a S07, S08 are taken from the docstring, `A5` and the signature of `lemma_A5_PZ`. |
| U8 | `Lean/CP1_cor3.md` l.53 says `St` line numbers refer to blob `c79db2bf` | In the current `Statement.lean` the sixth main sits at l.129–156 (before `cor_coef_IIa` at l.164) and the five signed headers moved accordingly; line numbers `St:…` in CP1 refer to the signed blob. |
