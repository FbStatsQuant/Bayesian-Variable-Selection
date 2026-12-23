# Council R1 brief: Thm D proof (Lead-D, Wave 2)

**Review and score ONLY. Do not edit any file except your own review file. Do not commit or push.**

**POLICIES §14 (binding): never delete any file; never write or redirect output outside this worktree; scratch only
in `<worktree>/.rc_tmp/`; no /tmp.** Worktree root: the current checkout (branch `dept/theory-w2-D`).

## What you are reviewing
The proof of the locked Thm D (consistency of the fitted density). The frozen statement is in
`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` §2 Thm D (l.184–198), with A1–A6 (l.49–85) and conventions §0
(l.17–43). Statements and assumptions are FROZEN. A finding that needs them changed is out of scope: report it
as OUT-OF-SCOPE, and it does not lower your score.

Files under review: commit `7bf0a57e` on `dept/theory-w2-D` (LF-normalised sha256 prefixes: PROOF.md v0.2
`63ca702a37856b38`; the shared-lemma shas are given in your review header):
- `Theory_work/Dept/wave2/D/PROOF.md` (the proof; a transcription of [DIST] DIST-1 (1.1) through L-SCALE and L-DES)
- `Theory_work/Dept/wave2/shared/L-SCALE.md`, `L-HELL.md`, `L-DES.md` (shared lemmas it cites)
- Context, not under review: `Theory_work/Dept/wave2/D/council/LINECHECK_sol.md` (the lead's pre-council
  cross-family line check of v0.1) and `council/RESPONSE_v02.md` (how v0.2 fixed it)

The route is set in `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §4 (D-1…D-5), and the checks in
`Theory_work/Dept/wave1_plan/TRANSCRIPTION_CHECKLIST.md`. The cited sources under `Theory_work/Wave3/W3-DIST/` are
already cross-family checked at the shas given in PROOF.md / STATUS.md §2. Do not re-prove them. Judge whether
PROOF.md uses them correctly and whether the argument is complete.

## What to judge
1. **Correctness.** Is every step true? Pay particular attention to these KEY steps:
   - D-1: the translation of A1–A6 and the constants $c_H$, $M_0$, $n_0(M)$. Do $c_H$ and $M_0$ depend only on $(s,A,L,c_\psi,\bar b)$?
   - D-2: the clipped window, the intercept term $\bar\varepsilon^2$, and keeping $d_1$ and $q_n$ apart.
   - D-3: the exceptional events and $p_{\rm ret}$.
   - The assembly in §6.
2. **Completeness.** Does the proof deliver exactly the locked statement, for every fixed $M\ge M_0$ and all
   $n\ge n_0(M)$, with nothing assumed beyond A1–A6?
3. **Citation fidelity.** Does every cited file:line say what the proof says it says?
4. **Lean modularity.** Is the proof modular, so that it can be formalised step by step (§8)?

## Output: one file `Theory_work/Dept/wave2/D/council/R1_<seat>.md` (seat = opus | sol | neon)
- Header: the seat model, the date, and the LF-normalised sha256 prefix (`tr -d '\r' | sha256sum | cut -c1-16`) of each
  file you reviewed.
- Findings with stable IDs `<SEAT>-1, <SEAT>-2, …` (e.g. `OPUS-1`). For each finding give:
  - BLOCKING or NON-BLOCKING;
  - SUBSTANTIVE (a real error or gap in the math) or NITPICK;
  - file:line evidence;
  - exact old→new text where a fix is obvious.
- Scores 0–10: **correctness**, **completeness/rigour**.
- **PROMISING: yes/no** for any part you judge incomplete (or "N/A — complete").
- Last line: `SCORES: correctness X, rigour Y; blocking: n; PROMISING: <yes/no/N/A>`.

Your final message: that SCORES line and the path of your file, nothing else.
