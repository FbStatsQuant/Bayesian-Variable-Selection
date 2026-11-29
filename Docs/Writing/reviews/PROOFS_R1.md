# Appendix B (Proofs): feedback round 1

This file logs every item of the round-1 feedback on Appendix B and what was done with it.

- **Reviewers.** Fable 5.2 (high effort) and Astra 6.2 (high effort), both fresh, feedback only, no scores, no edits. Astra also did the symbol-by-symbol definition audit of Section 3 and Appendix B. Before the round, a Sonnet worker did the second-pass line check of every statement and display against the sources.
- **Rule applied.** Typesetting, notation and readability fixes were adopted. Concerns about the mathematics were not fixed; they are in PROOFS_FLAGS.md (F10–F18 and the additions to F1 and F7). Section 3 statements were not touched in this round.
- **After the edits.** A Sonnet worker compared all 73 changed blocks of B.2–B.7 with the reviewed version and the sources: no change of a step, constant, quantifier, hypothesis or threshold. The paper was then rebuilt clean (79 pages; Appendix B is pp. 49–79).

Labels are given by their number in the final build. The reorder in B.3 and the new remarks moved some numbers: the reviewed version's Definitions B.6 and B.7 and Proposition B.8 are now B.8, B.6 and B.7; Lemma B.16 is now B.17; Lemmas B.21–B.25 are now B.22–B.24, B.26 and B.30.

## Counts

| Source | Received | Adopted | Partly adopted | To FLAGS (math, typeset as-is) | No edit needed | Declined |
|---|---|---|---|---|---|---|
| Fable 5.2, items F1–F37 | 37 | 30 | 3 | 1 | 1 | 2 |
| Fable 5.2, section C (additions to known flags) | 2 | 0 | 0 | 2 | 0 | 0 |
| Astra 6.2, items A1–A22 | 22 | 15 | 1 | 6 | 0 | 0 |
| Astra 6.2, definition audit: failed entries | 147 | 110 | 0 | 26 | 0 | 11 |
| Line check, observations O-1 to O-9 | 9 | 3 | 0 | 0 | 5 | 1 |

The definition audit had 474 entries; 327 passed and 147 failed. Many failed entries repeat an item of A1–A22 or F1–F37, so the rows overlap.

## Fable 5.2

