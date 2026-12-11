# SMC-BVS handoff: Desktop 955 → Owls (12-11-2026 to late January 2027)

**Owner:** Felipe. He is out of the office from 12-11 for about a month, and Desktop 955 (DESKTOP-955G53S) is off.
**Written by:** SMC BVS HQ, 12-11. It mirrors the BQTF handoff (`hq/HANDOFF_OWLS_2026-12.md` in the BQTF repo).
**Read this first** if you are a new SMC thread on Owls.

## 1. Hosts
- **Primary host:** Owls (`owls.stat.rice.edu`, T3 environment `b18966a3-98dd-4510-a488-d5dfb1650daa`).
  - T3 project **"SMC - BVS (Owls)"**, workspace `~/SMC-owls`: a fresh clone of `origin/main`, made 12-11.
- **Fallback:** Felipe's laptop (T3 environment `Felipe_Bedoya`), only if Owls fails. This fallback is nominal: on 12-11 the laptop was unreachable and its link expires 12-16. It is the only exception to the POLICIES.md laptop ban (§4).
- **Return:** in late January everything moves back to Desktop-hosted threads. Sync the Desktop clone from GitHub first.
- **The old Owls clone:** `~/Bayesian-Variable-Selection` (old T3 project "SMC - BVS"), its `_wt/` worktrees and its T3 worktrees under `~/.t3/worktrees/Bayesian-Variable-Selection/` were fused into `~/SMC-owls/_local/` and deleted on 12-11 (Engineering; log in `~/SMC-owls/_local/engineering/fusion/PHASE_B_LOG.md`).
  - Correction: it did have unpushed work (branch `recorder2/plb-dry-A`). That commit, the uncommitted `W3-DIST/LOG.md` edit and the Lean `t2short` work are on origin as `archive/owls-old/recorder2/plb-dry-A`, `archive/owls-old/main-wip` and `archive/owls-old/lean-thm2-short-wip`.
  - Its untracked items are in `~/SMC-owls/_local/archive/owls-old/` and `~/SMC-owls/_local/engineering/riboflavin/`; the old department folders are now `~/SMC-owls/_local/<dept>/`.
- **Tools checked 12-11 (login shell):**
  - `pdflatex` (`/usr/bin`) and `latexmk` (`~/.local/bin`); the paper builds with `latexmk -pdf main` in `Manuscript/jrssb_draft` (its `latexmkrc` puts `<repo root>/_local/texmf` on `TEXINPUTS`, from the main checkout or any worktree); for the manual chain `pdflatex main && bibtex main && pdflatex main && pdflatex main`, first `export TEXINPUTS=.:$HOME/SMC-owls/_local/texmf//:`;
  - `lake` and `lean` via `~/.elan/bin`;
  - NOTS directly as `ssh nots` (it answers as `loginx2`);
  - GitHub via `gh` (FbStatsQuant); git identity is configured.
- **Providers on Owls:**
  - `claudeAgent_personal` ("CP"), `claudeAgent_claude_third` ("CT"), `claudeAgent` (CW; unused);
  - `codex` (Astra and Sol; Codex usage is out until **12-16 16:38 CT**);
  - `antigravity` (Neon).
- **HQ memory:** copied to `~/.claude-personal/projects/-home-fb31-SMC-owls/memory/` (48 files).
- **Private files** (never commit; the repo is PUBLIC):
  - `~/SMC-owls/_local/private/JRSSB_style_refs/`: Felipe's two papers, the Song–Liang PDFs and the rewrite review notes.
  - `~/SMC-owls/_local/private/pc955_local/`: the Desktop repo's `_local/` (jrssb_draft_1207 reviews and DECISIONS, theory_section_1206 FLAGS, manuscript_1206, hq_adv) and `SMC_advisor_brief/` (advisor brief PDFs v1–v13). 557 files, count-verified 12-11. Writing's `_local/writing` build copies were not copied; their originals are already on Owls.
  - NOTS scratch purge (~12-13/14) will delete the 367 GB p1m_s1 inputs. Ruling: let it happen. The inputs are exactly regenerable from `exp/P1M`; the recipe, seeds and checksums are in ENGINEERING.md §(b2). Fit outputs are lost, and their summaries are in git. The ~360 GB of engineering records on the Desktop D: drive are offline while the PC is off, not lost.
  - `writing/main` (72 commits ahead of main: advisor brief v13 and the paper_smcbvs sources) is pushed. Ruling: keep it as is; HQ decides merge or retire when Felipe is back.
  - `~/Open_Project/`: the R&D project, copied from the PC on 12-11: 110 MB, 108 files, not git. The full R&D handoff is `~/Open_Project/RND_HANDOFF.md`.
  - `~/SMC-owls/_local/private/pc955_uncommitted/`: the uncommitted edits from 19 desktop worktrees (diffs, untracked tars and HEADs), captured 12-11.
  - `~/SMC-owls/_local/private/ct_memory_pc955/`: the departments' CT memory notes from the PC (57 files). Department threads read the notes their file names.
  - `~/SMC-owls/_local/private/git_bundles/hq-owner-log.bundle`: the local-only `hq/owner-log` branch (verbatim owner messages). It was pushed to the public repo by mistake on 12-11 and deleted from it the same day. Never push it.
