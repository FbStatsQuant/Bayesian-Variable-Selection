# Pod 5 (Cor 3 `cor:coef`) · STATE

Branch `theory/p1b-cor3` from main 8701b940. Charter: `Theory_work/Dept/p1b/BRIEF.md` + Theory manager launch order (2026-12-09).
- Manager: Opus 5.5 (CP, high). Orchestrates only.
- Edits only `Manuscript/jrssb_draft/appendix/A5_cor3.tex` and this folder. Never `Lean/`. No shared §A.1 item without the Theory manager's OK.

## Locks
- Statement `sections/04_main_results.tex` l.354–423 (incl. the Thresholds paragraph) and all of `sections/`, `B_assumptions.tex`,
  `B2_result_remarks.tex`, signed remarks: locked (out-of-scope file check).
- Lock list: `Lean/tasks/COR3/THEORY_LOCKS.md` @ b38e2203b (origin/lean/cor3), written against A5 @ 0e292af7a; A5 is
  unchanged from 0e292af7a to main 8701b940, so its line numbers hold.
- Lean status: CP1 signed at 070efaa8b with conditions; proofs starting. NOT frozen. Lean lead's rule: a label-stable edit is
  UNSAFE if it changes a hypothesis list, a §1.3 constant or the role of a §1.4 lemma; ask first.
- Part 2 of the locks (R01–R20) = places where Lean already differs: commit-B candidates. U1–U8 are the Lean Dept's.
- Consumers: A5 cites `A3:M0`, `A3:R` (Pod 3 zero-Lean A3 merged; its B pending), Cor 2(i) `eq:cor2i` as a premise.

## Tools
- `tools/build.sh` full build in a scratch copy (pdflatex → bibtex → pdflatex ×2); reports errors, undefined, multiply-defined, §A.5 page span.
- `tools/lockcheck.sh` = scope check + `tools/stepstable.py` (labels; theorem-like env order and bodies; labelled displays;
  skeleton of subsubsections/paragraphs/Step heads/item tags; `tools/lockspans.txt`). `STEPSTABLE=0` for commit B.
  Tested 2026-12-09: catches a constant change inside A5:HL, a renamed step head, and a moved Thresholds span.

## Commit rule
- Commit A = zero-Lean, step- and label-stable. Gate: lock check PASS, clean build, non-author review PASS → SHA to the Theory manager; HQ merges.
- Commit B = anything that changes a step, an intermediate statement, an event, a constant or the route. Drafted separately
  (`commitB/`) with a Lean memo; held until the Cor 3 Lean freeze.

## Theory manager rulings on the PLAN (2026-12-09)
- PLAN approved.
- X1–X3 approved for A, subject to two conditions, both checked by the manager:
  - (a) neither `A5:conv-rem` nor the size-clause remark is a signed remark. The signed remarks of Cor 3 are B2 `app:rem-cor3`
    (= COR3.md §1.5 notes); neither remark is there. The size-clause remark is COR3.md C.6 proof prose, and its content is
    printed in B2 l.20 (Cor 2). The converse remark is COR3.md C.4 proof prose. It backs the §1.7 table cell "(I-a): equivalent
    to Thm M(i) for a fixed law", which the paper does not print (no "equivalent"/"converse" claim in B2 or sections/).
    Deleting it leaves no printed claim unproved.
  - (b) `grep -rn A5:conv-rem Manuscript/` finds only the label itself. The Cor 3 lock list names it only as "cited by no
    Lean document" (THEORY_LOCKS l.87).
  - The checker is relaxed for exactly these items (allowlist in `tools/stepstable.py`): label `A5:conv-rem`, the remarks
    [The converse…] and [What the size clause says], and the heads Part I. / Part II, (II-a). / Part II, (II-b). /
    The scale of the radius in (II-a). Tested: the X1–X3 deletion passes; deleting `\emph{Scope.}` or `\label{A5:N2}` fails.
- O5 approved, as its own hunk in A; the non-author review must check it explicitly. It is the only addition.
- O1: the manager lists it for HQ at the Cor 3 freeze; not done. O2 and O3: declined.
- F1 (K14): the Cor 3 Lean lead CLEARED it for commit A (2026-12-09, cc the Theory manager). The Lean never uses the
  Step 1 implication: `cor_coef_IIa_transfer` takes window A4 at n as a premise, and the IIa mains supply it. These keep
  unchanged: the implication, the window c = C_qM+1, and the three-term max n_1(M) at l.443–445. "is at least" matches
  HQ's freeze note. U3 closes when A lands, and the lead wants the SHA. F1 goes in card A1 as its own hunk.
