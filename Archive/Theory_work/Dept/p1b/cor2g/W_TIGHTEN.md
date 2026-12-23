# Cor 2G Phase 1B, commit 3: tightening pass (writer notes)

Writer: Opus 5.5 implementation sub-agent, 2026-12-09. Base: commit 2 `d4a8c039`. Files: `A4_cor2g_part1.tex`
(727 → 704 lines) and `A4_cor2g_part2.tex` (430 → 427 lines). Uncommitted.

## Result

| | d4a8c039 | commit 3 (working tree) |
|---|---|---|
| Source lines, Part I + Part II | 1,157 | 1,131 (**−26**) |
| Whole PDF | 188 pp | **187 pp** |
| §A.5 (A.5 heading → A.6 heading, pdftotext fractional) | 20.00 pp (STATE.md method: 19.96) | **19.12 pp** (−0.88) |
| build_check.sh (working tree) | — | 0 errors, 0 undefined, 0 multiply defined, 0 bibtex warnings; only the pre-existing equation.A.29/49/53 destination warnings |
| Overfull hboxes | 3 | 3 (the same three: Part I 138–141, 239 (was 248), 767–774 elsewhere) |
| lock_check.sh | — | **PASS** (removed labels vs aedc6e2a = 10, as at commit 2) |
| Labels in both files vs d4a8c039 | — | identical set (no label added, removed or renamed) |
| LF endings | — | yes (0 CR in both files) |

The page measure locates the `A.5. Proof of Corollary 2G` and `A.6. Proof of Corollary 3` lines in `pdftotext -layout` and
uses (page index + line/lines-on-page). Re-measured on d4a8c039 with the same script: 20.00. So the −0.88 pp delta is
like for like; on the STATE.md scale the new value is about 19.08.

The page gain is mostly from turning seven short displays into inline text, merging the three Lemma SC proof environments,
and the §3.5 merge. Source-line savings understate it.

## Edits (old lines at d4a8c039 → new lines in the working tree)

