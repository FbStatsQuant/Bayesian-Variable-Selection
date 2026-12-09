# Team C2G — Swarm Controller Board (`CONTROL.md`)

Updated: 2026-12-08 23:08 CST (Pass 4 — **F1 resolved** (`lem:B-aux-subg` removed from `c2g_p2a`); 6/7 `*_corr.md` present and 100% tiled; waiting on `c2g_s2_corr.md` and final sync before closing build).
Controller: Neon (checks A–G only; no math judgement, no rewrites, no commits).

## Status board

| Unit | `.tex`? | Lines (old → new) | `count.py` chars vs budget | `*_corr.md`? | A (Labels) | B (Forb.) | C (Const.) | D (Interf.) | E (Tang.) | F (Notes) |
|---|---|---|---|---|---|---|---|---|---|---|
| `c2g_s0` | YES | 141 → 102 (−28%) | 8,738 / 8,757 (0.75, OK) | YES (111L, 102L, 120/120) | PASS | PASS | PASS | PASS | PASS | **PASS** |
| `c2g_s1` | YES | 218 → 174 (−20%) | 14,367 / 14,371 (0.80, OK) | YES (89L, 174L, 164/164) | PASS | PASS* | PASS | PASS | PASS | **PASS** |
| `c2g_s2` | YES | 260 → 250 (−4%) | 19,923 / 19,275 (0.91, +648c) | **MISSING** | PASS | PASS* | PASS | PASS | PASS | **PENDING** |
| `c2g_s3` | YES | 328 → 268 (−18%) | 20,537 / 20,541 (0.78, OK) | YES (131L, 268L, 256/256) | PASS | PASS* | PASS | PASS | PASS | **PASS** |
| `c2g_p2a` | YES | 317 → 236 (−26%) | 16,269 / 16,182 (0.72, +87c) | YES (90L, stale: 234L vs 236L, 222/222) | WARN (F3) | PASS* | PASS | WARN (F1) | PASS | **STALE (F5)** |
| `c2g_p2b` | YES | 103 → 82 (−20%) | 8,050 / 7,804 (0.87, +246c) | YES (84L, stale: 84L vs 82L, 83/83) | PASS | PASS* | PASS | PASS | PASS | **STALE (F5)** |
| `c2g_rem` | YES | 303 → 182 (−40%) | 14,465 / 14,538 (0.55, OK) | YES (159L, 182L, 223/223) | WARN (F2) | PASS | PASS | WARN (F2,F4) | PASS | **PASS** |
| **Total** | **7/7** | **1,670 → 1,294 (−22.5%)** | **102,349 / 101,500 (0.75)** | **6/7 (4 synced)** | — | — | — | — | — | — |

\* Check B: 0 forbidden macros/phrases across all 7 units; minor line-length notes (>120 chars) listed under Low (F7).

## Build status (Check G)

- Last full 2-pass build (`build.sh new`, 23:00 CST): **22 pages** (627,706 bytes), **`tex errors: 0`** (down from **31 pages** old; CP-A estimate ~20.7 pp). Will re-run full 2-pass build once `c2g_s2_corr.md` lands (reflecting the latest edits to `c2g_p2a` and `c2g_s2`).
- Undefined `A4:` / `app:cor2g` references: **0** (both static check across current files and last `c2g_new.log`).
- Multiply defined labels: **0**.
- Outside references across current 7 units: **21** (all 21 verified to exist in `Manuscript/jrssb_draft/`, all on the permitted/must-survive list; `lem:B-aux-subg` removed).
- Citations in `refs.bib`: `Hoeffding1963` (OK), `Odlyzko1988` (OK), **`DLMF` (NOT in `refs.bib` yet — F1)**.

---

## Findings (most severe first)

