# Brief for the tex port of the short proof of Theorem 2 (one unit per seat)

## Context
`Theory_work/Dept/short/t2/THM2_SHORT.md` (frozen text, §3–§4) is the short version of the owner-signed proof
`Theory_work/Dept/t2/THM2.md` of Theorem 2 + Corollary 1: the same proof, only shorter. The paper's appendix currently
holds the tex port of the SIGNED proof: `Manuscript/jrssb_draft/appendix/A2_thm2.tex` (§A.3). Your job is to produce
the tex of ONE unit of the SHORT proof, so that §A.3 of the paper becomes the short proof.

## Method (the same for every unit)
1. Read your unit in `THM2_SHORT.md` and the same lemmas in `A2_thm2.tex` (find them by their labels `A2:*`), and for
   comparison the same lemmas in the signed `THM2.md`.
2. **Start from the existing tex of your lemmas and edit it until it says exactly what the short md says**: same
   statements, same proofs, same order, sentence for sentence. Do not improve, reword or shorten beyond the md. Do not
   restore anything the md cut. Where the md text of a lemma is word for word the signed one, the existing tex stays
   as it is.
3. Keep the tex conventions of `A2_thm2.tex` exactly: the environments (`lemma`, `proposition`, `proof`, `remarkA`,
   …), the macros of `Manuscript/jrssb_draft/macros.tex` and of `main.tex` (read their definitions; e.g. `\Csel`), the
   way items are lettered, the way equations are tagged. Markdown must not survive: `**bold**` → `\textbf{}`,
   `*emph*` → `\emph{}`, `∎` → end of `proof`, `≥`-type unicode → macros. (The current file has two stray Markdown
   asterisks at l.690 and l.699: do not copy that mistake.)
4. **Labels.** Keep every existing label `A2:*` on the item that carries the same content, with the same item letters.
   Existing labels: `A2:partA`, `A2:slab`, `A2:closedform`, `A2:invariance`, `A2:smoother`, `A2:weights`,
   `A2:summaries`, `A2:ratelb`, `A2:partB`, `A2:scalar`, `A2:sampvar`, `A2:isometry`, `A2:snr`, `A2:design`,
   `A2:partC`, `A2:FD`, `A2:chisq`, `A2:sizetail`, `A2:goodprob`, `A2:ongood`, `A2:superset`, `A2:supersums`,
   `A2:sagainst`, `A2:signal`, `A2:assemble`, `A2:partD`, and the equation labels `A2:eq:B.1`, `A2:eq:C.1` …
   `A2:eq:C.5`, `A2:eq:D.1`. If the short proof inlines or moves a lemma (B.4 = `A2:snr` into the proof of B.5(ii);
   C.5 = `A2:superset` into C.6; C.8 = `A2:signal` into C.7(b); C.9 = `A2:assemble` into the proof of `A2:FD`;
   A.7 = `A2:ratelb` into Step 8), **do not drop its label**: put it on the place where its content now stands, as
   `\label{...}` on the paragraph, a `\phantomsection\label{...}` if needed, or on the display that states it, and say
   in your report where each one went. No reference may become undefined.
5. **Cross-references** inside your unit and to other units: by `\ref`/`\eqref` to the labels above, never by a
   hard-coded number. Lemma B.5 keeps its item letters (o)–(vii); item (v) no longer exists in the short proof (its
   content is the first sentence of (vi)): keep the letters of the other items as they are (use explicit item labels
   as the existing tex does), so that "(iii)", "(vi)" stay valid for outside readers.
6. **Do not edit `A2_thm2.tex` or any existing file, and write nothing under `Manuscript/`** (rule of the manager: every
   edit of the manuscript goes on the integration branch `dept/theory-a1-short`, which the lead handles). Write your
   unit as a NEW file, `Theory_work/Dept/short/t2/tex/<the name given in your task>`. It must be a fragment that can be
   `\input` in place of the corresponding part of `A2_thm2.tex` (no preamble, no `\begin{document}`).
7. **Check your unit compiles.** Build a test document OUTSIDE the repository (copy `Manuscript/jrssb_draft` to a
   scratch directory, e.g. under `C:/Users/felip/AppData/Local/Temp/claude/36cbf70cc6f958e8/43d35feb-a771-4656-8601-55936ea623fd/scratchpad/port_<unit>/`,
   copy your unit into the copy's `appendix/` folder, replace in the copy the corresponding lines of `appendix/A2_thm2.tex` by `\input{appendix/<your file>}`, run
   `pdflatex -interaction=nonstopmode main` twice). Required: 0 LaTeX errors in your unit. Undefined references to
   labels that live in OTHER units being ported are expected at this stage: list them. Never write build products into
   the repository and never touch the tracked `main.pdf`.
8. No git state changes (no commit, push, switch, stash). No subagents. Effort high at most.

## Report (final message, at most 10 lines)
The file written; tex lines of your unit now and of the same lemmas in `A2_thm2.tex` before; where each moved label
went; LaTeX errors (must be 0); the undefined references you expect to be resolved by other units; any sentence of the
md you could not render exactly.
