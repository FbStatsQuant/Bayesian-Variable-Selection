# Theorem 3 (`thm:mis`), Lean formalisation: independent final verification (Fable 5.2)

- **Object under test:** branch `lean/thm3` @ `afd0e99a68414dc8cb01e7db137217872df29f6c` (Lean identical to `0dd784fb`;
  `git diff 0dd784fb afd0e99a` touches only `Lean/CP1_thm3.md` and `Lean/tasks/THM3/*.md`). Lean project `Lean/`,
  library `SmcBvs`, the 11 modules of `Lean/SmcBvs/ThmM/**`, main `SmcBvs.thm_mis`.
- **Verifier:** a fresh Claude Fable 5.2 session that did not write or touch this code, did not contact the authors
  and did not read their threads. Every judgement is from the files and from my own run. Effort high. No sub-agents.
- **Order of reading:** the signed statement (paper `04_main_results.tex` l.133–157, `03_assumptions.tex` A8,
  `Theory_work/Dept/t3/THM3.md` Part A §1.1–§1.2), the Lean statement and its definitions, then the proof
  (`A3_thm3.tex` l.1–513 against the Lean modules). `Lean/CP1_thm3.md` was opened only after my own clause-by-clause
  reading was complete.
- **Date:** 2026-12-09.

## Verdict

| # | Item | Verdict |
|---|---|---|
| 1 | It compiles, in final mode (fresh clone, cold build, NOTS) | **PASS** |
| 2 | No extra or hidden assumptions; header byte-identical to CP1 `3ca0a822` | **PASS** |
| 3 | It follows the paper's proof (`A3_thm3.tex` l.1–513, approved LIL route) | **PASS** |
| 4 | The 14 earlier mains are untouched | **PASS** |
| | **Overall** | **PASS** |

No blocking issue. Six non-blocking notes are in §6.

---

## 1. Item 1: it compiles, in final mode — PASS

**Run.** NOTS Slurm job **`3165198`** (`smclean-vthm3`, 16 cores, `--mem=64G`, node `bb4u13c1`), submitted through
`/scratch/fb31/smc_lean/nots_submit.sh` (one job, accepted at first try: `lean jobs 2+1 (max 4); lean cores 32+16
(max 64)`). `COMPLETED`, exit `0:0`, elapsed 19m39s, MaxRSS 22.1 GB.

- Job script: `/scratch/fb31/smc_lean/verify_thm3/vthm3_job.sh`; verifier Lean files:
  `/scratch/fb31/smc_lean/verify_thm3/extras/`.
- Main log: `/scratch/fb31/smc_lean/verify_thm3/logs/vthm3-3165198.out`. Others in the same directory:
  `vthm3-3165198-check_build.log` (lake build log), `-statements.out`, `-cp1stmt.out`, `-compare.out`, `-axscan.out`,
  `-leanchecker.out`, `-mathlib-nobuild.log`.

**Freshness.** `git clone https://github.com/FbStatsQuant/Bayesian-Variable-Selection` on the login node into
`verify_thm3/clone` (full clone: `shallow: false; partial filter: ''`), detached at `afd0e99a…`, 0 modified or untracked
files, no `Lean/.lake`. The clone, the `elan2` toolchain and the shared packages were copied to node-local
`/tmp/smclean-vthm3-3165198` (XFS) and removed by the `EXIT` trap (`staging dir removed: yes`).
`build dir before build: 0 entries`. No author's `.lake/build` was used.

**Mathlib not rebuilt.** `lake build Mathlib --no-build` passed before the build (`Mathlib up to date (no rebuild);
mode=staged`); Mathlib rev `065356127b1dc0016f66b7283ce0ce2c4055aa55` = the `lakefile.toml` pin, 0 tracked files
modified, 8555 oleans for 8536 `.lean` files. In the build log, 129 lines `Built SmcBvs.*` and 0 lines for any other
package. Toolchain: `Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b0…, Release)`. No
`lake exe cache get`, no `lake update`.

**`check.sh`, FINAL mode** (no `--allow-sorry`; `sha256 23caaf7c…`, the file of the commit), verbatim:

