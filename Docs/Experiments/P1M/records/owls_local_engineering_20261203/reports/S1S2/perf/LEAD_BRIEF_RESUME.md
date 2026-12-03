# SMC-PERF: lead brief to the designers after the board stop (2026-11-27 23:40Z)

You are a FRESH instance of your designer role. The previous designer threads were cancelled by a board full stop at 18:10Z, which is now lifted. Your predecessor's files are complete and on disk; continue from them.

## State
- **X2 decision rule: LOCKED.**
  - `experiments/X2/X2_RULE_v5.md`: sha256 5234161e…f46eaef1.
  - `experiments/X2/X2_RULE_v5_LOCK.md`: the lead's interpretations of B's blind review, with no gate changes.
  - Both are read-only. Draft 5 §3 X2 must state this rule as frozen and cite both hashes. Do not change it.
  - You may now read the X1 scoreboards in `experiments/X1/scoreboards_BLINDED/` and the folder `experiments/X1/scoreboards/` when it appears. The blinding ended at the lock.
- **X3/X4: LOCKED.** `experiments/X4/X4_SPEC_v5.md`, sha256 a0702ed6…88e04. It goes into draft 5 §3 X3/X4, condensed, with the hash. Any deviation is reported as one. X3/X4 are launching now; HQ has ruled that they are not gated on the v5 wording.
- **S1 slice:** as specified in X2_RULE_v5 §1 (240 fits, about 18 billed). HQ pre-approved it, and it is launching now.
- **X1 status:**
  - a: complete.
  - b: complete (scoreboard pending).
  - c: about 59/240, running.
  - d: about 8/40, running.
  - ASI_fresh: about 24/80, running.
- **Fix E (item D):** done by B (`designer_B/evidence_fix/README.md`, "Draft 5 lower limit and guard"; X5a/X5b re-run). Draft 5 §2/§4/§9 must match it.
- **Draft 5 is partly written.** `JOINT_PLAN.md` already has the S1-ASI wording and the "Material changes beyond option 1" block in §1–§2. `JOINT_PLAN_draft4.md` is the read-only draft-4 copy. `committee/v4/RESPONSE.md` has the dispositions table.

## Tasks
### 1. Q2: the slab / g question (HQ). Each designer works INDEPENDENTLY first.
Do not read the other designer's Q2 file until yours is written.
- Write `designer_A/Q2_SLAB.md` (A) or `designer_B/Q2_SLAB.md` (B), at most 1 page.
- Cover each candidate:
  - Fernández–Ley–Steel g = max(n, p²) (MODERATE in the theory map);
  - hyper-g (a = 3 or 4, Liang et al. 2008);
  - hyper-g/n;
  - Zellner–Siow;
  - g = c·n with c taken from the published literature, not from S1/S2.
- For each candidate give:
  - its principled, suite-independent case;
  - the evidence already in hand (`designer_A/out/21_*`, the A-06 screens, B's screen; reps 101–140 where they exist);
  - the expected sign on strong S1 and on feasible S2;
  - its theory class.
- Conclude with EITHER:
  - **ONE** principled, pre-declared fresh-seed arm on BOTH suites, with an exact spec block, a decision rule and the billed CPU-h; OR
  - one paragraph explaining why not.
- Plain hyper-g and FLS may not have been re-scored yet. If a re-scoring screen on existing archived fits settles a candidate, you may run it on Owls (`nice -n 19`, ≤ 8 cores, ≤ 2 CPU-h).
- Any arm that is proposed has its rule frozen and hashed, like X2, before any outcome exists.
- A then reconciles both files into ONE paragraph in draft 5 §8 (or §2 if an arm survives). B signs it.

### 2. Draft 5. A writes it; B owns item D, reviews and signs.
- Apply every item in `committee/v4/REQUIRED_v5.md` (§A–G and the non-blocking items), using the locked X2 rule and X4 spec, plus Q2.
- Keep draft 5 the length of draft 4 or shorter. Move detail to appendices or your own folders.
- Update `committee/v4/RESPONSE.md`: one row per numbered reviewer item, accepted / partly / rejected, with a one-line reason and evidence.
- B's sign-off goes in the last section of `JOINT_PLAN.md`, as before.
- When it is done, write the line "DRAFT 5 READY <sha256 of JOINT_PLAN.md>" at the top of `committee/v4/RESPONSE.md` and tell the lead.
- Target: Q2 within about 1.5 h; draft 5 signed within about 3 h.

## Rules (unchanged, binding)
- Read the "Owner direction" in `PROJECT_BRIEF.md`. No tailoring to S1/S2: a change must have a suite-independent reason, no constants tuned on S1/S2, be pre-declared, and hold on BOTH suites on fresh seeds.
- **Where you may write:** your own folder only. In addition, A may edit `JOINT_PLAN.md`, and both may edit `committee/v4/RESPONSE.md`. Everything else is read-only.
- No git commits, no NOTS, no Slurm. Owls analyses run under `nice -n 19`, with ≤ 8 cores and ≤ 2 CPU-h each.
- **Codex (B):** never delete any file. Write only in `designer_B/`, `committee/v4/RESPONSE.md` and `JOINT_PLAN.md`'s sign-off section. Put scratch in `/home/fb31/BVS-wt/P1M/.rc_tmp/`.
- Report to the LEAD thread only, not the manager:
  `thread:delegated-task:command%3Amcp%3Aefc5882b-58bc-4d89-a44f-32c79203886e%3Adelegate-task%3Acaf10b01-a398-4390-9b28-a8ceac368d6e`
  Use t3_thread_send with mode queue: one line when Q2 is written and one line when draft 5 is ready. Your final answer also reaches the lead.
