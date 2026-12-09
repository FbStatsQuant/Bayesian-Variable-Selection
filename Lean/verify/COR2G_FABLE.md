# Corollary 2G, Lean formalisation: independent final verification (Fable 5.2 → Neon)

- **Object under test:** branch `lean/cor2g` @ `b15a0370095c0245cb7432db1897044e4a9194ba`, Lean project `Lean/`, library
  `SmcBvs`, the 24 files of `Lean/SmcBvs/Cor2G/**`, and the 8 mains `SmcBvs.cor2g_part1_dist`, `cor2g_part1_select`,
  `cor2g_part2_dist_{fg0,fgh,fj}`, `cor2g_part2_select_{fg0,fgh,fj}`.
- **Verifier & model provenance:** started as a fresh Claude Fable 5.2 session (the owner's independent verifier,
  `Lean/tasks/COR2G/BRIEF.md` item 4) and continued on Gemini 4 Neon per HQ/owner order after the NOTS `/scratch`
  toolchain purge. Neither session wrote or touched this code, contacted the authors, or read their threads; every
  judgement is from the files and independent runs only.
  - **Done under Claude Fable 5.2:** item 2 (clause-by-clause statement reading, byte-identity check, local source scan;
    `Lean/CP1_cor2g.md` was opened only afterwards), item 3 (CP-B shortened-proof audit against `835eeb66` and the
    signed appendix tex), initial fresh clone and NOTS setup (`verify_fable/`), initial job `3163549` (interrupted by
    the `/scratch` toolchain purge), and the report draft.
  - **Done under Gemini 4 Neon:** post-restoration execution of item 1 (`check.sh` in final mode from the fresh clone)
    and all verifier extra Lean checks on NOTS against `$ELAN_HOME=/scratch/fb31/smc_lean/elan2` (jobs `3163849` and
    `3163878`), report finalisation, and branch push.
- **Date:** 2026-12-09.

## Verdict

| # | Item | Verdict |
|---|---|---|
| 1 | It compiles, in final mode | **PASS** |
| 2 | No extra or hidden assumptions | **PASS** |
| 3 | It follows the shortened proof (CP-B) | **PASS** |
| | **Overall** | **PASS** |

No blocking issues found.

---

## 1. It compiles, in final mode: PASS

### 1.1 How it was run

- NOTS Slurm job **3163878** (`smclean-vfable`, partition `commons`, 16 cores, 64 GB, `--time=08:00:00`), node
  `bb3u16c1`, submitted through `/scratch/fb31/smc_lean/nots_submit.sh`. One job at a time; nothing compiled on a login
  node. Slurm result: `COMPLETED`, exit `0:0`, elapsed `00:18:22`, `MaxRSS 30685724K` (~29.3 GB).
- **Fresh clone.** `git init` + `git fetch --depth 1 https://github.com/FbStatsQuant/Bayesian-Variable-Selection
  b15a0370095c0245cb7432db1897044e4a9194ba` into `/scratch/fb31/smc_lean/verify_fable/clone/`. The job checked
  `HEAD = b15a0370095c0245cb7432db1897044e4a9194ba`, 0 modified or untracked files, and that `Lean/.lake` did **not**
  exist (`build dir before build: 0 entries`). So no author `.lake/build` was reused: all 118 `SmcBvs` modules were
  compiled cold in this job.
- **Shared upstream Mathlib and toolchain (read-only, staged to node-local `/tmp`).** Sourced
  `/scratch/fb31/smc_lean/env.sh`, which sets `ELAN_HOME=/scratch/fb31/smc_lean/elan2`. Inside the job, the fresh
  clone, the shared toolchain from `$ELAN_HOME/toolchains/leanprover--lean4---v4.35.0-rc2` (`17931` entries), and the
  shared upstream packages from `/scratch/fb31/smc_lean/packages` (`146648` entries; Mathlib rev
  `065356127b1dc0016f66b7283ce0ce2c4055aa55`, 8555 `.olean`s, 0 modified tracked files) were all copied read-only to
  node-local `/tmp/smclean-vfable-3163878` (`11G` total, copied in `411 s`). `Lean/.lake/packages` symlinked to
  `/tmp/smclean-vfable-3163878/packages` and `PATH` prepended `/tmp/smclean-vfable-3163878/toolchain/bin`.
  `lake build Mathlib --no-build` passed first in `staged` mode, so no upstream package was rebuilt or written. No
  `lake exe cache get`, no `lake update`.
- **Node-local `/tmp` and cleanup.** `df -Th /tmp` reported `/dev/mapper/rhel-root` of type `xfs`, size `892G` (local
  disk, not `tmpfs`; `2%` used before staging, `4%` after). The entire `/tmp/smclean-vfable-3163878` staging directory
  was deleted on exit by an `EXIT` trap (`staging dir removed: yes`).
- **Toolchain:** `Lean (version 4.35.0-rc2, x86_64-unknown-linux-gnu, commit 11acb17ec6b07a8f9e9173e6845197929540936b, Release)`.
- **Prior attempts (recorded for completeness):**
  - Job `3163549` (under Fable, 48 GB, un-staged shared toolchain/packages): reached lake job 9004/9049 with 0 Lean
    errors after 2 h 48 m, then failed (`exit 127`) when `/scratch/fb31/smc_lean/elan/` lost its files to an external
    age-based purge.
  - Job `3163849` (under Neon, 48 GB, staged toolchain + packages from `elan2`): `check.sh` **passed** in `3m 52.7s`
    (all 118 modules, 0 errors, all 14 mains on the standard three axioms), then the optional all-24-modules-at-once
    `leanchecker` step hit `OUT_OF_MEMORY` (`MaxRSS 50329936K`, `exit 137`; staging dir still removed by `EXIT` trap).
    Job `3163878` reran cleanly with `--mem=64G`, per-module `leanchecker`, and fixed `Nat` type annotations in the
    verifier's own helper scripts.
- Command: `bash scripts/check.sh` with **no** `--allow-sorry` (final mode), `check.sh` as committed at `b15a0370`
  (sha256 `977af0c2…`; it differs from `origin/main` only by the 8 added mains, the `SMC_LEAN_CPUSET` line and
  `mkdir -p .lake`).

### 1.2 Result

- `lake build` (step 1): `Build completed successfully (9049 jobs).` — `118` `SmcBvs` `.olean`s built cold from `118` `.lean` files; `0` errors (`491` warnings, `1848` lines in `vfable-3163878-check_build.log`).
- Source audit, comments stripped (step 2): `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom keyword: 0`.
- Axiom audit (step 3): all 14 audited mains (the 8 Cor 2G mains and the 6 pre-existing mains) depend only on `[propext, Classical.choice, Quot.sound]`.
- Final verdict from `check.sh`: `CHECK PASSED (final mode)`, exit `0`, wall time `4m 29.0s` (`user 24m 40.7s`, `sys 3m 15.0s`).
- Post-build integrity: `staged HEAD: b15a0370095c0245cb7432db1897044e4a9194ba; tracked files modified after build: 0`.

### 1.3 `#print axioms`, verbatim