### Resolved since Pass 3
- ~~Pass 3 F1 (`lem:B-aux-subg`(i) in `c2g_p2a.tex`)~~: **RESOLVED.** Removed in the 23:02:53 edit of `c2g_p2a.tex` (outside refs dropped from 22 → 21, zero unregistered T1 dependencies).
- ~~Pass 3 F6 (notes missing/stale for `s0`, `s1`, `s3`, `rem`)~~: **4/4 RESOLVED.** `c2g_s0_corr.md`, `c2g_s1_corr.md` (updated to 174L), `c2g_s3_corr.md`, and `c2g_rem_corr.md` all pass Check F (all 5 sections present, 100% substantive old-line tiling, line counts match actual `.tex` files).

### Medium / Needs orchestrator decision

- **F1 — Missing bibliography entry `DLMF` (`tex/c2g_p2a.tex:143`).**
  - *Rule:* `W2_RULES.md` §3.11 / `CP_A.md` §7.
  - *Detail:* `c2g_p2a.tex:143` cites `\citet[eq.~5.6.1]{DLMF}`, which is not yet in `Manuscript/jrssb_draft/refs.bib`. Expected per `CP_A.md` §7 ("New bib entry"); logged so the citation desk adds it before integration.

- **F2 — Outside caller mismatch on `A4:propCounter` (`tex/c2g_rem.tex:122–123`).**
  - *Rule:* `W2_RULES.md` §3.12 / `CP_A.md` §12 (redirect list).
  - *Detail:* `c2g_rem.tex:122–123` places `\label{A4:propCounter}` on `\subsubsection{Proof of Proposition~\ref{prop:B-R2}(b),(c)...}` (exact compliance with `W2_RULES.md` §3.12). However, the sole outside caller `Manuscript/jrssb_draft/appendix/B_assumptions.tex:508` writes `see Proposition~\ref{A4:propCounter}`, which will render as `Proposition A.5.x` unless updated on the redirect list (e.g. `Appendix~\ref{A4:propCounter}`).

### Low / Minor / In-progress

- **F3 — `\S\ref{A4:fgfam}` and `\S\ref{A4:fj}` point to `\paragraph` labels (`tex/c2g_p2a.tex:99`).**
  - *Rule:* Check A/D (cross-unit reference rendering).
  - *Detail:* `c2g_p2a.tex:99` writes `(b), (c) in \S\ref{A4:fgfam}; (d) in \S\ref{A4:fj}`. Both labels sit on `\paragraph{...}` (`c2g_p2b.tex:3,29`), so LaTeX renders both as the same enclosing subsubsection number (`A.5.2`), matching old P2:139.

- **F4 — Failure set `\mathsf F` in `A4:lemSZK` proof (`tex/c2g_rem.tex:38`).**
  - *Rule:* Check D (consistency with `c2g_p2a.tex:70` and `c2g_rem.tex:14–15,27`).
  - *Detail:* `c2g_rem.tex:38` writes `B:=\{\Pi(\abs S>C_{\rm sz}M''\log n\mid\DnC)>n^{-M''}\}` (verbatim from old P2:562) without explicitly unioning `\mathsf F` as `c2g_p2a.tex:70` (`E_i:=\mathsf F\cup\dots`) and `c2g_rem.tex:27` do. Minor consistency note for Fable review.

- **F5 — Correspondence notes pending/stale for 3 units (Check F).**
  - *Rule:* `W2_RULES.md` §4 / Check F.
  - *Detail:*
    - **MISSING (1):** `c2g_s2_corr.md` (`c2g_s2.tex` edited at 23:04:36).
    - **STALE by 2 lines (2):** `c2g_p2a_corr.md` (written at 22:56 for 234L; `c2g_p2a.tex` is now 236L after the 23:02:53 edit; tiling 222/222 = 100%) and `c2g_p2b_corr.md` (written at 22:47 for 84L; `c2g_p2b.tex` is now 82L; tiling 83/83 = 100%).
    - **PASS (4):** `c2g_s0_corr.md`, `c2g_s1_corr.md`, `c2g_s3_corr.md`, `c2g_rem_corr.md`.

