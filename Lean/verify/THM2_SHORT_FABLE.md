# Independent final verification: shortened Lean formalisation of Theorem 2 + Corollary 1

Verifier: Fable 5.2, not an author of this code. 2026-12-09. Judged from the files only; no contact with the
authors and none of their threads read.

**Object under test.** Branch `lean/thm2-short` @ `6537ab44bbc8abec9a5cea90a4ef7ca46c622761`
(Lean code identical to `e65714b7`: `git diff e65714b7 6537ab44 -- Lean/SmcBvs Lean/SmcBvs.lean` and the three
build pins is empty, checked locally and inside the job). Mains: `SmcBvs.thm_th_select`, `SmcBvs.cor_fixed_effects`.

**Ground truth read first** (before the maps of the branch): `Theory_work/Dept/t2/THM2.md` §1–§2,
`Theory_work/Dept/short/t2/THM2_SHORT.md` (whole file), `LEAN_HANDOFF.md`, `check/LEAN_DECLS.md` and
`Manuscript/jrssb_draft/appendix/A2_thm2.tex`, all at `origin/main` = `780f2ae5`; the signed Lean CP1 `6d60bb7c`;
the frozen tag `lean-thm2-original` = `cbcc3a41`.

## Verdict

| # | Item | Verdict |
|---|---|---|
| 1 | Compiles in final mode, fresh clone, NOTS | **PASS** |
| 2 | No extra or hidden assumptions; statements equal to the frozen original | **PASS** |
| 3 | Follows T2's shortened proof (same skeleton, same lemmas in the same roles) | **PASS** |
| | **Overall** | **PASS**: no blocking issue; 6 non-blocking notes (§4) |

## 1. Compilation in final mode: PASS

**Job.** NOTS Slurm job **3164904** (`smclean-vt2s`, 16 cores, `--mem=64G`, node `bc12u13n3`), submitted through
`/scratch/fb31/smc_lean/nots_submit.sh`; `COMPLETED 0:0`, elapsed 00:26:08, MaxRSS 21.4 GB. One job only.
Fresh clone `git clone https://github.com/FbStatsQuant/Bayesian-Variable-Selection` at `6537ab44` in
`/scratch/fb31/smc_lean/verify_t2s/clone` (0 modified or untracked files, no `Lean/.lake`), staged with the shared
toolchain and packages to node-local `/tmp` (removed on exit). Cold build: 0 entries in `.lake/build` before it.
Mathlib was not rebuilt (`lake build Mathlib --no-build` succeeded on the staged copy; 8555 oleans for 8536 files,
rev `065356127b1d…`). Lean `4.35.0-rc2`, commit `11acb17ec6b0…`.

**Logs** (all under `/scratch/fb31/smc_lean/verify_t2s/logs/`): main log `vt2s-3164904.out`; build log
`vt2s-3164904-check_build.log`; original's build log `vt2s-3164904-orig_build.log`; dumps
`vt2s-3164904-dump-{new,orig}.txt`, `vt2s-3164904-guard-elab_now.txt`, `vt2s-3164904-orig-guard-elab.txt`;
diffs `vt2s-3164904-D{1,2,3}-*.diff` (all empty); extras `-stmt.out`, `-cp1.out`, `-scan.out`,
`-leanchecker.out`. Job script and verifier files: `/scratch/fb31/smc_lean/verify_t2s/vt2s_job.sh`, `extras/`.

**`Lean/scripts/check.sh`, FINAL mode (no `--allow-sorry`), verbatim:**

```
== 1. build
   Build completed successfully (9026 jobs).
== 2. source audit (comments stripped)
-- sorry
   total: 0
-- admit
   total: 0
-- native_decide
   total: 0
-- axiom keyword
   total: 0
== 3. axiom audit: #print axioms SmcBvs.thm_th_dist SmcBvs.thm_th_dist_window SmcBvs.thm_th_dist_density SmcBvs.thm_th_dist_window_density SmcBvs.thm_th_select SmcBvs.cor_fixed_effects
'SmcBvs.thm_th_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_select' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_fixed_effects' depends on axioms: [propext, Classical.choice, Quot.sound]
== result
CHECK PASSED (final mode)
check.sh exit 0 in 300 s
```

