# Proof-shortening campaign: Corollary 2G (owner order, 2026-12-08)

This is the charter for Team C2G. It consolidates HQ's orders for the shortening campaign as of its launch. Where it and `BRIEF.md` (the T1/T2 brief) differ, this file wins for C2G. Where it is silent, the orchestrator decides.

## 0. OWNER RULE: overrides anything else that conflicts with it
**The assumptions do NOT change, and it must be the SAME mathematical proof, only shorter where possible.**
1. **Untouched:** assumptions, statements, constants and rates. No strengthening, not even temporarily "to make a step easier".
2. **Same route:** same strategy, same skeleton, same key ideas, same main lemmas in the same logical roles. Shortening comes only from:
   - cutting tangents (OFF-PATH material);
   - removing duplicated steps and duplicated estimates;
   - inlining single-use lemmas;
   - compressing bookkeeping;
   - tighter writing.
3. **Not allowed:** rival routes, a different good event or decomposition, a different union-bound order, or replacing in-house proofs with new ones.
   - **Citations:** you may cite a published result only where it states EXACTLY a step the proof already does, and the skeleton stays unchanged. List each such citation at CP-A.
4. **Route changes:** anything that would change the route may be listed at CP-A as an OPTION for the owner, with its saving and risk. Do not do it.
5. **Correspondence table:** keep a step-by-step table, old ↔ new, for every main step, and update it as you work. Astra and HQ check it at CP-B.

