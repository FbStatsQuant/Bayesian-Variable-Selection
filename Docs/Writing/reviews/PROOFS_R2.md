# Appendix B (Proofs): integration of the F1–F18 fix package and feedback round 2

This file logs the integration of Theory's fix package (answers to flags F1–F18) and every item of the integration advice and of feedback round 2, with what was done.

- **Package.** Applied unchanged with the package's checked script, including the two approved Section 3 clarifications (F16, F17) and the Section 1 column rename (F5). Every target's SHA-256 matched the base before writing. The four new bibliography entries were appended. F4: the optional retitle was applied and the expectation form stays appendix-only. F7, F8 and F18 were retained.
- **Section 3** now equals LOCK v1.0.2, that is, LOCK v1.0.1 plus F16 and F17. No other Section 3 line was touched.
- **Section 1 (F5).** Three occurrences of $x_j$ were renamed $X_j$, all of them columns. No other symbol was renamed.
- **Line check 1 (before the round).** A Sonnet worker compared every added or changed block with the package: 11 files, 24 fragments and the bibliography, with 0 discrepancies. The only non-package edit was the F4 retitle.
- **Integration advice.** A fresh Fable 5.2 adviser (high effort) gave advice only and never edited.
- **Feedback round 2.** Fresh Fable 5.2 and Astra 6.2 reviewers (high effort) gave feedback only, with no scores and no edits. Astra re-ran the full symbol-by-symbol definition audit: 497 entries, including the new B.8 and the Section 1 rename, plus all 80 notation-table rows and all 112 cross-reference targets. The audit's problems are items AS-2 to AS-7.
- **Rule applied.** The lead adopted headings, linking sentences, cross-references, notation-table rows and typesetting. Symbol renames inside the delivered proof text, any change to Section 3, and every mathematical concern went to PROOFS_FLAGS_R2.md (G1–G10). Nothing there was fixed, except the single cross-reference in G10.
- **Line check 2 (after all edits).** A Sonnet worker classified all 49 hunks against the package output: every one is an integration edit, and no formula, constant, quantifier, hypothesis or threshold changed. One note, on the sentence before the proof of Lemma B.32, was resolved by restoring the original claim with "by the lemma".
- **Final build:** clean, 100 pages; Appendix B is pp. 49–100, and B.8 is pp. 83–100.

Labels are given by their number in the final build. The new Remark B.16 and the new B.8 lemmas shift numbers: old Lemma B.17 is now B.18, and old Proposition B.21 is now B.22.

## Counts

| Source | Received | Adopted | Partly adopted | To FLAGS_R2 | Declined |
|---|---|---|---|---|---|
| Integration adviser, items A1–A10 | 10 | 9 | 1 | 0 | 0 |
| Integration adviser, items B1–B3 (math-text flags) | 3 | 0 | 0 | 3 | 0 |
| Fable 5.2, items FB-1 to FB-20 | 20 | 7 | 1 | 12 | 0 |
| Astra 6.2, items AS-1 to AS-8 | 8 | 0 | 3 | 5 | 0 |
| Line check 2, notes | 1 | 1 | 0 | 0 | 0 |
| **Total** | **42** | **17** | **5** | **20** | **0** |

Inside the partly adopted items, three sub-points were declined (A10 last point, AS-6 local rows, AS-8 last point); the reasons are in the tables below.

## Integration adviser (before the round)

