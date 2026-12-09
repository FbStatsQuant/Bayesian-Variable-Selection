# Team C2G — Swarm Controller Board (`CONTROL.md`)

Updated: 2026-12-08 22:51 CST (Pass 1 — all 7 `.tex` units present; 1/7 `*_corr.md` notes present; polling for remaining notes and updates).
Controller: Neon (checks A–G only; no math judgement, no rewrites, no commits).

## Status board

| Unit | `.tex` exists? | Lines (old → new) | Chars (old → new) | `*_corr.md`? | A (Labels) | B (Forb.) | C (Const.) | D (Interf.) | E (Tang.) | F (Notes) |
|---|---|---|---|---|---|---|---|---|---|---|
| `c2g_s0` | YES | 141 → 114 (−19%) | 11,479 → 9,895 (−14%) | **MISSING** | PASS | PASS* | PASS | PASS | PASS | **PENDING** |
| `c2g_s1` | YES | 218 → 198 (−9%) | 17,722 → 16,608 (−6%) | **MISSING** | WARN (F3) | PASS* | PASS | WARN (F3) | PASS | **PENDING** |
| `c2g_s2` | YES | 260 → 304 (+17%) | 21,574 → 23,453 (+9%) | **MISSING** | PASS | PASS* | PASS | WARN (F3,F4) | PASS | **PENDING** |
| `c2g_s3` | YES | 328 → 296 (−10%) | 25,868 → 23,077 (−11%) | **MISSING** | PASS | PASS* | PASS | PASS | PASS | **PENDING** |
| `c2g_p2a` | YES | 317 → 266 (−16%) | 22,078 → 18,107 (−18%) | **MISSING** | WARN (F6) | PASS* | PASS | **FLAG** (F1,F2) | PASS | **PENDING** |
| `c2g_p2b` | YES | 103 → 84 (−18%) | 9,121 → 8,244 (−10%) | YES (84L) | PASS | PASS* | PASS | PASS | PASS | WARN (F7) |
| `c2g_rem` | YES | 303 → 217 (−28%) | 25,892 → 16,337 (−37%) | **MISSING** | WARN (F5) | PASS* | PASS | WARN (F5,F8) | PASS | **PENDING** |
| **Total** | **7/7** | **1,670 → 1,479 (−11.4%)** | **133,734 → 115,721 (−13.5%)** | **1/7** | — | — | — | — | — | — |

\* Check B: 0 forbidden macros/phrases across all 7 units; minor line-length notes (>120 chars) listed under Low (F9).

## Build status (Check G)

- Command (2 passes via Git Bash with `pwd -W` for MiKTeX): `bash Theory_work/Dept/short/c2g/tex/build.sh new`
- Output: **26 pages** (659,986 bytes), **`tex errors: 0`** (vs. 31 pages for `build.sh old`; CP-A estimate was ~20.7 pp).
- Undefined `A4:` / `app:cor2g` references in `tex/_out/c2g_new.log`: **0**.
- Multiply defined labels in `tex/_out/c2g_new.log`: **0**.
- Undefined outside references in `tex/_out/c2g_new.log`: **22** (all 22 verified to exist in `Manuscript/jrssb_draft/`).
- Citations in `refs.bib`: `Hoeffding1963` (OK), `Odlyzko1988` (OK), **`DLMF` (NOT in `refs.bib` yet — F2)**.

---

## Findings (most severe first)

### Medium / Needs orchestrator decision

- **F1 — Unregistered outside dependency `lem:B-aux-subg`(i) (`tex/c2g_p2a.tex:240`).**
  - *Rule:* `W2_RULES.md` §1 / `STATE.md` shared-items list ("must survive" list sent to T1).
  - *Detail:* `c2g_p2a.tex:240` cites `Lemma~\ref{lem:B-aux-subg}(i)` for the sub-Gaussian sum tail in Step 4 `(2)`. That label currently exists in frozen `appendix/A0i_cited_proofs.tex:18`, but `lem:B-aux-subg` was **not** on the Cor 2G must-survive list sent to T1 (`STATE.md:79–83`; `CP_A.md` §8 only made an optional request for item `(iv)`). Meanwhile `c2g_p2a.tex:247` already cites our in-house `Lemma~\ref{A4:lemB}(b)`, and `Lemma~\ref{A4:lemB}(c)` (`c2g_s1.tex:13`) states the exact same sub-Gaussian sum tail (in-house, zero T1 dependency).
  - *Decision:* Confirm T1 keeps `lem:B-aux-subg`(i), or switch `c2g_p2a.tex:240` to `Lemma~\ref{A4:lemB}(c)` (same step, no T1 dependency).