- Lean lead on commit B: folding PZ into HL and SB into ID is fine after the freeze. Lean keeps `lemma_A5_PZ` and
  `lemma_A5_SB`. A reworded ID that still implies `lemma_A5_ID` (no intercept clause, no η₀/K₀, R18) needs no Lean change.
  Lean status: 4 of 6 mains proved (I-a, three II-a); I-b and II-b in progress.
- The removal of the red `	odo` and the deletion of the wrong TV sentence in (II-b) Step 3 are OK in A. The wrong
  sentence goes in the review packet.

- OWNER ORDER (via the Theory manager): every former Astra seat becomes Opus 5.5 on Claude Personal (high), not CT. The scout (Opus CT) had already finished, so it was left as is. New Opus seats (A3, A2, B) go on CP.

## HQ ruling on commit B (via the Theory manager, 2026-12-09)
- Status: the Cor 3 Lean proof is complete on origin/lean/cor3 (b944e8a5: 6 mains, 0 sorry). The cold FINAL is pending;
  it is the freeze trigger.
- B1-HQ: (II-b) Step 2, $R_n=O_P(1)$, is rewritten to Lean's Gaussian-tail-event route. Same hypotheses, the same $K_R$,
  $n_R$ and starting index; the signed statement is untouched; the gate is a non-author Fable. The Lean lead's memo comes
  via the manager.
- B2-HQ: bookkeeping. The (I-b) Step 3 centre term goes via normal equations + uncentred Chebyshev, and A5:C(ii) becomes an
  upper bound; the wording is aligned where that shortens.
- These are staged in `commitB/` now and land after the cold FINAL, which the manager announces. Commit A is unchanged.
- The Step 2 draft (Opus CP) runs in parallel with the A cards: Step 2 lies outside every A card (A1 leaves l.516–579 alone).
  B2-HQ waits for A1, since (I-b) Step 3 and A5:C are in A1's range.

- A3 flag (pre-existing): prop:B-Cbeta cites SH for the hypotheses of thm:select(b), but the SH proof never checks A7′(a)
  with φ=1. The manager APPROVED option (a): a self-contained one-sentence check in A, as its own hunk. A fresh Opus CP
  verifier (not the A3 author) proves it first in `work/SH_A7a_CHECK.md`; the manager inserts the verified sentence verbatim
  after A2. The non-author Fable checks it explicitly. If either finds it false: drop it and log it as a gap for HQ. In the
  review packet it is recorded as "pre-existing gap closed".

- OWNER ORDER (urgent): Fable CP is OUT until 14:00 CT 2026-12-10. All Fable seats move to Fable 5.2 on Claude Third (high).
  The Pod 5 Fable lead had finished (plan delivered), so nothing needed switching. The gating reviewer will be spawned on
  CT Fable. If CT Fable runs out, fall back to Opus 5.5 CP (non-author) without asking.

- The Lean memo for B (II-b) Step 2 is `Lean/tasks/COR3/MEMO_IIb_STEP2.md` @ acf812328, forwarded to the B drafter. Flag check (manager's
  request): K_R, n_R, C_R, the 5 and 4/φ² index terms, and "two moments" are printed nowhere in sections/, B, B2 or the
  COR3.md signed statement. So (a): proof-internal; B follows the memo. ℰ stays (N4(ii) uses it).

- HQ CONFIRMS: "same K_R, n_R, index" = the signed text and its index rule, not the internal form. B follows the Lean memo
  at the freeze. B gate: a non-author Fable CT. Its CHECKLIST must include an explicit confirmation that no printed constant
  or index changes in sections/, B, B2 or COR3.md Part A.

