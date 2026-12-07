# Task THM2: full Lean 4 / Mathlib proof of Theorem 2 (thm:th-select, selection consistency) (owner order 2026-12-07)

Read first: `Lean/tasks/COMMON.md` (rules, staffing, compute), `POLICIES.md`, `Lean/HANDOFF.md`, `Lean/STATUS.md`,
`Lean/CP1.md` (the Thm 1 fidelity-map style).

## Target
- **Statement:** Theorem 2 exactly as signed: `Theory_work/Dept/t2/THM2.md` §1–§2 (signed text, verbatim from
  `phase1/PROPOSAL_FINAL.md`; assumptions = ledger rows L-01 … L-07, including **A7′(a), A7′(b)**), aligned with
  [LS] v1.3 on main. Parts (a) and (b), including the $O_P$ meaning with every starting index shown, the expectation
  bound and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$. Corollary 1 is welcome if cheap after (b); say so at
  CP1 and let HQ rule.
- **Human proof:** `THM2.md` §3–§4 (self-contained: every lemma it uses is proved in it).
- **Folder:** the existing `Lean/` project. Reuse the Thm 1 infrastructure in `SmcBvs/` (model, prior, Bayes-formula
  posterior and closed forms, L-SCALE, L-DES, Gaussian/χ² tools, linear algebra) wherever possible. New modules under
  e.g. `SmcBvs/ThmS/`.

## Branch
`lean/thm2` = main + `lean/thm1` 721cbf6f merged (01329994 + this brief). Push there. If the THM1_SIZE task changes
Theorem 1 on `lean/thm1` and you use it, merge `lean/thm1` in (the manager tells you when it lands). If Thm 2's proof
needs Thm 1's *current signed* statement rather than the formalised one, flag it to the manager first.

## Order of work
1. **CP1:** the Lean statement of Theorem 2 (and its new assumptions, e.g. A7′) compiling with `sorry`;
   `Lean/CP1_thm2.md` with the line-by-line map to the signed text (every clause, constant, quantifier order and
   starting index); **Astra's independent fidelity read**; a proof plan (dependency graph of THM2.md lemmas, Mathlib
   coverage, gaps, effort, the agent split). Report to the manager as soon as it is ready; HQ signs.
2. **Proof** (scaffold may start before the signature; nothing counts until it): no sorry, check.sh final passes on
   NOTS with Theorem 2's main declaration(s) added to `MAINS`.
3. **CP3 audit:** **Sol-2** and **Neon-2** independently check fidelity to the signed text and the clean build.
   Report to the manager; HQ reruns check.sh on NOTS.
4. **Freeze** after HQ's pass: tag `lean-thm2-original`, snapshot to `Lean/archive/thm2-original/` (a trimming phase
   comes later).

## Staff (≤ 9 agents including you)
Seats: **Astra** (CP1 fidelity read; hardest proof obligations), **Sol-2** (stuck lemmas; CP3 auditor), **Neon-2**
(alternative routes, Mathlib API search; CP3 auditor), plus Claude Personal Sonnet/Haiku workers (Opus/Fable for hard
lemmas).

## Compute
NOTS per COMMON.md: one job ≤ 16 cores at a time; no NOTS builds before `/scratch/fb31/smc_lean/READY` exists (THM1_SIZE
sets it up). Until then, CP1 drafting plus single-file desktop checks under the desktop lock.
