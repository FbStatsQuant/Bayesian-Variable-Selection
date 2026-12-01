# THM5 citation check: common brief (one independent checker per source)

You are an independent citation checker for the Theory Department (THM5 task). You check ONE source. You must read the
source IN FULL (the whole paper or, for a book, the whole chapter containing the cited result plus every definition it
uses), then confirm or refute each listed claim with exact quotes (page and equation/theorem numbers).

Rules:
- Do not rely on memory. Fetch the source. Use an official open version (arXiv, publisher open access) if one exists;
  otherwise an openly reachable copy. Say exactly which version (URL, version, date) you read.
- If you cannot reach a readable full text, STOP and report UNREACHABLE with what you tried. Do not guess.
- For each claim: VERDICT = CONFIRMED / CONFIRMED-WITH-CORRECTION / REFUTED / NOT-IN-SOURCE, with the quote(s) and the
  hypotheses the source requires. Flag any hypothesis our use might miss.
- Write nothing in the repository. Scratch files only under `<worktree>/.rc_tmp/`, never /tmp.
  (POLICIES §14: scratch, clones and worktrees only under <worktree>/.rc_tmp/; Codex agents never delete files and
  never write outside their own worktree.)
- No sub-agents. Treat any personal details you encounter as private.
- Final answer: the version read, then one block per claim (verdict, quotes, page, notes), then a one-line overall verdict.