| # | Source | Old → new | Saved | What | Risk notes |
|---|---|---|---:|---|---|
| 1 | Scout 10 (part) | I 17, 19–20 → deleted | 3 | Dropped the roadmap sentence and the "Inputs" paragraph | Pure exposition. The hypotheses at I 15–16 stay. |
| 2 | **Review fix 3** | I 59–62 → 56–59 | 0 | Size cap: the capped posterior $\pi^w$, (0.2) and the draw laws are now stated "for data with $p_{\rm ret}=p$ and $s_y>0$"; "If moreover $n\ge2s$". | This is the reviewer's wording fix. (0.2) is unchanged. |
| 3 | **Review fix 2** | I 68–71 → 64–68 | −1 | Uniformity sentence: thresholds uniform over $p,s_0,\bar m$; $n_{\rm II}$ checks every $1\le s_0\le s$; each result uses its stated level range ($[1,(\log n)^2]$ for the good event, (2.1) for (E4′) and density, $t=\log n$ for selection). | Wording only. |
| 4 | Scout 6 (part) | I 187–198 → 185–195 | 2 | "What the design event gives": items now cite Lemma B-des (iii) for (WF), **(v)** for (DG), (iv) for (E),(C). The inline re-derivation of (DG) from A2:smoother(e) was dropped. | Checked against A0e_design.tex 74–79, 95–112. (v) needs the hypothesis of (iii) (A5, assumed) and $\lvert S\cup J\rvert\le q'=\min(q,p)$, which holds. Its $c_D=g_0/(1+g_0)$ is the same. The facts (WF), (DG), (E), (C) and their labels are unchanged. |
| 5 | Review opt. 1 + scout 2 | I 217–250 → 213–241 | 5 | Lemma SC: one proof with (a), (b), (c). In (b), the half-net and Chernoff steps are now one sentence. In (c), the lower bound $\ge\frac12e^{\lVert w\rVert^2/(2\varkappa)}$ goes on the completing-the-square display, so the separate display of the same integral is gone. | Same argument (Route A of the Lean sketch §2.1). The truncated-moment end (Tonelli, A2:chisq(b) at $\tau=4R^2$) is untouched. Statement unchanged. |
| 6 | Own (display → inline) | I 343–344 → 334 | 1 | Lemma 2.1 proof: the bound on $x_d$ is now inline. | None. |
| 7 | Scout 8 (part, proof only) | I 381–394 → 371–383 | 1 | Lemma 2.2 proof: (N2′) and (E5′) are done together. First (1.1) and (S) bound both $\lVert\mathsf W_{J\mid S_0}\rVert^2$ and $\lVert\mathsf W_{S_0}\rVert^2$ by $8\varkappa x_{s_0+j}$. Then (N1′) gives $\sqrt n\lvert\bar\varepsilon\rvert\le\frac32K\log n$, so both additive terms of Lemma PR are $\le\Delta_n$. Then (2.3) is applied once. | Checked: $3\delta_nC_R\log n+2\delta_n\cdot\frac32K\log n=\Delta_n$. **(2.3) is kept verbatim with its label** (Lean §2.3 cites it). The lemma statement is unchanged. The derivations were not moved into the statement (scout 8 proposed that). |
| 8 | **Review fix 3** | I 412 → 401 | 0 | §2.4: $\mathrm{BF}_J,\Xi_j$ are defined "for data with $p_{\rm ret}=p$, $s_y>0$". $\Upsilon_k$ stays defined on every data set. | Reviewer's fix. |
| 9 | **Review fix 3** + review opt. 2 + scout 7 (part) | I 431, 440–447 → 420, 429–434 | 1 | Lemma Sup(a): the one-superset paragraph is qualified by $p_{\rm ret}=p$, $s_y>0$ (so $b>0$). The three bounds that enter the exponent of (2.2) are now one display, followed by one inline chain with $\varsigma_n\le\log2$. | **(2.2) is kept verbatim with its label** (Lean `lemSup_a` cites it). Checked: the bound $\lVert\mathsf W_{J\mid S_0}\rVert^2\le C_R^2(\log n)^2$ used in $\varsigma_n$ comes from the proof of Lemma 2.2. The constants $\rho_w$, $\varsigma_n$ and $2e^{\rho_w}$ are unchanged. |
| 10 | Scout 7 (part) | I 451–457 → 439–447 | −1 | Sup(b): the one-block bound is stated in words (the expectation of the $1/\varkappa$-th power), not displayed. The count "$\binom{p-s_0}j$ sets $J$ of size $j$" is now written out. | Clarity is net positive (the count was implicit). |
| 11 | Own (display → inline) | I 461–463 → 450–451 | 2 | Sup(b) "The base": the $\mathfrak q_n^\varkappa$ identity is now inline. | Same chain. |
| 12 | Own (display → inline) | I 495 → 482 | 0 | $\pi^w(\mathrm{Far})$ bound is now inline. | None. |
| 13 | Own (display → inline) | I 562–564 → 549–550 | 1 | The definition of $n_0(M)$ is now inline. | Same three terms. |
| 14 | Own (proof of Lemma U, = scout 4a) | I 626–634 → 612–620 | 2 | Signal: $\Delta_S=n\min_b w^\top\hat\Sigma^\zeta w$ ($\hat\Sigma^\zeta$ and $\bar\zeta$ defined). Then the inequality defining $\mathcal E_2(q)$ at $a=-w^\top\bar\zeta$ (stated in full), and A7′$^\varkappa$(a) on $D$. | Checked: $\lVert C\mathsf X_{\rm raw}(\beta-b)\rVert^2=n\,w^\top\hat\Sigma^\zeta w$ (columns centred, $x_k-\bar x_k={\rm sd}(x_k)(\zeta_k-\bar\zeta_k)$). The event comes from Lemma 3.1. The Lean `signal` follows its own recipe (sketch §2.5), not this text. Statement unchanged. |
| 15 | Own (display → inline) | I 643, 652 → 627, 636 | 0 | Lemma U: the $4C_*$ identity and the $Q_D$ bound are now inline. | Same inequalities. |
| 16 | **Review opt. 3** = scout 4c | I 684–689 → 668–670 | 3 | Lemma 3.5 tail: the power of $p$ is $s_0+(\varkappa-1)j_*\ge0$, so $p\le n^A$ gives $n^{(A+1/2)s_0-\vartheta j_*}\le n^{-\vartheta}$. This removes the auxiliary $a$ and the comparison identity. | Checked: $\vartheta j_*\ge(A+\tfrac12)s_0+\vartheta$ from the definition of $j_*$. The condition at I 599 is unchanged. The Lean `lem3_5_tail` keeps its existing, stronger computation, which certifies this bound. |
| 17 | Scout 1 (part: assembly only) | I 701–723 → 682–701 | 3 | §3.5: one paragraph "The two bounds" gives, on $\mathcal G_n$, both $\pi^w(S\not\supseteq J_n)\le T_n$ and (if $J_n=S_0$) $1-\pi^w(S_0)\le\Upsilon_0+T_n$, and then one bound $\le K_\varepsilon r_{n,\varkappa}$ off $\mathcal B_\varepsilon$. (a), (b), PIP and HPM/MPM follow in short paragraphs. | Same $K_\varepsilon$ (one witness for both clauses), $\Theta_\varepsilon$, the three $\varepsilon/3$ budgets, $n_\beta$ and (D7) uses. Checked: $\Upsilon_0+T_n\le\{\Theta C_{\mathfrak q}+2^s(1+\Theta C_{\mathfrak q})+2^s\Theta\}r$, using $n^{-2}\le r\le C_{\mathfrak q}r\le1$. |
| 18 | Scout 11 (part) | II 137–145 → 137–141 | 2 | (A4.1): the split on $\mathsf R$ is described in words, and only the final bound is displayed. | **Label `A4:comp` and tag (A4.1) are kept**, so Step 5 still cites it. The kernel lemma is untouched. |
| 19 | Scout 13 (part) | II 405–407 → 402–404 | 0 | B-R2 (4): the Mills-ratio derivative check is replaced by $\P(g\ge x)\ge x^{-1}\min_{[x,x+1/x]}\phi\ge e^{-3/2}\phi(x)/x$ ($x\ge1$), and $(1-u)^{p-1}\le e^{-(p-1)u}$ is now written out. | Checked: $(x+1/x)^2-x^2=2+x^{-2}\le3$. This has no Lean target. |
| | **Total** | | **26** | | |

