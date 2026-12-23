# Team T1 state (Theorem 1 + Corollary 2(i) shortening)

Branch `dept/theory-t1-short` (paper). No Lean prototype; `lean/thm1-short` belongs to the Lean Dept (do not push). Charter: `../BRIEF.md`.
Team context: `TEAM_BRIEF.md` (§8 = HQ orders of 2026-12-08).

## Cold resume (read this first if you take over this thread)
- **2026-12-09, ~13:20 CST (FINAL DELIVERY; supersedes older bullets below).**
  - **CT Fable gating batch ALL PASSED (2026-12-09, 13:02–13:20 CST):**
    1. **T2 correspondence diff (`52de7bfd..e127a187`):** CT Fable PASS WITH FIXES (all F1–F12 in; 3 table-only slips N1–N3). Applied N1–N3 as **`aaafc811`** on `origin/dept/theory-t2-short`; CT Fable re-check **PASS**; SHA sent to manager.
    2. **D5 (`eaed4e1d` → `35987253` → rebased on `c22b6766` as **`3d21d004`**):** CT Fable (`CHECK_D5_FABLE.md`) **PASS WITH FIXES** (mathematics exact; 4 small textual fixes F1–F4 + optional O3, O7 applied; no second gate needed). Rebuilt 4-pass clean: **191 pp**, 0 errors, 0 undefined refs/cites, 0 multiply-defined labels, same 3 pre-existing overfull boxes outside D5 text.
    3. **O1a (`fd03c11b` → `3fd9e7b7` → rebased on `3d21d004` as **`9c2f734c`** vs passing Lean SHA `e65714b78918baece5600a1ba67b3603c10b39ff`):** CT Fable (`CHECK_O1a_FABLE.md`) **PASS WITH FIXES** (mathematics, Lean correspondence, support chain $|S|\le m_n(t)$, and port all PASS; 1 required wording fix R1 self-contained option (a) + O3 applied; no second gate needed). Rebuilt 4-pass clean on `9c2f734c`: **190 pp**, 0 errors, 0 undefined refs/cites, 0 multiply-defined labels, same 3 pre-existing overfull boxes outside T1 text.
  - **Pushed to `origin/dept/theory-a1-short`:** fast-forward stack `c22b6766` → **`3d21d004`** (D5) → **`9c2f734c`** (O1a, 190 pp, 0/0/0). Both SHAs sent to manager for HQ's merge.
  - **Account rule recorded (owner, 2026-12-09):** no Codex agents (`Astra`, `Sol`) from `2026-12-10 00:00 CT`; reviews go to Fable only (`CT` or `CP`, never `CW`).
