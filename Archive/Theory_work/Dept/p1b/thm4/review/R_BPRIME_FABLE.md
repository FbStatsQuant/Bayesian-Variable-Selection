# Gating review of commit B′ (Pod 4, Theorem 4)

Reviewer: non-author Fable 5.2. Date 2026-12-09.

- **Commit:** `6f8857ee` on `theory/p1b-thm4-bprime`. **Base:** `origin/main` = `febc8bdb`.
- **Manuscript diff:** `appendix/A6_thm4.tex` (844 → 840 lines) and one new entry in `refs.bib` (`VanDerVaart1998`).
- **Lean:** tag `lean-thm4-original` = `d4274727`. Line numbers of A6 are those of the file at `6f8857ee`.

## 0. Verdict

**PASS-WITH-FIXES.** A6 and `refs.bib` pass as committed: no change to them is required. The one FIX is a docs
id in `b/BPRIME_NOTES.md`.

| Severity | Count | Where |
|---|---|---|
| BLOCKER | 0 | |
| FIX | 1 | D1, docs only (registration id) |
| NIT | 3 | N1, N2 in A6 (optional wording); D2 in the notes |

Correspondence after B′, over the 62 steps of `LEAN_CORRESPONDENCE_B.md` §1:

| Class | After B | After B′ |
|---|---|---|
| SAME | 35 | 37 |
| LEAN FINER | 9 | 9 |
| DOCUMENTED DIFFERENCE | 15 | 16 |
| MISMATCH | 3 | 0 |

F1 and F2 are now SAME. F3 is SAME at its three uses; the (P3) statement is a DOCUMENTED DIFFERENCE once it is
registered as PD-T4-6 (fix D1).

## 1. Pass 1: correctness

### 1.1 F1, Lemma `A6:lem4`(b), l.318–319: correct and complete

- **Row identity.** By (S3)(i) (`02_model_method.tex` l.323–325) the Gibbs-$j$ step moves $S$ to $S\cup\{j\}$ with
  probability $o_j(S,\xi)$ and to $S\setminus\{j\}$ otherwise. The new sentence is that definition at $\xi=1$. Since
  $j\in S\cup\{j\}$ and $j\notin S\setminus\{j\}$, $\sum_{S'}P_j(S,S')\mathbf 1\{j\in S'\}=o_j(S,1)$.
- **Edge case.** If $S\cup\{j\}\notin\Omega$ then $o_j(S,1)=0$ and the step stays at $S$ (proof of `A6:lem3`, l.283–284),
  so both sides are $0$.
- **Invariance.** $\pi P_j=\pi$ is `A6:lem3` at $\varphi=1$ with $q_1=\pi$ (l.23). Then
  $\pi(o_j)=\sum_S\pi(S)\sum_{S'}P_j(S,S')\mathbf 1\{j\in S'\}=\sum_{S'}(\pi P_j)(S')\mathbf 1\{j\in S'\}=\sum_{S'\ni j}\pi(S')=\PIP_j$.
  The exchange of two finite sums is left to the reader, which is acceptable.
- **Statement.** The lemma environment `A6:lem4` is byte-identical to the base (script over all 26 labelled
  environments: 0 bodies differ). Item (a), cited by A7 (In-2), and its proof are untouched.
- **Use.** (c), l.321–322, uses (b) only through $\pi(o_j)=\PIP_j$. Unchanged.

### 1.2 F2, Part 5(d) Step 5, l.679–682: correct

1. **$\tilde V_N=\Lambda_N(V_N/c)$.** With $W_r=z_T/c$ (`A6:e-W`) and $V_N$ of l.673:
   - coordinate $0$: $\sqrt N(W_r-1)=\sqrt N(z_T-c)/c=V_{N,0}/c$, and $\Lambda_N$ has entry $1$ there;
   - coordinate $k\ge1$: $\sqrt N(\widehat{\mathrm{PIP}}_{r,k}-\PIP_k)=V_{N,k}/z_T=(c/z_T)\cdot V_{N,k}/c$.

   So $\Lambda_N=\mathrm{diag}(1,c/z_T,\dots,c/z_T)$ is right for the paper's $\tilde V_N$, and it is defined
   everywhere because $z_T\in(0,1]$ (l.331).
2. **$V_N/c\Rightarrow Y$.** Step 4 gives $\E e^{ia\cdot V_N}\to e^{-c^2a^\top\Sigma a/2}$ for every $a$. At $a/c$ this is
   $\E e^{ia\cdot V_N/c}\to e^{-a^\top\Sigma a/2}$. $\Sigma$ is symmetric positive semidefinite (l.638), so `A6:lemGauss`
   applies with $\Gamma=\Sigma$.
3. **$\Lambda_N\to I$ in probability.** $z_T\to c>0$ in probability (Step 1, l.646) and $x\mapsto c/x$ is continuous
   at $c$. On $\{\lvert z_T-c\rvert\le\delta\}$ with $\delta<c/2$, $\lvert c/z_T-1\rvert\le2\delta/c$. True.
4. **Does Lemma 2.8 cover a random matrix multiplier?** Yes, with no extra step in the paper.
   - The numbered statement (i)–(iii) is for "random vectors or variables". The matrix case of (ii) is stated in
     the text that follows the lemma, as quoted in `CITE_VERIFY_BPRIME.md` C1: "(ii) is also true if every $Y_n$ and
     $c$ are matrices …, simply because matrix multiplication $(x,y)\mapsto yx$ is a continuous operation".
   - The book's reason is joint convergence (its Theorem 2.7(v)) plus the continuous mapping theorem (its
     Theorem 2.3). That is the argument of the Lean (§3, row 48).
   - The paper's parenthesis "(part (ii) holds for matrices)" points at this. Here $Y_n=\Lambda_N$, $c=I$,
     $X_n=V_N/c$, and the limit is $I\,Y=Y$.
   - The hypothesis of the lemma is $Y_n\rightsquigarrow c$. For a constant limit this is convergence in probability
     (Theorem 2.7(iii) of the book). The book's $\rightsquigarrow$ and the paper's $\Rightarrow$ (l.688) agree by its
     Lemma 2.2(ii). Both are standard and need no text.
   - I did not open the book. I rely on the verifier's quote, which agrees with what I know of the text.