Build log: 0 errors, 0 `declaration uses 'sorry'`, 105 warnings, all linter or deprecation messages (49 deprecated
names, 37 unused variable names, the rest unused tactic / simp argument / section variable). 95 oleans for 95
`.lean` files: every module of `SmcBvs/` is imported by the root, so nothing escapes the build or the audits.

**`Lean/scripts/statement_guard.sh`, default mode, verbatim (the 80-line diff it prints for `Design/B2.lean` cut):**

```
== guard 1. files (sha256 vs lean-thm2-original)
   same  lean-toolchain
   same  lakefile.toml
   same  lake-manifest.json
   same  SmcBvs/ThmD/Statement.lean
   same  SmcBvs/ThmS/Statement.lean
   same  SmcBvs/Assumptions/Basic.lean
WARN: SmcBvs/Design/B2.lean (defhost) changed (elab check decides)
   same  SmcBvs/Hellinger/Basic.lean
   same  SmcBvs/LinAlg/LambdaMin.lean
   same  SmcBvs/Model/Data.lean
   same  SmcBvs/Model/Truth.lean
   same  SmcBvs/Posterior/Basic.lean
   same  SmcBvs/Prior/ModelPrior.lean
   same  SmcBvs/Prior/Slab.lean
   same  SmcBvs/ThmD/Companion.lean
== guard 2. main signatures (source text)
   thm_th_dist: SmcBvs/ThmD/Proof.lean
   thm_th_dist_window: SmcBvs/ThmD/Proof.lean
   thm_th_dist_density: SmcBvs/ThmD/Proof.lean
   thm_th_dist_window_density: SmcBvs/ThmD/Proof.lean
   thm_th_select: SmcBvs/ThmS/Proof.lean
   cor_fixed_effects: SmcBvs/ThmS/Proof.lean
   all 6 signatures identical
== guard 3. elaborated statement closure
   lake build ...
   110 constants: types, definition bodies and hashes identical
== guard result
(warnings above are informational: the elaborated closure is identical)
STATEMENT GUARD PASSED
statement_guard.sh exit 0 in 9 s
```

**Verifier extras in the same tree.**
- Declaration scan of every constant defined in a `SmcBvs.*` module (2075 theorems, 343 definitions, 54 others):
  `flagged (axiom/opaque/non-safe) count: 0`.
- Source scan: no `unsafe`, `implemented_by`, `extern`, `opaque`, `csimp`, custom `elab`/`macro`/`syntax`/`notation`,
  `Fact`, `run_cmd`. The only `set_option` is `linter.unusedSectionVars false` (15 files). `lakefile.toml` sets
  only `autoImplicit = false`.
- Informational: `leanchecker` (independent kernel replay) on all 25 `SmcBvs.ThmS.*` modules: exit 0 each, 134 s.

## 2. No extra or hidden assumptions: PASS

The two statements are **byte-identical in source** and **identical after elaboration** to the frozen original,
and the frozen original is itself the signed CP1 text.

### Statement-comparison table vs `lean-thm2-original` (cbcc3a41)

