# O5: item-level logical audit of the misspecification branch of §A.1

Author: O5 (Opus 5.5, Team T2). Date 2026-12-08. Checkout `dept/theory-t2-short` (HEAD 8685d29b). Read-only audit; no file
other than this one was written. Sources read in full: `appendix/A0a_setting.tex`, `appendix/A0h_proof_M.tex`,
`appendix/A0_preliminaries.tex`; read at the citing passages: `A0b_notation.tex`, `A0c_tools.tex`, `A0d_cited.tex`,
`A0e_design.tex`, `A0i_cited_proofs.tex`, `A1_thm1.tex`, `A3_thm3.tex`, `A5_cor3.tex`, `A4_cor2g_part1.tex`,
`B_assumptions.tex`, `B2_result_remarks.tex`, `sections/04_main_results.tex`, `Theory_work/Dept/t2/THM2.md`
(§1.4 note 4, §5 table, §6.5, §7 P2-5), `Theory_work/Dept/cor3/COR3.md` (inputs, note 3). Pages from
`pdftotext -layout` of the current `main.pdf` (no recompilation). Paths below are relative to `Manuscript/jrssb_draft/`
unless they start with `Theory_work/`.

## 0. Headline

- The branch (Props A.4 `thm:th-mis`, A.5 `cor:th-many`, §A.1.11 `A0h_proof_M.tex`, Lemmas A.28–A.37) is a **ported
  older copy** of Theorem 3 and Corollary 2 and of their proofs. Theorem 3 (`thm:mis`) has the **same** statement as
  `thm:th-mis`; Corollary 2 (`cor:many`) is **strictly stronger** than `cor:th-many`. The paper already proves both in
  full, self-contained, in §A.4 (`A3_thm3.tex`, with its own Lemmas M0, F1, F2, L, H, R) and §A.2 (`A1_thm1.tex`,
  Cor 2(i)); the √2 example has its own proof, Proposition SH (`A5:SH`) in §A.6.
- **Nothing on the logical path of any theorem uses the branch.** On-path for Thm 1: **0 lines**. For Thm 2: **0 lines**
  (note 4 is a remark outside the theorem, and its paper proof is `A5:SH` via `prop:B-Cbeta`). For later theorems:
  **0 lines needed** — the five citations from outside (A1 ×2, A5 ×3) each have an exact, already-proved counterpart in
  `A3_thm3.tex` and are redirected in one line each.
- **OFF-PATH, deletable with no loss: ≈ 749 tex lines ≈ 12.1 PDF pages** (A0a 84 lines ≈ 1.3 pp; A0h 643 lines ≈ 10.4 pp;
  satellite sentences and table rows ≈ 22 lines ≈ 0.4 pp). Class: SAME-PROOF (remove duplicated steps; cut tangents).
- Correction to the auto graph: `lem:B-lil` is **29 lines** (L231–259, lemma + remark), not 255. The 255-line
  segment L231–485 also contains the proofs of A.4(ii), (i), (iii) and two remarks (the proofs carry no label).
- Owner/HQ decisions needed: only pointer changes — the signed `THM2.md` note 4 names `lem:B-aux-below` as the proof of
  the √2 remark; it must be re-pointed to `A5:SH` / `prop:B-Cbeta` (§4.3).

## 1. Exact delimitation of the branch

### 1.1 Core (exists only for the branch)