From `check.sh` step 3 in job 3163878 (`import SmcBvs` then `#print axioms` for the 14 mains):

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
```

### 1.4 Logs (all under `/scratch/fb31/smc_lean/verify_fable/logs/`)

| File | Content |
|---|---|
| `vfable-3163878.out` | main job log: clone checks, `check.sh` output, verifier extras, summary |
| `vfable-3163878-check_build.log` | the full `lake build` log written by `check.sh` |
| `vfable-3163878-mathlib-nobuild.log` | `lake build Mathlib --no-build` |
| `vfable-3163878-statements.out` | `#print axioms` and `#check @…` of the mains, binder census |
| `vfable-3163878-cp1stmt.out`, `-compare.out`, `-axscan.out` | verifier extras of §2.2, §2.5 and §1.5 |
| `vfable-3163878-leanchecker.out` | kernel replay of the Cor 2G modules (§1.5) |
| `vfable-3163878.slurm.out` | Slurm stdout/stderr |

The job script is `/scratch/fb31/smc_lean/verify_fable/vfable_job.sh`; the verifier's own Lean files are in
`/scratch/fb31/smc_lean/verify_fable/extras/`.

### 1.5 Checks beyond `check.sh`

`check.sh` audits keywords in the source and the axioms of the mains. I added three checks of my own in the same job.

1. **Environment declaration scan (`VFAxScan.lean`, exit `0`).** Scanned every constant in `env.constants` whose owning module has prefix `SmcBvs`:
   ```
   VFAXSCAN SmcBvs modules: theorems 4609, defs 965, other (inductive/ctor/rec/quot) 129; constants in SmcBvs.Cor2G.* modules: 3035
   VFAXSCAN flagged (axiom/opaque/non-safe) count: 1
   VFAXSCAN   NON-SAFE def SmcBvs.Cor2G.FGS.hhMat._unsafe_rec (SmcBvs.Cor2G.Part2.FGStepRep)
   ```
   There are **0** user `axiom`, `opaque`, `partial`, or `unsafe` declarations in the entire `SmcBvs` library. The single flagged internal symbol `hhMat._unsafe_rec` is Lean 4's compiler-generated VM auxiliary for the plain structural recursion `def hhMat (cols : ℕ → Fin n → ℝ) : ℕ → Matrix (Fin n) (Fin n) ℝ` (`Cor2G/Part2/FGStepRep.lean` l.202–204) and is never referenced by the kernel or any proof.
2. **Elaborated statement comparison & non-vacuity (`VFCp1Stmt.lean` exit `0`, `VFCompare.lean` exit `0`).** Confirmed all 8 proved theorems have the exact elaborated types of the CP1 statements (§2.2) and proved `VF.isThm1DistConst_inhabited` and `VF.part2_dist_fg0_paper_form` on the standard three axioms (§2.6).
3. **Independent kernel replay (`leanchecker`, exit `0` in `111 s`).** Replayed all 24 `SmcBvs.Cor2G.*` modules sequentially (`lake env leanchecker "$m"` for each module in `SmcBvs/Cor2G/**`); every module exited `0` (`vfable-3163878-leanchecker.out`).

*(Note on `vfable-3163878-statements.out`: the script logged `extras exit 1` solely because its line 2 had `set_option pp.width 150`, which is not a Lean 4.35 option (`Unknown option pp.width`). Every `#print axioms`, `#check @…`, and `#binders` command in the file executed and printed cleanly.)*

Source scan done locally on the checkout (all of `Lean/SmcBvs`, comments included): no occurrence of `sorryAx`,
`ofReduceBool`, `trustCompiler`, `implemented_by`, `extern`, `unsafe`, `opaque` (as a keyword), `skipKernelTC`,
`run_cmd`, `#eval`, `decide +native`, and no `notation`/`macro`/`syntax`/`elab` declaration. The words `sorry`,
`admit`, `axiom`, `native_decide` and `opaque` occur only inside module docstrings (15 lines, all of the form
"0 `sorry`").

---

## 2. No extra or hidden assumptions: PASS

### 2.1 The 8 headers are byte-identical to the signed CP1 file

Compared by script: for each theorem, the bytes from `theorem cor2g_…` to the end of the statement (just before
`:= by sorry` in `33887b1f:Lean/SmcBvs/Cor2G/Statement.lean`, just before `:=` in
`b15a0370:Lean/SmcBvs/Cor2G/Proof.lean`).

| Theorem | Bytes | sha256 (first 16 hex), CP1 = final | Docstring also identical |
|---|---|---|---|
| `cor2g_part1_dist` | 1149 | `06dc950dcce6f509` | yes |
| `cor2g_part1_select` | 2419 | `7d2de51e0e483760` | yes |
| `cor2g_part2_dist_fg0` | 1099 | `954529437c742163` | yes |
| `cor2g_part2_dist_fgh` | 990 | `a95a1e2d36d12fd4` | yes |
| `cor2g_part2_dist_fj` | 1004 | `dbc400cb5a0fa2ee` | yes |
| `cor2g_part2_select_fg0` | 2284 | `20495503815fd290` | yes |
| `cor2g_part2_select_fgh` | 2183 | `a7d3cd4c602eee4d` | yes |
| `cor2g_part2_select_fj` | 2197 | `fa4a8e39c274ffd0` | yes |

All 8 identical. Also:

- **The definitions are byte-identical.** `Statement.lean` at `b15a0370` starts with the first 14036 bytes of the CP1
  file (imports, docstring, `open` lines and every definition, lines 1–223) unchanged; the only difference is that the
  8 `sorry` theorems are replaced by a 4-line comment pointing to `Proof.lean`.
- **The same context.** `Proof.lean` has the same `noncomputable section`, `open scoped BigOperators ENNReal Matrix`,
  `open MeasureTheory ProbabilityTheory Finset` and `namespace SmcBvs` lines as the CP1 file.
- **Nothing else moved.** `git diff 33887b1f b15a0370 -- Lean/SmcBvs` touches only files under `Cor2G/`. Against
  `origin/main` (`926c80ae`) the library outside `Cor2G/` differs only by the two import lines added to
  `Lean/SmcBvs.lean`. So `TruthSeq`, `Data`, `Exceptional`, `postProb`, `dH`, `epsN`, the A2–A7′ structures, `Csel`,
  `nWindow`, `rN`, `Jsel`, `pip`, `mpm`, `IsHPM` are the definitions already signed for Theorems 1 and 2.

### 2.2 The elaborated statements are identical too

Byte identity of the text does not exclude a change of meaning through the import context (a new instance or
notation in scope in `Proof.lean`). So in job 3163878 I elaborated the 8 CP1 statements, copied verbatim from
`33887b1f`, in the CP1 import context (a file importing only `SmcBvs.Cor2G.Statement`), and compared their types with
the types of the proved theorems as Lean expressions:

```
VFCOMPARE cor2g_part1_dist: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: true; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part1_select: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: false; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part2_dist_fg0: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: true; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part2_dist_fgh: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: true; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part2_dist_fj: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: true; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part2_select_fg0: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: false; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part2_select_fgh: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: false; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE cor2g_part2_select_fj: proved-type == CP1-type (alpha): true; structurally equal incl. binder names/info: false; level params [] vs []; proved constant is a theorem: true; type has sorry: false
VFCOMPARE ALL 8 EQUAL
```