| What is compared | Original cbcc3a41 | Under test 6537ab44 | Result |
|---|---|---|---|
| `thm_th_select`, source text `theorem … := by` | 29 lines, 2290 bytes, sha256 `4f09a5eeec9e21cd…` | same bytes, same sha256 | **byte-identical** (also = CP1 6d60bb7c and e65714b7) |
| `cor_fixed_effects`, source text | 27 lines, 2112 bytes, sha256 `d6ed8e12668c7c63…` | same bytes, same sha256 | **byte-identical** (also = CP1 and e65714b7) |
| File `ThmS/Proof.lean` (hosts both mains) | sha256 `aaf3701485f9…` | same | byte-identical (the two proofs are untouched) |
| File `ThmS/Statement.lean` (constants, A7′, summaries, `SelAssumptions`, `nStar`) | sha256 `6c53fbe31f51…` | same | byte-identical |
| `ThmD/Statement`, `ThmD/Companion`, `Assumptions/Basic`, `Model/Data`, `Model/Truth`, `Prior/ModelPrior`, `Prior/Slab`, `Posterior/Basic`, `LinAlg/LambdaMin`, `Hellinger/Basic` | — | — | all byte-identical |
| `Design/B2.lean` (hosts `Cq`, used by `nWindow`) | 20 definitions | 20 definitions | file changed (lemmas only); all 20 `def`/`structure` texts identical; `Cq` elaborates identically |
| Build pins `lean-toolchain`, `lakefile.toml`, `lake-manifest.json` | — | — | byte-identical |
| Elaborated type of `thm_th_select` | type-hash 2240152401; 14 outer binders, all explicit; 0 implicit; 0 instance-implicit; no universe parameter | same | **identical** |
| Elaborated type of `cor_fixed_effects` | type-hash 1352991019; 12 outer binders, all explicit; 0 implicit; 0 instance-implicit; no universe parameter | same | **identical** |
| Statement closure of the two Thm 2 mains: every constant defined in a `SmcBvs.*` module that the types reach (types of all; bodies of definitions; constructors of structures) | 99 constants: 69 definitions, 9 structures, 9 constructors, 12 theorems (types only) | 99 constants, same names | verifier's own dump: **0 differing lines** (D3). Each constant: kind, type hash, pretty-printed type; all 69 definition bodies pretty-printed in full (none too large) and their hashes. The two dump files are byte-identical, defining modules included (sha256 `460cc17a1a83…`) |
| Same closure for all six mains, authors' guard dump program | 110 constants | 110 constants | 0 differing lines (D2) |
| Committed guard baseline `tasks/SHORT/guard/elab.txt` vs a dump regenerated by me at cbcc3a41 | — | — | 0 differing lines, module lines included (D1): the baseline, which the ledger says was "copied, not regenerated", is a true image of the frozen tag |
| CP1 text (6d60bb7c, `ThmS/Statement.lean` l.143–171, 187–213) restated in a verifier file and proved by the main | — | elaborates, 0 errors | `CP1-text type == main type (structural Expr equality): true` for both mains |
| `#print axioms`, `#check @…`, binder listing of the six mains | output sha256 `aa6cfc94ba14…` | same sha256 | identical |

How D1–D3 were obtained: the same job built the frozen original cold from the same clone
(`git worktree add` at cbcc3a41; `Build completed successfully (9025 jobs)`, 279 s) and ran the same dump programs
in both trees.

### The four sub-questions

- **No hypothesis stronger or new.** The outer binders are exactly, in this order:
  `(s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ)
  (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ)` for the theorem, and the same without `Cβ`, `hCβ` for the corollary.
  They match the signed text ("A ≥ 1, L ≥ 1, c_ψ > 0, κ̄ > 0, φ ∈ (0,1], C_β > C_sel(s,A)"). The laws are quantified
  inside, under `SelAssumptions tr P s A L cψ κbar φ` = A1–A6, `1 ≤ s₀`, A7′(a), unchanged.
- **Nothing hidden in `variable` blocks, instances or `[Fact …]`.** 0 implicit and 0 instance-implicit binders in
  both mains (elaborated). `ThmS/Proof.lean` has no `variable` line. No `Fact` anywhere in `SmcBvs/`. The only
  instance declarations of the library are `rowLaw_prob`, `IsProbabilityMeasure (stdGaussPi N)` and
  `attribute [instance] TruthSeq.Px_prob` (a field of the signed `TruthSeq`), all in files that did not change
  in their definitions; none is new.
