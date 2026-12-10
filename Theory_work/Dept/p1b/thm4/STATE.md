# Pod 4 (Thm 4 `thm:smc`) · STATE

Branch `theory/p1b-thm4` from main 757c3eab. Charter: `Theory_work/Dept/p1b/BRIEF.md`.
- Manager: Opus 5.5 (CP, high).
- Edits only `Manuscript/jrssb_draft/appendix/A6_thm4.tex` and this folder. Never `Lean/`.

Inputs:
- signed `Theory_work/Dept/t4/THM4.md`;
- Lean statement frozen at 8b11d70b (CP1); the proof is still being formalised on origin/lean/thm4 (8e1d9766, 12 modules integrated, wave 3 running);
- the usage map says A6 uses no §A.1 item.

Consumers: A7_thm5.tex cites `app:thm4`, `A6:def-island`, `A6:lem1`(b,c), `lem2`(P2), `lem3`, `lem4`(a), `lem5`, `lem6`(a,c) and `lem12`, plus the paragraphs "The event of part 4", the measurability induction and the setting notation.

Commit rule: zero-Lean changes land after the manager's OK. Lean-impacting changes are PREPARED and held until `lean-thm4-original` is frozen and they have been checked against it.

## Staff
| seat | provider / model | task id |
|---|---|---|
| Lead (Fable) | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A6947f409-4810-4e56-9bc3-51889cbf8903%3Adelegate-task%3A024961e7-50fb-4f49-9a4c-e43d15dc5738 |
| Astra A (scout) | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A6947f409-4810-4e56-9bc3-51889cbf8903%3Adelegate-task%3A5019111d-2d05-48e9-b056-12e5bb2d7f9c |
| Astra B (Lean map) | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A6947f409-4810-4e56-9bc3-51889cbf8903%3Adelegate-task%3A14af23c8-7d0a-45c8-91fb-37ef87a673e9 |

## Log
- 2026-12-09 17:06 CT: branch created and pushed. Tools `tools/build.sh` and `tools/lockcheck.sh` (base = merge-base with origin/main).
- 17:1x: wave 1 (planning) launched: Fable lead (`plan/FABLE_THM4.md`), Astra A independent scout (`plan/ASTRA_THM4_SCOUT.md`), Astra B Lean↔paper map (`plan/LEAN_MAP.md`).

## Step status
1. PLAN: in progress
2. Write: —
3. Non-author review: —
4. Hand-off memo: —
5. Delivery: —

## Hard clocks
- Astra stops about 06:34 CT 2026-12-10. Commit and push ALL Astra work in 06:10–06:25 CT.
- After that, gating reviews go to a non-author Fable CP.

## Amendment (Theory manager, HQ owner order, 2026-12-09 ~17:3x CT)
- **Commit A** = zero-Lean, step-stable and label-stable. Gate: non-author PASS, lock check and a clean build; then send the SHA to the Theory manager, and HQ merges.
- **Commit B** = any change to a step, an intermediate lemma statement, an event, a constant or the route. It is held until the Thm 4 Lean freeze and goes in a separate commit with a Lean memo.
- The PLAN headline is wanted ASAP.
- Tool added: `tools/stepstable.py`, run inside `lockcheck.sh`; `STEPSTABLE=0` turns it off for commit B. Rules:
  - every base A6 label is kept;
  - the theorem-like environments keep their order, labels and bodies byte-identical, so Lemma A.k numbers and item letters are stable;
  - labelled displays are identical;
  - the names in `tools/lean_cited.txt` are kept. This is a conservative grep-derived list, to be replaced by the Lean Dept's list.
- The checker was tested: it catches a lemma edit and a removed label.
- ~17:4x: Lean Dept note (via the Theory manager):
  - the Thm 4 Lean lead will send its lock list and an EARLY HAND-OFF DRAFT on origin/lean/thm4 (for example `Lean/tasks/THM4/THEORY_HANDOFF.md`); we lock-check against it once it lands;
  - also locked: `thm:smc` and its items as frozen at 8b11d70b; `thm:bridge`, `cor:visit`, `rem:search`, `tab:smc-rows`; conditions D, I1–I5, S1–S5, P3 and P4;
  - all of these live outside A6, so the out-of-scope file check guards them; A6's mentions of the condition names stay;
  - any edit that moves anything on a list is FLAGGED to the Theory manager BEFORE committing.
