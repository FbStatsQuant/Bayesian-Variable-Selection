# Corollary 2 (`cor:many`), Lean formalisation: independent final verification (Fable 5.2)

- **Object under test:** branch `lean/cor2` @ `d9f6abcb5b3e6f0dffbd155432b697ff71300fee` (Lean identical to
  `eb700e44`; checked, §4). Lean project `Lean/`, library `SmcBvs`, the 5 files of `Lean/SmcBvs/Cor2/**`, and the 3
  mains `SmcBvs.cor_many_dist`, `SmcBvs.cor_many_dist_window`, `SmcBvs.cor_many_select`.
- **Verifier:** a fresh Claude Fable 5.2 session that did not write or touch this code, did not contact the authors
  and did not read their threads. Every judgement is from the files and from my own run. I read the three mains
  against the paper and `THM3.md` first; the authors' map `Lean/CP1_cor2.md` was opened only afterwards.
- **Date:** 2026-12-09.

## Verdict

| # | Item | Verdict |
|---|---|---|
| 1 | It compiles, in final mode | **PASS** |
| 2 | No extra or hidden assumptions | **PASS** |
| 3 | It follows the paper's proof | **PASS** |
| 4 | The 14 earlier mains are untouched | **PASS** |
| | **Overall** | **PASS** |

No blocking issue. Eleven non-blocking notes are in §5.

---

## 1. It compiles, in final mode: PASS

### 1.1 How it was run

- NOTS Slurm job **3165018** (`smclean-vcor2`, partition `commons`, 16 cores, `--mem=64G`), node `bb3u19c1`,
  submitted once through `/scratch/fb31/smc_lean/nots_submit.sh` (`lean jobs 0+1`, `lean cores 0+16`). Slurm result:
  `COMPLETED`, exit `0:0`, elapsed `00:18:16`, `MaxRSS 21569864K`. It was my only job.
- **Fresh clone.** `git clone https://github.com/FbStatsQuant/Bayesian-Variable-Selection` into
  `/scratch/fb31/smc_lean/verify_cor2/clone`, then `git checkout --detach d9f6abcb…`. The job checked
  `HEAD = d9f6abcb5b3e6f0dffbd155432b697ff71300fee`, 0 modified or untracked files, and that `Lean/.lake` did not exist
  (`build dir before build: 0 entries`). No author `.lake/build` was used: all 123 `SmcBvs` modules were compiled
  cold in this job (`SmcBvs oleans built here: 123 (SmcBvs .lean files: 123)`).