```
== 1. build
   Build completed successfully (9060 jobs).
== 2. source audit (comments stripped)
-- sorry
   total: 0
-- admit
   total: 0
-- native_decide
   total: 0
-- axiom keyword
   total: 0
== 3. axiom audit: #print axioms SmcBvs.thm_th_dist … SmcBvs.thm_mis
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
'SmcBvs.thm_mis' depends on axioms: [propext, Classical.choice, Quot.sound]
== result
CHECK PASSED (final mode)
check.sh exit 0          (real 5m5s)
```

| Requirement | Result |
|---|---|
| 0 errors | `errors: 0`; `Build completed successfully (9060 jobs)`; 129 `SmcBvs` oleans for 129 `.lean` files, all 11 `ThmM` oleans present |
| 0 `sorry` / `admit` / `native_decide` / `axiom` in the source | 0 / 0 / 0 / 0 (check.sh, comments stripped); `declaration uses 'sorry'` warnings: 0 |
| `#print axioms` of all 15 mains | all 15 = `[propext, Classical.choice, Quot.sound]` (lines above) |

**Verifier's own checks in the same job (beyond `check.sh`).**

- *Second axioms run* from my own file (`VFStmt.lean`): the same 15 lines.
- *Raw token scan of `SmcBvs/ThmM`, comments not stripped:* `sorry` 0, `admit` 0, `native_decide` 0, `sorryAx` 0,
  `axiom` 0, `unsafe` 0, `opaque` 0, `implemented_by` 0, `extern` 0, `macro`/`syntax`/`elab`/`notation` 0, `attribute` 0,
  `open Classical` 0, `decide` 0, `csimp`/`reduceBool`/`ofReduceBool`/`trustCompiler` 0, `local instance` 0. The words
  `instance` (4 lines), `variable` (9), `Fact` (2) occur in doc comments and prose only (checked line by line: no
  `instance`, `variable` or `[Fact …]` declaration in any `ThmM` file). One `set_option`:
  `linter.unusedSectionVars false` in `PostP.lean` (a linter switch; no logical effect).
- *Environment scan* (`VFAxScan.lean`): `SmcBvs` modules hold 5173 theorems, 1061 defs, 141 others; the `ThmM` modules
  hold 672 constants (564 theorems); **0 instances declared in `ThmM`**; 0 `axiom`, 0 `opaque`. One flagged constant in
  the whole library, `SmcBvs.Cor2G.FGS.hhMat._unsafe_rec`: the compiler-generated auxiliary of a structural recursion in
  Cor 2G, outside `ThmM`, already recorded in `COR2G_FABLE.md` §1; not referenced by any proof.
- *Independent kernel replay* (`leanchecker`, informational): all 11 `ThmM` modules, exit 0 each, 52 s.
- *Warnings:* 491 linter warnings in the build log, all in the earlier modules (Cor 2G, ThmS, Dist, Probability);
  **0 in `SmcBvs/ThmM`**.
- *Post-build integrity:* staged HEAD = `afd0e99a…`, 0 tracked files modified.
- `VFStmt.lean` exited 1 because of one line of my own (`set_option pp.width`, not an option of this Lean); every
  other command of the file ran and its output is used above and in §2. Not a finding about the code.

---

## 2. Item 2: no extra or hidden assumptions — PASS

### 2.1 The header is the signed one

- **Bytes.** `git show 3ca0a822:Lean/SmcBvs/ThmM/Statement.lean | sed -n '/^theorem thm_mis/,/:= by$/p'` and the same
  extraction from `Lean/SmcBvs/ThmM/Proof.lean` at `afd0e99a`: 26 lines, 1586 bytes each, `cmp` identical, sha256
  `f327c3b7948092c49ad7a0592cf7accceb54da6a27c53f871ea1b80cc9b11bca` for both. The doc comment above the theorem is
  identical too.
- **Rest of `Statement.lean`.** `git diff 3ca0a822 afd0e99a -- Lean/SmcBvs/ThmM/Statement.lean` removes the theorem
  stub (35 lines) and adds one comment line. Every definition the statement uses is unchanged since the signature.
- **Elaborated type.** In the job, the CP1 header (copied by script from `3ca0a822`) was elaborated against
  `SmcBvs.ThmM.Statement` and compared with the proved constant:
  `VFCOMPARE thm_mis: proved-type == CP1-type (alpha): true; … level params [u_1] vs [u_1]; proved constant is a
  theorem: true; type has sorry: false` → `VFCOMPARE EQUAL`.