5. **"In particular".** $x\mapsto\cos(a\cdot x)$ and $x\mapsto\sin(a\cdot x)$ are bounded and continuous, so
   $\E e^{ia\cdot\tilde V_N}\to\E e^{ia\cdot Y}$, and $\E e^{ia\cdot Y}=e^{-a^\top\Sigma a/2}$ by (G3) of `A6:lemG` (first sentence
   of the proof of `A6:lemGauss`). True. The pointer to (G3) is not printed: NIT N1.
6. **"Pooled", l.684–685: still valid.** It uses only $\E e^{i(a/R)\cdot\tilde V_N^{(r)}}\to e^{-a^\top\Sigma a/(2R^2)}$, which is the
   "in particular" sentence at $a/R$, and then `A6:lemGauss` with $\Gamma=\Sigma/R$.
7. **No remaining use of the deleted estimate.** `(p+1)(T+1)` does not occur in A6. $V_N$ without the tilde occurs
   only in l.673–680. `A6:lem12` (l.732) and random calibration (d) (l.776–778) use $\tilde V_N$ and the conclusion of
   Section `A6:part5`(d) only.
8. **Method list, l.9.** "Slutsky's lemma `\citep[Lemma~2.8]{VanDerVaart1998}`," is added; the sentence parses.
9. **Bib entry.** It equals the text of `CITE_VERIFY_BPRIME.md` C1 without the optional `series` line, in the style
   of `Durrett2019`. The key occurs once in `refs.bib`.

### 1.3 F3, the three bounds: correct

| Line | New text | Check |
|---|---|---|
| 606 | "has probability $\le\{1-\pi_0(S)\}^{D}$" | True: (P3) gives equality, so the bound holds. The next clause and the display l.609 use the bound only |
| 756 | $\mathcal K(\mathfrak c,\{1\})\le\{1-\pi_0(S)\}^{D}$, and $\P(S\notin\Sc\mid\mathcal C)\le\P(B_S^1\mid\mathcal C)=\mathcal K(\mathcal C,\{1\})\le\{1-\pi_0(S)\}^{D}$ | True. The middle equality is the definition of $\mathcal K$ and stays an equality, as it should |
| 772 | $\P(B_N\mid\mathcal G)\le\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}\le\{1-\pi_0(\mathrm{HPM})\}^{N}$ | True. Summability needs the bound only |

- **Nothing downstream needs the equality.** `thm:smc` part 4 (`04_main_results.tex` l.486–488) states bounds.
  Part 5(b) fixed (l.628) already had $\le$. A7 does not cite (P3) or these displays (grep).
- **(P3), l.243 and l.266–268, is kept.** Its statement and proof are unchanged and true.

