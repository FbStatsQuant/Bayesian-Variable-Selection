# U: baseline length ledger and usage map (Team T1, CP-A, agent U)

Branch `dept/theory-t1-short`, read-only. Sources: `Manuscript/jrssb_draft/appendix/*.tex`, `main.pdf`, `Theory_work/Dept/*`, `Lean/SmcBvs/`. Scripts live outside the repo (scratchpad); every number below is script output. Machine-readable tables (all 132 paper units, every label, every Lean declaration, the closure edges, the dropped edges, all working-proof hits): `U_usage.tsv` (blocks `#TABLE name` / `#COLS`).

**Method and what is exact.**
- *Lines*: `wc -l` of the files (exact). A **unit** is a statement environment plus its proof (also when the proof sits in another file, matched by `\begin{proof}[Proof of ...\ref{..}]`), or a `\subsubsection`/`\paragraph` with its prose. Units partition every line of the ten files (checked: per-file sum of unit lines = file lines).
- *Pages*: `main.pdf` (243 pp, built 2026-12-07 in the same commit d5167480 as the tex; PDF page = printed page). `pdftotext` per page; each unit start was located by its printed title (numbered statement or heading), 110 of 132 anchors found, the rest (short preambles/paragraph intros) interpolated by line count. Fractions are line-rank within the page, so **page counts are approximate to about 0.1 pp**; the first/last page of a unit is reliable.
- *References*: `\ref/\eqref/\cref/\Cref/\autoref` (no macro wraps `\ref` in this project). A reference to an equation/table label is attributed to the unit that contains the label. Comments are stripped. **Textual mentions without `\ref` are invisible to the scripts** (e.g. "Lemma A.8" typed by hand; none seen in the closure).
- *Closure*: the raw `\ref` graph over-approximates, because many references are forward mentions ("this lemma is used in the proof of Proposition X", remarks that name the propositions). I removed three kinds of edge (list in the TSV block `dropped_edges_heuristic`; 208 section-label refs, 40 from remarks to theorem-like units, 20 from lemma-like units outside A0a to the five A0a Propositions A.1-A.5) and then checked the 40 edges leaving the A1 roots, and the edges leaving every closure unit, by reading the citing line. The kept closure is therefore a judged one, not a pure regex output. The unjudged version (all `\ref` edges) has 51-26=25 more A0 units.
- *Unit granularity*: a unit is counted whole even if Theorem 1 cites only part (a) of it. The closure line counts are upper bounds at unit level; the TSV block `closure_edges_kept` lists the cited parts (regex, approximate).

## 0. Findings that change the picture (read first)
1. **Theorem 2 (`A2_thm2.tex`) contains no `\ref` into §A.1 or §A.2 at all** (its only outside labels are `thm:select`, `cor:fixed`, `sec:res-select`); it is self-contained. So by `\ref` nothing in §A.1 is "SHARED with Thm 2". Sharing, if any, is by duplicated content (R1 audit), not by citation. The charter sentence "both rely on the shared §A.1" is not borne out at the label level.
2. **Theorem 1 uses 24 of the labelled units of §A.1** (1384 lines, 23.2 pp), plus 42 lines of "setting" paragraphs and 223 lines of notation/setting background: about **1649 lines / 28 pp of the 3393 lines / 56 pp** of §A.1 (see §2). The Propositions A.1 (`thm:th-dist`, with its proof `prop:B-D-explicit`), A.3, A.4, A.5 and all of `A0h_proof_M.tex` except `lem:B-red` are **not** used by Theorem 1, and no later `\ref` uses them either (§3.2).
3. A1 contains a leftover `[TODO: check that the forms (b)-(e) above agree with ... Lemmas A.45, A.46, A.9 as ported in Appendix A.0 ...]` (A1_thm1.tex l.121, printed on p.105). Stale numbering; not a mathematical gap, but it must go.

## 1. Paper length ledger

### 1.1 Per file (exact lines; pages from the PDF)

| file | lines | pp (start-end) | pages | lines/page |
|---|---|---|---|---|
| A0a_setting.tex | 245 | 47.31-51.06 | 3.75 | 65.3 |
| A0b_notation.tex | 177 | 51.06-52.55 | 1.49 | 119.0 |
| A0c_tools.tex | 315 | 52.55-59.74 | 7.19 | 43.8 |
| A0d_cited.tex | 209 | 59.74-63.23 | 3.48 | 60.0 |
| A0e_design.tex | 288 | 63.23-68.17 | 4.94 | 58.3 |
| A0f_proof_D.tex | 216 | 68.17-71.74 | 3.57 | 60.6 |
| A0g_proof_S.tex | 191 | 71.74-75.03 | 3.29 | 58.1 |
| A0h_proof_M.tex | 643 | 75.03-85.38 | 10.36 | 62.1 |
| A0i_cited_proofs.tex | 1109 | 85.38-102.98 | 17.60 | 63.0 |
| A1_thm1.tex | 680 | 102.98-114.97 | 11.99 | 56.7 |
| **A0a-A0i (§A.1 sources)** | **3393** | 47.31-102.98 | 55.67 | 61.0 |
| A0_preliminaries.tex + A_proofs.tex (intro, `\input` lines) | 45+11 | 47.0-47.3 | 0.3 | - |

So A1_thm1.tex = **680 lines = 12.0 pp** (57 lines/page; pp 103-114.97) and the §A.1 sources = **3393 lines = 55.7 pp** (pp 47-102.98) agree with the brief (≈12 pp and ≈56 pp). A0 pages are less dense (61 lines/page on average; A0c 44/page, A0i 63/page).

### 1.2 §A.2 = A1_thm1.tex, per unit (line ranges are in the file; "core" = lines 1-456, "commentary" = 457-680)

