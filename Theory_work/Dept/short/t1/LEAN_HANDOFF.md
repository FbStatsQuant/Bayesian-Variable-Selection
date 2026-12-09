# Lean handoff note: shortened proof of Theorem 1 + Corollary 2(i) (Team T1)

Version 1.0, 2026-12-09 (final, inside CP-B; `THM1_SHORT.md` section 7). From the T1 orchestrator to the Lean Dept.
Team T1 built nothing in Lean: every Lean figure of sections 2 to 4 is from reading the files as text (import closure
exact; declaration-level counts by name matching); the built figures are the Lean Dept's (section 10). The audits behind
the note are in `Theory_work/Dept/short/t1/audit/` (`ZA_assembly.md` 1d, `ZB_core.md` 1c and 4,
`ZC_design_transfer.md` 1c, `U_usage_ledger.md` 4, `U_usage.tsv`, `ASTRA_CPA_review.md` findings 1 and 4).
**What changed since version 0.9: section 10 (final state), and section 5 is settled by the owner's decision.**

## 1. The one thing to know
**The shortened paper proof is the same proof, and the existing Lean proof already has its shape.** HQ signed a
"same proof, only shorter" plan: same strategy, events, model classes, lemmas, union bounds; statements, assumptions and
constants frozen. So:
- The four signed Lean mains of Theorem 1 (`thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`,
  `thm_th_dist_window_density` in `ThmD/Proof.lean`) keep their statements, token for token.
- **No Lean change is needed for the Lean code to prove the shortened paper proof's theorem.** The code on `main`
  (tag `lean-thm1-original`) remains a valid formal proof of the signed statement. What the paper removes is what Lean
  never had: the second and third copies of the assembly, the restated inputs, the support lemma, the joint-bound
  lemma, the older density-only proposition as a separate proof.
- What is left for Lean is **cleanup** (§4) and **two recorded differences between the paper and Lean** (§3), each of
  which the Lean Dept may either document or remove.

## 2. Skeleton of the shortened paper proof, and where each step lives in Lean
Paper units are the new tex files under `Theory_work/Dept/short/t1/tex/` (being written tonight; labels of the lemmas
are unchanged from the present appendix).

| # | Paper step (unit; label) | Lean (`Lean/SmcBvs/`) | Change in the paper | Lean delta |
|---|---|---|---|---|
| 1 | Scale reduction (`T1_scale_hell.tex`; `lem:B-scale` (a)–(f)) | `Scale/Basic.lean`; used in `ThmD/Proof.lean` l.176–243 | wording only; applied once | none required; optional L2 below |
| 2 | Window and range (`T1_design.tex`; `lem:B-window`) | `ThmD/Numeric.lean`, `ThmD/Companion.lean` | wording | none |
| 3 | Design event $\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$, probability $5p\,e^{-c_2n/L^4}$, Gram floor, (E), (C), (ND) (`T1_design.tex`; `lem:B-aux-subg`, `prop:B-conc` (a)–(g), `lem:B-des`) | `Design/B1.lean`, `B2.lean`, `BR.lean`, `LDes.lean`; `LinAlg/*`; `Probability/SubExp.lean` | statement given once instead of three times; proofs unchanged; $c_1=1/576$, $c_2=10^{-5}$, $g_0=c_\psi/8$ unchanged | none |
| 4 | Fixed-design lemma: Steps 1–7, four model classes (`T1_core.tex`; `lem:B-aux-core`, `lem:B-aux-ridge`) | `Dist/LemmaX.lean` and `Dist/LemmaX/*` (6,301 lines); `Posterior/*`, `Prior/*`, `Probability/ChiSquare.lean`, `Gaussian.lean` | stated at unit noise and $\kappa_0=\frac12$ only (Lean already is); wording; **constants as in the tex** | none required; see §3.1, §3.2 |
| 5 | Transfer lemma (`T1_contraction.tex`; `lem:B-aux-transfer`) | `Dist/Transfer.lean` and five subfiles (1,306 lines, Theorem-1-only) | wording. **It stays** (decision of tonight); see §5 | none |
| 6 | Hellinger bound and in-sample identity (`T1_scale_hell.tex`; `lem:B-hell`) | `Hellinger/Basic.lean`, `Hellinger/Reduction.lean`; `Dist/Dist1/Pointwise.lean` | wording | none |
| 7 | Contraction bound: conditioning, measurability, the four events, one union bound (`T1_contraction.tex`; `prop:B-contract`) | `Dist/Dist1.lean` (`dist1_good`) with `Dist1/{Noise,Numeric,Pointwise,Prod,Meas}` | stated at unit noise, $t\le\sqrt n$; the pointwise step is one isolated paragraph | none |
| 8 | Constants; proof of Theorem 1, Steps 0–5, applied once at $\bar s=s$ (`T1_thm1.tex`) | `ThmD/Proof.lean` (`thm_th_dist_window`, `thm_th_dist`) | **one proof instead of three**; the content of the old exceptional-set lemma is carried inside it | none: Lean never had the extra copies (`dist1_good s` is already taken at `s`) |
| 9 | Note 3 (each clause alone; density-only form) | `density_failure_subset`, the two `_density` mains | three lines | none |
| 10 | Notes 5, 8; Corollary 2(i) | not formalised (as before) | shortened | none |