- **2026-12-09, ~09:05 CST (earlier state).**
  - **Model / gating rules (HQ owner order):** Lead is now on Gemini 4 Neon (`antigravity`, `gemini-4-neon`). Launch **no CW Fable**. Fable-role gating checks wait for **Claude Third Fable** after **13:00 CST** (`claudeAgent_claude_third`, `claude-fable-5-2`, effort `high`). Neon (including F3's thread) is for **mechanical pre-checks only**; no gating read goes to Neon.
  - **CP-B SIGNED AND MERGED TO `main`** (`b01ebf27`; HQ 4-pass build 195 pp, 0/0/0; Astra SIGN, Fable CP SIGN WITH CONDITIONS, record-level only). Current `origin/main` tip: `7d8444f3` (includes `dept/theory-a1-short` @ `c1ee9f97`).
  - **Fable CP condition 2 record fixes DONE** on `dept/theory-t1-short`: `CORRESPONDENCE_INDEX.md` (`A1:eq:C5` row 12 → 14, `b63a194b`, alongside F3's Neon mechanical pre-check of §8 gaps); `THM1_SHORT.md` §5 (`A4_cor2g_part2` rows marked moot, `A5_cor3:529–530` kept, `d5f9ef50`).
  - **D5 Wave 1 DONE:** `W1` (`T1_core` 303→298 + trivial $S=S^+$ note), `W2` (`T1_thm1` 224→215, `T1_contraction` 140→138, O1a synced + `T1s:rem-sm` tweak + `eq:B-aux-E2` fix), `W3` (`T1_design` 330→214, R6 merged lemma, `A2:scalar`/`sampvar`/`isometry` cited), `W4` (`T1_scale_hell` 139→126), plus advisers' optional Cor 2(i) `A3:R`(o),(a)–(d) cut (outer-probability sentence kept). Combined 5 units: **17 pp, 0 errors, 0 overfull** (`a820422c` on `dept/theory-t1-short`). `D5-TOOLS` DONE (`75555925` on local branch `d5/tools`, 193 pp clean, scale-seam tie statement in `A0b_notation.tex`, `d5_cites.py`).
  - **D5 Wave 2 DONE (`eaed4e1d` on local branch `port/d5-final`, directly on `origin/main` `7d8444f3`; NOT pushed):** ONE self-contained commit (`D5_PORT_REPORT.md` inside `eaed4e1d`). Full 4-pass build: **191 pp** (down from 195; §A.1 20→16 pp, 1256→1045 lines; `A1_thm1` 705→647 lines), **0 errors, 0 undefined refs/cites, 0 multiply-defined labels, 0 new overfull boxes** (same 3 pre-existing). All 10 `A2:*` lemma+proof blocks byte-identical; `A2_thm2.tex` unchanged; `def:B-msharp` 0 hits; `eq:B-mnt` verified via `pdftotext` as `(A.10)` in Def A.28 and A0b table; `prop:B-conc` alias kept with 0 "Proposition" citations; bridge gone and Section 2 $(\theta_S,v)$ seam settled in `A0b_notation.tex` l.136–138; `A4_cor2g_part1:18–20` updated (`lem:B-aux-ridge` in §A.2); `A5_cor3:529–530` `\todo` closed (`A3:R`(a) + `T1s:null`).
  - **O1a Lean gate PASSED + O1a paper commit BUILT (`fd03c11b` on local branch `port/o1a-final`, directly on `eaed4e1d`; NOT pushed):**
    - Lean passing SHA: **`e65714b78918baece5600a1ba67b3603c10b39ff`** (`lean/thm1-short-o1m`, NOTS job 3164335: statement guard PASSED, `check.sh FINAL PASSED`, six mains standard axioms only, first build zero fixes).
    - Paper commit `fd03c11b` (4 files: `A1_thm1.tex` 647→628 lines, `A0b_notation.tex`, `refs.bib` −29 lines dropping unused `Sauer1972`/`BoucheronBousquetLugosi2005`/`AnthonyShaweTaylor1993`, `O1a_PORT_REPORT.md`). Full 4-pass build: **190 pp** (down from 191; §A.2 11→10 pp), **0 errors, 0 undefined refs/cites, 0 multiply-defined labels, 0 BibTeX warnings, 0 new overfull boxes**; 0 grep hits for `lem:B-aux-transfer`, `T_{1,t}`, `E^{\rm tr}`, `d_{\rm tr}`, `T1s:mn`, Sauer/BBL/AST, `def:B-msharp`.
  - **13:00 CST Claude Third Fable batch (scheduled wakeup `scheduled-task:328b57d2-c4fb-4fbf-b758-1ff5ac0e0d75` at 13:02 CST; HOLD push until CT Fable gates pass):**
    1. **D5 non-author gate check** (`7d8444f3..eaed4e1d` on `port/d5-final`: shared tools vs `THM1.md` and `THM2.md`, R6 lemma, all cuts, seam closure, `eq:B-mnt`, `A4_cor2g_part1`, `A5_cor3`, `B_assumptions`), then any fixes + fast-forward `dept/theory-a1-short` onto `port/d5-final`, push, send SHA to manager.
    2. **O1a final statement & port check** (`eaed4e1d..fd03c11b` on `port/o1a-final` and `tex_wp/O1a/` against passing Lean SHA `e65714b78918baece5600a1ba67b3603c10b39ff`: `prop:B-contract` + `T1s:rem-sm` visibly specialises to `dist1_good` / `D1.dH_sq_good` with raw second-moment inequality on $2s+\lceil 32t/\log n\rceil$, `MemLp 2`, arbitrary $G$, and support chain $|S|\le m_n(t)$), then push `port/o1a-final` on top of D5 on `dept/theory-a1-short` and send SHA to manager.
    3. **T2 correspondence table diff-only read (non-blocking):** `git diff 52de7bfd..e127a187 -- Theory_work/Dept/short/t2/CORRESPONDENCE.md` vs `Theory_work/Dept/short/t2/check/CORRESPONDENCE_CHECK.md` (F1–F12); one-line verdict to manager.
- **MORNING OF 2026-12-09 (older; superseded above where they differ).**
  - The lead stalled on the Claude Third Fable limit from about 00:05 to 08:10 CST; HQ moved it to Claude Work. CP-B was
    due 05:00; new ETA given to the manager: 11:00 CST.
  - All three gating reports are in: `CHECK_F3.md` (five units: no fail; 3 required one-line fixes),
    `CHECK_F2_translit.md` (PASS with fixes F1–F6), `audit/ASTRA_CPB_review.md` (AGREE WITH CHANGES, no blocker).
  - Fixes applied to `tex/` by `tex/fixes_cpb.py`; `tex_wp/` regenerated (`tr1_apply.py`, `tr2_apply.py tex tex_wp`,
    then `postfix_cpb.py`, then copy `T1_thm1.tex`). 19 pages, 0 errors, 0 overfull boxes. Commits `c7688bf3`, `298f244f`.
  - **Fix-check by the third Fable: PASS on every item** (section "Fix-check" of `CHECK_F3.md`), bridge paragraph included.
  - T2's selection cut landed: `062cc396` on `dept/theory-a1-short`. **Port phase 2** (PORT agent, thread
    ...75d0cc4e..., its own worktree, branch `port/t1-thm1-p2` from `062cc396`, units from `tex_wp/` @ `298f244f`):
    running; it does not push. The lead pushes `port/t1-thm1-p2` to `origin dept/theory-a1-short` (fast-forward only)
    after reading its report, then sends the SHA to the manager.
  - **OWNER DECISION (about 09:00): O1a APPROVED** (drop the transfer lemma; constants kept; O1b not approved).
    Follow-up unit after CP-B, gate = non-author Fable + Astra; withdrawn if the Lean O1 build needs more than
    tactic-level fixes. W2 (Opus, thread ...3da592af...) is writing `tex_wp/O1a/` (`T1_contraction.tex`, `T1_thm1.tex`,
    `O1a.notes.md`). Interface chosen by the lead: integer window q with min{p, s_0 + m_n(t)} <= q; E_1 ∩ E_2(q)
    replaces the transfer event; its failure stays in the remainder.
  - W6 (Sonnet, thread ...1986f75b...) is updating the five notes files, `REMOVED_MERGED.md` and writing
    `CORRESPONDENCE_INDEX.md`.
  - **CP-B document: `THM1_SHORT.md`** (drafted; the `@@…@@` placeholders take the port's SHA and page figures and the
    verbatim statements). `LEAN_HANDOFF.md` is v1.0.
  - Still to do after CP-B: O1a gate; D5 (after T2's Tools file); R6 consolidation of the design statements (Astra
    major 3, deferred); Astra's further cuts (46–76 lines).
- **CP-B SENT (2026-12-09, about 08:35 CST).** Port pushed: `dept/theory-a1-short` tip **`c1ee9f97`** (`d1c09008` the
  port + `c1ee9f97` four placement/wording points), on T2's `a601de04`. The PORT agent built on `c5bb1840`
  (`9d1e5c92`, `eb7178df`, local branch `port/t1-thm1-p2`); T2's typesetting commit landed under it, so the lead
  replayed both commits by cherry-pick on `a601de04` (local branch `port/t1-thm1-p3`, scratch worktree) and rebuilt:
  195 pages, 0 undefined references, 0 undefined citations, 0 multiply defined labels, 0 errors. Document:
  `THM1_SHORT.md` @ `777e5ea5`. Waiting for HQ's signature.
- **O1a after its gate:** third Fable PASS WITH FIXES (section "O1a" of `CHECK_F3.md`), Astra AGREE WITH CHANGES
  (`audit/ASTRA_O1a_review.md`), all fixes applied by `tex_wp/O1a/fixes_gate.py` (commit `cbc46619`); the third Fable is
  re-reading the two passages the lead worded. With O1a the units measure 18 pages (bridge not included), 0 errors,
  0 overfull boxes; contraction unit 140 → 117 lines. **Not in the paper.** It goes in as its own commit on
  `dept/theory-a1-short` after (1) the manager sends the Lean SHA that passes the O1 build and the third Fable re-reads
  the Lean statements against it (lines listed in its report), and (2) the port: replace the contraction block and the
  four passages of the proof in `A1_thm1.tex`, rename `T1s:mn` → `eq:B-mnt`, drop the transfer rows of `A0b_notation`
  and the three bibliography keys if unused. Withdrawn if the Lean build needs more than tactic-level fixes.
- **D5 can start once both CP-Bs are signed:** T2's tools file `A0t_tools.tex` is on the branch (`ab7a4a37`). Inputs:
  `tex_wp/J3_additions.tex`, `J3_crosswalk.tex`, `J3.notes.md`, `JOINT_CELL.md` §7, §10. The bridge paragraph goes
  with it. Gate: a Fable who wrote neither copy, against both signed proofs. T2 (2026-12-09): `A2:smoother`(e) in
  `A0t_tools.tex` @ `a601de04` already states the unconditional bound 1 <= D'/D <= (n+1)^j, so the recommendation of
  `J3.notes.md` (add it to the statement) needs no edit; verify the wording when writing the crosswalk.
- W6 (notes line ranges, `REMOVED_MERGED.md`, `CORRESPONDENCE_INDEX.md`) still running; its edits to
  `tex/*.notes.md` are uncommitted until it reports.
- **Where things stand (2026-12-08, about 22:45 CST):** **HQ SIGNED CP-A** (v1.1; rulings below). **Writing wave
  running. CP-B is due at 05:00 CST on 2026-12-09.**
- **HQ's rulings (from the manager's thread; full text in HQ_DECISIONS on main):**
  - D1/R1 GO: Theorem 1 proved once. Carry ALL of `lem:B-D-exc` into the single proof (exceptional-set convention,
    constant-response null event, three-term union bound, partially retained designs charged to design failure).
    Redirect A0h l.541. Correctness before the 50-line wish.
  - D2 GO: Theorem-1-only lemmas move to §A.2; keep (E) available to the selection proof; coordinate `def:B-fd` with T2.
  - D3 GO: Proposition S to Appendix B, keeping the qualifier $s\ge1$.
  - R2–R8 GO. R3: **HOLD** on narrowing the statements of `lem:B-aux-core` and `prop:B-contract` until the manager
    relays the Cor 2G team's answer. R6: keep the separate hypotheses, the lettering, the measurability clause and both
    Gram-floor values.
  - Q1: keep every value, including $C_X$. **D0 SIGNED: the paper tex is the baseline.** Conditions: at CP-B the
    non-author Fable checks K5–K11 (tex core: constants, onset $n_X$, Step 3) on their merits; close the `\todo` at
    `A1_thm1.tex` l.119; record the three witnesses in the Lean handoff note (tex $C_X=10{,}344$; X.md/THM1.md
    $12{,}672$; Lean's own).
  - Q5: **§A.1 notation**, plus a symbol dictionary. (The lead's v1.2 proposal to reverse it is not ruled; the
    writing uses §A.1's notation.)
  - D4 NOT approved: the misspecification branch stays whole (label `thm:th-dist` kept on the density consequence).
  - O1a: approved, then **WITHDRAWN for tonight**: the transfer lemma STAYS. Hedge: the pointwise step is one isolated
    paragraph; the $\mathcal E_2$ replacement is drafted as an uncounted alternate unit (`tex/T1_alt_E2.tex`). The owner
    decides O1a/O1b in the morning with the Lean Dept's sizing (requested from the Lean Dept, 22:45 CST).
  - T2 co-signed the joint cell (`t2/JOINT_COSIGN.md`, 3107bc47) with four conditions (stronger copy survives; three
    more twin pairs; `rem:th-thresholds` at T1's call; a symbol bridge for §A.3 if the tools keep §A.1's notation).
    T2's one-copy merge is HELD on T2's side tonight, so the twin tools (`lem:B-score`, `-aux-det`, `-prior`, `-tail`,
    `-chi`, `-mix`) are NOT rewritten by T1 tonight: Theorem 1 cites them by their present labels.
- **Writing wave (rules: `tex/WRITER_RULES.md`; each writer delivers `<unit>.tex` + `<unit>.notes.md` in `tex/`):**
  | Writer | Model | Unit | File |
  |---|---|---|---|
  | W1 | Opus CT | fixed-design lemma, ridge lemma, (E)/(C)/(ND), $m_n(t)$ | `T1_core.tex` |
  | W2 | Opus CT | transfer lemma; contraction bound; alternate $\mathcal E_2$ paragraph | `T1_contraction.tex`, `T1_alt_E2.tex` |
  | W3 | Opus CT | design events, `lem:B-aux-subg`, `prop:B-conc`, `lem:B-window`, `lem:B-des` | `T1_design.tex` |
  | W4 | Opus CT | `lem:B-scale`, `lem:B-hell` | `T1_scale_hell.tex` |
  | F2 | Fable CT (thread ...54738a58...) | the proof of Theorem 1, constants, notes 3/5/8, Cor 2(i) | `T1_thm1.tex` |
  | W5 | Sonnet CT | `REDIRECTS.md`, `REMOVED_MERGED.md`, `SYMBOLS.md`, `tex/T1_moved_to_appB.tex` | – |
- **UPDATES after the wave was launched (manager's state sync and HQ's later messages, about 23:00 CST):**
  - **R3 hold LIFTED**: W1 and W2 told to narrow the fixed-design lemma and the contraction bound to unit noise and
    kappa_0 = 1/2; the general-noise paragraph goes; every value unchanged.
  - **CP-A v1.2 signed.** Joint cell approved (one Tools section; §A.3's copy survives where identical or stronger).
    **D5** (the one-copy merge) is a separate commit AFTER T2's selection-branch deletion and the misspec removal;
    the surviving text must carry the signed values of BOTH THM1.md and THM2.md; where neither copy dominates keep
    both; a non-author Fable checks it against both signed proofs. Who writes the shared copies: proposed to T2 that
    T2 does, T1 reviews; awaiting T2's answer.
  - **Q5 reversal approved by HQ, conditionally** (message "v1.2 is signed" in the manager's thread, 22:37 CST):
    the working proofs' notation, if (a) the Cor 2G team confirms Cor 2G part 1 is unaffected or lists the symbols to
    alias, (b) old labels stay as aliases, (c) the dictionary is in THM1_SHORT.md. The manager's sync said "not yet
    answered"; asked the manager to resolve and to get C2G's (a). **Hedge in force:** W1–W4 write in §A.1's notation
    (their sources'); F2 writes the proof of Theorem 1 in the working proofs' notation (its source's); ONE
    transliteration pass with `SYMBOLS.md` then brings all units to the notation that stands.
  - **c_1 stays 1/576 for good** (HQ). `lem:B-aux-subg`(iii) is kept (HQ). The remark "M = 1 is always admissible"
    (A0e l.86–88) is kept (Cor 2G and Cor 3 use `lem:B-des` at q_n(1)). Theorem 1's size clause and constants are kept
    exactly (Cor 2G will cite the size clause for its Gaussian reference).
  - **OWNER DECISION: D4 APPROVED. The older misspecification branch GOES tonight; T1 executes.** Scope: all of
    `A0h_proof_M.tex` and `A0a_setting.tex` l.161–245; `lem:B-pop` -> `A3:M0`, `lem:B-red` -> `A3:R`. Conditions:
    every redirect in ONE commit; grep jrssb_draft and the Lean comments; zero undefined references; tag
    `pre-cut-misspec-branch`; a non-author Fable checks the twins and redirects at CP-B; ledger as a dead-duplicate
    cleanup, apart from Theorem 1's savings. **Agent D4X (Opus CT, own worktree) is executing it** on the
    integration branch; report `D4_REMOVAL_REPORT.md` in that commit. Send the manager the SHA.
  - **Integration branch `dept/theory-a1-short`** (from main 586524ea): ALL structural §A.1 tex cuts go there (T2's
    selection-branch deletion; the misspec removal; then D5 last). Fetch and `pull --rebase` before each push; never
    force-push; each commit compiles with zero undefined references. Merge it into `dept/theory-t1-short`.
  - **C2G's requests answered:** keep `lem:B-aux-subg`(iv) YES; generalise `lem:B-hell`(b) NO; smoother keeps
    `A2:smoother`(b)–(e) verbatim YES; keep `lem:B-aux-tail`(a), (b) YES. C2G's constraints on surviving statements:
    `short/c2g/w1/E_ledger.md` §3 on `dept/theory-c2g-short`.
  - Independence rule (owner): only a Fable who wrote none of the text counts as the gating check. F3 qualifies.
- **Staffing order (owner, via HQ and the manager, about 23:15 CST):** Claude workers (Opus, Sonnet, Haiku on Claude
  Third) may be spawned as needed, in waves, effort high at most. Neon = swarm CONTROLLER only (tracking, rule
  enforcement, completeness and consistency of each unit, drift flags): no maths, no review. **Independence = Fable:**
  every gating independent check (CP-B correctness, correspondence table, sign-off support) is done by a Fable that did
  not write the text under review; Astra stays as reviewer; a Neon's or a Claude worker's review never counts alone.
- **Which Fable checks which text (gating checks for CP-B):**
  | Text | Written by | Independent check by |
  |---|---|---|
  | `tex/T1_core.tex` (fixed-design lemma; K5–K11 ON THEIR MERITS and old against new: HQ's D0 condition) | W1 (Opus) | **F3** (third Fable, Claude Work; wrote no text) |
  | `tex/T1_contraction.tex`, `tex/T1_alt_E2.tex` | W2 (Opus) | **F3** |
  | `tex/T1_design.tex` | W3 (Opus) | **F3** |
  | `tex/T1_scale_hell.tex` | W4 (Opus) | **F3** |
  | `tex/T1_thm1.tex` (the proof of Theorem 1, notes, Cor 2(i)) | F2 (second Fable) | **F3**, and the lead reads it line by line as a second, non-gating reader |
  | Misspecification-branch removal: twins `A3:M0`, `A3:R` and every redirect | D4X (Opus) | **F3** |
  | `REDIRECTS.md`, `REMOVED_MERGED.md`, `SYMBOLS.md` | W5 (Sonnet) | F3 for the redirect targets; F2 for the dictionary (it wrote none of it) |
  | The correspondence table of `THM1_SHORT.md` (assembled by the lead from the writers' notes) | lead | **F3** |
  | The transliteration pass (if the notation is switched) | a worker | **F2** for the units it did not write; **F3** for `T1_thm1` |
  Astra reviews correctness and clarity of the whole delivery. The lead (a Fable who wrote no proof text) reads every
  unit, but its reading is not counted as the gating check.
- **Controller:** NC (Neon, thread ...65bdfc1e...) runs mechanical checks on each unit (build, labels, lettering,
  numbers, rule phrases, notes completeness, cross-unit consistency, JOINT_CELL §9) and writes `tex/CONTROL_REPORT.md`.
- **STATUS at 23:20 CST:**
  - **Units written (in `tex/`, each with notes):** `T1_core` 329 -> 301 lines (W1); `T1_contraction` + `T1_alt_E2`
    167 -> 138 (W2); `T1_design` 388 -> 327 (W3); `T1_scale_hell` 164 -> 137 (W4); `T1_thm1` 685 -> 278 (F2, first
    delivery; F2 is tightening it and fixing the centre of the bad set to the population size; it stays in A1's notation).
    The writers stopped above the plan's targets where further cuts would touch a statement, a constant or a letter.
  - **Misspecification branch REMOVED:** commit `a3d846e9` on `dept/theory-a1-short` (pushed; tag
    `pre-cut-misspec-branch` on 586524ea). 771 tex lines out, 26 in; paper 243 -> 231 pages; 0 undefined references.
    Report `D4_REMOVAL_REPORT.md` in that commit. SHA sent to the manager; T2 told to rebase. NOT yet merged into
    `dept/theory-t1-short` (merge after the checks, so source line numbers stay stable for the checker).
  - **NOTATION, FINAL (HQ's conditional approval, condition confirmed by the Cor 2G team via the manager): the working
    proofs' notation** (that of `A1_thm1.tex` / `A2_thm2.tex` / THM1.md). Names that must survive or be aliased: the
    events E_0, E_1, E_2(q), E+_des(q); g_0, c_D, M_E, M_C; (DG); p_ret. Send the manager the dictionary when fixed.
    Process: the four §A.1-notation units are gate-checked against their sources as written (F3), then transliterated
    into `tex_wp/` by TR1 (binding dictionary `SYMBOLS_FINAL.md`, then core + contraction) and TR2 (design +
    scale/Hellinger); the transliteration is checked by F2 (wrote none of those units). `T1_thm1` is already in the
    final notation and is copied to `tex_wp/` when final. CP-B ships both sets with their check status.
  - **Checks running:** F3 (Part A: the tex core on its merits; Part C: the removal's twins and redirects; Part B: the
    units, order core, contraction, design, scale/Hellinger, then thm1) -> `CHECK_F3.md`. NC (Neon controller; first
    launch failed to open a provider session, relaunched) -> `tex/CONTROL_REPORT.md`. W5 (redirects, removed/merged
    list, dictionary draft, moved unit) still running.
  - **Lean:** handoff note v0.9 sent to the Lean Dept (`LEAN_HANDOFF.md`), with requests: re-run `check.sh` final mode,
    Lean's exact constants, sizing of O1a, cleanup choices.
  - **Honest length outlook (to be measured at CP-B):** about 31 pp (printed proof, explicit closure) -> about 22–23 pp
    tonight, about 20–21 pp after the one-copy merge (D5); the CP-A estimate was 16.5 (15 with D5). The gap comes from
    the proof of Theorem 1 carrying all of the old exceptional-set lemma, statements kept at full generality for
    Cor 2G, constants kept without absorbing, the transfer lemma kept, and twins not yet merged.
- **Lean Dept (about 23:40 CST):** its SHORT lead (thread ...9fd36f1a-f364-4054-9823-f283e2de2965) is sizing O1a as a
  built hedge on `lean/thm1-short-o1` (text estimate, then built numbers; report to HQ, the Lean manager and T1).
  **`lean/thm1-short` is the Lean Dept's cleanup line: T1 does not push to it** (this corrects the top of this file,
  which called it T1's prototype branch). The three C_X witnesses go into `Lean/tasks/SHORT/LEDGER.md`. The Lean Dept
  expects T1's final handoff at about 05:00 CST.
- **RULE (manager, about 23:50 CST): EVERY edit to `Manuscript/jrssb_draft/` goes on `dept/theory-a1-short`**
  (structural cuts, T1's port of the shortened §A.2, T2's §A.3 port, C2G's section, D5). Working .md files and the
  units stay on team branches. Each commit self-contained, rebased before push, fast-forward only, zero undefined
  references. Order: cuts (T1's misspec removal DONE `a3d846e9`; then T2's selection cut, by about 02:00 CST), then the
  ports, then D5 last. That branch is the single source for the appendix at CP-B.
- **PORT agent (Opus CT, own worktree, thread ...75d0cc4e-347d-4f9a-9804-4264b764b6a7), phase 1 running:** builds the
  port of Theorem 1 with a script on a local branch `port/t1-thm1` from `a3d846e9` (new `A1_thm1.tex` = T1_thm1 opening
  + T1_core + T1_contraction + rest of T1_thm1; `A0f` and the older density proposition removed; T1_design replaces
  `A0e` l.1–89 and the old copies in A0d/A0i/A0c; T1_scale_hell replaces the two lemmas in A0c; Proposition S to
  `B_assumptions.tex`; Proposition C deleted), full-paper build with zero undefined references, report
  `PORT_REPORT.md`. It does NOT push. **Phase 2 (lead's follow-up message to its thread):** re-run its script on the
  final units (`tex_wp/` + `T1_thm1.tex` + FIXLIST applied), rebase on T2's cut, rebuild, push, send the SHA to the
  manager. Seam to state in CP-B: the twin tools and the §A.1 notation tables stay in the legacy notation until D5.
- **D5:** T1 makes the edit (T2's wish; accepted), as a separate commit after T2's cut and both CP-Bs, from T2's
  Part A, B.1–B.3, C.1 as they stand in T2's CP-B tex, plus the additions of `JOINT_CELL.md` §7 J3 and §10; T2 marks
  it pending in its CP-B.
- **STATUS at 00:00 CST (2026-12-09):**
  - All five units FINAL from their writers. `tex/` (as written): T1_core 301, T1_contraction 138 (+ T1_alt_E2),
    T1_design 327, T1_scale_hell 137, T1_thm1 222 lines. `tex_wp/` = the same in the working proofs' notation
    (TR1, TR2; binding dictionary `SYMBOLS_FINAL.md`; re-apply scripts `tex_wp/tr1_apply.py`, `tex_wp/tr2_apply.py tex
    tex_wp`). **Measured together: 19 pages, 0 errors** (`measure.py` with `tex_wp/_shim.tex` first, for the
    `definition` environment). 1,600 source lines -> 1,036.
  - Pointer fixes applied to `tex/` and re-applied to `tex_wp/` (see `tex/FIXLIST.md`): label `def:B-fd` on the
    definition of (E), (C), (ND) in T1_core; `eq:csel` for C_q in T1_design l.245; `A1:sec:const` in T1_moved_to_appB.
  - Controller report `tex/CONTROL_REPORT.md`: clean after the label fix.
  - **Gating checks:** F3 Part A (tex core on its merits) CORRECT; Part C (misspec removal) PASS; **Part B (the five
    units against sources) RUNNING** (restarted 23:56 CST: F3's turn had ended after Parts A and C) -> `CHECK_F3.md`.
    **F2 is checking the transliteration** -> `CHECK_F2_translit.md`. **Astra is reviewing the delivery** ->
    `audit/ASTRA_CPB_review.md`.
  - Other agents running: W5 (redirects, removed/merged list; `SYMBOLS.md` draft done), PORT phase 1 (local branch
    `port/t1-thm1`, not pushed), J3 (additions and crosswalk for the shared Tools file -> `tex_wp/J3_*`).
  - Dictionary sent to the manager for C2G. Lean Dept: reading confirmed; last green check = HQ's job 3143854; fresh run
    in progress; Lean constants recorded; O1a sized (about -1,170 Lean lines for Theorem 1); Step 3 kept in Lean (HQ).
  - **CP-B assembly, to do when the checks land:** apply F3's/F2's/Astra's fixes to `tex/`, re-run the two apply
    scripts, re-measure; PORT phase 2 (final units, rebase on T2's cut, push, SHA to the manager); `THM1_SHORT.md`
    (statement verbatim; correspondence table from the five notes files; removed/merged list; redirect list; ledger
    before/after measured; Astra's review and responses; Lean handoff note final; LATER list; O1 dossier with the
    Lean sizing and C2G's precedent; symbol dictionary); send CP-B to the manager.
- **Brief amendments (main d94acbde, `Theory_work/Dept/short/BRIEF_AMENDMENTS.md`; relayed about 00:20 CST):** the Lean
  NOTS cap is 4 jobs / 64 cores in total across all SMC Lean work (the Lean Dept's `nots_submit.sh` is authoritative);
  Owls is unavailable tonight (BNP hold); **when T2's selection cut lands on `dept/theory-a1-short`, the COMBINED tree
  (misspec removal + T2's cut) must build with 0 undefined references BEFORE D5 starts (HQ's condition; T1 or T2 runs
  it and records the SHA).** T1's port agent rebases on T2's cut and builds the whole paper, so its phase-2 build is
  that record if T2 has not already made one; D5 does not start before it.
- **HQ ACCEPTED THE NOTATION SEAM (about 00:35 CST).** The port goes in the working proofs' notation with a bridge
  paragraph. Conditions: (1) the non-author Fable check at CP-B also reads the bridge paragraph; (2) the symbol
  dictionary is COMPLETE for every legacy symbol Theorem 1's text touches; (3) **D5 is a REQUIRED follow-up**; CP-B,
  and the paper version the owner sees in the morning, state plainly that the seam is open until D5 lands. Bridge
  paragraph: TR1 writes `tex_wp/T1_bridge.tex` (+ notes with a mechanical completeness check); it is placed in the
  "Conventions and notation" subsubsection of the new §A.2 by the port; F2 (who wrote none of it) reads it with the
  transliteration check; F3 reads it in the port check if time allows.
- **Integration branch at about 00:45 CST:** C2G's final Cor 2G text is on `dept/theory-a1-short` (`beae3dc1`), on top of
  T1's `a3d846e9`. T2's selection cut comes next. **T1's port rebases onto the head after T2's cut** (so onto both).
  Cor 2G's constraints on T1's items are relaxed (it no longer cites `lem:B-aux-tail`(a), `lem:B-des`(P+), "Step 1",
  `lem:B-aux-core`, `prop:B-contract`, `prop:B-D-explicit`; of `lem:B-score` only (a), (b), (d), (h)), but nothing is
  dropped on that account: Cor 3 still uses `lem:B-des` at q_n(1) and the M = 1 remark, and other consumers are
  checked before anything pinned for Cor 2G is touched. The units keep everything as written.
- **After the writers report:** (1) lead reads each unit; (2) the non-author Fable (F3, thread ...8e22a959..., Claude
  Work) checks every unit against the frozen text and K5–K11 on their merits; (3) Astra reviews correctness and
  clarity; (4) compile all units with `tex/measure.py`, measure pages; (5) `THM1_SHORT.md`: statement verbatim,
  correspondence table, removed/merged list, redirect list, length ledger before/after, Astra's review and responses,
  Lean handoff note (three witnesses; O1 hedge; cleanup list from the audits), LATER list; (6) send CP-B to the manager.
- **Read in this order:** `../BRIEF.md` -> `TEAM_BRIEF.md` §8–§10 -> `CPA_PLAN.md` (v1.2) -> `JOINT_CELL.md` ->
  `tex/WRITER_RULES.md` -> `LATER.md` -> this file.
- **Threads:** manager `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`; T2 orchestrator
  `thread:delegated-task:command%3Amcp%3A81abb555-76c7-4e00-9838-8b58f28f7b5f%3Adelegate-task%3Ashort-t2-lead-1208`;
  Cor 2G orchestrator `thread:delegated-task:command%3Amcp%3A1a224531-6db0-4d93-aebf-fae7121a67d2%3Adelegate-task%3Ashort-c2g-lead-1208`;
  Lean Dept `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe`; HQ `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`
  (all in env `1fde6176-4453-43b0-82cc-70fda5110037`). Report to the manager only, at checkpoints and on blockers.
  Relays from the manager can be queued behind the lead's own turns: if something seems missing, read the manager's thread.
- **Children:** `delegate_task`, shared checkout, only the lead commits. Claude agents on Claude Third at effort high
  (third Fable on Claude Work); Astra `codex`/`gpt-6.2-astra` high.

## Fable fallback rule (owner, via the manager, 2026-12-08; overnight; FABLES ONLY)
1. A Fable on Claude Third that hits its limit moves to Claude Work (`claudeAgent`, claude-fable-5-2, high); if Claude
   Work also runs out, to Claude Personal (`claude-personal`, claude-fable-5-2, high).
2. How: wait until the thread is idle, then `t3_thread_configure`; resume it from its own notes and branch. If it cannot
   be switched, launch a replacement on the next account with a handoff from its files and cancel the dead one.
3. The lead switches its own Fables; the manager switches the lead.
4. A non-Fable Claude agent that hits a limit: tell the manager, who escalates to HQ.
5. Every switch is logged below (thread id, from → to, time) and sent to the manager in one line.

**Switch log:** none so far.

## Roles (owner direction via HQ and the manager, 2026-12-08)
- The lead Fable is Team T1's **orchestrator**. It does the maths itself (it is not just a dispatcher); it owns the
  plan and decides how to use the second Fable, the 3 Opus, the 2 Neon, Astra's review and any extra workers; it
  integrates the results and signs the team's CP-A and CP-B.
- The second Fable (F2) is a full worker under the lead's direction (rival route, hard section). A third Fable (F3,
  Claude Work, owner-authorised) works the same way.
- The Theory manager stays above both teams: it coordinates the shared §A.1 and the Lean build queue, and reports
  to HQ.
- The lead is the decision owner of the joint §A.1 cell (items both Thm 1 and Thm 2 use); the T2 lead co-signs.
- No agent above effort high. Agents are added in waves, sized by need (no burst).
- Scope is Thm 1 + Cor 2(i) only. Nothing on Thm 3, Cor 2(ii)/2G/3, Thm 4, Thm 5 is acted on; savings seen there go
  to `LATER.md` (location, estimated saving), which is included in CP-A and CP-B.
- Lean: builds only through the Lean Dept (NOTS: at most 2 jobs / 32 cores for both teams).
- **Owls (Lean Dept rules, owner limits, relayed by the manager 2026-12-08; binding; amends BRIEF §3 rule 6):**
  - Until the Lean Dept says `Lean/scripts/owls_build.sh` is ready (it will land on `lean/thm{1,2}-short`; the manager
    will say so), **no build on Owls at all.**
  - After that, Owls builds go only through the Lean Dept or that script: one serial build queue for all of SMC;
    10 cores (`taskset` + `nice 10`) and at most 40 GB RAM; no start below 30 GB MemAvailable; nothing new below
    25 GB; below 15 GB or if swap is in use, kill our lake processes at once and tell the manager; no Mathlib
    rebuilds (cache only). Owls has 92 GB RAM and 3 GB swap, and a memory crash takes it down.
  - No independent heavy builds on Owls by the team, and no simulations.
- **Build requests** go to the Lean Dept thread
  `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe` with the branch and commit, copying
  the manager.

## OWNER RULE (2026-12-08, via HQ; overrides everything earlier)
The assumptions do not change, and it must be the SAME mathematical proof, only shorter: same strategy, skeleton, key
ideas and main lemmas in the same roles. Shorten only by cutting tangents, removing duplicated steps and estimates,
inlining single-use lemmas, compressing bookkeeping, tighter writing. Withdrawn: rival routes, a different good event
or decomposition, a different union-bound order, replacement proofs. A citation only if the published result states
EXACTLY a step the proof already does (each listed at CP-A). Route changes: listed at CP-A as owner options only.
An old ↔ new correspondence table for every main step is kept (Astra and HQ check it at CP-B). Full text:
`TEAM_BRIEF.md` §9.

**Owner refinement (2026-12-08, via HQ; `TEAM_BRIEF.md` §10).** Priority 1: the same proof, as efficient as humanly
possible. Priority 2 (high bar): a new strategy under the same assumptions and statement, scouted only after the
same-proof floor is known at CP-A and only if that floor is still long; one Fable plus helpers, sketch level; a
dossier per route (sketch, length vs floor, error risk, Lean impact, verification plan, confidence); the owner
decides, nothing is carried out without his go. Inputs already in hand for that scouting: `audit/N1_routes.md` and
the owner-options sections of the other reports. No scouting has started.

**OVERNIGHT MODE (2026-12-08 night; manager, relayed from HQ; owner offline).** Goal: proofs as short as possible,
with working Lean code, same assumptions. Do not wait for the owner: send CP-A and CP-B to the manager the moment
each is ready; HQ signs at night (Astra 6.2 and Fable 5.2 consulting). When HQ signs CP-B it merges at once and the
Lean Dept starts; the Lean handoff note must be inside CP-B. A Priority-2 route change is approved tonight only on
a full dossier and only if both consultants agree it is clearly worth it; otherwise it waits for the morning.
Standing rules hold. Blockers: report at once, do not idle; work around or escalate.

## Phase
**Writing wave (after HQ's signature of CP-A). CP-B due 05:00 CST, 2026-12-09.** See the cold-resume block.

## Audit waves (reports in `audit/`)
| Agent | Model | Assignment | Report | Status |
|---|---|---|---|---|
| Z-A | Opus 5.5 (CT) | Assembly: §A.2, A0f, [PD]; Cor 2(i); commentary; Lean ThmD | `ZA_assembly.md` | done |
| Z-B | Opus 5.5 (CT) | Fixed-design core (Lemma B-aux-core) + auxiliary lemmas; Lean Dist/Posterior/Prior/Probability | `ZB_core.md` | done |
| Z-C | Opus 5.5 (CT) | Design event, transfer, Hellinger, scale; Lean Design/LinAlg/Hellinger/Scale | `ZC_design_transfer.md` | done |
| F2 | Fable 5.2 (CT) | From-scratch architecture for the whole chain; freedom map | `F2_routes.md` | done |
| N1 | Neon | Independent rival route | `N1_routes.md` | done |
| N2 | Neon | Cross-theorem duplicates (Thm 1 vs Thm 2 vs §A.1), paper and Lean | `N2_cross.md` | done |
| U | Sonnet 5.5 (CT) | Usage map (rule 2), page ledger, Lean import closure | `U_usage_ledger.md`, `U_usage.tsv` | done |
| F3 | Fable 5.2 (CW) | Item-level critical-path graph, ON/OFF pages, straight path, redirect list | `F3_critical_path.md` | done (wave 2) |
| CIT-A | Opus 5.5 (CT) | Exact citations: probability, design concentration, transfer | `CITA_probability_design.md` | done (wave 2) |
| CIT-B | Opus 5.5 (CT) | Exact citations: posterior tools, contraction theorems | `CITB_posterior_contraction.md` | done (wave 2) |
| NOT | Sonnet 5.5 (CT) | Notation vs main text; A0d↔A0i overlap; labels of A0g, A0h | `NOT_overlap.md` | done (wave 2) |

Astra reviews the CP-A plan once the lead has merged the reports.

## Facts established so far (lead's reading)
- §A.1 states and proves older Propositions (th-dist in A0f, th-select in A0g, th-mis and cor th-many in A0h) through
  in-house "cited" results (A0d statements, A0i proofs). §A.2 then re-runs the th-dist assembly with the size clause.
- A0i takes from the literature only Laurent–Massart, Sauer's lemma and a VC relative-deviation inequality: its
  propositions are not re-proofs of published ones. The citation agents check what exact citations can still replace.
- Thm 1's path through §A.1: A0a/A0b (part), A0c (score, scale, Hellinger, window), A0d (B-cutoff, B-conc, B-contract),
  A0e (B-des), A0f, A0i lines 1–815 (auxiliary lemmas, B-conc proof ≈200 lines, B-aux-core ≈240 lines, transfer, assembly),
  A0h Lemma B-red only (Cor 2(i)).

## Decisions
- 2026-12-08: CP-A audit split by proof block, with two independent route proposals and a cross-theorem duplicate hunt.
  Shared checkout; only the lead commits.
- 2026-12-08: HQ orders adopted (TEAM_BRIEF §8). Wave 2 added: critical-path graph (F3), citation audits, overlap audit.
- 2026-12-08: coordination note sent to the manager: T1 covers A0a–A0f, A0i to line ~815, labels of A0h; T2 is left
  A0g, A0i from ~815, B-lb, B-floor, B-unif.
- 2026-12-08: manager's §A.1 usage map (Opus worker, branch `dept/theory-short-a1map`, classes T1-ONLY / T2-ONLY /
  JOINT / LATER-ALSO / LATER-ONLY / UNUSED) is citation bookkeeping; the ON/OFF-path calls are the lead's. The
  critical-path graph (F3) does not wait for it; reconcile when it lands. LATER-ONLY items are not touched.
- 2026-12-08: joint §A.1 cell: proposal sent to the T2 orchestrator (thread `...short-t2-lead-1208`): T1 staffs the
  cell (audit now, rewrite after CP-A); T2 supplies what Thm 2 consumes from each JOINT item and its findings, and
  co-signs the joint section of CP-A and reviews each rewritten JOINT item before CP-B. Awaiting T2's reply.
- 2026-12-08: owner rule adopted. F2 retasked from rival architectures to the same-proof shortest form with a
  correspondence table (alternatives reduced to an owner-options list). N1's rival route (`audit/N1_routes.md`) is
  kept as input to the owner-options list only. Z-B, Z-C, CIT-A, CIT-B, F3, N2 told to tag every cut by kind and to
  move route changes to owner options.
- 2026-12-08: T2 accepted the §A.1 split. From T2's `TARGET_MAP.md` (dept/theory-t2-short cce77889): §A.3 cites no
  §A.1 label, so §A.1 is off Thm 2's path; T2 targets the older selection branch of §A.1 for removal and audits the
  misspecification branch (A0a part, A0h) for the LATER list only; `lem:B-red` stays T1's.
- 2026-12-08: **HOLD.** No rewrite of any tool that §A.3 Parts A–B and §A.1.6/7/8/12 both prove until T2's
  comparison and redirect table arrives (one-copy tools: T1 decides, T2 co-signs).
- 2026-12-08: told T2 that Thm 1 needs from `def:B-fd` only (E), (C), (ND) and the cutoff $m_n(t)$ (A0d 67–72), which
  the Thm 1 part will carry; `def:B-msharp`, `prop:B-cutoff`, (F_λ), (F_w), (BM), $J^{
m samp}_n$ are T2's to remove.
  `A1_thm1.tex` line 306 cites `def:B-msharp` for $m_n(t)$: a wrong pointer, to fix in the rewrite.
- 2026-12-08: **joint cell agreed with the T2 orchestrator.** Working assumption for both CP-As: one copy of each
  tool, located in §A.1, and §A.3 cites it. Conditions (lead's decision): the survivor carries every clause either
  theorem or a later result consumes, at the pinned constants, so neither skeleton changes; the surviving text is
  whichever copy is shorter and at least as clear; a pair that cannot serve both without changing an argument stays
  as two copies and goes under owner options. T2 supplies the pairwise comparison and Thm 2's clause list
  (`t2/audit/F3_partsAB_architecture.md`, `t2/audit/N1_cross.md` on dept/theory-t2-short); T1 owns the edit; a T2
  reviewer reads each rewritten joint tool before CP-B. Pairs named by T2: `A2:slab/closedform/invariance/smoother`
  ↔ `lem:B-score`, `-scale`, `-aux-det`, `-aux-ridge`, `-aux-mix`; `A2:weights` ↔ `lem:B-aux-prior`, `-aux-tail`
  (+ T2's cutoff items); `A2:summaries` ↔ `lem:B-post`; `A2:scalar/sampvar/isometry` ↔ `lem:B-aux-subg`,
  `prop:B-conc`(a),(c); `A2:snr/design` ↔ `lem:B-des`, `lem:B-floor`; `A2:chisq` ↔ `lem:B-aux-chi`.
- 2026-12-08: T2's additions accepted (selection branch): A0a l.89–161 (`sec:theory-selection`, `rem:th-floor`,
  `thm:th-select`, `cor:th-fixed`); A0d "Fixed-design selection" paragraph, `prop:B-fd`, `prop:B-fd-exp`; A0e
  "Classes of fixed designs" and `rem:B-csel`; the matching A0b rows and A0_preliminaries roadmap sentences. Also
  T2's: `def:B-msharp`, `prop:B-cutoff`, and (F_λ), (F_w), (BM), $J^{
m samp}_n$ inside `def:B-fd`. Joint: (E), (C),
  (ND), $m_n(t)$, `rem:th-thresholds`, and the tools in A0c, A0d, A0i before l.815. Redirects T2 lists (later
  results): A0h l.~547–582 → main-text `thm:select`; `A4_cor2g_part1.tex` l.726, 760 → `A2:design`. T2 audits to
  read when pushed: `t2/audit/N1_cross.md`, `t2/audit/O5_A1_misspec_branch.md`.
- 2026-12-08: T2's clause list and pinned-constants list for the joint tools recorded in `JOINT_CELL.md` (the working
  contract of the joint cell). T2's condition accepted: Thm 2's Parts C–D go through unchanged apart from references.
  Open point: A.4(c) versus `lem:B-score`(f). Hold on joint tools stands until T2's clause-by-clause comparison and
  co-signature.
- 2026-12-08: Astra's review of CP-A taken in full (plan §14). Baseline witness = the paper's tex (decision D0, for
  HQ). O1 corrected (support chain; restated proposition; variants O1a/O1b; Lean impact to be sized by the Lean Dept).
  Writing requirement recorded: two support symbols $r\le k\le s$ in the contraction bound and the proof.
- 2026-12-08: T2's comparison of the twin tools read (t2 `audit/F3_partsAB_architecture.md` Part II, ef228d9e).
  Joint-cell decisions J1–J9 in `JOINT_CELL.md` §7, sent to T2 for co-signature: one Tools section in §A.1; §A.3's
  text survives for the twins; one notation (the working proofs'; Q5 reversed); T2's two extra cuts not taken now.
  Proposed to T2 that T2 produces the shared copies and T1 reviews them. CP-A is v1.2 (targets ≈ 15 pp for
  Theorem 1, ≈ 12 pp for §A.1). The hold is lifted for planning; writing waits for HQ's signature.
- 2026-12-08: manager's instruction on T2's two open items: a yes needs a trace through every consumer. Trace of $c_1$
  done (`JOINT_CELL.md` §8): it reaches no signed constant or rate; still "not now" (paper witness, Lean mismatch),
  pending D0/Q1. Degenerate-direction cut: no. Cor 2G orchestrator copied on the planned joint-tool change and asked
  for the clauses Cor 2G consumes.
- 2026-12-08: manager: CP-A received and sent to HQ (D0–D4, Q1, Q5, O1 as framed). **HOLD on ruling R3:** do not
  narrow the statements of the fixed-design core (`lem:B-aux-core`) and of the contraction bound (`prop:B-contract`)
  to $\sigma_*^2=1$, $\kappa_0=\frac12$ until the manager relays the Cor 2G team's answer (Cor 2G re-runs that lemma
  and may prefer to cite it at another generality). Everything else in Wave A may start once HQ signs: the proof of
  Theorem 1 (K16–K17), notes, Cor 2(i), the transfer lemma, and the *proofs* of the core and of the contraction bound
  written so that the generality of the statement can be set last.

## Next
See "After the writers report" in the cold-resume block.