| unit | label / title | lines | n-b lines | pages | pp |
|---|---|---|---|---|---|
| U100 subse | Proof of Theorem~\ref{thm:dist} and Corollary~ | 14 (7-20) | 12 | 103 | 0.22 |
| U101 subsu | Conventions and notation | 26 (21-46) | 24 | 103 | 0.44 |
| U102 subsu | Results used | 4 (47-50) | 2 | 103 | 0.05 |
| U103 parag | (I-1) Scale reduction (Lemma~\ref{lem:B-scale} | 11 (51-61) | 10 | 103-104 | 0.22 |
| U104 parag | (I-2) Window and range (Lemma~\ref{lem:B-windo | 6 (62-67) | 5 | 104 | 0.10 |
| U105 parag | (I-3) Design event (Proposition~\ref{prop:B-co | 22 (68-89) | 21 | 104 | 0.38 |
| U106 parag | (I-4) The fixed-design core and the transfer ( | 38 (90-127) | 37 | 104-105 | 0.65 |
| U107 parag | (I-5) Exceptional sets (Lemma~\ref{lem:B-D-exc | 17 (128-144) | 16 | 105 | 0.27 |
| U108 parag | (I-6) Design event on the window. | 5 (145-149) | 4 | 105 | 0.09 |
| U109 parag | (I-7) The candidate problem (Lemma~\ref{lem:B- | 2 (150-151) | 1 | 105 | 0.02 |
| U110 subsu | Constants and what they depend on | 23 (152-174) | 21 | 105-106 | 0.48 |
| U111 lemma | A1:lem:dep | 23 (175-197) | 20 | 106 | 0.38 |
| U112 subsu | The retained and the population support | 2 (198-199) | 1 | 106 | 0.03 |
| U113 lemma | A1:lem:support | 22 (200-221) | 20 | 106 | 0.31 |
| U114 subsu | The joint bound on the good event | 2 (222-223) | 1 | 106 | 0.03 |
| U115 lemma | A1:lem:joint | 34 (224-257) | 32 | 106-107 | 0.57 |
| U116 subsu | Proof of Theorem~\ref{thm:dist} | 98 (258-355) | 88 | 107-108 | 1.57 |
| U117 parag | Uniformity (a remark; not claimed in the state | 3 (356-358) | 2 | 108-109 | 0.12 |
| U118 parag | Where each assumption is used. | 19 (359-377) | 18 | 109 | 0.52 |
| U119 subsu | Complements to Theorem~\ref{thm:dist} | 2 (378-379) | 1 | 109 | 0.02 |
| U120 parag | The two parts separately. | 5 (380-384) | 4 | 109 | 0.09 |
| U121 parag | Uniqueness of the sparse representation. | 2 (385-386) | 1 | 109 | 0.02 |
| U122 lemma | A1:lem:uniq | 25 (387-411) | 23 | 109-110 | 0.44 |
| U123 parag | The almost-sure form. | 13 (412-424) | 12 | 110 | 0.26 |
| U124 subsu | Proof of Corollary~\ref{cor:many}(i) | 32 (425-456) | 29 | 110-111 | 0.65 |
| U125 subsu | The constants, and a slack of order $M$ that c | 4 (457-460) | 2 | 111 | 0.07 |
| U126 parag | The values of the constants. | 7 (461-467) | 6 | 111 | 0.11 |
| U127 lemma | A1:lem:super | 28 (468-495) | 27 | 111 | 0.47 |
| U128 propo | A1:prop:S | 52 (496-547) | 47 | 111-112 | 1.02 |
| U129 subsu | Assumption A5 cannot be dropped | 2 (548-549) | 1 | 112 | 0.02 |
| U130 propo | A1:prop:C | 115 (550-664) | 108 | 112-114 | 2.26 |
| U131 parag | Reading, and what is not claimed. | 16 (665-680) | 16 | 114 | 0.01 |

Core (statement-relevant: conventions, inputs I-1..I-7, constants, Lemmas dep/support/joint, proof of Thm 1, notes, uniqueness, a.s. form, Cor 2(i)): **456 lines, 8.03 pp**. Commentary (Prop S, Prop C, "constants", reading): **224 lines, 3.96 pp**. Within the core: inputs I-1..I-7 = 105 lines (1.79 pp), constants+Lemma dep = 46, support lemma = 24, joint lemma = 36, proof of Thm 1 (incl. uniformity remark and assumptions table) = 120 (2.21 pp), complements (notes 3, 5, 8) = 47, proof of Cor 2(i) = 32 (0.65 pp).

### 1.3 §A.1 per section (`\subsubsection` ranges; unit-level detail in TSV `paper_units`, section-level in `paper_sections`)

| file:range | section | lines | pp |
|---|---|---|---|
| A0a:7-72 | Setting and the auxiliary propositions | 66 | 1.16 |
| A0a:73-88 | Density consistency and selection: auxiliary propositions | 16 | 0.20 |
| A0a:89-161 | Selection of the true model: auxiliary propositions | 73 | 1.11 |
| A0a:162-245 | Misspecified models: auxiliary propositions | 84 | 1.28 |
| A0b:3-177 | Notation and conventions | 175 | 1.45 |
| A0c:3-315 | Deterministic tools | 313 | 6.92 |
| A0d:3-209 | Results used in the proofs of Propositions~thm:th-dist and~t | 207 | 3.45 |
| A0e:3-288 | Random design | 286 | 4.93 |
| A0f:3-216 | Proof of Proposition~thm:th-dist | 214 | 3.54 |
| A0g:3-191 | Proof of Proposition~thm:th-select and Proposition~cor:th-fi | 189 | 3.25 |
| A0h:3-643 | Proof of Proposition~thm:th-mis and Proposition~cor:th-many | 641 | 10.33 |
| A0i:3-1109 | Proofs of the results of Section~sec:B-cited | 1107 | 17.57 |

Largest single A0 units: `lem:B-aux-core` 242 lines (3.6 pp, Lemma X of the working proofs), `prop:B-conc` 224 (3.7 pp, statement A0d + proof A0i), `lem:B-aux-fd` 206 (3.3 pp), `thm:th-mis` 226 (3.8 pp), `thm:th-select` 142, `lem:B-floor` 112, `prop:B-contract` 112 (1.7 pp).

### 1.4 `Theory_work/Dept/t1/THM1.md` (995 lines) by part

| part | lines | | part | lines |
|---|---|---|---|---|
| A. The signed statement (verbatim: `phase1 (l.29-142) | 114 | | F. Checks (l.763-852) | 90 |
| B. Assumptions (ledger rows, verbatim: `Th (l.143-170) | 28 | | G. Open points (l.853-879) | 27 |
| C. Proof (l.171-527) | 357 | | H. Citations used (l.880-909) | 30 |
| D. The commentary of phase 1, proved (not  (l.528-735) | 208 | | I. Delta for the Lean Department (l.910-995) | 86 |
| E. Lemma status (l.736-762) | 27 | |  |  |

Part C (the proof), by subsection: C.0 Conventions 22; C.1 The 80; C.2 Constants, 29; C.3 Lemma 17; C.3a Lemma 28; C.4 Proof 85; C.5 Note 7; C.6 Note 24; C.7 Proof 35; C.8 Note 11; C.9 Where 17. Part D (commentary, Props S and C): D.1 7; D.2 77; D.3 119. Full heading ledger: TSV `thm1md_sections`.

## 2. Dependency closure of Theorem 1 + Corollary 2(i) in the paper

Roots: the 26 core units of A1 (lines 1-456, which include Corollary 2(i)). Commentary units (Prop S, Prop C) were closed separately: they add **no** A0 unit beyond the core closure, so the closure below also covers them.

| item | units | lines | n-b lines | pp |
|---|---|---|---|---|
| §A.2 core (A1 lines 1-456) | 26 | 456 | 407 | 8.03 |
| §A.1 units in the closure (explicit `\ref` closure, judged) | 24 | 1384 | 1293 | 23.22 |
| + "Setting of the next lemma" paragraphs of closure lemmas (implicit) | 3 | 42 | 39 | 0.85 |
| + notation/setting background (A0b all; A0a setting paragraphs) not otherwise in closure | 10 | 223 | 202 | 2.19 |
| **§A.1 part Theorem 1 uses (upper bound)** | 37 | **1649** | 1534 | **26.3** |
| **Theorem 1 + Cor 2(i), paper total (core + used §A.1)** | | **2105** | | **34.3** |
| (for reference: A1 commentary, Props S and C) | 7 | 224 | | 3.96 |

The implicit rows are my judgement (notation and setting are needed by any proof); the explicit closure row is the hard number. Without implicit rows the total is 456 + 1384 = 1840 lines.

### 2.1 Units in the closure (line counts are whole units; "used by" = other results reaching the unit through `\ref` chains, A1c = Thm 1 commentary)

| unit | label | lines | pp | where | used by |
|---|---|---|---|---|---|
| U002 | The posterior. | 26 | 0.45 | A0a:33-58 (pp 47-48) | A1core,A4,A5 |
| U010 | rem:th-thresholds | 23 | 0.32 | A0a:129-151 (pp 49) | A1core,A4 |
| U012 | Misspecified models: auxiliary propositions | 28 | 0.43 | A0a:162-189 (pp 49-50) | A1core,A5 |
| U025 | lem:B-score | 80 | 2.71 | A0c:48-127 (pp 53-56) | A1comm,A1core,A4,A5 |
| U027 | lem:B-scale | 72 | 1.04 | A0c:141-212 (pp 57-58) | A1core,A4,A5 |
| U028 | lem:B-hell | 79 | 1.24 | A0c:213-291 (pp 58-59) | A1core,A4,A5 |
| U029 | lem:B-window | 24 | 0.38 | A0c:292-315 (pp 59) | A1core,A4 |
| U033 | def:B-msharp | 15 | 0.26 | A0d:26-40 (pp 60) | A1core,A4 |
| U035 | def:B-fd | 27 | 0.52 | A0d:48-74 (pp 60-61) | A1core,A4 |
| U037 | prop:B-conc | 224 | 3.67 | A0d:97-122;A0i:203-400 (pp 61-91) | A1core,A4,A5 |
| U039 | prop:B-contract | 112 | 1.73 | A0d:130-159;A0i:732-813 (pp 62-98) | A1core |
| U046 | lem:B-des | 72 | 1.29 | A0e:18-89 (pp 63-64) | A1core,A4,A5 |
| U059 | lem:B-D-exc | 50 | 0.75 | A0f:81-130 (pp 69-70) | A1core |
| U078 | lem:B-red | 53 | 0.81 | A0h:486-537;A0h:561-561 (pp 82-84) | A1core,A5 |
| U084 | lem:B-aux-subg | 31 | 0.52 | A0i:18-48 (pp 85-86) | A1core,A4,A5 |
| U085 | lem:B-aux-det | 38 | 0.47 | A0i:49-86 (pp 86) | A1comm,A1core,A4 |
| U086 | lem:B-aux-chi | 16 | 0.27 | A0i:87-102 (pp 86) | A1core,A4 |
| U087 | lem:B-aux-prior | 19 | 0.30 | A0i:103-121 (pp 86-87) | A1comm,A1core,A4 |
| U088 | lem:B-aux-tail | 19 | 0.31 | A0i:122-140 (pp 87) | A1core,A4 |
| U089 | lem:B-aux-ridge | 21 | 0.23 | A0i:141-161 (pp 87) | A1core,A4 |
| U090 | lem:B-aux-mix | 30 | 0.49 | A0i:162-189;A0i:202-202;A0i:401-401 (pp 87-91) | A1core,A4 |
| U092 | Constants. | 34 | 0.68 | A0i:408-441 (pp 91-92) | A1core,A4 |
| U093 | lem:B-aux-core | 242 | 3.56 | A0i:442-683 (pp 92-96) | A1core,A4 |
| U094 | lem:B-aux-transfer | 49 | 0.78 | A0i:684-731;A0i:814-814 (pp 96-98) | A1core |

Large chains inside the closure: `prop:B-contract` (A0d 130-159 + proof A0i 732-813) cites `lem:B-aux-core` (Lemma X; 242 lines) and `lem:B-aux-transfer` (Lemma T; 49 lines); `lem:B-aux-core` cites the seven small auxiliary lemmas (`aux-subg/det/chi/prior/tail/ridge/mix`, 174 lines) and the constants paragraph; `prop:B-conc` (224) and `lem:B-des` (72) form the design event; `lem:B-D-exc` (50) is the exceptional-set lemma that Thm 1 uses in place of Prop A.1. `lem:B-red` (53) is cited only by Cor 2(i).

### 2.2 Labelled §A.1 units NOT in the closure of Theorem 1 / Cor 2(i)

| class (see 3.1) | units | lines | names (lines) |
|---|---|---|---|
| later-only | 9 | 634 | th-select (142); B-post (28); B-cutoff (19); B-fd (28); B-floor (112); B-csel (38); B-unif (14); B-pop (47); B-aux-fd (206) |
| ROADMAP-ONLY | 0 | 0 |  |
| DEAD-CHAIN | 13 | 659 | th-dist (14); th-fixed (20); th-mis (226); th-many (56); B-fd-exp (18); B-lb (28); B-D-explicit (76); B-S-exp (39); B-F1 (29); B-F2 (47); B-F2-event (6); B-lil (23); B-aux-below (77) |
| UNREF | 6 | 52 | th-floor (7); B-floor-scope (8); B-D-as (8); B-lil-raw (9); B-F2-all (13); B-M-moment (7) |

Unlabelled prose units (section intros, "Setting..." paragraphs, constants paragraphs) outside the closure, context and background: 27 units, 385 lines (TSV `paper_units`). Not in the closure of Thm 1 in total, labelled and unlabelled: 1744 lines of §A.1.

## 3. Usage map (charter rule 2)

Consumer groups: A1core/A1c (Thm 1 core/commentary), A2 (Thm 2), A3 (Thm 3), A4 (Cor 2G, both parts), A5 (Cor 3), A6 (Thm 4), A7 (Thm 5), Bass (B_assumptions), B2 (B2_result_remarks), main (main.tex, sections/*). `A0intro` (the roadmap sentences in A0_preliminaries.tex, A_proofs.tex) is ignored in the classes. "Used by" is transitive (a lemma cited only by a lemma that Cor 3 cites is "used by A5").

### 3.1 Classes of the labelled units in A0 and A1 (lines)

| class | meaning | units | lines |
|---|---|---|---|
| T1-only | reached from Thm 1/Cor 2(i) only | 8 | 430 |
| T1+later | Thm 1 closure and also used by A4/A5/A3 (shared with later results) | 18 | 1085 |
| SHARED-T2 | reached from Thm 1 and Thm 2 | 0 | 0 |
| T1-commentary-only | only by Prop S / Prop C | 1 | 28 |
| later-only | not Thm 1, used by A3/A4/A5 | 9 | 634 |
| ROADMAP-ONLY | cited only in the roadmap sentence | 0 | 0 |
| DEAD-CHAIN | cited only by units that nothing uses | 13 | 659 |
| UNREF | no `\ref` to any of its labels | 7 | 104 |

Count of "unreferenced units" asked in the summary: UNREF + ROADMAP-ONLY + DEAD-CHAIN = 20 units, 763 lines (UNREF alone 7 units). All of them are statement-level units (lemma, proposition, remark); of these, the ones **inside A0** are listed below.

### 3.2 Unit table, A0 labelled units (closure units are marked CL)

| unit | label | lines | pp | cl | class | used by (transitive) | direct refs |
|---|---|---|---|---|---|---|---|
| U006 | thm:th-dist | 14 | 0.18 |  | DEAD-CHAIN | - | A019 |
| U008 | rem:th-floor | 7 | 0.16 |  | UNREF | - | - |
| U009 | thm:th-select | 142 | 2.46 |  | later-only | A4 | A020 |
| U010 | rem:th-thresholds | 23 | 0.32 | CL | T1+later | A1core,A4 | A012 |
| U011 | cor:th-fixed | 20 | 0.34 |  | DEAD-CHAIN | - | A02 |
| U013 | thm:th-mis | 226 | 3.83 |  | DEAD-CHAIN | - | A06 |
| U014 | cor:th-many | 56 | 0.90 |  | DEAD-CHAIN | - | A06 |
| U023 | lem:B-post | 28 | 0.90 |  | later-only | A3,A4 | A06 A31 A45 |
| U025 | lem:B-score | 80 | 2.71 | CL | T1+later | A1comm,A1core,A4,A5 | A040 A1comm7 A46 A52 |
| U027 | lem:B-scale | 72 | 1.04 | CL | T1+later | A1core,A4,A5 | A014 A1core4 A43 |
| U028 | lem:B-hell | 79 | 1.24 | CL | T1+later | A1core,A4,A5 | A08 A1core4 A43 A52 |
| U029 | lem:B-window | 24 | 0.38 | CL | T1+later | A1core,A4 | A08 A1core1 |
| U033 | def:B-msharp | 15 | 0.26 | CL | T1+later | A1core,A4 | A05 A1core1 |
| U034 | prop:B-cutoff | 19 | 0.30 |  | later-only | A4 | A05 |
| U035 | def:B-fd | 27 | 0.52 | CL | T1+later | A1core,A4 | A06 A1core3 |
| U037 | prop:B-conc | 224 | 3.67 | CL | T1+later | A1core,A4,A5 | A019 A1core1 |
| U039 | prop:B-contract | 112 | 1.73 | CL | T1-only | A1core | A033 A1core8 |
| U041 | prop:B-fd | 28 | 0.47 |  | later-only | A4 | A010 |
| U042 | prop:B-fd-exp | 18 | 0.25 |  | DEAD-CHAIN | - | A08 |
| U043 | prop:B-lb | 28 | 0.41 |  | DEAD-CHAIN | - | A02 |
| U046 | lem:B-des | 72 | 1.29 | CL | T1+later | A1core,A4,A5 | A012 A1core5 A43 A54 |
| U048 | lem:B-floor | 112 | 2.09 |  | later-only | A4 | A015 A42 |
| U049 | rem:B-floor-scope | 8 | 0.09 |  | UNREF | - | - |
| U050 | rem:B-csel | 38 | 0.67 |  | later-only | A4 | A01 |
| U052 | lem:B-unif | 14 | 0.16 |  | later-only | A4 | A06 |
| U059 | lem:B-D-exc | 50 | 0.75 | CL | T1-only | A1core | A05 A1core6 |
| U061 | prop:B-D-explicit | 76 | 1.27 |  | DEAD-CHAIN | - | A01 |
| U062 | rem:B-D-as | 8 | 0.14 |  | UNREF | - | - |
| U066 | prop:B-S-exp | 39 | 0.58 |  | DEAD-CHAIN | - | A01 |
| U070 | lem:B-pop | 47 | 0.70 |  | later-only | A5 | A011 A52 |
| U071 | lem:B-F1 | 29 | 0.37 |  | DEAD-CHAIN | - | A07 |
| U072 | lem:B-F2 | 47 | 0.71 |  | DEAD-CHAIN | - | A011 |
| U073 | rem:B-F2-event | 6 | 0.06 |  | DEAD-CHAIN | - | A01 |
| U074 | lem:B-lil | 23 | 0.42 |  | DEAD-CHAIN | - | A02 |
| U075 | rem:B-lil-raw | 9 | 0.16 |  | UNREF | - | - |
| U076 | rem:B-F2-all | 13 | 0.23 |  | UNREF | - | - |
| U077 | rem:B-M-moment | 7 | 0.12 |  | UNREF | - | - |
| U078 | lem:B-red | 53 | 0.81 | CL | T1+later | A1core,A5 | A03 A1core2 A52 |
| U080 | lem:B-aux-below | 77 | 1.23 |  | DEAD-CHAIN | - | A02 |
| U084 | lem:B-aux-subg | 31 | 0.52 | CL | T1+later | A1core,A4,A5 | A06 |
| U085 | lem:B-aux-det | 38 | 0.47 | CL | T1+later | A1comm,A1core,A4 | A08 A1comm2 A45 |
| U086 | lem:B-aux-chi | 16 | 0.27 | CL | T1+later | A1core,A4 | A08 A44 |
| U087 | lem:B-aux-prior | 19 | 0.30 | CL | T1+later | A1comm,A1core,A4 | A06 A1comm1 A43 |
| U088 | lem:B-aux-tail | 19 | 0.31 | CL | T1+later | A1core,A4 | A04 A44 |
| U089 | lem:B-aux-ridge | 21 | 0.23 | CL | T1+later | A1core,A4 | A08 A43 |
| U090 | lem:B-aux-mix | 30 | 0.49 | CL | T1+later | A1core,A4 | A07 |
| U093 | lem:B-aux-core | 242 | 3.56 | CL | T1+later | A1core,A4 | A09 A1core5 |
| U094 | lem:B-aux-transfer | 49 | 0.78 | CL | T1-only | A1core | A05 A1core5 |
| U098 | lem:B-aux-fd | 206 | 3.30 |  | later-only | A4 | A09 |

Of the A0 units with class `later-only`/`T1+later`, the consumers are A4 (Cor 2G) and A5 (Cor 3) and, for `lem:B-post`, A3. **A6 (Thm 4) and A7 (Thm 5) cite nothing in A0/A1 or the A1 labels**; A3 (Thm 3) cites `lem:B-post` once and is otherwise self-contained (it re-proves its inputs under `A3:` labels). B_assumptions and B2 cite no A0 label (B2 cites `eq:thm1` twice).

A1 units (labels `A1:*`), who cites them from outside A1: lem:dep [T1-only]; lem:support [T1-only]; lem:joint [T1-only]; lem:uniq [T1-only]; lem:super [T1-commentary-only]; prop:S [UNREF]; prop:C [T1-only]. Group detail in TSV `labels`.

### 3.3 Who cites the Theorem 1 / Corollary 2(i) statements (labels `thm:dist`, `eq:thm1`, `cor:many`, `eq:cor2i`, `app:thm1`; all frozen)

| label | A0 (§A.1) | A1 | A2 | A3 | A4 | A5 | A6 | A7 | Bass | B2 | main |
|---|---|---|---|---|---|---|---|---|---|---|---|
| thm:dist | 0 | 19 | 0 | 7 | 7 | 2 | 0 | 0 | 11 | 0 | 24 |
| eq:thm1 | 0 | 18 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |
| cor:many | 0 | 4 | 0 | 16 | 0 | 12 | 0 | 0 | 8 | 7 | 23 |
| eq:cor2i | 0 | 5 | 0 | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| app:thm1 | 0 | 0 | 0 | 3 | 0 | 1 | 0 | 0 | 0 | 0 | 2 |

(`cor:many` is Corollary 2 as a whole: its (i) is ours, (ii) is Theorem 2/3 territory. File:line of each hit: TSV `labels` is for appendix-defined labels; for these four main-text labels use the counts above and `grep`.)

### 3.4 Working proofs: which pins cited by `THM1.md` are also cited elsewhere

Cells: number of lines in the file that match, with the first line numbers (full hits with text: TSV `working_proof_cites`). Patterns are regexes on the cited name; "bare" patterns can be local numbering of another file (flagged). THM4.md and THM5.md match none of the pins.

| THM1.md cites | THM2 | THM3 | COR2G | COR3 | THM4 | THM5 |
|---|---|---|---|---|---|---|
| PD file [PD] (wave2/D/PROOF.md) | - | - | 2: 169,1822 | 7: 11,16,20,640,1024... | - | - |
| Lemma D-3.1 | - | - | - | 4: 20,641,1024,1157 | - | - |
| Lemma D-1.1 / D-1.2 | - | - | - | - | - | - |
| D12 file [D12] (DIST12.md) | - | - | 4: 168,498,715,1793 | - | - | - |
| D12 steps D.1-D.5 (bare, ambiguous) | 8: 139,734,741,750,773... | 12: 18,40,912,916,1014... | 5: 498,715,1097,1707,1822 | 1: 19 | - | - |
| Lemma X (X.md) | - | - | 6: 168,498,1505,1511,1516... | - | - | - |
| DES file [DES] (L-DES.md) | - | - | 9: 169,357,382,390,1473... | 10: 12,16,20,629,630... | - | - |
| DES items (P), (P+), (iv)', (v)(W)/(DG) | - | - | 6: 382,1474,1475,1695,1715... | 3: 632,633,1021 | - | - |
| SCA file [SCA] (L-SCALE.md) | - | - | 10: 169,190,195,1074,1470... | - | - | - |
| SCA items | - | - | 7: 190,195,1470,1471,1689... | - | - | - |
| Lemma R-M1 | - | 3: 224,1068,1154 | - | 5: 20,719,963,1023,1156 | - | - |
| PM file [PM] (wave2/M/PROOF.md) | - | 20: 16,17,84,224,1066... | 2: 1062,1074 | 14: 11,20,179,255,719... | - | - |
| BRIDGE.md / Lemma BR | 1: 801 | - | 1: 1796 | - | - | - |
| L-SCORE.md | 3: 38,794,795 | 2: 23,1147 | - | 2: 13,1154 | - | - |
| Lemma C.3 / C.3a / C.6 (any file numbering) | 9: 537,590,642,643,671... | 16: 300,521,563,564,583... | - | 16: 20,23,32,220,221... | - | 5: 609,627,634,649,682 |
| Proposition S | - | - | - | - | - | - |
| Proposition C | - | - | - | - | - | - |

Reading of the matrix (each hit checked by eye in the lines printed in the TSV):
- **THM2 cites none of [PD], [D12], Lemma X, [DES], [SCA], [PM]**; it cites `L-SCORE.md` (3 lines) and `BRIDGE.md` (l.801, Lemma BS, not Lemma BR) and the L-SIZE/L-HELL/L-POST/L-FLOOR/L-RAND family (8 lines). The THM2 hits for "D.1-D.5" and "Lemma C.3/C.6" are THM2's own numbering (its (D.1) display, its Lemmas C.3, C.6), **not** THM1.md. So at the working-proof level the two proofs share `L-SCORE.md` and `BRIDGE.md` only.
- **COR2G** re-runs Lemma X, DIST-1 and the assembly for a windowed prior (l.168-169 key list; l.498 "re-runs Lemma X ([X] §§2-7), DIST-1 ([D12] D.2-D.4) and the assembly of Thm D ([D] §6)"; l.715 replaces Lemma T; l.1097, 1707, 1822 use Thm D / [D] Theorem D.1), and uses [DES] (357-390, 1473-1475, 1695-1821) and [SCA] (190, 195, 1470-1471, 1689-1821). It is the main downstream consumer of the pinned files.
- **COR3** cites [PD] (l.11, 16, 640, 1024, 1156-1157), Lemma D-3.1(b) (l.20, 641, 1024, 1157), [DES] (l.12, 20, 629-633, 685, 1021, 1155), Lemma R-M1(a) (l.20, 719, 963, 1023, 1156), and **Corollary 2(i) of THM1.md as an input** (l.13, 48, 555-566, 573, 1017, 1045, 1127, 1152).
- **THM3** cites [PM] Lemma R-M1 (l.224, 1068, 1154) and [PM] (20 lines), and THM1.md for Cor 2(i) (l.11, 40, 60, 82, 88, 1216, 1222). THM4 cites the Thm 1 result in 3 lines (grep `Theorem 1|Thm D|Cor M1`); THM5 none.
- Not cited by any other working proof: Lemma D-1.1/D-1.2 (window and range), Propositions S and C of THM1.md Part D (commentary), THM1.md C.3, C.3a, C.6 (internal to THM1; other files that print "C.6" mean their own). `THM1.md` cites `[T2]` Lemmas A.1, A.2, A.4, A.5 only in Part D (commentary).

## 4. Lean ledger

Import closure computed from `import SmcBvs.*` lines (exact); lines = `wc -l`. The Theorem 1 mains are `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density` (all in `ThmD/Proof.lean`, plus the companion in `ThmD/Companion.lean` is imported by it); `check.sh` MAINS also lists `thm_th_select`, `cor_fixed_effects` (Thm 2, `ThmS/Proof.lean`).

| set | files | lines |
|---|---|---|
| **Theorem 1 closure (`ThmD/Proof.lean`)** | 65 | **17694** |
| Theorem 2 closure (`ThmS/Proof.lean`) | 75 | 20122 |
| shared by both | 50 | 13830 |
| T1-only | 15 | 3864 |
| T2-only | 25 | 6292 |
| in neither (`Design/Basic`, `Size/Tail`, `ThmD/NonVacuity`) | 3 | 340 |
| whole library `SmcBvs/` (93 files; `SmcBvs.lean` adds 34) | 93 | 24326 |

So Theorem 1 depends on **17694 lines**, 13830 of them (78%) also needed by Theorem 2; the T1-only part is 3864 lines in 15 files: Dist/Dist1 292, Dist/Dist1/Numeric 166, Dist/Dist1/Pointwise 151, Dist/LemmaX 251, Dist/LemmaX/Far 218, Dist/LemmaX/FarAux 282, Dist/LemmaX/Good 621, Dist/LemmaX/SizeTail 234, Dist/Transfer 186, Dist/Transfer/Comb 236, Dist/Transfer/Extend 292, Dist/Transfer/Ghost 163, Dist/Transfer/PropR 271, Dist/Transfer/Rad 158, ThmD/Proof 343.

### 4.1 Files of the Theorem 1 closure (T1 = T1-only, SH = shared with Thm 2; z = zero-reference candidates in count/lines; "formalises" = header title; source = what the Lean header names)

| file | lines | cls | decls | z (n/lines) | formalises / source (header) |
|---|---|---|---|---|---|
| Assumptions/Basic | 69 | SH | 8 | 0/0 | Assumptions `a:th-gl` … `a:th-bs` — `03_theory.tex` |
| Design/B1 | 282 | SH | 25 | 2/10 | B1: single-coordinate sub-Gaussianity ⇒ `𝓔₁`, `(b)` (proba — `Theory_work/Wave3/W3-DIST/work/E_bridges/B1.m |
| Design/B2 | 823 | SH | 50 | 1/5 | L-DES, deterministic parts of B2 (a)–(d), (e) second sente — `shared/L-DES.md` |
| Design/BR | 526 | SH | 24 | 1/23 | Lemma BR (L-DES(iv)′, LOCK v1.1) and the L-DES v1.1 assemb — `Theory_work/Dept/a6_snr/BRIDGE.md` |
| Design/LDes | 711 | SH | 59 | 5/41 | L-DES assembled (`shared/L-DES.md` §3–§4; W3-DIST B1, B2-c — `shared/L-DES.md` |
| Dist/Dist1 | 292 | T1 | 3 | 0/0 | DIST-1, display (1.1), in the good-event form used by PROO — `lemmas/DIST12.md` |
| Dist/Dist1/Meas | 270 | SH | 23 | 1/7 | DIST-1, step 1: joint measurability of the posterior proba  |
| Dist/Dist1/Noise | 113 | SH | 3 | 0/0 | DIST-1, step 2: two noise facts  |
| Dist/Dist1/Numeric | 166 | T1 | 5 | 0/0 | DIST-1, step 3: the numerics of the transfer level and two  |
| Dist/Dist1/Pointwise | 151 | T1 | 4 | 0/0 | DIST-1, step 4: the pointwise bound (DIST12.md §D.3)  |
| Dist/Dist1/Prod | 90 | SH | 4 | 0/0 | DIST-1, step 0: the data law as a design × noise product (  |
| Dist/LemmaX | 251 | T1 | 8 | 0/0 | Lemma X: in-sample exponential core, fixed design (W3-DIST — `lemmas/X.md` |
| Dist/LemmaX/Asymp | 48 | SH | 6 | 0/0 | Lemma X: elementary `n → ∞` facts used for the existence o  |
| Dist/LemmaX/CondLaw | 337 | SH | 8 | 0/0 | Lemma X: conditional laws of the posterior (X.md §6 inputs  |
| Dist/LemmaX/Constants | 398 | SH | 44 | 0/0 | Lemma X: parameters, constants (X.md §0) and the `n₀` cond  |
| Dist/LemmaX/Contrast | 180 | SH | 10 | 0/0 | Lemma X: contrast coordinates ([P1] §1 "Setting", l.40–50;  |
| Dist/LemmaX/ContrastMarg | 221 | SH | 6 | 0/0 | Lemma X: the contrast marginal is a probability density in  |
| Dist/LemmaX/Defs | 36 | SH | 3 | 0/0 | Lemma X: the lead-fixed definitions `noiseData`, `suppF`,   |
| Dist/LemmaX/DenAux | 230 | SH | 3 | 0/0 | Lemma X, `lemDenRho`: the analytic core (window `v ∈ [1, 1  |
| Dist/LemmaX/Far | 218 | T1 | 1 | 0/0 | Lemma X §5 (X3): small far models — `X.md` |
| Dist/LemmaX/FarAux | 282 | T1 | 13 | 0/0 | Lemma X §5 (X3): the lower bound on `Q^c_S` for far models  |
| Dist/LemmaX/GaussDens | 85 | SH | 3 | 0/0 | Lemma X: Lebesgue density of `stdGaussPi N`  |
| Dist/LemmaX/Good | 621 | T1 | 28 | 1/4 | Lemma X §6 (X2): good models — `X.md` |
| Dist/LemmaX/Moment | 1369 | SH | 52 | 1/3 | Lemma X §3 (X4(b),(c)): sizes in `(d_t, m_n(t)]`, untrunca — `X.md` |
| Dist/LemmaX/Noise | 428 | SH | 10 | 0/0 | Lemma X §2 (X1): the noise event `𝓔_t` and its consequence — `X.md` |
| Dist/LemmaX/NoiseAux | 249 | SH | 18 | 0/0 | Lemma X §2 helpers: projections, χ² tails, union bounds (g — ` (X.md §2 l.108–112): (F1) on ` |
| Dist/LemmaX/NoiseAux2 | 277 | SH | 20 | 0/0 | Lemma X §2 helpers for `noise_consequences` (deterministic  |
| Dist/LemmaX/NumAux | 149 | SH | 7 | 0/0 | Lemma X, `lemNum` core: `E_ε[m^c_b(S)(μ + Cε)/f₀(Cε)] = 1`  |
| Dist/LemmaX/P1 | 351 | SH | 10 | 0/0 | Lemma X: the locked [P1] results used (T01 contrast proof,  |
| Dist/LemmaX/P1Aux | 98 | SH | 6 | 0/0 | Lemma X, helpers for `P1`: scaling `(2b₀ + Q_S)` versus `(  |
| Dist/LemmaX/SizeAux | 239 | SH | 8 | 0/0 | Lemma X §4/§5: helper lemmas (prior ratio, `D_{S₀}`) for `  |
| Dist/LemmaX/SizeTail | 234 | T1 | 3 | 0/0 | Lemma X §4 (X4(a)): sizes above `m_n(t)` — `X.md` |
| Dist/Transfer | 186 | T1 | 9 | 0/0 | Lemma T: distribution-free sample-to-population transfer ( — `work/B_transfer/T.md` |
| Dist/Transfer/Comb | 236 | T1 | 9 | 1/4 | Lemma T, combinatorial part (T.md §T.1 (T3)–(T5), §T.2 Lem  |
| Dist/Transfer/Extend | 292 | T1 | 18 | 0/0 | Lemma T, deterministic extension (T.md §T.4 Steps 2–4)  |
| Dist/Transfer/Ghost | 163 | T1 | 9 | 0/0 | Lemma T, ghost-sample part (T.md (T1) Cantelli and Proposi  |
| Dist/Transfer/PropR | 271 | T1 | 12 | 0/0 | Lemma T, Proposition R (T.md §T.3): the multiplicative VC   |
| Dist/Transfer/Rad | 158 | T1 | 6 | 0/0 | Lemma T, Rademacher part (T.md (T2) and the swap-count of   |
| Hellinger/Basic | 34 | SH | 4 | 0/0 | Hellinger distance between joint laws with a common design  |
| Hellinger/Reduction | 397 | SH | 31 | 1/1 | L-HELL: Hellinger reduction (`Theory_work/Dept/wave2/share — `Theory_work/Dept/wave2/shared/L-HELL.md` |
| LinAlg/LambdaMin | 21 | SH | 1 | 0/0 | Smallest eigenvalue of a real symmetric matrix  |
| LinAlg/LambdaMinEig | 125 | SH | 8 | 0/0 | `lambdaMin` is the smallest eigenvalue (guard lemma G-c)  |
| LinAlg/Net | 272 | SH | 5 | 0/0 | `ε`-nets of the unit sphere (volumetric bound) and the net — `Theory_work/Wave3/W3-DIST/work/E_bridges/B2co |
| LinAlg/Proj | 217 | SH | 22 | 4/30 | Column subsets and the orthogonal projection onto the colu  |
| LinAlg/Ridge | 216 | SH | 32 | 1/2 | Ridge least squares: the deterministic core of `lem:slab`  — `W3-DIST/lemmas/X.md` |
| LinAlg/Spectral | 35 | SH | 0 | 0/0 | Linear algebra of the score ([P1] lem:spec; L-SCORE(1)) —   |
| LinAlg/SpectralCore | 676 | SH | 72 | 9/109 | Linear algebra of the score ([P1] `lem:spec`, `lem:slab`;  — `, the c-version of X.md §1: ` |
| LinAlg/SpectralDet | 508 | SH | 44 | 3/9 | `lem:spec`(e): the determinant factor `D`  |
| Model/Data | 72 | SH | 15 | 0/0 | Data sets, sample moments, retained columns, standardisati  |
| Model/Truth | 78 | SH | 12 | 0/0 | The truth, the population moments of the design, and the l  |
| Posterior/Basic | 63 | SH | 9 | 0/0 | The exact posterior  |
| Posterior/ClosedForm | 457 | SH | 42 | 2/16 | Closed forms of the posterior ([P1] `lem:slab`, `prop:clos  |
| Posterior/Conjugacy | 71 | SH | 3 | 1/11 | Conjugacy: closed forms of the posterior (paper eqs. HS, c  |
| Posterior/GaussInt | 168 | SH | 7 | 1/11 | The Lebesgue Gaussian integral with a positive definite ma  |
| Prior/Lemmas | 392 | SH | 29 | 2/23 | The capped `BB(1,p)` prior: [P1] `lem:prior` (a)–(e)  |
| Prior/ModelPrior | 40 | SH | 5 | 0/0 | The model prior and the model space  |
| Prior/Slab | 42 | SH | 5 | 0/0 | The slab and the variance prior  |
| Probability/ChiSquare | 400 | SH | 28 | 1/6 | χ² and Gamma tools (replace the old axioms P1, P2, P4; eve — `(a) = X.md (F2) (` |
| Probability/Gaussian | 552 | SH | 34 | 4/54 | Gaussian tools (replaces the old axiom G1; everything prov  |
| Probability/SubExp | 867 | SH | 37 | 2/27 | Sub-exponential Chernoff / Bernstein (replaces the old axi — `B1.md` |
| Scale/Basic | 349 | SH | 37 | 4/17 | L-SCALE: scale reduction (`Theory_work/Dept/wave2/shared/L — `Theory_work/Dept/wave2/shared/L-SCALE.md` |
| ThmD/Companion | 44 | SH | 2 | 0/0 | Companion to Theorem 1: the threshold `n₀(M)` (HQ ruling Q — `03_theory.tex` |
| ThmD/Numeric | 130 | SH | 4 | 0/0 | Numerical thresholds for the Theorem 1 assembly (`PROOF.md — `PROOF.md` |
| ThmD/Proof | 343 | T1 | 5 | 0/0 | Proof of Theorem 1 (`PROOF.md` §3–§6; signed `THM1.md` C.4 — `PROOF.md` |
| ThmD/Statement | 25 | SH | 0 | 0/0 | Theorem 1 (`thm:th-dist`): consistency of the fitted densi — `Theory_work/Dept/t1/THM1.md` |

The Lean docs do not name appendix labels (no `lem:B-*` in `Lean/*.md`); they name the working-proof sources. Mapping to paper units below is **inferred** from the headers, `Lean/STATUS.md` and the TEAM_BRIEF §4 map, not stated by Lean: `Scale/Basic` ↔ `lem:B-scale` (+ `lem:B-score` is `LinAlg/Spectral*`, `Posterior/*`); `Hellinger/Reduction` ↔ `lem:B-hell`; `Design/{B1,B2,LDes,BR}`, `LinAlg/Net`, `Probability/SubExp` ↔ `prop:B-conc` + `lem:B-des`; `Dist/LemmaX/*`, `Prior/Lemmas`, `Probability/{ChiSquare,Gaussian}` ↔ `lem:B-aux-core` and the aux lemmas; `Dist/Transfer*` ↔ `lem:B-aux-transfer`; `Dist/Dist1*` ↔ the assembly of `prop:B-contract` (D12 D.4); `ThmD/{Proof,Numeric,Companion}` ↔ `A1_thm1` Steps 0-5 and `lem:B-window`; there is **no Lean counterpart of Corollary 2(i)** (`CP1_thm1_size.md` L-Δ5) nor of notes 5, 8 and Part D (L-Δ10). `lem:B-D-exc` has no separate Lean lemma: it is inside `dist1_good`.

### 4.2 Declarations in the Theorem 1 closure and zero-reference candidates

1031 top-level declarations in the 65 closure files (lemma 408, theorem 396, def 211, structure 12, instance 2, abbrev 2). Declaration line ranges are from a text scan of top-level commands (docstring and attributes included), exact up to commentary lines at column 0. A **reference** is a token equal to the full or a partially qualified name, or (counted separately as "dot") a dotted token whose last component is the short name. Counts per file class are in TSV `lean_decls`; "ZERO" = no other declaration anywhere in `Lean/SmcBvs/` (T1, shared, T2-only, and the three loose files) has a token for it.

**Candidate dead code: 48 declarations, 413 lines (2.3% of the closure) have zero textual references outside their own body and are not a `check.sh` main.** Textual evidence only: it ignores `simp`-set membership by attribute, instance resolution, `example`/`#eval` use, and references from `Lean/*.md`; a name that appears in a docstring only is still "zero". I spot-checked eight by `grep -rn` (`Edes_prob_sample5`, `B1_1_upper_centered`, `colProj_unique`, `lem_prior_c`, `lintegral_exp_quad`, `zrow_DX`, `postProb_dH_affine`, `ldes_truth`): all appear only in their own declaration and in comments.

| file | zero-reference declarations (lines) |
|---|---|
| Design/B1 | B1a_one_le (4); B1b_support (6) |
| Design/B2 | corrMat_eq_submatrix (5) |
| Design/BR | ldes_truth (23) |
| Design/LDes | zrow_DX (2); Edes_prob_sample5 (24); Edes_truth_iff (4); Edes_prob_data (10); wzs_eq (1) |
| Dist/Dist1/Meas | D1.meas_igDens (7) |
| Dist/LemmaX/Good | LX.slabMean_smul (4) |
| Dist/LemmaX/Moment | LX.one_sub_lam (3) |
| Dist/Transfer/Comb | Transfer.mem_halfFam (4) |
| Hellinger/Reduction | phi_nonneg (1) |
| LinAlg/Proj | dot_self_eq_zero_iff' (1); colProj_unique (18); colProj_mul_A (4); colProj_posSemidef (7) |
| LinAlg/Ridge | ridgeK_inv_mul (2) |
| LinAlg/SpectralCore | McSmooth_eq_ridge (2); Msmooth_eq_resolvent (18); McSmooth_eigenvalues (17); one_sub_Msmooth_ge_one_sub_proj (6); one_sub_Msmooth_ge_inv (19); Qscore_ge_norm (16); one_sub_McSmooth_ge (19); McSmooth_anti_c (7); Msmooth_mono_cols (5) |
| LinAlg/SpectralDet | gapSupp_zero (3); Dfac_empty (4); Dfac_ge_one_sub (2) |
| Posterior/ClosedForm | likG_nonneg (2); marginal_lik_lintegral (14) |
| Posterior/Conjugacy | lem_IGint_lintegral (11) |
| Posterior/GaussInt | lintegral_exp_neg_sq (11) |
| Prior/Lemmas | lem_prior_b (4); lem_prior_c (19) |
| Probability/ChiSquare | GammaMgf.of_map (6) |
| Probability/Gaussian | stdGaussPi_eq_map (6); stdGaussPi_map_smul (11); gaussianReal_one_abs_gt_le (4); lintegral_exp_quad (33) |
| Probability/SubExp | B1_1_upper_centered (14); B1_1_lower_centered (13) |
| Scale/Basic | xcol_affineY (1); Xstd_affineY (2); retained_affineY (1); postProb_dH_affine (13) |

Note that the 48 include whole-statement lemmas that the paper proves in A0 and that Lean proved for completeness (e.g. `Edes_prob_sample5`, `Edes_prob_data`, `ldes_truth`: the v1.0 design-event probability forms that the v1.1 `EdesPlus_prob_sample5` replaced; `colProj_unique`, `McSmooth_*`, `Msmooth_*` in the spectral files). The top-level `theorem`s among them are checked by the compiler either way, so removing them is a cost-free shortening of the Lean tree only if nothing outside `Lean/SmcBvs/` (the Lean Dept's tasks, `Lean/archive`) needs them.

Declarations in **shared** files that only T1-side files reference (T2 does not use them; moving or trimming them would not touch Thm 2): 19 declarations, 894 lines (TSV `lean_decls`: `file_class=shared` with `refs_*_shared=refs_*_T2only=0`).

### 4.3 Where the Theorem 1 mains sit

| declaration | file:range | lines |
|---|---|---|
| SmcBvs.thm_th_dist_window | ThmD/Proof:42-260 | 219 |
| SmcBvs.thm_th_dist | ThmD/Proof:262-293 | 32 |
| SmcBvs.thm_th_dist_window_density | ThmD/Proof:305-323 | 19 |
| SmcBvs.thm_th_dist_density | ThmD/Proof:325-341 | 17 |

The proof of both Theorem 1 forms is 343 lines in `ThmD/Proof.lean`; `Dist/Dist1.lean` (292) is the DIST-1 good-event form, `Dist/LemmaX*` (18 files, 5 927 lines) is Lemma X, `Dist/Transfer*` (6 files, 1 306 lines) is Lemma T. These three blocks are 7 888 lines, about 45% of the closure.

## 5. Exact versus approximate, and gaps

- **Exact**: all file line counts; unit partition and ranges; the import closures and their line sums; the page of each located unit start; the counts of `\ref` occurrences per label and group (file:line in the TSV).
- **Approximate**: page fractions and unit pp (±0.1 pp); 22 of 132 unit starts are interpolated (all short prose units); the closure (judged, see Method: 268 edges removed by rule, each rule applied mechanically, then edges reread); closure line counts are upper bounds at unit granularity; cited-part strings are regex output.
- **Not resolved by the scripts**: references typed as plain text; `\ref` inside macros (none found); references to main-text labels other than the four listed in 3.3 (16 labels such as `sec:model`, `eq:score` are unresolved because they are defined in `sections/`; they are statements, not proofs); Lean uses of a name through `open ... in` plus an unqualified token that collides with a different declaration of the same short name (flagged by `n_decls_sharing_short_name` in the TSV: it can only hide a dead declaration, never create a false one).
- **Method gap**: "used by" is based on `\ref` only. Cor 2G (A4) and Cor 3 (A5) may reuse an A0 lemma by re-deriving it; those duplicates are R1 items, not usage. A2 re-proves its own inputs (A2 labels), so a Thm 2 / §A.1 overlap, if any, has to be found by reading, not by references.
- The working-proof matrix (3.4) uses regexes on pin names; hits were read, but a citation by an unusual alias (e.g. "[D]" for `wave2/D/PROOF.md` in COR2G, found) could be missed in another file.
