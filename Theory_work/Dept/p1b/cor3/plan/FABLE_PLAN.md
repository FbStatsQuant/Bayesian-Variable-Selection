# Pod 5 reduction plan: Corollary 3 (`cor:coef`), `appendix/A5_cor3.tex`

Lead theorist (Fable 5.2, planner), 2026-12-09. Branch `theory/p1b-cor3` @ 5431a44b9 (A5 = main 8701b940 = lock base
0e292af7a). Nothing is edited. Read in full: charter, pod `STATE.md`, A5 (884 lines), `THEORY_LOCKS.md` @ b38e2203b,
`CP1_cor3.md`, the statement (M 331–434), `B2_result_remarks.tex` 205–252, `B_assumptions.tex` 325–420, the signed
`COR3.md` §1.5 and Part F, `A3_thm3.tex` (M0, F2, proof of (i)), `A0t_tools.tex` 110–160, Pods 1–4 templates, the
A1 usage map and `OPEN_DECISIONS.md` (no Cor 3 item there). Baseline build run here: 182 pp, 0 errors / 0 undefined /
0 multiply-defined. The estimates below come from reading, not from a rewrite; report the measured PDF after the write wave.

## 0. Bottom line

- **§A.5 is 14.0 pp (pp.114–128). Realistic plan: 14.0 → about 12.2 pp.** Commit A (zero-Lean) −1.2 to −1.6 pp as the
  checker stands, −1.7 to −2.0 pp with three small checker relaxations. Commit B (after the freeze) about −0.25 pp.
- This is a smaller cut than Pods 1–4, for a stated reason: the proof proper (l.1–592, 9.1 pp) is already telegraphic,
  it is mirrored lemma by lemma in Lean that is half written (`Hellinger`, `PostCond`, `Norms`, `PartIa`, `PartIIa`
  exist), and its printed constants ($162L^2$, $1/(29L^2)$, $8$, $m_M$, $n_1(M)$) pin the Hellinger route. Its only
  slack is audit prose and three restated displays (about −35 lines).
- **Two thirds of the saving is in §A5:rem (l.593–884, 4.9 pp)**, which no Lean file touches. It holds the only proofs
  of the signed remarks 1, 2, 4, 5, 7, 8 of `app:rem-cor3` and of `prop:B-Cbeta`, so it cannot be dropped; it can lose
  the text that repeats B2/App. B, one orphaned paragraph, a printed red TODO, and about a quarter of each proof.
- Part 2 of the lock list (R01–R20) gives **no paper saving**: in each place the paper's own argument is as short as
  Lean's. The only route change with real size is option O1 (−0.9 to −1.1 pp), which I do not recommend now.
- Three flags on locked items are in §7.

## 1. Where the length is

Measured page starts: `app:cor3` 114, `A5:norms` 115, `A5:hell` 116, `A5:post` 118, `A5:Ia`/`A5:Ib` 119, `A5:IIa` 120,
`A5:IIb` 121, `A5:rem` 123, `A5:N2`/`A5:SH` 125, `A5:N4`/`A5:N5` 127, `app:thm4` 128. About 63 source lines per page
(not 50).

| Block | A5 lines | Lines | Pages | Lean counterpart |
|---|---|---:|---:|---|
| Opening, inputs | 1–24 | 24 | 0.3 | — |
| `A5:conv` (population, sample, (P1)–(P4), convention) | 25–80 | 56 | 0.9 | definitions, `Posterior/ClosedForm` |
| `A5:norms` (Lemma N) | 81–114 | 34 | 0.5 | `Norms.lean` 481 |
| `A5:hell` (A, V, PZ, M4, HL, SB, ID) | 115–247 | 133 | 2.0 | `Hellinger.lean` 535 |
| `A5:post` (Q, C, SL) | 248–345 | 98 | 1.5 | `PostCond.lean` 943, `ThmM.LimitsF2` |
| (I-a) + remark `A5:conv-rem` | 346–370 | 25 | 0.4 | `PartIa.lean` 54 |
| (I-b) Steps 1–4 | 371–426 | 56 | 0.9 | `PartIb` (not written) |
| (II-a) Steps 1–3 and paragraphs | 427–495 | 69 | 1.1 | `PartIIa.lean` 298 |
| (II-b) Steps 1–3 (Step 2 = 67 lines) | 496–592 | 97 | 1.5 | `PartIIb` (not written; H01) |
| **Proof proper** | 1–592 | 592 | **9.1** | |
| `A5:rem` reading in words | 593–626 | 34 | 0.55 | none |
| Remark 3 + "scale of the radius" | 627–641 | 15 | 0.25 | none |
| Remark 1 (claim + proof) | 642–673 | 32 | 0.55 | none |
| Remark 2 + Lemma N2 | 674–714 | 41 | 0.7 | none |
| Remark 4 + Proposition SH | 715–794 | 80 | 1.35 | none |
| Remark 5 + Lemma N4 | 795–834 | 40 | 0.65 | none |
| Remark 7 + Lemma N5 | 835–884 | 50 | 0.85 | none |
| **Remarks subsection** | 593–884 | 292 | **4.9** | |

