# Team C2G — STATE

Charter: `Theory_work/Dept/short/C2G_BRIEF.md` (owner rule §0). Branch `dept/theory-c2g-short`.
Orchestrator: Fable 5.2 (Claude Third), thread `short-c2g-lead-1208`. Manager thread:
`mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`.

## Standing rules
- Owner rule: SAME proof, same assumptions / statements / constants / rates; only shorter. Route changes = owner options at CP-A.
- HQ refinement (2026-12-08, from thread `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`): Priority 1 = same proof, as
  efficient as possible. Priority 2 = a new strategy under the same assumptions and statement, ONLY after the
  same-proof floor is known (CP-A estimate) and only if that floor is still long; scouting by one Fable plus
  helpers at sketch level; dossier per route (sketch, length vs floor, error risk, Lean impact, verification plan,
  confidence); owner decides; nothing executed without his go.
- No agent above HIGH. No NOTS, nothing heavy on Owls. Waves, no swarming (about 8 concurrent at most).
- Shared items (§A.1, Thm 1, Thm 2) are not ours: requests go through the manager.
- **OVERNIGHT MODE (2026-12-08 night; manager, relayed from HQ; owner offline).** Goal: proofs as short as possible,
  with working Lean code, same assumptions. Do not wait for the owner: CP-A and CP-B go to the manager the moment
  each is ready; HQ signs at night (Astra 6.2 and Fable 5.2 consulting). When HQ signs CP-B it merges at once and
  the Lean Dept starts the Cor 2G Lean code; the Lean handoff note must be inside CP-B. A Priority-2 route change
  is approved tonight only on a full dossier and only if both consultants agree; otherwise it waits for the
  morning. Standing rules hold. Blockers: report at once, do not idle; work around or escalate.

- **Fable fallback (owner rule via the manager, overnight; FABLES ONLY).** A Fable on Claude Third that hits its
  usage limit moves to Claude Work (`claudeAgent`, claude-fable-5-2, high), then to Claude Personal
  (`claude-personal`, claude-fable-5-2, high). Switch: wait until the thread is idle, `t3_thread_configure`, resume
  from its notes and branch; if it cannot be switched, launch a replacement on the next account with a handoff
  from its files and cancel the dead one. The orchestrator switches its own Fables; the manager switches the
  orchestrator. Non-Fable Claude agents that hit a limit: tell the manager. Log every switch here (thread id,
  from → to, time) and send the manager one line each.

## Cold-resume notes (for a replacement orchestrator)
1. Read `../C2G_BRIEF.md`, then this file, then `PATH_GRAPH.md` (graph, tiers, audit items O1-O15, TODO closures).
2. Wave-1 reports land in `w1/` (one file per task in the table below); integrate them into `CP_A.md` (contents:
   brief §6) and send CP-A to the manager by `t3_thread_send`, mode queue. No bulk writing before HQ signs CP-A.
3. Task ids of the wave-1 children are in the T3 task list of thread `short-c2g-lead-1208`; the W1-A Fable thread
   is `thread:delegated-task:command%3Amcp%3A5d21979b-85ef-453c-8b92-2a0154d79d92%3Adelegate-task%3Adee03967-f8ed-4118-a76d-d52d855a7b3f`.

## Switch log
(none)

## Phase
**CP-A SENT to the manager 2026-12-08 night (`CP_A.md`). Waiting for HQ's signature; no bulk writing before it.**
Allowed meanwhile: scaffolding (tex preamble for local compile, correspondence table skeleton, constants ledger).

## Log
- 12-08: orchestrator read the charter, the statement, `A4_cor2g_part1.tex` and `A4_cor2g_part2.tex` in full,
  and the frame of `b1/COR2G.md`. Wave 1 launched (see below).

## Wave 1 (analysis for CP-A; outputs in `w1/`)
| Id | Agent | Task | Output | Status |
|---|---|---|---|---|
| W1-A | Fable 5.2 (CT) | Part I line check: (D1)-(D11), good events, thresholds, constants, 193.9; TODO closures | `w1/A_linecheck_part1.md` | DONE |
| W1-B | Opus 5.5 (CT) | §0-§2 audit; duplicates vs Thm 1 and §A.1 | `w1/B_audit_s0_s2.md` | DONE |
| W1-C | Opus 5.5 (CT) | §3 audit; duplicates vs Thm 2/Thm 3 and `lem:B-floor` | `w1/C_audit_s3.md` | DONE |
| W1-D | Opus 5.5 (CT) | Part II audit; exact citations; ON/OFF-PATH and who cites the remark proofs | `w1/D_audit_part2.md` | DONE |
| W1-E | Sonnet 5.5 (CT) | Length ledger, label usage, TODO inventory, md-to-tex map | `w1/E_ledger.md` | DONE |
| W1-N1 | Neon | Independent audit of Part I: §2 vs §3 duplication, dead weight, notation | `w1/N1_part1_internal.md` | DONE |
| W1-N2 | Neon | Independent step check and minimal form of Part II (lines 1-427) | `w1/N2_part2_math.md` | DONE |

Orchestrator's own graph and audit notes: `PATH_GRAPH.md` (v0).

## Next
- Orchestrator: critical-path graph, own audit, integrate wave 1, CP-A draft.
- Wave 1b: 2 Neon as independent auditors; Astra advisory read of the CP-A draft.

