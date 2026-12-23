# U: baseline length ledger and usage map (Team T1, CP-A, agent U)

Branch `dept/theory-t1-short`, read-only. Sources: `Manuscript/jrssb_draft/appendix/*.tex`, `main.pdf`, `Theory_work/Dept/*`, `Lean/SmcBvs/`. Scripts live outside the repo (scratchpad); every number below is script output. Machine-readable tables (all 132 paper units, every label, every Lean declaration, the closure edges, the dropped edges, all working-proof hits): `U_usage.tsv` (blocks `#TABLE name` / `#COLS`).

**Method and what is exact.**
- *Lines*: `wc -l` of the files (exact). A **unit** is a statement environment plus its proof (also when the proof sits in another file, matched by `\begin{proof}[Proof of ...\ref{..}]`), or a `\subsubsection`/`\paragraph` with its prose. Units partition every line of the ten files (checked: per-file sum of unit lines = file lines).
- *Pages*: `main.pdf` (243 pp, built 2026-12-07 in the same commit d5167480 as the tex; PDF page = printed page). `pdftotext` per page; each unit start was located by its printed title (numbered statement or heading), 110 of 132 anchors found, the rest (short preambles/paragraph intros) interpolated by line count. Fractions are line-rank within the page, so **page counts are approximate to about 0.1 pp**; the first/last page of a unit is reliable.
- *References*: `\ref/\eqref/\cref/\Cref/\autoref` (no macro wraps `\ref` in this project). A reference to an equation/table label is attributed to the unit that contains the label. Comments are stripped. **Textual mentions without `\ref` are invisible to the scripts** (e.g. "Lemma A.8" typed by hand; none seen in the closure).
- *Closure*: the raw `\ref` graph over-approximates, because many references are forward mentions ("this lemma is used in the proof of Proposition X", remarks that name the propositions, the assumptions table of A1 naming Prop C). Raw closure of the A1 core: **59 §A.1 units, 2872 lines**. I removed four kinds of edge, mechanically (list in TSV block `dropped_edges_heuristic`; 208 section-label refs, 40 from remarks to theorem-like units, 20 from lemma-like units outside A0a to the five A0a Propositions A.1-A.5, 2 from A1 core to A1 commentary), then read the citing line of every edge leaving the A1 roots and of every edge into the large units. The kept closure is therefore a **judged** one, not pure regex output.
- *Unit granularity*: a unit is counted whole even if Theorem 1 cites only part (a) of it. The closure line counts are upper bounds at unit level; the TSV block `closure_edges_kept` lists the cited parts (regex, approximate).

## 0. Findings that change the picture (read first)
1. **Theorem 2 (`A2_thm2.tex`) contains no `\ref` into §A.1 or §A.2 at all** (its only outside labels are `thm:select`, `cor:fixed`, `sec:res-select`); it is self-contained. So by `\ref` nothing in §A.1 is "SHARED with Thm 2". Sharing, if any, is by duplicated content (R1 audit), not by citation. The charter sentence "both rely on the shared §A.1" is not borne out at the label level.
2. **Theorem 1 uses 24 units of §A.1 (21 labelled lemma/proposition/definition/remark + 3 prose units): 1384 lines, 23.2 pp**; with the implicit "setting" paragraphs and the notation background (my judgement) **1649 lines, 26.3 pp of the 3393 lines, 55.7 pp** of §A.1 (§2). Not used by Theorem 1: Propositions A.1 (`thm:th-dist`, whose proof `prop:B-D-explicit` is not cited by anything), A.3, A.4, A.5 (only the roadmap sentence and each other cite them) and the A0h units `lem:B-pop`, `lem:B-F1`, `lem:B-F2`, `lem:B-lil`, `lem:B-aux-below` and four remarks; `lem:B-red` is the only A0h unit Theorem 1 cites. The units that serve **Theorem 2 by content** (`thm:th-select`, `lem:B-floor`, `lem:B-unif`, `prop:B-fd`, `lem:B-aux-fd`, `prop:B-cutoff`, `rem:B-csel`: 634 lines) are cited only by **Cor 2G (A4)**, not by A2 (§3).
3. A1_thm1.tex contains three `\todo{...}` notes that print in `main.pdf` (l.18-19, p.103: match the three complements with the numbered remarks after Theorem 1; l.119-123, p.105: check that the forms (b)-(e) of the inputs agree with Prop B-contract and Lemmas B-aux-core, B-aux-transfer, B-hell "as ported in Appendix A.0", i.e. that M_0^{(k)}, the pointwise bound (e) and the number 33 match; l.452-454, p.110: relation to Corollary 3, "insert the cross-reference to A.5 or delete this remark"). They are part of the 680 lines (10 lines) and need resolving, not counting, in the rewrite. 25 `\todo` notes exist in the appendix files in all (A1:3, A3:5, A4:9, A5:2, A6:1, A7:4, B_assumptions:1).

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