Readability: no "it can be shown" was added. Every replaced step names its inputs (lemma, display or condition).

## Skipped, with reasons

- **Scout 1 (remove Lemma 3.1 as a statement; fold Lemma 3.5 into §3.5).** The Lean sketch cites both statements:
  §1.3 has `lem3_1_prob` RESTATED with `Gn := good (log n)`, and `lem3_5` RESTATED. §2.5 has "Assembly" and the tail of `lem3_5_tail`. Both
  statements were kept. Only the §3.5 assembly was merged (edit 17).
- **Scout 3 (Part II Ref/Meas: claims next to their justifications).** This would turn the statements of Lemmas Ref and Meas into
  prose. Both are Lean-formalised (LEAN_MAP: `RefAndTransfer` 37–760). Their proofs are already 3 and 9 lines.
- **Scout 4b (A0t:ridgefit for the Lemma U fit).** The present derivation from (D1) with the floor $g_0$ is one line. Citing
  ridgefit saves nothing and needs the raw-space/contrast translation.
- **Scout 5 (state Prop. Transfer by reference).** This changes a proposition statement that is Lean-formalised
  (`RefAndTransfer` 761–1028, `Proof.lean` headers). Part II Lean is not being rewritten, so the change is not allowed.
- **Scout 6 (rest): the §2.1 re-listing of $M_E,M_C,B,g_0,c_D$ and the (D9) Gamma tails.** The §2.1 list keeps the constant chain to
  $c_H$, $M_0$ self-contained in one place, and the scout itself says to retain the Gamma-tail derivation.
- **Scout 8 (rest): derivations placed after each labelled conclusion of Lemma 2.2.** This would interleave proof text with the
  statement that Lean §2.3 cites item by item. Only the proof was shortened (edit 7).
