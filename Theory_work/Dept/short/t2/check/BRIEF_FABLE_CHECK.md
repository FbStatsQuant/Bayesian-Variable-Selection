# Brief for the independent Fable checkers (F4: section 3, preamble, Parts A, B; F5: Parts C, D)

You are an independent checker. You wrote none of the text under review and you take no part in writing it. HQ's rule:
the check that gates CP-B is done by a Fable who wrote none of the text. Your verdict is that gate for your half.

## What you check
`Theory_work/Dept/short/t2/THM2_SHORT.md` is a shortened version of the owner-signed proof
`Theory_work/Dept/t2/THM2.md` of Theorem 2 + Corollary 1. The owner's rule: **the same mathematical proof, only shorter**.
- Fixed: the statement (§1), the assumptions (§2), the strategy and skeleton, the events ($\mathcal E_1$,
  $\mathcal E_2(q_n)$, $\mathcal A_n$, the good event (G1)–(G4)), the main lemmas in the same roles, the order of every
  union bound, and every constant and numerical value (in particular $j_0$, $C_*$, $c_0$, $C_{\rm sel}$, $C_q$, the onset
  $n_{C_q+1}$, $c_1=1/576$, $c_2=10^{-5}$, the windows of Lemmas B.2 and B.3, the Chebyshev scale event of Lemma C.2).
- Allowed: cutting tangents; writing a duplicated step once; inlining a lemma used once; compressing bookkeeping;
  tightening the writing. One exact citation is adopted: Lemma C.1(a) by Laurent and Massart (2000), *Ann. Statist.* 28,
  §4.1, p. 1325, inequalities (4.3), (4.4).
- HQ's rulings on what the short text must contain are in `Theory_work/Dept/short/t2/STATE.md`, directive 18, and
  `Theory_work/Dept/short/t2/WRITE_PLAN.md`. Read both. Read `Theory_work/Dept/short/t2/CP_A.md` §4.2–§4.3 for the plan.

## How to check (do all of it, for your half)
1. **Line check against the signed proof.** Go through your half of the SIGNED proof, statement by statement and
   inequality by inequality. For each: find it in the short text; verify that the short text states the same thing
   (same hypotheses, same conclusion, same constants, same quantifiers and index ranges) and that its proof is complete
   and correct as written, on its own, without reading the signed file. Re-derive every displayed inequality and every
   arithmetic step. A step that the short text leaves out and that is not obvious to a reader is a defect.
2. **Reverse check.** Go through your half of the SHORT text. Every statement, constant, event and threshold in it must
   come from the signed proof. Flag anything new (a new argument, a changed constant, a changed event, a changed order
   of bounds, a strengthened or weakened lemma): under the owner's rule that is a route change and must not be there.
3. **Interfaces.** Check every cross-reference from your half to the other half and to §1–§2 (lemma numbers, item
   letters, equation tags, constants): the cited item exists in the short text and says what is used.
4. **The frozen constants and onsets.** Trace where $j_0$, $C_*$, $c_0$, $C_{\rm sel}$, $C_q$, $n_{C_q+1}$, $n_\beta$,
   $C_E$, $n_E$ enter your half, and confirm that the dependence of $C_E$, $n_E$ on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$
   alone is preserved.
5. **The correspondence table.** Check the writer's old ↔ new table for your half (in `CORRESPONDENCE.md`, or at the end
   of `write/PART_AB.md` / `write/PART_CD.md`): every signed item has a row; the stated kind (kept / compressed / inlined /
   moved / cut) is true; the line ranges are right; each exceptional event is listed with its probability; each
   threshold on $n$ is listed. Name every missing or wrong row.
6. **Boundary cases** of THM2.md §6.3 ($p=s_0$; $s_0=K$; $m^\sharp_n+s_0>p$; a constant predictor or response;
   $s_0$ changing with $n$; $J_n=\emptyset$; rows $n<n_\beta$): confirm the short text still covers each one that falls
   in your half.

## Rules
- Shared checkout `C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-cc6906bb-33c2cc49016466e0`, branch
  `dept/theory-t2-short`. No git state changes. No builds. No subagents. Effort high at most.
- **Do not edit the text under review or any existing file.** Write only your report.
- Be concrete: every finding cites the line of `THM2_SHORT.md` and the line of `THM2.md`.
- Do not soften: if a step is wrong or missing, say so and give the correction. If you could not check something, say so.

## Report (the file named in your task)
1. **Verdict** for your half: PASS / PASS WITH FIXES / FAIL, in one line.
2. **Findings table:** id | severity (ERROR = a false or unproved step; RULE = a departure from the same-proof rule or
   from an HQ ruling; GAP = a step omitted that a reader needs; MINOR = wording, numbering, typo) | short-text line |
   signed line | finding | exact fix.
3. **Coverage table:** one row per signed lemma/step of your half: checked in full / checked in part (say what was not).
4. **Constants trace** (item 4).
5. **Correspondence-table check** (item 5).
6. What you could not check.

Final message to the lead: at most 12 lines: the verdict, the count of findings by severity, the ERROR and RULE
findings in one line each, and the file path.
