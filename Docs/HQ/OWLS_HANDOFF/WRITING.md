# Writing Department: handoff Desktop 955 → Owls (2026-12-11)

Written by the Writing v3 manager (PC thread, worktree `C:\Users\felip\BVS-wt\WRITING`, branch `writing/main`).

## (a) Role and standing rules
- **Role.** Writing owns all text on `Manuscript/` and `Docs/Writing/` (owner rule 12-10: every writing campaign goes to Writing, not to HQ). The manager orchestrates; writers and reviewers are children. The manager edits by hand only for small HQ rulings.
- **Rules held only in this thread:**
  - Statements are **verbatim the signed texts** (LS v1.3 plus later signed changes). Proofs are ported faithfully. Anything unpolished gets a visible `\todo`, never a silent cut.
  - **No claims beyond what is signed or measured.** Every simulation number must trace to an S1 source.
  - **Cor 2G:** never print "holds exactly as stated" or "v1.1". 2G claims no size clause in (i) and no (ii)(b) expectation bound or rate (F33).
  - **Remark 1** keeps the shipped-engine search case (F31). **Thm 3, note 3:** A8(b) is sufficient for exact support; necessity is not claimed.
  - **Paused results:** T5-misspecification and BvM are paused and must not be printed.
  - **Measurability:** the outer-probability convention is stated once in the setting, plus one remark that the events are Borel.
  - **Fable seats:** CT Fable 5.2, high; fallback Opus 5.5 CP (HQ 12-09). Effort high at most. An independent gating check means a non-author Fable.

## (b) Open work and queue (nothing in progress)
1. **"Formal verification" paragraph** for `Manuscript/jrssb_draft`. It is left to Writing by the Phase 1B close (HQ_DECISIONS l.1671, l.1856). The Lean freeze tags and the Pod 6 A7 sentence are its sources.
2. **README open items** (`Manuscript/jrssb_draft/README.md`; 176 pp at tag `writing-jrssb-final`):
   - the author and affiliation placeholders;
   - the appendix `\todo`s, most of them in Cor 2G;
   - the paper/supplement split, and a 200-word abstract;
   - trimming the §3 "where used" lists;
   - verifying the `Odlyzko1988` bib entry (its title and first name were filled from memory).
3. **Submission prep.** Sol's deferred points from 12-07 (a "major revision" verdict) need owner/HQ calls:
   - length;
   - a direct sampler/diagnostics test and a real-data example (these need new experiments);
   - the Cor 2G link anchors and overfull displays.
4. **`Docs/Writing/QUEUE.md`:** the standing rows (equal-weight primary PIP, narrowed readings, no over-description of finite-$n$ concentration) apply to any methods or results text.
5. **Branch `writing/main`** (pushed, = origin, 48727d14). It holds the advisor brief v13 and `paper_smcbvs` sources, 72 commits that are not on main. Main has neither folder. Merge or retire the branch on HQ's call.

## (c) Only on this PC (git-ignored or outside the repo)
- `C:\Users\felip\Bayesian-Variable-Selection\_local\`:
  - `jrssb_draft_1207/`: the 12-07 draft. Its source is superseded by `Manuscript/jrssb_draft`, but `REVIEW_ASTRA.md`, `REVIEW_SOL.md`, `ADVICE_NEON.md`, `DECISIONS.md` and `XREF_REPORT.md` exist only here.
  - `theory_section_1206/`: the 39-pp theory section, `FLAGS.md` (18 open flags, including F34) and `PROVENANCE.md`.
  - `manuscript_1206/`: manuscript v2.2.
- `C:\Users\felip\BVS-wt\WRITING\_local\writing\` (250 MB): `build_v3` and the `owls_v2` copies, which were sha-verified against Owls at Phase 2. The originals are still on Owls; the copyrighted `Nishii1988.pdf` stays `_local` only.
- `C:\Users\felip\Documents\SMC_advisor_brief\`: the advisor brief PDFs v1–v13. Final v13 sha256 8b9ef4da….
- **Copied by HQ, 12-11:** the repo `_local/` and the advisor brief PDFs are on Owls in `~/SMC-owls/_local/private/pc955_local/` (557 files, count-verified). Never commit them; the repo is PUBLIC.
- **`writing/main`:** it stays as is until Felipe returns; HQ then decides whether to merge or retire it.

## (d) Running children
None. The JRSS-B campaign seats (Fable, Astra, Sol, Neon, CP workers) all finished on 12-07. No scheduled tasks.

## (e) Startup checklist on Owls
1. In `~/SMC-owls`, run `git fetch` and check out `main`, then confirm that tag `writing-jrssb-final` and `origin/writing/main` exist.
2. Read, in order:
   - this file;
   - `Docs/HQ/OWLS_HANDOFF/HANDOFF_OWLS_2026-12.md`;
   - `Docs/Writing/JRSSB_STYLE/{BRIEF,STYLE}.md`;
   - `Manuscript/jrssb_draft/README.md`;
   - `Docs/Writing/QUEUE.md`;
   - the HQ_DECISIONS tail from 12-10.
3. Build check: in `Manuscript/jrssb_draft`, run `latexmk -pdf main` (its `latexmkrc` adds `<repo root>/_local/texmf` to `TEXINPUTS`, which supplies `needspace` on Owls). For the manual chain `pdflatex main && bibtex main && pdflatex main && pdflatex main`, first `export TEXINPUTS=.:$HOME/SMC-owls/_local/texmf//:`. Expect 176 pp, 0 undefined references and 0 multiply defined. Build into an untracked copy and leave the tracked `main.pdf` alone.
4. Report readiness to HQ (Owls) and start nothing until HQ routes a task. Codex (Astra/Sol) is out until 12-16 16:38 CT, so plan reviews on CP/CT seats until then.
