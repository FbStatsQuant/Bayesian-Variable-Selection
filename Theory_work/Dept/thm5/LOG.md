# THM5 log (Theory Dept; lead: THM5 Lead, Opus 5.5)

Owner order 2026-12-01: Theorem 5 (the algorithm's output inherits Thm 2(b) selection consistency), rebuilt on our
method and data; method and prior unchanged; start concentration π₀(S₀) → 1 is out.

- 2026-12-01 Lead: branch dept/theory-thm5 created from origin/dept/theory @ 4079772e. Read START_MASS, HQ API line
  check (thm5_rate.md), Maker-Astra MECHANISM.md (3b8138cf) and Maker-Fable T5_HANDOFF (159dc36d), LOCK v1.1 §§0–2.
- 2026-12-01 Lead: confirmed from records/p1m_s1/*/eval.bin.json `fit.meta.ls0`: 903 (SNR 1.5 shuffled) LS0 is
  `local_certified`, termination `no_improvement`, returned F −696.60 vs F(S₀) −681.43 (a true local maximum over all
  flips and swaps). 901-shuffled 1 move, 902 5 moves, R1c 2 moves, all reach the HPM.
- 2026-12-01 Lead: ENG_REQUEST.md written (E1 static truth-lattice scan; E2 stored items; E3 logged re-run; E4 controls).
- 2026-12-01 Lead: pushed 36324287 (ENG_REQUEST). Note: the first `git push -u` targeted the tracked upstream
  dept/theory and was rejected (non-fast-forward); nothing landed there. Branch now tracks origin/dept/theory-thm5.
- 2026-12-01 Lead: briefs written (briefs/COMMON.md, ASTRA.md, FABLE.md). Split: Astra = mechanism, conditions,
  hard steps (routes R-T terminal repair, R-B bridge discovery+selection); Fable = engine map (both engines),
  data evidence table, citations list, later drafting.
- 2026-12-01 Lead: spawned THM5-Astra (codex gpt-6.2-astra, high; worktree; branch dept/theory-thm5-astra) and
  THM5-Fable (claudeAgent claude-fable-5-2, high; worktree; branch dept/theory-thm5-fable), both briefed at c4b74756.
- 2026-12-01 Lead → Manager: ENG_REQUEST ready (commit 36324287, path Theory_work/Dept/thm5/ENG_REQUEST.md).
- 2026-12-01 Manager → Lead: Maker-Astra handoff at origin/dept/theory-smcthm-astra 3b8138cf (already read). Maker-Fable's
  T5_HANDOFF is already on origin/dept/theory-smcthm at 159dc36d (read; ENGINE_NOTES and ENG_REQUEST_draft folded into
  ENG_REQUEST.md and the briefs).
- 2026-12-01 Astra → Lead: astra/ROUTE.md at 97888a89 (branch dept/theory-thm5-astra). Terminal inheritance
  (PROVED-SKETCH): PIP error ≤ b + (1−b)u + t; hit version d + (1−d)v + t with v = min(1, w/π(S₀)) (no mixing after a hit);
  posterior-only hitting condition q_a (CONJECTURE; min over all capped supports, not checkable at 1M); 903 shows a
  global improving-move condition fails.
- 2026-12-01 Lead: architecture set for Astra's next step: (T5-i) finite-n inheritance inequality for any bridge end;
  (T5-ii) asymptotic theorem = Thm S(b) hypotheses + one relabelling-invariant repair assumption (R), to be derived
  from design conditions at the method's L; 903 explained via the measured bridge-end occupancy b (proposition with an
  algorithmic hypothesis, π₀-dependent scope). Astra resumed for DERIVATION.md and HARD_STEPS.md.
- 2026-12-01 Lead → Manager: candidate mechanism/assumption line sent.