- **F2 — Missing bibliography entry `DLMF` (`tex/c2g_p2a.tex:162`).**
  - *Rule:* `W2_RULES.md` §3.11 / `CP_A.md` §7.
  - *Detail:* `c2g_p2a.tex:162` cites `\citet[eq.~5.6.1]{DLMF}`, which is not yet in `Manuscript/jrssb_draft/refs.bib`. Expected per `CP_A.md` §7 ("New bib entry"); logged so the citation desk adds it before integration.

- **F3 — Unreferenced new label `A4:eqLM` (`tex/c2g_s1.tex:163` vs. `tex/c2g_s2.tex:233–234`).**
  - *Rule:* `W2_RULES.md` §3.1 (label hygiene) / Check D (cross-unit interface).
  - *Detail:* `c2g_s1.tex:163` introduces a new displayed equation label `\label{A4:eqLM}\tag{LM}` for the Chernoff arithmetic in the proof of `Lemma~\ref{A4:lemSC}(b)`. Its intended consumer `c2g_s2.tex:233–234` (proof of `(D9)`(i)) does not cite `\eqref{A4:eqLM}` and instead writes "by the arithmetic in the proof of Lemma~\ref{A4:lemSC}(b), which holds for every real $\mathsf d>0$". Note `c2g_s1.tex` was updated at 22:50 (re-checking in next pass).
  - *Decision:* Either have `c2g_s2.tex:233` cite `\eqref{A4:eqLM}` or drop the unused `\label{A4:eqLM}\tag{LM}` in `c2g_s1.tex:163`.

- **F4 — Length growth in `c2g_s2.tex` and overall page count (`tex/c2g_s2.tex:1–304`, full build = 26 pp).**
  - *Rule:* `CP_A.md` §0 / §4 targets (Part I target ~720 lines, total ~1,155 lines / ~20.7 pp).
  - *Detail:* `c2g_s2.tex` grew from 260 old lines (P1 392–631 + 137–156) to **304 lines** (+16.9% lines, +8.7% chars, +6.7% words), driven by the in-house `(D9)` tail closures, bracketed `n_{\rm I}` use annotations, explicit `C_X` line, and tighter wrapping. Total across all 7 units is 1,479 lines (**26 pages**, down 5 pp from 31 pp old, vs. ~20.7 pp CP-A target). Flagged for orchestrator visibility.

- **F5 — Outside caller mismatch on `A4:propCounter` (`tex/c2g_rem.tex:147–148`).**
  - *Rule:* `W2_RULES.md` §3.12 / `CP_A.md` §12 (redirect list).
  - *Detail:* `c2g_rem.tex:147–148` places `\label{A4:propCounter}` on `\subsubsection{Proof of Proposition~\ref{prop:B-R2}(b),(c)...}` (exact compliance with `W2_RULES.md` §3.12). However, the outside caller `Manuscript/jrssb_draft/appendix/B_assumptions.tex:508` writes `see Proposition~\ref{A4:propCounter}`, which will render as `Proposition A.5.x` unless updated on the redirect list (e.g. `Appendix~\ref{A4:propCounter}`).

### Low / Minor

- **F6 — `\S\ref{A4:fgfam}` and `\S\ref{A4:fj}` point to `\paragraph` labels (`tex/c2g_p2a.tex:111`).**
  - *Rule:* Check A/D (cross-unit reference rendering).
  - *Detail:* `c2g_p2a.tex:111` writes `(b), (c) in \S\ref{A4:fgfam}; (d) in \S\ref{A4:fj}`. Both labels sit on `\paragraph{...}` (`c2g_p2b.tex:3,30`), so LaTeX renders both as the same enclosing subsubsection number (`A.5.2`) — same behavior as old P2:139, but `c2g_p2b_corr.md` item 2 avoided `\ref{A4:step1}`/`\ref{A4:step5}` for this reason.

- **F7 — Two old lines missing from `c2g_p2b_corr.md` tiling (`tex/notes/c2g_p2b_corr.md:13–19`).**
  - *Rule:* `W2_RULES.md` §4 / Check F (old-line ranges tile old text with no gap).
  - *Detail:* `c2g_p2b_corr.md` has all 5 required sections and accurate line counts (84L = 84L), but P2 lines `328` and `347` are not listed in the correspondence table (will verify if blank/nonblank in next pass; `327` jumps to `329–333` and `342–346` jumps to `348`).