- **F6 — Character budgets (`STATE.md:203–204`, `tex/count.py`).**
  - *Detail:* Four units are under budget (`c2g_s0`, `c2g_s1`, `c2g_s3`, `c2g_rem`); three are slightly over: `c2g_s2` (19,923 vs 19,275, +648c), `c2g_p2b` (8,050 vs 7,804, +246c), `c2g_p2a` (16,269 vs 16,182, +87c after the 23:02 citation/Chernoff edit). Total is 102,349 / 101,500 (ratio 0.75 vs old 136,080).

- **F7 — Line lengths exceed 120 chars (`W2_RULES.md` §4).**
  - *Detail:* `c2g_s1.tex` 46 lines >120 (max 212); `c2g_s2.tex` 35 (max 191); `c2g_s3.tex` 58 (max 154); `c2g_p2a.tex` 49 (max 156); `c2g_p2b.tex` 41 (max 141); `c2g_s0.tex` 1 (max 123); `c2g_rem.tex` 2 (max 121).

---

## Check summaries (verified PASS items)

- **Check A (Labels):** 0 duplicates, 0 missing required old labels, 0 wrong-unit labels, 0 unresolved `A4:` references across all 7 units. All 4 allowed removals (`A4:cor3.4`, `A4:remSC`, `A4:U1`, `A4:lemHyp`) are absent; unreferenced old equation `A4:Shyp` (P2:518, inside the replaced `A4:lemSZ` proof) is absent as expected. New label `A4:eqLM` (`c2g_s1.tex:143`) is cited by `c2g_s2.tex:189`. Item letters preserved for `A4:lemB` (a)-(c), `A4:lemSC` (a)-(c), `A4:lem3.3` (a)-(c), `A4:lemHoef` (a)-(b).
- **Check B (Forbidden):** 0 occurrences of `\todo`, `\Aimp`, `\AfourImp`, `TBD:`, `lem:B-floor`, macro redefinitions (`\AfourLab`, `\Ar`, `\AfourPart`, `\AfourSub`), `"it can be shown"`, `"one can check"`, `"similarly"`, `"reconcile"`, `L-SIZE-S`, or `[P1]/[P3]/[T03]/[DIST]`.
- **Check C (Constants & permitted changes):** Every named constant and numeric factor in `W2_RULES.md` §3.3 matches its old defining formula. Permitted changes verified exact: `\delta_n` uses `\log(9n^A)` (`c2g_s2.tex:31`) while `\delta_n(q,t)` retains `\log(9p)` (`c2g_s1.tex:46`); `n_{\rm II}` (`c2g_s3.tex:46–56`) drops only `$n\ge5$` and `$\log n\ge2$` and keeps/names `$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$`. Notation changes (`a\in\R^T`, `\chi,\chi'`, `\mathsf N_{n\times m}`) verified across all units.
- **Check D (Cross-unit interface):** `(D5)` two halves + `(D10)` consequence match all consumers (`c2g_s2`, `c2g_s3`, `c2g_rem`); `(D8)`, `(D9)` in `c2g_s2` and absent from `c2g_s0`; `(E3')` first clause + `\tilde\delta_n` match between `c2g_s2` and `c2g_s3`; `A4:eq3.1` in `A4:lem3.1` (`c2g_s3:73`) matches `A4:lem3.2`; `A4:eqLM` matches between `c2g_s1` and `c2g_s2`; `5e^{-t}=5n^{-4c_HM}` displayed in `c2g_s2:246` matches `c2g_rem:51`; `lem:B-score`(h) consistent across `c2g_s0`, `c2g_s2`, `c2g_p2a`; all explicitness fixes present.
- **Check E (Tangents):** Every cut block of `CP_A.md` §3 is absent; every kept lemma, proposition, labeled display and `\AfourLab` item is mapped to its new location.
- **Check F (Notes):** All 6 present `*_corr.md` files have all 5 required sections, 0 control-character issues, and 100% tiling of substantive old lines.