| # | file | lines | n | item | PDF pp (est.) |
|---|---|---|---|---|---|
| a1 | `appendix/A0a_setting.tex` | 162–188 | 27 | §A.1.4 heading, candidate posterior, pseudo-true objects `eq:th-pseudo`, A8 restated | p49 (l.56)–p50 (l.11) ≈ 0.35 |
| a2 | `A0a_setting.tex` | 189–204 | 16 | `thm:th-mis` (Prop A.4) + following paragraph ($f_0$ as log-score maximiser) | p50 ≈ 0.3 |
| a3 | `A0a_setting.tex` | 205–212 | 8 | A9′, A10 restated | p50 ≈ 0.1 |
| a4 | `A0a_setting.tex` | 213–234 | 22 | `cor:th-many` (Prop A.5) | p50 ≈ 0.3 |
| a5 | `A0a_setting.tex` | 235–245 | 11 | remark: inheritance of A4–A6 (`lem:B-red`(e)); √2 sentence (`lem:B-aux-below`) | p50 (l.49)–p51 (l.5) ≈ 0.2 |
| | **A0a subtotal** | 162–245 | **84** | | **≈ 1.3** |
| h1 | `appendix/A0h_proof_M.tex` | 1–20 | 20 | §A.1.11 heading, list of tools, organisation | p75 ≈ 0.27 |
| h2 | `A0h_proof_M.tex` | 21–101 | 81 | setting/notation under A8: population, sample, RSS identity `eq:B-M11`, posterior `eq:B-M12`, prior ratio `eq:B-M13`, domain | p75–p76 (l.43) ≈ 1.3 |
| h3 | `A0h_proof_M.tex` | 102–148 | 47 | `lem:B-pop` (Lemma A.28) + proof | p76–p77 (l.17) ≈ 0.6 |
| h4 | `A0h_proof_M.tex` | 149–177 | 29 | `lem:B-F1` (A.29) + proof + "in words" | p77 ≈ 0.35 |
| h5 | `A0h_proof_M.tex` | 178–230 | 53 | `lem:B-F2` (A.30) + proof; `rem:B-F2-event` (A.31) | p77 (l.43)–p78 (l.32) ≈ 0.8 |
| h6 | `A0h_proof_M.tex` | 231–260 | 30 | `lem:B-lil` (A.32) + proof (L231–252); `rem:B-lil-raw` (L254–259) | p78 ≈ 0.6 |
| h7 | `A0h_proof_M.tex` | 261–299 | 39 | proof of A.4(ii) | p78 (l.81)–p79 (l.46) ≈ 0.7 |
| h8 | `A0h_proof_M.tex` | 300–399 | 100 | proof of A.4(i), Steps 1–4 | p79 (l.47)–p81 (l.21) ≈ 1.65 |
| h9 | `A0h_proof_M.tex` | 400–411 | 12 | `rem:B-F2-all` (A.34) | p81 ≈ 0.12 |
| h10 | `A0h_proof_M.tex` | 412–478 | 67 | proof of A.4(iii), Steps 1–3 | p81 (l.31)–p82 (l.54) ≈ 1.4 |
| h11 | `A0h_proof_M.tex` | 479–485 | 7 | `rem:B-M-moment` (A.35) | p82 ≈ 0.15 |
| h12 | `A0h_proof_M.tex` | 486–537 | 52 | `lem:B-red` (A.36) + proof | p82 (l.65)–p83 (l.41) ≈ 0.7 |
| h13 | `A0h_proof_M.tex` | 538–561 | 24 | proof of Prop A.5 | p83 ≈ 0.4 |
| h14 | `A0h_proof_M.tex` | 562–643 | 82 | ¶ "A signal below the threshold"; `lem:B-aux-below` (A.37), commentary, proof | p84–p85 (l.29) ≈ 1.43 |
| | **A0h subtotal** | 1–643 | **643** | §A.1.11 in full | **p75–p85 ≈ 10.4** |

### 1.2 Satellites (sentences/rows of other §A.1 files that exist only for the branch)