- Baseline build at 757c3eab:
  - 182 pp; 0 errors, 0 undefined refs/cites, 0 multiply-defined labels;
  - §A.6 (`app:thm4`, A.7) runs pp.128–148, about 20 pp; Part 1 and Part 2 start at p.136, Part 3 at p.139, Part 4 at p.140, Part 5 at p.141, random calibration at p.145, guarded delivery at p.146, worst case at p.147, and `app:thm5` at p.148;
  - the full build takes about 12 min on this machine.
- OWNER ORDER (staffing, via the Theory manager):
  - the Fable lead is a PLANNER: it plans, decomposes, assigns, reviews and integrates, and does not write the bulk text;
  - execution goes to workers:
    - Opus 5.5 for hard rewrites;
    - Sonnet 5.5 for bulk work and tables;
    - Haiku 5.5 for chores;
    - Astra until 06:34 CT;
  - workers run on CP or CT;
  - the manager or the lead may spawn;
  - waves of a few at a time;
  - one owned unit (a file region or a step) per worker;
  - gating reads stay with a non-author Fable or Astra.
  - Write phase: the A6 work is split into disjoint line-range units, each owned by one worker and spliced by the manager.
- Lean EARLY HAND-OFF DRAFT received: `origin/lean/thm4:Lean/tasks/THM4/THEORY_HANDOFF.md` @ be52dff4e, copied to `plan/THEORY_HANDOFF_be52dff4.md`.
  - Its §1 LOCK LIST is merged into `tools/lean_cited.txt` (54 names, stricter than the grep list). stepstable PASS on the base.
  - Consequence: the (G1)–(G4) items of `A6:lemG` and Steps A–E of `A6:lemGauss` are on the lock list, although lemG is not formalised (PD-T4-3). Citing Lévy continuity in their place therefore moves listed items. → FLAG to the Theory manager before any commit.
- FLAG F1 sent to the Theory manager: release (G2), (G4) and Steps A–E of lemG/lemGauss from the lock (Lean dropped them, PD-T4-3, via Lévy continuity); about −70..−90 lines. Pending.
- OWNER ORDER: around the clock; relaunch on a usage limit; end turns waiting on children.
- Tool `tools/splice.py`: each worker writes `tex/U<k>.tex` for a disjoint base range listed in `tex/units.txt`, and the manager assembles A6 with CRLF preserved. Tested: identity when no unit is present.
- HQ RULING on F1: APPROVED for commit A, on the condition that the Lean lead confirms in writing that no Lean declaration or comment map cites (G2), (G4) or Steps A–E.
  - Keep the labels, the definition of ⇒ and (G3).
  - Cite Lévy continuity with the exact Durrett 2019 theorem number.
  - If no confirmation arrives by about 18:40 CT, F1 moves to commit B automatically.
  - F1 is prepared as its OWN commit (A-F1) on top of A, so it is easy to drop.
- Also approved for A: the PD-T4-2 wording fix and the Hoeffding citation, with statement and label kept and an exact number.
- Citation verifier (Sonnet CP) launched → `plan/CITE_VERIFY_P1B.md`. Task node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A73cbad03-7a55-44f0-ac91-35ba033a3c16
  - Our verified set has Durrett Thm 3.10.7 (the CLT in R^d) and Example 3.3.5, but not yet the continuity theorem's number.
  - It also checks Hoeffding 1963 for the one-variable lemma.
- Lead DONE: `plan/FABLE_THM4.md`. Lock spans (L1–L3, 62) → `tools/lockspans.txt`; lockcheck PASS on the base.
- F1 CONFIRMED by the Lean lead → F1 goes in A, as its own commit A-F1.
  - Keep: the lemG/lemGauss labels, the ⇒ and N_d definitions, (G1), the first identity of (G3), and the lemGauss statement.
  - The lemGauss unused hypotheses go to B (R4).
  - `tools/stepstable_exceptions.txt` lets the lemG body change.
