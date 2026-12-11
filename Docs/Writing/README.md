# Docs/Writing

Writing department folder. Brief: [`BRIEF.md`](BRIEF.md); log: [`LOG.md`](LOG.md); decisions: [`DECISIONS.md`](DECISIONS.md).

**Current paper = [`Manuscript/jrssb_draft`](../../Manuscript/jrssb_draft/README.md)**, build `latexmk -pdf main`.
`Docs/Writing/manuscript/` holds the November drafts (historical).

Removed 2026-12-11 (exact duplicates; see `git log`):
- `from_theory/`: identical copies are in [`Theory_work/Dept/writing_answers/`](../../Theory_work/Dept/writing_answers/README.md).
- Undated PDF aliases (`manuscript/manuscript.pdf`, `manuscript/owner_review.pdf`, `manuscript/short/smc_bvs_short.pdf`,
  `manuscript/spec/spec.pdf`, `manuscript/slides/theory_slides.pdf`, `methodology/smc_bvs_method.pdf`,
  `results/what_we_prove.pdf`, `results_v2/what_we_prove_v2.pdf`, `assumptions/assumptions.pdf`): the dated or versioned
  PDF beside each is byte-identical. Rebuilding the `.tex` next to it recreates the alias.
