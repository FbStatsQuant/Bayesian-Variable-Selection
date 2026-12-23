# O4: item-level logical audit of the selection branch of §A.1 (Team T2, CP-A input)

Author: O4 (Opus 5.5, Team T2). Date: 2026-12-08. Branch `dept/theory-t2-short` (read-only use; no file other than this one written).
Sources read in full: `appendix/A0_preliminaries.tex`, `A0a_setting.tex`, `A0b_notation.tex`, `A0d_cited.tex`, `A0e_design.tex`,
`A0g_proof_S.tex`, `A0i_cited_proofs.tex` lines 1–202 and 815–1109, `A2_thm2.tex` (Parts A, B, D in full; Part C lines
389–713 read for the route comparison), `sections/04_main_results.tex` lines 43–233. Read in part: `A0c_tools.tex` 292–316,
`A0h_proof_M.tex` 486–600, `A1_thm1.tex` 70–100 and 295–315, `A4_cor2g_part1.tex` 25–36 and 630–766, `A4_cor2g_part2.tex`
(grep + 22–111), `B2_result_remarks.tex` 44–56, `B_assumptions.tex` 220–245, `THM2.md` §6.1 and §6.4, `b1/COR2G.md`
1095–1110, `t3/THM3.md` 778–786. Everything else is from label/text grep and is marked as such.
PDF page positions: `pdftotext -layout` of `main.pdf` pp 47–130 (no recompile); fractions are line positions on the page.

PDF numbering of the items (current build): Proposition A.2 = `thm:th-select`, A.3 = `cor:th-fixed`, Remark 2 = `rem:th-floor`,
Remark 3 = `rem:th-thresholds`, Definition A.11 = `def:B-msharp`, Proposition A.12 = `prop:B-cutoff`, Definition A.13 = `def:B-fd`,
Propositions A.16/A.17/A.18 = `prop:B-fd`/`prop:B-fd-exp`/`prop:B-lb`, Lemma A.20 = `lem:B-floor`, Remarks A.21/A.22 =
`rem:B-floor-scope`/`rem:B-csel`, Lemma A.23 = `lem:B-unif`, Proposition A.27 = `prop:B-S-exp`, Lemma A.47 = `lem:B-aux-fd`.
In §A.3: Lemma A.66 = `A2:design`, Proposition A.67 = `A2:FD`.

---

## 0. Headline

