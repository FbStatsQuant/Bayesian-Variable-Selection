# Pod 6 (Thm 5 `thm:bridge` + Cor 4 `cor:visit`): STATE

Branch `theory/p1b-thm5`, based on main 8701b940. Manager: Opus 5.5 CP. Scope: `appendix/A7_thm5.tex` (793 lines) and this folder.
Lock list: v0, `Lean/tasks/THM5/THEORY_LOCKS.md` on origin/lean/thm5 (v1 pending the CP1 map). The Lean is NOT frozen.

## Status (2026-12-09)
- [x] Branch created and pushed
- [ ] PLAN (Fable lead) → Theory manager for OK
- [ ] tools/lockcheck.sh + stepstable.py (Sonnet worker)
- [ ] Commit A (zero-Lean), clean build, lock check, non-author Fable review PASS → SHA to manager
- [ ] Commit B drafted plus Lean memo (HELD until the Thm 5 Lean freeze)
- [ ] Hand-off memo for B → manager
- [ ] Delivery

## Staff log
- 2026-12-09: Fable 5.2 CP lead (PLAN), task node:…e8d003ee; Sonnet 5.5 CP worker (lockcheck tooling), task node:…733f644e.
- 2026-12-09 (owner order via manager): Codex at 0%. Ex-Astra roles go to Opus 5.5 on CP (not CT). Workers and reviewers prefer CP. Gating stays with a non-author Fable CP.
- 2026-12-09: PLAN approved by the Theory manager.
  - Z1–Z6 and Z9 are in A.
  - Z7 and Z8 need a written yes from the Lean lead within ~1 h, else they move to B (asked).
  - O1 declined; O2 goes to HQ at the freeze; O3 and O4 are not done.
- HQ guard: no "→0" replacing a rate in a SIGNED conclusion. Checked: both Z7 spots are proof-internal (the signed C2(i) and (SP) print only →0). B5 touches intermediate lemmas only.
- Wave 2 staff:
  - Sonnet: A staging draft (…5d6b2a48);
  - Opus: B draft BD+BM (…4a08fdf6);
  - Opus: B draft BC (…ed4e8558).

## Z7 signed-conclusion check (HQ guard), 2026-12-09
- A7 l.651–652: inside the PROOF paragraph "C2(i)". The signed C2(i) conclusion is `sections/04_main_results.tex` l.705–707, which prints "→0" only. A7 has no appendix restatement of the C2(i) display. The edit is proof-internal → allowed.
- A7 l.704–705: a proof sentence in `A7:s-search`, on the probability of the non-retention event P*(𝓔_n^c). The signed texts are (SP) "P*(S₀∉Sc)→0" (sections/04 l.791) and the P2 clause (l.815–818), which print no rate. The edit is proof-internal → allowed.
- Lean lead written YES (~17:55 CT): Z7 (both), Z8, B1, B2 (conditions: degenerate pair; (i)–(iii) with (s+w)ε_n unchanged), B5.

## Commit A, 2026-12-09
- b9fc2ea0 core (Z1–Z6, Z9, pointer to A6:def-island, which was cited only in a removed todo); 4b9d3856 Z7; c20bc585 Z8 (both droppable).
- A7 793 → 715 lines; paper 182 → 180 pp; A7 pp.148–161 (was 148–162). build PASS, lockcheck PASS (waived: A7:s-const, A7:propX = §1.5 free, approved).
- Gating review: Fable 5.2 on **CT** (CP Fable out, owner order), non-author, task …13babad7.
- B drafts:
  - BD+BM (Opus) done in staging/B_design.tex, B_lemM.tex and B_memo_design_lemM.md. B2 FIRM per its author: no new assumption, degenerate pair handled, (i)–(iii) word for word. The saving is only −2 (B1 −6).
  - New: (C.4)(g) must cite ε*_n instead of C_D. Passed to the BC worker (Opus, running).