So A1_thm1.tex = **680 lines = 12.0 pp** (57 lines/page; pp 103-114.97) and the §A.1 sources = **3393 lines = 55.7 pp** (pp 47-102.98) agree with the brief (≈12 pp and ≈56 pp). A0 averages 61 lines/page (A0c only 44/page, A0b 119/page because of its notation tables, A0i 63/page).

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
| A. The signed statement (l.29-142) | 114 | | F. Checks (l.763-852) | 90 |
| B. Assumptions (l.143-170) | 28 | | G. Open points (l.853-879) | 27 |
| C. Proof (l.171-527) | 357 | | H. Citations used (l.880-909) | 30 |
| D. The commentary of phase 1, prov (l.528-735) | 208 | | I. Delta for the Lean Department (l.910-995) | 86 |
| E. Lemma status (l.736-762) | 27 | |  |  |

Part C (the proof), lines per subsection: C.0 22, C.1 80, C.2 29, C.3 17, C.3a 28, C.4 85, C.5 7, C.6 24, C.7 35, C.8 11, C.9 17. Part D (commentary, Props S and C): D.1 7, D.2 77, D.3 119. Part C is the proof of record (357 lines); C.1 (the pinned inputs as consumed, 80 lines) and C.4 (proof of Theorem 1, 85 lines) are its two big blocks. Heading ledger: TSV `thm1md_sections`.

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

### 2.1 Units in the closure (whole units; "where (pages)" runs from the statement to the proof when they are in two files, so `pp 61-91` is a span, not 30 pages; "used by" = results reaching the unit through `\ref` chains, A1comm = Thm 1 commentary)

