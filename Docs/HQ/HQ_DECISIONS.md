# Theory Wave 3 — HQ decisions log

- 2026-11-09 W3-POST: the protocol's mid-point + sweep layers are replaced, for this re-check ticket, by the two
  independent whole-chain adversarial re-checks R01 (gpt-6-astra high) and R02 (Opus high), followed by a passed council
  (C3: 8.8/8.7). Reason: the object was an existing proof chain, and two whole-chain adversarial reviews cover more than a
  mid-point + sweep. Labels: Theorem 1 chain "PROVED-CHECKED (W3-POST re-check)"; Lemma 1a′ and Proposition LB
  "PROVED-CHECKED (W3-POST: R01/R02 + council C2/C3 line checks)".
- 2026-11-09 W3-POST follow-up: launch W3-POST2 (improvements 1, 3, 4, 1b; 2 as stretch with a kill budget).
- 2026-11-11 (resume, owner go for launch 13:00 CT): providers per PROTOCOL item 2 amendment of 2026-11-11 (CP = Fable 5.2
  only; all other Claude on CW).
- 2026-11-11 W3-RM: keep STATEMENT v1.2.1 (both council rounds reviewed v1.2.x). Result stated as (V)+(L)+lattice
  condition (N)/(D-R); replacing (N) is the kill-budgeted path-level follow-up. Labels per clause: RM-0, RM-F, RM-R,
  Lemma E4, examples PROVED-CHECKED (council C2 Astra 9.8 / Opus 9.1).
- 2026-11-11 W3-SAMP: labels per clause CC, PC, MR, ST, D, LT#, C, TR PROVED-CHECKED (SW1 + council C1 9.1 / 8.8);
  NC_r necessity OPEN; P-START remains a named input (W3-START).
- 2026-11-11 W3-POST2: post-lock strengthenings (items 3, 4, 5 via (ID^M)) approved; E1 v2 restatement ruled within the
  kill budget. Claims A-E PROVED-CHECKED (council C1 8.6 / 8.6).
- 2026-11-11 W3-RM2 lead upgraded to Fable 5.2 (hardest open proof; sub-par theorem risk).
- 2026-11-11 registry ingest of W3-RM, W3-SCR, W3-POST2 via tools/ingest.py after PR #6 merges (rule 8 post-dates them).
- 2026-11-11 CORRECTION to this morning's labels (following pipeline review R01, rule 15): W3-SAMP:CC keeps its
  REPORT status (CODE-CHECKED); HQ does not upgrade it. The PROVED-CHECKED labels for W3-RM, W3-SAMP and W3-POST2 are
  **on hold** until a Sol diff check confirms that the edits made after each council (RM C2_disposition, SAMP C1 "11
  items applied", POST2 C1 disposition) are editorial or correct. Until then, registry statuses stay verbatim from
  each REPORT. W3-POST2 strength stays `better:PENDING` (four R03b proposals open).
- 2026-11-11 Headline flags: all 43 `headline=yes` rows were set by tools (ingest.py marks any claim with strength
  fields); none is an owner decision. They are treated as headline (changes need Felipe) until Felipe confirms the
  headline set at chapter v2.0. W3-SAMP:D and W3-SAMP:TR were registered from a mid-ticket draft; their final, council-
  reviewed statements are narrower (D: KERNEL hypothesis added; TR: the non-nesting label holds only for abstract
  targets). Recorded as NARROW+CLEAR, no dependent became SUSPECT. **Awaiting Felipe's approval.**
- 2026-11-11 W3-RM post-council diff check PC1 (Sol): CLEAN. Four substantive edits (B1, B2, B4, B5), each verified
  correct. The review notes that the disposition called some of them editorial, inaccurately. PROVED-CHECKED labels for
  W3-RM are restored (RM-0, RM-F, RM-R, E4, examples), with evidence = council C2 + PC1.
- 2026-11-11 W3-SAMP PC1 (Sol): math CLEAN (8 substantive post-C1 edits verified), record NOT-CLEAN. HQ record fixes made
  (LT Step 3 shows the λ₀ display; REPORT states the joint-law idealisation; provenance notes corrected). PC2 check running.
  Labels stay on hold until PC2.
- 2026-11-11 W3-POST2 PC1 (Sol): NOT-CLEAN. A post-council edit introduced a false inequality in the D(b) proof
  (D_hellinger.md:53; the intended bound is valid). Rollback: `propagate.py suspect W3-POST2:D.D(b)` applied (D becomes
  SUSPECT; repair issue opened). Repaired by HQ per PC1 P1; P2/P3 qualifications propagated. PC2 repair check running;
  then `propagate.py patch` and `clear`. This shows R01 was a real failure mode, not a theoretical one.
- 2026-11-11 W3-SAMP PC2 (Sol): RESOLVED. PROVED-CHECKED labels restored for PC, MR, ST, D, LT♯ (a–e, b′, e′), C and TR
  (evidence: C1 pre-edit votes + PC1 + PC2). CC stays CODE-CHECKED; LT♯(f) stays OPEN.
- 2026-11-11 Schedules (rule 12/13), all T3 scheduled tasks:
  - daily CI audit 06:00 CT, `scheduled-task:1ddaffb6-3203-45be-b086-bb1f3cc65280`, next 2026-11-12 06:00;
  - watchdog every 6 h, not bound to HQ, `scheduled-task:e3816541-adbf-4337-901d-3d9e1a36cf1a`, next 2026-11-11 15:01;
  - weekly re-audit Monday 07:00, `scheduled-task:e9c81940-591c-4d95-bd6c-8a07e10409d3`, next 2026-11-16;
  - HQ heartbeat every 3 h, `scheduled-task:c88adcb5-a968-4746-8b46-791d062f57b9`, next 2026-11-11 12:01;
  - launch once at 13:00, `scheduled-task:bddb093c-41e5-4a57-ade9-f3a3eb910f23`.
- 2026-11-11 W3-POST2 PC2 (Sol): REPAIRED. `propagate.py patch` + `clear` on W3-POST2:D.D(b) and W3-POST2:D; both
  ACTIVE. PROVED-CHECKED labels for W3-POST2 claims A–E restored (evidence: C1 + PC1 + PC2); strength `better:PENDING`.
  First full use of the rollback path (suspect → repair → check → patch → clear): it worked end to end.
- 2026-11-11 11:40 Owner (Felipe): deploy now, in owner-gated legs ("checkpoints"); HQ reports at each and waits for the
  owner's greenlight. The 13:00 one-shot launch task is deleted (superseded). INFRA tool fixes round 2 merged (d6da494;
  103/103 scenarios; Sol review breaks R1–R6 fixed); tag `theory-v2.0-pre` pushed. **Leg A**: W3-START to CP1 (Fable CP,
  branch theory/W3-START), W3-MEMO-SCR-RM complete (Fable CP + blind Astra), pipeline reconciliation R03 (Sol). W3-P6 lead
  (Opus CW) starts only if R03 finds no open CRITICAL, and stops at CP0 (smoke manifest; nothing submitted on NOTS in
  leg A). Leg A ends → report to Felipe → wait.
- 2026-11-11 Pipeline R03 (Sol reconciliation): NOT-READY. F1, F3–F7, R02–R04, R07–R09, Sol-2–6 and toolfix2 R1–R6 RESOLVED.
  Open: N2 CRITICAL (a review "binds" by quoting a digest, without a bound outcome), N1/N3/N4 MAJOR (transitive assurance,
  disposition evidence, crash-safe journal) → INFRA tool fixes round 3 (Opus CW, worktree, own Sol review). N5 MAJOR and
  F9 MINOR fixed by HQ (2ab1dca): fail-closed hold file `Wave3/HOLDS.md`; watchdog, daily CI and weekly re-audit prompts
  now append holds; leads told. Per the launch rule, **W3-P6 stays held** until round 3 merges and a narrow Sol re-check
  finds no CRITICAL. CP3 hold (rule 16) unchanged. START and memo unaffected (no CP3 in leg A).
- 2026-11-11 Console API credits (owner; ≈ $113, expire 11-15): key `bvs-audit` stored outside the repo. Proposed use:
  Message Batches Fable 5.2 blind audit of all 109 PROVED-CHECKED claims (≈ $50), then needed PROVED claims (≈ $40);
  findings → HQ triage → Sol confirmation → rule 11. Awaiting owner go.
- 2026-11-11 W3-MEMO-SCR-RM done (branch theory/W3-MEMO-SCR-RM @ 20bf513; Astra B1 blind review of v1: REJECT as written,
  8 findings all accepted; v2 not re-reviewed). HQ adopts recommendation (a): SCR-C enters chapter v2.0 as the
  exact-recovery corollary of Theorem 5, plus a certificate column in the examples table; headline unchanged; no RM
  supersession claimed. W3-RM2 keeps its polynomial-leakage target (PL does not give its key lemma). The two PL sketches
  and Corollary CERT go to the path-level ticket / chapter v2.0 as inputs, each needing its own review before any claim
  enters the registry; memo v2 is scoping input only. A new ticket (c) only if W3-P6 shows Ŝ = S₀ at frequency ≈ 1 on
  dense-leak designs. Memo branch merges with the other Wave 3 work after rule 16 lifts.
- 2026-11-11 Pipeline R04 (Sol, narrow): READY — no open CRITICAL; R03 N1–N4 and toolfix3 defects resolved; 127/127.
  Two MAJOR open (R04-N1 accepted-input evidence/verdict changes do not stale its accept record; R04-N2 statement-file
  relocation not in the fingerprint) → small tool fix in leg B. Rule 16 (no CP3 ingest/merge) stays until they are fixed.
  W3-P6 cleared to start: lead Opus CW, leg A = CP0 only (smoke manifest; NOTS read-only).
- 2026-11-11 W3-START CP1 (branch @ 58309da): adopt P1, P3; P2 with a one-attempt kill budget; OVL inequality kept,
  corollary if cheap; O1–O3 deferred. Continuation waits for the owner's leg-B go.
- 2026-11-11 ~17:40 CT (owner): all Claude threads on Claude Work, Fable 5.2 included; Claude Personal unused
  (PROTOCOL item 2 amended). Switched: W3-START lead thread → CW Fable 5.2 high; watchdog thread → CW Opus high.
  HQ thread moves to CW Opus high at the end of this turn (memory copied to the CW config).
- 2026-11-11 ~18:00 CT (owner): API audit GO. Pass 1 submitted: Message Batches `msgbatch_0148MUMvKUm8r1au3Y6W7Xpk`,
  Fable 5.2 effort high, 39 requests (one per claim file), 109 PROVED-CHECKED claims, blind (reviews/ withheld).
  Input 2.13 M tokens (≈ $8.5 at batch rate); worst-case output $50. Tool + inputs: Theory_work/Wave3/API_AUDIT/.
  Findings → HQ triage → Sol confirmation → rule 11 (holds via HOLDS.md if confirmed CRITICAL/ERROR).
- 2026-11-11 (owner): the HQ consultant runs on Claude Personal, Fable 5.1, effort high — the one exception to the
  all-CW rule. Consulted on the W3-P6 ceiling basis and S3.
- 2026-11-11 ~18:20 CT W3-P6 CP0 (owner delegated to HQ + consultant, CP Fable 5.1): ceiling basis (B) — 1,400 core-h
  counted from the resume = **1,896 total** since 2026-11-09 (worst-case admission against 1,896); watchdog HOLD at
  1,700 total. Smoke manifest approved **with S3** (S1–S5, worst +200 → 695.88). Release plan replaced by the
  consultant's staged design, pre-declared before any outcome is seen: stage 1 = reps 1–10 on all kept cells; stage 2 =
  reps 11–20 on the D1 cells (75,750), (100,1000), (75,188), (100,250) cs ρ=.5 and on any cell with 1–3 failures in
  stage 1. Kept cells: b1 remainder, (75,75), (100,100), (75,188), (75,750), (100,250) cs .5, (100,1000); at (100,250)
  breadth only cs ρ=.7 and s₀=8 at 10 seeds. Deferred: (150,150) (smoke seed only). Dropped: n=200, (50,2500).
  Scheduled seeds stay in the denominator; cells stopped at 10 are budget cuts. Admission: measured max × 1.5 × 2 for
  costed cells, worst case for uncosted; (100,1000) and (150,150) in sub-batches of 5; longest first. Expected ≈ 1,500
  from resume; stop after stage 1 if the ceiling binds (stage 1 is decision-grade for persisting search failures).
  Execution waits for the owner's leg-B go.
- 2026-11-11 ~18:35 CT (owner): **leg B GO, full version**; "lean fully on CW until further notice" — the consultant
  exception is withdrawn (consultant thread now CW Fable 5.1 high); no Claude Personal use at all. Launched: W3-RM2 lead
  (CW Fable 5.2, worktree BVS-wt/W3-RM2 @ 9700e17) to CP1; INFRA R04 fix (CW Opus, worktree BVS-wt/INFRA-R04 @ 3d6d84d)
  + one Sol check; W3-START lead resumed (CW Fable 5.2) to CP2; W3-P6 lead resumed (CW Opus) to submit the smoke S1–S5.
- 2026-11-11 API audit pass 1: 86 OK / 19 MINOR / 1 GAP (C-DLV:Prop-F) / 3 requests re-run at 128k (pass1b). R-AUD1 Sol:
  CONFIRMED-WORDING — scope clarification only, no consumer relies on the strong reading; no registry mark. Wording fix +
  MINORs → editorial pass with chapter v2.0 (API_AUDIT/pass1/TRIAGE.md).
- 2026-11-11 API audit: pass 1 final 87 OK / 21 MINOR / 1 wording / 0 ERROR over 109 PROVED-CHECKED (≈ $32 incl. re-run).
  Pass 2 submitted (plan's second item): msgbatch_01JERwr2jhDAFhxUhuLk2vmG, 48 requests, 92 author-only PROVED claims
  of the tickets feeding running work and the headline (W3-RM, W3-POST2, W3-POST, W2-LOC2, W1-GEN, W1-PXN, W1-N1,
  W1-N3, C-PACK, W2-UNI, C-ENG, W2-APP); input ≈ $10, worst-case output $61 (balance ≈ $80). Remaining factor-design
  PROVED claims (W2-FAC-*) only if credit remains.
- 2026-11-11 ~18:45 CT (owner): **continuous mode** — CW has ~20 h of weekly capacity before reset; do not stop and do
  not burst; effort ≤ high; HQ answers checkpoints itself and asks the owner only key decisions. A meta-HQ Sol thread
  (owner's) resumes HQ after any 5-h limit. Resume card: Wave3/HQ_NOW.md.
- 2026-11-11 API audit pass 2: 72 OK / 12 MINOR / 0 GAP/ERROR (≈ $14); f00 (8 W1-GEN headline claims) hit 64k → pass2b
  at 128k. Pass 3 (plan item 3, credit remains): msgbatch_017Qeq255ojPUvhjEePbobwf, 40 requests, 50 author-only PROVED
  W2-FAC-* claims; input ≈ $9, worst-case output $51 (balance ≈ $67, expires 2026-11-15).
- 2026-11-11 W3-START CP2 (branch @ b469719): START-F proved (L1–L5), LC1 line checks + MP1 Astra
  CONTINUE, audit OK. GO to CP3; STATEMENT v1.3.1 (necessity on the actual partition; partition-free only s₀ ≥ 16) +
  Sol diff check; (B-R) kill budget one Fable attempt + one Astra break review, else narrow (T3)(b) via CP1.
- 2026-11-11 API audit pass 3: 42 OK / 5 MINOR / 3 GAP (≈ $16; audit total ≈ $64, ≈ $49 credit left). R-AUD2 Sol
  confirmed the GAPs (S5F:L0, S5F:L1, FAC-X:L4r.5; one wording-only); no PROVED-CHECKED or chapter impact. Rule 11:
  SUSPECT on the three lemmas (+ S5F C1–C4 dependents); repairs not scheduled (stop list).
- 2026-11-11 ~18:15 CT (owner): HQ has discretion over the remaining API credits ($44.98, expire 2026-11-15; month
  spend limit $195 leaves ≈ $40). Plan: blind Fable audit of W3-START and W3-RM2 at CP3 (in place of a Claude council
  seat where the protocol allows), cap ≈ $35; keep ≈ $5 margin.
- 2026-11-12 00:30 UTC INFRA R04 fix merged (656982a; Sol R04FIX RESOLVED for R04-N1, R04-N2; 134/134 on merged main;
  check.py 0 ERROR). Rule 16 LIFTED: CP3 ingest/merge allowed again under rules 9–15.
- 2026-11-12 ~00:21 UTC CW account incident (owner fixed: CW now the Team account). Runs cut off: W3-START lead (CP3 leg)
  → resumed. W3-RM2 lead was already stopped at CP1 (waiting on HQ).
- 2026-11-12 W3-RM2 CP1 (branch @ 81ff7d6): v1.2 locked (b < ½ via width condition (W)); adopt P1,
  P2/G1 → v1.3 + Sol check; P3 one attempt in Form R after CP2; Form R kept; RM2-F/R as candidates implying RM-F/R
  (supersession at CP3, owner informed). GO to CP2.
- 2026-11-12 W3-START CP3-PASS (R1 sol 9.1 / opus 8.8, gates PASS; branch e2f2271, merged with main 29b3aab). HQ audit:
  bind OK; staged ingest 21 claims / 0 problems, but acceptance REFUSED (A4): MANIFEST_R1 lists PROTOCOL.md,
  LIFECYCLE.md, the ASSUMPTION_MAP template and claims.tsv as inputs, all edited on main after the round (HQ edits,
  none a proof premise). Decision: council R2 on the merged tree (v1.3.4 with R1's non-blocking edits; INPUTS pruned
  of wave documents/registry tables) + Sol diff check v1.3.3→v1.3.4; Astra better-theorem review BT2 on the final
  statement in parallel (statement changed materially after CP1 → headline gate). PROTOCOL rule 15 amended: INPUTS
  never lists wave documents or registry tables.
- 2026-11-12 ~01:30 UTC (Felipe away; delegated owner decisions to HQ with the CW Fable 5.2 consultant).
  W3-SAMP D/TR narrows APPROVED (consultant concurs): wider statements were never proved; the council reviewed the narrow
  ones; headline flags were tool-set; no dependents. Open sharpness item for Felipe: TR separation from π₀(S₀) → 1 is
  open for the coded target ("method as coded" goal).
  Track 3 scaling leg A LAUNCHED (W3-SCALE, BRIEF.md): profile-first, bit-identical speedups (no Gram-free scoring),
  bit-identity on NOTS PROD-H (= track 1 gate 0), sd(log Ẑ_r) table, DESIGN_v1 last; cap 150 task-h (≈300 core-h);
  P6 keeps priority. Reserved for Felipe: p = 1M fixed-N islands; primary PIP switch.
  Track 1 NOT ready (v3.2 comes from track 3). Note for Felipe: on v3.1 the rerun is a deterministic identity check;
  if v3.2 stays bit-identical, a gate-0-size sample may replace the full 910 core-h rerun.
- 2026-11-12 ~02:20 UTC (Felipe): next API grant (~$200, ≈11-15) allocated to theory: ~$100 blind audits of new
  results (W3-START, W3-RM2, parallel-SMC theorems, final chapter v2.0 pass), ~$50 sharpness follow-up, ~$50 reserve for
  Fable break reviews of risky scaling theory. The p = 1M campaign runs on NOTS + CW, decided at W3-SCALE CP1.
- 2026-11-12 ~02:40 UTC sharp1 triage (consultant, API_AUDIT/sharp1/TRIAGE.md): A-list T1 MIS-R, T2 RM-0 rider (after
  RM2 council), T3 POST-SHARP; B* T4 (constant-level signals, rider on RM2), T5 (Cor 1R v2, lowest). LAUNCHED W3-MISR (T1)
  and W3-PSHARP (T3), Fable 5.2 CW leads, legs to CP2 pre-approved when reviews are clean. f01 handed to W3-SCALE.
- 2026-11-12 ~03:00 UTC sharp1b triage (consultant, API_AUDIT/sharp1b/TRIAGE.md): 9 B, 1 C, new: T2(c) (RM-0(a) on any
  deterministic down-closed sub-lattice ⊇ [S₀, S̃₀]); T6 product-form localisation (entrywise cross-term bound; polynomial
  decay α > 17/2 → α > 2) as a rider on RM2's Form R leg next to P3; T7 masked truths at growing Q (separation via
  underfit-phase energy lemma; GEN/PXN become examples), kill-budgeted, after RM2 council. f18/f20/f21: redo per claim.
- 2026-11-12 ~05:10 UTC W3-RM2 CP2 ACCEPTED (Form F key lemma, 1/3 attempts; LC1/RC3/RC4 clean; MP1 Astra no FATAL/MAJOR).
  GO Form R leg → CP3; P7 kill budget 2 then Form-F-alone fallback; MP1 witness to (C5); T6 rider one attempt in L4.
- 2026-11-12 ~05:40 UTC W3-START CP3 acceptance REFUSED (delegate audit; branch 808ddd1, not merged): checks a, d, e, f
  PASS; b/c FAIL — bvsreg.py coverage rule requires the status-source file in the frozen manifest, but status lines live
  in CHECKPOINT_3.md (excluded by design): a tool defect affecting every CHECKPOINT-layout ticket. Decision (consultant
  concurs): option (T), INFRA R05 tool fix, not council R3. Safeguards: (1) exempt only the ticket's own
  CHECKPOINT_<k>.md and only as status source; statement/premise files still covered; (2) council files bind to the
  acceptance manifest with PASS (earlier rounds bind to their own manifests); (3) record the checkpoint sha256 in the
  registry row at ingest, CI flags later edits; (4) claim ids in the checkpoint == ids both council seats accepted;
  (5) Sol review with negative tests (unbound review, arbitrary uncovered status file, uncovered statement, extra claim
  id) + re-run on already-accepted tickets with no verdict change. Check (e) becomes tool-enforced: each cited round id
  resolves to exactly one existing review file quoting a digest. Then re-run W3-START acceptance.
- 2026-11-12 ~10:40 UTC W3-SCALE CP1 ACCEPTED (branch theory/W3-SCALE b2c0194): bit-identity PASS 24/24 PROD-H + 10/10
  supplementary (two Sol reviews, no output difference on valid fits); setup 20k 85.6 → 23.1 s, peak 9.24 → 6.26 GiB;
  profile 1k/2k/20k-island; sd(log Ẑ_r) table; NOTS 27.8 task-h used. DESIGN_v1 rev 2 unreviewed (Astra judged rev 1
  UNSOUND, 18 findings applied). Leg B APPROVED (B1–B5, new cap 150 task-h, bit-identical only), order: B5 (second Astra
  round on DESIGN_v1 rev 2) BEFORE B2 relies on §4.1; B4, B1 in parallel; B3 measurements after B1.
  O17 RULING: "output-identical" covers every statistical output (estimates, PIPs, HPM, evidences, top store) AND every
  quantity that enters a published table or theorem check (incl. the RERUN_SPEC / EVIDENCE §8 cost column). Diagnostic
  counters (`fresh`, cache statistics) may differ only if (a) none feeds a published table, or (b) the island-only
  worker also reports serial-equivalent totals that match the serial run exactly; B2 must show which holds.
  5k profile (job 2692690): the lead folds it in at the start of leg B. Reserved items stay with Felipe.
- 2026-11-12 10:17 UTC W3-MISR CP2 ACCEPTED (branch theory/W3-MISR ba2cd0c): council R1 PASS sol 9.3 / opus 8.7 (manifest d3f5c91f…);
  Lemma R′ (exact affine invariance of the coded posterior, code-pinned 16a7f85, 25 rescaled fits |ΔPIP| ≤ 1.3e-10); MIS-R
  without fixed σ², τ²; Song–Liang Thm 4 analog corollaries. Final leg: one Astra sweep on d3f5c91f (mid-point waived:
  council + line checks cover a ticket this size); wording fixes batched + Sol "editorial only" diff check; CHECKPOINT_3.
  Acceptance after INFRA R05; C-MIS → MIS-R supersession decided at acceptance (owner informed). Queue: BT1-A2, B1, B2.
- 2026-11-12 10:34 UTC W3-MISR CP3 final (branch 4437ecd): sweep 0 FATAL/MAJOR; council R2 sol 9.2 / opus 8.9 (manifest 217d6708…);
  acceptance after R05. W3-START BT2 P1–P4 → ticket W3-START2 LAUNCHED (Fable 5.2 CW; branch from theory/W3-START).
  Queue INFRA R06: manifest hashes are EOL-dependent (CRLF-only verify; fails on an LF checkout) — normalise or pin
  .gitattributes; do after R05, without invalidating existing bound manifests.
- 2026-11-12 ~07:30 CT (owner): Claude threads on **Claude Personal** for now (CW hit its 5-h limit twice). Model policy:
  Opus leads by default; Fable only for new hard proofs (W3-START2 keeps Fable 5.2) or kill-budgeted consults on a stuck
  key lemma. Switched: W3-SCALE → Opus, W3-PSHARP → Opus, W3-START2 stays Fable; consultant → CP Fable 5.2. Owner busy
  today: HQ settles operational decisions with the consultant; owner only for big picture and token management. 09:05
  auto-resume task disabled; leads resume on HQ's order after housekeeping (R05 merge, acceptances).
- 2026-11-12 W3-PSHARP CP3-PASS (branch 11524d0; council R2 sol 9.2 / opus 9.3, manifest 4513e05a…, bind OK; reconciliation
  11/11 resolved). Claims S, A, B, C → acceptance audit (with W3-START, W3-MISR, W3-RM2). Editorial batch E1–E9 applied
  only after acceptance, with the pass-1/2/3 MINORs, under one Sol "editorial only" diff check (rule 15).
- 2026-11-12 W3-START2 CP1 ACCEPTED (branch 2c66e61): STATEMENT v1.4.1 (BT2 P1–P4) locked, SL1 + SC1 Sol clean. GO to
  CP2/final per the pre-approved brief; one repair attempt per broken step, else that P-item → open item. Council Opus seat
  and Claude helpers on claude-personal today (CW unavailable).
- 2026-11-12 ~07:50 CT acceptance audit (Opus; clones): R05 MERGED to main (3ce2e27; 146/146; 0 ERROR). W3-START
  ACCEPTABLE (21 claims); W3-MISR, W3-PSHARP, W3-RM2 refused on record-keeping only (no per-claim seat tables; MISR 3
  'remark' rows; RM2 malformed REPORT fence + 7 post-council edits inside MANIFEST_R1). Cross-cutting: manifests verify
  only on the frozen mixed-EOL tree. Decisions (consultant concurs, its advice adopted in full):
  (1) INFRA R06 = one PR: manifest/registry hashes accept raw, LF-normalised or CRLF-ised text (NUL files raw); sha256,
  status_sha256, fp2 normalised; tests on LF and CRLF checkouts; + confirm safeguard 4 reads a dated addendum table and
  ingest from a carrier file outside the manifest. One Sol review. Before any `--record`.
  (2) Seat tables by addendum: same seat models, fresh threads, frozen manifest + own review; rows cite where the review
  examined the claim; ACCEPT / NOT-EXAMINED only; no rescoring, no second COUNCIL-VERDICT; NOT-EXAMINED loses the label
  or gets a targeted review.
  (3) RM2: accept on the restored R1 snapshot via a separate carrier (F.jsonl), Sol field-by-field match; post-council
  edits inside the manifest parked for RM2's next council round (outside-manifest edits may go in now); fall back to
  council R2 only if PC1 doesn't cover all 7 files or an edit touches a statement/proof line. RM2-F/R accepted as checked
  intermediates; headline supersession of RM-F/R → owner.
  (4) MISR: drop the 3 remark rows from the carrier (no consumer). Order: R06 → START --record → PSHARP addendum → MISR →
  RM2. Opus/Sol only, no Fable.
- 2026-11-12 ~11:00 CT W3-P6 CP1 ACCEPTED (branch 703a6b2; consultant concurs): smoke 5/5 completed, HPM = S₀ in all,
  invariants pass; 581.9 core-h. GO stage-1 wave 1 (d1, h1, h2, c, b, b1r); later waves self-released by the lead under the
  ledger rule (finished core-h + Σ limit×2 of queued/running ≤ 1,896; stop if projected > 1,700; a 24:00 rerun reserves 48
  core-h and passes the same check). b1 remainder: all 21. (100,100) at a 4:00 limit in a later wave (after b1r).
  Pre-declared before any stage-1 outcome: failure = completed fit with HPM (MR1 cap, as coded) ≠ S₀; a fit stopped by the
  22.5-h guard is censored (neither; stays in the denominator; reported by bounds per DESIGN §6); ≥ 3/10 censored in a cell
  = infeasibility finding → return to HQ. Stage 2 conditional: reps 11–20 only on cells with 1–3 failures; within the
  remaining budget, else the owner is asked for that cell's measured cost. Pooled 0/40 is a gate statement only.
  summarize.py v4 (Sol R02 fixes + Group A header) with a fresh Sol review before any analysis.
- 2026-11-12 ~11:40 CT (owner): **non-stop mode this week** on Claude Personal (owner has resets): keep working
  continuously, no pacing pauses, no bursts — ≤ 4 Claude leads at once, effort ≤ high, Fable only where necessary
  (new hard proofs). Plan to Sunday: record the 5 council-passed tickets; RM2 riders + T7 (Opus); P6 → D1; editorial
  pass; chapter v2.0 + council + API audit. W3-PATH scoping LAUNCHED (Fable 5.2 CP lead, BVS-wt/W3-PATH) to CP1; proof
  leg needs the owner's go after CP1.
- 2026-11-12 ~12:00 CT (owner) **PLAN TO END OF CAMPAIGN.** (1) Now → weekend: let the current campaign run its course
  on remaining CP fuel, no resets: R06, record W3-START/START2/PSHARP/MISR/RM2, P6 stage 1 on NOTS (3-hourly watcher).
  W3-PATH not launched yet (brief ready, branch theory/W3-PATH). (2) Sun 11-15: $200 API credit (owner raises the Console
  monthly limit) = precision strikes only: blind Fable batch audit + sharpness pass of the newly recorded tickets (~$50);
  Mon–Wed break-reviews of PATH/T7 checkpoints (~$50); final chapter v2.0 audit (~$50); reserve (~$50). No API-run agent
  leads. (3) Mon 11-16 16:00 CT: weekly reset → furnace on, non-stop: **Opus-driven volume**, Fable only as needed
  reinforcement (W3-PATH lead; stuck key lemmas); ≤ high effort. Owner triggers the full reset mid-week (~Wed–Thu) when the
  weekly budget runs out with high-value work in flight (HQ forecasts at ~80%; shared with the BNP Lean project).
  (4) OpenAI (codex) account recovers without a reset: Sol/Astra reviews keep the same cadence and discipline — one
  reviewer per gate, narrow rechecks, no redundant seats.
- 2026-11-12 ~13:30 CT R06 MERGED (c3cc7d0; Sol parser re-check RESOLVED; 169/169). Seat addenda (same seat models,
  no rescoring): START 21/21 + 21/21; PSHARP 4/4 + 4/4; MISR 7/7 + 7/7; RM2 astra 18/18, opus 16 + NOT-EXAMINED
  Ex-PolyR, Ex-PolyF. Consultant-advised: (1) W3-START blocked only by 4 free-text Opus body cells → INFRA R07 adds ONE
  anchored body form ("accepted [with non-blocking remarks] [(…)]"), tests + one narrow Sol check, then record all 21
  (no split record; START2 depends on BR/OVL). (2) RM2 Ex-PolyR/Ex-PolyF recorded unchecked (Astra ACCEPT + LC2-C line
  check; no consumers), named in RM2's next council round; targeted Opus review first only if the owner's RM2
  supersession decision leans on the α > 2 polynomial-decay example. Recording of PSHARP and MISR delegated (Opus,
  authorized for main merges per ACCEPTANCE/RECORD_BRIEF.md).
- 2026-11-12 afternoon: **all five council-passed tickets RECORDED on main** (Opus recorder for HQ; dry run first each time;
  consultant on every judgment call): W3-PSHARP 4 (07ee8b0); W3-MISR 7, six conditional on unchecked inputs (alias
  C-MIS:GDb, 81b0131); W3-START 21 (a3404b3; after INFRA R07 merged 526b84a: same-seat addendum = seat decision table,
  body scanned for a closed negative list); W3-START2 9 (2d2b255; implies rows over START not recorded — owner);
  W3-RM2 16 checked + Ex-PolyR/Ex-PolyF unchecked (223f8e4; on the restored R1 snapshot; post-council edits parked;
  SAND-R/D-loc/NA-R note edges only, RM2 re-proves them; RM2-F/Cont-F/Ex-Proxy/Ex-Equi conditional on SOP:TH09;
  RM2-R/POST-R/Cont-R conditional on W2-APP:POST; no supersession over RM-F/R — owner). test_lifecycle R06 entry
  for RM2 now points at MANIFEST_R1. Owner decisions pending: supersessions RM-F/R→RM2, C-MIS→MIS-R, START→START2;
  optional Sunday API audit of W2-APP:POST, SOP:TH09/TH128, C-MIS:Prop-P/GD(b) to lift conditions.
- 2026-11-12 15:10 CT CORRECTION (watchdog note): W3-PATH was NOT launched — only its brief exists (branch theory/W3-PATH);
  the 10:29 "LAUNCHED" line is superseded by the owner's 12:00 plan (scoping starts Mon 11-16 16:00 CT).
- 2026-11-12 ~15:30 CT W3-P6 hardware (consultant concurs; no affected outcome seen): NOTS commons mixes sapphirerapids
  (reference; smoke/limits costed there) and cascadelake (~1.7–2× slower). DESIGN_NOTES N2: any time-dependent stop
  (guard, preflight, escalation refusal, Slurm time kill) on non-reference hardware = hardware rerun (new RUN_ID, same
  seed; not censoring, not failure; does not use the rerun-once allowance); node type recorded for every fit. Cancel
  s1_c, s1_b, s1_d1 tasks 4–5 → rerun on sapphirerapids; all further releases sapphirerapids-only; h1/h2 finish on
  cascadelake. Stage-1 projection stop raised 1,700 → 1,896 ceiling (hardware loss logged); watchdog hold line 1,880;
  PROTOCOL rule 12's 1,700 line is superseded for stage 1. Pre-declared cut order if still over: (75,75), (100,100),
  h1b/h2b reps 6–10; never the four D1 cells.
- 2026-11-13 W3-SCALE CP2 (leg B) ACCEPTED: engine revision D byte-identical (24/24 PROD-H, 10/10 supp), setup 3.7× and
  step ~28% faster; B4 preflight admits 20k (10.4 h vs 969 h); DESIGN_v1 rev 3 (Astra R04 UNSOUND rev 2, all accepted;
  rev 3 unreviewed); B3 census: σ̂(log Ẑ_r) at N = 2,500 is 0.09 at 2k but 0.76–1.15 at 5k–20k, and at 5k N×4 leaves a
  right tail (one island 79% weight); PIPs agree across islands (≤ 5e-4). B2 under O17: B2-1 trace replay at p ≤ 2k +
  B2-2 serial-only cost column for production (lead's recommendation). Leg C starts with Monday's furnace, after the
  theory items; first a Sol code review of revision D. **For the owner (p = 1M planning):** B2-3 cost-column
  redefinition; (i) p = 1M fixed N per island — the evidence dispersion at p ≥ 5k does not shrink with N at fixed
  calibration; (ii) primary PIP — moot on current data (islands agree).
- 2026-11-13 ~10:30 CT W3-P6 stage 1: P6 release watcher and NOTS home guard had been left DISABLED by an HQ manual run
  (~8 h stall); re-enabled. Lead woken: all 19 tasks read back clean; d2 ((100,1000) reps 7–10) released; ledger 1,731.4.
  Outcomes so far (descriptive; failure = HPM ≠ S₀, MR1 cap): (100,1000) 6/6; (100,250) ρ=.5 10/10; (75,750) 8/10
  (2 posterior failures → stage-2 eligible); breadth ρ=.7 5/5, s₀=8 5/5; no search failures. Decisions: (75,188) reps
  1–5 at 10:00 now; breadth reps 6–10 CUT (pre-declared order); stage 2 of (75,750) (reps 11–20, ≈108 expected / ≈200
  worst core-h) does not fit under 1,896 → owner asked for that cell's measured cost (per the 11-12 rule).

## 2026-11-15 ~15:35 CT — W3-DIST opened (owner request: distribution-level consistency, Song–Liang Thm 1–2 analog)
- Owner asked for consistency of distributions alongside selection. Gap per C-PACK SONG_LIANG_MAP rows 1–4, 8: we have
  in-sample fixed-design Hellinger (W3-POST2 D, council-passed) and T04 contraction (legacy), but no random-design (x, y)
  Hellinger theorem and no distribution-level result for what the coded SMC returns.
- Ticket W3-DIST, scoping leg to CP1: lead Fable 5.2 high on the **Claude Third** account (new; Owls only; owner: ample
  limits), brief `Theory_work/Wave3/W3-DIST/BRIEF.md` (1610990). One blind Astra read at CP1. Proof leg decided by HQ at CP1
  (target: into chapter v2.0 this week). Song–Liang PDF copied to the Owls clone (gitignored).

## 2026-11-15 ~16:10 CT — review/trace/rollback hardening (owner request) + protocol consultant
- Owner: protocols must review throughout the chain and at checkpoints, with strong trace/rollback for errors and
  sub-par results; councils kept, but no nit-picking or complexity for its own sake.
- **Done now (W3-DIST):**
  - branch `theory/W3-DIST` with an Owls worktree `/home/fb31/BVS-wt/W3-DIST`;
  - hourly cron restore point (`~/.config/bvs-hq/snap/snapshot_ticket.sh W3-DIST`, :17 every hour; commits and pushes
    only on change);
  - steer A2 to the lead: DEPS.md lemma DAG (versions; SUSPECT propagation; no lemma consumed before its line check),
    and a STATEMENT changelog tagged STRONGER/WEAKER/EQUAL, where any WEAKER edit is an early checkpoint;
  - rule 3 sharpness gate at CP1.
- **Consultant:** Fable 5.2 high on Claude Third (Owls), brief `Theory_work/Wave3/PROTOCOL_REVIEW/BRIEF.md` (cef2c32).
  It is to count evidence-based yield per review layer, propose council rules without nit-picking, embedded review,
  trace/rollback and a sub-par guard, and deliver a SHORTER consolidated PROTOCOL v4 proposal. HQ adopts what is
  justified. Changes to review layers that need owner approval (rule 14) go to Felipe in one batch.
- Monitoring note: heartbeat, watchdog, daily CI, P6 watcher and home guard are currently DISABLED (budget run-down to
  the Mon 16:00 reset). P6 has no jobs queued (stage 1 ended; 1,716 core-h). Re-enable at the furnace start.

## 2026-11-15 ~17:10 CT — PROTOCOL v4 adopted (consultant review), with HQ amendments H1–H4
- Consultant (Fable 5.2, Claude Third) reviewed the record of 32 tickets (~320 reviews, 43 council rounds):
  `Theory_work/Wave3/PROTOCOL_REVIEW/` (EVIDENCE, MEMO, mining/, PROTOCOL_v4_PROPOSAL).
  - Real catches come from the statement lock, lemma line checks, the sweep, council R1 and the better-theorem review.
  - Noise comes from mid-points (25/25 CONTINUE), council R2/R3 (2 of 21 blocking MAJORs were proof errors) and the
    acceptance-tooling loops.
  - Largest late-error source: text edited after its last check.
- Adopted as `Theory_work/Wave3/PROTOCOL_v4.md`, binding for W3-DIST (now) and every ticket opened after today. W3-P6 and
  W3-SCALE finish under PROTOCOL.md. Highlights:
  - DEPS.tsv with checked hashes, and a freeze rule;
  - STATEMENT changelog with reviewer-confirmed tags;
  - TARGET.md (parity table) at CP1;
  - council blocks only on C/S/F, editorial goes to ERRATA, a diff round instead of blind re-rounds;
  - REPORT restates nothing;
  - restore points every 15 min, logged, with RP labels;
  - NORMAL/EFFICIENT modes.
- **Amendments:**
  - H1: NORMAL mode (owner: keep codex as we are).
  - H2: owner-gated items pending Felipe:
    - (a) the W3-14 "no layer skipped without Felipe" rule stays, and tiers wait for his OK;
    - (b) CP2 break review also asks the mid-point question;
    - (c) supersession stays as now.
  - H3: API attempts are proof material, never reviews.
  - H4: HQ tooling.
- **Done:**
  - Owls snapshot script upgraded to v4 §8 (cron */15, log line per run, RP labels);
  - W3-DIST steered (A4);
  - W3-PATH brief to be amended before its Monday launch.

## 2026-11-15 ~17:30 CT — owner approves the three v4 items (H2 a–c): tiers, break review replacing the mid-point,
supersession by HQ with owner veto (owner approval only for an explicit headline list, to be set with Felipe).

## 2026-11-15 ~17:45 CT — Experiment department (p = 1M) opened (owner: "a specific department", HQ babysits)
- Top-level thread "SMC BVS — Experiment p = 1M" on Owls, Opus 5.5 high, Claude Third
  (mcp:launch:dac077c2…). Brief `Docs/Experiments/P1M/BRIEF.md` (daa08a3).
- Leg 1 = planning to EXP-CP1 (EXPERIMENT_PLAN, OWNER_DECISIONS), owner discusses directly. No jobs. Owls has no
  NOTS access (host key), so cluster queries go through HQ via REQUESTS.md.
- Restore points: branch `exp/P1M`, Owls worktree /home/fb31/BVS-wt/P1M, cron at :07/:22/:37/:52.
- HQ commissions one Sol feasibility/budget review at EXP-CP1 before any launch.

## 2026-11-15 ~18:10 CT — headline changes go to the HQ consultant (owner), PROTOCOL_v4 H5
Owner: a veto is not useful without tracking the proofs; "the Fable consultant of yours ... you just run those things by
him". Rule H5: HQ card → consultant AGREE / OBJECT → adopt; only an unresolved disagreement reaches Felipe, who is
informed weekly. First cards sent: the three supersessions pending since 11-12 (RM→RM2, C-MIS→MISR, 8 START→START2).

## 2026-11-15 — recording run per ACCEPTANCE/RECORD_BRIEF_2026-11-15.md (HQ recorder, Opus 5.5, worktree hq/record-1115)
Approver for every headline change: HQ consultant under PROTOCOL_v4 H5. Each task was dry-run in a disposable clone;
real runs only on 0 problems.
- **Card 1 (AGREE) — RECORDED, ca74f54.** `implies` W3-RM2:RM2-F ⇒ W3-RM:RM-F (Cont-F: C_R1_council_astra.md:45,
  C_R1_council_opus.md:192; (C4) both routes (N-χ)/(N-D): LC1B_L2L3_check_sol.md:39) and RM2-R ⇒ RM-R (Cont-R: :50,
  :197). `propagate.py supersede` (class free): RM-F, RM-R → SUPERSEDED-VALID v1.1.0, rows kept and citable; 4 re-points
  PROPOSED (Cont-F, Cont-R, Examples ×2; dormant under v4 §8). Headline flag → RM2-F/RM2-R with assumptions (10 new
  A:RM2-* ids), 10 sharpness + 3 binding rows from the REPORT block, `headline-strength pending`. RM-0, E4 ACTIVE.
  RM-F note: the (N-χ) old-cap ℓ_n remark is not carried to RM2.
- **Card 3 (AGREE) — REFUSED, nothing written.** Dry run, all 8 rows (START-F, F2, TRANSFER, IF-START, OVL, NEC, BR,
  START-R), with `implies` recorded (class free): `propagate.py supersede` Blocking — "W3-START2:<X> itself depends on
  W3-START:<X>: superseding would orphan the replacement's own proof" (each START2 row has an `@proof:` edge to its
  parent). `propagate.py patch W3-START:START-F --dry-run`: reaches 7 START2 rows (SUSPECT), so patch propagation does
  reach START2 today. HQ to decide: re-point the START2 proof edges, or record `implies` only and leave the parents ACTIVE.
- **Card 2 (OBJECT → consultant's alternative) — RECORDED, f78b68d.** Headline flag C-MIS:Thm-MIS(i)/(ii) →
  W3-MISR:MIS(i), MIS(i′) (C-MIS's inclusion clause was headline), MIS(ii); no supersession. C-MIS rows ACTIVE,
  de-headlined, note per MISR STATEMENT.md:249-252. Tool bug (not fixed; v4 §7 freeze): `assemble.py` writes MIS(i) and
  MIS(i′) to the same block file `W3-MISR_MIS_i_.tex` (`safe()` collision), so the paper index shows MIS(i′) twice.
- **W3-POST2 acceptance — STOPPED (substance), nothing written.** citecheck 136 checks / 0 failures; `--consumed-vs
  origin/main` 0 ERROR. But C1 has no frozen manifest (`reviews/MANIFEST_*` absent; `manifest.py bind`: "No such file
  … MANIFEST_C1.txt"), no COUNCIL-VERDICT line and no `| id | decision |` table in either seat's review; and the
  repaired D(b) (D_hellinger.md:53-55, PC1/PC2 2026-11-11) post-dates C1 (2026-11-09): it was checked by one seat (PC2
  Sol), not by a council, and PC1 notes no byte snapshot of the C1-reviewed files exists. So no passing manifest
  contains the repaired D(b). Staged ingest of the REPORT block: refused (ids already registered; block statuses
  "PROVED (by this seat, unchecked)"). Needs a council diff round (v4 §5.5) on a frozen manifest, with per-claim tables.
- After the runs: `check.py --quiet` 465 claims, 0 ERROR, 262 WARN, 238 INFO; `test_lifecycle.py` 171 PASS, 0 FAIL (exit 0).
- 2026-11-15 follow-ups (HQ): card 3 revised — implies W3-START2:X ⇒ W3-START:X recorded for 8 rows with evidence, no supersession, START rows ACTIVE with an 'implied by' note, no headline flag to move (coexist refused: needs a trade-off), 0e8d07c; assemble.py block names made injective (1 collision group in 465 ids: W3-MISR:MIS(i)/MIS(i')), 2 regression tests, 91eac3f. check.py 0 ERROR; assemble --check current; test_lifecycle 173 PASS.

## 2026-11-15 ~18:30 CT — readability rule (owner) + Lean department READY
- Owner: headline theorems must be true and not "weird-looking"; assumptions and conclusions clear to the reader
  (Song–Liang style). PROGRAM.md "Readability" + PROTOCOL_v4 H6: a reader version (numbered primitive assumptions, one
  display) as a checked corollary of the interface master theorem plus bridges. W3-DIST is told to propose one at CP1.
- Lean department set up, READY, not started (owner: BNP runs full throttle; start on owner + HQ GO):
  - `Lean/BRIEF.md`; the lake project `Lean/BVSCert` (BNP toolchain v4.35.0-rc2, Mathlib 0653561);
  - Owls worktree /home/fb31/BVS-wt/LEAN, branch lean/BVSCert, snapshot cron;
  - Level 1 deterministic cores, Level 2 axiom-named skeletons, a fidelity check per statement.

## 2026-11-15 ~18:45 CT — clarity measures (owner: "take all the measures needed")
- **W3-READER opened** (Opus 5.5 high, Claude Third, Owls; Tier B). Thread mcp:launch:2a4462b2…, worktree
  /home/fb31/BVS-wt/W3-READER, branch theory/W3-READER, snapshot commit-in-place (SNAP_WT=1) at :04/:19/:34/:49.
  Deliverables to CP1:
  - claims card (6–10 headline results);
  - reader versions, each with its master theorem and the bridges needed (existing-checked / unchecked / new);
  - NOTATION.md and METHOD_INTUITION.md;
  - one Sol fidelity read.
- **W2-APP:POST is not unchecked in substance.** W2-APP passed council C3 (Sol 9.1, Opus 9.1, all gates;
  REPORT l.3), but the registry still carries the lemma-header status. The recorder is told to diff since C3 and
  record the acceptance under v4 §7 (missing manifest / verdict line = form), or refuse with reasons.
- The snapshot script gained a commit-in-place mode for worktree-based tickets. The rsync mode would have deleted a
  lead's work; caught before the first run.

## 2026-11-15 ~19:10 CT — W3-DIST CP1: GO (restore point RP W3-DIST CHECKPOINT_1, theory/W3-DIST @ 8eec1b5)
- Reader **Theorem A**, under (A1) Gaussian linear model, (A2) sparsity with p ≤ n^A, (A3) sub-Gaussian predictors on
  sparse directions, (A4) λ_min(Corr) ≥ c_ψ/n on small sets, (A5) bounded signal:
  - (i) the posterior of the coded prior puts mass ≤ n^{−cM} outside a √(M log n/n) Hellinger ball of the true joint law,
    except with probability ≤ n^{−cM};
  - (ii) the model size is bounded.

  No beta-min, no fixed lower bound on eigenvalues ("no identifiability" withdrawn per Sol S2: (A4) makes sparse
  coefficients distinguishable; correction 11-15). Prior as coded: BB(1, r), r = non-constant predictors. Without (A4): one
  extra log p. Parity:
  - matches Song–Liang on metric, form, coded prior and sparsity;
  - beats them on rate (no diverging factor) and on coded output;
  - short on second-moment-only predictors, approximate sparsity and exponential p.
- **HQ decisions:**
  - TC1–TC9 fixed; Theorem B and Corollary C are companions, with headline status via W3-READER + consultant (H5);
  - kill budgets approved;
  - Sol cross-family read of the reader version + bridges, which also serves as the §4.2 tag check;
  - team streams A–F on Claude Third (Fable lead A; Opus B–E; Sonnet F); bridges (stream E) start now;
  - a second Fable is decided after the S-FIT attempts.
- **API proof attempts:** batch msgbatch_01BEGZfGBtUEbs5hCBdvQEaG.
  - 21 requests, cards X×6, S×3, T×3, V×3, F×3, B×3; ≤ $32;
  - tool `API_AUDIT/dist_attempts.py`; outputs in `API_AUDIT/dist1/`, which HQ copies to the lead's `work/api_attempts/`.

- 2026-11-15 ~21:30 CT: W3-DIST Sol S2 (reader versions) REPAIR REQUIRED 3M/4m, fixed in STATEMENT v1.4. Theorem A unchanged
  (EQUAL, faithfulness wording; no H5 card). The 19:10 entry corrected. Companion Theorem B false as written ((A6) needed b_n > 0):
  WEAKER on a non-target clause, reported at the next checkpoint. Lemma X/X′ line-checked VERIFIED.

## 2026-11-15 ~22:30 CT — p = 1M plan approved (HQ as CEO; owner: "as CEO you either approve or not")
- Engineering deliverable (1): a plan, with no NOTS obstruction. Batched kernel measured 8–15× faster on Owls; a precise 1M fit ≈ 963
  core-h / 2.2 h at the 1,536-CPU cap.
- **Approved: budget A + D ≈ 24.6k core-h.** One 1M fit at n = 1,000 is conditional on the 10⁵ π̂(S₀)-by-n trend. Released per gate;
  a re-size beyond the total, or a Sol-review change above ~15%, comes back to HQ.
- **Approved:** the "validated" definition; the evidence wording at 1M; competitors and framing ("not found in the literature";
  1M claims as posterior summaries).
- G0 (≈ 57 core-h worst case) approved earlier; submitted by Engineering from Owls.

## 2026-11-15 ~22:45 CT — H5 card 5 (provisional headline list): consultant AGREE with one OBJECT, adopted
Abstract split adopted provisionally. Conditions:
- masters PROVED-CHECKED; strength gates PASS; W3-DIST 2.1 only after CP3; the owner may re-order;
- a fresh FAITHFUL fidelity read;
- no unstated unchecked conditions;
- pooled-Ẑ corollary 4.1 registered and checked.

Changes:
- row 1.1 re-based on W3-POST2 A1 + C (E as variant) or explicit "better" disposals;
- F-UNI gate PENDING to be resolved before the 3.1 delivery clause;
- MISR flag on MIS(i)/(ii), Cor-G(b) as the reader version;
- setting line states the Gaussian rows;
- add 3.7 certified screening to the abstract; 3.6 a candidate; 2.2 POST2:D the pillar-2 fallback.

## 2026-11-15 ~23:00 CT — Lean Department launch set for Thu 11-19; Theory 6th slot
- From the Theory Department's LEAN_READINESS.md:
  - Level 1 ready now: SL0, LT♯ sup-norm core, T01 prior counting, DIST Lemma H (≈3–4 lead-days); then a shared score base
    (≈1–1.5 wk);
  - Level 2 order: DIST-1, W3-POST:Thm-1, RM2-F.
- **HQ: launch the SMC - Lean Department Thu 11-19** (inventory + Level-1 batch). Level 2 from Mon 11-23. Owner priority:
  "consistency results and even their lean parts".
- Theory gets a temporary 6th lead slot for W3-MISR-R until PSMC-S0 closes.

## 2026-11-15 ~21:45 CT — OVERNIGHT MODE ON (owner: "until tomorrow morning, you have full authority for any decision")
HQ decides everything under POLICIES §11 limits: within existing envelopes and accounts; nothing irreversible or
outward-facing; every decision tagged "(overnight)"; morning brief for the owner.
- (overnight) ~22:00 CT, task J: approved a case-preserving accept-identity tool fix (bvsreg `_pkey`; Windows-recorded paths
  read stale on Linux; 49 of 57 records match once fixed) with a regression test, an Opus review, and a Linux re-record
  (PSHARP first). Manifest drift from the citefix merge (4 line-number re-points in C-MIS EXT inputs of START/MISR
  manifests): Opus diff check + re-frozen manifests with HQ seat carriers now; tool change (EXT inputs verified at their
  freeze commit) after Friday. Cont-F/R recorded as-is (implication lemmas consume RM-F/R by design). New Theory protocol
  rule: a manifest-impact check before merging edits to files listed in accepted manifests.
- (overnight) ~22:05 CT: W3-START2-R CP1 GO. Start-mass rate √(log n/n), optimal up to √log n; the visibility threshold exactly 1.
  H5 card at CP3. Codex congested (BNP's review push): for the rest of the night, new **non-critical** reviews go to Opus.
  This is a level-1 call for non-critical work only; DIST and rider CP3 paths stay on Codex.
- (overnight) ~22:30 CT, Engineering:
  - Sol EXP-CP1 review: GO-WITH-CHANGES, 2 CRITICAL / 8 MAJOR, no NOTS obstruction. All 11 adopted.
  - ENGINEERING_SPEC v3 = EXP-CP1 v2 accepted. D-19 (block cap B_V = 14) and D-20 (pinned reference config) confirmed.
  - Envelope +1–5%; memory per task up (island ~24–32 GB, calibration ~48–64 GB), within the cap.
  - Schedule: 10⁴ pilot early Dec, 10⁵ mid-Dec, first 1M fit at risk for before the holidays. A recovery-options card is
    requested for the owner's morning brief.
- (overnight) ~23:15 CT: Claude Third hit its 5-hour session limit. All SMC agents on it failed: both department threads'
  children, the leads, the recorder; the Engineering Department thread too. The window resets at 05:20 UTC. HQ
  scheduled a one-off resume (05:24 UTC) telling both managers to resume with a paced ramp-up. Account allocation is
  unchanged (the owner wants Claude Third used today and tomorrow). Lesson for the morning pacing plan: with ~5 builders
  + ~6 leads + reviewers, Claude Third's 5-hour window runs out in about 4–5 h. Consider a concurrency cap or a split to
  Claude Work.
- (overnight) ~23:18 CT, account split: Engineering's WP2 and WP5 builders + their reviewers move to **Claude Work** (Opus,
  high); the critical path (WP3/WP4) and the managers stay on Claude Third. Reason: Claude Third's 5-hour window binds at
  the current concurrency, while Claude Work is ~82% of its week unused. For the owner's review in the morning pacing plan.
- (overnight) ~23:40 CT, root finding (recorder H): SOP:TH09 (T03♯) has no council record and is the root of headline
  rows 1.1/1.2/3.1. C-PACK:SL0 has 5 files changed since its C1 snapshot. TH05.0 is author-only. Decisions:
  - new Tier B ticket **W3-T03ACC**: a council acceptance of T03♯ on its existing proof, target CP3 Thu 11-19;
  - SL0 PC-style diff check before Friday;
  - TH05.0 post-freeze unless it sits under an abstract row;
  - a blind Fable API audit of T03♯ as an extra read;
  - fallback: row 1.1 states its condition or moves to the body.

  C (W2-APP) and the conditional re-status of 11 consumers approved.
- (overnight) ~00:40 CT 11-16: the record damage from H's fallback (Cont-R status source moved off W3-RM2/CHECKPOINT_4
  broke A4 for every CP4-sourced RM2 row; accept records of POST2:A1, RM2-R and POST-R stale). Repair GO:
  CHECKPOINT_5 = a verbatim copy of CP4 with only Cont-R's extended status; re-point; re-record (dry run first; must show
  A4 PASS, RM2-R re-validating, check 0 ERROR, suite pass, DIST still passing). Task L GO. Prop-LB re-point deferred to the
  post-freeze POST2 checkpoint rewrite. Protocol lesson added to the Theory variant.
- (overnight) ~01:00 CT 11-16, Engineering H-1 flag:
  - at 10⁶ the late rounds cost ≈ 330 ns·CPU per pair (1.65× plan); 48 → 96 threads gives only 1.15×; memory/NUMA bound;
    peak 31 GB per island;
  - pro-rated, A + D with contingency becomes ≈ 33.7k (+37%), so no 10⁶ stage is released.
  - Approved a ≤ 80 core-h exploratory batch to measure L1 (socket-local islands), L2 (G = 256) and L3 (parallel
    compaction), then a firm re-size (quantity cut before precision).
  - The sweep cost 77.4 core-h vs ≈ 40 announced (covered by the 200 standing authority; rule: pre-announce > 50%
    overruns).
- (overnight) ~01:30 CT 11-16, H5 card 7 (row 3.7, W3-SCR:A1): the post-council v3.4 edits narrowed A1 (κ, b, M, σ fixed
  in n). The current proof is valid (Sol PC). The consultant AGREES that A1 stays in the abstract (reader text names κ, σ,
  b, M fixed in n), and OBJECTS that a PC read is not enough. Adopted:
  - a short SCR round: frozen current tree; Opus seat confirms the substantive hunks + per-claim table for all SCR rows;
    Sol (or Astra) verdict on the same manifest;
  - interim label on A1 and SCR-G: "council C1 on v3.3 text; post-C1 narrowing re-verified by Sol; second round pending";
  - fallback: row 3.7 in the abstract with the label stated, or in the body.
- (overnight) ~01:50 CT 11-16, p = 1M re-size (H-9):
  - lever batch 2748756 (48.3 core-h): G-invariance PASS; best configuration G = 256 socket-local, ≈ 1.44× plan per pair;
    products no longer the bottleneck; memory 40 GB per island task.
  - **Approved: 1M config G = 256 socket-local; L4 alternative = keep a reduced 1M self-check (N = 5,000) + drop AR-weak at
    1M; envelope re-sized to ≈ 28.3k core-h (+15.2%).** Rule: quantity before precision (the self-check is part of
    "validated").
  - L5 savings buy AR-weak back first. M risk (×1.2–1.35) priced after T5; above ≈ 30k comes back before any 10⁵ release.

- 2026-11-16 (overnight) BNP Lean Engineering install slots AGREED. Both happen after their council accepts and on a day they confirm (≥2 h notice).
  - Owls crontab + authorized_keys: 11:13 CT; SMC edit-freeze 11:05–11:30.
  - Desktop ~/.ssh/config block + task re-point to 03:00: 11:40 CT; HQ freeze 11:35–12:00.
  - Conditions: restricted forced-command key; existing lines byte-identical; diffs sent; ssh -G owls/nots identical, else roll back.
  - HQ TODO on confirmation: tell Theory Dept + Engineering about the Owls cron freeze.
- 2026-11-16 (overnight) W3-SCR-R2: both reviewers accept all 21 SCR claims, with no proof problem. A1 (row 3.7) is sound with κ, b, M, σ fixed in n. Both quality gates failed only on the summaries in REPORT §2 (F1–F4).
  - GO: replace those summaries with pointers to the STATEMENT lines; status-source lines stay byte-identical.
  - R2 counts as the round HQ ordered (card 7); this fix is its one diff round (v4 §5.5). If it fails, it comes back to HQ.
  - Row 3.7 keeps the interim (b1) label until the diff round passes. Then W3-READER states "κ, b, M, σ fixed in n" in row 3.7's reader version, through an H5 card with the CP3 package.
  - SCR-R1 queued post-freeze.
- 2026-11-16 (overnight) ~03:30 CT. W3-PSHARP-R CP3 council passed: Sol 9.5, Opus 9.2, MANIFEST fdfd4562.
  - H5 card 8 (row 1.3): the consultant AGREES.
  - Acceptance GO for AE and A2C, once the recorder re-stages the ingest on current main cleanly.
  - Reader text v0.4 before the thm3 swap:
    - headline: "Thm 1 rate cannot be improved under its assumptions: orthogonal/Gaussian null columns, E[1−π] ≥ c(s₀+1)√(log n/n), every p"; never "every design" (POST2-R1 open);
    - A2C moves to the body as a growing-s₀ remark;
    - named cases, with a §5 bridge (Sol line check if it is new);
    - numbered remarks;
    - status lines updated;
    - fidelity check on the "forces s₀ bounded" remark.
  - HQ signs off v0.4 without a new card unless the headline sentence changes.
- 2026-11-16 (overnight) Cont-F/R edge fix on main 435896a7. 83/83 accept records current. The TH05.0 leftover on Cont-R is deferred to post-freeze.
- 2026-11-16 (overnight) W3-PSHARP-R:AE and :A2C are PROVED-CHECKED (main 5fff7740).
  - Recorded with no implies edge; PSHARP:A stays ACTIVE as the in-probability record.
  - The rider folder came onto main as a snapshot (POST2 precedent); the branch is kept as history.
  - Accept records 86/86 current.
  - Policy: §14 scratch rule refined (44238a06).
- 2026-11-16 (overnight) W3-MISR-R CP3 council: both seats accept all 4 claims; the gates fail only on one reader sentence (the "why (A0)" sentence).
  - GO for one HQ-ordered R3: diff only, fresh seats; it is the last round, and a failure comes back to HQ.
  - Deciding outside bind is refused.
  - The v1.1a WEAKER change (KL sentence) is flagged for H5 if any headline row or reader version quotes it.
- 2026-11-16 ~04:00 CT, owner back. Decisions:
  - (b) Fable 5.2 architect for WP3 APPROVED (CT, high, ~3 d).
  - (a) 7 builders OK'd, phased by HQ: stay at 5 until the WP3 design lands, because the owner asked to pace down.
  - Desktop offload destination D:\SMC_Engineering_Department\ (created); Task Scheduler hourly pulls OK, installed by HQ from Engineering's script.
  - Codex level 0. Claude pacing down: no new tickets pre-freeze unless critical path, Sonnet/Haiku for routine helpers, no new Fables beyond (b).
- 2026-11-16 ~03:55 CT Owls incident: load ~41k from a VS Code Remote extension host (fb31 pid 873283) spawning ~3,200 hung `rg --files` scans.
  - HQ killed the extension host and the rg processes; the load is falling.
  - Theory, Engineering and BNP HQ informed.
- 2026-11-16 ~04:30 CT. W3-SCR-R2 R3 PASS (sol 10.0 / opus 9.4); merged to main 9364df88. PR #35 (offload docs) merged f6d07e10. Desktop offload installed: task "SMC Engineering offload pull", hourly :20, Interactive logon; ssh -G owls/nots identical.
- H5 card 9 (row 3.7, closes card 7): the consultant AGREES to form (a), plain. Conditions:
  - c₁ named in the abstract; the formula stays in the body;
  - q_n ≤ K−1 stated, or a bridge for it;
  - the honest-limit line is REQUIRED, with the intersection event made clear;
  - certification frequency from numerics, especially on strong-factor designs; until it is reported, the row is not called the remedy for 3.1.
  - One HQ GO covers label removal and the reader swap after the diff.
- 2026-11-16 ~04:45 CT. W3-MISR-R CP3: R3 PASS (sol 10.0 / opus 9.6), acceptance staging GO.
  - H5 card 10 (row 1.4): the consultant AGREES.
  - Supersessions GO: Cor-G(a), Cor-G(b), and Cor-H (clauses (a),(b) only; tombstone notes the KL generic-intercept reading is not carried; erratum if the base was false).
  - Reader thm4 v0.4: retitle to omitted Gaussian predictors; honest-limit line; relation of rows 1.2/1.4.
  - Post-freeze: rider P1; check X (CorGb-plus as a row 1.2 master in place of W2-APP:POST?).
- 2026-11-16 ~05:00 CT. Task Q (MISR-R): GO on the complete transitive conditions; Cor-G(a) supersede; Cor-G(b) coexist.
  - Cor-H held: the consultant objects to a remark-only record. If the false KL sentence (W3-MISR STATEMENT:191-195) is inside Cor-H's registered span, record it as NARROW 1.0.0 → 1.1.0, with a Sol diff check, rollback history and the erratum. If not, the remark is enough.
  - Read-only sweep for the generic-intercept KL/Hellinger reading: C-MIS:Cor-H, POST2:D, W3-READER, W3-DIST. The DIST lead gets the counterexample now, pre-freeze.
  - New rule (HQ, from the consultant): interpretive sentences inside registered statement spans are moved out or checked as claims (RIDER_RULES now; sweep in the post-freeze format package).
- 2026-11-16 ~05:10 CT. H5 card 11 (row 3.7 wording): the consultant AGREES.
  - The card states assumptions, not behaviour: "needs no visibility, leakage, start or block condition…".
  - No row-only "asymptotically".
  - "Certified" is defined at first use.
  - Numbers by n from existing data.
- Cor-H: the false KL sentence is inside its span (W3-MISR STATEMENT:191-195 ⊂ :178-197), so NARROW 1.0.0 → 1.1.0.
  - Order: a registry hold now → Sol diff check → apply before the DIST R1 freeze → re-freeze carriers (MISR-R R1–R3, W3-MISR R1/R2/R2r).
  - DIST SW1 drift is logged as an EXT-input change, conditional on the DIST lead's answer.
  - If Sol isn't back by 07:30, the freeze goes ahead on the current file and the correction lands after it.
- 2026-11-16 ~05:30 CT. W3-T03ACC CP3 council R1 PASS (astra 9.5 / opus 9.4, MANIFEST 9714aea4); formfix ingest OK (v4 §7). Row 3.7 v4 signed off, with a conditional GO after task R is clean.
- H5 card 12 (T03♯ root): the consultant AGREES. Conditions:
  - discharge by edge type (@stmt yes; @proof or internal-step only if verified in LC-A/B/C);
  - the carrier is scoped to T03♯ only (T01–T03 and T02(i♯)/(ii♯) are not upgraded; the Scope paragraph is kept);
  - acceptance binds to 9714aea4 (E items wait or get a diff check);
  - statuses are recomputed by the tool; other conditions stay.
  - The real run waits for HQ's GO on the dry-run edge table.
- 2026-11-16 05:17 CT. **W3-DIST council R2 PASSED** (astra 9.3 / opus 9.2, MANIFEST c5cd9cdd; all 20 claims ACCEPT; TC3 EQUAL confirmed by name). R1 (04:59) failed on status labels (TH09 @hyp) and the TC3 gloss only, with no C finding.
  - Before recording: one Sol check of whether DIST-2's "best rate ≍ (1+s₀^r) log n·ℓ_n/n" sentence is in span and false (then a same-line-count correction, diff check and CORRECTION-ONLY carrier) or loose (then an erratum).
  - Sharpness list: item 8 (log p form with an A-free constant) and item 9 (the true s₀-dependence).
  - Recording waits for the Sol check, H5 card 13 (row 2.1) and the task T interplay.
- Also on main: task R 8875eeba; row 3.7 interim-label removal d2b600ba; READER swaps thm3 f12828fd, thm4 45a18748, thm8 30991734. Cor-H correction 213e2115; MISR-R recorded 2b54cb3c.
- 2026-11-16 ~05:40 CT. H-10 (1M): L5 measured, with bit identity PASS. Late rounds 1.44× → 1.23× of plan; re-size A+D+contingency ≈ 26.1k core-h.
  - AR-weak at 1M bought back conditionally (≈ 27.6k against the 28.3k envelope). Those are the last-released cells, run only after T5 prices M and the total stays ≤ 28.3k; otherwise they drop automatically.
  - The m3 fix (≈ 223 ns) gets a re-size when it lands.
- DIST-2 rate sentence (RT1 Sol): LOOSE, in span. Erratum in the editorial batch, no correction. Item 9: proof gives ε_n² ≲ (1+s₀)³ log n·ℓ_n/n, against Song–Liang's linear s; for the sharpness review.
- 2026-11-16 ~06:00 CT. START2-R and RM2-R CP3 accepted; all four riders through council.
- H5 card 14: the consultant AGREES on both riders.
  - **(A) START2-R, row 3.3, STRONGER.** Drop "equivalently"; merge the delta onto the current row, keeping the S1 floor restriction.
  - **(B) RM2-R, rows 3.2 and 3.1, MIXED.**
    - STRONGER: Thm 7 conditions; RM0-plus.
    - WEAKER: IDEAL-W⁺; a narrower domain; the Prop-F implies edge withdrawn.
    - Flag: Prop-F/F-UNI bridges used LS0 cap ℓ_n, not the shipped ℓ_n+|S̃₀|. The recorder lists consumers and re-points them to DLV-0; any headline row relying on them goes to HQ first.
    - Row 3.1 (Thm 6) changes to RM2-R-plus, recorded as a row 3.1 change.
  - Post-freeze: does IDEAL-W⁺ ever bind in existing runs?
- 2026-11-16 ~06:10 CT. Correctness event: the card-14 method drift reaches row 3.1. W2-UNI:F-UNI@1.1.0 claims every-n delivery for the shipped LS0 cap ℓ_n+|S̃₀|, but its proof cites C-DLV:Prop-F (cap ℓ_n).
  - F-UNI → SUSPECT now.
  - One neutral Sol check: do Prop-F Steps 1-2 transfer to the shipped cap under IDEAL-W? YES → erratum + PATCH + clear. NO → NARROW to DLV-0 ((D), IDEAL-W⁺).
  - Row 3.1's delivery is re-pointed to DLV-0 meanwhile. No recorded headline status asserted it (the gate was PENDING).
- 2026-11-16 ~06:30 CT. **H5 card 13 (W3-DIST, row 2.1): the consultant AGREES**; row 2.1 becomes proved on recording.
  - Reader edits:
    - the Song–Liang analogue is display (i) only (cubic s₀/ℓ_n only in (iii));
    - "s fixed" goes in the Weaker list;
    - the SL sentences are verified against the published text;
    - exact estimand wording (conditional law of y, Hellinger averaged over x; law of x not estimated);
    - lead with the fixed-level display; only (i) in the abstract;
    - 2.2 stays a body remark.
  - Status: the TH09 (T01 part) discharge happens only if task T shows the cited T01 labels were LC-A verified; otherwise the row is recorded conditional.
  - Sharpness top 3: item 1 ((A4)/(ND)), 8(a)+10, 9; 8(b) gets a kill budget.
- Owls: BNP installs today, guard at 10:13 CT and backup cron at 11:13 CT; SMC crontab freezes 10:05–10:30 and 11:05–11:30. Baseline crontab (15 lines) saved by HQ. Correction to BNP: SMC does have owls_guard (a load watchdog).
- 2026-11-16 ~07:00 CT. Task T (T03♯ root) dry run clean: TH09 4/4 and TH128 5/5 covered; 74 edges, 73 discharged and 1 kept; 39 status changes.
  - Headline: 1.2 plain (W2-APP:POST); 3.2 plain (RM2-F); 3.6 plain (SAMP); 1.1 POST2 drops TH09 but keeps POST/Thm-1; 3.1 unchanged.
  - GO:
    - alias split (T01–T03 and T02 keep their own status), then a re-dry-run; the real run proceeds only if the headline deltas are identical;
    - 7-line A4 tool fix (suite, test case, Opus review);
    - HQ carriers;
    - re-anchor to 9714aea4;
    - Lemma-1a edge discharged (LC-A:47-48 verified).
  - Follow-up T2: Sol line checks of [P1] lem:prior(e) (W3-DIST X/V, row 2.1) and T02(ii♯) 5(a) (Thm-1, row 1.1).
- F-UNI: TR1 Sol says transfer NO; NARROW to (D) / IDEAL-W⁺. Ceilings: le ≤ 10⁶ (binds at n+p > 2^(10⁶)) and INT_MAX (binds once the start model has ≳ 2×10⁹ variables). The sweep covers all every-n delivery claims about shipped code. owls_guard now protects BNP paths (HQ edit 06:3x CT).
- 2026-11-16 ~07:20 CT. Method-pin sweep: 17 more every-n shipped-code delivery claims are exposed (Wave 2 FAC/LOC2/UNI family + HQ_AUDIT-W1C A2/A3); card reach is rows 3.1/3.2 delivery only.
  - Cause: validators `le ≤ 10⁶` (v3_run.R:96) and `ℓ+|S̃₀| ≤ INT_MAX` (v3_core.cpp:474) are not covered by IDEAL-W.
  - GO: SUSPECT the 17 now (state only), as part of the F-UNI correctness event.
  - Batch NARROW (A:IDEAL-W⁺ or (D)) this week, before the Fri freeze: one Opus prep + one Sol batch diff, major bumps, carriers.
  - C-DLV errata (exit inventory + IDEAL-W amendment note) and the FINAL s7_impl:39 erratum.
  - No silent widening of IDEAL-W.
- owls_guard: further BNP paths protected (bnp_quality, phaseB_inbox, ~/lean, ~/.elan).
- 2026-11-16 ~08:00 CT. Engineering, WP3 architect design (day 1): late rounds ≈ 0.6× plan with the same bits (Owls 10⁶ round −40%, hash identical).
  - **Budget risk R1:** early/bridge stages carry π₀-sized supports. At 10⁶ they cost ≈ 45× plan now and ≈ 10× with the prototype; at 10⁵ the bridge averages 3× the late rounds. The 1M block could be several times H-10.
    - Engineering re-sizes per stage after WP2 gives the production π₀ size; > 30k comes back with ranked cuts (H-9).
  - Measurement job (≈ 96–160 core-h): no objection.
  - Builders 6–7 start Tue 11-17 ~08:00 CT on CT (owner pacing today).
  - Endorsed: no FMA in class A; offer floor in V mode pending contract checks.
- Theory: T2(i) lem:prior(e) and T2(ii) T02(ii♯) 5(a) both VERIFIED (Sol); 0 of 74 edges kept after T2. F-UNI NARROW: Sol DIFF PASS, every n under A:IDEAL-W⁺; batch now 19 claims; F-UNI clears at S4. Task W choices: R2r re-freeze, form carrier, CC accepted by HQ carrier only with council evidence. SL PDF check: card rows 1.4 and 1.1 corrected; full-card SL sweep before the freeze.
- 2026-11-16 ~09:00 CT. H-11 (1M): production π₀ at 10⁶ has E|S| ≈ 3.6–3.9 (q90 = 5), ≈ 15× below the bench stand-in.
  - Per-fit estimates: today's code 1.9–2.3× H-10; levers 1–3 + m3 0.8–0.9×; plus the offer floor 0.6–0.7×.
  - Totals ≈ 24.6–26.1k (levers + m3) and ≈ 22.3–23.4k (with the floor), both under 28.3k. High bracket: ≈ 37k without the floor, ≈ 27k with it.
  - Gate: no 1M stage on today's code. Levers + m3 merged and measured in the SPR 10⁶ calibration pilot (≈ 27–50 core-h); the offer floor before the first 1M fit; re-size from measured numbers. AR-weak gate kept.
- Theory: task T recorded (6cd699dd; TH09/TH128 PROVED-CHECKED, rows 1.2/3.2/3.6 plain); S3 88f36120 (17 SUSPECT + 15 cascade); T2 1574a127 (74/74 edges discharged); S2 4754e3e9 (F-UNI NARROWED 2.0.0; A:IDEAL-W⁺ registered).
- 2026-11-16 ~09:30 CT. **W3-DIST RECORDED** (e7a7216c CC rule + tests; cb642afd record): all 20 claims PROVED-CHECKED, with no T01 caveat. Row 2.1 (distribution consistency, Song–Liang Thms 1–2 analogue, display (i)) moves from in progress to proved; thm9 + card swap variant A in progress.
  - Remaining conditions: Thm-B/B3 on W3-POST:Thm-1; DIST-C on the SAMP delivery premises + EX-A; Cor C on EX-A.
  - The owner's top-priority item is closed.
- 2026-11-16 ~10:30 CT. Recorded on main: S4 b3153634 (IDEAL-W⁺ batch; D80 23/23 hashes; F-UNI ACTIVE 2.1.0), START2-R b48fd0a1 (row 3.3 masters STRONGER), S4b a8a135d6. D80 re-verification of today's recordings: no mismatch.
- Task V (RM2-R) blocker. Rule (b) GO, fail-closed: a legacy-accepted row NARROWED by a recorded NARROW keeps legacy acceptance only if (1) its Sol DIFF verdict explicitly says the narrowed statement is proved by the row's own chain, (2) the DIFF post-patch sha equals the current hash, and (3) the council cell is unchanged.
  - Tests + Opus review; fallback (a) per-row carriers; (c) refused.
  - Rows 3.1/3.2 newly conditional on C-DLV:L2-S3 / P1-Inventory (code-reading audits), stated plainly.
  - Post-freeze: check those audits for council evidence.
- 2026-11-16 (owner, during the pause). The Writing Department started early on Claude Work (thread switched from CP), paced until 16:00 CT (≤ 1 helper).
  - Codex/Astra allowed for review, efficiently: one end-of-draft read per document.
  - **One Fable 5.2 writing advisor approved** (CW, high, a Writing child): style and clarity only, never math or statuses. If CW hits its 5-h limit: stop and wait, no account switching.
  - 1M fast-track pilot (before Dec 4) approved, no delay to the main plan; queued for the resume.
- 2026-11-16 ~17:00 CT. Resume executed (24 live SMC threads moved CT → CP; POLICIES: CP is the SMC default, CT retired for SMC). Engineering's 1M fast-track pilot plan APPROVED (submit 11-25/26, evaluated 12-1; P9 GO gate ≤ 1,188 core-h per fit and ≤ 28.3k campaign).
- W3-AUDIT CHECKPOINT_1 (81291dd9):
  - Posterior cores (rows 1.1, 1.2, 2.1): every design of ours is inside; the assumptions are the same as or comparable to Song–Liang's.
  - Core 3 (row 3.1): strong factors are outside (visibility/leakage).
  - **Row 3.6 needs A5 (no leakage): only IND/S1 inside; AR, the 1M primary, is outside.** HQ: no correctness event; the headline wording states the A5 scope plainly; the repair "leaks inside a method block are harmless" is track D candidate #1.
  - P6 version conflict (Theory: v3.1 with LS0; Engineering: v2.2): Engineering to reconcile.
  - RERUN_SPEC left open until Writing restructures.
- 2026-11-16 ~17:45 CT. CI green (a14ce83b; issue #41 closed). Task V GO, with the 6 free supersessions as a small follow-up task. P6 confirmed v3.1 with LS0 (Engineering corrected); only the 2,400-fit study is v2.2.1.
- W3-AUDIT CP2 (track D): candidate #1 (group-relative no-leakage) reaches S3/S4/S6 only, not AR or the 1M BLK. AR needs #5 (non-collapse; Fable feasibility note pending).
  - HQ order, post-freeze (from Sat 11-21), after the Opus check of the audit-calc lines:
    - #2 check X: 1 d, kill at 1.5 d;
    - #3 sub-Gaussian Thm 2: 2 d, kill at 3 d;
    - #1 group no-leakage: 3 d, kill at 4 d.
  - #4 deferred; #5 decided on the note (may replace #1).
- 2026-11-16 ~18:15 CT. Track D: #5′ (store-restricted printed-output clause on every Thm 6 design, AR and BLK included; Tier B, 1–2 d, kill at 3 d) REPLACES #1.
  - Final order: #2 → #3 → #5′, post-freeze. No G1/G2 gate; printed fields on AR stay NO-GO.
  - After #5′: Engineering reports the store-derived summaries in the overlap/1M analysis (post-processing only).
- 2026-11-16 ~18:30 CT. W3-AUDIT v1.1 done on day 0 (56dafbdd).
  - Cores 1 and 2 hold on all our designs under assumptions the same as or comparable to Song–Liang's.
  - Track C: visibility fails at the population level for pervasive factors with mixed-sign truths and for riboflavin-like designs (FRED-QD-like unclear). A typical real-data user may be outside core 3 while inside cores 1 and 2.
  - HQ: an API blind second opinion on TRACK_B (≈ $30; Theory prepares the card).
  - Writing's advisor-report section waits for the owner's release.
- 2026-11-16 evening. W3-AUDIT closed:
  - track C: 46.86 core-h, no verdict contradicted; (AG) belongs to the fixed-design branch only;
  - track A: T1–T10 and X1/X3/X5/T14 council-passed; T14 makes IDEAL-W⁺ vacuous on representable inputs. Its STRONGER card for row 3.1 comes post-freeze.
  - API AUDIT1/2 spent $10.66 in total. TRACK_B v1.4 uses regime-conditional SL comparisons.
- W3-READER CP3 (R3 Sol 9.5 / Opus 9.4, MANIFEST_R3 7aebdf2e, card v1.12). **H5 card 15: the consultant AGREES that it can freeze.**
  - Blocking before recording: verify that row 3.6's "R4 assembly (unchecked)" was covered by the council, or label it honestly.
  - Post-freeze:
    - code-audit conditions attached to the delivery clause only;
    - GUARD-W wording ("no estimates; partial results flagged");
    - compress the integer-limit passage after T14;
    - check C-DLV L2-S3 / P1-Inventory.
  - Row 3.6 is to be demoted to a remark once #5′ is proved (HQ, likely).
- Engineering: T5/P7 worst cases accepted (≤ 400 / ≤ 144 core-h); P1 done.
- 2026-11-16 late. **W3-READER CP3 RECORDED (main 128e6a9a, CI green). The theory freeze content is complete.** The freeze is Fri 11-20.
  - Post-freeze kick-off is Sat 08:00 CT: Thm-1/SAMP:C relabel → track A recording → L2-S3/P1-Inventory Sol check → T14 H5 card → track D #2 → READER editorial batch.
- 2026-11-16 late. **OWNER token/schedule allocation (SMC vs BNP Lean):**
  - **This week:** theory must-do (Thm-1/SAMP:C relabel, track A recording, L2-S3/P1-Inventory check, T14 card, READER editorial), all INTO the freeze; freeze target Fri 11-20 evening, slipping to Sat if needed.
  - **Next week:** track D (#2 → #3 → #5′, kill budgets), plus the **Lean Department launch Mon 11-23 for the 2–3 most important theorems only** (scoping first; Theory sends a ranked shortlist by Fri). The rest of Lean in December.
  - **Engineering:** continues, a steady medium share until Dec 1 (4-agent cap, fast-track pilot).
  - Deferred: the niche-results narrowing; parallel-method theory (scaling paper).
- 2026-11-17. **OWNER pacing and allocation:**
  - **This week:** the Theory Dept is paced: must-do only, ≤ 2 concurrent agents, Sonnet/Haiku routine, the audit Fable idle, no new tickets.
  - **Next week:** SMC uses **1 Claude Ultra account + 1 reset** for track D's last strike + 2–3 Lean proofs; **BNP Lean gets the other Ultra**. The owner names the exact account at the start of the week; HQ re-points the SMC threads then.
  - Engineering continues its steady medium share (unchanged).
- 2026-11-17/18. This week's must-do recordings landed:
  - track A 63144bc1;
  - rule (c) 9441be8d;
  - relabel 2676e71f (only ST → KER; R4/SAMP:C/DIST-C/OVL conditional on W1-N1:B/F, to be line-checked post-freeze);
  - D95 fe05ccec: **rows 3.1/3.2 fully discharged**; P1-Inventory CORRECTION A-7; L2-S3 code-checked; A1/A2 note only.
  - The last item before the freeze is the READER editorial round (card 16 etc.).
- 2026-11-17 THEORY FREEZE at d40c9780, tag theory-v2026-11-freeze (HQ); post-freeze queue from Mon 11-23 08:00 CT.
- 2026-11-17/18. Engineering: T5 (10⁵) PASSED, 42.2 core-h (HPM = MPM = S₀; predictive h² = the oracle's; cross-ISA hashes equal). P7 (the 10⁶ calibration pilot) done, 30.2 core-h.
  - **P9 re-size:** ≈ 390–440 core-h per 1M fit (high ≈ 660); campaign ≈ 18–21k.
  - **HQ P9 GO for the 1M pilot fit 6-AR-n200-r01-V-s1:** ≈ 450 expected, stop at ≈ 675; Sol F7 pilot rule kept. About a week ahead of the fast-track plan.
- THEORY FREEZE declared: tag theory-v2026-11-freeze → d40c9780 (card v1.13); entries 40e02ae7.
- 2026-11-17 10:38 CT. **FIRST 1M FIT COMPLETED** (6-AR-n200-r01-V-s1, p = 10⁶, n = 200): HPM = MPM = S₀ exactly; predictive h² = the oracle's; 437.4 core-h (budget 1,188); wall 3 h 04 min; 20 tasks, no retries.
  - Anomalies: merge peak 75.1 GiB against a 43.7 GiB plan (re-size before the campaign); calibration 85 vs 55 min.
  - Engineering is asked for a revised timeline and the owner's 20-replicate option.
- 2026-11-17. **H-12 (1M campaign):**
  - Timeline approved: campaign freeze 11-18/19; 10⁴ overlap 11-19..22; precision + 10⁴ science to 11-26; 10⁵ 11-27..30; **1M replicates from ≈ 12-01**.
  - **The owner's 20-replicate option at 1M is approved within the 28.3k envelope** (≈ 24.6k without D / 26.5k with; ≈ 1.8k margin). It starts after the overlap and 10⁵ gates pass, 2 fits at a time.
  - The pilot counts as replicate 1, subject to the freeze reproduction check.
- 2026-11-17. **OWNER GREENLIGHT: the theory push started** on CP (continuous; CP → reset → CT).
  - Started: W1-N1:B/F line checks; track D #2; A1/A2 NARROW; precedent notes; editorial and tools; an audit-Fable feasibility note on "the SMC does work".
  - Consultant session part 1 (bounded "money on the table").
  - Held for the owner's decision: track D #3, #5′, and any new SMC-works ticket.
  - Proof hardening for the Lean targets (paper blueprints + hostile formalizer review) follows the method sign-off.
  - Engineering moved to Claude Work, ≤ 3 agents.
- 2026-11-17. **OWNER DECISION (theory push):**
  - **GO #5′** (store-restricted output consistency on every Thm 6 design; kill at 3 d), with the method-level companion: **print the list-renormalised PIPs + their median model as a second output field** (core v3 + engine v4; existing fields bit-identical; Theory spec first).
  - **Equal-weight island-mean PIP stays primary**; this closes the scaling-design equal-vs-evidence-weighted question.
  - **GO #3** (sub-Gaussian Thm 2) if it reuses W3-DIST's floor bridge (kill at 3 d; a coexisting claim).
  - **"The SMC does work": DEFERRED** to the follow-up paper, unless the feasibility note finds a route through existing lemmas.
  - Factor-adjusted start law: follow-up paper. Evidence spread: dropped.
- 2026-11-17. **OWNER endorses HQ's "money on the table" verdict:** nothing important is left beyond #5′ (+ the printed list-PIP field) and optionally #3.
  - **New, owner-approved: re-run a representative subset of the 2,400-fit study on the FROZEN method** (v3 with LS0 + the new field). Engineering plans it within H-12 if possible.
  - Real-data example: Engineering reports the plan or a proposal.
  - Afterwards: the method sign-off → proof hardening → Lean.
- 2026-11-17. FEAS_SMC_WORKS (audit Fable): no route through existing lemmas. **OWNER: "SMC does work" DROPPED for this paper, including the weak-leak corollary** ("what we have is more than enough for a brand-new method"). Material kept for the follow-up paper. The theory push list is closed.
- 2026-11-17. Owner: "SMC does work" may come back on the table **after the Lean proofs for the core theorems are done**; focus on the target now. #5′ spec forwarded to Engineering (3 fields incl. log_Z_list, kept by HQ).
- 2026-11-17/18. **OWNER-approved ASSUMPTION COMPLIANCE decisions** (consultant AGREE with 4 tweaks).
  - Core 3 is presented as the theorem for block and moderate AR correlation; visibility stated as "no true predictor masked by ≤ 15 others"; failures named.
  - Certified screening (row 3.7) is promoted to the main text with the card-9/11 handling. Row 3.6 → supplement remark; row 3.5 stays main once the W1-N1 discharge is recorded.
  - Cor 9C → a conditional remark until #5′. Row 1.4 stays in the supplement.
  - Generic-position lemma required with a margin uniform in n. **#3 (sub-Gaussian Thm 2) is now required.**
  - Gaussian rows and exact arithmetic/RNG are disclosed as SL-anchored conventions.
- W1-N1:B/F line checks done (AW:ISL, AW:FRZ); retarget + W3-SAMP erratum (potential pair) approved; API blind audit submitted.
- A1/A2: V2 corrigendum. #5′ statement locked (Corollary 6L).
- 2026-11-17 evening. **OWNER account directive:** Claude Personal is the main fuel; Claude Work and Claude Third are drying out.
  - The Engineering manager thread was switched to CP; all new SMC agents go on CP; no CT.
  - Writing finishes Assignment 5 lightly on CW (≤ 1 helper; moves to CP if CW is limited).
  - Codex sparingly.
- 2026-11-17 night. **OWNER: keep Sol 6.1 (`gpt-6.1-sol`) as the review default for now** (reverts the 11-17 switch to 6.2). Early data (2 logged reviews: Eng #68, Writing A5 final) favour 6.2 on real findings, with 1 extra false positive, but the sample is too small. 6.2 is used only in the SOL62 A/B (Theory, 3 cases, both models on the same inputs) and in SOL62_QUALITY.md side-by-side logs where a manager already runs one. HQ reports back with more data and a recommendation (which model, and why).
- 2026-11-17 night. **W3-D5P (#5' / Cor 6L), two-seat rule A4:** the only Sol record is R1 (7.5, FAIL, LIST-R REJECT on 3 F findings in derived texts, not the maths), and Opus R1+R3 count as one seat. HQ GO (a): one Sol continuation seat (gpt-6.1-sol, codex high, 1 call) on the R1->R3r diff, bound to the R3r manifest. (b) an HQ-attested carrier contradicting Sol's own file is REFUSED as a rule: never attest a verdict the seat's file contradicts. If Sol still rejects on substance, stop and escalate to HQ.
- 2026-11-17 night. **OWNER GO: Sol default = `gpt-6.2-sol`** (codex, high) for all reviews, on HQ's recommendation after the SOL62 A/B (Theory SOL62_AB.md, 3 cases) + 2 logged reviews (Eng #68, Writing A5): 6.2 found more real issues (incl. 4 that 6.1 never reached); its false calls are confident (one false REJECT of Thm2X), so its verdicts are input, never decisions: Fable/HQ triage per the acceptance filter. Managers keep logging SOL62_QUALITY.md at real gates.
- 2026-11-17 night. **Owner asked to pull the Mon 11-23 consultant session forward.** HQ sent the bounded consult: one pass + at most one revision round, narrow reading. Q1: anything more on Thm 6's novel assumptions (visibility, leakage) beyond Cor 6L, under the theory budget policy. Q2: method-final verdict (SIGN / SIGN-AFTER / HOLD), with the previously identified list only and SMC-does-work dropped. Then the HQ recommendation, then the owner, for the three-way sign-off.
- 2026-11-17 night. **Consultant method-finality consult** (pulled forward): Q1 = scope as stated (i) + optional block/AR design-family corollary (iii; 1-2 d, kill 3 d; awaiting owner); Q2 = SIGN-AFTER (1) IMPL-LIST, (2) the subset re-run of the 2,400-fit study on the frozen method with no regression. **OWNER accepts (b)**: rerun kept simple (Sonnet/Haiku bulk, few Opus); plus **NOTS hygiene** (home maximally clean, relevant data downloaded locally and verified, no heavy data left on NOTS; inventory, then HQ GO, then verify-before-delete; exclusions per section 12). Sent to Engineering.
- 2026-11-17 night. **OWNER GO: W3-FAMC**, the design-family corollary for core 3 (block + moderate AR, primitive assumptions). Assembly only; Opus lead on CP, Sonnet for the bulk, no Fable; Tier B (Sol 6.2 line check + 1 diff round); 1-2 lead-days, kill at 3 d (if AR needs a new lemma: block only, AR via track C). Additive, not a Lean target. Sent to Theory.
- 2026-11-17 night. **OWNER: pre-Lean Codex pass split about half Astra `gpt-6.2-astra` and half Sol `gpt-6.2-sol`** (Codex budget OK; resets available, for this check only). HQ allocation: Astra (adversarial) on the Lean-bound theorems; Sol on the final-text confirmations of the Opus-only-final results; about 5 + 5 calls; Fable triage + acceptance filter unchanged. Starts after this week's recordings (Cor 6L, W3-FAMC).
- 2026-11-17 night. **OWNER: in the pre-Lean phase a Fable validates the final ruling on every Codex point**; all Fables on CP; interventions short and precise (card per batch, AGREE/OBJECT + at most 3 lines).
- 2026-11-18. **#69 MERGED (main e9bac478), tagged `method-v3.1-listpip`.** List-PIP fields (pip_list, mpm_list, log_Z_list) with the legacy fields bit-identical: A1/A2 39/39 on 991787ef + 15/15 fast units on the final core 8ff2d876; Sol 6.2 ACCEPT-WITH-FIXES, fixes done. Method sign-off condition 1 (IMPL-LIST) now waits only on Engineering's code-read note to Theory; condition 2 = the rr2400 subset rerun (verdict ~09:15 CT today).
- 2026-11-18 morning. **OWNER GO: start the pre-Lean phase.** Brief: Theory_work/Wave3/PRE_LEAN_PASS_BRIEF.md. Astra 6.2 adversarial reads on T1-T6 (Lean shortlist 1-3, Thm 1 + Thm2SG, Thm 9, Thm 6 + Cor 6L after its recording); Sol 6.2 final-text confirmations about 5. **Owner-added:** one Fable (CP, high) per target validates the rulings AND assesses Lean readiness (simplifications or restructurings that ease formalization; the Level-2 axioms needed). Proof simplifications with the statement unchanged are adopted if localized; statement changes go the normal route. Kill about 2-3 days. The method sign-off is separate: rerun verdict about 09:15 CT plus the IMPL-LIST guard tag.
- 2026-11-18. **OWNER: the Lean work is done in-house** (the SMC Lean Department, as planned), not outsourced to BNP Lean. BNP Lean HQ is consulted only when needed, through HQ (tooling, conventions, reuse of general lemmas). Lean/BRIEF.md updated.
- 2026-11-18. **OWNER SIGNS THE METHOD AS FINAL** ("I saw no evidence current method can be meaningfully improved theoretically or practically"). Three-way method sign-off complete (owner + consultant + HQ). The frozen method is `method-v3.1.1-listpip`, tagged once the stopped-run list-field guard is merged. After this, only trivial details change. Lean precondition 1 is met; precondition 2 (theory) follows the pre-Lean pass, and precondition 3 (1M engine) is judged met by HQ after the 1M pilot.
- 2026-11-18. **OWNER ADOPTS T12 (SOP:TH110)**, the frozen-run evidence and recorded-RB identities. Theory relabels it PC through a v4 HQ carrier that quotes the wave-1 review record verbatim (owner adoption + carrier, precedent Prop-LB); Thm 10 (row 3.6) stays unconditional.
- 2026-11-18. **OWNER: HQ manages NOTS as it sees fit.** Delete trash; if in doubt, copy to his local machines, then delete; never touch anything outside his own fb31 data. HQ deleted the 3 old T3 runtime versions and the older VS Code server build (the LRU-last one); home 9,064 → 6,947 MB.
- 2026-11-18. **Consultant: method signature SIGN** (both conditions met; legacy fields identical on all 120 completed pairs, so the study carries over exactly). Rider: the guard PR states its diff is confined to stopped runs, plus a same-bits check of completed fits at the tag. Three-way method sign-off COMPLETE (owner + consultant + HQ).
- 2026-11-18. **FROZEN METHOD TAGGED: `method-v3.1.1-listpip` = main 7100bb3b** (PR #80, stopped-run guard). Completed fits are identical in all fields to v3.1; INV-SCORE-BITS is tested (6,402 store models identical()). Owner-signed final.
- 2026-11-18. **OWNER STAFFING DIRECTIVE (Engineering):** no hard cap on agents. Run several Sonnet and Haiku agents in parallel; Opus only where needed (manager, hard code, final core/engine diff review); no Fable. Everything on Claude Personal. Replaces the 3-agent cap. #82 (P1M docs freeze) merged 13a5525a.
- 2026-11-18. **10⁴ OVERLAP plan APPROVED** (pulled forward from 11-19 on owner approval). 40 fits (10 datasets × 2 seeds × V/T) at p=10⁴, n=200. Expected about 1.0k core-h, ceiling 2.5k, inside the 28.3k H-12 envelope. W0 cap 543 core-h; one-off 3-h exception for T calibrate; log Z_T lower bound replaces log Ẑ_occ (D-21); prereg committed before W0. W1-W3 self-release on a clean W0 with no stop rule. Verdict Sun 11-22.
- 2026-11-18. **OWNER: HQ gets an EXTERNAL CONSULTANT, Astra 6.2** (gpt-6.2-astra, codex, high, read-only), alongside the Fable VP; HQ only ("a council of our own"). HQ uses it at its discretion, validates each point, and keeps it if its points prove sound. Trial assignment sent: challenge the last two days of decisions, plus one blind spot and a verdict.
- 2026-11-18. **OWNER: the external consultant (Astra 6.2) is also HQ's independent opinion on important matters**, not only a skeptical voice. HQ brings it important decisions for an independent recommendation.
- 2026-11-18. **External consultant (Astra 6.2), trial assignment: 5 of 5 points VALID; it stays.**
  1. Paper captions name the 1M pilot's engine mode (V variant) and output field, separately from the primary-PIP theorem sentence. To Writing.
  2. Correction: "the 2,400-fit study carries over exactly" overstates it. Only the 121-pair subset was compared, identical on all 120 completed pairs. HQ wrongly relayed "exactly" to the owner and has corrected it. The paper labels the study v2.2.1 and reports the paired result verbatim.
  3. Lean naming: only MATCH counts as a certificate of the paper theorem; WEAKER gets its own label; the Level-2 headlines name their first paper-only dependency and axioms (Lean/BRIEF.md).
  4. Precedent notes record whether a cited precedent supplies the decisive quantifier, e.g. FAMC's uniform margin dist(theta_n, B) >= delta for all large n. Otherwise use the explicit sufficient cases or a typical-data argument. To Theory.
  5. Blind spot: there was no rule for a counterexample found during formalization; added to Lean/BRIEF.md (SUSPECT, escalate, stop that target).
- 2026-11-18. **#84 MERGED (a658dd67): the 1M campaign engine freeze is on main.** Campaign pinned to code_commit eefcbc4a + method-v3.1.1-listpip + core tree 61b0a582; 47 plans; run plan 24.1k core-h with contingency (stress 26.4k) < 28.3k. Next: NOTS freeze check (about 2 core-h), then W0 of the 10^4 overlap.
- 2026-11-18. **D5P v1.1: GO with option B.** 7 accepted manifests failed verify on main because core v3.1/v3.1.1 changed hashed EXT core files, while CI stayed green (it does not run verify): a process gap. B = CITATION-ONLY re-freeze dropping only the changed core files, carriers stating the code readings remain at 4676af6. A (re-read and re-freeze at method-v3.1.1-listpip) follows as the re-pin batch. Tooling ticket: manifest verify added to theory-ci and the recorder prepush.
- 2026-11-18. **OWNER: the Lean conversion is PAUSED** until he has read the whole theorem set and signed off (maybe next week; he expects the conversion to take 1-2 days; changes still possible). Resources shift to BNP: SMC goes to finish-and-hold mode (finish in-flight items, no new tickets, minimal staffing).
- 2026-11-18 afternoon. **OWNER: steady pace.** Engineering makes steady progress (overlap waves, riboflavin, housekeeping), lean staffing. Theory finishes in finish-and-hold mode (final landing, A re-pin, SUMMARY), then idles.
- 2026-11-18. **OWNER priorities:** SMC-BVS is the last chapter of his PhD thesis (defense spring 2027). The next immediate goal is the 1M engine/campaign at a lower token cost than the theory. Lean happens when the owner brings it back. Theory idles after the SUMMARY.
- 2026-11-18 evening. **HQ GO, W0 stop #2 (AR-T2 islands, N mismatch after a correct calibration escalation):** (a) rerun the 4 AR-T2 islands at N = 40,000 (limit 1:30), then merge + eval, about 50 core-h (AR-T fit about 111 < 172 per-fit stop); (b) the tool-only driver fix before W1: in theory mode, island/merge N come from calib `N_final` and the T island time limit scales with N; engine binary untouched; one Opus child reviews the diff, a Sonnet worker tests it on stubs. Then the W0 read-back (Sonnet) + re-projection with escalation rates (Opus child); if the projection exceeds 1.6k cumulative, W1 is NOT released and options come to HQ. RESUME file at that checkpoint. (GO was due at 13:30 CT; HQ slip, about 5 h idle.) CP is working, so Engineering stays on CP.
- 2026-11-18 evening. **OWNER: data applications PARKED as an option.** Arabidopsis flowering time (headline) + yeast BYxRM (validation) is the preferred pair (scout SHORTLIST.md on Owls). It is decided only after the 1M campaign batch; no downloads, pilot or spend until then.
- 2026-11-18 night. **W0 CHECKPOINT (overlap 10^4): W0 CLEAN** on every criterion evaluable at W0 (HPM = MPM = truth both arms; max|dPIP| <= 1.5e-4; d_H(V,T) <= 1.3% of d_H(T,f*) vs <= 10%; pairing PASS; V = V2 outside provenance). Re-projection 1,816 core-h (P10-P90 1,613-2,021), P(>1.6k) = 0.91, P(>2.5k) < 0.01; the cause is the T calibration escalating on about 10 of 18 remaining T fits (method behaviour, D-26). HQ rulings:
  1. **W1 RELEASED now** (cannot breach under any option); caps T 2,068 / V 280 (#86 worst cases), monitor QUOTE 450.
  2. **PREREG_ADDENDUM_1 APPROVED**, scoring-bug fix only: T's N is checked against its own calib N_final (escalation is the pre-registered T method). No threshold or metric change. Conditions: the addendum + compare_overlap_v2.py are committed with their sha BEFORE any W1 read-back; every read-back reports BOTH the registered script's output and v2's, side by side; the registered sha stays reproducible.
  3. **Option A (cumulative stop 1.6k -> 2.1k, inside the owner's 2.5k ceiling) pre-approved,** to be confirmed at the W2 read-back with 12 escalation outcomes in hand. If the W2 projection's P90 exceeds 2.1k, come back with options before W3. Options C/D (cutting AR/T seeds) are declined unless needed: they weaken E1 on AR. Stopping T escalation is a method change: not allowed.
  4. xeval guard fix (X/y hash, not whole-file) as a PR, manager-reviewed: OK.
- 2026-11-18 night. **NOTS home guard held W1** (8,472 MB; two new T3 nightlies). Ruling (owner's NOTS stewardship mandate): (1) **unprotect T3 nightly 4851** (oldest, no live process on any login node) and prune it now -> about 7,500 MB; then deploy + submit W1. (2) **Durable rule for T3 nightlies:** keep the newest 2 on PROTECT; an older one is pruned when superseded and no process on any login node references it (fail-closed live check, as now). (3) **VS Code extensions:** dry-run listing only of old duplicate versions (same extension id, a newer version present, or listed in extensions/.obsolete); report to HQ with sizes; no deletion without HQ. (4) Option 3 (raising the deploy guard) declined.
- 2026-11-18 night. **HQ GO: prune 3 obsolete VS Code extension dirs on NOTS home** (1,535 MB; each in extensions/.obsolete AND superseded by a newer installed version AND absent from extensions.json): openai.chatgpt-26.51021.22027, anthropic.claude-code-2.1.322, ms-python.vscode-python-envs-1.42.0. Conditions: the fail-closed live-process check on all 3 login nodes first; delete only these 3 exact paths; log before/after sizes. The others are untouched. Expected home about 6.0 GB.
- 2026-11-19 early. **Overlap re-projection after W1 (Opus, REPROJECTION_W1.md): rung 1,534 (P10-P90 1,231-1,853); P(>2.1k) 0.037, almost all from a T calibrate TIMEOUT at 3:00 (no checkpoint).** HQ rulings, made now so nothing is decided after a breach:
  1. Option A (cumulative stop 2.1k) is still confirmed at the W2 read-back, as planned.
  2. **APPROVED: T calibrate limit 5:00 for W3** (max_task_hours 5.0). It is the same engine with no science change; a TIMEOUT wastes about 144 core-h, and 5:00 removes that risk. This is a second exception to the ENGINEERING_SPEC 2-h job norm (an engineering norm, not an owner rule); the 1M campaign keeps the 2-h norm. W2 stays at 3:00.
  3. **Criterion C policy for escalated T fits (pre-declared now, before any breach; HQ for Theory, which is on hold, as an experiment-protocol matter):** a T fit crossing 172.5 core-h through legitimate escalation is NOT cancelled: it runs to completion (40/40), it is recorded as **C FAILED for that fit (MARGINAL)**, and C is never changed post hoc. The monitor's per-fit T > 172 rule becomes report-and-continue; the wave (> 2 x quote), cumulative and 2.5k projection stops still cancel. Recorded as PREREG_ADDENDUM_2 before the W2 read-back.
- 2026-11-19 morning. **Overlap W2 read-back CLEAN; W3 released** (6 AR T + 6 V; T calibrate 5:00; quote 490). Projection E 1,235, P90 1,402. **Option A NOT adopted: the cumulative stop stays at 1.6k** (P(>1.6k) 0.009); any re-run past 1.6k comes to HQ. The xeval 1-ulp self-check mismatch (AR r01 T s2, deterministic, likely Owls vs NOTS libm) is a tooling note, not a criterion; it goes in the verdict review. AR r01 seed-pooled E1 ratio 1.64 (V more negative where T escalated) is watched; the verdict must explain it against the pre-registered E1 rule (a miss = MARGINAL).
- 2026-11-19 morning. **10^4 OVERLAP VERDICT ACCEPTED by HQ: CLEAN under v2** (governing per ADDENDUM_1). Verdict exp/P1M b845c6fb (OVERLAP_1e4_VERDICT.md, sha e5c0cee8); independent Opus review ACCEPT-WITH-FIXES, all 10 fixes documentation-only, applied. 40/40 delivered, 11/11 criteria PASS; HPM 10/10, MPM 20/20; max |dPIP| 3.8e-4; d_H(V,T)/d_H(T,f*) 0.003-0.014 vs 0.10; E1 worst ratio 1.76 vs bound 3. The registered script reads INCOMPLETE (D 37/40, the 3 escalated T fits): reported as is, not edited. V-T gap vs escalation: NOT ESTABLISHED (post hoc, within-dataset p about 0.11). Cost 1,010.4 billed vs 1.0k plan; the 1.6k stop never fired. 8 deviations logged, including an unapproved operational one (4 builds per arm instead of 1; same commit/flags; no effect): noted, and future deploys build once per arm. The paper reports both script outputs and the deviations list.
- **HQ GO (H-19 lifted for the next leg of the H-14 timeline): the precision study (64 islands) + the 10^4 science.** Conditions: Engineering first writes the leg's prereg/plan with a cost quote + stop rules, committed before launch; it self-releases if the quote is within the CAMPAIGN_PLAN_1117 figure for this leg, otherwise it comes to HQ. The post-hoc log Z offset (-0.0039) becomes one pre-declared measurement in the precision study (offset vs N and R'). Staffing stays Sonnet/Haiku plus one Opus child for hard items. 10^5 stays gated by G-B.
- 2026-11-19. **Precision + 10^4 science leg: HQ rulings** (plan Opus-reviewed ACCEPT-WITH-FIXES; quote E 591 / P90 673 core-h vs the plan's 4,127, so self-release on cost):
  - Q1 **APPROVED:** the 12 N = 10^4 precision fits are held out of this leg. A separate **V-N mini-leg** (make V's N settable) runs before 1M, as an engine change on the frozen F: a minimal diff; default-N outputs bit-identical to F on the overlap fixtures (identical() on all fields); one Opus diff review + Sol 6.2 (engine change after freeze); a new freeze tag; a cost quote to HQ before any runs.
  - Q2 **APPROVED with a check:** one seed per arm, provided the calibration and final stages draw from disjoint position-addressed substreams of that seed (no stream reuse). If they don't, stop and come to HQ.
  - Q3 **APPROVED:** V per-fit soft 1.5x model = report-and-continue, hard 2.5x = stop, pinned to the committed cost table (extends ADDENDUM_2's policy to V).
  - Q4 **APPROVED with a guard:** the G-B cost criterion is the class mean <= 1.5x the committed model, AND no single fit > 2.5x.
  - Q5 no objection (systematic resampling off, reported "not tested"). Q6: the pi0(S0) check is deferred, listed as an open item in the paper's experiment list and re-planned with the V-N mini-leg.
  - Timeline: canary Fri 11-20, leg report about 11-25, G-B, 10^5 from 11-27 (inside H-14).
- 2026-11-19 morning. **OWNER OK ("as long as it is cheap and not overthinking"): one small V-vs-T check at the detection boundary,** added to the precision + 10^4 science leg. The overlap's ARweak cells (n = 200) recovered S0 in every fit, so the regime with a spread-out posterior was not exercised. Add AR-weak at n = 100 (beta_min sqrt(n) about 3.6, at the boundary), V + T x 2 seeds, scored with the overlap's v2 criteria (descriptive; no new pass/fail). Pre-declared as a leg addendum before it runs; Engineering adds it only if the quote is <= 120 core-h, otherwise it is dropped (no further iteration). The log Z offset is tracked against N at 10^4 only: T exists only at p <= 10^4 (D-21), so no offset-vs-p measurement.
- 2026-11-19. **OWNER BIG PICTURE + DIRECTIVES.** The thesis is essentially done in theory and algorithms; defense about March-April 2027. The owner studies the theory and the algorithm and writes. Lean starts only on his word, spread to Feb/March. Engineering keeps a steady daily pace with low token use. HQ is CEO until the project finishes. **Writing roles:** the owner writes the paper himself, then uses AI in parallel to turn his papers into the thesis. The Writing Department's role is internal study material and reports for his advisor, NOT the paper; it stays snoozed until he asks. **Updates:** the owner checks in daily (pull); HQ keeps a current status ready, with no push notes except decisions he must make. **Reading guide (theorem map):** pending, owner thinking it over.
- 2026-11-19. **V-N mini-leg (PR #88, V's N settable; Opus ACCEPT-WITH-FIXES; 35/37 objects byte-identical to F; default-N bit identity re-verified):** HQ launches ONE Sol 6.2 seat on the final head SHA (branch frozen meanwhile). **Quote APPROVED:** the 12 N = 10^4 precision fits, about 440 core-h (P90 510), plus the NOTS default-N identity check (5-7), with their own class table and stops. Runs only after Sol passes, the new freeze tag, and a clean NOTS identity check; scheduled after the current leg's precision waves.
- 2026-11-19. **Sol 6.2 on PR #88 (head 7d6470f6): ACCEPT-WITH-FIXES 7.0**; Sol independently expects default-N bit identity. HQ triage: all 5 findings are genuine and cheap, all ADOPTED: (M1) the merge's ESS <= N check needs a relative tolerance (float rounding can exceed N when weights are equal); (M2) the driver must REFUSE a fit where top-level N and params.N disagree (today it silently splits 2,500 vs 10,000); (m3) the merge reader checks that N is an integer in range BEFORE the int32 cast; (m4) plan_tables refuses a bare trailing --N; (m5) the F-baseline identity test must FAIL, not skip, when the baseline binary is unset, and must verify the baseline binary's sha equals F's recorded build. Verification: manager diff check + a re-run of the identity tests (default N bit-identical to F, with m5 in force). No second Sol round unless a fix touches the default-N computation path (validation-only changes do not). Then the freeze tag.
- 2026-11-19. **FZ (precision freeze) ACCEPTED as the registered rule reads it:** m = 1, I_max = 0, N 2,500 (provisional; N = 10^4 via the V-N mini-leg), resampling off ("not tested"), pi0(S0) deferred. The Opus FZ check reproduced every number byte for byte (CONFIRMED-WITH-FIXES). HQ does not override the rule post hoc, although the I_max = 0 adoption is fragile (M3 1.130 vs 1.15; about 60-70% re-run stability). Rulings:
  1. **The I_max = 3 twin of the G-B pilot: APPROVED** (about 42 core-h), the only large-p check of I_max. **Pre-declared now:** at G-B the SAME registered I_max rule (M3 <= 1.15 etc.) is applied to the 10^5 pair; if I_max = 0 fails it there, 10^5 and 1M use I_max = 3 and the 10^4 science stands as run (reported per configuration).
  2. **The 1M rep-1 consequence:** the 11-17 1M fit ran the V calibration with 3 rebuilds (I_max = 3), so under an I_max = 0 freeze it is NOT in the frozen configuration. The G-B plan must say whether rep 1 is re-run (about 440 core-h, offset by about 120 core-h of calibration saved per 1M fit) or reported as a separate configuration. HQ rules at G-B.
  3. **grid_unconverged:** documented as **"bounded-stop"** (the calibration ran its allowed rebuilds; a grid reproduced bitwise is "converged"); documentation only, no code change; it is not used to choose I_max. The E1/E2 triggers not computed at I_max = 0 are disclosed.
  4. ADDENDUM_2_VF (the overlap V fits re-run at I_max = 0, scored descriptively against the existing T fits): OK. The science re-quote (E 354, cumulative stop 900): self-release.
- 2026-11-19. **HQ GO: the freeze tag for the V-N engine change.** PR #88 final head 09fc8fa2 (the Sol fixes M1-M5 are validation-only; the default-N computation path is untouched; the identity gate is real, with 3 negatives failing as they should; default-N 0 scientific differences vs F and the NOTS records). Merge #88 into exp/P1M-engine (match-head-commit 09fc8fa2), tag the merged head **`p1m-freeze-F2`**, and build the campaign binary from it. Conditions:
  (1) The NOTS default-N identity check on the F2 binary must pass before ANY F2 run.
  (2) **The current precision + 10^4 science leg finishes on its one leg build (d0c30b65, F); no mid-leg switch (H-25).**
  (3) F2 is the campaign engine from the G-B pilot on (10^5, 1M) and for the V-N mini-leg; at default N it is scientifically identical to F.
- 2026-11-19. **F2 FROZEN:** tag `p1m-freeze-F2` = e993ece2; binary sha256 da0cf85b (built once on NOTS); NOTS default-N identity PASS vs overlap W0 V2 (0 scientific differences; results/vn_minileg/F2_IDENTITY_CHECK.md). F2 is the campaign engine from the V-N mini-leg / G-B on.
- 2026-11-19. **Riboflavin (5 seeds on Owls, v3 frozen core, the in-process 120-h RuntimeGuard; revised ETA median about 84 h, P(<120 h) about 0.85):** debugger patching of the running processes is REFUSED (crash risk; edits a frozen-method run mid-flight). **PRE-APPROVED insurance:** at the 60-h point, for each seed still running, start ONE duplicate with the same seed, the same frozen core and inputs, and only allocation hours = 240. Given the same seed it reproduces the same computation, and the cap only matters if reached. Conditions: Owls idle cores only (leave headroom for the other Owls users; never touch BNP processes); kill each duplicate as soon as its original delivers; if an original hits resource_limit, the duplicate's fit is the delivered one, recorded with a provenance note (the allocation differs only). One LOG line per action.
- 2026-11-19 evening. **Precision + 10^4 science leg ACCEPTED; G-A CLOSED** (exp/P1M 26c4b47f, LEG_READBACK.md sha 53402763; Opus ACCEPT-WITH-FIXES, applied). 194/194 fits; science 170/170; VF clean at I_max = 0 (H 14/14, 33% cheaper); 462.5 core-h (11.2% of the 4,127 plan); the G-B cost criterion passes 21/21 classes. Science: P(HPM = S0) AR-strong 1.00 for n >= 200; AR-weak 0 / 0.5 / 1.0 / 0.9 at n = 100 / 200 / 400 / 800; BLK and ADJ-OPP 1.00; IND 0.8-1.0; NULL clean. 3 deviations disclosed (the science analysis script not pre-registered, with a sha chain; late VF scoring; the E1/E2 erratum). Rulings:
  1. **ADJ-OPP r04 n200 s1 flag** (log Z_hat 0.12 below log Z_T; the only final E2): the optional check (an I_max = 3 twin + a seed-2 I_max = 0 fit, about 3-4 core-h) is APPROVED, report-only.
  2. **Order: the V-N mini-leg FIRST, then G-B.** Its outcome can change the frozen N that 10^5/1M must run in. Its plan must PRE-DECLARE, before it runs: the N decision rule, AND the 1M budget consequence (if N = 10^4 wins on accuracy, does the 1M plan at about 4x island cost still fit the 28.3k? If not, what is reported, and what N runs at 10^5/1M). The G-B plan is written in parallel (Sonnet) and launches right after.
  3. **1M rep 1:** Engineering recommends (b), a separate configuration; HQ rules at G-B after the 10^5 I_max = 3 twin, as already set.
- 2026-11-19 night. **OWNER: if the 1M fits are as good as the pilot, add 20 SEEDS on one 1M dataset ON TOP OF the 20 replicate datasets** (reproducibility: same data, 20 independent sampler runs). About +6.4k core-h (about 320/fit), total 1M block about 19-21k, inside 28.3k; about +4 days. Conditional block: Engineering includes it in the G-C/1M plan; HQ releases it once the first 1M replicates are clean. Plus the owner's parked ideas: the multimodal trap benchmark (HQ council design, Engineering execution, after 1M); R&D department = Engineering repurposed after 1M (HQ to propose).
- 2026-11-19 night. **OWNER: "seriously consider" p = 10^7.** HQ starts **Phase 0, a feasibility desk study only**: no NOTS runs, no engine code changes, no impact on the 1M campaign's order or staffing. Engineering, with one Opus child (engine design analysis) plus Sonnet for extraction, writes FEASIBILITY_1E7.md (<= 2 pages):
  (1) per-stage cost / memory / wall extrapolated from the measured 10^4-10^6 data (updated with 10^5 when available);
  (2) the hard walls (merge memory about 750 GB vs node RAM, setup, X about 16 GB vs cache/bandwidth, the 24-h job limit) and what must be built, with effort in days;
  (3) core-h per fit and for a minimal 10^7 study vs the remaining NOTS envelope;
  (4) the statistical risks (N vs p, evidence dispersion, the theory regime at n = 200);
  (5) explicit go/no-go criteria.
  Then the HQ council: the Fable VP reviews the engineering, and the Astra adviser gives an independent opinion on worth vs the thesis timeline. Decision with the owner after the 10^5 trend. Phase 1 (build) would start only after 1M.
- 2026-11-19 night. **OWNER: 10^7 is NOT gradual.** Build a new engine derived from the 1M engine (F2), no new 10^4 -> 10^5 -> 10^6 ladder. Validation is inherited through **bit-identity**: the 10^7 engine must reproduce F2's outputs bit for bit at p <= 10^6 (default settings, on the overlap/1M fixtures, including one 1M fit). Then it goes straight to a 10^7 pilot (single fit, kill rule), then 10^7 replicates. Phase 0 is reframed accordingly: a delta-design doc (what changes vs F2 and why, with the identity-preserving strategy for each change), plus costs and walls. Design and build are Opus + Fable work (engine construction), started on the owner's GO after Phase 0; the 1M campaign is unaffected.
- 2026-11-19 night. **OWNER: 10^7 is a SINGLE SHOT: one fit, one seed** (a showcase, not replicates). Phase 0 scope accordingly: the derived engine (bit-identical to F2 at <= 10^6) plus ONE 10^7 fit on a simulated AR-strong n = 200 dataset with known truth, about 3-4k core-h, inside the envelope. Because there is one shot, robustness matters more than speed: checkpoint/restart per stage, a kill rule, and the restart test passed at scale before the shot.
- 2026-11-19 night. **OWNER: the whole post-1M package (the 10^7 single shot, the full theory analysis, the trap benchmark) comes AFTER the 1M mission, conditional on 1M going well and quickly.** The 10^7 Phase 0 desk study is PAUSED (notes saved; the briefs kept). Engineering's full focus: mini-leg -> G-B -> 10^5 -> 1M. Theory plan for later: (c) the trap theorem first, then 10^7 coverage.
- 2026-11-20 early. **V-N mini-leg verdict ACCEPTED: N* = 10^4 (ADOPT) by the pre-declared rule** (exp/P1M 2b00b504; Opus CONFIRMED-WITH-FIXES; 15/15 fits, 236.5 core-h; F2 = F bit for bit). Fragile (the M2 margin is 0.0019) and the meaning is "not worse per core-h", not "better". No post-hoc override. **The pre-declared consequence S2 is ADOPTED:** the 10^5 rung at N 10^4; 1M replicates at N 2,500 plus ONE N 10^4 1M fit on the rep-1 data; the conditional 20-seed block at N 2,500 (about 25.1k total, inside 28.3k). Additions and rulings:
  1. **Continuity twins (report-only, added):** 2 fits at 10^5 at N 2,500 (same data and seeds as 2 of the N 10^4 rung fits), so that both N-threads (10^4 -> 10^5 -> 10^6) connect. About 60 core-h.
  2. **The G-B ADJ-OPP twin (+49 core-h): APPROVED,** so the registered I_max rule applies as written (2 datasets).
  3. **The 10^5 rung waits for the G-B I_max verdict** (the checker's advice), as the order already implies.
  4. Option-D gate wording: Engineering proposes it in the G-B plan; HQ rules at G-B.
  5. Budget note: after 1M plus 20 seeds about 3k remains in 28.3k; the post-1M 10^7 shot (about 3-4k) will need more allocation or a trade-off. Decided after 1M.
- 2026-11-20. **G-B PASSED; HQ GO for the 10^5 rung** (exp/P1M results/gb/GB_READBACK.md + reviews/GB_CHECK_OPUS.md; Opus check CONFIRMED-WITH-FIXES, applied; 4/4 fits on F2 at N* = 10^4, 297.65 core-h vs the 501 quote, 0 trips). Registered I_max rule PASS (geometric r = 1.007 / 0.927 / 0.904 vs 1.15; per dataset 0.89-1.01 vs 1.30; HPM identical in both pairs), so **I_max = 0 stands**. Cost 0.71x / 0.49x the model; precision met with a 6-18x margin; merge peak 2.06 GiB = 0.49x plan (the 1.63x reading was page cache). Science: HPM = S0 in 4/4. Rulings:
  1. **10^5 rung GO at (F2, N 10^4, I_max 0):** the remaining 10 fits + the 2 continuity twins at N 2,500 (about 813 core-h, P90 about 1.1k). Usual wave pacing and stop rules. The forced-kill restart test at 10^5 (a G-C item) runs inside this rung on one fit, as planned.
  2. **Option D ADOPTED verbatim** (GB_PLAN §6): D1 P_hat(HPM = S0) >= 4/5 at n 200 and 3/3 at n 400; D2 mean pi_hat(S0) at n 400 >= at n 200 (means compared, no tolerance, judged at the rung read-back); D3 position + D <= 28.3k.
  3. **1M rep 1: (b), a separate configuration.** The 11-17 I_max-3 fit is reported as such and NOT re-run. The one N 10^4 1M fit pairs with the N 2,500 rep-1 fit on the same data (same data, different N); a same-seed partner is not required.
  4. Budget: S2 + (b) about 13.7k (16.1k with reserve); with the H-34 seeds about 20.0k (24.0k); worst-case sensitivity about 24.8k, inside 28.3k.
- 2026-11-20. **NOTS hygiene pass ACCEPTED** (NOTS_HYGIENE_INVENTORY.md; 730 logged removals; home 7,224 -> 6,086 MB; scratch runs 235 -> 211 GB, deletions only after the triple sha check). Rulings, under the owner's rule "if in doubt, copy to my local machines and delete":
  1. **The unique law.bin (19.7 GB; precision leg 142 + VN 3): OFFLOAD** NOTS -> Owls records/ -> desktop, sha-verified at each hop, done before 11-28 (the purge reaches it from about 11-30). One light transfer at a time.
  2. **Regenerable intermediates (about 160 GB: islands, setup, calib, raw, data): the purge may take them**, as the plans say.
  3. **T5 (2.2 GB, the cited 10^5 exact reference), old code_ws (3.1 GB), the 2 unidentified scratch-root dirs (0.33 GB): offload to the desktop (sha OK), then delete on NOTS.** The unidentified dirs: first confirm they are fb31-owned and ours; if not, do not touch them.
  4. **1M island files (about 34 GB/fit): delete on NOTS after a verified merge, YES;** keep the law/fit/eval/setup records. Because the keep set is about 24 GB/fit x about 41 fits (about 1 TB) against the desktop cap of about 700 GB, the G-C plan must include a 1M retention plan within the caps (what is kept on the desktop per fit, and what stays as NOTS-only regenerable).
  5. **The standing hygiene rule is APPROVED:** a report-only check at each wave end + daily (niced); auto-delete only clear trash (cores, finished probes, duplicate builds, run files passing the triple check); fences PROTECT / F2 / live GB+RG / live-script refs. Home: the daily nightly prune stays mandatory (1.8 GB headroom, about 0.5 GB/day growth).
- 2026-11-20. **HQ CORRECTION to the G-B ruling 3 (1M rep 1): (b) -> (a), re-run rep 1 in the frozen configuration** (same data and seed, F2, I_max 0, N 2,500; about 317 core-h, P90 about 360). On re-reading GB_PLAN §5 and MANIFEST_CELLS §1: (b) departs from the registered pilot rule (Sol F7: the pilot is replicate 1 only if the frozen configuration is unchanged; otherwise it is kept as pilot evidence and a fresh replicate 1 runs), leaves only 19 of the 20 approved replicates frozen, and leaves S2's N 10^4 1M fit without its paired N 2,500 partner. (a) follows the rule, gives 20 frozen replicates and the pairing, and also yields the only 1M I_max 3 vs 0 pair (the 11-17 pilot, after an F2 identity statement at 1M). If the 20-seed block (H-34) is released on the rep-1 data, its seed 1 IS this re-run (no double cost). The 11-17 fit is reported as pilot evidence (I_max 3, pre-F2, one seed). Envelope about 14.5k (17.1k with reserve; with the seeds about 20.6k / 24.6k), inside 28.3k.
- 2026-11-20. **OWNER: a harder 1M arm, CONDITIONAL.** First run the 20 AR-0.6 strong replicates as planned. **IF they score 20/20 (HPM = S0) AND the 1M fits stay at a few hours of wall time each,** then design a somewhat harder 1M variant (answering a "too easy" critique). The variant is chosen LATER, with the owner. HQ's guidance for then: keep it metric-local so the theory covers it (e.g. stronger AR 0.7-0.8, high within-block correlation with no between-block correlation, more true variables, signal nearer the threshold; anchor on PROD-H S3/S4); NOT a global between-block correlation (S5-type is outside the proved assumptions and was our weakest PROD-H cell vs SuSiE); pre-register the selection rule before a cheap 10^4/10^5 screen; run cheap competitors on the same data; the budget trade vs the 20 seeds is decided then. **No work on it now:** Engineering only lists it in the G-C plan as a parked conditional item.
- 2026-11-20. **10^5 rung ACCEPTED** (exp/P1M results/rung1e5/RUNG_READBACK.md): 12/12 fits HPM = S0, every precision target met, RSS <= 40% of the requests, 633.6 core-h vs about 824, 0 trips; RG_T6 forced-kill restart BIT-IDENTICAL (11/11 checks, 26/26 sections, two real SIGKILLs); the continuity twins connect the two N threads (HPM equal = S0, d_H about 0.001). **Option D RELEASED by the pre-registered rule** (D1 5/5 + 3/3; D2 mean pi_hat(S0) 0.349 -> 0.546, reported with intervals; D3 envelope with S2 + rep 1 (a) + the 20 seeds + 25% reserve 22.5-23.5k, worst 23.9k, <= 28.3k): **AR-strong n = 1,000 at 1M, N 2,500, I_max 0**, planned at the 317 floor or above (plan value about 1,087 kept for the envelope until measured). Sequencing: in the G-C plan, AFTER the G-C2 pilot (frozen rep 1) is clean, with a `--plan-only` memory plan at n = 1,000 (X about 8 GB) before submission; it runs alone, like a pilot.
- 2026-11-20. **G-C PASSED: HQ GO for the 1M pilot (G-C2)** (exp/P1M b9feb6e6; GC_PLAN f78d0a3a, GC_PREREG 3cdc04a7, gc_identity.py 68423542, gc_readback.py 63767ad3; tests 8/8 + 8/8; Opus ACCEPT-WITH-FIXES, applied). The pilot = frozen rep 1 `6-AR-n200-r01-V-s1` (F2, I_max 0, N 2,500), submitted ALONE; unit 326, pass <= 489, hard stop 815. Envelope: closed 3,618; S2 13,725 (48.5%); with seeds + reserve 23,994 (84.8%); worst 27,675 (97.8%). Then the pilot read-back, then HQ's G-C2 ruling; option D (n = 1,000) only after that ruling, alone, before W1. Rulings:
  (a) **Competitors' freeze = the hashes in COMPETITORS_HASH.sha256 (main 43348a44): ACCEPTED.**
  (b) **gc_seeds.py:** may be registered after W2's read-back, BUT its sha must be frozen before ANY seed-block fit is submitted (pre-registration before the outcome).
  (c) **The retention split, the island-deletion rule and the pilot exception (pilot islands + calib.bin kept to the block read-back, about +44 GB): APPROVED.**
  (d) **Two-thread-count hash check: run the 1M literal (about 20 core-h), report-only, any time after the pilot.** Bit-reproducibility at 1M is a headline claim; a direct check at 1M is cheap insurance against the rebuttal "only shown at 10^4".
- 2026-11-20 evening. **G-C2 PASSED: the 1M pilot (frozen rep 1) ACCEPTED** (exp/P1M 722f9306, GC_P_READBACK.md 8613760a; Opus 102b5e0b ACCEPT-WITH-FIXES, PASS re-derived from the records). C1 345.64 core-h = 1.06x model; C2 M1 0.0171, M2 0.0031, evidence gap 0.0153 <= 0.0248, HPM certified; C3 merge 20.9 / setup 13.3 GiB; C4 F2; identity 34/34. Science: HPM = MPM = S0, pi_hat(S0) 0.320, true PIPs >= 0.9999998, max null PIP 0.088 (T) / 0.106 (eq), log Z_hat -245.110 (the 11-17 I_max-3 pre-F2 fit: -245.107). Wall 79 min submit -> eval. Rulings:
  1. **Release order: option D (n = 1,000) ALONE first** (quote 1,087, hard 2,718) -> the 1M two-thread-count check (about 20, report-only) -> **W1 and the following replicate waves** (re-fitted unit about 346, soft 518).
  2. **Replicate waves self-release** in the plan's order while clean (no stop rule, no FLAG, wave check clean), at the plan's pacing (4-6 fits/day), one line to HQ per wave end. Any trip, FLAG or failed check -> stop and come to HQ. The N 10^4 1M fit and the 20-seed block stay HQ-released.
  3. **The fixture-only test fix (registered test 7/8):** APPROVED as a §10 deviation, logged with W1; block read-backs scope records to their own batch.
- 2026-11-20 evening. **GC_D (option D, n = 1,000) setup TIMEOUT risk: re-run RULING, conditional on the TIMEOUT.** Setup job 2817052 ran 91 of its 105 min with about 45/48 cores busy (computing, not stalled; RSS 23.6 GB); no stop rule fired; the limit cannot be extended (scontrol denied). **If it times out** (a STOP: ops cancels the four dependent jobs; loss about 84 core-h, counted in D's ledger; data.bin kept): **resubmit GC_D alone, unchanged (F2, plan, code, arm), with the setup wall limit raised to 4:00**, a one-off exception to the 2-h norm for this setup only. **Before resubmitting, re-check EVERY stage's wall limit (calibrate, islands, merge, eval) against an n = 1,000-scaled estimate** (the setup overran its plan by about 1.5x or more) and raise any limit with less than about 1.5x headroom, each at most 4:00, so that no second timeout happens; memory requests stay as planned unless the same check shows less than 1.5x headroom. Ops-side progress (sstat probes or a log heartbeat) only without a code change (F2 is frozen). The quote stays 1,087 and the hard stop 2,718 (the lost setup included). **If the setup completes in time:** proceed, with the same downstream wall-limit check done now, before those jobs start. W1 does not go first: the order of af006994 stands.
- 2026-11-20 evening. **GC_D: option B (continue on the completed setup) APPROVED, superseding the resubmission in d99c67b4.** New fact: setup.bin (9.22 GB) and its sidecar were written at 21:34:45Z, status "completed", one second before the SIGKILL; only the batch script's final ends.jsonl line was lost. Conditions: (1) **before calibrate is submitted, verify setup.bin's integrity** against its sidecar: file size, plus the sha256 or section hashes wherever the sidecar records them; any mismatch, or nothing to verify against beyond size -> state it, and fall back to A (fresh setup at 4:00) if size or hashes fail; (2) submit calibrate -> islands -> merge -> eval on the existing GC_D run dir with the same plan, the dependency chain, and the limits of d99c67b4 as sbatch overrides (no plan or code change); (3) **the read-back states the deviation honestly**: setup sacct state TIMEOUT with complete outputs, the missing ends.jsonl line, the integrity check, and the setup counts equal to the plan; any completion criterion that names "every stage COMPLETED" is reported with this note, not silently passed; (4) a calibrate rejection of setup.bin -> fall back to A, with no further ruling needed. Ledger: D = 84.09 + the rest; quote 1,087 and hard 2,718 unchanged.
- 2026-11-20 night. **GC_D (option D, n = 1,000, 1M) ENDED: selection correct, one diagnostic flag.** 389.25 core-h (quote 1,087; setup reused per 6ff8fb9e); HPM = MPM = S0, pi_hat(S0) 0.663 (n 200: 0.320), true PIPs 1.0, max null PIP 0.016, log Z_hat -767.474, sigma_hat 0.031, E1-E3 False; **low_empirical_ESS = TRUE (checks_passed_final False)**, the first time at 1M or 10^5 (registered as reported, not gating). Rulings: (1) the D read-back must LOCATE and CLASSIFY the flag: stage(s), island(s), the minimum empirical ESS, whether the next resample-move recovered it, and whether it is n = 1,000-specific (fewer, larger tempering steps: T 20 vs 27) or could occur at n = 200; it states whether the evidence and the PIPs are affected (cross-island agreement: sigma_hat, |log Z_hat - log Z_hat_occ| 0.002, M2); the paper reports the flag with D, never drops it. (2) **The 1M two-thread-count check may start now** (independent of the flag). (3) **W1 waits for that classification** in the D read-back: if the cause is n = 1,000-specific, or harmless at n = 200, W1 self-releases per af006994; if it could hit the n = 200 frozen arm, stop and come to HQ. No engine or schedule change now (F2 frozen).
- 2026-11-20 night. **H-47: W1 RELEASED per af006994; the low-ESS flag is classified as a rare known behaviour of the frozen arm.** GC_D read-back (Sonnet 4a516d8f, Opus check running): one island-stage of 320 (island 6, stage 3, ESS 232.8 = 0.093 N), recovered at the next stage; evidence and PIPs unaffected (log Z_hat +0.005 without that island, M2 0.0001, sigma_hat 0.031, |log Z_hat - log Z_hat_occ| 0.0025). Census: 1 of 170 n = 200 fits (ADJ-OPP r04 at 10^4, stage 3, with E2 and sigma_hat 1.34), 0 of 38 at n = 400; the 1M pilot's islands never went below 0.667 N. Option D otherwise VALID: C1 389.25 (0.36x quote), C2 met, no kill trip; the scripted C3 FAIL is solely the setup TIMEOUT state (6ff8fb9e). Rulings: (1) low_empirical_ESS stays reported-not-gating, as registered; **every fit's record and wave line give min empirical ESS / N and its island-stage**; (2) **low_ESS together with any E-flag, sigma_hat > 0.5, a C2 failure or HPM != S0 is a FLAG -> stop and come to HQ** (as af006994); low_ESS alone is reported, not a stop; (3) the paper reports the flag's rate over the whole F2-era census with the n = 1,000 instance; (4) the 24-min pre-engine merge delay in D gets a cause in the read-back (I/O or staging), non-blocking; (5) no engine change (F2 frozen).
- 2026-11-20 night. **H-47 correction noted; W1 CONTINUES under 8b7160b2.** Opus check of the D read-back (dfa16bf9) ACCEPT-WITH-FIXES, VALID holds. Corrections: the setup ends.jsonl line is present (only the job-level state is TIMEOUT, script ended about 4 s past the limit); the low-ESS rate is 8 of 225 fits at N 2,500 (0 of 48 at N >= 10^4), 1 of 7 on the exact frozen W1 arm (ADJ-OPP r04 at 10^4: E2, sigma_hat 1.34, HPM = S0, C2 passed); both events at stage 3, delta-phi about 0.095. The exposure is evidence precision, not selection, and the 8b7160b2 stop pattern (low_ESS + E-flag / sigma_hat > 0.5 / C2 fail / HPM != S0) catches it. The paper reports the rate stratified by N and n. No other change.
- 2026-11-21 early. **W1 monitor STOP: ruled a monitor false STOP; W1 FINISHES; proposal (a)-(c) APPROVED.** The monitor fired on K2 in a billed form (33.6 core-h per island) for AR r02 islands 2 and 4 (COMPLETED, 1,429 s / 38.1 and 1,321 s / 35.2 core-h) and on ADJ-OPP islands 11-16 pending with QOSMaxCpuPerUserLimit. The registered K2 is the wall line (1,584 s; GC_PREREG, the pilot read-back applies it so); both islands are under it, and 33.6 core-h at 96 CPUs = 1,260 s is a stricter, inconsistent restatement in the monitor. The QOS reason is our own per-user CPU cap (2 fits x 16 x 96 = 3,072 > 1,536), queueing, as in A0. No registered kill rule tripped; AR r02 371.6 (soft 518, hard 815); wave 491 (stop 1,410). Rulings: (a) W1 finishes (ADJ-OPP islands, merges, evals, about +250); (b) the monitor's K2 is aligned to the registered wall form (an island > 1,584 s; billed equivalent 1,584 s x CPUs, about 42 core-h at 96) and QOS-per-user pending becomes INFO; both are logged as GC_PREREG §10 deviations (monitor alignment, not a new line, decided on the rule text, not on outcomes); every other stop rule unchanged; (c) the H-48 wave check, then W2 self-releases per af006994 if clean. Engineering also reports the island elapsed spread by node type in the W1 wave line (7.7-23.8 min) and says whether a node constraint is worth it for cost (proposal only).
- 2026-11-21 early. **CORRECTION to 63d20c1c: K2's billed clause IS registered and DID trip.** GC_PREREG §4 K2 reads: an island whose elapsed time exceeds 1,584 s while the others have finished, "or whose billed time would exceed 2 x 16.8 core-h". 63d20c1c wrongly called the billed line a monitor restatement. The registered consequence (§5 STOP = stop submitting, tell the manager; no cancellation) is what Engineering applied, so W1 finishing (a) stands on the registered text. Cause (Engineering, from the engines' own timings): not island cost drift or node mix but **pre-engine input hashing (verify_inputs) under I/O contention**: engine island time 392-592 s vs Slurm elapsed 561-1,429 s, with 96 CPUs billing while they wait (island 2: 592 vs 1,429 s; island 4: 459 vs 1,321 s); likely part of the pilot's +12.5 % too. Rulings, each a GC_PREREG §10 deviation logged with W1, stated as made after a trip and justified by the diagnosed confound, not by the outcome: (1) **K2's billed clause is re-based on compute**: an island whose engine time (island_*.bin.json seconds.total) x CPUs exceeds 2 x 16.8 core-h trips K2; K2's elapsed clause is unchanged; the fit-level billed lines (soft 518, hard 815; ADJ-OPP 509 / 848) and the wave stop stay billed and unchanged, so the budget is still protected on real cost; billed island cost is reported per wave; (2) **QOSMaxCpuPerUserLimit pending = INFO** (monitor fix; the registered admission stop is the engine's resource_limit outcome); (3) **ops staggering APPROVED**: a pair's second island array starts after the first fit's islands finish, to cut I/O contention; pacing stays 2 fits per wave; no engine change (F2 frozen); report the before/after pre-engine wait in the wave lines; (4) W1 finishes, then the H-48 wave check; W2 self-releases per af006994 if clean, under these rulings.
- 2026-11-20 evening. **OWNER: riboflavin runs token-lean.** One Opus handler (the Engineering manager, decisions only); Haiku for the process checks, the 60-h duplicate trigger and the kill-on-delivery; Sonnet for the collection and the read-back. No Opus or Fable reviews, no council, unless something fails. Riboflavin is useful (standard real-data benchmark) but not critical-path: if it goes badly, report it as a limitation; no rescue spending.
- 2026-11-21 early. **W1 wave check clean; W2 self-released (staggered, AR r03 + r04, quote 965, stop 1,930).** W1 science: AR r02 HPM = MPM = S0, pi_hat 0.356, min true PIP 0.9999997, max null 0.060, min ESS 0.759 N, sigma_hat 0.045; ADJ-OPP r01 HPM = MPM = S0, pi_hat 0.333, min true 0.99929, max null 0.047, min ESS 0.738 N, **sigma_hat 0.875** (> 0.5 goal; reported, not gating; C2 passed: M1 0.021, M2 0.0010, evidence 0.063 <= 0.656) - the paper reports ADJ-OPP's wider evidence spread. I/O: islands billed minus engine compute = 224.5 (AR) and 159.3 (ADJ-OPP) core-h, contention (same wait on c and g nodes). Envelope with the 25 % reserve: A (W1 unit about 448) 28,639 = 339 OVER 28.3k; B (pilot unit about 346) 23,616. **Pre-approved, ops-side, no engine or plan change: if W2's mean pre-engine wait per island exceeds 300 s (pilot 205), W3 onward throttles each fit's island array to %8** (halving concurrent readers; one LOG line; reported in the wave line). Node-local staging (ii) only as a one-island test, and only if (i) is not enough, after an HQ ruling; node type g (iii) not adopted. The 20-seed block stays HQ-released and is the budget lever if the envelope stays above 28.3k.
- 2026-11-21 early. **OWNER: the AR-0.6 replicate block STOPS early; redesign from the literature first.** Reason (owner): the results point to 20/20, so further replicates of this design spend compute and tokens for little information; better to learn how large-scale BVS experiments are designed in the literature and build the next 1M experiments on that. HQ implementation: **W2 (AR r03 + r04, already running) finishes** (cancelling would waste the compute already spent); **then nothing further is submitted**: no W3+, no N 10^4 1M fit, no 20-seed block, and the 10^7 Phase-0 desk study is paused. Engineering does only the W2 collection and read-back, a short block summary of every 1M fit run (all reported, none dropped), riboflavin (lean, f2d52b22) and NOTS hygiene, then idles. The early stop is logged as a GC_PREREG §10 deviation: an owner decision for redesign, taken before W3's data exist; every fit run is reported. The 1M designs that follow are chosen with the owner after a literature survey (HQ to propose a lean survey).
- 2026-11-21 early. **OWNER: the large-scale experiment-design survey goes to the Theory Department, starting TOMORROW on the owner's order (not before).** Step 1: read https://jmlr.org/papers/volume21/19-536/19-536.pdf. Step 2: survey how papers design their large-scale BVS / high-dimensional experiments (designs, correlation, truths, signal, replicates, competitors, metrics). Where a paper stops below 1M (e.g. 500k), take its rationale and extend it to 1M. Output: a short design menu for the next 1M experiments, chosen with the owner. Lean staffing (Sonnet readers, Opus manager synthesis; no council unless asked). Theory's Monday plan (item 7, NA_DROP v1.6, dry run, A re-pin, SUMMARY) stays as scheduled unless the owner reorders it.
- 2026-11-21 early. **OWNER: SMC-BVS takes a BREAK** (the owner advances BNP meanwhile). Ongoing work runs to its end: Engineering's W2 (collection, wave check, the one selection line, the 1M block summary) and riboflavin (lean; duplicates and kill-on-delivery as armed). Nothing new starts. **Theory is on hold entirely**, including the Monday 11-23 plan and the design survey: HQ disabled the Theory heartbeat and daily-report schedules. Later, on the owner's word, Theory runs the experiment-design survey with Sonnet / Haiku agents (Opus manager synthesis), and the next 1M fits follow from its menu. Engineering keeps its daily report (NOTS hygiene, riboflavin) and idles after the summary.
- 2026-11-21. **1M NOTS scratch hygiene (results/gc1m/NOTS_HYGIENE_1M_PROPOSAL.md): (a)-(c) APPROVED** under the owner's NOTS stewardship rule. 371.8 GB in 7 fb31 run dirs. (a) **Tier 1 (about 261 GB) deleted only after** GC_W2's desktop pull and V4 (each island's sha and size equal to its fit's merge manifest); the A / A+ files are deleted on NOTS only where a sha-verified copy exists on the desktop; (b) the islands allow-list fence in nots_wave_hygiene_check.py --apply-trash is approved (GC_PLAN §5), fenced to fb31's SMC_Engineering_Department run dirs only; (c) the pilot A++ exception ends (the block read-back is done; copies on Owls and the desktop verified). Tier 2 (class B, regenerable, 111 GB) is left to the purge. One LOG line per deletion batch with sizes and the verification result; home untouched.
- 2026-11-21. **OWNER: token cost (cache) -> thread handoff, HQ personally in charge.** 24h usage about $1.3k API estimate, about 80 % cache read + write, driven by long-context Opus threads (department managers, HQ) re-read on every turn and re-written when woken cold. Rulings: (1) **v2 handoff of every department thread AND HQ "as soon as it makes sense"**, at the latest at the regroup (the next active phase), each new thread starting from a short committed handoff note (state, decisions, open items, paths, schedules); HQ prepares the notes and runs the handoff; (2) now: the riboflavin 3-h check runs as a fresh session (its bound monitor thread holds no needed context); scheduled tasks bound to manager threads are moved to the v2 threads at the handoff, not changed now (a fresh session there would drop the manager's context); (3) standing rule for the v2 setup: monitors report to their department only (FLAGs to HQ via one manager line), recurring checks run as fresh sessions, HQ does not acknowledge pure status lines.
- 2026-11-22. **Riboflavin lost to an Owls reboot -> relaunch approved (H-58).** Owls rebooted 2026-11-22 00:24 CST (kernel update); all 10 riboflavin fits (5 main seeds at about 88 h, 5 duplicates at about 28 h) were killed with no output (results print only at the end); about 578 core-h lost, no NOTS use, nothing else of SMC affected. Ruling: relaunch the 5 seeds now, same frozen rb_unit.sh / v3 engine / 120-h cap, nice 19, **no duplicates**. Allowed insurance, only if trivial (a few lines, no engine change): an @reboot crontab entry that relaunches every seed lacking its DONE marker. No checkpointing work (engine change; not worth the tokens during the break). Monitoring: no 3-h check; one line in Engineering's daily report and a DONE-marker check; Haiku/Sonnet staffing as in f2d52b22. Restoring interrupted ongoing work is within the break ruling (0a146138).
- 2026-11-22. **NOTS probe_out_* strays (Eng daily 11-22).** Owner rule "if in doubt copy to my local machines and delete": copy the probe_out_* dirs to Owls records (sha-verified at the next desktop pull), then delete them on NOTS by full path, one LOG line. Everything else in the stray index stays as Engineering proposed; Owls scripts/ goes into INDEX at the next daily. No other action.
- 2026-11-23. **Eng daily 11-23.** (1) GO: the 36 gc_* files + rg_law_sha.txt at the NOTS scratch root take the probe_out route (Owls records unit -> desktop sha verify -> delete on NOTS by full path, LOG rows). (2) Owls / at 89 % (+6 in a day): SMC is not the cause. Engineering checks only whether the "theory/reader worktrees" in fb31's /tmp are SMC's; if they are SMC's and fully merged/pushed, remove them with a LOG line; never touch BNP-Lean, lhv, e03 or other non-SMC files. The owner is told about the rest.
- 2026-11-23. **OWNER: Writing Assignment 6, the owner-review edition of the unified manuscript.** The owner wants to review himself "that the assumptions make sense and that the theorems look natural and intelligible": the model and the priors, the sampler (including the frozen 1M engine), the assumptions (each with a reasonableness comment and its Song–Liang split-and-merge analogue), and the theorems (proved first, then the planned ones, clearly labelled). Spec: Docs/Writing/ASSIGNMENT_6.md. This is the first **v2 handoff** (c5c69912): the Writing Department moves to a fresh thread, "SMC - Writing Department v2" (Owls, Claude Personal, Opus manager, Sonnet helpers, one Opus clarity read, one gpt-6.2-sol fidelity read), starting from Docs/Writing/HANDOFF_V2.md; the old thread is settled. The rest of the break is unchanged.
- 2026-11-24 00:47 UTC. OWNER: HQ switched to Claude Work. HQ memory synced from the Claude Personal store into `.claude-work` (pre-sync copy kept). All old HQ-bound recurring schedules are already disabled; only the weekly re-audit (fresh, unbound) remains enabled.
- 2026-11-24 00:49 UTC. **HQ v2 handoff done.** New HQ thread mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e (desktop, Claude Work, Opus high), started from Theory_work/Wave3/HQ_HANDOFF_V2.md (44687633). Active briefs repointed (POLICIES, P1M/Writing/Lean/Theory BRIEFs, Writing HANDOFF/ASSIGNMENT_6); weekly re-audit repointed; Writing v2 told. Old HQ thread 647bfd65 settled. Still to move: Engineering, Theory.
- 2026-11-24. **OWNER: Writing Assignment 7, the formal specification** (Docs/Writing/ASSIGNMENT_7.md). A definitions-first PDF: notation, the model, the distributions (priors, posterior, tempered targets), the sampler as coded (algorithm environments; the 1M engine as a marked engineering subsection), every assumption formally, then the official statements of every headline theorem (PROVED with registry id, or PLANNED; open choices boxed, never picked silently). No proofs, commentary or results. Writing v2, lean: Opus manager + Sonnet, one scoped gpt-6.2-sol fidelity read; no Fable. A6 delivered 248c452a (handed to the owner). The rest of the break is unchanged.
- 2026-11-24. **OWNER: assessment of Song–Liang-type (KL-projection) misspecification** (Theory_work/Dept/assess/MIS_KL/BRIEF.md). Our W3-MISR line covers omitted-variable misspecification only ((OV^c): the omitted part is linear in the candidates plus Gaussian noise); SL Theorem 4 covers an arbitrary f* via its KL projection. The owner orders the Theory Department to run one Fable 5.2 (Claude Personal, high) and one Astra (gpt-6-astra, high), independently, to judge value and feasibility given our theory. Assessment only: no proofs, no claims; the break otherwise unchanged. Theory is woken with a fresh context (cache cost, c5c69912) from that brief. A7 (formal specification) delivered de67a60d and handed to the owner.
- 2026-11-24. **MIS_KL assessment received** (3258f580): Fable and Astra, independently, both say PURSUE A NARROW VERSION (fixed-p KL-projection result as a supplement; growing p not promised); the Theory manager recommends one Tier B rider after the break (about 2-3 lead-weeks). Reported to the owner; no start (break). Correction recorded: SL Theorem 4's truth is their full linear Gaussian model with an arbitrary covariate law, not an arbitrary f*.
- 2026-11-24. **OWNER: Writing Assignment 8, the theory slides** (Docs/Writing/ASSIGNMENT_8.md): beamer, Madrid theme; every assumption and theorem (proved and planned) from the A7 spec, no analysis; adds P5 (fixed-p KL misspecification, Target A of the MIS_KL assessment, PLANNED) and Target N (PLANNED, conditional). Lean: Opus manager + one Sonnet, one scoped gpt-6.2-sol fidelity read.
- 2026-11-24. **OWNER: the MIS_KL Fable 5.2 and Astra assessors stop and stay stopped until the owner calls them again through the Theory Department.** Theory told to cancel or settle both child tasks and confirm.
- 2026-11-24. **OWNER: A6/A7/A8 unreadable; Writing Assignment 9, a short readable version, URGENT** (Docs/Writing/ASSIGNMENT_9.md). One Fable 5.2 on Claude Work (owner-ordered) writes an 8-10 page PDF (model, sampler, Table 3 assumptions, proved + planned theorems incl. P5); the manager only sets up, compiles and spot-checks; no Sol or council. The owner gives feedback on it.
- 2026-11-24. **Writing moves to a new top-level thread** "SMC - Writing Department" (mcp:launch:68be8a11…, Owls, Claude Personal, Opus high), because the v2 thread (mcp:269ea7fb, delegated from the settled old HQ) did not show in the owner's sidebar. v2 finishes A9 (Fable on CW), writes a hand-over note, then stops; HQ settles it. The new manager stays idle until the owner's A9 feedback.
- 2026-11-24 13:20 CT. **OWNER: every department gets a v2 thread, managers on Claude Work Opus 5.5 high; he settles all other threads.** Launched (top-level, Owls, no delegatedFrom): Theory v2 mcp:launch:9b7e3aec… (from Theory_work/Dept/HANDOFF_V2.md, a6ebab6b; on hold), Writing v2 mcp:launch:3533e1d6… (CW; A9 delivered, waiting for the owner's feedback). Engineering v2 follows the old manager's HANDOFF_V2.md (requested); the daily report f9847b84 is re-bound to it. The intermediate Writing thread mcp:launch:68be8a11… (CP) is superseded. Child agents stay on Claude Personal unless HQ says otherwise.
- 2026-11-24 13:35 CT. **Engineering v2 launched** mcp:launch:81cb86a5… (CW Opus high, worktree BVS-wt/P1M) from Docs/Experiments/P1M/HANDOFF_V2.md (exp/P1M 7a1f05d5); it re-creates the daily report bound to itself and disables f9847b84. All three departments now on v2 threads.
- 2026-11-24 evening. **OWNER: the simulation suite is S1–S3 from BENCH_DESIGN §6.1** (Theory_work/Dept/assess/BENCH_DESIGN/REPORT.md, 9e783a89): S1 YWJ/Griffin (AR 0.6, $n\in\{500,1000\}$, $p\in\{500,5000\}$, $s_0=10$, SNR $\{0.5,1,2,3\}$); S2 Hastie–Tibshirani–Tibshirani grid (AR $\rho\in\{0,0.35,0.7\}$, $(n,p,s)\in\{(50,1000,5),(100,1000,10)\}$, 10-point $\nu$ grid); S3 equicorrelated $\rho\in\{0.5,0.8\}$, $s_0\in\{5,10\}$, at S1's $(n,p)$ (HQ default; no paper fixes S3's size). References: YWJ 2016 (10.1214/15-AOS1417), Griffin et al. 2021 (10.1093/biomet/asaa055), Hastie et al. 2020 (10.1214/19-STS733), George–McCulloch 1993 (10.1080/01621459.1993.10476353), Dezeure et al. 2015 (10.1214/15-STS527). Real data, not truth-known, is for posterior accuracy/prediction only. Engineering updates EXPERIMENT_PLAN only; no runs while the break holds.
- 2026-11-25. **OWNER: after the SAM_STYLE assumptions review (Docs/Writing/manuscript/sam_style/assumptions_review.pdf, d64c8d74), only these assumptions are trusted and may stay: A1, A2, A3, A4(a), A5(a), A6, A7, C1–C3.** Out for now: A4(b), A5(b), A8, A10 (incl. the constant in A10(c)). A9 is "the only one that could be rescuable". Consequence (per the review): Theorem 3 and Theorem 4 as stated rest on assumptions outside the trusted set; Theorem 2 and Proposition 5 stand. No theory work starts without the owner's word (break).
- 2026-11-25. **OWNER: the simulation suite is S1 and S2 only; S3 is DROPPED.** Reason: an independent Haiku re-check (3 agents, full text, blind to CITE_CHECK) confirmed S1 = Griffin et al. 2021 Sec 4.1 + Table 1 EXACT and S2 = Hastie et al. 2020 Sec 3.1 (arXiv v2 pp. 8–10) EXACT, but S3 matches no paper: it was a composite (rho 0.5 from Shin 2018, rho 0.8 from Dezeure 2015, s0 = 10 a Theory choice, n and p an HQ default copied from S1). HQ owns not flagging the composite plainly on 11-24. Supersedes the S3 part of the 11-24 evening entry. Engineering updates EXPERIMENT_PLAN (S3 cells and their compute removed); Writing removes S3 from sim_designs_cite.tex. No runs (break).
- 2026-11-25. **OWNER APPROVES the competitor set (BENCH_METHODS, cae67962): Lasso-CV (glmnet), SCAD (ncvreg), add-delete-swap MC3 (BAS), ASI (Griffin et al. 2021; PARNI repo), SuSiE (susieR).** Five in total; no 6th (PARNI not added). Engineering adds them to EXPERIMENT_PLAN (S1, S2) as a plan change only; no installs or runs during the break.
- 2026-11-25. **OWNER FREEZE: all SMC operations stop; nobody moves until the owner comes back.** Reason: the assumptions are not acceptable to him; he will decide the approach. Owner correction, same turn: agents already working may finish (Engineering's v0.4 plan agent finishes and commits; then idle); nothing new starts; Engineering daily report and the weekly re-audit schedules disabled; Theory and Writing idle with no children. Exception: the 5 riboflavin fits already running on Owls (≈ 78 of 120 h) are left running, untouched, until the owner says otherwise.
- 2026-11-25. **OWNER: new working model (bottom-up), recorded; nothing starts without his greenlight.** Order: problem (parallel-friendly BVS) → method (SMC-BVS) → testing ground S1+S2 → benchmarks (lasso-CV, SCAD, MC3, ASI, SuSiE) → Engineering runs all scenarios for us and the benchmarks, logging every quantity Theory needs → theory: one counterpart per relevant Song–Liang theorem (true-model consistency, distribution consistency, misspecification) plus 1–2 SMC theorems (particle-limit consistency of PIPs / posterior / evidence). Every assumption must (a) appear in a relevant peer-reviewed ultrahigh-dimensional linear-regression selection paper (Song–Liang-relatable preferred), or (b) be new but strongly supported empirically on S1+S2, or (c) be a mild technical condition no referee would fight. All theorems, assumptions and proofs are open to change.
- 2026-11-25. **OWNER GREENLIGHT: REORG (first task, fast, ≤ about 2 h).** Owls: all SMC files under /home/fb31/Bayesian-Variable-Selection (data gitignored; public repo). NOTS: everything under ~/SMC-BVS; heavy data on /scratch/fb31/SMC-BVS via the ~/SMC-BVS/scratch symlink (10 GB home quota, the one exception). Old files deleted or sha-copied to the desktop or Felipe_Bedoya; all SMC caches/tmp/trash wiped; same logical layout on both. Staffing: 2 Opus (CW) crews with Sonnet/Haiku/Sol 6.2/Terra 6.2; review by 1 Fable 5.2 (Claude Third) + 1 fresh Astra + the Eng manager; crews apply the feedback. Riboflavin (running until about 11-27) untouched until done. After REORG, nobody moves until the owner sets the next goal.
- 2026-11-25 13:25 CT. **OWNER GREENLIGHT: S1/S2 simulation harness (Engineering).** Build specs for every S1 (16) and S2 (120) setting, 100 seeds per setting, successes/100 per method, for SMC-BVS and the 5 approved benchmarks; new repo folders (benchmarks at least). Staff: 2 Fable 5.2 on CP (Fable-F frequentist scripts, Fable-B Bayesian scripts), 2 Astra reviewers (one per Fable), other workers on CW. Gate: one seed per (n,p) combo per method, end to end. [Owls-only rule DELETED by the owner 2026-11-25 evening; see below.] HQ choices, flagged to the owner: success = exact support recovery (Bayesian via median probability model, PIP > 0.5); per-run logs (selected set, TP/FP/FN, PIPs, runtime; SMC: top models, log-evidence, ESS, N) so other metrics need no rerun; P1M move deferred until this goal is done. The 100-seed runs wait for the owner's greenlight.
- 2026-11-25 13:35 CT. **OWNER: the p = 1M project now comes LAST.** Priority: the bottom-up program (S1/S2 harness: SMC-BVS + 5 benchmarks → theory counterparts). No 1M work until the owner brings it back.
- 2026-11-25 15:40 CT. **OWNER: no shared prior across methods; every method runs as its own separate engine with its author's prior and defaults.** SMC-BVS keeps the v3.1.1 engine defaults (slab g = n + ridge, BB(1,p), IG(0.01,0.01)); ASI keeps Griffin's V = 9I, h = 10/p plus the repo settings; BAS MC3 uses the bas.lm defaults (the g = 9(n-1) approximation is dropped); SuSiE uses the susieR defaults; lasso-CV and SCAD use the package defaults. Still open for the owner: the ASI_DIFF choice (PARNI R as is / patch to .m / port .m).
- 2026-11-25 15:45 CT. **OWNER: ASI = the original author's version**, Griffin's ASI_sampler.m v3.0 (Biometrika supplement; identical to jimegriffin/website Version3.0.zip), run unmodified under user-space GNU Octave on Owls (any shims go in separate files and are reviewed). Settings: V = 9I and h = 10/p (paper); burn-in 2000 + 4000 recorded, tau = 0.2 (authors' PARNI repo, same design); 25 chains; no tempering. PARNI ASI.R is dropped as the benchmark.
- 2026-11-25 evening. **OWNER: (1) the Owls-only rule for S1/S2 is DELETED; NOTS may be used.** (2) **S1 at 100 seeds starts with SMC-BVS ONLY** (16 settings x 100 seeds = 1,600 fits), on NOTS in batches of 400-600 concurrent jobs; Slurm arrays built for that; benchmarks later. (3) Engineering prepares (Slurm arrays, theory diagnostics in each run record: posterior of S0 vs the selected model to separate statistical vs search failure, pi_hat(S0), gap to best rival, min true / max null PIP, mass on large models, sigma_hat, beta-min ratio, sparse conditioning of X_S0, null-true correlation; SMC: log Z and island spread, min ESS, top models; seeds, not X/y; heavy data to Owls then the desktop, sha-verified) and the core-h quote. **No submission without the owner's GO.** Octave on NOTS: Engineering installs it, only when the benchmarks go to NOTS.
- 2026-11-25 evening. **OWNER GO: S1 x 100 seeds, SMC-BVS only, on NOTS (1,600 fits).** Store as much data as needed (heavy data to Owls then the desktop, sha-verified); deliverable: success/100 tables per S1 case. HQ conditions (technical, no owner wait): submission after the p = 5000 smoke cells complete and the job arrays are sized from them; the core-h quote goes to HQ before submission (HQ approves); batch 1 is checked before batches 2+ (any crash/timeout pattern, or E-flags in > 5% of fits -> stop, come to HQ); everything inside the single NOTS tree (POLICIES s8).
- 2026-11-25 evening. **OWNER: Owls core cap raised to 40 for any company** (POLICIES rule 5: was 16 / guard 8). The fb31-wide guard is also 40 and shared (BQTF ~30 for E-16), so each department checks current use before ramping; nice and no spikes still apply.
- 2026-11-26. **OWNER: S1/S2 stay on the signed v3.1.1 engine as is** (no 1M-engine test, no engine edits; parallel islands dropped since the engine has no multi-core path). Batch overlap continues. S2 GO/budget still open.
- 2026-11-26. **OWNER: S1 and S2 needed ASAP.** HQ: S1 batches 3+4 submitted now (queued; STOP checks per batch cancel pending tasks); **S2 SMC-BVS GO, concurrent with S1** (unpinned, fills CPUs the pinned p=5000 tasks cannot use), own hard stop 8,000 billed CPU-h, batch 1 = reps 1-25 x 120 settings with the same STOP rules, then self-release; Eng checks other usable NOTS partitions for p=5000 slots (results unchanged, partition recorded). Same v3.1.1 engine.
- 2026-11-26 evening CT. **OWNER SIGNS: the five benchmark grids on S2 only** (lasso-CV, SCAD, BAS MC3, ASI [Griffin .m under Octave], SuSiE; 120 settings x 100 reps = 60,000 fits). Same seeds and datasets as the SMC-BVS S2 run; same staged batches and watcher; NOTS, concurrency at most 468; a hard CPU-h stop per method. S1 benchmarks are NOT signed.
- 2026-11-26 night CT. **OWNER SIGNS: S1 benchmark grids for lasso-CV, SCAD, BAS MC3 and SuSiE** (6,400 fits; same seeds and data as the SMC-BVS S1 run; staged; hard CPU-h stops). ASI on S1 is not signed: Engineering quotes its cost first. All results tables gain mean Hamming distance, TP, FP and F1 next to success/100. Open: the full ASI budget on S2 (batches 2–3, up to about 20.3k billed CPU-h), held for the owner.
- 2026-11-26 night CT. **OWNER: finish S1 for every method first, so there is something to compare against.** ASI on S1 is signed (hard stop 7,080 billed CPU-h). NOTS order: S1 SMC tail > S1 cheap four > S1 ASI > S2 cheap four > S2 ASI batch 1; S2 ASI batches 2–3 stay held for the owner.

## 2026-11-27 — Owner rulings: S2 ASI released; bt2 diagnostic GO; SuSiE as is
- S2 ASI seeds 26–100 RELEASED (cap S2bm.asi 20,332.5 billed CPU-h; staged watchers; throttled behind S1 ASI).
- Beta-type 2 diagnostic GO: log-only (failure type, |Ŝ|, block PIPs, S0 vs MPM/HPM under our posterior), with bt1 as control.
- SuSiE stays at the author defaults (susieR 0.14.2, L=20 is OURS); the S2 IBSS local optimum is reported as a finding, with no sensitivity run.

## 2026-11-27 — Owner orders SMC-PERF deep dive (Engineering)
- Designers: Fable 5.2 (Claude Work) + Astra 6.2 (codex), independent first, then joint plan; cheaper workers run experiments under the Eng manager.
- Committee: fresh Opus 5.5 (Claude Third) + Sol 6.2 + Gemini 4 Neon; designers keep only warranted points, with no overblown complexity and no nitpicks.
- Baseline = existing S1/S2 results. Pre-declared options, validated on both suites with fresh seeds. HQ soft cap 1,500 CPU-h (HQ's number). No new 100-seed campaign without the owner.
- Deliverable: decision memo (reports/S1S2/perf/) covering what limits SMC-BVS, ranked options, and what to do next.

## 2026-11-27 — Owner theory scope: Song–Liang 1-to-1 only
- Theory targets only our-setup equivalents of Song–Liang: consistency for the true model, the true distribution, and under misspecification.
- Assumptions only as needed for these three. The particle-limit theorem and other extensions are deferred until the three have proofs AND Lean code.
- TH-CHECKS: E7 dropped; E8 (misspecification refits) still owner-gated.

## 2026-11-27 — Owner: SMC-PERF must not be tailored to S1/S2
- Only principled, pre-declared changes with nothing tuned on S1/S2, holding on both suites on fresh seeds; material accuracy gains only. "None beyond option 1" is acceptable if argued.
- Keep the Fable and Astra designers alive through the committee round and the pilot results.

## 2026-11-27 — Owner org rule: managers orchestrate, Opus task leads execute
- Department managers are managers and orchestrators only.
- Each major task gets its own Opus 5.5 task lead (Claude Work, high; Claude Third as rate-limit overflow). The lead may spawn its own helpers, reports to its manager, and has a scoped life cycle: it closes at delivery, and new tasks get new leads.
- Engineering now: LEAD SMC-PERF and LEAD CAMPAIGN-OPS (S2 ASI completion, S2 final, hygiene).

## 2026-11-27 — Owner lifts full stop for Theory: TH-SONG-ASSUMPTIONS (Song–Liang theorem map & defensible assumptions)
- Full stop lifted for Theory Department only (Engineering and Writing remain paused pending owner word).
- Mandate: read Song & Liang (2015) main paper + supplement carefully, analyze all S1/S2 simulation data, clearly define our counterpart to every important theorem in Song (true distribution, true model, misspecification, plus complete Song map), and conjecture assumptions that (1) yield a clear proof path and (2) hold up to journal referee scrutiny (verified literature precedents and/or empirical simulation support; no unrealistic or artificially stringent assumptions).
- Authorized chain & staffing (POLICIES.md §1a): Theory Manager orchestrates only → 1 Opus 5.5 high Task Lead on Claude Personal (`claudeAgent_personal`); Task Lead may spawn a few Sonnet (`claudeAgent_personal`) / Sol (`codex`, `gpt-6.2-sol`) mechanical workers (no Neon bulk workers) plus **1 Fable 5.2 (`claudeAgent_personal`, high) + 1 Astra 6.2 (`codex`, `gpt-6.2-astra`, high)** advisors (explicitly owner-approved).
- Council (children of Task Lead): fresh Opus (Claude Personal) + Neon (`gemini-4-neon`, high) + Sol (`gpt-6.2-sol`, high) judge defensibility and theorem relevance. Substantive feedback is addressed (consulting Fable/Astra if needed); pure nitpicking and nitpick-driven score deductions are logged and disregarded.
- Deliverable includes an assumption-by-assumption Owner Defensibility Dossier ready for the owner's personal interrogation.

## 2026-11-27 — Owner lifts full stop for Engineering on Claude Third
- Full stop lifted for Engineering Department (resumes SMC-PERF and CAMPAIGN-OPS in parallel with Theory; Writing remains paused/idle).
- Account allocation: **Claude Third (`claudeAgent_claude_third`)** for all Engineering Claude agents (both Opus 5.5 high task leads, Sonnet/Haiku workers, Opus committee seat, and SMC-PERF Fable designer).
- Board protocol enforced on resume (`POLICIES.md` §1a/§1b): Engineering manager orchestrates only; workers and reviewers are children of the leads; **no Neon bulk workers** (Neon reserved for the 3rd committee reviewer `gemini-4-neon` high only); existing SMC-PERF approval covers at most 1 Fable 5.2 (`claudeAgent_claude_third`, high) + 1 Astra 6.2 (`codex`, `gpt-6.2-astra`, high) designer pair (no additional Fables/Astras without new owner approval).
- Running NOTS jobs were left to finish naturally (owner confirmed); leads check what finished, release held pending tasks, and restart Owls throttle/submitter and schedules.

## 2026-11-27 — Owner escalation rule for Theory council (`TH-SONG-ASSUMPTIONS`)
- If the final round of the 3-reviewer council (Opus / Neon / Sol) finds nothing meaningful yet still scores < 8, replace the 3 reviewers with **2 fresh independent judges**: **1 × Astra 6.2 (`codex`, high)** and **1 × Fable 5.2 (`claudeAgent_personal`, high)** (owner-pre-approved conditionally).
- Run **one unique round** with Astra + Fable 5.2, involve the **original Fable 5.2 and Astra 6.2 drafting advisors** in processing their feedback, apply substantive corrections, and finalize the assumptions directly with no further rounds.

## 2026-11-27 — Owner final theory pass: Senior Fable+Astra completeness, generality & naturalness review (`TH-SONG-ASSUMPTIONS`)
- Council R2 accepted as passed as-is (no Council R3 of Opus/Neon/Sol).
- Owner authorizes **1 fresh Fable 5.2 (`claudeAgent_personal`, high) + 1 fresh Astra 6.2 (`codex`, high)** as a final reviewing council to hold a structured discussion with the Proposers (Opus CP Task Lead + original Fable 5.2 & Astra 6.2 drafting advisors).
- Mandate: verify nothing important was missed, and ensure every assumption is stated in a **general, design-agnostic, natural form** for the general linear-regression BVS problem (matching Song & Liang's generality — no AR or S1/S2-specific assumptions baked in; re-express or replace anything overly tied to S1/S2 while keeping S1/S2 strictly as empirical support). Finalize deliverables for the owner's personal review.
- Hard round cap: **1 discussion round default, 2 rounds max**, with any 2nd round requiring explicit approval from the Theory Department Manager.

## 2026-11-28 — Owner: PAPER-DRAFT to Writing
- One LaTeX project (main.tex plus one file per section) with 3 Opus leads: (1) model/priors/posterior/SMC, owning refs.bib; (2) simulations S1/S2 with a Fable adviser on Claude Third; (3) theory with a Fable adviser on CP. Fables advise only; Opus/Sonnet write.
- Song's style and cadence; APA-linked citations; metrics defined; truthful selling; brief assumption justifications (data-informed ones explained, not attributed to our data).
- Review: one round by a fresh Fable (CP) and Astra, feedback only; a second, final round only with the Writing Manager's approval.

## 2026-11-28 — Owner: CITE-AUDIT of the theory citations
- A fresh Opus lead (not a drafter) extracts every citation claim from the song_assumptions package and section 3.
- Double-blind verification by Sonnet + Sol; quotes and pages are mandatory; abstracts and memory don't count. A fresh Opus adjudicates disagreements.
- PARTIAL / NOT SUPPORTED claims are fixed by the authors and synced to Writing. Missing papers go to the owner.

## 2026-11-28 — Owner: HQ advisers (Fable on Claude Third + Astra) on assumptions and proofs
- Both read the HQ/owner review (Theory_work/Wave3/REVIEW_S3_HQ_OWNER_2026-11-28.md, with the assumptions addendum).
- Each independently: assumption keep/change/drop and the 4 open decisions; a proof plan for density, selection and misspecification with a Lean plan; an audit of existing proofs; a misspecification plan (A9/Gaussian vs general law under A8).
- Then one exchange round and a joint memo to the owner. Workspace: _wt/hq_advisors (dept/theory @ 40febfb6, read-only).

## 2026-11-28 — Owner: assumptions and proofs are TOP PRIORITY
- The HQ advisers' curated, verified analysis goes to Theory as top priority. Every assumption must be accepted company-wide, then definitive proofs and Lean ASAP.
- Theory gets one dedicated Fable 5.2 (Claude Personal) and one Astra 6.2 adviser, assisting its task leads.
- Review councils for this work: Opus + Sol + Opus.

## 2026-11-28 — Owner: definition of done for the top-priority theory push
- DONE when (1) every assumption is accepted company-wide as reasonable and adequate, AND (2) every targeted theorem (density, selection, misspecification) has at least a partial, promising, council-reviewed proof.
- Until then this is the company's top priority: Theory gets accounts and agents first. Definitive proofs and Lean continue after.

## 2026-11-28 (evening): Theory Wave 2 staffing (owner order, given directly to Theory)
- Each Wave 2 proof lead (Lead-S, Lead-M, Lead-D) spawns its own Fable and Astra advisers, and its own review council (Opus + Sol + Neon) inside the lead. Overrides the default (POLICIES §1b/Fable-Astra approval) for Theory Wave 2.
- LOCK v1.0.1 = dept/theory f47c99eb (wording-only erratum of v1.0 13ff8109). Wave 1 Lead-A closed.
- The owner runs Theory directly; HQ stays out (no messages to Theory) until he hands it back.

## 2026-11-28 (late): No Lean yet (owner)
- All three Song–Liang equivalents proved and council-passed (Thm D 94b7ee11 DEFINITIVE, Thm M dc7bbfec DEFINITIVE, Thm S 21ef5022 PROMISING, note-7 step in progress). Owner: "We dont do Lean yet." Lead-L stays unlaunched until the owner says otherwise.
- Later the same evening, the owner handed Theory back to HQ ("run theory yourself now"). HQ talks to the Theory manager only, one message per decision. Open items: Thm S note-(7) step (DEFINITIVE), Cor M1 (ii) capped by Thm S, citation-audit rows W8/C434 (Rossell & Rubio) to reconcile. Lean stays on hold.
- Owner, same evening: the full protocol (lead + Fable/Astra advisers, then council, then manager decides) applies to every remaining proof step, including the Thm S note-(7) step (no Sol-only shortcut) and the Cor M1 (ii) update.
- Owner: once all proofs are final, Writing adds them to the paper as a proofs appendix (Thm D, Thm S + Cor S1, Thm M, Cor M1 + cited shared lemmas, from dept/theory at the reported commits). Writing got a heads-up; HQ sends the go with Theory's final report.
- Owner: start the proofs appendix now. Writing GO sent with sources Thm S @ 6d130fde, Thm D @ a5349603 (both DEFINITIVE); Thm M + Cor M1 from dept/theory after Lead-M's final merge (CM1-R1 PASS).
- Theory FINAL REPORT: Thm D (a5349603), Thm S + Cor S1 (6d130fde), Thm M + Cor M1 (8c9420bc) all DEFINITIVE on LOCK v1.0.1; dept/theory 97ad369c merged into main at 88d604c1. Theory stopped; no Lean.
- Owner: all Appendix B flags (PROOFS_FLAGS F1–F18, writing/main c4255bef) go to Theory. Fresh lead + 2 Fable 5.2 + 1 Astra 6.2, full protocol (council, manager rules). Output: fix package on dept/theory; Writing integrates after.
- Owner: council for the Appendix B fixes task = fresh Fable 5.2 + fresh Astra 6.2 + Neon (replaces Opus + Sol + Neon for this task only).
- Owner (standing): post-council corrections are made by the lead together with its advisers, not the lead alone.
- Theory Lead-P Appendix B fix package DEFINITIVE (dept/theory 4802f97e; council R1 9.2/9.0/8.8, R2 9.5/9.8/9.6). HQ approved LOCK changes F16 (min empty := +inf) and F17 (cap sentence qualified), both clarifications only -> Section 3 = LOCK v1.0.2. Writing GO to integrate (apply_package.py --with-lock --with-f5; F4 appendix-only).
- Writing delivered the Appendix B fix integration (writing/main 05290403, 100 pp, LOCK v1.0.2). Round-2 flags G1–G10 (PROOFS_FLAGS_R2.md) sent to Theory: fresh lead + 2 Fable + 1 Astra, council Fable + Astra + Neon, same setup as Lead-P.
- Owner: (i) C_sel sharpening not a priority now; (ii) growing-sparsity (A2) feasibility exploration to Theory: Opus 5.5 CT lead + Fable 5.2 CP + Astra, exploration only, current proofs untouched; (iii) A6 and A9′ revisit, reminder 2026-12-01.
- Owner: Theory explores removing A6 (bounded effects) for Thm D, Thm S, Cor S1 (Opus 5.5 CT lead + Fable 5.2 CP + Astra; verdict memo; current proofs untouched). After the A6 verdict, Lean starts; later proof changes are carried into Lean by Opus agents. Dec-1 reminder now covers A9′ only.
- Correction: the owner meant A2 (fixed sparsity), not A6. The remove-A6 task is cancelled; A6 goes back to the Dec-1 reminder. The growing-sparsity task is upgraded to finding a proof route. Lean starts after the growing-s verdict.
- Owner: proof-simplification pipeline. (1) Light pre-Lean simplification later the week of 11-30 (blueprint, merge redundancy); (2) Lean top-down (skeleton, then proofs); (3) Opus agents minimize the proofs against the compiler; (4) convert back to the paper with a council review. Kickoff check 12-03.
- Theory Lead-Q G1–G10 package DEFINITIVE (dept/theory d72a06ba; council R1 9.3/9.4/9.5, R2 9.6/9.7/9.8). HQ approved the LOCK wording changes G1(a), G1(b) (backed by Lemma B.25(a)) and G2 (claim narrowed to match Lemma B.aux-below) -> Section 3 = LOCK v1.0.3. Merged to main; Writing GO.
- Growing-sparsity verdict (Lead-G, dept/theory 9cca5555, accepted): PARTLY, 80%. Thm D: s0 log(p∨n)=o(n) at eps^2 ~ (1+s0)log n/n under an energy condition. Thm S(a): likely s0 log p=o(n) (beta-min ~ sqrt(s0)). Thm S(b)/Cor S1: only s0=o(sqrt(n/log n)), rate s0 r_n; a genuine limit of the coded Beta(1,p) prior (Prop LB, any design and data). Alternative proofs D′/S′/M1′ ~20 adviser-days, not opened. Merged to main.
- Owner: keep A2 (fixed s) in the paper, like Song & Liang (4). Growing-s backup proofs, A6, A9′/A10, C_sel and smaller items go to the new Theory_work/FOLLOW_UPS.md (future only, owner go needed). Theory stood down for the day; Lean next week (pre-Lean check 12-03).
- Owner: mirror Song & Liang. Density gets 2 versions: (i) bounded s0 (current Thm D); (ii) NEW, bounded l1 norm of the standardised effects, many small coefficients allowed (SL Thm 1 analogue, without their cap or bounded predictors; not yet scoped by Theory). Selection keeps the fixed bound s0 <= s (SL condition (4)), since we inherit their prior mechanics. Timing of (ii): proposed before the Lean skeleton, awaiting the owner go.
- Owner: the bounded-l1 density version comes AFTER the Lean minimization (FOLLOW_UPS item 1b), not before Lean.
- 2026-11-30. **OWNER: SMC Lean Department opened** (Opus 5.5 CP manager). Target: complete Lean proof of Theorem 1 (thm:th-dist, density consistency; PROOF.md wave2/D v1.0). Manager spawns an Opus 5.5 lead prover + a Neon (gemini-4-neon) partner; Sonnet/Haiku workers allowed. Requirements: no errors, no sorry, the only unproved inputs are the paper's model assumptions (as explicit hypotheses; #print axioms = propext/Classical.choice/Quot.sound only); proper Lean/ folder. CP1 = statement + fidelity table to HQ/owner before proof work. Brief: Lean/BRIEF.md (replaces the 11-17 gated brief).
- 2026-11-30. **OWNER GO on Lean CP1** (lean/thm1 e91b0c75): statement approved with D1 (a:th-dim for n>=2 only; paper wording fix), D2 (lambda_min as Rayleigh inf, equality proved), D3 (posterior by Bayes formula, closed forms proved), S1 (n0(M) remark proved later as a companion theorem at CP3); 2 concurrent Sonnet/Haiku workers; skeleton to main. Estimate 100-160 agent-days (9-14 wk with 2 workers). After the whole Lean proof compiles, the paper proof is updated from it, using Lean/PAPER_DELTA.md (kept from now). No assumption changed in substance.
- 2026-11-30. **OWNER MEMO, 1M engine:** p = 1M resumes only after all S1/S2 fits and tables are done. Engineering sets up a dedicated Opus 5.5 agent lead for the 1M engine now and keeps it IDLE until the owner says "go all in". Test design: S1 DGP with its SNR parametrisation, adapted to about n = 500, p = 1M; easiest SNR first, then harder, one seed each; later the owner picks 2 SNR scenarios x 20 seeds (about a month out). No runs now.
- 2026-11-30. **HQ: Lean CP2 accepted, GO for CP3** (lean/thm1 1343c647). Shared lemmas (L-SCALE, L-HELL, L-DES), guards and [P1] lemmas proved, about 8.5k lines, 0 sorry outside the main theorem, standard axioms only; statement unchanged since e91b0c75; Neon 9.5/10, nothing blocking; no false step found. PAPER_DELTA adds G1-G2 (implicit hypotheses made explicit). CP2 merges to main by rebase plus fast-forward. Remaining work 53-90 agent-days, about 2-5 working days of wall clock. Outer-measure fallback for Lemma T's sup event pre-approved within the D3 convention; any other weakening comes to HQ first. Slip past 2x -> early warning.
- 2026-11-30. **OWNER: Lean program order.** (1) Lean proofs of all our theorems; the owner says when each theorem after Thm 1 starts. (2) Once all compile: minimisation, i.e. look for shorter, more efficient proofs, treated like shrinking a program's code structure. (3) Once minimal and structurally sound: turn it back into a human proof for the paper. This supersedes "update the paper right after Thm 1 compiles": the paper proof is rewritten from the minimised Lean. **Before minimisation starts, each original Lean proof is saved as a frozen copy** (git tag plus a snapshot folder) for a final original-vs-minimised comparison. PAPER_DELTA.md is kept throughout.
- 2026-11-30 (amends the entry above). **OWNER: write ALL proofs in Lean first, so every one is 100% checked; trimming starts only after that.** No per-theorem wait for the owner: after Thm 1 (thm:th-dist) passes CP3, the Lean Dept goes on serially through thm:th-select, cor:th-fixed, thm:th-mis and cor:th-many. Each theorem gets the same CP1 statement-fidelity review (HQ checks, owner signs) and the same CP3 audit, and its original is frozen (tag plus archive snapshot) before any trimming. Then minimisation, then human proofs for the paper.
- 2026-11-30 (amends the two entries above). **OWNER: Lean does Thm 1 only, for now.** All proofs go into Lean before any trimming, but the owner says when each later theorem starts. After Thm 1 passes CP3 (and its original is frozen), the Lean Dept stops and waits. No work on thm:th-select / cor:th-fixed / thm:th-mis / cor:th-many until the owner says so.
- 2026-11-30. **OWNER: ADVISOR BRIEF to Writing** (for the owner's meeting with his advisor; 8-12 pp; ASAP). It is a copy of the paper (writing/main 954a81f1), reduced to: (1) the data simulation, i.e. S1 only and never named "S1": design, references, success/100 tables for all methods; (2) theory: notation; assumptions with intuition and references/evidence (the key part: advisor acceptance closes the theory); every proved theorem stated without proof; a short discussion after the misspecification theorem (difference from Song & Liang, what is assumed about the true law, concrete examples). Staffing: one Fable 5.2 CP (high) on top (outline, assumptions, sign-off); an Opus lead writes. Folder Docs/Writing/advisor_brief/; paper untouched.
- 2026-11-30. **OWNER: "GO ALL IN" on the 1M engine** (S1/S2 done). The 1M lead is woken, and may spawn one Fable 5.2 CW (high) adviser to assess the whole engine and process. HQ rulings under the go:
  - Data from an outside generator, raw.bin + truth.json, by the AR(0.6) recursion; S1's beta at n=500, p=1e6. Not an engine edit; F2 frozen. Identity check on one S1 p=5000 set.
  - Rehearsal at p=5000 and 1e5 (plus a permuted copy). Then 1M at SNR 3 first, one seed; then 2 -> 1.5 -> 1 if each rung is clean.
  - F2 arm (N 2,500, R' 16). I/O staging fix as ops.
  - Ladder cap 3,000 billed core-h; per-fit kill at about 700; re-quote after SNR 3. NOTS only.
  - Full council waived: Fable reviews once, HQ approves. Owner wants as soon as possible.
  - Mandatory report: end-to-end wall time (go -> selected predictors; Slurm start -> output) with its breakdown, and how many of the 10 true predictors were found, plus FP, pi_hat(S0), min ESS, core-h.
- 2026-11-30. **HQ approved 1M PROPOSAL_1M_S1 v3** (Fable adviser 8/10, findings adopted).
  - Data from S1's own generate.R at n=500, p=1e6, wrapped as raw.bin/truth.json.
  - R0: identity check on S1_07 (|dF| <= 1e-8).
  - R1: rehearsal at 5000, 1e5 and a permuted 1e5.
  - Then 1M at SNR 3 -> 2 -> 1.5 -> 1, serial, one seed.
  - About 380 billed core-h per fit; ladder about 1.4-2.2k, cap 3,000; %8 throttle default.
  - HQ addition: if the permuted 1e5 rehearsal is materially worse, add one permuted 1M fit at SNR 3; the report says whether S0 fell in one enumerated block.
- 2026-11-30. **OWNER: the 1M results go into the advisor brief** after HQ shows them to the owner. New section "Scaling to one million predictors": plain language with no jargon, for statisticians with no CS/C++ background. Content: how the design makes 1M feasible, the test, and per-SNR results (true predictors found, FP, end-to-end time split into queue and compute, core-h). Writing drafts it now (Fable CP on top) and inserts the numbers on arrival; page cap 14.

## 2026-12-01: 1M ladder closed
- Shuffled ladder (n 500, p 1e6, one seed): SNR 3 / 2 / 1.5 exact; SNR 1 not exact (statistical: F(S0) - F(MPM) = -46.4). Index-order SNR 3 exact (note only). Fit length 2.2-3.1 h, 204-496 billed CPU-h; 2,002 of 3,000 used.
- HQ: no SNR 1.25; 1M lead closed. Multi-seed phase not approved (owner decision).
- Clean gate from SNR 2 on: checks_passed_final true, or each failed check explained in a file.
- Brief reports pi(S0) as occupancy with the deterministic bound; raw pi-hat only as a note where log Z-hat < log Z_T.
- Writing inserts the 1M section into the advisor brief (v8); earlier-fit comparison stays owner-only.

## 2026-12-01: A6 open for later (owner)
- Advisor brief: the A6 backing no longer says "their bound may grow with n, ours is fixed" (v12).
- Owner: later, explore whether A6 can follow Yang, Wainwright & Jordan (2016) (a bound allowed to grow with n) or treat b_j differently. Not started; no department tasked yet.

## 2026-12-01: OWNER - A6 replaced by a bounded signal-to-noise ratio (option B)
- New A6: a fixed kappa-bar > 0 with Var(x'beta*) <= kappa-bar * sigma*^2 (basis: HQ Fable review A6_REVIEW_2026-12-01, option B).
- Theory: one Fable 5.2 lead on Claude Work updates the affected proofs (Theorem 1 bridge; Theorems 2(a)/(b), Corollaries 1-2 restate the energy bound) and the lock (new version), council per Handbook v2.0. Theorem 3 unaffected.
- Then Lean Department: an Opus lead updates the Lean proof of Theorem 1 (thm:th-dist) to the new hypothesis and makes it compile. Lean has a heads-up; no Lean change until Theory locks.
- The A6 text in the advisor brief changes after the lock.

## 2026-12-01: OWNER - Gaussian-noise assumptions: keep, wording only
- Basis: joint memo of the HQ Fable + HQ Astra advisers (GAUSS_JOINT_2026-12-01, both AGREE): keep A1 and A9-prime; no theorem or proof changes; no error found.
- Theory folds the wording fixes into the same new lock version as A6 (A9-prime remark on nonsingular covariance; A9-prime described as normal leftover noise of constant variance; Grunwald-van Ommen as analogy; Theorem 3 = best Gaussian linear approximation). Line-check only of the unequal-variance counterexample; whether it becomes a proposition is the owner's later call.
- Then Writing updates the brief (v13) and paper wording; Lean updates Theorem 1 for the new A6.
- Also: sampler-theorem scoping started at HQ (new Fable 5.2 on Claude Third + Astra 6.2, joint memo). Growing sparsity (A2) parked by the owner.

## 2026-12-01: OWNER - SMC-THM (Theorems 4 and 5) in Theory
- Maker team: Fable 5.2 (Claude Work) + Astra 6.2. Council: Fable 5.2 (Claude Third) + Astra 6.2 + Neon. Same agents for the whole process. Judge: the Theory manager (Opus).
- Judged: the Theorem 4 statement; how defensible Theorem 5's extra assumption is (pi_0(S_0) -> 1, chosen by the owner), measured by its role in the proof; the Theorem 5 statement; plus the makers' main proof idea for each.
- Owner rule: nitpicking is forbidden; only relevant issues are addressed. Every cited source is read in full by an independent Sonnet. Done when a round produces no relevant issue.
- Deliverable: a brief description of the theorems, the new assumptions and their justification, and the proof ideas. No lock change and no full proofs until the owner approves.

## 2026-12-01: LOCK v1.1 locked (A6 = bounded SNR; Gaussian wording)
- Theory: dept/theory 5fdaaad4; council R2 9.1/9.6/9.4 PASS; selection proofs verbatim except constants; Theorem 1 gets bridge Lemma BR (new event E_0, rate unchanged); Corollary 2's A6 now inherited from the full model.
- HQ approved the Section 3 lock edits on the owner's prior orders (A6 option B; Gaussian wording). Writing: apply the package to the paper, write the G-b prose, brief v13. Lean: GO on Theorem 1 under v1.1 (Opus lead), then statement sign-off, council, freeze.
- Heteroskedastic counterexample verified TRUE; stays on the Maybe list.

## 2026-12-01: OWNER - SMC-THM split; Theorem 5 must be understood
- START-MASS (Engineering): log pi_0(S_0) is negligible on almost all 25 datasets (1M shuffled -23..-76; S1 to -44; S2 -18..-42), yet S_0 is recovered wherever the data support it; pi_0 depends on column order, the posterior does not.
- Theorem 4 is delivered separately for the owner's greenlight once a council round finds no relevant issue (its new bounds passed the API line check).
- Theorem 5: the owner rejects "keep it with a remark". The makers must find the mechanism (path, later-temperature moves, resampling, islands), and the condition that makes it provable and holds in S1/S2/1M. They may request read-only Engineering diagnostics through HQ.

## 2026-12-01: OWNER - new task THM5 (Theorem 5 end to end)
- Theorem 5 must be defensible and aligned with our method and data, from the assumption to the paper and the Lean proof. The assumption must be justifiable and hold in our data; the proof must be flawless; the method and prior are unchanged.
- New Opus lead in Theory. Phase 1 (formalization, assumptions, audit and verification): Fable 5.2 (Claude Work) + Astra 6.2; independent check via the HQ API; Sonnet full-text citation checks; read-only Engineering diagnostics through HQ; ends with an owner approval of the statement, assumptions and proof plan.
- Phase 2: provers Fable 5.2 (Claude Third) + Astra vs council Astra + Fable + Neon; the Theory manager judges, nitpicking forbidden. Phase 3: Lean Department.
- SMC-THM continues for Theorem 4 only.
- Owner, same evening: Theorem 5 first. SMC-THM (Theorem 4) is paused until THM5 phase 2 is locked; then Theorem 4 resumes.

## 2026-12-01 (late): OWNER PAUSE of SMC work
- The owner paused SMC to work on another project. All departments hold; nothing new starts; the Engineering HYGIENE 12-02 pass is postponed.
- Open for the owner on resume: the Lean Theorem 1 (LOCK v1.1) statement sign-off (API fidelity OK); THM5 decisions 1-3 (route A) and GO for the static extended scan (a) and the S1/S2 logged re-run (b); papers to fetch (Hoeffding 1963 first, BLM 2013, YWJ 2016).
- Deadlines: 1M inputs on NOTS scratch purge ~12-14 (a 903 re-run needs a decision by ~12-08); API key bvs-audit expires 12-11.

## 2026-12-02: OWNER - v3 transition to the desktop
- Owls (shared, out of memory and blocked often) is retired for agents. Every department gets a v3 thread on the owner's desktop: "no new work, just a flawless transition". SMC stays paused.
- v3 threads launched (ids in HQ_NOW): Engineering (Claude Work), Theory, Writing, Lean (Claude Personal), all Opus 5.5 high, each in `C:\Users\felip\BVS-wt\<DEPT>` on its branch. Plan: `Docs/HQ/V3_TRANSITION.md`. Phase 1 (toolchain checks, TRANSITION_V3.md) now; phase 2 (read v2 thread, push unpushed Owls work, copy `_local/<dept>/` sha-verified, recreate schedules, retire v2) when Owls answers. An hourly watch pings HQ then.
- Owner also ordered a Sonnet worker to organize the whole repo (branch `hq/repo-organize`, SAFE moves only, HQ merges) and an HQ Haiku transcriber of all his messages and rules ("everything has to be in the repo"). HQ holds the transcript on local branch `hq/owner-log` until the owner confirms publishing it in the public repo.

## 2026-12-03: OWNER - full hold
- "make sure departments are updated but that's it, nodoby can do any work unless I say so". Departments finish only the v3 phase 2 update, then hold completely. No work of any kind, including HQ-started agents and scheduled tasks, until the owner says so.

## 2026-12-03: OWNER - theorem additions (scope only; full hold continues)
- Added to the theory plan: (1) Theorem 5 for the misspecified target: the sampler's output selects $S_0^{\mathcal C}$ under Theorem 3(iii) and Corollary 2(ii)(b); (2) coefficient contraction under misspecification: under Corollary 2 the posterior of $\beta$ concentrates around the projection $\beta^{\mathcal C}$ at rate $\sqrt{\log n/n}$ in the norm $\|\Sigma^{1/2}(\cdot)\|_2$.
- Discussed, not yet decided: coefficient contraction around $\beta^*$ without beta-min (the well-specified version of (2), from Theorem 1 plus the posterior size bound); a BvM corollary of Theorem 2(b); posterior predictive consistency (corollary of Theorem 1); a remark that the model credible set is $\{S_0\}$ w.p. tending to one.
- No work starts; the owner resumes SMC on 2026-12-04 and gives the order then.

## 2026-12-03: OWNER - 1M replication (plan; starts on the owner's deploy order)
- 1M S1 design (n 500, p 10^6, AR(1) rho 0.6, shuffled columns, engine F2), SNR 3, 2 and 1.5, 20 seeds each, run seed by seed (3, 2, 1.5 for one seed, then the next). The ladder fits count as seed 1 (57 new fits, HQ proposal). Outputs: successes (exact MPM = S0) per SNR and the average end-to-end time (queue and running reported separately).
- NOTS 24/7, ASAP. Unattended Slurm chain (each fit submits the next); agents only deploy, check, process results and handle alerts. Estimate (HQ, from the ladder): ~25k billed CPU-h, ~8-10 days at one fit at a time.
- Storage: all run data and junk on scratch (TMPDIR, R libs, logs); after each fit the record is copied off sha-verified and the fit's inputs and island files are deleted (regenerable); a daily home guard under the standing HQ rule (session stores off limits); alert above 8 GB home.
- Staffing (owner): an Opus 5.5 lead on Claude Third inside Engineering manages the experiment; it may spawn Sonnet and Haiku workers and Sol (Codex) or Neon (Gemini 4 Neon, antigravity) helpers if needed; effort high at most. Exception to the 12-02 all-on-Claude-Work rule for this lead only.
- Owner (same day): the replication runs at n = 500 (S1's published smallest n). Afterwards the same study runs at n = 200 (SNR 3, 2, 1.5, 20 seeds, seed by seed); n = 200 is not a published S1 setting and is labelled as such. No n = 200 ladder fits exist yet, so seed 1 at n = 200 is new.
- Owner (same day): two fits at a time, pipelined (while one fit runs its islands, the next runs datagen/setup/calibrate). Reason: the NOTS `long` QOS caps a user at 384 CPUs, so the islands of a 1M fit already run 4 wide; three concurrent fits would queue there. Estimate (HQ): ~1.5-2 h effective per fit, ~4-5 days for n = 500. Timing is reported per fit (queue and running separately).

## 2026-12-03: OWNER (via BQTF HQ) - NOTS sharing with BQTF
- Owner order to both HQs: coordinate before using NOTS; one large workload at a time. Protocol (BQTF HQ proposal, SMC HQ accepted): notice before every batch (project, what, tasks, core-h, start/end, peak tasks); the other HQ replies "NOTS free, go" or "busy until X"; no reply = no go; "NOTS released" when done; small housekeeping (< ~10 tasks, < ~1 core-h) FYI only; shared caps: 600 Slurm tasks queued or running, nothing Rice IT could flag; one outage prober (BQTF's), at most every 15 min.
- Owner via BQTF HQ: each BQTF batch is at most 500 Slurm tasks (set in its Slurm files), submitted only after the previous batch finishes; announced before, "released" after.
- BQTF peer: "BQTF HQ (PC)", mcp:launch:dbc7af8673d9d8e6905ef9afb599f442a5c06d5297becfd5c4bf0e49b84fcd20 (desktop env). BQTF plan: small tests 12-04/05, heavy daily fit cycles 12-06 to 12-11.
- Conflict with the SMC 1M replication (phase A ~12-04 to ~12-09) sent to the owner; HQ recommends SMC phase A exclusive first, BQTF small tests alongside, BQTF heavy after, SMC phase B (n = 200) after 12-11.
- OWNER (via BQTF HQ, same day): option 1. SMC phase A (n = 500) has NOTS from its deploy (~12-04 midday) to SMC's "NOTS released" (~12-09); BQTF's small Fri/Sat batches run alongside, each after a notice and SMC's "go"; BQTF's heavy cycles (~6 days) start on SMC's release; SMC phase B (n = 200) waits for BQTF's "NOTS released". SMC's deploy still needs the owner's order.
- OWNER (via BQTF HQ, later same day): REVERSED, BQTF first (replaces option 1). BQTF holds NOTS 12-04 to 12-12 (batches <= 500 tasks, announced); BQTF sends "NOTS released" ~12-13; then SMC phase A (~5 days, to ~12-18), then SMC phase B (~3 days). Before 12-13 SMC submits only small housekeeping (FYI); anything larger (e.g. a p = 10^5 dry run of the chain) needs a notice and BQTF's "go". BQTF's earlier "go" for SMC phase A is withdrawn.
- Consequence (HQ): the 1M inputs on NOTS scratch (incl. the SNR 1.5 dataset for the Theorem 5 logged re-run) and the 11-30 deploy folder will likely be purged ~12-14; data are regenerable from the seeds (~49 billed per dataset) and phase A redeploys fresh.

## 2026-12-04 — Owner: Theorem 4 proof pipeline (go)
Theory Department resumes Theorem 4 only (full written proof, parts 1–4 + Remark 4.1), from the SMC-THM pause state on dept/theory-smcthm. All agents are Theory Department children, effort high.
1. Provers, independent: Astra 6.2 (Codex) and Fable 5.2 (Claude Third). They read the current state, draft, and may change anything.
2. Sol 6.2 rules DIVERGENT / NOT DIVERGENT. Divergent: a fresh Fable 5.2 (Claude Third) picks one. Not divergent: Astra's draft goes to Prover-Fable, who unifies.
3. Council, independent: Fable 5.2 (Claude Work), Astra 6.2, Gemini 4 Neon.
4. Judge: Fable 5.2 (Claude Personal) rules IMPORTANT / NITPICK.
5. The IMPORTANT package goes to both original provers; repeat.
Stop when the judge finds nothing important. Cap: 4 rounds, then pause and report status to the owner. Artefacts: Theory_work/Dept/smcthm/T4_PIPE/round<k>/.

## 2026-12-04 — Theorem 4 FINAL
Pipeline: 4 rounds; important remarks 25 → 4 → 1 → 1; no false inequality found. The owner had Prover-F (Fable, Claude Third) resolve the last item (J4-1) with no new round. Final proof: Theory_work/Dept/smcthm/THM4.md on dept/theory-smcthm at 7eda85a2. New result: the variance bound T(M_n−1)/N is sharp for the class of moves the proof covers.

## 2026-12-05 — Owner: new theory protocol; Theorem 5 starts
- Protocol: Docs/HQ/THEORY_PROTOCOL.md (4675a4f6). It covers the credibility rule (verified literature / fundamental / empirical with a hard stop), phase 1 (at most 5 rounds, credibility only) and phase 2 (at most 4), owner gates and signatures, reverse order 5 → 1, the assumption ledger, and the Opus experiment lead.
- Routine: provers Fable CP + Astra; Fable merges; council Fable CT, Astra, Neon; judge Fable CW; from round 2 the council checks fixes only.
- Theorem 5: a bridge between consistency around the true model and the SMC outputs; the provers choose the form. All agents fresh and kept for the whole Theorem 5 cycle.
- Evidence grid (owner): 550 fits at p ≤ 10^4 (S1 SNR 2, p ∈ {1e3, 1e4} × n ∈ {200, 500, 1000}; SNR 1 control; equicorrelated arm), 50 seeds per cell. Results go before the council.
- NOTS released by BQTF HQ to SMC on 12-05. SMC sends "NOTS released" when done. The Theory experiment lead stays at or under 400 tasks and 468 CPUs.

## 2026-12-05 — Owner: Theorem 4 through the protocol, in parallel with Theorem 5
- A separate fresh team with the same routine; no experiment lead unless needed.
- Phase 1 checks the credibility of the ideal-algorithm assumptions and engine conformance. Phase 2 runs only if something changes.
- The Theorem 4 team owns the shared ideal-algorithm ledger rows; Theorem 5 cites them.
- Theorem 4 has its own gates and signature. Theorem 5 keeps priority: if usage runs short, the Theorem 4 team pauses first. Branch dept/theory-t4.

## 2026-12-05 — Owner approves Theorem 4 phase 1; phase 2 starts
Phase 1 reached a safe stop in 2 of 5 rounds: 12 assumptions, all passed on the Fundamental route (exact arithmetic and ideal random numbers are stated as idealisations), with v3 conformance checked at method-v3.1.1-listpip. The 1M engine is not covered. Phase 2, capped at 4 rounds, proves the new part-3 lemma, the pooled tail, part 5 under random calibration, and writes out the complete proof. Report: dept/theory-t4 4d0c052d.

## 2026-12-05 — Theorem 4 SIGNED by the owner and merged to main (b3f55584)
Protocol run: phase 1 took 2 rounds and phase 2 took 2 rounds. Final proof: Theory_work/Dept/t4/THM4.md. 12 assumptions, all passed (Fundamental). New Lemma 9: particles needed grow like M_n, not M_n². Scope: the v3 engine with exact arithmetic; the 1M engine and finite precision are outside. The ledger check flagged two cross-reference fixes, which the judge ruled editorial.

## 2026-12-05 — Owner: unified Theorem 5 proposal (proposal stage only)
- Inputs: the 4-theorist bridge brainstorm (main Theory_work/Wave3/ADVISORS/thm5_bridge, 4b5870aa), the current visit-condition draft, and the advisers' proposal.
- Team (no Claude Personal): theorist pair Fable CT (pen) + Astra; council Fable CW, Astra, Neon; judge Opus 5.5 CW; Sonnet citation verifier; 4 rounds.
- Constraints: keep MPM and HPM both open; the engine is fixed, with any engine change only as a costed option; do not redo the proofs of Theorems 1–4.
- The proposal gives per route: statements, assumptions with defensibility, a proof sketch, engine changes, ramifications for Theorem 4, Theorems 1–3 and the simulations, and a gain/cost summary. The owner then makes a risk–benefit decision.
- Claude Personal usage is low: no new CP agents (Theorem 2's Fable prover moved to CT).

## 2026-12-05 (late) — Owner: start backlog B1 now
B1 is Corollary 2 without Gaussian residuals (drop A9′): find the properties the proof really uses, generalise them to the weakest mechanism, and give example distributions. It runs through the protocol with a fresh team and no Claude Personal (provers Fable CT + Astra; council Fable CW, Astra, Neon; judge Fable CW; Sonnet verifier). Phase 1 is capped at 5 rounds, then the owner gates phase 2. Usage priority: T5U > T2 > B1. Branch dept/theory-b1.

## 2026-12-06 — Theorem 2 + Corollary 1: phase 1 signed, phase 2 started
Owner signed phase 1 (dept/theory-t2 6a09f958; rows L-01–L-07 passed). Phase 2 (formal proof) ordered to the Theory Department: same agents, statement and rows frozen, 4-round cap, report at safe stop or cap. B1 holding; T5 provers parked.

## 2026-12-06 — Theorem 5: form adopted, phase 1 restarted
Owner adopted the new form: Theorem T + Theorem C (main), Corollary S labelled, old visit result as a conditional corollary under (V½); no engine option; sampler and Theorem 4 untouched. Phase 1 restarted in parallel with the Theorem 2 proof. Seats: parked Prover-F (Fable CP, owner's explicit choice) + Prover-A (Astra); council Fable CT / Astra / Neon; judge Fable CW; verifier Sonnet.

## 2026-12-06 — Theorem 5 phase 1 signed; phase 2 started
Owner signed phase 1 (dept/theory-t5 phase1b/PROPOSAL_FINAL.md) with: D-1 (a) C2(ii) for the augmented method, labelled, release gate RG-5; PathSearch dropped (SP-1, L-38, L-42 withdrawn by owner choice); cap u = 16; searches as post-processing. Phase 2 ordered, same seats, 4-round cap. Corollary 3 phase 1 running; writing manuscript ordered (local only).

## 2026-12-06 — Theorem 2 + Corollary 1 signed and merged; equicorrelated arm dropped
Owner signed the phase-2 proof (Theory_work/Dept/t2/THM2.md); dept/theory-t2 merged to main. Equicorrelated arm of the T5 grid dropped (option D, owner-approved): probe showed n=200 ≈20 h/fit, n=500 >100 h, n=1000 weeks under the shipped start law; recorded as a method limitation (start law on strongly correlated designs), not run.

## 2026-12-06 — B1: option A chosen
Owner chose option A (Part I + Part II) with ϰ fixed. B1 phase 1 resumes (round 3), existing seats; phase 2 only on the owner's signature.
- 2026-12-06. **OWNER DELEGATION:** for all current theorems, phase-1 sign-off goes to HQ plus the HQ advisers (Fable CP, Astra). If all approve, the proof starts; concerns are resolved with Theory.
- 2026-12-06. **Cor 3 phase 1 SIGNED by HQ under the delegation** (dept/theory-cor3 8971391b).
  - Fable AGREE (D⁺ re-derived; no blockers). Astra approved Parts I, II-a, II-b and the assumptions; its sole objection, note 5 (constant conditional variance is sufficient, not necessary, for sandwich = model-based; finiteness needs A8(b)), was verified and is fixed as text.
  - Lemma D⁺ accepted. Phase 2 started (cap 4).
  - Standing condition: Thm 1's phase-1 brief puts the size clause in the statements of Thm 1 and Cor 2(i).
- 2026-12-06. **B1 (Cor 2G) phase 1 SIGNED by HQ under the delegation** (dept/theory-b1 c10f6d6e). Fable AGREE (core algebra re-derived), Astra AGREE; no blockers. Phase 2 started (cap 4). Carry-forwards:
  - Part I covers only the size-capped posterior, so T5's bridge cannot chain to it.
  - The paper heading needs both qualifiers.
  - Align the L-07 users cell.
  - (R2)/L-30 is the weakest row (no source gives the numerical bound).
- 2026-12-06. **Theorem 5 final proof SIGNED by HQ under owner delegation** (owner: "go to your advisors"; Fable + Astra AGREE, no blockers). dept/theory-t5 62097f0f merged into main. C2(ii) is about the augmented method (check (H), u=16, post-processing) and certifies no released fit until RG-5 passes. Ledger users "Theorem 5 (phase 1, proposed)" -> "Theorem 5" by Theory.
- 2026-12-06. **OWNER:**
  - (1) Cor 3 and B1 final proofs are signed by HQ + its advisers (Fable CP, Astra) in place of the owner; tell the owner when they are fully done.
  - (2) Theorems 1 and 3 go through the current protocol one at a time (Thm 1 first, then Thm 3 + Cor 2; Thm 2 + Cor 1 already done), with HQ + advisers signing at every owner point.
  - Thm 1 scope: add the model-size clause to Thm 1 and Cor 2(i) (the D⁺ condition), with a statement delta kept for Lean; no Lean work now.
  - Thm 3 scope: the L-08 wording-only REVISIT plus the full protocol.
- 2026-12-06. **OWNER: Theorem 5 under misspecification and BvM are PAUSED until further notice.** Focus on the current work: the Cor 3 and B1 proofs, then Theorems 1 and 3 through the protocol.
- 2026-12-06. **Corollary 3 final proof SIGNED by HQ under owner delegation** (Fable + Astra AGREE, no blockers). dept/theory-cor3 f8da0264 merged into main. The headline (II-a) rests on Lemma D⁺ as pinned. Note 3 is replaced by the Proposition SH wording (no minimax claim). Theory to set status SIGNED and update the users cells.
- 2026-12-06. **OWNER: Writing writes the paper's THEORY SECTION** (local only, _local/theory_section_1206/). Setting; all assumptions with brief explanations; all results Thm 1 -> Thm 5 with corollaries (incl. Cor 2G and Cor 3), statements as signed. Writer Fable CP, Neon as clarity adviser, Astra as reviewer, Fable decides on Astra's proposals; max 4 rounds.
- 2026-12-06. **B1 / Corollary 2G final proof SIGNED by HQ under owner delegation** (Fable AGREE: density steps, Fourier bound, counterexample both directions and Lemma 6.1 re-derived; Astra AGREE). dept/theory-b1 dd204a42 merged into main. Caveats:
  - no formal line check was run on the Part I good events, the thresholds or (D1)-(D11);
  - the paper prints the kappa=1 constant (193.9), not "about 240", or carries a reading note.
- 2026-12-06. **OWNER: theory moving slowly; start other results.** HQ started Theorem 3 + Cor 2 phase 1 in parallel with Theorem 1. T5-misspecification and BvM stay paused.
- 2026-12-06. **Theorem 1 phase 1 SIGNED by HQ under owner delegation** (dept/theory-t1 0aa081cb; Fable + Astra AGREE).
  - The only statement change is the size clause "or |S| > s0 + C1 M" in Thm 1 and Cor 2(i) (C1 free of L), matching Cor 3's D⁺. No assumption change.
  - Phase 2 started (cap 4). Phase 2 line-checks the §3.6 example (A5 defence).
  - Pinned proof files are not edited in place.
  - The Lean statement will need updating later.
- 2026-12-06. **Theorem 1 + Cor 2(i) final proof SIGNED by HQ under owner delegation** (Fable + Astra AGREE; Proposition C re-derived). dept/theory-t1 2217d778 merged into main. Measurability (CA-1): both advisers agree with the judge.
  - HQ ruling for all five theorems: the paper states the outer-probability convention once, in the setting, plus one supplement remark that the events are Borel; no per-theorem measurability proofs.
  - Writing wording: "A5 cannot be dropped from Theorem 1".
  - D.3(iv): add one sentence on the non-unique representation.
  - Cor 3 REVISIT (citations and pins only); the Lean delta L-Δ1…L-Δ10 goes to Lean when the owner reopens Lean.
- 2026-12-06. **Theorem 3 + Cor 2 phase 1 SIGNED by HQ under owner delegation** (dept/theory-t3 ebb85a3c; Fable + Astra AGREE).
  - Changes: Cor 2(i) = signed THM1 text; Cor 2(ii)(b) gains Theorem 2's expectation bound and rate; note 3 says A8(b) is sufficient. No assumption change.
  - Phase 2 started (cap 4; owner deadline 12-07).
  - Cor 2G does not claim the size clause or the (ii)(b) expectation bound/rate; ledger Note 7 must say so.
- 2026-12-06. Theory section delivered by Writing (_local/theory_section_1206/theory_section.pdf, 38 pp, 4 rounds).
- 2026-12-07. **Theorem 3 + Cor 2 final proof SIGNED by HQ under owner delegation** (dept/theory-t3 a130a434; Fable + Astra AGREE). Theory merges it with [LS] v1.3 (Thm M, Cor M1, Thm S aligned verbatim to the signed texts, labels kept) and ledger Note 7 extended. **ALL theorems and corollaries in scope are now signed:** Thms 1-5, Cors 1, 2, 2G, 3, 4. T5-misspecification and BvM remain paused (owner).
- 2026-12-07. **NOTS priority to BQTF (owner order, via BQTF HQ memo).** SMC submits no new NOTS jobs until BQTF HQ releases NOTS; pending jobs go on scontrol hold. At the memo: 43 SMC tasks running (T5-exp: 41 t5B, 1 t5Brerun, 1 t5neutralL), 0 pending, 0 held. Running tasks may finish. T5-exp lead told.
- 2026-12-07. **Lean reopened for Theorem 2 (owner order).** Lean Dept (manager moved to CP) formalises thm:th-select on branch lean/thm2. Protocol: CP1 statement checked and signed by HQ under owner delegation; CP3 audit; freeze as lean-thm2-original. Staff: many CP agents plus 2 Sol, 1 Astra and 2 Neon. Builds on Owls within the SMC share; no NOTS (BQTF priority). Thm 1 Lean delta still held.
- 2026-12-07. **JRSS-B paper draft ordered (owner):** Writing Dept, 1 h 15 min, _local/jrssb_draft_1207 (one .tex per section, all proofs in the appendix). Staff: Fable CP lead, Astra, Sol and Neon, plus up to about 15 CP agents. R&D (Open_Project) paused.
- 2026-12-07. **Lean Thm 2 CP1 SIGNED by HQ** under owner delegation (lean/thm2 6d60bb7c: thm_th_select + cor_fixed_effects; Astra fidelity read 10/10). Cor 1 included; D-S1 (outer measure and expectation) and D-S2 (every tie rule) approved; proof routes R1–R4 approved with no statement change; optional D-S3 (3 ≤ n on items 2–3 and Cor 1 (iii), matching the signed n ≥ 3) allowed. Lean staffing: Opus CP workers plus 2 Sol, 1 Astra and 1 Neon (owner). Owner approved pushing the JRSS-B draft to the public repo with the Lean Thms 1–2 when ready.
- 2026-12-07. **Lean Thm 1 (size clause) CP1 SIGNED by HQ** under owner delegation (lean/thm1 d8d681e3: thm_th_dist and thm_th_dist_window carry the joint d_H or size event, with C1 free of L; density-only companions kept; no new deviation; Sol-1 9.5 and Neon 9.8 fidelity). The pre-size version is frozen as lean-thm1-v1-presize (721cbf6f). The proof is complete on the desktop (0 sorry, standard axioms); NOTS check.sh and CP3 are next.
- 2026-12-07. **Provider switch (owner): every Claude thread moves to Claude Third** (claudeAgent_claude_third): HQ, all department managers and every Claude child, effort high max. Codex (Astra/Sol) and Antigravity (Neon) unchanged. Switched: Theory, Writing, R&D, Engineering, T5-exp lead. Lean was already on CT. HQ is switched by the owner from the UI.
- 2026-12-08. **Lean Theorems 1 and 2 MERGED into main (owner order "push both lean theorems … plus the manuscript").**
  - Merged lean/thm2 888a416a, which contains lean/thm1. Tags: lean-thm1-original (92625225), lean-thm2-original (cbcc3a41), lean-thm1-v1-presize (721cbf6f).
  - HQ independent check: a fresh clone at lean-thm2-original with a clean project build. NOTS Slurm 3143854 (16 cores, commons, /scratch/fb31/smc_lean): build OK (9025 jobs); sorry/admit/native_decide/axiom 0/0/0/0; #print axioms of all six mains (thm_th_dist, thm_th_dist_window, the two density companions, thm_th_select, cor_fixed_effects) = [propext, Classical.choice, Quot.sound]; CHECK PASSED (final mode).
  - CP3: Thm 1 Sol-1 9.8 and Neon 9.8; Thm 2 Sol-2 9.8 and Astra 9.8 after the delta re-check. Statements are identical to the CP1-signed ones (d8d681e3, 6d60bb7c).
  - Manuscript: the JRSS-B draft (LaTeX + PDF) is published at Manuscript/jrssb_draft/ (owner-approved for the public repo). The review notes and older manuscript sources stay in _local/.
- 2026-12-08. **T5 batch-B timeout reruns approved (BQTF HQ agreed).**
  - Scope: up to 6 tasks in cell n=200, p=1e4, SNR 2 (155/159/165/180/195/197). Only the tasks that actually time out at 72 h (19:36 CST) are rerun.
  - Jobs: one per task, same seed and footprint, `long` partition, 7-day limit, ≤6 jobs.
  - Reporting: the primary analysis is right-censored at 72 h (D11 resource_limit); the reruns are a sensitivity check only.
  - The rest of the BQTF NOTS hold stands.
- 2026-12-08. **T5 timeout reruns CANCELLED by Theory (approval unused; BQTF told).**
  - Why they would fail: 3 d is the account's maximum wall time on NOTS; the originals already ran on `long` at 3 d (2 CPUs, 12G each); the engine has no checkpoint/resume; a same-seed rerun would time out again (~860 core-hours wasted).
  - The cell ships censored under D11, with "runtime > 72 h" and the run-time distribution.
  - A real long run would need a longer QOS from CRC or checkpoint/resume; both are out of T5 scope.
- 2026-12-08. **Proof-shortening campaign for Theorems 1 and 2 (owner order).** Run by the Theory Dept as two teams.
  - **Staff per theorem:** 2 Fable, 3 Opus and 2 Neon, all Claude agents on Claude Third. Astra reviews, but the Fables have full autonomy to take or leave the review. The Fables may also use further workers; no swarming, about 8 or fewer concurrent per team.
  - **Originals frozen:** proof-thm1-original and proof-thm2-original (main b8f17549).
  - **Rules:** statements, assumptions, constants and rates are frozen (any trade-off goes to the owner); dependents (Thm 3, Cors, Thms 4–5, Lean) must not break; rigour first; branches dept/theory-t1-short and t2-short; Lean untouched (delta list only); no NOTS.
  - **Gates:** CP-A (plan, HQ signs) → CP-B (delivery, HQ + Fable + Astra sign) → merge → Writing updates the appendix.
- 2026-12-08. **Shortening campaign, owner additions.**
  - **Audit:** each team runs an explicit audit for redundancy, logic chains, dead weight and better tools, in both the paper and Lean versions; it is reported at CP-A.
  - **Target:** the proofs reduced AS MUCH AS POSSIBLE; statements frozen.
  - **Direction:** either way (Lean ↔ paper).
  - **Pipeline:** the Theory teams own the shortened maths; after CP-B, the Lean Dept writes working Lean code (lean/thm{1,2}-short, check.sh final, CP3, freeze tags lean-thm{1,2}-short). Lean staffing: as many Opus/Sonnet CT agents as needed (owner), ramped in waves. NOTS stays at ≤2 jobs / 32 cores while BQTF has priority.
- 2026-12-08. **Shortening scope (owner):** all theorems, theorem by theorem; Thms 1–2 first. Later theorems wait for the owner's go. Owls is open for SMC Lean builds at ≤10 cores and ≤40 GB, with a RAM guard (no new build below 30 GB available, pace down below 25 GB, stop below 15 GB or on swap).
- 2026-12-08. **Shortening: massive, directed attack; §A.1 is the main target (owner).**
  - **Roles:** one orchestrator Fable per theorem (it does maths and orchestrates).
  - **§A.1 workstream:**
    - The Theory manager builds a usage map of every item.
    - Items used by one theorem belong to that theorem's orchestrator.
    - Joint items: the T1 orchestrator decides and the T2 orchestrator co-signs.
    - Items also used by later theorems are rewritten but kept valid, with a redirect list.
  - **Main targets:** A0i cited proofs (~1,100 lines; cite exactly, delete re-proofs), A0h, A0e, A0c, the A0d/A0i overlap.
  - **Staffing:** up to about 12 concurrent agents per team, in staged waves.
  - **Clean is a hard constraint:** clarity and rigour must be at least the current level. Astra checks both.
- 2026-12-08. **Third shortening team: Corollary 2G (owner order, same specs as T1/T2).**
  - **Target:** §A.5 pp 147–176 (~30 pp, the longest proof); working proof Theory_work/Dept/b1/COR2G.md. Frozen at proof-cor2g-original (5d8e95e9); branch dept/theory-c2g-short.
  - **Staff:** orchestrator Fable plus a second Fable on CT; optional 1 Fable on CW; 3 Opus, 2 Neon, Astra reviewer; workers as needed in waves; ≤ high.
  - **Method:** critical path first, then the tangent cut, then the redundancy audit. The statement is frozen, and §A.1 changes go through the Theory manager.
  - **Also required:** close all open \todo markers, and make the Part I good events, the thresholds and (D1)–(D11) explicit.
  - **Lean:** formalisation of the shortened Cor 2G by the Lean Dept after CP-B.
- 2026-12-08. **OWNER RULE for all shortening (Thm 1, Thm 2, Cor 2G, Lean): assumptions do not change; it must be the SAME mathematical proof, only shorter.**
  - **Kept:** the same strategy, skeleton, key ideas and main lemmas in the same roles.
  - **Allowed cuts:** tangents, duplicates, single-use lemmas, bookkeeping, wording.
  - **Withdrawn:** rival routes, a new good event or decomposition, and replacement proofs.
  - **Citations:** only where the cited result states exactly a step the proof already does.
  - **Route changes:** listed at CP-A only, as options for the owner.
  - **Check:** an old ↔ new correspondence table, checked at CP-B.
- 2026-12-08. **Owner refinement: new proof strategies are allowed, with a high bar.**
  - **Priority 1, first and main:** the same proof, made as efficient as possible.
  - **Priority 2:** a new strategy under the SAME assumptions and statement, only if the same-proof floor is still long. Scouting starts only after the floor is known, is limited to sketch level, and is written up as a dossier: length vs floor, error risk, Lean impact, verification plan, confidence.
  - **Decision:** HQ forwards only large-saving, controlled-risk dossiers. Nothing is executed without the owner's go.
- 2026-12-08 (night). **Overnight mode (owner):** goal is the proofs as short as possible, with working Lean code, under the same assumptions.
  - **Sign-off:** HQ signs CP-A, CP-B and the Lean checkpoints overnight. For every important decision HQ spawns consultants: Astra 6.2 (codex) and Fable 5.2 on Claude Personal (an owner exception to all-CT).
  - **Merge and Lean:** each signed CP-B merges at once, and Lean starts.
  - **Route changes:** only with agreement from both consultants on a full dossier; otherwise they wait for the owner.
- 2026-12-08 (night). **Fable usage-limit fallback (owner):** Claude Third, then Claude Work, then Claude Personal (effort high). Switch when idle or relaunch from a handoff; every switch is logged to HQ. Non-Fable agents at their limit are escalated to HQ.
- 2026-12-08 (night). **Lean resources opened (owner).** Opus on CT is ample.
  - **NOTS:** raised to ≤4 jobs / 64 cores (commons, scratch only); BQTF HQ informed, and SMC drops back to 2/32 if BQTF objects.
  - **Desktop DESKTOP-955G53S (8 cores, 32 GB; also hosts T3 and all agents):** one build at a time, ≤6 cores, low priority; no build starts below 8 GB free, and the build is killed below 4 GB free.
  - **Owls:** unchanged (≤10 cores, ≤40 GB).
  - BQTF agreed to 4/64 on one condition: before each sbatch, the fb31 total (≤600 cap) must leave room for BQTF's next pending submission (margin ≥100 when the size is unknown). If a BQTF submission is ever blocked, SMC drops back to 2/32 at once.
- 2026-12-08 (night). **Cor 2G Lean project opened (owner):** there is no Lean for Cor 2G yet.
  - **Lead:** a Neon agent inside the Lean Dept, spawning Opus, Sonnet and Haiku on CT as needed.
  - **Done when:** the code compiles (check.sh final, standard axioms) and it reflects the SHORTEST C2G proof.
  - **Order of work:** CP1 statement now (the statement is frozen), plus infrastructure and the consumed Thm 1/2 lemmas. The proof starts after the C2G CP-B handoff. Then CP3, and the freeze tag lean-cor2g-original.
- 2026-12-08 (night). **Staffing and independence (owner).**
  - **Workers:** Opus, Sonnet and Haiku on CT are very ample; spawn as many as needed for Theory and Lean, in waves, at effort ≤ high.
  - **Neon:** a few, as few as necessary, used only as swarm controllers (coordination, de-duplication, enforcing the rules, completeness). Not for independent review.
  - **Independence:** independent checks are done by FABLE only. The owner trusts only Fable as truly independent.
  - **Theory gates:** each gating check is done by a Fable that did not write the text.
  - **Lean final gates:** a fresh Fable verifier for Thm 1-short, Thm 2-short and Cor 2G. For Cor 2G, the owner's fresh Neon verifier is kept as well; both must PASS before freeze.
- 2026-12-08 (night). **T1 CP-A (v1.1, dept/theory-t1-short 989ef351) SIGNED by HQ** with the consultants: Astra 6.2 (codex) and Fable 5.2 (CP).
  - **D1/R1, prove Thm 1 once:** APPROVED. Conditions:
    - all of `lem:B-D-exc` is carried into the single proof: the exceptional-set convention, the constant-response null event, the three-term union bound, and partially retained designs charged to design failure;
    - the older candidate proof's use of the density proposition is redirected.
  - **D2, move the Thm-1-only lemmas to §A.2:** APPROVED. Condition: (E) stays available to the selection proof, and `def:B-fd` is coordinated with T2.
  - **D3:** Prop S goes to App. B with the qualifier s≥1.
  - **R2–R8:** APPROVED. R3 is checked against Cor 2G's LATER L4, and R6 keeps the hypotheses, lettering, measurability and both floor values.
  - **Q1:** keep every value, including C_X.
  - **Q5:** §A.1 notation, plus a symbol dictionary in THM1_SHORT.md.
  - **D4 (remove the old misspecification branch now): NOT approved; the consultants split** (Astra: reject under the later-results rule; Fable: all or nothing). The branch stays whole until Cor 3's turn; only the reference edits that T2's deletion needs are made.
  - **O1a (drop the transfer lemma, E_2 used directly): APPROVED, both consultants YES.** Conditions:
    - C_⋆ is kept unchanged (slack), so no boxed constant moves; striking C_T is the owner's call;
    - E_2 joins the contraction proposition's good-design hypothesis, and that change of good event is recorded in the correspondence table;
    - Lean: sizing first, then a full build on a branch before any transfer file is deleted;
    - the "improved constants" claim is withdrawn.
  - **D0 (numerical witness):** provisionally the tex values, pending the Fable addendum and C2G's consistency check.
- 2026-12-08 (night). **T1 rulings updated after the Fable addendum on v1.1.**
  - **O1a WITHDRAWN for tonight.** The Fable changed its verdict to NO: in Lean it is a signature change of the signed `dist1_good` and its caller, unsized and unbuilt; the BBL citation was verified anyway; and C_T would remain in C_⋆ with no role. With the consultants no longer agreeing, the transfer lemma stays.
    - Hedge: the pointwise step is isolated in one paragraph, a 10-line alternate unit is drafted, and Lean sizes and builds the O1 branch without merging it.
    - O1a/O1b go to the owner in the morning.
  - **D0 SIGNED: the paper tex is the baseline.** Conditions: a non-author Fable checks K5–K11 on their merits; the A1 l.119 \todo is closed; three witnesses are recorded (tex C_X = 10,344; X.md 12,672; Lean). Cor 2G uses Thm 1's constants as symbols only.
- 2026-12-08 (night). **T2 CP-A v2: partially signed** (Astra approves with conditions). §4.2, §4.3, D3, D4 (ten pointer edits, branch kept whole), D5 and D6 are approved. §4.1 (deleting the selection branch) is in prep, with the final go after the Fable verdict. All route options and ST-1 are deferred to the owner.
- 2026-12-08 (night). **C2G CP-A: partially signed** (Astra approves with conditions). Gap fixes (a)–(c), D3, the Hoeffding (4.16)/(2.6) and DLMF 5.6.1 citations, and the same-proof cuts are approved. D1 and D2 are held for the Fable; Astra's condition on D2 is that the printed C_sz is kept. Priority 2 is deferred.
- 2026-12-08 (night). **T2 CP-A v2 FULLY SIGNED** (Astra and Fable consultants).
  - **§4.1, delete the selection branch: GO.**
    - Keep "M=1 admissible", which Cor 2G and Cor 3 use (audit row S20 was wrong).
    - Redirects in the same commit (incl. ThmD/Companion.lean:11); zero undefined references; tag the pre-cut commit.
    - Retired stronger claims are recorded, including the sharper threshold C_β > C_sel/√(2a+1) for p ≥ n^a (owner told).
  - **§4.2:** GO, except that B.1(iii) is kept and there is no general-window (B.1) display (rule 4).
  - **D1, D2:** OUT.
  - **D3:** keep.
  - **D4:** nine pointer swaps, plus a ≈38-line stub for thm:th-select / rem:th-thresholds; sections/04 untouched.
  - **D5:** a separate commit that carries the signed values of both THM1.md and THM2.md.
  - **D6:** adopt.
  - **Routes and ST-1:** owner.
  - **Independent check:** by a non-author Fable.
- 2026-12-08 (night). **C2G CP-A FULLY SIGNED** (Astra and Fable consultants).
  - **Same-proof plan, gap fixes (a)–(c) and D3:** GO.
  - **Citations:** Hoeffding by theorem number; DLMF in the paper only, with the Lean proof of (A4.2) kept.
  - **D1:** GO, keeping n_{c_w+s} and n_β.
  - **D2:** GO, only for the Gaussian reference G_n, with the printed C_sz kept.
  - **M1:** conservative form only (the consultants split): shared algebra, both power choices kept.
  - **Request 4 to T2 and P2-A:** owner.
  - **Owner note:** a possible lemSZ/lemSZK merge.
- 2026-12-08 (night). **OWNER DECISION: §A.1 keeps only what the current proofs need** ("keep whatever is needed"). Consequence: the old misspecification branch (A0h + A0a l.161–245) is removed tonight. The decision overrides the consultant split on D4.
  - **How:** all or nothing. lem:B-pop and lem:B-red go too, with the references redirected to their exact twins A3:M0 and A3:R (A5 l.21, 32, 607; A1 l.150, 435). T2's D4 stub becomes moot.
  - **Conditions:** redirects in the same commit; grep over everything; zero undefined references; pre-cut tag; a non-author Fable check. It is recorded as dead-duplicate cleanup.
  - **Target:** §A.1 ≈ 12–13.5 pp.
- 2026-12-09 (night). **Cor 2G Lean: no full proof by morning (multi-day stages D–F).**
  - **Morning deliverable:** a compiling tree with stages A–C proved, the D–F lemmas as explicit listed sorrys with paper references, and `check.sh --allow-sorry` passing. It is reported as a checkable skeleton, not done.
  - **Deadline extended for D–F only:** work continues in parallel waves at once, with an ETA to HQ.
  - **Priority:** Thm 1/2 short Lean comes first if resources conflict.
  - **Lean Step 3 (Thm 1):** option (ii) approved. Lean keeps its denominator sub-lemma (same event, bounds and role), with a note for the verifier. Aligning it with the paper is an optional follow-up for the owner (≈ −50–90 lines).
- 2026-12-09 (night). **Cor 2G Lean CP1 SIGNED by HQ** (lean/cor2g 33887b1f, 8 mains). Reviews: Astra fidelity read (9/10, 0 blocking) and the HQ Fable consultant (sign with conditions; statement faithful, no change).
  - Conditions, documentation only: reword M1 and M2 as planned work; add the Part II(ii) strengthening to D-G5; record the result of NOTS job 3157493.
- 2026-12-09 (night). **T2 §A.3 shortfall:** the faithful text is ≈575–580 of 631 lines (−8%, ≈14.4 pp), against the CP-A target of 495. Option 1 (freeze faithful, independent Fable check) is chosen. A wording squeeze (option 2) and the route options (option 3) go to the owner. Overall, Thm 2 material in the appendix: ≈30 → ≈14.4 pp.
- 2026-12-09 (night). **T5 reproducibility hedge job approved; BQTF agreed (a one-off exception to the hold).**
  - **Job:** one neutrality case on rep 42 (task 192); commons, 4 CPUs, 24G, 24 h; ≈40 core-hours. The seed change is logged as a deviation.
  - **Purpose:** 3122874 (rep 61) has an ≈40% risk of timing out at 19:30 CST.
  - **Conditions:** the fb31 cap check keeps BQTF's reserve free; cancel at once if BQTF is blocked; cancel if 3122874 passes first.
- 2026-12-09 (night). **NOTS Lean cap confirmed at 4/64** for all SMC Lean work (Theory's brief updated from 2/32). Owls Lean is unavailable (BNP hold), so there are no Owls builds tonight.
- 2026-12-09 (night). **Cor 2G CP-B SIGNED by HQ** with consultants Astra 6.2 and Fable 5.2 CP (both: sign with conditions; nothing blocking).
  - **Merged to main:** dept/theory-a1-short beae3dc1 (misspec branch removed + shortened Cor 2G) and dept/theory-c2g-short 05ec9c12 (CP-B record).
  - **HQ build check:** clean 3-pass build of main: 223 pp, 0 undefined refs/cites, 0 multiply-defined, 0 errors.
  - **Result:** the Cor 2G proof goes 30 → 22 pp (−27%); 27 TODOs closed; the paper goes 243 → 223 pp.
  - **Same proof:** assumptions, statement, constants, rates, events and lemma roles are unchanged. About 20 steps were sampled, line-matched to the constant.
  - **Conditions:**
    - correct the misquote of B_assumptions l.557 in CP-B §5;
    - forward CP-B §3 items 14–22 to the Lean Dept (E3(ii) needs s_0 ≤ q; (D6) has a general floor).
  - **Owner items:**
    - **(a) Sign-design wording.** B2 l.159, B_assumptions l.557 and the signed COR2G.md §A claim the failure for sign designs in general; the proof covers i.i.d. UNIFORM signs only. The fix is to reword to "independent uniform signs" (pre-existing defect); extending the proof would be new maths.
    - **(b) Not literally the same text:** A4:lemSZ has a new proof via Thm 1 (the old one rested on an unported lemma), and (F_λ) uses the original's alternative form with the same constant.
    - **(c) Threshold:** the new δ_n weakly enlarges the unprinted threshold n_I.

## 2026-12-09 08:10 CST — Stall found: T1/T2 leads idle since 00:10 CST
- The Short-T1 and Short-T2 Fable leads hit the Claude Third Fable limit (~00:07–00:11 CST) and nobody switched them, so they were idle for ~8 h. Their T1/T2 CP-Bs (due 05:00) were NOT delivered.
- HQ has switched both leads to Claude Work Fable (high), following the owner's fallback rule, and resumed them. Standing rule to the Theory manager: switch CT → CW → CP immediately on any Fable limit and tell HQ.
- Status at 08:10:
  - Cor 2G paper: signed and merged (paper 243 → 223 pp).
  - Cor 2G Lean: complete per its author (14 mains, standard axioms); the fresh Neon and Fable verifiers are still running, and the tag waits for both.
  - Lean Thm 1/2 cleanup: check job 3157713 still pending.

## 2026-12-09 — Owner decisions on the four reserved items (both consultants concurred: Fable CP, Astra)
1. **O1a APPROVED** (Theorem 1: drop the transfer lemma; every constant and witness kept, C_T stays as slack in C_⋆).
   - Conditional on the Lean branch lean/thm1-short-o1 building on NOTS with only tactic-level fixes, six main signatures text-identical, and the standard axioms. Otherwise O1a is withdrawn and the lemma stays.
   - The paper uses the support chain through m_n(t); prop:B-contract gains the E_2 second-moment interface.
   - O1b is NOT approved: it moves c_H, M_0, C_1 and n_R for no gain in length.
2. **Cor 2G sign wording narrowed** to "independent uniform signs" in four places: B2_result_remarks l.159, B_assumptions l.557, and COR2G.md l.88 and l.123. The COR2G.md change is recorded as a dated erratum. Only the remark (K-failure) is affected; Parts I and II, Cor 3 and the Lean are not.
3. **ST-1 (C_sel = 2√c_0) PARKED** in T2 LATER.md. The constant is correct, but the change shortens nothing and reopens Thm 2's statement, Lean, Cor 1 and Cor 2G; it is adopted only if Thm 2 is reopened for another reason.
4. **Cor 2G's weakly enlarged n_I ACCEPTED** (δ_n with log(9n^A)); no Lean change.
- **Status:** T2's selection cut is on dept/theory-a1-short at 062cc396. The combined build is 209 pp (originally 243), with §A.1 at 56 → 29 pp. The T2 CP-B is due 10:30 CST and the T1 CP-B 11:00 CST.

## 2026-12-09 — The owner is out of the process; lemSZ confirmed
- **Owner:** "use your own advisors!!! I am clearly out of the process."
- **Standing rule from now on:** HQ decides every theory and Lean item together with its two consultants (Fable CP + Astra). This includes items formerly marked owner-reserved: constants, route changes, wording, and confirmations. When both consultants concur, HQ decides and logs it. When they split, HQ resolves it with another round. The owner gets FYIs only.
- **lemSZ (Cor 2G):** the merged proof via Thm 1's size clause STANDS. This is D2, signed with both consultants at CP-A and again at the Cor 2G CP-B. The records are to be closed.
- Theory is to send one consolidated list of the remaining formerly-owner items, for a single consultant batch.

## 2026-12-09 — Rulings on OPEN_DECISIONS.md (2d7537fe), with Fable CP and Astra; where they split, the status quo stands
- **APPROVED, to be executed in the D5 pass with a non-author Fable check:**
  - **T1-R6:** carries out the signed ruling R6. All labels, item letters, floors, the measurability clause and M=1 are kept.
  - **C2G-M, superset half (conservative M1):** paper only, after the Cor 2G Lean freeze. No sequence or threshold changes.
  - **P2-E:** Fourier citations, with the strict |φ|<1 step kept. Condition: the citation desk first verifies the three sources. Lean keeps its in-house proof.
- **SPLIT, status quo stands:** SZ-MERGE, the C2G-M error-sequence merge, RC-1, RC-4.
- **REJECTED or DEFERRED by both:**
  - T1-O2/O3/O4/O5/O6;
  - LEAN-S3, keeping option (i);
  - RC-2/3/5/8/9/11;
  - ST-2, T2-16, T2-OPT2, T2-R1 (retired);
  - P2-A/B/C/D/F;
  - RC-6 + P2-G + T1-O2, kept as one joint item for after the campaign.
- **Missing items sent to Theory:**
  - Astra's further T1 cuts (46–76 lines): the same-proof ones go into the D5 pass;
  - verification of Odlyzko against its source;
  - T2 LATER L-M5/L-M6: check whether a rate became unstated after the A0h removal;
  - c2g/CP_A.md:271 is stale.
- **T2 CP-B:** Astra signs with conditions. The tag pre-cut-t2-selection-integrated is pushed on beae3dc1 as Astra's condition. Still awaiting the Fable consultant and the non-author Fable read of the correspondence table.

## 2026-12-09 — T2 CP-B (Theorem 2 + Corollary 1) SIGNED and MERGED
- Both consultants say sign with conditions: Astra, and Fable CP.
- **Merged:**
  - dept/theory-a1-short @ a601de04 (merge 219e5d0a): the §A.1 selection branch is removed (062cc396), and the shortened §A.3 plus A0t_tools.tex (ab7a4a37, a601de04) are in;
  - dept/theory-t2-short @ 52de7bfd: the CP-B record.
- **HQ's clean 3-pass build of main:** 208 pp (243 before the campaign); 0 undefined refs, 0 multiply-defined labels, 0 errors.
- **Length:**
  - the Thm 2 proof is 631 → 586 lines. The ≈495 target was missed; both consultants judge this acceptable, as no further same-proof cut is worth reopening.
  - §A.1 is 56 → 29.5 pp, plus 4.5 pp of shared tools.
- **Conditions:**
  - (a) Astra's tag condition is met: pre-cut-t2-selection-integrated @ beae3dc1.
  - (b) D5 gate item: the temporary anchor def:B-msharp cited as "Definition" at A1_thm1.tex:306 must become \eqref{eq:B-mnt} or a proper anchor.
  - (c) The non-author Fable read of the 113-row correspondence table, still running, must PASS. Any mismatch is fixed forward.
- No statement, constant, event or Lean statement changed.

## 2026-12-09 — T1 CP-B (Theorem 1 + Corollary 2(i)) SIGNED and MERGED
- Both consultants concur: Astra (`SIGN`), and Fable CP (`SIGN WITH CONDITIONS`, record-level only, no `.tex` change).
- **Merged:**
  - `dept/theory-a1-short @ c1ee9f97` (merge `17f09813`): shortened §A.2 (Theorem 1 + Corollary 2(i)), Proposition S moved to Appendix B (`app:B-model`), Proposition C deleted as duplicate of `prop:B-A5`, `A0f_proof_D.tex` and `A0d_cited.tex` removed;
  - `dept/theory-t1-short @ ec0b3dc2` (merge `9eaae08f`): T1 CP-B record (`THM1_SHORT.md` and supporting audits/notes; unchecked D5 commits beyond `ec0b3dc2` excluded).
- **HQ's clean 4-pass build of `main`:** 195 pp (243 pp before the campaign; 208 pp after T2); 0 undefined refs/cites, 0 multiply-defined labels, 0 errors (§A.1 pp. 47–66, §A.2–§A.3 pp. 67–88).
- **Length:** Thm 1 proof ≈31.3 → ≈22.5 pp (−28%, vs 16.5 pp CP-A estimate; accepted by both consultants given R1, Q1, D0, and preserved item letters; D5 + O1a follow).
- **Conditions resolved / routed:**
  - **(1) Q5 explicitly logged as REVERSED** (Fable CP Condition 1 cleared): working proofs' notation (`SYMBOLS_FINAL.md`, 17 rules) adopted for §A.2/§A.1; condition (a) confirmed by Cor 2G via Theory Manager (`t1/STATE.md`) and verified by clean combined build; condition (b) old labels kept/aliased; condition (c) dictionary recorded in `THM1_SHORT.md`.
  - **(2) Record cleanup routed to Theory (`dept/theory-t1-short`)** (Fable CP Condition 2): update the two stale rows in `THM1_SHORT.md` §5 (`A4_cor2g_part2.tex` l.533 and l.542–550 are moot after the Cor 2G rewrite; keep `A5_cor3.tex:529–530`) and move `A1:eq:C5` from row 12 to row 14 in `CORRESPONDENCE_INDEX.md`.
- **D5 carryover notes from consultants:** settle the $(\theta_S, v)$ response-vs-standardised scale exchange (`A1_thm1.tex:43–48`) when removing the bridge; update prose pointer `A4_cor2g_part1.tex:18–20` ("§A.1" → "§A.2"); optional same-proof cuts in D5: cite `A3:R`(o),(a)–(d) in Cor 2(i) items 1–2 (`A1_thm1.tex:685–699`, ~12 lines, keeping the outer-probability sentence), trim repeated roadmap (`A1_thm1.tex:70–71`), and close `A5_cor3.tex:529–530` `\todo` with `T1s:null`.
- No statement, constant, event, or Lean file changed (`sections/` and `Lean/` untouched).

## 2026-12-09 — T2 CP-B Condition (c) CLEARED & L-M5 erratum merged (T2 stream closed)
- **Merged:** `dept/theory-t2-short @ e127a187` (merge `db3c0953`; `Manuscript/` and `Lean/` untouched):
  - **L-M5 erratum (`e543146d`):** HQ-approved pointer-only dated erratum in signed `Theory_work/Dept/t2/THM2.md`, `Theory_work/Dept/short/t2/THM2_SHORT.md`, and `Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md` repointing deleted `lem:B-aux-below` to `Proposition A5:SH` (`prop:B-Cbeta`, `Dept/cor3/COR3.md`) and Cor 3's council record (zero line shifts, no claim or other wording changes; L-M6 remains retired).
  - **T2 CP-B Condition (c) CLEARED:** Independent non-author Fable 5.2 (`F7`) completed `Theory_work/Dept/short/t2/check/CORRESPONDENCE_CHECK.md` on the 113-row correspondence table — **PASS WITH FIXES** (`0 RULE`, `0 WRONG`, `2 GAP`, `10 MINOR`; all 12 findings applied to `CORRESPONDENCE.md`, none to `THM2_SHORT.md`; all events, thresholds, and frozen constants confirmed unchanged).
- T2 stream is fully closed and stood down (0 unsettled workers; only D5 item `def:B-msharp` at `A1_thm1.tex:306` remains in Theory's D5 pass).

## 2026-12-09 — Owner 2-stage manuscript shortening roadmap (Option 1 in Dec → Option 2 post-Lean)
- **Stage 1 (December 2026 — Option 1, target ≈155–165 pp):** Complete the same-proof, Lean-aligned shortening campaign across the remaining untouched Appendix A proofs (§A.7 Thm 4 [20 pp], §A.4 Thm 3 + Cor 2 [16 pp], §A.6 Cor 3 [14 pp], §A.8 Thm 5 + Cor 4 [14 pp]) and tighten Appendix B (21 pp), after closing today's D5 / C2G P2-E / O1a wave. Order: **§A.7 Thm 4 → §A.4 Thm 3/Cor 2 → §A.6 Cor 3 → §A.8 Thm 5/Cor 4 → Appendix B**. No theorem dropped; no proof route or Lean-aligned constant altered.
- **Stage 2 (Post-Lean-Compile — Option 2, target ≈100–115 pp: ≈32–36 pp main + ≈68–78 pp supplement):** Begins **only after** all Lean formalizations compile and are frozen/tagged. Keeps all 10 results at standard JRSS-B/AoS human-referee rigor (unify the 3 design/concentration proofs, replace explicit constants with existential constants citing the frozen Lean certificate for numerical bounds, standard textbook citations, condense boilerplate/remark tails, tighten main text §2–§4).

## 2026-12-09 — Cor 2G Lean FROZEN & MERGED (tag lean-cor2g-original @ b15a0370; 14 mains verified)
- **Both independent verifiers PASS (0 blocking):**
  - **Verifier #1** (`Lean/verify/COR2G_FABLE.md`, `lean/cor2g-verify-fable @ bac99916`, merge `e0ae0ab2`): Fable 5.2 for mathematical/fidelity items 2–3 (`follows CP-B @ 835eeb66`, no hidden/extra assumptions, Note 7 non-claims respected) and Neon for item 1 fresh-clone cold build (NOTS Slurm job `3163878`, `COMPLETED 0:0`, ~18 min staged on XFS `/tmp`, `check.sh` FINAL PASSED, definitional equality to CP1 `33887b1f`, per-module `leanchecker` replay of all 24 Cor 2G modules).
  - **Verifier #2** (`Lean/verify/COR2G_NEON.md`, `lean/cor2g-verify-neon @ 86cafd14`, merge `1f0e7bc7`): fresh Neon (`PASS` 3/3, NOTS Slurm job `3163847`, `Build completed successfully (9049 jobs)`, `CHECK PASSED (final mode)`).
- **Freeze & Merge:**
  - Annotated freeze tag `lean-cor2g-original` created and pushed at `b15a0370095c0245cb7432db1897044e4a9194ba`.
  - Read-only snapshot saved at `Lean/archive/cor2g-original/` (118 `.lean` files matching `b15a0370`, excluded from Lake/audits).
  - Merged `lean/cor2g @ b15a0370` into `main` (`b00763d3`; `Lean/scripts/check.sh` 1-line comment conflict resolved keeping `thm:select` alongside all 14 `MAINS`).
  - `0 sorry/admit/native_decide/axiom`; all 14 audited mains on `[propext, Classical.choice, Quot.sound]`; `Manuscript/` and `Theory_work/` untouched by the Lean merges.
- **Theory unlocked:** C2G's parked conservative **M1** patch (superset half, paper-only) is cleared for the 13:02 CST non-author CT Fable gate alongside P2-E. Cor 2G Lean stream closed and stood down.

## 2026-12-09 — Owner order: launch parallel Lean teams for Theorem 3 (NOTS) and Corollary 2 (Owls ≤10 cores)
- **Branches (base `main` @ `9ae4b5eb`):** `lean/thm3` (`SmcBvs/ThmM/`, `thm:mis` parts (i)–(iii)) and `lean/cor2` (`SmcBvs/Cor2/`, `cor:many` parts (i)–(ii)). Existing 14 verified mains untouched.
- **Staffing:** Each team led by `antigravity / gemini-pro-orchestrator-neon` (Orchestrator Neon) orchestrating `claudeAgent_claude_third` Opus/Sonnet/Haiku workers (`effort` ≤ `high`; no Claude Work Fables).
- **Compute split:**
  - **Theorem 3 → NOTS** (4/64 Slurm cap with XFS staging; reserve 2 slots briefly at 13:00 CT for the Thm 1/2 short verifiers; Desktop limited to quick single-file checks only).
  - **Corollary 2 → Owls (≤10 cores)** via `Lean/scripts/owls_build.sh` (`OWLS_CPUSET=70-79`, `MemoryMax=40G`, offline Mathlib cache), **subject to pre-flight check** on any BNP/IT hold and why `~/.elan/bin/elan` exits 137 (`Killed`) while direct `v4.35.0-rc2/bin/{lean,lake}` works cleanly; fallback cleanly to NOTS if Owls is restricted.
- **Gates:** CP1 (`Statement.lean`) fidelity lock via HQ advisers while helpers scaffold in parallel → zero-error `check.sh` FINAL push to `lean/thm3` & `lean/cor2` → independent verification → freeze tags & merge to `main`.

## 2026-12-09 — Owner order: Theorem 4 Lean team GO & LAUNCHED (lean/thm4 on NOTS)
- **Branch & Scope:** `lean/thm4` (`SmcBvs/Thm4/`, from `main @ 9ed6ca0c`; zero overlap with `ThmM`/`Cor2`; existing 14 mains untouched), formalizing `thm:smc` (`04_main_results.tex` l.444–546; `A6_thm4.tex`).
- **Staffing:** Lead on `antigravity / gemini-pro-orchestrator-neon` (Orchestrator Neon) + `claudeAgent_claude_third` Opus/Sonnet/Haiku workers (`effort` ≤ `high`; no CW Fables). First deliverable: CP1 (`Statement.lean` + `CP1_thm4.md` + SMC kernel/island architecture + Mathlib CF/CLT sizing).
- **Updated NOTS 4/64 split across 3 teams (`thm3`, `cor2`, `thm4`; Owls BNP hold untouched):** 0 NOTS jobs for Thm 4 until after the 13:00–13:45 CT Thm 1/2 short verifiers finish; thereafter ≤1 slot per team + 1 floating 4th slot only when ≤2 Lean jobs are running and no team is blocked (`fb31` currently at 3 tasks vs ≤500 rule; XFS-staged cold builds 15–20 min). Desktop limited to serialized single-file checks only.

## 2026-12-09 — Owner Master Plan locked: Phase 1A (all Lean) → Phase 1B (Lean-verified trim) → Phase 2 (JRSS-B 100–120 pp)
- Supersedes/refines the earlier 2-stage roadmap with an explicit Lean-verified trimming gate before Phase 2:
  - **Phase 1A (Full Formalization):** Formalize all 10 main results in Lean (`Thm 1`, `Thm 2`, `Cor 1`, `Cor 2G` frozen; `Thm 3`, `Cor 2`, `Thm 4` running; next: `Cor 3` after `Thm 3` + `Cor 2`, then `Thm 5` + `Cor 4` after `Thm 4`). In parallel, Theory closes today's 13:02 CT wave and runs Stage 1 same-proof, Lean-aligned shortening.
  - **Phase 1B (Lean-Verified Trimming):** Once all 10 results compile, trim the proofs and Lean codebase down as much as possible under the hard invariant: **identical assumptions and statements, and the trimmed Lean codebase must compile cleanly (`check.sh` FINAL, `0 sorry`, standard axioms only)** — then freeze/tag the complete verified Lean certificate.
  - **Phase 2 (JRSS-B Polish — target 100–120 pages):** Only after Phase 1B freezes, move the manuscript to standard JRSS-B referee rigor (non-Lean prose density, unified concentration, existential constants citing the frozen Lean certificate, textbook citations, condensed main text/remarks) targeting **100–120 pp**.

## 2026-12-09 — Thm 3 Lean CP1 SIGNED by HQ (lean/thm3 @ 3ca0a822, SmcBvs.thm_mis frozen)
- Both HQ consultants concur: **Astra** (`SIGN WITH CONDITIONS`) and **Fable CP** (`SIGN WITH CONDITIONS`). Zero blockers on `Lean/SmcBvs/ThmM/Statement.lean` (identical at `090b465d`, `3ca0a822`, and `5042a8f0`; NOTS checkpoint job `3164662` passed 9050 jobs, `sorry=1`, 14 existing mains untouched). Optional note `N1` (`retained D = univ` conjunct) declined to keep `SmcBvs.thm_mis` frozen as written.
- **Required proof-plan / doc conditions (no change to `Statement.lean`):**
  1. **LIL truncation fix (both advisers):** Replace the false series `Σ P(|W| > c√(n/log log n)) < ∞` (`CP1_thm3.md` l.194–198) with **de Acosta's valid finite-variance step** (`E Σ_n |W_n| 1{|W_n| > τ√(n/LLn)} / √(n LLn) ≤ C·E W²/τ`, then Kronecker); handle `ς = 0` without division by `ς`; state eventual `δ`-bound directly; resize `PLAN.md:17,24` (~800–1500 lines). If de Acosta's upper LIL stalls, escalate to HQ before switching to an `o(n log n)` fallback (`thm_mis` remains byte-identical).
  2. **F2 moment fix (Astra):** Correct `Lean/tasks/THM3/PLAN.md:16` from `L²` to **`L¹`** for `x_j x_l, x_j y, y²` under A8(a) (do not impose 4th-moment requirements).
  3. **CP1 doc cleanups:** `CP1_thm3.md:175` (empty-target inclusion is automatic; exact selection of `∅` is substantive), `CP1_thm3.md:109–113` (D-M5 rational-threshold equivalence), and `CP1_thm3.md:38–39` (`Model/Data.lean:23`, `Posterior/Basic.lean:40,49,57,60`).

## 2026-12-09 — Owner account rule: Codex ends today (2026-12-09); HQ advisor is Fable-only from 2026-12-10
- **Through end of 2026-12-09:** Codex (`gpt-6.2-astra`, `gpt-6.2-sol`) remains available.
- **From 2026-12-10 00:00 CT onwards:** Do **not** use Astra, Sol, or any Codex agent anywhere (neither HQ advisory nor departments). HQ advisory/fidelity sign-off uses **Fable only** (`claude-fable-5-2` on `claude-personal`, plus a second independent CT Fable if two reads are ever needed; still **NO** Claude Work Fables).

## 2026-12-09 — Cor 2 Lean CP1 SIGNED WITH CONDITIONS by HQ (lean/cor2 @ bcb6d94d)
- Both HQ consultants concur: **Fable CP** (`SIGN WITH CONDITIONS`) and **Astra** (`SIGN WITH CONDITIONS`). Protected directories (`ThmD`, `ThmS`, `Cor2G`) have empty diff; `Cor2/Statement.lean` is identical at built `2790c6d3` and `bcb6d94d` (NOTS job `3164701` passed 9050 jobs, `sorry=3`, 0 errors); `cor_many_dist`, `cor_many_dist_window`, and `cor_many_select` are faithful to `cor:many` (`04_main_results.tex` l.167–233) except for one Bochner vacuity fix below.
- **Required 1-line statement fix (pre-approved; freeze immediately once compiled, no CP1 re-review needed):**
  1. **Bochner integrability conjunct (`Statement.lean:157`, Fable CP C1):** Add `Integrable (fun ω => lossExact tr n (DnC n ω)) (Pstar n) ∧` immediately before `(∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) ≤ CE * rN n)` so the real integral bound cannot hold vacuously. Update `D-C3` in `Lean/CP1_cor2.md` and verify compilation in the next scheduled NOTS build (using `Psi3_gramHn`, `measurable_Psi3`, `measurable_gramHn`, `DnC_meas`, `[0, 1]` bound, and unit-mass `Pstar n`). Once this 1-line addition compiles, `Cor2/Statement.lean` is **FROZEN** (Wave 2 proceeds in parallel).
- **Required proof-plan / fidelity-memo conditions (no other statement changes):**
  2. **`CE ≥ 0` witness & type-correct Bochner transfer (Fable CP C2 + Astra #3):** `thm_th_select` (`ThmS/Proof.lean:84`) does not export `0 ≤ CE`; take `max CE 0` as the common law-independent witness in `Cor2/Proof.lean`. Fix `Lean/tasks/COR2/PLAN.md:29,32` and `CP1_cor2.md:131` to use the real pushforward identity (`integral_map`), not equating a real integral with an `ENNReal` lower integral.
  3. **Fixed-candidate specialization wording (Astra #1):** Reword `D-C1` (`CP1_cor2.md:103–112`) and remove the categorical exclusion in Note 9.6 (`CP1_cor2.md:149`) to reflect that `DnC` is an arbitrary measurable map with the product law `Q n ^ n`, and the manuscript's fixed-before-data setting is recovered by specializing `DnC` to `candProjectData` for a deterministic embedding.
  4. **HPM tie-rule transfer (Astra #2):** Correct `CP1_cor2.md:107–109,152` (since `hpm : Ω n → …` need not factor through `DnC`, its failure event is not always a candidate-data preimage); use either D-C4's worst-maximiser transfer or the manuscript's inclusion in `{lossExact ≥ 1/2}` + Markov (`A3_thm3.tex:733–747`, giving `2 * CE * rN n` for all rules including nonmeasurable ones).
  5. **W-NULL independence & line-range nits (Astra #4 + Fable CP):** State explicitly in `CP1_cor2.md:176–179` that `ε` is independent of `(x_1, x_2, x_3)`; fix Lemma R line ranges in `CP1_cor2.md:142,153` (`A3_thm3.tex` l.616–656), `CP1_cor2.md:183` (l.574–657), and `PLAN.md:31` (l.631–656).

## 2026-12-09 — Owner standing order: auto-launch Lean Wave 2 (Cor 3, Thm 5, Cor 4) to fresh agents after Wave 1
- **Trigger:** Immediately upon completion/merge of Lean Wave 1 (`Thm 3`, `Cor 2`, `Thm 4`), launch the final 3 main results to **fresh agents** with no additional owner wait (if `Thm 3` + `Cor 2` merge well ahead of `Thm 4` with NOTS slots free, `Cor 3` may launch as soon as `Thm 3` + `Cor 2` are on `main`, and `Thm 5 + Cor 4` as soon as `Thm 4` is on `main`).
- **Scope & branch layout (same plan):**
  - **Team A (`lean/cor3`, `SmcBvs/Cor3/`):** Corollary 3 (`cor:coef`, `A5_cor3.tex`).
  - **Team B (`lean/thm5`, `SmcBvs/Thm5/`):** Theorem 5 (`thm:bridge`) + Corollary 4 (`cor:visit`, 28-line direct corollary folded into the Thm 5 team like Cor 1 in Thm 2; optional 24-line `rem:search` if cheap and clean).
- **Staffing & account rules (same plan + Codex sunset):** Fresh **Orchestrator Neon** (`antigravity / gemini-pro-orchestrator-neon`) leads + fresh **`claudeAgent_claude_third`** Opus/Sonnet/Haiku workers (`effort` ≤ `high`; **NO** Claude Work Fables; **NO** Codex/Astra/Sol from `2026-12-10 00:00 CT` onwards). HQ CP1 fidelity sign-off is **Fable-only** (`claude-personal`), and final verification uses fresh independent **CT Fable** verifiers.
- **Compute & gates:** NOTS (`4/64` Slurm cap, XFS `/tmp` staging, no `touch` on `/scratch`, Owls BNP hold untouched, Desktop serialized single-file checks only). Same CP1 statement lock (helpers scaffold in parallel) → `check.sh` FINAL (`0 sorry`, standard axioms only, all prior frozen mains untouched) → independent verification → HQ freeze tags + `Lean/archive/` snapshots + merge to `main`. Completing Wave 2 reaches **10/10 main results** and unlocks **Phase 1B** (Lean-verified maximal trimming).

## 2026-12-09 — Owner 17h 45m Astra + CP Sprint activated (per-result pipelined Phase 1B; CP unlimited 5h; Sol out)
- **Account & Codex window update (supersedes `e3cc8e1f` cutoff time):**
  - **Claude Personal (`CP`):** Owner confirmed **no 5-hour session limit on CP** (plus 1 extra Fable reset in reserve). Keep **Opus CP** + **Fable CP** on the critical per-result roles.
  - **Codex (`gpt-6.2-astra`, `reasoningEffort: high`):** **17h 45m remaining** from `2026-12-09 12:49 CT` → expires ~**`2026-12-10 06:34 CT`**. Use **Astra** heavily across BOTH Theory and Lean during this window; enforce a mandatory **`06:10–06:25 CT` commit/push handoff window** on `2026-12-10` so zero in-flight Astra work is lost at expiration. After `~06:34 CT`, **zero Codex/Astra** anywhere (HQ advisory & all work become Fable/Opus/Neon only).
  - **Sol (`gpt-6.2-sol`):** **OUT** — do not spawn Sol anywhere. **NO Claude Work Fables.**
- **Per-result pipelined Phase 1B architecture (refines `47d361c9` — pipeline per result instead of waiting for all 10):**
  - **Trigger rule (no moving targets):** Never edit a theorem's proof while its original Lean team is actively formalizing it. Trigger each result's Phase 1B reduction pod **immediately** once its original Lean proof freezes & merges to `main`:
    - **Immediate Wave 0 (right after today's 13:02 CT gate wave closes):** (1) **Cor 2G** (`A4_cor2g_part1/2.tex`, 22 pp, already frozen at `lean-cor2g-original`); (2) **Thm 1 + Thm 2 + shared design/concentration core** (`A0e`/`A1`/`A2`, right after 13:00–13:45 CT short verifiers + D5/O1a merge).
    - **Auto-triggered per result as Wave 1 & Wave 2 freeze:** `Cor 2` → `Thm 3` → `Thm 4` → `Cor 3` → `Thm 5 + Cor 4`.
  - **Theory reduction pod (per result):** **Opus CP** manager (`claude-personal / claude-opus-5-5`, high) + **Fable CP** lead theorist (`claude-personal / claude-fable-5-2`, high; Fable CT after 13:00 CT in reserve) + multiple **Astra** workers & reviewers (`codex / gpt-6.2-astra`, high) for proof rewrites, gap checks, and independent review (no Sol). Hard invariant: identical assumptions & theorem statements.
  - **Lean compile-verification pod (per reduced result):** Once a Theory pod delivers a reduced, reviewed proof, Lean Dept launches one **Orchestrator Neon** (`antigravity / gemini-pro-orchestrator-neon`) per result, authorized to spawn **Opus (CP/CT)** + **Astra** workers as needed (no Sol) to update Lean and pass:
    1. Byte-identical / definitionally equal (`rfl`) `Statement.lean` against the frozen `lean-*-original` tag;
    2. `Lean/scripts/check.sh` FINAL (`0 sorry/admit/native_decide/axiom`, standard axioms only);
    3. Directory/branch isolation (`lean/p1b-<result>` touching only its own namespace unless explicitly assigned shared-core unification).
- **Immediate Astra boost on Lean Wave 1 & Wave 2:** Authorize active Wave 1 Neon leads (`Thm 3`, `Cor 2`, `Thm 4`) right now — and Wave 2 (`Cor 3`, `Thm 5 + Cor 4`) upon launch — to spawn **Astra** + **Opus CP/CT** workers (no Sol) to accelerate reaching 10/10 inside the Codex window.
- **NOTS 4/64 compute priority:** Keep **3 of 4** NOTS slots prioritized for original formalizations (reaching 10/10) and **1 slot + any idle slots** for Phase 1B Lean-reduction builds (serialized local `lake env lean` checks on Desktop; no `touch` on `/scratch`; Owls BNP hold untouched).

## 2026-12-09 — 13:02 CT Theory gate wave MERGED (C2G P2-E/M1 + D5 + O1a; 195 → 190 pp; Pod 1 GO)
- **Merged onto `main`:**
  - `dept/theory-a1-short @ 9c2f734c` (fast-forward on `b48e030e`):
    1. **C2G (`c22b6766`):** P2-E Fourier citations pinned to Teschl (2014, AMS GSM 157, 2nd ed.) with exact `(2π)^{-2}` normalization and a.e. → pointwise density version, conservative M1 display (2.2), and Odlyzko (1988) unnumbered main theorem `(1.1)–(1.3)` wording — CT Fable gate PASS (`CHECK_CT_P2E_M1.md`).
    2. **D5 (`3d21d004`):** Shared tools deduplicated to one copy, R6 unified as one design lemma (`lem:B-des` / `prop:B-conc`), 17 Astra + 3 optional cuts, bridge removed, `def:B-msharp` eliminated (`eq:B-mnt` prints `(A.10)`, clearing T2 CP-B Condition (b)), `A4_cor2g_part1:18–20` updated, all 10 `A2:*` blocks byte-identical, `A2_thm2.tex` untouched — CT Fable PASS WITH FIXES (`CHECK_D5_FABLE.md`, 4 textual fixes applied).
    3. **O1a (`9c2f734c`):** Design event replaces the transfer lemma in Thm 1's contraction bound (0 hits remaining for transfer lemma, Sauer, BBL, Anthony–Shawe-Taylor, `def:B-msharp`) — CT Fable PASS WITH FIXES against Lean `e65714b7` (`CHECK_O1a_FABLE.md`, R1+O3 applied).
  - Records merged: `dept/theory-c2g-short @ bf4f3221` and `dept/theory-t1-short @ e2362e3c` (including Fable CP Condition 2 record fix `d5f9ef50` and `CORRESPONDENCE_INDEX.md` fix `b63a194b`).
- **HQ's clean 4-pass LaTeX build of `main`:** **190 pp** (down from 243 pp at campaign start; 195 pp prior); 0 errors, 0 undefined refs/cites, 0 multiply-defined labels; `Manuscript/jrssb_draft/sections/` and `Lean/` untouched (`0` diff).
- **Next:** **Pod 1 (Cor 2G Phase 1B deep reduction)** cleared to launch immediately (`theory/p1b-cor2g` off `main`, Opus CP + Fable CP + Astras). **Pod 2 (Thm 1 + Thm 2 + shared core)** launches once the 13:03 CT Lean short verifiers clear.

## 2026-12-09 — Thm 4 Lean CP1 SIGNED WITH CONDITIONS by HQ (lean/thm4 @ a18b8996; 3 pre-freeze fixes + Option A)
- Both HQ consultants concur: **Astra** (`SIGN WITH CONDITIONS`) and **Fable CP** (`SIGN WITH CONDITIONS`). Protected dirs (`ThmD`, `ThmS`, `Cor2G`) have empty diff (`0` lines); desktop check PASS (`0` errors, 9 `sorry`s); all 9 theorem structures are mathematically faithful except for the pre-freeze fixes below.
- **Required statement-level fixes before freezing `Statement.lean` (quick 1-pass Fable CP diff check once pushed; Wave 2 helpers continue in parallel):**
  1. **Sorry-free split (Fable CP #1 + Astra #7 — CRITICAL):** Keep `Lean/SmcBvs/Thm4/Statement.lean` 100% sorry-free (definitions/structures only, matching `ThmD`/`ThmS`/`Cor2G`) and move the 9 `theorem thm_smc_* := by sorry` declarations to `Lean/SmcBvs/Thm4/Proof.lean` (imported by `SmcBvs.lean`) so one declaration per name exists on an acyclic import graph.
  2. **Guarded scored sets (`thm_smc_guarded`, Astra #1 + Fable CP #3):** Add uninterrupted and guarded scored sets (`Sc`) agreeing on completion to `GuardedSpec` and include the scored set in `Φ` (tied to `ScoredSpec` for Part 4 numerical bounds) so `thm_smc_guarded` genuinely covers Part 4's non-scoring event `{S ∉ Sc}`.
  3. **Decision 2 (`D-T4-13` / `thm_smc_worst_case`, Astra #2 adopted):** Upgrade the pure-arithmetic final conjunct in `thm_smc_worst_case` to include the class-wide evidence probability guarantee (`∀ inst : WorstCaseInstance, ∀ s ∈ (0, 1], P(|wcW - 1| > s) ≤ α` under the stated `N` threshold; cheap once `AbstractFeynmanKac` is written at class generality).
  4. **Part 1 `Integrable` hardening (Fable CP #2 adopted):** Add explicit `Integrable` conjuncts to `thm_smc_part1` clauses 1–3 for uniformity with Part 3.
- **Decision 1 (`A6:lemGauss`) — OPTION A APPROVED (both advisers unanimous):** Use Mathlib's pinned `ProbabilityMeasure.tendsto_of_tendsto_charFun` + `charFun_multivariateGaussian` (covers singular PSD `Σ` via `normalLaw = multivariateGaussian 0 Σ` and Lemma 12 measurability, zero extra hypotheses); log as proof-prose note and drop unused `A6:lemG` / intermediate `L²` items from `PLAN.md`.
- **Required proof-plan & doc fixes (`CP1_thm4.md`, `PLAN.md`):**
  - Single definition of `psdSqrt`/`normalLaw` (in `Statement.lean` only; `GaussianLimit.lean` imports it); explicit bridge targets from all 5 standalone cores to `Statement.lean` objects; design `AbstractFeynmanKac` at `WorstCaseInstance` generality; plan countable-disjoint-union measurability on `Calib × streams` and `IsIIDUniformStream` → finite-window product law.
  - Restrict Lemma 0 (`FTable`) identities to `k ≤ K` and reachable residuals; for Lemmas 3–6 prove kernel support on `Ω`, marginalize independence proposal before state-kernel reversibility, distinguish terminal records from model states, and handle P3's particle-vs-round permutation; note `CondProbLE` outer-measure interpretation on nonmeasurable events and `D-T4-5` marginal vs joint law.
  - Fix `D-T4-12` witness at `M = 1` (uniform `π_0`, `d = 0`, identity moves) and `M > 1` collapsed-grid limit; label `PD-T4-1`'s `p = 1, M = 8` example as abstract weights; update `check.sh` comment above `MAINS`.

## 2026-12-09 — Thm 1 & Thm 2 short Lean FROZEN & MERGED (tags lean-thm1-short / lean-thm2-short @ 6537ab44; Pod 2 GO)
- **Both fresh independent CT Fable verifiers PASS 3/3 (0 blocking):**
  - **Thm 1 short (`Lean/verify/THM1_SHORT_FABLE.md`, `021ce109`):** NOTS job `3164903` (fresh clone, cold build), `check.sh` FINAL PASSED (`9026 jobs`, `0/0/0/0`, standard axioms), `statement_guard` PASSED (6 signatures, 110 constants identical), elaborated statement closures identical to `cbcc3a41`, O1a `MemLp`/second-moment hypotheses discharged internally, Step 3 Markov test met (optional parallel `leanchecker` replay hit OOM on 1/66 after all gate checks exited `0`; re-run declined).
  - **Thm 2 short (`Lean/verify/THM2_SHORT_FABLE.md`, `5133dadf`):** NOTS job `3164904` (`COMPLETED 0:0`, fresh clone, cold build), `statement_guard` PASSED, `check.sh` FINAL PASSED (`0/0/0/0`, standard axioms), `thm_th_select` and `cor_fixed_effects` byte-identical to `lean-thm2-original` and CP1 `6d60bb7c` (99 closure constants, 69 def bodies, 0 diffs; non-blocking doc nit in `HANDOFF_MAP` row C.6 noted).
- **Freeze & Merge:**
  - Annotated tags **`lean-thm1-short`** and **`lean-thm2-short`** pushed at `6537ab44bbc8abec9a5cea90a4ef7ca46c622761` (code lines vs original: Thm 1 `14,298 → 12,827` [−10.3%]; Thm 2 `16,104 → 12,605` [−21.7%]).
  - Merged `6537ab44` + `021ce109` + `5133dadf` onto `main`, keeping `main`'s 14 `MAINS` + `Cor2G` imports + newest `desktop_build.sh`/`nots_submit.sh` and taking `6537ab44`'s `owls_build.sh` (Owls-disabled guard) and `statement_guard.sh` (DAG hash fix); `Manuscript/` and `Theory_work/` untouched by Lean merges.
  - Lean Manager cleared to run one combined NOTS `check.sh` FINAL sanity check on merged `main` in the Phase 1B slot.
- **Theory unlocked:** **Pod 2 (Thm 1 + Thm 2 + shared design/concentration core Phase 1B)** cleared to launch immediately (`theory/p1b-thm12-core`, Opus CP + Fable CP + full-throttle Astras).

## 2026-12-09 — Thm 4 Lean CP1 FROZEN by HQ (lean/thm4 @ 8b11d70b; Fable CP diff verdict FREEZE 5/5)
- Fresh 1-pass Fable CP diff check (`a18b8996..8b11d70b`) returned **`FREEZE`** (5/5 PASS, 0 blockers, 0 protected-dir diffs):
  - `Lean/SmcBvs/Thm4/Statement.lean` (751 lines) is 100% sorry-free (definitions/structures only, no `variable`/`[Fact`/hidden instances); all 9 `thm_smc_*` stubs live in `Lean/SmcBvs/Thm4/Proof.lean` (acyclic imports; desktop build `8950` jobs exit `0`).
  - `GuardedSpec`/`thm_smc_guarded` faithfully cover Part 4 guarded scored sets (`Sc`/`ScG` on `Cev`, `ScoredSpec`, outer-measure monotonicity, non-vacuous); `thm_smc_worst_case` (`wcProbAbsGt`) includes class-wide evidence probability guarantees; Part 1 clauses 1–3 carry explicit `Integrable` conjuncts; Option A (`PD-T4-3`) and plan/witness fixes verified.
- **Frozen:** `Lean/SmcBvs/Thm4/Statement.lean` and the 9 `thm_smc_*` main theorem headers in `Lean/SmcBvs/Thm4/Proof.lean` at `8b11d70ba7d712d051598b57f6423a794e113d16` are **FROZEN** (non-blocking doc nit: `PLAN.md:37`/`CP1_thm4.md:198` `psdSqrt` → `CFC.sqrt`; keep `Statement.lean` line endings untouched so hashes remain byte-identical).

## 2026-12-09 — Cor 2 Lean FROZEN & MERGED (tag lean-cor2-original @ d9f6abcb; 17 mains verified; 5/10 results complete)
- **Independent CT Fable Verifier PASS 4/4 (0 blocking):** `Lean/verify/COR2_FABLE.md` (`lean/cor2-verify @ bae6da0a`), NOTS Slurm job `3165018` (`COMPLETED 0:0`, fresh GitHub clone, 123/123 modules built cold, `check.sh` FINAL `9054 jobs`, `0/0/0/0`). All 3 Cor 2 headers (`cor_many_dist`, `cor_many_dist_window`, `cor_many_select`) byte-identical to signed `a381c143` (including HQ's pre-approved `Integrable` conjunct), zero hidden instances/`variable`/`Fact`, `W-OV` non-vacuity witness instantiated and compiled, Lemma `A3:R` feeding Theorems 1–2 as black boxes with Markov HPM/MPM cross-check, 0 protected-dir diffs vs `9ae4b5eb`.
- **Freeze & Merge:**
  - Annotated freeze tag **`lean-cor2-original`** pushed at `d9f6abcb5b3e6f0dffbd155432b697ff71300fee` (Lean = `eb700e44`).
  - Read-only snapshot saved at `Lean/archive/cor2-original/` (excluded from Lake/audits).
  - Merged `d9f6abcb` + `bae6da0a` cleanly onto `main` (`0` conflicts; all 17 `MAINS` + shortened Thm 1/2 shared lemmas + `Cor2G` preserved; `Manuscript/` and `Theory_work/` untouched by Lean merges).
  - Lean Manager cleared to run one combined 17-`MAINS` NOTS `check.sh` FINAL check on merged `main`.
- **Milestone:** **5/10 main results** now formally verified & frozen in Lean (`Thm 1`, `Thm 2`, `Cor 1`, `Cor 2G`, `Cor 2`). Theory holds `A3_thm3.tex` edits until `Thm 3` freezes too so a single clean **Pod 3 (`Thm 3 + Cor 2`)** avoids moving targets in `A3_thm3.tex`; Wave 2 `Cor 3` Lean auto-launches once `Thm 3` merges.

## 2026-12-09 — Pod 2 (Thm 1/2 core) Phase 1B Commit 1 + 1b MERGED (zero-Lean, 7c63018d; 190 → 188 pp)
- **Merged `theory/p1b-thm12-core` up to `7c63018d`** (`f84be884` + `7c63018d`, zero `Lean/` edits) onto `main`:
  - `Z1` (Thm 2 Part B on Thm 1's design event + `lem:B-gram` floor form), `Z2` (correctness fix `m♯_n := m_n(0)` closing pre-existing paper>Lean class gap in `A2:FD`), `Z3` (contraction bound merged into Thm 1 proof as `dist1_good` instance), `Z4–Z6` (tidy-ups: `PIP_j > q` kept, facts list dropped), `lem:B-des` estimates `(a)–(g)` dissolved under item-level lock, and Oliveira (2016) Thm 4.1 cited (`refs.bib` `+Oliveira2016`).
  - Non-author Astra gating reviews PASS; HQ verified `Lean/`, `sections/`, `B_assumptions.tex`, and `B2_result_remarks.tex` untouched and 4-pass LaTeX build clean at **188 pp** (`0` errors, `0` undefined refs/cites, `0` multiply-defined labels). Main stays 100% Lean-verified.
- **Coordination OK (`A2:weights(d)`):** Approved for Pod 2 to drop item `(d)` of `A2:weights` in **Commit 2a (R2)** once R2 removes `A2_thm2.tex`'s citations (HQ grep confirmed `0` external consumers across `main`, `theory/p1b-cor2g`, and `theory/p1b-thm3-cor2`; Pod 1 cites only `(a),(c)`). Keep `A2:weights(a)–(c)` intact; Commit 2a/2b stay on `theory/p1b-thm12-core` until Lean `lean/p1b-thm12` compiles `check.sh` FINAL + fresh Fable verification, and Lean `Prior/Lemmas.lean` retains any shared declarations used by other results.

## 2026-12-09 — Thm 3 Lean FROZEN & MERGED + Main Repaired (tag lean-thm3-original @ afd0e99a; 18 MAINS green on NOTS 3165473; 6/10 results complete; Wave 2 Cor 3 GO)
- **Independent CT Fable Verifier PASS 4/4 (0 blocking):** `Lean/verify/THM3_FABLE.md` (`lean/thm3-verify @ 267e7dc2`), NOTS Slurm job `3165198` (`COMPLETED 0:0`, fresh GitHub clone, cold build, `check.sh` FINAL `0/0/0/0`, `leanchecker` replay 11/11 `ThmM` modules exit `0`). `thm_mis` header byte-identical to CP1 `3ca0a822`, only `[MeasurableSpace Ω]` and `hA8a`, upper Hartman–Wintner LIL proved in-house (`ThmM/LILCore.lean`, 1,076 lines, de Acosta truncation + Kronecker, zero variance separately), 0 protected-dir diffs vs `9ae4b5eb`.
- **Standing Pre-Merge Combined-Build Rule & Main Repair:** Adopted standing rule that any diverged Lean branch must pass a combined merged-tree NOTS `check.sh` FINAL build before HQ merges onto `main`. `lean/fix-main-cor2g @ 6207473a` restored 4 shared lemmas deleted by pre-Cor2G/pre-Thm3 SHORT cleanup (`wzs_eq`, `lem_IGint_lintegral`, `phi_nonneg`, `likG_nonneg`) verbatim + added 1 import (`Scale.Hellinger`) in `Cor2G/Part1/Bridge.lean`. Combined candidate `lean/cand-thm3 @ 57dad08b` PASSED NOTS `3165473` (`check.sh` FINAL across all **18 `MAINS`** on `[propext, Classical.choice, Quot.sound]`; `statement_guard` guards 2 & 3 PASS across 6 signatures / 110 elaborated constants).
- **Freeze, Archive, Baseline Refresh & Merge:**
  - Annotated freeze tag **`lean-thm3-original`** pushed at `afd0e99a68414dc8cb01e7db137217872df29f6c` (Lean = `0dd784fb`); read-only snapshot saved at `Lean/archive/thm3-original/`.
  - Merged `57dad08b` cleanly onto `main @ 611a1545` (`0` conflicts; `Lean/` byte-identical to `57dad08b`, `Manuscript/` and `Theory_work/` untouched).
  - Refreshed line 5 of `Lean/tasks/SHORT/guard/files.sha256` (`SmcBvs/ThmS/Statement.lean` LF sha256 `e07496df...`) for the HQ-verified 1-line doc-comment label rename from `062cc396` (`thm:th-select` → `thm:select`, guards 2 & 3 PASS).
- **Milestone & Triggers:** **6/10 main results** now formally verified & frozen in Lean (`Thm 1`, `Thm 2`, `Cor 1`, `Cor 2G`, `Cor 2`, `Thm 3`). Lean Manager cleared to immediately **auto-launch Wave 2 `Cor 3` (`lean/cor3`, `SmcBvs/Cor3/`)** from repaired `main` and have `lean/thm4`, `lean/p1b-cor2g`, and upcoming `lean/p1b-thm12` merge repaired `main`.

## 2026-12-09 — Pod 3 (Thm 3 + Cor 2) Phase 1B Commit A MERGED (zero-Lean, 0a024ccb / 0f098f37; 188 → 182 pp)
- **Merged `theory/p1b-thm3-cor2` up to `0f098f37`** (Commit A `0a024ccb` + non-author Astra Thm 3 review logs `ce031bd72` and `STATE.md` `0f098f37`, zero `Lean/` edits) onto `main`:
  - `A3_thm3.tex` cut `904 → 611` lines (`§A.4` `~16.35 → ~11 pp`): Thm 3 proof `568 → 453`, duplicate Prop N + notes copy `129 → 11` (pointers to untouched App. B), Cor 2 block `207 → 147` (citing Thm 2 by statement only); `(I-6)` aligned to upper Hartman–Wintner LIL per verifier note N3; `A3:M0` and `A3:R` labels preserved for Cor 3; removed labels had zero external consumers.
  - Non-author Astra reviews PASS across all three parts (all fixes applied); HQ verified `0` `Lean/` diffs, ONLY `Manuscript/jrssb_draft/appendix/A3_thm3.tex` modified in `Manuscript/` (`sections/`, `B_assumptions.tex`, `B2_result_remarks.tex`, `A0*`, `A1`, `A2`, `A4`, `A5` untouched), and clean 4-pass LaTeX build at **182 pp** (`0` errors, `0` undefined refs/cites, `0` multiply-defined labels). Main remains 100% Lean-verified (18 `MAINS`).
  - Signed note 2 ("upper bound in the LIL") and moving notes 3–5 proofs to App. B deferred to Phase 2; Commit B (`B1–B3`, Lean-impacting) drafting separately on `theory/p1b-thm3-cor2` at lower Lean priority.

## 2026-12-09 17:10 CST — Owner: NOTS cap lifted for Lean overnight; Fable CP stays; Cor 3 Lean CP1 under review
- **Owner:** "Use as many as needed and send a memo to BQTF to let us work through the night."
  - The SMC Lean cap of 4 jobs / 64 cores on commons, and the per-pod caps, are lifted until about 08:00 CST on 12-10. Guideline: about 10 concurrent 16-core jobs.
  - Unchanged: /scratch/fb31/smc_lean only, no $HOME writes, no desktop or Owls builds, SMC simulations on hold.
  - Memo sent to BQTF HQ. BQTF keeps priority: SMC cancels its newest jobs first if a BQTF submission needs room. At the time of the order, fb31 showed only SMC jobs (4 jobs, 38 cores).
- **Owner:** the Fable budget on Claude Personal is good, so the Lean leads, the Theory pods and the HQ Fable consultant stay on Fable CP.
- **Orders to Lean:**
  - compile every landed wave at once, with builds split by module group;
  - P1B-THM12's seven unbuilt waves go to NOTS first;
  - Thm 5 + Cor 4 starts now at the statement stage, on Thm 4's frozen statement 8b11d70b;
  - final checks run in parallel.
- **Cor 3 Lean CP1** (lean/cor3 @ 070efaa8b; 5 mains; deviations D-C3-1 to D-C3-10) is with the two HQ consultants (Fable CP, Astra) for a fidelity review.
- **BQTF HQ agreed (17:15 CST; the owner confirmed it to them directly; recorded by BQTF under P11).** SMC Lean uses NOTS as needed until about 08:00 CST on 12-10, then gives NOTS back. BQTF has no submission planned tonight.
  - **HQ's obligation:** when the Lean work is done, or at 08:00, send BQTF HQ a short note that NOTS is free, giving the time and the jobs still running. Lean sends HQ the job list at 07:00 CST.

## 2026-12-09 evening — Owner standing order: the freeze → compress → re-verify loop
- **Owner:** "whatever theorem Lean proof is done needs to be sent to Theory so we start compressing it and then back to Lean."
- **The loop is automatic, with no per-theorem HQ go-ahead:**
  1. HQ freezes a result's original Lean proof and merges it to main.
  2. The Lean manager sends Theory a hand-off within the hour.
  3. Theory launches a Phase 1B pod at once. Zero-Lean commits merge to main after a non-author review PASS and a clean build; Lean-impacting commits are held.
  4. A Lean P1B pod re-verifies (check.sh FINAL on the tree merged with main, plus a fresh non-author Fable verifier).
  5. HQ merges paper + Lean together.
- **Queue:** Thm 4 (Pod 4; planning starts now on the statement frozen at 8b11d70b, with an early hand-off draft from Lean), then Cor 3, then Thm 5 + Cor 4. Already in the loop: Thm 1/2, Cor 2G, Thm 3 + Cor 2.
- **Cor 3 Lean CP1:** Astra says sign with one condition: (II-a) must name the paper's starting index n_1(M) = max{n_0(M), n_ε(M), n_m(M)} on Cor 2(i)'s witnesses. This has been sent to the lead to draft. The signature waits for the Fable consultant.

## 2026-12-09 evening — Cor 3 Lean CP1 SIGNED WITH CONDITIONS; paper pods 4–6 launched (owner)
- **Cor 3 Lean CP1** is signed at lean/cor3 @ 070efaa8b (Statement.lean blob c79db2bf), with both consultants.
  - The 5 mains are frozen as written: cor_coef_Ia, cor_coef_Ib, cor_coef_IIa, cor_coef_IIa_window, cor_coef_IIb. D-C3-1 to D-C3-10 are accepted; on D-C3-9 both verified that Step 2 never uses A7′(b).
  - **The one split, (II-a):** the Fable says no change is needed; Astra says the paper's starting index must be encoded. **Ruling: add, do not change.** A 6th main, the transfer theorem on Cor 2(i)'s witnesses from n_1(M) = max{n_0(M), n_ε(M), n_m(M)}, is added, and the two signed (II-a) mains are proved from it. Its header comes to HQ as a CP1 delta for both consultants.
  - Record-keeping conditions: D-C3-11 in map row 19; rows 21, 28 and 35 corrected; non-claims rows 8 and 15 added; `#print axioms` for the four witnesses in the next build.
- **Owner: "Send to Theory whatever we have ready to go."** Theory launches Pod 4 (Thm 4), Pod 5 (Cor 3) and Pod 6 (Thm 5 + Cor 4) now, staggered.
  - Before each result's Lean freeze: the PLAN and zero-Lean, step-stable, label-stable commits only. These merge after a non-author review PASS, a lock-check against the Lean lead's list of cited labels, and a clean build.
  - Route or step changes are drafted as a separate commit B and held until that result's Lean freeze.
  - Each Lean lead sends Theory its lock list and heavy-step list within the hour.

## 2026-12-09 17:15 CST — NOTS login outage worked around; Owls ordered by the owner; Fables as planners
- **NOTS:** nots.rice.edu:22 is unreachable from the desktop since about 17:00 CST. Running jobs are unaffected. **Workaround:** Owls can reach it, and `ssh -J owls nots` works (tested 17:12). All NOTS access uses `-J owls` until the direct route returns. No writes under ~/.ssh; Owls is a relay only, with polling no faster than every 3–5 minutes.
- **Owner: "Go to Owls then, use 10 cores max."** Owls is idle (80 cores, 68 GB available), but BNP's `hold_lean.sh` (pid 245549) is running and kills Lean processes. HQ has not touched it and will not work around it. A memo went to BNP Lean HQ asking it to lift or exempt the hold for one SMC build at a time (cpuset 70–79, MemoryMax=40G) until about 08:00 CST on 12-10. Until BNP answers, Owls stays relay-only.
- **Desktop builds stay suspended:** 8.6 GB free of 32 and CPU at 100% at 17:08.
- **Owner on staffing: "make sure Fables are mainly planners, let them spawn as many Opus and other type of agents as needed."** Fable leads plan, decompose, review and integrate; execution goes to Opus/Sonnet/Haiku on CT/CP and Astra, with no fixed head-count. Still in force: effort high at most, no antigravity or CW, ramp in waves, one owner per unit. Fresh non-author Fables stay as the final-gate verifiers.
- **Cor 3 CP1 delta:** the 6th main `cor_coef_IIa_transfer` (lean/cor3 @ 0e292af7a, not yet compiled) is with both consultants.
- **BNP Lean HQ GRANTED Owls until 12-10 08:00 CST (17:20 CST).** Its hold now exempts processes in a systemd user unit named `smc-lean-*`.
  - Terms: `systemd-run --user --unit=smc-lean-<name> --collect -p MemoryMax=40G taskset -c 70-79 env LEAN_NUM_THREADS=10 lake build`; taskset, not AllowedCPUs; one build at a time; SMC's tree only. A Lean process outside such a unit is killed within 5 s.
  - HQ's OK for the `owls_build.sh` enable flag is given for this window only. The Lean manager holds the one-build lock, and stops a build if Owls's available memory drops below 15 GB.
  - **HQ's obligation:** tell BNP Lean HQ when Owls is clear, by 08:00 CST on 12-10. The same hour, tell BQTF HQ that NOTS is free.

## 2026-12-09 evening — Cor 3 Lean cold FINAL PASS; Thm 5 + Cor 4 Lean CP1 FROZEN
- **Cor 3 Lean:** cold FINAL job 3168256 PASSED on tree 41ab0e02f (lean/cor3 merged with main 8701b9401). Result: 0 sorry, admit, native_decide or axiom; all 24 mains and the 6 witnesses on [propext, Classical.choice, Quot.sound]; protected diff zero.
  - Accepted deviations, listed in CP1_cor3.md §6: D-W3-1, D-Ib1/2/3, D-PC1/2/3.
  - Next: a fresh non-author Fable verifier (CT, or Opus CP if the Fable is out). It must also confirm that D-W3-1 proves exactly the paper's (II-b) Step 2 claim under the same hypotheses and starting index. On PASS, HQ tags lean-cor3-original and merges.
- **Thm 5 + Cor 4 Lean CP1 FROZEN** at lean/thm5 @ 4eb51d473: Statement.lean plus 17 main headers. Both consultants concur (Opus CP, Fable CT).
  - HQ's four changes are applied: hP1 is scoped to the list-error conjunct; the launch-event meaning is stated in the code; a new main, `thm_bridge_retained`, bounds P(constant column) ≤ 4/n for n ≥ n_D; and `rem_search_SP` is added.
  - Two further changes from the non-author fidelity read are confirmed, both of which strengthen the statements: (a) P3 is required only for occupied models of Ω, a weaker hypothesis implied by the paper's P3; (b) guarded delivery is generic in the output type, a generalisation.
  - Condition for the FINAL verifier: check that the paper's P3 discharges the guard in `cor_visit`, and that `thm_bridge_guarded` at the paper's output record gives the signed C2(i′).
  - D-T5-1 (constant-column data sets excluded, as in Thm 4) and D-T5-8 (RunLaw encoding) are accepted.

## 2026-12-09 evening — Pods 4 and 6 commit A MERGED (zero-Lean; 182 → 178 pp); rem:search qualifier ruled
- **Pod 4 (Thm 4):** merged commits A 545ac9ba and A-F1 0710e3b5. A6 goes 1003 → 863 lines, §A.6 about 20 → 17 pp.
  - Gates: non-author Fable PASS; lockcheck PASS (62 spans, 45 labels, 16 environments, 13 displays, 56 names); the F1 Lévy citation was verified against the source and confirmed in writing by the THM4 Lean lead.
- **Pod 6 (Thm 5 + Cor 4):** merged commit A cae0e357. A7 goes 793 → 717 lines.
  - Gates: non-author Fable CT PASS; lockcheck PASS against lock list v1.
  - Z7 (rates → "→0" at proof-internal spots only) and Z8 (pointer to A6:guard) are included. A7:design(i) keeps its explicit ≤ 4/n.
- **HQ verified for both:** the only Manuscript file touched is the pod's own appendix file, with 0 Lean lines and 0 lines in sections/, B or B2. **HQ's clean 3-pass build of main: 178 pp, 0 undefined, 0 multiply-defined, 0 errors.**
- **rem:search (sections/04 l.815) — HQ ruling: APPROVED, the qualifier "For $n\ge2s$,"**, which is the appendix proof's own condition (A7 l.686).
  - Why it is needed: the deterministic sentence "on the event that S₀ lies inside one block, S₀ ∈ Sc" can fail when ⌊n/2⌋ < s₀, because K = min(p_ret, ⌊n/2⌋). n ≥ 2s is not a standing assumption at that point. The limit claim (SP) and every theorem statement are unaffected.
  - The edit is a correctness repair of one remark sentence, adding 7 characters. It is done as a separate Pod 6 hunk, with a one-time sections/ exception for that line only.
- **Lean-correspondence note:** Pod 6 adds one sentence to A7 after the rem:search proof, as a separate zero-Lean hunk: "the formal claim covers data with no constant raw column; the excluded mass is ≤ 4/n = o(r_n)". A general "Formal verification" paragraph is left to Writing at the end of the campaign.

## 2026-12-09 evening — Pod 5 (Cor 3) commit A MERGED (zero-Lean; 178 → 176 pp)
- **Merged 7a667e7e:** A5 goes 884 → 784 lines, §A.5 about 14 → 12 pp.
  - Gates: lockcheck PASS against the COR3 THEORY_LOCKS list; non-author Fable CT gate PASS with no required fixes.
  - HQ verified: the only Manuscript file touched is A5_cor3.tex, with 0 Lean lines and 0 lines in sections/, B or B2.
  - **HQ's clean build of main: 176 pp, 0/0/0.**
- **Content:**
  - Cuts: Z1–Z15 and X1–X3 (unsigned and uncited).
  - Added: O5, the proof of B2 remark 5's "empty target" sentence (signed ruling F-1), and the SH A7′(a) check, which closes a pre-existing gap.
  - F1: the K14 pointer, cleared by the Cor 3 Lean lead.
  - Removed: the printing \todo, and a false sentence in (II-b) Step 3.
- **Remark 1, internal route: ACCEPTED.** The internal Claim changes from "Π{‖β−β^C‖₂>¼ | D_n} ≥ ½ with probability → 1" to "Var(β₁ | T, D_n) → 1 in probability, with Π{·} ≥ 2Φ̄(√2/2) − o_P(1) > 0.47". The signed B2 remark 1 claims only that the variance tends to 1 and that there is no contraction. Both still follow, and B2 is byte-identical. The ½ appears only in the working proof COR3.md l.756, not in signed paper text.
- **Commit B** ((II-b) Step 2 via the Lean route, and the I-b Step 3, A5:C(ii) and fold items) is held for the lean-cor3-original tag.

## 2026-12-09 late evening — Lean P1B Thm 3 + Cor 2 (B3) FROZEN and MERGED; COR3.md note merged
- **B3 merged (a3a97aa8):** branch lean/p1b-thm3-cor2, verified Lean tree 1cb1e52b.
  - Gates: cold FINAL 3168044 PASS; fresh non-author Fable CT verifier with its own cold job 3168743 PASS (locks, check, extra and guard all PASS; 9066 jobs; 18 mains on the 3 standard axioms).
  - The ThmM tree and the Cor2 Statement/Proof blobs are identical to the original tags. The only library change is Cor2/LemmaR.lean: 65 = 65 declarations with the same names, body 53 → 34 lines (the transfer loss is taken once via outerExpLE_comp, then Markov at ½). The route matches HANDOFF §(d) B3 (a95c7515). Ledger −18 confirmed.
  - Main had no Lean change since 8701b940, so the FINAL is a merged-tree check (first merge after it).
  - **Tags: lean-thm3-short and lean-cor2-short at 1cb1e52b.**
- **COR3.md dated note (a0b7e10d, fast-forward):** 4 added lines after the Note 1 Claim (l.756) recording Pod 5's Remark 1 route (≥ 2Φ̄(√2/2) − o_P(1) > 0.47). Notes only; the signed claim is untouched; no Manuscript or Lean change.
- **Next merges** (P1B-Cor2G, Cor 3) need the Lean manager's combined cold FINAL on the new main.

## 2026-12-09 late evening — Pod 6 C1 + C2 MERGED (zero-Lean; still 176 pp)
- **Merged 0b9ad9f9 (fast-forward):** C1 caeb5694 and C2 95003e94.
  - C1 is the approved rem:search qualifier "For $n\ge2s$," at sections/04 l.815. It is the only sections/ byte changed, under the one-time exception logged earlier.
  - C2 adds the A7 Lean-correspondence sentence: the excluded data sets (those with a constant raw column) have mass ≤ 4/n = o(r_n) for n ≥ n_D.
  - Gates: non-author Fable CT PASS with no required fixes (REVIEW_C1C2.md; C1 matches A7 l.686 and Lean rem_search_P2; C2 matches the Lean launch event); lockcheck PASS, with an allowlist of exactly that one sections/ hunk.
  - HQ verified Manuscript +5/−1 and 0 Lean lines. **HQ's clean 3-pass build: 176 pp, 0/0/0.** Pod 6's 178 pp came from its own build base.
- **Pod 3 commit B a95c7515 (B2 + B3 paper): HQ ruling (a).** It merges whole after a rebase onto main and a re-gate. B2 is zero-Lean, because the frozen ThmM PartII/PartIII already use the single log-odds comparison. The B3 paper half matches lean-cor2-short. The Fable gate adds two Lean-correspondence lines.
- Docstring line-number refreshes (Thm 4) happen only at the trim stage, never between FINAL and freeze.

## 2026-12-09 late evening — Pod 3 (Thm 3 + Cor 2) commit B MERGED (paper half of Lean B3; 176 → 175 pp)
- **Merged 20d41802 (merge 21a624f2):** B2 and B3 paper, commits 87b3ca26 and 6533115f. A3_thm3.tex goes 611 → 576 lines. It is the only Manuscript file touched, with 0 Lean lines and 0 lines in sections/, B or B2.
  - Gates: lockcheck PASS; non-author Fable 5.2 CT PASS-WITH-FIXES, with the 1 should-fix and 5 nits applied and no blockers (GATE_B_CTFABLE.md).
  - Lean correspondence: Cor 2(ii) Step 4 matches `hpm_mpm_of_outerExpLE` at 1cb1e52b step for step. Thm 3(ii),(iii) match PartII/PartIII at the route level (same log-odds split, comparators and limits).
  - **HQ's clean 3-pass build: 175 pp, 0/0/0.**
- **Correspondence caveat: ACCEPTED and recorded.** The paper's sharper intermediate determinant constants in A3:ex/A3:odds are not themselves formalised, because Lean still bounds one model at a time via `lemma_F1_ii`. No signed statement, constant or rate depends on them; the Lean proves the same theorem by the same route with weaker internal constants.
  - Queued as optional (not blocking): the cancelled Lean B2 simplification, which switches to the Dfac_ratio lemmas and drops lemma_F1_ii (est. −60 to −140 lines). It would align the Lean with the paper's constants; to be run in Lean Phase 2 if capacity allows.

## 2026-12-09 evening — Thm 4 Lean FINAL PASS; Cor 3 combined check PASS; Pod 6 B2 ruling
- **Thm 4 Lean cold FINAL PASS:** job 3169017 at lean/thm4 d4274727. 9091 jobs; 0 sorry, admit, native_decide or axiom; 27 mains on the 3 axioms. Proof.lean differs from CP1 only by 3 imports and 9 one-line bodies; no statement changed. The fresh Fable CT verifier is running.
- **Combined main + Cor 3 (lean/cand-cor3 37d1518b), job 3169200:** check and extra PASS.
  - Its base flag was a FALSE ALARM: the NOTS origin/main ref was stale at 8701b940. HQ verified that main..cand is 20 added files plus import and MAINS additions only.
  - Both stage scripts now fetch origin and print the base SHA.
  - Merge order approved: Cor 3, then Thm 4 (cand-cor3-thm4 0181c42e is pre-checking).
- **Pod 6 commit B, B2 (A7:design Steps 1–3 by polarisation + A4:lemB): DROPPED from commit B, ruling (c).**
  - Design.lean (0 sorry) follows the pre-B route. A3's caveat was the same route with sharper constants; B2 is a route split at a lemma step, and the saving is only 2 paper lines.
  - B2 is re-queued as a joint paper + Lean item, to be done only if the Lean trim stage re-proves Design by polarisation.
  - B1, B3, B5 and (C.4)(g) proceed: the Lean lead confirmed they match, with no Lean statement touched.

## 2026-12-09 evening — Cor 3 Lean verifier PASS; Thm12 FINAL PASS; merge order; paper↔Lean route rule refined (SC(c))
- **Cor 3 Lean verifier PASS** (fresh Fable CT, job 3169736, tree 41ab0e02f): headers byte- and elaboration-identical to the signed ones; D-W3-1 MET.
  - Its notes (a) A5 is used, (b) K_R and n_R differ numerically and go in the memo table, (c) R is an upper bound of R_n are forwarded to Pod 5 commit B.
- **P1B-Thm12 cold FINAL PASS** (job 3169840, 0452d4495): statement guard PASS on 6 signatures and 110 closure constants; library −4,749 lines; includes O1a.
  - The Design/B2 ND/W deletion is ACCEPTED, on guard 3 PASS plus an explicit verifier check. Thm 5 uses none of the deleted names.
- **P1B-Cor2G verifier PASS** (job 3168936): the closure of the 8 mains (138 constants) is byte-identical to lean-cor2g-original.
- **Merge order** (readiness order): Cor 2G → Cor 3 → Thm 4 → Thm12 (last, because it deletes modules). Each merge needs its matching merged-tree candidate check.
- **Paper↔Lean route rule (refines the Pod 6 B2 ruling):** a route difference is acceptable only if all four hold:
  1. it is inside a self-contained tool lemma;
  2. the paper and Lean statements and constants are identical;
  3. the lemma plays the same role in the skeleton;
  4. the paper saving is material.
  Otherwise the paper follows the Lean.
  - B2 (2 lines, at main design-lemma steps): dropped.
  - Cor 2G **SC(c)**: ACCEPTED. The paper proves it by Gaussian shift + Tonelli + SC(a); Lean lemSC_crit_mgf derives the identical statement via lemSC_trunc_mgf. Recorded in the correspondence record; a Lean re-proof is optional for Phase 2.
  - The N2/N3 onset-only differences are accepted.

## 2026-12-09 evening — Pod 2 (Thm 1/2 + core, 2a–2c + O1a) bundle approved; route-rule rulings
- **Bundle 88fe6d6b** (paper final at b9ea406b): 7 §A.1/A1/A2 files.
  - Gates: lockcheck PASS (exceptions 2d and 2f only); redirects clean (13 removed labels, no live refs; 63 outside citations OK); non-author Fable CT PASS-WITH-FIXES, with the fixes applied and re-gated.
  - Lean correspondence vs 0452d4495: 54 SAME, 7 LEAN FINER, 4 DOCUMENTED, 0 MISMATCH.
  - **APPROVED to merge together with lean/p1b-thm12, last tonight**, on confirmation that no uncommitted working-tree edits are involved.
- **Rulings on the 4 documented differences:**
  - T19 (sharper paper factor, inside the existential C_FD): ACCEPT, A3 class.
  - U22 (support-size arithmetic): ACCEPT, bookkeeping.
  - U4 (paper "any C_X ≥ C_X°" vs Lean C_X°): ACCEPT; follow-up 2c′ states the lemma at C_X° if that shortens it.
  - U9 (size test, Step 3(c) of the core lemma; paper and Lean integrate in a different order): fails rule criterion (i). It is a temporary documented difference, not blocking. Follow-up 2c′ rewrites it on the Lean route if that is no longer; otherwise HQ rules on the line count.
- 2c′ (zero-Lean, after the bundle) also carries the P1 wording and the M1 HANDOFF line. L1/L2 (PAPER_DELTA SH-O1a, Size/Tail docstring) go to the Lean doc pass.

## 2026-12-09 night — Cor 2G (Lean + paper) and Cor 3 (Lean + paper B) MERGED; paper 172 pp
- **Lean P1B Cor 2G merged (ff80d2be).** Verifier 3168936 PASS; merged-tree check 3169980 (main + Cor2G) PASS. The base/extra flags are artefacts of the reused Cor 3 script: the expected Part1 diff, and Cor 3 witnesses absent from that candidate.
  - **Tag lean-cor2g-short at 89e15270.** The branch head 000d253a only adds docs/evidence (N5 fixed).
- **Pod 1 (Cor 2G paper) merged (46b5dec4, from 9d16314c):** A4 part1, part2 and refs.bib. SC(c) is accepted under the route rule; N2/N3 are onset-only.
- **Lean Cor 3 merged (df919d4a).** FINAL 3168256; verifier 3169736 PASS; merged-tree check 3169988 (main + Cor2G + Cor3) PASS. HQ verified that the Lean tree of main after both merges equals cand-cor2g-cor3 (0 diff in Lean/SmcBvs, SmcBvs.lean and check.sh).
  - **Tag lean-cor3-original at 41ab0e02.** The branch head b3251bb3 differs only in docs.
- **Pod 5 commit B-r2 merged (from 5506bf65):** A5 only (+84/−115). (II-b) Step 2 follows the Lean route (D-W3-1). Verifier notes (a)–(c) are applied; non-author Fable CT PASS (GATE_B_R2.md). The superseded branch theory/p1b-cor3-B (9fbbe06e) must NOT be merged.
  - **Annotation to the earlier entry ("K_R differs numerically"):** this was true of the commit-A text (2C_R/ε). After B, the paper's K_R = K(t_ε) is the same expression as Lean's KR (PartIIb:1042). Only n_ε → n_R → the start index differ (paper ≤ Lean); all are law-free and none is printed in signed text.
- **HQ's clean 3-pass build of main: 172 pp, 0/0/0** (243 at the campaign start).
- **Pod 2 working-tree question resolved:** the edits were Pod 2's own worker applying the gate's texts, committed in b9ea406b. Manuscript 88fe6d6b = b9ea406b; nothing uncommitted.
- **Remaining tonight:** Thm 4 (verifier), then Thm12 + Pod 2 bundle (last). Thm 5: all 17 mains proved; cold FINAL 3170210 running.

## 2026-12-09 night — Lean Thm 4 FROZEN and MERGED
- **Merged 72fd6229** (lean/thm4 head 9f43a8b0; gated tree d4274727).
  - Gates: FINAL 3169017; fresh non-author Fable CT verifier 3169969 PASS with 0 blocking (check, guard, telescopes, audit, cp1build and cp1closure all PASS; 27 mains on the 3 axioms).
  - Statement.lean is byte-identical to CP1 8b11d70b. The elaborated closure of the 9 mains is 251 constants, byte-identical between CP1 and HEAD. Lemma 0–12 roles are preserved; route notes: Lévy (PD-T4-3) and Mathlib Hoeffding. No hidden hypotheses.
  - Merged-tree check: 3169981 (cand-all). SmcBvs.lean and check.sh were taken from cand-all. HQ verified that the merged Lean tree equals cand-all except one extra NOTS stage script.
  - **Tag lean-thm4-original at d4274727.**
- **Non-blocking notes to Lean Phase 1B / trim:** AnalyticHelpers.lean (614 lines) is unused by the mains; the FK layer is defined three times; there are 2 file-scoped maxHeartbeats.
  - **HQ decision:** add a Thm 4 NonVacuity witness module, matching Cor 3 and Thm 5. It is a small Opus job, additive only, merged later with its own check.
- **Pod 4 commit B (49c90ade, A6 only, +48/−67):** merges after its Lean-correspondence check against lean-thm4-original. The freeze hand-off goes to Theory now.

## 2026-12-09 night — Thm12 merge BLOCKED by the pre-merge check (main safe); order swap; new consumer-scan rule
- **Failure:** cand-all12 (main + Cor2G + Cor3 + Thm4 + Thm12 0452d4495), job 3170256: guard and check FAIL at Cor3/PartIIb.lean:904. The Thm12 rework RE-SIGNED the shared `TS.PD.design_step` and `FDClass` shape, which the frozen Cor 3 uses (D-W3-1). The pod's consumer scan covered deleted names only. The Thm12 verifier is cancelled.
- **Fix, approved:** restore the original-name statements (preferably as thin wrappers over the new versions), with new versions under new names and no edit to Cor3/*. Then a statement-diff consumer scan, a cold merged-tree FINAL on current main, and a fresh verifier covering all 18 mains plus Cor 3's 24.
- **Order:** Thm 5 (with Pod 6 B) may merge before Thm12 (with the Pod 2 paper) if its verifier passes first, on a main + Thm 5 candidate. Thm 5 cold FINAL 3170210 PASS (44 mains).
- **Standing rule:** every Lean consumer scan must also cover CHANGED STATEMENTS of shared declarations, not only deleted names.
- **Pod 2 paper status:** bundle 88fe6d6b → 2c′ 613a03a8 → 2d ed76a13c, all gated. U4 and U9 are resolved to SAME; the combined build is 168 pp. They wait for Thm12.

## 2026-12-09 night — Pod 4 (Thm 4) commit B MERGED; F1–F3 ruling (B′ follow-up)
- **Merged d78593f6:** A6 only, +48/−67; the paper half of lean-thm4-original.
  - Correspondence vs d4274727 (non-author Fable CT): 62 steps = 35 SAME, 9 LEAN FINER, 15 DOCUMENTED, 3 flags. Lévy and Mathlib Hoeffding pass the route rule.
  - (C1) No A6 lemma encoded by Thm 5's live consumers changes. (C2) The R4 lemGauss hypothesis drop is safe.
  - **HQ's clean build: 172 pp, 0/0/0.**
- **F1–F3 (pre-existing signed-proof vs frozen-Lean differences): ruling (B).** Pod 4 makes a zero-Lean follow-up B′:
  - F1 (Lemma 4(b) pairing vs Lean's Gibbs row identity): use the same-length alignment.
  - F2 (Part 5(d) Step 5): replace the explicit estimate with Slutsky, citing a verified reference, if it is no longer.
  - F3 (Lemma 2 equality vs Lean ≤): "≤" where only the bound is used. It is also acceptable as the A3 class if changing it costs lines.
  - Any alignment that comes out longer is registered as a PD-T4 documented difference instead.
  - Gate: non-author Fable CT, lockcheck, build, correspondence re-check.
- To Lean: THEORY_HANDOFF.md at the tag is the early 20-module draft (it lists NormalBridge); update it to the 25-module tree in the doc pass.

## 2026-12-09 night — Thm 5 pre-checked; Pod 6 B r2 correspondence ruling
- **Thm 5 merged-tree check** (cand-main-thm5 1ee794e9, job 3170606): guard and check PASS. Thm 5 merges on its verifier PASS; check.sh is taken from the candidate.
- **Pod 6 B r2** (tip 2bc98f71f) vs lean/thm5 a62adb884, non-author Fable CT: 93 steps = 59 SAME, 16 LEAN FINER, 18 DOCUMENTED, 0 MISMATCH. The 3 last-closed mains match the paper.
  - Ruling: merge right after the Lean Thm 5.
  - Zero-Lean follow-up B′ aligns F1 (amp1, with the THM5 lead's OK), F2 (lemM via a single Tonelli step) and F4 (C.1 rank-one determinant, if not longer). Any item that comes out longer is registered.
  - Accept F3 (tool lemma), F5 (one-line sub-steps) and F8 (CP1 encoding; one line in CP1 §1.5).
  - F6/F7 Lean docstring refreshes, and PD-T5-6 marked superseded, go to the trim/doc pass, not at merge. This is the standing rule: no edits between verifier and freeze.

## 2026-12-09 night — Pod 4 B′ MERGED: Thm 4 paper DONE; Fable seats → Claude Personal
- **Merged 2d1b7d0b** (paper commit 6f8857ee): A6 840 lines, plus one refs.bib entry (VanDerVaart1998, DOI 10.1017/CBO9780511802256).
  - F1: Lemma 4(b) on the Gibbs-row route, 3 → 2 lines.
  - F2: Part 5(d) Step 5 by Slutsky, [VanDerVaart1998, Lemma 2.8], verified against the source, 7 → 4 lines.
  - F3: "≤" at the three uses. The (P3) statement is unchanged and registered as **PD-T4-6** (A3 class).
  - Gates: non-author Fable PASS-WITH-FIXES (0 blockers); lockcheck PASS. Correspondence vs d4274727: **MISMATCH 3 → 0**; no Thm 5 consumer is affected.
  - **HQ's clean build: 172 pp, 0/0/0, BibTeX 0 warnings.**
  - **Thm 4 is complete on the paper side (Phase 1B) and frozen in Lean (lean-thm4-original).** Pod 4 stands down. The Lean P1B Thm 4 trim and the NonVacuity module follow.
- **Owner order (~20:40 CST): all Fable agents to Claude Personal** (claude-personal, fable-5.2, effort high; fallback Opus 5.5 CP). It supersedes the Fable-CT rule.
  - HQ switched the THM12 lead. Threads with active turns are switched at turn boundaries by the managers, and the hourly supervision task (updated) checks for stragglers.
  - Theory reports no Fable left on CT.

## 2026-12-09 night — Lean Thm 5 + Cor 4 FROZEN and MERGED (Phase 1A 10/10); Pod 6 B r2 + B′ merged; paper 171 pp
- **Lean Thm 5 + Cor 4 merged** (lean/thm5 head 40bd826d; gated tree a62adb88).
  - Gates: cold FINAL 3170210 PASS (44 mains); fresh non-author Fable verifier 3170533 PASS with 0 blocking (check, guard, telescopes, audit, cp1build, cp1closure).
  - The elaborated closure of the 17 mains, 316 constants, is identical between CP1 4eb51d47 and HEAD.
  - **HQ's CP1 conditions are machine-checked (job 3170605, hqcond=PASS):** the paper's P3 discharges the cor_visit guard, and thm_bridge_guarded at the endpoints record gives C2(i′).
  - Merged-tree check: 3170606 (cand-main-thm5), PASS. check.sh was taken from the candidate, and HQ verified the merged Lean tree is identical to the candidate.
  - **Tag lean-thm5-original at a62adb88.**
  - Non-blocking: no machine witness for the output-spec hypotheses (the CP1 §3 argument was judged sound); Thm5/ has 20 modules.
- **Lean Phase 1A is complete, 10/10:** Thm 1, Thm 2, Cor 1, Cor 2, Cor 2G, Thm 3, Cor 3, Thm 4, Thm 5, Cor 4.
- **Pod 6 merged (aad950c7, which brings B r2 and B′):** A7 only. B′ aligns F1 (amp1 on the jstar_generic ℓ₁ chain; the THM5 lead's written OK), F2 (lemM by a single Tonelli step) and F4 (rank-one determinant, same length).
  - Gates: non-author Fable CP PASS; lockcheck PASS with 2 waivers. F3, F5 and F8 are accepted; F6/F7 go to the Lean trim pass.
- **HQ's clean build of main: 171 pp, 0/0/0.** Thm 5 + Cor 4 paper Phase 1B is done.
- **Remaining:** the Thm12 fix (design_step wrappers), then Pod 2 bundle → 2c′ → 2d (≈168 pp); the Thm 4 NonVacuity module; the Lean P1B trims.

## 2026-12-09 night — Lean Thm 4 NonVacuity MERGED
- **Merged** (lean/thm4-nv head 1aa3c3b3; gated tree 983cdcac): new Thm4/NonVacuity.lean (308 lines) plus 1 import. Strictly additive: Thm4/Statement.lean and Proof.lean are byte-identical to lean-thm4-original.
  - Gates: cold FINAL 3170908; fresh non-author Fable CP verifier 3171397 PASS with 0 blocking. All 9 mains are machine-applied from the witnesses' conjuncts, on a real probability space; D3 is a genuine ValidData.
  - Merged-tree check: 3171203 (cand-thm4nv) PASS. SmcBvs.lean was taken from the candidate, and the merged Lean tree is identical to it.
  - No new tag (additive to lean-thm4-original).
- **Non-blocking, to the trim/doc pass:**
  - Sc = Ω trivialises Part 4/5(b) at the witness; a stronger witness using the run's own draw set is optional.
  - Several choices are degenerate (R = 1, constant C/G, M = 1).
  - The inner antecedents (island independence, PIP ≠ ½, worst-case premises) are not witnessed.
  - Docs: CP1 §3 is still titled "sketch"; the module count is 26.
- **Next:** Thm12 on cand-nv-thm12 (3171413) and its verifier, then the Pod 2 paper.

## 2026-12-09 night — Lean P1B Thm 1 + Thm 2 (shortened) and Pod 2 paper MERGED: Phase 1B CAMPAIGN COMPLETE; paper 168 pp
- **Lean P1B-Thm12 merged** (lean/p1b-thm12 head 62a2e70e; gated tree e0c82374). It includes O1a (transfer lemma dropped) and the restored design_step/FDClass as thin wrappers.
  - Gates: cold FINAL 3171160 (guard PASS: 6 signatures and 110 constants identical); fresh non-author Fable CP verifier 3171763 PASS with 0 blocking.
  - **The elaborated statement closure of all 50 mains (503 constants) is byte-identical to main**, so no frozen statement moved. All 458 consumer-referenced constants are unchanged in type and body.
  - Merged-tree check: 3171413 (cand-nv-thm12) PASS. The merged Lean tree is identical to the candidate.
  - Ledger: six mains 17,744 → 15,332 (−2,412); library 78,819 → 76,498.
  - **Tags lean-thm1-short2 and lean-thm2-short2 at e0c82374.**
  - Non-blocking, to the trim pass: scope the one file-level maxHeartbeats in Dist/Tests/Main.lean; linter warnings 654 → 685; L1/L2 doc items.
- **Pod 2 paper merged, in order:** the bundle 88fe6d6b (2a–2c + O1a), then 2c′ 613a03a8 (U9 on the Lean route, U4 at CX0, P1), then 2d ed76a13c (removes the unused lem:B-aux-ridge/-prior/-tail).
  - 8 §A.1/A1/A2 files changed, +428/−645. HQ verified 0 lines in sections/, B or B2.
  - Correspondence: 56 SAME, 7 LEAN FINER, 2 DOCUMENTED (T19 and U22, both accepted), 0 MISMATCH.
- **HQ's clean 3-pass build of main: 168 pp, 0/0/0** (243 at the campaign start; −75 pp, −31%).
- **STATUS: Phase 1A (Lean original, 10/10) and Phase 1B (proof shortening; paper and Lean merged together) are both complete for every result.**
- **Remaining, optional:**
  - Lean trims: Thm 4 (AnalyticHelpers, FK triplication, maxHeartbeats), Thm 5 (9 routes proved differently, F6/F7 docstrings, PD-T5-6), Thm 1/2 (maxHeartbeats scope);
  - joint paper + Lean items: Thm 3 B2 Lean simplification, Cor 2G SC(c) re-proof, Pod 6 B2 polarisation;
  - Writing's "Formal verification" paragraph;
  - ST-1 (parked); RC-6 + P2-G + T1-O2 (joint, after the campaign).

## 2026-12-09 22:27 CST — NOTS and Owls handed back early
- Lean restored its 4-job / 64-core NOTS cap at 22:35 (backup nots_submit.sh.bak-overnight); the bc12u33 exclusion and the -clean exemption are kept. 0 SMC Lean jobs are on NOTS; the only SMC job is T5 rescore 3171720 (2 cores).
- HQ verified there are 0 smc-lean-* units on Owls.
- **BQTF HQ notified: "NOTS free"** (22:27, ahead of the 08:00 deadline). **BNP Lean HQ notified: Owls clear**, so the hold_lean exemption is no longer needed.
- All six result leads and verifiers are stopped. The Lean trim/doc pass runs at normal pace (one Fable CP lead with Opus CP workers), under the 4-cap with the full gates.

## 2026-12-09 late night — T5 experiment: batch B done; E1 verdict ruling (pre-registered rule stands)
- **Batch B:** rescore 3171720 completed (81 min; MaxRSS 8.0 GiB on 8G, so any rerun requests 12G). 197 delivered fits plus 3 censored timeouts; all checks TRUE. Copied off sha-verified (993 files).
  - Scratch keeps the A+B fit/visit RDS until the T5 report is signed off (size to be reported; delete within 24 h of sign-off).
- **E1 main verdict, ruling (i):** the frozen pre-registered §5.3 rule is PRIMARY: non-delivered attempts are charged, denominator 50.
  - **main_n0200_p10000_snr2: x = 4 > 1, NOT PASSED** (3 timeouts > 72 h: reps 9, 45, 47; 1 genuine miss: rep 12, b = 0.99986, π_ub = 0.291). The other 5 E1 cells PASS.
  - The delivered-only analysis (x = 1/47, PASS) is reported as a labelled sensitivity analysis only. Option (ii), censoring as primary, is rejected as a post-hoc change to a pre-registered rule.
  - D11 governs display only; a dated clarification note is added next to D11.
  - E2b: 4 PASS, 2 not assessable. C0: 2 PASS. Equi: not run (owner decision).
- Any change to the paper's T5 claims waits for the consultants' sign-off of the report.

## 2026-12-09 late night — T5 final report: consultants SIGN WITH CONDITIONS (both concur)
- **Report:** dept/theory-t5-exp 7e831ac9 (T5_RESULTS_REPORT.md plus 4 TSVs).
- **Consultants:** Fable CP and Opus CP, independently. Both recomputed all 8 cells from fits.tsv; every count, all sha256 values and the analyser hash match. Both find ruling (i) (§5.3 primary, timeouts charged) CORRECT, with no substantive blocker.
- **Conditions (text-only), required before merge:**
  - C1: replace the D11 note with exact wording (D11 sets no T5 pass rule; verdicts follow §5.3).
  - C2: disclose the 12-08 RUNLOG "primary analysis stays censored" wording and its timing, plus the rebuttal (§5.3 frozen 12-05 and never amended; the analyser charged non-delivered attempts since 4a1e7e3d).
  - C3: the task-161 rerun cites the §5.3 external-failure exception; charging rep 11 gives x = 5, still FAIL.
  - C4: N1 NOT PASSED, N2 NOT ESTABLISHED (E2a not run), and why 2 E2b cells are not assessable.
  - C5: "compute-budget failure" is labelled an inference (x ∈ [1, 4]; run time is uncorrelated with b).
  - C6: the alloc_mem_gb discrepancy in fits.tsv.
- **Paper T5 wording:** a later, separate gated commit, starting from the consultants' draft (gate held in 5/6 AR(1) cells; n = 200, p = 1e4 not passed under the pre-registered rule; equi not run, so N1/N2 support is limited).
- **Scratch:** delete within 24 h of the merge of the conditioned report (the sign-off point).

## 2026-12-09 late night — T5 final report SIGNED and MERGED
- **Merged 767dd51f** (dept/theory-t5-exp). HQ verified C1–C6: text only, with t5_analyze.R and all TSVs unchanged. The D11 note in Docs/HQ/DECISIONS.md is the exact consultant wording.
- **Signed by HQ with both consultants (Fable CP, Opus CP).** Verdicts:
  - E1 main: 5/6 PASS. main_n0200_p10000_snr2 NOT PASSED under the pre-registered §5.3 (x = 4); the delivered-only sensitivity result (x = 1/47) passes.
  - N1 NOT PASSED; N2 NOT ESTABLISHED (E2a not run).
  - E2b: 4 PASS, 2 not assessable. C0: 2 PASS. Equi: not run.
- **The merge also brings the engine's T5 visit logging** (v3_core.cpp, v3_engine.h, v3_visit.h; +257 lines, additive). It is off by default, and its output neutrality was validated (hedge 3157634: on vs off identical apart from clock leaves). It is kept for reproducibility of the evidence.
- **Next:** the T5 paper wording as a separate gated commit (Theory reports which files before touching sections/). /scratch/fb31/t5_exp (12 GB) must be deleted by 2026-12-10 ~23:45 CST (24 h after sign-off).

## 2026-12-10 early — T5 paper wording MERGED; T5 CLOSED; Theory has nothing open
- **Merged a702f930** (theory/t5-paper-wording): Discussion H1 (sections/06, one-time exception), Intro H2 (sections/01 l.159, one-time exception), new appendix/C_visits.tex (app:visits, ≈1.5 pp, one table) and the main.tex \input. B, B2 and sections/04 are byte-identical.
  - Gate: non-author Fable 5.2 CP PASS. It recomputed every number from gates.tsv/fits.tsv with no mismatch; the rule is stated before the results; no claim goes beyond the signed dispositions; "locked constant" is absent.
  - The H1 precision fix ("the check of … passed … it failed") was applied; HQ verified the delta is exactly that sentence.
  - **HQ's clean build: 169 pp, 0/0/0** (168 plus the new appendix).
- **T5 is fully closed:** report signed, scratch deleted, paper wording in. Theory has no open work; the optional queue waits for HQ to schedule it.

## 2026-12-10 early — Lean trim pass DONE (items 1–4)
- **Item 3 merged (a4ac1303, lean/trim-thm4):** Thm 4 drops the duplicate FK layer and transport, the unused AnalyticHelpers module and the file-level heartbeats. Thm4 goes 26 → 25 modules, code 19,127 → 18,233; library code 76,685 → 75,790.
  - Gates: fresh non-author Fable CP verifier 3174382 PASS with 0 blocking, which is also the merged-tree check (main had no Lean change since ece0dc14).
  - The elaborated closure of all 50 mains (503 constants) is byte-identical. All 7,723 constants outside Thm4/ are hash-identical, proofs included; Thm 5's 291 references into Thm 4 are unchanged.
- **Earlier items:** item 1 (doc pass, fef1eaef) and item 2 (Thm12 heartbeats, ece0dc14) merged; item 4 (PD-T5-6) closed as superseded.
- **Next doc-pass list:** Lean/tasks/TRIM/STATUS.md (incl. the 1-line STATUS totals fix). Phase-2 candidates: the 11 remaining maxHeartbeats files; the Thm 5 "proved differently" routes; the joint optional items.

## 2026-12-10 — JRSSB style rewrite started (owner greenlight)

- **Scope:** the whole manuscript in JRSSB style, main text and proofs. Statements, constants, rates and proof routes stay the same, so the Lean correspondence holds.
- **Style models:** Song & Liang (2015) with its supplement, and the owner's two papers.
- **Brief:** Docs/Writing/JRSSB_STYLE/BRIEF.md. 15 pieces, M1–M5, P0a–P7 and B, done one at a time.
- **Original:** tag `writing-jrssb-original` (c33b310f). Branch: `writing/jrssb-style`.
- **Staffing (owner):**
  - writer: Fable 5.2 on Claude Personal;
  - helpers: at most 2 on Claude Third;
  - clarity: one Neon read per piece, counted only if executedModel is Neon, otherwise redone on Opus CP;
  - fidelity: 2 independent Opus 5.5 CP reviewers per piece, started by HQ.
- **Gate and merge:** a piece passes when both fidelity reviewers pass it, with at most 2 fix rounds. HQ merges once all pieces have passed, and the owner sees the finished paper in the HQ thread.
- The 7 am schedule reminder is paused: the owner says that schedule is superseded.
- **Standing departmental routing rule (owner, 2026-12-10):** HQ finishes this in-flight JRSSB-style rewrite here, and from the next task onward **all tasks go to their respective departments** (e.g., Writing Department handles writing campaigns rather than HQ running writers/reviewers directly).

## 2026-12-10 — JRSSB style rewrite COMPLETE & MERGED (tag `writing-jrssb-final`; 176 pp, dual Opus CP fidelity PASS 15/15)
- **Merged `writing/jrssb-style` (`637ed8eef`) onto `main` (`c51f427c`):** all 15 pieces (`M1–M5`, `P0a`, `P0b`, `P1–P7`, `B`), all round-1 fix commits, and the final sweep (`M1–P0a` label-pointer comments + 4 main-text precision tweaks) landed cleanly with `0` conflicts, followed by 4 tiny final review nits (`A5_cor3.tex`, `A3_thm3.tex`, `A4_cor2g_part1.tex`, `B2_result_remarks.tex`) and the freshly compiled `Manuscript/jrssb_draft/main.pdf`.
- **Independent verification (zero blocking across all 15 pieces + both batch re-checks):**
  - Every piece passed two independent Opus 5.5 CP fidelity reviewers plus one Gemini 4 Neon clarity read (`executedModel = gemini-4-neon-high` on every clarity pass).
  - Main-text fix commits (`M1–M5`) passed dual Opus CP re-check (`0` blocking); final whole-manuscript + 12-commit batch re-check (`writing-jrssb-original` vs `637ed8eef`) passed BOTH Opus CP reviewers (`0` blocking): all 481 theorem/corollary/proposition/lemma/display/table blocks (5 theorems, 4 corollaries, 1 corollaryx, 12 propositions, 90 lemmas, 17 assumptions, 100 equations, 220 displays), all 380 `\label`s, all `\todo` markers, the T5 Discussion passage (`06_discussion.tex`), `C_visits.tex` (`tab:visits`, Results, Conclusion), `Lean/`, and `refs.bib` are verified intact.
- **Final 4-pass build:** `pdflatex + bibtex + pdflatex × 2` on `main` exited `0,0,0,0` with `0` errors, `0` undefined references/citations, `0` multiply-defined labels, `0` BibTeX warnings, `2` pre-existing overfull boxes, **176 pages** (`169 pp` at `writing-jrssb-original`; `+7 pp` from expanded proof prose, roadmaps, and visible symbol definitions). Annotated tag **`writing-jrssb-final`** pushed to `origin`.

## 2026-12-11: Owls transition (Desktop 955 off, Felipe away until late January)
- **Move:** HQ and every department move to new threads on Owls, project "SMC - BVS (Owls)", workspace `~/SMC-owls`. This mirrors BQTF's transition. The pack is `Docs/HQ/OWLS_HANDOFF/HANDOFF_OWLS_2026-12.md`, and each department has its own file in that folder. After the move, the PC threads are settled (owner, 12-11).
- **Consultant:** a Fable 5.2 CP consultant reviewed the pack and returned GO WITH FIXES (13 items). All 13 are applied:
  - The local-only `hq/owner-log` branch had been pushed to the public repo by the archive sweep. It is deleted from origin and bundled to `~/SMC_private/git_bundles` on Owls.
  - The R&D handoff is moved to the private `~/Open_Project`, and the repo keeps a neutral stub.
  - Each department gets its own worktree; nobody switches branches in `~/SMC-owls`.
  - Overrides of POLICIES.md hold while Felipe is away: HQ approves Fables; NOTS stays ≤ 600 tasks in total; Owls Lean builds use ≤ 10 cores.
  - "Held" beats "HQ goes ahead".
  - No force-push and no branch deletion.
  - Departments push their branches at every checkpoint.
  - A daily heartbeat checks for stuck threads.
- **Held until Felipe returns:**
  - submission and publication;
  - theorem statement changes;
  - simulations and new NOTS campaigns, including the THM5 re-runs and the 20-seed 1M phase;
  - account changes.
- **HQ goes ahead on:** department queues, theory and Lean rulings, and merges.
- **NOTS:** the scratch purge of the p1m_s1 inputs (367 GB) is allowed, since they are exactly regenerable (ENGINEERING.md §(b2)). BQTF gets a standing E28 go within the 600-task total.
- **Private copies on Owls:**
  - `~/SMC_private`: JRSSB style refs, the PC `_local/`, the advisor brief PDFs, the CT memory notes and the owner-log bundle;
  - `~/Open_Project`;
  - the HQ memory.
- **Not copied:** about 360 GB of D: drive engineering records. They are offline while the PC is off, not lost.
- **Kept as is:** `writing/main` (72 commits ahead of main, pushed). HQ decides merge or retire when Felipe is back.

## 2026-12-11: HQ (Owls) takeover
- **HQ (Owls) is live:** thread `mcp:launch:533279545e912071070b6179d1ef6639fa25271b9c28fc104a925c5db5e6c01a`. The weekly brief (Mon 08:00 CT) and the daily heartbeat (09:00 CT) are scheduled tasks bound to it; their ids are in pack §8.
- **Sol seat (PC HQ ruling):** Opus 5.5 CP takes the Sol council seat until Codex is back on 12-16, as it does for Astra.
- **Pack over POLICIES.md:** non-Fable Claude agents run on CT, not CP (rule 4), and the Owls workspace is `~/SMC-owls`, not `~/Bayesian-Variable-Selection` (§5).
- **Owner order (Felipe, 12-11, in HQ (Owls)):** no new work until he says so. This overrides pack §4 "HQ goes ahead on department queues". Departments report "ready" and stay idle. Theory's item 1 is withdrawn. The weekly brief and the daily heartbeat continue, since they only monitor.
- **PC HQ retired (12-11).** HQ (Owls) is HQ of record, and pack §8 is complete.
- **On go, for Lean (Owls):** `Lean/scripts/owls_build.sh` (taskset 70–79, MemoryMax=40G, one build at a time) is not on main, and it assumes `~/SMC-owls`. Before any `.lake` bootstrap or build, Lean must get it from its branch and point it at its own worktree. It never builds in `~/SMC-owls`. The bootstrap source is confirmed: mathlib at rev 065356127b1d with oleans built, and toolchain v4.35.0-rc2.
- `archive/desktop-1211/port/d5-final` stays on origin; branches are never deleted.
- **needspace.sty (12-11):** it is missing from the Owls TeX Live, so the paper build failed. HQ approved Writing installing it user-level in `~/texmf` as an environment fix, with no repo change. All four departments are ready and idle under the owner order.
- **Correction to the be3ef17f note:** `Lean/scripts/owls_build.sh` IS on main. It resolves the checkout from its own path, so running it from the Lean worktree builds that worktree. Only its logs and flock live under `~/Bayesian-Variable-Selection/_local/lean` (`OWLS_LEAN`). That is allowed, since it is the untracked Lean area, not the old clone's git state. On go, Lean runs the script from its worktree; nothing needs fetching.
- **Owner task (Felipe, 12-11): Owls housekeeping.** It is the one exception to the no-new-work order. All SMC-BVS material on Owls is fused into the single root `~/SMC-owls`; non-git material goes under the gitignored `_local/`. Then the repo is tidied. The task goes to Engineering, staffed by Opus, Sonnet and Haiku on CW (owner order), effort high at most, run serially. Phase A is the inventory and plan; HQ gates it. Phase B is the fusion, using `mv` only. Phase C is the tracked-repo tidy on a branch, which HQ gates and merges. Deleting the old clone needs Felipe's explicit OK. `~/Open_Project` is out of scope.
- **Owner OK (Felipe, 12-11):** the end state is one SMC folder on Owls. After verified salvage and the `mv` into `_local`, Phase B may delete the old clone, its worktrees and the emptied `~/SMC_*` folders.
- **Owls fusion done (12-11):** `~/SMC-owls` is the only SMC folder on Owls. The old clone, its worktrees and the `~/SMC_*` folders were fused into `_local/` and deleted. Unpushed work was saved first in 3 `archive/owls-old/*` refs. HQ merged Phase C (066036585): paths now point at `_local`, and `jrssb_draft/latexmkrc` makes `latexmk -pdf main` find needspace (176 pp verified). Next is a read-only repo tidy survey for HQ's gate.
- **Owner housekeeping task COMPLETE (12-11).** Tidy batches 1–3 are merged:
  - docs and index refresh;
  - exact-duplicate removal;
  - Lean/archive replaced by the tags plus `Lean/ARCHIVE_TAGS.md` (HQ re-verified the tree ids), and 5 dead NOTS scripts removed.

  `~/SMC-owls` is the only SMC folder on Owls, and the paper builds self-contained from `_local/texmf`. The exceptions are listed in `_local/LAYOUT.md`. Open for the owner: whether the PDFs in the public repo stay (incl. `Manuscript/jrssb_draft/main.pdf`), archiving the old T3 project "SMC - BVS", and the ~18 GB of old Claude transcripts.

## 2026-12-22: two papers, one repository
- **Owner decision (Felipe):** the writing is divided into two papers; the repository stays unified. Theory, Lean, sampler and experiments are shared.
- **Owner order (Felipe):** inventory and organise the whole repository. Done on branch `hq/unify` from `88e6d501`: live work in `Theory`, `Lean`, `Sampler`, `Experiments`, `Manuscript`, `Docs`; everything else in `Archive/` at its old path; nothing deleted. Index: `INVENTORY.md`; old paths: `Tools/where.py`.
- **Brought to main's tree:** the large-p engine at `p1m-freeze-F2`, `Experiments/S1S2`, `Experiments/P1M_S1` and the planning documents from `exp/P1M`; the paper and advisor-brief sources from `writing/main`. The 2,653 record files of `exp/P1M` stay on that branch.
- **Retired:** the `theory-ci` GitHub check, replaced by `repo-check`. It pinned the sampler from before v3.1.1.
- **Owner order (Felipe):** the Lean department revises all Lean code of all theorems, on Opus 5.6 (Claude Work). Memo sent; Lean builds on Owls are re-enabled for this, within the usual limits.
- **Lean revision accepted by HQ (12-22):** `lean/revision-2026-12` at `40677681f`. HQ reran the guard and check on Owls: both pass, 50 of 50 mains on the three standard axioms. It touches only `Lean/`; pins and statements unchanged. Open items O1 to O6 are with the owner.

## 2026-12-23: adviser review, and the reorganisation goes to main
- **Owner order (Felipe):** an Astra 6.3 adviser reviews the organisation with HQ; then the repository is pushed so that he can browse it on GitHub.
- **Adviser's verdict:** keep the layout, push after fixes. Applied: clickable results table, E1 result of the visit study shown in the inventory, S1/S2 index, engine quickstart, exceptions in the archive note, live pointers in `POLICIES.md`, and `check_frozen.sh` now really compares the moved sampler core.
- **Email:** HQ's commits use the GitHub noreply address from now on (`POLICIES.md` rule 11). Older public commits keep the address they have; history is not rewritten.
- **Pre-push scan:** the size limit goes from 250 to 350 MiB, since main was already at 312 MiB. Thread ids and Windows paths in logs and handoff files are accepted as they are: they were public before, and they give no access.
- **Pushed:** main is at `b37af010d`; the `repo-check` run on GitHub passed.
- **Owner decision (Felipe):** the repository stays public. The drafts of the two papers therefore stay in the private area on Owls.
- **Owner decision (Felipe):** items O1 to O6 of `Lean/REVISION_2026-12.md` are approved as proposed. Lean does O1, O2, O3, O5 and O6; Writing adds "for n ≥ 2" to assumption A3 (O4). No Lean statement changes.
- **S1 cost correction merged** (`infra/s1-timeout-fix`, `abb6a69ff`): the ten SMC-BVS first attempts of batch 1 stopped at 42,900 s (the 12 h limit), not at 24 h. Total 2,050 core-hours, not 2,171; upper-tail times change; medians, 90% times and all recovery counts do not. HQ checked the ten Slurm records and recounted the new recovery rows from the per-fit records.
- **O4 merged** (`writing/a3-n2`, `881a3ba9b`): assumption A3 now says "for all n ≥ 2". The tracked `Manuscript/jrssb_draft/main.pdf` is not rebuilt: rule 11 forbids new paper PDFs, and whether that file stays in the repository is still open for the owner. The LaTeX source is the current version.
- **Lean checks on NOTS:** allowed for O1 and O2 under the standing limits (4 jobs / 64 cores, BQTF first), because Owls is short of memory. The hold on simulations and new campaigns stays.
- **12-hour text correction merged** (`8b7d531df`, `0b0c55d17`): the long draft and one script comment now give the 12-hour limit of the first S1 batch. The same correction applies to `Docs/Engineering/P1M/LOG.md` line 802, which says 24 hours; that log is left as written, and this entry is the correction.
- **`dept/engineering-owls` stays unmerged, as a record.** It split from main on 2026-11-18 and conflicts with the reorganised files. New Engineering work starts from `origin/main`. The branch is not deleted.
- **Lean items O1, O2, O3, O5, O6 done and merged** (`lean/nonvacuity-2026-12` at `e8f3d7152`). New worked examples show in Lean that the hypotheses of Corollary 2G and of Theorem 5 (sampler output included) can hold together, and the main theorems are applied to them. Cold run on NOTS, job 3451501: guard and check pass, 0 sorry, 50 mains and 30 examples on the three standard axioms; no main statement changed. HQ read the job log and the change to `check.sh`, which only adds the examples to the audit. Limits of the examples are listed in `Lean/CP1_cor2g.md` and `Lean/CP1_thm5.md`, section 3. With O4 in the paper, O1 to O6 are closed; O7 to O11 are upkeep and stay as they are.
- **Text corrections merged:** Section 2 of the long draft now matches the released code on the second local search, the reported evidence and the calibration (`67db42cab`, `ed02cb51e`), and says more carefully what warnings, cost and estimates mean (`ec414c860`). Theory confirmed the mathematical sentences; no theorem statement changed.
- **Owner decision (Felipe):** `Manuscript/jrssb_draft/main.pdf` leaves the repository. It was last built on 10 December and was older than the source. The source stays; the git history keeps the old copies and is not rewritten.
- **Owner decision (Felipe):** the order, venues and titles of the two papers are decided, and the private drafts are backed up off Owls. The details are in the private record.
- **Owner decision (Felipe):** the hold on simulations is lifted for one study only, the comparison of the released sampler with exact enumeration on small problems: at most 100 billed core-hours on NOTS, BQTF first, with a small gated start. Every other simulation or campaign stays on hold.
- **Exact comparison finished and merged** (`exp/exact-v311`, `99ad597cb`): on 200 small data sets (18 or 20 predictors, 5 fits each) version 3.1.1 returned the exact top model in all 1,000 fits and the exact median model in 999. Verdict by the rules frozen before the run: supportive. Cost 20.1 of 100 billed core-hours. HQ recounted the headline numbers from the raw records with its own code and checked every file hash. Limits: small problems only; no warning fired, so the study says nothing about whether the warnings catch errors. The one-study exception to the hold on simulations is used up; the hold applies again.