- **T3 project id:** `mcp:bd5238ad-56ca-4edf-9b1b-afff50f3b5ad`.
- **Link expiry, for Felipe:** the Owls T3 link expires **2027-01-10**, before the late-January return, and the laptop link expires **2026-12-16**. Renew both. HQ reminds Felipe in the weekly brief until both are renewed.

## 2. Threads on Owls (all new; the PC threads stay as a read-only archive)
| Thread | Role | Model | State file |
|---|---|---|---|
| SMC BVS HQ (Owls) | CEO: routes every task to a department, gates, integrates to main, logs in `Theory_work/Wave3/HQ_DECISIONS.md`. Does no department work itself. | CP Opus 5.5, high | this file |
| SMC - Theory Department (Owls) | Proofs, theory checks, paper↔Lean route rulings with HQ | CT Opus 5.5, high | `Docs/HQ/OWLS_HANDOFF/THEORY.md` |
| SMC - Lean Department (Owls) | Lean 4 formalisation (Phase 2 queue) | CT Opus 5.5, high | `Docs/HQ/OWLS_HANDOFF/LEAN.md` |
| SMC - Writing Department (Owls) | All writing on `Manuscript/` and `Docs/Writing/` | CT Opus 5.5, high | `Docs/HQ/OWLS_HANDOFF/WRITING.md` |
| SMC - Engineering Department (Owls) | Engine, NOTS, simulations (on hold) | CT Opus 5.5, high | `Docs/HQ/OWLS_HANDOFF/ENGINEERING.md` |
| R&D | Created only on demand | — | `Docs/HQ/OWLS_HANDOFF/RND.md` |

**Every task goes to a department** (owner rule 12-10). HQ does not run writers, provers or reviewers itself.

**Each department works in its own T3 worktree** on a branch `dept/<name>-owls`, created with the thread. Nobody switches branches in `~/SMC-owls`: it is HQ's checkout and stays on `main`. Engineering's `exp/P1M` and Lean's candidate branches are checked out in the department's own worktree.

**This pack wins** where a department file disagrees with it. Known cases:
- Writing's "CT Fable": Fables run on CP.
- Engineering's open owner decisions (THM5 re-runs, the 20-seed 1M phase): held by §4 as NOTS campaigns.
- Engineering's startup step `git switch exp/P1M` in `~/SMC-owls`: use your own worktree instead.

## 3. Rules in force (repo: `POLICIES.md`, `Theory_work/Wave3/HQ_DECISIONS.md`, `Docs/HQ/DECISIONS.md`)
- **Delegation (owner 12-09):** HQ plus its consultants decide all theory and Lean calls.
  - The consultants are a Fable 5.2 on CP and an Astra 6.2 on Codex, high; until Astra is back on 12-16, Opus 5.5 CP takes Astra's seat.
  - The owner gets FYIs only. Never ask him to confirm a theory or Lean call.
- **Accounts (owner 12-09):**
  - every Fable on CP (`claude-fable-5-2`), with Opus 5.5 CP as the fallback;
  - every other Claude agent on CT;
  - effort **high at most**, never xhigh, max or ultrathink.
  - **Neon rule:** a Neon seat counts only if `executedModel` (from `t3_thread_read` recentRuns) is a Neon model; otherwise redo the seat on Opus CP.
- **Independence:** gating checks are done by a fresh non-author Fable, or by two independent Opus CP reviewers where HQ has ruled so (for example, the JRSSB rewrite).
- **Lean gates:**
  - check.sh FINAL: 0 sorry, admit, native_decide or axiom; axioms exactly [propext, Classical.choice, Quot.sound]; a statement guard;
  - then a CP1 freeze, a cold FINAL, a fresh non-author verifier and a merged-tree check on the current main, before the tag and the merge.
  - Consumer scans must cover CHANGED statements of shared declarations, not only deleted names.
- **Paper↔Lean route rule (HQ 12-09):** a route may differ only if all four hold:
  1. it is inside a self-contained tool lemma;
  2. the paper and Lean statements and constants are identical;
  3. the lemma plays the same role;
  4. the paper saving is material.

  Otherwise the paper follows the Lean.