- **F8 — Failure set `\mathsf F` in `A4:lemSZK` proof (`tex/c2g_rem.tex:45`).**
  - *Rule:* Check D (consistency with `c2g_p2a.tex:77` and `c2g_rem.tex:17–18,32`).
  - *Detail:* `c2g_rem.tex:45` writes `B:=\{\Pi(\abs S>C_{\rm sz}M''\log n\mid\DnC)>n^{-M''}\}` (verbatim from old P2:562) without explicitly unioning `\mathsf F` as `c2g_p2a.tex:77` (`E_i:=\mathsf F\cup\dots`) and `c2g_rem.tex:32` ("no defined posterior, or...") do. Minor consistency note for Fable review.

- **F9 — Line lengths exceed 120 chars (`W2_RULES.md` §4).**
  - *Detail:* `c2g_s1.tex` 51 lines >120 (max 240); `c2g_s3.tex` 68 (max 192); `c2g_p2a.tex` 56 (max 145); `c2g_p2b.tex` 45 (max 141); `c2g_rem.tex` 46 (max 133); `c2g_s2.tex` 31 (max 129); `c2g_s0.tex` 18 (max 137).

- **F10 — Six `*_corr.md` notes files not yet present (Check F pending).**
  - *Detail:* Waiting for `c2g_s0_corr.md`, `c2g_s1_corr.md`, `c2g_s2_corr.md`, `c2g_s3_corr.md`, `c2g_p2a_corr.md`, `c2g_rem_corr.md`.

---

## Check summaries (verified PASS items)

- **Check A (Labels):** 0 duplicates, 0 missing required old labels, 0 wrong-unit labels, 0 unresolved `A4:` references. All 4 allowed removals (`A4:cor3.4`, `A4:remSC`, `A4:U1`, `A4:lemHyp`) are absent. Unreferenced old equation `A4:Shyp` (P2:518, inside the replaced `A4:lemSZ` proof) is absent as expected under `W2_RULES.md` §3.12. Item letters preserved for `A4:lemB` (a)-(c), `A4:lemSC` (a)-(c), `A4:lem3.3` (a)-(c), `A4:lemHoef` (a)-(b). `(D8)` and `(D9)` moved to `c2g_s2.tex:273,218` and absent from `c2g_s0.tex`. `A4:eq3.1` moved into `A4:lem3.1` (`c2g_s3.tex:81`).
- **Check B (Forbidden):** 0 occurrences of `\todo`, `\Aimp`, `\AfourImp`, `TBD:`, `lem:B-floor`, macro redefinitions (`\AfourLab`, `\Ar`, `\AfourPart`, `\AfourSub`), `"it can be shown"`, `"one can check"`, `"similarly"`, `"reconcile"`, `L-SIZE-S`, or `[P1]/[P3]/[T03]/[DIST]`.
- **Check C (Constants & permitted changes):** Every named constant and numeric factor in `W2_RULES.md` §3.3 matches its old defining formula. Permitted changes verified exact:
  1. `\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}` (`c2g_s2.tex:34`); `\delta_n(q,t)` in `A4:lemE3` retains `\log(9p)` (`c2g_s1.tex:51`).
  2. `n_{\rm II}` (`c2g_s3.tex:49–63`) drops only `$n\ge5$` and `$\log n\ge2$`; keeps `$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$` and names it `[radius of (G4$'$)]` (used at `c2g_s3.tex:97`).
  3. Notation updates verified: `a\in\R^T` in `(F_\lambda)` (`c2g_s3.tex:105`); `\chi,\chi'` across Part II (`c2g_p2a`, `c2g_p2b`, `c2g_rem`); `\mathsf N_{n\times m}` (`c2g_p2a.tex:142–143`).
- **Check D (Cross-unit interface):** `(D5)` stated in two halves with general floor `g` (`c2g_s0.tex:96–100`), `(D10)` as its upper-half consequence (`c2g_s0.tex:107–111`), matching all consumers (`c2g_s2:165`, `c2g_s3:149,218`, `c2g_rem:199`); `(E3')` first clause listed for $1\le t\le(\log n)^2$ (`c2g_s2.tex:100,111`), matching `\tilde\delta_n:=\varepsilon_2` at $t=\log n$ (`c2g_s3.tex:32,119`); `5e^{-t}=5n^{-4c_HM}` displayed in `c2g_s2.tex:300`, matching `c2g_rem.tex:63`; `lem:B-score`(h) used consistently (`c2g_s0.tex:47`, `c2g_s2.tex:219`, `c2g_p2a.tex:47`); explicitness fixes (`\varkappa\ge1, K\ge1`, contrast-coordinates sentence, missing `C_X` line, both radius arithmetics, failure-set union in `A4:propTransfer`(ii), `n_K=64(k+1)^2`, `(SZ)` from Thm 1 keeping printed `C_{\rm sz}`) all present.
- **Check E (Tangents):** Every cut block of `CP_A.md` §3 is absent; every kept lemma, proposition, labeled display and `\AfourLab` item is mapped to its new unit.