## Staff
| seat | provider / model | task id |
|---|---|---|
| Lead (Fable, planner; DONE, plan delivered) | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Adc1d2547-e3db-4e71-bed3-b6951fba36c8%3Adelegate-task%3A98d01380-83b8-4924-ad87-3f886ae5df0a |
| ~~Astra scout~~ (FAILED: Codex usage limit until 12-16) | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3Adc1d2547-e3db-4e71-bed3-b6951fba36c8%3Adelegate-task%3Ae4f5b725-b152-4a95-8ac2-4541233ffcb5 |
| Scout (relaunch; DONE) | claudeAgent_claude_third claude-opus-5-5 high | node:delegated-task:command%3Amcp%3Adc1d2547-e3db-4e71-bed3-b6951fba36c8%3Adelegate-task%3A5632147a-8713-476f-9df2-ea3e66362747 |
| Card A4 (DONE, e1999229) | claude-personal claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3A278e2e75-c8ef-4cb6-8001-0bf2d15f3443%3Adelegate-task%3A9cf7d039-5f33-4eaf-b4f8-d47499477a92 |
| Card A3 (DONE, f856d59f) | claude-personal claude-opus-5-5 high | node:delegated-task:command%3Amcp%3Afa21dcdf-ae58-41d2-8222-d721f9848f20%3Adelegate-task%3Abfab1ad0-da34-4194-b93f-505a742d6e34 |
| Card A2 (DONE, 4f1d829e) | claude-personal claude-opus-5-5 high | node:delegated-task:command%3Amcp%3A26b59a51-a23d-452c-be91-c6c0da0d2d11%3Adelegate-task%3A843b31f4-a2f9-425e-a2a1-a7dd85f17e0e |
| SH A7'(a) verifier (DONE: HOLDS) | claude-personal claude-opus-5-5 high | node:delegated-task:command%3Amcp%3A26b59a51-a23d-452c-be91-c6c0da0d2d11%3Adelegate-task%3A98d3d683-4ec9-4c2b-a6b1-2dec523480eb |
| Card A1 (DONE, a9eab79a) | claude-personal claude-sonnet-5-5 high | node:delegated-task:command%3Amcp%3A26b59a51-a23d-452c-be91-c6c0da0d2d11%3Adelegate-task%3A4dd33d5b-89c2-4099-95b7-1b22da34895d |
| Card B full patch + Lean memo (staging; DONE 92c5203c) | claude-personal claude-opus-5-5 high | node:delegated-task:command%3Amcp%3A1a700551-9689-4b5c-8243-48613a342a61%3Adelegate-task%3A52cf53c9-cc0b-4ba4-b266-418aa8b3f983 |
| Gate B (non-author) | claudeAgent_claude_third claude-fable-5-2 high | node:delegated-task:command%3Amcp%3Ac6c51710-b262-4ecf-bc73-cb72ef0ab1e4%3Adelegate-task%3A4fbfc1b4-3976-4c44-b4ab-d2db68bd7b13 |
| Gate A (non-author; PASS) | claudeAgent_claude_third claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A1a700551-9689-4b5c-8243-48613a342a61%3Adelegate-task%3Af05ae53b-0859-4549-8eb8-91c68678ad50 |
| Card B-IIb Step 2 (staging; DONE) | claude-personal claude-opus-5-5 high | node:delegated-task:command%3Amcp%3A26b59a51-a23d-452c-be91-c6c0da0d2d11%3Adelegate-task%3A7a6137e3-decc-4bf8-a5b8-24b1302ecb20 |

## Log
- 2026-12-09: branch created from origin/main 8701b940; tools written and tested; pushed 5431a44b.
- Wave 1 (planning): Fable lead -> `plan/FABLE_PLAN.md`; Astra independent scout -> `plan/ASTRA_SCOUT.md`. Baseline build running.
- Baseline build at 8701b940: 182 pp; 0 errors, 0 undefined refs/cites, 0 multiply-defined. §A.5 (`app:cor3`) pp.114–128 (~14 pp): conv 114, norms 115, hell 116, post 118, Ia/Ib 119, IIa 120, IIb 121, rem 123 (N2/SH 125, N4/N5 127), app:thm4 128.
- Astra scout failed (Codex usage limit until 2026-12-16). Relaunched on Opus CT -> `plan/SCOUT.md`. No Astra for this pod: gates = non-author Fable. Reported to the Theory manager.
- Scout (Opus CT) done: `plan/SCOUT.md`. Headline ≈2 pp (14 → ≈12): ≈85 lines zero-Lean, ≈35 formal-only (checker exemption or B), ≈22 Lean-impacting. Flags: a printed `\todo` at l.623–625; U3 pointer; B2 Remark 5 empty-target claim unproved in A5/COR3; stale reading-in-words quotes.
- stepstable.py hardened after the scout's audit: heads matched without line-start dependence (reflow-safe); (II-b) Step 2 item letters (a)–(f) and every `\emph{...}` head now locked (69 skeleton marks). Tested: catches an item-head rename and an item-letter change; passes a paragraph reflow.
- Theory manager order: work runs around the clock; relaunch children at once on usage limits and report.

## Step status
1. PLAN: sent to the Theory manager @ b3c3ea224 (`PLAN.md`); APPROVED (see rulings). F1 (K14) asked of the Cor 3 Lean lead, cc the manager.
   Headline: 14.0 → ≈12.2 pp; A −1.3 to −1.6 pp (−1.7 to −2.0 with X1–X3); B −0.25 pp held.
