# Shortening campaign: amendments to BRIEF.md and C2G_BRIEF.md

These supersede the team branches' copies of the briefs where they differ.

- **2026-12-09, HQ (owner opened NOTS on 12-08, BQTF agreed): Lean NOTS cap = 4 jobs / 64 cores in total** for all SMC Lean work (T1, T2 and Cor 2G together). This replaces "2 jobs / 32 cores" in BRIEF.md §3 rule 6.
  - Before each sbatch, the fb31 total must leave room for BQTF's next submission (a margin of at least 100 tasks when the size is unknown).
  - Drop back to 2/32 at once if a BQTF submission is ever blocked.
  - The Lean Dept's `Lean/scripts/nots_submit.sh` is authoritative.
- **2026-12-09, HQ: Owls is unavailable for SMC tonight** (BNP hold).
- **2026-12-09, HQ:** when T2's selection-branch cut lands on `dept/theory-a1-short`, run a build of the combined tree showing 0 undefined references BEFORE the D5 tools merge starts.