| Item | Summary | Decision | What was done, or why not |
|---|---|---|---|
| A1 | Internal comment lines at the top of the new B.8 source | Adopted | Deleted; the file header keeps one descriptive line. |
| A2 | Proof headings printed twice in B.8 | Adopted | B.7, B.9, B.12 and B.13 use the proof environment with the heading as its title. The opening paragraph of B.11 is now "Propositions B.11 and B.12: the bound at each $n$", with a linking sentence naming the lemmas used. |
| A3 | Lemma list of the proof of B.10 incomplete | Adopted | Now "Lemmas B.34–B.39". |
| A4 | B.8 opening and the empty "Auxiliary lemmas" heading | Adopted | Added a sentence on what B.8 takes from the literature, and a sentence that lists the auxiliary lemmas and the three lemmas stated inside proofs. |
| A5 | Appendix overview | Adopted | B.3 is described without the word "assemblies". Two sentences added on Lemma B.32 and on B.8, which uses only B.1–B.3 and its own lemmas. |
| A6 | B.3 introduction | Adopted | Says why statements and proofs are apart, gives the first reference to Proposition B.22, and points the constant $C_X$ to (B.22). |
| A7 | Announce Lemma B.32 in the B.7 organisation paragraph | Adopted | One sentence added; the blank line before the B.32 paragraph is restored. |
| A8 | Remark B.17 ($C_{\rm sel}$) separates Lemma B.15 from its scope remark | Adopted | The scope remark (now B.16) follows the proof directly, then Remark B.17. "(Section B.6)" added to the forward claim. |
| A9 | Notation tables: stale and missing rows | Adopted | Rows updated: $\bbmin$ ($+\infty$ if $\Sz=\emptyset$, F16), $K_\eta,N_\eta$, and $n_{\rm E},C_{\rm E}$. New Table B4 rows: $n_{\rm s};n_{\rm fd}$; $\bar s;C_X,M_X,n_X;C_T$; $\bar a_n;\mathsf e,\mathsf y,\hat b,\mathsf Q_S,\mathsf q(S)$; $\mathsf M^{(c)}_T$. Table B4 still fits on one page. |
| A10 | Small typesetting | Partly adopted | "(a) and (g)", "(a) and (b)", "$K_\eta$ and $N_\eta$", Step 4 sentence of the proof of Theorem 3.3 reworded (reworded again by FB-12), blank lines fixed. Declined: citing eq:B-aux-centred from the proof of Lemma B.14. It is optional, and a back-pointer from B.4 into B.8 adds nothing to that step. |
| B1 | Proposition B.11: $K_\eta$, $N_\eta$ not named in the proof | To flags | G3. |
| B2 | Local symbols that clash with tabled meanings | To flags | G5. |
| B3 | One symbol with two values inside B.8 | To flags | G5 (items i, j, k, q, r). |

## Fable 5.2

| Item | Summary | Decision | What was done, or why not |
|---|---|---|---|
| FB-1 | $\mathcal C$, $\mathcal C_0$ as a class of sets in Lemma B.41 | To flags | G5a; a rename inside proof text. |
| FB-2 | $\theta$, $\mathcal A_n$, $\tau_n$ in Lemma B.32 | To flags | G5b. |
| FB-3 | $d_1$ in Lemma B.40 against the column s.d. $d_j$ | To flags | G5d. |
| FB-4 | $x_k$, $x_j$ as real tail arguments; $x:=X_j$ | To flags | G5e. |
| FB-5 | $\phi$ as a coefficient vector | To flags | G5f. |
| FB-6 | Double definitions ($\bar a_n$, fixed-design quantities, $\mathsf d_S$, $b_+$, tags, $j_t$, $\mathcal U$) | To flags | G5g–m. |
| FB-7 | $e$ and $\mathsf e$ mixed in Lemma B.40 | To flags | G5o. |
| FB-8 | Minor local letters | To flags | G5s, kept as a list for F18. |
| FB-9 | "Assemblies" is workshop wording | Adopted | B.3 retitled "Results used in the proofs of Theorems 3.1 and 3.3". The B.3 opening now says the proofs combine these results with the design lemmas of B.4. B.5 now opens "The proof combines results of Sections B.3 and B.4". The B.10 sub-headings are now "The case of unit noise" and "General noise variance", and "the assembly" became "the proof proper". The step titles "(assembly)" stay. |
| FB-10 | Proof of B.10 is a chain of paragraphs ending in a detached end mark | Adopted | The opening paragraph is titled "Proposition B.10: a fixed-design bound and a transfer inequality". The unit-noise and general-variance parts are wrapped in a proof environment titled "Proof of Proposition B.10", with run-in sub-headings, because a paragraph heading cannot open a proof. Lemmas B.40 and B.41 stay outside it. |
| FB-11 | Statement of B.10: "through the following good event" lost its verb | Adopted | Now "This form of the bound comes through a good event made of four events:". |
| FB-12 | Step 4 sentence repeats a displayed definition | Adopted | Fable's wording. The note on the redundant onset term is G8, with no edit. |
| FB-13 | Lemmas B.36 and B.37 nearly duplicate | Partly adopted | B.37 retitled "Sums and tails of the prior weights". Merging the two lemmas changes the delivered statements, so it is G6. |
| FB-14 | B.8 opening names Sauer and Vapnik–Chervonenkis without citation | Adopted | Citations added, with "a relative deviation inequality of Vapnik–Chervonenkis type". |
| FB-15 | Paragraph after Lemma B.32 asserts the conclusion before the proof | Adopted | Now "… and by the lemma the conclusion fails". The claims are otherwise the delivered ones. |
| FB-16 | (2b) and (2c) of Lemma B.42 cite each other | To flags | G7; the proposed fix adds a sentence to proof text. |
| FB-17 | Statement of B.10 points forward to (B.22) | Adopted | "(Lemma B.40 in Section B.8)". |
| FB-18 | Section 3 cap sentence after F17 | To flags | G1 (same as AS-1). |
| FB-19 | "The explicit threshold in (ii) is needed" overstates Lemma B.32 | To flags | G2. |
| FB-20 | Dependence list of $C_{\rm E}$ | To flags | G4. |

