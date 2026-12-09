# Independent gating review of commit 2a

**PASS-WITH-FIXES.** The integrated R0 and R2 proofs pass. All seven findings from the draft review landed. The required corrections concern the Lean handoff. The source-reference and PDF navigation findings below are minor.

Reviewed commit f76f57b3256eef82aedd3440c1232d9e98f75bd1 against e70f8b7b. The manuscript diff is confined to the six files listed in W_C2A.md. The Lean checks in this review compare source declarations and their consumers. Formal verification of the new route remains pending.

## Findings and replacements

1. **Fix — W_C2A.md:174–175.** The memo identifies the wrong Lean theorem as the counterpart of the deleted cutoff. In Prior/Lemmas.lean:200, lem_prior_d lower-bounds the *normalized weight of one size* by \(1/[2(2p)^{s_0}]\). Dist/LemmaX/Far.lean:109 uses it. The old selection tail is ThmS/FD/SizeTail.lean:98, which proves a sum above msharp at the explicit cutoff. Replace lines 174–175 with

   > The window tail replaces TS.prior_tail_msharp in ThmS/FD/SizeTail.lean. Keep SmcBvs.lem_prior_d in Prior/Lemmas.lean. It lower-bounds the normalized prior weight at the true size and is used by Dist/LemmaX/Far.lean.

2. **Fix — W_C2A.md:150, 167–169.** The frozen envelope is in namespace SmcBvs.LX. Its endpoint is \(\mathrm{bplus}(M)=b_0(2M+3)\), whereas the frame uses \(3b_0(M+1)\). Using the same parameter does not give the required upper endpoint when \(M>0\). Also, lemNum integrates over the whole noise space for a model event. That suffices for R2 after majorizing the restricted nonnegative numerator, but the shared draw-set bound requires more. See Dist/LemmaX/Constants.lean:37 and Dist/LemmaX/P1.lean:42, 109, 216. Replace the last cell of line 150 with

   > Replace by the all-response evidence bound and the model-set testing bound. Reuse the contrast marginal, SmcBvs.LX.thmTa at parameter \(3M/2\), and SmcBvs.LX.lemNum.

   Replace item 3 at lines 167–169 with

   > 3. Prove A0r:test(a) for every response and A0r:noise with its size-dependent projection bound. For the endpoints used by R2, LX.bplus \((3M/2)=3b_0(M+1)\). On the good event apply LX.thmTa at that parameter, use the new evidence bound, and bound the restricted numerator integral by its unrestricted value from LX.lemNum. This gives A0r:test(c). The full shared A0r:test(b) additionally uses the response-scale joint kernel and Tonelli for a fixed Borel draw set and response event.

3. **Fix — W_C2A.md:140–146, 178.** Specify exactly what remains byte-identical in the later Lean port. The present commit preserves all Lean files. For the new route, the *body* of thm_th_select currently supplies FDConclusion with \(\varphi/2\) and explicitly invokes the old thmFD interface at ThmS/Proof.lean:95–98. Rebuilding that body unchanged would require a compatibility interface. Replace the opening “Statements” sentence with

   > Keep ThmS/Statement.lean and the public declaration headers of thm_th_select and cor_fixed_effects byte-identical. Retain the public constants j0sel, Cstar, c0sel, Csel, Cq and nWindow.

   Replace the last cell of line 146 with “Keep the public statements, summaries, reduction and constants. Update the local hFD witness and the application of expectation_bound in the proof of thm_th_select for the new class parameters.” At line 178 replace “with thm_th_select byte-identical” with “with the declaration header of thm_th_select byte-identical”.

4. **Nit — W_C2A.md:95–96.** The notation table already cites A2:design for the theorem window. This citation survives and remains correct. Replace the sentence beginning “None is cited outside” with

   > A0b_notation.tex:67 also cites A2:design for \(q_n=q_n(1)\). All other uses of these labels are within A0e_design.tex and A2_thm2.tex.

5. **Nit — A0b_notation.tex:108.** The row for (W) lists the design lemma's cutoff condition. The new Part C defines a second (W), the size and prior-tail condition on \(q\). Both have explicit local definitions. To distinguish them in the lookup table, replace line 108 with

   ~~~tex
   (P), (DG), (W) & conclusions of the design lemma; in Part C of Theorem~\ref{thm:select}, (W) denotes the window condition on $q$ & Lemma~\ref{lem:B-des}; Sec.~\ref{A2:partC} \\
   ~~~