| Item | Summary | Decision | What was done, or why not |
|---|---|---|---|
| F1 | Proposition B.11 says its thresholds depend on the class constants; Lemma B.17 then proves uniformity by a subsequence argument. Both cannot be meant. | To FLAGS | F10. The source has both; typeset as-is. |
| F2 | The definition of $m_n(t)$ could not be traced in the supplied sources. | No edit needed | The definition is in the statement of the cited contraction result in the theory branch. The appendix formula matches it character for character. |
| F3 | Wrong pointer in the proof of Lemma B.30(d) ("closing paragraph"). | Adopted | Now "opening paragraph" of Section 3.5. |
| F4 | Leftover provenance, "stated in its source". | Adopted | Replaced by the mathematical content: (F$_\lambda$; $\varphi_0$) includes the case $J=\emptyset$. |
| F5 | $q_n$ and $\mathcal E_{\rm des}$ have two meanings (level 1 and level $M$). | Adopted | In B.5 the window is written $q_n(M)$ and the event $\mathcal E^M_{\rm des}$. $q_n$ and $\mathcal E_{\rm des}$ keep level 1 (B.4, B.6). |
| F6 | The fixed-design definition used the cutoff $m^\sharp_n$ before it was defined. | Adopted | The cutoff definition, its remark and Proposition B.7 now come first. |
| F7 | The same design facts are stated three times (Proposition B.9, Lemma B.14, Lemma B.15). | Declined | B.9 is cited and unproved; B.14 is the proved interface that the theorems use. Merging them would mix cited and proved statements. |
| F8 | Lemma B.15 carried commentary inside its statement. | Adopted | The commentary is now Remark B.16. |
| F9 | Lemma B.18(c) was a setting plus three claims with a forward reference. | Adopted | A "Setting of the next lemma" paragraph defines the events; (c) is now (c1)–(c3). |
| F10 | Proposition B.10 had a second statement in running text. | Adopted | The good event is an itemised list of four events. A sentence of mine that repeated (R-a) was removed. |
| F11 | The proof of Lemma B.2 runs in the order (g), (a), (h), (b), … | Partly | A sentence gives the proof order and the reason. The items were not reordered, to keep the order of the source statement. |
| F12 | B.7 has no roadmap and proves the parts in the order (ii), (i), (iii). | Adopted | Roadmap paragraph added at the start of B.7. |
| F13 | Note (3) after the limits lemma used the posterior mean before it was defined. | Adopted | It is now Remark B.28, after the proof of Theorem 3.6(i). |
| F14 | No map of which cited result feeds which theorem. | Adopted | Usage paragraph added at the start of B.3. |
| F15 | Audit-style asides inside the proofs. | Adopted | Five asides shortened or turned into remarks; the list is in PROOFS_FLAGS.md (omitted material). Asides that justify a step were kept. |
| F16 | The threshold $n'_\varepsilon$ has a term the proof says it does not use. | Partly | The term is a constant of the source and stays. The sentence saying it is not used was removed. |
| F17 | Proof endings and run-in blocks were not uniform. | Adopted | The proofs of Theorem 3.6(i)–(iii) and Corollary 3.7 use the proof environment; notes are remark environments. |
| F18 | Source-style labels such as (R-a), (P), (DG), (W), (H$_n$). | Declined | The labels are distinct, are referenced in the proofs, and are now indexed in Table B4. |
| F19 | $c$ had four meanings. | Adopted | Generic beta-min constant $c\to c_{\rm bm}$; scale factor in the proof of Lemma B.3 $\to\mathsf s$. The window $c$ of Section 3 keeps its letter. |
| F20 | $K$ was the size cap and a tail constant in one proof. | Adopted | The pair in the proof of Lemma B.17 is $(\mathsf K,\mathsf N)$, with $\mathsf K'$, $\mathsf N'$. |
| F21 | $q_k$ beside the windows $q$, $q'$, $q_n$. | Adopted | $q_k$ removed; $R_m$ is written with $\binom pk w(k)/w(\sz)$. |
| F22 | $c_0$ was defined twice in one display. | Adopted | $c_0(k,A)$ for one size, then $C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$, with the monotonicity stated. |
| F23 | $P_e$ in the table, $\P_e$ in the text. | Adopted | Table corrected. |
| F24 | Local letters that collide with listed symbols. | Adopted | Ridge constant $\gamma\to\mathsf r_g$; $\tau\to\vartheta_\circ$; $\nu_S\to\mathrm{gap}_S$; set of models $B\to\mathcal S$; Borel set $B\to\mathsf E$; $B_n\to\mathsf b_n$; generic $B,B'\to\mathsf B,\mathsf B'$; integrands $h_n,g_n\to\mathsf h_n,\mathsf g_n$. |
| F25 | $n_0^{\rm A}$ reads as a power. | Adopted | $\to\bar n_0$. |
| F26 | "Rate $b_0s_y^2$" for the second inverse-gamma parameter. | Adopted | "Scale", as in Section 1. |
| F27 | $f$ was written as a law in the appendix and is a density in Section 3. | Adopted | Densities are functions with respect to $P_x(dx)\,dy$ throughout. |
| F28 | Primes in the candidate-problem lemma. | Adopted | Lemma B.30 uses the Section 3 symbols $x_{\mathcal C}$, $\alpha_{\mathcal C}$, $\beta^{\mathcal C}$, $\sigma^2_{\mathcal C}$, $\varepsilon_{\mathcal C}$, $f_0$, $\Sz^{\mathcal C}$, $b^{\mathcal C}_j$. |
| F29 | Small objects used without a definition. | Adopted | $\bar\zeta$ and the block $\hat\Sigma^\zeta_T$ defined; the divisor of $\hat\Sigma$ stated; raw column written $\Xr_j$; the vector $\tilde w$ given its space. |
| F30 | Tables B1–B3: missing rows and three wrong entries. | Adopted | Fourth table added for the objects of the proofs; the three entries corrected. |
| F31 | "Assume Assumption". | Adopted | "Suppose that Assumption … holds" in all places. |
| F32 | Display of the candidate posterior was hard to read. | Adopted | One-line equation; the weight is given in the text. |
| F33 | Continuation lines of long displays were pushed to the right edge. | Adopted | Six displays in B.7 reset with aligned relations; the limit of $\mathcal R_n(S)$ is a separate display. |
| F34 | The fixed-design definition had labels in the margin and trailing text that looked like an item. | Adopted | Label width set; the two further objects are in a separate paragraph with a display. |
| F35 | Lemma B.5(a): a sentence that did not parse. | Adopted | Rewritten; the sparse-set conclusion is stated as holding when Assumptions A4 and A5 are in force. |
| F36 | The last page had two lines. | Adopted | The closing paragraph that caused it was removed (it repeated Section 3.5). The last page is now full. |
| F37 | Chains of inequalities and blocks of definitions in running text. | Partly | The chain in the proof of Lemma B.17 is displayed, and Lemma B.3 has a setting paragraph. The other short chains stay in the text. |
| C (to F1) | Four cited items have proofs of a few lines that could be printed. | To FLAGS | Added to F1 as a decision for the manager. Not added to the appendix: the proofs are not in the sources. |
| C (to F7) | B.6 writes the tolerance $\varepsilon$ and B.7 writes $\epsilon$. | To FLAGS | Added to F7. Each proof follows its Section 3 statement. |