1. **The lead's finding is confirmed by reading, not only by labels.** The proof of Theorem 2 / Corollary 1 in §A.3
   (`A2_thm2.tex`) cites no §A.1 item. Its constants come from `eq:csel` in the main text (line 4 of `A2_thm2.tex`: "the
   constants $j_0(k)$, $C_*(k,A)$, $c_0(s,A)$, $\Csel(s,A)$, $C_q$ and the indices $n_{C_q+1}$, $n_\beta$ are those defined
   there", i.e. `sections/04_main_results.tex` 47–56). It does not use `eq:B-csel` or `rem:th-thresholds`.
2. **Every statement of the selection branch is implied by the signed Theorem 2 / Corollary 1 or by a lemma of §A.3,
   with the same frozen constants.** Four §A.1 items say slightly more than §A.3 states (§3, rows C4, C9, C11, C12).
   Nothing in the paper, the working proofs or Lean uses that extra content.
3. **Size of the branch:** about **885 tex lines, about 14.7 PDF pages** of the 56-page §A.1, in two forms: whole items
   (843 lines, about 14.0 pp) and trims inside shared items (about 42 lines, about 0.7 pp).
   **ON-PATH for Thm 2: 0 lines.** **Selection-only items needed by a later theorem: none.** The only outside
   logical uses are of `def:B-fd` clauses (E), (C) and (ND), the density side (§4). They stay.
4. **What has to be done before deleting:** six redirect edits (§4, R1–R6), plus a decision on the misspecification
   branch (`cor:th-many`(ii), `lem:B-red`(d), `lem:B-aux-below`), which cites `thm:th-select` from inside §A.1.
   No dangling hard-coded reference exists in the main text or Appendix B (§6).

---

## 1. Delimitation of the selection branch

"Whole" = the item exists only to state or prove the selection propositions and goes entirely. "Trim" = the item is
shared, and only the listed part is selection-only. Pages are estimated from the `pdftotext` line positions.

| id | file | tex lines | n | item | PDF position | pp | whole/trim |
|---|---|---|---|---|---|---|---|
| S1 | `A0_preliminaries.tex` | 22–33 (parts) | ≈4 | roadmap clauses naming `thm:th-select`, `cor:th-fixed`, `sec:B-proof-S` | p47 | 0.05 | trim |
| S2 | `A0a_setting.tex` | 63–65 (part) | ≈2 | clause on $n_\beta$ and `rem:th-thresholds` in "Sparse sets and thresholds" | p48 | 0.03 | trim |
| S3 | `A0a_setting.tex` | 89–100 | 12 | §A.1.3 heading, $j_0$, recap of A7′(a)(b) and $n_\beta$ | p48 | 0.20 | whole |
| S4 | `A0a_setting.tex` | 101–107 | 7 | `rem:th-floor` (checkable form of the floor) | p48 | 0.13 | whole |
| S5 | `A0a_setting.tex` | 108–128 | 21 | `thm:th-select` (Prop. A.2) | p49 | 0.31 | whole |
| S6 | `A0a_setting.tex` | 129–145 | 17 | `rem:th-thresholds` (Remark 3): $C_q$, $n_{C_q+1}$, meaning of $\OP$ | p49 | 0.23 | whole (C_q: redirect R1) |
| S7 | `A0a_setting.tex` | 147–150 | 4 | "The rate in (b) is close to the best possible …" (quotes `prop:B-lb`) | p49 | 0.07 | whole |
| S8 | `A0a_setting.tex` | 152–161 | 10 | `cor:th-fixed` (Prop. A.3) + its one-paragraph proof sketch | p49 | 0.16 | whole |
| S9 | `A0b_notation.tex` | rows 67, 71, 72, 73, 74, 100, 121, 125, 126, 129, 130, 131; parts of rows 69, 95, 99, 101, 120, 124; line 177 | ≈15 | notation rows for $\varphi,C_\beta,n_\beta,j_0$; $C_{\rm fd},c_0,C_{\rm sel}$; $J_n$; $K_\varepsilon,n'_\varepsilon$; $\underline b$; $\varphi_0,c_\beta$; $R_m,m^\sharp_n$; $\mathcal X_n$; $\delta^{\rm inc},\delta^{\rm ex}$; $\delta^{(a)},\delta^{(b)}$; $n_{\rm E},C_{\rm E}$; $n_{\rm s},n_{\rm fd}$; (F$_\lambda$),(F$_w$),(BM); (H$_n$); $M^{\rm sel}_E$; $J^{\rm samp}$; $q_n$ "used in … B-proof-S"; "$c=C_q+1$ for Proposition th-select" | pp 52–55 (floats) | ≈0.3 | trim |
| S10 | `A0c_tools.tex` | 314–315 | 2 | sentence "the window $q_n$ used in the proof of Proposition th-select" after `lem:B-window` | p59 | 0.03 | whole (sentence) |
| S11 | `A0d_cited.tex` | 3–16 (parts) | ≈4 | heading "Results used in the proofs of Propositions th-dist and th-select"; the sentences on `prop:B-cutoff`, `prop:B-fd`, `prop:B-fd-exp`, `prop:B-S-exp`, `prop:B-lb` | p59 | 0.07 | trim |
| S12 | `A0d_cited.tex` | 26–40 | 15 | `def:B-msharp` (Def. A.11) + following remark | p60 | 0.25 | whole (A1 mis-cites it: R5) |
| S13 | `A0d_cited.tex` | 41–47 | 7 | `prop:B-cutoff` (Prop. A.12) | p60 | 0.11 | whole |
| S14 | `A0d_cited.tex` | 49 ($j_0$), 50 ($\varphi_0,g_0,c_{\rm bm}$), 59–63, 67–70 (parts) | ≈9 | in `def:B-fd`: (F$_\lambda$), (F$_w$), (BM), the $j_0$ clause, $J^{\rm samp}_n$ | p60 | 0.20 | trim; (E),(C),(ND), $K$, $m_n(t)$ stay |
| S15 | `A0d_cited.tex` | 160–177 | 18 | paragraph "Fixed-design selection" with `eq:B-csel` ($C_{\rm fd},c_0,C_{\rm sel}$) | p62 | 0.30 | whole |
| S16 | `A0d_cited.tex` | 178–190 | 13 | `prop:B-fd` (Prop. A.16) | p62–63 | 0.20 | whole |
| S17 | `A0d_cited.tex` | 192–203 | 12 | `prop:B-fd-exp` (Prop. A.17) + sentence on (F$_\lambda$) at $J=\emptyset$ | p63 | 0.17 | whole |
| S18 | `A0d_cited.tex` | 205–209 | 5 | `prop:B-lb` (Prop. A.18) + "not used in the proofs" | p63 | 0.09 | whole |
| S19 | `A0e_design.tex` | 11 (part), 14–16 | ≈3 | $M^{\rm sel}_E$ and the sentence "serves Proposition th-select through Lemma B-floor" | p63 | 0.05 | trim |
| S20 | `A0e_design.tex` | 86–88 (part) | ≈2 | third remark after `lem:B-des`: "$M=1$ … $q=q_n(1)$, window $C_q+1$" (selection use only) | p64 | 0.03 | trim |
| S21 | `A0e_design.tex` | 90–101 | 12 | "Setting of the next lemma" (unit noise, $q_n$, $\varphi_0$, $c_\beta$, $J_n$, $J^{\rm samp}_n$) | p64 | 0.25 | whole |
| S22 | `A0e_design.tex` | 102–212 | 111 | `lem:B-floor` (Lemma A.20) + proof (Steps 0–6) | pp 64–66 | 1.95 | whole |
| S23 | `A0e_design.tex` | 214–220 | 7 | `rem:B-floor-scope` (Remark A.21) | p67 | 0.10 | whole |
| S24 | `A0e_design.tex` | 222–258 | 37 | `rem:B-csel` (Remark A.22): role of 16, values, "when $p$ is a power of $n$" | p67 | 0.65 | whole |
| S25 | `A0e_design.tex` | 260–273 | 14 | paragraph "Classes of fixed designs" ($\mathcal X_n$, $\delta^{\rm inc}$, $\delta^{\rm ex}$) | p67–68 | 0.25 | whole |
| S26 | `A0e_design.tex` | 275–288 | 14 | `lem:B-unif` (Lemma A.23) + proof | p68 | 0.20 | whole |
| S27 | `A0g_proof_S.tex` | 1–191 | 191 | §A.1.10 whole: proof of `thm:th-select` (16–136), of `cor:th-fixed` (138–147), "Expected posterior loss" + `prop:B-S-exp` (Prop. A.27) + proof (149–191) | pp 71–75 | 3.22 | whole |
| S28 | `A0i_cited_proofs.tex` | 5–6, 12–17 (parts) | ≈3 | mentions of `prop:B-cutoff`, `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb`, `lem:B-aux-fd` in the section head | p85 | 0.05 | trim |
| S29 | `A0i_cited_proofs.tex` | 190–201 | 12 | proof of `prop:B-cutoff` | p88 | 0.17 | whole |
| S30 | `A0i_cited_proofs.tex` | 815–860 | 46 | paragraph "Propositions fd and fd-exp: the bound at each $n$", "Notation of the proof" (`eq:B-fd-ratio`), "Constants" (`eq:B-fd-nfd`) | p98 | 0.95 | whole |
| S31 | `A0i_cited_proofs.tex` | 862–1064 | 203 | `lem:B-aux-fd` (Lemma A.47) + proof (Steps 1–6, `eq:B-fd-split`) | pp 99–102 | 3.25 | whole |
| S32 | `A0i_cited_proofs.tex` | 1066–1085 | 20 | proofs of `prop:B-fd` and `prop:B-fd-exp` | p102 | 0.31 | whole |
| S33 | `A0i_cited_proofs.tex` | 1087–1109 | 23 | proof of `prop:B-lb` | p102 | 0.43 | whole |

**Totals.** Whole items: 73 (A0a) + 2 (A0c) + 72 (A0d) + 199 (A0e) + 191 (A0g) + 306 (A0i) = **843 tex lines,
≈14.0 pp**. Trims: ≈42 tex lines, ≈0.7 pp (the A0b rows are in floats, so their page saving is uncertain).
**Branch total ≈ 885 tex lines ≈ 14.7 pp** of §A.1 (3448 tex lines, 56 pp).

Not in the branch, although it cites `thm:th-select` from inside §A.1 (misspecification branch, not T2's):
`cor:th-many`(ii) (A0a 221–232) with its proof (A0h 547–559), `lem:B-red`(d) (A0h 502–508), A0h line 17, and
`lem:B-aux-below` with its paragraph (A0h 562–588). See R6 and LATER.

### 1.1 The auxiliary lemmas and cited-result proofs of `A0i_cited_proofs.tex`

Uses come from a per-range `\ref` grep of A0i plus a grep of all other files, checked by reading for the selection-side rows.

| item (A0i lines) | used by selection branch | used by density branch (Thm 1 side) | used directly by later theorems | verdict for the cut |
|---|---|---|---|---|
| `lem:B-aux-subg` (18–47) | no (only through `prop:B-conc`, which stays) | yes: proof of `prop:B-conc` (5 refs) | none | stays (density) |
| `lem:B-aux-det` (49–85) | yes: `lem:B-aux-fd` (b),(c); proof of `prop:B-lb` (b) | yes: `lem:B-aux-mix`, `lem:B-aux-core`, contraction paragraph 402–407 | A1 (2), A4 part1 (3), A4 part2 (2) | stays (both) |
| `lem:B-aux-chi` (87–101) | yes: `lem:B-aux-fd` (a),(b) | yes: `lem:B-aux-core` (4) | A4 part1 (2), part2 (2) | stays (both) |
| `lem:B-aux-prior` (103–120) | yes: `lem:B-aux-fd` (a),(b) | yes: `lem:B-aux-core`, `lem:B-aux-tail` | A1 (1), A4 part1 (2), part2 (1) | stays (both) |
| `lem:B-aux-tail` (122–139) | no | yes: `lem:B-aux-core` (4) | A4 part1 (3), part2 (1) | stays (density) |
| `lem:B-aux-ridge` (141–160) | no | yes: `lem:B-aux-core` (7) | A4 part1 (3) | stays (density) |
| `lem:B-aux-mix` (162–188) | yes: `lem:B-aux-fd` Step 3 | yes: `lem:B-aux-core` (1), paragraph 402–407 | none | stays (both) |
| `lem:B-aux-core` (442–682) | mention only: `lem:B-aux-fd` line 1004 ("formed here with $P_S$, not with $\mathsf M_S$ as in the proof of Lemma aux-core") | yes: `prop:B-contract` | A1 (5) | stays (density) |
| `lem:B-aux-transfer` (684–730) | no | yes: `prop:B-contract` | A1 (5) | stays (density) |
| proof of `prop:B-cutoff` (190–201) | **only**: `lem:B-floor` Step 4, `lem:B-aux-fd` (2b) | no | none | **cut** (S29) |
| proof of `prop:B-conc` (203–400) | yes: `lem:B-floor` uses (a),(c),(d),(e) | yes: `lem:B-des` uses (a)–(g) | A1 (1) | stays; every part still used by `lem:B-des` |
| proof of `prop:B-contract` (732–813) | no | yes | A1 (8) | stays (density) |
| proof of `prop:B-fd` (1066–1079) | **only**: `lem:B-unif` | no | none | **cut** (S32) |
| proof of `prop:B-fd-exp` (1081–1085) | **only**: `prop:B-S-exp` | no | none | **cut** (S32) |
| proof of `prop:B-lb` (1087–1109) | none ("not used in the proofs", A0d 209); quoted only in S7 | no | none (B2 50 quotes the §A.3 form, see C11) | **cut** (S33) |

No auxiliary lemma becomes dead after the cut. Each one keeps at least one density-side or later-theorem user.

---

## 2. Who cites the selection branch from inside §A.1 (all redirected or cut together)

| citing place | cites | nature | action |
|---|---|---|---|
| A0a 85 (after `thm:th-dist`) | `rem:th-thresholds` for $C_q$ | logical: definition of a constant | R1: cite `eq:csel` (main text). Same constant, $C_q=2\{s(A+2)+4\}/\log2$: A0a 130 and main 53, checked |
| A0b 68 (row $C_q$), 176–177 | `rem:th-thresholds`; `thm:th-select` | index | R1 / trim (S9) |
| A0c 295–296 (`lem:B-window`(a)) | `rem:th-thresholds` for $C_q$ | logical (constant) | R1 |
| A0c 314–315 | `thm:th-select` | mention | cut (S10) |
| A0d 3–16, A0e 3–16, A0i 5–17, A0_prelim 22–33 | several | roadmap / mention | trim (S1, S11, S19, S28) |
| A0d 48–73 `def:B-fd` | `def:B-msharp` (inside (F$_w$)) | logical, but only in the clause that is cut | trim (S14) |
| A0h 17, 505 (`lem:B-red`(d)), 547–559 (proof of `cor:th-many`(ii)), 582 | `thm:th-select`, `rem:th-thresholds` | **logical** in 547–559: `cor:th-many`(ii) is proved by applying `thm:th-select` to the candidate problem | R6 (not T2's branch) |
| A0a 221–232 (`cor:th-many`(ii) statement), 231 | `thm:th-select`, `rem:th-thresholds` | statement by reference | R6 |

---

## 3. Comparison: §A.1 selection item against its counterpart in §A.3 / `THM2.md`

"⊇" means that the §A.3 statement implies the §A.1 one. Frozen constants: $j_0$, $C_*=C_{\rm fd}$,
$c_0$, $C_{\rm sel}$ and $C_q$ are **identical** in both places. Checked: $C_{\rm fd}(k,A)$ (A0d 166) $=C_*(k,A)$ (main 51).
$c_0(s,A)=\max_{s'\le s}\max\{4C_{\rm fd}(s',A),32[s'(A+1)+2]\}$ (A0d 167–168) $=c_0(s,A)$ (main 52).
$C_{\rm sel}=4\sqrt{c_0}$ in both. $C_q$ as in R1.

| id | §A.1 item | §A.3 counterpart | relation | exact difference |
|---|---|---|---|---|
| C1 | `thm:th-select` (Prop. A.2) + `rem:th-thresholds` | Theorem 2 (`thm:select`, main 60–92) and its paragraph "Meaning of $\OP$" | **§A.1 weaker; Thm 2 ⊇** | Same hypotheses (A1–A6, $1\le s_0\le s$, A7′(a), $C_\beta>C_{\rm sel}(s,A)$) and the same $J_n$. Same $\OP$ quantifiers: $K_\varepsilon,n'_\varepsilon$ depend on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; onsets $\max\{n_{C_q+1},n'_\varepsilon\}$ in (a) and $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ in (b). The failure convention is the same: §A.1's proof domain $\mathcal P_n=\{p_{\rm ret}\ge2\}\cap\{P^\perp_{\one}y^r\neq0\}$ is exactly the main text's "defined posterior" (`sections/02` 54–55). Thm 2 adds: $\Pi(S\supseteq J_n)=1$ if $J_n=\emptyset$ on every data set; $\E^*\{1-\Pi(S_0)\}\le C_Er_n$; $\P^*(\HPM=\MPM=S_0)\ge1-2C_Er_n$, where §A.1 has only $\to1$. Remark 3's extra sentences (on $n_\beta$, on $J_n\subsetneq S_0$, on $s_0=0$ not covered) are repeated in `B2_result_remarks.tex` 46–47 and 55–56. |
| C2 | `cor:th-fixed` (Prop. A.3) | Corollary 1 (`cor:fixed`, main 108–113); §A.3 Step 7 | **§A.1 weaker; Cor 1 ⊇** | Same $C_\beta=C_{\rm sel}+1$ and the same $n^*$: the least $n\ge3$ with $(C_{\rm sel}+1)\sqrt{(A+\tfrac12)\log n/n}\le\varphi\underline b$ (A0g 139–146 against main 111–112). Cor 1 carries the stronger conclusions of Thm 2(b), see C1. |
| C3 | `rem:th-floor` (Remark 2) | `B_assumptions.tex` 220–222 ("Examples. A7′(a) holds if …") | **identical content** | Same sufficient condition (floor on all sets of at most $(2A+2)s+2$ predictors), same remark that the anchored form is weaker. A pure duplicate. |
| C4 | `prop:B-S-exp` (Prop. A.27) | Thm 2(b), first display; §A.3 Step 4 first display and (D.1) | **implied by the §A.3 proof; Thm 2's statement is the $O(r_n)$ form** | §A.1: $\E^*\{1-\Pi(S_0)\}\le C^\circ r_n+5n^Ae^{-c_2n/L^4}$ for $n\ge\max\{n_{C_q+1},n_\beta,n''\}$, hence $O(r_n)$. §A.3 Step 4 proves $\E^*Z^{(b)}_n\le P(\mathcal A_n^c)+C^\circ r_n$ for $n\ge\max\{3,2s,n_B,n_{C_q+1},n^\circ\}$, which is the same two-term bound by `A2:design`(o). Thm 2 states $\le C_Er_n$ ($C_E=C^\circ+1$) from $n_E$, which absorbs the exponential term. In §A.1, $C^\circ$ is $\max C_{\rm E}(s'_0)$ of `prop:B-fd-exp`; in §A.3 it is $\max C_{\rm FD}(s'_0)$. Same role. §A.1 itself says it is "not used elsewhere" (A0g 151). |
| C5 | `lem:B-floor` (Lemma A.20) | Lemma B.5 (`A2:design`, A2 309–387) with Lemma B.4 (`A2:snr`) | **identical statement, different notation** | Items (o),(i)–(vii) match one for one. Constants match: $M^{\rm sel}_E=M_E=2s^2\bar\kappa/\varphi^2$, $\varphi_0=\varphi/2$, $g_0=c_\psi/8$, $c_\beta=c=C_\beta^2/16$. (H$_n$) = "fix $n\ge\max\{3,2s,n_B\}$ at which A4, A5 hold on every set of at most $q_n$ predictors". (iii) is written as $\lambda_{\min}\{G/(n-1)\}\ge\varphi_0^2$ in §A.1 and as $\lambda_{\min}(G)\ge(n-1)\varphi_0^2$ in §A.3. (iv) uses the same $m^\sharp_n$ (C9). (vi): §A.3 also writes out $c_0(s,A)\ge\max\{4C_*(s_0,A),32[s_0(A+1)+2]\}$, which is §A.1's $c_0(s,A)\ge c_0(s_0,A)$. The §A.1 proof imports `prop:B-conc`(a),(c),(d),(e) and `prop:B-cutoff`. The §A.3 proof uses its own Lemmas B.1–B.3 and A.5(d); the computations in Steps 2–5 (§A.1) and (i)–(vi) (§A.3) are the same line by line. |
| C6 | `rem:B-floor-scope` (Remark A.21) | `A2_thm2.tex` 386–387 ("A4's sub-Gaussian clause enters (o) only; items (i)–(vii) are deterministic on $\mathcal A_n$") | **near-identical** | §A.1 also states that (i)–(vii) hold for $n\ge\max\{3,2s\}$ without $n_B$. That is generality beyond the statement, used by nobody: A4 part1 writes its own computation (§4, R3). |
| C7 | `rem:B-csel` (Remark A.22) | main 49–57 (values $C_{\rm sel}(1,1),(10,1),(5,2)$); `THM2.md` §6.4; §A.3 Lemma B.5(vi) proof and lines 687–688 (the two parts of $L_*$) | **§A.1 says more** | Extra in §A.1: the factorisation $16=2\cdot4\cdot2$ (also in `THM2.md` §6.4, not in §A.3 tex); the value $c_0(5,2)\approx775.55$; and a **sharper sufficient constant when $p\ge n^a$**, $C_\beta>C_{\rm sel}/\sqrt{2a+1}$ (≈49.82 at $p=n^2$, $s=5$), "not used". That is a sharper constant than the statement needs: OFF-PATH. No file outside A0e quotes 49.8, 775.5 or $\sqrt{2a+1}$ (grep). |
| C8 | `lem:B-unif` (Lemma A.23) + "Classes of fixed designs" | Proposition A.67 (`A2:FD`, Theorem FD) and the class $\mathcal X_n(p)$, $\mathcal X^{\rm BM}_n(p)$ of Part C (A2 391–409) | **§A.1 weaker (tail form); `A2:FD` ⊇ by Markov** | §A.1: $\sup_{\mathcal X_n}\P_e\{\delta^{\rm inc}>K_\eta r_n\}\le\eta$ for $n\ge N_\eta$. §A.3: $\sup_{\mathcal X_n(p)}\E_eZ^{\rm(iv)}\le C_{\rm FD}r_n$ for every $p\in[2,n^A]$, $n\ge n_{\rm FD}$; Markov gives $K_\eta=C_{\rm FD}/\eta$, $N_\eta=n_{\rm FD}$. Same classes: §A.1 $\mathcal X_n=\bigcup_p\mathcal X_n(p)$ needs $\mathsf B>0$ and $c_{\rm bm}>c_0(s_0,A)$; §A.3 needs $M\ge0$ and $c>L_*(s_0,A)$, where $L_*=c_0(s_0,A)$ of §A.1. Same $\delta^{\rm inc}=Z^{\rm(iv)}$ and $\delta^{\rm ex}=Z^{\rm(i)}$, with the same Borel remark. |
| C9 | `prop:B-fd` (Prop. A.16) | `A2:FD` + Markov | **§A.1 weaker; ⊇** | Sequence form along $n\ge n_{\rm s}$ with a uniform $K_\eta,N_\eta$ and $N_\eta\ge c_{\rm bm}/(c_{\rm bm}-c_0)$. §A.3's $n_0$ contains $n\ge c/(c-L_*)$ (A2 677). Constant dependence $(\eta,s_0,A,\varphi_0,\mathsf B,g_0,c_{\rm bm},a_0,b_0)$ is the same as §A.3's. |
| C10 | `prop:B-fd-exp` (Prop. A.17) | `A2:FD`, second bound | **identical** | Same hypotheses ($s_0\le K$, $2\le p\le n^A$, (E), (F$_\lambda$), (F$_w$), (BM), unit Gaussian noise), same conclusion $\int\{1-\Pi(S_0)\}d\P_e\le C r_n$, same dependence of $C,n$. |
| C11 | `lem:B-aux-fd` (Lemma A.47) | `A2:FD` with Lemmas C.1–C.9 (A2 434–713) | **same conclusions; §A.1 has a sharper constant dependence; different internal route (§7)** | (i) ≡ the first bound of `A2:FD` and (ii) ≡ the second, at each $n\ge n_{\rm fd}$, for every design in the class. Extra in §A.1: $C_{\rm E}$ depends only on $(s_0,A,\mathsf B,g_0,a_0,b_0)$, **not on $\varphi_0$ or $c_{\rm bm}$**; it is an explicit formula (A0i 1057–1058); $n_{\rm fd}$ is an explicit list of 9 conditions. §A.3: $C_{\rm FD}$, $n_{\rm FD}$ depend on $(s_0,A,M,\varphi_0,g_0,c)$, existence form. Nobody uses the sharper dependence: `prop:B-fd` and `prop:B-fd-exp` restate the coarser one (A0d 188, 194). |
| C12 | `def:B-msharp` (Def. A.11) + `prop:B-cutoff` (Prop. A.12) | Lemma A.5(d) (`A2:weights`(d)) | **§A.1 more general (level $\varrho$); identical at the only level used** | §A.1: $m^\sharp_n(\varrho)$ with $R_m\le n^{-(s_0+1)/2}e^{-\varrho}$ for every real $\varrho\ge0$, and the bound $s_0+\lceil(\log\binom p{s_0}+\frac{s_0+1}2\log n+\varrho)/\log2\rceil$. At $\varrho=\tfrac12\log n$ (the only level used: (F$_w$), `lem:B-floor`(iv), `lem:B-aux-fd`), $n^{-(s_0+1)/2}e^{-\varrho}=n^{-(s_0+2)/2}$ and the bound becomes A.5(d)'s exactly. §A.3 adds $s_0\le m^\sharp_n$ explicitly. The general $\varrho$ is generality beyond need. |
| C13 | `prop:B-lb` (Prop. A.18) | Lemma A.7 (`A2:ratelb`); §A.3 Step 8 | **§A.1 marginally more general (trivial case)** | §A.1: every data set in the proof domain, including those where a column of $S_0$ is dropped, where $\Pi(S_0)=0$ and the bound is trivial. §A.3: data sets with no predictor dropped. The only external quotation, `B2_result_remarks.tex` 48–51 (no `\ref`), states the **§A.3 form** ("no predictor dropped"). |
| C14 | `prop:B-S-exp` against (D.1) | — | see C4 | — |
| C15 | `eq:B-csel` | `eq:csel` (main 49–55) | **identical constants** | See the header of this table. §A.1's "Fixed-design selection" paragraph (A0d 171–176) adds the monotonicity of $c_0(k,A)$ in $k$ and a one-line reading of $C_{\rm fd}$. §A.3 states the monotonicity at Lemma B.5(vi) (A2 374) and the reading at 531 and 687–688. |
| C16 | A0g proof of `thm:th-select` (Steps 0–4, point estimates) | §A.3 Part D Steps 1–6 | **same skeleton; one route difference at the integration step (§7, row RD3)** | Step 0 ≡ Step 1 (+ "Losses"); Step 1 ≡ Step 2; Step 2 ≡ Step 3; Step 3 (Markov per design via `lem:B-unif`, then Fubini on the indicator) ↔ Step 4 (Fubini on the expectation, then Markov); Step 4 ≡ Steps 5–6. This matches `THM2.md` §6.1, where [PF] is the source of A0g. |

**Answer to the key question.** Yes. Every selection-branch statement of §A.1 is implied by, or duplicates, the signed
Theorem 2 / Corollary 1, a lemma of §A.3, or a remark already present in Appendix B. The rows where §A.1 says strictly
more are C6, C7 ("$p\ge n^a$" cutoff), C11 (the $C_{\rm E}$ dependence), C12 (general $\varrho$) and C13 (dropped
columns). In each of them the extra content is used by no proof, statement or remark in the paper, the working proofs
or Lean (§4, §6). Deleting the branch loses no claimed result.

---

## 4. Redirect list (every citation of a selection-branch item from outside the branch)

Scope of the search: `\ref`/`\eqref` grep over all `.tex` files; prose grep over `sections/*.tex`, `appendix/A1–A7`, `B*`
(patterns: two floors, floor lemma, auxiliary proposition, fixed-design selection, Proposition A., Section A.1, [S],
th-select, $M^{\rm sel}$, $C_{\rm fd}$, $J^{\rm samp}$, $\delta^{\rm inc}$, $n_{\rm fd}$, 49.8, 775.5, $1/(1+\sqrt{n+1})$);
the working proofs `t1/THM1.md`, `t3/THM3.md`, `b1/COR2G.md`, `cor3/COR3.md`, `t4/THM4.md`, `t5/THM5.md`; and `Lean/`.

| id | citing passage | what is cited | logical or mention | serve instead with | ok as stated? |
|---|---|---|---|---|---|
| R1 | A0a 85; A0b 68; A0c 295–296 (`lem:B-window`(a), density side, used by T1) | $C_q$ "as in Remark th-thresholds" | **logical** (definition of $C_q$) | `eq:csel` (main 53), which has the identical formula | yes |
| R2 | `A1_thm1.tex` 84, 85, 92 ((I-3)(iv)′, (v)(W), (I-4)) | `def:B-fd` clauses **(E; $M_E$), (C; $M_C$), (ND; $c_D,m_n(t)$)** and the constants $(M,M',c_D)$ | **logical**, density side | not §A.3: these clauses are not in §A.3. **Keep `def:B-fd` with (E), (C), (ND) only** (S14 trim). Also used inside §A.1 by `prop:B-contract`, `lem:B-des`, A0d 123–128 | keep a minimal `def:B-fd` |
| R3 | `A4_cor2g_part1.tex` 725–726 and 760 | `lem:B-floor`(iii) (Step 3) and `lem:B-floor`(vi) (Step 5) | **mention**: both say "the computation of the two-floors lemma … written out", and the computation is written out in place with $j_*$, A7′$^\varkappa$, $b^{\mathcal C}_j$, which differ from the lemma | `A2:design` (iii) and (vi) and their proofs (A2 360–364, 374–378), same computation | yes, as a "cf." |
| R4 | `A4_cor2g_part1.tex` 637 (`\Aimp{…[S] Steps 0–4 with the floor lemma…}`; `\Aimp` = `\todo`, line 7) | the old selection proof ([S] = `Dept/wave2/S/PROOF.md`, the source of A0g) and L-FLOOR | provenance note (a visible todo), no logical use | §A.3 Part D Steps 1–4 and `A2:design` | yes |
| R5 | `A1_thm1.tex` 306 | "the cutoff $m_n(t)$ of Definition `def:B-msharp`" | logical use of **$m_n(t)$**, but **mis-referenced** (pre-existing): $m_n(t)$ is not in `def:B-msharp`. It is defined in the display after `def:B-fd` (A0d 67–72) | point to the $m_n(t)$ display after `def:B-fd`, which stays (S14) and needs a label | yes, after the label fix |
| R6 | A0h 17, 505 (`lem:B-red`(d)), 547–559 (proof of `cor:th-many`(ii)), 582; A0a 221–232 (statement of `cor:th-many`(ii)) | `thm:th-select`(a),(b), `rem:th-thresholds` | **logical** in 547–559 (applies Prop. A.2 to the candidate problem "verbatim") | Theorem 2 (`thm:select`) with its "Meaning of $\OP$". The hypotheses are identical, including "$s_0$ varying in $\{1,\dots,s\}$" with constants uniform in $s_0$ (`A2:design` and Step 4 take a max over $s'_0\le s$), and the conclusions are a superset (C1). This is how `A3_thm3.tex` proves main Cor 2(ii) | yes; **only needed if the misspecification branch stays** (see LATER L1) |
| R7 | `A4_cor2g_part2.tex` 22, 91, 102, 111 | Theorem 2 (`thm:select`) and its "Meaning of $\OP$" | already points to Thm 2, not to §A.1 | — | yes (no change) |
| R8 | `b1/COR2G.md` 169, 733, 1101, 1707, 1793 (working proof) | "Thm S ([S] Step 4, note-(5) form)", "L-FLOOR" | logical use of the uniform-in-law $\OP$ form of the selection theorem | Theorem 2, "Meaning of $\OP$" (as `A4_cor2g_part2.tex` 102 already does); L-FLOOR → `A2:design` | yes |
| R9 | `B2_result_remarks.tex` 48–51 (no `\ref`) | rate lower bound $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$ | quotation of the §A.3 form | `A2:ratelb` / §A.3 Step 8 | yes |
| R10 | `Lean/SmcBvs/ThmS/Proof.lean` 50, `ThmS/Statement.lean` 6, `Lean/scripts/check.sh` 21 (comment), `Lean/DECISIONS.md` 19, `Lean/LOG.md` 85 | the label name `thm:th-select` used as the **name** of Theorem 2 in doc-comments | mention (docstring/comment); the Lean formalises `THM2.md`, not §A.1 | rename to `thm:select` when the Lean Dept next touches these files; no proof change | yes |

Checked with no hit (UNVERIFIED beyond grep): `t1/THM1.md`, `t3/THM3.md` (its "two floors" at 783 is about
A7′(a) for the candidate problem, unrelated), `cor3/COR3.md`, `t4/THM4.md`, `t5/THM5.md`, `A3_thm3.tex`, `A5_cor3.tex`,
`A6_thm4.tex`, `A7_thm5.tex`, `B_assumptions.tex` (no `\ref` to the branch; 220–222 duplicates `rem:th-floor`, C3),
`sections/*.tex`. `A3_thm3.tex` 89–109 has hard-coded "THM2 Part A, Lemma A.1/A.2/A.4/A.6" inside `\todo`. Those are
`THM2.md` numbers (`A2:slab`, `A2:closedform`, `A2:smoother`, `A2:summaries`), not §A.1 items, so they are unaffected.

**No use that §A.3 cannot serve, except R2.** R2 is a density-side use of `def:B-fd`, not a selection-side one. The
minimal statement to keep is `def:B-fd` with (E; $\mathsf B$), (C; $\mathsf B'$), (ND; $c_D,m$), $K$, and the $m_n(t)$
display (A0d 67–72 without $J^{\rm samp}_n$).

---

## 5. Classification and totals

| class | items | tex lines now | after the cut |
|---|---|---|---|
| ON-PATH for Thm 2 / Cor 1 | none (§A.3 cites no §A.1 item; checked by reading `A2_thm2.tex`) | 0 | 0 |
| Kept for a later theorem, selection-only | none. `lem:B-floor` is only mentioned by A4 part1 (R3, R4), and COR2G's Thm S is served by Thm 2 (R8) | 0 | 0 |
| Shared item, selection clauses trimmed | `def:B-fd` (S14), A0b rows (S9), roadmap/intro sentences (S1, S2, S11, S19, S20, S28) | ≈42 | ≈0 selection content; R1, R5 edits |
| OFF-PATH (cut): duplicate of §A.3, Thm 2 or App. B | S3–S8, S10, S12, S13, S15–S18, S21–S27, S29–S33 | 843 | 0 |
| **Selection branch total** | — | **≈885 tex lines ≈ 14.7 pp** | **0 lines**, plus 6 one-line redirect edits (R1 ×3, R5, R10, and R6 if needed) |

Within the OFF-PATH items, by kind (the owner's five kinds): all are **duplicated steps or estimates** (C1–C16).
Several are also **tangents**: S7, S23, S24 (the "$p\ge n^a$" cutoff), S33 (`prop:B-lb`, "not used in the proofs"),
and `prop:B-S-exp` (A0g 151: "not used elsewhere").

---

## 6. Dangling-reference check (main text and Appendix B)

- No hard-coded "Proposition A.x", "Remark A.x", "Lemma A.x", "Definition A.x" or "Section A.1.x" anywhere in
  `sections/*.tex`, `appendix/B_assumptions.tex` or `appendix/B2_result_remarks.tex` (grep). All §A.1 numbers are produced
  by `\ref`, so renumbering after the cut is automatic.
- No `\ref`/`\eqref` from the main text or Appendix B to any selection-branch label, to `eq:B-csel` or to `sec:B-proof-S` (grep).
- Constants by name: the main text defines its own $C_*$, $c_0$, $\Csel$, $C_q$, $n_{C_q+1}$ (`eq:csel`) and does not
  use $C_{\rm fd}$, $M^{\rm sel}_E$, $J^{\rm samp}$, $\delta^{\rm inc}$, $n_{\rm fd}$, 49.8 or 775.5 (grep).
- One pre-existing mis-reference is unrelated to the cut but becomes visible with it: `A1_thm1.tex` 306 (R5).
- Inside §A.1, after the cut, the remaining citers are R1 (three places) and R6 (misspecification branch). Unless R6 is
  resolved, cutting `thm:th-select` leaves undefined references at A0a 226–228, 231 and A0h 17, 505, 547–559, 582.

---

## 7. Route differences: owner options (record only; no switch recommended)

The owner rule fixes the §A.3 skeleton. These rows record where the §A.1 copy proves a step differently. Each would be
a **ROUTE-CHANGE** and goes to the owner as an option only.

| id | step | §A.1 (route) | §A.3 / `THM2.md` (signed route) | same frozen constants? | length | class |
|---|---|---|---|---|---|---|
| RD1 | fixed-design core: size tail | `lem:B-aux-fd` Step 3 (A0i 921–961, 41 lines). The scale $\hat b=b_0s_y^2\in[b_0/2,8b_0(\mathsf B+1)]$ is controlled **inside the good event $\mathcal G$** via (G1)+(E) ((2c)). $\mathsf Q_{S_0}$ is bounded through the ridge correction `lem:B-score`(f) at $g=(n-1)\varphi_0^2$. The mixture density is `lem:B-aux-mix`, the IG envelope is folded into one ratio. | Lemma C.2 (`A2:sizetail`, A2 453–499, 47 longer lines). A **separate scale event** $\mathcal B_n$ (Chebyshev, $(8+24M)/(n-1)$) plus $\{E'\le2N\}$ ($e^{-N/8}$), the IG envelope $\kappa$ (C.3), and $Q^c_{S_0}\le E'+\rho$ from the slab minimum at $\theta^*_{S_0}$ with $\|\theta^*\|^2$ via (F$_\lambda$) at $J=\emptyset$. Same interval/Taylor step ($F(v)\ge-3$) in both. | yes ($j_0$, $C_*$, $c_0$ unaffected) | §A.1 ≈6 tex lines shorter, using §A.1 imports | ROUTE-CHANGE (different good event) |
| RD2 | fixed-design core: good event (G2) | (G2) on **one set**: $\|P_{S_0}\mathsf e\|^2\le C_A s_0\log n$. The lower bound $(2b)$ uses $\|(I-P_{S_0\cup J})\mathsf e\|^2=\|\mathsf e\|^2-\|P_{S_0}\mathsf e\|^2-\mathsf c_J$ with (G3). (G4) has no $|S|\le m^\sharp_n$ restriction. | (G2) on **all** $T$ with $1\le|T|\le m^\sharp_n+s_0$ (a union bound over $p^k$ sets), used in Lemma C.4(b) | yes | ≈3 lines | ROUTE-CHANGE (different good event) |
| RD3 | supersets | Step 4 (963–991, 29 lines): one display chain with $\mathsf u_n$ and the condition $(\mathsf u_n-1)C_A\log n\le2\log2$, giving the factor $2^j$ | Lemmas C.5 + C.6 (565–605, 41 lines) with $\upsilon_n$, $\epsilon_n$, $q_n$, $e^{2\epsilon_n}\le4$ | yes | ≈12 lines | arguably SAME-PROOF (compress bookkeeping): same estimate, one lemma instead of two. **For the lead to judge** |
| RD4 | underfitted models | Step 5 (993–1032, 40 lines): common baseline $\mathsf a_J=2\hat b+\|(I-P_{S_0\cup J})\mathsf y\|^2$ shared with (2b); $2\hat b+\mathsf Q_S\ge\mathsf a_J+\mathsf w_S$ and $2\hat b+\mathsf Q_{S^+}\le\mathsf a_J+\mathsf r\|\mathsf y\|^2$ | Lemmas C.4(c),(d), C.7, C.8 (539–647): baseline $E_n+V_S$, with $t_{S'}-t_S\ge\frac n{n+1}[V_S-\eta_n\|y_c\|^2]$ | yes: same $C_*$ (G4), $c_0/32\ge s_0(A+1)+2$, $n/5$, $4C_*$ role | about equal | ROUTE-CHANGE (different intermediate quantity) |
| RD5 | assembly | Step 6 (1034–1063): $\mathcal U=\{S:|S|\le m^\sharp_n,\ S\not\supseteq J^{\rm samp}\}$ in **one sum** (factor $4^{s_0}$); explicit $C_{\rm E}$ | Lemma C.9 + proof of `A2:FD` (649–705): union over $j\in J^{\rm samp}$ (extra factor $s_0$), $C_{\rm FD}$ by existence | yes | ≈5 lines | ROUTE-CHANGE (different decomposition) |
| RD6 | integration over the design | A0g Step 3: tail bound per design (`lem:B-unif` = Markov on `lem:B-aux-fd`), then Fubini on the indicator; the expectation form is a separate Prop. A.27 | Step 4: Fubini on the expectation (D.1), then Markov (Steps 5–6). One computation gives both the $\OP$ form and the expectation bound | yes | **§A.3 is shorter** (the §A.1 route needs `lem:B-unif`, `prop:B-fd` and `prop:B-S-exp` on top) | — (signed route already the shorter) |
| RD7 | design event | `lem:B-floor` proof imports `prop:B-conc`(a),(c),(d),(e) (density-side tool, proved in A0i 203–400) and `prop:B-cutoff` | Lemmas B.1–B.3 (A2 210–293) proved in place; Lemma A.5(d) | yes | if §A.3 cited `prop:B-conc` instead of B.1–B.3: −≈84 tex lines in §A.3, **+ the `prop:B-conc` proof counted toward Thm 2** | cross-team duplicate; see §8 X1. Not a route change (same estimates); a placement decision for the manager |

Whole-block comparison, for the record: §A.1 fixed-design core (A0i 815–1064) = 250 tex lines ≈ 4.2 pp, plus imports
(`lem:B-score` (a)–(f), `lem:B-aux-det`, `-chi`, `-prior`, `-mix`, `prop:B-cutoff`). §A.3 Part C (A2 389–713) = 325 tex
lines ≈ 6.2 pp (p121.9–p128.1), self-contained on Part A. Same theorem, same frozen constants. §A.3 is about 2 pp
longer **as written**. The parts of that gap that are not a route change (RD3, and plain tightening) are for the
§A.3 shortening plan, not this audit.

---

## 8. Audit table (T2 scope)

`id | tag | location | what | proposal | est. saving | risk / what must be re-checked | class`

| id | tag | location | what | proposal | est. saving | risk / re-check | class |
|---|---|---|---|---|---|---|---|
| O4-1 | R | S3–S8, S10, S12, S13, S15–S18, S21–S27, S29–S33 | §A.1's older parallel proof of the selection result (C1–C16) | delete | **843 tex lines ≈ 14.0 pp** | R1, R5, R6 first; then a compile check for undefined refs (Writing Dept) | SAME-PROOF (remove duplicated steps) |
| O4-2 | D | S1, S2, S9, S11, S19, S20, S28 | selection clauses in shared roadmap, notation and intro text | trim | ≈42 tex lines ≈ 0.7 pp | the A0b rows are floats: the page gain is uncertain | SAME-PROOF (cut tangents) |
| O4-3 | D | S14, `def:B-fd` | (F$_\lambda$), (F$_w$), (BM), the $j_0$ clause, $J^{\rm samp}_n$ | keep (E), (C), (ND), $K$, $m_n(t)$ only | ≈9 tex lines (in O4-2's count) | R2: A1 84–92, `prop:B-contract`, `lem:B-des` must still read correctly | SAME-PROOF (cut tangents) |
| O4-4 | — | A0a 85, A0b 68, A0c 295–296 | $C_q$ defined in Remark 3 | cite `eq:csel` | 0 (enabling) | none; identical formula | SAME-PROOF (remove duplicated) |
| O4-5 | — | `A1_thm1.tex` 306 | pre-existing mis-reference ($m_n(t)$ attributed to `def:B-msharp`) | point to the $m_n(t)$ display after `def:B-fd` (add a label) | 0 | T1's file: tell the manager (shared tool) | SAME-PROOF (tighten writing) |
| O4-6 | R | §A.3 vs §A.1 shared tools: `A2:scalar` ≡ `lem:B-aux-subg` (statement and proof verbatim); `A2:chisq` ≈ `lem:B-aux-chi` (§A.3 proves Laurent–Massart, §A.1 cites LM2000 Lemma 1); `A2:weights`(a)–(c) ≈ `lem:B-aux-prior`(a),(b) + `lem:B-aux-tail`(c); `A2:sampvar`, `A2:isometry` ≈ `prop:B-conc`(a),(c) (statements equal; proofs not compared: UNVERIFIED); `A2:slab`/`closedform`/`smoother`/`summaries` ≈ `lem:B-score`, `lem:B-aux-det`, `lem:B-post` (UNVERIFIED: those §A.1 items not read) | the same tool proved twice, once in §A.3 (self-contained by design) and once in §A.1 for Thm 1 / later theorems | **no action by T2.** Flag to the manager: one home per tool would save paper length, but citing §A.1 from §A.3 moves the length into Thm 2's count rather than removing it | paper: ≈17 (`A2:scalar`) + ≈17 (`A2:chisq`) + up to ≈84 (B.2–B.3) tex lines; Thm 2 count: ≈0 | shared §A.1 tools: the manager coordinates (BRIEF §3.2) | SAME-PROOF (remove duplicated), cross-team |
| O4-7 | — | Lean docstrings (R10) | old label name `thm:th-select` | rename in comments | 0 | Lean Dept; comments only, no proof change | SAME-PROOF (tighten writing) |

---

## 9. Conclusion

**Can be deleted (no loss):** the whole selection branch, rows S3–S8, S10, S12, S13, S15–S18, S21–S27, S29–S33
(843 tex lines, ≈14.0 pp), and the trims S1, S2, S9, S11, S19, S20, S28 (≈42 lines, ≈0.7 pp). That is **≈885 tex lines,
≈14.7 of the 56 pp of §A.1**. All of it duplicates Theorem 2 / Corollary 1, §A.3 (Lemmas A.5(d), A.7, B.4, B.5,
Proposition FD, (D.1)) or Appendix B. The few places where it says more (C6, C7, C11, C12, C13) are unused tangents.

**Must stay:** `def:B-fd` with (E), (C), (ND), $K$ and the $m_n(t)$ display (density side: Thm 1/A1, `prop:B-contract`,
`lem:B-des`). All auxiliary lemmas of A0i stay, since each keeps a density-side or later-theorem user (§1.1). So do
`prop:B-conc` (all parts) and `lem:B-window`.

**Must be checked or done first:**
1. R1: re-point $C_q$ to `eq:csel` in A0a 85, A0b 68, A0c 295–296.
2. R5: fix the `A1_thm1.tex` 306 mis-reference, and label the $m_n(t)$ display (T1's file: through the manager).
3. R6: decide the misspecification branch. If `cor:th-many`, `lem:B-red`(d) and `lem:B-aux-below` stay, re-point
   their `thm:th-select`/`rem:th-thresholds` citations to `thm:select` (valid as stated, C1). If they go (LATER L1, L2),
   nothing is needed.
4. After the edit, a compile with a grep for `??` in the log (Writing Dept build). The label graph says that nothing
   else points in, and the prose grep found nothing.
5. R3, R4, R8, R10 are mentions: update the wording at leisure. No logic depends on them.

UNVERIFIED in this report: the statement identity of `lem:B-score`, `lem:B-post`, `lem:B-aux-det` with `A2:slab`,
`A2:closedform`, `A2:smoother`, `A2:summaries` (O4-6); the identity of `lem:B-aux-below` with App. B `prop:B-Cbeta`
(L2); and the page fractions, which are estimates from line positions.

---

## LATER (outside T2's scope; not developed)

| id | location | what | est. saving |
|---|---|---|---|
| L1 | `A0a_setting.tex` 162–245 (§A.1.4 incl. `thm:th-mis`, `cor:th-many`) and the `cor:th-many` proof (A0h 538–560) | `cor:th-many` duplicates main Cor 2 (`cor:many`), proved in A1 (part i) and A3 (part ii). No file outside §A.1 cites `cor:th-many` (grep). Its part (ii) is the only logical consumer of `thm:th-select` left in §A.1 (R6). `thm:th-mis` vs main `thm:mis`: not compared | `cor:th-many` + proof ≈ 60 tex lines ≈ 1 pp (`thm:th-mis` part not estimated) |
| L2 | A0h 562–644 (`lem:B-aux-below` + paragraph) | same example as App. B `prop:B-Cbeta` (B_assumptions 242ff.: $p=2$, $C_\beta<\sqrt2$); identity of the proofs UNVERIFIED | ≈83 tex lines ≈ 1.3 pp |
| L3 | `A4_cor2g_part1.tex` 725–738, 760–765 | "(F$_\lambda$) written out" and "(S6) written out" repeat the computation of `A2:design`(iii),(vi) with $j_*$, A7′$^\varkappa$ in place of $j_0$, A7′ | ≈15 tex lines if a parametrised citation were used (not the same statement) |
| L4 | `A4_cor2g_part1.tex` 637 | `\Aimp` todo naming "[S] Steps 0–4 with the floor lemma" | 1 line (wording) |
| L5 | `A0h_proof_M.tex` 486–516 (`lem:B-red`(d)) | cites `thm:th-select` in its statement; `lem:B-red` is used by A1 (I-7) and A5 | 0 (redirect only) |