| unit | label | lines | pp | where (pages) | class | used by (transitive) | direct refs |
|---|---|---|---|---|---|---|---|
| U002 | The posterior. | 26 | 0.45 | A0a:33-58 (pp 47-48) | T1+later | A1core,A4,A5 | A0:11 |
| U010 | rem:th-thresholds | 23 | 0.32 | A0a:129-151 (pp 49) | T1+later | A1core,A4 | A0:12 |
| U012 | Misspecified models: auxiliary propositions | 28 | 0.43 | A0a:162-189 (pp 49-50) | T1+later | A1core,A5 | A0:4 |
| U025 | lem:B-score | 80 | 2.71 | A0c:48-127 (pp 53-56) | T1+later | A1comm,A1core,A4,A5 | A0:40 A1comm:7 A4:6 A5:2 |
| U027 | lem:B-scale | 72 | 1.04 | A0c:141-212 (pp 57-58) | T1+later | A1core,A4,A5 | A0:14 A1core:4 A4:3 |
| U028 | lem:B-hell | 79 | 1.24 | A0c:213-291 (pp 58-59) | T1+later | A1core,A4,A5 | A0:8 A1core:4 A4:3 A5:2 |
| U029 | lem:B-window | 24 | 0.38 | A0c:292-315 (pp 59) | T1+later | A1core,A4 | A0:8 A1core:1 |
| U033 | def:B-msharp | 15 | 0.26 | A0d:26-40 (pp 60) | T1+later | A1core,A4 | A0:5 A1core:1 |
| U035 | def:B-fd | 27 | 0.52 | A0d:48-74 (pp 60-61) | T1+later | A1core,A4 | A0:6 A1core:3 |
| U037 | prop:B-conc | 224 | 3.67 | A0d:97-122;A0i:203-400 (pp 61-91) | T1+later | A1core,A4,A5 | A0:19 A1core:1 |
| U039 | prop:B-contract | 112 | 1.73 | A0d:130-159;A0i:732-813 (pp 62-98) | T1-only | A1core | A0:33 A1core:8 |
| U046 | lem:B-des | 72 | 1.29 | A0e:18-89 (pp 63-64) | T1+later | A1core,A4,A5 | A0:12 A1core:5 A4:3 A5:4 |
| U059 | lem:B-D-exc | 50 | 0.75 | A0f:81-130 (pp 69-70) | T1-only | A1core | A0:5 A1core:6 |
| U078 | lem:B-red | 53 | 0.81 | A0h:486-537;A0h:561-561 (pp 82-84) | T1+later | A1core,A5 | A0:3 A1core:2 A5:2 |
| U084 | lem:B-aux-subg | 31 | 0.52 | A0i:18-48 (pp 85-86) | T1+later | A1core,A4,A5 | A0:6 |
| U085 | lem:B-aux-det | 38 | 0.47 | A0i:49-86 (pp 86) | T1+later | A1comm,A1core,A4 | A0:8 A1comm:2 A4:5 |
| U086 | lem:B-aux-chi | 16 | 0.27 | A0i:87-102 (pp 86) | T1+later | A1core,A4 | A0:8 A4:4 |
| U087 | lem:B-aux-prior | 19 | 0.30 | A0i:103-121 (pp 86-87) | T1+later | A1comm,A1core,A4 | A0:6 A1comm:1 A4:3 |
| U088 | lem:B-aux-tail | 19 | 0.31 | A0i:122-140 (pp 87) | T1+later | A1core,A4 | A0:4 A4:4 |
| U089 | lem:B-aux-ridge | 21 | 0.23 | A0i:141-161 (pp 87) | T1+later | A1core,A4 | A0:8 A4:3 |
| U090 | lem:B-aux-mix | 30 | 0.49 | A0i:162-189;A0i:202-202;A0i:401-401 (pp 87-91) | T1+later | A1core,A4 | A0:7 |
| U092 | Constants. | 34 | 0.68 | A0i:408-441 (pp 91-92) | T1+later | A1core,A4 | A0:8 A1core:1 |
| U093 | lem:B-aux-core | 242 | 3.56 | A0i:442-683 (pp 92-96) | T1+later | A1core,A4 | A0:9 A1core:5 |
| U094 | lem:B-aux-transfer | 49 | 0.78 | A0i:684-731;A0i:814-814 (pp 96-98) | T1-only | A1core | A0:5 A1core:5 |

Large chains inside the closure: `prop:B-contract` (A0d 130-159 + proof A0i 732-813) cites `lem:B-aux-core` (Lemma X; 242 lines) and `lem:B-aux-transfer` (Lemma T; 49 lines); `lem:B-aux-core` cites the seven small auxiliary lemmas (`aux-subg/det/chi/prior/tail/ridge/mix`, 174 lines) and the constants paragraph; `prop:B-conc` (224) and `lem:B-des` (72) form the design event; `lem:B-D-exc` (50) is the exceptional-set lemma that Thm 1 uses in place of Prop A.1. `lem:B-red` (53) is cited only by Cor 2(i).

### 2.2 Labelled §A.1 units NOT in the closure of Theorem 1 / Cor 2(i)

| class (see 3.1) | units | lines | names (lines) |
|---|---|---|---|
| later-only | 9 | 634 | th-select (142); B-post (28); B-cutoff (19); B-fd (28); B-floor (112); B-csel (38); B-unif (14); B-pop (47); B-aux-fd (206) |
| DEAD-CHAIN | 13 | 659 | th-dist (14); th-fixed (20); th-mis (226); th-many (56); B-fd-exp (18); B-lb (28); B-D-explicit (76); B-S-exp (39); B-F1 (29); B-F2 (47); B-F2-event (6); B-lil (23); B-aux-below (77) |
| UNREF | 6 | 52 | th-floor (7); B-floor-scope (8); B-D-as (8); B-lil-raw (9); B-F2-all (13); B-M-moment (7) |

Unlabelled prose units (section intros, "Setting..." paragraphs, constants paragraphs) outside the closure, context and background: 27 units, 385 lines (TSV `paper_units`). Not in the closure of Thm 1 in total, labelled and unlabelled: 1744 lines of §A.1.

## 3. Usage map (charter rule 2)

