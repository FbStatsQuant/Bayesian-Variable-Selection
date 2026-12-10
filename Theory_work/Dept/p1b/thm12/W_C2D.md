# W_C2D: commit 2d (R3 part 2, zero Lean): three unused shared labels deleted

Worktree `p1b-thm12-2d` (branch theory/p1b-thm12-2d @ 64c37a5a). Not committed.

## Grep evidence (before editing; whole `Manuscript/`, case-insensitive: `aux-ridge|aux-prior|aux-tail|Ridge quadratic forms|Prior weights]|Sums and tails`)
- `lem:B-aux-ridge`: A1_thm1.tex l.10 (comment), l.41 (the lemma); the sentence at ~l.38 ("The next lemma is not used in this
  section; it is kept because Section~\ref{app:cor2g} cites it"). NO `\ref` anywhere (A4_cor2g_part1/2, A5, A3, B_*.tex: none).
- `lem:B-aux-prior`: A0i l.20 (definition only). No `\ref`.
- `lem:B-aux-tail`: A0i l.7 (range sentence), l.25 (definition); A0t l.228 (comment). No `\ref` except the A0i range sentence.
- Live citations outside A0*/A1/A2: none. Remaining `lem:B-aux-det` / `lem:B-aux-chi` citations (B_assumptions.tex l.232, A4_cor2g_part2.tex l.366) untouched.
- A0b_notation.tex: no row exists only for the deleted lemmas (the $\mathsf M^{(c)}_T$ of the ridge lemma has no row). Nothing removed there.
- Forward statements of A2:weights(a),(c), A0t:weights(a),(b) (the targets of the old crosswalks) are unchanged.

## Edits
- A1_thm1.tex: lemma `lem:B-aux-ridge` (statement + proof, 22 lines) and the "kept because Section~\ref{app:cor2g} cites it" sentence deleted; header comment now says commit 2d removed it.
- A0i_cited_proofs.tex: crosswalks `lem:B-aux-prior`, `lem:B-aux-tail` deleted; range sentence now "Lemmas~\ref{lem:B-aux-det} and~\ref{lem:B-aux-chi} keep two labels"; header comment updated. det and chi lemmas verbatim.
- A0t_tools.tex l.228: comment re-pointed (the former crosswalk label no longer exists).
- Diff: 3 files, +8/-40 lines. LF endings (0 CR in the three files).

## Gates
- build_check.sh (private outdir): errors 0, undefined refs/cites 0, multiply defined 0, bibtex warnings 0; **168 pages** (the pdfTeX "destination with the same identifier" notes are pre-existing duplicate equation anchors, not LaTeX errors).
- lock_check.py 374c3c9b: check 1, 1b, 3 (removed labels incl. lem:B-aux-prior, lem:B-aux-ridge, lem:B-aux-tail "referenced nowhere"), 5, 2e, 6 OK.
  **Overall LOCK CHECK FAIL on check 2b: `lem:B-gram`** (A0e_design.tex, eq:B-aux-centred displays the sharper form
  `u^T G_T u >= (n/2)(Theta_T u)^T Corr (Theta_T u) >= (n/4) lmin(Corr) |u|^2` vs the old `>= (n/4) lmin|u|^2, that is lmin(G_T)>=...`).
  NOT caused by commit 2d: A0e_design.tex is not among my edits (`git diff HEAD --stat` lists only A0t, A0i, A1); the change comes from the
  Pod 2 bundle (A0e diff vs 374c3c9b). The lock script (check 2b protected list) needs a ruling or an allowance for this item-level change.