- **Shared Mathlib and toolchain, read-only, staged to node-local `/tmp`.** `source /scratch/fb31/smc_lean/env.sh`
  (`ELAN_HOME=/scratch/fb31/smc_lean/elan2`). The clone, the toolchain (17931 entries) and
  `/scratch/fb31/smc_lean/packages` (146648 entries; Mathlib rev `065356127b1dc0016f66b7283ce0ce2c4055aa55` = the
  manifest's, 8555 `.olean`s for 8536 `.lean`s, 0 modified tracked files) were copied to
  `/tmp/smclean-vcor2-3165018` (XFS, 11G, 435 s). `lake build Mathlib --no-build` passed in `staged` mode
  (`All targets up-to-date (8930 jobs).`), and the build log has 0 lines that build an upstream package. No
  `lake exe cache get`, no `lake update`. The staging directory was removed by the `EXIT` trap
  (`staging dir removed: yes`).
- **Toolchain:** `Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b07a8f9e9173e6845197929540936b, Release)`.
- **Command:** `bash scripts/check.sh` with no `--allow-sorry` (final mode), `check.sh` as committed at `d9f6abcb`
  (sha256 `543d0a45…03ce5c`, `MAINS` count 17).
- **Logs:** `/scratch/fb31/smc_lean/verify_cor2/logs/vcor2-3165018.out` (main log), with
  `vcor2-3165018-check_build.log`, `-statements.out`, `-cp1stmt.out`, `-compare.out`, `-axscan.out`, `-inst.out`,
  `-mathlib-nobuild.log`. Job script: `/scratch/fb31/smc_lean/verify_cor2/vcor2_job.sh` (sha256 `2d116fef…`); my
  helper Lean files: `/scratch/fb31/smc_lean/verify_cor2/extras/` (`VCp1Stmt.lean` `a0a24359…`, `VCompare.lean`
  `f4052e31…`, `VAxScan.lean` `ddae24ae…`, `VInst.lean` `43177795…`). These are verifier files, not part of the library.

### 1.2 Result

- `lake build`: `Build completed successfully (9054 jobs).` **0 errors** (513 warnings in the whole library, 22 of
  them in `Cor2/`, all linter or deprecation notices; 0 `declaration uses 'sorry'`).
- Source audit, comments stripped: `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom keyword: 0`.
- Axiom audit: all 17 mains depend only on `[propext, Classical.choice, Quot.sound]`.
- `CHECK PASSED (final mode)`, `check.sh exit 0`, `real 4m30.202s`.

### 1.3 `#print axioms`, verbatim (check.sh step 3, job 3165018)

```
'SmcBvs.thm_th_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_select' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_fixed_effects' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part1_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part1_select' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_dist_fg0' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_dist_fgh' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_dist_fj' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_select_fg0' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_select_fgh' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor2g_part2_select_fj' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_many_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_many_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_many_select' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The same three axioms, and no others, for the supporting declarations I printed myself (`-statements.out`):
`Cor2.cor_many_dist_uncond`, `Cor2.cor_many_dist_window_uncond`, `Cor2.cor_many_select_uncond`,
`null_target_witness`, `omitted_predictor_witness`, `cand_betaMin_not_implied`, `cand_sparsity_not_implied`,
`CandGaussianResidual.rowLaw_eq`, `CandGaussianResidual.blp_unique`, `Cor2.full_to_cand_subGaussian`,
`Cor2.full_to_cand_noNearCollinearity`, `Cor2.full_to_cand_boundedSNR`.

### 1.4 Declaration scan (my `VAxScan.lean`)

```
VAXSCAN SmcBvs modules: theorems 4916, defs 1014, other (inductive/ctor/rec/quot) 135; constants in SmcBvs.Cor2.* modules: 362
VAXSCAN flagged (axiom/opaque/non-safe) count: 1
VAXSCAN   NON-SAFE def SmcBvs.Cor2G.FGS.hhMat._unsafe_rec (SmcBvs.Cor2G.Part2.FGStepRep)
```

No `axiom` or `opaque` constant anywhere in `SmcBvs.*`. The one flagged item is a compiler auxiliary of Cor 2G
(present before this work, same line in the Cor 2G verification); nothing is flagged in `SmcBvs.Cor2.*`.

---

## 2. No extra or hidden assumptions: PASS

### 2.1 Headers byte-identical to the HQ-signed CP1 (`a381c143`)

- **Structure and conventions.** Lines 1–66 of `Lean/SmcBvs/Cor2/Statement.lean` (imports, `open` lines,
  `candProjectData`, `CandGaussianResidual`) are byte-identical at `a381c143` and `d9f6abcb`
  (sha256 `70d16826…ecc5b` both).
- **The three theorem headers.** From the heading `/-! ## Corollary 2(i) …` to the last `:=`, the text of
  `a381c143:Statement.lean` l.67–165 and of `d9f6abcb:Proof.lean` l.190–288 is byte-identical (96 lines, `cmp`
  clean, sha256 `28e8b36f…2be0` both) once the proof terminators are removed: CP1 ends each header with `:= by` /
  `sorry`, the final file with `:=` / `Cor2.cor_many_*_uncond …`. Docstrings included.
- **Elaborated types.** Byte identity of text does not exclude a name resolving differently in a different file, so
  I also elaborated the CP1 text verbatim in the CP1 import context and compared types (`VCp1Stmt.lean`,
  `VCompare.lean`):

  ```
  VCOMPARE cor_many_dist: proved-type == CP1-type (alpha): true; … level params [] vs []; proved constant is a theorem: true; proved type has sorry: false
  VCOMPARE cor_many_dist_window: proved-type == CP1-type (alpha): true; … level params [] vs []; proved constant is a theorem: true; proved type has sorry: false
  VCOMPARE cor_many_select: proved-type == CP1-type (alpha): true; … level params [] vs []; proved constant is a theorem: true; proved type has sorry: false
  VCOMPARE ALL 3 EQUAL
  ```
  (The stricter test that also compares binder names returned `false`; see note N9.)
- **The one approved change.** `git diff bcb6d94d a381c143 -- Lean/SmcBvs/Cor2/Statement.lean` is exactly one added
  line: `Integrable (fun ω => lossExact tr n (DnC n ω)) (Pstar n) ∧`.
- **Nothing the headers depend on moved.** `git diff a381c143 d9f6abcb` over `Lean/SmcBvs` outside `Cor2/`,
  `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` is empty; `Lean/SmcBvs.lean` gains only import lines.

### 2.2 Nothing hidden

- `Statement.lean`, `LemmaR.lean` and `Proof.lean` (the whole proof chain of the mains) contain no `variable`,
  `instance`, `attribute`, `set_option`, `macro`, `notation`, `[Fact …]`, `implemented_by`, `extern` or `unsafe`.
  `variable` blocks and instances exist only in `NonVacuity.lean` and `Counterexamples.lean`, which the mains do not
  import (the instances there are proved facts: probability and Gaussian measures, `NeZero`).
- Outer binders as elaborated (`-statements.out`):

  ```
  SmcBvs.cor_many_dist: kind theorem; outer binders: explicit 7, implicit 0, inst-implicit 0; levels []
  SmcBvs.cor_many_dist_window: kind theorem; outer binders: explicit 7, implicit 0, inst-implicit 0; levels []
  SmcBvs.cor_many_select: kind theorem; outer binders: explicit 14, implicit 0, inst-implicit 0; levels []
  ```
  The only instance binder is `[inst : (n : ℕ) → MeasurableSpace (Ω n)]`, inside the statement and next to `Ω`: it
  is the σ-algebra of the sample space, part of the quantified family. No universe parameter.
- `#print SmcBvs.CandGaussianResidual` shows 6 parameters and exactly the 9 fields of the source; no default value.

### 2.3 Clause by clause against the signed text

Signed text: manuscript `04_main_results.tex` l.167–233 on `origin/main` (M), A9′ and A10 in `03_assumptions.tex`
l.167–190 (As), and `Theory_work/Dept/t3/THM3.md` Part A §1.3, which has the same wording as M. "=" means no
difference in strength; "weaker hyp." means the Lean hypothesis asks less, so the Lean theorem says more.

**Setting and hypotheses (all three mains)**

| # | Signed clause | Lean | Strength |
|---|---|---|---|
| 1 | "$\mathcal C=\mathcal C_n$ fixed before the data are seen" | `tr`, `Q` are functions of `n` only; `DnC n : Ω n → Data n (tr.p n)` a fixed map | weaker hyp. (N7) |
| 2 | "$2\le\lvert\mathcal C\rvert\le n^A$ for a fixed $A\ge1$" (A3) | `hA : 1 ≤ A`, `Dimension tr A` (asked for `n ≥ 2` only) | weaker hyp. (N6) |
| 3 | A9′: "the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d." | `law : (Pstar n).map (DnC n) = Measure.pi (fun _ : Fin n => Q n)`, with `Q_prob`, `DnC_meas` | = (N1) |
| 4 | A9′: "$\mathrm{Var}(x_{\mathcal C})$ is nonsingular" | `Px_eq`, `x_memLp`, `cov_nonsing : (covMat tr n).det ≠ 0` | = (N1) |
| 5 | A9′: residual $y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma_{\mathcal C}^2)$, independent of the whole $x_{\mathcal C}$, $\sigma^2_{\mathcal C}>0$ | `res_law`, `res_indep : IndepFun Prod.fst (candRes tr n) (Q n)`, `σ_pos` | = |
| 6 | $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$ is the best linear predictor (eq. `pseudo`) | carried by `tr`; that it is the unique minimiser is proved from rows 3–5 (`CandGaussianResidual.blp_unique`), not assumed | = |
| 7 | A10: $\lvert S_0^{\mathcal C}\rvert\le s_{\mathcal C}$ | `Sparsity tr sC` | = |
| 8 | "A4–A6 for the candidate problem" | (i), (ii): `SubGaussian tr L`, `NoNearCollinearity tr cψ`, `BoundedSNR tr κbar`; hypotheses of the theorem `1 ≤ L` (in (i): `∀ L, 1 ≤ L →`), `0 < cψ`, `0 < κbar` | = |

