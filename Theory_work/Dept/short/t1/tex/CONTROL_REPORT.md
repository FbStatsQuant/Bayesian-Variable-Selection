# Team T1 Control Report — Shortening Wave (Controller NC)

- **Generated:** 2026-12-08 23:28 CST
- **Checkout:** `C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-dc7ed3d6-e1720ca4a590bfb4` (branch `dept/theory-t1-short`)
- **Scope:** Mechanical control checks 1–9 and source-range duplication check across the five finished units (`T1_core`, `T1_contraction` + `T1_alt_E2`, `T1_design`, `T1_scale_hell`, `T1_thm1`). No mathematical or proof review performed.
- **Snapshot of `T1_thm1` when read/checked:**
  - `T1_thm1.tex`: **16,429 bytes**, 222 lines, mtime `2026-12-08 23:18:09 CST` (unchanged across the audit window).
  - `T1_thm1.notes.md`: **21,330 bytes**, 233 lines, mtime `2026-12-08 23:21:07 CST` (updated during the audit window to record the final 4-page compile result; final version verified).
- **Ruleset applied:** `WRITER_RULES.md` as superseded by `STATE.md` UPDATES (R3 hold **lifted**: unit noise and $\kappa_0=\frac12$ in `lem:B-aux-core` and `prop:B-contract`; `T1_thm1.tex` in `A1_thm1.tex` notation, the other four units in §A.1 notation; `JOINT_CELL.md` §9 constraints binding).

---

## Status Board

| Unit | State | Pages (`measure.py`) | FAIL count | Top two flags |
|---|---|---:|---:|---|
| `T1_core` | FINISHED | 5 (0 errs w/ shim; 2 errs bare) | 0 | 1. **NOTE (Check 1):** Uses `definition` env; bare `measure.py` gives 2 errors (0 errors with `A0_preliminaries.tex` l.7–17 shim). 2. **NOTE (Check 2/8):** Dropped `def:B-fd` in favour of `T1s:def-fd` (`T1_core.tex:11`); leaves `T1_contraction.tex:50` dangling in the 5-unit build. |
| `T1_contraction` (+ `T1_alt_E2`) | FINISHED | 3 (+ 1 alt) | **1** | 1. **FAIL (Check 8):** `T1_contraction.tex:50` cites `\ref{def:B-fd}`, which `T1_core.tex:11` renamed to `T1s:def-fd` (undefined when the 5 units compile together). 2. **NOTE (Check 8):** `T1_alt_E2.tex:19` cites internal proof step `(2c)` of `lem:B-aux-core` (`T1_core.tex:151`, valid today but fragile if core steps renumber). |
| `T1_design` | FINISHED | 6 | 0 | 1. **NOTE (Check 2):** `sec:B-design` (`A0e_design.tex:3`) is intentionally unplaced (`T1_design.notes.md:95–97`); assembler must place it on the section heading. 2. **NOTE (Check 8):** `T1_design.tex:245` cites `rem:th-thresholds` (`A0a_setting.tex:129`), which sits inside T2's deletion range `A0a_setting.tex:89–161` and must be preserved. |
| `T1_scale_hell` | FINISHED | 3 | 0 | 1. **NOTE (Check 2):** Dropped `eq:B-hell-affine` (`A0c_tools.tex:180`, unused outside its own proof; documented in `T1_scale_hell.notes.md:69`). 2. None (cleanest unit across all 9 checks). |
| `T1_thm1` | FINISHED | 4 | 0 | 1. **NOTE (Check 8 / assembly):** Dropped `A1:lem:dep` (inlined into `A1:sec:const`, l.64–68), still cited by `T1_moved_to_appB.tex:10` (flagged in both files' notes for assembly). 2. **NOTE (Check 2/6):** `T1_thm1.notes.md:4–5` cites `A0a_setting.tex l.75–90` (l.89–90 is T2's `sec:theory-selection`; actual range is l.75–87). |
| **Combined 5 units (+ shim)** | — | **19** (sum of standalone: 21) | **1** | **0 errors, 0 duplicate labels**; 15 unique undefined refs (6 main-text, 7 untouched §A.1 tools, 1 `rem:th-thresholds`, **1 broken internal link `def:B-fd`**). |

---

## Duplication Check (Source Line Ranges)

Checked mechanically across all five units' source line ranges (plus `T1_moved_to_appB.tex` = `A1_thm1.tex:456–547`):

| Source file | Claimed ranges by unit | Overlap count |
|---|---|---:|
| `A0c_tools.tex` | `127–291` (`T1_scale_hell`), `292–315` (`T1_design`) | 0 |
| `A0d_cited.tex` | `18–25, 48–74` (`T1_core`), `75–122` (`T1_design`), `123–159` (`T1_contraction`) | 0 |
| `A0e_design.tex` | `1–89` (`T1_design`) | 0 |
| `A0f_proof_D.tex` | `1–216` (`T1_thm1`) | 0 |
| `A0i_cited_proofs.tex` | `18–48, 203–401` (`T1_design`), `141–160, 402–683` (`T1_core`), `684–814` (`T1_contraction`) | 0 |
| `A1_thm1.tex` | `1–455` (`T1_thm1`), `456–547` (`T1_moved_to_appB.tex`) | 0 |
| `A0a_setting.tex` | `75–87` (`T1_thm1`, `thm:th-dist` statement; note `T1_thm1.notes.md:5` writes `75–90`) | 0 |