## Astra 6.2

| Item | Summary | Decision | What was done, or why not |
|---|---|---|---|
| A1 | The remark that the coded truth is unaffected by the scale reduction is false for a general noise scale. | To FLAGS | F11. Typeset as in the source. |
| A2 | Lemma B.5(a) asserted A4 and A5 from bounds on $M$ and $n$ alone. | Adopted | Wording only: the size inequality is unconditional, and the consequence is stated for when A4 and A5 are in force. This is the source's meaning. |
| A3 | Step 0 of Lemma B.15 said $n\ge\max\{3,n_{C_q+1}\}$ gives all of (H$_n$). | Adopted | Transcription slip fixed against the source: the window clause holds from that index, and (H$_n$) from the larger maximum. |
| A4 | $R_m$ has terms with negative $k$ when $m<-1$. | To FLAGS | F12. |
| A5 | Clause (W) allows $t\to-\infty$, where $m_n(t)<0$. | To FLAGS | F13. |
| A6 | (R-a) claims uniformity while $\sigma_*$ changes, with constants that depend on $\sigma_*^2$. | To FLAGS | F14. |
| A7 | A vector padded to $\R^p$ was multiplied by $\abs T\times\abs T$ matrices; the centred-covariance consequence needs a choice of $a$. | Partly | The vector is now in $\R^T$ with its zero extension named (notation). The missing choice of $a$ is F15. |
| A8 | Densities written with a factor $P_x(dx)$. | Adopted | Same fix as Fable F27. |
| A9 | The prior-weight row used $p$ before removal; $q_n$ was set to $q_n(M)$ in B.5. | Adopted | Row says "$p$ the number of columns in use"; B.5 writes $q_n(M)$. |
| A10 | Table pointers that stop at a use, not at the definition. | Adopted | Pointers for $G_S$, $z_S$, $\hat\alpha$, $n_0(M)$, $j_0$, $J^{\rm samp}_n$, $\varphi_0$, $c_\beta$ corrected. |
| A11 | $\tau^2$ is the residual variance, not the variance of the projection. | Adopted | Row rewritten with $\gamma$, $\alpha_O$, $\varepsilon_O$, $\tau^2$. |
| A12 | Shared objects of the proofs missing from B.1. | Adopted | Table B4. |
| A13 | Pointer to the "closing paragraph" of Section 3.5. | Adopted | Same fix as Fable F3. |
| A14 | The last two lines ran onto a new page. | Adopted | Same fix as Fable F36. |
| A15 | "Stated in its source" and "the path is not named". | Adopted | The first is replaced by its content. The second sentence now says the indices are finite and depend on the sample path. |
| A16 | $\bbmin$ is undefined when $\Sz=\emptyset$. | To FLAGS | F16 (Section 3 text). |
| A17 | The joint posterior was called "the model marginal". | Adopted | Lemma B.2(e) and (g) write "the model marginal $S\mapsto\Pi(S\mid D_n)$". |
| A18 | The opening of B.5 said the radius is exactly $\epsilon_n$. | Adopted | It now says the radius $C_\star\sqrt{t/n}$ with the constant fixed in (B.4) is $\epsilon_n$. |
| A19 | Assumption A8: the cap equals $\abs{\mathcal C}$ for $n\ge2\abs{\mathcal C}$ can fail in a finite sample. | To FLAGS | F17 (Section 3 text). |
| A20 | $P_e$ against $\P_e$. | Adopted | Same fix as Fable F23. |
| A21 | The radius constant of Proposition B.10 was replaced by "some constant". | Adopted | The source formula $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$, $C_T=4[34(A+7)+8]$ is restored. |
| A22 | Proposition B.11 states two of the conclusions of its source. | Adopted | The title says "the two conclusions used below". The third conclusion is on the omitted-material list. |

