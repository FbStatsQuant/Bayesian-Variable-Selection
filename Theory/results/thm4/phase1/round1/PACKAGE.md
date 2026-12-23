# Theorem 4 (protocol run), phase 1: round 1 → round 2 package (to Prover-F4 and Prover-A4)

Judge4 (round1/JUDGE_RULINGS.md, dept/theory-t4 9d604d93): IMPORTANT 7, NITPICK 10 (nitpicks dropped). No pause
condition: nobody disputes that the statement is true.

**Base text:** `round1/MERGED.md`. Each prover revises it **independently** into its own round-2 draft; then Prover-A4's
draft goes to Prover-F4 for the merge, as in round 1. You may read everything in `round1/`. Do not read the other
prover's round-2 draft.

**Ledger:** updated on main from the judge's rulings: L-11, L-13, L-14, L-15 changed text; L-12, L-17 passed;
L-16, L-18–L-21 removed; new rows L-22…L-27 = S1…S6 with the judge's exact texts. Use these IDs and texts verbatim.

**Required fixes (exact wording in `round1/JUDGE_RULINGS.md`, "Required fixes"):**
- J1-1: add S6 (time guard, L-27) and rewrite "Guarded delivery" as a comparison of two ideal runs; a stopped call
  still returns a best model flagged `hpm_incomplete` (`v3_run.R:142–144`).
- J1-2: S3 becomes the definition of the four moves (route F by construction); invariance (Lemma 3) and the recording
  identity (Lemma 4) become derived lines. "Proved" is not a protocol route.
- J1-3: S5 and §1.1: every scored model lies in $\Omega$; part 4 depends on it.
- J1-4: random calibration holds for parts 1–4 only. Part 5 gets a separate explicit sentence (grid and $L$ random,
  $N$ a deterministic index) or no claim; "parts 1–5" may not stay.
- J1-5: Literature records match `round1/CITE_VERIFY.md`: Chopin's Lemma A.3 cited as its proof; Marion et al. as arXiv
  v3; delete "Either suffices".
- J1-6: L-11, L-13, L-14, L-15 self-contained (no THM4 section pointers, engine claims or conclusions inside rows).
- J1-7: three conformance claims made exact: S4 is "Yes, given I1"; the preflight also includes the timed worst-case
  search estimate; the stopped-call description corrected.

From round 2 on the council checks only whether these were fixed; a new issue is allowed only if it breaks the theorem.
Change nothing else of substance; add no new claim.