**Verdict:** **PASS** — 0 overlapping source lines across all five units (and `T1_moved_to_appB.tex`).

---

## Check 1: Builds (`measure.py`)

Command run from repo root: `python Theory_work/Dept/short/t1/tex/measure.py Theory_work/Dept/short/t1/tex/<unit>.tex`, plus shim test (`A0_preliminaries.tex` l.7–17) for `T1_core.tex` and for all five units combined. Every undefined reference was checked against all `.tex` files in `Manuscript/jrssb_draft/appendix/`, `Manuscript/jrssb_draft/sections/`, and `Theory_work/Dept/short/t1/tex/`.

| Unit | Pages | Errors | Undef ref occurrences (unique) | Unique undefined labels | Missing from appendix & units (but in main `sections/`) | Missing everywhere (typo / dropped) | Verdict |
|---|---:|---:|---:|---|---|---|---|
| `T1_core.tex` (bare `measure.py`) | 5 | 2 | 19 (7) | `lem:B-aux-chi`, `lem:B-aux-det`, `lem:B-aux-mix`, `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-score`, `sec:model` | `sec:model` (`sections/02_model_method.tex:5`) | none | **NOTE** (bare errors: `Environment definition undefined` and `\begin{document} ended by \end{definition}`) |
| `T1_core.tex` (with `A0_preliminaries` l.7–17 shim) | 5 | **0** | 19 (7) | same 7 | `sec:model` (`sections/02_model_method.tex:5`) | none | **PASS** |
| `T1_contraction.tex` | 3 | **0** | 12 (6) | `def:B-fd`, `eq:th-dens`, `lem:B-aux-core`, `lem:B-hell`, `lem:B-scale`, `lem:B-score` | none | none (`def:B-fd` exists in `A0d_cited.tex:48`, flagged in Check 8) | **PASS** |
| `T1_alt_E2.tex` (uncounted) | 1 | **0** | 4 (3) | `lem:B-aux-core`, `lem:B-hell`, `prop:B-conc` | none | none | **PASS** |
| `T1_design.tex` | 6 | **0** | 3 (3) | `lem:B-scale`, `lem:B-score`, `rem:th-thresholds` | none | none (`rem:th-thresholds` at `A0a_setting.tex:129`) | **PASS** |
| `T1_scale_hell.tex` | 3 | **0** | 6 (3) | `eq:standardise`, `eq:th-dens`, `lem:B-score` | `eq:standardise` (`sections/02_model_method.tex:61`) | none | **PASS** |
| `T1_thm1.tex` | 4 | **0** | 43 (13) | `cor:many`, `eq:B-aux-CX`, `eq:B-aux-nX`, `eq:B-contract`, `eq:cor2i`, `eq:thm1`, `lem:B-aux-core`, `lem:B-des`, `lem:B-scale`, `lem:B-window`, `prop:B-contract`, `sec:model`, `thm:dist` | `cor:many` (`04_main_results.tex:167`), `eq:cor2i` (`04_main_results.tex:176`), `eq:thm1` (`04_main_results.tex:27`), `sec:model` (`02_model_method.tex:5`), `thm:dist` (`04_main_results.tex:23`) | none | **PASS** |
| **Combined 5 units + shim** | **19** | **0** | 50 (15) | `cor:many`, **`def:B-fd`**, `eq:cor2i`, `eq:standardise`, `eq:th-dens`, `eq:thm1`, `lem:B-aux-chi`, `lem:B-aux-det`, `lem:B-aux-mix`, `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-score`, `rem:th-thresholds`, `sec:model`, `thm:dist` | 6 main-text labels above | **0** nonexistent; **`def:B-fd`** unresolved internally (Check 8 FAIL) | **PASS** (build); see Check 8 |

- **Zero** undefined references to a label that exists in neither the manuscript (`appendix/` + `sections/`) nor the units.
- **Zero** multiply-defined labels in the combined 5-unit build.

---

## Check 2: Labels

Every `\label{...}` in each unit's source range was checked against the unit and its `.notes.md`, and all labels across all five units were checked for uniqueness and `T1s:` prefix on new labels.