## 2. Candidate cuts

A = zero-Lean, passes `lockcheck.sh` as it stands (proofs, prose paragraphs and unlabelled displays only; every label,
environment body, labelled display, step head, line-initial `\emph{…}` head, item tag and lock span untouched).
A* = zero-Lean but blocked by the checker; needs the relaxation of §2.2. B = held until the Lean freeze.

### 2.1 Table

| Id | A5 lines | What | Tag | Lines saved | Pages | Lean lines | Lock items | Risk |
|---|---|---|---|---:|---:|---:|---|---|
| Z1 | 9–23, 36, 77–79 | Inputs list as one paragraph; the sentence "nothing inside the proofs is used" kept here once and removed at 359–360, 396, 424–425, 439–440; parenthesis l.36; classical tools in one or two lines (title kept) | A | 8–10 | 0.14 | 0 | L48–L53 kept as cited | none |
| Z2 | 103–110 | Proof of N(b) (invariance; not in Lean): 8 → 5 lines | A | 3 | 0.05 | 0 | I07 untouched | low |
| Z3 | 129–138, 140, 245–246 | Proof of A: cite `A5:aff` instead of printing the formula again; drop l.140 (said again at 352 and 455) and the comment after ID | A | 5–6 | 0.09 | 0 | S05 role same | none |
| Z4 | 258–264 | Proof of Q by citation of `A0t:ridgefit` (same sandwich, same $\mathsf r_g=(1+1/g)/(n+1)$), then "multiply by $s_y^2$" | A | 4 | 0.06 | 0 | S12 statement and role same | low; drop if the hypotheses do not match word for word (worker checks "model $S$" in the setting of `A0t:ridgefit`) |
| Z5 | 356–360 | (I-a): last three sentences → one | A | 2 | 0.03 | 0 | I14 | none |
| Z6 | 396, 398–405, 423–425 | (I-b): Step 3 refers to the second display of `A5:C`(iv) instead of reprinting it; audit sentences of Steps 2, 4 | A | 6–7 | 0.1 | 0 | I16–I18 heads kept; "by A8(b)" kept | low |
| Z7 | 436–440, 476 | (II-a): the three audit sentences after the input → half a line (keep the sentence on $n_0(M)$ and $n_{C_qM+1}$); "No lower bound independent of $n$ is used" | A | 3–4 | 0.06 | 0 | K11–K15 spans intact | none |
| Z8 | 580–582, 590–591 | (II-b): the two closing audit sentences (keep "$C_R$ depends only on…" and the starting-index sentence) | A | 3–4 | 0.06 | 0 | K20, K22 kept | none |
| F1 | 436–437, 448 | Citation fix, no saving: "Theorem 1, Remark 2" → the definition of $n_0(M)$ in `A1:sec:const` and remark 2 of `app:rem-thm1`, with `\ref`s (the lock list's unresolved U3); l.437 "depends on" → "is at least" | A | 0 | 0 | 0 | lock span of Step 1 intact (the fix is after it); K14 kept | none |
| Z9 | 599–604, 609–625 | Reading in words: pointer paragraphs "Part I", "(II-a)", "(II-b)" to one line each; "The target" to a one-line pointer to `app:B-mis`; **delete the printed red `\todo`** (l.623–625; its three cases are printed at `B_assumptions` 511–520) | A | 8–9 | 0.14 | 0 | L47 (no keep) | none |
| Z10 | 632–640 | "The scale of the radius in (II-a)": supports no printed sentence (no "radius" in `sections/`, B2 or App. B). Keep the head and the two criteria, drop the example | A | 5–6 | 0.09 | 0 | L47 | low |
| Z11 | 643–672 | Remark 1: non-contraction obtained from Lemma N4(ii) at $M=\tfrac14$ (on $S=T$, $\norm\delta_2=\sqrt n\norm\delta_{\rm st}$), so the interval bound, the $v$-tail and the event bookkeeping go; keep the hypothesis check and "posterior variance → 1" (printed in B2 remark 1); drop the closing sentence (verbatim B2 213–214) | A | 10–12 | 0.18 | 0 | none (the Claim is plain text, not an environment; its constants $\tfrac14,\tfrac12$ are printed nowhere else) | medium: a re-proof with no Lean gate |
| Z12 | 693–713 | Proof of N2: 15 → 11 (two-point bound and Gaussian total variation cited as standard, with the formula); afterword 6 → 3 | A | 6–7 | 0.1 | 0 | none | low |
| Z13 | 730–737, 739–793 | SH: comment loses the sentence that repeats B2 230–231 and `B_assumptions` 349–350; proof 55 → 45 (Step 1 reuses the expansion of "Facts"; the three bullets of Step 2 run in). `A5:fitted`, the four step heads and the statement untouched | A | 10–12 | 0.18 | 0 | L46 label; consumers `prop:B-Cbeta`, A3 l.610 | medium: the only proof of `prop:B-Cbeta`, no Lean gate |
| Z14 | 809–833 | N4 proof 21 → 18; afterword 4 → 2; **add** two lines for the empty target (F2, §7) | A | 2–3 | 0.06 | 0 | none | low |
| Z15 | 854–884 | N5 proof: (d) 8 → 5; (e) example by citation of `prop:B-A8b`(1),(2) at $\gamma=3$ (same law); afterword 7 → 1 (it repeats B2 243–246) | A | 10–12 | 0.18 | 0 | none | low |
| | | **Commit A, checker as is** | | **86–102** | **1.3–1.6** | **0** | | |
| X1 | 362–370 | Delete remark `A5:conv-rem` ("not needed for (I-a)" by its title) | A* | 9 | 0.14 | 0 | label cited nowhere (paper or Lean list) | none |
| X2 | 486–490 | Delete the unlabelled remark "What the size clause says" (said in B2, Theorem 1 remarks 4 and 6) | A* | 5 | 0.08 | 0 | not on the list | none |
| X3 | 609–618, 632–640 | Delete, heads included, the three pointer paragraphs and the radius paragraph (beyond Z9, Z10) | A* | 8 | 0.13 | 0 | L47 | none |
| X4 | 717–722 | SH statement: "In the setting of Proposition `prop:B-Cbeta`…" instead of restating it (optional) | A* | 4 | 0.06 | 0 | L46 (label only) | low; I would skip it |
| | | **Commit A with X1–X3** | | **108–124** | **1.7–2.0** | **0** | | |
| B1 | 156–163, 196–197 | Paley–Zygmund as a two-line step inside the proof of HL; Lemma PZ removed | B | 6–7 | 0.1 | 0 proof lines; docstring/label references only | L30, S07; later Lemma A.k numbers shift | low |
| B2 | 203–243 | Small-ball lemma SB folded into the proof of ID | B | 6–8 | 0.12 | 0 proof lines; references only | L33, S10 | low |
| B3 | 223–230 | Statement of ID without the explicit $\eta_0$, $K_0$ (as Lean's, R18); the intercept clause stays for B2 remark 8 (scout L4) | B | 3 | 0.05 | 0 | L34, S11 | low |
| | | **Commit B** | | **15–18** | **0.25** | **≈0** | | |

Considered and not adopted: SL(a),(c) by citation of `A3:F2` (constants differ, $n$ against $n-1$ and the index
$N_0$; new dependence on an A3 item); the sample paragraph by pointer to §A.1 (A5 uses its own symbols $\mathsf D_S$,
$Y_c$, $\tilde y$); aligning the numerals of the proof of V with Lean's $17/10$, $29/10$ (R19: no saving);
restating (II-a) pointwise in $n$ as the transfer main does (R04, R05: +2 lines).

### 2.2 Checker-relaxation request (manager decides)

X1–X3 are zero-Lean and cut text that proves nothing printed, but `stepstable.py` refuses them: X1 removes a label and
a remark environment; X2 removes an unlabelled remark environment (the case named in the task); X3 removes four
line-initial `\emph{…}` heads inside `A5:rem`. Justification: none is on the lock list (L47 says "none (not used by
the Lean proof)"; the list names `A5:conv-rem` as cited by no Lean document; the size remark is unlabelled), and none
is cited from another file. No printed number moves: `remark` has its own counter (`main.tex` l.59), and the only
other remark in the paper, `rem:search` (`04_main_results.tex` l.790), comes before §A.5. The three pointer
paragraphs also quote phrases that the current `\inwords` text (M 425–432) no longer has ("settles on", "the
posterior one would have had knowing the target support"; scout C4). Proposed form: an allowlist file read by the
checker with (i) label `A5:conv-rem`, (ii) the two remark environments by title, (iii) the four heads `Part I.`,
`Part II, (II-a).`, `Part II, (II-b).`, `The scale of the radius in (II-a).` Everything else stays frozen.

Two gaps in the checker, found by the scout (C5), for the manager: the items (a)–(f) of (II-b) Step 2 are
`\smallskip\noindent(a) \emph{…}`, not `\item[…]`, so the skeleton does not see them although I23 locks them (add
lock spans); and the skeleton depends on where source lines break (rule 2 of §6 guards against this).

### 2.3 Part 2 of the lock list as commit-B candidates

| R | Lean route | Paper adopts it? | Paper saving |
|---|---|---|---:|
| R01, R02 | `A5:C`(ii) as an upper bound with a precision floor; `RnCoef` an upper bound on $R_n$ | No: the exact identity is one line and Lemmas N4, N5 use the exact covariance | 0 |
| R03 | Mixture keeps the weights and the empty model | No (two lines either way) | 0 |
| R04, R05 | Transfer main pointwise in $n$; window A4 an explicit premise | No: the paper's Step 1 states the same fact for Corollary 2(i)'s own threshold (F1 fixes its citation) | 0 (+2) |
| R06, R09, R10 | TV line for every set; law-free $K_R$, $n_R$, $n_0$ | Statement forms; nothing to adopt | 0 |
| R07, R08, R11–R14, R17 | Statement encodings | — | 0 |
| R15, R16 | N(a), N(c) upper bounds by Cauchy–Schwarz ($\operatorname{tr}\Sigma$ in place of $\lambda_{\max}$) | No. Hand-off note: Lean's N(c) has the constant $\operatorname{tr}(\Sigma)$, the paper prints $\lambda_{\max}(\Sigma)$ | 0 |
| R18 | ID without the intercept and without $\eta_0$, $K_0$ | No: B2 remark 8 uses the intercept clause for (I-a) | 0 |
| R19, R20 | Numerals of V; HL returns a triple | — | 0 |

## 3. The remarks subsection (l.593–884)

| A5 block | Lines | Proves which signed text | Verdict |
|---|---|---|---|
| Headline and fitted intercept (599–604) | 6 | B2 remark 8 (intercept) | keep; uses `A5:fit` and Lemma ID |
| Scope (606–607) | 2 | commentary (said in `03_assumptions` 172–174) | keep: it carries a locked citation of `A3:R`(a) |
| Part I, (II-a), (II-b) (609–618) | 10 | nothing: a map from `\inwords` to the steps | shorten (Z9) or delete (X3) |
| The target + `\todo` (620–625) | 6 | nothing ("not used in the proof"); repeats `B_assumptions` 367–370, 508–520 and writes $\gamma$ where the paper writes $\eta$ | pointer; TODO deleted (Z9) |
| Remark 3, first paragraph (627–630) | 4 | B2 remark 3 | keep |
| The scale of the radius (632–640) | 9 | nothing printed (the sentence of `COR3.md` C.8 is not in the paper) | shorten (Z10) or delete (X3) |
| Remark 1 claim + proof (642–672) | 31 | B2 remark 1 ("all hypotheses hold eventually", "variance → 1", "does not contract") | proof compressible through N4(ii) (Z11) |
| Remark 2 arithmetic (674–678) | 5 | B2 remark 2 ("cost $2b^2c_\psi/n$") | keep |
| Lemma N2 + proof + afterword (680–713) | 34 | B2 remark 2, last sentence ("only the prediction norm can contract"; judge ruling J6-2) | statement locked; proof and afterword compressible (Z12); deletion = option O2 |
| Proposition SH + comment + proof (717–793) | 77 | B2 remark 4; **the only proof of `prop:B-Cbeta`** (`B_assumptions` 344–346 points here; A3 l.610) | statement locked; proof compressible (Z13) |
| Lemma N4 + proof + afterword (797–833) | 37 | B2 remark 5 ("$a_n$ must diverge", nonempty targets) | proof nearly tight (Z14) |
| Lemma N5 + proof + afterword (837–884) | 48 | B2 remark 7, items (a)–(e) one for one | proof and afterword compressible (Z15) |

B2 remark 6 (constants; signal hypothesis) needs no proof and has none. Text that repeats B2 or App. B nearly word
for word: 671–672 (B2 213–214); 627–628 (B2 221–223); 730 and 736–737 (B2 224, 230–231; `B_assumptions` 348–350);
830–833 (B2 233–234; `B_assumptions` 389–392); 878 and 883–884 (B2 243–246); 620–622 (`B_assumptions` 367–370). The
statement of SH repeats that of `prop:B-Cbeta` (X4). Nothing in `sections/` is repeated except by these.

## 4. Options for the Theory manager (not done)

| | Option | Gain | Cost / trade-off | My view |
|---|---|---|---|---|
| O1 | **Part I rides on the proof of Theorem 3(i).** A3 Steps 2–3 already prove, on $\Omega_0$ and for each $S\supseteq T$, $E[(v-\sigC^2)^2\mid S]\to0$ and (`A3:cond`) $\to0$; with inclusion and Markov that is (I-a). A5 now goes from those limits to $d_H$ (inside Theorem 3) and back (Lemmas SB, ID). Drop SB, ID, `A5:conv-rem`; optionally cite `A3:F2` and `A3:cond` for SL(a),(c), C(iii) | paper −55 to −70 lines (−0.9 to −1.1 pp); Lean `Hellinger` −195 (l.340–535), `PartIa` 54 rewritten | A5 then uses the inside of a proof, against its own rule (l.23) and the black-box design of the Lean plan; `PartIa.lean` is already written on ID; ties Cor 3 to A3 Steps 2–3 (kept only because HQ dropped Pod 3's B1); B2 remark 8 for (I-a) must then cite A3 Step 1 | not now; reconsider only if SB/ID fail to compile |
| O2 | Delete Lemma N2 with its proof and afterword | −33 lines (−0.55 pp), zero-Lean | B2 remark 2's last sentence is then backed by the arithmetic only, which shows what the bound cannot give, not that contraction fails; it reverses judge ruling J6-2 | keep N2 |
| O3 | Move the proofs of the remarks out of §A.5 (to App. B beside `app:rem-cor3`, or to a supplement) | §A.5 → about 8.6 pp; the paper is not shorter unless they leave it | edits locked App. B; HQ decision | HQ's call; no gain in total pages |
| O4 | Commit B (B1–B3) | −0.25 pp | every later Lemma A.k number shifts; Lean docstrings and CP1 cite two labels that vanish | skip unless bundled with another B change |

## 5. Headline

| | Lines | Pages (§A.5) |
|---|---:|---:|
| Now | 884 | 14.0 |
| After commit A, checker as is | ≈ 782–798 | ≈ 12.4–12.7 (−1.3 to −1.6) |
| After commit A with X1–X3 | ≈ 760–776 | ≈ 12.0–12.3 (−1.7 to −2.0) |
| After commit B (B1–B3), if taken | ≈ 742–761 | ≈ 11.8–12.1 (−0.25 more) |
| With O1 and O2 as well (not recommended) | ≈ 640–675 | ≈ 10.2–10.7 |

Split: zero-Lean (A) −1.3 to −2.0 pp, 0 Lean lines; Lean-impacting (B) −0.25 pp, no Lean proof line, references only.

## 6. Work decomposition, commit A

Common rules, to be pasted into every card.
1. Base text: `Manuscript/jrssb_draft/appendix/A5_cor3.tex` at HEAD. Line numbers below are base numbers. Work
   serially and bottom-up (A4, A3, A2, A1), each worker editing A5 in place inside its range only, so the base numbers
   of the cards still to run stay valid. Do not commit.
2. Never change: any `\label`; the body of any `lemma`, `proposition` or `remark` environment; any labelled display;
   `\subsubsection` and `\paragraph` titles; `\emph{Step …}` heads; `\item[…]` tags; any constant; any span of
   `tools/lockspans.txt`. Every `\emph{…}` that starts a source line now must still start a source line, and no other
   `\emph{` may come to start one (re-wrap the paragraph if the checker reports the skeleton).
3. Cuts only. No new claim and no new symbol unless the card says so. No "it can be shown", "clearly", "one checks",
   "it is easy to see". Each step that remains must be checkable from the text that remains, with the lemma and item
   it uses named.
4. Sentences of at most about 25 words, active voice, the file's own macros and British spelling.
5. Deliver the edited range and `Theory_work/Dept/p1b/cor3/work/<card>_NOTES.md`: one row per cut (id, base lines,
   what went, why the remaining text still proves the step), base and new line counts.
6. Acceptance for every card: `bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh` prints LOCKCHECK PASS; the line
   target of the card is met within its range; the notes are complete. The gating read is by a non-author Fable.

| Card | Model | Exclusive base lines | Ids | Target |
|---|---|---|---|---:|
| A4 | Sonnet 5.5 | 794–884 | Z14, Z15, F2 | −12 to −15 |
| A3 | Opus 5.5 | 714–793 | Z13 | −10 to −12 |
| A2 | Opus 5.5 | 593–713 | Z9, Z10, Z11, Z12 (X3 if granted) | −29 to −34 (−37 to −42) |
| A1 | Sonnet 5.5 | 1–592 | Z1–Z8, F1 (X1, X2 if granted) | −34 to −40 (−48 to −54) |
| A5 | Haiku 5.5 | none (read-only) | chores | — |
| B | Opus 5.5 | none (patch file) | B1, B2, memo | held |

**Card A4 (Sonnet), l.794–884: Remarks 5 and 7.**
- Z14, proof of `A5:N4` (809–829): shorten by about three lines without dropping a named fact (the variance of
  $\beta_j$ given $(v,S)$; the Cauchy–Schwarz line; the symmetric-interval fact; the $v$-tail by Chebyshev; in (ii) the
  $\chi^2_{n-1-\abs T}$ law and the bound $v/(ns_{\Cc})$).
- Afterword (830–833): keep "a fixed multiplier cannot give convergence to $0$ when the target is not empty" and one
  sentence on A8(a) (Step 3 of Section `A5:Ib` is the only use of A8(b); without it only $\hat c_{Su}\to0$, with no
  rate). Drop "No impossibility is claimed…".
- F2: add after it two lines, from `COR3.md` Part F, F-1: if $T=\emptyset$, under A8(a) and A8(b)
  Theorem `thm:mis`(iii) gives $\Pi(\emptyset\mid\Dn)\to1$ almost surely and $\beta=0=\bC$ on the empty model, so
  $\Pi\{\norm{\beta-\bC}_2>t\mid\Dn\}\le1-\Pi(\emptyset\mid\Dn)\to0$ for every $t\ge0$. Say that this remark, unlike the
  proof of the corollary, uses part (iii). (B2 remark 5 prints the claim and A5 has no proof of it.)
- Z15, proof of `A5:N5`: (a)–(c) as they are. (d): keep the example and the identities
  $\E(y\mid x)$, $u$, $\sigC^2=1$, $\Sigma=I_3$, $\E(u^2\mid x)$, and the parity argument in one sentence; target five
  lines. (e): keep the first sentence (diagonal finite iff $\E(x_j^2u^2)<\infty$; off-diagonal by Cauchy–Schwarz) and
  add the clause "the same argument on $S$ gives $\Xi_S$ finite iff $\E(x_j^2u^2)<\infty$ for $j\in S$" (B2 remark 7
  speaks of $j\in S$; scout C6);
  replace the example by "Proposition `prop:B-A8b`(1),(2) with $\gamma=3$ is a law with A8(a) and without A8(b)"
  after checking that its law is the one printed here ($x_1\sim t_3$, $x_2\sim\Normal(0,1)$, $y=\varsigma\abs{x_1}$).
- Afterword (878–884): one sentence: "Location and rate, not coverage" states what is proved, (I-a) and (I-b), and
  nothing on credible sets. Drop the parenthesis on the central limit theorem and the last sentence.
- Check: `\ref{A5:N5}` at l.882 disappears with the parenthesis; no other reference to these lines exists.

**Card A3 (Opus), l.714–793: Remark 4 and Proposition SH.**
- Statement 717–728 and `A5:fitted` untouched. Heads `\emph{Notation.}`, `\emph{Step 1 (the fitted part).}`,
  `\emph{Step 2 (the odds against the empty model).}`, `\emph{Conclusion.}` stay at line starts.
- Comment 730–737: keep (i) the diverging-multiplier sentence with its parenthesis, (ii) "the first bullet holds for
  every $c<1$ … the constant $C$ of (II-a) cannot be below $1$" **with** its parenthesis (it is the proof of B2
  remark 4's last claim). Drop the final sentence (printed at B2 230–231 and `B_assumptions` 349–350).
- Proof: target 45 lines from 55. Allowed: state the expansion
  $\norm{PY_c}^2=\beta_n^2\norm{a_1}^2+2\beta_n\norm{a_1}h_1^\top\varepsilon+\norm{P\varepsilon}^2$ once, for a projection $P$
  with $Pa_1=a_1$, and use it for $\AfiveCen$ in "Facts" and for $P_S$ in Step 1; run the three bullets of Step 2 into
  prose. Keep every numerical fact: the prior ratio $\tfrac13$, the eigenvalues $n-1$ and $(n-1)(1\pm r_{12})$, the
  bound $-\tfrac{k'}2\log\tfrac{n+1}2$, $Q_S\ge(n-1)(1-t_S)$ from Lemma `A5:Q`, $-\log(1-u')\le u'+u'^2$ on $[0,\tfrac12]$,
  $\nu t_S=\tfrac12C_\beta^2\ell_n(1+o_P(1))$, the final display and $C_\beta^2/2<1\le k'$.
- Extra acceptance: the notes list, for each sentence of `prop:B-Cbeta` (`B_assumptions` 334–342) and of B2 remark 4,
  the line of the new text that proves it.

**Card A2 (Opus), l.593–713: reading in words, Remarks 3, 1, 2.**
- Z9. "Headline and fitted intercept": keep, at most five lines. "Scope": unchanged (locked citation of `A3:R`(a)).
  "Part I", "Part II, (II-a)", "Part II, (II-b)": one line each, head kept (or delete with X3). "The target": head,
  then one sentence: under A1, $\bC=\bstar_{\Cc}+\eta$ (Appendix `app:B-mis`); this is not used in the proof. Delete the
  `\todo` and the letter $\gamma$.
- Z10. Radius paragraph: keep the head, the formula of the radius and the two criteria (three lines); drop the
  example and its check (or delete with X3).
- Z11. Remark 1. Keep `\emph{Claim.}` and restate the claim so that N4(ii) proves it: all hypotheses of (II-b) hold
  eventually; $\Var(\beta_1\mid T,\Dn)=\E[v\mid T,\Dn]/(n\hat s_1^2)\to1$ in probability; and
  $\Pi\{\norm{\beta-\bC}_2>\tfrac14\mid\Dn\}\ge2\bar\Phi(\sqrt2/2)-o_P(1)$, which exceeds $0.47-o_P(1)$. Proof:
  (1) the hypothesis check, kept in substance (648–653); (2) $G_T=n-1$, $H_T=n^2$, so (P2), (P4) give the variance;
  $n\hat s_1^2\to1$ and $\E[v\mid T,\Dn]\to1$ exactly as at 662–665; (3) on $S=T$,
  $\norm\delta_{\rm st}=\sd(x_1)\abs{\delta_1}=\abs{\delta_1}/\sqrt n\le\norm\delta_2/\sqrt n$, so
  $\Pi\{\norm\delta_2>\tfrac14\mid\Dn\}\ge\Pi\{\norm\delta_{\rm st}>\tfrac14\sigC/\sqrt n\mid\Dn\}-\delta_n$, and
  Lemma `A5:N4`(ii) with $M=\tfrac14$, $s_{\Cc}=1$, $\sigC=1$ ends it (forward reference; its proof does not use this
  remark). Recompute $2\bar\Phi(\sqrt2/2)$ and print a bound you have verified. Drop 671–672. Target 19–21 lines
  from 31.
- Z12. Proof of N2: target 11 lines. Keep: the hypothesis check; disjoint balls; the two-point inequality
  $P^{(1)}(\mathcal A_1)+P^{(2)}(\mathcal A_2)\le1+\mathrm{TV}$; TV as the mean of the conditional TV (same design law);
  the formula $2\Phi(b\sqrt V/(2\sigma))-1$; $\E V=2c$; concavity and Jensen. Afterword: three lines (the sequence
  depends on the procedure; $\phi_n(M)=c/n$ there; (II-a) still contracts in $\norm\cdot_{\rm pr}$).
- Extra acceptance: the notes map every sentence of B2 remarks 1, 2, 3, 8 to the line that proves it.

**Card A1 (Sonnet), l.1–592: the proof proper.** Edits are deletions and pointers only; no argument is rewritten.
- Z1 (9–23, 36, 77–79): one paragraph listing the same inputs with the same `\ref`s, the lock spans
  `Corollary~\ref{cor:many}(i), display~\eqref{eq:cor2i}` and the five lemma references intact; end with "Nothing
  inside the proofs of these results is used." Delete l.36. Classical tools: same list, at most two lines, title kept.
- Z2 (103–110): N(b) in five lines; keep each transformation rule ($X_j$, $\hat s_j$, $G_S$, $H_S$, $Q_S$, (P1), (P2),
  (P4), $\bC_j$; then $s_y$, $\tilde y$, $\bar\theta_S$, $B_S$).
- Z3 (129–138): "The inner integral is $\mathsf a_\sigma\mathsf a_\mu(x)$ of `A5:aff` (Lemma `lem:B-hell`(a), which has
  no condition on the law of $x$)". Delete l.140 after checking that l.352 and l.455 each say "$g=f$" with
  $(a,b,v)=(\hat a,\beta,v)$. Delete 245–246.
- Z4 (258–264): read the setting of Lemma `A0t:ridgefit` (`A0t_tools.tex` 112–115, 144–147). If it covers every
  nonempty set of retained columns with $\lmin(G_S)\ge g$, replace the proof by: the first display is Lemma
  `A0t:ridgefit` applied to $\tilde y$ ($Q_S=\tilde y^\top(I-\mathsf M_S)\tilde y$); multiply by $s_y^2$ for the second.
  If it does not, leave the proof and say so in the notes.
- Z5 (356–360), Z6 (396; 398–405: "By `A5:exact`, Lemma `A5:C`(iv) applies with $b^\circ=\bC_S$ and the residuals
  $u_i$. In its second display the last two terms are $O(1/n)$ on $\mathcal O_0$, because … (Lemma `A5:SL`(a), (e)).
  For the first, …"; 423–425), Z7 (436–440: keep "Here $n_0(M)$ is the threshold … $C_q$ computed at $s_{\Cc}$" and
  "the posterior probability in the display is read as $1$ … (Section `A5:conv`)"; 476), Z8 (580–582, 590–591).
- F1 (448): write "(by the definition of $n_0(M)$ in Section `A1:sec:const`, applied to the candidate problem through
  Corollary `cor:many`(i); see also remark 2 in Appendix `app:rem-thm1`)"; the words before it are a lock span and do
  not move. At l.437 write "is at least" for "depends on" (the statement of Theorem 1 says only "depends on"; the
  definition, `A1_thm1.tex` l.348, gives the inequality). Check that `A1:sec:const` exists before citing it.
- Do not touch: Step 2 of (II-b) l.516–579 apart from Z8; the paragraphs "Constants." and "Where the hypotheses
  enter." (CP1 D-C3-12 cites the latter).
- X1, X2 only if the manager says the relaxation is in the checker.

**Card A5 (Haiku), after the four cards.** Run `tools/lockcheck.sh` and `tools/build.sh`; report pages, errors,
undefined, multiply-defined and the page of each `A5:*` label against the baseline in §1; `grep -n '\\todo'` in A5
(expect none); list every `\ref`/`\eqref` in A5 whose target is outside A5 and confirm that it resolves
(new ones: `A0t:ridgefit`, `prop:B-A8b`, `app:rem-thm1`, `A1:sec:const`, `app:B-mis`); confirm `git status` shows only A5 and the pod
folder.

**Card B (Opus), held; no edit of A5.** Write `commitB/B_PATCH.diff` against the commit-A text and
`commitB/LEAN_MEMO.md`. Patch: B1 (PZ as a step of the proof of HL, with its two-line Cauchy–Schwarz proof in place;
Lemma `A5:PZ` removed), B2 (the statement and proof of SB become the first paragraph of the proof of ID, with
$t_0$, $p_0$, $\lambda_\Gamma$, $\rho_0$ defined there) and B3 (ID stated as "for every $\epsilon>0$ there is
$\eta(\epsilon)>0$ such that …", the three bounds with the intercept kept; $\eta_0$, $K_0$ move into the proof, and
l.602–604 of the reading cites the proof's bound). Memo: old → new label map (L30, L33 gone; S07, S10 remain Lean
helpers with no paper label); the shift of Lemma A.k numbers; the list of Lean docstrings and CP1/PLAN lines that
name `A5:PZ` or `A5:SB`; the statement that no Lean proof line changes; the fidelity note on N(c) (R16) and on ID
(R18); option O1 written out as a sketch (which ThmM lemmas would replace `lemma_A5_ID`) for the manager, marked "not
adopted". The patch is applied only after the Lean lead announces the freeze and the manager approves it.

## 7. Flags on locked items

- **F1 (citation).** A5 l.448 cites "Theorem 1, Remark 2" with no `\ref`; the Lean lock list could not trace it (U3).
  It is remark 2 of `app:rem-thm1` (B2 l.14–17). The inequality $n_0(M)\ge n_{C_qM+1}$ itself comes from the definition
  of $n_0(M)$ (`A1_thm1.tex` l.348, `A1:sec:const`); the statement of Theorem 1 says only "depends on". Fixed in card
  A1, outside the lock span. The fix cites a label of A1, which Pod 2 keeps (`B_assumptions` quotes it).
- **F2 (a signed sentence without a proof in A5).** B2 remark 5 prints "For the empty target in (I-b), any fixed
  positive multiplier suffices". Lemma N4 covers nonempty targets only; the proof is in `COR3.md` Part F (F-1) and not
  in A5, and it uses Theorem 3(iii), which the proof of the corollary does not use. Card A4 adds it (+2 lines).
- **F3 (visible TODO).** A5 l.623–625 prints a red "[TODO: port the three structured cases…]" in the PDF. The cases
  are printed at `B_assumptions` 511–520; card A2 deletes the TODO. The same paragraph writes $\gamma$ for the vector
  the paper calls $\eta$.
- New read-only dependencies of A5 after commit A: `A0t:ridgefit` (§A.1; already frozen for Pod 3), `A1:sec:const`
  (A1; Pod 2 keeps the label), `prop:B-A8b`, `app:rem-thm1`, `app:B-mis` (locked files). The citations of `A3:M0`(a),(b), `A3:R`(a), `eq:cor2i`, `lem:B-score`,
  `lem:B-hell`(a), `lem:B-des`, `T1s:null` are unchanged.
- Z11 and Z13 re-word proofs that no Lean file checks. Their gate is the non-author Fable read; ask it to recompute
  the numbers of Z11 and to re-derive the final display of SH.

## 8. Reconciliation with the scout

`plan/SCOUT.md` (Opus 5.5, written without reading this plan) was read after the plan was drafted.

**Agreement.** Same headline: about 85 lines (1.3–1.4 pp) with the checker as it is, about 2 pp with the remarks
subsection exempted, commit B small and not advised before the freeze. Same verdicts: the proof proper is tight and
Lean-mirrored; keep N2; delete the printed TODO; fix the U3 pointer; add the empty-target line; the same two remark
environments and the same heads are the checker-blocked cuts. The scout re-derived the constants of (I-b), (II-a),
$C_R$, SH, N4 and N5(b) and found no error.

**Adopted from the scout** (already in the tables and cards above): the definition in `A1:sec:const` as the source
of $n_0(M)\ge n_{C_qM+1}$, and "is at least" at l.437 (C2); that the empty-target proof uses Theorem 3(iii) (C3);
the $j\in S$ clause in N5(e) (C6); l.140 and the classical-tools paragraph (its Z3, Z4); the stale phrases of the
reading as a reason for X3 (C4); the two checker gaps (C5); ID without $\eta_0$, $K_0$ as B3 (its L4).

**Differences, with my ruling.**
| Point | Scout | This plan | Ruling |
|---|---|---|---|
| (II-a) input display, l.433–435 | replace by `\eqref{eq:cor2i}` (−3 more) | keep | keep: Steps 2–3 name "the bad set of Corollary 2(i)" and the lock list cites l.429–440 for X03 |
| "Where the hypotheses enter", l.491–494 | 4 → 2 lines | untouched | untouched: CP1 D-C3-12 cites it |
| Remark 1 proof | same argument, tighter | through N4(ii), claim restated (−4 to −6 more) | mine, with fallback: if the gate reader objects to the forward reference, card A2 uses the scout's version |
| Statements of N2, N4, N5 | shorten (−12, needs exemption) | frozen | frozen: N4, N5 mirror B2 remarks 5, 7 item by item, and there is no Lean gate |
| "The target" pointer | A3 l.587–590 | `app:B-mis` | `app:B-mis` (locked file; A3 has a held commit B) |
| Last sentence of N5 afterword ($\SzC=\emptyset$ in (II-b)) | keep | drop | drop: B2 245–246 prints it and it "needs no proof" |
| Merge steps of (I-b), (II-a) (its L1, L2) | listed, not advised | not listed | not adopted: −7 lines against cited step numbers |
| PZ and M4 by citation (its L3) | −12, not advised | PZ only, inline (B1) | B1: M4 carries the constant $128L^4$ that HL uses |
| Reorder remarks; pointer inside SH statement (its F6, F7) | 0 lines | — | not adopted (environment body, no saving) |
| Its claim that the empty-target sentence "is not in `COR3.md`" | — | it is, Part F, F-1 (l.1100–1104) | cite F-1 in card A4 |
