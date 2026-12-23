# Theorem 2 + Corollary 1 (protocol run): phase 1 report — SAFE STOP, waiting for the owner

**Final proposal:** `phase1/PROPOSAL_FINAL.md` (dept/theory-t2). **Rounds used:** 2 of 5.

**Statement.** Locked Thm S / Cor S1 (v1.1), with accepted changes: Δ0 posterior written by formula; Δ1 constant $C_*$ by
formula; Δ2 (strengthens the lock) expectation bound $E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n$ in part (b), giving
$P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$; Δ3 wording; two-sided rate only at rows with $s_0<p$ and
$s_0+1\le\min(p,\lfloor n/2\rfloor)$.

**Assumptions (ledger, main cb3251b3): 7 rows, all "passed", none changed.** L-01 Gaussian linear model and L-03
$p\le n^A$: Fundamental. L-02, L-04, L-05, L-06, L-07(a), L-07(b): Literature, 18 sources read and recorded
(`round1/CITE_VERIFY.md`; Song–Liang 2015 and supplement read from the owner's local copy). L-07(b) passes on form and
rate only (Note 2): the proof constant $C_{\rm sel}\ge45.25$ is not sharp; no simulated or planned cell reaches it
(shortfall ≥ 43 in S1, ≥ 85 at $p=10^6$ for $n=200,400$, ≥ 39 in S2) and the strong set of part (a) is empty in every
cell. Corollary 1's hypothesis has its own Literature route (Note 1).

**Safe-stop conditions:** judge round 2: all approved issues resolved, nothing theorem-breaking ✓; every assumption
passed ✓; sketch uses every assumption ✓; Haiku ledger check CLEAN (`LEDGER_CHECK.md`) ✓; **owner approval: pending.**

**Phase 2 (needed because Δ2 strengthens the statement).** (1) Proof-matches check of the unchanged parts and Corollary 1
against `Theory_work/Dept/wave2/S/PROOF.md` Steps 0–5 and the shared lemmas (incl. Δ0, Δ1, Δ3); (2) Δ2 checked in full
(Step 6, Prop. ER (i), the Markov step, notes 3, 5, 7, 8); (3) every department lemma classed as proved, an input, or
a verified citation. Out of scope: sharpening $C_{\rm sel}$, the null model, O-2/O-3/O-9.

**For the owner:** Δ2 strengthens the locked statement; Theorem 3's corollary cites "the conclusion of Theorem 2(b)",
which now includes Δ2 (it should name the conclusions it takes).