| Unit | Kept labels (src -> unit) | Dropped / unplaced labels (documented in notes?) | New labels (`T1s:` prefix?) | Verdict |
|---|---|---|---|---|
| `T1_core` | `lem:B-aux-ridge` (`A0i:141` -> `:28`), `eq:B-aux-CX` (`A0i:411` -> `:52`), `eq:B-aux-nX` (`A0i:428` -> `:66`), `eq:B-aux-sandwich` (`A0i:435` -> `:73`), `lem:B-aux-core` (`A0i:442` -> `:80`) | `def:B-fd` (`A0d:48`) — **DOCUMENTED** in `T1_core.notes.md:86–88` ("Not carried: `def:B-fd` (it stays with Theorem 2's full definition in A0d); redirect needed") | `T1s:def-fd` (`:11`, OK), `T1s:mn` (`:23`, OK) | **PASS** (NOTE on `def:B-fd` split -> Check 8) |
| `T1_contraction` (+ `T1_alt_E2`) | `lem:B-aux-transfer` (`A0i:684` -> `:1`), `prop:B-contract` (`A0d:130` -> `:53`), `eq:B-contract` (`A0d:134` -> `:59`) | none | none (`T1_alt_E2` has 0 labels) | **PASS** |
| `T1_design` | `lem:B-aux-subg` (`A0i:18` -> `:22`), `prop:B-conc` (`A0d:97` -> `:53`), `eq:B-aux-zeta` (`A0i:206` -> `:82`), `eq:B-aux-signal` (`A0i:235` -> `:105`), `eq:B-aux-E2` (`A0i:278` -> `:135`), `eq:B-aux-dom` (`A0i:289` -> `:146`), `eq:B-aux-onedir` (`A0i:319` -> `:173`), `eq:B-aux-centred` (`A0i:365` -> `:215`), `lem:B-window` (`A0c:292` -> `:241`), `lem:B-des` (`A0e:18` -> `:269`) | `sec:B-design` (`A0e:3`) — **DOCUMENTED** in `T1_design.notes.md:95–97` ("Not placed by this unit; assembler must put it on the heading of the section that holds `lem:B-des`") | none | **PASS** (NOTE on `sec:B-design` placement at assembly) |
| `T1_scale_hell` | `lem:B-scale` (`A0c:141` -> `:13`), `lem:B-hell` (`A0c:213` -> `:71`) | `eq:B-hell-affine` (`A0c:180`) — **DOCUMENTED** in `T1_scale_hell.notes.md:22, 58–59, 69` (unused outside its own proof) | none | **PASS** |
| `T1_thm1` | `app:thm1` (`A1:7` -> `:7`), `A1:sec:conv` (`A1:21` -> `:14`), `A1:sec:const` (`A1:152` -> `:37`), `A1:eq:consts` (`A1:163` -> `:51`), `A1:eq:arith` (`A1:191` -> `:71`), `A1:sec:proof` (`A1:258` -> `:76`), `A1:sec:compl` (`A1:378` -> `:149`), `A1:lem:uniq` (`A1:387` -> `:167`), `A1:sec:cor` (`A1:425` -> `:197`) | All 15 dropped labels **DOCUMENTED** in `T1_thm1.notes.md:101–104`: `A1:sec:inputs` (`A1:47`), `A1:eq:C2` (`A1:135`), `A1:lem:dep` (`A1:175`), `A1:sec:support` (`A1:198`), `A1:lem:support` (`A1:200`), `A1:eq:C4` (`A1:216`), `A1:sec:joint` (`A1:222`), `A1:lem:joint` (`A1:224`), `A1:eq:C5` (`A1:324`), `sec:B-proof-D` (`A0f:3`), `eq:B-D-constants` (`A0f:33`), `lem:B-D-exc` (`A0f:81`), `prop:B-D-explicit` (`A0f:133`), `rem:B-D-as` (`A0f:209`), plus `thm:th-dist` (`A0a:75`) | `T1s:null` (`:120`, OK), `T1s:density` (`:151`, OK) | **PASS** (NOTE: `T1_thm1.notes.md:4–5` writes `A0a_setting.tex l.75–90`, which includes `sec:theory-selection` at `A0a:89`; actual `thm:th-dist` range is `l.75–87`) |

- **Silently dropped labels:** 0 (0 FAILs).
- **New labels not starting with `T1s:`:** 0 (0 NOTEs).
- **Duplicate labels across the 5 units:** 0 (0 FAILs).

---

## Check 3: Lettering

Every lettered lemma, proposition, and definition in the source ranges was extracted and compared in order against the new statements:

| Unit | Statement | Source letters (in order) | Unit letters (in order) | Verdict |
|---|---|---|---|---|
| `T1_core` | `T1s:def-fd` (from `def:B-fd`, `A0d:48` -> `T1_core:11`) | `(E; \mathsf B)`, `(C; \mathsf B')`, `(ND; c_D,m)` [T2-only `(F_\lambda)`, `(F_w)`, `(BM)` out of scope per `STATE.md:243–245`] | `(E; \mathsf B)`, `(C; \mathsf B')`, `(ND; c_D,m)` | **PASS** |
| `T1_core` | `lem:B-aux-ridge` (`A0i:141` -> `T1_core:28`) | `(a)`, `(b)` | `(a)`, `(b)` | **PASS** |
| `T1_core` | `lem:B-aux-core` (`A0i:442` -> `T1_core:80`) | unlettered statement (proof keeps `(G1)`–`(G3)`, `(2a)`–`(2c)`, Steps 1–7 in order) | unlettered statement (proof keeps `(G1)`–`(G3)`, `(2a)`–`(2c)`, Steps 1–7 in order) | **PASS** |
| `T1_contraction` | `lem:B-aux-transfer` (`A0i:684` -> `T1_contraction:1`) | unlettered | unlettered | **PASS** |
| `T1_contraction` | `prop:B-contract` (`A0d:130` -> `T1_contraction:53`) | 4 unlettered bullets ($\mathcal E^{\rm if}_t, \mathcal E^{\rm tr}_t, \mathcal E^{\rm int}_t, \mathcal E^{\rm post}_t$) | 4 unlettered bullets (identical order) | **PASS** |
| `T1_design` | `lem:B-aux-subg` (`A0i:18` -> `T1_design:22`) | `(i)`, `(ii)`, `(iii)`, `(iv)` | `(i)`, `(ii)`, `(iii)`, `(iv)` | **PASS** |
| `T1_design` | `prop:B-conc` (`A0d:97` -> `T1_design:53`) | `(a)`, `(b)`, `(c)`, `(d)`, `(e)`, `(f)`, `(g)` | `(a)`, `(b)`, `(c)`, `(d)`, `(e)`, `(f)`, `(g)` | **PASS** |
| `T1_design` | `lem:B-window` (`A0c:292` -> `T1_design:241`) | `(a)`, `(b)` | `(a)`, `(b)` | **PASS** |
| `T1_design` | `lem:B-des` (`A0e:18` -> `T1_design:269`) | `(P)`, `(P^+)`, `(i)`, `(ii)`, `(iii)`, `(iv)`, `(v)` -> `(DG)`, `(ND)`, `(W)` | `(P)`, `(P^+)`, `(i)`, `(ii)`, `(iii)`, `(iv)` [with prose alias `(iv)'`], `(v)` -> `(DG)`, `(ND)`, `(W)` | **PASS** |
| `T1_scale_hell` | `lem:B-scale` (`A0c:141` -> `T1_scale_hell:13`) | `(a)`, `(b)`, `(c)`, `(d)`, `(e)`, `(f)` | `(a)`, `(b)`, `(c)`, `(d)`, `(e)`, `(f)` | **PASS** |
| `T1_scale_hell` | `lem:B-hell` (`A0c:213` -> `T1_scale_hell:71`) | `(a)`, `(b)` | `(a)`, `(b)` | **PASS** |
| `T1_thm1` | `A1:lem:uniq` (`A1:387` -> `T1_thm1:167`), `T1s:density` (`T1_thm1:151`) | unlettered (`lem:B-D-exc` `(a)`–`(c3)` intentionally inlined into Step 5 per HQ ruling D1/R1; proof keeps Steps 0–5, `(\alpha)`, `(\beta)`, Cor 2(i) items `1`, `2(a)`–`(d)`, `3`) | unlettered (all proof steps/items intact) | **PASS** |

---

## Check 4: Numbers (Neutral Diff for Reviewers)

Extracted all integers $\ge 3$, decimals, scientific notation (`10^{-5}`), numeric fractions (`\frac`, `\tfrac`, and slash fractions), and affine expressions in $A$ (excluding layout dimensions, citation years, assumption/step/section/symbol indices). Listed neutrally with exact file:line locations.

### `T1_core`
- **Matched (36 tokens):** `0.01`, `0.59`, `1.17`, `1/2`, `1/4`, `1/8`, `1/11`, `1/22`, `10`, `11`, `11/10`, `12`, `12/11`, `16`, `22`, `24`, `24/11`, `3`, `32`, `34`, `3A+5`, `4`, `48`, `4A+1`, `4A+2`, `5`, `52`, `6`, `7`, `71`, `8`, `8A+2`, `8A+3`, `8A+4`, `A+1`, `A+2`.
- **Present in source, absent from unit (1):**
  - `2A+1`: `A0d_cited.tex:49` (`j_0=\lceil(2A+1)\sz\rceil+1`, T2-only definition inside `def:B-fd`).
- **Present in unit, absent from source (0):** none.

### `T1_contraction`
- **Matched (11 tokens):** `1/2`, `16`, `3`, `32`, `33`, `34`, `4`, `7`, `8`, `A+4`, `A+7`.
- **Present in source, absent from unit (0):** none.
- **Present in unit, absent from source (0):** none.

### `T1_design`
- **Matched (38 tokens):** `0.158`, `0.54`, `0.736`, `0.894`, `1/10`, `1/2`, `1/20`, `1/4`, `1/576`, `1/6400`, `10`, `10^{-5}`, `128`, `16`, `192`, `2/9`, `20`, `21`, `21/20`, `3`, `3/2`, `3/4`, `384`, `4`, `4/3`, `4/5`, `5`, `512`, `576`, `64`, `640`, `6400`, `7.79`, `768`, `8`, `8.79`, `9`, `96`.
- **Present in source, absent from unit (0):** none.
- **Present in unit, absent from source (0):** none.

