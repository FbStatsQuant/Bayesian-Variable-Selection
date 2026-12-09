# THM1 SHORT: independent final verification (Fable 5.2, non-author)

Date 2026-12-09. Object: branch `lean/thm1-short` @ `6537ab44bbc8abec9a5cea90a4ef7ca46c622761` (Lean code identical to
`e65714b7`; checked in the job). I wrote none of this code, read no author thread and contacted no author. Ground truth
was read first (`Theory_work/Dept/t1/THM1.md` §1.1–§1.5, `Theory_work/Dept/short/t1/{LEAN_HANDOFF,CPA_PLAN §11,THM1_SHORT}.md`,
`tex_wp/O1a/*`, `Manuscript/jrssb_draft/appendix/A1_thm1.tex`, all on `origin/main` @ `fcad5fe5`); the branch's maps
(`HANDOFF_MAP.md`, `LEDGER.md`, `STEP3_NOTE.md`, `O1/O1_REPORT.md`, `PAPER_DELTA.md` § SHORT) only afterwards.

## Verdict

| # | Item | Verdict |
|---|---|---|
| 1 | Compiles in final mode, fresh clone, NOTS (guard + `check.sh` FINAL + axioms) | **PASS** |
| 2 | No extra or hidden assumptions; O1a hypotheses discharged inside the proof | **PASS** |
| 3 | Follows T1's shortened proof (same skeleton, same main lemmas, same roles) | **PASS** (3a, 3b, 3c judged below) |
| | **Overall** | **PASS, 0 blocking issues**, 7 non-blocking notes (§4) |

## 1. Compilation in final mode: PASS

**Job.** NOTS Slurm job **3164903** (`smclean-vt1s`, 16 cores, 64G, node `bc12u13n3`, 28 min 49 s), submitted once
through `/scratch/fb31/smc_lean/nots_submit.sh`. Fresh `git clone` from GitHub into
`/scratch/fb31/smc_lean/verify_t1s/clone` (HEAD `6537ab44…`, 0 modified or untracked files, no `Lean/.lake`), then
staged with a copy of the `elan2` toolchain and of the shared packages to node-local `/tmp` (removed on exit). Lean
4.35.0-rc2 @ `11acb17e`; Mathlib `06535612…`, reported up to date by `lake build Mathlib --no-build` (no rebuild).
Cold build: build directory had 0 entries before.

- Log: `/scratch/fb31/smc_lean/verify_t1s/logs/vt1s-3164903.out`; build log `…/vt1s-3164903-check_build.log`.
- Job script `/scratch/fb31/smc_lean/verify_t1s/vt1s_job.sh` (sha256 `b325a703…`), extras in `verify_t1s/extras/`.
- **Slurm state of the job is `OUT_OF_MEMORY` (exit `0:125`).** The cause is my own optional last step (a parallel
  `leanchecker` replay, §1.4), in which one process was OOM-killed. `check.sh`, the guard and the statement
  comparison had all finished with exit 0 before that step; the script ran to its `SUMMARY` line. See note N1.

### 1.1 `check.sh`, final mode (exit 0; 5 min 16 s)

```
== 1. build
   Build completed successfully (9026 jobs).
== 2. source audit (comments stripped)
-- sorry            total: 0
-- admit            total: 0
-- native_decide    total: 0
-- axiom keyword    total: 0
== 3. axiom audit
'SmcBvs.thm_th_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_dist_window_density' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.thm_th_select' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmcBvs.cor_fixed_effects' depends on axioms: [propext, Classical.choice, Quot.sound]
== result
CHECK PASSED (final mode)
```