## Shared items (manager's split, 12-08)
- T2 owns `lem:B-floor`, `lem:B-unif` (to be removed; redirect to `A2:design` in §A.3). T1 decides on everything
  joint (`def:B-fd`, `def:B-msharp`, `prop:B-cutoff`, A0c/A0d tools, A0i before l.815). T2 decides on its
  selection-branch items. Requests go through the manager.
- 12-08 check sent to the manager: Cor 2G cites `lem:B-floor`(iii),(vi) (P1 l.726, l.760) as attribution only;
  both computations are written out in Cor 2G; `A2:design`(iii),(vi) are the same statements. No step breaks.
  Optional request passed on: state identity (B.1) of `A2:design` for a general window q (saves about 12 lines
  in (F_λ)).
- 12-08 answer to the manager on T1's CP-A (`short/t1/CPA_PLAN.md` @ 3f8ce6df, R3 and §9): Cor 2G will NOT cite
  the fixed-design lemma `lem:B-aux-core` (Gaussian noise independent of a fixed design; Cor 2G's residual is
  neither). Only the shape of core Steps 5-6 matches §2.5-§2.6, with different numbers that define the signed
  c_H, M_0; an abstract shared lemma would save about 15 lines and risk the constants. So audit item O7 of
  `PATH_GRAPH.md` is DROPPED (also O8 by the same reasoning unless W1-C finds an identical deterministic statement).
  Generality Cor 2G needs to survive in §A.1 (sent): `lem:B-post` (a),(b),(d) [missing from T1's list];
  `lem:B-scale` with a general deterministic pair and letters (a)-(f); `lem:B-hell`(a) general target;
  `lem:B-score` (a),(b),(f),(g); `lem:B-des` with a general window q, events by name, items (i),(iii),(iv),(v)(DG),
  (P+), constants g_0, c_D, M_E, M_C; `lem:B-aux-det`(b),(c), `-prior`(a), `-tail`(a),(b),(c), `-ridge`(a),(b),
  `-chi`(a); Thm 1 explicit-constant form with the size clause in the same event, "Step 1", design events.
- Noted for CP-A: Thm 1 (v1.2) now carries the size clause, so Lemma SZ (remark proof, P2 500-536, with an
  unresolved import "L-SIZE-S") is a duplicate of it: (SZ) for the reference follows from Thm 1's size clause in
  about 3 lines, with a different constant C (no statement names C_sz). To be listed with a rule check.
- W1-E ledger in: 1692 tex lines, pp 147-177 (30.2 page-equivalents); Part I 951 lines / 17.0 pp; Part II files
  726 lines / 13.2 pp; 27 TODO markers (7 `\todo`, 5 `\Aimp`, 15 `\AfourImp`).
- Manager (12-08 night): the answer on T1's CP-A was relayed to T1 as binding constraints (`lem:B-post` added;
  generality of B-scale, B-hell(a), B-score, B-des and the aux letters preserved); R3 hold lifted.
- W1-N2 in (Part II l.1-427): every constant verified; one small gap in Prop Transfer (ii) (the failure set when
  K r_n >= 1; in-route fix: apply (K) to the union with the failure set); a stray symbol c in Lemma Meas.
  Floor: 427 -> about 283 self-contained, about 247 with four exact citations (Hoeffding 1963 Thm 2 and (4.16);
  DLMF 5.6.1; Sato 1999 Prop 2.5(xii); Plancherel). Citation numbers to be verified against the sources.
- W1-N1 in (Part I internal): one fractional-moment lemma can serve §2.4 and §3.3 with every named constant
  unchanged (8 intermediate sequences go; thresholds restated); (S2)-(S4) and part of (S1) of Lemma 3.1 are
  Lemma 2.2 at t = log n; dead weight about 60 lines (Lemma cor3.4 unused, (U3) variant, Remark SC (3)-(5),
  third item of (D7)). Floor for Part I: 961 -> about 736 (range 710-745).
- W1-D in (Part II file, 731 lines): about 415 ON-PATH, 224 REMARK-PATH, 47 OFF-PATH, 36 duplicating Appendix B.
  The counterexample's Law, Lemma Hyp and statement duplicate `prop:B-R2` (`B_assumptions.tex` 475-514): keep
  only the proof (-48). Lemma SZ duplicates Thm 1's size clause and rests on a lemma never ported (marker 515):
  4 lines from Thm 1 + Lemma Ref (-44; rule check at CP-A). The `	odo` at P2 708 is `lem:B-score`(d). Proof
  remark numbering (1-5) follows COR2G.md, not the paper's B2 remarks (1-6). No mathematical error found.
  Targets: ON-PATH 415 -> about 305; REMARK-PATH 224 -> about 142 (182 without the Lemma SZ dedup).
  Citations: Hoeffding 1963 exact; DLMF 5.6.1 exact as a weakening; Robbins NOT exact (integers only);
  Plancherel and R^2 inversion: different micro-argument / unverified number -> options only.
