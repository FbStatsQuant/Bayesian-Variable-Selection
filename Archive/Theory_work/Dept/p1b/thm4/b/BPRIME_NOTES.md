# Commit B′: zero-Lean alignments F1–F3 (Pod 4, Theorem 4)

Writer: Opus 5.5 (implementation sub-agent), 2026-12-09. Base `febc8bdb`, branch `theory/p1b-thm4-bprime`. Only
`Manuscript/jrssb_draft/appendix/A6_thm4.tex` changed: 844 → 840 lines, CRLF kept, 45 labels kept. Lean delta 0.
`STEPSTABLE=0 bash Theory_work/Dept/p1b/thm4/tools/lockcheck.sh`: **PASS**, with 62 locked spans checked.

**How length was measured.**
- Source lines: counted in the diff.
- Printed length: I built old and new `main.tex` in scratch copies with pdflatex + bibtex. The new copy had a
  temporary `VanDerVaart1998` bib entry; the repo `.bib` is untouched. Both builds have 172 pages and 0 errors. I then
  compared the vertical position of the first anchor after each edit, using `pdftotext -lineprinter -linespacing 2`.
  One unit is 2pt; a text line is about 12pt.

## F1: Lemma `A6:lem4`(b), proof — CHANGED

- **Old (3 source lines):** the pairing $\{S^+,S^-\}$.
- **New (2 source lines):** the Gibbs-$j$ kernel $P_j$ at $\varphi=1$ moves $S$ to $S\cup\{j\}$ with probability $o_j(S,1)$, else to
  $S\setminus\{j\}$. So $o_j(S,1)=\sum_{S'}P_j(S,S')\mathbf 1\{j\in S'\}$. Since $\pi P_j=\pi$ (Lemma 3, $q_1=\pi$),
  $\pi(o_j)=\sum_{S'\ni j}\pi(S')=\PIP_j$.
- **Printed:** the next anchor, "(c) By (a)", moves up 16pt, about 1.3 lines.
- **Unchanged:** the statement of Lemma 4.
- **Lean it now matches:** `ReversibilityCore.gibbs_row_incl` 1894, `lem4b` 1914; `Invariance.piPost_oProb_sum` 1009.

## F2: Part 5(d), Step 5, normalisation — CHANGED

**Step 5 (old l.680–686 → new l.679–682).**
- Old, 7 source lines including a display: the bound $\E\lvert V_N\rvert^2\le(p+1)(T+1)$ and the explicit
  characteristic-function estimate.
- New, 4 source lines, no display:
  - $\tilde V_N=\Lambda_N(V_N/c)$ with $\Lambda_N:=\mathrm{diag}(1,c/z_T,\dots,c/z_T)$.
  - Step 4 at $a/c$ gives $\E e^{ia\cdot V_N/c}\to e^{-a^\top\Sigma a/2}$, so $V_N/c\Rightarrow Y\sim\mathcal N_{p+1}(0,\Sigma)$ by
    `A6:lemGauss`.
  - $z_T\to c>0$ gives $\Lambda_N\to I$. Slutsky's lemma `\citep[Lemma~2.8]{VanDerVaart1998}`, whose part (ii) holds
    for matrices, then gives $\tilde V_N\Rightarrow Y$.
  - In particular $\E e^{ia\cdot\tilde V_N}\to e^{-a^\top\Sigma a/2}$. The "Pooled" paragraph uses exactly this, so it stays valid
    unchanged.

**Mixed normaliser.** The verifier's caveat is handled by the diagonal matrix, not by one scalar. $\Lambda_N(V_N/c)$ is
exactly the Lean's `rescalePips c (V_N/c, 1/z_T)`.

**Method list (l.9).** I added "Slutsky's lemma `\citep[Lemma~2.8]{VanDerVaart1998}`," on the same source line, so the
source line count stays 1 → 1. The printed paragraph stays at 4 lines.

**Printed:** the next anchor, "Weak convergence and normal laws", moves up 28pt, about 2.3 lines.

**Checks.**
- After the edit, grep finds no `(p+1)(T+1)` in A6.
- $V_N$ (without the tilde) occurs only in Step 5.
- The head `\emph{Step 5 (vector and normalisation).}` is verbatim.

**Citation.** I used the string the manager relayed from `plan/CITE_VERIFY_BPRIME.md`, which is VERIFIED.
- **The bib entry `VanDerVaart1998` was added to `refs.bib` in commit 6f8857ee** (approved by the Theory manager; text from `CITE_VERIFY_BPRIME.md` §C1, without the optional series line).
- No `\CITEPENDING` remains.

**Lean it now matches.**
- `AbstractCltCore`: `scaled_vector_charFun` 1105 (the $a/c$ step), `gaussian_limit` 1092, `inv_inMeasure` 135,
  `rescalePips` 1043, `normalized_charFun` 1125 (Slutsky: `continuous_comp_prodMk_of_tendstoInMeasure_const`),
  `smc_vector_clt` 1147.
- `Part5Bridge`: `fk_vector_clt` 990.

## F3: (P3) and its uses — PARTLY CHANGED

**Changed (uses that need only the upper bound, written now as ≤).**

| Place | Old → new | Source lines |
|---|---|---|
| Part 4 | "has probability $\{1-\pi_0(S)\}^{D}$; …, thus gives" → "has probability $\le\{1-\pi_0(S)\}^{D}$; …, gives" | 3 → 3 |
| The event of Part 4 | $\mathcal K(\mathfrak c,\{1\})=\{\cdot\}^D$ and $\mathcal K(\mathcal C,\{1\})=\{\cdot\}^D$ → $\le$ in both places | 1 → 1 |
| Random calibration (b) | $\P(B_N\mid\mathcal G)=\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}$ → $\le$ | 1 → 1 |