- **One declaration.** `thm_mis` is declared once in the library (`ThmM/Proof.lean:34`).

### 2.2 Binders (from the compiled constant)

```
SmcBvs.thm_mis: explicit binder (k : ℕ)
SmcBvs.thm_mis: implicit binder (Ω : Type u_1)
SmcBvs.thm_mis: INST-IMPLICIT binder [MeasurableSpace Ω]
SmcBvs.thm_mis: explicit binder (Q : MeasureTheory.Measure ((Fin k → ℝ) × ℝ))
SmcBvs.thm_mis: explicit binder (P : MeasureTheory.Measure Ω)
SmcBvs.thm_mis: explicit binder (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
SmcBvs.thm_mis: explicit binder (hA8a : SmcBvs.FixedCandA8a k Q P Z)
SmcBvs.thm_mis: kind theorem; outer binders: explicit 5, implicit 1, inst-implicit 1; levels [u_1]
```

The only instance binder is `[MeasurableSpace Ω]`, which `Measure Ω` needs. The only hypothesis is `hA8a`; A8(b)
appears only as the premise `FixedCandA8b Q →` of the third conjunct. No `variable` block, no `[Fact …]`, no
`IsProbabilityMeasure` instance, no default argument in `ThmM/Statement.lean` or `ThmM/Proof.lean`. The earlier
files that the statement reuses (`Model/Data.lean`, `Posterior/Basic.lean`, `Prior/*.lean`) have `variable {n p : ℕ}`
only: implicit naturals, no hypothesis; they are unchanged since `9ae4b5eb`.

### 2.3 Clause by clause (my own reading)