- Review of A (Fable CT, non-author): PASS with nits; R1 applied verbatim (900d26b8); N1 (optional) not applied. Build PASS 180 pp; lockcheck PASS.
- Lock list v1 (lean/thm5 03abc8086, CP1 frozen 18:35 CT) swapped in. New lock: A7:design(i) keeps its explicit "≤ 4/n for n ≥ n_D" → B2/B5 drafts must keep it (to fix in the B round).
- Lockcheck scope (e) is now measured against the merge-base with origin/main (main moves).
- BC (improve) draft done: −26 lines (B3 −3, B4 −1, B5-improve −22), about −0.55 pp. Revision asked: keep (E) tags (no renumbering), keep the amp1 multline if possible, header comment.
- rem:search P2 flag answered (report only): A7 l.686 assumes n ≥ 2s; sections/04 l.815 does not; the minimal qualifier "For $n\ge2s$," was sent to the manager for HQ.

## After merge of A (main b8cf10e5, 178 pp), 2026-12-09 late
- Rebased onto main.
- C1 7c724821 (rem:search "For $n\ge2s$,": one-time HQ exception to the sections/ lock).
- C2 3ebd43be (Lean-correspondence sentence after the rem:search proof).
- Build PASS 178 pp; lockcheck PASS. lockcheck now byte-checks locked files vs the merge-base and allows only the hunks in tools/approved_hunks.txt.
- Gate review C1+C2: Fable CT, non-author (…da025a44).
- B drafts final:
  - BD rev1: B1 −6; B2 0, with (i) verbatim per lock v1.
  - BC rev1: −25 (B3 −3, B5-improve −22); B4 withdrawn (0 lines); (E) tags kept.
- B splice to staging/A7_B.tex: Sonnet (…1d4490e7). Then a non-author B review, then the hand-off memo. Held until the Thm 5 PROOF freeze.
- B spliced: held branch `theory/p1b-thm5-B` @ 1fa1d02a (A7 720 → 689; build PASS 177 pp; lockcheck shows exactly the 6 declared B moves: env lemM/design/improve, anchors (E4)/(E6), span P*(G^c) rate). Scratch worktree for B: scratchpad/wtB.
- Gate review of B: Fable CT, non-author (…94dd218c).
- C1+C2 gate review (Fable CT, non-author): PASS, no required fixes. Recommended R1 (sharper C2 wording, citing the steps of the A7:design proof) is deferred to the B round, because B2 restructures those steps.
- Page check (manager request): main 153ad7c0 = 176 pp and 0b9ad9f9 (C1/C2) = 176 pp, both clean. The earlier 178 was measured on the pre-Pod-5 base; B's 177 must be re-measured at hand-off.
- C1+C2 MERGED to main (7719eae4, 176 pp). B rebased onto it as a NEW branch `theory/p1b-thm5-B-r1` @ b89cc9f3 (old theory/p1b-thm5-B kept as is; A7 identical). The B reviewer was asked to confirm the C2 "A1, A3, A4" sharpening.
- B review (Fable CT, non-author): PASS. R1 ((C.10) ε₂ wording) and S1 (C2 "under A1, A3 and A4", confirmed exact) applied on `theory/p1b-thm5-B-r1` @ 63cfb711.
  - Build 176 pp (A7 pp.144–156, one page shorter); A7 720 → 690.
  - lockcheck PASS with the 6 B moves waived in that branch's exceptions file.
- Next: hand-off memo for B (Sonnet compile), held until the Thm 5 PROOF freeze.
- HANDOFF_B.md compiled (Sonnet); manager-checked header and lock section. It is sent to the Theory manager and waits for the PROOF-freeze announcement before routing to the Lean Dept.
- HQ ruling: B2 DROPPED (the paper keeps the pre-B design route, matching Thm5/Design.lean). B2 is re-queued as a joint paper+Lean item.
  - B-r2 is being built without B2 on a new branch from main.
  - Dependency check of (C.4)(g), (C.10), B1, B3, (E4)/(E6) and the C2 sentence: assigned to the BC Opus (thread …ed4e8558).
