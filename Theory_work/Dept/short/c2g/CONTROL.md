# Team C2G — Swarm Controller Board (`CONTROL.md`)

Updated: 2026-12-08 23:19 CST (**FINAL — Pass 5**: all 7 `.tex` units and all 7 `*_corr.md` files present and checked; full 2-pass build **22 pages, 0 tex errors, 0 undefined `A4:` refs**).
Controller: Neon (checks A–G only; no math judgement, no rewrites, no commits).

## Status board

| Unit | `.tex`? | Lines (old → new) | `count.py` chars vs budget | `*_corr.md`? (tiling) | A (Labels) | B (Forb.) | C (Const.) | D (Interf.) | E (Tang.) | F (Notes) |
|---|---|---|---|---|---|---|---|---|---|---|
| `c2g_s0` | YES | 141 → 103 (−27%) | 8,866 / 8,757 (0.76, +109c) | YES (111L, 120/120) | PASS | PASS | PASS | PASS | PASS | WARN (F4: −1L) |
| `c2g_s1` | YES | 218 → 174 (−20%) | 14,402 / 14,371 (0.80, +31c) | YES (95L, 164/164) | PASS | PASS* | PASS | PASS | PASS | **PASS** |
| `c2g_s2` | YES | 260 → 250 (−4%) | 19,965 / 19,275 (0.91, +690c) | YES (134L, 205/205) | PASS | PASS* | PASS | PASS | PASS | **PASS** |
| `c2g_s3` | YES | 328 → 268 (−18%) | 20,564 / 20,541 (0.78, +23c) | YES (131L, 256/256) | PASS | PASS* | PASS | PASS | PASS | **PASS** |
| `c2g_p2a` | YES | 317 → 236 (−26%) | 16,182 / 16,182 (0.72, 0c) | YES (90L, 222/222) | PASS | PASS* | PASS | WARN (F1) | PASS | **PASS** |
| `c2g_p2b` | YES | 103 → 82 (−20%) | 8,050 / 7,804 (0.87, +246c) | YES (84L, 83/83) | PASS | PASS* | PASS | PASS | PASS | WARN (F4: +2L) |
| `c2g_rem` | YES | 303 → 182 (−40%) | 14,465 / 14,538 (0.55, −73c) | YES (159L, 223/223) | WARN (F2) | PASS | PASS | WARN (F2,F3) | PASS | **PASS** |
| **Total** | **7/7** | **1,670 → 1,295 (−22.5%)** | **102,494 / 101,500 (0.75)** | **7/7 (1,273/1,273 = 100%)** | — | — | — | — | — | — |

\* Check B: 0 forbidden macros or phrases across all 7 units; minor line-length notes (>120 chars) listed under Low (F6).

## Build status (Check G)

- Command (2 passes via Git Bash with `pwd -W` for MiKTeX): `bash Theory_work/Dept/short/c2g/tex/build.sh new`
- Output: **22 pages** (628,170 bytes), **`tex errors: 0`** (down from **31 pages** for `build.sh old`, −29% pages; CP-A estimate was ~20.7 pp).
- Undefined `A4:` / `app:cor2g` references in `tex/_out/c2g_new.log`: **0**.
- Multiply defined labels in `tex/_out/c2g_new.log`: **0**.
- Undefined outside references in `tex/_out/c2g_new.log`: **21** (all 21 verified to exist in `Manuscript/jrssb_draft/`, all permitted / on the must-survive list):
  `app:assumptions`, `app:prelim`, `app:rem-cor2g`, `cor:manyG`, `eq:thm1`, `lem:B-aux-chi`, `lem:B-aux-det`, `lem:B-aux-prior`, `lem:B-aux-ridge`, `lem:B-aux-tail`, `lem:B-des`, `lem:B-hell`, `lem:B-post`, `lem:B-scale`, `lem:B-score`, `prop:B-R2`, `sec:asm-gen`, `sec:set-dens`, `sec:set-post`, `thm:dist`, `thm:select`.
- Citations against `Manuscript/jrssb_draft/refs.bib`: `Hoeffding1963` (OK), `Odlyzko1988` (OK), **`DLMF` (NOT in `refs.bib` yet — F1)**.

---

## Findings (most severe first)