| # | Signed clause | Lean | Verdict |
|---|---|---|---|
| 1 | A8: `𝒞` fixed, `2 ≤ |𝒞| < ∞` | `k : ℕ`, `𝒞 = Fin k`; `k_ge_two : 2 ≤ k` | exact |
| 2 | A8: one i.i.d. sequence of copies of `(x_𝒞, y)`, law fixed | `Z : ℕ → Ω → (Fin k → ℝ) × ℝ` on one `(Ω, P)`; `P_prob`, `Z_meas`, `Z_indep : iIndepFun Z P` (mutual independence), `Z_law : ∀ i, P.map (Z i) = Q` | exact; `Q_prob` is implied by the others (note N2) |
| 3 | `D_n^𝒞` = the first `n` pairs | `prefixData Z n ω = fun i : Fin n => Z i ω` | exact (rows numbered from 0) |
| 4 | A8(a): `E y² < ∞`, `E‖x_𝒞‖² < ∞` | `y_memLp`, `x_memLp` (`MemLp · 2 Q`, coordinatewise) | exact |
| 5 | A8(a): `Var(x_𝒞)` nonsingular | `cov_nonsing : (popCovX Q).det ≠ 0`; `popCovX` is the centred second-moment matrix | exact |
| 6 | A8(a): `σ_𝒞² > 0` | `sigma2_pos : 0 < popRiskInf Q`, `popRiskInf = ⨅ (a,b), E(y − a − xᵀb)²` | equivalent, not stronger (D-M1) |
| 7 | Target `(α_𝒞, β^𝒞, σ_𝒞², ε_𝒞, S₀^𝒞)` of eq. `pseudo` | `betaC = Var(x)⁻¹ Cov(x,y)`, `alphaC = E y − (E x)ᵀβ^𝒞`, `sigma2C = popRisk` at them, `epsC`, `S0C = {j | betaC j ≠ 0}` | the same objects (D-M2) |
| 8 | `f₀` **defined** as the log-score maximiser, "uniquely by A8(a)" | conjunct (0): `IsUniqueLogScoreMax Q (alphaC Q) (betaC Q) (sigma2C Q)` (positive variance, integrability, maximum, uniqueness, identification of the law) | a conclusion; stronger than the sentence (D-M7) |
| 9 | Almost surely, **one null set for all `ε`** | `∃ Ω0, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0, …` with `∀ ε, 0 < ε → …` **inside** | exact quantifier order (D-M5) |
| 10 | Setting: a.s. for all large `n` the data set has a defined posterior | `∀ᶠ n in atTop, ¬ Exceptional (prefixData Z n ω)` on the same event | an added conclusion (D-M8) |
| 11 | (i) `Π{d_H(f,f₀) > ε ∣ D_n^𝒞} → 0`, every fixed `ε > 0` | `Tendsto (fun n => postProb (prefixData Z n ω) (fun S θ v => ε < dH_mis Q (prefixData Z n ω) S θ v)) atTop (nhds 0)` | exact |
| 12 | (ii) `Π(S ⊇ S₀^𝒞 ∣ D_n^𝒞) → 1` | `Tendsto (fun n => postProb … (fun S _ _ => S0C Q ⊆ S)) atTop (nhds 1)` | exact |
| 13 | (i), (ii) under A8(a) alone | second conjunct uses `hA8a` only | exact |
| 14 | A8(b): `E(x_j² ε_𝒞²) < ∞`, every `j ∈ 𝒞` | `FixedCandA8b Q := ∀ j, Integrable (fun z => (z.1 j)² * (epsC Q z)²) Q` | exact (D-M3) |
| 15 | (iii) under A8(b): `Π(S₀^𝒞 ∣ D_n^𝒞) → 1` | `Tendsto (fun n => postModel (prefixData Z n ω) (S0C Q)) atTop (nhds 1)` | exact |
| 16 | (iii): `HPM = MPM = S₀^𝒞` for all large `n`, HPM under any tie rule | `∀ᶠ n, mpm D_n = S0C Q ∧ ∀ S, IsHPM D_n S ↔ S = S0C Q` | covers every tie rule; unique maximiser (D-M6) |
| 17 | Under (a) and (b): one event for the three conclusions and all `ε` | third conjunct: **one** `Ωstar` carrying clause 10, (i), (ii), (iii) and the MPM/HPM clause, `ε` inside | exact |
| 18 | `S₀^𝒞 = ∅` is covered | no hypothesis `S0C Q ≠ ∅` or `1 ≤ card` anywhere; the proof has no such case split left open | exact |
| 19 | `d_H(f, f₀)`: two Gaussian conditional laws over the same `P_{x_𝒞}` | `dH_mis = hellinger (Q.map Prod.fst) (fittedMean D S θ) (sigma2Orig D v) (x ↦ α_𝒞 + xᵀβ^𝒞) σ_𝒞²`; `hellinger = √(1 − ∫∫ √(φ₁φ₂) d(P_x ⊗ Leb))` | exact; `P_{x_𝒞}` is the true marginal |
| 20 | `Π(· ∣ D_n^𝒞)`: the posterior of Theorems 1–2 with `p := |𝒞|` | `postProb`, `postModel`, `mpm`, `IsHPM` of the verified baseline at `p := k` | inherited, unchanged |

**Nothing stronger or additional:** rows 1–6 and 14 are the whole hypothesis list, and each is the signed clause or
equivalent to it. **Nothing hidden:** §2.2. **Quantifier order:** rows 9 and 17.

### 2.4 Nothing is weakened through definitions

- **The posterior is not trivialised.** `postProb D E = (postNum D E / postNum D ⊤).toReal` returns 0 if the
  normaliser is 0 or ∞, which would make (i) empty. That cannot happen here: on the same `ω`, conclusion (ii) says
  `postProb(S ⊇ S₀^𝒞) → 1`, and the proof shows more (`lemma_F1_o`: for every regular data set
  `postModel D S = scoreW D S / Σ_{S'} scoreW D S'` with all `scoreW > 0`; `postProb_univ_eq_one`). So eventually the
  posterior is a genuine probability and (i), (ii), (iii) are statements about it.
- **`Exceptional`** is "fewer than two non-constant columns, or a constant response" (`Model/Data.lean:52`), the signed
  "no defined posterior". The statement asserts its negation eventually; it does not assume it.
- **`IsHPM D S := ∀ T, postModel D T ≤ postModel D S`** ranges over all subsets of `Fin k`; a set outside the model
  space has posterior 0, so the `↔` is the statement "the arg max is `{S₀^𝒞}`".