- PLAN.md written and sent to the Theory manager. Headline: §A.6 ≈19.7 → ≈16.2 pp after A + A-F1 (zero-Lean); ≈15.7 after B.
- Write wave 1 (drafts into `tex/`, no A6 edits until the OK): U1 Sonnet, U3 Opus, U6 Opus, U9-F1 Opus.
- 18:xx: PLAN APPROVED by the Theory manager.
  - A, and A-F1 as its own commit: each needs lockcheck, a clean build and a non-author **Fable CP** review PASS. A-F1 also needs the VERIFIED Durrett number.
  - (M1)–(M3) word for word: confirmed.
  - B (R1–R4): drafted with Lean memos and held.
  - F4 → HQ at the freeze; F3 deferred.
- Write wave 1 launched; each worker writes `tex/U<k>.tex`, and the manager splices with `tex/units.txt`.
  | unit | base lines | model | task id |
  |---|---|---|---|
  | U1 | 1–146 | Sonnet CP | node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3Ab23c2102-05b7-4763-bbec-1269361ac476 |
  | U3 | 195–295 | Opus CP | node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A18704c4d-d1e1-40fc-be87-c21c39c6cb9f |
  | U6 | 459–582 | Opus CP | node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A56248c14-f280-4839-b536-08f0fae21268 |
  | U9-F1 | 765–862 | Opus CP | node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3Af329bd18-39e3-411e-8404-879e0e91e9ad |
- Wave 2, pending: U2, U4, U5 and U11 on Sonnet; U7, U8 and U10 on Opus.
- Citation verifier DONE: Lévy = Durrett 2019 Theorem 3.10.5 (p.200, VERIFIED); Hoeffding = Hoeffding 1963 eq. (4.16) p.22 (VERIFIED-WITH-NOTE: it is a step in the proof of Thm 2, from Lemma 1, eq. (4.2)).
- CODEX OUT (Theory manager): no Astra from now on. Astra A and B had already COMPLETED and been committed, so no seat needed replacing. Gating = a non-author Fable 5.2 CP; workers = Opus/Sonnet/Haiku on CP or CT.
- U1 DONE: 146 → 132 (−14); l.40–83 and l.91–118 byte-identical.
- Wave 2a launched:
  - U5 Sonnet: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A3fa8aa11-ae6e-4645-9f65-efdae70c40d8
  - U2 Sonnet: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3Ad955bc1d-6f1e-402e-80f5-fa79ca96808b
- U6 DONE: 124 → 110 (−14). Hoeffding proof = `\citep[eq.~(4.16), p.~22]{Hoeffding1963}` + the −Y clause; accepted, since the verifier's note is covered.
- U9-F1 DONE: 98 → 34 (−64; the target assumed lemG deleted, but lemG stays with (G1), (G3)).
  - Durrett cited as `\citep[Theorem~3.10.5]{Durrett2019}` (open-copy page dropped by the manager).
  - TODO at splice: the A6 l.13–17 intro sentence (self-containment and citation list) must be updated for Hoeffding (4.16) and Durrett 3.10.5, in commit A and A-F1 respectively.
- Wave 2b launched:
  - U7 Opus: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A6926924a-95fe-42a8-ad4e-dfadb3b395e3
  - U8 Opus: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A96ccbabd-3522-42c7-8324-79d914195d78
- U5 DONE: 107 → 100 (−7); confirm the $av$ case-split wording at review. Wave 2c: U10 Opus launched.
- U3 DONE: 101 → 94 (−7; stepstable PASS by a simulated splice). U2 DONE: 48 → 45 (−3; it now derives Z and M_n in full). Wave 2d: U4 Sonnet and U11 Sonnet launched. Remaining in flight: U7, U8, U10 (Opus), U4, U11 (Sonnet).
- OWNER ORDER: any former Astra seat becomes Opus 5.5 CP (not CT). Nothing to switch, since all workers already run on CP. U11 DONE: 63 → 59 (−4).
- Cross-pod lock: `A6:guard` added to the keep list (Pod 6 may cite it). U11 keeps the label and the single guarded-delivery argument; only audit sentences were cut. U4, U7 and U8 DONE (55, 84, 80). Trial splice without U10: 1003 → 935; lockcheck PASS.
- U10 DONE: 78 → 70 (−8). All 11 units in.
- Rebased onto main 8701b940 (no Manuscript change on main).
- **COMMIT A candidate c0bbc954**: A6 1003 → 927 (−76); lockcheck PASS.
  - Build running (bhpw2squ7).
  - Non-author Fable gate → `review/R_A_FABLE.md`: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A6d5a7e8b-5794-4e46-9d61-be9e6254af88