All 8 proved theorems are kernel-equal (`Expr.eqv`, alpha-equivalent) to the CP1 statements elaborated in the minimal CP1 import context, with identical universe level parameters `[]`, all declared as `theorem`, and `type.hasSorry = false`. The `Expr.equal` (`structurally equal incl. binder names/info`) check is `true` on all 4 `dist` theorems and `false` on the 4 `select` theorems solely because the `select` statements contain anonymous lambda binders (`fun S _ _ => …` inside `postProb` / `postProbCap`), whose Lean-generated hygienic binder names carry the elaborating module's macro scope (`VFCp1Stmt` vs `Proof`).

### 2.3 Clause by clause

Signed text: `Theory_work/Dept/b1/COR2G.md` §A–§B on `origin/main` (line numbers below are of that file), the
manuscript statement `Manuscript/jrssb_draft/sections/04_main_results.tex` l.257–319, and `Theory_work/LEDGER.md`
Note 7. "Stronger" means the Lean statement implies the signed one.

**Setting and assumptions**

| Signed clause | Lean | Verdict |
|---|---|---|
| `𝒞 = 𝒞_n` fixed before the data, `2 ≤ p = \|𝒞\| ≤ n^A`, fixed `A ≥ 1` (l.37; A3, L-03) | `tr.p n`; `Dimension tr A` (for `n ≥ 2`, as signed for Thm 1); `hA : 1 ≤ A` | match |
| Target: best linear predictor `(α_𝒞, β^𝒞)`, `S₀^𝒞`, `σ²_𝒞`, `f₀ = P_{x_𝒞}(dx) φ(y; α_𝒞 + xᵀβ^𝒞, σ²_𝒞)` (l.37–40) | `tr.α n`, `tr.β n`, `tr.S0 n`, `tr.σ n`, `tr.Px n`; `dH tr n D S θ v` is `d_H` to `P_x ⊗ N(trueMean, σ²)` | match |
| `Π(· ∣ D_n^𝒞)`, cap `min{p, ⌊n/2⌋}`; data sets with fewer than two retained columns or a constant response are failures (l.41–43) | `postProb D`, `Omega D` with `capK n (pret D) = min(p_ret, n/2)`; every probability is of `{D \| Exceptional D ∨ …}` | match |
| `ε_n = √(M log n/n)`, `r_n = √(log n/n)`, `b_j^𝒞 = \|β_j\| sd(x_j)/σ_𝒞` (l.43–44) | `epsN M n`, `rN n`, `tr.beff n j` | match |
| Fix `c_w > 0`; `m̄_n` a deterministic integer with `s_𝒞 ≤ m̄_n ≤ c_w log n` for `n` with `s_𝒞 ≤ c_w log n` (l.46–47) | `∀ cw, 0 < cw → ∀ mbar : ℕ → ℕ, (∀ n, sC ≤ cw * log n → sC ≤ mbar n ∧ mbar n ≤ cw * log n) → …` | match |
| `Π^w := Π(· ∣ \|S\| ≤ m̄_n, D_n^𝒞)`, `PIP^w`, `HPM^w`, `MPM^w` (l.47–48) | `postProbCap D m E = (postNum D (card ≤ m ∧ E) / postNum D (card ≤ m)).toReal`; `postModelCap`, `pipCap`, `mpmCap`, `IsHPMCap` | match (see §2.5) |
| `ϑ`, `r_{n,ϰ} = p^{ϰ-1}√((log n)^ϰ/n)`, `j₀^ϰ = ⌈(2A+1)s₀/(1-2A(ϰ-1))⌉ + 1` (l.49–52) | `thetaKappa`, `rNKappa n p ϰ`, `j0kappa A ϰ k` | match |
| A9″ (L-28): i.i.d. pairs, `Ey² < ∞`, `E‖x_𝒞‖² < ∞`, `Var(x_𝒞)` nonsingular, `σ²_𝒞 > 0` | `CandidateProjection tr Q P`: `Q_prob`, `law : P n = Measure.pi (fun _ => Q n)`, `Px_eq`, `y_memLp`, `x_memLp`, `cov_nonsing`, `σ_pos`, and the normal equations `res_mean_zero`, `res_orth`, `res_var_eq` | match. The normal equations are the definition of the target (the best linear predictor and its residual variance), not an added condition |
| A10 (L-10): `\|S₀^𝒞\| ≤ s_𝒞` | `Sparsity tr sC` | match |
| A4–A6 for the candidate problem (L-04–L-06) | `SubGaussian tr L` (`hL : 1 ≤ L`), `NoNearCollinearity tr cψ` (`0 < cψ`), `BoundedSNR tr κbar` (`0 < κbar`); the structures signed for Thm 1, read on the candidate `tr` | match |
| (R1) (L-29): fixed `K ≥ 1`, `E exp(t ε_𝒞/σ_𝒞) ≤ exp(K²t²/2)` for every `t` | `hK : 1 ≤ K`; `SubGaussianResidual tr Q K` (`∫⁻` on the left) | match. `∫⁻` cannot make the bound hold by non-integrability |
| (R2) (L-30): fixed `1 ≤ ϰ < 1 + 1/(2A)`; for every `c > 0` there is `n_c` with `E[(wᵀζ)²ε²] ≤ ϰσ²Var(wᵀζ)` for `n ≥ n_c` and `w` on at most `c log n` candidates | `hvk1`, `hvk2`; `BoundedScoreVar tr Q ϰ` with the same `∀ c > 0, ∃ nc, ∀ n ≥ nc, ∀ w, #supp ≤ c log n → …` (`∫⁻` on the left) | match |
| A7′^ϰ(a) (L-31): A7′(a) with `j₀` replaced by `j₀^ϰ` | `SmallSetFloorKappa tr A ϰ φ`, `0 < φ ≤ 1`; a copy of the signed `SmallSetFloor` with `j0kappa` | match |
| A7′(a), A7′(b), `J_n` (L-07) | `SmallSetFloor tr A φ`, `BetaMinAt tr φ Cβ n` from `nβ` on, `Jsel tr φ Cβ n` (Thm 2's) | match |
| (FG-0) (L-32) | `FamilyFG0 tr Q πm1 π0 π1 C0`: for `n ≥ 2`, a candidate `j₀` with values `-1, 0, 1` and probabilities `(πm1, π0, π1)` (positive, sum 1); given `W`, `(X_G, y) = (b₀ + b₁W, m(W)) + L z` with `z` standard Gaussian and `det L ≠ 0` (covariance `LLᵀ`, positive definite, common to the cells); `m a - m b ≤ C₀ τ` with `τ² = 1/((LLᵀ)⁻¹)_{j₀j₀}`, the conditional variance of `y` given `(W, X_G)` | match. Every positive-definite covariance is `LLᵀ` with `det L ≠ 0`, so no law of the family is lost. Asked only for `n ≥ 2`: weaker hypothesis |
| (FG-H) (L-43, Note 5) | `FamilyFGH tr Q kH C0`: `x = m_n + L_n z`, `det L_n ≠ 0`; `H ∼ μH` on `Fin kH`, independent; `y = c(H) + d·x + τ e`, `τ > 0`; `c l₁ - c l₂ ≤ C₀τ` over levels of positive probability | match (levels of positive probability as in Note 5; `μH, c, d, τ, m_n, L_n` may change with `n`, `kH` and `C₀` do not) |
| (FJ) (L-33) | `FamilyFJ tr Q μU`: `x = m_n + L_n z`, `det L_n ≠ 0`; `y = α + xᵀβ + σU`, `U ∼ μU` independent of `x`, `μU` free of `n`; `IsFJResidualLaw μU`: probability, mean 0, `∫u² = 1`, bounded density, bounded support, `det Cov(U, U²) ≠ 0` | match |

**Part I**

| Signed clause | Lean (`Proof.lean`) | Verdict |
|---|---|---|
| (i) "There are fixed `c_H > 0`, `M₀`, depending only on `(s_𝒞, A, L, c_ψ, κ̄, K, ϰ)` and not on `c_w`" (l.63–64) | l.29: after the parameters `sC A L cψ κbar K varkappa`: `∃ cH, 0 < cH ∧ ∃ M0, 1 ≤ M0 ∧ ∀ cw, … ∀ mbar, … ∀ tr Q P, …` | match. `cH`, `M0` are bound **before** `cw`, `mbar` and the law: independent of `c_w`, as signed |
| "for every fixed `M ≥ M₀` and all `n ≥ n₀(M)`, `P*[Π^w{d_H > ε_n ∣ D} > n^{-c_HM}] ≤ n^{-c_HM}`. The threshold `n₀(M)` depends on `c_w`" (l.64–65) | `∀ M, M0 ≤ M → ∃ n0, ∀ n ≥ n0, P n {D \| Exceptional D ∨ n^(-(cH*M)) < postProbCap D (mbar n) (εN < dH)} ≤ ofReal (n^(-(cH*M)))` | match. `n0` is bound after `cw`, `mbar`, the law and `M` |
| (ii) "Suppose `\|S₀^𝒞\| ≥ 1` and A7′^ϰ(a)" (l.66) | `(∀ n, 1 ≤ (tr.S0 n).card)`, `SmallSetFloorKappa tr A ϰ φ` | match |
| "a constant `C_sel(s_𝒞, A, ϰ)`, not depending on `c_w`, such that for every fixed `C_β > C_sel`" (l.67–68) | l.60: parameters `sC A varkappa` only; `∃ CselKappa, 0 < CselKappa ∧ ∀ L cψ κbar K φ Cβ, … CselKappa < Cβ → …` | match. `CselKappa` is bound before `L, c_ψ, κ̄, K, φ, c_w` and the law |
| (a) `Π^w(S ⊇ J_n ∣ D) = 1 - O_P(r_{n,ϰ})` (l.68–70) | `∀ ε > 0, ∃ Kε, ∀ cw … mbar … tr Q P, … ∃ nε, ∀ n ≥ nε, P n {Exceptional ∨ Kε * rNKappa n p ϰ < 1 - postProbCap D (mbar n) (Jsel ⊆ S)} ≤ ofReal ε` | stronger (`Kε` is uniform in `c_w` and the law; `O_P` needs it only per law) |
| (b) under A7′(b): `1 - Π^w(S₀ ∣ D) = O_P(r_{n,ϰ})`; `P*(HPM^w = MPM^w = S₀) → 1` (l.70–72) | `∀ nβ, (∀ n ≥ nβ, BetaMinAt tr φ Cβ n) → ∃ nε, ∀ n ≥ nε, [P{Exc ∨ Kε r < 1 - postModelCap} ≤ ε] ∧ [∀ hpm tie rule, P{Exc ∨ hpm ≠ S₀ ∨ mpmCap ≠ S₀} ≤ ε]` | match (the limit, for every tie rule; no rate) |
| (b) `max_j \|PIP^w_j - 1{j ∈ S₀}\| ≤ 1 - Π^w(S₀ ∣ D)` (l.71) | second conjunct: for every `tr n m`, every non-exceptional `D` and every `j` | stronger (no A7′(b) needed, every `m`) |
| "The onsets of (ii) depend on `c_w`" (l.72) | `nε` is bound after `cw`, `mbar`, the law (and `nβ`) | match |

**Part II**

| Signed clause | Lean (`Proof.lean`) | Verdict |
|---|---|---|
| "Let `M₀`, `c_H^ref` be the constants of Thm D for `(s_𝒞, A, L, c_ψ, κ̄)`" (l.77) | `∀ sC A L cψ κbar cHref M0, … IsThm1DistConst sC A L cψ κbar cHref M0 → …`; `IsThm1DistConst` = `0 < cHref ∧ 1 ≤ M0 ∧` the conclusion of `thm_th_dist_density` word for word | stronger: it holds for **every** pair that satisfies Theorem 1's conclusion, hence for Theorem 1's own pair. No numeral appears. See §2.6 |
| (i) "There is `γ ∈ (0,1]`, depending only on the three cell probabilities and `C₀` in (FG-0), on `C₀` in (FG-H), or on the law of `U` in (FJ)" (l.78–79) | l.107 `(πm1 π0 π1 C0) : ∃ γ, 0 < γ ∧ γ ≤ 1 ∧ ∀ sC A L …`; l.132 `(C0) : ∃ γ … ∀ kH sC A L …`; l.156 `(μU) (hμU) : ∃ γ … ∀ sC A L …` | match. In each theorem `γ` is bound right after the named parameters and before everything else (for (FG-H) also before the number of levels `kH`) |
| "for every fixed `η < γ`, every fixed `M ≥ M₀` and all large `n`, `P*[Π{d_H > ε_n ∣ D} > n^{-c_HM}] ≤ n^{-c_HM}`, `c_H = η c_H^ref`" (l.80–82) | `∀ η, η < γ → ∀ M, M0 ≤ M → ∃ n0, ∀ n ≥ n0, P n {Exc ∨ n^(-(η*cHref*M)) < postProb D (εN < dH)} ≤ ofReal (n^(-(η*cHref*M)))` | match (the method's own `postProb`) |
| (ii) "Suppose `\|S₀^𝒞\| ≥ 1` and A7′(a), and fix `C_β > C_sel(s_𝒞, A)`" (l.83–84) | `(∀ n, 1 ≤ (tr.S0 n).card)`, `SmallSetFloor tr A φ`, `hCβ : Csel sC A < Cβ` with Theorem 2's `Csel` | match |
| "the conclusions of Thm S(a) hold with `S₀^𝒞`, `b_j^𝒞`" (l.84) | items 1 (first half) and 2 of `thm_th_select`, same text: `Π(S ⊇ J_n) = 1 - O_P(r_n)`, `max_{j∈J_n}(1 - PIP_j) = O_P(r_n)`, and `J_n = ∅ ⇒ Π(S ⊇ J_n) = 1` | match |
| "under the candidate A7′(b), those of Thm S(b): `1 - Π(S₀ ∣ D) = O_P(r_n)`, the PIP bound, and `P*(HPM = MPM = S₀) → 1`" (l.85–86) | item 1 (second half) and item 3 of `thm_th_select`, plus the `hpm`/`mpm` event with bound `ε` | match. Theorem 2's item 4 (expectation bound, rate `2C_E r_n`) is **absent**, as Note 7 requires |
| Part II is claimed only for the three families (l.87–88) | three separate theorems per sub-part, each with exactly one of `FamilyFG0`, `FamilyFGH`, `FamilyFJ` | match |

Hypotheses on constants that the signed text does not spell out, all implied by it: `0 ≤ C0` (implied by (FG-0) and
(FG-H)), `πm1 + π0 + π1 = 1` and positivity (the three cell probabilities), `0 < φ ≤ 1` (A7′(a)), `0 < cψ`,
`0 < κbar`, `1 ≤ L`, `1 ≤ K`, `1 ≤ A`.

### 2.4 Nothing hidden

- **Binders.** Inspected programmatically via `#binders` in job `3163878` (`vfable-3163878-statements.out`): every outer binder of all 8 Cor 2G mains is explicit (`implicit 0`, `inst-implicit 0`, `levels []`):
  - `SmcBvs.cor2g_part1_dist`: `kind theorem; outer binders: explicit 14, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part1_select`: `kind theorem; outer binders: explicit 6, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part2_dist_fg0`: `kind theorem; outer binders: explicit 9, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part2_dist_fgh`: `kind theorem; outer binders: explicit 2, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part2_dist_fj`: `kind theorem; outer binders: explicit 2, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part2_select_fg0`: `kind theorem; outer binders: explicit 23, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part2_select_fgh`: `kind theorem; outer binders: explicit 16, implicit 0, inst-implicit 0; levels []`
  - `SmcBvs.cor2g_part2_select_fj`: `kind theorem; outer binders: explicit 16, implicit 0, inst-implicit 0; levels []`
- **No `variable`, no `universe`, no `section` variables** in `Statement.lean` or `Proof.lean` (the only structural
  lines are `noncomputable section`, the two `open` lines, `namespace SmcBvs`, `end SmcBvs`).
- **No `[Fact …]`, no `optParam`/`autoParam`/default argument, no `local notation`, no `notation`/`macro`** anywhere in
  `Cor2G/`. `set_option` is used only for `maxHeartbeats` and two linters.
- **Instances.** `Cor2G/` declares three: `tvLaw_isProb`, `fjKernel_isMarkov` (both about internal objects of the
  (FJ) proof) and `attribute [instance] FGStepRep.mΩ` (the measurable space carried by an internal proof record).
  None concerns a type that occurs in a statement, and §2.2 shows the statements elaborate to the same expressions
  with and without them in scope. The pre-existing `attribute [instance] TruthSeq.Px_prob` makes the field "`P_x` is
  a probability measure" of `TruthSeq` available; it is part of the signed Theorem 1 setting.

### 2.5 Nothing weakened through definitions

- **`Π^w` is a genuine conditional probability.** `postProbCap` is a ratio of `ℝ≥0∞` numbers passed through
  `.toReal`, which would read `0` if the denominator were `0` or `∞`, and a posterior that reads `0` would make
  Part I(i) trivial. It is not: `postNum_cap_pos_lt_top` (`CapPosterior.lean` l.126) proves the denominator is in
  `(0, ∞)` for every data set with `n ≥ 1` (the empty model is in `Ω`), `postProbCap_true_eq_one` gives total mass 1,
  `postProbCap_eq_div` gives `Π^w(E) = Π(\|S\| ≤ m, E)/Π(\|S\| ≤ m)`, and `postProbCap_eq_postProb_of_capK_le` gives
  `Π^w = Π` when `m ≥ min(p_ret, ⌊n/2⌋)` (Remark 2 of the signed text). In the selection clauses a degenerate value
  could only hurt (`1 - 0 > K_ε r`).
- **Failures are counted.** Every probability is of a set of the form `{D | Exceptional D ∨ …}`, and `P n` of an
  arbitrary set is the outer measure, so no measurability shortcut is taken.
- **No integrability shortcut.** (R1) and (R2) bound lower Lebesgue integrals `∫⁻`. The Bochner integrals in
  `CandidateProjection` come with `MemLp … 2` for `y` and every `x_j`, so they are integrals of integrable functions.
  `IsFJResidualLaw` has bounded support, so its three integrals are of bounded functions.
- **The hypothesis of Part II(i) is not vacuous.** `IsThm1DistConst s A L cψ κ̄ cHref M0` is inhabited for every
  admissible `(s, A, L, cψ, κ̄)` by Theorem 1. I proved this in job 3163878 independently of the authors' lemma
  `exists_isThm1DistConst` (output in §2.6).
- **The hypothesis sets are satisfiable** (by inspection; there is no Lean witness, see issue N3). Part I: any
  Gaussian linear model with standard Gaussian design, `Q n = tr.rowLaw n`, satisfies A9″, A10, A3–A6, (R1) with
  `K = 1` and (R2) with `ϰ = 1`. Part II: `x ∼ N(0, I₂)`, `y = x₁ + U` with `U` uniform on `[-√3, √3]` satisfies
  `FamilyFJ`, `IsFJResidualLaw` and the candidate assumptions; (FG-0) and (FG-H) are parametrised families of
  explicit laws. The model is not degenerate: `Dimension` forces `p ≥ 2`, and the selection clauses assume
  `\|S₀\| ≥ 1`.

### 2.6 Constants, dependencies and quantifier order

| Constant | Signed dependence | Lean binding position | Verdict |
|---|---|---|---|
| `c_H`, `M₀` of I(i) | `(s_𝒞, A, L, c_ψ, κ̄, K, ϰ)`, **not** `c_w` | after exactly these 7 parameters; before `cw`, `mbar`, `tr Q P`, `M` | match |
| `n₀(M)` of I(i) | may depend on `c_w` | after `cw`, `mbar`, `tr Q P`, `M` | match |
| `C_sel(s_𝒞, A, ϰ)` of I(ii) | `(s_𝒞, A, ϰ)`, not `c_w`, not sharp | after `sC A varkappa` only | match |
| onsets of I(ii) | depend on `c_w` | after `cw`, `mbar`, `tr Q P` (and `nβ` in (b)) | match |
| `γ` (the paper's `χ`) of II(i) | cell probabilities and `C₀` / `C₀` / law of `U` | first existential of each theorem | match |
| `c_H^ref`, `M₀` of II(i) | "the constants of Thm D" | universally quantified under `IsThm1DistConst`; no numeral | stronger |
| `c_H = η c_H^ref` | as displayed | exponent `-(η * cHref * M)` | match |
| `C_sel(s_𝒞, A)` of II(ii) | Theorem 2's constant | `Csel sC A` (Theorem 2's definition) | match |

**Part II(i) under one existential with Theorem 1's conclusion.** The C2G orchestrator asked for this form
(`LEAN_HANDOFF.md` §8, answer 4). The signed Lean form quantifies over all valid pairs instead; it implies the
one-existential form. I checked this in Lean in job 3163878 (`extras/VFCompare.lean`), for (FG-0):

```lean
theorem VF.part2_dist_fg0_paper_form (πm1 π0 π1 C0 : ℝ) … :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧ ∀ (sC : ℕ) (A L cψ κbar : ℝ), 1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
      ∃ cHref M0 : ℝ, IsThm1DistConst sC A L cψ κbar cHref M0 ∧
        ∀ tr Q P, CandidateProjection tr Q P → … → FamilyFG0 tr Q πm1 π0 π1 C0 →
          ∀ η, η < γ → ∀ M, M0 ≤ M → ∃ n0, ∀ n ≥ n0, P n {D | Exceptional D ∨ n^(-(η*cHref*M)) < postProb D …} ≤ …
```

Verbatim `#print axioms` output from job `3163878` (`vfable-3163878-compare.out`, exit `0`):

```
'VF.isThm1DistConst_inhabited' depends on axioms: [propext, Classical.choice, Quot.sound]
'VF.part2_dist_fg0_paper_form' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The same two-line derivation applies to (FG-H) and (FJ).

### 2.7 The stated non-claims (ledger Note 7) are not claimed

Token census of the 8 statements (comments stripped):

| Non-claim | Check | Result |
|---|---|---|
| No model-size clause in (i), either part | no `card` and no size event in the 4 density statements | not claimed |
| No expectation bound `E*{1 - Π(S₀)} ≤ C_E r_n` | `OuterExpLE` and `lossExact` occur in none of the 8 | not claimed |
| No rate for `P*(HPM = MPM = S₀)` | the `hpm`/`mpm` events are bounded by `ofReal ε` only | not claimed |
| Part I is about `Π^w` only | the two Part I statements contain only `postProbCap`, `postModelCap`, `pipCap`, `mpmCap`, `IsHPMCap`; no `postProb`, `postModel`, `pip`, `mpm`, `IsHPM` | not claimed |
| Part II only for the three families | each Part II theorem assumes one of `FamilyFG0`, `FamilyFGH`, `FamilyFJ`; the internal family `FamilyFG` and inequality (K) are not hypotheses of any main | not claimed |

After this reading I opened `Lean/CP1_cor2g.md`. Its declared deviations D-G1 (normal equations), D-G2 (`∫⁻`), D-G3
((FG-0) encoding, `n ≥ 2`), D-G4 (`IsThm1DistConst`) and D-G5 (8 mains, stronger quantifiers) are the ones I had
found; it lists nothing I had missed and I found nothing it omits.

---

## 3. It follows the shortened proof: PASS

Reference: the final handoff note `Theory_work/Dept/short/c2g/LEAN_HANDOFF.md` @ `dept/theory-c2g-short` `835eeb66`
(the manager replaced `05ec9c12` by it during this verification; it differs by the corrected nodes 10 and 18 and the
new §10), and the integrated text `A4_cor2g_part1.tex` (810 lines) and `A4_cor2g_part2.tex` l.1–327 at
`dept/theory-a1-short` @ `beae3dc1`. These two tex files are unchanged on `origin/main` `104f03c7` (empty diff), so
what I read is the HQ-signed text. The remark proofs and the counterexample, which start at l.328 of part 2 in this
version, are out of scope. I read the statements of the Lean lemmas against the tex, and for the Part I core also
which lemmas each proof body invokes.

### 3.1 Part I: tools (§1) and the density core (§2)

| CP-B step | Lean | Same statement and role? |
|---|---|---|
| Lemma B (a),(b),(c): `(1-2λc²)^{-1/2}`; `2e^{-nτ²/(640c⁴)}`; `2e^{-nτ²/(2c²)}` | `GenericProb.subg_sq_mgf`, `subg_sq_mean_tail`, `subg_mean_tail` | yes; (a) by the Gaussian trick with Tonelli, as in the text |
| Nets: `(1+2/ρ)^d`; `‖F‖ ≤ 2 max \|aᵀFa\|` on a ¼-net; `‖m‖ ≤ 2 max aᵀm` on a ½-net | `GenericProb.exists_sphere_net`, `sym_quad_le_of_quarter_net`, `vec_norm_le_of_half_net` | yes |
| Whitened blocks `u_D`, `u_{D∣A}`, stacked block | `Part1/Tools`: `IsWhitenedBlock`, `uBlock_whitened`, `uCondBlock_whitened`, `stackBlock_whitened` | yes |
| Lemma E3: `δ_n(q,t) = 51L²√({q log(9p)+t+3}/n) ≤ 1/8 ⇒ P(ℰ₃ᶜ) ≤ e^{-t}`; (i); (ii) | `lemE3_prob` (uses Lemma B(b),(c), the two nets, the union over sets `T`), `lemE3_i`, `lemE3_ii` | yes, same `δ`, same bound |
| (WF), (DG), (E), (C) | `lemE3_ii_consequences`; `DesFacts` | yes |
| Lemma SC (a): `≤ ϰ‖θ‖²/2 + 3𝖻³‖θ‖³/√n`, `𝖻 = 4LK`, `‖θ‖ ≤ √n/(4𝖻)` | `lemSC_cumulant` | yes |
| Lemma SC (c): `R₀² ≥ 4d`, `R₀ ≤ √n/(16𝖻)`, bound `{1-λϰ(R₀)}^{-d/2} + e^{-2R₀²}` | `lemSC_trunc_mgf` (Gaussian randomisation, Tonelli, (a), radius `4R₀`) | yes |
| Lemma SC (b): `R₀² = 16ϰ(2d+x)`, `R₀ ≤ √n/(6𝖻³)`, `3e^{-x}` | `lemSC_tail` (½-net of `5^d` points, (a), (c), the (LM) arithmetic `lm_arith`) | yes |
| Lemma PR, both displays | `pr_core`, `lemPR`, `lemPR_full` | yes |
| (D1)–(D11), (D5)/(D10) merged, (D7) for `Π^w` | `DetFacts.D1_*`, `D2_*`, `D5_lower`, `D5_upper`, `D10`, `D11`; `CapPosterior.cor2g_part1_pip_det`, `hpmCap_mpmCap_of_half` | yes |
| §0.1 reduction to unit residual variance | `CapPosterior`: `trRed`, `candidateProjection_red`, `*_red`, `postProbCap_affineY` | yes |
| §2.1 constants; `c_H = 1/(4C⋆²)`, `M₀ = max{1, C⋆²M₀⋆}` | `Part1/Defs.p1_*`; `p1_cH`, `p1_M0` | identical formulas |
| §2.2: `δ_n` with `log(9n^A)`; `n_I` conditions (a)–(f) | `p1_delta`; `Dist.CondABC`, `CondDEF`, `exists_nI` | identical list |
| §2.3 good event; Lemma 2.1 `P(ℰ_tᶜ) ≤ 9e^{-t}` | `RedSetting.good`, `lem2_1` | yes |
| Lemma 2.2: (E0), (E1′), (N2′), (N3′), (E2′)–(E5′) | `Lem22T1`, `Lem22`, `lem2_2_tier1`, `lem2_2` | yes (two tiers, as CP-B change 7) |
| §2.4 Steps 1–5 (fractional moment at power `λ`, `𝓕₂`) | `step12`, `BF_rpow_le`, `step3`, `step4`, `step5` | yes |
| §2.5 far models `≤ e^{-t}` | `far_core`, `far` | yes |
| §2.6 good models, (D9), `3e^{-t}` | `good_slice` | yes |
| Prop. in-sample core: `5e^{-t}`, `10e^{-t}` | `propXw` | yes |
| §2.8 window inequality; proof of I(i) with `t = M log n/C⋆²`, `n₀(M) = max{n_I, n_c, ⌈e^{M/C⋆²}⌉, ⌈10^{1/(3c_H)}⌉}` | `window`, `cor2g_part1_dist_reduced`; then `DistInst`, `PostResid`, `Bridge` instantiate and undo the reduction | yes, same `t`, same threshold, same `5e^{-t}`/`10e^{-t}` |

### 3.2 Part I: selection (§3)

| CP-B step | Lean (`Part1/Select.lean`) | Same? |
|---|---|---|
| §3.1 constants `j_*`, `C_A`, `C_*`, `c₀^ϰ`, `C_sel(s,A,ϰ) = 4{max c₀^ϰ}^{1/2}`, `c`, `c′`, `φ₀`, `η_n`, `ρ_n`; sequences; `λ_n`, `𝔮_n`, `C_𝔮` | `Defs.p1_CstarSel`, `p1_c0Sel`, `p1_CselKappa`, `p1_CqSel`; `Select.cc`, `ccp`, `eta`, `rho`, `dtil`, `dpp`, `ups`, `Dels`, `oms`, `epr`, `efl`, `iota`, `lam`, `qn` | identical formulas |
| `n_II` | `NII`, `ev_NII` | same conditions; packaging differs slightly (issue N5) |
| Lemma 3.1: `P(𝒢_nᶜ) ≤ 12/n`; (S1) with (F_λ) through `ℰ₂(q)`; (S2), (3.1); (S3)–(S6) | `lem3_1_prob`; `Flam`, `S2c`, `eq3_1`, `S4`, `S5`, `S6` | yes ((F_λ) by the route of CP-B change 10) |
| Lemma 3.2 (one superset) | `lem3_2` | yes |
| Lemma 3.3 (a),(b),(c) | `lem3_3a`, `lem3_3b`, `lem3_3c` | yes |
| (U2), (U3) | `U2`, `U3` | yes |
| Lemma 3.5 and its tail | `lem3_5`, `lem3_5_tail` | yes |
| §3.5: `Θ_ε`, `K_ε = 2^s e(1+Θ_εC_𝔮) + 2^sΘ_ε`; (a), (b), PIP, HPM/MPM | `ThetaEps`, `Keps`, `cor2g_part1_select_reduced`; then `SelInst`, `SelResid`, `Bridge` | yes |

### 3.3 Part II: transfer and the three families

| CP-B step | Lean | Same? |
|---|---|---|
| `G_n`, `H_n`, inequality (K) | `tr.iidLaw n`; `gramHn`; `TransferIneqK` | yes |
| Lemma Ref | `CandidateProjection.toRefGL`, `toRefSel` | yes |
| Lemma Meas: `Ψ₁, Ψ₂, Ψ₃` and the failure set are Borel functions of `H_n` | `RefAndTransfer`: `ExcH`, `numH`, `Psi1`–`Psi3`, `measurable_Psi*`, `Psi*_gramHn`, `Psi*_event` | yes, literal factorisation through `H_n` |
| Prop. Transfer (i): (K) on `{Ψ₁ > n^{-c_H^{ref}M}}`, Theorem 1 on the reference | `transfer_part2_dist` (uses `IsThm1DistConst` on `tr.iidLaw`) | yes |
| Prop. Transfer (ii): (K) on `F ∪ {Ψ_i > K_{ε′}r_n}`, `ε′ = (ε/2C_K)^{1/χ}`, Theorem 2 on the reference | `transfer_part2_select` (uses `thm_th_select` as a black box) | yes, including the failure-set fix (CP-B change 11) |
| (FG) and Prop. Family (a)–(d) | `Part2/Defs.FamilyFG`; `prop_family_fg_implies_K`, `fg0_implies_fg`, `fgh_implies_fg`, `prop_family_fj_implies_K_uncond` | yes |
| Step 1, Lemma Kernel (Householder; rotation invariance of the Gaussian matrix) | `FGKernelStep`: `reflMat*`, `gramHn_rowMix`, `gaussMat_map_rotG`; `FGStepRep`: `hhMat*`, `fgKer`, `repr_P_eq`, `repr_G_eq` | yes |
| (A4.1) | `FamilyFG.comparison_A41`, `dom_of_dens` | yes (measure-inequality form, as the handoff suggests) |
| (A4.2) Gamma bounds, (A4.3) | `GenericProb.gamma_bounds` (in-house, from the integral for `Γ`: lower bound on `[z, z+√z]`, upper bound with the same pointwise inequalities, split at `2z`), `FGKernelStep.gammaA42_holds`, `FamilyFG.chiSq_sup_le` | yes, in-house as required |
| `χ²_d` law of `‖O_⊥ᵀg‖²` | `ChiSquareDensity.stdGaussPi_map_sqNorm_eq_withDensity` (by mgf uniqueness) | yes (one of the routes the handoff allows) |
| Lemma Dens (`C_p`) | `FGStepRep.pW_dens` | yes |
| Lemma Low (`c_g e^{-5R²}`) | `FamilyFG.lemLow_core`, `lemLow` | yes |
| Lemma Hoef | `GenericProb.hoeffding_mgf`, `hoeffding_iid_tail`; `FamilyFJ.hoeffding_pi` | yes; provenance in §3.5 |
| Lemma Tail (`C_t`, `c_t`, `C_𝒲`, `c_𝒲`) | `FGStepRep.tail_bound` | yes |
| Step 5: clip, `χ = c_t/(5+c_t)`, `C_K`, `c_K`, `n_K` | `FamilyFG.step5_clip`, `fgγ`, `fgCK`, `fgcK`, `fgnK`; `prop_family_fg_implies_K_of_steps` | identical constants |
| (FG-0) ⊂ (FG): `k = 1`, `a₀ = (1+C₀²/4)^{-1/2}`, `\|V\| ≤ max{1, C₀/(2√π_min)}`, `c₀ = Var(W)/2`; BLP uniqueness | `FGReductions.core_reduction`, `fg0_implies_fg`, `fg0C0`, `fg0c0`, `fgA0`; `DetFacts.CandidateProjection.blp_unique` | yes |
| (FG-H) ⊂ (FG): `k = 0`, `c₀ = 1` | `fgh_implies_fg` | yes |
| (FJ) Step 1 (Jacobian), (2a)–(2e) in-house Fourier, Steps 3–5, `c_t^{FJ} = min{1/(2c_U²), 9/(8c_U⁴)}` | `FamilyFJ` sections "Step 1", "(2a)" … "(2e)", `TV_densLe`, `ctFJ`, `prop_family_fj_implies_K`; `FGKernelStep.lemLowK0_holds`, `fjKernelLemma_holds` | yes |
| Assembly of the 6 Part II mains | `Part2/Bridge.lean`: family ⇒ (FG) ⇒ (K) ⇒ transfer | yes |

The proof architecture (core lemmas stated on abstract records `RedSetting`/`P1DistInputs`, `P1SelAt`, `FGStepRep`
whose fields are the cited lemmas, then instantiated) is the staging the handoff itself proposes (§6, stages B–C).
The final mains carry none of these records as hypotheses, and the axiom audit confirms every one is discharged.

### 3.4 The three points of the final handoff (§10, CP-B items 14, 20, 21)

| Point | Lean | Verdict |
|---|---|---|
| Item 14: (D6) has a general floor `g`; its one use takes `g = Nφ₀²` | `SelResid.D6_of`: for any `g ≥ 0` with `g ≤ λ_min(G_{S∪S₀})` and `j ∈ S₀ ∖ S`, `g θ*_j² ≤ Δ_S`. Single use: `Select.U3` (l.2614), through the interface field `P1SelAt.D6` at the floor `N φ₀²` supplied by `Flam` | match. The Lean lemma is the one-coordinate form of `Δ_S ≥ g‖θ*_{J(S)}‖²`, which is the form (U3) uses (issue N7) |
| Item 20: Lemma E3(ii) and "what the design event gives" (node 19) hold under `s₀ ≤ q` | `Tools.lemE3_ii_events` gives `ℰ₁` and `ℰ₂(q)` with no such hypothesis and `ℰ₀` under `(tr.S0 n).card ≤ q`; `lemE3_ii`, `lemE3_subset_EdesPlus` and `lemE3_ii_consequences` ((WF), (DG), (E), (C)) take `hs0q : (tr.S0 n).card ≤ q` explicitly. The two uses that need only `ℰ₁`, `ℰ₂(q)` (window inequality; (F_λ)) go through the event form | match, exactly as the final text |
| Item 21: the standing hypotheses must appear in each Lean lemma | §2: `lem2_1`, `lem2_2_tier1`, `lem2_2`, `step12`, `step3`, `step5`, `far_core`, `far`, `good_slice`, `propXw`, `window` each take `hABC : P.CondABC n` (conditions (a)–(c) of `n_I`), `hDEF : P.CondDEF n t` where a `t` in (2.1) is used ((d)–(f)), and `I : P1DistInputs P n X`, whose fields are the window facts valid from `n_c` on (in `DistInst`, `exists_nA` produces that onset from `SubGaussian`, `NoNearCollinearity`, `BoundedScoreVar` at the window `q`). §3: `lem3_1_prob`, `lem3_2`, `lem3_3a`, `lem3_3b`, `lem3_3c`, `U2`, `U3`, `lem3_5`, `lem3_5_tail` each take `hS : Stand pp n p S0 m` (field `nII : NII pp n`) and, except the purely arithmetic `lem3_3b`, `I : P1SelAt …` (valid from `nIn ≥ n_c`); the on-event ones also take `D ∈ Gn I` (`lem3_2`, `U3`, `lem3_5`, `S5`) or the weaker `D ∈ I.Ecal` (`U2`, `S4`, `Flam`) | match. `n ≥ n_I` and `n ≥ n_II` appear as the lists of conditions they abbreviate, and `n ≥ n_c` as the window facts at `n`. The only core step without them is `step4`, the counting identity of §2.4 Step 4, which uses no threshold |

### 3.5 The Hoeffding provenance point

- **What the code does.** `GenericProb.hoeffding_mgf` (Hoeffding's lemma) is proved from Mathlib's
  `hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero`. `GenericProb.hoeffding_iid_tail` (the inequality) is then
  proved in-house by Chernoff at `s = 4τ/(n(b-a)²)`, which is exactly step (b) of the handoff's fallback.
  `FamilyFJ.hoeffding_pi` uses the same Mathlib lemma and Mathlib's
  `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` for the sum.
- **What the handoff says.** The preamble (item 12) says "For Lean, the in-house proofs are the ones to formalise
  (§4.4)". §4.4, to which it points, says for Hoeffding: found in Mathlib at this revision, "presumably under
  `HasSubgaussianMGF`; check the exact names. Fallback, in-house …"; and the DAG lists node 50 with dependency
  "(Mathlib, §4.4)". For the Gamma bounds §4.4 says instead "Formalise the in-house proof", and the code does
  (`gamma_bounds`).
- **Judgement: permitted, and not a different route.** §4.4 and node 50 name Mathlib as the intended source for
  Hoeffding and the in-house proof as the fallback. The statement and the role are the paper's: Lemma Hoef with the
  constants `e^{r²(b-a)²/8}` and `2e^{-2τ²/(n(b-a)²)}`, used in Lemma Tail and in (FJ) Step 4. The paper itself cites
  Hoeffding (1963) for this lemma and does not prove it. The Mathlib lemmas bring in no axiom beyond the standard
  three (§1.3). The one loose end is the wording of item 12 against §4.4 (issue N1). The final note `835eeb66` leaves item 12, §4.4 and node 50 unchanged.

---

## 4. Issues

No blocking issues found.

| # | Grade | Issue |
|---|---|---|
| N1 | non-blocking | **Hoeffding provenance wording.** `LEAN_HANDOFF.md` item 12 ("the in-house proofs are the ones to formalise") can be read as stricter than its own §4.4 and node 50, which allow Mathlib's lemma. I read §4.4 as the operative text (§3.5). If the Theory department wants the strict reading, replacing the body of `hoeffding_mgf` by the convexity proof is a local change that touches no statement. |
| N2 | non-blocking | **Duplicate definitions.** `gramHn` and `TransferIneqK` are defined twice, in `Cor2G/Part2/Defs.lean` (namespace `SmcBvs.Cor2G`) and in `Cor2G/RefAndTransfer.lean` (namespace `SmcBvs`), and bridged by `P2Bridge.transferIneqK_to_smcbvs`, which is accepted by definitional unfolding. Internal only; it affects no statement. One definition would be cleaner. |
| N3 | non-blocking | **No Lean non-vacuity witness for the Cor 2G hypothesis sets.** Theorem 1 has `ThmD/NonVacuity.lean`; Cor 2G has only `exists_isThm1DistConst`. I argued satisfiability by inspection in §2.5. A short witness file (Gaussian case for Part I; one law per family for Part II) would turn that into a checked fact. |
| N4 | non-blocking | **`check.sh` is a keyword audit plus the axioms of the mains.** It would not see, for example, an `opaque` or `unsafe` declaration. Nothing of the kind is present (§1.5); this is a remark on the script. |
| N5 | non-blocking | **`n_II` packaging.** `Select.NII` states the parts of `n ≥ n_I` it uses directly and has `ϰ̄_n ≤ ϰ + 1/4` where the text has `λ_n ≥ 1/2`; `fgnK` is `max{k+6, 24, 64(k+1)²}` where the text writes `n_K = 64(k+1)²` with the other two bounds in Lemmas Dens and Low. Thresholds are existential in every main, so nothing in a statement changes. |
| N6 | non-blocking | **Form of Part II(i).** `LEAN_HANDOFF.md` §8 answer 4 (and the brief for this verification) describe Part II(i) as "under one existential with Theorem 1's conclusion". The signed CP1 text is not literally that: it quantifies over every pair satisfying `IsThm1DistConst` (deviation D-G4 of `CP1_cor2g.md`). The signed form is stronger and implies the one-existential form, which I derived in Lean (§2.6). No numeral for Theorem 1's constants appears in either. A difference of form between two documents, not a gap. |
| N7 | non-blocking | **(D6) is stated per coordinate.** `SelResid.D6_of` proves `g θ*_j² ≤ Δ_S` for each `j ∈ J(S)`; the text states `Δ_S ≥ g‖θ*_{J(S)}‖²`. The Lean form follows from the text's and is all that (U3) uses. Same role, same floor `g`. |

**Process note.** Under Fable, the first poll of job `3163549` came 1 min 46 s after submission, sooner than the
5-minute rule; every later poll across jobs `3163549`, `3163849`, and `3163878` (under Fable and Neon) was at least
5.5–12 minutes apart, over one SSH connection at a time. Nothing was written outside
`/scratch/fb31/smc_lean/verify_fable/`, `/scratch/fb31/smc_lean/elan/` was never referenced after the move to `elan2`,
and the node-local staging directory was removed by the `EXIT` trap in every run.