### `T1_scale_hell`
- **Matched (4 tokens):** `1/2`, `1/4`, `3`, `4`.
- **Present in source, absent from unit (0):** none.
- **Present in unit, absent from source (0):** none.

### `T1_thm1`
- **Matched (10 tokens):** `1/2`, `10`, `16`, `3`, `33`, `4`, `5`, `6`, `8`, `A+2`.
- **Present in source, absent from unit (9):**
  - `0.01`: `A0f_proof_D.tex:31` (and `A0a_setting.tex:77`; "$a_0=b_0=0.01$ are fixed"; remains in `T1_core.tex:186` and main model section).
  - `1/576`, `576`, `10^{-5}`: `A1_thm1.tex:69` (inside deleted `(I-3)` restatement of `prop:B-conc`/`lem:B-des`; live in `T1_design.tex:13`).
  - `32`: `A1_thm1.tex:103, 108, 238, 239, 241, 242, 255` (inside deleted `(I-4)` and `A1:lem:joint`; live in `T1_core.tex:83`, `T1_contraction.tex:79, 118, 127`).
  - `34`, `7`, `A+7`: `A1_thm1.tex:110` (`C_T:=4[34(A+7)+8]` inside deleted `(I-4)(c)`; lives in `T1_contraction.tex:56`).
  - `A+1`: `A1_thm1.tex:92, 121` (`M_0^{(k)}\ge\max\{16,(A+1)k\}` inside deleted `(I-4)` and `\todo`; lives in `T1_core.tex:60`).
  - *(Note: `0.17`, `0.30`, `0.45` at `A1_thm1.tex:361` were `\textwidth` column widths of the deleted assumption table, not mathematical constants.)*
- **Present in unit, absent from source (0):** none.

---

## Check 5: Rules

| Check | `T1_core` | `T1_contraction` (+ `T1_alt_E2`) | `T1_design` | `T1_scale_hell` | `T1_thm1` |
|---|---|---|---|---|---|
| `\todo` | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) |
| Forbidden phrases (`it can be shown`, `clearly`, `obviously`, `one checks`, `it is easy`) + near-misses (`easy to`, `is clear`, `clear that`, `trivial`, `straightforward`, `we omit`, `left to the reader`) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) |
| Citations of the 16 labels removed tonight (code or comments) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) | 0 hits (**PASS**) |
| Surviving `\kappa_0` (outside `$\kappa_0=\frac12$`) | 0 hits (**PASS**) | 0 hits (**PASS**) | N/A | N/A | N/A |
| Surviving "general noise variance" paragraph / `\sigs` | 0 hits (**PASS**) | 0 hits (**PASS**) | N/A | N/A | N/A |
| Pointwise step = 1 paragraph w/ run-in head + `T1_alt_E2.tex` exists | N/A | **PASS** (`T1_contraction.tex:107–124`, `\emph{The pointwise bound.}`, 18 lines, single paragraph; `T1_alt_E2.tex` exists, 31 lines) | N/A | N/A | N/A |
| `$M=1$` remark present; `lem:B-des` for general $q$; `lem:B-aux-subg` (i)–(iv) | N/A | N/A | **PASS** (`l.326–327` + `l.263–264`; `l.270` `let $q\ge1$ be an integer`; `l.25–32` `(i)`–`(iv)`) | N/A | N/A |
| Notation split (§A.1 macros in 4 units; `A1` macros in `T1_thm1`) | 0 A1-macro hits (**PASS**) | 0 A1-macro hits (**PASS**) | 0 A1-macro hits (**PASS**) | 0 A1-macro hits (**PASS**) | 0 §A.1-macro hits (**PASS**) |

---

## Check 6: Notes Completeness

