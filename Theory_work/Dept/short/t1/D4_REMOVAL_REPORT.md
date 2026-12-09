# D4X — removal of the older misspecification branch from §A.1

Owner decision 2026-12-08. Agent D4X, Team T1. Branch `dept/theory-a1-short`; pre-cut tag
`pre-cut-misspec-branch` = `586524ea` (pushed). One commit: deletions + redirects + this report.
Ledger: dead-duplicate cleanup, separate from Theorem 1's savings. No proof rewritten; no
main-text file (`sections/`, `main.tex`) touched; no theorem statement touched.

## 1. Lines and pages removed

| File | tex lines removed | added | net |
|---|---:|---:|---:|
| `appendix/A0h_proof_M.tex` (whole file, `git rm`) | 643 | 0 | −643 |
| `appendix/A0a_setting.tex` (l.161–245 cut, 85 lines; roadmap l.9–13 + header comment reworded) | 92 | 6 | −86 |
| `appendix/A0_preliminaries.tex` (roadmap, `\input`, header comment) | 11 | 8 | −3 |
| `appendix/A0b_notation.tex` (1 sentence, 9 table rows, caption) | 13 | 2 | −11 |
| `appendix/A0c_tools.tex`, `A0d_cited.tex`, `A0e_design.tex`, `A0i_cited_proofs.tex`, `A1_thm1.tex`, `A5_cor3.tex` (redirects) | 12 | 10 | −2 |
| **Total** | **771** | **26** | **−745** |

Pages (full `main.tex`, 4 pdflatex passes + bibtex): **243 before → 231 after (−12 pages)**.

The A0a cut is exactly the subsubsection "Misspecified models: auxiliary propositions": from the blank
line 161 after the last line of the `cor:th-fixed` paragraph (l.160, kept) through l.245 = end of file.
Nothing of the selection material (l.89–160) was cut.

## 2. Removed labels → citing places (file:line BEFORE the cut) → action

Removed labels (verified by grep of `\label` in A0h and A0a l.161–245): `sec:B-proof-M`, `eq:B-M11`,
`eq:B-M12`, `eq:B-M13`, `lem:B-pop`, `lem:B-F1`, `lem:B-F2`, `eq:B-M31`, `rem:B-F2-event`, `lem:B-lil`,
`eq:B-M41`, `rem:B-lil-raw`, `eq:B-M51`, `eq:B-M52`, `eq:B-M61`, `eq:B-M62`, `eq:B-M63`, `rem:B-F2-all`,
`eq:B-M71`, `eq:B-M72`, `rem:B-M-moment`, `lem:B-red`, `lem:B-aux-below` (A0h, 23 labels; the list in the
brief is exact) and `sec:theory-mis`, `eq:th-pseudo`, `thm:th-mis`, `cor:th-many` (A0a). Every label not
listed below had no citation outside the removed text. No citation anywhere in `sections/`, `main.tex`,
`B_assumptions.tex`, `B2_result_remarks.tex`, `A2_thm2.tex`, `A0f`, `A0g`.

