# Redirects for Cor 2G (`appendix/A4_cor2g_part1.tex`): owner C2G

T2 seat W2-A, 2026-12-08. Context: the T2 cut of the §A.1 selection branch (`a1cut/selection_cut.patch`, base tag
`pre-cut-t2-selection-branch` = 94290d2c) deletes `lem:B-floor` ("two floors" lemma). T2 did **not** edit the A4 files.
Line numbers below are those of the current file (unchanged by the cut).

**Temporary anchor.** So that the compile has no undefined reference, `A0e_design.tex` now ends with a placeholder
(4 lines, at the place of the deleted lemma):

```tex
\begin{remarkA}\label{lem:B-floor}
The floors formerly stated here are Lemma~\ref{A2:design}, items (iii), (iv) and~(vi).
\end{remarkA}
```

It goes as soon as the three edits below are in. Then `git grep -n "lem:B-floor" -- Manuscript` must return only the
placeholder, which is then deleted (and afterwards nothing).

| line | current text (verbatim excerpt) | replacement | nature |
|---|---|---|---|
| 726 | `\emph{(F$_\lambda$), written out} (the computation of the two-floors lemma, Step~3, with $j_0^\varkappa$ in place of $j_0$` / `Lemma~\ref{lem:B-floor}(iii)). Let` (lines 725–726) | `\emph{(F$_\lambda$), written out} (the computation of Lemma~\ref{A2:design}(iii) and its proof, with $j_0^\varkappa$ in place of $j_0$). Let` | mention ("cf."): the computation is written out in place; no step depends on the cited lemma |
| 760 | `\emph{(S6), written out} (the computation of the two-floors lemma, Step~5 Lemma~\ref{lem:B-floor}(vi)). Let` | `\emph{(S6), written out} (the computation of Lemma~\ref{A2:design}(vi) and its proof). Let` | mention, as above |
| 637 | `\Aimp{T03 sharp-bound argument, [T03R] \S6 with [P3] \S\S4--7; selection assembly, [S] Steps 0--4 with the floor lemma: the structure is followed here, every step is written out}.` | `\Aimp{T03 sharp-bound argument, [T03R] \S6 with [P3] \S\S4--7; selection assembly as in Appendix~\ref{app:thm2}, Part~D Steps 1--4, with Lemma~\ref{A2:design}: the structure is followed here, every step is written out}.` | provenance note only: `\Aimp` = `\todo` (line 7), a visible mark, no `\ref` to a deleted label; it names the retired [S] proof |

Notes.
1. **Item letters.** The redirects use `A2:design` items (iii) and (vi). T2's short proof keeps the lettering of
   Lemma B.5 (o)–(vii) (B.5(v) is folded into the proof of (vi) but its letter is kept, see `REMOVED_MERGED.md`), so
   (iii) and (vi) remain the right targets after the Thm 2 shortening. If the Writing Dept renumbers, these two
   pointers move with it.
2. The (F$_\lambda$) and (S6) computations of A4 use $j_*$, A7′$^\varkappa$ and $b^{\mathcal C}_j$; they are not the
   statements of `A2:design`, which is why the pointer is a "cf.", not a citation of a step (O4 R3; Astra finding 3).
3. `A4_cor2g_part2.tex` needs nothing: it cites `thm:select`, `lem:B-post` and `lem:B-des` only (grep), and
   `lem:B-des` (incl. the "$M=1$ is always admissible" remark) is kept.