2. Commit A: drafting under the current checker (not committed): A4 done (884 → 872; −14 cuts, +2 O5; lockcheck PASS) @ e1999229; A3 done (872 → 862, −10) @ f856d59f; A2 done (121 → 80 in range, −41; X3) and the SH A7′(a) sentence inserted verbatim (+2) @ 4f1d829e; file 823 lines; A1 done (592 → 552 in range, −40; F1, X1, X2, Z4) @ a9eab79a. A5 884 → 783 (−101). Card A5 chores done by the manager: lockcheck PASS; 44 refs resolve (new: A0t:ridgefit, A1:sec:const, A5:N4, A5:aff, app:B-mis, app:rem-thm1, prop:B-A8b; dropped A5:N5); full build @ a9eab79a: 180 pp (−2), 0 errors, 0 undefined refs/cites, 0 multiply-defined; §A.5 pp.114–126 (≈12 pp, was 14): rem 122, N2 123, SH 124, N4 125, N5 126, app:thm4 126; then, A2 Opus, A1 Sonnet, A5 Haiku.
3. Non-author review: PASS (Fable CT, `review/GATE_A.md`); N3 applied (K06 sentence restored). MERGE-READY SHA 7a667e7e9
   (rebased on main 606836ec). Build: 177 pp, 0/0/0/0; §A.5 pp.114–126. Lockcheck PASS. Sent to the Theory manager and
   the Cor 3 Lean lead (U3 closes). The manager sent it to HQ for merge (clean against main; Pod 6 touched only A7).
   N2 not needed. The Remark 1 constant change (½ → 0.47) was flagged to HQ as accepted; restore only if HQ objects.
   B lands after the `lean-cor3-original` tag is announced; rebase onto main once A merges.
   **MERGED** to main (fec659cb0; main 176 pp, clean). HQ accepts the Remark 1 internal route (no restore). The HQ
   follow-up, a dated NOTE at COR3.md l.756 (a one-time notes-only exception), is on branch `theory/p1b-cor3-note` @
   a0b7e10dd, sent to the manager. The pod branch is rebased onto main 72d64740.
   NOTE: lockcheck's base is the merge-base with main, so it now compares against post-A A5; B runs with STEPSTABLE=0.
4. Commit B (staging, held for the Cor 3 cold FINAL):
   - B-IIb Step 2 is drafted in `commitB/IIb_STEP2.tex` + NOTES. Source 67 → 56 lines, same word count. Constants equal
     Lean's `Kdet`; the starting index is max{n_{C_q+1}, n_R}; the hypotheses are unchanged; A7′(b) is unused; no blockers;
     a scratch splice compiles. Locks changed by the HQ ruling: I23, K19 (wording), K22.
   - Full B patch running (Opus CP) in `commitB/A5_B.tex` → `B_PATCH.diff`, `B_NOTES.md`, `LEAN_MEMO.md`. Scope: B2-HQ ((I-b) Step 3 normal equations; A5:C(ii) as an upper bound),
     B1–B3 (PZ→HL, SB→ID, ID reworded), and the Lean memo.
   - The B gate is a non-author Fable CT. Its checklist must confirm that no printed constant or index changes in
     sections/, B, B2 or COR3 Part A.
   - DRAFTED @ 92c5203c: A5 783 → 751 (−32 source lines; 177 pp both, §A.5 still pp.114–126). Done: (II-b) Step 2 −10,
     (I-b) Step 3 −3 (+ N5(b) same-length fix), B1 −8, B2+B3 −11. Skipped: C(ii) as ≤ (N5(a) needs the equality).
     Splice-build clean. No outside 
ef to PZ/SB/ID. Lemma numbers shift (Lean cites none). LEAN_MEMO = hand-off memo.
     Reported to the manager with option B-core only (−13) vs full (−32; recommended). Gate B (Fable CT) running.
   - Cor 3 Lean verifier PASSED (job 3169736, tree 41ab0e02f). The tag comes after the Cor 2G merge (~20:00–20:30). B-r2 ordered:
     a NEW branch `theory/p1b-cor3-B-r2` (B rebased on main 70c94d05; no force-push). Fixes: (a) never say A5 is unused (Lean's
     design_step/ldes_window uses window A5; A7′(b) still unused); (b) a K_R/n_R correspondence TABLE in LEAN_MEMO (paper
     unchanged); (c) Lean's R is an upper bound of the paper's R_n ("bounded by", never "equal"). Opus CP worker running;
     then a non-author Fable CT re-gate with (a)–(c) explicit, plus lockcheck and build.
     RESULT: B-r2 drafted @ 56a8776a6; re-gate PASS, no required fixes (`review/GATE_B_R2.md`). K_R ruling: the paper's K_R = Lean's KR
     (the same expression); only n_ε → n_R → the start index differ (paper ≤ Lean), all law-free. Build 175 pp 0/0/0/0; lockcheck PASS.
     HELD for `lean-cor3-original`.
5. Delivery: —

## Hard clocks
- Codex/Astra unavailable since 2026-12-09 evening (limit until 12-16). Gates = non-author Fable.
