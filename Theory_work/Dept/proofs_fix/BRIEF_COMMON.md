# Proofs-appendix fix package — common brief for all drafters (Lead-P)

ROOT = /home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-854b1c39-49907dc7c255e4bf  (branch dept/theory-proofsfix, base 97ad369c)

## Task in one paragraph
The paper's Appendix B (Proofs) was reviewed and 18 flags F1–F18 were raised. We produce a fix package that the
Writing team transcribes directly into the paper. You draft your share (your personal brief lists it). The Lead
integrates and checks every proof, then a separate council reviews the package.

## Inputs (READ-ONLY)
- Paper at writing/main commit c4255bef, checked out read-only at `ROOT/.rc_tmp/writing/` (do not edit it):
  - `Docs/Writing/reviews/PROOFS_FLAGS.md` — flags F1–F18 (full scope).
  - `Docs/Writing/reviews/PROOFS_R1.md` — round-1 review log.
  - `Docs/Writing/paper_smcbvs/sections/` — `03_theory.tex` (Section 3 = LOCK text), Appendix B = `05_proofs.tex`,
    `05a_notation.tex` … `05g_proof_M.tex`; `01_model.tex` (model, prior, posterior); `macros.tex`; `refs.bib`.
- Checked internal sources (read-only), under `ROOT/Theory_work/`:
  - Shared lemmas `Dept/wave2/shared/L-*.md`; proofs `Dept/wave2/{D,S,M}/PROOF.md`; LOCK = `Dept/wave1_plan/LOCKED_STATEMENTS.md`
    (v1.0.1, f47c99eb); `Dept/wave1_plan/MASTER_PROOF_PLAN.md` (aliases: [P1] = T01/T02 `PROOF_v3.tex`, [P3] = T03 `PROOF_v2.tex`).
  - Each shared lemma's header table names its source files under `Theory_work/Wave3/` (paths relative to `Theory_work/Wave3/`).
    Key ones: `W3-T03ACC/sources/{P1/PROOF_v3.tex, P3/PROOF_v2.tex, P3/STATEMENT.md, W1-T03R/PROOF.md}`;
    `W3-DIST/STATEMENT.md`, `W3-DIST/lemmas/{DIST12,X}.md`, `W3-DIST/work/B_transfer/{T,H}.md`, `W3-DIST/work/E_bridges/{B0,B1,B2core,B2}.md`;
    `W3-MISR/lemmas/R_reduction.md`; `W3-POST/STATEMENT.md` (+ its LB proof file); `W3-POST2/lemmas/C_expectation.md`.

## What a fix looks like
- **F1 items (proofs):** an appendix-ready LaTeX proof, adapted from the checked internal proof (preferred) or a new
  short proof. It must make Appendix B self-contained: the only results it may use without proof are (i) results
  already proved in Appendix B or in another fragment of this package, and (ii) standard *published* results
  (textbooks, peer-reviewed papers: e.g. Laurent–Massart 2000, Boucheron–Lugosi–Massart 2013, Cauchy interlacing,
  Hanson–Wright, Bernstein, sub-Gaussian maximal bounds), cited with a bib key (reuse `refs.bib` keys; propose new
  entries in the fragment header as a BibTeX block). Internal files ([P1], [P3], W3-*) are NOT citable — their
  content must be reproduced.
- **Placement convention:** short proofs go inline where the result is used (e.g. inside the proof of Lemma B.2).
  Proofs of the Propositions of Section B.3 (B.7, B.9–B.13) go in a NEW subsection at the end of Appendix B,
  file `sections/05h_cited_proofs.tex`, `\subsection{Proofs of the results of Section~\ref{sec:B-cited}}\label{sec:B-cited-proofs}`,
  one `\paragraph` or `\subsubsection` per proposition, in the order B.7, B.9, B.10, B.11, B.12, B.13. Auxiliary
  lemmas get labels `lem:B-aux-<name>`. Keep the statements in 05c as they are unless a statement must change for the
  proof to be correct — then give old and new text and say why.
- **Each `.tex` fragment** starts with a comment header: `% TARGET: <file> l.<a>–<b> at c4255bef; ACTION: insert after | replace | new file`,
  `% SOURCE: <internal file:lines it adapts>`, `% NEW BIB: ...` (if any). Use the paper's macros (`macros.tex`) and the
  paper's symbols (Appendix B notation: columns $X_j$, $\Xr_j$; $\zeta_i$; $\hat\Sigma^\zeta$; $\Theta_T$; $\varrho$; etc.
  — see `05a_notation.tex` and the renamed-symbol lists in PROOFS_R1.md). Do not reintroduce letters that Appendix B
  avoids (sampler letters $\omega,\xi,\Xi,\psi,\ell$; $\Lambda,\gamma,V$ for new objects). It must compile in the paper
  (no new packages without saying so).
- **Rigour and length:** short, rigorous, every step checkable by a referee; constants explicit where the statement
  names them; no Lean notes, no provenance (no file names, commit ids, scores) inside the `.tex`.
- **Confirm/correct and notation items:** a short justification and, where a correction is needed, the exact new text.
- **LOCK rule:** Section 3 (`03_theory.tex`) statements and assumptions are the LOCK text. If a fix changes any
  Section 3 statement or assumption, mark it **LOCK CHANGE** and give old and new text verbatim. Never edit the LOCK file.

## Deliverables (in your own drafts folder `ROOT/Theory_work/Dept/proofs_fix/drafts/<you>/`)
- one `.tex` fragment per proof/correction, named `F1_<object>.tex`, `F2_*.tex`, …;
- `NOTES.md`: per item — outcome (PROVED / CORRECTED / CONFIRMED / RECOMMEND / DROP / LOCK CHANGE), 3–8 line rationale,
  source map (internal file:lines → fragment), any gap or error you found in the source or in Appendix B, and anything
  the Lead must decide. List any interaction with another drafter's item.

## Hard rules (POLICIES §14 and owner orders)
- POLICIES §14: put scratch, clones, and worktrees only under `ROOT/.rc_tmp/`. Never use `/tmp`. Codex agents must never delete files or write outside their own worktree/drafts folder.
- Write ONLY inside your drafts folder (and scratch under `ROOT/.rc_tmp/<you>/`). Never `git checkout`, `git switch`,
  `git commit`, `git push`, `git stash`, or delete files. Never edit `ROOT/.rc_tmp/writing/`, the LOCK file, or any source.
- No PDFs committed or created in the repo; no Lean. On Owls: `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1` before any Rscript
  (numerics are optional, only as a sanity check, scripts under `ROOT/.rc_tmp/<you>/`).
- A LaTeX compile check is welcome: copy the paper to `ROOT/.rc_tmp/<you>/build/` and build there (never in `.rc_tmp/writing`).
- Keep it practical: do not expand the scope beyond F1–F18.
- When done, end with a short summary: files written, per-item outcome, open questions for the Lead.
