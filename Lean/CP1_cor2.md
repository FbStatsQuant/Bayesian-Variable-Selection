# Checkpoint 1: Corollary 2 statement (Lean)

**Note (2026-12-22).** The mains now live in `SmcBvs/Cor2/Proof.lean`, and every module called "planned" below exists. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

**SIGNED WITH CONDITIONS by HQ (2026-12-09), based on `bcb6d94d`** (Fable CP + Astra concurred; all 5 conditions satisfied in this commit; `Cor2/Statement.lean` frozen once compiled on NOTS). Task COR2, branch `lean/cor2`, base `9ae4b5eb` (W1-CP1 `claude-opus-5-5`, high).

Signed texts:
- `Theory_work/Dept/t3/THM3.md` Part A §1.3 (Corollary 2, (i) and (ii), and the `O_P` paragraph), §1.1 (setting:
  candidates, posterior, "Other data sets", thresholds), §1.5 notes 6–9; Part C.10–C.14 (Lemma R, proofs of (i), (ii));
  Part I (`L3-Δ0` … `L3-Δ6`). SIGNED 2026-12-06 by HQ under owner delegation.
- `Theory_work/Dept/t1/THM1.md` Part A §1.1 ("Candidates") and §1.3 (Corollary 2(i), word for word as THM3 §1.3(i));
  Part C.7; Part I (`L-Δ5`, with the caveat of `L-Δ2` on `C₁`).

Manuscript: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.167–233 (`\label{cor:many}`),
`sections/03_assumptions.tex` l.20–45 (A1–A3), l.143–191 (A9′ l.167–170, A10 l.182–184),
`sections/02_model_method.tex` l.179–203 (`sec:set-cand`, eq. `pseudo`), l.14–40 (`sec:set-data`); proofs
`appendix/A3_thm3.tex` l.569–751 (Lemma `A3:R`, `A3:sec-cor2i`, `A3:sec-T2`, `A3:sec-cor2ii`) and `appendix/A1_thm1.tex`
§`A1:sec:cor`.

Lean file: `Lean/SmcBvs/Cor2/Statement.lean` (3 main declarations; proofs `sorry` at CP1). `St` below = that file.

## 0. The Lean statements (3 main declarations in `SmcBvs/Cor2/Statement.lean`)

Definitions (`St` l.36–65):
- `candProjectData (C : Fin pC ↪ Fin pFull) (D : Data n pFull) : Data n pC` (`St:42`): the candidate data
  `D_n^𝒞 = ((x_{𝒞,i}, y_i))_{i≤n}` of a full data set (documentation + the canonical instance of `DnC`; not used in the
  theorem types).
- `CandGaussianResidual tr Q Ω Pstar DnC` (`St:52–65`): Assumption A9′ (L-09), primitive form (see D-C2). Fields
  `Q_prob, DnC_meas, law, Px_eq, x_memLp, cov_nonsing, σ_pos, res_indep, res_law`. It does **not** assume
  `Q n = tr.rowLaw n`, `y ∈ L²`, the normal equations, or `CandidateProjection`: those are consequences (Lemma `A3:R`(o),(a),
  planned `Cor2/LemmaR.lean`).

Main theorems:
1. `SmcBvs.cor_many_dist` (`St:75`) — Corollary 2(i), display `cor2i`, in the form of `thm_th_dist` (`ThmD/Proof.lean:266`):
   `∃ C1 > 0` (before `L`), `∀ L ≥ 1`, `∃ cH > 0`, `∃ M0 ≥ 1`, `∀` law family, hypotheses → `∀ M ≥ M0, ∃ n0, ∀ n ≥ n0`,
   `Pstar n {Exceptional ∨ n^{-cH M} < Π(d_H > ε_n ∨ |S| > |S₀^𝒞| + C1 M ∣ D_n^𝒞)} ≤ n^{-cH M}`.
2. `SmcBvs.cor_many_dist_window` (`St:95`) — Corollary 2(i), the `n₀(M)` sentence, in the form of `thm_th_dist_window`
   (`ThmD/Proof.lean:45`): law-free `N : ℝ → ℕ`; the bound holds at every `n ≥ N M` at which candidate A4, A5 hold at the
   window `c = C_q(s_𝒞, A) M + 1`. No `hL2`, `hvar` premises (they follow from A9′; see D-C2).
3. `SmcBvs.cor_many_select` (`St:121`) — Corollary 2(ii), in the form of `thm_th_select` (`ThmS/Proof.lean:64`), items 1–4
   verbatim with `P n {D | …}` replaced by `Pstar n {ω | … DnC n ω …}`, `SelAssumptions` unfolded into the eight explicit
   hypotheses (A9′ in place of A1, A10 in place of A2), and in item 4 an `Integrable` + Bochner-integral clause added before the
   `OuterExpLE` clause (D-C3) and the tie rule `hpm : Ω n → Finset _` (D-C4).

Hygiene: **zero `variable` blocks, zero hidden instances, zero `[Fact …]`, zero `universe` parameters** in `St`. Every outer
binder of the three mains is explicit (`(sC : ℕ) (A … : ℝ) (h… : …)`; 0 implicit, 0 inst-implicit). The only
instance binder is `[∀ n, MeasurableSpace (Ω n)]` **inside** each statement, in the universally quantified law family
`∀ (tr) (Q) (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)] (Pstar) (DnC), …` (a datum of the family, quantified like `Ω` itself;
`Ω : ℕ → Type` is in `Type 0`, so the declarations have `levels []`).

