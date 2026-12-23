# SMC-BVS: JRSS-B draft (2026-12-07)

This is a working draft of the SMC-BVS paper for JRSS-B. It covers the results available as of 2026-12-07 and was written by the Writing Department.

## Build

```
latexmk -pdf main
```

- `latexmkrc` puts `<repo root>/_local/texmf` (untracked; on Owls it holds `needspace`, `apacite` (incl. `apacite.bst`) and a few other packages) first on `TEXINPUTS` and `BSTINPUTS`. It works from the main checkout and from any git worktree, and falls back to `~/SMC-owls/_local/texmf`. It only reads; it never creates files.
- Manual chain: `export TEXINPUTS=.:$HOME/SMC-owls/_local/texmf//: BSTINPUTS=.:$HOME/SMC-owls/_local/texmf//:` first, then `pdflatex main && bibtex main && pdflatex main && pdflatex main`.

- The compiled PDF is not in the repository (removed 2026-12-23, it was out of date). Build it with the command above; older copies are in the git history.
- Each section is a separate file in `sections/`.
- All proofs are in `appendix/` (A0–A7).
- `appendix/B_assumptions.tex` discusses the assumptions in depth.

## Status: draft, not for submission

The following are still open:

- the author and affiliation placeholders;
- the `\todo` markers in the appendix proofs (most are in Corollary 2G);
- the length of the paper and how it is split with the supplement;
- a 200-word abstract;
- shortening the "where used" lists in §3;
- a check of the `Odlyzko1988` bibliography entry.

The Lean 4 formalisations of Theorem 1 (with the size clause), Theorem 2 and Corollary 1 are in `Lean/`, with freeze tags `lean-thm1-original` and `lean-thm2-original`.