- **COMMIT A-F1 candidate 17087145** on top of it: 927 → 863 (−64), plus the intro sentence; lockcheck PASS.
  - Build running.
  - Non-author Fable gate → `review/R_AF1_FABLE.md`: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3Ad6073419-034c-4a90-9d68-4174a6ac2dc1
- BUILD A (c0bbc954): 180 pp; 0 errors, 0 undefined, 0 multiply-defined; §A.6 pp.128–146 (app:thm5 at p.146), against 182 and 148 at the base.
- BUILD A-F1 (17087145): 179 pp; 0/0/0/0; §A.6 pp.128–145.
- GATES:
  - A: `review/R_A_FABLE.md` PASS-WITH-FIXES (0/3/6); all applied → **A = 545ac9ba**.
  - A-F1: `review/R_AF1_FABLE.md` PASS (0/0/4); N3 applied → **A-F1 = 0710e3b5**.
  - History rewritten to fold in the fixes (backup branch `backup/p1b-thm4-pre-fix` is local only). Pushed at c39ea03f.
  - Final rebuilds of both SHAs are running (b0yq8jz8b for A in a scratch worktree; bbcxrlx64 for A-F1).
- Fable-CP outage: no seat affected (all Fable seats had finished). New Fable seats → CT; fallback Opus CP.
- Commit-B drafts launched (`plan/B_BRIEF.md`; patches and Lean memos in `b/`; held):
  - R1+R2 Opus CP: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3Acbe3fdac-64fc-48f3-89b3-ab8931ae74fc
  - R3+R4 Opus CP: node:delegated-task:command%3Amcp%3A3029615c-2494-4654-b21b-114ae8ac6895%3Adelegate-task%3A7693c2e7-4e5e-482d-b592-d7adbd6bad55
- Hand-off step map: Sonnet CP → `HANDOFF_STEPMAP.md`.
- RULE (Theory manager): no more force-push or history rewrite of pushed commits; fixes go in new commits on top.
- **MERGE-READY.**
  - **A = 545ac9ba**: final build 180 pp, 0/0/0/0, §A.6 pp.128–146; lockcheck PASS; gate PASS-WITH-FIXES (fixes in).
  - **A-F1 = 0710e3b5**: final build 179 pp, 0/0/0/0, §A.6 pp.128–145; lockcheck PASS; gate PASS.
  - Both are reachable on origin. The only paper file changed is A6_thm4.tex. Reported to the Theory manager.
