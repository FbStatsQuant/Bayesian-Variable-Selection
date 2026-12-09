# PORT_REPORT — shortened proof of Theorem 1 into the appendix (agent PORT, Team T1, phase 2)

Branch `port/t1-thm1-p2` from `dept/theory-a1-short` @ `c5bb1840` (misspecification removal, new Cor 2G text, Team
T2's selection cut, T2's §A.3 port with `A0t_tools.tex`, Cor 2G remark). The port was first built on `062cc396`
(209 → 196 pp, 0/0/0) and then re-run on `c5bb1840`, not rebased. The only change the new base forced: the roadmap
cut in `A0_preliminaries.tex` keeps T2's `sec:B-posttools` sentence. `A0t_tools.tex` defines only `A2:*` and
`sec:B-posttools`, so no label clashes with the units. Units: `origin/dept/theory-t1-short` @ `298f244f`, `Theory_work/Dept/short/t1/tex_wp/`
(`T1_thm1`, `T1_bridge`, `T1_core`, `T1_contraction`, `T1_design`, `T1_scale_hell`, `T1_moved_to_appB`; not
`T1_alt_E2`, not `J3_*`). Every change in `Manuscript/` is produced by `port/port_t1.py` from the base files. No
mathematics is rewritten. Phase 1 (base `a3d846e9`, units `tex/` @ `adced8f7`) is commit `296ee916` on `port/t1-thm1`,
which is superseded by this commit.

## 0. Acceptance

| | base `c5bb1840` | after the port |
|---|---|---|
| pages, whole paper | 208 | **195** |
| §A.1 `app:prelim` | pp. 47–81 | **pp. 47–67** |
| §A.2 `app:thm1` | pp. 81–93 (incl. Props S and C) | **pp. 67–78** |
| §A.3 starts | p. 93 | p. 78 |
| Appendix B `app:assumptions` | starts p. 190 | starts p. 175; moved unit = B.1.1, p. 179 (B.2 starts p. 180) |
| undefined references / undefined citations | 0 / 0 | **0 / 0** |
| multiply-defined labels | 0 | **0** |
| LaTeX errors | 0 | **0** |
| overfull boxes > 1pt in the ported text | — | **none** |

The build is the whole paper in a scratch copy outside the repo: pdflatex, bibtex, pdflatex ×3. The first page of a
section is the page of its heading (`main.aux`). The last page is the page where the next subsection starts.

**Overfull boxes.** The paper has 3 overfull boxes, all present in the base and none in ported text:
`A3_thm3.tex` 138–141 (19.1pt), `A4_cor2g_part2.tex` 479–484 (1.6pt), `A7_thm5.tex` 767–774 (15.9pt).

**Hand-typed section or equation numbers** (FIXLIST 6). I grepped the ported files (`A1_thm1`, `A0e`, `A0c`, `A0a`,
`A0b`, `A0i`, `A0_preliminaries`, and the moved block of `B_assumptions`) for `A.n`, `(A.n)`, `Section~n`, `Lemma~n`
and similar. None is printed by hand. The only hits are citations into external works: `\citep[Section~3]` and
`[Theorem~5.1]{BoucheronBousquetLugosi2005}` (`A1_thm1.tex` l.399, 404), and "Lemma~1 of LaurentMassart2000"
(`A0i` l.60).

## 1. File-level map