| Unit notes file | (a) Correspondence table (rows; covers all source landmarks?) | (b) Lines before/after | (c) Removals w/ reasons | (d) Labels kept/dropped/created | (e) Doubts | Verdict |
|---|---|---:|---|---|---|---|
| `T1_core.notes.md` (104 l.) | Yes (`l.21–49`, 22 rows; all landmarks covered; **NOTE**: `lem:B-aux-ridge` (a),(b) and `(E),(C),(ND)` grouped in statement rows rather than separate rows per letter) | Yes (`l.51–70`) | Yes (`l.72–81`) | Yes (`l.83–91`) | Yes (`l.93–104`) | **PASS** |
| `T1_contraction.notes.md` (108 l.) | Yes (`l.11–34`, 20 rows; all landmarks + `T1_alt_E2` covered) | Yes (`l.36–47`) | Yes (`l.49–56`) | Yes (`l.58–62`) | Yes (`l.64–79`) + §(f) alt unit | **PASS** |
| `T1_design.notes.md` (173 l.) | Yes (`l.19–63`, 39 rows; every lettered item & step has its own row) | Yes (`l.65–78`) | Yes (`l.80–88`) | Yes (`l.90–98`) | Yes (`l.100–119`) + §§(f)–(h) | **PASS** |
| `T1_scale_hell.notes.md` (113 l.) | Yes (`l.8–33`, 22 rows; every lettered item & proof part has its own row) | Yes (`l.35–51`) | Yes (`l.53–64`) | Yes (`l.66–71`) | Yes (`l.107–113`) + §(e) citations | **PASS** |
| `T1_thm1.notes.md` (233 l.) | Yes (`l.14–45`, 26 rows; all landmarks covered; **NOTE**: `l.4–5` writes `A0a_setting.tex l.75–90` instead of `l.75–87`) | Yes (`l.47–60`) | Yes (`l.81–93`) | Yes (`l.95–134`, incl. symbol table) | Yes (`l.136–170`) + §§(f)–(g), Compile (`l.230–233`) | **PASS** |

---

## Check 7: Length (Non-Blank, Non-Comment TeX Lines)

| Unit | Source nbnc (raw) | Unit nbnc (raw) | Delta nbnc (%) | Notes |
|---|---:|---:|---:|---|
| `T1_core` | 316 (337) | 281 (301) | −35 (−11.1%) | Excl. 10 T2-only nbnc lines at `A0d:57–66, 73–74`: 306 -> 281 (−25, −8.2%). |
| `T1_contraction` | 154 (168) | 125 (138) | −29 (−18.8%) | `T1_alt_E2.tex` (uncounted): 18 nbnc (31 raw). |
| `T1_design` | 365 (391) | 302 (327) | −63 (−17.3%) | — |
| `T1_scale_hell` | 155 (165) | 134 (137) | −21 (−13.5%) | — |
| `T1_thm1` | 610 (671) | 194 (222) | −416 (−68.2%) | Incl. `A0a_setting.tex:75–87` (+13 nbnc): 623 -> 194 (−429, −68.9%). |
| **Total (5 units)** | **1,600 (1,732)** | **1,036 (1,125)** | **−564 (−35.2%)** | In-scope adjusted (minus 10 T2 lines, plus 13 `A0a` lines): **1,603 -> 1,036 (−567, −35.4%)**. |

---

## Check 8: Cross-Unit Consistency

### 8.1 Cross-unit `\ref` / `\eqref` and letter citations
- **FAIL — `T1_contraction.tex:50` cites `Definition~\ref{def:B-fd}`:**
  `T1_core.tex:11` rewrote the T1 portion of `def:B-fd` (`(E)`, `(C)`, `(ND)` and $m_n(t)$) under `\label{T1s:def-fd}` and intentionally omitted `def:B-fd` (`T1_core.notes.md:86–88`), leaving `def:B-fd` in `A0d_cited.tex` for T2. Consequently, `def:B-fd` does NOT exist in `T1_core.tex` and is the **only** broken internal reference in the combined 5-unit build (Check 1). Furthermore, T2 is removing the selection branch of `A0d_cited.tex`. **Fix needed by lead:** either keep/alias `def:B-fd` on `T1_core.tex:11` or update `T1_contraction.tex:50` (and other T1 consumers) to `T1s:def-fd`.
- **All other cross-unit citations resolve to existing labels and matching item letters (PASS):**
  - `T1_contraction.tex` -> `lem:B-aux-core` (`l.54, 86, 91, 104` -> `T1_core.tex:80`); `lem:B-hell`(a),(b) (`l.109, 113` -> `T1_scale_hell.tex:74, 83`); `lem:B-scale`(f) (`l.131` -> `T1_scale_hell.tex:28`).
  - `T1_alt_E2.tex` -> `lem:B-hell`(a),(b) (`l.16, 25` -> `T1_scale_hell.tex:74, 83`); `lem:B-aux-core` step `(2c)` (`l.19–20` -> `T1_core.tex:151`, **NOTE**: depends on internal proof step label `(2c)`); `prop:B-conc`(g) (`l.20` -> `T1_design.tex:74`).
  - `T1_design.tex` -> `lem:B-scale` (`l.293` -> `T1_scale_hell.tex:13`).
  - `T1_thm1.tex` -> `lem:B-aux-core` (`l.44, 49` -> `T1_core.tex:80`); `eq:B-aux-CX`, `eq:B-aux-nX` (`l.48` -> `T1_core.tex:52, 66`); `prop:B-contract`, `eq:B-contract` (`l.9, 30, 31, 33, 43, 64, 97, 100, 117` -> `T1_contraction.tex:53, 59`); `lem:B-des` (P), (P$^+$), (i), (iv), (v)(W) (`l.10, 39, 60, 93, 104, 106–107, 111–113, 138` -> `T1_design.tex:269, 272, 276, 283, 290, 296, 301`, note `T1_thm1.tex:113` checks $0\le t\le M\log n$, matching `T1_design.tex:301`); `lem:B-window`(a),(b) (`l.60, 82` -> `T1_design.tex:244, 249`); `lem:B-scale` (d),(e),(f) (`l.85–86, 91` -> `T1_scale_hell.tex:22, 24, 28`).