**(i) `cor_many_dist`**

| # | Signed clause | Lean | Strength |
|---|---|---|---|
| 9 | "there are fixed $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$" | `∃ C1, 0 < C1 ∧ ∀ L, 1 ≤ L → ∃ cH, 0 < cH ∧ ∃ M0, 1 ≤ M0 ∧ ∀ tr Q Ω Pstar DnC, …`: all three bound before the law | = |
| 10 | "$C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only" | `C1` bound before `L` | = |
| 11 | "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$" | `∀ M, M0 ≤ M → ∃ n0, ∀ n, n0 ≤ n →`; `n0` after the law and `M` | = |
| 12 | display (`cor2i`): $P^*[\Pi\{d_H(f,f_0)>\epsilon_n$ or $\lvert S\rvert>\lvert S_0^{\mathcal C}\rvert+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$ | `Pstar n {ω \| Exceptional (DnC n ω) ∨ n^(-(cH*M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨ (tr.S0 n).card + C1*M < S.card)} ≤ ENNReal.ofReal (n^(-(cH*M)))` | = (data sets without a defined posterior are failures, as signed) |
| 13 | centre is the actual $\lvert S_0^{\mathcal C}\rvert$; $s_{\mathcal C}$ only in constants | `(tr.S0 n).card`; `sC` only through `Sparsity` and the constants | = |

**(i) threshold: `cor_many_dist_window`**

| # | Signed clause | Lean | Strength |
|---|---|---|---|
| 14 | "$n_0(M)$ is that of Theorem 1 with the candidate problem's index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$" | `∃ N : ℝ → ℕ` bound before the law; the display holds at every `n ≥ N M` at which `SubGaussianAt tr L (Cq sC A * M + 1) n` and `NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n` hold. Same form as the verified `thm_th_dist_window`; its two side hypotheses `hL2`, `hvar` are not asked here: they are proved from A9′ | = (companion form of the sentence) |

**(ii) `cor_many_select`**

| # | Signed clause | Lean | Strength |
|---|---|---|---|
| 15 | "Suppose also $\lvert S_0^{\mathcal C}\rvert\ge1$"; "fix $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$" | `∀ n, 1 ≤ (tr.S0 n).card`; `hCβ : Csel sC A < Cβ` | = |
| 16 | candidate A7′(a) with floor $\varphi$ | `SmallSetFloor tr A φ`, `hφ0 : 0 < φ`, `hφ1 : φ ≤ 1` | = |
| 17 | $J^{\mathcal C}_n=\{j\in S_0^{\mathcal C}:\varphi b^{\mathcal C}_j\ge C_\beta t_{n,\mathcal C}\}$ | `Jsel tr φ Cβ n`, with `tNp n (tr.p n)` and `tr.beff n j` | = |
| 18 | $O_P$: "for every $\varepsilon>0$ there are $K_\varepsilon$, $n'_\varepsilon$ depending only on $\varepsilon$ and the constants" | item 1: `∀ ε, 0 < ε → ∃ Kε nε, ∀ tr Q Ω Pstar DnC, …`: both bound before the law | = |
| 19 | (a): $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n)$, hence $\max_{j\in J}(1-\mathrm{PIP}_j)=O_P(r_n)$, for $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$ | two bounds `≤ ENNReal.ofReal ε` on `{ω \| Exceptional ∨ Kε * rN n < 1 - postProb … (Jsel ⊆ S)}` and `{ω \| Exceptional ∨ ∃ j ∈ Jsel, Kε * rN n < 1 - pip … j}`, for `max (nWindow tr sC A L cψ) nε ≤ n`. A7′(b) is not assumed here | = |
| 20 | (a): "If $J^{\mathcal C}_n=\emptyset$, then $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1$ on every data set with a defined posterior" | item 2, for every `D` with `¬ Exceptional D` | = |
| 21 | (b): $n_\beta$ the index from which candidate A7′(b) holds; $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$ for $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ | `∀ nβ, (∀ n, nβ ≤ n → BetaMinAt tr φ Cβ n) → ∀ n, max nWindow (max nβ nε) ≤ n → Pstar n {ω \| Exceptional ∨ Kε * rN n < 1 - postModel … (tr.S0 n)} ≤ ofReal ε` | = |
| 22 | (b): $\max_{j\in\mathcal C}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$ on every data set with a defined posterior | item 3, for every `D` with `¬ Exceptional D` and every `j` | = |
| 23 | (b): "$C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$" | item 4: `∃ CE nE, ∀ tr Q Ω Pstar DnC, …` | = |
| 24 | $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$ for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ | three conjuncts on `lossExact` (loss 1 off the defined posteriors): `Integrable …`, `∫ … ≤ CE * rN n`, `OuterExpLE …`. All three are conclusions | = (HQ's `Integrable` line; it makes the Bochner bound non-vacuous) |
| 25 | $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ | `∀ hpm : Ω n → Finset _, (∀ ω, ¬Exceptional → IsHPM (DnC n ω) (hpm ω)) → Pstar n {ω \| Exceptional ∨ hpm ω ≠ tr.S0 n ∨ mpm … ≠ tr.S0 n} ≤ ofReal (2 * CE * rN n)`: every tie rule, even one that depends on `ω` | = or more |
| 26 | "$n_{C_q+1}$ is the index from which the candidate A4 and A5 hold on sets of at most $(C_q+1)\log n$ candidates" | `nWindow tr sC A L cψ` (`sInf` of those indices; the definition of the verified Theorem 2) | = |

Result of the reading: **no hypothesis of the three mains is stronger than, or additional to, the signed text**,
beyond HQ's `Integrable` conjunct, which is a conclusion. Each main is the verified `thm_th_dist`,
`thm_th_dist_window` or `thm_th_select` statement with `GaussianLinearModel tr P` replaced by
`CandGaussianResidual tr Q Ω Pstar DnC` and `P n {D | …}` by `Pstar n {ω | … (DnC n ω) …}`; I compared them binder by
binder. Quantifier order and constant dependencies match. My reading agrees with `Lean/CP1_cor2.md` (deviations
D-S1, D-S2, D-C1 … D-C4), which I read afterwards; I found no deviation that the map omits.

### 2.4 Not weakened through definitions

- **Hypotheses are jointly satisfiable.** `omitted_predictor_witness` (W-OV: full model with 3 Gaussian predictors,
  candidates $\{x_0,x_1\}$, $x_2$ left out, $\beta^{\mathcal C}=(3/2,0)$, $\sigma^2_{\mathcal C}=7/4$) proves A9′,
  A10 for every $s_{\mathcal C}\ge1$, $\lvert S_0^{\mathcal C}\rvert=1$, A3–A6 for every $A\ge1$, $L\ge1$,
  $c_\psi>0$, $\bar\kappa\ge9/7$, A7′(a) with $\varphi=1$, and A7′(b) from some $n_\beta$ for every $C_\beta$.
  `null_target_witness` does the same with $S_0^{\mathcal C}=\emptyset$ (part (i) only). Both on the three standard
  axioms. The witness sample space is the full data `Data n 3` with `DnC = candProjectData cor2Emb`, i.e. the
  intended reading of $D_n^{\mathcal C}$.
- **Checked by use, not only by reading.** My `VInst.lean` applies `cor_many_dist` and `cor_many_select` (item 4) to
  W-OV, with all hypotheses discharged from the witness, and obtains their conclusions for that law. It compiled
  (`VInst exit 0`):

  ```
  'VC.dist_at_OV' depends on axioms: [propext, Classical.choice, Quot.sound]
  'VC.select_at_OV' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
- **No degenerate model.** `CandGaussianResidual` forces `Pstar n` to be a probability measure (proved:
  `Pstar_prob`), and `Q n = tr.rowLaw n` (proved: `rowLaw_eq`), so the hypothesis is exactly "the candidate data are
  $n$ i.i.d. rows of a Gaussian linear model with parameters `tr`". The posterior, `Exceptional`, `dH`, `epsN`,
  `Jsel`, `nWindow`, `lossExact`, `OuterExpLE` are the definitions of the verified Theorems 1 and 2, unchanged (§4).
- **Bochner vacuity.** The integral bound in item 4 comes with `Integrable` as a conclusion and with the
  `OuterExpLE` form, so it cannot hold by the convention "integral of a non-integrable function is 0".

---

## 3. It follows the paper's proof: PASS

Paper: `A3_thm3.tex` l.569–751 (Lemma `A3:R`, `A3:sec-cor2i`, `A3:sec-T2`, `A3:sec-cor2ii`); l.615–618 send
part (i) to `A1_thm1.tex` `A1:sec:cor`, which I also read.

| Paper step | Lean | Same role |
|---|---|---|
| `A3:R`(o): target well defined, second moments | `memLp_candRes`, `memLp_y`, `res_mean_zero`, `res_orth`, `res_var_eq`, `toCandidateProjection`, `blp_unique`; `px_memLp`, `var_pos` | yes |
| `A3:R`(a)–(b): A1 for $(x',y)$, true law $f_0$ | `rowLaw_eq : Q n = tr.rowLaw n`, `candLaw_eq`, `toGaussianLinearModel` | yes |
| `A3:R`(c): A10 is A2, $2\le p'\le n^A$ is A3 | `Sparsity tr sC`, `Dimension tr A` passed through unchanged; `toSelAssumptions` | yes |
| `A3:R`(d): events are $\{D_n^{\mathcal C}\in\mathcal B\}$; transfer to the law $P'_n$ of the candidate data | `measure_preimage_le_iidLaw` (any `B`: outer probability at most $P'_n(B)$, the wording of `A1:sec:cor`), `outerExpLE_comp`, `integrable_lossExact`, `integral_lossExact_le_of_outerExpLE` | yes |
| `A3:R`(e): what follows from the full model, and the two negative examples | `full_to_cand_*` in `LemmaR.lean`; `cand_betaMin_not_implied`, `cand_sparsity_not_implied`. Not used by the mains, as in the paper | yes |
| `A3:sec-cor2i` / `A1:sec:cor`: apply Theorem 1 to $(x',y)$, nothing re-proved | `cor_many_dist_uncond`: `thm_th_dist sC A cψ κbar` at `P := tr.iidLaw`, then `pstar_setOf_le`; window form the same with `thm_th_dist_window` | yes |
| `A3:sec-cor2ii` Steps 1–2: hypotheses of Theorem 2 hold; posterior and events are those of the candidate data | `toSelAssumptions`; events written as preimages under `DnC n` | yes |
| Step 3 (a) and Step 4 (b), $O_P$ forms | item 1: `thm_th_select` item 1 at `P := tr.iidLaw`, three events transferred by `pstar_setOf_le` | yes |
| (a) empty $J$; (b) PIP inequality | items 2, 3: `thm_th_select` items 2, 3 passed through verbatim (`refine ⟨?_, h2, h3, ?_⟩`) | yes |
| "The transfer line for the expectation" | item 4: outer bound of `thm_th_select` item 4, transferred by `outerExpLE_comp` and `integral_lossExact_le_of_outerExpLE` | yes |
| "Cross-check of the second bound": $\{\mathcal L_n<\tfrac12\}\subseteq\{\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}\}$ and Markov | `hpm_mpm_of_outerExpLE`, with `TS.hpm_mpm_of_half` and `TS.outer_markov` | yes (N4) |

Machine evidence that Theorems 1 and 2 are black boxes (`VAxScan.lean`: theorems of earlier `SmcBvs` modules that
the Cor 2 code of each main reaches, transitively through `SmcBvs.Cor2.*` only):

```
VDEPS SmcBvs.cor_many_dist: theorems of earlier SmcBvs modules entered from Cor 2 code: #[SmcBvs.measurable_trueMean, SmcBvs.thm_th_dist]
VDEPS SmcBvs.cor_many_dist_window: theorems of earlier SmcBvs modules entered from Cor 2 code: #[SmcBvs.measurable_trueMean, SmcBvs.memLp_lin, SmcBvs.thm_th_dist_window, SmcBvs.CandidateProjection.px_memLp, SmcBvs.CandidateProjection.var_pos]
VDEPS SmcBvs.cor_many_select: theorems of earlier SmcBvs modules entered from Cor 2 code: #[SmcBvs.measurable_trueMean, SmcBvs.postProb_mem_Icc, SmcBvs.thm_th_select, SmcBvs.TS.hpm_mpm_of_half, SmcBvs.TS.one_le_of_not_exceptional, SmcBvs.TS.outer_markov, SmcBvs.TS.PD.lossExact_le_one, SmcBvs.TS.PD.meas_exceptional, SmcBvs.TS.PD.meas_postProb_model]
```

So the only substantial inputs are the three verified mains; the rest are measurability and elementary facts used
by the transfer ("every loss is a bounded Borel function of $D_n^{\mathcal C}$", (I-4) item 2). No internal lemma of
the proofs of Theorems 1 or 2 about contraction, the design or selection is re-entered, and no other route is taken.
`Proof.lean` is 290 lines, of which the three proofs are about 60.

---

## 4. The 14 earlier mains are untouched: PASS

- `git diff --name-status 9ae4b5eb d9f6abcb -- Lean/SmcBvs` (run locally and again inside the fresh clone, job 3165018):

  ```
  A	Lean/SmcBvs/Cor2/Counterexamples.lean
  A	Lean/SmcBvs/Cor2/LemmaR.lean
  A	Lean/SmcBvs/Cor2/NonVacuity.lean
  A	Lean/SmcBvs/Cor2/Proof.lean
  A	Lean/SmcBvs/Cor2/Statement.lean
  ```
  Files outside `Lean/SmcBvs/Cor2/`: 0. Five additions (3131 lines), no modification, no deletion.
- `9ae4b5eb` is an ancestor of `d9f6abcb`. `lakefile.toml`, `lean-toolchain`, `lake-manifest.json`: unchanged.
- Outside `Lean/SmcBvs/` the build inputs changed in two expected places only: `Lean/SmcBvs.lean` (+5 import lines
  for the Cor 2 modules) and `Lean/scripts/check.sh` (3 names added to `MAINS`).
- `git diff eb700e44 d9f6abcb` over `Lean/SmcBvs`, `Lean/SmcBvs.lean`, the three build files and `Lean/scripts`: empty.
  The Lean at `d9f6abcb` is that of `eb700e44`.
- All 14 earlier mains were rebuilt cold in my job and are on the three standard axioms (§1.3).

---

## 5. Issues

**Blocking: none.**

**Non-blocking** (none needs a change before merge):

- **N1. A9′ carries three regularity fields that the paper leaves implicit:** `Q_prob`, `DnC_meas` and `x_memLp`.
  "i.i.d. copies" and "the candidate data are a random element" give the first two; the paper's proof of `A3:R`(o)
  says of the third "finite second moments, which A9′ presupposes". They are in the HQ-signed structure. Given `law`,
  `DnC_meas` only upgrades a.e.-measurability to measurability.
- **N2. `Ω : ℕ → Type`** fixes the sample spaces in universe 0 (signed at CP1). No loss: the canonical space is the
  space of full data sets.
- **N3. The Lean $C_E$ of Cor 2 is `max CE 0`**, with `CE` that of Theorem 2 (whose statement does not give its
  sign; a nonnegative bound is needed for the Bochner clause). Still chosen before the law.
- **N4. The HPM/MPM bound is proved by the paper's "cross-check" (Markov on the transferred expectation)**, and the
  second conjunct of `thm_th_select` item 4 is not used. This is the paper's own argument for "every tie rule"
  (l.737–747) and is needed because the Lean tie rule may depend on `ω`. Same constant, same range of $n$.
- **N5. Counterexample 1 uses $\beta^*_2=-\rho+1/(n+1)$** (paper: $1/n$), so that it is defined at $n=0$, and
  `Dimension … 2`. Declared in the file header. Not part of the mains.
- **N6. `Dimension tr A` asks $2\le p\le n^A$ for $n\ge2$ only** (deviation D1 of Theorem 1, already verified). A
  weaker hypothesis.
- **N7. The Lean does not ask that `DnC` be a coordinate projection of a full data set**: any measurable map with
  the i.i.d. product law is allowed. More general than the signed setting, never less. The witnesses use the
  intended projection.
- **N8. My own helper script had one error** (`set_option pp.width`, an unknown option), so `extras 1` exited 1. All
  its `#print axioms`, `#check`, `#print` and binder outputs were produced and are the ones quoted above. No effect
  on `check.sh` or on any verdict.
- **N9. `Expr.equal` (which also compares binder names) returned `false`** for the three type comparisons, while
  alpha-equivalence, which is what the kernel uses, returned `true`. My reading, not tested further: the anonymous
  instance binder `[∀ n, MeasurableSpace (Ω n)]` gets a hygienic name that includes the module name, and the two
  copies are in different modules. The source text is byte-identical in any case (§2.1).
- **N10. 22 linter and deprecation warnings in `Cor2/`** (`if_pos`/`if_neg` deprecated, `<;>` style, unused simp
  argument). Cosmetic.
- **N11. The stated diff of item 4 is limited to `Lean/SmcBvs`;** the root file `Lean/SmcBvs.lean` and `check.sh`
  also changed, as they must (§4). Recorded so that nobody reads "only `Cor2/**`" as "nothing else in `Lean/`".

## 6. What I did not do

- No `leanchecker` (independent kernel replay) run: not asked, and `check.sh` plus the declaration scan cover the
  brief.
- I did not re-verify the proofs of the 14 earlier mains; I only confirmed that their sources are unchanged and that
  they rebuild on the same axioms.
- I did not read `Counterexamples.lean` line by line (1274 lines, not on the path of the mains); I checked its two
  final statements, its header and its axioms.