- **No Bochner default can help the hypotheses.** A8(b) is `Integrable`, not a bound on an integral. Under
  `y_memLp`, `x_memLp` every `popRisk Q a b` is a true expectation, the family is bounded below by 0, so `⨅` is the
  true infimum. The Lean proves the facts that make the definitional choices safe:
  `popRiskInf_eq_sigma2C` (`inf = σ_𝒞²`), `popRisk_eq_sigma2C_iff` and `popRisk_eq_popRiskInf_iff`
  (`(alphaC, betaC)` is the unique minimiser), all in `ThmM/PopM0.lean` under A8(a).
- **The model is not degenerate.** `Q` is any probability law on `ℝ^k × ℝ` with the stated moments; `Ω` is any type
  (`Type*`); nothing forces `k`, `Q` or `Z` into a special case.
- **The hypotheses are satisfiable.** I checked by hand the two witnesses of `CP1_thm3.md` §4 (`k = 2`,
  `x ∼ N(0, I₂)`, `P = Q^{⊗ℕ}` with coordinate maps): (1) `y = x₁ + e`, `e ∼ N(0,1)`: `Var(x) = I₂`, `σ_𝒞² = 1`,
  `E(x_j² ε²) = 1`, `S₀^𝒞` = the first candidate; (2) `y ∼ Bernoulli(1/2)` independent of `x`: `β^𝒞 = 0`, `α_𝒞 = 1/2`,
  `σ_𝒞² = 1/4`, `E(x_j² ε²) = 1/4`, `S₀^𝒞 = ∅`. Both satisfy A8(a) and A8(b); the second is misspecified and has an
  empty support. These witnesses are not machine-checked (note N1).

### 2.5 Judgement on D-M1 … D-M8 (`Lean/CP1_thm3.md` §1.1, read after §2.3)

| Deviation | What it does | Judgement |
|---|---|---|
| **D-M1** | `σ_𝒞² > 0` written `0 < popRiskInf Q` (infimum, not minimum) | **Accept.** Equivalent to the signed clause given the other fields of A8(a); the equality `popRiskInf Q = sigma2C Q` is proved in Lean (`popRiskInf_eq_sigma2C`). Not stronger; presupposes nothing. |
| **D-M2** | Target in closed form `β^𝒞 = Var(x)⁻¹Cov(x,y)`, `α_𝒞 = E y − (E x)ᵀβ^𝒞` | **Accept.** Lean proves these are the unique minimiser of the risk (`popRisk_eq_sigma2C_iff`) and conclusion (0) certifies them as the unique log-score maximiser. `Matrix.inv` is the true inverse because `det ≠ 0` is a hypothesis. |
| **D-M3** | A8(b) as `Integrable` | **Accept.** The integrand is measurable and nonnegative, so this is exactly `E(x_j²ε_𝒞²) < ∞`. Writing it as a bound on `∫` would have been vacuous; this form is the right one. |
| **D-M4** | Sampling clause: `iIndepFun` + `P.map (Z i) = Q` + measurability; rows from 0; `𝒞 = Fin k` | **Accept.** The standard reading of "one i.i.d. sequence from one fixed law". `Q_prob` is redundant, harmless. The paper relabels `𝒞 = {1,…,k}` in the same way (`A3` l.20). |
| **D-M5** | "a.s., one null set" as `∃ Ω0` measurable with `P Ω0 = 1`, `ε` inside | **Accept.** The literal reading, and the strongest one. |
| **D-M6** | HPM clause as `∀ S, IsHPM D_n S ↔ S = S₀^𝒞` | **Accept.** Says the set of maximisers is `{S₀^𝒞}`, hence `HPM = S₀^𝒞` for every tie rule; it is what (I-4)(2) gives. No weaker than the signed sentence. |
| **D-M7** | "`f₀` defined as the unique maximiser" becomes conclusion (0) | **Accept.** A proved conclusion, not a hypothesis. The `integrable` and `law_ident` fields close the two ways the sentence could be read loosely (Bochner default; parameters vs laws). Quantifying over `s² > 0` only is right. |
| **D-M8** | "defined posterior for all large `n`" becomes a conclusion | **Accept.** A proved conclusion on the same event; it is what makes the exceptional-data convention irrelevant, as the signed setting says. |

None of the eight weakens the signed text. D-M5 to D-M8 strengthen or make explicit; D-M1 to D-M4 are equivalent
encodings. I found no deviation that the list omits.

