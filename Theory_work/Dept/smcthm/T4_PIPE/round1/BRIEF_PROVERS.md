# Theorem 4 proof pipeline: round 1 brief to both provers (Prover-A, Prover-F)

You are one of two independent provers for **Theorem 4 (Monte Carlo error of the SMC-BVS sampler, for any data set)**.
Another prover works in parallel on the same task. You must not see their draft, and they must not see yours.

## Goal
Write a **complete, rigorous written proof of Theorem 4: parts 1–4 and Remark 4.1**. Theorem 5 is out of scope.
You may change the statement, the assumptions or the proof, if that is needed for a correct and complete result.
If you change anything, say what and why in a short section at the top.

## Read first (all of it), in the worktree `C:\Users\felip\BVS-wt\T4` (branch `dept/theory-smcthm`)
`Theory_work/Dept/smcthm/`: `THM4.md` (current statement, remarks, proof idea), `DRAFT.md`, `RULINGS.md`, `PLAIN.md`,
`CITATIONS.md`, `astra/A2_DERIVATION.md`, and everything in `inputs/`. You may also read the SMC engine code and other
repo files read-only, to pin down exactly what the algorithm does (moves, resampling, reweighting, the start law, what is
reported). Do NOT read `Theory_work/Dept/smcthm/T4_PIPE/` except this brief, and do not read `T5_HANDOFF/` for this task.

## What the draft must contain
1. **Changes** (if any) to statement/assumptions, with reasons.
2. **Setting**: the algorithm as an exact mathematical object (one island: start law, tempering grid, reweight,
   resample, Markov moves with their invariance, burn-in and measured rounds at the final temperature, what is
   reported), matched to the code. Every modelling idealisation stated explicitly.
3. **Statement** of Theorem 4 (parts 1–4) and Remark 4.1, in final form, readable on its own.
4. **Proof**: every step written out; every lemma proved or cited with an exact reference (author, year, title,
   theorem/page number). No "it is standard" without a reference. Constants tracked explicitly.
5. **Checks**: where a bound could be loose or false, a short sanity check (small example or reasoning).
6. **Open points**: anything you could not close, stated plainly.
7. **Unreachable sources**: for any paper you need but cannot read, give the full reference and its DOI.

## Rules
- Write your draft ONLY to the output file named in your task. Do not edit any other file. Do not commit or push.
- Markdown with LaTeX math (`$...$`, `$$...$$`). Lean wording; no filler.
- The repo is public: copy no PDF content beyond short quotations, nothing from `Papers/Own_work`, no emails or secrets.
- No NOTS use; no compute jobs beyond small local checks (a few minutes at most).
- When done, reply with: the output path, a 5-line summary, and any changes to the statement.
