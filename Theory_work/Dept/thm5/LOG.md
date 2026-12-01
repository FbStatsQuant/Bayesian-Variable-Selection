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
- 2026-12-01 Astra → Lead: astra/DERIVATION.md + HARD_STEPS.md at 40aadd47. Finite-sample inheritance (D1–D3; sup bound
  d + (1−d)min(1,(B+5)ρ), p-free); posterior-only hitting recursion q_a with reversible-row relaxation (H4); fixed-L
  obstruction via swaps (D6; shipped L = max(4,⌈log₂(n+1)⌉) grows, so not fatal); R-mark + LS0 alternative (D8, H5–H7)
  with a low-dimensional design regime (D9); E1 certificate (D10); occupancy/amplification proposition (D11, H8).
- 2026-12-01 Lead: re-derived D2/D3 and agrees. Main line fixed: H1–H4 + H9(i); alternative R-mark + LS0; H8/D11 for 903.
  Open and decisive: non-vacuity of (R)/R-mark at p = n^A with K = ⌊n/2⌋. Astra resumed for astra/HIGHDIM.md
  (non-vacuity in high dimension; precise 903 trap scope remark).
- 2026-12-01 Astra → Lead: astra/HIGHDIM.md at 719f5150. At p = n^α, α > 1, K = ⌊n/2⌋, iid Gaussian: R-mark fails (a
  superset of size n^{2/3} has a null with inclusion odds ≥ n^{1/6}); H4's history-adaptive row relaxation gives
  q_L → 0 for every locked design with α > e/2 (adversarial re-insertion of spent nulls). Exact escape formula from T*.
- 2026-12-01 Lead: both global conditions are out as the main assumption. New candidate (R*): worst case over FIXED
  proposal laws q (order- and state-independent) of the burn-in miss probability → 0; posterior-only, relabelling
  invariant (covers π₀ under every column order). Astra resumed for astra/FIXEDQ.md: formalize (R*), test non-vacuity
  for iid Gaussian p = n^α, and whether it extends to the locked design class.
- 2026-12-01 Fable → Lead: F1 ENGINE_MAP (0eaea583), F2 EVIDENCE + tools/data (5d6ce99a), F3 CITATIONS (0dddd675) on
  dept/theory-thm5-fable. 28 data sets: 17 successes (HPM = MPM = S₀ in all), 11 failures (all with HPM score above
  F(S₀): posterior failures). Successes: Π(S₀|D) ≤ 0.13–0.62, superset share ≥ 0.966 in 16/17; start mass does not
  separate. 1M island PIP spread ≤ 0.0084 in successes. Small-window floors 0.15–0.23 do not separate; cap-size windows
  0.03–0.14 (a cap-window floor is indefensible). Hoeffding is the only load-bearing citation; YWJ 2016 not importable.
