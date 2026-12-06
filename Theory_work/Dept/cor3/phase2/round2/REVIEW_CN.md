Overall: All three required fixes (J6-1 through J6-3), all thirteen nitpicks (N-1 through N-13), and the four ruled readings (F-1, F-2, F-3, F-10) are fixed verbatim with Part A, Part B, and the Lemma D⁺ block byte-identical to `phase1/PROPOSAL_FINAL.md`, the added J6-2 equivalence proof sentence is correct, and no new statement- or step-breaking issue was introduced.

## Round-2 fix check

| Item | Status | One-line reason (location) |
|---|---|---|
| J6-1 | FIXED | Scale invariance for the joint density-and-size bad set is appended verbatim via L-SCALE §3 items 4–6 with the pinned Lemma D⁺ block untouched (C.6, lines 600–607, 618–624), and L-SCALE §3 items 4–6 is added to Parts D and G (lines 1085, 1226–1227). |
| J6-2 | FIXED | C.8 replaces the "informative" sentence verbatim (lines 800–806), adds a correct one-sentence proof of both equivalences and verification of all (II-a) hypotheses for $y=\sqrt n\,e$ (lines 806–810), and Part F records F-10 verbatim (lines 1201–1203). |
| J6-3 | FIXED | C.8 adds nonsingular $\operatorname{Var}(x)$ to A9′ (lines 813–815); C.10 restores A1, A2, and nonsingular $\operatorname{Var}(x_{\mathcal C})$ with the "Both premises are needed" paragraph and exact bounds $s_{\mathcal C}=2s$ and $s_{\mathcal C}=\max\{1,b-1\}s$ (lines 1046–1066). |
| N-1 | FIXED | F-1 replaces "may do" with the Theorem 3(iii) sentence and class-of-laws reading verbatim (lines 1168–1175; Part D line 1081). |
| N-2 | FIXED | F-2 adds the per-model scope and the scope of "needs A8(b)" verbatim; F-3 is kept unchanged (lines 1176–1186). |
| N-3 | FIXED | The paragraph after Lemma N2 is replaced verbatim so the adversarial sequence depends on the procedure (lines 873–877). |
| N-4 | FIXED | Lemma N5(d) uses $y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$ ($S_0^{\mathcal C}=\mathcal C$), with enumeration rerun in Part E and scripted in Part H (lines 997–1005, 1157–1159, 1277–1285). |
| N-5 | FIXED | Part E replaces the numerical check with the 4000-replication Wishart run reproducing the judge's table (dropping the "within noise" sentence) and puts the script in Part H (lines 1142–1156, 1236–1286). |
| N-6 | FIXED | Proposition SH and F-4 restrict "$C$ cannot be below 1" to every choice of constants with $s_{\mathcal C}\ge1$ with the full parameter check (lines 897–900, 1189–1190). |
| N-7 | FIXED | Note 8 adds $E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$ for Lemma ID (lines 1034–1035). |
| N-8 | FIXED | All five elementary justifications (a)–(e) are inserted verbatim (Lemma N2 lines 866–871; Lemma N4(i) line 960; Part D classical row line 1100; C.7 Step 2 lines 697–698). |
| N-9 | FIXED | Header adds all five checked-lemma pins and REVISIT map plus the B1/B2 disambiguation sentence (lines 36–37, 41–45); unused `[SC]` (1)(d)/(e) are removed from C.0 (P3), Part D, and Part G (lines 326, 1086, 1225), and Proposition SH cites the definition of $D_S$ and the spectral theorem (lines 929–930). |
| N-10 | FIXED | The alternative to `[DES]` is headed as a remark (not the proof of record), corrects uniformity, adds the column-retention and $n\ge2s_{\mathcal C}$ / non-constant-response clauses, and updates Part E (C.7 lines 750–765; Part E lines 1126–1128). |
| N-11 | FIXED | Part B row A9′ and C.6 "Where the hypotheses enter" record the direct uses of A9′ for $\phi_n(M)>0$ and (0.1), and Part E adds retention to the full-target check (lines 265, 674–675, 1131–1133). |
| N-12 | FIXED | Lemma C sets $n\ge4$ ($\nu\ge2.01>2$, lines 474, 489), Lemma N(a) specifies nonempty $U$ (line 347), and C.5 / Lemma N4(i) name the Theorem 3(ii) event $\Omega_{\rm inc}$ (lines 557, 956). |
| N-13 | FIXED | Part A heading adds the cross-reference note without editing the copied text (line 76), and C.10 / Part G qualify "signed §2.3" with `phase1/PROPOSAL_FINAL.md` (lines 1042, 1046, 1072, 1218). |
| Readings (F-1, F-2, F-3, F-10) | FIXED | All four readings are recorded as ruled ("reading, not a change" for F-1, F-2, F-10; no reading needed for F-3) in the summary and Part F (lines 72–73, 1165–1186, 1201–1203). |

*Script check:* Part A (lines 78–258, modulo the one-level heading shift), Part B ledger texts (lines 280–289), and the pinned Lemma D⁺ block (lines 600–607) are byte-for-byte identical to `phase1/PROPOSAL_FINAL.md` (and `main` `2d20f754`).

## Remarks

None (0 `[important]`, 0 `[minor]`).