---

## 3. Item 3: it follows the paper's proof — PASS

Same skeleton, same lemmas, same roles. `Proof.lean` assembles exactly as `A3` l.68–74: `Ω₀` for (i), (ii);
`Ω⋆ = Ω₀ ∩ Ω₁` for (i), (ii), (iii).

| Paper (`A3_thm3.tex`) | Lean | Role |
|---|---|---|
| (I-1)–(I-4), inputs from Thm 2 (l.84–111) | `Posterior/ClosedForm`, `LinAlg/Spectral`, `ThmS/Summaries` (`TS.hpm_mpm_of_half`): verified baseline, unchanged | as in the paper |
| (I-5) strong law, Etemadi (l.112) | Mathlib `strong_law_ae_real`, in `slln_ae` (`LimitsF2`) | same |
| (I-6) Hartman–Wintner LIL (l.115) | `hartman_wintner_upper_eventually`, `hartman_wintner_upper_lil` (`LILCore`), proved in-house | same (§3.1) |
| Lemma `A3:P` (l.123–151) | `PostP`: `ig_moment_one`, `ig_moment_two`, `ig_variance`; conditional Gaussian law of `θ_S` (`theta_lintegral_le`, on the baseline's `slabG_mul_likG_eq` of `Dist/LemmaX/CondLaw.lean`); `BS`, `betaBar` | same |
| Lemma `A3:M0` (a)–(e) (l.155–197) | `PopM0`: `sigma2S_eq`, `popRisk_eq_sigma2C_iff`, `popGamma_posDef` (a); `integral_epsC_eq_zero`, `integral_x_mul_epsC_eq_zero`, `integral_epsC_sq_eq_sigma2C` (b); `lemma_M0_c`; `lemma_M0_d`; `lemma_M0_e` | same; (e) is conclusion (0) |
| Regular index; eq. `A3:rss` (l.52–62) | `ScoreF1`: `IsRegular`, `isRegular_not_exceptional`, `isRegular_Omega`, `rssRaw_eq_sy_sq_mul_rssStd` | same |
| Lemma `A3:F1` (o), (i), (ii), (iii) (l.205–236) | `lemma_F1_o`, `lemma_F1_i`, `lemma_F1_ii`, `lemma_F1_iii` | same statements |
| Lemma `A3:F2`, eq. `A3:lim`, (a), (b), (c); `Ω₀` (l.248–291) | `LimitsF2`: `Omega0` (finite intersection of strong-law events, made measurable), `measure_Omega0`, `lemma_F2_lim`, `lemma_F2_a`, `lemma_F2_b`, `lemma_F2_c` | same; `Ω₀` depends on `(Q, P, Z)` only |
| Proof of (ii), eq. `A3:ex` (l.297–320) | `PartII`: `postModel_le_exp`, `tendsto_postModel_zero_of_not_superset`, `thm_mis_partII` | same |
| Lemma `A3:H` (l.331–351) | `lemma_H` (`PostP`) | same statement |
| Proof of (i): eq. `A3:split`, Steps 1–4, eq. `A3:hellmean` (l.355–426) | `PartI`: `postProb_hellinger_le_split`; `ex_delta_sq_le` (Step 1); `tendsto_condMeanV`, `tendsto_condVarV` (Step 2); `tendsto_betaBar_S`, `tendsto_meanErr`, `tendsto_spread` (Step 3); `tendsto_hellMeanBound_zero`, `postProb_slice_hellinger_le`, `thm_mis_partI_of_partII` (Step 4) | same; `Ω₀` fixed before `ε` |
| Lemma `A3:L`, eq. `A3:lil`; `Ω₁` (l.435–457) | `LIL`: `Omega1` (`k+1` coordinates), `measure_Omega1`, `lemma_L` with the paper's constant `2(V+1) n log log n` and `N₁ ≥ 16` | same |
| Proof of (iii): eq. `A3:gain`, eq. `A3:odds`, Step 3 (l.459–506) | `PartIII`: `yraw_eq_Zmat_S0C_add_uVec`, `rssRaw_gain_le` (constant `4(V+1)/λ_min(Γ)`), `tendsto_postModel_zero_of_ssuperset`, `OmegaStar`, `thm_mis_partIII` | same |

Differences, all in constants or in the form of an inequality, none in the route: `tr Σ` in place of `λ_max(Σ)` and
`min_j Σ_jj/2` in place of `/4` (Part (i)); eq. `A3:cond` used as `‖b − β‖² ≤ 2‖b̄ − β‖² + 2‖b − b̄‖²`; the Markov bound
taken on the joint slice `Π(S, d_H > ε)` instead of the conditional one (smaller, so sufficient); the last
inequality of Step 1 of (iii) proved without `(𝕫_Sᵀ𝕫_S)⁻¹` (`colProj_quad_le_div`); `log log n` and `(k/2) log(n+1)`
absorbed by elementary inequalities (`mul_log_le_quarter`, `half_mul_log_succ_le`). `lemma_F2_c` and
`rssRaw_eq_schur` are proved in slightly more generality than the paper states.

### 3.1 The law of the iterated logarithm

**What is formalised** (`ThmM/LILCore.lean`, Mathlib only, 1076 lines):

```
theorem hartman_wintner_upper_eventually … (hP : IsProbabilityMeasure P) (W : ℕ → Ω → ℝ)
    (hmeas : ∀ i, Measurable (W i)) (hindep : iIndepFun W P) (hident : ∀ i, IdentDistrib (W i) (W 0) P P)
    (hmean : ∫ ω, W 0 ω ∂P = 0) (hL2 : MemLp (W 0) 2 P) :
    ∀ δ : ℝ, 0 < δ → ∀ᵐ ω ∂P, ∀ᶠ n in atTop,
      |∑ i ∈ range n, W i ω| ≤ (√(∫ ω, (W 0 ω)^2 ∂P) + δ) * √(2 * n * log (log n))
```

and its `limsup` form `hartman_wintner_upper_lil`. Hypotheses: i.i.d., mean zero, finite second moment, and nothing
else (no higher moment, no boundedness, no positive variance).

**Is it the statement part (iii) needs, in the same role?** Yes. The paper's (I-6) quotes the two-sided equality
`limsup ± S_n/√(2n log log n) = ς`; the proof of Lemma `A3:L` uses only the upper bound, coordinate by coordinate, in
the form "for all large `n`, `(Σ W_{ij})² ≤ (E W_{1j}² + 1/(k+1)) · 2n log log n`" (l.449–452). The Lean applies
`hartman_wintner_upper_eventually` to the same `k + 1` coordinate sequences `W_{i,o} = Z_{i,o} u_i` (raw, uncentred
`Z`, as the paper insists at l.456), with `δ = √(v + 1/(k+1)) − √v`, intersects the `k + 1` events into `Ω₁`, and
gets eq. `A3:lil` with the paper's constant. Mean zero comes from the normal equations (Lemma `A3:M0`(b)), the second
moment from A8(b): exactly as in the paper, and A8(b) is used nowhere else in the Lean (`FixedCandA8b` enters only
through `memLp_lilG` → `lilSet_ae` → `Omega1`).

**Route, against the HQ approval.** As approved: de Acosta's finite-variance truncation (`truncU`/`truncZ` at levels
`c_j = τ s_{j+1}`; `tail_weight_sum_le`: `Σ_j |X 1{|X| > c_j}|/b_j ≤ X²/τ`, so the weighted tail series has finite
expectation under `E X² < ∞` alone; `ae_summable_of_integral`), then a Kronecker-lemma step (`kronecker_nonneg`), an
exponential maximal inequality for the bounded centred part (`doob_exp_maximal`, `block_prob_le`), geometric blocks
and the first Borel–Cantelli lemma (`bounded_part_upper`), assembled in `lil_upper_normalized`. The zero-variance
case is handled separately in `hartman_wintner_upper_eventually` (then `W_i = 0` a.s. for all `i`), with no division
by `ς`. No tail-summability hypothesis of the form `Σ P(|W| > c√(n/log log n)) < ∞` appears anywhere: the earlier,
false plan is not in the code.