- **Nothing weakened through definitions.** The 69 definitions and 9 structures the statements unfold to are
  identical after elaboration (types and bodies), and their source files are byte-identical except `Design/B2.lean`,
  where no definition changed.
- **Constants and quantifier order unchanged.** `j0sel`, `Cstar`, `c0sel`, `Csel`, `Cq`, `nWindow`, `rN`, `tNp`,
  `nStar`, `a0 = b0 = 0.01`, `capK` are in the identical closure. The order `∀ ε, ∃ K_ε n_ε, ∀ tr P` (items 1),
  `∃ C_E n_E, ∀ tr P` (item 4) and, in the corollary, `∃ … , ∀ b̲ > 0, ∀ tr P` (note 8) is that of CP1, as the
  byte-identical text and the structural equality show. The proof constants are also unchanged: `c₁ = 1/576`
  (`Design/B1.lean`, `B1a_col`, inline) and `c2 := 1 / 100000` (`Design/B2.lean:645`); `L_*`, `C_A = 8 + 3A`,
  (G1)–(G4), the `n₀` list `NCond`, `M = 2κ̄`, `φ₀ = φ/2`, `g₀ = c_ψ/8`, `c = C_β²/16` are textually as at the tag
  (all `def`/`structure` blocks of `ThmS/FD/{Defs,Frame,GoodDefs}`, `ThmS/Integrate`, `Design/{B2,BR,LDes}` compared).

## 3. It follows the shortened proof: PASS

**What changed in the Thm 2 tree vs the original** (my own diff of all theorem and lemma statements, 1087 → 983):
- no `ThmS` lemma statement changed, except two helpers that were private copies and are now the public ones
  (`fd_Qc_eq`, `fd_proj_mu`; binder names only);
- 14 `ThmS` names removed, all dead or duplicates: `rN_antitone`, `lm_le_two_three`, `mem_Omega_iff`,
  `red_nWindow`, `pip_scaleY`, `mpm_scaleY`, `prob_le_red`, three copies of `1 ≤ log n`, and the four private
  copies `sq_nn`, `yc_add`, `Qc_eq`, `proj_mu`;
- 1 `ThmS` lemma added: `postProb_split_msharp` (the split at `m♯`, shared by the two pointwise bounds);
- `gram_floor_one` moved from `ThmS/Design.lean` to `Design/B2.lean`, same statement; `gram_floor` is now its
  one-line corollary with its statement unchanged;
- imports pruned and declarations moved to leaf files (51 statements moved file, text unchanged);
- Thm 1 side (O1a): `Dist/Transfer*` deleted, `dist1_good` and `dH_sq_good` restated, `ThmD/E2Raw.lean` added.
  The Thm 2 tree compiles with it, and the six mains are unchanged (§2).

So the shortening is a cleanup: no proof route of Theorem 2 was touched. The skeleton below was traced by me from
the source (reference graph from `thm_th_select`), then compared with `HANDOFF_MAP.md`.