6. **Nit — A0_preliminaries.tex:45 and A2_thm2.tex:96.** The printed numbers and page references are correct. The PDF destinations for the headings of §A.1.7 and §A.3.2 sit at the foot of pages 62 and 73, respectively. The headings themselves begin on pages 63 and 74. This is visible in the PDF destination table even with stable auxiliary files. Insert the following line immediately before the auxiliary-lemmas input at the first location and immediately before the Part C heading at the second:

   ~~~tex
   \Needspace{4\baselineskip}
   ~~~

## Verification of the integrated proof

| Previous finding | Evidence at f76f57b3 |
|---|---|
| 1. Contrast smoother, score domain, empty support | A0r_frame.tex:10–12, 30–34 defines the \(N\)-dimensional smoother, restricts score ratios to \(y_c\ne0\), and states the empty identity at \(D=S_0=\emptyset\). The frame equals the corrected draft after its three header comments. |
| 2. Testing event | A2_thm2.tex:247–251 constructs the closed response event in \(\mathbb R^N\), evaluates the noise conditions at \(x-\mu_c\), and identifies its pullback with \(H\). |
| 3. Ratios on exceptional responses | A2_thm2.tex:194–195 extends the indicator-weighted ratio by zero off \(H\). Line 257 restricts the crude comparison to nonzero responses. The two losses have the declared value one on the null event. |
| 4. Obsolete cutoff | The opening proceeds directly to Part B. The cutoff definition, its proof, (C.0), and the former weight item and proof are gone. |
| 5. Gram comparison | A0e_design.tex:48–73 retains the labelled standardization identity and one proof. The quadratic-form chain holds for every \(u\) on the stated window. Taking unit vectors gives precisely the floor in the sentence following the display. The added proof clause uses \(w_T=\Theta_Tu\) from the padding construction. |
| 6. Thresholds and deterministic remainder | A2_thm2.tex:132, 192–198, 218–228, 255–268, 308–319 and W_C2A.md §5 give the deterministic factors and the separate onsets. The corresponding notes in R2_NOTES.md also contain both corrections. |
| 7. Opening and rate language | A2_thm2.tex:98–102 cites the frame and joint posterior. Its explicit \(\pi_{X,\theta^*,e}\) is the posterior of exactly the fixed-design data identified by invariance at lines 298–305. Line 268 states the two upper rates and covers an empty superset sum. |

The evidence bound in A0r_frame.tex:59–78 applies to every contrast vector, including zero. The inverse-gamma envelopes cost \(\kappa^2\), and the fixed draw set and fixed kernel allow Tonelli on the response event. Parts B and C use the same \(q_n\), \(g_0\), target and energy bound. The sample-standard-deviation factors cancel before A7′(a) gives the \(4c\log n\) signal margin. On \(H\), the superset fit uses the truncated first moment at dimension \(j\) with factor \(e^{\bar{\mathsf h}}\). The small-underfit comparison costs \(e^{2\bar{\mathsf h}}n^{-2}\). Their product accounts for the term proportional to \(e^{3\bar{\mathsf h}}\). The large-completion tail and the clipped window \(q=p\) both enter the single assembly with the correct domains.

At theorem level, \(\bar{\mathsf h}=3(2\bar\kappa+1)(1+8/c_\psi)\). Both branches of the printed \(c_0\), \(C_{\rm sel}=4\sqrt{c_0}\), \(j_0,C_*,C_q\) and \(n_{C_q+1}\) are preserved. Part D uses \(J^\circ=J_n\) for inclusion and \(J_n=S_0\) under beta-min for exact selection. \(n_E\) is constants-only. The law-dependent design onset and \(n_\beta\) appear separately. The expectation, Markov, PIP, HPM/MPM and fixed-effect steps follow with the printed constants, including \(C_\beta=C_{\rm sel}+1\) for Corollary 1. \(C_E\) has no printed numeric value.

**Removal and Lean checks.** The base-to-commit diff preserves the label, title, opening and items (a)–(c) of A2:weights verbatim, along with their proof. A source search across Manuscript found zero remaining uses of the sharp cutoff or the removed item. Historical proofs and the frozen Lean tree retain the old route. All 18 existing ThmS/FD modules are accounted for in the memo. FD/Chi's truncated bound accepts \(d=j\le\tau_j\). The Gram comparison uses the padded-vector step hS in Design/B2.lean:423 before the old floor specialization. The size, good-event, superset, underfit and assembly changes correspond to the integrated proof. The public theorem and corollary declarations are identical to the base. The three handoff corrections above specify which existing lemmas and interfaces the future port can reuse.

