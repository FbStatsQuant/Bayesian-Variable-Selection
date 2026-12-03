# Writing Department: v3 transition (Owls → desktop)

Plan: `Docs/HQ/V3_TRANSITION.md` (origin/main 0c0cc27d). Manager: Writing v3, Opus 5.5 high, Claude Personal, on
DESKTOP-955G53S, worktree `C:\Users\felip\BVS-wt\WRITING`, branch `writing/main`. SMC work is PAUSED; no text changed.

**Status: DONE. Phase 1 2026-12-02; Phase 2 2026-12-03.** The manager is on Claude Work from 2026-12-02 (owner order).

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

## What sat on Owls (Phase 1 list; all handled in Phase 2)
- The v2 thread `mcp:launch:3533e1d6…` (environment `b18966a3-98dd-4510-a488-d5dfb1650daa`): read for open items,
  promises and scheduled tasks; then send the retirement message.
- The Owls `writing/main` worktree: check for unpushed commits or uncommitted edits against 128215d2.
- Untracked build outputs on Owls: the paper `main.pdf` (sha256 059451f7…, 102 pp) and the brief PDFs. These go to the
  git-ignored `_local/writing/` here, never into the repo.
- `_local/` items the department owns on Owls, e.g. `_local/papers/advisor_brief_audit/Nishii1988.pdf` (sha256
  0cc7e474…, a copyrighted PDF: `_local` only), and any `_local/writing/` reports or notes (text records go into the repo).
- Any scheduled task bound to the v2 thread (none known: HANDOFF_V2 says none were needed).

## Phase 2 (2026-12-03)

- **Main:** `origin/main` merged into `writing/main` (merge cef712a7). The one conflict was `.gitignore`, where both
  blocks were kept: the Writing PDF ignores and main's REPO-ORGANIZE block.
- **Owls worktree** (`~/Bayesian-Variable-Selection/_wt/WRITING`, symlinked from `~/BVS-wt/WRITING`): at 128215d2,
  clean, with nothing unpushed and no stash. Its only untracked non-build files were the two PDFs below.
- **Copy:** one shared ssh connection, `tar` streams under `nice -n 19` (the desktop has no rsync), and sha256 checked
  file by file on both sides. Nothing on Owls was moved or deleted. Everything sits under the git-ignored
  `_local/writing/owls_v2/`:
  - `Docs/Writing/paper_smcbvs/main.pdf`: the v2 paper, 102 pp, sha256 059451f7…;
  - `Docs/Writing/advisor_brief/main.pdf`: brief v13, sha256 8b9ef4da… (= the Windows v13);
  - `writing/`: Owls `_local/writing`, holding the two Song–Liang PDFs and three `.md` records;
  - `papers/advisor_brief_audit/`: 35 audit PDFs. 21 of them were symlinks into other departments' folders and were
    copied as the files they point to.
  - 42 files in total; every sha256 matches. Manifests: `_local/writing/owls_v2_sha256_{owls,desktop}.txt`.
  - `rc_tmp/`: the v2 scratch folder `.rc_tmp` (180 MB, 3,207 files, no symlinks); every sha256 matches. Manifests:
    `_local/writing/rc_tmp_sha256_{owls,desktop}.txt`.
- **Text records into the repo:** the three `.md` files from Owls `_local/writing` are now in
  `Docs/Writing/records_owls_v2/`, byte-identical:
  - `paper_smcbvs_assumptions_dossier.md`;
  - `paper_smcbvs_review_round1.md`;
  - `paper_smcbvs_review_round2_final.md`.

  `.rc_tmp` stays in `_local`: it is agent scratch (POLICIES §7, never tracked), and its review texts are reproduced in
  those records and the LOG.
- **Paper vs v2:** a desktop rebuild with the date pinned to 2026-12-01, rendered at 60 dpi grayscale, is
  **pixel-identical to the v2 PDF on all 102 pages**. The brief was already pixel-identical to v13 (Phase 1).
- **v2 thread** (`mcp:launch:3533e1d6…`):
  - Read the messages from 2026-12-01, which cover v12, v13, LOCK v1.1, the Nishii check, the API check F1 and the
    pause. Earlier work is the delivered history recorded in the LOG.
  - Open items: none. Every promise was delivered and the 13:05 self-check was cancelled by v2. Theory was told about
    the GvO phrase on 12-01.
  - The thread was already settled on 2026-12-03 19:02 UTC. No retirement message was sent: it would start a turn on
    Claude Personal, against the owner's Claude Work order. That is left to HQ.
- **Scheduled tasks:** none bound to the v2 thread or to Writing is enabled on Owls; "HQ heartbeat: Writing W-05" is
  disabled. None on the desktop. Nothing to recreate.
- No paper or brief text changed. No children were started.