`Lean/scripts/check.sh` `MAINS` gains `"SmcBvs.cor_many_dist" "SmcBvs.cor_many_dist_window" "SmcBvs.cor_many_select"` (17 mains);
no other line of `check.sh` changes. `Lean/SmcBvs.lean` gains `import SmcBvs.Cor2.Statement`. (Planned, as for Cor 2G: at
proof time the three theorems move to `Cor2/Proof.lean` with byte-identical headers; `Statement.lean` keeps the
definitions.)

## 1. Line-by-line fidelity map

`M` = `04_main_results.tex`, `As` = `03_assumptions.tex`, `MM` = `02_model_method.tex`, `T3` = `THM3.md`, `T1` = `THM1.md`.
Lean paths under `Lean/SmcBvs/`.

| # | Signed clause | Lean form | Deviation |
|---|---|---|---|
| 1 | M l.168, T3 §1.3: "Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen" | `tr : TruthSeq` and `Q n` are fixed functions of `n` (not of the data); `DnC n : Ω n → Data n (tr.p n)` is a fixed measurable map (`DnC_meas`) whose law is `Q n ^ n` (`law`); canonical instance `DnC n = candProjectData (C n) ∘ D n` (`St:42`) | **D-C1** |
| 2 | M l.168: "$2\le\abs{\Cc}\le n^A$ for a fixed $A\ge1$" | `tr.p n = |𝒞_n|`; `Dimension tr A` (`Assumptions/Basic.lean:34`), `(hA : 1 ≤ A)` | `D1` (inherited: `n ≥ 2` only; stronger) |
| 3 | M l.168–169 "Assume A9′"; As l.167–170 (A9′, L-09): "the pairs $(x_{\Cc,i},y_i)$ are i.i.d." | `CandGaussianResidual.law : (Pstar n).map (DnC n) = Measure.pi (fun _ : Fin n => Q n)`, `Q_prob`, `DnC_meas` (`St:57–59`) | **D-C1**, **D-C2** |
| 4 | As l.168: "$\Var(x_{\Cc})$ is nonsingular" (presupposes $E\norm{x_\Cc}^2<\infty$, A3:R(o) proof: "finite second moments, which A9′ presupposes") | `Px_eq : (Q n).map Prod.fst = tr.Px n`, `x_memLp : MemLp (z.1 j) 2 (Q n)`, `cov_nonsing : (covMat tr n).det ≠ 0` (`St:60–62`; `covMat` = `Cor2G/Statement.lean:44`) | **D-C2** |
| 5 | As l.168–169: "the residual $\epsC=y-\alpha_{\Cc}-x_{\Cc}^\top\bC$ is $\Normal(0,\sigC^2)$ and independent of the whole vector $x_{\Cc}$, with $\sigC^2>0$" | `res_law : (Q n).map (candRes tr n) = gaussianReal 0 (tr.σ n ^ 2).toNNReal`, `res_indep : IndepFun Prod.fst (candRes tr n) (Q n)`, `σ_pos : 0 < tr.σ n` (`St:63–65`); `candRes tr n z = z.2 - tr.trueMean n z.1` (`Cor2G/Statement.lean:48`) | **D-C2** |
| 6 | MM l.185–191 eq. `pseudo`: $(\alpha_\Cc,\bC)=\arg\min E(y-\alpha-x_\Cc^\top\beta)^2$, $\sigC^2=E\epsC^2$, $\SzC=\supp\bC$, $f_0=\phi(y;\alpha_\Cc+x_\Cc^\top\bC,\sigC^2)$ w.r.t. $P_{x_\Cc}(dx)\,dy$; T1 §1.1 "Candidates" | `(tr.α n, tr.β n, tr.σ n)`, `tr.S0 n`, `tr.Px n`; `dH tr n D S θ v` is $d_H(f,f_0)$ (`Hellinger/Basic.lean:28`). That `(tr.α, tr.β)` is the (unique) argmin and `tr.σ² = Eε_𝒞²` is **proved** from A9′ (Lemma `A3:R`(o), planned `LemmaR.lean`), not assumed | **D-C2** |
| 7 | M l.169–170 "A10"; As l.182–184 (L-10): $\abs{\SzC}\le s_{\Cc}$, fixed integer $s_\Cc\ge0$ | `Sparsity tr sC` (`Assumptions/Basic.lean:29`), `(sC : ℕ)` | none |
| 8 | M l.169–170 "A4–A6 for the candidate problem, that is, with $(x_{\Cc},\bC,\sigC^2)$ in place of $(x,\bstar,\sigs^2)$"; MM l.196–201 | `SubGaussian tr L`, `NoNearCollinearity tr cψ`, `BoundedSNR tr κbar` (`Assumptions/Basic.lean:41,56,66`) on the candidate `tr`; `(hcψ : 0 < cψ) (hκ : 0 < κbar)`, `1 ≤ L` (bound after `C1`) | `D2` (inherited) |
| 9 | M l.172–174: conclusion of Thm 1 for $\Pi(\cdot\mid\DnC)$, $f_0$, $\SzC$, $s_\Cc$ in the constants | `postProb (DnC n ω) …`, `dH tr n (DnC n ω) …`, `tr.S0 n`, `sC` in the constants | `D3` (inherited) |
| 10 | M l.174–175: "fixed $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_\Cc,A,L,c_\psi,\bar\kappa)$" | `cor_many_dist`: `∃ C1, 0 < C1 ∧ ∀ L, 1 ≤ L → ∃ cH, 0 < cH ∧ ∃ M0, 1 ≤ M0 ∧ ∀ (tr) (Q) (Ω) [_] (Pstar) (DnC), …` (`St:76–80`): bound before the law family, after `(sC, A, cψ, κbar)` (and `L` for `cH, M0`) | none |
| 11 | M l.175: "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$" | `∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →` (`St:83`), `n0` after the law (law-dependent, as in Thm 1) | none |
| 12 | M l.176–178, display `cor2i`: $\Ps[\Pi\{d_H(f,f_0)>\epsilon_n\text{ or }\abs S>\abs{\SzC}+C_1M\mid\DnC\}>n^{-c_HM}]\le n^{-c_HM}$; T3 §1.1 "Other data sets": posterior read as 1 on data sets without a defined posterior | `Pstar n {ω \| Exceptional (DnC n ω) ∨ (n:ℝ)^(-(cH*M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨ ((tr.S0 n).card:ℝ) + C1*M < (S.card:ℝ))} ≤ ENNReal.ofReal ((n:ℝ)^(-(cH*M)))` (`St:84–87`); `epsN M n = √(M log n / n)` | `D-S1` (outer measure) |
| 13 | M l.180: "$C_1$ can be taken to depend on $(s_\Cc,A,c_\psi,\bar\kappa)$ only" | `∃ C1` before `∀ L` (`St:76`, `St:96`) | none (caveat of `T1` `L-Δ2` carried) |
| 14 | M l.180–181: "$n_0(M)$ is that of Thm 1 with the candidate problem's index $n_{C_qM+1}$, $C_q$ computed at $s_\Cc$" | `cor_many_dist_window`: `∃ N : ℝ → ℕ` law-free; `∀ n, N M ≤ n → SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n → bound` (`St:97–107`); `Cq sC A` (`Design/B2.lean:25`) | none (same form as Thm 1's companion; `hL2`, `hvar` derived, D-C2) |
| 15 | M l.181–183: size threshold centred at the actual $\abs{\SzC}$ (may be 0); $s_\Cc$ only in the constants | `((tr.S0 n).card : ℝ) + C1 * M` inside the event; `sC` only in `Sparsity tr sC`, `Cq sC A` | none |
| 16 | M l.185: (ii) "Suppose also $\abs{\SzC}\ge1$ (so $s_\Cc\ge1$)" | `(∀ n : ℕ, 1 ≤ (tr.S0 n).card)` (`St:128`, `St:152`) | none (as Thm 2's `s0_pos`) |
| 17 | M l.185–186: "fix $C_\beta>\Csel(s_\Cc,A)$" | `(hCβ : Csel sC A < Cβ)` (`St:122`); `Csel` (`ThmS/Statement.lean:45`) | none |
| 18 | M l.186–189: candidate A7′(a), floor $\varphi$; "with $\SzC$, $b^\Cc_j$, $\abs\Cc$ in place of $S_0$, $b_j$, $p$" | `SmallSetFloor tr A φ` (`ThmS/Statement.lean:66`), `(hφ0 : 0 < φ) (hφ1 : φ ≤ 1)`; `tr.beff n j = |β^𝒞_j| sd(x_j)/σ_𝒞` (`Model/Truth.lean:63`), `tNp n (tr.p n) = t_{n,𝒞}` | `D2` (inherited) |
| 19 | M l.192–196: $J^\Cc_n:=\{j\in\SzC:\varphi b^\Cc_j\ge C_\beta t_{n,\Cc}\}$, deterministic | `Jsel tr φ Cβ n` (`ThmS/Statement.lean:76`), a function of `tr` and `n` only | none |
| 20 | M l.197–200 + l.218–222 (`O_P` in (a)): $\Pi(S\supseteq J^\Cc_n\mid\DnC)=1-\OP(r_n)$, hence $\max_{j\in J^\Cc_n}(1-\PIP_j)=\OP(r_n)$, from $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$ | item 1, first conjunct (`St:131–136`): `∀ ε > 0, ∃ Kε nε` before the law; `∀ n, max (nWindow tr sC A L cψ) nε ≤ n → Pstar n {Exc ∨ Kε r_n < 1 - Π(J ⊆ S)} ≤ ε ∧ Pstar n {Exc ∨ ∃ j ∈ J, Kε r_n < 1 - pip j} ≤ ε` | `D-S1` |
| 21 | M l.201–202: "If $J^\Cc_n=\emptyset$, then $\Pi(S\supseteq J^\Cc_n\mid\DnC)=1$ on every data set with a defined posterior" | item 2 (`St:142–143`): `∀ tr n (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D → postProb D (fun S _ _ => Jsel … ⊆ S) = 1` (every candidate data set, so every `DnC n ω`) | none |
| 22 | M l.203–207 + l.218–222 (`O_P` in (b)): $n_\beta$ the index of candidate A7′(b) with this $C_\beta$; $1-\Pi(\SzC\mid\DnC)=\OP(r_n)$ from $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ | item 1, second conjunct (`St:137–140`): `∀ nβ, (∀ n ≥ nβ, BetaMinAt tr φ Cβ n) → ∀ n, max (nWindow …) (max nβ nε) ≤ n → Pstar n {Exc ∨ Kε r_n < 1 - postModel (DnC n ω) (tr.S0 n)} ≤ ε` | none (any valid `n_β`, as Thm 2) |
| 23 | M l.208–211: $\max_{j\in\Cc}\abs{\PIP_j-\ind{j\in\SzC}}\le1-\Pi(\SzC\mid\DnC)$ on every data set with a defined posterior | item 3 (`St:145–146`): `∀ tr n D, ¬ Exceptional D → ∀ j, |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)` | none |
| 24 | M l.212–215: $C_E$, $n_E$ depending only on $(s_\Cc,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$: $\Es\{1-\Pi(\SzC\mid\DnC)\}\le C_Er_n$ and $\Ps(\HPM=\MPM=\SzC)\ge1-2C_Er_n$; T3 §1.1: loss 1 on data sets without a defined posterior | item 4 (`St:148–164`): `∃ CE nE` before the law; `Integrable (fun ω => lossExact tr n (DnC n ω)) (Pstar n) ∧ (∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) ≤ CE * rN n) ∧ OuterExpLE (Pstar n) (ofReal ∘ lossExact ∘ DnC n) (ofReal (CE r_n)) ∧ ∀ hpm : Ω n → Finset _, (∀ ω, ¬ Exc → IsHPM (DnC n ω) (hpm ω)) → Pstar n {Exc ∨ hpm ω ≠ S₀^𝒞 ∨ mpm (DnC n ω) ≠ S₀^𝒞} ≤ 2 CE r_n`; `lossExact` = 1 on `Exceptional` (`ThmS/Statement.lean:102`) | `D-S1`, `D-S2`, **D-C3**, **D-C4** |
| 25 | M l.218–222: $K_\varepsilon$, $n'_\varepsilon$ depending only on $\varepsilon$ and $(s_\Cc,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; failure = no defined posterior or loss above $K_\varepsilon r_n$ | `∃ Kε nε` after `ε`, before `∀ (tr) (Q) (Ω) …` (`St:124–125`); `Exceptional (DnC n ω) ∨ Kε * rN n < loss` | none |
| 26 | M l.222–224: $n_{C_q+1}$ the index from which candidate A4, A5 hold on sets of at most $(C_q+1)\log n$ candidates, $C_q$ at $s_\Cc$; $\PIP_j$, $\HPM$, $\MPM$ of $\Pi(\cdot\mid\DnC)$ | `nWindow tr sC A L cψ` (`ThmS/Statement.lean:57`); `pip`, `mpm`, `IsHPM`, `postModel` applied to `DnC n ω` | none |
| 27 | M l.163: $t_{n,\Cc}:=\sqrt{\log(\abs\Cc\sqrt n)/n}$; $\Csel$, $C_q$ at $s=s_\Cc$; $r_n=\sqrt{\log n/n}$ | `tNp n (tr.p n)`, `Csel sC A`, `Cq sC A`, `rN n` (`ThmS/Statement.lean:48,51`) | none |
| 28 | M l.227–232 (`\inwords`, proof pointers) | not encoded (commentary) | scope |
| 29 | T3 §1.3 = M l.167–224 word for word (checked clause by clause: hypotheses, (i), (ii)(a), (ii)(b), `O_P` paragraph); T1 §1.3 = (i) | rows 1–27 | none |

### 1.1 Deviations, complete list

Inherited (signed at Thm 1 / Thm 2 CP1):
- **D1** `Dimension` (`2 ≤ p ≤ n^A`) required for `n ≥ 2` only (the literal clause is false at `n = 1`); stronger theorem.
- **D2** `lambdaMin` is the Rayleigh infimum (proved equal to the least eigenvalue).
- **D3** The posterior is the Bayes-formula version, pointwise in the data (closed forms proved).
- **D-S1** `P*` of an event is the outer measure (`Pstar n S` on an arbitrary set); `E*` is the outer expectation
  `OuterExpLE`. Upper bounds on failure events need no measurability side condition and imply the inner-measure lower
  bounds for the success events.
- **D-S2** "HPM (any tie rule)" = the bound holds for every function returning a maximiser on non-exceptional data sets.

New for Corollary 2 (none weakens the signed text):
- **D-C1 (explicit probability space and candidate-data map).** The paper's $\Ps$ is the law of the full data and
  $\DnC$ is a function of it. Lean quantifies over any sample spaces `Ω n` with σ-algebras `[∀ n, MeasurableSpace (Ω n)]`,
  measures `Pstar n`, and arbitrary measurable maps `DnC n : Ω n → Data n (tr.p n)` whose law is `Q n ^ n` (`law`); the
  product law alone does not certify how columns were chosen. The paper's fixed-before-data setting is recovered by
  specialising `DnC n` to `candProjectData (C n)` (`St:42`) for a deterministic embedding `C n : Fin |𝒞_n| ↪ Fin p_full`,
  with `Ω n := Data n p_full` and `Pstar n :=` the full-data law. Except possibly for an `ω`-dependent tie rule `hpm`,
  every event and loss in the conclusions is a function of `DnC n ω` (Lemma `A3:R`(d)); and for an arbitrary tie rule
  `hpm : Ω n → Finset (Fin (tr.p n))` (which need not factor through `DnC n`), its failure event is bounded via direct
  inclusion in `{ω | 1 / 2 ≤ lossExact tr n (DnC n ω)}` + Markov (`A3_thm3.tex` l.733–747, giving `≤ 2 * CE * rN n` for
  every tie rule including nonmeasurable ones), or equivalently via `D-C4`'s worst-maximiser reduction. `Ω` varies with
  `n` (no coupling across `n` is needed: every conclusion is a statement at a single `n`, as in Thms 1–2).
- **D-C2 (A9′ in primitive form, `CandGaussianResidual`).** The target `(α_𝒞, β^𝒞, σ_𝒞)` is carried by `tr`, and A9′ says:
  `y - tr.α n - x_𝒞ᵀ tr.β n ~ N(0, tr.σ n²)` independent of `x_𝒞` with `tr.σ n > 0`, `x_𝒞 ∈ L²`, `Var(x_𝒞)` nonsingular
  (`cov_nonsing` on `covMat`, the covariance under `tr.Px n = (Q n).map Prod.fst`). This is equivalent to A9′ with the
  target of eq. `pseudo`: (⇐) A9′ gives these fields for `tr := ` the eq.-`pseudo` target; (⇒) independence with
  `E ε = 0`, `x, ε ∈ L²` gives the normal equations `E ε = 0`, `E x_j ε = 0`, hence `(tr.α, tr.β)` is the argmin, unique
  by `cov_nonsing`, and `E ε² = tr.σ²` (Lemma `A3:R`(o); planned `LemmaR.lean`, reusing `Cor2G/DetFacts.lean`).
  Readings, each forced or presupposed by the paper: (a) `x_memLp`: "$\Var(x_\Cc)$ is nonsingular" presupposes
  $E\norm{x_\Cc}^2<\infty$, and the proof of Lemma `A3:R`(o) says so ("finite second moments, which A9′ presupposes");
  `y ∈ L²` is then derived, not assumed. (b) `DnC_meas`: $\DnC$ is a random element (A3:R(d), "the law of $\DnC$ under
  $\Ps$"). (c) `σ_pos : 0 < tr.σ n` for $\sigC^2>0$ (`tr.σ` is the standard deviation; its sign is a normalisation, as in
  `GaussianLinearModel`). (d) `Px_eq` names $P_{x_\Cc}$, the design marginal entering `dH`, `SubGaussian`, `corrMat`,
  `beff`. Consequences proved later (not hypotheses): `Q n = tr.rowLaw n`, `(Pstar n).map (DnC n) = tr.iidLaw n`,
  `GaussianLinearModel tr (fun n => tr.iidLaw n)`, `∀ n j, MemLp (x j) 2 (tr.Px n)` and `0 < tr.var n j` (the `hL2`, `hvar`
  premises of `thm_th_dist_window`; `var j = 0` would make row `j` of `covMat` zero).
- **D-C3 (expectation in item 4: outer expectation, integrability, and Bochner integral).** `E*{1 − Π(S₀^𝒞 ∣ D_n^𝒞)} ≤ C_E r_n`
  is stated both via `OuterExpLE` (D-S1; `∞`-safe) and via `Integrable (fun ω => lossExact tr n (DnC n ω)) (Pstar n) ∧
  (∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) ≤ CE * rN n)`, matching the paper's transfer line (`A3:sec-cor2ii`). Pairing
  the Bochner bound with `Integrable` prevents vacuous satisfaction when the integrand is non-integrable. Note that
  `thm_th_select` (`ThmS/Proof.lean:84`) does not export `0 ≤ CE`, so `Cor2/Proof.lean` witnesses `max CE 0` as the
  common law-independent constant; integrability and the Bochner bound then follow from measurability of `lossExact`
  (`TS.PD.meas_lossExact`, or `Psi3_gramHn` + `measurable_Psi3` + `measurable_gramHn`), `DnC_meas`, the `[0, 1]` bound,
  and unit-mass `Pstar n` (`Pstar_prob`), via the real pushforward identity `integral_map` matching `A3:sec-cor2ii`.
  Strictly more than Thm 2 states.
- **D-C4 (tie rule on the sample space).** `hpm : Ω n → Finset (Fin (tr.p n))` may depend on `ω`, not only on `DnC n ω`
  (a tie rule that uses extra randomness on `Ω n`, and need not be measurable). Stronger than D-S2 applied to the
  candidate data; it follows directly from inclusion in `{ω | 1 / 2 ≤ lossExact tr n (DnC n ω)}` + Markov (`A3_thm3.tex`
  l.733–747, `Cor2/LemmaR.lean:hpm_mpm_of_outerExpLE`, covering all tie rules including nonmeasurable ones), or
  equivalently by choosing, candidate data set by data set, a non-`S₀^𝒞` maximiser whenever one exists.

## 2. Scope and non-claims checklist (T3 §1.5 notes 6–9; Lemma `A3:R`(e))

| Note / item | Source | Lean status |
|---|---|---|
| Note 6: one-paragraph proof (A9′ = A1 for the candidate data, A10 = A2 with $s=s_\Cc$, $2\le\abs\Cc\le n^A$ = A3; Cor 2 = Thms 1, 2 applied to the candidate problem) | T3 l.220–223, C.14 | Proof route, §4: `LemmaR` + black-box `thm_th_dist`, `thm_th_dist_window`, `thm_th_select`. Not a statement clause. |
| Note 7: candidate A4, A5 follow from the full-design A4, A5; candidate A6 from full A1 + A6; candidate A7′ and A10 do not follow | T3 l.224–230; Lemma `A3:R`(e) (A3 l.592–595, proof l.616–656) | **Not in the statement**: the mains assume the candidate A4–A6, A7′, A10 directly, as the corollary does. (e) positive is in `Cor2/LemmaR.lean` (`full_to_cand_subGaussian`, `full_to_cand_noNearCollinearity`, `full_to_cand_boundedSNR`); (e) negative is in `Cor2/Counterexamples.lean`. Neither is a main. |
| Note 8: $\Csel(s_\Cc,A)$ is Thm 2's sufficient, non-sharp constant; strict inequality | T3 l.231–234 | `hCβ : Csel sC A < Cβ` (strict), `Csel` is Thm 2's (`ThmS/Statement.lean:45`). No sharpness claim. |
| Note 9.1: in (i), which candidates are selected / individual coefficients | T3 l.235 | Absent: `cor_many_dist{,_window}` conclude only the joint density-or-size event. |
| Note 9.2: in (ii)(a), exclusion of the other candidates | T3 l.236 | Absent: item 1 (a) bounds `1 - Π(J ⊆ S)` and `1 - PIP_j` for `j ∈ J` only. |
| Note 9.3: in (ii)(a), an expectation bound | T3 l.236 | Absent: `OuterExpLE` and `∫` appear only in item 4, which assumes the candidate A7′(b) (`BetaMinAt`), i.e. (ii)(b). |
| Note 9.4: the null target $\SzC=\emptyset$ in (ii) (covered in (i)) | T3 l.237 | (ii) assumes `∀ n, 1 ≤ (tr.S0 n).card`; (i) has no such hypothesis (`sC = 0` allowed; §3 witness). |
| Note 9.5: a bound uniform over all laws at a single $n$ | T3 l.237 | Absent: `n0` (i) is after the law; in (ii) the starting indices contain `nWindow tr …` and `nβ`, both law-dependent. Only `Kε, nε, CE, nE, cH, M0, C1, N` are law-free, as signed. |
| Note 9.6: a candidate set chosen from the same data | T3 l.238 | Not claimed / outside the intended deterministic-embedding specialisation: `CandGaussianResidual` takes a measurable `DnC n` with i.i.d. product law `Q n ^ n`; the paper's fixed-before-data regime is recovered by specialising `DnC n := candProjectData (C n)` for deterministic `C n` (`D-C1`), whereas a data-chosen candidate set generally violates the i.i.d. product law. |
| Note 9.7: a residual that is not normal or depends on the candidates | T3 l.239 | Excluded by `res_law`, `res_indep` (that is Theorem 3 / Corollary 2G). |
| Note 9.8: Grünwald–van Ommen is related work only | T3 l.240 | No Lean content. |
| Lemma `A3:R`(d) scope: every posterior quantity is a function of $\DnC$ alone; events $\{\DnC\in\mathcal B\}$, Borel losses | A3 l.584–591 | Built into the types: every event except possibly an `ω`-dependent tie rule `hpm` has the form `{ω \| P(DnC n ω)}` for a predicate `P` on candidate data; for an arbitrary `hpm : Ω n → Finset _`, the HPM/MPM failure event is contained in `{ω \| 1 / 2 ≤ lossExact tr n (DnC n ω)}` (`A3_thm3.tex` l.733–747), bounded by Markov (`≤ 2 * CE * rN n`). Borel-ness of `lossExact` gives `Integrable` and the Bochner bound (D-C3). |
| Lemma `A3:R`(e) scope: hypotheses that follow from the full model (not hypotheses of the corollary) | A3 l.592–595, l.616–656 | See note 7 row. |

## 3. Explicit non-vacuity witnesses

All hypotheses of all three mains are jointly satisfiable, by laws where the conclusions say something real.

**W-OV (omitted predictor; all three mains, including (ii)(a)–(b)).** Full model with `p_full = 3`: `(x₁, x₂, x₃)` centred
jointly Gaussian, unit variances, `Corr(x₁, x₃) = ρ = 1/2`, `x₂` independent of `(x₁, x₃)`;
`y = x₁ + x₃ + ε`, `ε ~ N(0, 1)` independent of `x` (so `β* = (1, 0, 1)`, `σ*² = 1`, `S₀ = {1, 3}`). Candidates `𝒞 = {1, 2}`
(`x₃` left out).
- `E[x₃ ∣ x₁, x₂] = ρ x₁`, so `ε_𝒞 = (x₃ − ρ x₁) + ε ~ N(0, 1 − ρ² + 1)` independent of `(x₁, x₂)`: A9′ holds with
  `α_𝒞 = 0`, `β^𝒞 = (1 + ρ, 0) = (3/2, 0) ≠ β*_𝒞 = (1, 0)` (omitted-variable bias), `σ_𝒞² = 7/4 > σ*² = 1`,
  `S₀^𝒞 = {1}`, `|S₀^𝒞| = 1`.
- Candidate A3: `p = 2 ≤ n^1` for `n ≥ 2` (`A = 1`). A10: `sC = 1`. Candidate A4: `x_𝒞 ~ N(0, I₂)`, so `wᵀζ` is Gaussian and
  the mgf bound holds with `L = 1` at every `n`. Candidate A5: `Corr(x_𝒞) = I₂`, `λ_min = 1`, `cψ = 1` with `n_c = 1`.
  Candidate A6: `Var(x_𝒞ᵀβ^𝒞) = 9/4 ≤ κ̄ · 7/4` with `κ̄ = 9/7`. Candidate A7′(a): every `Corr(x_{S₀^𝒞 ∪ J}) = I`, `φ = 1`.
  Candidate A7′(b): `b^𝒞_1 = (3/2)/√(7/4) = 3/√7` is fixed and `t_{n,𝒞} → 0`, so `BetaMinAt` holds from some `n_β` for
  every fixed `C_β`; `J^𝒞_n = {1}` from that index on.
- Lean instance: `tr.p n = 2`, `tr.Px n = N(0, I₂)`, `tr.α n = 0`, `tr.β n = ![3/2, 0]`, `tr.σ n = √7/2`;
  `Q n` = law of `((x₁, x₂), y)`; `Ω n = Data n 3`, `Pstar n` = the full i.i.d. law, `DnC n = candProjectData C` with
  `C = ![0, 1]` (an embedding `Fin 2 ↪ Fin 3`); `law` is `Measure.pi` of the coordinatewise image (planned
  `NonVacuity.lean`).

**W-NULL (null target; `cor_many_dist`, `cor_many_dist_window`, with `sC = 0`).** `(x₁, x₂, x₃)` i.i.d. `N(0, 1)`,
`y = x₃ + ε`, `ε ~ N(0, 1)` independent of `(x₁, x₂, x₃)`, `𝒞 = {1, 2}`. Then `ε_𝒞 = x₃ + ε ~ N(0, 2)` independent of `x_𝒞`, `β^𝒞 = 0`, `σ_𝒞² = 2`,
`S₀^𝒞 = ∅`; A10 with `sC = 0`; candidate A4–A6 with `L = 1`, `cψ = 1`, any `κ̄ > 0` (`Var(0) = 0`). The size clause reads
`|S| > C₁ M`, centred at `0` (M l.182). (ii) is not claimed here (note 9.4), consistent with its `1 ≤ |S₀^𝒞|` premise.

## 4. Proof plan (black-box reduction; same proof as the paper)

1. **`Cor2/LemmaR.lean` — Lemma `A3:R`** (A3 l.574–657, `A1:sec:cor` items 1–2):
   (o) `CandGaussianResidual → CandidateProjection` (normal equations, `y ∈ L²`, uniqueness via `Cor2G/DetFacts.lean`);
   (a) `rowLaw_eq : Q n = tr.rowLaw n` (independence ⇒ `(Q n).map (fst, candRes) = Px ⊗ N(0, σ²)`, then the affine map back),
   `candLaw_eq`, `toGaussianLinearModel : GaussianLinearModel tr (fun n => tr.iidLaw n)`;
   `px_memLp` and `var_pos` (from `x_memLp`, `Px_eq`, `cov_nonsing`) for `hL2`, `hvar`;
   (d) `Pstar n (DnC n ⁻¹' E) ≤ tr.iidLaw n E` (`Measure.le_map_apply`), the `OuterExpLE` transfer
   (`g ∘ DnC n`, `lintegral_map`), `Integrable` and the Bochner clause (via `TS.PD.meas_lossExact` / `Psi3`, `[0, 1]` bound,
   `Pstar_prob`, and `integral_map`), and the HPM/MPM tie-rule transfer via `{ω | 1 / 2 ≤ lossExact tr n (DnC n ω)}` +
   Markov (`hpm_mpm_of_outerExpLE`);
   (e) positive inheritance of candidate A4, A5, A6.
2. **`Cor2/Proof.lean`** — the three mains with byte-identical CP1 headers: (i) from `thm_th_dist` / `thm_th_dist_window`
   at `s := sC` with `P := fun n => tr.iidLaw n` (`A3:sec-cor2i`, "nothing is re-proved"); (ii) from `thm_th_select` at
   `s := sC`, items 2–3 verbatim, items 1 and 4 by the transfers of (d) (`A3:sec-cor2ii` Steps 1–4).
3. **`Cor2/NonVacuity.lean`** — W-OV and W-NULL of §3.
4. **`Cor2/Counterexamples.lean`** (optional) — Lemma `A3:R`(e) negative: candidate A7′(b) and A10 do not follow.

## 5. Build record

- 2026-12-09, NOTS **`check.sh --allow-sorry`** + binder/`#check` sanity check, Slurm job **`3164701`** (`smclean-cor2-cp1`, 16 cores on `bb3u20c1`, `--mem=64G`, staged to node-local `/tmp/smclean-cor2-cp1-3164701` on XFS with `ELAN_HOME=/scratch/fb31/smc_lean/elan2`, commit **`2790c6d3`** = `2790c6d3a2c26a19d1913e50e3122a7c57afc185`, log `/scratch/fb31/smc_lean/logs/cor2-cp1-3164701.out`, `check_build.log` at `/scratch/fb31/smc_lean/logs/cor2-cp1-3164701-check_build.log`): **COMPLETED (exit `0:0`, elapsed `00:19:20`, `MaxRSS 31581004K`, `staging dir removed: yes`)**:
  - `lake build Mathlib --no-build`: up to date (8555 Mathlib `.olean`s, 8536 `.lean`s; mode `staged`); `Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b07a8f9e9173e6845197929540936b, Release)`.
  - Protected files diff vs `9ae4b5eb`: `0` lines changed.
  - `check.sh --allow-sorry` (`real 5m41.091s`): `Build completed successfully (9050 jobs).`, `sorry: 3` (`SmcBvs/Cor2/Statement.lean` lines 75, 95, 121 only), `admit: 0`, `native_decide: 0`, `axiom: 0`, `CHECK PASSED (checkpoint mode: sorries reported above)`.
  - `#print axioms` (all 17 `MAINS`): all 14 existing mains (`thm_th_dist*`, `thm_th_select`, `cor_fixed_effects`, `cor2g_*`) depend only on `[propext, Classical.choice, Quot.sound]`; the 3 Cor 2 mains (`SmcBvs.cor_many_dist`, `SmcBvs.cor_many_dist_window`, `SmcBvs.cor_many_select`) depend only on `[propext, sorryAx, Classical.choice, Quot.sound]`.
  - `#check @SmcBvs.cor_many_dist`, `#check @SmcBvs.cor_many_dist_window`, `#check @SmcBvs.cor_many_select`: `check_stmt exit 0`; `SUMMARY cor2-cp1 2790c6d3a2c26a19d1913e50e3122a7c57afc185 check=PASS stmt=PASS`.
- 2026-12-09, worktree `t3-4b085d27-…` at `eaae4674` + CP1 files: `bash Lean/scripts/statement_guard.sh --text-only`
  — **reported `STATEMENT GUARD FAILED`, for reasons predating this branch**: baseline `Lean/tasks/SHORT/guard/` is not on `9ae4b5eb` (it lives on `lean/short-cleanup` at `a6741f15`). Run with that baseline restored temporarily (untracked, removed afterwards): build pins `same`; `ThmD/Statement.lean` `same`; **all 6 signatures identical**; two FAILs, both pre-existing doc-comment edits already at `9ae4b5eb` (`ThmS/Statement.lean` l.6 `thm:th-select` → `thm:select`; `ThmD/Companion.lean` l.11 "Remark `rem:th-thresholds`" → "the display `eq:csel`"). `git diff --stat 9ae4b5eb` over every protected directory (`ThmD ThmS Cor2G Assumptions Model Posterior Hellinger Design LinAlg Probability Prior Scale Size`, build pins): empty.
  - **Manager ruling (2026-12-09):** `Lean/tasks/SHORT/guard/` reaches `main` when Thm 1/2 short merges; the temporary-copy check above (all 6 signatures identical; only pre-existing docstring diffs in `ThmS/Statement.lean` and `ThmD/Companion.lean`) is accepted for now.
- **2026-12-09 — FINAL MODE PASS**, NOTS **`check.sh` (final mode)** + `#check`/`#print axioms` extra audit, Slurm job **`3164909`** (`smclean-cor2-final`, 16 cores on `bc12u15n1`, `--mem=64G`, staged to node-local `/tmp/smclean-cor2-final-3164909` on XFS with `ELAN_HOME=/scratch/fb31/smc_lean/elan2`, Lean-verified commit **`eb700e44`** = `eb700e44c15e74dd05b1e4c608e6839a3c136964`, log `/scratch/fb31/smc_lean/logs/cor2-final-3164909.out`, `check_build.log` at `/scratch/fb31/smc_lean/logs/cor2-final-3164909-check_build.log`): **COMPLETED (`ExitCode 0:0`, elapsed `00:16:48`, `MaxRSS 32752728K`, `staging dir removed: yes`)**:
  - **Frozen HQ-signed CP1 (`a381c143`) byte-identity check (PASS):** `Lean/SmcBvs/Cor2/Statement.lean` lines 1–66 (through `CandGaussianResidual.res_law`) are byte-identical (`sha256=70d16826e740c70b`, LF-only) to `a381c143:Lean/SmcBvs/Cor2/Statement.lean`, and all three theorem headers (`theorem cor_many_dist` .. `:=`, `theorem cor_many_dist_window` .. `:=`, `theorem cor_many_select` .. `:=`, including the HQ-mandated `Integrable` conjunct) in `Lean/SmcBvs/Cor2/Proof.lean` are byte-identical (`sha256` prefixes `ed2779fcbc80d000`, `587b56e3f88ed111`, `e295625cf83c7ada`) to `a381c143:Lean/SmcBvs/Cor2/Statement.lean`.
  - `lake build Mathlib --no-build`: up to date (`8555` Mathlib `.olean`s, `8536` `.lean`s; mode `staged`); `Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b07a8f9e9173e6845197929540936b, Release)`.
  - Protected files diff vs `9ae4b5eb`: `0` lines changed.
  - `scripts/check.sh` (FINAL mode, `real 6m25.994s`, `check.sh exit 0`): `Build completed successfully (9054 jobs).`, `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom keyword: 0`, **`CHECK PASSED (final mode)`**.
  - **Verbatim `#print axioms` output of all 17 `MAINS`** (plus 11 extra Cor 2 witnesses / counterexamples / Lemma `A3:R` theorems, `cor2_extra exit 0`):
    - `'SmcBvs.thm_th_dist' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.thm_th_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.thm_th_dist_density' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.thm_th_dist_window_density' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.thm_th_select' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor_fixed_effects' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part1_dist' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part1_select' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part2_dist_fg0' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part2_dist_fgh' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part2_dist_fj' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part2_select_fg0' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part2_select_fgh' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor2g_part2_select_fj' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor_many_dist' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor_many_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.cor_many_select' depends on axioms: [propext, Classical.choice, Quot.sound]`
    - `'SmcBvs.null_target_witness'`, `'SmcBvs.omitted_predictor_witness'`, `'SmcBvs.boundedSNR_OV'` (removed 2026-12-22), `'SmcBvs.cand_betaMin_not_implied'`, `'SmcBvs.cand_sparsity_not_implied'`, `'SmcBvs.CandGaussianResidual.blp_unique'`, `'SmcBvs.CandGaussianResidual.toGaussianLinearModel'`, `'SmcBvs.CandGaussianResidual.integrable_lossExact'`, `'SmcBvs.Cor2.full_to_cand_subGaussian'`, `'SmcBvs.Cor2.full_to_cand_noNearCollinearity'`, `'SmcBvs.Cor2.full_to_cand_boundedSNR'`: each depends only on `[propext, Classical.choice, Quot.sound]`.
  - `SUMMARY cor2-final eb700e44c15e74dd05b1e4c608e6839a3c136964 check=PASS extra=PASS`; `SORRY_LIST = 0`.
- Note on desktop lock: `C:/Users/felip/BVS-wt/.lean-desktop-lock` was held since `2026-12-09 00:15` by orphaned Cor 2G wrappers (`t3-ea84ded4`, `Cor2G.Part1.Dist`); cleared by the Manager at `12:30`. Desktop builds were avoided during CP1, which was verified on NOTS (`3164701`) plus independently in `W4-NonVacuity` (`229b3e21`).
