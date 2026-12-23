# Pod 1 (Corollary 2G), Phase 1B reduction: STATE

Charter: `../BRIEF.md`. Branch `theory/p1b-cor2g` (from main aedc6e2a). HQ merges.
Manager: Opus 5.5 (CP, high), this pod's manager thread. Reports to the Theory manager thread
`mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (env 1fde6176-...).

## Invariant
Statement + assumptions of Cor 2G identical word for word (every printed constant; Lean statement lock
`Lean/SmcBvs/Cor2G/Statement.lean` at tag `lean-cor2g-original`). Proof-internal reduction allowed. No `Lean/` edits.
Edit only `Manuscript/jrssb_draft/appendix/A4_cor2g_part{1,2}.tex` (shared items only with the Theory manager's OK)
and `Theory_work/Dept/p1b/cor2g/`.

## Staff rules
Lead theorist: ONE Fable 5.2 CP high (fallback Claude Third Fable; tell the manager). Workers/reviewers: Astra 6.2
(codex, high) in waves. Astra ends ~06:34 CT 2026-12-10; commit+push all Astra work 06:10–06:25 CT. No Sol, no CW
Fables, nothing above high. Gating review by a non-author.

## Commit rule (manager)
NEVER `git commit -a` in this shared checkout: commit pod notes with `git commit -- Theory_work/Dept/p1b/cor2g`;
tex/bib only at commit 1 / commit 2, LF line endings (writers' files come back CRLF: normalise before committing).

## Phase
**DELIVERED (paper side) — `DELIVERY.md`.** Commits: 1 = b38933d3+dec0a492, 2 = d4a8c039, 3 = 133f4bb1+877ee3ee. Lean side with the Lean P1B-COR2G pod.

1. Reduction plan: `PLAN.md` APPROVED by the Theory manager. Package R1+R2+R3+P1–P6, about −4.7 pp (22.3 → ~17.6); fallback zero-Lean subset −2.0 pp; options O1–O6 not done.

## Agents
| Id | Agent | Task | Output | Status |
|---|---|---|---|---|
| F-LEAD | Fable 5.2 CP high | reduction analysis | `PLAN.md` | DONE (task ...32c78ae9; thread kept for writing) |
| A-S1 | Astra 6.2 high | independent Part I route scout | `SCOUT_PART1.md` | DONE (task ...61573680) |
| A-S2 | Astra 6.2 high | independent Part II route scout | `SCOUT_PART2.md` | DONE (task ...8678daa8) |
| A-PC | Astra 6.2 high | independent pre-check of R1–R3 | `PRECHECK_R1R2R3.md` | DONE: R1 SOUND-WITH-FIXES, R2 SOUND, R3 SOUND-WITH-FIXES; forwarded to F-LEAD (task ...4bf6ffbe) |
| A-BC | Astra 6.2 high | Bobkov–Chistyakov source verification (P3) | `CITE_BC2014.md` | DONE: USABLE (task ...e75941f1) |
| A-W1 | Astra 6.2 high | WRITE Part I zero-Lean P1, P2, P6 (owns part1.tex until commit A) | `W_PART1_ZEROLEAN.md` | DONE −25 lines (task ...d0513205) |
| A-W2 | Astra 6.2 high | WRITE Part II zero-Lean P4, P5, P6, then P3 (owns part2.tex) | `W_PART2_ZEROLEAN.md` | DONE −87 lines incl. P3 (task ...7ef48caf) |
| F-LEAD r2 | Fable 5.2 CP high | R1–R3 into part1.tex (owns it now) + `LEAN_SKETCH_PART1.md` | `R_draft.tex` | running |
| A-R1 | Astra 6.2 high | non-author review commit 1 Part I (correctness, clarity) | `REVIEW_C1_PART1.md` | PASS-WITH-FIXES, 4 non-blocking → F-LEAD folds into commit 2; A-W1 makes fallback `C1_PART1_FIXES.patch` vs b38933d3 (task ...e7751227) |
| A-R2 | Astra 6.2 high | non-author review commit 1 Part II | `REVIEW_C1_PART2.md` | PASS, 0 blocking, 3 clarity fixes → sent to A-W2 (task ...b78cefce) |
| A-LC2 | Astra 6.2 high | non-author correctness line check of R_draft.tex @0ef12105 (gates hand-off) | `REVIEW_C2_LINECHECK.md` | PASS-WITH-FIXES, 0 blocking, 5 non-blocking → F-LEAD (task ...0d638807) |
| A-LS | Astra 6.2 high | check LEAN_SKETCH_PART1.md vs frozen Lean | `REVIEW_LEAN_SKETCH.md` | REVISE: 6 blocking + 4 non-blocking → F-LEAD revises sketch before hand-off (task ...8339b834) |
| A-RC2 | Astra 6.2 high | non-author review of COMMIT 2 integrated file (gate for hand-off) | `REVIEW_C2_FINAL.md` | PASS-WITH-FIXES, 0 blocking (2 wording fixes, 3 optional cuts ~9 lines) → with tightening pass (task ...dc0f8025) |
| A-LS3 | Astra 6.2 high | re-check Lean sketch v3 | `REVIEW_LEAN_SKETCH_V3.md` | NOT READY: B1–B4 blocking (4 earlier partly) → F-LEAD v4; Track T released (task ...6d30d818) |
| A-CMP | Astra 6.2 high | §A.5 compression scout @d4a8c039 | `SCOUT_COMPRESS.md` | report written (90–129 lines ranked, ~1.3–1.8 pp) then run FAILED on Codex usage limit (task ...b9d0d83b) |
| O-TIGHT | Opus 5.5 CT high | WRITE commit 3 tightening pass (REVIEW_C2_FINAL fixes + SCOUT_COMPRESS + §2.3–2.4); owns both tex files | `W_TIGHTEN.md` | DONE −26 lines (task ...1f82c24e) |
| A-LS4 | Astra 6.2 high | re-check Lean sketch v4 @4b16f4f7 (FREEZE gate) | `REVIEW_LEAN_SKETCH_V4.md` | NOT READY: 3 blocking (reachability, Lem22 2nd N2′ export, mkRow_E0 hypotheses) → F-LEAD v5 |
| A-LS5 | Astra 6.2 high | re-check Lean sketch v5 @17d0720a (FINAL freeze gate) | `REVIEW_LEAN_SKETCH_V5.md` | READY-WITH-NOTES → freeze sent |
| A-RC3 | Astra 6.2 high | non-author review of COMMIT 3 | `REVIEW_C3.md` | PASS-WITH-FIXES (2 non-blocking) → O-TIGHT |
| A-LMAP | Astra 6.2 high | paper→Lean map, Lean-line estimates | `LEAN_MAP.md` | DONE (task ...bdfd93b1) |

## Log
- 2026-12-09: branch created and pushed; inputs surveyed.
- 2026-12-09 13:26 CT: wave 1 launched (F-LEAD, A-LMAP).
- 13:3x CT: manager relays owner FULL-THROTTLE ASTRA (waves; hold cleanly on any Codex limit before ~16:25 CT and report). Added A-S1, A-S2 (independent scouts feeding PLAN.md).
- Plan sent to the Theory manager (b39ff48b). Pre-checks A-PC, A-BC launched while waiting (no tex edits).
- Plan APPROVED. Conditions: commit A = zero-Lean (P1–P6), commit B = R1–R3 (held if Lean Dept can't take Part I now);
  P3 only if B–C verifies (it did: CITE_BC2014.md) else keep Teschl; empty diff of statement/assumptions/constants/remarks
  checked by script (`lock_check.sh`, PASS at base); detailed step map + Lean sketch before hand-off. O1, O2 → HQ; O3 → Thm 2
  pod; O4, O5 DECLINED.
- Asked the Theory manager for OK to add one refs.bib entry (BobkovChistyakov2014). Pending.
- HQ rulings (via the Theory manager): 2-commit split confirmed; B–C swap only if the exact statement, numbering and
  constants are verified in the paper itself (CITE_BC2014.md quotes Cor 2 / eq. (4), p. 100 verbatim → condition met;
  the refs.bib addition is read as covered by this ruling and is flagged at delivery); O1, O2 DECLINED (Phase 2);
  O3 → Pod 2; O4, O5 declined.
- Lean Dept CONFIRMS capacity for the full package (P1–P6 + R1–R3); lean/p1b-cor2g Neon pod launches on hand-off. Hand-off (Lean-delta note: REMOVED/MERGED/RESTATED per Part I lemma with module area) goes as soon as commit 2 passes Astra review. Forwarded to F-LEAD.
- Incident: commit 8266157e (`-a`) swept the Part II writer's in-progress part2.tex (CRLF) into the branch; 4af78b45
  re-committed it by mistake; the following commit backs it out (HEAD part2.tex = base again; draft kept in the
  working tree). Net zero; the branch may be rebuilt into clean notes + commit 1 + commit 2 before HQ merges.
- Theory manager OK: one refs.bib entry BobkovChistyakov2014 (addition only; added, uncommitted until commit 1).
  Keep Teschl2014's entry; say in the delivery note if Teschl becomes uncited. Run lock_check.sh on both commits.
- COMMIT 1 = b38933d3 (zero-Lean P1–P6; part1 −25, part2 −87 lines; refs.bib +1 entry). Clean build 189 pp (base 190);
  0 errors/undefined/multiply-defined; destination warnings equation.A.29/49/53 pre-exist at base. lock_check PASS
  (6 removed labels, none referenced). Teschl2014 now uncited in the paper (only an archived source) — for the
  delivery note. Scripts: build_check.sh, lock_check.sh. Reviews A-R1, A-R2 launched; F-LEAD integrating R1–R3.
- Commit-1 fix dec0a492 (Part II review edits). F-LEAD delivered R_draft.tex + LEAN_SKETCH_PART1.md (0ef12105): R1–R3
  save ~120 lines (~2.1 pp, below plan's 135–190); n_II 17 → 5 conditions; P(E_t^c) ≤ 7e^{-t}; all printed/density
  constants kept; K_ε value changes (no c_w). Integration into part1.tex queued to F-LEAD. Line check + Lean-sketch check
  launched on the committed draft in parallel.
- F-LEAD integrated R1–R3 into part1.tex (working tree): 188 pp, §A.5 19.96 pp (base 22.33) → package −2.4 pp, not −4.7
  (superset lemma + Lemma 2.2 grew §2.3–2.4 by ~50 lines). Commit-1 review fixes folded in. Line-check fixes being
  applied (queued). Theory manager told the corrected estimate. Next: commit 2 → hand-off; then prose tightening of
  §2.3–2.4 and an Astra compression scout.
- COMMIT 2 = d4a8c039 (R1–R3 + 4 C1-Part-I fixes + 5 line-check fixes). part1 727 lines; 188 pp; §A.5 19.96 pp; build clean,
  lock_check PASS (10 internal labels removed). Lean sketch v3 = b835c6a6 (answers REVIEW_LEAN_SKETCH; budget now ~1,700–2,400
  new + 1,200–1,600 relocated). Gates for hand-off: A-RC2 + A-LS3. A-CMP scouting further compression.
- 14:3x CT: EARLY HAND-OFF sent to the Theory manager (HANDOFF.md @a036c905): commit 2 review passed; Track T released;
  interface freeze after Lean sketch v4 (B1–B4, N1–N3) + non-author re-check. Then the paper tightening commit.
- 14:21 CT: CODEX USAGE LIMIT hit (A-CMP failed: "try again at Dec 10 6:34 AM"). HOLD all Astra work; no retry; Theory
  manager told at once. Owner's Codex reset expected ~16:25 CT. SCOUT_COMPRESS.md was complete enough to use (committed).
- Theory manager: hold Astra until reset confirmed; gating reviews may use a non-author Fable (CP or CT) if waiting would block. Reported: only A-CMP failed (output complete). Plan: v4 re-check → non-author CT Fable if before reset.
- Theory manager ruling: (a) v4 re-check → non-author CT Fable (fallback non-author CP Fable) as soon as v4 is ready; (b) tightening review waits for ~16:25 Codex reset; if no reset by 18:00 CT → non-author CT Fable. Scout items folded into the tightening pass.
- HQ: full speed; non-author Fable (CT or CP) for ALL gating reviews until Codex reset confirmed. Tightening pass reassigned from F-LEAD (steered: v4 only) to O-TIGHT (Opus CT) to run in parallel.
- Lean P1B-COR2G pod RUNNING (lean/p1b-cor2g; thread …194c9977-622b-4838-9b98-f032c8796d24): Track T + low-level B only; rest waits for the v4 interface freeze (re-checked v4 → Theory manager relays). Lean pod may send paper questions directly (cc Theory manager + Lean Dept): answer promptly.
- CODEX BACK (owner reset 14:26 CT). Astra resumes for workers + gating reviews (non-author Fable still valid). 06:10–06:25 CT flush stands.
- Lean sketch v4 = 4b16f4f7 (F-LEAD; B1–B4, N1–N3 resolved on paper; RowSetting parameterisation to confirm at Track B's first compile). Freeze-gate re-check A-LS4 (Astra) launched.
- Lean sketch v5 = 17d0720a (F-LEAD; v4 blockers 1–3 + release order). A-LS5 freeze-gate re-check launched.
- v5 freeze gate PASSED (READY-WITH-NOTES). Interface freeze sent to the Theory manager for relay to the Lean pod.
- COMMIT 3 = 133f4bb1 (paper-only tightening, Opus CT): −26 lines; 187 pp; §A.5 ≈19.1 pp; lock PASS; stmt_check.py vs
  d4a8c039: no statement/labelled display changed except intermediate lines of (A4.1) moved to prose (final bound,
  label, tag kept). Big scout cuts skipped because they would change statements the Lean note / Part II Lean cite.
  Review A-RC3 launched. Interface freeze (v5) sent to the Theory manager for relay.
- Commit-3 review fixes = 877ee3ee. STEP_MAP.md (Sonnet CT). DELIVERY.md written and sent. Final: 187 pp, §A.5 ≈19.1 pp (−3.2), 1,133 lines.
- RESUMED (Theory manager): rebase onto origin/main 70c94d056 as NEW branch theory/p1b-cor2g-r2 (no force-push; anchor
  theory/p1b-cor2g @7e1dbf97 untouched). Paper commits c8eb639f8, 5aceba002, 3a5fefe6f, facee96c7, 393c1c6bd (cherry-picked,
  pod-note files dropped from them) + pod record 54d9797c5. Only conflict: refs.bib end-of-file append (kept main's
  Oliveira2016 and our BobkovChistyakov2014). Proof files byte-identical to 7e1dbf97.
- Re-gate: lock_check vs 70c94d056 PASS; stmt_check vs 7e1dbf97 identical; clean build 172 pp (main alone 175), 0/0/0/0;
  "Label(s) may have changed" and duplicate-destination warnings also on main alone. Gate A (CT Fable, non-author):
  PASS (GATE_R2_A.md). Gate B Lean correspondence vs origin/lean/p1b-cor2g 43efa33c6 (tag lean-cor2g-short absent):
  CORRESPONDS-WITH-NOTES, 0 blocking (GATE_R2_B.md).
- HQ ruling SC(c): (a) ACCEPT (paper keeps the Gaussian-shift route; Lean Route B; optional Lean re-proof → Lean Phase 2);
  N2, N3 onset-only differences ACCEPTED; recorded in STEP_MAP.md. N6 stale pointers fixed (STEP_MAP, HANDOFF, Lean note;
  Sonnet CT). SC_c_ROUTE diff cancelled (not needed). HQ merges r2 after the Lean Cor 2G merge (lean-cor2g-short on
  89e152702 after job 3169980).