### Resolved during Wave 2 (Passes 1–5)
- ~~`A4:eqLM` unreferenced~~ (`c2g_s1.tex:143`): **RESOLVED** — cited by `c2g_s2.tex:189`.
- ~~`c2g_s2` growth (+17% lines) and 26 pp build~~: **RESOLVED** — `c2g_s2` compressed to 250L (−4% lines, −15% words); full build is **22 pages** (total ratio 0.75).
- ~~Unregistered outside dependency `lem:B-aux-subg`(i)~~ (`c2g_p2a.tex`): **RESOLVED** — removed from `c2g_p2a.tex`; outside refs dropped 22 → 21, zero unregistered T1 dependencies.
- ~~`\S\ref{A4:fgfam}` / `\S\ref{A4:fj}` pointing to `\paragraph` labels~~ (`c2g_p2a.tex:98–99`): **RESOLVED** — replaced with "(a) is Steps~1--5; (b), (c) and (d) are proved after Step~5."
- ~~Missing correspondence notes~~: **RESOLVED** — all 7 `*_corr.md` files present and 100% tiled.

### Needs orchestrator / CP-B decision

- **F1 — Missing bibliography entry `DLMF` (`tex/c2g_p2a.tex:143`).**
  - *Rule:* `W2_RULES.md` §3.11 / `CP_A.md` §7.
  - *Detail:* `c2g_p2a.tex:143` cites `\citet[eq.~5.6.1]{DLMF}`, which is not yet in `Manuscript/jrssb_draft/refs.bib`. Expected per `CP_A.md` §7 ("New bib entry"); ensure the citation desk adds the `DLMF` bib entry before manuscript integration.

- **F2 — Outside caller wording on `A4:propCounter` (`tex/c2g_rem.tex:122–123`).**
  - *Rule:* `W2_RULES.md` §3.12 / `CP_A.md` §12 (redirect list).
  - *Detail:* `c2g_rem.tex:122–123` places `\label{A4:propCounter}` on `\subsubsection{Proof of Proposition~\ref{prop:B-R2}(b),(c)...}` (exact compliance with `W2_RULES.md` §3.12). However, the sole outside caller `Manuscript/jrssb_draft/appendix/B_assumptions.tex:508` writes `see Proposition~\ref{A4:propCounter}`, which will render as `Proposition A.5.x` unless recorded on the CP-B redirect list to become `Appendix~\ref{A4:propCounter}` (or similar).

### Low / Minor (logged for completeness)

- **F3 — Failure set `\mathsf F` in `A4:lemSZK` proof (`tex/c2g_rem.tex:38`).**
  - *Rule:* Check D (consistency with `c2g_p2a.tex:70` and `c2g_rem.tex:14–15,27`).
  - *Detail:* `c2g_rem.tex:38` writes `B:=\{\Pi(\abs S>C_{\rm sz}M''\log n\mid\DnC)>n^{-M''}\}` (verbatim from old P2:562) without explicitly unioning `\mathsf F` as `c2g_p2a.tex:70` (`E_i:=\mathsf F\cup\dots`) and `c2g_rem.tex:27` ("no defined posterior, or...") do. Flagged for the independent Fable check of Part II.

- **F4 — Minor reported line-count drift in 2 of 7 `*_corr.md` files (Check F).**
  - *Rule:* `W2_RULES.md` §4 / Check F.
  - *Detail:* All 7 notes files have all 5 required sections, 0 control-character errors, and 100% tiling of substantive old lines. Two report slightly stale line counts after late polish edits:
    - `tex/notes/c2g_s0_corr.md` §5 reports `102` lines (`8,738` c); `tex/c2g_s0.tex` is `103` lines (`8,866` c after 23:17:40 polish).
    - `tex/notes/c2g_p2b_corr.md` §5 reports `84` lines (`8,460` c); `tex/c2g_p2b.tex` is `82` lines (`8,050` c).
    - The other 5 (`c2g_s1`, `c2g_s2`, `c2g_s3`, `c2g_p2a`, `c2g_rem`) match actual line counts exactly.

- **F5 — Character budgets (`STATE.md:203–204`, `tex/count.py`).**
  - *Detail:* Total is **102,494 / 101,500 (ratio 0.75 vs. old 136,080)**. `c2g_p2a` (16,182 / 16,182) and `c2g_rem` (14,465 / 14,538) meet budget; `c2g_s3` (+23 c), `c2g_s1` (+31 c), and `c2g_s0` (+109 c) drifted slightly above after the 23:17:40 polish; `c2g_p2b` is +246 c (8,050 / 7,804); `c2g_s2` is +690 c (19,965 / 19,275).

- **F6 — Source lines exceeding 120 chars (`W2_RULES.md` §4).**
  - *Detail:* `c2g_s3.tex` 57 lines >120 (max 154); `c2g_s1.tex` 47 (max 212); `c2g_p2a.tex` 45 (max 156); `c2g_p2b.tex` 41 (max 141); `c2g_s2.tex` 36 (max 191); `c2g_rem.tex` 2 (max 121); `c2g_s0.tex` 1 (max 123). Formatting only; does not affect PDF output or build.

---

## Check summaries (A–G)