Consumer groups: A1core/A1c (Thm 1 core/commentary), A2 (Thm 2), A3 (Thm 3), A4 (Cor 2G, both parts), A5 (Cor 3), A6 (Thm 4), A7 (Thm 5), Bass (B_assumptions), B2 (B2_result_remarks), main (main.tex, sections/*). `A0intro` (the roadmap sentences in A0_preliminaries.tex, A_proofs.tex) is ignored in the classes. "Used by" is transitive (a lemma cited only by a lemma that Cor 3 cites is "used by A5").

### 3.1 Classes of the labelled units in A0 and A1 (lines)

| class | meaning | units | lines |
|---|---|---|---|
| T1-only | reached from Thm 1/Cor 2(i) only | 7 | 315 |
| T1+later | Thm 1 closure and also used by A4/A5/A3 (shared with later results) | 18 | 1085 |
| SHARED-T2 | reached from Thm 1 and Thm 2 | 0 | 0 |
| T1-commentary-only | only by Prop S / Prop C | 1 | 28 |
| later-only | not Thm 1, used by A3/A4/A5 | 9 | 634 |
| ROADMAP-ONLY | cited only in the roadmap sentence | 0 | 0 |
| DEAD-CHAIN | cited only by units that nothing uses | 13 | 659 |
| UNREF | no `\ref` to any of its labels | 8 | 219 |

**Units that nothing uses** (no consumer outside the roadmap sentence): UNREF (no `\ref` at all) 6 units / 52 lines in A0 (+ `A1:prop:S` and `A1:prop:C`, 167 lines, in A1; prop:C is named once in A1's own "Where each assumption is used" table, a mention, so no result uses either); DEAD-CHAIN (referenced only by units that themselves have no consumer, e.g. Props A.1/A.3/A.4/A.5 and their lemmas) 13 units / 659 lines in A0. Total 19 units, 711 lines in A0; 21 units in all of A0+A1. All are statement-level units (lemma, proposition, remark); listed in 2.2.

### 3.2 Unit table: labelled A0 units not in the closure (the closure units, with the same columns, are in 2.1; "direct refs" = number of `\ref` occurrences from each group, `A0` = other A0 units, counted even when they are dead)

| unit | label | lines | pp | where | class | used by (transitive) | direct refs |
|---|---|---|---|---|---|---|---|
| U006 | thm:th-dist | 14 | 0.18 | A0a:75-88 | DEAD-CHAIN | - | A0:19 |
| U008 | rem:th-floor | 7 | 0.16 | A0a:101-107 | UNREF | - | - |
| U009 | thm:th-select | 142 | 2.46 | A0a:108-128;A0g:16-136 | later-only | A4 | A0:20 |
| U011 | cor:th-fixed | 20 | 0.34 | A0a:152-161;A0g:138-147 | DEAD-CHAIN | - | A0:2 |
| U013 | thm:th-mis | 226 | 3.83 | A0a:190-212;A0h:261-298;A0h:300-398;A0h:412-477 | DEAD-CHAIN | - | A0:6 |
| U014 | cor:th-many | 56 | 0.90 | A0a:213-245;A0h:538-560 | DEAD-CHAIN | - | A0:6 |
| U023 | lem:B-post | 28 | 0.90 | A0c:7-34 | later-only | A3,A4 | A0:6 A3:1 A4:5 |
| U034 | prop:B-cutoff | 19 | 0.30 | A0d:41-47;A0i:190-201 | later-only | A4 | A0:5 |
| U041 | prop:B-fd | 28 | 0.47 | A0d:178-191;A0i:1066-1079 | later-only | A4 | A0:10 |
| U042 | prop:B-fd-exp | 18 | 0.25 | A0d:192-204;A0i:1081-1085 | DEAD-CHAIN | - | A0:8 |
| U043 | prop:B-lb | 28 | 0.41 | A0d:205-209;A0i:1087-1109 | DEAD-CHAIN | - | A0:2 |
| U048 | lem:B-floor | 112 | 2.09 | A0e:102-213 | later-only | A4 | A0:15 A4:2 |
| U049 | rem:B-floor-scope | 8 | 0.09 | A0e:214-221 | UNREF | - | - |
| U050 | rem:B-csel | 38 | 0.67 | A0e:222-259 | later-only | A4 | A0:1 |
| U052 | lem:B-unif | 14 | 0.16 | A0e:275-288 | later-only | A4 | A0:6 |
| U061 | prop:B-D-explicit | 76 | 1.27 | A0f:133-208 | DEAD-CHAIN | - | A0:1 |
| U062 | rem:B-D-as | 8 | 0.14 | A0f:209-216 | UNREF | - | - |
| U066 | prop:B-S-exp | 39 | 0.58 | A0g:153-191 | DEAD-CHAIN | - | A0:1 |
| U070 | lem:B-pop | 47 | 0.70 | A0h:102-148 | later-only | A5 | A0:11 A5:2 |
| U071 | lem:B-F1 | 29 | 0.37 | A0h:149-177 | DEAD-CHAIN | - | A0:7 |
| U072 | lem:B-F2 | 47 | 0.71 | A0h:178-224 | DEAD-CHAIN | - | A0:11 |
| U073 | rem:B-F2-event | 6 | 0.06 | A0h:225-230 | DEAD-CHAIN | - | A0:1 |
| U074 | lem:B-lil | 23 | 0.42 | A0h:231-253 | DEAD-CHAIN | - | A0:2 |
| U075 | rem:B-lil-raw | 9 | 0.16 | A0h:254-260;A0h:299-299;A0h:399-399 | UNREF | - | - |
| U076 | rem:B-F2-all | 13 | 0.23 | A0h:400-411;A0h:478-478 | UNREF | - | - |
| U077 | rem:B-M-moment | 7 | 0.12 | A0h:479-485 | UNREF | - | - |
| U080 | lem:B-aux-below | 77 | 1.23 | A0h:567-643 | DEAD-CHAIN | - | A0:2 |
| U098 | lem:B-aux-fd | 206 | 3.30 | A0i:862-1065;A0i:1080-1080;A0i:1086-1086 | later-only | A4 | A0:9 |

Of the A0 units with class `later-only`/`T1+later`, the consumers are A4 (Cor 2G) and A5 (Cor 3) and, for `lem:B-post`, A3. **A6 (Thm 4) and A7 (Thm 5) cite nothing in A0/A1 or the A1 labels**; A3 (Thm 3) cites `lem:B-post` once and is otherwise self-contained (it re-proves its inputs under `A3:` labels). B_assumptions and B2 cite no A0 label (B2 cites `eq:thm1` twice).

A1 units (labels `A1:*`), who cites them from outside A1: lem:dep [T1-only]; lem:support [T1-only]; lem:joint [T1-only]; lem:uniq [T1-only]; lem:super [T1-commentary-only]; prop:S [UNREF]; prop:C [UNREF]. Group detail in TSV `labels`.

### 3.3 Who cites the Theorem 1 / Corollary 2(i) statements (labels `thm:dist`, `eq:thm1`, `cor:many`, `eq:cor2i`, `app:thm1`; all frozen)

| label | A0 (§A.1) | A1 | A2 | A3 | A4 | A5 | A6 | A7 | Bass | B2 | main |
|---|---|---|---|---|---|---|---|---|---|---|---|
| thm:dist | 0 | 19 | 0 | 7 | 7 | 2 | 0 | 0 | 11 | 0 | 24 |
| eq:thm1 | 0 | 18 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |
| cor:many | 0 | 4 | 0 | 16 | 0 | 12 | 0 | 0 | 8 | 7 | 23 |
| eq:cor2i | 0 | 5 | 0 | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| app:thm1 | 0 | 0 | 0 | 3 | 0 | 1 | 0 | 0 | 0 | 0 | 2 |

(`cor:many` is Corollary 2 as a whole: its (i) is ours; (ii) is Thm 3 and Thm 2 territory. `thm:dist`, `eq:thm1`, `cor:many`, `eq:cor2i` are defined in `sections/04_main_results.tex`; file:line of every hit: TSV block `thm1_statement_refs`.) In words: **A3 (Thm 3), A4 (Cor 2G), A5 (Cor 3), B_assumptions, B2 and the main text cite the Theorem 1 / Corollary 2(i) statements; A2, A6 and A7 do not.** `eq:cor2i` (the Corollary 2(i) display) is cited by A3 and A5 only (and inside A1).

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
- **THM3** cites [PM] Lemma R-M1 (l.224, 1068, 1154) and [PM] (20 lines), and `[T1]`/`[T1F]` = THM1.md (l.11, 40, 60, 82, 88, 1216, 1222: the setting §1.1, Cor 2(i), and its Lean delta L-Δ5). **THM2, THM4 and THM5 do not cite THM1.md or the Theorem 1 result** (their grep hits for "Theorem 1" are Durrett Theorem 1.7.1 in THM4 l.544-545 and W3-POST Theorem 1 in THM2 l.808).
- Not cited by any other working proof: Lemma D-1.1/D-1.2 (window and range), Propositions S and C of THM1.md Part D (commentary), THM1.md C.3, C.3a, C.6 (internal to THM1; other files that print "C.6" mean their own numbering). **Reverse direction:** THM1.md cites THM2.md at l.12, 38 (setting, [T2] §1.1: the posterior) and, in Part D (commentary, l.528-735) and the tables at l.757-758, 891, 906: [T2] §1.3 Corollary 1 with §1.4 note 8, and Lemmas A.1, A.2, A.4(a),(d),(e), A.5. Part C (l.171-527, the proof of record) has no `[T2]`/THM2 citation (checked by grep), so a renumbering of THM2 Part A lemmas touches THM1 commentary and the l.38 setting sentence, not its proof.

## 4. Lean ledger

Import closure computed from `import SmcBvs.*` lines (exact); lines = `wc -l`. The Theorem 1 mains (`check.sh` MAINS) are `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`, all four in `ThmD/Proof.lean`; the other two MAINS, `thm_th_select` and `cor_fixed_effects`, are Theorem 2 / Corollary 1 (`ThmS/Proof.lean`). The Theorem 1 closure is the import closure of `ThmD/Proof.lean` (the brief's definition).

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

### 4.1 The Theorem 1 closure by directory (per file: TSV `lean_files`; per declaration: TSV `lean_decls`). T1/SH = lines in files only Thm 1 imports / shared with Thm 2; z = zero-reference candidates (count/lines)

| group | files | lines | T1 | SH | decls | z | header title of the group root file |
|---|---|---|---|---|---|---|---|
| Assumptions | 1 | 69 | 0 | 69 | 8 | 0/0 | Assumptions `a:th-gl` … `a:th-bs` |
| Design | 4 | 2342 | 0 | 2342 | 158 | 9/79 | B1: single-coordinate sub-Gaussianity ⇒ `𝓔₁`, `(b)` (probability part  |
| Dist/Dist1 | 6 | 1082 | 609 | 473 | 42 | 1/7 | DIST-1, display (1.1), in the good-event form used by PROOF.md (W3-DIS |
| Dist/LemmaX | 21 | 6301 | 1606 | 4695 | 267 | 2/7 | Lemma X: in-sample exponential core, fixed design (W3-DIST `lemmas/X.m |
| Dist/Transfer | 6 | 1306 | 1306 | 0 | 63 | 1/4 | Lemma T: distribution-free sample-to-population transfer (W3-DIST `wor |
| Hellinger | 2 | 431 | 0 | 431 | 35 | 1/1 | Hellinger distance between joint laws with a common design marginal |
| LinAlg | 8 | 2070 | 0 | 2070 | 184 | 17/150 | Smallest eigenvalue of a real symmetric matrix |
| Model | 2 | 150 | 0 | 150 | 27 | 0/0 | Data sets, sample moments, retained columns, standardisation |
| Posterior | 4 | 759 | 0 | 759 | 61 | 4/38 | The exact posterior |
| Prior | 3 | 474 | 0 | 474 | 39 | 2/23 | The capped `BB(1,p)` prior: [P1] `lem:prior` (a)–(e) |
| Probability | 3 | 1819 | 0 | 1819 | 99 | 7/87 | χ² and Gamma tools (replace the old axioms P1, P2, P4; everything prov |
| Scale | 1 | 349 | 0 | 349 | 37 | 4/17 | L-SCALE: scale reduction (`Theory_work/Dept/wave2/shared/L-SCALE.md` v |
| ThmD | 4 | 542 | 343 | 199 | 11 | 0/0 | Companion to Theorem 1: the threshold `n₀(M)` (HQ ruling Q1, 11-30; PA |

T1-only files (3864 lines): Dist/Dist1 292 (3 decls); Dist/Dist1/Numeric 166 (5 decls); Dist/Dist1/Pointwise 151 (4 decls); Dist/LemmaX 251 (8 decls); Dist/LemmaX/Far 218 (1 decls); Dist/LemmaX/FarAux 282 (13 decls); Dist/LemmaX/Good 621 (28 decls); Dist/LemmaX/SizeTail 234 (3 decls); Dist/Transfer 186 (9 decls); Dist/Transfer/Comb 236 (9 decls); Dist/Transfer/Extend 292 (18 decls); Dist/Transfer/Ghost 163 (9 decls); Dist/Transfer/PropR 271 (12 decls); Dist/Transfer/Rad 158 (6 decls); ThmD/Proof 343 (5 decls).

The Lean docs do not name appendix labels (no `lem:B-*` in `Lean/*.md`); they name the working-proof sources. Mapping to paper units below is **inferred** from the headers, `Lean/STATUS.md` and the TEAM_BRIEF §4 map, not stated by Lean: `Scale/Basic` ↔ `lem:B-scale` (+ `lem:B-score` is `LinAlg/Spectral*`, `Posterior/*`); `Hellinger/Reduction` ↔ `lem:B-hell`; `Design/{B1,B2,LDes,BR}`, `LinAlg/Net`, `Probability/SubExp` ↔ `prop:B-conc` + `lem:B-des`; `Dist/LemmaX/*`, `Prior/Lemmas`, `Probability/{ChiSquare,Gaussian}` ↔ `lem:B-aux-core` and the aux lemmas; `Dist/Transfer*` ↔ `lem:B-aux-transfer`; `Dist/Dist1*` ↔ the assembly of `prop:B-contract` (D12 D.4); `ThmD/{Proof,Numeric,Companion}` ↔ `A1_thm1` Steps 0-5 and `lem:B-window`; there is **no Lean counterpart of Corollary 2(i)** (`CP1_thm1_size.md` L-Δ5: "no Corollary 2 declaration exists") nor of notes 5, 8 and Part D (L-Δ10: "not formalised"). I did not find a Lean declaration named after `lem:B-D-exc` or `lem:B-red`.

### 4.2 Declarations in the Theorem 1 closure and zero-reference candidates

1031 top-level declarations in the 65 closure files (lemma 408, theorem 396, def 211, structure 12, instance 2, abbrev 2). Declaration line ranges are from a text scan of top-level commands (docstring and attributes included), exact up to commentary lines at column 0. A **reference** is a token equal to the full or a partially qualified name, or (counted separately as "dot") a dotted token whose last component is the short name. Counts per file class are in TSV `lean_decls`; "ZERO" = no other declaration anywhere in `Lean/SmcBvs/` (T1, shared, T2-only, and the three loose files) has a token for it.

**Candidate dead code: 48 declarations, 413 lines (2.3% of the closure) have zero textual references outside their own body and are not a `check.sh` main.** Textual evidence only: it ignores `simp`-set membership by attribute, instance resolution, `example`/`#eval` use, and references from `Lean/*.md`; a name that appears in a docstring only is still "zero". I spot-checked eight by `grep -rn` (`Edes_prob_sample5`, `B1_1_upper_centered`, `colProj_unique`, `lem_prior_c`, `lintegral_exp_quad`, `zrow_DX`, `postProb_dH_affine`, `ldes_truth`): all appear only in their own declaration and in comments.

Zero-reference declarations by file (name, lines): **Design/B1**: B1a_one_le (4), B1b_support (6) || **Design/B2**: corrMat_eq_submatrix (5) || **Design/BR**: ldes_truth (23) || **Design/LDes**: zrow_DX (2), Edes_prob_sample5 (24), Edes_truth_iff (4), Edes_prob_data (10), wzs_eq (1) || **Dist/Dist1/Meas**: D1.meas_igDens (7) || **Dist/LemmaX/Good**: LX.slabMean_smul (4) || **Dist/LemmaX/Moment**: LX.one_sub_lam (3) || **Dist/Transfer/Comb**: Transfer.mem_halfFam (4) || **Hellinger/Reduction**: phi_nonneg (1) || **LinAlg/Proj**: dot_self_eq_zero_iff' (1), colProj_unique (18), colProj_mul_A (4), colProj_posSemidef (7) || **LinAlg/Ridge**: ridgeK_inv_mul (2) || **LinAlg/SpectralCore**: McSmooth_eq_ridge (2), Msmooth_eq_resolvent (18), McSmooth_eigenvalues (17), one_sub_Msmooth_ge_one_sub_proj (6), one_sub_Msmooth_ge_inv (19), Qscore_ge_norm (16), one_sub_McSmooth_ge (19), McSmooth_anti_c (7), Msmooth_mono_cols (5) || **LinAlg/SpectralDet**: gapSupp_zero (3), Dfac_empty (4), Dfac_ge_one_sub (2) || **Posterior/ClosedForm**: likG_nonneg (2), marginal_lik_lintegral (14) || **Posterior/Conjugacy**: lem_IGint_lintegral (11) || **Posterior/GaussInt**: lintegral_exp_neg_sq (11) || **Prior/Lemmas**: lem_prior_b (4), lem_prior_c (19) || **Probability/ChiSquare**: GammaMgf.of_map (6) || **Probability/Gaussian**: stdGaussPi_eq_map (6), stdGaussPi_map_smul (11), gaussianReal_one_abs_gt_le (4), lintegral_exp_quad (33) || **Probability/SubExp**: B1_1_upper_centered (14), B1_1_lower_centered (13) || **Scale/Basic**: xcol_affineY (1), Xstd_affineY (2), retained_affineY (1), postProb_dH_affine (13).

I did not investigate why each is unused. Some are documented API: `Design/Basic.lean` (a loose file outside the closure) names `Edes_prob_sample5`, `Edes_prob_data` and `ldes_truth` in its header as the L-DES interface, and `Lean/*.md` may name others. Deleting any of them is a Lean Dept decision (and, since `lake build` compiles every file, deletion saves only lines, not build risk, unless a later edit would otherwise have to repair them).

Declarations in **shared** files that only T1-side files reference (T2 does not use them; moving or trimming them would not touch Thm 2): 19 declarations, 894 lines (TSV `lean_decls`: `file_class=shared` with `refs_*_shared=refs_*_T2only=0`).

### 4.3 Where the Theorem 1 mains sit

| declaration | file:range | lines |
|---|---|---|
| SmcBvs.thm_th_dist_window | ThmD/Proof:42-260 | 219 |
| SmcBvs.thm_th_dist | ThmD/Proof:262-293 | 32 |
| SmcBvs.thm_th_dist_window_density | ThmD/Proof:305-323 | 19 |
| SmcBvs.thm_th_dist_density | ThmD/Proof:325-341 | 17 |

The four mains total 287 lines of the 343 in `ThmD/Proof.lean`. By group: Lemma X (`Dist/LemmaX*`) 6301 lines, Lemma T (`Dist/Transfer*`) 1306, DIST-1 (`Dist/Dist1*`) 1082: together 8689 lines, 49% of the closure, of which 5168 lines sit in files that Theorem 2 also imports (Theorem 2 imports the Lemma X helper files but not Lemma X itself or Lemma T).

## 5. Exact versus approximate, and gaps

- **Exact**: all file line counts; unit partition and ranges; the import closures and their line sums; the page of each located unit start; the counts of `\ref` occurrences per label and group (file:line in the TSV).
- **Approximate**: page fractions and unit pp (±0.1 pp); 22 of 132 unit starts are interpolated (all short prose units); the closure (judged: 270 edges removed by four mechanical rules, then the edges leaving the A1 roots and into the large units reread, **not every edge of every unit**); closure line counts are upper bounds at unit granularity; cited-part strings are regex output.
- **Not resolved by the scripts**: references typed as plain text; `\ref` inside macros (none found); references to main-text labels other than the four listed in 3.3 (16 labels such as `sec:model`, `eq:score` are unresolved because they are defined in `sections/`; they are statements, not proofs); Lean uses of a name through `open ... in` plus an unqualified token that collides with a different declaration of the same short name (flagged by `n_decls_sharing_short_name` in the TSV: this hides dead declarations, so the zero-reference list is a lower bound on that side), and any use that does not spell the name (e.g. `Foo.bar` reached through `open Foo` and the anonymous-constructor or `‹›` notation, or an `@[simp]`/instance attribute) is counted only if the token appears. The reverse error, a declaration listed as dead that is used without its name appearing, is possible but I found none in the eight spot checks.
- **Method gap**: "used by" is based on `\ref` only. Cor 2G (A4) and Cor 3 (A5) may reuse an A0 lemma by re-deriving it; those duplicates are R1 items, not usage. A2 re-proves its own inputs (A2 labels), so a Thm 2 / §A.1 overlap, if any, has to be found by reading, not by references.
- The working-proof matrix (3.4) uses regexes on pin names; hits were read, but a citation by an unusual alias (e.g. "[D]" for `wave2/D/PROOF.md` in COR2G, found) could be missed in another file.