- **Compute:**
  - NOTS: BQTF has priority (P11). SMC Lean is capped at **4 jobs / 64 cores**. fb31's queued + running ≤ 600 tasks in total, including BQTF's. BQTF sends E28 notices.
  - **Owls is fragile:** Lean builds at most 10 cores and 40 GB, and slow down near the RAM limit. **No simulations on Owls.**
  - **No swarming:** serial work, a few agents at a time.
  - Never write under `~/.ssh` (accept-new is banned). Never touch the BNP Lean repo or `hold_lean.sh`. Never touch BQTF paths.
  - SMC simulations stay **on hold** unless Felipe says otherwise.
- **Self-contained root (owner, 12-11, permanent):** on Owls, `~/SMC-owls` is the ONLY SMC-BVS folder. No SMC-BVS file may live or be written outside it (home, `~/texmf`, `~/.config`, `/tmp`, envs). Non-git material goes in the gitignored `_local/`. Locations a system tool forces (systemd, crontab, T3 worktrees) hold only stubs that point into the root. Owls hosts other projects; never touch their files.
- **Repo is PUBLIC:**
  - no secrets and no personal details (e-mail, etc.);
  - private PDFs stay in `~/SMC-owls/_local/private`;
  - commit attribution line: `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.
- **Git:**
  - departments commit in their own worktree with explicit paths, and **push their own branch at every checkpoint**. Owls keeps T3 thread state on tmpfs, snapshotted every 2 h, so a crash can lose up to 2 h of chat but never pushed work;
  - only HQ merges to main and pushes main;
  - finished work goes to main promptly;
  - never force-push, and never delete a branch, local or remote.

## 4. While Felipe is away (mirrors BQTF P17; HQ 12-11)
- **HQ goes ahead on:**
  - the department queues in §5, at normal pace and serially;
  - theory and Lean rulings under the 12-09 delegation;
  - NOTS scheduling with BQTF;
  - merges to main.
- **Held until Felipe returns:**
  - any submission or publication (arXiv, journal, public text outside the repo);
  - theorem statement changes;
  - restarting SMC simulations or any new NOTS campaign;
  - account or provider changes.
- **Precedence:** "held" beats "HQ goes ahead". In particular, a theorem statement change is held even though the 12-09 delegation gives HQ all theory calls. Proofs, routes and wording changes that leave statements unchanged are HQ's calls.
- **Overrides of POLICIES.md for this period** (POLICIES.md says it wins on conflict; this clause takes precedence until Felipe is back):
  - **Fables:** HQ approves every Fable under the 12-09 delegation. POLICIES rule 8 and §5 (owner approval for each Fable) are suspended. Fables keep a scope and a kill budget.
  - **NOTS:** fb31's queued plus running stays ≤ 600 tasks in total, shared with BQTF, and SMC Lean stays ≤ 4 jobs / 64 cores. This replaces rule 12's 468.
  - **Owls:** SMC Lean builds use ≤ 10 cores and ≤ 40 GB, under `nice`, and there are no simulations. This replaces the 40-core company cap.
  - **Laptop:** agents may run there only as the Owls-failure fallback in §1.
- **Weekly brief:** every Monday at 08:00 CT, a T3 scheduled task bound to the HQ (Owls) thread. It covers what finished, what waits on Felipe (including link renewals) and what went wrong. It is the only routine message; otherwise post only milestones or real problems.
- **Daily heartbeat:** at 09:00 CT HQ (Owls) checks that no department thread is stuck (failed, waiting on an approval, or silent while it has queued work) and fixes or reports what it finds. It sends nothing to Felipe.

## 5. Open work at handoff (details in the department files)
1. **The JRSSB style rewrite is DONE:** tag `writing-jrssb-final`, 176 pp, merged (`945ab451`).
2. **Lean Phase 2 (optional queue):**
   - the 11 remaining maxHeartbeats files;
   - the Thm 5 "proved differently" routes;
   - the doc-pass list in `Lean/tasks/TRIM/STATUS.md`.
3. **Joint paper + Lean optional items:** Thm 3 B2, Cor 2G SC(c), Pod 6 B2 polarisation, ST-1 (parked), RC-6/P2-G/T1-O2.
4. **Writing:** the "Formal verification" paragraph, and the open items in `Manuscript/jrssb_draft/README.md`.
5. **Engineering:** the queue is empty and simulations are on hold; see ENGINEERING.md. The "Phase A" BQTF mentioned does not exist on the SMC side.
6. **The 7 am theory-schedule reminder:** retired; Felipe says that schedule is superseded.

## 6. Contacts
- **BQTF HQ (Owls):** thread `mcp:launch:4b6c3cd2cab16cb58e98e1995665c7b025d8591f36855f1a8977a9aaa5a81a53` on env `b18966a3-…`. Its old PC thread was `mcp:launch:dbc7af…`.
  - **E28/E28a** is BQTF's NOTS protocol: before a large BQTF workload it asks SMC HQ for a go, and afterwards it says when NOTS is released.
  - **Standing go (HQ 12-11):** SMC has no NOTS work in flight or planned while Felipe is away, so BQTF may run any workload within the fb31 total of ≤ 600 tasks without waiting for SMC. If SMC ever plans NOTS work, SMC HQ tells BQTF first and this go lapses.
  - If neither HQ can reach the other, check `squeue -u fb31` before any large submission and stay at or under 600 tasks in total.
- **NOTS ownership:** fb31 is shared with BQTF. Never touch BQTF's paths.

## 6b. Automation and storage (audited 12-11)
- **Owls crontab:**
  - **keep** `@reboot … owls-guard` (`~/.config/bvs-hq/owls/owls_guard.sh`, systemd user unit, active). It is the Owls load watchdog, our main protection against an Owls collapse.
  - `bnp_usage` nightly belongs to BNP; do not touch it.
- **Old T3 scheduled tasks** in the old "SMC - BVS" project on Owls: the enabled ones are all past one-shot runs, so they are inert. Leave them.
- **Stopped with the PC:**
  - the Windows task "SMC Engineering offload pull" (hourly, `D:\SMC_Engineering_Department\scripts\pull_desktop.ps1`);
  - "BNP Owls nightly backup" (BNP's; not ours).

  Without the offload, NOTS `/projects/ml75` (shared, **91.4/100 GB**) and Owls disk can fill up. Engineering watches both and must not start any output-heavy job while Felipe is away.
- **HQ memory directory** (`~/.claude-personal/projects/-home-fb31-SMC-owls/memory/`) is **HQ-only**: departments run on CT and never write to it. Rules that hold procedure live in this pack, so a laptop fallback works without the memory.

## 6c. Return checklist (late January)
1. Every department commits and HQ pushes; no work is left only on Owls.
2. On the Desktop: `git pull` main; copy back `~/SMC-owls/_local/private` and `~/Open_Project` if they changed.
3. Launch fresh Desktop threads that read this file; leave a "moved back" note in each Owls thread; disable the Owls scheduled tasks.

## 7. Startup checklist
**HQ (Owls), once:**
1. `cd ~/SMC-owls && git pull` (stays on `main`), then read this file and `Theory_work/Wave3/HQ_DECISIONS.md` (the 12-11 entry).
2. Confirm the weekly brief and daily heartbeat scheduled tasks are bound to this thread.
3. Record the thread ids of HQ and the departments below (§8).
4. Send BQTF HQ (Owls) your thread id, if the PC HQ has not done so already.

**Each department thread** (created one at a time by HQ, in its own worktree, in a mode that never prompts for approval):
1. Read this file, then your department's file in `Docs/HQ/OWLS_HANDOFF/`.
2. `git fetch` in your worktree. Never switch branches in `~/SMC-owls`.
3. Engineering only: `ssh nots 'squeue -u fb31 | head'`, a read-only check.
4. Report to HQ (Owls): "ready", plus anything missing.

## 8. Thread ids (filled in by HQ at creation)
| Thread | Id |
|---|---|
| SMC BVS HQ (Owls) | `mcp:launch:533279545e912071070b6179d1ef6639fa25271b9c28fc104a925c5db5e6c01a` |
| Theory (Owls) | `mcp:launch:55f864ac9238719b8e13d55ad8fb6cfc48d9350c7f7630283492724fe6da7605` |
| Lean (Owls) | `mcp:launch:749e373bc74b546d3098a5ff9d35b59b6be0cc455eb0db50c9206b5f021600a1` |
| Writing (Owls) | `mcp:launch:b21ef5a48c159e8b1318ee68b74b90b107d31aa4503709fa65ed332cd95c141d` |
| Engineering (Owls) | `mcp:launch:c4091830c6585c0bd7873cef45c0cc9aaf864650b7cb06e2121600c899d8ed1b` |

**Scheduled tasks** (bound to HQ (Owls), Owls local time = CT):
| Task | Id | When |
|---|---|---|
| Weekly brief | `scheduled-task:1775277b-fdc2-4b45-aa30-2e3bb1f45c04` | Mon 08:00 |
| Daily heartbeat | `scheduled-task:c4f6ce2c-3052-4249-adcc-d961f5b1d627` | daily 09:00 |