- B drafts R1 (−4, Lean 0) and R2 (−3, Lean 0..±10) DONE: `b/R1.patch`, `b/R2.patch` + memos. Each applies on its own to the 0710e3b5 A6; apply with `git -c core.autocrlf=false apply`. HELD.
- A and A-F1 MERGED to main (b8cf10e5; main 178 pp with Pod 6). Main A6 == 0710e3b5, so the B patches apply to main unchanged. Next: the line map for the Lean lead; B held for the freeze; F4 → HQ at the freeze.
- B drafts R3 (−8, Lean 0) and R4 (−4, Lean 0; needs A6:lemGauss in the B exceptions) DONE. Each applies alone to main A6, but R3 and R4 do NOT stack on R1+R2 (context or line-ending conflicts). → stacking chore: build branch theory/p1b-thm4-b.
- HANDOFF_STEPMAP.md (Sonnet) DONE; HANDOFF.md written; both sent to the Theory manager. B stack branch being built (Opus CP, worktree): node:delegated-task:command%3Amcp%3A636e401d-43a2-469a-91e1-78a224dcee75%3Adelegate-task%3A2ebfa6d7-3e3e-4275-b3ba-d06407ffcb61
- B STACK on origin/theory/p1b-thm4-b: R1 bad273d4 (859), R2 2a9915ea (856), R3 d7191272 (848), R4 2431c4ba (844), record 1695eec2. lockcheck (STEPSTABLE=0) PASS on each; build 177 pp 0/0/0/0, §A.6 pp.128–145. Non-author Fable CT gate launched → `review/R_B_FABLE.md`. HELD for the freeze.
- Thm 4 cold FINAL PASSED at lean/thm4 d42747274 (job 3169017). Awaiting the verifier and HQ's tag `lean-thm4-original`.
- B branch: main 7719eae4 merged in (b55cabdf; A6 unchanged by the merge).
- B GATE `review/R_B_FABLE.md` (non-author Fable CT): R1 PASS, R2 PASS, R3 PASS-WITH-FIXES (2 fixes applied in 49c90ade), R4 PASS. The Lean memos match d42747274 (R2 memo note updated).
- B final build is running on 49c90ade.
- theory/p1b-thm4: main merged in as well.
- B FINAL BUILD (49c90ade, on main 7719eae4): 176 pp, 0/0/0/0; §A.6 pp.126–143. B is GATE-PASSED and HELD for `lean-thm4-original`.
- `lean-thm4-original` TAGGED at d4274727 (the same commit as d42747274); main is c9d49ad2. HQ asks for a Lean-correspondence check of B by a non-author Fable CT before the merge → `LEAN_CORRESPONDENCE_B.md` on the -b branch (local worktree wtB2, branch p1b-thm4-b-local). Launched.
- LEAN CORRESPONDENCE of B DONE (`LEAN_CORRESPONDENCE_B.md` on -b, tip d78593f6; docs only since 49c90ade): FLAG on 3 PRE-EXISTING items (F1 Lemma 4(b) route, F2 Step 5 normalisation route, F3 (P3) equality vs Lean ≤). B is clean; (C1) and (C2) confirmed. Recommended registering them as PD-T4-4/5/6; HQ decides. Sent to the Theory manager.
- B MERGED (d78593f6); main is febc8bdb at 172 pp.
- HQ RULING on F1–F3: zero-Lean follow-up B′ on the new branch `theory/p1b-thm4-bprime` (from febc8bdb; local worktree scratchpad/wtBP).
  - F1: Gibbs-row route, same length.
  - F2: Slutsky with a VERIFIED citation, only if no longer.
  - F3: ≤ where only the bound is used, else register.
  - Any item that comes out longer is registered as PD-T4-4/5/6.
  - Gate: non-author Fable CT + lockcheck + build + correspondence re-check.
- Launched: Sonnet verifier (Slutsky) → `plan/CITE_VERIFY_BPRIME.md`; Opus writer → A6 + `b/BPRIME_NOTES.md`.
- **B′ MERGE-READY.** theory/p1b-thm4-bprime tip **2d1b7d0b**. The paper commit is 6f8857ee (A6 844 → 840, plus one refs.bib entry `VanDerVaart1998`, approved); docs only after it.
  - Build: 172 pp, 0/0/0/0, BibTeX 0 warnings, §A.6 pp.123–139.
  - lockcheck PASS (STEPSTABLE=0, ALLOW=refs.bib).
  - Gate `review/R_BPRIME_FABLE.md` (non-author Fable CT): PASS-WITH-FIXES, 1 docs fix applied; NITs N1/N2 not applied (N1 adds length).
  - Correspondence vs d4274727: F1 and F2 now SAME; F3 uses SAME and the (P3) statement is registered as PD-T4-6. MISMATCH 3 → 0.
- OWNER ORDER: all Fables move to CP. The three CT Fable threads (B gate, correspondence, B′ gate), all idle and finished, were switched in place to Fable CP via t3_thread_configure. New Fable seats go on CP; fallback is Opus CP.
- **DONE (paper side).** B′ merged (2d1b7d0b). Main: 172 pp, 0/0/0, BibTeX 0 warnings. Pod 4 stood down with no children running.
  - Merged: A, A-F1, B (R1–R4) and B′.
  - A6: 1003 → 840 lines; §A.6 about 20 → 16.5 pp.
  - The Lean P1B Thm 4 pod starts from HANDOFF.md, HANDOFF_STEPMAP.md, the b/R*_LEAN_MEMO.md memos, LEAN_CORRESPONDENCE_B.md and review/R_BPRIME_FABLE.md.
  - Questions come through the Theory manager.

## Step status (final)
1. PLAN: approved
2. Write: A, A-F1, B and B′ all merged
3. Non-author reviews: R_A, R_AF1, R_B, R_BPRIME (all PASS after fixes); Lean correspondence: MISMATCH 0 (PD-T4-6 registered)
4. Hand-off memo: delivered
5. Delivery: done