Build log: 0 lines starting with `error`, 0 occurrences of `error:`, 0 `sorry` warnings; 105 warnings, all linter
messages (deprecations, unused variables, unused simp arguments). 95 oleans for 95 `.lean` files: every source file
of the library is built (none sits outside the root's import tree). Tracked files modified after the build: 0.

### 1.2 `statement_guard.sh` (exit 0)

```
== guard 1. files (sha256 vs lean-thm2-original)
   same  lean-toolchain / lakefile.toml / lake-manifest.json / ThmD/Statement.lean / ThmS/Statement.lean
   same  Assumptions/Basic, Hellinger/Basic, LinAlg/LambdaMin, Model/Data, Model/Truth, Posterior/Basic,
         Prior/ModelPrior, Prior/Slab, ThmD/Companion
WARN: SmcBvs/Design/B2.lean (defhost) changed (elab check decides)
== guard 2. main signatures (source text)
   all 6 signatures identical
== guard 3. elaborated statement closure
   110 constants: types, definition bodies and hashes identical
== guard result
(warnings above are informational: the elaborated closure is identical)
STATEMENT GUARD PASSED
```

The one WARN is `Design/B2.lean`: the diff adds `log_ge_one`, splits `gram_floor` into `gram_floor_one` plus a
one-line corollary, and deletes the unused `corrMat_eq_submatrix`. No definition in that file changes (`Cq`, `qwin`,
`mcut`, `NDAvg`, `E1`, `E2`, `Edes`, `c2`, `cD`, `nB` are textually identical; §2.2).

**The guard's baseline is sound.** It was committed from a run at `1f0895ef`, not at the tag. In the same job I built
the frozen original `cbcc3a41` cold (289 s, 0 errors) and regenerated the baseline there with the tip's script:
`elab.txt`, `headers.txt` and `files.sha256` all equal the committed files.

### 1.3 Verifier's own axiom checks (tip)

- `#print axioms` of the six mains, run separately from `check.sh`: the same six lines as above.
- Scan of every constant declared in a `SmcBvs.*` module: 2,075 theorems, 343 definitions, 54 others; **0** axioms,
  0 `opaque`, 0 non-safe definitions.
- Axioms reachable from **any** declaration of the library, through all bodies and proofs (69,165 constants visited):
  exactly `Classical.choice`, `Quot.sound`, `propext`.
- Source scan: no `macro`, `syntax`, `elab`, `notation`, `run_cmd`, `#eval`, `initialize`, `implemented_by`,
  `extern`, `unsafe`, `opaque`, `partial`, `debug.skipKernelTC` or `set_option debug/bootstrap` anywhere in `SmcBvs/`.

### 1.4 Kernel replay (informational)

`leanchecker` on each of the 66 modules in the import closure of `ThmD/Proof.lean` (16,028 raw lines), 4 in parallel:
65 exit 0; `SmcBvs.Dist.LemmaX` was killed (exit 137, out of memory). Not repeated (one-job rule). Every declaration
was already checked by the kernel during the build; this step is an extra and gates nothing.

## 2. No extra or hidden assumptions: PASS

### 2.1 Statement comparison against the frozen original

`lean-thm1-original` is `92625225`; `lean-thm2-original` is `cbcc3a41`. Between the two tags only `ThmS/*` files were
added and one import line in `SmcBvs.lean` (0 other files differ, checked in the job), so Theorem 1's tree is
byte-identical at both and `cbcc3a41` is a valid reference build for Theorem 1.

| Main | Signature text, sha256[:16] at `92625225` | at tip `6537ab44` | Elaborated type hash, original | tip | Printed elaborated type | Universe levels | Inst-implicit binders | `Fact` |
|---|---|---|---|---|---|---|---|---|
| `thm_th_dist` | `e12f6316f2b8e693` | `e12f6316f2b8e693` | 1854161630 | 1854161630 | identical | none | none | no |
| `thm_th_dist_window` | `d190e76ff0126607` | `d190e76ff0126607` | 3222651286 | 3222651286 | identical | none | none | no |
| `thm_th_dist_density` | `41d7cf7161be325c` | `41d7cf7161be325c` | 4025442127 | 4025442127 | identical | none | none | no |
| `thm_th_dist_window_density` | `3105b4fa45eef00b` | `3105b4fa45eef00b` | 352534038 | 352534038 | identical | none | none | no |

- **Source text.** `theorem <name> … ` up to `:= by`, byte for byte. The four signatures together hash to
  `a5025fb711ce8d57` at the signed CP1 commit `d8d681e3`, at `92625225`, at `cbcc3a41` and at the tip. So binders,
  constants, hypotheses and quantifier order are unchanged, including the order "`C1` before `L`".
- **Elaborated statements.** My own dump program (`verify_t1s/extras/VT1SDump.lean`), run unchanged in both builds:
  outer binders with their kinds, printed type, structural hash. The two outputs are byte-identical
  (`…-orig.mains.txt` = `…-tip.mains.txt`, 20,226 bytes).
- **Everything the statements unfold to.** Closure of the four mains through types, definition bodies and
  constructors, selected by defining *module* (so a project constant outside the `SmcBvs` namespace could not
  escape): **83 project constants, 169 Mathlib/core constants referenced**. For each: kind, levels, type hash,
  printed type, body hash, safety. Original and tip outputs are byte-identical, module lines included
  (30,797 bytes; no constant even moved file). Same for the six mains (110 constants, 45,376 bytes), which matches
  the guard's count.
- **Hidden context.** `ThmD/Proof.lean` has no `variable` block, no `instance`, no `[Fact …]`; the elaborated types
  have no instance-implicit binder at any depth. The only instance attribute in the closure is
  `attribute [instance] TruthSeq.Px_prob` in `Model/Truth.lean`, a field of `TruthSeq`, in a file that is
  byte-identical to the original.
- The hashes are Lean's 32-bit structural hashes; they are backed by identical printed types and by §2.2.

### 2.2 Nothing weakened through definitions

Text comparison of every declaration of the library, `cbcc3a41` against the tip (comments stripped, whitespace
normalised; my own script, not committed):

- definition-like declarations (`def`, `structure`, `abbrev`, `instance`, `inductive`, `class`): 284 common, **0
  changed**, 0 added, 17 removed. All 17 removed are in `Dist/Transfer*` (`transferBad`, `etaSq`, `gLoss`, `Lval`, …).
  13 moved file with identical text (`LX.Setting`, `LX.Par.M0`, `LX.mn`, `fitCent`, `centMean`, …).
- theorems and lemmas: 978 common; 109 removed (46 in `Dist/Transfer*`, the rest dead code of the cleanup); 5 added
  (`E2_raw`, `window_O1`, `supSize_le_qwin_O1`, `gram_floor_one`, `TS.postProb_split_msharp`); **6 statements
  changed**: `dist1_good` and `D1.dH_sq_good` (O1a), and four helper lemmas in `ThmS/FD/OnGood.lean`
  (`TS.fd_*`, Theorem 2's tree, not in Theorem 1's closure).

### 2.3 O1a's internal hypotheses do not leak

A theorem assumes exactly what its statement says, and the statements are identical (§2.1), so no leak is possible.
For the record, this is where the two new internal hypotheses are discharged:

| New internal hypothesis | Where it is supplied | From which existing assumption |
|---|---|---|
| `dist1_good`: `∀ j, MemLp (fun x => x j) 2 (tr.Px n)` | `ThmD/Proof.lean:156`, argument `(hL2 n)` | `hL2`, already a hypothesis of the frozen `thm_th_dist_window` statement (it was needed by `ldes_window` before O1a) |
| `dist1_good`, on `G`: `∫ (a + u ⬝ᵥ x)² ∂Px ≤ 2/n * Σᵢ (a + u ⬝ᵥ Xᵢ)²` for `supSize u ≤ 2s + ⌈32t/log n⌉₊` | `ThmD/Proof.lean:149–151`: `E2_raw (hL2 n) (hvar n) hE2 a u (supSize_le_qwin_O1 …)` | `hE2` is clause (ii) of `DesConclusions` from `ldes_window` on $\mathcal E^+_{\rm des}(q_n(M))$, which the old proof discarded; `hvar` is in the frozen statement; the window step uses $16\le M_{0\star}$, $M_{0\star}\log n\le t\le\sqrt n$, $t\le M\log n$, all already in the proof |
| `thm_th_dist` → `thm_th_dist_window` | `ThmD/Proof.lean:293`: `hSG.memLp_two`, `hSG.var_pos` | fields of `SubGaussian` (A4, "every predictor has positive finite variance"), in the unchanged `Assumptions/Basic.lean`; this line is unchanged from the original |

### 2.4 Witnesses and onsets (the condition of the O1a approval)

Unchanged, read in the diff of `Dist1.lean` and `ThmD/Proof.lean` and confirmed by §2.2:
$C_\star=\sqrt{C_X^2+C_X/2+1+C_T}$ with $C_T=4(34(A+9)+2)$ kept as slack; $M_{0\star}=\max\{M_0,2s\}$;
$n_{0\star}=\max\{n_X,1600\}$; $C_1=33/C_\star^2$; $c_H=1/(4C_\star^2)$; $M_0=\max\{1,C_\star^2M_{0\star}\}$;
$N(M)=\max\{n_{0\star},n_B,N_6,N_R,N_M(M)\}$; $n_0=\max\{N(M),n_{c,1},n_{c,2}\}$. `LemmaX.lean`, `ThmD/Numeric.lean`
and `ThmD/Companion.lean` are byte-identical; `LX.Par.C`, `LX.Par.M0`, `LX.Par.n0`, `exists_n0`, `nB`, `c2`, `cD` have
identical text.

## 3. Follows the shortened proof: PASS

Skeleton of T1's CP-B proof (`LEAN_HANDOFF.md` §2, ten steps) against the Lean I read:

| Paper step | Lean, role confirmed by reading | Verdict |
|---|---|---|
| 1 Scale reduction (`lem:B-scale`), applied once | `TruthSeq.affine`, `postProb_affineY`, `exceptional_affineY`, `iidLaw_affine`, `S0_affine`, `dH_affine`; `Proof.lean:93–121` and the inclusion `:181–245` | same |
| 2 Window and range (`lem:B-window`) | `qwin`, `mcut`, `Cq`; `exists_window_onset`, `exists_onset_six`, `exists_onset_design` | same |
| 3 Design event $\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$, probability $5p\,e^{-c_2n/L^4}$, (E), (C), (ND) | `E1`, `E2`, `Edes`, `E0`, `EdesPlus`, `ldes_window` (`Design/BR.lean:407`): bound `5 * p * exp(-(c2*n/L^4))` and `DesConclusions` | same |
| 4 Fixed-design lemma, Steps 1–7, four model classes | `lemmaX`; classes `EH` (above $m$), `EM` (between), `EF` (far), good models, in `LX.postProb_bad_le`; probability union in `LX.lemmaX_setting` | same; Step 3 see 3b |
| 5 Transfer lemma | gone; `E2_raw`, `window_O1`, `supSize_le_qwin_O1` | see 3a |
| 6 Hellinger bound and in-sample identity (`lem:B-hell`) | `dH_sq_le`, `H_id`, used in `D1.dH_sq_good` | same |
| 7 Contraction bound (`prop:B-contract`): four events, one union bound | `dist1_good`: design set `G`, $\mathcal I_t$ (`Ibad`), $\mathcal H_t$ (`FH`, Fubini over `G₁`), constant-$y$ null set; $2e^{-t}+2e^{-t/2}\le3e^{-t/2}$ | same as the O1a unit |
| 8 Constants; proof of Theorem 1, Steps 0–5, once at $\bar s=s$ | `thm_th_dist_window`, `thm_th_dist`; one application of `dist1_good s` | same |
| 9 Note 3 (each clause alone) | `density_failure_subset`, the two `_density` mains | same |
| 10 Notes 5, 8; Corollary 2(i) | no Lean counterpart, as at the frozen original | as the handoff says |

The branch's `HANDOFF_MAP.md` (21 rows for Theorem 1) agrees with this reading; I found no row that misstates a role.

### 3a. Transfer lemma: the Lean follows O1a. Accepted.

`LEAN_HANDOFF.md` §2 row 5 says "it stays", and `A1_thm1.tex` on main still has `lem:B-aux-transfer`; §10 of the same
note records the owner's approval of O1a and that the paper's O1a unit is in `tex_wp/O1a/`. I compared the Lean with
that unit (`tex_wp/O1a/T1_contraction.tex`):

| O1a unit | Lean |
|---|---|
| setting adds "every $\operatorname{Var}(x_j)$ positive and finite" | `MemLp … 2` on `dist1_good`; positivity is used only in `E2_raw` (the caller), as the unit's remark `T1s:rem-sm` says |
| second event is $\mathcal E_{\rm des}(q)$, design only, no probability bound | the E₂ inequality is a clause of the design set `G`; the remainder is $P(X\notin G)$ |
| pointwise: `lem:B-hell`(a), $\min\{1,z\}\le z$, $E_x\Delta^2\le\frac2n\sum_i\Delta(x_i)^2$ on $\mathcal E_2(q)$, then (b) | `D1.dH_sq_good`: `dH_sq_le`, `min_le_right`, `hE2`, `H_id`; same three terms $C_X^2+1+C_X/2$ |
| centring $a'=a+u^\top Ex$, $w_j=u_j\,\mathrm{sd}(x_j)$ | `E2_raw`, the same substitution, through `integral_shift_sq` |
| union $2e^{-t}+2e^{-t/2}\le3e^{-t/2}$; $C_T$ kept, "as $C_T\ge0$" | the same budget; `hCT0`, `nlinarith [mul_nonneg hCT hq]` |
| window: $|\operatorname{supp}u|\le\min\{p,s_0+m_n(t)\}\le q$ | $|\operatorname{supp}u|\le2s+\lceil32t/\log n\rceil\le q_n(M)$ (`D1.supp_card_le`, `window_O1`) |

The last row is the only difference: a different, equally valid bound on the same support, recorded in the unit's own
remark `T1s:rem-sm` and in `PAPER_DELTA.md` row SH-O1a. Same event, same role.

### 3b. Step 3 of the fixed-design lemma (models larger than $m$): compliant.

| | Paper (`A1_thm1.tex`, Step 3) | Lean (`LemmaX/SizeTail.lean`) | Match |
|---|---|---|---|
| Statistic | $\mathsf H_t=\sum_{S\in\mathcal M_1}w(|S|)\,\mathsf m_{b_-}(S;\mathsf y)/\mathsf f(\mathsf y)$ | `Nm` $=\sum_{S\in\Omega,|S|>m}\varpi(S)\,m^c_{b_-}(S)/f_0$, with $\varpi\propto w$ | same, up to the prior's normalising constant |
| Event | $\mathcal L_1=\{\mathsf H_t\le e^t2^{-m}\}$ | `F1ev` $=\{N_m\le e^t\,\varpi(|S|>m)\}$; $\varpi(|S|>m)\le\varpi(S_0)\,2(2p)^{s_0}2^{-m}$ applied afterwards (`prior_tail_le`) | same Markov event; Lean's threshold is the exact mean, so its event is inside the paper's |
| Probability | Markov, $P(\mathcal L_1^c)\le e^{-t}$ | `F1_prob`, Markov from `lemNum` ($E N_m=\varpi(|S|>m)$), $\le e^{-t}$ | same bound |
| Envelope | $\Pi(\mathcal M_1)\le\sum\mathsf q(S)/\mathsf q(S_0)$ with $b_-\le\hat b\le b_+$ on $\mathcal Z_t$ | `thmTa` on `Bev` (the same sandwich, from `NoiseCons.E2`) | same |
| **Denominator** | $\mathsf q(S_0)\ge w(s_0)(n+1)^{-s_0/2}(2\mathsf x)^{-\bar a_n}$, then $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$ | `lemDenRho`: $m^c_{b_+}(S_0)/f_0\ge D_{S_0}^{-1/2}c_{\rm IG}\,n^{-1/2}e^{-\Lambda''}$, by restricting the inverse-gamma integral to $v\in[1,1+n^{-1/2}]$ | **differs** (the documented sub-lemma) |
| Noise input | (2a) on $\mathcal Z_t$ | `NoiseEv.N1`, `NoiseCons.E1`, `.E2` | same event |
| Conclusion | $\Pi(\mathcal M_1)\le e^{-t}$ on $\mathcal Z_t\cap\mathcal L_1$ | `sizeTail_det`: $\le e^{-1.5t}$ on `NoiseEv` ∩ `F1ev` | Lean's is stronger |
| Role | first of the four classes; $e^{-t}$ in the probability union | slice `EH` in `postProb_bad_le`; `F1_prob` in `lemmaX_setting` | same |

Event, bounds and role match. The denominator lower bound is a deterministic inequality on the same event: it adds no
event, no class and no union term. Its cost is one onset clause ((g) of `LX.Par.n0`, where the paper spends
$t\ge5+\bar{\mathsf B}$ in $M_X$), inside existential constants. `STEP3_NOTE.md` describes this correctly, with one
refinement recorded in N3. HQ's condition is met.

### 3c. Constants: accepted.

Lean's $C_X$ = `LX.Par.C` and $C_T=4(34(A+9)+2)$ differ from the paper's 10,344 and $4[34(A+7)+8]$; the statements
are existential in $c_H$, $M_0$, $C_1$, $n_0$. I did not recompute the numerical values in `LEDGER.md`.

## 4. Issues

**Blocking: none.**

**Non-blocking.**

- **N1 (verifier's job).** Job 3164903 ends in Slurm state `OUT_OF_MEMORY` because one `leanchecker` process of my
  optional step 6 was killed. All gating steps had exited 0 before it. One module (`SmcBvs.Dist.LemmaX`) therefore
  has no separate kernel replay. Running the replay 2 at a time would avoid it.
- **N2 (paper side, not Lean).** Main's `A1_thm1.tex` and the handoff table still carry the transfer lemma; the Lean
  follows `tex_wp/O1a/`. Until the O1a unit is integrated, paper and Lean differ at step 5. When it is integrated,
  keep the remark `T1s:rem-sm`, which is what reconciles the two support windows.
- **N3 (wording of `STEP3_NOTE.md`).** "The same event H_1" is true up to normalisation and threshold: Lean's
  threshold is $e^t$ times the exact mean, the paper's is $e^t2^{-m}$; and Lean concludes $e^{-1.5t}$, not $e^{-t}$.
  Inside the lemma Lean also keeps the working proof's numbers where the paper differs ($P(\mathcal Z_t^c)\le5e^{-t}$
  against $4e^{-t}$; good models $3e^{-t}$ against $4e^{-t}$; totals $6e^{-t}$ and $7e^{-t}$ against $7e^{-t}$ and
  $6e^{-t}$). All were so at the frozen original and all end in the same $e^{-t/2}$, $2e^{-t/2}$.
- **N4 (slack left by O1a, by design).** `dist1_good` keeps $C_T$, $\max\{M_0,2s\}$ and $\max\{n_X,1600\}$, which its
  proof no longer needs. This is the approved "no witness moves" choice. The module docstring of `Dist/Dist1.lean`
  still says "(O1a, hedge branch …)".
- **N5 (layering).** `Dist/Dist1.lean` imports `ThmD/E2Raw.lean`, although only `ThmD/Proof.lean` uses its lemmas.
- **N6 (guard).** `statement_guard.sh` selects the closure by the name prefix `SmcBvs`; selecting by defining module
  is stricter. Today both give the same 110 constants.
- **N7 (scope).** Corollary 2(i) has no Lean main in this tree, as at the frozen original; "Theorem 1 with
  Corollary 2(i)" is verified here for the four Theorem 1 mains only.

**Verifier's own deviation from the NOTS rules.** Three of my first status polls were less than 5 minutes apart
(13:17:22, 13:17:58, 13:20:03 CST). Later polls ran every 5.5 minutes from one loop, one connection at a time. No
other rule was broken: one job, submitted through `nots_submit.sh`; nothing written outside
`/scratch/fb31/smc_lean/verify_t1s/`; no `touch`; shared toolchain and packages read only; no desktop or Owls build.

## 5. Evidence index

| What | Where |
|---|---|
| Main log | `/scratch/fb31/smc_lean/verify_t1s/logs/vt1s-3164903.out` (Slurm: `vt1s-3164903.slurm.out`) |
| Cold build log (tip) | `…/vt1s-3164903-check_build.log`; original: `…/vt1s-3164903-orig_build.log` |
| Elaborated mains, tip and original | `…/vt1s-3164903-{tip,orig}.mains.txt` (sha256 `c38f8c9a…`, identical) |
| Statement closure, Theorem 1 mains | `…/vt1s-3164903-{tip,orig}.thm1.txt` (sha256 `aafdd9de…`, identical) |
| Statement closure, six mains | `…/vt1s-3164903-{tip,orig}.six.txt` (sha256 `dd20d622…`, identical) |
| Diffs (all empty) | `…/vt1s-3164903-diff.{mains,thm1,six}.txt` |
| Axioms and scans | `…/vt1s-3164903-{tip,orig}-ax.log`, `…-all.log` |
| Guard's dump at the tip | `…/vt1s-3164903-guard-elab_now.txt` |
| Kernel replay | `…/vt1s-3164903-lc/_exits.txt` |
| Job script and extras | `/scratch/fb31/smc_lean/verify_t1s/vt1s_job.sh`, `verify_t1s/extras/VT1S{Dump,Ax,All}.lean` |