- W1-A in (second Fable, formal line check of Part I, all 961 lines recomputed): NO mathematical error; all
  numeric steps close; probabilities 9e^{-t} and 12/n confirmed; 193.8875 confirmed (with 626, 4716, 240.4 at
  ϰ = 1.24; 8-line script in its §6). 11 open markers in P1, all closable in-route (closures written in its
  §1.3). One gap of substance (G1): n_I, n_II depend on the sequence p_n through δ_n; fix: log(9 n^A) in δ_n,
  no named constant moves. Gaps G2-G9 are explicitness only (missing line for C_X at P1 592; two radius
  arithmetics; ϰ ≥ 1 silent; `lem:B-score`(h) cited as (g); forward reference to (3.1)). (D5)/(D10) merge is
  valid only with the floor on the SMALLER set in the upper half. (S2) clause 3 and (S3) clause 2 are NOT (E2');
  single good-event lemma: tier 1 (no change at all, 7-9 lines), tier 2 (drops two sequences, value of n_II
  changes, 6-8 lines).
- W1-B in (§0-§2 vs Thm 1 / §A.1): 629 -> about 484 in route; Lemma B(b),(c) follow from `lem:B-aux-subg`(iv),(i)
  (640 kept); (D1) = `A2:smoother`(b)-(d); §2.5-§2.6 share only the shape of core Steps 5-6 (not citable without
  moving C_X); four small category-(II) requests. W1-C in (§3 vs Thm 2): §3 re-runs Thm 2 Part C
  (`A2:goodprob`-`A2:assemble`) with the noise steps replaced; (U2) = `A2:ongood`(c) + `A2:sagainst`(b) as text;
  329 -> about 255 in route, about 210 if T2 states those lemmas on explicit hypotheses; n_II fully traced, three
  redundant conditions, none missing; no error.
- CP-A written (`CP_A.md`): floor about 20.7 pp for §A.5 (30.2 now); corollary proper about 17.8 pp (24.0 now).
  Decisions asked: D1 thresholds may be restated; D2 (SZ) from Thm 1's size clause; D3 placement of the remark
  unit. Requests to T1/T2 listed in its §8 (the large one: T2 Part C lemmas on explicit hypotheses, about -45).
- Scaffolding (no proof text): `tex/build.sh old|new` compiles the frozen A4 files or the units listed in
  `tex/units_new.txt` with the paper's preamble (one pdflatex pass, output in `tex/_out/`, git-ignored).
  Baseline check: the frozen proof builds standalone at 31 pages (ledger: 30.2 page-equivalents).
- All seven wave-1 tasks completed and integrated; children idle. LATER item added after CP-A was sent (for CP-B):
  stale pointers `A1_thm1.tex` 454 and `A3_thm3.tex` 894 say "Appendix A.5" for Corollary 3 material, but A.5 is
  now this proof (W1-E item 9). Also from W1-D: `A4:propBridge` uses Part I's internal bound 5n^{-4c_H M}
  (P1 628), so the rewrite of §2.8 must keep that bound displayed.
- 12-08 night, manager: T2 says YES to the (B.1) request. The short Thm 2 proof states, for a general integer
  window q ≥ 1: on E_1 ∩ E_2(q), u^T G_T u ≥ (n/4) λ_min(Γ_T) ‖u‖² for every T with 1 ≤ |T| ≤ q. Same content as
  `prop:B-conc`(e), so the final label and place come from T1's joint section (the manager relays it). In the
  rewrite, (F_λ) is written as: size check, A7'^ϰ(a), this item, principal submatrix (3 lines); the label is a
  placeholder `\ref{TBD:gramfloor}` until relayed. Fallback if the label never lands: the signed 2-line
  alternative form through E_2(q) (P1 737-738), which is the same computation.

## Staffing order (owner via HQ and the manager, 12-08 night)
1. Opus / Sonnet / Haiku on Claude Third: budget very ample; as many as needed, in waves, effort high max.
2. Neon = swarm CONTROLLER only (about one per team): tracks who does what, stops duplicated work, enforces the
   owner rules (same proof, same assumptions, correspondence table kept), checks each unit's output for
   completeness and consistency, flags drift. No maths, no review.
3. Independence = FABLE. Every gating check (CP-B correctness, correspondence table, sign-off support) is done by
   a Fable that did not write the text under review. Astra stays as reviewer. A Neon or Claude worker's review
   never counts as the independent check.

## Planned check matrix for CP-B (who writes, which Fable checks; updated as wave 2 runs)
| Unit | Writer | Independent Fable check | Other |
|---|---|---|---|
| §0, §1 (K0-K8) | Opus, directed and integrated by the orchestrator | Fable 3 (Claude Work; writes nothing) | Astra |
| §2 (K9-K16) | second Fable | Fable 3 | Astra |
| §3 (K17-K21) | Opus, with the second Fable's line-check file as guide | Fable 3 | Astra |
| Part II transfer, Steps 1-5 (K22-K30) | Opus | second Fable | Astra |
| (FG-0), (FG-H), (FJ) (K31-K32) | Opus | second Fable | Astra |
| Remark unit and counterexample proof (K33-K35) | Opus | second Fable | Astra |
| Correspondence table, constants ledger, redirect list | orchestrator | Fable 3 | Neon controller for completeness |
Fable 3 is the optional Claude Work Fable of the charter; it is launched at wave 3 (its thread id goes to the
manager). One Neon controller runs through waves 2-3. Sonnet: compile, ledger, labels, citation desk.

## OWNER DEADLINE (12-08 night): CP-B due 06:00 CST 12-09. Lean handoff note goes to the Lean Dept EARLY.

## CP-A SIGNED by HQ (12-08 night; both consultants; record in HQ_DECISIONS on main). Rulings:
- GO: same-proof plan; gap fixes; D3 (remark unit separate); citations: Hoeffding (1963) Theorem 2 + eq. (4.16)
  (equation number of Thm 2 uncertain, (2.3) vs (2.6): cite by theorem number; check in the paper); DLMF 5.6.1 in
  the paper, but the Lean handoff keeps the 7-line in-house proof of (A4.2).
- D1 GO (thresholds may be restated; keep the onset n_{c_w+s} and, for selection (b), n_β).
- D2 GO: (SZ) from Thm 1's size clause ONLY for the Gaussian reference G_n, with M = max{M_0^ref, M'/c_H^ref};
  KEEP the printed C_sz, only n_sz(M') grows; record that COR2G.md names C_sz and (SZ-P) while the paper does not.
- M1: conservative form only (share the common algebra; keep BOTH power choices; do not redefine q_n, do not
  remove λ_2). Tonight: M1 and tier 2 are NOT done (time and risk); reported as available later.
- Port the §6.1 closures from the existing proofs where they exist; a non-author Fable line-checks them at CP-B.
- REJECTED: request 4 to T2 (no citation of `A2:ongood/superset/sagainst/signal/assemble`; §3.4 stays in-house).
- (B.1) will NOT be displayed for a general window in §A.3: Cor 2G keeps its own copy for (F_λ).
- Redirects in the Cor 2G file from T2's deletions (old l.637/726/760) are ours: the new text drops those pointers.
- For the owner, not tonight: lemSZ and lemSZK might merge if the size clause transfers under (K).
- Kept for us: the M = 1 remark (A0e 86-88); Thm 1's size clause and constants.

## Wave 2 (writing; launched 22:40-22:55 CST; rules in `W2_RULES.md`; units in `tex/`, notes in `tex/notes/`)
| Unit | Writer | Thread (child) | Status |
|---|---|---|---|
| `c2g_s0` intro, §0 | Opus (new) | ...delegate-task%3A8d1266ce-ba86-4f1d-a9c0-4534bb6cefd1 | running |
| `c2g_s1` §1 | Opus (W1-B thread) | ...delegate-task%3A1e44bd28-ce39-4ca5-ba44-0d995eec7c18 | running |
| `c2g_s2` §2 (+D8, D9) | second Fable (W1-A thread) | ...delegate-task%3Adee03967-f8ed-4118-a76d-d52d855a7b3f | running |
| `c2g_s3` §3 | Opus (W1-C thread) | ...delegate-task%3Ae85739c8-0a05-4c48-a67a-bdfed1c0cd03 | running |
| `c2g_p2a` transfer, (FG), Steps 1-5 | Opus (W1-D thread) | ...delegate-task%3A6384e97e-bf0a-4ee2-8307-b0541fec6982 | running |
| `c2g_p2b` (FG-0), (FG-H), (FJ) | Opus (new) | ...delegate-task%3Ae2f5d24d-dca6-48f1-b487-09968dd492c4 | running |
| `c2g_rem` remark unit, counterexample proof | Opus (new) | ...delegate-task%3A55963bca-7aae-4d3e-bfcd-78103793f093 | running |
| `LEAN_HANDOFF.md` | Opus (new) | ...delegate-task%3A894a504f-6bd6-4660-a1d7-268106e26b89 | running |
| `CONTROL.md` swarm controller | Neon | ...delegate-task%3A8ca08a6a-abb9-4f05-a76f-2fca49d488af | running |
Check matrix update: the second Fable writes §2, so Fable 3 (Claude Work, launched at wave 3) checks all of
Part I and the correspondence table; the second Fable checks Part II and the remark unit.
| `CITATIONS.md`, `LEDGER_AFTER.md` | Sonnet (W1-E thread) | ...delegate-task%3A94f4181d-ec51-4e68-b644-97f458b19221 | running |
| `CHECK_F3_part1.md` independent check of Part I | THIRD FABLE, Claude Work (`claudeAgent`) | thread:delegated-task:command%3Amcp%3A92a73c8b-2515-4feb-876d-8f55c4d843a3%3Adelegate-task%3A885bfc95-3572-47ff-902c-3090aebae7a5 | running (launched 23:05 CST; thread id sent to the manager) |
- 23:00 CST: early Lean skeleton (v0) sent to the Lean Dept thread; status sent to the manager.
- Next for the orchestrator: on each unit's completion, read it, integrate, commit; when `LEAN_HANDOFF.md` lands,
  review and send to the Lean Dept (copy manager); when Part II units land, ask the second Fable (after it
  finishes §2) for the independent check of `c2g_p2a`, `c2g_p2b`, `c2g_rem` → `CHECK_F2_part2.md`; then Astra
  review of all units; then `COR2G_SHORT.md` (statement verbatim, correspondence table from the notes files,
  removed/merged list, redirect list, ledger, reviews and responses, Lean handoff) and CP-B to the manager.
- 22:50 CST (clock check: earlier "23:00/23:05" entries were about 20 minutes early). Draft units were only 14%
  shorter by characters (§2 longer than the old text). LENGTH BUDGETS sent to all seven writers (characters,
  comment lines excluded; `python tex/count.py`): s0 8,800 (0.75), s1 14,400 (0.80), s2 19,300 (0.88), s3 20,500
  (0.78), p2a 16,200 (0.72), p2b 7,800 (0.84), rem 14,500 (0.55). Sum 101,500 of 136,080 (−25%); corollary
  proper −21%. Rule given: cut prose, not steps; if the budget cannot be met cleanly, stop and report.
- Manager: the owner is asleep; questions go to HQ (via the manager, or thread mcp:4f1a2e12-... if urgent, copy
  the manager). Do not stop for the owner.
- 23:05 CST. Answers sent to the manager: D0 (nothing in Cor 2G depends on the numerical witness of Thm 1's
  constants; Part II and the remark unit use them as symbols; remark unit writes C_1^ref); redirects (new units
  carry no pointer to `lem:B-floor`; l.637 note cut); T1's dropped transfer lemma and removed propositions: Cor 2G
  cites none; T1's notation switch: Part 1 unaffected (names to keep or alias: E_0, E_1, E_2(q), E^+_des(q), g_0,
  c_D, M_E, M_C, (DG), p_ret); nothing cited from the misspecification branch. After T1's notation pass, reword
  the one sentence of the new §0.2 on the passage from §A.1's R^n objects to contrast coordinates.
