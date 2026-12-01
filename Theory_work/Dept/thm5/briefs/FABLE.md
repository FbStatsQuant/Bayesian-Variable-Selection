# THM5-Fable brief (engine reading, data evidence, drafting). Read COMMON.md first.

Branch: `dept/theory-thm5-fable` (create from `origin/dept/theory-thm5`). Output dir: `Theory_work/Dept/thm5/fable/`.
POLICIES §14: scratch, clones and worktrees only under `<worktree>/.rc_tmp/`, never /tmp. (Codex agents never delete
files or write outside their worktree; you are not Codex, but keep to your worktree too.)

## F1. The algorithm as a mathematical object (first)
Write `fable/ENGINE_MAP.md`: a precise specification of what the method computes, as the theorem and a later Lean proof
will use it, with a line reference for every item, for **both** engines (v3.1.1 tag `method-v3.1.1-listpip`; 1M frozen
engine `e993ece2`, `Scripts/SMC_BVS/engine_v4/` — read `src/island/island_run.h`, `island_pm.h`, `island_lm.h`,
`include/v4/island/kernel.h`, `include/v4/merge.h`, and the README; earlier notes did not read the first three):
1. the state space (capped model space, cap K: how K is set from n, p), the targets γ_φ, lg0, d, F;
2. each elementary kernel (Gibbs flip incl. the cap rule, uniform swap, neighbour swap and its graph and correction,
   independence proposal) and whether each is γ_φ-invariant (reversible) on the capped space; the random round order;
3. the bridge: grid (fixed vs adaptive; who chooses it), reweighting, resampling scheme (every stage), evidence;
4. the terminal phase: L burn-in, Hm measured rounds, no resampling (confirm), pre-draw RB recording, PIP-hat formula,
   pooling over islands (how many final islands R′; any pilot/diagnostic islands that feed outputs?), MPM-hat;
5. the HPM output: ledger rules, what counts as "scored", LS0, any other local search, tie rules;
6. budgets: N, R′, T, L, Hm, B as functions of (n, p, tier) (`v3_budgets` and the 1M run_manifest), escalation;
7. random-number streams: are particles and islands driven by independent streams? Anything shared across particles
   in the terminal phase (the 1M label-major kernel batches particles: does that change the law of a particle path)?
8. differences between v3.1.1 and e993ece2 that matter for a theorem.
Mark anything you could not confirm. Push and send the Lead one line with the commit.

## F2. Data evidence table (read-only, from stored records; no new fits)
Write `fable/EVIDENCE.md` with one row per data set (the 25 of START_MASS §1, plus R1a, R1b, R1c in `records/p1m_s1/`):
success, n, p, s₀, design (correlation structure, from the harness specs `Experiments/S1S2/` and the 1M truth/gen
files), K, N, R′, T, L, Hm; log Π(S₀|D) bound (START_MASS); measured min true PIP and max null PIP (pooled, and per
island where stored); island agreement (spread of per-island PIPs of truths and top nulls); MPM, HPM vs S₀; LS0 moves
and termination (1M: `fit.meta.ls0`; S1/S2 if stored); the share of the stored top-model list (`extra$top_models`,
weights by score) that is a superset of S₀, and the share at S₀. Say for each field where it comes from. Cheap R or
Python on the stored files is allowed (R: `export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1` first); write scripts under
`fable/tools/`, outputs under `fable/`. Also compute, from the stored/regenerated data **only if cheap and already
supported by an existing Engineering tool**, small-window design floors: λ_min of the correlation matrix of S₀ ∪ J for
J = the 20 nulls most correlated with the response or with any truth. If that needs data you cannot reach read-only,
list it as a request for the Lead instead.

## F3. Citations
Keep `fable/CITATIONS.md`: every source the THM5 package cites (from you, Astra or the Lead), with full reference, DOI
or arXiv id, the exact claim, theorem number, hypotheses used, and whether it looks open-access. The Lead will give
each to an independent checker.

## F4. Drafting (wait for the Lead's go)
When the Lead gives the go (after Astra's route is fixed), draft: `PHASE1.md` (plain, short, for the owner, no internal
codes: (a) statement, (b) assumptions, why justified, evidence they hold in our data, (c) proof plan in brief);
`STATEMENT.tex` (full LaTeX statement); `PROOF_PLAN.md` (full, Lean-aware plan: objects, finite-space measure theory,
kernels, lemmas to formalize, library gaps). Until the go, do F1–F3 only.

Report to the Lead after F1 (one line + commit) and after F2/F3 (commit, paths, five-line summary, open questions).
