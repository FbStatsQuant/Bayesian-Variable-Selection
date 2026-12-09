# Team C2G — Swarm Controller Board (`CONTROL.md`)

Updated: 2026-12-08 23:01 CST (Pass 3 — post-budget compression; all 7 `.tex` units compiled cleanly at **22 pages, 0 tex errors**; 3/7 `*_corr.md` present, 1/7 synced to latest `.tex`; polling for remaining/updated notes).
Controller: Neon (checks A–G only; no math judgement, no rewrites, no commits).

## Status board

| Unit | `.tex`? | Lines (old → new) | `count.py` chars vs budget | `*_corr.md`? | A (Labels) | B (Forb.) | C (Const.) | D (Interf.) | E (Tang.) | F (Notes) |
|---|---|---|---|---|---|---|---|---|---|---|
| `c2g_s0` | YES | 141 → 102 (−28%) | 8,738 / 8,757 (0.75, OK) | **MISSING** | PASS | PASS | PASS | PASS | PASS | **PENDING** |
| `c2g_s1` | YES | 218 → 174 (−20%) | 14,368 / 14,371 (0.80, OK) | YES (stale: 198L vs 174L) | PASS | PASS* | PASS | PASS | PASS | **STALE (F6)** |
| `c2g_s2` | YES | 260 → 251 (−3%) | ~20,000 / 19,275 (~0.91, +~730c) | **MISSING** | PASS | PASS* | PASS | PASS | PASS | **PENDING** |
| `c2g_s3` | YES | 328 → 268 (−18%) | 20,526 / 20,541 (0.78, OK) | **MISSING** | PASS | PASS* | PASS | PASS | PASS | **PENDING** |
| `c2g_p2a` | YES | 317 → 234 (−26%) | 16,060 / 16,182 (0.71, OK) | YES (v2, 234L, 100% tiled) | WARN (F4) | PASS* | PASS | **FLAG** (F1,F2) | PASS | **PASS** |
| `c2g_p2b` | YES | 103 → 82 (−20%) | 8,050 / 7,804 (0.87, +246c) | YES (stale: 84L vs 82L) | PASS | PASS* | PASS | PASS | PASS | **STALE (F6)** |
| `c2g_rem` | YES | 303 → 182 (−40%) | 14,464 / 14,538 (0.55, OK) | **MISSING** | WARN (F3) | PASS | PASS | WARN (F3,F5) | PASS | **PENDING** |
| **Total** | **7/7** | **1,670 → 1,293 (−22.6%)** | **~102,200 / 101,500 (0.75)** | **3/7 (1 synced)** | — | — | — | — | — | — |

\* Check B: 0 forbidden macros/phrases across all 7 units; minor line-length notes (>120 chars) listed under Low (F8).

## Build status (Check G)

- Command (2 passes via Git Bash with `pwd -W` for MiKTeX): `bash Theory_work/Dept/short/c2g/tex/build.sh new`
- Output: **22 pages** (627,706 bytes), **`tex errors: 0`** (down from **31 pages** old and **26 pages** in Pass 1; CP-A estimate was ~20.7 pp).
- Undefined `A4:` / `app:cor2g` references in `tex/_out/c2g_new.log`: **0**.
- Multiply defined labels in `tex/_out/c2g_new.log`: **0**.
- Undefined outside references in `tex/_out/c2g_new.log`: **22** (all 22 verified to exist in `Manuscript/jrssb_draft/`).
- Citations in `refs.bib`: `Hoeffding1963` (OK), `Odlyzko1988` (OK), **`DLMF` (NOT in `refs.bib` yet — F2)**.

---

## Findings (most severe first)

### Resolved since Pass 1
- ~~Pass 1 F3 (`A4:eqLM` unreferenced)~~: **RESOLVED.** `c2g_s2.tex:191` now cites `\eqref{A4:eqLM}` (defined at `c2g_s1.tex:143`).
- ~~Pass 1 F4 (`c2g_s2` growth + 26 pp build)~~: **LARGELY RESOLVED.** Full build dropped from 26 pp → **22 pp**; 5/7 units are now under their `count.py` character budgets (only `c2g_s2` and `c2g_p2b` remain slightly over; see F7).
- ~~Pass 1 F7 (`c2g_p2b_corr.md` P2:328,347)~~: **RESOLVED** (P2:328 and P2:347 are `\begin{enumerate}` / `\end{enumerate}`; all substantive lines are tiled 100%).