## 1. Target
- **Corollary 2G:** JRSS-B appendix §A.5, pp 147–176, about 30 pp, the longest proof in the paper. Sources: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` and `A4_cor2g_part2.tex`.
- **Signed working proof:** `Theory_work/Dept/b1/COR2G.md` (about 1,830 lines).
- **Frozen original:** tag `proof-cor2g-original` (main 5d8e95e9). The tag never moves.
- **Branch:** `dept/theory-c2g-short`. Never edit frozen files in place: write new files under `Theory_work/Dept/short/c2g/`.
- **Goal:** AS SHORT AS POSSIBLE, with clean as a hard constraint. Rigour and clarity must be at least at the current level: every step justified, consistent notation, no "it can be shown". A cut that makes the proof harder to follow is not a gain.

## 2. Specific to Cor 2G
1. **The statement is frozen:** Parts I and II, the three families of laws, and the constants as signed. Per ledger Note 7, Cor 2G does NOT claim the size clause or the (ii)(b) expectation bound/rate. Do not add either.
2. **Shared material is not yours.** Cor 2G consumes results of Thm 1 and Thm 2 and tools from §A.1. You do NOT own §A.1 items, nor §A.2/§A.3 items.
   - Use the manager's §A.1 usage map (branch `dept/theory-short-a1map`; the manager sends you the commit).
   - Any change you need in a shared item goes through the manager to the T1 decision owner.
   - Teams T1 and T2 are removing or redirecting some §A.1 items Cor 2G cites, e.g. `lem:B-floor`, which is to be redirected to `A2:design`. Build on the redirect lists they publish, and tell the manager at once if a redirect would break a Cor 2G step.
3. **TODO markers:** the draft has 9 open `\todo` markers in A4_cor2g_part1/2 (an earlier count found about 28 in Cor 2G). The rewrite must close every one, each with a line in the correspondence table.
4. **Weak spots on record from the 12-06 signature:** the Part I good events, the thresholds and (D1)–(D11) had no formal line check, and the κ=1 constant is 193.9. The shortened proof must make these steps fully explicit and checkable, and must reproduce 193.9 with a short, auditable computation.

## 3. Method (in this order)
1. **Critical path first.** Build the minimal dependency graph from the assumptions to the signed Cor 2G. Mark every block ON-PATH or OFF-PATH; OFF-PATH tangents are cut.
   - OFF-PATH covers remarks, complements, discussion, side results, generality beyond the signed statement, alternative proofs, sharper-than-needed constants, examples, sanity checks, motivation inside proofs, and re-statements.
   - An item a later result needs stays, compressed, in a redirect list.
2. **Audit for redundancy, logic chains and dead weight.** Look for:
   - the same bound proved twice, also against Thm 1, Thm 2 and §A.1;
   - single-use lemmas;
   - A⇒B⇒C⇒D chains where A⇒D directly;
   - ε/constant bookkeeping that one uniform constant absorbs;
   - unused generality.

   Each item gives a location and an estimated saving. Under the owner rule in §0, the audit finds savings INSIDE the same route only.
3. **Rebuild straight along the path,** keeping the correspondence table.

## 4. Staff and autonomy (owner's spec, same as T1/T2)
- **You are the ORCHESTRATOR Fable** (Fable 5.2, Claude Third). You do maths as well as orchestrating, own the plan, integrate the results, and sign CP-A and CP-B.
- **Your team:**
  - a second Fable on CT, a full worker under your direction;
  - optionally ONE more Fable on **Claude Work** (`claudeAgent` / `claude-fable-5-2`, effort high), only if you judge it needed;
  - 3 Opus on CT and 2 Neon;
  - Astra as reviewer of correctness AND clarity. It advises; you decide, and you record why when you don't follow it;
  - as many further workers as needed (Sonnet/Haiku/Opus on CT).
- **Ramp up in WAVES,** never a single burst of dozens at once. The account was flagged once.
- **Models:**
  - Claude Third: `claudeAgent_claude_third` (`claude-fable-5-2`, `claude-opus-5-5`, `claude-sonnet-5-5`, `claude-haiku-5-5`), effort high.
  - Neon: `antigravity` / `gemini-4-neon`, thought_level high.
  - Astra: `codex` / `gpt-6.2-astra`, reasoningEffort high.
- **NO agent above HIGH reasoning or effort, on any provider.** Never xhigh, max or ultrathink. Pass this rule, and the owner rule in §0, to every agent you launch.
- **Children:** use `delegate_task`, with `isolation:'worktree'` when a child needs its own checkout, then switch it to the team branch.

## 5. Compute and Lean
- **Compute:** none expected. No NOTS (the BQTF hold stands) and nothing heavy on Owls.
- **Lean:** there is no Lean for Cor 2G yet. CP-B includes a **Lean handoff note**: the shortened proof skeleton, the lemmas used from Thm 1/Thm 2/§A.1, and the Lean-relevant structure. The Lean Dept formalises the shortened Cor 2G after HQ signs CP-B. The Lean proof follows the same mathematical proof.

## 6. Checkpoints
- **CP-A (plan)** goes to the manager, then HQ, and **HQ signs it before the bulk of the writing**. It contains:
  - the critical-path graph;
  - pages ON-PATH vs OFF-PATH now, and what is cut as tangent;
  - the current length by step, and the target length by section;
  - the audit table with savings;
  - every exact citation proposed (under §0.3);
  - the plan to close the TODO markers and make the weak spots of §2.4 explicit;
  - any OPTIONS that would change the route or a statement (for the owner, not to be done);
  - a LATER list of savings spotted in other results.
- **CP-B (delivery)** goes to the manager, then to HQ for sign-off with Fable and Astra, then the merge. It contains:
  - the shortened proof;
  - a length ledger, before and after (pages and lines);
  - the old ↔ new correspondence table;
  - the removed/merged/inlined lemma list, with where each is used;
  - Astra's review and your responses;
  - the Lean handoff note.
- **Reporting:** only at checkpoints and on blockers. Send it to the manager thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (env `1fde6176-4453-43b0-82cc-70fda5110037`) by `t3_thread_send`, mode queue.
- **STATE.md:** keep `Theory_work/Dept/short/c2g/STATE.md` current. Commit and push often.
- **Contacts:**
  - T1 orchestrator: `thread:delegated-task:command%3Amcp%3A81abb555-76c7-4e00-9838-8b58f28f7b5f%3Adelegate-task%3Ashort-t1-lead-1208`.
  - T2 orchestrator: `thread:delegated-task:command%3Amcp%3A81abb555-76c7-4e00-9838-8b58f28f7b5f%3Adelegate-task%3Ashort-t2-lead-1208`.
  - Coordinate on shared items THROUGH the manager, and copy the manager on any direct note.