| unit / old block | fate | where now |
|---|---|---|
| `T1_thm1` opening and Conventions (`app:thm1`, `A1:sec:conv`) | placed | `A1_thm1.tex` l.5–35 |
| `T1_bridge` (paragraph and Table `T1s:tab-bridge`) | placed at the end of `A1:sec:conv`, after the itemize | `A1_thm1.tex` l.37–66 |
| new heading `T1s:sec-core` and 1 linking sentence | new | l.68–71 |
| `T1_core` (Fixed designs, `def:B-fd`, `eq:B-mnt`, `lem:B-aux-ridge`, constants, `lem:B-aux-core`) | placed | l.73–373 |
| new heading `T1s:sec-contract` | new | l.375 |
| `T1_contraction` (`lem:B-aux-transfer`, `prop:B-contract`) | placed | l.377–516 |
| `T1_thm1` from Constants to the end | placed | l.518–705 |
| `T1_design` | `A0e_design.tex` under the kept heading `\subsubsection{Random design}\label{sec:B-design}` (FIXLIST 16) | `A0e` l.5–333 |
| `T1_scale_hell` | `A0c_tools.tex` | l.128–266 |
| `T1_moved_to_appB` (verbatim; its `A1:lem:dep` pointer was already fixed in the unit) | `B_assumptions.tex`, at the end of `app:B-model`, before `\subsection{Identifiability …}` (lead's call; first sentence reworded, §4) | l.204–295 |
| old `A1_thm1.tex` (680 lines) | replaced. l.456–547 moved to B. Prop C (`A1:prop:C`, `A1:sec:A5`) deleted: it is `prop:B-A5` | — |
| `A0f_proof_D.tex` (216) | deleted, with its `\input` | — |
| `A0d_cited.tex` (126) | **deleted**, with its `\input` (instruction 2). After T2's cut it held only material the units carry: Fixed designs, `def:B-fd`, the `eq:B-mnt` display with `def:B-msharp` (→ `T1_core`); Design events and `prop:B-conc` (→ `T1_design`); `prop:B-contract` (→ `T1_contraction`). Its label `sec:B-cited` goes; every pointer to it is redirected (§2) | — |
| `A0a` l.71–85 (`sec:theory-density`, `thm:th-dist` and its paragraph) | deleted | — |
| `A0c` l.128–291 (Setting, `lem:B-scale`, `lem:B-hell`, remarks) | replaced by `T1_scale_hell` | l.128–266 |
| `A0c` l.292–315 (`lem:B-window`, proof, "$M=1$" sentence) | deleted (now in `T1_design`) | — |
| `A0e` l.5–85 (opening, $M_E,M_C$, `lem:B-des`, three remarks) | replaced by `T1_design` | — |
| `A0i` l.16–46 `lem:B-aux-subg`; l.139–159 `lem:B-aux-ridge`; l.188–798 (proof of `prop:B-conc`; roadmap, constants, `lem:B-aux-core`, `lem:B-aux-transfer`, proof of `prop:B-contract`) | deleted (now in `T1_design` / §A.2) | — |
| `A0i` l.1–15 (heading and intro) | rewritten (instruction 5). Heading "Auxiliary lemmas", label `sec:B-cited-proofs` kept. The file holds `lem:B-aux-det`, `-chi`, `-prior`, `-tail`, `-mix` | `A0i` l.1–11 |

Lines per file (`062cc396`/`c5bb1840` → port; the two bases differ only in `A0_preliminaries`, 41/45 lines): `A1_thm1` 680 → 705; `A0f` 216 → 0; `A0d` 126 → 0; `A0e` 85 → 333; `A0c` 315 → 266;
`A0i` 798 → 130; `A0a` 85 → 68; `A0b` 158 → 156; `A0_preliminaries` 45 → 40; `B_assumptions` 633 → 725;
`B2_result_remarks` 302 → 303. Total: 3443 → 2822 (−621).

## 2. Labels and redirects

**Label balance** (from `\newlabel` in `main.aux`, base `c5bb1840` vs port).

Removed (21): `thm:th-dist`, `sec:theory-density`, `sec:B-cited`, `def:B-msharp`, `sec:B-proof-D`, `lem:B-D-exc`,
`prop:B-D-explicit`, `eq:B-D-constants`, `rem:B-D-as`, `eq:B-hell-affine`, `A1:lem:dep`, `A1:prop:C`, `A1:sec:A5`,
`A1:sec:inputs`, `A1:eq:C2`, `A1:sec:support`, `A1:lem:support`, `A1:eq:C4`, `A1:sec:joint`, `A1:lem:joint`, `A1:eq:C5`.

Added (5): `T1s:sec-core`, `T1s:sec-contract`, `T1s:tab-bridge`, `T1s:null`, `T1s:density`.

Labels that move but keep their names: `def:B-fd`, `eq:B-mnt` (`T1s:mn` is renamed in the units, FIXLIST 8),
`prop:B-conc`, `prop:B-contract`, `eq:B-contract`, `lem:B-aux-subg`, `-ridge`, `-core`, `-transfer`, `eq:B-aux-*`,
`lem:B-window`, `lem:B-des`, `lem:B-scale`, `lem:B-hell`, `A1:sec:slack`, `A1:lem:super`, `A1:prop:S`.

Every label is defined exactly once, and no reference is undefined.

**Redirects made.** Line numbers are those after the port. Each row is a surviving reference to a removed label.

| label | file:line | action |
|---|---|---|
| `thm:th-dist`, `sec:B-cited`, `sec:B-proof-D` | `A0_preliminaries.tex`:24–28 | roadmap rewritten: setting, notation, tools, design, auxiliary lemmas; "The proof of Theorem `thm:dist`, with the lemmas that only it uses, is in Section `app:thm1`" |
| `A0d`, `A0f` | `A0_preliminaries.tex` old l.38, 40; header comment l.1–5 | `\input`s deleted; comment updated (FIXLIST 11) |
| `thm:th-dist`, `sec:B-proof-D` | `A0a_setting.tex`:7, 9–11 | heading "Setting and the auxiliary propositions" → "Setting" (label kept); roadmap → "Theorem `thm:dist` and Corollary `cor:many`(i) are proved in Section `app:thm1`; the selection results … in Appendix `app:thm2`" |
| `eq:B-D-constants`, `sec:B-proof-D`, `thm:th-dist` | `A0b_notation.tex`:68 | → Theorem `thm:dist`, `\eqref{A1:eq:consts}`, Sec. `A1:sec:const` (FIXLIST 12) |
| `sec:B-proof-D` | `A0b` old l.86 | row $\mathcal E^M_{\rm des}$ deleted (removed material; the proof writes $\mathcal E^+$) |
| `sec:B-cited` | `A0b`:85, 86, 87 | → Sec. `sec:B-design` (design events; $\bar\zeta,\hat\Sigma^\zeta,\Theta_T$; $c_1,c_2,n_B,g_0$) |
| `thm:th-dist` | `A0b`:89 | → Theorem `thm:dist` |
| `sec:B-cited` | `A0b`:91, 92 | → Sec. `T1s:sec-core` ($e,\P_e,\E_e$; $\Pi_{X,\vartheta^*,e}$: defined in Fixed designs, now in `T1_core`) |
| `sec:B-proof-D` | `A0b`:110 | "; Sec. B-proof-D" dropped; events renamed $G_t,\mathcal T_{1,t},\mathcal I_t,\mathcal H_t$ ($\mathcal G$ the intersection); l.111: $\kappa_0$ dropped (lead's calls, §4) |
| `eq:B-D-constants` | `A0b`:113 | → Sec. `A1:sec:const` |
| `thm:th-dist`, `sec:B-proof-D` | `A0b` old l.115 | row $\mathrm{Bad}_t,\mathcal F_n,\mathcal E^{\rm const}$ deleted (only meaning was A0f) |
| (moved content) | `A0b`:115, 118 | "Sec. `sec:B-cited-proofs`" → Sec. `T1s:sec-core` ($\mathsf e,\mathsf y,\hat b,\mathsf Q_S,\mathsf q(S)$; $\mathsf f$: defined in the core's proof) |
| `thm:th-dist` | `A0b`:155 | → Theorem `thm:dist` |
| `thm:th-dist` | `A0c` old l.289 | removed with the B-hell remark (replaced by the unit) |
| `thm:th-dist`, `sec:B-cited`, `prop:B-conc` | `A0e` old l.5–13 | removed with the replaced opening |
| `sec:B-cited`, `sec:B-proof-D`, `prop:B-conc`, `prop:B-contract`, `lem:B-aux-subg`, `-core`, `-transfer` | `A0i`:1–11 | heading and intro rewritten (FIXLIST 14, instruction 5); the Sauer and Anthony–Shawe-Taylor citations stay with the transfer lemma in §A.2 |
| `def:B-msharp` (temporary anchor) | old `A1_thm1.tex` l.306, `A0d` l.41 | gone with both (FIXLIST 7); §A.2 cites `eq:B-mnt` |
| `A1:prop:S` (moved) | `B2_result_remarks.tex`:22 | pointer added: "(Proposition `A1:prop:S` in Appendix `app:assumptions`.)" (FIXLIST 17) |
| `A1:prop:C`, `A1:sec:A5`, `lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as`, dead `A1:*` | — | no reference outside deleted text |

**FIXLIST 6–17.**

- 6 grep clean (§0).
- 7 done.
- 8 done: `eq:B-mnt` is defined at `A1_thm1.tex`:94 and cited by `A0b`:90.
- 9 note only.
- 10 done: no second label is kept.
- 11, 12 done.
- 13: `eq:th-dens`, `eq:th-truth` stay in `A0a`, which is kept; no action.
- 14 done.
- 15 listed: `A4_cor2g_part2.tex`:533 and `A5_cor3.tex`:529–530 mention the null constant-response fact, whose anchor is now `\eqref{T1s:null}`. Not edited. The `A0e` mention went with the replaced remarks.
- 16 done.
- 17 done.

`A2`–`A5`, `sections/` and `Lean/` are not touched.

## 3. The script

`Theory_work/Dept/short/t1/port/port_t1.py <units_dir> [--base <ref>] [--anchor-appB <text>]`, then
`git add -A Manuscript/jrssb_draft`. `build_paper.sh <paper_dir> <scratch_dir>` runs the build.

The script reads every target file from `--base` with `git show`, so it is idempotent. It cuts at text anchors only,
and an anchor or edit that does not match exactly once aborts the run with nothing written. It renames
`T1s:mn` → `eq:B-mnt` inside the units on the fly.

## 4. Open points — closed by the lead (2026-12-09), applied in the follow-up commit through the script

1. **Placement in Appendix B.** The moved unit is now inserted at the end of `app:B-model`, before
   `\subsection{Identifiability …}` (the script's new default `--anchor-appB`). B.1.1 is on p. 179, and B.2
   (`app:B-id`) starts on p. 180, so no later paragraph reads as part of the moved unit. The `B2_result_remarks.tex`
   pointer (l.24, `A1:prop:S` in `app:assumptions`) still resolves.
2. **First sentence of the moved unit**, replaced by the script: "This section proves commentary on
   Theorem~\ref{thm:dist}; the proof in Section~\ref{app:thm1} does not depend on it." Every other line of the unit
   is verbatim.
3. **`A0b_notation.tex` contraction rows** (l.110–111).
   - Events: $G_t$, $\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$, as `T1_contraction` (tex_wp) and `T1_thm1` name
     them. The row also keeps "their intersection", written $\mathcal G$ as in Step 5 of the proof.
   - $\kappa_0$ dropped from the constants row.
   - Nothing else in the table changed.
   - Correction to the earlier version of this point: in the tex_wp units both `T1_thm1` and `T1_contraction`
     already use $G_t,\dots$; only `A0b` used the old names.
4. **`A0i` intro:** wording stands.

No open points remain from the port.