### Medium / Needs orchestrator decision

- **F1 — Unregistered outside dependency `lem:B-aux-subg`(i) (`tex/c2g_p2a.tex:213`).**
  - *Rule:* `W2_RULES.md` §1 / `STATE.md` shared-items list ("must survive" list sent to T1).
  - *Detail:* `c2g_p2a.tex:213` cites `Lemma~\ref{lem:B-aux-subg}(i)` for the sub-Gaussian sum tail in Step 4 `(2)` (confirmed in `c2g_p2a_corr.md` §4 item 4). That label currently exists in frozen `appendix/A0i_cited_proofs.tex:18`, but `lem:B-aux-subg` was **not** on the Cor 2G must-survive list sent to T1 (`STATE.md:79–83`; `CP_A.md` §8 only made an optional request for item `(iv)`). Note `A4:lemB`(c) requires $\E\mathsf x^2=1$ whereas `lem:B-aux-subg`(i) does not; alternatively a 2-word Chernoff justification removes the dependency.
  - *Decision:* Confirm T1 keeps `lem:B-aux-subg`(i), or replace the citation with a direct Chernoff remark (as old P2:290–291).

- **F2 — Missing bibliography entry `DLMF` (`tex/c2g_p2a.tex:143`).**
  - *Rule:* `W2_RULES.md` §3.11 / `CP_A.md` §7.
  - *Detail:* `c2g_p2a.tex:143` cites `\citet[eq.~5.6.1]{DLMF}`, which is not yet in `Manuscript/jrssb_draft/refs.bib`. Expected per `CP_A.md` §7 ("New bib entry"); logged so the citation desk adds it before integration.

- **F3 — Outside caller mismatch on `A4:propCounter` (`tex/c2g_rem.tex:121–122`).**
  - *Rule:* `W2_RULES.md` §3.12 / `CP_A.md` §12 (redirect list).
  - *Detail:* `c2g_rem.tex:121–122` places `\label{A4:propCounter}` on `\subsubsection{Proof of Proposition~\ref{prop:B-R2}(b),(c)...}` (exact compliance with `W2_RULES.md` §3.12). However, the sole outside caller `Manuscript/jrssb_draft/appendix/B_assumptions.tex:508` writes `see Proposition~\ref{A4:propCounter}`, which will render as `Proposition A.5.x` unless updated on the redirect list (e.g. `Appendix~\ref{A4:propCounter}`).

### Low / Minor / In-progress

- **F4 — `\S\ref{A4:fgfam}` and `\S\ref{A4:fj}` point to `\paragraph` labels (`tex/c2g_p2a.tex:99`).**
  - *Rule:* Check A/D (cross-unit reference rendering).
  - *Detail:* `c2g_p2a.tex:99` writes `(b), (c) in \S\ref{A4:fgfam}; (d) in \S\ref{A4:fj}`. Both labels sit on `\paragraph{...}` (`c2g_p2b.tex:3,29`), so LaTeX renders both as the same enclosing subsubsection number (`A.5.2`), matching old P2:139.

- **F5 — Failure set `\mathsf F` in `A4:lemSZK` proof (`tex/c2g_rem.tex:37`).**
  - *Rule:* Check D (consistency with `c2g_p2a.tex:70` and `c2g_rem.tex:14–15,27`).
  - *Detail:* `c2g_rem.tex:37` writes `B:=\{\Pi(\abs S>C_{\rm sz}M''\log n\mid\DnC)>n^{-M''}\}` (verbatim from old P2:562) without explicitly unioning `\mathsf F` as `c2g_p2a.tex:70` (`E_i:=\mathsf F\cup\dots`) and `c2g_rem.tex:27` do. Minor consistency note for Fable review.