---

## 4. Item 4: the 14 earlier mains are untouched — PASS

`git diff 9ae4b5eb afd0e99a --name-status -- Lean/SmcBvs`:

```
A	Lean/SmcBvs/ThmM/LIL.lean        A	Lean/SmcBvs/ThmM/PartIII.lean    A	Lean/SmcBvs/ThmM/Proof.lean
A	Lean/SmcBvs/ThmM/LILCore.lean    A	Lean/SmcBvs/ThmM/PopM0.lean      A	Lean/SmcBvs/ThmM/ScoreF1.lean
A	Lean/SmcBvs/ThmM/LimitsF2.lean   A	Lean/SmcBvs/ThmM/PostP.lean      A	Lean/SmcBvs/ThmM/Statement.lean
A	Lean/SmcBvs/ThmM/PartI.lean      A	Lean/SmcBvs/ThmM/PartII.lean
```

11 files added, all under `Lean/SmcBvs/ThmM/`; **0** changes elsewhere under `Lean/SmcBvs` (`9ae4b5eb` is an ancestor
of `afd0e99a`). Outside `Lean/SmcBvs`, the build inputs differ only as expected: `Lean/SmcBvs.lean` gains the 11
`import SmcBvs.ThmM.*` lines; `Lean/scripts/check.sh` gains `"SmcBvs.thm_mis"` in `MAINS` and one comment line;
`lakefile.toml`, `lean-toolchain`, `lake-manifest.json` are unchanged. The 14 earlier mains were rebuilt from source
in job `3165198` and their axioms are the standard three (§1).