- B r2: `theory/p1b-thm5-B-r2` @ dd8e7c38 (main 70c94d05).
  - Content: B1, B3, B5; A7:design and (C.4)(g) byte-identical to main; C2 sentence "A1, A3 and A4 (… Steps 1–4 of its proof)".
  - Build 175 pp = main; A7 ends ~0.5 pp earlier. lockcheck PASS with 5 waivers (design now verbatim).
  - Re-gate review: same non-author Fable CT (…94dd218c).
- B r2 re-gate (Fable CT, non-author): PASS, no required fixes. B r2 is READY and HELD at dd8e7c38; HANDOFF_B updated. Waiting on the Thm 5 PROOF freeze.
- RESUMED: Thm 5 Lean cold FINAL PASSED (lean/thm5 @ a62adb88).
  - B r2 (dd8e7c38) merges cleanly with origin/main 2851d40a (merge-tree exit 0; A7 unchanged on main since 70c94d05).
  - Lean-correspondence check: non-author Fable CT (…c84ad8f4) → LEAN_CORRESPONDENCE_B.md.
- Lean correspondence (non-author Fable CT): CONSISTENT WITH FLAGS.
  - 93 steps: 59 SAME / 16 LEAN FINER / 18 DOCUMENTED / 0 MISMATCH. The 3 last-closed mains MATCH.
  - 8 flags (F1–F5 route differences inside tool steps, (iv) reading; F6–F7 stale Lean docstrings; F8 index prose). All go to the manager/HQ.
  - HANDOFF_B corrected (N2).
- HQ ruling on the flags:
  - B r2 (2bc98f71) merges after the Lean Thm 5 merge.
  - B′ (zero-Lean alignment): F1 (amp1 ℓ₁ chain; needs the THM5 lead's written OK), F2 (lemM Tonelli), F4 (DS rank-one, only if not longer). Drafting: BC Opus.
  - F3, F5, F8 accepted. F6/F7 go to the Lean trim/doc pass.
- B′ on `theory/p1b-thm5-Bp` @ 48a2c8b6 (on 2bc98f71).
  - F1 amp1 ℓ₁ chain (0 source lines), F2 lemM Tonelli (−2), F4 rank-one determinant (0 source lines, −1 printed row). A7 690 → 688; build 175 pp.
  - lockcheck PASS with 2 new waivers (disp:A7:amp1; span \ref{A6:lem1}(b)).
  - Fixed the lockspans A6 \ref spans, which had a lost backslash-r: also on theory/p1b-thm5.
  - amp1 verbatim sent to the THM5 lead for line check. Gate: Fable CP, non-author (…2e2e58d2).
- Fable seats moved to CP (owner order): 4 idle reviewer threads switched in place.
- THM5 lead: written OK on F1 (line by line vs jstar_generic) and OK to waive the A6:lem1(b) span (F2). Optional remark: add "‖t_M‖₁ > 0" in amp1 (to fold in with the review fixes).
- B′ READY: `theory/p1b-thm5-Bp` @ aad950c7 (descendant of B r2 2bc98f71). Gate PASS (Fable CP, non-author); THM5 lead OK; build 175 pp; lockcheck PASS. SHA sent to the manager. Waiting on merge (after the Lean Thm 5 merge).

## DONE (2026-12-09/10)
B r2 + B′ (aad950c7) merged to main e385f83c with Lean `lean-thm5-original`; HQ build 171 pp, 0/0/0. Pod 6 stood down, with no children running.
Open, owned elsewhere:
- B2 (polarisation for A7:design) is re-queued as a joint paper+Lean item for the Lean trim stage.
- F6/F7 Lean docstrings and the PD-T5-6 "superseded" mark go to the Lean trim/doc pass.