- 2026-12-01 Lead: verified records/p1m_s1/*/truth.json: `design: IND, rho: 0.0` while generator_info says AR(1) recursion,
  rho_generating 0.6, truths at original columns 1..10, then permuted. Label error; reported to Manager for Engineering.
- 2026-12-01 Lead → Fable: answers; confirm label-major conformance evidence and v4 class-A scoring; partial go for F4:
  PROOF_PLAN.md (fixed parts; slot for sufficient conditions for (R*)). Statement and PHASE1 wait for FIXEDQ.
- 2026-12-01 Astra → Lead: astra/FIXEDQ.md at b99a5529. (R*) fails: iid Gaussian, p = n^α, any α > 1 (inside the locked
  class): with high probability a data-selected set C of O(n/log n) nulls forms a basin whose one-move boundary has
  posterior mass ≤ e^{−ξn} relative to S₀ ∪ C; with a point-mass q, escape fails for any subexponential number of rounds.
  Positive: from S₀ ∪ V, |V| ≤ r fixed, the shipped L repairs uniformly over fixed q (iid Gaussian).
- 2026-12-01 Lead: conclusion: no posterior/design-only condition can make the output guarantee hold for every bridge
  outcome. DECISION NEEDED (sent to Manager): Theorem 5 carries a checkable bridge-delivery hypothesis (share of
  endpoints in G_m = {S₀ ∪ V : |V| ≤ m}) plus local terminal repair under the locked hypotheses. Astra resumed for
  astra/LOCAL.md (local repair under the locked class; discovery-only variant; assembly). Fable steered: (R*) slot →
  (H-bridge) slot in PROOF_PLAN.
- 2026-12-01 Astra → Lead: astra/LOCAL.md at c7e9fa4c. Under the locked class, delivery to G_m with m ≥ 1 is not enough:
  two correlated nulls fitting opposite noise extremes (Y = S₀ ∪ {j,k}, block design with population eigenvalue floor
  3/16) hold through burn-in for any fixed q (G_2 trap); the G_1 failure uses a data-chosen q (artifact of the sup over q).
  m = 0 needs no extra condition (a time-zero visit counts).
- 2026-12-01 Lead: hypothesis slot → (H-visit): share of particles never visiting S₀ between bridge end and end of
  burn-in → 0 (measured b at finite n). Refined recommendation sent to Manager. Astra resumed for astra/OBSTRUCTIONS.md
  (O1 barrier, O2 two-null trap, O3 R-mark failure; supplement-ready; assembly under (H-visit)). Fable told.
- 2026-12-01 Astra → Lead: astra/OBSTRUCTIONS.md at 22d0d0b8 (O1 barrier, O2 two-null trap for every pre-data q;
  fails for q = π(·|D); O3 R-mark failure; six-line assembly under (H-visit)).
- 2026-12-01 Fable → Lead: F4 partial at e72d0816: fable/PROOF_PLAN.md (fixed parts; (H-visit) slot; IC-1..IC-5
  implementation clause), ENGINE_MAP updates (label-major: code read + stored tests at p ≤ 300 only; class-A score =
  coded score in exact arithmetic), CITATIONS (C5 retired, C10 BLM). Flags: (H-visit) is close to the conclusion; the
  finite-n bounds are vacuous on every stored data set (Π(S₀|D) small) — the owner's stated concern.
- 2026-12-01 Lead: response to the vacuity flag: finite-n route through the exact PIP margin with a posterior-only local
  equilibration condition (Loc) on the shell G_r. Astra resumed for astra/SHELL.md. ENG_REQUEST Addendum A: E3 item 6
  (per-particle visit flag; G_r shares) and E1 item 5 (pairwise null interactions in the shell).
- 2026-12-01 Lead: citation checks launched (5 Sonnet 5.5 checkers, one per source; brief citecheck/BRIEF.md). Results
  in citecheck/RESULTS.md: Hoeffding CONFIRMED (Thm 2 = (2.6), p. 16; Astra's (2.10) wrong); BLM Thm 5.6
  CONFIRMED-WITH-CORRECTION (unofficial 2012 draft only; printed edition paywalled → owner); Griffin et al. CONFIRMED;
  HTT CONFIRMED (grid not factorial); YWJ pending.
- 2026-12-01 Lead: YWJ check in: CONFIRMED with corrections (D(s₀) lower bound; A.2 exponential only for α ≥ 3/2; journal blocked).
- 2026-12-01 Astra → Lead: astra/SHELL.md at 816ecec1: mark-range certificate (Loc-M) giving u for any fixed q;
  interleaved swaps break Gibbs-only Dobrushin contraction (so no α^L claim); exact pair-interaction formula (3);
  stopping rule for scans; constructed shipped-score example at n=500, p=1e6 with u < 3.71e-5 from every G_2 launch at
  π(S₀) = 0.267 (non-vacuity at our scale); 903 empirical signed margin 0.3031.
- 2026-12-01 Lead: STATEMENT.tex drafted: Thm 5 (a) deterministic shell certificate (marks on W within [a_j,c_j];
  |PIP-hat_j − π_j| ≤ ω_j + (1−ω_j)max(β_j, τ)); (b) occupancy at one time + Hoeffding; (c) asymptotics under
  Thm 2(b) + (H-visit). Remarks: π₀-free; relabelling invariant; obstructions O1–O3.
- 2026-12-01 Lead: PHASE1.md drafted (evidence section waits for fable/PHASE1_EVIDENCE.md).
- 2026-12-01 Fable → Lead: bda573fb: PROOF_PLAN.md rewritten to STATEMENT (a)/(b)/(c) (4/7/10 lemmas; IC-1..IC-5;
  data-check §8 with 903 numbers), PHASE1_EVIDENCE.md, CITATIONS updated. Re-derived STATEMENT; no error. Flags:
  margin not observable (margin-free rule proposed); current requests cannot certify a run (no τ bound, no in-round
  occupancy, island 1 only); S2_070 rep 1 likely not certifiable.
- 2026-12-01 Lead: merged origin/dept/theory-thm5-astra (816ecec1) and -fable (bda573fb) into dept/theory-thm5.
  Fixed Hoeffding "(2.10)" → "(2.6), p. 16" in astra/HARD_STEPS.md and astra/OBSTRUCTIONS.md (marked as Lead fix).
  STATEMENT: margin-free form added to (a). PHASE1: honest-status paragraph. ENG_REQUEST Addendum B (in-round occupancy,
  all islands for 903; addition-odds sums and truth deletion odds for the τ bound).
- 2026-12-01 Lead: fable/PROOF_PLAN.md moved to thm5/PROOF_PLAN.md (pointer left). Phase-1 package ready for the HQ API check.
- 2026-12-01 Manager → Lead: phase 1 (b16f41ad) forwarded to HQ (owner deliverable, API check paths, ENG_REQUEST §2 + Addenda A/B, truth.json label error, owner-fetch list). Process fix: Manager messages go by t3_thread_send to the parent thread. Hold idle until owner approval; makers idle.
- 2026-12-01 Manager → Lead: HQ API check of phase 1 (msgbatch_019v7zoGTMwdpQQ7myHUYTWq): (a), (b) OK with MINORs;
  (c) 2 GAPs (quantifier scope; undefined off completed runs / exact branch); obstructions OK; ERROR in the meta-claim
  (non-implication ≠ "no condition can replace"); GAP F2 (shipped case open). Action: revise before the owner decides.
- 2026-12-01 Lead: STATEMENT rev 2 (08bd0bc3); PHASE1 rev 2; REVISION_R2.md (one line per API item). Fable tasked with
  PROOF_PLAN alignment and a check of the 903 lattice-route argument.
- 2026-12-01 Fable → Lead: a73d5171 PROOF_PLAN aligned to rev 2 (merged). Lead follow-up edits to STATEMENT/PHASE1 per Fable's flags. Revision 2 complete.
- 2026-12-01 Lead → Manager (t3_thread_send): revision 2 at 90d15fa3; changed files; one line per API item; plain answer on a posterior-only condition; decisions. Holding idle.
- 2026-12-01 Manager → Lead: HQ re-check of rev 2 (msgbatch_01RrjFQDTDuoUoVHKF69ZpZ7): math fixed; one PHASE1 GAP (scan cannot 'settle' use B) + MINORs. Lead: rev 3 (prose only), REVISION_R3.md.
- 2026-12-01 Manager → Lead: E1/E2 back; HQ narrowed deliverable (≤10 lines; minimal PHASE1 edits). Lead: rev 4 (PHASE1 use-B cell, outcome bullet, Decision 3 outcome; PHASE1_EVIDENCE section; REVISION_R4).