Fable's F1–F18 table: every flag landed as the package says; F7, F8 and F18 are retained, and F6 and F9 are confirmed. Fable found no mathematical error and recomputed every explicit constant: $C_{\rm fd}(5,2)=193.8875$, $c_0(5,2)=775.5500$, $C_{\rm sel}(5,2)=111.3948$, the $p=n^2$ cutoff $49.8173$, and $c_0(1,1)=128$.

## Astra 6.2

| Item | Summary | Decision | What was done, or why not |
|---|---|---|---|
| AS-1 | Section 3: every candidate model has positive prior probability; the cap comparison uses $p$ | To flags | G1. Section 3 is LOCK v1.0.2. |
| AS-2 | $\mathsf d_S$ with two meanings; $b_+$ with two values | To flags | G5i, G5j. |
| AS-3 | Lemma B.42(ii) points to the wrong display; $K_\eta$, $N_\eta$ not identified | Partly adopted | The random bound is now numbered (B.27), and part (ii) cites it (G10, for Theory to confirm). The identification sentence is new proof text, so it is G3. |
| AS-4 | Chain $S_l$ reads $S_0$ in B.9(f); $x_1$ with two meanings in Lemma B.32 | To flags | G5n, G5c. |
| AS-5 | Projection alias and fixed-design quantities defined more than once | To flags | G5g, G5h. |
| AS-6 | Missing table rows; $\E_e$; the $c_D$ row | Partly adopted | Rows added for $\mathsf m_c,\mathsf C_n(c);\mathsf n_{S,v},\mathrm{ig}_c$ and $\mathsf f$. $\E_e$ added to the noise row, and the $c_D$ row now reads "positive parameter of (ND); $g_0/(1+g_0)$ in Proposition B.9(f)". Declined: rows for $j_t$, $\mathcal U_t$, $\eta_n(d,\delta)$, $\mathcal E^{\rm tr}(d,\delta)$, which are local to the proof of B.10; the table rule lists only shared symbols, and Fable concurs. Using $\E_e$ throughout is G5p. |
| AS-7 | $\mathcal A_n$, $\mathcal C$, $x_j$ reused | To flags | G5b, G5a, G5e. |
| AS-8 | "Assemblies"; B.8 signposts; "the path is not named" in B.7 | Partly adopted | The first two are adopted with FB-9. Declined: deleting "the path is not named". The clause states the convention that the sample path is left out of the notation, which the preceding clause does not say. |

Astra's F1–F18 table: every flag landed. Astra gives the cutoffs as 111.3948 and 49.8173 to four decimals, and $c_0(5,2)=736+12\log27$. AS-3 and AS-1 are its companions to F1/F10 and F17.

## Status of F1–F18 in the built paper

| Flag | Status |
|---|---|
| F1 | Landed. B.8 (pp. 83–100) proves Propositions B.7 and B.9–B.13 with its own lemmas B.33–B.42. B.2 proves Lemma B.2(c), (d), (f), B.3(a) and B.4. |
| F2 | Landed. (B.3) gives $C_{\rm fd}$ explicitly. Remark B.17 prints $c_0(5,2)\approx775.55$ (approximate), $C_{\rm sel}(5,2)=111.394\ldots$ with "$C_\beta\ge111.4$ suffices", and the $p=n^2$ cutoff $49.817\ldots$ with "$C_\beta\ge49.82$ suffices (approximately 49.8)". |
| F3 | Landed. Lemma B.32 proves the $\abs{\mathcal C}=2$ example for $C_\beta<\sqrt2$. The Section 3 wording is G2. |
| F4 | Landed. Appendix-only (Proposition B.22); the paragraph is retitled. |
| F5 | Landed. Three column occurrences in Section 1 now read $X_j$. |
| F6 | Confirmed; the identity is proved in B.9(e). |
| F7, F8 | Retained. |
| F9 | Confirmed; no sampler symbol is a proof object in B.8. |
| F10 | Landed. Class-uniform B.11; direct proof of Lemma B.18. The identification is G3. |
| F11–F15 | Landed (B.3 remark; tail sum from $\max\{0,m+1\}$; (W) with $M\ge1$ and $0\le t\le M\log n$; (R-a) at fixed parameter values; $a=-w^\top\bar\zeta$). |
| F16 | Landed in (3.2) and Table B1. |
| F17 | Landed in the candidate-set assumption. The companion sentences are G1. |
| F18 | Retained. The new local clashes are G5. |
