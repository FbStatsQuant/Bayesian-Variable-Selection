# Integration of the T2 selection-branch cut with T1's commit a3d846e9

T2 seat W2-A, 2026-12-09. Checkout `...\t2-a1-integration`, branch `t2/a1-cut`. The lead applied
`selection_cut.patch` with `git apply --3way` on top of a3d846e9 (T1: misspecification branch removed). I resolved the
conflicts, made the follow-up edits the lead relayed (with T1's consent for T1's text), staged with `git add`, and
compiled outside the repository. I made no commit, push, reset or switch. While I was working, the lead committed the
staged state as **c542120c** ("WIP, local") on top of C2G's **beae3dc1** (shortened Cor 2G). In the worktree someone
else removed the `lem:B-floor` anchor (unstaged change to `A0e_design.tex`; C2G's new A4 files no longer cite it). The
final compile below is of exactly that tree: HEAD c542120c plus that unstaged change. I checked it with `diff -r`
after the build.

## 1. Conflicts and how each was resolved

"ours" = T1 (a3d846e9); "theirs" = my patch. In each case the result is the text that is true after both cuts.

| file | hunk | resolution |
|---|---|---|
| `A0_preliminaries.tex` | roadmap (l.22–33) | Rewritten for the single survivor: "states, as Proposition `thm:th-dist`, the result on density consistency …; its proof is kept here"; `sec:B-cited` serves "the proof of Proposition `thm:th-dist`"; "Section `sec:B-proof-D` proves Proposition `thm:th-dist`." |
| `A0_preliminaries.tex` | `\input` list | Neither `A0g_proof_S` nor `A0h_proof_M` is input. Header comments (outside the conflict) updated: "auxiliary proposition (density consistency)"; "A0f proof of the auxiliary proposition"; one added sentence records the removal of the selection branch next to T1's sentence on the misspecification branch |
| `A0a_setting.tex` | opening count (l.9–13) | "use **one** auxiliary result on the exact posterior: the consistency of the fitted density. The selection results are Theorem `thm:select` and Corollary `cor:fixed`, proved in Appendix `app:thm2`. Proposition `thm:th-dist` is stated below, with its proof in Section `sec:B-proof-D`." Header comment updated the same way |
| `A0a_setting.tex` | T1 kept the rate sentence and `cor:th-fixed`; I kept the misspecification branch | Both deleted |
| `A0d_cited.tex` | opening sentences | "The proof of Proposition `thm:th-dist` combines …; Sections `sec:B-design`–`sec:B-proof-D` …"; T1's deletion of the `thm:th-mis` sentence kept |
| `A0e_design.tex` | T1's redirect inside `rem:B-csel` (→ `prop:B-Cbeta`) vs my deletion of l.89–288 | My deletion plus the `lem:B-floor` anchor. T1's redirect lay in deleted text. The anchor was later removed by someone else (see above) |
| `A0i_cited_proofs.tex` | opening | "proves Propositions `prop:B-conc` and `prop:B-contract`, in this order"; range "no result of Sections `sec:B-design`–**`sec:B-proof-D`**" (T1's `sec:B-proof-S` goes with my cut) |
| `A0b_notation.tex`, `A0c_tools.tex` | applied cleanly; re-checked | T1's nine row deletions, the deleted sentence and the Table 3 caption are consistent with my rows. Nothing points at a removed label (full `\ref`/`\eqref` scan) |

## 2. Follow-up edits (lead's relay, T1's consent)

- **`rem:th-thresholds` removed entirely** (tag `A0a` l.129–145, 17 lines). Its pointer to `thm:th-select` had briefly
  been changed to `thm:select`; that line went with the remark. Where its readers now point:
  - `A0a` tag l.63–65: the clause "when Assumption A7′(b) holds only from some index on, it may also depend on that
    index $n_\beta$ (Remark …)" is trimmed. It served only the selection propositions (row S2 of O4).
  - `A0a` l.85–86, `A0b` l.68 (row $C_q$), `A0c` l.295–296 (`lem:B-window`(a)): "$C_q$ as in Remark …" →
    `\eqref{eq:csel}`. I checked that `sections/04_main_results.tex` l.49–55 `eq:csel` defines $C_q:=2\{s(A+2)+4\}/\log2$.
  - `A0b` row $\varphi,C_\beta,n_\beta,j_0$ → "Assumption A7′; Theorem `thm:select`(b)"; row $K_\varepsilon,n'_\varepsilon$
    → "Theorem `thm:select` (`Meaning of $\OP$')". These symbols now occur only in the main text, which the tables also index.
  - The other readers (`A0b` 73, `A0d` 209, `A0g`, `A0i` 1074, `A0h` 558) were in deleted text.
  - Lean `SmcBvs/ThmD/Companion.lean` l.11 doc-comment: "Remark `rem:th-thresholds`" → "the display `eq:csel` of the
    main text" (comment only). The frozen copies under `Lean/archive/` keep the old name, as records.
  - `grep -rn "rem:th-thresholds" Manuscript/` → nothing; live `Lean/` (without `archive/`) → nothing.
  - `RETIRED_CLAIMS.md` R11: nothing in the remark is retired; every clause is in Theorem 2, its "Meaning of $\OP$",
    `eq:csel` or `B2_result_remarks.tex`.
- With the remark gone, `thm:th-select` has no reader left anywhere in `Manuscript/` (scan).

## 3. Compile (copy outside the repository; `pdflatex → bibtex → pdflatex → pdflatex`, jobname `main_int`)

| | pre-cut main 586524ea | T1 only (a3d846e9, T1's figure) | integration tree (T1 + T2 + C2G's beae3dc1) |
|---|---|---|---|
| pages | 243 | 231 | **209** |
| undefined references / citations | 0 / 0 | 0 | **0 / 0** |
| multiply defined labels | 0 | 0 | **0** |
| LaTeX errors | 0 | — | **0** |
| §A.1 | pp 47–102 (56 pp) | — | **pp 47–75 (29 pp)** |
| §A.2 (Thm 1) | pp 103–114 | — | **pp 76–88** |
| §A.3 (Thm 2) | pp 115–130 | — | **pp 89–104** (A.4 starts p104) |

The 209 pages include C2G's shortening of §A.5 (beae3dc1), so the total page drop is not due to §A.1 alone. §A.1 went
from 56 to 29 pp. An intermediate build of my resolution alone on a3d846e9, before beae3dc1 and before the remark was
removed, gave 217 pages with 0/0/0.

## 4. Anchors still alive

- **`def:B-msharp`**: `A0d_cited.tex` l.40–41 (comment + `\label{def:B-msharp}%` after `eq:B-mnt`), for
  `A1_thm1.tex` l.306. Remove when T1 points 306 to `\eqref{eq:B-mnt}` (`../T1_REDIRECTS.md` §1).
- **`lem:B-floor`**: gone. It is no longer cited; C2G's beae3dc1 rewrote the A4 files. It was removed in the worktree
  (unstaged) by someone other than me, so `C2G_REDIRECTS.md` is moot.
- No label of T1's cut survives as an anchor (scan).

## 5. Net tex lines (`git diff --numstat`, `Manuscript/jrssb_draft`, §A.1 files plus T1's A1/A5 redirects; C2G's files excluded)

| | net |
|---|---|
| T1's cut alone (586524ea → a3d846e9) | −745 |
| my cut alone, as first delivered (on the tag = 586524ea) | −846 |
| **my cut on top of a3d846e9** (a3d846e9 → c542120c, incl. the remark's removal) | **−865** (+54/−919) |
| with the later removal of the `lem:B-floor` anchor (worktree) | −869 |
| **both cuts together vs main 586524ea** | **−1,610** (−1,614 with the anchor removal) |

## 6. Unresolved

None. One cosmetic point is left as T1 had it: the heading of `sec:theory-setting` still reads "Setting and the
auxiliary propositions" (plural), although one proposition remains.