- Citation desk (`CITATIONS.md`): Hoeffding (1963) eq. (4.16) confirmed for the lemma; Theorem 2 is eq. (2.6)
  (NOT (2.3)); DLMF 5.6.1 confirmed (real x > 0); bib entry `DLMF` drafted for the Writing Dept.
- Controller (`CONTROL.md`, pass 1): build of the seven drafts = 26 pages, 0 tex errors, 0 undefined A4 refs;
  labels, constants and permitted changes pass. Findings acted on: F1 new outside citation `lem:B-aux-subg`(i) in
  p2a → removed (Chernoff in place, as old text); F3 s2 to cite `\eqref{A4:eqLM}` of s1; F5 redirect list:
  `B_assumptions.tex` 508 "Proposition \ref{A4:propCounter}" → "Appendix \ref{A4:propCounter}" (Writing Dept).
- Sizes 23:02 (chars, new/old): s0 0.75, s1 0.80, s2 0.91 (budget 0.88, still tightening), s3 0.78, p2a 0.71,
  p2b 0.87 (budget 0.84, pass queued), rem 0.55; total 0.75.
- 23:12 CST. `LEAN_HANDOFF.md` v1 (588 lines + the orchestrator's answers §8) SENT to the Lean Dept, manager
  told. Flag sent to the manager for HQ: full Lean for Cor 2G in one night looks unrealistic (statements,
  deterministic layer and assembly on abstract events are realistic; the non-Gaussian probability core and
  Part II's measure theory look multi-day).
- Third Fable's check file is live (`CHECK_F3_part1.md`, v0 on drafts): no blocking issue; fixes sent to the s1
  writer (`\suppw` typo; x_q clash; (LM) valid for real d). (D6) with a general floor g is a deliberate change
  (it matches the new (D5); its one use takes g = Nφ_0²): to be recorded in the correspondence table.
- Astra review launched (codex / gpt-6.2-astra, high): thread ...delegate-task%3A06587475-e6da-484f-af58-2e834a9f8036
  → `REVIEW_ASTRA.md` (all seven units; advisory).
- Pending: the second Fable finishes `c2g_s2` (0.91, budget 0.88), then gets the independent check of Part II and
  the remark unit → `CHECK_F2_part2.md`.
- 23:25 CST. Manager corrections: T1's transfer lemma STAYS (HQ withdrew that option for tonight; no effect on
  Cor 2G, which never cited it); D0 CLOSED (HQ signed the paper tex as Thm 1's baseline; Cor 2G uses Thm 1's
  constants only as symbols; no change). T1's notation switch: part 1 unaffected (one sentence of the new §0.2
  to reword after T1's pass). CONFLICT flagged to the manager: a relay says T2 agrees to request 4 and that §3.4
  should cite T2's Part C lemmas, against HQ's explicit rejection; I keep §3.4 in-house unless HQ's ruling is
  confirmed changed, and even then only as a follow-up patch after CP-B (T2's labels are not fixed).
- All seven units written with notes; full build 22 pages (31 before), 0 tex errors. Reviews running: third Fable
  (Part I) → `CHECK_F3_part1.md`; second Fable (Part II, remark unit) → `CHECK_F2_part2.md`; Astra →
  `REVIEW_ASTRA.md`. Controller → `CONTROL.md`. Sonnet → `LEDGER_AFTER.md`.
- 23:35 CST. REVIEWS IN: third Fable signs Part I at eab8942d (no blocking issue; nine wording edits re-checked);
  second Fable signs Part II and the remark unit (`CHECK_F2_part2.md`: no blocking issue; S1-S5 wording); Astra:
  all seven units correct and the same proof, five must-fix wordings (`REVIEW_ASTRA.md`). Fixes: p2a (Lemma Meas
  draw notation; transfer (ii) uses of `lem:B-post`) and rem (density of T; uniform signs; υ_n(N/2) written out;
  2^j reason) and s1 (E3(ii) "when s_0 ≤ q"; PR coefficient) are with their writers; p2b's writer stalled and was
  cancelled, the orchestrator applied the p2b fixes (M_f := ‖f‖_∞; Σ_ξ as a matrix; Step 4 on {|T_n| ≤ R}; Lemma
  Kernel's proof uses only the design part; reason restored in (2b)), recorded in `tex/notes/c2g_p2b_corr.md`.
  After the last edits: re-check of the changed passages by the non-author Fables (F3: s1; F2: p2a, p2b, rem).
- Manager 23:35: HQ's rejection of request 4 STANDS; T2 writes its Part C lemmas as signed and inlines two of
  them. Correction sent to the Lean Dept (no paper-side change will make them directly applicable to Cor 2G).
- Coordination item from F2 (S6): Cor 2G now cites `lem:B-score`(d) and (h) (not (f), (g)); the T1 orchestrator
  has the corrected list (sent directly 23:15); to be repeated to the manager in CP-B.
- CP-B document: `cpb_front.md` + `mk_cpb.py` → `COR2G_SHORT.md` (ledger and review sections filled at the end).
- 23:40 CST. Misspecification branch of §A.1 removed by owner decision (T1 executes): Cor 2G cites nothing in it
  (grep on old files and new units: zero matches; `rem:th-thresholds` is NOT cited). `origin/dept/theory-a1-short`
  @ a3d846e9 merged into our branch (93d77223); units compile against it. Merge again before the CP-B build if it
  moved. T2 formally withdrew request 4 and the general-window (B.1): nothing changes for the units.
- FINAL TEXT at commit 54df4e4e: all review fixes in (one corrupted macro repaired in `c2g_rem.tex` l.38). Build 23
  pages, 0 tex errors; chars ratio 0.76. FINAL ROUND launched: second Fable re-checks p2a, p2b, rem at 54df4e4e;
  third Fable re-checks s1 and checks the correspondence record for Part I; controller final pass; Sonnet reruns
  `LEDGER_AFTER.md`. Then: fill @@LEDGER@@ and @@REVIEWS@@ in `cpb_front.md`, run `mk_cpb.py` → `COR2G_SHORT.md`,
  send CP-B to the manager (and tell the Lean Dept the units are final).

## CP-B READY (2026-12-08, 23:58 CST)
- Final text of the units: commit 54df4e4e (+ one re-wrapped line in `c2g_rem.tex` at 8031b8b7, no content change).
- Signed by both non-author Fables at 54df4e4e: third Fable (Claude Work) for Part I (`CHECK_F3_part1.md`), second
  Fable for Part II and the remark unit (`CHECK_F2_part2.md`): same proof, correct, nothing blocking. Astra
  (`REVIEW_ASTRA.md`): correct, same proof; its five must-fix items and four improvements all applied. Controller
  final board (`CONTROL.md`): all checks pass. Correspondence record for Part I checked by the third Fable; its
  corrections C1-C6 applied to `cpb_front.md` §3/§4 and as addenda to the notes.
- Ledger (`LEDGER_AFTER.md`): §A.5 30.8 → 22.8 page-equivalents (−25.8%); corollary proper 24.0 → 19.0 (−20.6%);
  remark unit 6.8 → 3.8; words −31%; 27 TODO markers → 0. Full paper on the same base: 231 → 223 pages; the proof
  is pp 135-157 (was pp 135-165).
- INTEGRATION COMMIT: `dept/theory-a1-short` @ beae3dc1 (ff on a3d846e9): new `A4_cor2g_part1.tex`,
  `A4_cor2g_part2.tex` (built by `integrate.py` from the units), `DLMF` in `refs.bib`, pointer at
  `B_assumptions.tex` l.508. Clean three-pass build: 0 undefined references/citations, 0 multiply defined labels.
- CP-B document: `COR2G_SHORT.md` (assembled by `mk_cpb.py` from `cpb_front.md`, the statement, the notes).
- Next: send CP-B to the manager; ping the Lean Dept with the final commits; then wait for HQ's signature. If the
  shared branch moves before the merge to main, nothing is needed from us unless a label we cite changes.
- Scratch worktrees used for the integration (outside the repo, can be removed): `<scratchpad>/a1short`,
  `<scratchpad>/a1base`.

## CP-B SENT (2026-12-08, 23:55 CST) to the manager; final-commit ping sent to the Lean Dept.
- Waiting for HQ's signature (with its Fable and Astra consultants), then the merge. All children are idle.
- If HQ asks for changes: edit the units in `tex/`, have the non-author Fable of that part re-check (third Fable:
  Part I; second Fable: Part II and remark unit), rerun `tex/build.sh new`, `mk_cpb.py`, then `integrate.py
  <checkout of dept/theory-a1-short>` and a clean full paper build (0 undefined refs) before committing there
  (rebased, fast-forward only; do not commit `main.pdf`).
- Still available, not done: the conservative M1 merge and the single error sequence in §3 (about 15-25 lines);
  Priority-2 dossiers (CP_A §9) on HQ's word.
- 00:05 CST 12-09. After CP-B: confirmed to the manager (a) no import note became a citation, none of T1's
  narrowed items is cited, "L-SIZE"/"[DIST]" markers are gone; (b) against T2's `C2G_REDIRECTS.md`: no
  `lem:B-floor` reference in the new text (T2's placeholder can go); part 2 no longer cites `lem:B-des`.
  §A.1 usage map final on main (4bdff20d), agrees with our ledger. Lean NOTS cap 4 jobs / 64 cores, Owls
  unavailable tonight (added to `LEAN_HANDOFF.md` §9). Waiting for HQ's signature of CP-B.
- 00:15 CST 12-09. Last completion notices read (second Fable, third Fable, Sonnet ledger, controller): all agree
  with what CP-B says. Two ledger remarks settled: the fifth removed label `A4:Shyp` (display of the old size-lemma
  proof) and the new label `A4:eqLM` are now rows of `COR2G_SHORT.md` §4; `lem:B-des` IS cited with its items
  ("its items (i), (iii), (iv), (v)", `c2g_s1.tex` l.79-80; the ledger's parser missed letters that do not follow
  the `\ref` directly). No unit changed. All children idle. Waiting for HQ's signature of CP-B.

## FINAL: CP-B SIGNED AND MERGED; TEAM STOOD DOWN (2026-12-09, 08:15 CST)
- HQ signed CP-B and merged it to main (HQ's own clean build: 223 pp, 0 undefined, 0 multiply defined, 0 errors;
  both HQ consultants signed with conditions, nothing blocking). The proof on main is
  `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`, `A4_cor2g_part2.tex` (from beae3dc1); the original is at
  tag `proof-cor2g-original`.
- The orchestrator was stopped by the Fable limit from about 00:30 to 08:05 CST; HQ's signature message and two
  manager messages (T1's symbol dictionary; "T2 rebases with no placeholder") were read at 08:05.
- HQ's two conditions, done in this commit:
  1. `COR2G_SHORT.md` §5 (source `cpb_front.md`): the sign-design row is split. `B2_result_remarks.tex` l.159 says
     "independent sign-valued candidates"; `B_assumptions.tex` l.557 says "i.i.d. sign designs with $p\ge2n$".
     Both rows are marked OWNER ITEM, not applied.
  2. `LEAN_HANDOFF.md`: node 10, (D6), now states the general floor $g$; node 18, Lemma E3(ii), now states
     "when $s_0\le q$"; new §10 forwards CP-B §3 items 14–22, each with its consequence for Lean. Pointer sent to
     the Lean Dept manager.
- Also closed: the §0.2 sentence needs no rewording (T1's final dictionary keeps $\mathsf M_S$, $P_{X_S}$,
  $\mathrm{SS}_S$); T2 removes `lem:B-floor` itself (manager's option 1), nothing needed from Team C2G.
- The three items HQ listed as the owner's (status corrected 2026-12-09, 09:00 CST): the sign-design rewording
  (decided and done, see below); the new proof of `A4:lemSZ` from Theorem 1's size clause (APPLIED, D2, signed:
  it is in the merged text and stands); the weakly enlarged $n_{\rm I}$ (in the merged text; accepted).
- Workers: none running (checked in the T3 thread list at 08:11 CST); nothing to cancel.
- Still available, not done: the conservative M1 merge and the single error sequence in §3 (about 15–25 lines);
  Odlyzko's theorem was read through a later restatement only, not in the original paper.
- The orchestrator stays available for owner questions.

## AFTER STAND-DOWN: sign wording narrowed, on OWNER DECISION (2026-12-09, 08:30 CST)
- Owner decision (consultants Fable CP and Astra concur): the sign-design limit of Part II is narrowed to
  "independent uniform signs" in four places; nothing else changes. The weakly enlarged $n_{\rm I}$ ($\delta_n$
  with $\log(9n^A)$) is ACCEPTED by the owner; no change.
- Paper: `B2_result_remarks.tex` l.159 ("candidates that are independent uniform signs") and `B_assumptions.tex`
  l.557 ("designs of independent uniform signs with $p\ge2n$"), one commit c5bb1840 on `dept/theory-a1-short`,
  rebased on ab7a4a37 (the branch moved during the first build), pushed fast-forward. Full three-pass build on it:
  208 pp, 0 undefined references or citations, 0 multiply defined labels, 0 errors.
- Signed working statement: `Theory_work/Dept/b1/COR2G.md` §A, l.90 and l.125 (were l.88, l.123), with a dated
  ERRATUM paragraph directly under the Status paragraph. Other mentions in that file (heading of (L2) in §5.8,
  the lemma-status row) are left as they were, per "change nothing else"; the text of (L2) already says uniform.
- `COR2G_SHORT.md` §0 and §5 record the decision. The new proof of `A4:lemSZ` is applied, D2, signed (see the 09:00 entry).
- 08:40 CST, on HQ's yes (asked by Astra; within the owner's decision): in `b1/COR2G.md` the heading of (L2) in
  §5.8 and the (L2) row of the lemma-status table (§8) now say "independent uniform signs" too, and the 12-09
  erratum lists both spots. Nothing else changed.
- 09:00 CST. HQ confirms that the merged proof of `A4:lemSZ` STANDS: ruling D2, signed by HQ with both consultants
  at CP-A and at CP-B. It was never unapplied: the proof from Theorem 1's size clause has been in the delivered
  text since CP-B (`COR2G_SHORT.md` §3 item 12); my earlier "not applied" wording was wrong and is corrected above.
- Standing rule (owner, 12-09): the owner is out of the process; every formerly owner-reserved item is decided by
  HQ with Fable CP and Astra. Team C2G's open options are in `Theory_work/Dept/short/OPEN_DECISIONS.md` §C on main
  (P2-A to P2-G, SZ-MERGE, C2G-M).

## HQ RULINGS FOLLOW-UP: PREPARED, HELD FOR CT FABLE CHECK AFTER 13:00 CST (2026-12-09, 09:05 CST)
- Orchestrator moved to Gemini 4 Neon (High) after Claude Work Fable hit its limit in run 43. No new agents launched on
  Claude Work. Per HQ's ruling, Neon performs mechanical pre-checks only; the gating non-author Fable check of P2-E is
  HELD for a Claude Third Fable after 13:00 CST, and nothing is committed until that check passes.
- **Citation desk (`CITATIONS_P2E.md`, Sonnet CW, completed):**
  - **Odlyzko (1988):** read in the author's own copy (`random.vectors.pdf` on UMN page; page images). The theorem is
    unnumbered ("Theorem.", displays (1.1)–(1.3)); our (L2)(2) follows exactly after swapping $(p,n)\to(n,p)$ and adding
    (1.1)+(1.2), uniformly in $n$. Printed JCTA page/label unverified (Elsevier 403). Cite as
    `\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}` (not "Theorem 1.1", which is Irmatov's numbering).
  - **Fourier facts on $\R^2$ (P2-E):** Folland (1999), Stein–Weiss, Bhattacharya–Rao are lending-only and were not
    opened. **Teschl (2014)** (*Mathematical Methods in Quantum Mechanics*, 2nd ed., AMS GSM 157, DOI `10.1090/gsm/157`)
    was verified directly from the author's PDF (`schroe2.pdf` pp. 187–191): eq. (7.3), Theorem 7.4, Theorem 7.5
    (Plancherel), Lemma 7.6 ($L^1\cap L^2$ integral formula), Lemma 7.7 (Riemann–Lebesgue). Using $p_n\le nM_3$ from (2a),
    both $p_n$ and $\hat p_n$ lie in $L^1\cap L^2(\R^2)$, so 2-D inversion follows rigorously from Theorems 7.4–7.5 +
    Lemma 7.6 without using Teschl's weak p. 191 remark and without citing unverified Folland theorem numbers.
- **Four tasks — all prepared (uncommitted in working tree):**
  1. **P2-E (`tex/c2g_p2b.tex`, Step 2):** cites `Teschl2014` for Plancherel (2b), Riemann–Lebesgue on $g_3$ / $\phi^3$
     (2c), and 2-D $L^2$/$L^1\cap L^2$ inversion (2e); keeps the strict $|\phi|<1$ step and all constants
     ($M_3, I_6, c_\xi, \delta_0, I_{\rm FJ}, \bar p, C_p^{\rm FJ}$). `LEAN_HANDOFF.md` (§4.4, §11) records that Lean
     keeps its in-house Gaussian-mollifier proof as the alternate derivation.
  2. **Odlyzko (`tex/c2g_rem.tex`, (L2)(2)):** updated to `\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}` with
     "uniformly in $n$". `refs.bib` commit (when made on `dept/theory-a1-short`) will add `Teschl2014` and remove the
     stale Odlyzko title comment at l.858.
  3. **`CP_A.md:271`:** corrected stale "There is no Lean for Cor 2G" note.
  4. **Conservative M1 (superset-lemma half only, UNLOCKED 10:19 CST after `lean-cor2g-original` freeze on main
     `7d86b4a4`):** applied in `tex/c2g_s2.tex` (§2.4 intro + Step 1, new display `\eqref{A4:eq2.2}` with floor $g$ as
     parameter) and `tex/c2g_s3.tex` (Lemma 3.2 proof); paper-only, joining the 13:02 CST non-author CT Fable gate with
     P2-E. Zero sequence, threshold, power, $\lambda_2$, $\mathfrak q_n$, or Lean changes.
- **Rejected (status quo):** P2-A, B, C, D, F, error-sequence merge, SZ-MERGE.
- **`T1s:null` check:** constant-response mention in shortened Part II is at `A4_cor2g_part2.tex:30` (`c2g_p2a.tex`),
  untouched by items 1–4.
- **Standing account rule (owner, 2026-12-09):** Codex (Astra, Sol) is available only through 2026-12-09; from
  2026-12-10 00:00 CT, spawn NO Codex agent (reviews go to Fable CT or CP only, never CW).
- **CT Fable gate PASSED & COMMITTED (2026-12-09, 13:15 CST):**
  - Independent non-author Claude Third Fable (`CHECK_CT_P2E_M1.md`, effort high) **PASSED** P2-E (all 3 HQ points:
    edition pin, $(2\pi)^{-2}$ normalisation, a.e. $\to$ pointwise continuous version), conservative M1 (all 5 HQ
    conditions), and Odlyzko wording with zero blocking issues. Adopted non-blocking polish remarks R1 (`Teschl2014`
    in `refs.bib`, Odlyzko stale comment cleared), R2 (`c2g_p2b.tex` l.66–68), R3 (`CITATIONS_P2E.md` edition-pin
    facts), and R4 (`c2g_s2.tex` l.129).
  - **Manuscript commit:** `dept/theory-a1-short` @ `c22b6766` (rebased onto `origin/main` tip `b48e030e`, pushed
    fast-forward): `A4_cor2g_part1.tex`, `A4_cor2g_part2.tex`, `refs.bib`. Clean 3-pass `pdflatex` + `bibtex` build:
    195 pages, 0 LaTeX errors, 0 BibTeX warnings, 0 undefined references, 0 undefined citations, 0 multiply defined
    labels (`Teschl2014` and `Odlyzko1988` verified in `main.bbl`).
  - **Branch commit:** this commit on `dept/theory-c2g-short` (units, `CHECK_CT_P2E_M1.md`, `CITATIONS_P2E.md`,
    `CITATIONS.md`, `CP_A.md:271`, `LEAN_HANDOFF.md`, `cpb_front.md`, `COR2G_SHORT.md`, unit notes, `STATE.md`).
  - All children idle; Team C2G stands down again, available for follow-up questions.