- **F6 — Correspondence notes missing or stale after budget compression (Check F).**
  - *Rule:* `W2_RULES.md` §4 / Check F.
  - *Detail:*
    - **PASS:** `c2g_p2a_corr.md` (v2, 234L matches actual 234L, 222/222 substantive old lines tiled, all 5 sections present).
    - **STALE:** `c2g_s1_corr.md` (reports 198L; `c2g_s1.tex` is now 174L; tiling 164/164 = 100%) and `c2g_p2b_corr.md` (reports 84L; `c2g_p2b.tex` is now 82L; tiling 83/83 = 100%).
    - **MISSING (4):** `c2g_s0_corr.md`, `c2g_s2_corr.md`, `c2g_s3_corr.md`, `c2g_rem_corr.md`.

- **F7 — Two units slightly above `count.py` character budget (`STATE.md:203–204`).**
  - *Detail:* `c2g_s2.tex` is ~20,000 c vs 19,275 c budget (edited at 22:58:58, still compressing); `c2g_p2b.tex` is 8,050 c vs 7,804 c budget (+246 c). All other 5 units are under budget (`c2g_s0`, `c2g_s1`, `c2g_s3`, `c2g_p2a`, `c2g_rem`); total is ~102.2k / 101.5k (0.75).

- **F8 — Line lengths exceed 120 chars (`W2_RULES.md` §4).**
  - *Detail:* `c2g_s1.tex` 46 lines >120 (max 212); `c2g_s2.tex` 56 (max 191); `c2g_s3.tex` 57 (max 154); `c2g_p2a.tex` 50 (max 156); `c2g_p2b.tex` 41 (max 141); `c2g_rem.tex` 5 (max 129); `c2g_s0.tex` 1 (max 123).

---

## Check summaries (verified PASS items)

- **Check A (Labels):** 0 duplicates, 0 missing required old labels, 0 wrong-unit labels, 0 unresolved `A4:` references across all 7 units. All 4 allowed removals (`A4:cor3.4`, `A4:remSC`, `A4:U1`, `A4:lemHyp`) are absent; unreferenced old equation `A4:Shyp` (P2:518, inside the replaced `A4:lemSZ` proof) is absent as expected. New label `A4:eqLM` (`c2g_s1.tex:143`) is now cited by `c2g_s2.tex:191`. Item letters preserved for `A4:lemB` (a)-(c), `A4:lemSC` (a)-(c), `A4:lem3.3` (a)-(c), `A4:lemHoef` (a)-(b).
- **Check B (Forbidden):** 0 occurrences of `\todo`, `\Aimp`, `\AfourImp`, `TBD:`, `lem:B-floor`, macro redefinitions (`\AfourLab`, `\Ar`, `\AfourPart`, `\AfourSub`), `"it can be shown"`, `"one can check"`, `"similarly"`, `"reconcile"`, `L-SIZE-S`, or `[P1]/[P3]/[T03]/[DIST]`.
- **Check C (Constants & permitted changes):** Every named constant and numeric factor in `W2_RULES.md` §3.3 matches its old defining formula. Permitted changes verified exact: `\delta_n` uses `\log(9n^A)` (`c2g_s2.tex:31`) while `\delta_n(q,t)` retains `\log(9p)` (`c2g_s1.tex:46`); `n_{\rm II}` (`c2g_s3.tex:46–56`) drops only `$n\ge5$` and `$\log n\ge2$` and keeps/names `$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$`. Notation changes (`a\in\R^T`, `\chi,\chi'`, `\mathsf N_{n\times m}`) verified across all units.
- **Check D (Cross-unit interface):** `(D5)` two halves + `(D10)` consequence match all consumers (`c2g_s2`, `c2g_s3`, `c2g_rem`); `(D8)`, `(D9)` in `c2g_s2` and absent from `c2g_s0`; `(E3')` first clause + `\tilde\delta_n` match between `c2g_s2` and `c2g_s3`; `A4:eq3.1` in `A4:lem3.1` (`c2g_s3:73`) matches `A4:lem3.2`; `A4:eqLM` matches between `c2g_s1` and `c2g_s2`; `5e^{-t}=5n^{-4c_HM}` displayed in `c2g_s2:248` matches `c2g_rem:50`; `lem:B-score`(h) consistent across `c2g_s0`, `c2g_s2`, `c2g_p2a`; all explicitness fixes present.
- **Check E (Tangents):** Every cut block of `CP_A.md` §3 is absent; every kept lemma, proposition, labeled display and `\AfourLab` item is mapped to its new location.