- **Printed:** the anchors after Part 4 ("Best model.") and after the random-calibration paragraph ("(c) follows
  from") do not move.
- **Kept:** the head of "The event of Part 4" (cited by A7) and its pointwise inclusions. The locked display
  `\P(S\notin\Sc)\le\prod_r…` is untouched.
- **Lean it now matches:** `StreamMachine.island_draws_miss_le` 1316, `thm_smc_part4_of_backward` 1339;
  `GlueStreams.hdraw_fixedN` 191, `hdraw_asymp` 205; `RandomGuardBridge.miss_all_bound` 436.

**Unchanged: the (P3) statement (l.243) and its proof (l.266–269).**
- `tools/lockspans.txt` does NOT lock the (P3) line. The locked span "The island makes $D=N(T+L+5)$ draws …" is the
  definition text at l.68, which is untouched.
- Restating (P3) as the miss bound is longer: one line of about 75 printed characters against 55. With the statement
  kept, its iid proof stays.
- Part 4 still derives the ≤ from the iid statement.
- **Registration line:**

  > PD-T4-6 (P3): Lemma `A6:lem2`(P3) states that the $D=N(T+L+5)$ draws from $\pi_0$ of an island are iid $\pi_0$. The
  > Lean formalises only its consequence $\P(\text{no draw}=S)\le\{1-\pi_0(S)\}^D$, by the same conditional argument
  > (`StreamMachine.rule_backward` 858, `rule_island` 1261, `island_draws_miss_le` 1316). Every use in A6 (Part 4,
  > the event of Part 4, random calibration (b)) is now this inequality. The statement of `thm:smc` and the printed
  > constants are unaffected. Accepted as a documented statement-encoding difference; no Lean change.

## Invariants

- Untouched:
  - `thm:smc`, the assumptions and the printed constants (lockcheck: no file outside A6 or the pod folder changed);
  - all 45 labels;
  - the Lemma 4 statement;
  - the A7-cited items `A6:lem2`(P2), `lem4`(a) and the head of "The event of Part 4".
- **Thm 5 live consumers** (`Structure` set, `GlueBackward.drawBackwardHyp`) encode `A6:lem0`, `def-island`, `lem2`
  (P1)/(P2), `lem3`, `lem4`(c), `e-W` and `e-Phi`. None of the edited text is in those statements.