| # | file:lines | n (≈) | content | action if branch cut |
|---|---|---|---|---|
| s1 | `A0_preliminaries.tex:1–4` (comment), 22–23, 28–33 | 5 | roadmap: "and on misspecification", "Sections … B-proof-M prove … A.4, A.5", "The proof of A.4 uses only …", "ends with the example … (`lem:B-aux-below`)" | rewrite roadmap (three props → three: D, S, fixed) |
| s2 | `A0a_setting.tex:9–13` | 2 | "and two results under misspecification … Propositions th-dist–th-many … Sections B-proof-D–B-proof-M" | "three auxiliary results … B-proof-D–B-proof-S" |
| s3 | `A0b_notation.tex:14–16` | 3 | "In Section B-proof-M the design is the candidate design …" | delete |
| s4 | `A0b_notation.tex:86–91` (Table 11 rows) | 6 | $\mathcal C$, $\Pi(\cdot\mid D_n^{\mathcal C})$, pseudo-true objects, $s_{\mathcal C}$, $b^{\mathcal C}_j$, and $O,\gamma,\alpha_O,\varepsilon_O,\tau^2$ | delete, or re-point "Defined in" to `sec:set-cand`/`eq:pseudo` if Table 11 is kept for §A.4–A.6 readers. Row 91 points to `sec:theory-mis`, which does **not** define $O,\gamma,\alpha_O,\varepsilon_O,\tau^2$ (checked by grep), and its $\tau^2$ clashes with the working-model $\tau^2$ of A3 (`A3_thm3.tex:30`) |
| s5 | `A0b_notation.tex:137–139` (Table 12 rows) | 3 | $\mu_x,\Sigma,c_{xy},\sigma_y^2,\Upsilon,\sigma^2_S,\rho^2_S$; $\hat\Sigma,\hat c_{xy},Y_c,\mathrm{RSS}_S,\check X_S$; $u,U,\mathcal B_0,\mathcal B_1,\mathsf V$ — all "Sec. B-proof-M" | delete (A3 defines its own: `A3_thm3.tex:16–62`) |
| s6 | `A0c_tools.tex:289–290` | 1 | "Section B-proof-M uses part (a) with a target that is not the truth" | delete clause (`lem:B-hell` stays: used by A1, A4, A5) |
| s7 | `A0d_cited.tex:7–9` | 2.5 | "The proof of Prop th-mis uses … SLLN \citep{Kolmogorov1933} and LIL of HartmanWintner1941" | delete; bib entry `Kolmogorov1933` is then **orphaned** (cited nowhere else; grep) |
| s8 | `A0e_design.tex:235` | 1 | "In the other direction, `lem:B-aux-below` shows that a constant below √2 is not sufficient." | re-point to `prop:B-Cbeta` (App. B) |
| s9 | `A0i_cited_proofs.tex:7` | 0 | "no result of Sections B-design–B-proof-M" (range ref) | edit range end only |
| | **satellite total** | **≈ 22–24** | | **≈ 0.4 pp** (table rows ≈ 0.25) |