- **A. Labels — PASS (with F2 redirect note):** 0 duplicate labels; 0 missing required old labels; 0 wrong-unit labels; 0 unresolved `A4:` / `app:cor2g` references. All 4 allowed removals (`A4:cor3.4`, `A4:remSC`, `A4:U1`, `A4:lemHyp`) are absent; unreferenced old equation `A4:Shyp` (P2:518, inside the replaced `A4:lemSZ` proof) is absent as expected under `W2_RULES.md` §3.12. One new label `A4:eqLM` (`c2g_s1.tex:143`) is cited by `c2g_s2.tex:189`. Item letters preserved for `A4:lemB` (a)–(c), `A4:lemSC` (a)–(c), `A4:lem3.3` (a)–(c), `A4:lemHoef` (a)–(b). `(D8)` and `(D9)` moved cleanly to `c2g_s2.tex:223,179` (absent from `c2g_s0.tex`). `A4:eq3.1` moved cleanly into `A4:lem3.1` (`c2g_s3.tex:73`).
- **B. Forbidden content — PASS (with F6 line-length note):** 0 occurrences of `\todo`, `\Aimp`, `\AfourImp`, `TBD:`, `lem:B-floor`, macro redefinitions (`\AfourLab`, `\Ar`, `\AfourPart`, `\AfourSub`), `"it can be shown"`, `"one can check"`, `"similarly"`, `"reconcile"`, `L-SIZE-S`, or `[P1]/[P3]/[T03]/[DIST]`.
- **C. Constants & permitted changes — PASS:** Every named constant and displayed numeric factor in `W2_RULES.md` §3.3 matches its old defining formula verbatim (whitespace-normalised). Both permitted changes verified exact:
  1. `\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}` (`c2g_s2.tex:31`); `\delta_n(q,t)` in `A4:lemE3` retains `\log(9p)` (`c2g_s1.tex:46`).
  2. `n_{\rm II}` (`c2g_s3.tex:46–56`) drops only `$n\ge5$` and `$\log n\ge2$`, keeps `$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$`, and names it `[radius of (G4$'$)]` (used at `c2g_s3.tex:86`).
  3. Permitted notation updates (`W2_RULES.md` §3.2) verified: `a\in\R^T` in `(F_\lambda)` (`c2g_s3.tex:93`); `\chi,\chi'` across Part II (`c2g_p2a`, `c2g_p2b`, `c2g_rem`); `\mathsf N_{n\times m}` (`c2g_p2a.tex:124–125`); paper remark numbering in `c2g_rem`.
- **D. Cross-unit interface — PASS (with F1, F2, F3 notes):** `(D5)` two halves with general floor `g` (`c2g_s0.tex:82–87`) and `(D10)` consequence (`c2g_s0.tex:95–98`) match all consumers (`c2g_s2:135`, `c2g_s3:135,194`, `c2g_rem:170`); `(E3')` first clause listed for $1\le t\le(\log n)^2$ (`c2g_s2.tex:85,96`) matches `\tilde\delta_n:=\varepsilon_2` at $t=\log n$ (`c2g_s3.tex:29,105`); `A4:eq3.1` in `A4:lem3.1` (`c2g_s3.tex:73`) matches `A4:lem3.2` (`c2g_s3.tex:137`) and `(U2)` (`c2g_s3.tex:199`); `A4:eqLM` matches between `c2g_s1.tex:143` and `c2g_s2.tex:189`; `5e^{-t}=5n^{-4c_HM}` displayed in `c2g_s2.tex:246` matches `c2g_rem.tex:51`; `lem:B-score`(h) consistent across `c2g_s0:37`, `c2g_s2:180`, `c2g_p2a:40`; all explicitness fixes (`\varkappa\ge1, K\ge1`, contrast-coordinates sentence, missing `C_X` line, both radius arithmetics, failure-set union in `A4:propTransfer`(ii), `n_K=64(k+1)^2`, `(SZ)` from Thm 1 keeping printed `C_{\rm sz}`, `Hoeffding1963` eq. (4.16) & Thm 2 eq. (2.6), `DLMF` eq. 5.6.1) verified present.
- **E. Tangents & substance inventory — PASS:** Every cut block of `CP_A.md` §3 is absent; every old lemma, proposition, labeled display, and `\AfourLab` item is mapped to its new location or confirmed as an allowed removal.
- **F. Correspondence notes — PASS (with F4 minor line-count drift):** All 7 `*_corr.md` files present, all 5 required sections present in every file, 0 control-character issues, 1,273/1,273 (100%) substantive old lines tiled with 0 gaps.
- **G. Build — PASS:** 22 pages, `tex errors: 0`, 0 undefined `A4:` refs, 0 multiply-defined labels.
