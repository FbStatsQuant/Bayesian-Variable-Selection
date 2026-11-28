# Council D-R2 brief: Thm D, FIX-ONLY (Lead-D, Wave 2)

**Rounds 2 and 3 are FIX-ONLY. Reviewers verify the earlier findings as RESOLVED / PARTIAL / NOT RESOLVED. A new issue is
allowed only if it is a regression or a fatal error; anything else goes in a non-blocking note that cannot lower scores.**

**POLICIES §14 (binding): never delete any file; never write or redirect output outside this worktree; scratch only
in `<worktree>/.rc_tmp/`; no /tmp.** Do not commit or push. Write exactly one file: `Theory_work/Dept/wave2/D/council/R2_<seat>.md`
(seat = opus | sol | neon).

## Why this round
After your R1 (`council/R1_<seat>.md`, triage `council/TRIAGE_R1.md`), the Manager ruled PASS. The Manager adopted four
findings and declined all others. Lead-D, Fable and Astra wrote the four fixes (`council/RESPONSE_R1.md`; drafts
`FIX_R1_lead.md`, `XFIX_R1_astra.md`, `XFIX_R1_fable.md`). They were merged at `94b7ee11` without a council re-score. An
owner rule now requires one. This round checks those fixes only.

## Scope: the diff `7bf0a57e` → `386c1992` (branch `dept/theory-w2-D`)
```
git diff 7bf0a57e 386c1992 -- Theory_work/Dept/wave2/D/PROOF.md Theory_work/Dept/wave2/D/STATUS.md Theory_work/Dept/wave2/shared/
```
(The `council/` files in that range are records, not under review.)

Verify these four adopted findings against the diff:
1. **SOL-4 + OPUS-2 + NEON-1(3).** The PROOF.md §1 note and the §8 rows (D-3.1 and assembly) now state that Thm D uses
   DIST-1 in its good-event form (`W3-DIST/lemmas/DIST12.md` §D.4). Check that the costs are attached to the right events:
   $e^{-t}$, $2e^{-t}$, $2e^{-t/2}$ for $\mathcal T_{1,t}^c$, $\mathcal I_t^c$, $G_t\cap\mathcal H_t^c$.
2. **SOL-5 + NEON-1(1,2).** The PROOF.md §8 DIST-1 axiom row now matches `Theory_work/Dept/wave1_plan/LEAN_PLAN.md` §2:
   G1(a) for H; Prop. R derived (P5 removed); G1(b), P1, P2, P4 and T01 for X.
3. **NEON-2.** The `shared/L-DES.md` §6 Lean note, and the matching header tier note, now say: a 1/10-net with at most
   $21^{1+q'}$ points, proved in Lean; two-sided Chernoff tails; P3 is Bernstein only (`W3-DIST/work/E_bridges/B2core.md:55–76`).
4. **SOL-3.** The PROOF.md §6.2 remark now states DIST-1's range in $M$ ($M\le C_\star^2\sqrt n/\log n$) and that the
   proof's $M\le\sqrt n/\log n$ is stricter.

Also in scope, as regression checks only:
- the @1.0 status and header bumps in PROOF.md, STATUS.md and the four shared files (L-SCALE, L-HELL, L-DES, L-SIZE),
  including the L-SIZE O-E2 closure lines and the "Cite as …@1.0" changes;
- the PROOF.md §12 "Open items" and T-18 row edits.

None of these may change a statement, bound, constant or proof step.

## Output (`R2_<seat>.md`)
- Header: the seat model, the date, and the LF-normalised sha256 prefixes (`tr -d '\r' | sha256sum | cut -c1-16`) of
  PROOF.md and the four shared files at `386c1992`.
- For each of items 1–4: RESOLVED / PARTIAL / NOT RESOLVED, with file:line evidence.
- Regressions and fatal errors, if any: give each an ID `<SEAT>-R2-n`, mark it BLOCKING, and give exact old→new text.
- Non-blocking notes, if any. They cannot lower scores.
- Scores 0–10: **correctness** and **completeness/rigour** of the proof as it now stands.
- Last line: `SCORES: correctness X, rigour Y; blocking: n; items: <R/P/N per item 1–4>`.

Your final message: that SCORES line and the path, nothing else.