## 3. Differences between the paper and Lean that this campaign makes visible (none created by it)

### 3.1 Three numerical witnesses for the existential constants (HQ ruling D0: record all three)
The signed statement is existential in $c_H$, $M_0$, $C_1$, so each of the following is a valid witness; they are not
equal.
- **Paper tex (the signed baseline of the shortened proof):** constants of `A0i_cited_proofs.tex` l.408–419
  ($C_{X,1}=3A+5$, …, $C_X=\max\{4(71+C_{X,3}+C_{X,5}),C_{X,7}\}$). At $A=c_\psi=\bar\kappa=1$ (so $\mathsf B=2$,
  $\mathsf B'=16$): $C_{X,3}=275$, $C_{X,5}=2240$, **$C_X=10{,}344$**. Onset $n_X$. $C_T=4[34(A+7)+8]$.
- **Signed working proof (`THM1.md` through the pinned `X.md`, l.33–38):** $C_P=344$, $\Lambda=2752$, **$C=12{,}672$**
  at the same inputs; onset $\max(n_0,n_T)$ with a separate transfer onset.
- **Lean:** `Dist/LemmaX/Constants.lean` follows `X.md` §0 (its header says so: $C_d=34$, $b_\pm$, $\kappa$, $c_{\rm IG}$,
  $c_\sharp$), so Lean's fixed-design constant is `X.md`'s, not the tex's; and Lean's transfer constant is
  $C_T=4[34(A+9)+2]$ (reviewer's reading of `Dist/Dist1/Numeric.lean`), which differs from both. **Please confirm the
  exact Lean values** and write them here for the final note.
- $C_\star=(C_X^2+C_X/2+1+C_T)^{1/2}$, $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $C_1=33/C_\star^2$ have the
  same formulas in all three; the numbers differ through $C_X$ and $C_T$.
- **Options for Lean:** (i) keep Lean's witness and state the difference in the module docs (no code change; this is
  what HQ's ruling assumes); (ii) re-point `Constants.lean` to the tex's formulas so that paper and Lean agree
  numerically (a change inside the shared `LemmaX` tree that `ThmS/FD` also uses; needs a build; not asked for).

### 3.2 Step 3 of the fixed-design lemma (models larger than $m$)
- Paper (`A0i` l.532–561, kept in `T1_core.tex`): first-moment bound with the mixture density, then the elementary
  inequality $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$; no window argument, no $c_{\rm IG}$.
- Lean: follows `X.md`'s route through [P1] `thmTa`, `Bev`, `lemDenRho`, with the window of `LemmaX/DenAux.lean` (230
  lines) and the `P1`/`P1Aux` wrappers.
- Same event, same bound, two derivations of the denominator. **Options:** (i) keep Lean's (document); (ii) rewrite
  Lean's Step 3 from the paper's text: about −350 Lean lines on Theorem 1's side by the audit's estimate, but
  `ThmS/FD/SizeTail` uses `LX.thmTa` and `LX.lemNum`, so it touches Theorem 2's tree. A Lean Dept decision; not needed
  for correctness.

### 3.3 Paper statements now equal to what Lean always had
Unit noise and $\kappa_0=\frac12$ in the fixed-design lemma and the contraction bound; one application at $\bar s=s$
instead of maxima over $k\le s$ (the tex constants make these equal: $C_X$ does not depend on $\bar s$; $M_X$, $n_X$ are
nondecreasing in it). No Lean change.

## 4. Lean cleanup list (optional; none is needed for correctness; every item must leave `check.sh` final mode green)
Lean length now: import closure of `ThmD/Proof.lean` = 65 files, 17,694 lines; 13,830 of them (78%) are also in
Theorem 2's closure; 3,864 lines in 15 files are Theorem-1-only.

| ID | Where | What | Est. lines | Shared with `ThmS`? |
|---|---|---|---|---|
| C1 | whole closure | 48 declarations (413 lines) with no textual reference outside their own body and not a `check.sh` main; list in `audit/U_usage.tsv` (`lean_decls`, zero-reference rows). Textual evidence only: confirm with an unused-declaration check | ≈ 400 | mostly shared files |
| C2 | `ThmD/Proof.lean` l.105–121 vs `ThmS/Reduce.lean` l.91–106 | `BoundedSNR` of the affine truth proved twice → one lemma in `Scale/Basic` | ≈ 17 | yes |
| C3 | `ThmD/Proof.lean` l.176–243 vs `ThmS/Reduce.lean` l.113–125 | scale pull-back of the failure set written by hand → reuse `postProb_scaleY` / `exceptional_scaleY` | ≈ 40 | yes |
| C4 | `ThmD/Proof.lean` l.73–85 | `le_trans (le_max …)` ladder → `max_le_iff` | ≈ 9 | no |
| C5 | `ThmD/Numeric.lean` | three onset lemmas and a single-use helper → merge; Mathlib asymptotics | ≈ 30 | `exists_onset_design` is shared |
| C6 | `Size/Tail.lean` (9 lines, no declarations); `ThmD/Statement.lean` (doc only); `ThmD/NonVacuity.lean` (308, outside every main's closure) | delete the placeholder; fold the doc; keep or exclude NonVacuity from the length count | 9 + 25 | no |
| C7 | `Posterior/GaussInt.lean` vs `Probability/Gaussian.lean` | the diagonalisation machinery twice | ≈ 60 | yes |
| C8 | `LemmaX/Moment.lean` l.1188 vs `Gaussian.lean` l.400 | `continuous_quad` twice | 5 | yes |
| C9 | `Probability/ChiSquare.lean` l.261–285 vs 368–400 | Laurent–Massart tails and Gamma tails: derive one from the other | ≈ 40 | yes |
| C10 | `LemmaX/Moment.lean` l.589–646 | subadditivity of $x^\lambda$ and Jensen: Mathlib has them (names to confirm) | ≈ 25 | yes |
| C11 | `Design/B2.lean` l.443–628 vs `LinAlg/Net.lean` | B2 wraps the generic net lemmas | ≈ 40 | yes |
| C12 | `Design/LDes.lean`, `LinAlg/SpectralCore.lean`, `Proj.lean`, `Scale/Basic.lean`, … | ≈ 260 lines of declarations unreachable from all six mains (list in `ZC_design_transfer.md` §1c); overlaps C1 | (in C1) | yes |

Estimated total: ≈ 800–1,200 lines (5–7% of the closure), almost all in files Theorem 2 shares. The paper's main cut
(one assembly instead of three) has no Lean counterpart because Lean was written that way.

## 5. A decision still open: the transfer lemma (option O1a/O1b; the owner decides in the morning)
The paper keeps the transfer lemma tonight. The alternative (the design event $\mathcal E_2$ gives the
sample-to-population step with zero remainder) is drafted as an uncounted unit, `tex/T1_alt_E2.tex`; spec in
`CPA_PLAN.md` §11. **A sizing request for the Lean side of that option was sent to you at about 22:45 CST** (the
contraction lemma `Dist/Dist1.lean` l.77–91 would gain hypotheses; its caller `ThmD/Proof.lean` l.61, 141–153 changes;
`E2` of `Design/B2.lean` l.279 must be transported to a raw affine draw; `Dist/Transfer*`, 1,306 lines, would leave
Theorem 1's closure). HQ needs your estimate (new lines, deletable lines, whether `ThmS` is touched, risk, build time)
for the owner's decision. Do not implement it without the owner's go.

## 6. Paper labels that move or go (for Lean comments and docs)
- Removed tonight from the shared appendix, by owner decision, on branch `dept/theory-a1-short`: the older
  misspecification branch (`A0h_proof_M.tex`, `A0a_setting.tex` l.161–245: `thm:th-mis`, `cor:th-many`, `lem:B-pop`,
  `lem:B-red`, `lem:B-aux-below`, …), with redirects to `A3:M0`, `A3:R`; Team T2 removes the older selection branch
  (`thm:th-select`, `lem:B-floor`, …). Lean comments that name these labels are redirected in those commits
  (comment-only edits).
- Going in Theorem 1's rewrite: `A0f_proof_D.tex` (`lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as`), the older
  Proposition `thm:th-dist` (it becomes note 3), `A1:lem:support`, `A1:lem:joint`, `A1:sec:inputs`. Lean docs that cite
  the working proofs ([PD] Lemma D-3.1, [D12], [X]) are archival and stay.
- Unchanged labels: `lem:B-aux-core`, `lem:B-aux-transfer`, `prop:B-contract`, `eq:B-contract`, `lem:B-des`,
  `prop:B-conc`, `lem:B-scale`, `lem:B-hell`, `lem:B-window`, `lem:B-aux-*`.

## 7. What must not change
The six signed mains and their statements; `check.sh` final mode (0 sorry/admit/native_decide/axiom; `#print axioms` of
the mains = [propext, Classical.choice, Quot.sound]); anything in the shared modules that `ThmS` uses, without a check
on Theorem 2's side; build rules (NOTS through the Lean Dept, at most 2 jobs / 32 cores for both teams; Owls only
through the Lean Dept's queue and script).

## 8. Asked of the Lean Dept
1. Confirm §1: that no Lean change is required for the existing code to stand as the formal proof of the shortened
   paper proof, and re-run `check.sh` on the current tree so that CP-B can quote a fresh green result (commit and
   output).
2. Fill in Lean's exact constants for §3.1.
3. The sizing of §5.
4. Say which cleanup items of §4 you take, and in what order. T1 has no Lean prototype and pushes nothing to Lean
   branches.

## 9. Lean Dept's answers so far (2026-12-08, about 23:40 CST)
- `lean/thm1-short` is the Lean Dept's main line for the cleanup; Team T1 does not push to it. Option O1 is not merged
  there (HQ).
- The Lean Dept's SHORT lead is sizing O1a as a built hedge on `lean/thm1-short-o1`, under HQ's order: first a text
  estimate with confidence, then built numbers; the report answers the five sizing questions and goes to HQ, the Lean
  Dept manager and T1.
- The three $C_X$ witnesses are being recorded in `Lean/tasks/SHORT/LEDGER.md`.
- The Lean Dept is ready for the final handoff at about 05:00 CST.

**Second answer (about 00:10 CST, 2026-12-09), Lean Dept manager:**
- **§1 confirmed:** "your reading matches ours": the Lean on `main` already has the shortened shape and the four signed
  mains are unchanged.
- **`check.sh`, final mode:** the last full pass is HQ's own fresh-clone NOTS run (job 3143854) at `lean-thm2-original`
  = `cbcc3a41`, i.e. `main`'s Lean: CHECK PASSED, all six mains on [propext, Classical.choice, Quot.sound]. A fresh run
  on the current short tip (Lean code identical to `main`) is running as the prep lead's NOTS baseline job; its commit
  and output will be sent for CP-B when it finishes. **Until then CP-B quotes job 3143854 only.**
- **Constants (Lean's exact $C_X$ = `LX.Par.C`, and $C_T$), the O1a sizing and the §4 items:** the SHORT lead replies
  directly. The Lean Dept takes every §4 cleanup item that verifies.
- **§3.2, Step 3:** the Lean Dept recommends keeping Lean's Step 3, with a note the verifier can see: aligning it with
  the paper saves only about 50–90 net lines (Theorem 2's tree needs the subtree anyway) and costs a 6–9 h rebuild. HQ
  has the recommendation. (This corrects the audit's estimate of about 350 lines in §3.2.)

**Third answer (about 00:20 CST), the Lean Dept's SHORT lead: sizing of option O1a, from reading the code** (built
numbers to follow; full text `Lean/tasks/SHORT/O1/SIZING.md` on `origin/lean/thm1-short-o1`):
- **Third witness, exact** (SHORT lead's fourth answer, about 00:30 CST; also in `Lean/tasks/SHORT/LEDGER.md` on
  `lean/short-cleanup`): Lean's $C_X$ = `LX.Par.C` $=\max\{4(2C_d+4+C_P+\Lambda),C_v\}$ (`Dist/LemmaX/Constants.lean` l.116),
  with $C_d=34$, $C_x=34(A+1)+2$, $C_{A'}=4A+6$, $C_P=34C_{A'}+4=136A+208$, $\Lambda=\max\{32C_x,8C_P,8(M+M'),48/\log2\}$,
  $C_v=2(\bar b+5+C_Q+6)$, $C_Q=C_P+2\sqrt{2C_x\Lambda}+\Lambda$, $\bar b=0.04(M+1)$. When $8(M+M')\le8C_P$:
  $\Lambda=8C_P$ and $C_X=7776+4896A$, i.e. **12,672 at $A=1$** (it needs $M+M'\le C_P=344$ at $A=1$; here $M$, $M'$ are
  Lean's bounds on $\sum\mu^2/n$ and $\sum\theta^2/n$). This is the value of the signed working proof (`X.md`), not the
  paper tex's 10,344. So for $C_X$ the witnesses are two: paper tex 10,344; working proof and Lean 12,672.
  **$C_T$ in Lean** $=4(34(A+9)+2)$ (`Dist/Dist1.lean` l.94; the same in `Dist1/Numeric.etaSq_le`), 1,368 at $A=1$; the
  paper has $4[34(A+7)+8]=1{,}120$. $C_\star^2=C_X^2+C_X/2+1+C_T$ in both. All accepted differences: the statements are
  existential.
- **Cleanup (§4):** the Lean Dept takes every item that verifies (grep, build, `check.sh` final): C1/C12 split by file
  among three workers (the first commit removes 297 code lines); C2–C6 in a second wave (`Size/Tail.lean` deleted;
  `ThmD/Statement.lean`'s doc folded only if the statement guard allows; `NonVacuity` kept, outside the closure);
  C7–C11 in the second wave; plus Team T2's items (import pruning, about 3.6k lines off Theorem 2's closure).
- **Step 3 (§3.2): decided by HQ: Lean keeps its Step 3**, with a verifier-visible note
  `Lean/tasks/SHORT/STEP3_NOTE.md`. Only the true-model denominator sub-lemma differs (Lean's `lemDenRho` with a window,
  against the paper's $\Gamma$ lower bound, A0i l.532–563); the event $\mathcal H_1$, the Markov bound, the envelope and
  the role are the same. Correction to §3.2 and to the table of §2: the paper's Step 3 is in `LemmaX/SizeTail`, and
  `LemmaX/Moment.lean` is the paper's Step 4, done identically. Aligning would save about 50–90 net lines; it is on the
  owner's list as an optional item after the pass.
- **New and changed lines:** about +58 new (a transport lemma from `E2` to a raw affine draw, about 25, small because
  `integral_shift_sq` already exists in `Design/LDes.lean` l.157; a window lemma, about 18; hypothesis pass-through,
  about 11). About −117 removed outside Transfer (`Dist1/Numeric`: `etaSq_le`, `d_succ_le`, about 95; the transfer
  branch of `Dist1`, about 22).
- **Leaving Theorem 1's closure:** `Dist/Transfer*`, 1,108 code lines (1,306 raw); all deletable from the library
  (imported only by `Dist1`, `Dist1.Numeric` and the root). **Net for Theorem 1: about −1,170 code lines** (range
  −1,120 to −1,220), 14,298 → about 13,130.
- **Touched:** not `ThmS` (Theorem 2 delta 0), not `Design/**`, `LemmaX/**`, `Hellinger/**`, `Dist1.{Meas,Prod,Noise}`.
  The six mains are byte-identical. Internally `dist1_good` gains a second-moment hypothesis (`MemLp … 2`) and its
  design clause gains the affine second-moment inequality on supports of size at most $2s+\lceil32t/\log n\rceil$; it
  is no longer distribution-free; $C_T$ stays as slack. `D1.dH_sq_good` changes its hypotheses, not its conclusion.
- **Risk and time:** transport LOW, window LOW–MEDIUM; about 85% chance of a clean build; about 3 h to a desktop
  module pass, then about 2 h for the full NOTS check.
- **Spec against code:** Lean's size clause is $\lceil32t/\log n\rceil$ (not $m_n(t)$), so the Lean chain is
  $2s+\lceil32t/\log n\rceil\le q_n(M)$: same idea, different arithmetic from the paper's corrected chain. The
  transport is about 25 lines, not the 100–200 guessed. The second-moment hypothesis (from A4) is a separate argument.
  `Dist1` l.94–98 and `ThmD/Proof` l.61 do not change under O1a; `Dist1` l.116–127, 175–179, 239, 253–283 and
  `Pointwise` l.59–62, 96–109 do (the budget $3e^{-t}$ becomes $2e^{-t}$, final bound unchanged).

## 10. Final state at CP-B (2026-12-09)
- **Paper units, final:** `Theory_work/Dept/short/t1/tex_wp/` (working proofs' notation), ported to
  `Manuscript/jrssb_draft/appendix/` on `dept/theory-a1-short`. The skeleton of section 2 stands as written. Labels:
  the definition of (E), (C), (ND) keeps `def:B-fd`; the cutoff display is `eq:B-mnt`; the density consequence is
  `T1s:density`; the null constant-response fact is `T1s:null`.
- **Fresh green check:** NOTS job 3157557 (2 h 05 min), `check.sh` final mode PASSED on `lean/thm2-short` @ `1f0895ef`,
  whose `Lean/SmcBvs/` is byte-identical to `main`'s; statement guard passed (15 files, 6 signatures, 110 elaborated
  constants); 9,025 jobs, 0 sorry/admit/native_decide/axiom; the six mains on [propext, Classical.choice, Quot.sound].
  Log `/scratch/fb31/smc_lean/logs/t2short-3157557.out`.
- **Baseline length** (`Lean/tasks/SHORT/BASELINE.md`): Theorem 1 + Corollary 2(i) 14,298 code lines (17,694 raw),
  65 modules; shared with Theorem 2: 11,009 code lines, 50 modules.
- **Checks of the paper text that bear on Lean:** the paper's fixed-design lemma was verified on its merits by a Fable
  who wrote none of it (`CHECK_F3.md` Part A; table A.11 has both witnesses side by side). Section 3.1 stands: two
  witnesses for $C_X$ (paper 10,344; working proof and Lean 12,672 at $A=c_\psi=\bar\kappa=1$) and two for $C_T$
  (paper 1,120; Lean 1,368 at $A=1$).
- **Section 5 is settled: the owner approved O1a on 2026-12-09** (drop the transfer lemma; every constant kept, $C_T$
  stays in $C_\star$ as slack; O1b not approved). Condition: if the Lean build of O1 needs more than tactic-level
  fixes, O1a is withdrawn and the lemma stays. The paper's O1a unit is being written in `tex_wp/O1a/` and is gated by a
  non-author Fable and Astra. **Interface of the paper's proposition under O1a:** `prop:B-contract` takes an integer
  window $q$ with $\min\{p,\,s_0+m_n(t)\}\le q$; the design event $\mathcal E_1\cap\mathcal E_2(q)$ replaces the
  transfer event among the four events; its failure probability stays in the remainder; the setting adds finite
  positive variances. Lean's chain is $2s+\lceil32t/\log n\rceil\le q_n(M)$ with a second-moment hypothesis on
  `dist1_good`: the same idea with different arithmetic. Both are fine for the signed statements, which do not change.
- **Until O1a's gate and build are through, the paper on the integration branch has the transfer lemma.**

