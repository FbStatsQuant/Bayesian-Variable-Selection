# PORT_REPORT — shortened proof of Theorem 1 into the appendix (agent PORT, Team T1, phase 1)

Branch `port/t1-thm1` from `dept/theory-a1-short` @ `a3d846e9`; units from `origin/dept/theory-t1-short` @ `adced8f7`
(`Theory_work/Dept/short/t1/tex/`, read with `git archive`, branch not merged). Not pushed. No mathematics rewritten.
Everything in `Manuscript/` was produced by `port/port_t1.py` (§5) from the pristine base files; nothing was edited by hand.

**Build** (whole paper, scratch copy outside the repo, pdflatex + bibtex + pdflatex ×3, MiKTeX):

| | base `a3d846e9` | after the port |
|---|---|---|
| pages | 231 | **219** |
| undefined references / citations | 0 | **0** |
| multiply-defined labels | 0 | **0** |
| LaTeX errors | 0 | **0** |
| §A.1 (`app:prelim`) | pp. 47–91 | **pp. 47–78** |
| §A.2 (`app:thm1`) | pp. 91–103 (incl. Prop S, Prop C) | **pp. 78–89** |
| Appendix B (`app:assumptions`) | starts p. 213 | starts p. 199; moved unit = B.1.1, pp. 202–204 |

(First page of a section = page of its heading in `main.aux`; last page = page where the next subsection starts.)

## 1. File-level map

### Units → place

| unit (lines) | goes to | new lines |
|---|---|---|
| `T1_thm1.tex` l.5–35 (`\providecommand{\AoneF}`, opening `app:thm1`, Conventions `A1:sec:conv`) | `appendix/A1_thm1.tex` | 5–35 |
| — new heading `\subsubsection{The fixed-design lemma}\label{T1s:sec-core}` + 1 linking sentence | `A1_thm1.tex` | 37–40 |
| `T1_core.tex` l.3–301 | `A1_thm1.tex` (§A.2.2) | 42–340 |
| — new heading `\subsubsection{From the sample to the population, and the contraction bound}\label{T1s:sec-contract}` | `A1_thm1.tex` | 342 |
| `T1_contraction.tex` l.1–138 | `A1_thm1.tex` (§A.2.3) | 344–481 |
| `T1_thm1.tex` l.37–222 (constants, proof Steps 0–5, complements, Cor 2(i)) | `A1_thm1.tex` (§A.2.4–A.2.7) | 483–668 |
| `T1_design.tex` l.3–327 | `appendix/A0e_design.tex`, under the kept heading `\subsubsection{Random design}\label{sec:B-design}` (l.3) | 5–329 |
| `T1_scale_hell.tex` l.1–137 | `appendix/A0c_tools.tex` | 128–264 |
| `T1_moved_to_appB.tex` l.5–95 (verbatim; one pointer fixed, §2) | `appendix/B_assumptions.tex`, after `prop:B-A5`, its proof and its two commentary paragraphs, before `\paragraph{A6 …}` | 177 (comment), 178–268 |
| `T1_alt_E2.tex` | not ported (as instructed) | — |

Leading `%` provenance lines of each unit are stripped; `A1_thm1.tex` carries a 3-line header naming the script.

### Old blocks → fate (line ranges of the base files)