| Label | Cited at (before) | Action |
|---|---|---|
| `cor:th-many`, `sec:B-proof-M` | `A0a_setting.tex:9–13` (roadmap: "five auxiliary results … two results under misspecification … Propositions th-dist–th-many … Sections B-proof-D–B-proof-M") | Reworded: "three auxiliary results on the exact posterior: the consistency of the fitted density, and the selection of the true model and its corollary for fixed effects. They are stated as Propositions th-dist–**cor:th-fixed** below, with their proofs in Sections **B-proof-D and B-proof-S**." |
| `cor:th-many`, `sec:B-proof-M`, `thm:th-mis`, `lem:B-aux-below` | `A0_preliminaries.tex:21–33` (roadmap) | Reworded: "Propositions th-dist–**cor:th-fixed**, the results on density consistency and on the selection of the true model …"; "Sections B-proof-D **and** B-proof-S prove Proposition th-dist, and Propositions th-select and cor:th-fixed." The two sentences describing the proof of th-mis/th-many and the example (aux-below) deleted. |
| — | `A0_preliminaries.tex:44` | `\input{appendix/A0h_proof_M}` deleted; header comments l.2–4 updated (comment only). |
| `sec:B-proof-M` | `A0b_notation.tex:14–16` ("In Section B-proof-M the design is the candidate design: …") | Sentence deleted. |
| `sec:theory-mis`, `eq:th-pseudo`, `cor:th-many` | `A0b_notation.tex:86–91` (6 rows: $\mathcal C,p_{\mathcal C},\Dn^{\mathcal C}$; $\Pi(\cdot\mid\Dn^{\mathcal C})$; pseudo-true $\alpha_{\mathcal C},\dots$; $\Sz^{\mathcal C},f_0,P_{x_{\mathcal C}}$; $s_{\mathcal C},b^{\mathcal C}_j$; $O,\gamma,\alpha_O,\varepsilon_O,\tau^2$) | Rows deleted. Check: no surviving A0 file uses these symbols; the surviving users (A3, A5, A1, B_assumptions, main text) define them locally with their own macros (`\Cc`, `\bC`, `\sigC`, $\tau_y^2$), so no row also served surviving material. Caption of Table 3: "misspecification, and the design objects of the proofs" → "the design objects of the proofs". |
| `sec:B-proof-M` | `A0b_notation.tex:137–139` (3 rows: population moments $\mu_x,\Sigma,c_{xy},\sigma_y^2,\Upsilon,\sigma^2_S,\rho^2_S$; sample moments $\hat\Sigma,\hat c_{xy},Y_c,\mathrm{RSS}_S,\check X_S$; $u,u_i,U;\mathcal B_0,\mathcal B_1;\mathsf V$) | Rows deleted. Same check: $\Upsilon$ (A2, A4), $\mathsf V$ (A4), $\check X_S$ (A7), $\rho^2_S,c_{xy},Y_c,\mathrm{RSS}$ (A3, A5) are defined locally there with other or self-contained meanings. |
| `sec:B-proof-M` | `A0c_tools.tex:289–290` (remark after `lem:B-hell`: "Section B-proof-M uses part (a) with a target that is not the truth.") | Reworded (HQ instruction): "…; the proof of Corollary~\ref{cor:coef} (Appendix~\ref{app:cor3}) uses part~(a) with a target that is not the truth." Fact checked: `A5_cor3.tex:135` uses Lemma B-hell(a) with target $f_0$. |
| `thm:th-mis` | `A0d_cited.tex:7–9` ("The proof of Proposition th-mis uses, besides Section B-tools, only the SLLN \citep{Kolmogorov1933} and the LIL of \citet{HartmanWintner1941}.") | Sentence deleted. Side effect: `Kolmogorov1933` is no longer cited anywhere, so it leaves the bibliography (HartmanWintner1941 is still cited in A3). |
| `lem:B-aux-below` | `A0e_design.tex:235` ("Lemma aux-below shows that a constant below $\sqrt2$ is not sufficient") | Redirected to `prop:B-Cbeta` (`B_assumptions.tex:242`: the same two-candidate example, $C_\beta<\sqrt2$, stated for Theorem 2(b); its proof is `A5:SH`). The sentence is about sufficiency of $C_\beta$ for selection, which is exactly what `prop:B-Cbeta` states. |
| `sec:B-proof-M` | `A0i_cited_proofs.tex:7` ("no result of Sections B-design–B-proof-M") | Range end → `sec:B-proof-S`. (T2's selection-branch cut will need to move it again to `sec:B-proof-D`.) |
| `lem:B-red` | `A1_thm1.tex:150` ("(I-7) The candidate problem (Lemma B-red)") | → `A3:R`. |
| `lem:B-red` | `A1_thm1.tex:435` (Cor 2(i) proof, items (a)–(d)) | → `A3:R`; letters (a)–(d) match, see §3. |
| `lem:B-pop`, `lem:B-red` | `A5_cor3.tex:21` (list of cited lemmas) | → `A3:M0` and `A3:R`. |
| `lem:B-pop` | `A5_cor3.tex:32` ("by Lemma B-pop(a),(b) the minimiser is unique and [normal equations]") | → `A3:M0(a),(b)`. |
| `lem:B-red` | `A5_cor3.tex:607` ("the Gaussian linear model holds for the candidates (Lemma B-red(a))") | → `A3:R(a)`. |
| `eq:th-pseudo` | only in the deleted A0b rows | No surviving sentence needed a pointer. |
| `rem:th-thresholds` | — | Contains no removed label; untouched (T2's). |

`A2_thm2.tex`: grep finds no citation and no prose naming of `lem:B-aux-below` (nor "Two candidates"); nothing to do.

## 3. Twin check

**`lem:B-pop` (A0h l.102) vs `A3:M0` (`A3_thm3.tex:155`).** Same hypothesis (A8(a)), same five items, same
letters. (a) unique minimiser, $\beta^S=\Sigma_S^{-1}c_{Sy}$, $\alpha_S$, $\sigma_S^2$ formula, monotonicity,
$1-\rho_S^2\ge1-\rho_{\mathcal C}^2>0$ — identical (A3 writes $m_S,\tau_y^2$ for $\mu_{x,S},\sigma_y^2$, and adds
$\Gamma\succ0$). (b) normal equations $\E u=0$, $\E(x_ju)=0$, $\E u^2=\sigma^2_{\mathcal C}$ — identical
($\E(Zu)=0$ for $\E(\check xu)=0$). (c) supersets share the pseudo-true value; (d) risk gap; (e) log score and
uniqueness of $f_0$ — identical in content. Consumers: `A5_cor3.tex:32` uses (a) uniqueness and (b) normal
equations, and displays them as `A5:normal` — exactly `A3:M0`(a),(b). `A5_cor3.tex:21` is a list entry.

**`lem:B-red` (A0h l.486) vs `A3:R` (`A3_thm3.tex:574`).** Same setting (deterministic $\mathcal C_n$,
$2\le|\mathcal C|\le n^A$, A9$'$; stated just before the lemma in A3). `A3:R` has an extra first item
**(o)** (target well defined), printed as `\item[(o)]`, which does not step the counter, so the remaining
items keep the letters (a)–(e) of `lem:B-red`: (a) i.i.d. pairs, Gaussian linear candidate model, A1 for the
candidate problem — identical; (b) true law $f_0$, support $\SzC$, effects $b^{\mathcal C}_j$ — identical;
(c) A10 is A2, $p'\le n^A$ is A3 — identical; (d) posterior is the method's posterior on candidate data, events
are functions of $\DnC$ — same content (A3 phrases it for Corollary 2 and adds the law $P'_n$);
(e) A4–A6 inherited, A7$'$ (and A10) not — same content. Consumers: `A5_cor3.tex:607` uses (a) (Gaussian linear
model for the candidates) = `A3:R`(a). `A1_thm1.tex:435–443` restates (a), (b), (c), (d) under those letters
= `A3:R`(a)–(d). `A1_thm1.tex:150` cites the lemma as a whole. No letter had to change.

## 4. Lean

grep of all removed labels and of `A0h`/`proof_M` over `Lean/**/*.lean` and `Lean/*.md`: one hit,
`Lean/LOG.md:85`, a dated log entry (2026-11-30) recording the owner's plan order
"Thm 1 → thm:th-select → cor:th-fixed → thm:th-mis → cor:th-many" for the old `03_theory.tex`. It is a
historical record, not a pointer into the current paper; **left unchanged**. No `.lean` file hit; no Lean
edit in this commit.

## 5. Build

Copies of `Manuscript/jrssb_draft` in the scratch directory (outside the repo); `main.pdf` removed from the
copy; nothing built inside the repo. Commands, in the copy:
`pdflatex -interaction=nonstopmode main.tex; bibtex main; pdflatex …; pdflatex …; pdflatex …` (4th pass to
clear "Label(s) may have changed", present after pass 3 in both builds).

| | before (586524ea) | after |
|---|---:|---:|
| undefined references | 0 | 0 |
| undefined citations | 0 | 0 |
| multiply-defined labels | 0 | 0 |
| pages | 243 | 231 |

The tracked `main.pdf` is untouched.

## 6. Commit

SHA and push state: in the HQ reply (this file is part of the commit). Tag `pre-cut-misspec-branch` →
`586524ea`, pushed. Points I was not fully sure about:
- `A0c` remark: the first clause "Part (b) is used only with $f^\dagger=f^*$, in the proof of Proposition
  th-dist" is pre-existing and arguably incomplete (A1_thm1 and A4 also use (b)); not a removed label, left as is.
- `A0e` redirect: `prop:B-Cbeta` speaks about Theorem 2(b) (main text), while the A0e sentence speaks about
  Proposition th-select; same example and same constant, so the redirect is exact in content. T2's selection
  cut may delete this sentence anyway.
- `Kolmogorov1933` drops out of the bibliography (no longer cited).
