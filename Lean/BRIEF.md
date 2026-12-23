# SMC - Lean Department — brief (HQ, 2026-11-30)

This replaces the 11-15/11-17 brief (in git history). The owner opened Lean on 2026-11-30.

## Who
- **Owner:** Felipe. **HQ (CEO):** thread `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, environment `1fde6176-4453-43b0-82cc-70fda5110037`.
- **You:** the manager of the SMC Lean Department (Opus 5.5, Claude Personal, effort high). Read `POLICIES.md` first.
- Report to HQ with `t3_thread_send` (mode queue), at most 10 lines, at each checkpoint. If the owner talks to you
  directly, tell HQ what he decided.

## Goal
Write a **complete machine-checked Lean 4 proof of Theorem 1** of the paper: "Consistency of the fitted density",
`thm:th-dist`, in `Docs/Writing/paper_smcbvs/sections/03_theory.tex` (branch `writing/main`, 954a81f1, l.225–256).
The assumptions it uses are `a:th-gl` through `a:th-bs` (§"Assumptions on the model and the design", l.98–224).
- **Paper proof:** `Archive/Theory_work/Dept/wave2/D/PROOF.md` (v1.0 DEFINITIVE), plus the shared lemmas it cites in
  `Archive/Theory_work/Dept/wave2/shared/` (L-SCALE, L-HELL, L-DES, L-SIZE, and any others it cites).
- **Model and prior:** paper §2 and the setting in §3 (`sec:theory-setting`).

## Hard requirements (owner)
1. **The Lean build has no errors**, no `sorry`, no `admit`, and no `native_decide`.
2. **The only unproved inputs are the paper's model assumptions.**
   - Each assumption (`a:th-gl` … `a:th-bs`, the model, and the prior definition) is stated once, as an explicit
     hypothesis or `structure` field that the main theorem takes as input.
   - Do not use the `axiom` keyword for them.
   - Everything else is proved: every lemma, every probability fact, and every inequality, whether from Mathlib or
     our own.
   - `#print axioms` on the main theorem shows only `propext`, `Classical.choice` and `Quot.sound`.
   - A script checks all of this. HQ reruns it before accepting.
3. **The statement must match the paper.** Theorem 1's Lean statement and each assumption's Lean form go to HQ for
   review **before** proof work starts (Checkpoint 1). The owner signs off on the statement.
   - If faithful formalisation forces a deviation (a measurability side condition, a choice of version, an explicit
     constant), list it plainly. Never weaken the statement silently.
   - **Counterexample rule:** if a step looks false as written, stop and report it to HQ with the smallest
     counterexample. Do not patch around it.

## Folder (create it properly)
- `Lean/` is the single Lean root of the repo. Set up one Lake project for SMC-BVS. You may restructure or rename
  the old `Lean/BVSCert` stub; keep its toolchain and Mathlib rev unless a newer pin is clearly needed (say why).
- Required contents:
  - a `README.md` with build instructions, the file map, and the assumption ↔ hypothesis table;
  - modules split by topic, mirroring PROOF.md and the shared lemmas (e.g. `Model/`, `Assumptions/`, `Prior/`,
    `Hellinger/`, `Design/`, `Size/`, `ThmD/`);
  - `scripts/check.sh`, which builds and runs the axiom, sorry and `axiom`-keyword audit;
  - `STATUS.md`, kept current.
- Do not commit `.lake/` or build outputs; add a `.gitignore`.

## Staffing (owner)
- **Lead prover:** spawn one **Opus 5.5** agent in charge of writing the Lean proof of Theorem 1 (Claude Personal,
  effort high).
- **Partner:** spawn one **Neon agent**: provider `antigravity`, model `gemini-4-neon`, thought_level high. It works
  with the lead as a co-prover and cross-checker: an independent read of statement fidelity, alternative proof
  routes for hard lemmas, and review of each module.
- **Workers:** **Sonnet** and **Haiku** may be used for bulk lemma filling, Mathlib search and chores.
- Effort cap: high (never xhigh or max). Work serially and lean on tokens; no swarming.

## Compute (Owls)
- Builds run on Owls: `nice -n 10`, `lake build -j 8` at most.
- The Mathlib cache can be shared with BNP Lean; never write to its repo.
- Work only in your worktree and `Lean/`.

## Checkpoints (stop, report to HQ, wait for HQ's word)
- **CP1 — statement:**
  - the folder skeleton;
  - the Lean model, prior, assumptions and Theorem 1 statement, compiling with the proof as `sorry`;
  - the fidelity table (paper text ↔ Lean), with Neon's independent fidelity read;
  - a proof plan: the dependency graph of lemmas from PROOF.md, and for each one Mathlib's coverage, the gap and an
    effort estimate.
- **CP2 — midpoint:** the shared lemmas proved; the remaining gaps and the revised estimate.
- **CP3 — done:**
  - the check script passes: no `sorry` and only the three standard axioms;
  - HQ reruns it;
  - then a council-style review of fidelity.

## Git
- Work on your own branch from `origin/main`.
- Commit often with clear messages. Push completed checkpoints to GitHub main promptly (no long PR tail); ask HQ if
  a merge conflicts.
- The repo is public: no secrets, tokens or personal paths in files.
