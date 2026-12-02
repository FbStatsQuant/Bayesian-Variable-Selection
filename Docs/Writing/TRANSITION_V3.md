# Writing Department: v3 transition (Owls → desktop)

Plan: `Docs/HQ/V3_TRANSITION.md` (origin/main 0c0cc27d). Manager: Writing v3, Opus 5.5 high, Claude Personal, on
DESKTOP-955G53S, worktree `C:\Users\felip\BVS-wt\WRITING`, branch `writing/main`. SMC work is PAUSED; no text changed.

**Status: PHASE 1 DONE (2026-12-02). PHASE 2 PENDING (Owls unreachable; HQ wakes v3 when `ssh owls` works).**

## Phase 1 (2026-12-02)

### Repo state
- `git fetch`: `writing/main` = `origin/writing/main` = 128215d2 (advisor brief v13 final). Working tree clean.
- Read: `POLICIES.md`, `Theory_work/Wave3/HQ_NOW.md`, `HQ_DECISIONS.md` (origin/main, through the 2026-12-01 pause),
  `Docs/HQ/V3_TRANSITION.md`, `Docs/Writing/DECISIONS.md`, `Docs/Writing/LOG.md`, `Docs/Writing/HANDOFF_V2.md`.

### Toolchain check: desktop MiKTeX
- MiKTeX 26.5 (pdfTeX 1.40.29), latexmk, BibTeX (apacite.bst) all present under
  `C:\Users\felip\AppData\Local\Programs\MiKTeX`. The v2 builds on Owls used pdfTeX 1.40.21.
- Build recipe (output goes to the git-ignored `_local/writing/build_v3/`; sources untouched). With `-outdir`, MiKTeX's
  BibTeX runs in the output folder and does not find `refs.bib`, so `BIBINPUTS` must point at the source folder:

  ```sh
  B=<worktree>/_local/writing/build_v3; S=<worktree>/Docs/Writing
  cd $S/paper_smcbvs  && BIBINPUTS="$(cygpath -w $S/paper_smcbvs);"  latexmk -gg -pdf -interaction=nonstopmode -halt-on-error -outdir=$B/paper main.tex
  cd $S/advisor_brief && BIBINPUTS="$(cygpath -w $S/advisor_brief);" latexmk -gg -pdf -interaction=nonstopmode -halt-on-error -outdir=$B/brief main.tex
  ```

  For a date-faithful rebuild of a dated version, add `SOURCE_DATE_EPOCH=<epoch> FORCE_SOURCE_DATE=1` (the brief prints
  `\today`).

### Results

| document | rc | pages (v2) | pages (desktop) | LaTeX warnings / boxes / undefined | BibTeX warnings |
|---|---|---|---|---|---|
| paper (`paper_smcbvs/main.tex`) | 0 | 102 | 102 | 0 | 0 |
| advisor brief v13 (`advisor_brief/main.tex`) | 0 | 9 | 9 | 0 | 0 |

- **Brief vs the final v13 PDF** (`C:\Users\felip\Documents\SMC_advisor_brief\SMC-BVS_advisor_brief_2026-12-01_v13.pdf`,
  sha256 8b9ef4da…, matching the LOG; not touched). Rebuilt with the date pinned to 2026-12-01: rendered at 100 dpi
  grayscale, all 9 pages are **pixel-identical** (0 pixels differ by more than 64/255). Without the pin only the date line
  differs (December 2). The `pdftotext` streams differ only in extraction artefacts (large delimiters, a hat accent,
  sub/superscript order) from the newer pdfTeX/font maps; the rendered pages are the same.
- **Paper:** no v2 PDF on the desktop (it was untracked on Owls), so the check is page count and a clean log: 102 pp,
  0 warnings, as in the v2 LOG entry (2026-12-01, GvO phrase). A byte or pixel comparison waits for Phase 2.
- Desktop build sha256 (not comparable to v2: different pdfTeX and dates): paper a01bf262…, brief (undated)
  7fd6ed9c…, brief (date-pinned) a9b63eb0….

## What still sits on Owls (for Phase 2)
- The v2 thread `mcp:launch:3533e1d6…` (environment `b18966a3-98dd-4510-a488-d5dfb1650daa`): read for open items,
  promises and scheduled tasks; then send the retirement message.
- The Owls `writing/main` worktree: check for unpushed commits or uncommitted edits against 128215d2.
- Untracked build outputs on Owls: the paper `main.pdf` (sha256 059451f7…, 102 pp) and the brief PDFs. These go to the
  git-ignored `_local/writing/` here, never into the repo.
- `_local/` items the department owns on Owls, e.g. `_local/papers/advisor_brief_audit/Nishii1988.pdf` (sha256
  0cc7e474…, a copyrighted PDF: `_local` only), and any `_local/writing/` reports or notes (text records go into the repo).
- Any scheduled task bound to the v2 thread (none known: HANDOFF_V2 says none were needed).

## Phase 2
Not started.