---

## 5. Evidence index

| What | Where |
|---|---|
| Slurm job | `3165198` (`smclean-vthm3`, `bb4u13c1`, `COMPLETED 0:0`, 19m39s) |
| Main log | `/scratch/fb31/smc_lean/verify_thm3/logs/vthm3-3165198.out` |
| Build log | `/scratch/fb31/smc_lean/verify_thm3/logs/vthm3-3165198-check_build.log` |
| Elaborated statement, definitions, binders, axioms | `…/vthm3-3165198-statements.out` |
| CP1 type equality | `…/vthm3-3165198-compare.out`, `…-cp1stmt.out` |
| Declaration scan | `…/vthm3-3165198-axscan.out` |
| Kernel replay | `…/vthm3-3165198-leanchecker.out` |
| Job script and verifier files | `/scratch/fb31/smc_lean/verify_thm3/vthm3_job.sh`, `/scratch/fb31/smc_lean/verify_thm3/extras/` |
| Fresh clone | `/scratch/fb31/smc_lean/verify_thm3/clone` @ `afd0e99a…` (pristine; the build ran on a `/tmp` copy) |
| Summary line of the job | `SUMMARY vthm3 afd0e99a… check=PASS extras=FAIL cp1stmt=0 compare=0 axscan=0 leanchecker=0` (`extras=FAIL` = the `pp.width` line of my own file, §1) |

## 6. Issues

**Blocking:** none.

**Non-blocking:**

- **N1. Non-vacuity is argued, not machine-checked.** `CP1_thm3.md` §4 gives two witnesses on paper; I re-derived
  both by hand and they are correct (§2.4). There is no Lean term of type `FixedCandA8a k Q P Z` in the library
  (Theorem 1 has `ThmD/NonVacuity.lean`). Optional follow-up; it does not affect the theorem.
- **N2. `FixedCandA8a.Q_prob` is redundant** (implied by `P_prob`, `Z_meas`, `Z_law`). Harmless; it is in the signed
  header's structure, so leave it.
- **N3. The Lean proves the upper half of the LIL only.** The paper's (I-6) quotes the two-sided equality, and the
  proof uses only the upper half, so the role is the same (§3.1). If the paper wants to say what was formalised, the
  accurate phrase is "the upper Hartman–Wintner bound".
- **N4. Constants differ from the paper in Part (i)** (`tr Σ` for `λ_max(Σ)`, `Σ_jj/2` for `Σ_jj/4`, a factor 2 in
  eq. `A3:cond`). Same roles, no effect on any conclusion (§3).
- **N5. `Omega0`, `Omega1`, `OmegaStar` take proof arguments they do not use** (`_hA8a`, `_hA8b`). Cosmetic.
- **N6. Outside the scope of Theorem 3:** 491 linter warnings in the earlier modules (0 in `ThmM`), and the
  compiler auxiliary `SmcBvs.Cor2G.FGS.hhMat._unsafe_rec`, already recorded in `COR2G_FABLE.md`.
