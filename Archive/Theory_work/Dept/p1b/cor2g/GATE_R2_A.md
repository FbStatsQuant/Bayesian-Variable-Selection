# GATE_R2_A — rebase gate, Corollary 2G (Phase 1B Pod 1)

Reviewer: independent, non-author. Date: 2026-12-09.
Reviewed: branch `theory/p1b-cor2g-r2` at `54d9797c5` (base `origin/main` = `70c94d056`); old base `aedc6e2a`; delivered tip `7e1dbf97`.
Paths below are relative to `Manuscript/jrssb_draft/`.

**Verdict: PASS.** No blocking findings. Three non-blocking notes, none needs an edit before merge.

## 1. Rebase integrity — PASS

- `git diff 7e1dbf97 HEAD -- appendix/A4_cor2g_part1.tex appendix/A4_cor2g_part2.tex`: empty.
- `git merge-base origin/main HEAD` = `70c94d056`; six commits on top (c8eb639f8, 5aceba002, 3a5fefe6f, facee96c7, 393c1c6bd, 54d9797c5).
- `git diff origin/main HEAD --stat`: the two proof files, `refs.bib` (+11 lines = the one entry `BobkovChistyakov2014`, appended after main's `Oliveira2016`), and 29 files under `Theory_work/Dept/p1b/cor2g/`. Nothing else.
- Working tree clean at review start.

## 2. Cited items still say what is used — PASS

### 2a. External labels cited by the two proof files (36 keys; 11 are the proof's own `A4:s*` section anchors made by `\AfourPart`/`\AfourSub`, so 25 are external)

| Label | Defining file | File changed aedc6e2a→main? | Result |
|---|---|---|---|
| `A2:smoother`, `A2:weights`, `A0t:weights`, `A2:slab`, `A2:summaries`, `A2:scalar`, `A2:chisq` | `appendix/A0t_tools.tex` | yes | Statements untouched. The three hunks are a comment before `A0t:mix`, a parenthetical inside the proof of `A2:sampvar`, and a new proof of `A2:isometry` (Oliveira 2016). None of these three lemmas is cited by Cor 2G. |
| `lem:B-des` (I §1.2, l.163 and l.186) | `appendix/A0e_design.tex` | yes, statement rewritten | See below. Still gives everything used. |
| `lem:B-aux-chi` (II l.366, item (a)) | `appendix/A0i_cited_proofs.tex` | yes | Lemma untouched; main only removed `lem:B-aux-mix`, which Cor 2G does not cite. |
| `cor:manyG`, `thm:dist`, `thm:select`, `eq:thm1` | `sections/04_main_results.tex` | yes, l.815 only | Cited statements untouched (Theorems 1–2 at l.23–90, the "Meaning of $O_P$" paragraph, `n_{C_q+1}` at l.56). |
| `lem:B-post`, `lem:B-score`, `lem:B-scale`, `lem:B-hell` | `appendix/A0c_tools.tex` | no | These route to `A2:summaries`, `A2:closedform`, `A2:smoother`, `A2:invariance`, `A0t:ridgefit`, `A0t:condlaw` in `A0t_tools.tex`, whose statements are untouched. |
| `prop:B-R2`, `app:assumptions` | `appendix/B_assumptions.tex` | no | — |
| `app:rem-cor2g` | `appendix/B2_result_remarks.tex` | no | — |
| `app:prelim` | `appendix/A0_preliminaries.tex` | no (its inputs `A0a`, `A0b` changed) | See below. |
| `eq:HS`, `sec:set-post`, `sec:set-dens` | `sections/02_model_method.tex` | no | — |
| `sec:asm-gen` | `sections/03_assumptions.tex` | no | — |

`macros.tex`, `main.tex`, `appendix/A_proofs.tex` are unchanged, and main added or removed no `\newcommand`/`\providecommand`/`\def`/`\let` line anywhere under `Manuscript/jrssb_draft/`, so the proof's local `\providecommand` helpers (`\AfourLab`, `\Ar`, `\AfourPart`, `\AfourSub`) cannot be shadowed.

**`lem:B-des` in detail.** Main deleted the estimate items (a)–(g) and moved their content into the proof and into the new `lem:B-gram`; the items (P), (P$^+$), (i)–(v) keep their labels. Cor 2G uses only "items (i), (iii), (iv), (v)" on $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$, and the events $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$:

- Events and constants ($\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$, $\mathcal E^+_{\rm des}$, $g_0=c_\psi/8$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$): defined in the "Design events" paragraph before the lemma, unchanged.
- (i): $\frac12\le\hat s_j^2/\Var(x_j)\le2$, $p_{\rm ret}=p\ge2$, $\theta^*_j\ne0\iff\beta^*_j\ne0$ — unchanged; gives the three facts quoted at l.188.
- (iii): under A5 on $1\le|T|\le q'$, $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$ — same content, gives (WF).
- (iv): under A6 and $s_0\le q'$, $\|\mu\|^2\le nM_E\sigma_*^2$, $\|\theta^*\|^2\le nM_C\sigma_*^2$ — unchanged; gives (E), (C) at unit residual variance.
- (v): (DG) for disjoint $S,J$ with $|S\cup J|\le q'$ — same bound, now pointing to display `eq:B-des-dg`; gives (DG).

Cor 2G does not use (a)–(g), (P), (P$^+$), (W), `lem:B-aux-subg` (deleted on main), `lem:B-window`, or the deleted "level $M=1$" paragraph. Its own probability bound for $\mathcal E_3$ and its own sub-Gaussian facts (`A4:lemB`) are internal.

**`app:prelim` in detail.** Part I l.46 uses "the $\R^n$ lemmas of Appendix `app:prelim`", i.e. the tools lemmas above. Part I l.25 and l.679 use the terms "proof domain" and "failure convention". Main moved that paragraph from `A0b_notation.tex` to `A0a_setting.tex` ("Exceptional data sets (the proof domain)"), same content. The notation-table rows main deleted (`\Pi_{X,\theta^*,e}`, `\mathsf Q_S`, `\mathsf M^{(c)}_T`, contraction-result constants) are not used in the Cor 2G proof.

No hard-coded external numbers in the proof files (only the bibliographic "Corollary 2, eq. (4), p. 100" of Bobkov–Chistyakov).

### 2b. Main citing Cor 2G labels

Only two incoming references exist in the tex tree outside the proof files, and both targets exist with the expected content:

- `sections/04_main_results.tex:329` → `app:cor2g` (the proof's `\subsection`, Part I l.14).
- `appendix/B_assumptions.tex:600` → `A4:propCounter` (Part II l.370, "Proof of Proposition `prop:B-R2`(b),(c)").

No file on main cites any other `A4:` label, uses `\Ar{}`, or refers to steps of the Cor 2G proof. The rewritten A3, A5, A6, A7 mention Cor 2G nowhere.

## 3. Statement and remarks — PASS

- `sections/04_main_results.tex` l.257–330 at HEAD is byte-identical to the same range at `aedc6e2a` (the only hunk in the file is at l.812–818).
- `appendix/B2_result_remarks.tex` and `appendix/B_assumptions.tex`: no diff `aedc6e2a..HEAD`.

So the reviewed proof proves the current statement; the review record of `DELIVERY.md` §4 carries over.

## 4. Build spot-check — PASS

`git archive HEAD Manuscript/jrssb_draft` into a scratch directory outside the repo; removed aux files and the tracked `main.pdf`; pdflatex → bibtex → pdflatex ×2:

- 172 pages; 0 `!` errors; 0 undefined references or citations; 0 multiply-defined labels; 0 BibTeX warnings.
- `main.bbl` contains both `BobkovChistyakov2014` and `Oliveira2016`.

## Findings

**BLOCKING:** none.

**NON-BLOCKING:**

- **N1 (build recipe).** After the third pdflatex pass the log still says "Label(s) may have changed. Rerun". A fourth pass clears it; the `\newlabel` lines of `main.aux` are identical between passes 3 and 4 and the page count stays 172, so the printed references were already right. If the merged-tree check greps for this line, run one more pass.
- **N2 (duplicate hyperref destinations).** 59 `pdfTeX warning (ext4): destination with the same identifier` lines for `equation.A.21`, `A.34`, `A.54`, `A.58` (46 of them for `A.34`, emitted while the two A4 files are read). This is the warning `DELIVERY.md` records as pre-existing at the old base under the numbers A.29/49/53. It affects PDF link targets only, not printed numbers. I did not build `origin/main` alone to compare counts.
- **N3 (main side, not Cor 2G; no action for this pod).** In main's `lem:B-des`, $c_D:=g_0/(1+g_0)$ and display `eq:B-des-dg` now sit in the proof rather than the statement. Cor 2G's (DG) item restates the bound and defines $c_D$ itself, so its citation "by (v)" is self-sufficient.

## Not checked

- The mathematics of the proof was not re-reviewed (out of scope; files are byte-identical to the reviewed tip).
- `lock_check.sh` and `stmt_check.py` were not re-run; the statement comparison in §3 was done directly with `git show`/`cmp`.
- `Lean/` was not examined.