| Short paper (THM2_SHORT.md = A2_thm2.tex) | Lean declaration carrying it | Role matches |
|---|---|---|
| Step 1, unit noise (Lemma A.3) | `PD.selAssumptions_red`, `PD.outerExpLE_of_red`, `PD.lossExact_red`, `postProb_affineY` | yes |
| Lemma B.5 (o), (i)–(iv), (vi): design event `𝒜_n`, (E), (F_λ), (F_w), `J_n ⊆ J^samp`, BM(c) | `PD.design_step` (uses `ldes_window`, `gram_floor_one`, `PD.card_union_le_qwin`, `half_log_le_log_p_sqrt`); conclusion is `FDClass … (2κ̄) (φ/2) (c_ψ/8)` plus the two `C_β²/16` clauses | yes |
| Steps 2–3 (one step on paper): on `𝒜_n` the losses are Theorem FD's | `PD.lossIncl_le_Ziv`, `PD.lossExact_le_Zi` | yes (Lean finer) |
| Step 4, (D.1): Fubini over design × noise; `C_E = C° + 1`, `n_E = max{3, 2s, n_B, n°, n_{A,L}}` | `PD.lintegral_le_good`, `PD.expectation_bound`, `PD.exists_onset_rN` | yes |
| (M), Steps 5–6, note 7: `K_ε = C_E/ε`, Markov at `K_ε r_n` and at `1/2`; Lemma A.6 | inside `thm_th_select`, with `PD.markov_real`, `outer_markov`, `PD.exists_rate_index`, `one_sub_pip_le`, `hpm_mpm_of_half`, `thm_item2`, `thm_item3` | yes |
| Step 7, Corollary 1 | `cor_fixed_effects` = `thm_th_select` at `C_β = C_sel + 1`, item (i) from `cor_item1` | yes |
| Theorem FD | `thmFD` = `exists_n0FD` + `Ziv_expect` + `Zi_expect`, `C_FD = max`, `n_FD = n₀` | yes |
| Proof of FD, bound for `Z^(iv)`: `π(|S|>m♯) + 1_{𝒢ᶜ} + s₀[…]`, union over `j ∈ J^samp` | `Ziv_pointwise` (via `postProb_split_msharp`, `a_sum_Jsamp`, `a_under_le`), `Ziv_expect` | yes |
| Proof of FD, bound for `Z^(i)` under BM: `… + eΥ_n + […]` | `Zi_pointwise` (via `postProb_split_msharp`, `a_superset_le`, `a_under_le`), `Zi_expect` | yes |
| (C.6), (C.7): mass of a family of underfitting models | `under_mass_le`, `under_tail_expect` | yes |
| Lemma C.7(a) crude ratio; (b) fit, signal, noise, conclusion, giving (C.5) | `under_ratio_crude'`; `under_ratio_good`, `signal_lower`, `under_ratio_signal`, `signal_kappa` | yes (Lean finer: four lemmas for the paper's one) |
| Lemma C.6 (a) superset sums on `𝒢_n` (old C.5 inlined), (b) expectation, `q_n ≤ min{½, c_q r_n}` | `superset_ratio`, `superset_sum_le`; `ups_expect`, `qN_le_rN` | yes (Lean finer) |
| Lemma C.4 (a)–(d) | `onGood_a`, `onGood_b`, `onGood_c` + `onGood_En`, `onGood_d` | yes |
| Good event (G1)–(G4), Lemma C.3 (`≤ 5/n`) | `G1`…`G4`, `Good`; `good_bad_le` from `g1_bad_le`…`g4_bad_le` | yes |
| Lemma C.2 size tail (envelope, scale event, numerator, denominator, assembly) | `sizeTail_msharp`, `sizeTail_general`, `LX.thmTa`, `SG_bad_le`, `LX.lemNum`, `den_sign`, `prior_tail_msharp` | yes |
| Lemma C.1 (a) tails, (b) truncated moment | `chi_upper`; `chi_trunc` | yes |
| Threshold `n₀`, listed once | `NCond` (11 fields = the paper's list), `m_ev_NCond`, `exists_n0FD` | yes |
| Part A (A.1–A.6), B.1–B.3 | shared files, as in `HANDOFF_MAP.md` rows A.1–B.3 | yes |
| Lemma A.7, notes 3 and 5, B.5(vii), prior identity | none | not clauses of the signed Lean statement |

**Merged or inlined paper steps.** B.4 → B.5(ii): Lean never had B.4 (route R1). C.5 → C.6: `superset_ratio` stays
a lemma. C.7(b) + C.8 + signal: four lemmas stay. Part D Steps 2–3: two lemmas stay. In each case the Lean is the
same estimate in a finer split, which the handoff allows.

**`Ziv_expect` / `Zi_expect` (ledger row SH-Z): accepted.** The paper's proof of Theorem FD bounds `Z^(iv)` and
then `Z^(i)` in two paragraphs, the second ending "the expectations are bounded as before". The Lean has two
lemmas with the same statement shape, and each is the same three-line assembly: the pointwise bound, then
`m_assemble` with `sizeTail_msharp` (C.2), `m_bad_le` (C.3) and the one parametric lemma `m_H_expect a b`
(C.6(b) and (C.7)), at `(a, b) = (s₀, 0)` for `Z^(iv)` and `(1, e)` for `Z^(i)`. These are exactly the
coefficients of the paper's two displays. Same lemmas, same roles, same union order; only the text is duplicated.
It is a finer split, not a different proof.

**`HANDOFF_MAP.md` checked.** All 172 `name file:line` citations of its Theorem 2 section exist at the cited
line. All cited declarations are in the reference closure of the two mains, except `B1a_one_le` (kept on purpose,
states B.1(iii)) and `Qscore_eq_J_at_min` (used by Thm 1 only).

**Recorded route differences (inherited, not new).** `PAPER_DELTA_thm2.md` rows R1–R4, G-C1, G-C2, K-C9, K-FD
date from the signed original and are unchanged in code: `M_E = 2κ̄` from Thm 1's event instead of `2s²κ̄/φ²`;
exponential tails instead of Chebyshev for the scale event of C.2; rank-one updates instead of interlacing; Thm 1's
cutoff `mcut` for `m♯` (larger `C_m`); own proof of the chi-square tail; an elementary window in place of Taylor.
T2's handoff lists them as "stay as they are". They change constants and sub-steps inside a lemma, not the
skeleton or any role, and all constants involved are existential in the signed statement.

## 4. Issues

No blocking issue.

| # | Grade | Issue |
|---|---|---|
| N1 | non-blocking (verifier side) | My file `VT2Stmt.lean` exited 1 on its first line (`set_option pp.width`: unknown option in this toolchain). Every other command of the file ran and its output is used above (axioms, `#check`, binder counts); the same file gave byte-identical output in the original. No effect on the verdict. |
| N2 | non-blocking (doc) | `HANDOFF_MAP.md` row C.6 and T2's `LEAN_HANDOFF.md` say the short paper writes `Υ_n`, `q_n` with `2^j` and the Lean keeps `e^{jε_n}`. The final `THM2_SHORT.md` and `A2_thm2.tex` on main use `e^{jε_n}` and `e^{2ε_n}`, as the Lean does. There is no difference here; the note is stale. |
| N3 | non-blocking (doc) | Lean docstrings in `ThmS/FD/*` still use the signed numbering (Lemmas C.5, C.8, C.9), which the short paper no longer has. The mapping is in `HANDOFF_MAP.md`; renaming in comments is optional and must not touch the frozen files. |
| N4 | non-blocking (tooling) | `statement_guard.sh` follows only constants named `SmcBvs.*` (a private definition would not be followed), records definition bodies by `Expr.hash` (32 bits) and does not print them. My dump follows by defining module and prints all 69 bodies; it found the same 110 constants and no difference, so the guard's PASS is confirmed here. Worth hardening before the guard is reused for other tasks. |
| N5 | non-blocking (doc) | `HANDOFF_MAP.md` row A.4(a) cites `Qscore_eq_J_at_min`, which the Thm 2 tree does not use (Thm 1's `Dist/LemmaX/Core.lean` does). |
| N6 | non-blocking (cosmetic) | My job log prints a wrong "manifest" revision for Mathlib (the grep caught another package's `rev`). The manifest pins `065356127b1d…`, which is the revision of the shared packages, and `lake build Mathlib --no-build` confirmed it. |

## 5. What was not checked

- The mathematics of the paper proof itself (T2's own gates); only that the Lean carries it.
- The Thm 1 side of the tree beyond: it compiles, its four mains have the standard axioms, and their statements
  are in the identical 110-constant closure. Whether O1a matches T1's paper unit is the Thm 1 verifier's item.
- `leanchecker` was run on the 25 `ThmS` modules only, as an extra; the shared modules were checked by the normal
  build and `#print axioms`.
