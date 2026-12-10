# Theorem 4 (`thm:smc`): reduction analysis for the Pod 4 plan (lead theorist, Fable 5.2)

Planning wave, 2026-12-09. Nothing in the paper or in `Lean/` was edited. Read in full: `A6_thm4.tex` (1003 lines),
the statement `thm:smc`, `sections/02` (sampler) and `03` (table of conditions), `B2_result_remarks` (`app:rem-thm4`),
`A7_thm5.tex` l.30–170 and every A6 citation in it, `t4/THM4.md` §§2, 4–6, `Lean/CP1_thm4.md`, `tasks/THM4/PLAN.md`,
`STATUS.md`, `WAVE4_ASSEMBLY.md`, the declaration lists of `AnalyticHelpers`, `AbstractFeynmanKac`, `AbstractCltCore`,
`AbstractStreamCore` (at `origin/lean/thm4` 96fbcd72), `THEORY_HANDOFF_be52dff4.md`, `ASTRA_THM4_SCOUT.md`, `LEAN_MAP.md`.

## Headline (details in §7)

| | TeX lines | Pages | Lean lines |
|---|---|---|---|
| Baseline §A.6 | 1003 | 19.7 (measured; manager's build: pp.128–148, ≈20) | 13,230 integrated + 7,198 draft |
| **Commit A** (zero-Lean, step- and label-stable, lock list intact) | **−70 to −105** | **−1.4 to −2.1** | **0** |
| **Commit B** (Lean-impacting, held until the freeze) | −18 to −25 | −0.35 to −0.5 | ≈0 (0 to +50, wrappers) |
| **FLAG F1+F2** (Gaussian block by Lévy's theorem; Hoeffding cited) | −99 to −105 | −1.9 to −2.1 | 0 net (Lean already does this) |
| **A + B + F1 + F2** | **−187 to −235** (→ 768–816) | **−3.7 to −4.6** (→ 15.1–16.0) | ≈0 |
| OPTION-HQ F4 (one signed Chernoff calculation), not counted | −60 to −75 more | −1.2 to −1.5 | 0 to +25 |

**Main finding.** A6 is not like A3. It cites no §A.1 item and repeats almost nothing from the appendices, and the
signed proof was already compressed by the protocol. Zero-Lean work therefore gives only 7–10%. The two large cuts
are at the level of lemma environments: the Gaussian limit block (l.765–860, 1.76 pp), which Lean has already
replaced by Mathlib's Lévy theorem, and the four tail lemmas of Parts 2–3. Both are on the Lean lock list, so both
are post-freeze decisions. No reduction shortens the Lean: every short route proposed here is one the Lean took
already (PD-T4-1/2/3, HOEFF, per-horizon `lem9`).

**Tags** (manager's amendment and Lean lock list). **A** = passes `stepstable.py` and `lean_cited.txt`: every label,
every lemma/definition environment, every labelled display, every locked head; no proof step dropped. **B** = a
proof step, event, order or internal statement changes, but no lock-listed item is removed or renamed. **FLAG** = a
lock-listed item is removed, merged or renamed. **OPTION-HQ** = a real route decision; not counted.

**Where the numbers come from.** Lines: line ranges of A6 at the branch head. Pages: positions of the headings in
`main.pdf` (`pdftotext`; A6 has not changed since that build, d5167480b): §A.6 runs from p.191.45 to p.211.15 =
19.7 pp, 50.9 lines/page (the brief's 55 lines/page would give 18.2). Savings: estimates from reading, not from a
rewrite; the measured PDF after the write wave is the number to report. Lean lines: `THEORY_HANDOFF` §2, §4 and
`git show origin/lean/thm4:…`.

---

## 1. Where the length is

| A6 lines | Content | Lines | Pages | Lean (lines) | Main length sources |
|---|---|---|---|---|---|
| 1–18 | Heading, `\todo`, self-containment paragraph | 18 | 0.25 | — | resolved `\todo` (3 printed lines) |
| 20–145 | Setting: objects (22–38), Lemma 0 statement (40–51), rounds and records (53–60), Definition island (62–83), reading (M1)–(M3) (85–118), (C1)–(C4) (120–136), conventions (138–144) | 126 | 2.55 | `Statement` 751 (frozen); `ListCatCore` 760 | l.22–38 repeat §2 (`eq:HS`, `eq:score`, `eq:start`, `eq:Mn`); $\mu(g)$ defined twice; (M1)–(M3) are signed text |
| 147–192 | Lemma P, identities `A6:e-pos`, proof of Lemma 0 | 46 | 0.97 | `PosteriorOrderCore` 369, `Positive` 336; Lemma 0 ≈1,000 | $Q_S\ge0$ re-derived (Lean takes it from the baseline `ClosedForm`) |
| 195–249 | Lemma 1 (fresh variates, freezing, product structure) | 55 | 1.05 | `AnalyticHelpers` l.404–614, `AbstractStreamCore` 616 | (b) re-derives a cited fact; the induction of (c) is run again in Lemma 12 |
| 252–293 | Lemma 2 (P1)–(P3) | 42 | 0.68 | `Structure` 2,565 (draft) | (P2) computed twice ($t<T$, $t=T$) |
| 296–349 | Lemmas 3–4 (reversibility, stationary rounds) | 54 | 1.05 | ≈2,000 (`ReversibilityCore`, `Invariance`) | prose |
| 352–427 | Rescaling, Lemma 5, backward functions, Lemma 6 | 76 | 1.40 | `AbstractFeynmanKac` l.1–700 | none of size |
| 430–436 | Part 1 | 7 | 0.15 | `AbstractFeynmanKac` `part1*` | — |
| 439–581 | Part 2: variance (441–458), Hoeffding's lemma (460–468), Lemma 8 (470–489), first tail (491–501), Lemma 9 (503–562), second and third tails, any dependence (564–581) | 143 | 2.85 | `AbstractFeynmanKac` l.700–1430; `AnalyticHelpers` l.26–312 | Hoeffding re-proved (Mathlib in Lean); (c) re-runs (b); three separate optimisations; pooled argument twice |
| 584–657 | Part 3: Lemma 10 (586–629), proof (631–657) | 74 | 1.58 | `AbstractFeynmanKac` l.1430–2130 | four near-identical one-sided cases; union bound again in Part 5 |
| 660–675 | Part 4 | 16 | 0.36 | `StreamMachine` l.1315–1399 (draft) | — |
| 678–698 | Part 5 (a)–(c) | 21 | 0.46 | ≈245 | Borel–Cantelli written out, again at l.923 |
| 700–763 | Part 5(d): Σ, Steps 1–5, pooled | 64 | 1.41 | `AbstractCltCore` 1,242; `Part5Bridge` 1,450 (draft) | Step 5 truncation estimate (Lean uses continuous mapping) |
| 765–860 | Weak convergence, Lemma `A6:lemG` and proof, Lemma `A6:lemGauss` and proof (Steps A–E) | 96 | 1.76 | `gaussian_limit` 6 lines on Mathlib; (G2), (G4), Steps A–E **not formalised** (PD-T4-3) | a standard theorem proved in full |
| 863–938 | Random calibration: spaces, Lemma 12, Parts 1–4, the event of Part 4, Part 5 | 76 | 1.66 | `RandomCalibCore` 256; `RandomGuardBridge` 969 (draft) | list of bounded integrands; second Borel–Cantelli; set-up restated |
| 941–961 | Guarded delivery | 21 | 0.47 | ≈190 | restates S6 |
| 964–1003 | Worst case | 40 | 1.05 | `WorstCaseCore` 1,063; `WorstCase` 1,334 | none of size |
| **1–1003** | | **1003** | **19.7** | | |

Pages inside 584–698 and 147–192 are split by line share; the other boundaries are measured.

---

## 2. Candidate reductions

### Commit A (zero-Lean; Z1–Z6)

| Id | A6 lines | Change | Lines | Risk | Readability |
|---|---|---|---|---|---|
| Z1 | 9–11, 22–38, 138–144 | Remove the resolved `\todo`. Replace the recalled score, prior, start law and $M_n$ by a pointer to `eq:HS`, `eq:score`, `eq:posterior`, `eq:summaries`, `eq:start`, `eq:Mn`, with one sentence fixing "$y$ is the standardised response, $p$ the retained predictors, $F_b=\Phi_b$ of `eq:recursion`". Keep l.36–38 (blocks, graph, $B$; cited by D-T4-4). One copy of "$\mu(g)$"; shorter list of elementary inequalities. | −15 to −17 | Low. The pointer must name every symbol the proof uses ($G_S$, $z_S$, $H_S$, $Q_S$, $w$, $r$, $\gamma_\varphi$, $q_\varphi$). | Neutral: the notation is the statement's. |
| Z2 | 393, 402, 434, 553, 605, 771, 960–961, 966 | Delete audit sentences and symbol notes ("No rate of mixing is used", "No division by the random $z_T$ occurs", "Nothing here conditions on $C$", …). Keep l.635 ("which case holds…"), l.288 (regrouping by slot), l.290 (execution order of (P3), Lean relies on it) and l.1003. | −6 to −8 | Low | Better |
| Z3 | 283–288; 605–606; 923–925; 929 | Arguments written twice. (P2) at $t=T$: keep the paragraph and its regrouping display, refer to the $t<T$ computation for the rest. Lemma 10 (H) lower: by $h\mapsto1-h$, as (B) does. Borel–Cantelli: proved once at l.690–692, pointed to at l.923–925. | −5 to −7 | Low | Better |
| Z4 | proofs in 155–164, 176–192, 233–248, 303–325, 336–348, 383–390, 420–426, 441–458, 478–488, 524–561, 565–581, 597–628, 662–675, 708–759, 879–886, 889–902, 912–938, 943–961, 968–1002 | Wording only: no step, constant or display dropped. Per-unit amounts in §9. | −40 to −67 | Low–Medium: dense text; a non-author must check that every step survives. | Neutral |
| Z5 | 632–635; 135 | **PD-T4-1**: case test "if $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$ … otherwise" (Lean `epsilonStar`). **PD-T4-2**: "the compulsory scoring of the start draws and the independence proposals (S5)". Both requested by the Lean Dept (`THEORY_HANDOFF` §5.2). | 0 | Low. l.135 closes the signed reading paragraph: manager's call (§6). | Better |
| Z6 | 224–231 | Lemma 1(b): environment unchanged; proof becomes "the law of $(X,Y)$ is the product measure; Fubini" in 3 lines, or the citation of Durrett Example 4.1.7 that THM4.md already verified (V1). | −4 to −6 | Low. A proof by citation needs the manager's nod under the amendment. | Neutral |
| **A** | | | **−70 to −105** | | |

Lean impact of Z1–Z6: none. Docstrings and `CP1_thm4.md` quote A6 line numbers; they go stale after any cut
(comment refresh, Lean Dept).

Not in A: l.765–860. If F1 is agreed in principle, compressing 96 lines that will be deleted is wasted work. If F1
is refused, add Astra's 9a (−15 to −25, all of (G1)–(G4) and Steps A–E kept).

### Commit B (Lean-impacting; R1–R3; held until `lean-thm4-original`)

| Id | A6 lines | Change | Lines | Lean impact | Risk |
|---|---|---|---|---|---|
| R1 | 513–522, 541–561 | Lemma 9(b) stated for every horizon $0\le t\le T$ with $k=t+1$. Then (c) is (b) at $t=T-1$ with $h\equiv1$ and $h\equiv0$, because $A_{T-1}=z_T$: two lines for l.557–561. Labels `A6:e-exb`, `A6:e-exc` stay; display `A6:e-exb` changes. | −4 to −5 | 0: `Flow.Run.lem9 {t} (ht : t ≤ T)` has this form, and `evidence_exp_plus/minus` derive (c) from it at $t<T$. | Low |
| R2 | 635–638, 680–686 | One simultaneous event. Define $\mathcal A_N$ and prove `A6:e-tail` in Part 3; Part 3 is its case $s=\varepsilon_\ast$, Part 5(a) its case $s=x/\sqrt N$. The union bound over $2R(p+1)$ events is written once. | −6 to −8 | 0 to +25 (`simultaneous`, `part5a_rates_of_fk_run` exist; a display moves) | Low |
| R3 | 889–902, 918–938 | Random calibration with the kernel first: define $K(b,E)=\P(F(b,U)\in E)$ once (it is $Q_N^g$ of l.933), then moments, tails, compulsory misses and the conditional limit are all "Lemma 1(b) applied to $K$". Paragraph heads stay. | −8 to −12 | 0: `RandomCalibCore` is kernel-first already (`measurable_condLaw`, `disintegrate_condLaw`) | Medium: independence holds row by row only, so the Borel–Cantelli step on $\{T=\tau\}$ must stay. |
| **B** | | | **−18 to −25** | **≈0** | |

### FLAG list (a lock-listed item is removed, merged or renamed; decided with the Theory manager, HQ and Lean)

| Id | A6 lines | Change | Lines | Lean impact | Risk | Recommendation |
|---|---|---|---|---|---|---|
| F1 | 750–763, 765–860, 16–17 | **Gaussian block by Lévy's continuity theorem.** Keep the definition of $\Rightarrow$ and of $\mathcal N_d(0,\Gamma)$ as the law of $\Gamma^{1/2}G$, and its characteristic function (Fubini and Durrett Example 3.3.5: the first claim of (G3)). Delete Lemma `A6:lemG` and its proof, Steps A–E, the moment hypotheses of `A6:lemGauss` and the bound at l.757–758. `A6:lemGauss` becomes a three-line statement with a citation (Durrett 2019, Theorem 3.10.5; the Astra scout read it at p.200 of the author's version; to be recorded by the citation verifier). Step 5 normalises by continuous mapping ($1/z_T\to1/c$ in probability), which is Lean's `normalized_charFun`. | −92 to −97 | 0 net. This is the Lean route (PD-T4-3, HQ Decision 1; `gaussian_limit`, `normalLaw_charFun`). `vector_second_moment*` (≈25 lines) may become unused. Lean Dept: "Yes… keep the labels until the freeze". | Low (mathematics). It reverses the phase-2 choice of the signed proof ("Lévy dropped via self-contained Lemma 11", `t4/STATE.md`) and adds one citation. | **Adopt at the freeze.** The largest cut; paper and Lean then agree. |
| F2 | 460–468, 481, 16–17 | Hoeffding's lemma cited (`Hoeffding1963`), environment removed. | −7 to −8 | 0 (`hoeffding_mgf_le` wraps Mathlib) | Low. Later lemma numbers shift (print only; A7 uses `\ref`). | Adopt with F1 (same renumbering). Subsumed by F4. |
| F3 | 197–199, 203–204, 218–222, 233–244, 879–884 | **Lemma 1 without stopping indices.** On $\{Y_{<i}=y_{<i}\}$ the number $n(y_{<i})$ of entries read is a constant ((M2)(i)) and the event is decided by $U_1,\dots,U_n$ (induction, (C2)); so $\P(Y_{\le i}=y_{\le i})=\P(Y_{<i}=y_{<i})\,p_{y_i}$ by independence of $U_{n+1}$. Item (a) becomes this "determined prefix" statement; (b), (c) keep their letters. Lemma 12 is the same induction with (C3). | −13 to −17 | The core has the argument (`CatProgram.cursor`, `measurable_history_fiber`), but the draft `Structure` uses `fresh_tail_at_stop`. 0 if Lean keeps its stopping lemmas; 150–500 touched if it follows (`LEAN_MAP` §5). | Medium–High on the Lean side | Not now. Revisit at the freeze. |
| F4 | 460–629 | **Astra 5, one signed Chernoff calculation** (also OPTION-HQ; see §8). | −75 to −90 gross; −60 to −75 beyond A, R1, F2 | 0 to +25 if the present declarations stay as witnesses | Medium | HQ decision at the freeze. |

---

## 3. Lock spans

In commit A, `stepstable.py` already locks every lemma and definition environment, every labelled display and the
heads of `lean_cited.txt`. The spans below add what that check does not see.

- **(L1)** The reading (M1)–(M3), l.91–118. It is THM4.md §2.2, kept "in plain view for the owner's signature"
  (THM4.md §5, O1), and A6 is its only printed copy. I recommend keeping it word for word, not only its heads.
  (C1)–(C4) are "derived, not read": free wording, fixed content ((C3) and (C4) serve Lemma 12 and A7).
- **(L2)** Quotations of the statement or of an assumption.
- **(L3)** The estimators and each statement constant in the form the proof prints it.

A6 quotes none of the three signed remarks of `app:rem-thm4`. Each string was tested with `grep -F` against A6
(62 spans, 0 missing). A6 has CRLF line ends; save `lockspans.txt` with LF.

```
# --- (L1) signed reading (M1)-(M3) of the assumptions (THM4.md section 2.2), A6 l.91-118, verbatim
\item \textbf{(M1) Streams.} On a probability space, island $r$ has a stream $U^r=(U^r_1,U^r_2,\dots)$ of iid $U[0,1)$ variables (I2).
Nothing is assumed about the joint law of the $R$ streams unless ``independent islands'' is stated; then the $R$ streams are independent.
\item \textbf{(M2) Operations and draws.} With the calibration $\mathfrak c$ fixed (I4), island $r$ performs the operations of
Definition~\ref{A6:def-island} in the stated order and skips none (I5). Each operation is a sequence of \textbf{elementary draws}, of the
following kinds.
\begin{itemize}[nosep]
\item A call of the backward sampler (I3) makes at most $1+2J$ draws: the size draw, the block-size draws and the subset draws of Lemma~\ref{A6:lem0}.
\item An ancestor draw (S1).
\item The order of a round is drawn by $m_\ast-1$ draws, each uniform among the labels not yet placed (S3).
\item An elementary step (S3): one draw for a Gibbs step; for a swap, the draw of $j$, the draw of $l$ and the acceptance draw; for the
independence step, a call of the backward sampler and the acceptance draw. A step that stays without a choice (S3 (ii), (iii)) makes no
further draw.
\end{itemize}
A draw has a kind and an input $x$. Both are functions of the results of the earlier draws of the same island, and so is the decision
which draw comes next. The kind and the input fix a finite list of outcomes, taken in a fixed order $y=1,\dots,m$, and their stated
probabilities $p_y(x,\mathfrak c)$ (Lemma~\ref{A6:lem0}, (S1), (S3)), with cumulative sums $C_y(x,\mathfrak c):=p_1(x,\mathfrak c)+\dots+p_y(x,\mathfrak c)$,
$C_0=0$, $C_m=1$. Every elementary draw is categorical. It reads one entry $u$ of $U^r$, the first unread one, and returns the outcome $y$
with $C_{y-1}(x,\mathfrak c)\le u<C_y(x,\mathfrak c)$ (I1, I2; ``fresh variates of its island's stream'': I3, S2). A draw with one possible outcome
reads no entry. The list is fixed by the kind and the input; it may contain outcomes whose probability is zero at some calibrations, and it
does not change with the calibration. So:
\begin{itemize}[nosep]
\item[(i)] the number of entries a draw reads, one or none, is a function of its kind and its input only, not of the calibration or of the
values read; it is fixed before the draw, also where a probability reaches zero or one as the grid varies;
\item[(ii)] the result is obtained by comparing the entry read with the cumulative sums of the stated probabilities.
\end{itemize}
\item \textbf{(M3) Nothing else enters.} The results of the draws of island $r$ depend on nothing but $U^r$, the data and the calibration:
not on other islands, the scored set or a clock (S2: the kernel ``depends only on that slot's own state and on the frozen settings''; S6).
\end{itemize}
# --- (L2) quotations of statement or assumption text
Nothing is assumed about the joint law of the $R$ streams unless ``independent islands'' is stated; then the $R$ streams are independent.
The implication ``if the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$'' holds on every outcome
\paragraph{Claim 1: for given $M>1$, $N$, $T$, the supremum of $\Var(W)$ over the class is $V$.}
\paragraph{Claim 2: at $T=1$ there are positive weights with the given $M>1$ for which $\P(W\le a)\ge1-N(1-a)/(M-a)$.}
The sentence ``$M_n$ can be very large and the run does not supply it'' is a comment and is not used.
# --- (L3) statement constants and estimators as the proof prints them
\hat Z_r=m(\emptyset)\bar Z_0\prod_{t=1}^T\frac1N\sum_{i=1}^NG_t(X_{t-1}^i),\qquad
\widehat{\mathrm{PIP}}_{r,j}=\frac1N\sum_{i=1}^Nh_j(X_T^i).
The island makes $D=N(T+L+5)$ draws from $\pi_0$: the $N$ start draws and the proposal of each of its $N(T+L+4)$ rounds.
\frac{\pi(S)}{\pi_0(S)}=\frac{e^{d(S)}}{\pi_0(e^d)},\qquad M_n=\frac{e^{b}}{\pi_0(e^d)},\qquad b:=\max_\Omega d .
W_r=\frac{\hat Z_r}{Z}=\frac{e^bz_T}{\pi_0(e^d)}=M\,z_T=\frac{z_T}{c}.
$\P(a\hat Z>Z)=\P(W>1/a)\le a\,\E W=a$
\Var(W_r)\le(M-1)\{1-(1-1/N)^T\}=V,
$1-(1-1/N)^T=N^{-1}\sum_{t=0}^{T-1}(1-1/N)^t\le\min\{1,T/N\}$
which gives $\P(\lvert W_r-1\rvert\ge Mv)\le2e^{-2Nv^2/T}$.
$\P(\lvert W-1\rvert\ge Mv)\le2e^{-2RNv^2/T}$.
$\sigma(1+\delta)-\sigma/(1-\sigma)=(1-1/\beta)(\beta^2-\beta)=(\beta-1)^2$
$v/(1+Tv)-va=v\sqrt a(1-\sqrt a)=(1-\sqrt a)^2/T$
$\P(W_\ast\le a)\le(M-1)/(M-a)$
\item[(H)] Each has probability at most $\exp\{-2Ns^2/(M^2(T+1))\}$.
\item[(B)] The two inclusion events have probability at most $\exp\{-Ns^2/(4(T+1)M)\}$. If $s\le1$ the two evidence events do too.
$\beta:=\alpha/\{2R(p+1)\}=e^{-\ell}$
$2N\varepsilon_H^2/(M^2(T+1))=\ell$
$N\varepsilon_B^2/(4(T+1)M)=\ell$
\E\delta^2\le\min\Big\{\frac{M^2(T+1)}{N},\ \frac{8(T+1)M}{N}\Big\}=E_2 .
$\lvert\E\delta\rvert\le\sqrt{\Var(W_r)\,\E\delta^2}\le\sqrt{VE_2}$
so $\lvert\E\delta\rvert\le\frac12\sqrt V$
\sqrt{VE_2}\le\frac{\sqrt{8T(T+1)M(M-1)}}{N}\le\frac{\sqrt8\,(T+1)M}{N}\le\frac{3(T+1)M}{N}.
\P(S\notin\Sc)\le\prod_{r=1}^R\{1-\pi_0(S)\}^{D}=\{1-\pi_0(S)\}^{RD}\le e^{-RD\pi_0(S)}\le\exp\{-RD\,\pi(S)/M\},
\P(\mathcal A_N>s)\le2R(p+1)\,e^{-2Ns^2/(M^2(T+1))},\qquad
\P(\mathcal A_N>s)\le2R(p+1)\,e^{-Ns^2/(4(T+1)M)}\ \ \text{if }s\le1 .
\Sigma_{kl}:=M^2\sum_{t=0}^T\zeta_t^2\,\Cov_{\mu_t}\big(H_t^k,H_t^l\big),\qquad k,l\in\{0,\dots,p\},
\E[\mathbf 1_CW_\ast]\le\E W_\ast=1,\qquad \E[\mathbf 1_CW_r\widehat{\mathrm{PIP}}_{r,j}]\le\PIP_j,\qquad \E[\mathbf 1_C(W_\ast-1)^2]\le\Var(W_\ast)\le V,
\lim_{\epsilon\downarrow0}\Var(W_\epsilon)=\{\pi_0(w^2)-1\}\{1-(1-1/N)^T\}=(M-1)(1-a)\{1-(1-1/N)^T\}.
probability $q^N\ge1-N(1-q)=1-N(1-a)/(M-a)$
```

**Statement constants that A6 must keep deriving exactly.**

| Statement | Constant | Derived at (A6) |
|---|---|---|
| Part 1 | $\E W=1$; $\P(a\hat Z>Z)\le a$; $0<W_\ast\le M_n$ | l.432–436, `A6:e-W` |
| Part 2 | $V=(M_n-1)\{1-(1-1/N)^T\}\le(M_n-1)\min\{1,T/N\}$; $V/R$ | l.447–458: $A_{t+1}\le(1-1/N)A_t+c(1-c)/N$; exponent $T$, not $T+1$, because $U_T=0$ |
| Part 2 | $2e^{-2Nv^2/T}$; $RN$ for the pooled estimate | Lemma 8 with $U_T=0$; l.491–501 |
| Part 2 | $\exp\{-\tfrac{2N}{TM_n}(\sqrt{1+\delta}-1)^2\}$; $\exp\{-\tfrac N{TM_n}(1-\sqrt a)^2\}$; $(M_n-1)/(M_n-a)$ | `A6:e-exc` with $T$ steps; l.565–581 |
| Part 3 | $\ell$, $\varepsilon_H$, $\varepsilon_B$, $\varepsilon_\ast$, the count $2R(p+1)$ | Lemma 10 (H): $\exp\{-2Ns^2/(M^2(T+1))\}$; (B): $\exp\{-Ns^2/(4(T+1)M)\}$, $s\le1$ for the evidence; l.632–638 |
| Part 3 | $E_2=(T+1)\min\{M_n^2,8M_n\}/N$ | l.642–648: $\int_0^\infty4se^{-s^2/\theta}ds=2\theta$ at $\theta=M^2(T+1)/(2N)$ and $4(T+1)M/N$ |
| Part 3 | $\min\{\tfrac12\sqrt V,\sqrt{VE_2}\}\le3(T+1)M_n/N$ | l.649–655 ($\sqrt8\le3$) |
| Part 4 | $N_{\pi_0}=N(T+L+5)$; $\{1-\pi_0(S)\}^{N_{\pi_0}}$, $^{RN_{\pi_0}}\le\exp\{-RN_{\pi_0}\pi(S)/M_n\}$ | $D$ in Definition island (l.81), (P3), l.662–669 |
| Part 5(a) | $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$; $2R(p+1)\exp\{-x^2/(4(T+1)M_n)\}$ for $x\le\sqrt N$ | `A6:e-tail`, l.688–689 |
| Part 5(d) | $\Sigma$ "given in the proof"; $\Sigma/R$ | `A6:e-Sigma` (Lean `sigmaMat`); l.761–763 |
| Guarded delivery | $\le1$, $\le\PIP_j$, $\le V$ ($V/R$) | l.957–960 |
| Worst case | supremum $=V$; $1-N(1-a)/(M_n-a)$; $N\le(M-a)/\{2(1-a)\}$; $N\ge4(T+1)M\ell/s^2$ | l.975–1002 |

---

## 4. Consumers

Outside A6, only `A7_thm5.tex` and `04_main_results.tex` l.545 (`app:thm4`) cite A6 (grep over `Manuscript/`).

| A7 line | Uses | A6 source | A | B | F1–F3 |
|---|---|---|---|---|---|
| 37–40 | records $\rho_t^i$, $X_T^i\in\mathfrak P$, $\mathbf R_\varphi$, $K_\varphi$, $\mathbf K_T$, $\eta_t$, $z_t$, $\zeta_t$, $\mu_t$, $\bar\pi$; `A6:def-island` | l.53–60, 62–83, 355–357, Lemmas 4–5 | unchanged (Z1 touches l.22–38 only) | unchanged | unchanged |
| 76–77 | Lemma `A6:lem1`(b) | l.205–207 | statement unchanged (Z6 edits the proof) | unchanged | letter (b) kept in F3 |
| 101–103 | padded bound $\bar\kappa$ of Lemma `A6:lem1`(c), (C4); "measurability induction" (Lemma `A6:lem12`) | l.131–133, 208–213, 879–884 | unchanged; the induction stays visible in Lemma 12 | unchanged | F3: the induction sits in the proof of Lemma 1(a) and Lemma 12 points to it; A7's pointer still resolves |
| 118, 732 | Theorem 4, parts 1 and 2 | statement | — | — | — |
| 123 | paragraph "The event of Part 4" | l.904–909 | kept by name | kept (R3 keeps the head and the inclusion) | kept |
| 146, 149 | Lemma `A6:lem3`; Lemma `A6:lem4`(a) | l.298–301, 330 | unchanged | unchanged | unchanged |
| 152 | Lemma `A6:lem2`(P2), Lemma `A6:lem1`(c), "definition of $\mathbf R_1$" | l.262–265, 208–213, 53–60 | unchanged | unchanged | unchanged |
| 159, 239 | Lemma `A6:lem5`; Lemma `A6:lem6`(a),(c), for every horizon and every $g$ | l.374–380, 404–417 | unchanged | unchanged | unchanged |

**Redirect list.** A and B remove no label. F1: `A6:lemG` has no consumer outside A6; inside it is cited at l.822
only, and its items (G2)–(G4) are used only in l.824–859, which go with it. `A6:lemGauss` stays. F2: `A6:lemHoeff` is cited at l.17 and l.481 only; both become
`\citep{Hoeffding1963}`. F3: item (a) of Lemma 1 is used at l.239 only.

**A7 notation.** $\mathcal F_{T-1}$, $\Phi_T$, $w_k$, $E_s$, $\Gamma_s$, $\bar G_t$, $Q_t$, $h_j$, $y_{u,j}$, $\mathfrak P$
are defined at l.62–83, 254–265 and 354–372, which no candidate rewrites.

---

## 5. Shared items

None is touched. A6 cites no §A.1 or Appendix B item today (`A1_USAGE_MAP.md`), and no candidate adds one. Z1 adds
read-only pointers to main-text equations of Section 2 (`eq:HS` l.113, `eq:score` l.122, `eq:posterior` l.133,
`eq:summaries` l.139, `eq:start` l.272, `eq:Mn` l.286, `eq:recursion` l.294); all are on the Lean lock list, so
they are stable. F1 and Z6 use `Durrett2019`, already in the bibliography. Not proposed: proving $Q_S\ge0$ in
Lemma P by citing §A.1 (−5 lines); it would create the first §A.1 dependency of A6.

---

## 6. Options for HQ and the Theory manager (listed, not done)

| Id | Option | Lines | Why it is an option | My view |
|---|---|---|---|---|
| F1, F2 | Lévy citation; Hoeffding citation | −99 to −105 | lock-listed environments go; one new citation; reverses the self-containment of the signed proof | Adopt at the freeze |
| F4 | One signed Chernoff calculation for all tails (Astra 5) | −60 to −75 net | merges `A6:lemHoeff`, `A6:lem8`, `A6:lem9`, `A6:lem10` | Sound (§8); decide at the freeze |
| O1 | Part 5(d) by a cited martingale-array CLT with Cramér–Wold (Astra 9b) | −20 to −28 | Mathlib has no such theorem; `AbstractCltCore` would stay as the proof of a cited result; 300–1,200 Lean lines touched if followed | No |
| O2 | Read I2, I3, S1, S2 at the level of laws ("the joint law of the operations is the product of the stated kernels, Borel in the grid") and drop (M2), (C1)–(C2), Lemma 1(a),(c) | −45 to −55 | replaces the signed reading (judge ruling O1) and the stream-level definitions of the frozen `Statement.lean` | Not possible within the invariant |
| O3 | Move (M1)–(M3), (C1)–(C4) to `app:B-smc` | −52 in §A.6, 0 in the paper | edits Appendix B; a relocation | No |
| O4 | l.135 wording (PD-T4-2) | 0 | closes the signed reading paragraph | Adopt (in Z5) |
| O5 | Allow rewording inside (M1)–(M3) under their heads (Astra 2) | −10 to −15 | signed reading; CP1 and D-T4-5 quote these lines | No |

---

## 7. Headline

**Pages.** §A.6: 19.7 pp (1003 lines) → **≈18.0 pp after commit A** (17.6–18.3) → **≈15.5 pp after A + B + F1 + F2**
(15.1–16.0). With F4, about 14 pp.

**Split.** Zero-Lean (A): −70 to −105 lines, −1.4 to −2.1 pp. Lean-impacting (B): −18 to −25 lines, −0.35 to
−0.5 pp. FLAG F1 + F2: −99 to −105 lines, −1.9 to −2.1 pp.

**Lean lines.** A: 0. B: 0 to +50 (wrappers; no route changes). F1, F2: 0 net. Removable on the Lean side, at its
choice: `AbstractCltCore.vector_second_moment*` (≈25) after F1. The paper cuts do not shorten the Lean: where the
paper is longer than it needs to be, the Lean is already on the short route.

**Main risk.** The zero-Lean figure depends on wording compression of dense, already-reviewed text (Z4, two thirds
of A). A writer who shortens by dropping a step turns an A unit into a B unit without saying so. Each unit needs a
non-author step check against §3 and `stepstable.py`.

**Old → new map (commit A).** Every lemma, display, step and paragraph keeps its place and its number. Changed:
the objects of the statement are cited from Section 2; proofs are shorter; the Part 3 case test is that of Lean.

---

## 8. Adjudication of the Astra scout (17 candidates)

Astra's line counts are for the same ranges; mine are lower where I keep (M1)–(M3) word for word or doubt that
the stated saving is reachable without dropping a step.

| Astra | Verdict | Tag | Lines (Astra → mine) | Reason |
|---|---|---|---|---|
| 1. Setting, positivity, backward sampler | **Adopt** | A (Z1, Z4) | 18 → 17–21 | Same as Z1 plus proof wording in Lemma P and Lemma 0. Lemma 0's statement is untouched; $F_b=\Phi_b$ goes in the pointer sentence. |
| 2. Streams and freezing | **Adopt in part** | A (Z4, Z6) | 29 → 8–12 | Lemma 1 proofs and (C1)–(C4) wording only. Rewording (M2) "once" is rewording signed reading text (O5). |
| 3. Structure and invariance | **Adopt** | A (Z3, Z4) | 16 → 7–12 | Keep both (P2) proof paragraphs and the execution order of (P3) (`THEORY_HANDOFF` §4). |
| 4. FK identities, Part 1, variance | **Adopt in part** | A (Z4) | 22 → 6–10 | The proofs of Lemmas 5–6 and Part 1 are near minimal; four labelled displays are fixed. |
| 4a. Merge the FK lemmas | **Reject** | FLAG | 4–7 | Breaks A7's "(a),(c)"; Astra prefers 4 as well. |
| 5. One signed Chernoff calculation | **Sound; HQ decides** | FLAG + OPTION-HQ (F4) | 94 → 75–90 | Checked: with $f=Ah-B(1-h)$, range $[-B,A]$, the Hoeffding entry is Lemma 8 and the rational entry is Lemma 9(b) at $u=\lambda A$, $v=\lambda B$; the substitutions give every printed exponent, including Lemma 10(B) for the evidence at $k=T$ (exponent $Nc[-\lambda s+k\lambda^2]$ at $\lambda=s/(2k)$), which replaces l.625–628. Lean keeps its lemmas as witnesses. Four lock-listed environments merge. |
| 5a. Condense the tail proofs | **Adopt** | A (Z4) | 36–42 → 15–25 | All four statements and both convexity steps kept. |
| 6. One simultaneous event | **Adopt in part** | B (R2); its PD-T4-1 part is A (Z5) | 20 → 6–8 | Only the union bound is duplicated; MSE and bias are already minimal. |
| 7. Best model and guard | **Adopt** | A (Z2, Z4) | 12 → 5–8 | |
| 8. Finite-stage CF calculation | **Adopt** | A (Z4) | 12 → 4–7 | Step heads, $\kappa$, $\varrho_N$ and `A6:e-cf` kept. |
| 9. Lévy and Slutsky | **Adopt at the freeze** | FLAG (F1) | 99 → 92–97 | Same finding. Continuous mapping in Step 5 is what Lean's `normalized_charFun` does. |
| 9a. Keep the smoothing, compress | **Fallback only** | A | 22–28 → 15–25 | Only if F1 is refused. |
| 9b. Martingale-array CLT | **Reject** | OPTION-HQ (O1) | 20–24 | No Mathlib theorem; small return. |
| 10. Joint measurability | **Adopt** | A (Z4) | 5 → 2–4 | The induction stays visible for A7 l.103. |
| 11. One freezing argument | **Adopt in part** | A (Z3, Z4) 6–9; B (R3) 8–12 | 26 → 14–21 | Moving the kernel to the front reorders steps across the locked paragraphs: B. |
| 12. Worst case | **Adopt** | A (Z4) | 10 → 3–6 | Heads "The class", Claims 1–2 and the consequences stay. |
| 12a. High-type proportion | **Reject** | OPTION-HQ | 2–4 | `lineageSplitProb_eq` is integrated; 200–800 Lean lines touched. |

Astra's step-stable total is 135–147 lines with 9a (110–120 without). Mine is 70–105 without 9a. The difference
is (M1)–(M3) (−17) and a lower compression rate in candidates 4, 5a and 11.

**`LEAN_MAP.md`.** I use its three editing constraints: keep the stopped-trace argument (against F3 now); split
Part 3 on the branch condition (Z5); the normalisation in Lean is continuous mapping (F1). Its cost table agrees
with the Lean figures above.

---

## 9. Write units for commit A

Disjoint line ranges of the base A6. Each writer returns its range only; the lead integrates from the bottom of
the file upwards, so earlier line numbers stay valid, then runs `stepstable.py`, `lockcheck.sh` and the build.
Rule for every unit: no label, environment, labelled display, locked head or proof step may change; a writer who
cannot reach the target without dropping a step reports that and stops.

| Unit | A6 lines | Owner | Cuts | Saving |
|---|---|---|---|---|
| U1 | 1–146 | Sonnet | Z1 (`\todo`, objects by pointer, conventions); (C1)–(C4) wording; Z5 at l.135. Do not touch l.40–83 or l.91–118. | −17 to −20 |
| U2 | 147–194 | Sonnet | Z4: proofs of Lemma P and Lemma 0. Keep the reachable-denominator argument and `A6:e-pos`. | −2 to −4 |
| U3 | 195–295 | Opus | Z6 (Lemma 1(b)); Z4 in Lemma 1(c); Z3 in Lemma 2. Keep l.288 and l.290. | −8 to −12 |
| U4 | 296–351 | Sonnet | Z4: Lemma 3 (all four ratios and the capped Gibbs case kept), Lemma 4. | −3 to −5 |
| U5 | 352–458 | Sonnet | Z2 (l.393, 402, 434); Z4: Lemmas 5–6, Part 1, variance. Keep the four labelled displays and the recursion. | −6 to −10 |
| U6 | 459–582 | Opus | Z2 (l.553); Z4: Lemma 8, first tail, Lemma 9 (both convexity steps and both iterate bounds kept), second and third tails. | −9 to −14 |
| U7 | 583–676 | Opus | Z5 (PD-T4-1); Z3 and Z2 in Lemma 10; Z4: Part 3, Part 4. | −8 to −12 |
| U8 | 677–764 | Opus | Z4: Part 5(a)–(c), Steps 1–5 (heads and `A6:e-ms`, `A6:e-cf`, `A6:e-Sigma` kept). | −6 to −9 |
| U9 | 765–862 | none (hold for F1); Sonnet if F1 is refused | Z2 (l.771) only; fallback 9a | 0 to −1; fallback −15 to −25 |
| U10 | 863–940 | Opus | Z3 (Borel–Cantelli pointer); Z4: Lemma 12, Parts 1–4, Part 5. Keep the four paragraph names and the slice $\{T(\mathcal G)=\tau\}$. | −8 to −12 |
| U11 | 941–1003 | Sonnet | Z2 (l.960–961, 966); Z4: guard, worst case. Keep "The class", both claims, l.1000–1003. | −6 to −10 |
| | | | **Total** | **−73 to −109** (the same estimate as A, −70 to −105, summed by unit) |

Haiku: after integration, a mechanical pass (stale "Section" pointers, the l.13–17 source note, line-number
comments). Astra or a non-author Fable: the step check of U3, U6, U7, U8, U10 against the base.
