# THM5-Astra brief (derivations). Read COMMON.md first.

Branch: `dept/theory-thm5-astra` (create from `origin/dept/theory-thm5`). Output dir: `Theory_work/Dept/thm5/astra/`.
POLICIES §14: scratch only under `<worktree>/.rc_tmp/`; never delete files; never write outside your own worktree.

## Your job: the mechanism, the conditions, and the hard steps of the proof plan

The Lead's working picture is below. It is a hypothesis. Your job is to **test it and try to break it**, not to confirm
it. Where it is wrong, say so and give the correct version.

### Lead's working picture (to test)
1. **Terminal inheritance is clean.** Given the bridge-end population (any configuration), the L + Hm terminal rounds run
   at φ = 1 with no resampling, so the particle paths are conditionally independent Markov chains with a π-invariant
   round kernel P (π = exact posterior on the capped space). Each recorded o_j is E_π-unbiased for PIP_j when the
   pre-step state is π-distributed. Hence |E[PIP-hat_j | bridge end] − PIP_j| ≤ mean over particles of
   TV(law of the pre-step state, π), and MPM-hat = MPM once that TV plus a concentration term is below the exact PIP
   margin m = min(min_{j∈S₀}PIP_j − ½, min_{k∉S₀} ½ − PIP_k). Thm S(b) gives m → ½ in probability.
   Check: independence across particles and islands (random-number streams, label-major 1M kernel), the exact
   unbiasedness of the pre-draw recording inside a random-order round, the role of the cap K and of the independence
   proposal (its acceptance uses π₀, but it is still π-invariant at φ = 1).
2. **The crux is the TV after L rounds from the states the bridge delivers.** Two routes:
   - **(R-T) Terminal repair, relabelling invariant.** Find design/posterior conditions under which P^L brings *every*
     sparse state (|S| ≤ K) close to π (or into a good set G that it then equilibrates on) for the method's L, with
     probability → 1. Candidates: a no-trap condition (from every sparse underfitted S some single addition or swap
     raises F by ≥ C log p; from every overfitted S ⊋ S₀ null deletions are favourable); the floor
     ‖(I−P_S)X_Mβ_M‖² ≥ nφ²‖β_M‖² on windows S ∪ S₀ of size ≤ K + s₀ (A7′(a) extended from j₀ to the cap), with a
     beta-min, may imply it (compare Yang, Wainwright & Jordan 2016, Ann. Statist., which use such conditions for
     single-flip MH). Determine: (i) does the round kernel give progress per round (e.g. ≥ 1 truth added w.h.p. while
     underfitted, under masking or only without it)? (ii) how many rounds are needed (bounded in n? ≥ s₀? growing?), and
     compare with the method's L and the T late bridge stages; (iii) what happens at the cap |S| = K (Gibbs additions
     are infeasible there); (iv) the null shell: equilibrium on G = {S ⊇ S₀, few nulls}, where null additions have odds
     ≈ n^{-1/2}·(prior ratio)·e^{χ²/2} (the g = n Occam factor; Prop. LB in LOCK note (6)); (v) first-departure
     bounds for leaving G within a round (CA-4), including the uniform/neighbour swaps and the independence move.
   - **(R-B) Bridge: discovery + selection.** The 1M SNR 1.5 fit (903) has a certified φ = 1 trap reachable from its start
     mode, so (R-T)'s no-trap condition fails there at finite n. The Lead's arithmetic (check it): with
     Δlg0 = lg0(T*) − lg0(S₀) ≈ 40 (rough: it uses the start mode's log π₀ = −1.7 for T*, which is 2 moves
     from the mode; E1 will give the exact value) and ΔF = F(S₀) − F(T*) = 15.2, γ_φ(S₀)/γ_φ(T*) = exp(−40(1−φ) + 15.2φ) crosses 1
     near φ ≈ 0.72, and S₀ was first scored at φ = 0.818. Reweighting by exp{Δφ·d} with d(S₀) − d(T*) ≈ 55 then
     multiplies any particle in the S₀ basin very fast. Can any part of this be made a theorem whose assumptions are
     on the design/posterior only? If every honest version needs Δ₀ (hence π₀ and column order), say so plainly; a
     supporting proposition with an algorithmic (checkable) hypothesis may still be useful. Note that MPM needs only a
     majority: a trapped minority of particles of weight < m does not change MPM-hat.
3. **HPM-hat.** If any particle visits G, S₀ is scored (a Gibbs visit of a null of S₀ ∪ {k} scores S₀); with exact F and
   HPM = S₀ (Thm S(b)), HPM-hat = S₀. Check against the ledger rules (v3_ledger.h) and LS0.
4. **Evidence is out of scope** for Theorem 5 (Thm 4 covers it). Confirm nothing in the selection claim needs it.

### Deliverables (in this order; push after each)
- `astra/ROUTE.md` (first, short, ≤ 2 pages): which route(s) survive, the candidate assumption(s) stated exactly, why
  they are relabelling invariant (or not), what our data must show for them to hold (this feeds the E1 static scan
  already requested), and the main obstruction. Then message the Lead with one line and the commit.
- `astra/DERIVATION.md`: the derivations behind it: the inheritance lemma with exact constants; the per-round progress
  and first-departure bounds; the number of rounds needed; the counterexamples you find (e.g. masking designs where a
  condition fails, the cap, a trap example), each labelled PROVED-SKETCH / CONJECTURE.
- `astra/HARD_STEPS.md`: the proof-plan steps you consider hardest, each with its exact lemma statement, hypotheses,
  dependencies on locked results (cite Thm S proof steps by path/line), and what a Lean formalization would need
  (finite state space, kernels as stochastic matrices, composition of kernels in random order, TV, conditional
  independence; library gaps).
Every cited source: give the exact theorem/lemma number, the claim, and the hypotheses used, for the citation checkers.

When done, report to the Lead: commit hash, file paths, a five-line summary, and open questions.