- **Assembly-level NOTEs (outside the 5-unit internal links):**
  - `T1_design.tex:245` cites `rem:th-thresholds` (`A0a_setting.tex:129`), which lies inside T2's deletion range (`A0a_setting.tex:89–161`); ensure T2 preserves it.
  - `T1_moved_to_appB.tex:10` cites `Lemma~\ref{A1:lem:dep}`, which `T1_thm1.tex` dropped (inlined into `A1:sec:const`, `l.64–68`); already noted in `T1_moved_to_appB.tex:3` and `T1_thm1.notes.md:191`.

### 8.2 Events, constants, and support symbols across `T1_core`, `T1_contraction`, `T1_thm1` (two notations)

| Role | `T1_core.tex` (§A.1 notation) | `T1_contraction.tex` (§A.1 notation) | `T1_thm1.tex` (`A1` notation) | Status |
|---|---|---|---|---|
| Event 1 (fixed-design conditions) | `(E; \mathsf B), (C; \mathsf B'), (ND; c_D, m_n(t))` (`:14–20, 82`) | $\mathcal E^{\rm if}_t$ (`:67`) | $G_t$ (`:32, 114, 116`) | **PASS** (same order & definition) |
| Event 2 (transfer, design-only, $\le e^{-t}$) | — | $\mathcal E^{\rm tr}_t$ (`:68, 80`) | $\mathcal T_{1,t}$ (`:32, 117`) | **PASS** |
| Event 3 (intercept, $\bar\varepsilon^2\le 2t/n$, $\le 2e^{-t}$) | — | $\mathcal E^{\rm int}_t$ (`:69`) | $\mathcal I_t$ (`:32, 118`) | **PASS** |
| Event 4 (posterior, $\P^*(\text{E1}\cap\text{E4}^c)\le 2e^{-t/2}$) | $\Pi(\mathcal U_t)\le e^{-t/2}$ (`:88`) | $\mathcal E^{\rm post}_t$ (`:71, 92`) | $\mathcal H_t$ (`:32, 118`) | **PASS** |
| Good event (intersection of 1–4) | — | $\mathcal E^{\rm if}_t\cap\mathcal E^{\rm tr}_t\cap\mathcal E^{\rm int}_t\cap\mathcal E^{\rm post}_t$ (`:73`) | $\mathcal G:=G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$ (`:116`) | **PASS** |
| Contraction exponent | $\frac12$ (`:88`) | $c_{\rm ct}:=\frac12$ (`:55`) | $c_\star:=\frac12$ (`:41, 43`) | **PASS** |
| Radius constant | $C_X$ (`:58`) | $C_{\rm ct}:=(C_X^2+C_X/2+1+C_T)^{1/2}$ (`:56`) | $C_\star$ (`:41, 43, 47`) | **PASS** |
| Size-slack constant | $32$ in $j_t$ (`:83`) | $C'_{\rm ct}:=33$ (`:55`) | $C'_\star:=33$ (`:41, 43`) | **PASS** |
| Level floor | $M_X$ (`:60`) | $M_{\rm ct}:=M_X$ (`:56`) | $M_{0\star}$ (`:41, 43, 47`) | **PASS** |
| Sample-size onset | $n_X$ (`:64–69`) | $n_{\rm ct}:=n_X$ (`:56`) | $n_{0\star}$ (`:41, 43, 47`) | **PASS** |
| Transfer constant | not defined here (per `T1_core.notes.md:102`) | $C_T:=4[34(A+7)+8]$ (`:56, 121`) | $C_T$ cited via `prop:B-contract` (`:47`) | **PASS** |
| Population support size | $\bar s$ (upper bound, `:50, 82`) | $\sz:=\abs{\supp\bstar}$ (`:46, 48, 61`) | $s_0:=\abs{\supp\bstar}\le s$ (`:23, 29, 44`) | **PASS** |
| Retained support size | $\sz:=\abs{\supp\vartheta^*}$ (fixed design, `:5`) | $r:=\abs{\supp\vartheta^*}=\abs{R\cap\supp\bstar}\le\sz$ (`:48, 91, 126`) | $s_0^{\rm ret}\le s_0\le s$ (`:30, 102`) | **PASS** |
| Parameter tuple wording | $(\bar s, A, \mathsf B, \mathsf B')$ for $C_X,M_X$; $(\bar s, A, \mathsf B, \mathsf B', c_D)$ for $n_X$ (`:70–71`) | $(\sz, A, \mathsf B, \mathsf B', c_D)$ (`:57`, calling core at $\bar s=\sz$, $\min\{c_D,1\}$) | $(\bar s, A, \mathsf B, \mathsf B', c_D)$ (`:64`, noting $C_X$ has no $\bar s$ at `:47` and setting $\bar s=s$ at `:44`) | **PASS** (**NOTE**: minor symbol wording `(\bar s,...)` in `T1_thm1:64` vs `(\sz,...)` in `T1_contraction:57`; mathematically aligned via $\bar s=\sz$) |

