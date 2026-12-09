# Team T2 (Thm 2 + Cor 1 shortening): state

Charter: `../BRIEF.md`. Team rules: `TEAM_RULES.md`. Branch `dept/theory-t2-short` (paper), `lean/thm2-short` (Lean prototypes, if any).
Manager thread: `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (env 1fde6176-4453-43b0-82cc-70fda5110037).

## Roles (owner direction via the manager, 2026-12-08)
- **Lead = Team T2's ORCHESTRATOR Fable.** Does the maths itself (not just a dispatcher); owns the plan; decides how to use the second Fable, the 3 Opus, the 2 Neon, Astra's review and any extra workers; integrates the results; **signs the team's CP-A and CP-B**.
- **Second Fable (F2):** a full worker under the lead's direction (a hard section; rival routes only as owner options, per the OWNER RULE).
- **Manager** (above both teams): coordinates shared §A.1 and the Lean build queue; reports to HQ.

## RESUME COLD (read this first if you take over as lead)
- You are the T2 orchestrator Fable, on `dept/theory-t2-short` in the shared checkout. Read `TEAM_RULES.md`, then this file's directives 1–14, then `CP_A.md`.
- **Where we are:** CP-A v1 was sent to the manager (commit 933bf637) and waits for HQ's signature. No proof text has been rewritten.
- **Done:** Astra's review of CP-A (`audit/ASTRA_CPA.md`, sound with fixes) answered in `audit/ASTRA_CPA_RESPONSES.md`; `CP_A.md` is v2 (target ≈ 495 lines ≈ 12.1 pp; D2 withdrawn, signed constants stay; union order as signed). **Done:** F2's `PRIORITY2_DOSSIER.md` (sketch level) sent to the manager as an option; F2 recommends that neither candidate is clearly worth it tonight (P1 first if one is opened). Execute nothing without a go.
- **Open with the T1 lead** (thread in directive 6): dropping B.1(iii) from the shared copy (D2 is withdrawn); T1 will send the joint section of its CP-A for our co-signature.
- **When HQ signs CP-A:** launch the waves of `WRITE_PLAN.md` (W1: F2 Parts C–D, F3 Parts A–B, lead integrates; W2: two Opus for `A1_EDIT_LIST.md` and `LEAN_HANDOFF.md`; W3: two Neon + one Opus line checks, Astra). Apply HQ's rulings on D1–D5 first. Then CP-B to the manager at once.
- **Seats and how to reach them:** task ids below; a finished child thread can be re-tasked with `t3_thread_send` (mode auto) to `thread:delegated-task:command%3Amcp%3Ac385f22b-2c42-4ab9-98db-0a2a2e884106%3Adelegate-task%3A<id>`. F2 = `84bced3a-…` (Claude Third), F3 = `39ba47e0-…` (Claude Work).

## Phase
**CP-A v2 SENT to the manager (v1 at 933bf637; v2 with Astra's nine findings accepted), waiting for HQ's signature.** No bulk writing before HQ signs CP-A; `WRITE_PLAN.md` is ready for that moment.

## Team (CP-A phase)
| seat | model | task | output |
|---|---|---|---|
| Lead | Fable 5.2 (Claude Third, high) | strategy, merge, CP-A | `CP_A.md`, `LEAD_NOTES.md` |
| F2 | Fable 5.2 (Claude Third, high) | rival short routes for Part C + D (core) | `audit/F2_core_routes.md` |
| O1 | Opus 5.5 (Claude Third, high) | paper length ledger + lemma usage map | `audit/O1_ledger_usage.md` |
| O2 | Opus 5.5 (Claude Third, high) | Lean length ledger + Lean audit | `audit/O2_lean.md` |
| O3 | Opus 5.5 (Claude Third, high) | audit Parts A, B; exact-citation candidates | `audit/O3_partsAB.md` |
| N1 | Neon (antigravity, high) | cross-theorem redundancy (Thm 1 / Thm 2 / §A.1) | `audit/N1_cross.md` |
| N2 | Neon (antigravity, high) | fresh-eyes logic-chain audit of Parts C, D | `audit/N2_chains.md` |
| O4 | Opus 5.5 (Claude Third, high) | §A.1 selection branch vs §A.3: delimitation, comparison, redirect list | `audit/O4_A1_selection_branch.md` |
| O5 | Opus 5.5 (Claude Third, high) | §A.1 misspecification branch: users, classification | `audit/O5_A1_misspec_branch.md` |
| F3 | Fable 5.2 (Claude Work, high; owner-authorised extra seat) | Parts A+B rival route; one-copy tools architecture | `audit/F3_partsAB_architecture.md` |
| Astra | gpt-6.2-astra (codex, high) | review of the CP-A draft (advice) | `audit/ASTRA_CPA.md` (not yet launched) |

Task ids (delegate_task; prefix `node:delegated-task:command%3Amcp%3Ac385f22b-2c42-4ab9-98db-0a2a2e884106%3Adelegate-task%3A`):
F2 `84bced3a-27ff-4aeb-ad0d-8cb4c76b1f88` · O1 `f15b3287-7e34-41ed-ac35-41c33719c934` · O2 `70b55ab0-ac3c-4ff5-8a60-9df4c238543e` ·
O3 `aae16727-c241-48d1-92db-4c836f0ba8d6` · N1 `08fb1bfb-ba8b-4f34-961f-5b8977c1a235` · N2 `3555af12-c7ce-4d8e-b00f-3008d03268ab` ·
O4 `93469327-5501-48ab-b326-282d3484699e` · O5 `77787aa5-740c-44ab-ab86-d1f4ae91ff56` · F3 `39ba47e0-f64a-4879-aaba-a3fced65ed28`.

## HQ directives received 2026-12-08 (from thread SMC BVS HQ v2, verified against the owner's messages there)
1. Massive, well-directed attack; reduce especially §A.1 (56 pp). T2 owns §A.1 items only Thm 2 uses; co-signs the joint cell (T1 decides).
2. Critical-path method: path graph; ON-PATH / later-only / OFF-PATH; cut off-path; rebuild along the path. CP-A shows the graph, pages on/off path, what is cut, §A.1 before/after per subsection, and the §A.3 target.
3. One extra Fable on Claude Work authorised (launched: F3). No agent above HIGH on any provider. Team size is the lead's call; ramp in waves, never one burst.
4. **OWNER RULE (overrides anything earlier, incl. HQ's own suggestions):** same assumptions, SAME mathematical proof, only shorter. Fixed: strategy, skeleton, key ideas, main lemmas in the same role. Allowed: cut tangents, remove duplicated steps/estimates, inline single-use lemmas, compress bookkeeping, tighten writing. Withdrawn: rival routes, different good event/decomposition, different union-bound order, new replacement proofs. Citations only where a published result states exactly a step the proof already does (list at CP-A). Route changes: owner options at CP-A only, not carried out. Old ↔ new correspondence table for every main step (checked by Astra and HQ at CP-B). Full text in `TEAM_RULES.md`.
5. **Scope (owner direction via the manager):** T2's scope stays Thm 2 + Cor 1 only. Savings spotted in Thm 3, the Cors, Thm 4 or Thm 5 are not acted on; they go in `LATER.md` (location, estimated saving), which is included in CP-A and CP-B.
6. **§A.1 ownership (manager):** the manager's Opus worker builds the §A.1 usage map (classes T1-ONLY / T2-ONLY / JOINT / LATER-ALSO / LATER-ONLY / UNUSED; branch `dept/theory-short-a1map`; citation bookkeeping only, the ON/OFF-PATH calls are ours). T2-ONLY items are ours. JOINT items go to the joint §A.1 cell: T1's orchestrator decides, we co-sign; staffing agreed directly with the T1 lead (`thread:delegated-task:command%3Amcp%3A81abb555-76c7-4e00-9838-8b58f28f7b5f%3Adelegate-task%3Ashort-t1-lead-1208`). LATER-ALSO items may be rewritten but must stay valid for the later results (redirect list). **LATER-ONLY items are not touched.** Start the Thm 2 critical-path graph now; reconcile with the map when it lands.
7. **Priorities (HQ, owner refinement):** Priority 1 = make the SAME proof as efficient as humanly possible (the main work, first). Priority 2 (door open, high bar) = a NEW strategy under the same assumptions and statement: only after the same-proof floor is known (the CP-A estimate) and only if that floor is still long; scouting by one Fable plus helpers at sketch level; each candidate gets a dossier (sketch; length vs the floor; error risk; Lean impact, since the Thm 2 Lean code would be rewritten; verification plan; confidence). The owner decides; nothing is executed without his go.
8. **§A.1 audit split with T1 (manager, confirmed to the T1 lead and the manager):** T1 audits A0a, A0b, A0c, A0d, A0i before l.~815, A0e design lemmas, A0f, the A0h labels, cross-theorem duplicates and a label-usage ledger (reports in `Theory_work/Dept/short/t1/audit/` on `dept/theory-t1-short`): **read them, do not re-run them.** T2 takes the selection branch: `A0g` (whole), `A0i` from l.~815, `prop:B-lb`, `lem:B-floor`, `lem:B-unif`; plus, unless T1 objects, `A0a` l.89–161 (`sec:theory-selection`, `rem:th-floor`, `thm:th-select`, `cor:th-fixed`), `A0d` "Fixed-design selection" + `prop:B-fd` + `prop:B-fd-exp`, `A0e` "Classes of fixed designs" + `rem:B-csel`, and the matching `A0b` rows and roadmap sentences. Joint (T1 decides): `def:B-fd`, `def:B-msharp`, `prop:B-cutoff`, `rem:th-thresholds`, all tools in A0c, A0d, A0i before l.815. T2 starts nothing further on A0a–A0f, A0h, or A0i before l.815.
9. **Misspecification branch (§A.1.4 + §A.1.11; manager):** assigned to T2 as AUDIT ONLY. Map it for `LATER.md` (Cor 3's turn) with a verdict and an estimated saving; **edit nothing there now**. Exception: `lem:B-red` is on T1's path (Cor 2(i)); T1 owns it, and any compression is T1's call, kept valid for Cor 3 through a redirect.
10. **One-copy tools (manager):** flagged to the T1 lead. Send the comparison and redirect table (F3, N1) to T1 directly as soon as it exists, copying the manager. T1 decides, T2 co-signs. (N1's table: pointed out to T1 and pushed at e29e9aa2. F3's: to send when it lands.)
11. **Joint §A.1 cell, agreed with the T1 lead (2026-12-08):** T1 staffs it (audit now, rewrite after CP-A); T2 spends no agents there. T1 sends the joint section of its CP-A for our co-signature before it goes to the manager; one T2 reviewer reads each rewritten joint item against Thm 2's needs before CP-B. T1's rule: an item is kept if any consumer needs it, at the least generality serving all consumers; constants pinned by a signed statement do not move. Our condition: Thm 2's Parts C–D go through unchanged apart from the references. Owed to T1: the final consumption table (which clauses of each tool Thm 2 uses; pinned numerical factors) after F3 lands; a preliminary one was sent.
12. **T1 lead on the two definitions (2026-12-08):** Thm 1 does not need `def:B-fd` or `def:B-msharp` kept as they are. From `def:B-fd` T1 uses only (E; B), (C; B′), (ND; c_D, m) and the cutoff $m_n(t)$ of A0d l.67–72, which T1 will carry in the Thm 1 part. **(F_λ), (F_w), (BM), $J^{
m samp}_n$, `def:B-msharp` ($R_m$, $m^\sharp_n$) and `prop:B-cutoff` are T2's to remove** (the ref at `A1_thm1.tex:306` is a wrong pointer, T1 fixes it). T1 holds every rewrite of a tool proved in both §A.3 Parts A–B and §A.1 until it has our comparison and redirect table (F3, N1); in the table, mark every difference between the two copies (statement, constants, generality). T1's own duplicate hunt: `Theory_work/Dept/short/t1/audit/N2_cross.md` on `dept/theory-t1-short` (X01–X17; figures not verified by T1): use as input.
13. **OVERNIGHT MODE (manager, relayed from HQ; owner offline):** goal = proofs as short as possible, with working Lean code, same assumptions. Do not wait for the owner: send CP-A and CP-B to the manager the moment each is ready; HQ signs at night with Astra 6.2 and Fable 5.2 consulting. When HQ signs CP-B it merges at once and the Lean Dept starts; the Lean handoff note must be inside CP-B. Priority-2 route changes: HQ approves one tonight only on a full dossier and only if both consultants agree it is clearly worth it. Standing rules hold (same assumptions/statements, same proof first, no agent above high, waves, Owls/NOTS limits). Blockers: report at once, do not idle.
14. **Fable fallback rule (owner via manager; overnight; FABLES ONLY):** a Fable on Claude Third that hits its usage limit moves to Claude Work (`claudeAgent`, claude-fable-5-2, high); if Claude Work also runs out, to Claude Personal (`claude-personal`, claude-fable-5-2, high). How: wait until the thread is idle, then `t3_thread_configure`; resume it from its own notes and branch; if it cannot be switched, launch a replacement on the next account with a handoff from its files and cancel the dead one. The lead switches its own Fables; the manager switches the lead. Non-Fable Claude agents that hit a limit: tell the manager (escalates to HQ). **Log every switch below (thread id, from → to, time) and send the manager one line each.**

### Switch log
(none yet)

## Compute rules in force
- Lean builds only through the Lean Dept (NOTS: Slurm, commons, max 2 jobs / 32 cores across both teams; BRIEF §3.6).
- **Owls (owner order via manager, 2026-12-08; amends BRIEF §3 rule 6; Lean Dept rules, binding):**
  - **Until the Lean Dept says `Lean/scripts/owls_build.sh` is ready, NO builds on Owls at all.** The script will land on `lean/thm{1,2}-short`; the manager will tell us. **Status: NOT READY (no Owls builds).**
  - After that: Owls builds only through the Lean Dept or that script. One serial build queue for all of SMC.
  - Cap for all of SMC: 10 cores (`taskset` + `nice 10`) and at most 40 GB RAM.
  - No start below 30 GB MemAvailable; nothing new below 25 GB.
  - Below 15 GB, or if swap is in use: kill our lake processes at once and tell the manager.
  - No Mathlib rebuilds (cache only). Owls has 92 GB RAM and 3 GB swap; a memory crash takes it down.
  - No independent heavy builds on Owls by this team, and no simulations.
- **NOTS unchanged:** through the Lean Dept, at most 2 jobs / 32 cores shared by both teams.
- **Build requests:** to the Lean Dept thread `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe` (env 1fde6176-4453-43b0-82cc-70fda5110037), naming branch and commit, copying the manager.

## Log
- 2026-12-08: lead on `dept/theory-t2-short` at c1b1d016; read BRIEF and THM2.md; team rules written; CP-A audit team launched (wave 1: F2, O1, O2, O3, N1, N2).
- 2026-12-08: HQ directives (above). Label graph built (`audit/A1_itemgraph_auto.md`): §A.3 references no §A.1 label; §A.1 holds an older parallel proof of the selection result. Wave 2 launched (O4, O5, F3). `TARGET_MAP.md` (preliminary) sent to the manager. `LEAD_NOTES.md`: Lemma C.2 collapse (Stirling), (G2) redundant.
- 2026-12-08: manager relayed the owner's Owls order (see Compute rules in force). Nothing else changes.
- 2026-12-08: OWNER RULE received from HQ (directive 4). F2, F3, N2, O3 steered: deliverables re-sorted into same-proof shortenings / exact citations / route changes (owner options). Lead notes L1 (Stirling step in Lemma C.2), L1.4 (scale event merged into the good event) and L2 ((G2) dropped) reclassified as owner options; `TARGET_MAP.md` §3 targets are withdrawn until the same-proof audits land.
- 2026-12-08: manager relayed the Lean Dept's binding Owls rules (Compute rules in force). No Owls builds until `owls_build.sh` is announced ready.
- 2026-12-08: N1 (cross-theorem duplicates) delivered `audit/N1_cross.md` (not yet line-checked by the lead).
- 2026-12-08: manager relayed the owner's scope direction (directive 5); `LATER.md` created; O4, O5, F3 told to put out-of-scope savings in a LATER section.
- 2026-12-08: manager relayed the owner's direction on roles (Roles section).
- 2026-12-08: manager's §A.1 ownership rules (directive 6) and HQ's priority refinement (directive 7) recorded. `PATH_GRAPH.md` draft v0 written by the lead (≈90 % of §A.3 is on the path; 0 pages of §A.1 are). T1 lead contacted about the joint §A.1 cell.
- 2026-12-08: §A.1 audit split confirmed with the T1 lead, manager copied (directive 8). Audit files on disk so far: N1 (task completed), N2, F2, O1, O2, O3, O5 (files present; completion notices for these six not yet received, so they may still change).
- 2026-12-08: manager: target map received; misspecification branch = audit only for LATER (directive 9); one-copy table to go to T1 directly (directive 10).
- 2026-12-08: joint-cell arrangement agreed with the T1 lead (directive 11); preliminary consumption table sent to T1, manager copied.
- 2026-12-08: T1 lead released `def:B-fd` (selection clauses), `def:B-msharp`, `prop:B-cutoff` to T2 and holds joint-tool rewrites until our comparison table (directive 12).
- 2026-12-08: all nine audits delivered (O4's completion notice still pending; its file is complete). One-copy comparison (F3 Part II) sent to the T1 lead, manager copied. `LATER.md` filled. `CP_A.md` draft v1 written by the lead; Astra review launched (`audit/ASTRA_CPA.md`).
- 2026-12-08: T1 lead agreed the working assumption (one copy of each tool, located in §A.1; surviving text = the shorter, at least as clear copy; the stronger statement where strengths differ; a pair that cannot serve both stays as two copies and becomes an owner option). T1 rewrites nothing before CP-A is signed. T1 confirmed the whole selection branch incl. `def:B-msharp`, `prop:B-cutoff` is T2's to delete; `lem:B-aux-prior`/`-tail` are joint (T1 plans one merged prior-weight lemma). Lead confirmed to T1: Thm 2 uses only A.6(1)–(3), not `lem:B-post`. Open with T1: yes/no on the one-direction bound ($c_1$) and on dropping B.1(iii). Lead re-checked the S7 arithmetic ($c_1=1/6912$) and F3's $C_{\rm sel}=2\sqrt{c_0}$ derivation: both hold.
- 2026-12-08: overnight mode (directive 13). CP-A v1 sent to the manager. F2 re-tasked: Priority-2 dossier at sketch level (`PRIORITY2_DOSSIER.md`; task `...thread-send%3Acb74dafb-a47e-422b-b0a7-a68ccb69bbf0`). `WRITE_PLAN.md` written for the CP-B waves. Astra task: `...delegate-task%3A53f4113f-4f23-4bb2-92b5-501527fb1488`.
- 2026-12-08: Fable fallback rule recorded (directive 14); RESUME COLD section added. T1 lead closed the split: `rem:th-thresholds` is joint (to fix in CP_A §4.1 with the Astra addendum).
- 2026-12-08: C2G via manager: the `lem:B-floor` redirect is CLEARED (Cor 2G cites (iii), (vi) as attribution only and writes both out). C2G's optional request ACCEPTED: (B.1) will be a displayed item for a general integer window $q\ge1$ on $\mathcal E_1\cap\mathcal E_2(q)$, same derivation; B.5 uses it at $q=q_n$. Final label/place is T1's (same content as `prop:B-conc`(e)).
- 2026-12-08: Astra's review of CP-A v1 landed: SOUND WITH FIXES (0 blockers, 5 major, 4 minor); five re-derivations all correct; Laurent–Massart citation verified against the published paper. All nine findings accepted (`audit/ASTRA_CPA_RESPONSES.md`). CP-A v2: target 631 → ≈ 495 lines (≈ 12.1 pp); D2 withdrawn (signed $c_1$ stays); union over missing predictors keeps its signed order; redirect list complete (ten occurrences in the misspecification branch); owner options carry Astra's qualifications (RC-1 needs the square-root Gamma bound: audit N1's claim that Thm 1's step suffices was wrong). Addendum sent to the manager.
- 2026-12-08: CP-A v2 sent to the manager. T1 lead told: the $c_1$ proposal is withdrawn; `rem:th-thresholds` redirects are in T1's files. F2 delivered `PRIORITY2_DOSSIER.md`: P1 (Part C as `lem:B-aux-fd` with one new size-tail step) ≈ −33 lines ≈ −0.8 pp, about a third of `ThmS/FD` rewritten in Lean; P2 (one concentration statement) ≈ −8 lines for Thm 2 alone; recommendation: neither clearly worth it; relayed to the manager. Nothing running now; waiting for HQ's signature on CP-A.