Not branch-only (shared, stay): `lem:B-score` (a,b,f,h used by the branch, also by A1/A4/A5), `lem:B-post`(b) (also A3 (I-4),
A4), `lem:B-hell`(a) (also A1, A4, A5), `thm:th-dist`/`thm:th-select` (their status is another auditor's item; note that
`cor:th-many`'s proof h13 and statement a4 are among their consumers, which disappear with the branch).

## 2. Relation to the main results; who depends on the branch

### 2.1 Statement comparison

| §A.1 item | main-text counterpart | relation | where the counterpart is proved |
|---|---|---|---|
| `thm:th-mis` (A0a:190–203) | Thm 3 `thm:mis` (`sections/04_main_results.tex:133–150`) | **identical** conclusions (i)–(iii), same hypotheses A8(a), A8(b); main text only adds clarifying sentences ("Assume A8(a) means the sampling clause…", one event for (a)+(b)) | `A3_thm3.tex` §§A3:sec-P–A3:sec-iii (L123–513), self-contained |
| `cor:th-many`(i) (A0a:219–220) | Cor 2(i) `cor:many`, `eq:cor2i` (04:173–186) | **weaker**: §A.1 gives density only; Cor 2(i) adds the size clause $\lvert S\rvert>\lvert S_0^{\mathcal C}\rvert+C_1M$ | `A1_thm1.tex` §A1:sec:cor (L425–450), self-contained |
| `cor:th-many`(ii)(a) (A0a:225–226) | Cor 2(ii)(a) (04:198–210) | **identical** (Cor 2 writes $\lvert\mathcal C\rvert$ for $p$ explicitly) | `A3_thm3.tex` §A3:sec-cor2ii (L687–750) |
| `cor:th-many`(ii)(b) (A0a:227–228) | Cor 2(ii)(b) (04:211–224) | **weaker**: §A.1 lacks $\E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$ and $\P^*(\HPM=\MPM=S_0^{\mathcal C})\ge1-2C_Er_n$ | same |
| A0a:235–241 (inheritance of A4–A6) | B2 remark 1 on Cor 2 (`B2_result_remarks.tex:99–104`) | identical claim | `A3:R`(e) (`A3_thm3.tex:592–594`, proof ≈ L616–626), cited by `A3:sec-notes` (L768) |
| A0a:242–245 + `lem:B-aux-below` (√2 example: $\Pi(S_0\mid D_n)\to0$) | B2 remark 5 on Thm 2 (`B2_result_remarks.tex:52–54`); `prop:B-Cbeta` (`B_assumptions.tex:241–255`); A3:sec-comm ¶ (L893–901) | **A5:SH is stronger**: $\Pi(1\in S\mid D_n)=\pi(\{1\})+\pi(\{1,2\})\to0$, which implies $\Pi(\{1\}\mid D_n)\to0$. `lem:B-aux-below` adds $\E^*\Pi(S_0)\to0$ (trivial from boundedness) and $\P^*\{\Pi(S_0)\le n^{-\kappa}\}\to1$ for $\kappa<\tfrac12-C_\beta^2/4$; **this polynomial rate is stated nowhere in the main text, Appendix B, or THM2.md** (grep: B2 and `prop:B-Cbeta` say "in probability" only) | `A5_cor3.tex:717–7xx` (`A5:SH`), proof by the closed form; `prop:B-Cbeta`'s proof is "see Proposition A5:SH" |
| `lem:B-pop` (A.28) | `A3:M0` (`A3_thm3.tex:155–201`) | **identical** (a)–(e), notation only differs ($\Upsilon\leftrightarrow\Gamma$, $\sigma_y^2\leftrightarrow\tau_y^2$); A3:M0(a) also states $\Gamma\succ0$ | — |
| `lem:B-F1` (A.29) | `A3:F1` (L205–245) | same content; A3:F1 also contains the closed-form posterior (o) | — |
| `lem:B-F2` (A.30) + `rem:B-F2-event` | `A3:F2` (L248–295) | same content | — |
| `lem:B-lil` (A.32) | `A3:L` (L435–457) | identical bound $\lVert\sum_i\check x_iu_i\rVert^2\le2(\mathsf V+1)n\log\log n$ | — |
| Step 1 of A.4(i) via `lem:B-hell`(a) | `A3:H` (L331–353) | A3 proves its own Hellinger bound | — |
| `lem:B-red` (A.36) | `A3:R` (L574–657) | identical (a)–(e); A3:R adds (o) uniqueness | — |
| `rem:B-M-moment` | `A3_thm3.tex:509–512`; A3:N (Prop N, L782–881) proves more | A3 stronger | — |
| A0h:294 (comparison with Song–Liang Cor 2) | B2 remark 1 on Thm 3 (`B2_result_remarks.tex:70–72`) | identical | — |

### 2.2 Every citing passage outside the branch (labels **and** prose), what is used, and the counterpart

Searched: all `.tex` of `Manuscript/jrssb_draft/` for every branch label (`thm:th-mis`, `cor:th-many`, `sec:theory-mis`,
`sec:B-proof-M`, `eq:th-pseudo`, `eq:B-M*`, `lem:B-pop/F1/F2/lil/red/aux-below`, `rem:B-*`) and prose keys ("two
candidates", "√2", "iterated logarithm", "pseudo-true", "Proposition A.4/A.5"); working proofs `t1/THM1.md`,
`t2/THM2.md`, `t3/THM3.md`, `cor3/COR3.md`, `b1/COR2G.md`; Lean `Lean/SmcBvs/` (grep only).

| # | citing passage | item, clause used | self-contained counterpart already in the citing section? | redirect |
|---|---|---|---|---|
| C1 | `A1_thm1.tex:150` "(I-7) The candidate problem (Lemma `lem:B-red`). Used in §A1:sec:cor." | `lem:B-red`(a)–(d) | **Yes**: §A1:sec:cor step 2 (L435–443) writes (a)–(d) out in full; (e) is not used (A4–A6 are hypotheses, step 3) | drop the parenthetical citation, or cite `A3:R`(a)–(d). Saving ≈ 0 (it is a pointer). *T1 scope (Cor 2(i)); hand to T1.* |
| C2 | `A1_thm1.tex:435` "(Lemma `lem:B-red`)" in step 2 of Cor 2(i) | same | same | same |
| C3 | `A5_cor3.tex:20–21` input list "Lemmas … `lem:B-pop` and `lem:B-red`" | list only | — | replace by `A3:M0`, `A3:R` |
| C4 | `A5_cor3.tex:32` "by Lemma `lem:B-pop`(a),(b) the minimiser is unique and $\E u=0$, $\E(x_ju)=0$, $\E u^2=\sigma_{\mathcal C}^2$" | `lem:B-pop`(a),(b) | `A3:M0`(a),(b), identical statements (checked line by line, §2.1); COR3.md:255 itself cites "[PM] Lemma M0(a),(b)", i.e. the A3 version | `\ref{A3:M0}`(a),(b) |
| C5 | `A5_cor3.tex:607` "the Gaussian linear model holds for the candidates (Lemma `lem:B-red`(a))" | `lem:B-red`(a) | `A3:R`(a), identical; COR3.md:719 cites "[PM] Lemma R-M1(a)" = A3:R(a) | `\ref{A3:R}`(a) |
| C6 | `THM2.md:100–104` note 4 (signed text) "Proof: the paper's Lemma `lem:B-aux-below`"; also `THM2.md:810`, §6.5 L877, §7 P2-5 L912–915 | `lem:B-aux-below`, conclusion $\Pi(S_0\mid D_n)\to0$ in probability | **Yes** in the paper: `prop:B-Cbeta` (App. B) → `A5:SH`, which implies it. Note 4's text is restated in the paper at B2 remark 5 on Thm 2 (`B2_result_remarks.tex:52–54`) and `prop:B-Cbeta`; it is **not** in `A2_thm2.tex` and **not** in Section 4 (grep) | pointer change in THM2.md: "Proof: Proposition SH (`A5:SH`), stated as `prop:B-Cbeta`". Owner/HQ sign-off of a pointer edit in a signed file (§4.3) |
| C7 | `COR3.md:880–881` | mentions `lem:B-aux-below` only to say SH does not use it | — | none needed |
| — | `sections/*.tex` | **no** reference, labelled or prose, to the branch | — | — |
| — | `A3_thm3.tex`, `A4_cor2g_part*.tex`, `A6_thm4.tex`, `A7_thm5.tex`, `A2_thm2.tex` | **no** reference to any branch label (A3 cites only `lem:B-post` from §A.1, not in the branch) | — | — |
| — | `B_assumptions.tex`, `B2_result_remarks.tex` | **no** branch label; prose on the LIL (B:298, B2:74) and the √2 example (B2:52, B2:224) is about Thm 3 / Cor 3 and points to `A5:SH`, A3 | — | — |
| — | `Lean/SmcBvs/` (Thm 1 = ThmD, Thm 2 = ThmS) | grep for candidate/misspec/iterated: only `ThmS/FD/Under.lean` matches "candidate" in an unrelated sense (UNVERIFIED beyond grep) | — | — |
| — | `THM3.md`, `COR2G.md` | no branch label (THM3.md has its own Lemma M0, R-M1, etc.) | — | — |

**Answer to Q2.** No main-text statement, no main-theorem proof and nothing in Appendix B logically depends on
`thm:th-mis`, `cor:th-many` or the lemmas of `A0h_proof_M.tex`. The only dependencies are five citations (C1–C5) whose
content already exists, proved, in the citing section or in `A3_thm3.tex`, plus one pointer in the signed `THM2.md` (C6).

## 3. Dependency graph inside the branch, and classification

Arrows read "is used by". Clause-level, from the `\ref`s in `A0h_proof_M.tex` (counted by grep) and by reading.

```
setting h2 (eq:B-M11, M12, M13, domain) ──> (ii), (i), (iii), F1, F2
lem:B-pop(a) ──> F2(a),(b),(c) ; (ii) [1-rho^2_C>0]
lem:B-pop(b) ──> lem:B-lil [E W_j = 0] ; rem:B-lil-raw
lem:B-pop(c) ──> (i) Step 2, Step 3 ; (iii) Step 2
lem:B-pop(d) ──> (ii) [gap_S > 0]
lem:B-pop(e) ──> only the remark after thm:th-mis (A0a:200-201, definition of f0); no proof step
lem:B-F1(i)-(iii) ──> F2(b) ; (ii) ; (iii) Step 2          [uses lem:B-score(b),(f)]
lem:B-F2(a),(b),(c) + rem:B-F2-event ──> (ii) ; (i) Steps 2-4 ; (iii) Steps 1-2
lem:B-lil ──> (iii) Step 1 only (eq:B-M71: exclusion of strict supersets of S0^C; needs A8(b))
(ii) ──> (i) [first term of eq:B-M61] ; (iii) Step 3
(i) uses lem:B-hell(a), lem:B-score(h) ;  (iii) uses lem:B-post(b)
rem:B-F2-all, rem:B-M-moment, rem:B-lil-raw ──> nothing (no \ref anywhere)
lem:B-red(a)-(d) ──> proof of cor:th-many (h13) ; [outside: A1 C1-C2, A5 C5]
lem:B-red(e) ──> A0a:240 remark only
thm:th-dist, thm:th-select ──> proof of cor:th-many (h13)
lem:B-aux-below ──> A0a:245, A0e:235, A0_prelim:33 (all commentary) ; [outside: THM2.md note 4 pointer]
```

So `lem:B-lil` (29 lines) is used only for `thm:th-mis`(iii), Step 1. The 255-line figure of the auto graph is the
segment L231–485, which runs to the next label and so swallows the three unlabelled proofs.

| item | n | Thm 1 | Thm 2 | later only | class | verdict |
|---|---|---|---|---|---|---|
| a1 setting + `eq:th-pseudo` | 27 | — | — | — (main text `eq:pseudo`, `sec:set-cand`) | SAME-PROOF: duplicate | OFF-PATH, cut |
| a2 `thm:th-mis` | 16 | — | — | — (= Thm 3) | SAME-PROOF: duplicate | OFF-PATH, cut |
| a3 A9′, A10 restated | 8 | — | — | — (Section 3) | SAME-PROOF: duplicate | OFF-PATH, cut |
| a4 `cor:th-many` | 22 | — | — | — (weaker than Cor 2) | SAME-PROOF: duplicate | OFF-PATH, cut |
| a5 inheritance + √2 remark | 11 | — | (note 4 text, also in B2/`prop:B-Cbeta`) | — | SAME-PROOF: duplicate/tangent | OFF-PATH, cut |
| h1 intro | 20 | — | — | — | tangent | OFF-PATH, cut |
| h2 setting under A8 | 81 | — | — | — (A3:sec-conv) | duplicate | OFF-PATH, cut |
| h3 `lem:B-pop` | 47 | — | — | cited by A5 (C3, C4) → `A3:M0` | duplicate | OFF-PATH after redirect |
| h4 `lem:B-F1` | 29 | — | — | — (A3:F1) | duplicate | OFF-PATH, cut |
| h5 `lem:B-F2` + rem | 53 | — | — | — (A3:F2) | duplicate | OFF-PATH, cut |
| h6 `lem:B-lil` + rem | 30 | — | — | — (A3:L) | duplicate | OFF-PATH, cut |
| h7 proof (ii) | 39 | — | — | — (A3:sec-ii) | duplicate | OFF-PATH, cut |
| h8 proof (i) | 100 | — | — | — (A3:sec-i) | duplicate | OFF-PATH, cut |
| h9 `rem:B-F2-all` | 12 | — | — | — | tangent (uncited) | OFF-PATH, cut |
| h10 proof (iii) | 67 | — | — | — (A3:sec-iii) | duplicate | OFF-PATH, cut |
| h11 `rem:B-M-moment` | 7 | — | — | — (A3 L509; A3:N) | tangent | OFF-PATH, cut |
| h12 `lem:B-red` | 52 | (Cor 2(i), pointer only; content written out in A1) | — | cited by A5 (C3, C5) → `A3:R` | duplicate | OFF-PATH after redirect |
| h13 proof of `cor:th-many` | 24 | — | — | — (A1:sec:cor, A3:sec-cor2ii) | duplicate | OFF-PATH, cut |
| h14 `lem:B-aux-below` | 82 | — | note 4 pointer only (remark outside Thm 2) | — (`A5:SH`) | duplicate (SH stronger) | OFF-PATH after THM2.md pointer change |
| s1–s9 satellites | ≈22 | — | — | — | tangent | cut / re-point |

On the Thm 2 question specifically: note 4 is stated in the paper at `B2_result_remarks.tex:52–54` (remark 5 on Thm 2,
"This example is outside the theorem") and as `prop:B-Cbeta` (`B_assumptions.tex:241–255`), whose proof line is
"see Proposition A5:SH". It is stated in the branch itself at A0a:242–245. It is **not** stated in Section 4 or in
`A2_thm2.tex`. No step of Thm 2's proof uses it (THM2.md §5 table row, L810, confirms).

## 4. Totals, redirects, conclusion

### 4.1 Totals

| class | tex lines | PDF pp (est.) |
|---|---|---|
| ON-PATH for Thm 1 (incl. Cor 2(i)) | 0 (two pointers C1–C2 to content already written in A1) | 0 |
| ON-PATH for Thm 2 (incl. Cor 1) | 0 (note 4 = remark outside the theorem; proved by `A5:SH`) | 0 |
| ON-PATH ONLY FOR LATER THEOREMS | 0 needed (A5 cites `lem:B-pop`(a),(b), `lem:B-red`(a): exact copies `A3:M0`, `A3:R` exist) | 0 |
| OFF-PATH | 84 (A0a) + 643 (A0h) + ≈ 22 (satellites) = **≈ 749** | 1.3 + 10.4 + 0.4 = **≈ 12.1** |

For scale: §A.1 is pp 47–102 (≈ 56 pp); the branch is ≈ 22% of it.

### 4.2 Redirect list (every later-theorem or other use)

| # | location | old | new | class |
|---|---|---|---|---|
| R1 | `A1_thm1.tex:150` | "(I-7) The candidate problem (Lemma `lem:B-red`)" | drop the item or "(written out in §A1:sec:cor, step 2)" | SAME-PROOF (T1 scope; hand to T1) |
| R2 | `A1_thm1.tex:435` | "(Lemma `lem:B-red`)" | delete the parenthetical (a)–(d) follow in place) | SAME-PROOF (T1 scope) |
| R3 | `A5_cor3.tex:20–21` | "`lem:B-pop` and `lem:B-red`" | "`A3:M0` and `A3:R`" | SAME-PROOF (LATER) |
| R4 | `A5_cor3.tex:32` | `lem:B-pop`(a),(b) | `A3:M0`(a),(b) | SAME-PROOF (LATER) |
| R5 | `A5_cor3.tex:607` | `lem:B-red`(a) | `A3:R`(a) | SAME-PROOF (LATER) |
| R6 | `A0e_design.tex:235` | `lem:B-aux-below` | `prop:B-Cbeta` | SAME-PROOF |
| R7 | `Theory_work/Dept/t2/THM2.md:102–103`, 810, 877, 912–915 | "the paper's Lemma `lem:B-aux-below`" | "Proposition SH (`A5:SH`), stated as `prop:B-Cbeta`" | pointer edit in a signed file (§4.3) |
| R8 | bibliography | `Kolmogorov1933` | delete entry (orphaned) | SAME-PROOF |

### 4.3 Conclusion

- **Delete with no loss (SAME-PROOF, remove duplicated steps / cut tangents):** all of `A0h_proof_M.tex` (643 lines,
  §A.1.11, pp 75–85), §A.1.4 of `A0a_setting.tex` (L162–245, 84 lines), and the satellites s1–s9 (≈ 22 lines), after
  redirects R1–R8. Saving ≈ 749 tex lines ≈ 12.1 pp. Every statement it proves is proved again, equally or more strongly,
  in §A.2 (`A1_thm1.tex`), §A.4 (`A3_thm3.tex`) or §A.6 (`A5_cor3.tex`); none of its statements is cited by Section 4 or
  Appendix B. Nothing of Thm 1, Thm 2, Cor 1 or Cor 2(i) changes. Lemma numbering after A.27 shifts by 10 (A.28–A.37
  disappear) and Propositions A.4, A.5 disappear; any hard-coded "Lemma A.3x" in prose would need a check (none found by
  grep of the `.tex`; PDF numbers are generated).
- **What must stay:** nothing of the branch. (If the owner prefers to keep a pointer, one sentence in the §A.1 roadmap —
  "the misspecified-model results are Theorem 3 and Corollary 2, proved in §A.4" — replaces it; 1–2 lines.)
- **Loss to record (no decision needed, but say it):** `lem:B-aux-below`'s rate $\P^*\{\Pi(S_0\mid D_n)\le n^{-\kappa}\}\to1$,
  $\kappa<\tfrac12-C_\beta^2/4$, is claimed nowhere else; `A5:SH`'s proof gives $\log\{\pi(S)/\pi(\emptyset)\}\le
  -\tfrac12(k'-C_\beta^2/2)\log n+o_P(\log n)$, which implies it, but SH does not state it.
- **Needs owner/HQ sign-off:** (1) R7, the proof pointer of note 4 in the signed `THM2.md` (text of the remark unchanged;
  the cited lemma moves from `lem:B-aux-below` to `A5:SH`, which is stronger). (2) That a remark on Thm 2 (B2 remark 5,
  `prop:B-Cbeta`) is proved inside the Cor 3 appendix (`A5:SH`) — already the case today, so not a new decision, but it
  becomes the only proof once the branch goes. (3) T1 must agree to R1–R2 (its scope).

## 5. Exact-citation opportunities inside the branch

Moot if the branch is deleted (recommended). Listed for completeness; for the A3 copies see LATER.

| item | what is re-proved | exact citation | hypotheses vs ours | class |
|---|---|---|---|---|
| `lem:B-lil` proof (A0h:241–252) | LIL coordinate-wise | Hartman & Wintner (1941), Amer. J. Math. 63, 169–176, main theorem (NUMBER TO VERIFY); A3 already uses the exact statement of Einmahl & Li (2005) §1 (1.1)–(1.2), p. 1601 | i.i.d. real, mean 0 (`lem:B-pop`(b)), finite variance (A8(b); $j=0$: $\E u^2=\sigma^2_{\mathcal C}$); degenerate variance handled in the proof | already a citation; no saving |
| `lem:B-F2` (A0h:203–208) | SLLN for finitely many integrable products | branch cites `Kolmogorov1933` (A0d:8) with **no theorem number** — not exact; Etemadi (1981) Thm 1, p. 119 is exact and is what A3 uses | integrability from A8(a) + Cauchy–Schwarz | if kept: CITATION-EXACT fix (0 lines) |
| `lem:B-pop` (a)–(e) | $L^2$ projection, normal equations | a textbook projection theorem would cover (a),(b) only (NUMBER TO VERIFY); (c)–(e) are specific | — | not recommended (≤ 8 lines) |
| `lem:B-aux-below` | the √2 example | internal: `A5:SH` (stronger) | identical example | SAME-PROOF (duplicate) |

## LATER (outside T2 scope; one line each, not developed)

- `A5_cor3.tex:20–21, 32, 607`: redirect `lem:B-pop`→`A3:M0`, `lem:B-red`→`A3:R` (needed if §A.1.11 is cut); 0 lines saved, enables the 12.1-pp cut.
- `A1_thm1.tex:150, 435` (T1 scope): drop `lem:B-red` pointers; content already in A1:sec:cor step 2; ≈ 1 line.
- `A3_thm3.tex:205–245` (A3:F1(o)) restates the closed-form posterior already in `lem:B-score`(a); ≈ 5 lines (SAME-PROOF, duplicate) — UNVERIFIED in detail.
- `A3_thm3.tex:331–353` (A3:H) re-proves the Gaussian Hellinger bound that `lem:B-hell`(a) states; ≈ 20 lines if cited (SAME-PROOF, duplicate) — UNVERIFIED that the two statements match exactly.
- `A3_thm3.tex:669–686` (§A3:sec-T2) restates Thm 2 verbatim (≈ 18 lines); a reference to Section 4 would do (SAME-PROOF, tighten writing).
- `A3_thm3.tex:893–901` and `B_assumptions.tex:241–255` and `B2_result_remarks.tex:52–54, 224–229` state the √2 example three times; ≈ 10 lines (SAME-PROOF, duplicate).
- `A3:R`(o) (A3:574–577) and `A1_thm1.tex:430–434` both prove uniqueness of $(\alpha_{\mathcal C},\beta^{\mathcal C})$; ≈ 5 lines.

## UNVERIFIED

- Lean: dependence of `Lean/SmcBvs/` on the branch checked by grep only (no hit in the relevant sense).
- Page estimates are from `pdftotext` line positions (±0.1 pp per item).
- The two LATER items marked UNVERIFIED above.
- `A5:SH` proof (`A5_cor3.tex:717–792`) was read in full, including the conclusion
  $\Pi(1\in S\mid D_n)\le\pi(\{1\})/\pi(\emptyset)+\pi(\{1,2\})/\pi(\emptyset)\to0$; it was not re-derived independently.