## Astra 6.2: definition audit (147 failed entries of 474)

Entries are numbered in the order of the audit table.

| Group | Entries | Count | Decision |
|---|---|---|---|
| Fixed in the text of Appendix B by a rename, a definition at first use, or a convention sentence | 4, 8, 13, 16, 17, 20, 23, 28, 31, 34, 39, 53, 59, 60, 62–64, 69, 71, 98, 115, 117, 125–141 | 39 | Adopted. Examples: $\Lambda$ removed; $\gamma\to\mathsf r_g$; $V\to\mathsf V$; vector $u\to U$; $c_{Sy}$, $\hat c_{Sy}$ defined; previews of $N_0,\dots$, $\mathcal B_0$, $\mathcal B_1$ removed; posterior expectation marked in B.7; the roles of $\P$, $\P^*$, $\P_e$ and of the indices $i$, $j$ stated in B.1. For entry 69, the unnamed calculus function is fixed and the remaining clash with a Section 3 letter is in F18. |
| Fixed in the notation tables by a new row or a corrected pointer | 15, 18, 24, 25, 29, 30, 32, 35–38, 40, 42–44, 52, 54–56, 65–68, 70, 72–92, 94–97, 99–114, 116, 118, 121–124 | 71 | Adopted. Table B4 added; rows and pointers of Tables B1–B3 corrected. |
| In Section 3, whose statements follow the LOCK text | 1–3, 5–7, 9–12, 14, 19, 21, 22, 26, 27, 41, 143–147 | 22 | To FLAGS: F5, F7, F16 and F18. Not edited. |
| Mathematics of the source | 45, 61, 93, 142 | 4 | To FLAGS: F11, F2, F12. |
| Declined | 33, 46–51, 57, 58, 119, 120 | 11 | Entries 46–51, 57 and 58 say a table row points forward. The tables are an index, and B.1 now says so. Entries 119 and 120 ask for rows for objects defined and used in one sentence. Entry 33 concerns the wording of Section 1. |

**Audit result after the edits.** Inside Appendix B every symbol is defined at or before its first use and has one meaning, with three declared rebindings (candidate design in B.7; rescaled coefficients in the unit-noise reduction of B.6; the two scopes of $\pi(S\mid y)$, flag F8). The remaining failures are in Section 3 and are listed in F18.

## Line check (Sonnet, before the round)

About 22 statements, 73 displays and 70 proof steps were compared with the sources: no discrepancy.

| Item | Observation | Decision |
|---|---|---|
| O-1 | Lemma B.5(a): sentence garbled. | Adopted (see Fable F35). |
| O-2 | The definition of $m_n(t)$ was not among the supplied sources. | No edit needed (see Fable F2). |
| O-3 | "$t\ge16$" in Proposition B.10 against "$t\ge M_{0\star}\log n\ge16$" in the source. | No edit needed: equivalent under the stated thresholds. |
| O-4 | (R-c) in renamed symbols. | No edit needed: consistent. |
| O-5 | B.7 named events and indices before they were defined. | Adopted (preview sentence rewritten). |
| O-6 | $k$ is a model size elsewhere and $\abs{S\setminus\Sz^{\mathcal C}}$ in the proof of Theorem 3.6(iii). | Declined: it is a size there too, and is local. |
| O-7 | The introduction said the proof of Theorem 3.6 uses only B.1 and B.2. | Adopted: it now adds that Corollary 3.7 also uses Theorems 3.1 and 3.3. |
| O-8 | Step 1 of Theorem 3.6(i) cites Lemma B.4(a) where the source re-derives it. | No edit needed: the lemma covers the case. |
| O-9 | The prior normaliser is inside $\varpi$. | No edit needed: same quantity. |

## Build after the round

| Check | Result |
|---|---|
| Clean build from scratch | exit 0 |
| LaTeX warnings; overfull or underfull boxes | 0; 0 |
| Undefined or duplicate references; BibTeX warnings | 0; 0 |
| Typewriter fonts in the PDF (DOIs in text font) | 0 |
| The word "ultrahigh" outside verbatim reference titles | 0 |
| Directory names, user names or e-mail addresses in the sources or the PDF | 0 |
| Provenance (scores, statuses, commit ids, versions, source file names) in Appendix B | 0 |
| Pages | 79; Appendix B is pp. 49–79 |