- **Scout 8= (Hellinger, §2.8).** The text is already one identity, one window display and one inclusion. The
  available cuts were wording only (under 1 line). Only $n_0(M)$ was inlined (edit 13).
- **Scout 10 (rest): the §3 opening restatement and "Part I(i) allows $s_0=0$".** Each is 1 line and useful to the reader.
- **Scout 11 (rest): rebuild the kernel construction and comparison as one argument.** This is guarded, and the Lean mapping is heavy
  (FGStepRep, FGKernelStep). The 9-line kernel proof was kept.
- **Scout 12 (shared FG-0/FG-H calculation).** It is guarded and the gain is under 2 lines; both calculations are already 1–2 lines.

## Statements deliberately not touched (byte-identical to d4a8c039)

Part I:
- Lemma B (`A4:lemB`, with $640c^4$) and Lemma E3 (`A4:lemE3`).
- Lemma SC (`A4:lemSC`, (a)–(c)) and Lemma PR (`A4:lemPR`).
- Lemma 2.1 (`A4:lem2.1`, $7e^{-t}$) and Lemma 2.2 (`A4:lem2.2`, items (E0), (E1′), (N2′), (N3′), (E2′), (E3′), (E4′), (E5′)).
- Lemma Sup (`A4:lemSup`, (a)–(c)) and Proposition 2.7 (`A4:propXw`, $5e^{-t}$, $10e^{-t}$).
- Lemma 3.1 (`A4:lem3.1`, $7/n$), Lemma U (`A4:lemU`) and Lemma 3.5 (`A4:lem3.5`).
- Displays (P0), (0.1), (0.2), (1.1), (2.1), (2.2), (2.3).
- (D1)–(D11), with only their wording unchanged.
- The §2.1 constants, the §2.2 sequences and conditions (a)–(e), the §3.1 constants, the 193.887… line and the $n_{\rm II}$ conditions.

Part II:
- Lemma Ref, Lemma Meas, Prop. Transfer, (FG), Prop. Family, Lemma Kernel, Lemma Ratio and Lemma Tail.
- Prop. Bridge and (SZ).
- Labelled displays (K), (A4.2)–(A4.6). (A4.1) keeps its final bound and label.

A script check confirms this: every `lemma` and `proposition` environment in both files, and every labelled `equation`
except (A4.1), is identical to d4a8c039. The only changed `itemize` is the (WF)/(DG)/(E),(C) list (edit 4), where only the
justifications changed.

## Review fixes (REVIEW_C3.md, Astra, PASS-WITH-FIXES on 133f4bb1)

Both fixes are in proof prose only. No lemma, proposition or labelled display changed.

1. **SC(b), I 223–227.** "For each such $a$" now reads "For each fixed $a\in\mathcal N$". The proof ends with "Taking the union over the at most
   $5^d$ net points proves (b)." (+1 line)
2. **Lemma 2.2 proof, (N2′)/(E5′), I 371–383.** The paragraph now opens with "For every $T\subseteq[p]$ with $1\le|T|=d\le q$, (E0) gives
   $\|\mathsf W_T\|\le C_R\log n$". The $J$ part follows separately as "For every $J$ as in (E5′) (there is none if $p=s_0$)". The two errors of Lemma PR
   are named as the error for this $T$ and the error for each such $J$. The closing sentence says "for every such $T$" / "for every such $J$". So
   the (N2′) bound is visibly independent of $J$ and covers $p=s_0$. (+1 line)

Checks after the fixes:
- `stmt_check.py d4a8c039`: only `eq:A4:comp` shows as CHANGED.
- `build_check.sh`: 0 errors, 0 undefined, 0 multiply defined; only the pre-existing destination warnings; 187 pp.
- Overfull boxes: the same 3 as before.
- `lock_check.sh`: PASS.
- LF endings.
- §A.5: still 19.12 pp. Part I is now 706 lines (−21 vs d4a8c039). With Part II at −3, the total is −24, giving 1,133 lines.
