# Pod 2 (Thm 1 + Cor 2(i), Thm 2 + Cor 1, shared core), Phase 1B reduction: STATE

Charter `../BRIEF.md`; agent context `CONTEXT.md`. Branch `theory/p1b-thm12-core` from main a504edfa. HQ merges.
Manager: Opus 5.5 (CP, high). Reports to the Theory manager thread
`mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (env 1fde6176-...), mode queue.

## Commit rule (manager)
Never `git commit -a`; commit pod notes with `git commit -- Theory_work/Dept/p1b/thm12`; tex only at the zero-Lean
commit and the route commit; LF endings. Astra work committed and pushed 06:10–06:25 CT 2026-12-10 at the latest.

## Phase
1. Reduction plan: `PLAN.md` (F-LEAD) APPROVED (Z1,Z3–Z6 commit 1; R0–R3 commit 2). Rulings: R1 written with a clean swap to the fallback (Lean capacity asked via HQ); C_⋆ value change → HQ (not assumed; answer absorption in draft/CSTAR.md); O-1 only if source-verified and c_2 unchanged; O-3 → HQ (location reported); O-2, O-4, O-5 DECLINED; Pod 1 coordination (a)–(c) approved; commit 2 rebases on Pod 1 after HQ merges it.
2. COMMIT 1 = f84be884, COMMIT 1b = 7c63018d — MERGED TO MAIN 611a1545 (HQ build 188 pp 0/0/0). Branch merged main (cb5ed070); lock_check BASE now 611a1545. (lem:B-des (a)–(g) dissolved + review fixes; 188 pp; lock PASS); 1b PASSED review (A-RV4) → commits 1+1b ready to merge (sent to the Theory manager). Commit 2 drafting in `draft/` (F-LEAD: R0, R1; F-R2: R2). Package Z1,Z3–Z6 (zero-Lean, −4.2 to −5.6 pp) + R0,R1,R2,R3 (route, −5.5 to −7.1 pp); 37.3 → ~26 pp.

## Agents
| Id | Agent | Task | Output | Status |
|---|---|---|---|---|
| F-LEAD | Fable 5.2 CP high | primary reduction analysis | `PLAN.md` | commit-1 part DONE; R0 draft (tightened by A-T0); R1 DONE: `draft/R1_core.tex` (A1 561→388 lines), `CSTAR.md` (old C_⋆ absorbs R1; paper uses clean value (II), HQ-approved), `R1_NOTES.md` (Lean sketch: 11 new lemmas, no LX.* deleted/moved/re-signed) |
| A-MAP | Astra 6.2 high | refreshed §A.1 usage map + paper→Lean map | `USAGE_MAP_NOW.md`, `LEAN_MAP.md` | DONE: §A.1 16.7 pp, §A.2 10.0, §A.3 10.6; Lean T1-only 5,981, T2-only 6,080, shared 10,047 (task ...fe3a7dad) |
| A-S1 | Astra 6.2 high | independent Thm 1 route scout | `SCOUT_T1.md` | DONE: −265–370 lines best case; no gap (task ...ef5b92c2) |
| A-PC | Astra 6.2 high | independent pre-check of R0–R2, Z1(vi), Z3 | `PRECHECK.md` | FAILED at start: Codex usage limit until 12-10 06:34 (task ...7428350e); HELD |
| F-PC | Fable 5.2 CT high (non-author) | pre-check of R0–R2, Z1(vi), Z3 (replaces A-PC) | `PRECHECK.md` | DONE: none UNSOUND; R0/R1/R2/Z1(vi) SOUND-WITH-FIXES (forwarded); Z3 SOUND; pre-existing gap m♯_n vs Lean msharp → Z2 in commit 1 (task ...0011b2ae) |
| F-W1 | Fable 5.2 CT high | WRITE Z3+Z4 — owns A1_thm1.tex | `W_ZEROLEAN_T1.md` | DONE: A1 628→561 (−67); labels prop:B-contract, eq:B-contract, T1s:rem-sm, T1s:sec-contract, T1s:density removed; +A1:eq:noise; lock PASS, build 188 pp (task ...7b2bca4d) |
| S-W2 | Sonnet 5.5 CT high | WRITE Z6 housekeeping — owns A0_prelim, A0a, A0b, A0c, A0i, A0t | `W_ZEROLEAN_A1HOUSE.md` | DONE: Z6 in A0a/A0b/A0i/A0t, −18 lines + table rows; lock PASS, build 0/0/0 (task ...13941deb) |
| F-R2 | Fable 5.2 CT high | DRAFT R2 (Thm 2 Part C on the frame) | `draft/R2_partC.tex`, `draft/R2_NOTES.md` | R2 v2 (review fixes, A2:weights(d) snippet; Part C 267→174); COMMIT 2a integrated = f76f57b3 (A2 506→394; 186 pp) |
| A-OL | Astra 6.2 high | O-1: verify Oliveira Thm 3.1 in the primary source | `CITE_OLIVEIRA.md` | USABLE (journal Thm 4.1 p.1183, K=9; c_2=10^{-5} kept); APPLIED: A2:isometry proof 37→14 lines, measurability kept, refs.bib +Oliveira2016; lock PASS; build 188 pp 0/0/0 (task ...c927edab) |
| A-FB | Astra 6.2 high | draft the R1 fallback (ordinary projections, same interface) | `draft/R1_fallback.tex`, `draft/R1_FALLBACK_NOTES.md` | DONE: −34 lines, interface unchanged; reserve if Lean refuses R1 (task ...d7c31eaa) |
| A-RV1 | Astra 6.2 high | gating review commit 1, Thm 1 side + §A.1 | `REVIEW_C1_PART1.md` | PASS-WITH-FIXES (2 fixes, 2 nits; Thm 1 sound, Oliveira 0.309<1/2) (task ...0b1f96e8) |
| A-RV2 | Astra 6.2 high | gating review commit 1, design + Thm 2 side | `REVIEW_C1_PART2.md` | PASS-WITH-FIXES (2 fixes, 1 nit; matches Lean) (task ...a0dfdc3c) |
| A-T0 | Astra 6.2 high | tighten R0 (3 pp → ~1.2) keeping labels | `draft/R0_frame_tight.tex` | DONE: 169→78 lines, 2.66→1.30 pp, labels kept (task ...4a24387f) |
| A-W1B | Astra 6.2 high | commit 1b: dissolve lem:B-des (a)–(g) (item-level lock) — owns A0e (+ A2 l.87 sentence) | `W_C1B_DES.md` | DONE: (a)–(g) dissolved, −46 lines; lock 2c PASS; build 188 pp 0/0/0 (task ...e8198e38) |
| S-FX1 | Sonnet 5.5 CT high | apply commit-1 review fixes (A1, A2, A0a, A0t) | Applied sections in REVIEW_C1_PART{1,2}.md | DONE: 7 findings applied; lem:B-des(P) for n_B (task ...96224ba8) |
| A-LD | Astra 6.2 high | Lean-delta inventory: bypassed-but-used vs genuinely unused (main + all lean/* + Pod 1) | `LEAN_DELTA_INV.md` | v2 DONE: A keep 60 decls / 556 lines (incl. 5 Lean-Dept keeps, TS.chi_trunc, LX.slabG_mul_likG_eq); B deletable 275 / 5,833; C 24 locks; 24-wave deletion order (task ...eb446b0c) |
| A-RV3 | Astra 6.2 high | gating review R0 (tight) + R2 drafts | `REVIEW_R0R2.md` | DONE: both PASS-WITH-FIXES (6 fixes, 1 nit); constants verbatim; 10 removed labels unreferenced (task ...48f57e2a) |
| A-RV4 | Astra 6.2 high | gating review commit 1b | `REVIEW_C1B.md` | PASS (one optional nit, not taken) (task ...ba48d91c) |
| A-RV5 | Astra 6.2 high | gating review R1 | `REVIEW_R1.md` | PASS-WITH-FIXES (fix ranges; keep defs used by lem:B-des); routed to F-LEAD (task ...85a7314e) |
| A-S2 | Astra 6.2 high | independent Thm 2 route scout (incl. O3) | `SCOUT_T2.md` | DONE: −190–255 lines, Lean −750–1450 est.; O3 transfers (task ...bbfe56a6) |

## Log
- 2026-12-09 13:58 CT: branch created and pushed (a504edfa).
- 14:1x CT: wave 1 launched (F-LEAD, A-MAP, A-S1, A-S2). `lock_check.py` (scope + 26 protected labels' statement
  text + dangling labels) PASS at base; `build_check.sh` base: 0 errors, 0 undefined, 0 multiply defined, 190 pp.
- Plan sent to the Theory manager (5e3d07e2): asks OK for Z1,Z3–Z6 + R0–R3, Lean capacity for R1, ruling on C_⋆ value (forms of c_H, C_1 verbatim), O-1, O-3. A-PC pre-check launched while waiting; no .tex edits before the OK.
- 14:23 CT: Codex limit hit (A-PC failed at start, reset 12-10 06:34). HOLD; blocker reported to the Theory manager with a proposal: non-author Claude Third Fable for gating reviews, Sonnet for chores, pending its go.
- Theory manager: Codex out until reset (~16:25 CT expected); hold Astra, no retries; gating reviews by a non-author Fable or after the reset; CT Opus/Sonnet for chores. Told it only A-PC failed. F-PC (CT Fable) launched for the pre-check.
- HQ via Theory manager: FULL SPEED, gating reviews by non-author Fable until Codex is back. Commit 1 (zero-Lean, in the plan) started at ~14:35 CT with 3 writers on disjoint files; R0–R3 wait for the plan OK; O-3 deletions held for a ruling.
- HQ rulings: full plan, 2-commit split; C_⋆ value change APPROVED under invariants (a) C_⋆≥1, M_0⋆≥16, printed forms C_1=33/C_⋆², c_H=1/(4C_⋆²), C_1/c_H=132, B_assumptions untouched; (b) C_1 depends only on (s,A,c_ψ,κ̄), not L; (c) no numeric value printed; (d) Lean statements byte-identical — added to lock_check.py (check 5) and to be stated in the hand-off. O-3: rule = signed note 5 → KEPT; facts list proof-only → may go (Laurent–Massart sentence kept). O-1 only if source-verified, no printed constant change.
- 14:26 CT: Codex reset applied by the owner; Astra back (full throttle, waves). Launched A-OL, A-FB.
- S-W2 follow-ups for commit 2 (R1/R3): A0b rows `(E;B),(C;B'),(ND)` and `m_n(t)` cite def:B-fd / eq:B-mnt — delete with them; A0b row `e,P_e,E_e` cites T1s:sec-core — repoint if that label goes; stale comment at A0t ~180 names lem:B-aux-mix.
- F-PC pre-check: fixes forwarded — commit 1: lem:B-des(vi) floor form only (Lean exports only that), Z2 unconditional (closes a pre-existing paper>Lean gap in A2:FD's class); commit 2: F1 s_0≤min(q,K) and D=∅, R1 cover order and explicit M_X≥16/n_X, R2 h→h̄ (C_E gets e^{3h̄}), quadratic form of (vi) added in commit 2 (new Lean).
- Theory manager OK: one refs.bib entry Oliveira 2016 (journal Thm 4.1); whoever lands second (Pod 1 / Pod 2) rebases.
- Manager applied R-L1 (A0b q_n row) and repointed the A0b m_n(t) row ("size cutoff of the fixed-design lemma").
- COMMIT 1 f84be884 reported to the Theory manager (≈−2 pp vs −4.2–5.6 planned; reasons given) with an option: item-level lock on lem:B-des to dissolve (a)–(g) (−0.45 pp).
- Theory manager: item-level lock on lem:B-des APPROVED (grep: no external consumer cites (a)–(g); only our A2 l.87 (g) → repointed) → commit 1b (A-W1B). C_E rule (dependence list as printed, no numeric C_E, Lean byte-identical) = lock check 6 + hand-off. Z2 to be listed in the delivery as a correctness fix. Before committing R0: report R0+R2 margin vs Z-only.
- HQ APPROVES C_E·e^{3h̄} (existence constant, no number printed, B2:37) under: h̄ depends only on (s,A,L,c_ψ,κ̄,φ,C_β) [R2 draft: h̄=3(2κ̄+1)(1+8/c_ψ) ✓]; Lean thm_th_select byte-identical (lock check 1). Both go in the hand-off; reviewer of commit 2 to confirm h̄'s dependence.
- Lean Dept confirmed capacity: FULL R1 + R2 GO, fallback NOT used. Lean order: R2 first (hand off its Lean note as soon as R2 passes review), then R1. HARD: R1 bypasses Dist/LemmaX without deleting/moving/re-signing any shared LX.* used by Cor 2G, Cor 2, Thm 3 or open lean/* branches; Lean-delta note lists bypassed-but-used SEPARATELY from unused (A-LD). Commit 1 (+1b) stays separate and merges first; send 1b SHA after reviews.
- R0 margin reported: R0+R2 alone ≈ −1.1 pp net; with R1 ≈ −4.4 to −4.9 pp beyond commit 1.
- Theory manager: no objection, R0 commits with R2.
- C_⋆ choice: paper uses the clean value (II) C_X := (√H+√32)², HQ-approved; CSTAR.md shows the old value would also absorb R1 (Lean pod may keep its old witness C, M0 and change only n0 — existential statement). R1 landing conditions: lem:B-aux-ridge only after Pod 1 lands (else redirect); keep eq:B-mnt display until R2/R3 remove its uses; A0b rows for (C),(ND),m_n(t) go, def:B-fd cites → A0r:sec.
- R0R2 review fixes routed: R0 side → A-T0; R2 side → F-R2 (drafts only). Commit 2a = R0 (tight) + R2 integrated into .tex after commit 1b's review settles.
- Theory manager: commit 1+1b (7c63018d) sent to HQ for merge. Ruling: DROP A2:weights(d) in commit 2 (cited only by the superseded signed THM2.md Part C; label and (a)–(c) verbatim) — lock_check check 2d allows exactly that (tamper-tested); step map entry required.
- HQ: commits 2a/2b stay on this branch until lean/p1b-thm12 passes check.sh FINAL + fresh Fable verification; then HQ merges paper + Lean together. Lean note must keep shared Prior/Lemmas.lean declarations used elsewhere (A-LD told). Send R2's Lean note as soon as 2a is reviewed.
- R1 fixes applied in drafts (00f4e868); BLOCK A keeps def:B-fd/eq:B-mnt until R3; lem:B-aux-ridge kept (lines 58–78) until Pod 1 lands (Pod 1 tip 7e1dbf97 cites none of ridge/prior/tail).
- Commit 2a integration started (F-R2).
- A-LD: NO Lean declaration becomes deletable (B = 0): every bypassed old-route declaration has a caller on main, a lean/* branch, Pod 1 or Pod 3. Hence R1/R2 Lean = new sibling lemmas, old ones kept: total Lean lines GROW; the gain is in Thm 1/Thm 2's own proof closure. Reported to the Theory manager.
- HQ: PROCEED full R0+R1+R2+R3. COMMIT 2a = f76f57b3 (R0 frame A0r_frame.tex §A.1.6 + R2; A2:weights(d) removed; 186 pp; lock PASS NOTE 2d). Gating review of the integrated 2a by A-RV3. Commit 2b (R1) integration by F-LEAD (keeps lem:B-aux-ridge until Pod 1 lands).
- COMMIT 2b (R1) committed (A1 560→429 lines; 184 pp; lock PASS); gating review of integrated 2b by A-RV5. Lean Dept add-on: keep wzs_eq, lem_IGint_lintegral, phi_nonneg, likG_nonneg (restored on lean/fix-main-cor2g), dH_affine (A-LD told); Thm 3's LX.slabG_mul_likG_eq protected.
- 2a review PASS-WITH-FIXES → commit 2a-fix 1e56f9ba. R2 LEAN HAND-OFF sent to the Theory manager (memo W_C2A.md §2, §3, §5, §6). Pod 3's 7 read-only items + sec:B-posttools notation added to lock_check (check 2e). Open for 2b fix round: overfull displays in A1 (l.89, 95, 207), A0_preliminaries overview sentence should name Thm 1 too.
- 2b review PASS-WITH-FIXES (3 overfull displays, p.66 clip) → F-LEAD fixing (+ A0_prelim overview sentence). LEAN_DELTA_INV v2 sent to the Theory manager.
- 2b-fix 28311bf8 (185 pp). Lean P1B-THM12 pod running from main 6207473a (R2 first). R1 LEAN HAND-OFF sent (W_C2B.md §3–§6). Commit 2c (R3 part 1, without ridge/crosswalks: Pod 1 not on main) started by F-LEAD; lem:B-des (iv) kept verbatim, (v) → (DG) only (approved); lock exception for (v) to be added by the manager.
- COMMIT 2c (R3 part 1) = 6c6527f5 (184 pp; lock PASS with NOTE 2f exception for lem:B-des(v), tamper-tested); non-author review A-RV6 launched. R3 part 2 (lem:B-aux-ridge, crosswalks prior/tail) waits for Pod 1 on main.
- 2c review PASS (A-RV6). HANDOFF.md (index memo) written. Paper 190 → 184 pp; §A.1–§A.3 37 → 30 pp. Pending: Lean pod (R2 then R1), R3 part 2 after Pod 1 lands, final delivery after Lean FINAL + Fable verification.
- RESUMED (Lean P1B-THM12 cold FINAL PASS, job 3169840 @ 0452d4495). Rebased 2a–2c onto main 70c94d05 as theory/p1b-thm12-core-r2 (no force-push). Gates: lock PASS vs 70c94d05, redirect check clean, build 172 pp 0/0/0/0; non-author Fable CT gate PASS-WITH-FIXES (applied, commit 2c-fix); Opus CT Lean-correspondence: 65 steps, 54 same / 7 Lean finer / 4 documented / 0 MISMATCH; six locked headers byte-identical. 2d after Pod 1.
- Bundle 88fe6d6b HQ-approved (merges with lean/p1b-thm12, last). lem:B-gram ALLOW (HQ) → lock 2g on both follow-up branches. 2c′ = 613a03a8 (gate PASS; U4/U9 SAME). 2d = ed76a13c on theory/p1b-thm12-2d (separate worktree p1b-thm12-2d; gate PASS; 168 pp). merge-tree 2c′+2d clean, combined build 168 pp 0/0/0/0. Order: bundle → 2c′ → 2d. SHAs sent.