### 1.4 Scope and locks

- Under `Manuscript/` the commit changes `A6_thm4.tex` and `refs.bib` only. `thm:smc`, the assumptions and the
  printed constants are untouched. Under `Lean/` it changes nothing, and `Lean/SmcBvs/Thm4` at the commit equals
  the tag.
- Labels: 45 in the base, 45 in the commit, the same set. Section heads (37) and `\emph` heads (33) are identical
  and in the same order.
- `ALLOW=Manuscript/jrssb_draft/refs.bib STEPSTABLE=0 bash tools/lockcheck.sh febc8bdb`: **PASS**, 62 locked
  spans. The edit to `lockcheck.sh` adds an opt-in `ALLOW` for one named file; it does not weaken the default.
- HQ's length condition, by source lines: F1 3 → 2, F2 7 → 4, F3 1 → 1 three times. All hold.

## 2. Pass 2: clarity

| Id | Severity | A6 line | Issue | Exact fix (optional) |
|---|---|---|---|---|
| N1 | NIT | 682 | The value of $\E e^{ia\cdot Y}$ is used without its source | old: `are bounded and continuous).` → new: `are bounded and continuous, and $\E\,e^{ia\cdot Y}=e^{-a^\top\Sigma a/2}$ by (G3)).` Same source line count |
| N2 | NIT | 681 | "so $\Lambda_N\to I$" does not repeat the mode of convergence | old: `so $\Lambda_N\to I$, and` → new: `so $\Lambda_N\to I$ in probability, and` |

Nothing else. The new sentences parse, $\Lambda_N$ is a new symbol with no clash, and $I$ is already the identity
matrix in A6 (l.136). In l.606 a reader may ask why "iid" is followed by "$\le$"; it is true and deliberate, and I
ask for no change.

## 3. Correspondence re-check against `d4274727`

I read the proof bodies of every declaration named here at the tag.

| Row | A6 step (new lines) | Lean declarations | Old class | New class | Note |
|---|---|---|---|---|---|
| 17 (F1) | Lemma 4(b), proof (318–319) | `ReversibilityCore.gibbs_row_incl` 1894, `lem4b` 1914; `Invariance.piPost_oProb_sum` 1009 | MM | **SAME** | `gibbs_row_incl` is the paper's row identity, with the same case $S\cup\{j\}\notin\Omega$. `lem4b` uses `(gibbsKer_rev 1 j).invariant`, which is $\pi P_j=\pi$ from Lemma 3, and exchanges the two sums |
| 48 (F2) | Step 5, normalisation (676–682) | `AbstractCltCore`: `scaled_vector_charFun` 1105, `gaussian_limit` 1092, `inv_inMeasure` 135, `rescalePips` 1043, `continuous_rescalePips`, `rescalePips_inv`, `normalized_charFun` 1125, `smc_vector_clt` 1147; `Part5Bridge.fk_vector_clt` 990 | MM | **SAME** | See below |
| 49 | Pooled (684–685) | `pooled_charFun` 1199, `pooled_limit` 1219 | S | SAME | Text unchanged; its input is now the "in particular" sentence |
| 14 (F3) | (P3), statement and proof (243, 266–268) | `StreamMachine.rule_backward` 858, `rule_island` 1261, `island_draws_miss_le` 1316 | MM | **DOCUMENTED DIFFERENCE** (PD-T4-6) | Text unchanged. The Lean declares the miss bound only. Needs fix D1 |
| 37 | Part 4, non-scoring (604–611) | `island_draws_miss_le` 1316, `thm_smc_part4_of_backward` 1339 (`single`, `allIslands`) | DD | DD (D-T4-6); **SAME at the use** | The paper's "$\le$" at l.606 is `island_draws_miss_le`. The display l.609 is the `calc` of `allIslands` |
| 55 | The event of Part 4 (754–758) | `GlueStreams.hdraw_fixedN` 191, `hmiss_fixedN` 172; `RandomGuardBridge.miss_all_bound` 436 | DD (with an F3 note) | DD (D-T4-6, D-T4-11); **SAME at the use** | The F3 note of row 55 is closed: both sides have $\le$ |
| 56 | Random calibration (b) (771–773) | `GlueStreams.hdraw_asymp` 205 | DD | DD (D-T4-11); **SAME at the use** | Both sides bound by $\{1-\pi_0(\mathrm{HPM})\}^{N_{\pi_0}}$ |

**Row 48 in detail.** The Lean's steps, in order, and the paper's:

| Lean (`normalized_charFun`, `smc_vector_clt`) | Paper |
|---|---|
| `scaled_vector_charFun`: the characteristic function of $V_N/c$, from $h$ at $(1/c)\,a$ | "With $a/c$ in place of $a$" |
| `gaussian_limit` for $X=V_N/c$ (l.1135) | "$V_N/c\Rightarrow Y$ by Lemma `A6:lemGauss`" |
| `inv_inMeasure`: $1/z_T\to1/c$ in measure | "$z_T\to c>0$ in probability, so $\Lambda_N\to I$" |
| `continuous_comp_prodMk_of_tendstoInMeasure_const` with the continuous map `rescalePips c`, and `rescalePips_inv` for the limit | Slutsky's lemma, matrix form of (ii); the limit is $I\,Y=Y$ |
| `tendsto_charFun` and `normalLaw_charFun` | "In particular $\E e^{ia\cdot\tilde V_N}\to e^{-a^\top\Sigma a/2}$" |
| `gaussian_limit` again (l.1194), from that characteristic function | not needed: the paper reads $\tilde V_N\Rightarrow Y$ off Slutsky |

- `rescalePips c (x, s)` has coordinates $x_0$ and $(c\,s)\,x_j$. At $s=1/z_T$ it is $\Lambda_N x$. So the paper's
  $\Lambda_N(V_N/c)$ is the Lean's `rescalePips c ((1/c) • V, 1/z)`, as the writer's notes say.
- The second `gaussian_limit` only repackages a convergence in distribution that the Lean already holds inside
  `normalized_charFun` (the term `hn`). It is not a route difference.
- The two estimates of the old paper text (`vector_second_moment_of_horizons` 1027, `phase_perturbation` 707)
  still have no user at the tag. They now have no paper counterpart either.

**Thm 5 live consumers: none affected.**
- The commit changes no Lean file, so `Structure.islandFlowRun`, `concreteDynamics`, `terminalRows`,
  `terminalArray`, `interiorArray`, `stageState`, `islandFlowRun_evidence`, `islandFlowRun_estimate`,
  `island_inclusion` and `Wave4.drawBackwardHyp` (`GlueBackward` 891) are as at the tag.
- The A6 items they encode (`A6:lem0`, `A6:def-island`, `A6:lem2` (P1)/(P2), `A6:lem3`, `A6:lem4`(c), `A6:e-W`,
  `A6:e-Phi`) are byte-identical to the base.
- `concreteDynamics` takes `A6:lem4`(c) as the field `recording_mean` of `Structure.KernelStepHyp` (l.101, used
  at l.134). That field is supplied by `GlueKernel.kernelStepHyp` from `Invariance.piBar_hRec_eq_pipPost` 1022,
  which calls `piPost_oProb_sum` 1009 → `lem4b`. That is the route the paper's (b) now follows.
- None of these declarations mentions `rescalePips`, a characteristic function or the miss event of Part 4 (grep
  of `Structure.lean` and `GlueBackward.lean` at the tag).

## 4. Docs findings

| Id | Severity | File, line | Issue | Exact fix |
|---|---|---|---|---|
| D1 | FIX | `b/BPRIME_NOTES.md` l.87 | The registration line uses the id `PD-T4-F3`. HQ's ruling names PD-T4-4/5/6, and with F1 and F2 aligned only the third is used | old: `> PD-T4-F3 (P3): Lemma` → new: `> PD-T4-6 (P3): Lemma`. HQ then enters PD-T4-6 in its register; PD-T4-4 and PD-T4-5 stay unused |
| D2 | NIT | `b/BPRIME_NOTES.md` l.3–4, 10, 52–53 | Stale: "Only A6 changed", "the repo `.bib` is untouched", "The bib entry is NOT yet in `refs.bib`". The commit adds the entry | Replace by one line: "`refs.bib`: entry `VanDerVaart1998` added in this commit (manager-approved)" |

`LEAN_CORRESPONDENCE_B.md` rows 14, 17, 48, 55 and its §0 counts are superseded by §3 and §0 of this report.

## 5. What was not checked

- No LaTeX build. The printed-length figures (F1 −1.3 lines, F2 −2.3 lines) are the writer's; I checked source
  lines only. I did not check that the new bib entry prints under `apacite`.
- No Lean build. The Lean is unchanged from the tag.
- I did not open van der Vaart (1998); see §1.2 item 4.
- `lean/thm5` was not read. The consumer list is the manager's.