| old block | fate | after |
|---|---|---|
| `A1_thm1.tex` l.1–455 | **replaced** by the units above | `A1_thm1.tex` l.1–668 |
| `A1_thm1.tex` l.456–547 (`A1:sec:slack`, `A1:lem:super`, `A1:prop:S`) | **moved** (unit text) | `B_assumptions.tex` l.178–268 |
| `A1_thm1.tex` l.548–680 (`A1:sec:A5`, `A1:prop:C`, commentary) | **deleted** (= `prop:B-A5`) | — |
| `A0f_proof_D.tex` (216) | **deleted** (`git rm`); `\input` removed from `A0_preliminaries.tex` (old l.40) | — |
| `A0a_setting.tex` l.72–87 (heading `sec:theory-density`, `thm:th-dist`, its paragraph) | **deleted** (range verified: the next heading, `sec:theory-selection`, is old l.88, now l.72) | — |
| `A0c_tools.tex` l.128–291 (Setting, `lem:B-scale`, remark, `lem:B-hell`, remark) | **replaced** by `T1_scale_hell.tex` | l.128–264 |
| `A0c_tools.tex` l.292–315 (`lem:B-window`, proof, the "$M=1$" sentence) | **deleted** (now in `T1_design.tex`) | — |
| `A0d_cited.tex` l.73–157 (Design events, `prop:B-conc`, Posterior contraction paragraph, `prop:B-contract`, the $\mathcal E^{\rm int}_t$ sentence) | **deleted** (design → A0e; contraction → §A.2) | — |
| `A0e_design.tex` l.5–89 (opening, $M_E,M_C,M^{\rm sel}_E$, `lem:B-des`, proof, three remarks) | **replaced** by `T1_design.tex` | l.5–329; old l.90–288 (from `lem:B-floor`'s setting on) untouched, now l.331–529 |
| `A0i_cited_proofs.tex` l.18–48 (`lem:B-aux-subg`) | **deleted** (now in `T1_design.tex`) | — |
| `A0i_cited_proofs.tex` l.141–161 (`lem:B-aux-ridge`) | **deleted** (now in `T1_core.tex`) | — |
| `A0i_cited_proofs.tex` l.203–814 (proof of `prop:B-conc`; roadmap and Constants paragraphs; `lem:B-aux-core`; `lem:B-aux-transfer`; proof of `prop:B-contract`) | **deleted** (design proof → A0e; the rest → §A.2) | — |
| `A0d` "Fixed designs" (l.16–22), `def:B-fd` (l.46–63), $J^{\rm samp}_n$/$m_n(t)$ display (l.65–71); everything of `def:B-msharp`, `prop:B-cutoff`, `prop:B-fd`, `-fd-exp`, `-lb`, `lem:B-floor`, `lem:B-unif`, `lem:B-aux-fd`, `A0g`, `thm:th-select`, `cor:th-fixed`, `rem:th-thresholds` | **untouched** (phase-1 rule) | — |
| `lem:B-post`, `lem:B-score`, `lem:B-aux-det/-chi/-prior/-tail/-mix`, `A2`–`A7`, main text, `Lean/` | **untouched** | — |

## 2. References fixed, and the label balance

Labels removed by the port (diff of `\newlabel`s, base vs new `main.aux`; 19): `thm:th-dist`, `sec:theory-density`,
`sec:B-proof-D`, `lem:B-D-exc`, `prop:B-D-explicit`, `eq:B-D-constants`, `rem:B-D-as`, `A1:lem:dep`, `A1:prop:C`,
`A1:sec:A5`, `A1:sec:inputs`, `A1:eq:C2`, `A1:sec:support`, `A1:lem:support`, `A1:eq:C4`, `A1:sec:joint`, `A1:lem:joint`,
`A1:eq:C5`, `eq:B-hell-affine`. Labels added (6): `T1s:def-fd`, `T1s:mn`, `T1s:null`, `T1s:density`, `T1s:sec-core`,
`T1s:sec-contract`. **No label has no definition and none has two** (0 undefined, 0 multiply defined). Every other
label of the moved items (`prop:B-contract`, `eq:B-contract`, `lem:B-aux-core`, `-transfer`, `-ridge`, `-subg`,
`eq:B-aux-*`, `prop:B-conc`, `lem:B-des`, `lem:B-window`, `lem:B-scale`, `lem:B-hell`) is defined exactly once.
`def:B-fd` (A0d) and `T1s:def-fd` (§A.2) are two definitions of (E), (C), (ND) under different labels: no clash; A0d's has
priority in phase 1 (all old citations still point to it, including `T1_contraction.tex`'s own `Definition~\ref{def:B-fd}`, new l.393).

Every surviving reference to a removed label (own grep over `Manuscript/jrssb_draft/**/*.tex`; `REDIRECTS.md` was built
on `0d86a942`, before A0h was removed, so its line numbers are stale; its list agrees with the grep):

| label | file:line (new) | action |
|---|---|---|
| `thm:th-dist`, `cor:th-fixed` range | `A0_preliminaries.tex`:25 | "Propositions th-dist–cor:th-fixed … density consistency and the selection" → "Propositions `thm:th-select` and `cor:th-fixed` … the selection" |
| `thm:th-dist`, `sec:B-proof-D` | `A0_preliminaries.tex`:29–31 | roadmap: "proofs of Propositions th-dist and th-select rest" → "proof of Proposition `thm:th-select` rests"; "Sections B-proof-D and B-proof-S prove …" → "Section `sec:B-proof-S` proves Propositions `thm:th-select` and `cor:th-fixed`" |
| `A0f_proof_D` | `A0_preliminaries.tex` old l.40 | `\input` deleted; header comment l.2, 4–5 updated |
| `thm:th-dist`, `sec:B-proof-D` | `A0a_setting.tex`:9–12 | "three auxiliary results … Propositions th-dist–cor:th-fixed … Sections B-proof-D and B-proof-S" → "two auxiliary results … Propositions `thm:th-select` and `cor:th-fixed` … Section `sec:B-proof-S`" |
| `thm:th-dist`, `sec:B-proof-D` | `A0a_setting.tex` old l.72–87 | deleted with the block |
| `thm:th-dist`, `eq:B-D-constants`, `sec:B-proof-D` | `A0b_notation.tex`:68 | row $c_H,M_0,n_0(M)$ → "Theorem `thm:dist`", `\eqref{A1:eq:consts}`, Sec. `A1:sec:const` |
| `sec:B-proof-D` | `A0b_notation.tex`:87 | row $\mathcal E_{\rm des},\mathcal E^M_{\rm des}$: the $\mathcal E^M_{\rm des}$ half (removed material) deleted |
| (moved, not removed) | `A0b_notation.tex`:86, 88, 89 | "Sec. `sec:B-cited`" → "Sec. `sec:B-design`" (design events, $\bar\zeta,\hat\Sigma^\zeta,\Theta_T$, $c_1,c_2,n_B,g_0$ now defined there) |
| `thm:th-dist` | `A0b_notation.tex`:91 | "(Proposition th-dist)" → "(Theorem `thm:dist`)" |
| `sec:B-proof-D` | `A0b_notation.tex`:114 | "; Sec. B-proof-D" dropped |
| `eq:B-D-constants` | `A0b_notation.tex`:119 | → "Sec. `A1:sec:const`" |
| `thm:th-dist`, `sec:B-proof-D` | `A0b_notation.tex` old l.120 | row $\mathrm{Bad}_t,\mathcal F_n,\mathcal E^{\rm const}$ deleted (only meaning was A0f) |
| `thm:th-dist` | `A0b_notation.tex`:164 | "for Proposition th-dist" → "for Theorem `thm:dist`" |
| `thm:th-dist` | `A0c_tools.tex` old l.289 | deleted with the B-hell remark (unit replaces it) |
| `thm:th-dist` | `A0d_cited.tex`:3 (heading), :5 | "Propositions th-dist and th-select" → "Proposition `thm:th-select`" (heading: "Results used in the proof of Proposition th-select") |
| `thm:th-dist`, `sec:B-proof-D`, `prop:B-conc`, `prop:B-contract` | `A0d_cited.tex`:9–11 | "Propositions cutoff and B-conc serve … Proposition B-contract serves th-dist (Section B-proof-D)." → "Proposition `prop:B-cutoff` serves the design lemmas …" |
| `thm:th-dist` | `A0e_design.tex` old l.14 | replaced with the opening |
| `prop:B-conc`, `prop:B-contract` | `A0i_cited_proofs.tex`:5 | roadmap: dropped from the list of propositions proved here |
| `lem:B-aux-transfer` (+ two citations) | `A0i_cited_proofs.tex`:9 | clause "and, in Lemma transfer, Sauer's lemma … \citep{AnthonyShaweTaylor1993}" dropped; both citations remain in §A.2 (`T1_contraction.tex`) |
| `lem:B-aux-subg`, `-ridge`, `-core`, `-transfer` | `A0i_cited_proofs.tex`:12–14 | "Lemmas subg–mix … sub-Gaussian …, ridge …; three further lemmas …" → "Lemmas `lem:B-aux-det`–`lem:B-aux-mix` … a further lemma … `lem:B-aux-fd`" |
| `A1:lem:dep` | `B_assumptions.tex`:183 (moved unit, source l.462) | "By Lemma~\ref{A1:lem:dep}" → "By Section~\ref{A1:sec:const}" (REDIRECTS B2) |
| `A1:prop:C`, `A1:sec:A5` | — | no reference outside the deleted A1 text (grep) |
| `lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as`, `A1:*` dead labels | — | referenced only from deleted text |

Main text (`sections/`): **no edit needed** (no reference to a removed label). `Lean/`: **no edit**. The only hits are
`` `thm:th-dist` `` in archival comments that name the label of an earlier paper (`Lean/archive/thm1-original/…/Proof.lean`:262,
`Statement.lean`:5; `thm1-v1-presize` and `thm2-original` copies; `Lean/BRIEF.md`:13, `HANDOFF.md`:1, `plan/NEON_CP1_*`);
they point at `03_theory.tex` of another branch, not at this paper, so they are not dangling pointers into it.

## 3. Lines and pages

| file | lines before → after |
|---|---|
| `A1_thm1.tex` | 680 → 668 (of which 92 moved to B, 133 deleted; 299 + 138 core/contraction lines come in from §A.1) |
| `A0f_proof_D.tex` | 216 → deleted |
| `A0_preliminaries.tex` | 42 → 41 |
| `A0a_setting.tex` | 159 → 143 |
| `A0b_notation.tex` | 166 → 165 |
| `A0c_tools.tex` | 315 → 264 |
| `A0d_cited.tex` | 207 → 121 |
| `A0e_design.tex` | 288 → 529 (+ design block from A0d, A0i, A0c) |
| `A0i_cited_proofs.tex` | 1109 → 443 |
| `B_assumptions.tex` | 633 → 725 |
| **total of these files** | 3815 → 3099 (−716) |

Pages: whole paper 231 → 219 (−12). §A.1 pp. 47–91 → 47–78 (45 → 32 pages incl. shared pages); §A.2 pp. 91–103 →
78–89 (13 → 12, now containing the fixed-design lemma and the contraction bound, and no longer Props S and C).
Appendix B gains B.1.1 (pp. 202–204).

## 4. Expected conflicts with Team T2's deletion commit

T2 deletes the selection parts of `A0d`, `A0e`, `A0i`, `A0g`, `A0a` l.89–160. Hunk by hunk:

| file | my hunk | T2's likely hunk | conflict? | resolution |
|---|---|---|---|---|
| `A0_preliminaries.tex` | header comment l.2, 4–5; roadmap l.24–31; `\input{A0f}` | roadmap (drops `thm:th-select`, `cor:th-fixed`, `sec:B-proof-S`); `\input{A0g}` (adjacent line) | **yes** (roadmap; adjacent inputs) | delete both `\input`s; roadmap = T2's text with no mention of `thm:th-dist`/`sec:B-proof-D` (mine already has none) — keep whichever sentence survives both deletions |
| `A0a_setting.tex` | roadmap l.9–12; delete l.72–87 | delete l.88–160 (adjacent: my end anchor is its first line) | **yes** | delete l.72–159 in one; roadmap: if no auxiliary proposition is left, T2's wording (or drop the sentence) |
| `A0b_notation.tex` | rows l.68, 86–89, 87, 91, 114, 119, old 120; l.165 | selection rows (old l.69–72, 87, 92, 113, 117–118, 121–123), l.165–166 | **yes** at row 87 (both edit it), at 119–121 (adjacent), at l.165 (same sentence: th-dist and th-select) | row 87: delete (T2) ; 119–121: union; l.164: "Each proof uses one window only: $c=C_qM+1$ for Theorem 1" (or T2's) |
| `A0c_tools.tex` | replace l.128–291, delete l.292–315 (incl. the "$M=1$ … proof of Proposition th-select" sentence) | possibly the same sentence l.314–315 | only if T2 touches it | delete |
| `A0d_cited.tex` | heading/roadmap l.3–14; delete l.73–157 | `def:B-msharp`, `prop:B-cutoff`, (F$_\lambda$)/(F$_w$)/(BM) items, $J^{\rm samp}$, l.158–end | **yes**: roadmap; my end anchor l.158 is T2's start | union of deletions. What is left is "Fixed designs", `def:B-fd` (E, C, ND) and the $m_n(t)$ display, which duplicate `T1_core.tex` (`T1s:def-fd`, `T1s:mn`): **lead's decision** — delete A0d entirely and redirect `def:B-fd` → `T1s:def-fd` (cited by `T1_contraction.tex`, `A0b`:112, `A0e`, A1 units) |
| `A0e_design.tex` | replace l.5–89 | delete from l.90 (`lem:B-floor` setting) to end | **yes** (adjacent) | keep my l.1–329, drop the rest. This also removes the one dangling symbol of phase 1 ($M^{\rm sel}_E$, §6) |
| `A0i_cited_proofs.tex` | roadmap l.5–16; delete 18–48, 141–161, 203–814 | proof of `prop:B-cutoff` (190–201), l.815–end (`lem:B-aux-fd`, `prop:B-fd`, `-fd-exp`, `-lb`), roadmap | **yes**: roadmap; 201/203 and 814/815 adjacent | union; then A0i holds only `lem:B-aux-det/-chi/-prior/-tail/-mix` and its heading "Proofs of the results of Section B-cited" no longer fits: lead decides (rename, or move the five tools) |
| `A0g`, `A1_thm1`, `B_assumptions`, `A0f` | — / mine only | T2 only / — | no | — |

**Recommended phase-2 procedure instead of a textual rebase:** reset the work branch to the new base (T2's commit on
`dept/theory-a1-short`), re-run `port_t1.py` with `--base HEAD` and the final units; each edit whose old text T2 has
already removed or rewritten is reported by name, and is then either dropped (T2 removed it) or adjusted in the script.
This avoids resolving 6 conflicted files by hand.

## 5. The port script

`Theory_work/Dept/short/t1/port/port_t1.py` (and `build_paper.sh`, the scratch build used above).

```
# from the repo root, on the work branch, with a clean tree:
python -I Theory_work/Dept/short/t1/port/port_t1.py <units_dir> [--base <git-ref>] [--anchor-appB "<text>"]
git add -A Manuscript/jrssb_draft/appendix   # the script deletes A0f_proof_D.tex; this stages the removal
bash Theory_work/Dept/short/t1/port/build_paper.sh "$(pwd)/Manuscript/jrssb_draft" <scratch_dir>
```

- `<units_dir>`: any folder with the six `T1_*.tex` units (e.g. `tex/` or `tex_wp/` of `dept/theory-t1-short`,
  extracted with `git archive origin/dept/theory-t1-short Theory_work/Dept/short/t1 | tar -x -C <dir>`).
- It reads every target file from `--base` (default `HEAD`) with `git show`, so it always starts from the pristine
  base and a re-run is idempotent; it never reads the working tree's appendix files.
- Cuts are made at text anchors (headings, `\begin{lemma}[…]\label{…}` lines), never at line numbers; every anchor and
  every pointer edit must match exactly once, otherwise the script lists all failures and writes nothing.
- `--anchor-appB` moves the insertion point of the moved unit in `B_assumptions.tex` (default: before
  `\paragraph{A6 (Bounded signal-to-noise ratio).}`).
- A unit with a different heading at the split point (`\subsubsection{Constants and what they depend on}` in
  `T1_thm1.tex`) or a missing `Fix $s\ge1$` in the moved unit is reported as a failure.

## 6. Could not place / does not fit

1. **Placement in Appendix B (please confirm).** "Right after `prop:B-A5` and its proof" is read as after the proof
   *and* its two commentary paragraphs ("What the proposition does and does not say", "Literature"), before
   `\paragraph{A6 …}`. Because the unit is a `\subsubsection` (B.1.1) inside `\subsection{Model and design: A1–A6}`,
   the paragraphs A6, "A3–A6 for the candidate problem" and "Thresholds" now sit under the B.1.1 heading. Options:
   (a) insert at the end of `app:B-model` (before `\subsection{Identifiability …}`): `--anchor-appB "\subsection{Identifiability"`;
   (b) keep the place and demote the heading to `\paragraph`. Not changed by me (verbatim rule).
2. **Verbatim text of the moved unit that no longer fits its place** (not changed): l.180 "This section and the next
   prove commentary that accompanies Theorem 1; nothing in the proof above depends on them" — "the next" was the
   deleted Prop C section, and "the proof above" is no longer above. Suggest "This section proves commentary on
   Theorem~\ref{thm:dist}; the proof in Section~\ref{app:thm1} does not depend on it." `B2_result_remarks.tex` l.20–23
   (remark 4) still has no pointer to `A1:prop:S` (REDIRECTS §9 proposes one; not added: B2 is outside this commit's scope).
3. **$M^{\rm sel}_E$ loses its definition in phase 1.** It was defined in the replaced A0e opening (old l.11) and is
   used by T2's `lem:B-floor` block (A0e new l.357, 369, 395) and `A0g`:35, 40, 48, 169. No LaTeX error; disappears
   with T2's deletion. If T2 lands *after* this commit and keeps any of it, restore the one display line.
4. **`rem:th-thresholds`** is cited by `lem:B-window`(a) (A0e new l.247; FIXLIST #1, still OPEN in the units) and by A0b
   l.66, 71. It resolves now (A0a still defines it); after T2's deletion it becomes undefined unless FIXLIST #1 lands
   (→ `\eqref{eq:csel}`).
5. **Duplicated material (no label clash):** "Fixed designs" paragraph and (E), (C), (ND) appear in A0d (`def:B-fd`) and
   in §A.2 (`T1s:def-fd`); the $m_n(t)$ display appears in A0d (unlabelled) and §A.2 (`T1s:mn`). See §4, A0d row.
6. **Consistency between units (not a port issue, reported):** `T1_thm1.tex` names the four events of
   `prop:B-contract` $G_t,\mathcal T_{1,t},\mathcal I_t,\mathcal H_t$ ("in its order"), while `T1_contraction.tex` names
   them $\mathcal E^{\rm if}_t,\mathcal E^{\rm tr}_t,\mathcal E^{\rm int}_t,\mathcal E^{\rm post}_t$ (and A0b l.114 lists the
   latter); `T1_contraction.tex` states `prop:B-contract` for unit noise with $t\le\sqrt n$ and no $\kappa_0$, while
   WRITER_RULES ruling 5 (HOLD) asks for general $\kappa_0$, $\sigma_*^2$ — A0b l.115 still lists $\kappa_0$.
7. **Environment / macros:** `definition` (used by `T1_core.tex`) is defined in `A0_preliminaries.tex` l.10–11 with a
   global `\newtheorem` before any `\input`, so it is in scope in `A1_thm1.tex` (FIXLIST #4: closed by placement; the
   build confirms). `\AoneF` is `\providecommand`ed at the top of `A1_thm1.tex` (from the unit). No other unknown macro,
   environment, heading level or label; no reference in a unit to a label that exists nowhere (0 undefined).
8. **Prose without `\ref`** (REDIRECTS B8): `A4_cor2g_part2.tex`:533 and `A5_cor3.tex`:529–530 (a `\todo`) state that the
   response is non-constant a.s.; the paper proof is now `\eqref{T1s:null}`. Not edited (later sections; no removed label).