### 8.3 Bad-set centring (`prop:B-contract` vs `T1_thm1` Step 3)
- `T1_contraction.tex:61`: $\abs S > \sz + C'_{\rm ct} t/\log n$, where $\sz = \abs{\supp\bstar}$ is the **population** support size (`l.46, 48`), and `l.126–127` explicitly passes from retained size $r\le\sz$ to $\sz$.
- `T1_thm1.tex:23, 29–30, 99–102`: $B_n$ has $\abs S > s_0 + C_1 M$, where $s_0 = \abs{\supp\bstar}$ is the **population** support size, and Step 3 (`l.100–102`) matches it directly to `eq:B-contract` at the same centre $s_0$.
- **Verdict:** **PASS** — both are centred at the **population** support size.

---

## Check 9: `JOINT_CELL.md` §9 Compliance

| `JOINT_CELL.md` §9 item | Constraint | Owning unit & line evidence | Verdict |
|---|---|---|---|
| `lem:B-scale` | General deterministic $(a_\circ,\sigma_\circ)$; letters (a)–(f); (e) the only item under A1 (non-Gaussian law allowed elsewhere); unit-noise R3 does not reach this lemma | `T1_scale_hell.tex:2` (deterministic $(a_\circ,\sigma_\circ)$), `:13–33` (label + letters (a)–(f) at `:16,18,20,22,24,28`; A1 only in (e) at `:24`; proofs `:36–60, 65–66` use no law; unit noise only in closing remark `:31–32`) | **PASS** |
| `lem:B-hell`(a) | General-target form: any $\Px$, Borel $\mu^\dagger$, $\sigma_\dagger^2>0$, "for every data set" | `T1_scale_hell.tex:71, 74–82` (`any law \Px` `:74`, `Borel` `:74`, `\sigma_\dagger^2>0` `:75`, `For every data set` `:76`, proof `:121–122`) | **PASS** |
| `lem:B-des` | General integer window $q\ge1$; events $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),\mathcal E^+_{\rm des}(q)$ by name for deterministic $\beta^*$, no response law in statement; items (i), (iii), (iv), (v)(DG) lettered as now; (P$^+$) at $q_n(1)$ with $n_B, c_2$; exact values $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$; remark "$M=1$ is always admissible" | `T1_design.tex:7–18` (4 events by name, deterministic $\bstar$ at `:14`), `:13, 70, 266` (exact $g_0, c_D, M_E, M_C$), `:269–305` (label, general $q\ge1$ at `:270`, deterministic $\bstar$ at `:276`, no response law; (P),(P$^+$) with $n_B, c_2$ at `:272–279`; (i) `:283–285`, (iii) `:288–289`, (iv)/(iv)$'$ `:290–295`, (v)(DG) `:296–299`), `:326–327` (`$M=1$ is always admissible`) | **PASS** |
| `lem:B-aux-subg`(iv) | Keep item (iv) (C2G request answered YES, `JOINT_CELL.md:149`) | `T1_design.tex:22, 29–31` (statement) and `:44–50` (proof) | **PASS** |
| `lem:B-aux-ridge` | Keep label and letters (a), (b) usable at $c=1$ (`JOINT_CELL.md:139, 153–154`) | `T1_core.tex:28–39` (`c>0` at `:29`, `\mathsf M^{(1)}_T=\mathsf M_T` at `:31`, `(a)` `:33–34`, `(b)` `:35–37`) | **PASS** |
| `Theorem 1` | Explicit-constant form ($M_0, c_H, n_0(M)$); size clause inside the same event as the density clause; "Step 1"; proof's design events at level 1 | `T1_thm1.tex:51–62` (`A1:eq:consts` & `n_0(M)`), `:23` (`B_n` combines both clauses), `:85–93` (`\textbf{Step 1 (scale).}`), `:34, 104–114` (`\mathcal E^+_{\rm des}(q_n(M))` via `lem:B-des`, $1\le M\le\sqrt n/\log n$, with $M=1$ admissible at `T1_design.tex:326–327`) | **PASS** |
| `lem:B-aux-core` & `prop:B-contract` (R3) | Narrowed to unit noise and $\kappa_0=\frac12$ (`JOINT_CELL.md:145–146`, `STATE.md` UPDATES) | `T1_core.tex:6, 65–76, 80–90`; `T1_contraction.tex:45–46, 53–64` | **PASS** |
| `lem:B-post`, `lem:B-score`, `lem:B-aux-det`, `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-aux-chi`, `rem:th-thresholds`, `A2:smoother` | Outside the five units written tonight (untouched §A.1 / D5 scope) | N/A | N/A |