**Independent gates.** Ran lock_check.py on the working tree and with --rev f76f57b3. Both passed, including the approved weights exception, 26 protected labels and all ten removed labels. Ran build_check.sh on private archives of e70f8b7b and f76f57b3. Both produced zero TeX errors, undefined references/citations, multiply-defined labels and BibTeX warnings. The PDF shrank from 188 to 186 pages. An additional pdfLaTeX pass on each build left the auxiliary file identical and cleared the rerun notice. The new frame is §A.1.6, Lemmas A.23–A.26. (C.1)–(C.3) and (D.1) have distinct destinations on pages 74, 75, 76 and 78. The integrated log retains three pre-existing overfull boxes and 64 duplicate PDF-destination warnings (62 at base), distinct from duplicate LaTeX labels. The colliding destination names at the reviewed commit are equation.A.32, equation.A.52 and equation.A.56. None is a new frame or Part C target.

## Applied

F-R2 (writer of commit 2a), 2026-12-09, on HEAD d3640581 (commit 2b is in). Not committed. `A1_thm1.tex` and `Lean/` not touched.

- **Finding 1.** `W_C2A.md` §6, item 5 of "New Lean lemmas": the reviewer's three sentences replace the wrong identification (the window tail replaces `TS.prior_tail_msharp` in `ThmS/FD/SizeTail.lean`; `SmcBvs.lem_prior_d` is kept, it lower-bounds the normalized prior weight at the true size and is used by `Dist/LemmaX/Far.lean`). Checked in the source: `Prior/Lemmas.lean` 200, `Far.lean` 109.
- **Finding 2.** `W_C2A.md` §6: the table cell for `FD/SizeScale`, `FD/SizeDen`, `FD/SizeTail` and item 3 are the reviewer's texts (all-response evidence bound and model-set testing bound; `SmcBvs.LX.thmTa` at parameter $3M/2$, since `LX.bplus` $(3M/2)=3b_0(M+1)$ while frozen `bplus(M)=b_0(2M+3)`; restricted numerator bounded by its unrestricted value from `LX.lemNum`; the shared `A0r:test`(b) needs the joint kernel and Tonelli). Checked in the source: `Dist/LemmaX/Constants.lean` 37.
- **Finding 3.** `W_C2A.md` §6: the "Statements" paragraph now says that `ThmS/Statement.lean` and the public declaration headers of `thm_th_select` and `cor_fixed_effects` stay byte-identical, and that the proof body of `thm_th_select` does not (it supplies `FDConclusion` with $\varphi/2$ through the old `thmFD` interface, `ThmS/Proof.lean` 95–98); the table cell for `Statement`, `Summaries`, `Reduce`, `Proof`, `Consts` and the last sentence of the order of work are the reviewer's texts.
- **Nit 4.** `W_C2A.md` §3: "A0b_notation.tex:67 also cites A2:design for $q_n=q_n(1)$. All other uses of these labels are within A0e_design.tex and A2_thm2.tex."
- **Nit 5.** `A0b_notation.tex`, row of (P), (DG), (W): the reviewer's line, verbatim (the second (W) is the window condition on $q$ of Part C; reference `A2:partC` added).
- **Nit 6.** `\Needspace{4\baselineskip}` inserted before `\input{appendix/A0i_cited_proofs}` in `A0_preliminaries.tex` and before the Part C heading in `A2_thm2.tex`. Checked with `pdfinfo -dests`: the destinations `subsubsection.A.1.7` and `subsubsection.A.3.2` are now on pages 63 and 72, the pages of their headings.
- **Gates (working tree, on top of commit 2b).** `lock_check.py`: LOCK CHECK PASS (NOTE 2d). `build_check.sh`: 0 errors, 0 undefined references/citations, 0 multiply defined, 0 bibtex warnings, 184 pages. LF in the three `.tex` files.
- **Seen, not mine to fix.** The build has three overfull displays in `A1_thm1.tex` (source lines 89, 95, 207; 14.9pt, 69.4pt, 91.5pt), which came with commit 2b; the other three overfull boxes are the old ones.
