Overall: The core assumption structure, all five proposed ledger removals, the 1M-engine exclusion, and the new mathematical bounds are sound and need no empirical route, but four important Phase 1 issues—stale and partially mismatched literature records for S1–S2, circular/conflated formulations of S3–S4, a missing $\mathcal S\subseteq\Omega$ feasibility clause in S5, and a mismatch between the random-calibration clause and Part 5—must be resolved before freezing the ledger.

## Summary of checks passed
- **Credibility routes & empirical need:** `D` (L-17), `I1`–`I5` (L-11–L-15), and the algorithmic properties behind `S1`–`S5` are genuinely fundamental/design assumptions of the ideal v3 sampler; no assumption requires an Empirical (`E`) route (I1 and I2 are standing Monte Carlo idealisations whose implementation gap is transparently stated in §2.2).
- **Proposed REMOVEs:** Removing `L-16`, `L-18`, `L-19`, `L-20`, and `L-21` is safe; none is used by any proof step independently of the retained rows (`L-11`–`L-15`, `L-17`), each is either a duplicate or a scope/consequence note kept in §1.2, and no other theorem in `Theory_work/LEDGER.md` references them.
- **1M engine:** Kept cleanly out of every claim (§1.2 Scope, §2.2, §4.1 O5).
- **New mathematics:** Lemma 9 (Step 8) and its consequences in Parts 2, 3, and 5(a) (one-sided exponential evidence tails, pooled $RN$-exponent tails, $\varepsilon_B$, $E_2$, improved bias bound, and $O_P(N^{-1/2})$ second tail) were checked and hold mathematically under the stated ideal sampler (modulo the assumption/statement gaps in CN-3, CN-4, and CN-7).

---

## CN-1 `[important]` — Literature verification status and mismatches for S1 and S2 (`Lit-1`, `Lit-2` vs `CITE_VERIFY.md`)

- **Location:** `MERGED.md` §2.1 (lines 120, 131–132), §2.4 (lines 184–193), §4.1 O7 (line 265), §4.3 (line 274).
- **Problem:** `MERGED.md` still marks `Lit-1` and `Lit-2` as unverified ("await the verifier") and conflicts with `CITE_VERIFY.md` in three ways:
  1. `Lit-1` item (c) claims Chopin (2004) Lemma A.3 states "the condition on the independent weighted offspring used in the proof" (and line 193 notes the prover had not read it). `CITE_VERIFY.md` refutes this: Lemma A.3 states the selection-step CLT limit, and conditional independence of the multinomial offspring appears only in its *proof* (p. 19) and on p. 8.
  2. `CITE_VERIFY.md` notes that `Lit-1` has no evidence factor (weights are defined up to a multiplicative constant) and does not address "no resampling after stage $T$". Thus `Lit-1` supports only the multinomial-ancestor clause of S1, not the full S1 statement.
  3. For `Lit-2` (Marion, Mathews, and Schmidler 2023), `CITE_VERIFY.md` explicitly records that only the 2022 submitted preprint (`arXiv:1803.09365v3`) was read, **not** the published *Annals of Statistics* 51(3) paper whose DOI and journal page range are cited. Yet `MERGED.md` §4.3 reports "Unreachable sources: None" and cites the published reference alongside preprint page/condition numbers.
- **Why it matters:** Under `Docs/HQ/THEORY_PROTOCOL.md` (Credibility rule 1 and Phase 1 Safe stop), every Literature route recorded in the ledger must match a completed Sonnet verification record in form, strength, and citation location, and unreachable published versions must be flagged to the owner (with full reference and DOI) rather than silently equated to a submitted preprint. (Note that S1 and S2 independently have a valid Route `F` as fixed design choices verified in the v3 code, so their credibility does not fail, but Route `L` cannot be recorded as verified as currently written.)
- **Concrete fix:** Update §2.1, §2.4, §4.1 O7, and §4.3 to incorporate `CITE_VERIFY.md`:
  1. Correct `Lit-1`(c) to cite the *proof* of Lemma A.3 (p. 19) together with §2.1 (pp. 4–5) and Theorem 1 (pp. 7–8) of the IMS reprint (`arXiv:math/0508594v1`), and state explicitly that `Lit-1` backs only the multinomial-resampling clause of S1 (not the evidence-factor timing or no-terminal-resampling clauses).
  2. For `Lit-2`, either pass the published reference and DOI (`10.1214/23-AOS2295`) to the owner to fetch and verify the published *Annals of Statistics* text, or explicitly restrict the citation to `arXiv:1803.09365v3` (or drop Route `L` for S2 and the non-`Lit-1` clauses of S1 and rely on Route `F`).

---

## CN-2 `[important]` — Conflation in S3 and S4 between algorithmic assumptions and proved lemmas

- **Location:** `MERGED.md` §2.1 (rows S3–S4, lines 133–134), §2.3 (rows S3–S4, lines 178–179), §3 Step 2 (line 203).
- **Problem:** S3 and S4 mix algorithmic specifications with lemmas proved from them:
  1. **S3** is written in §2.3 as an assumption asserting the *conclusion* of Lemma 3 ("Every elementary step at temperature $\varphi$ ... leaves $q_\varphi$ invariant"), §2.1 justifies its credibility as "Proved (Lemma 3 of THM4.md)", and yet §3 Step 2 *proves* Lemma 3 while listing Step 2 as depending on `*(S3, S4.)*`. At the same time, Step 2 (Lemma 4(b): $\pi(o_j)=\mathrm{PIP}_j$) and Step 10 (Part 4: $D=N(T+L+5)$ iid draws from $\pi_0$) require the *specific* elementary kernels (capped Gibbs-$j$ and one independence proposal from $\pi_0$ per round, plus $L$ burn-in and $4$ measured rounds), not merely arbitrary $q_\varphi$-invariant steps.
  2. **S4** states the recording-before-draw estimator rule, yet §2.1 justifies its Route `F` credibility as "A proved identity (Lemma 4 of THM4.md)". Lemma 4 is a *consequence* proved from S3 and S4, not a justification for S4.
- **Why it matters:** Phase 1 locks the exact ledger statements and credibility routes before Phase 2. Assuming the conclusion of Lemma 3 inside S3 while proving Lemma 3 from S3 is circular; justifying an algorithmic estimator rule (S4) as a "proved identity" misstates its credibility route; and leaving the round composition (one independence proposal per round, $L$ burn-in and $4$ measured rounds) outside the ledger rows leaves Part 4's draw count $D=N(T+L+5)$ resting only on §1.1 prose.
- **Concrete fix:**
  1. Rewrite **S3** as the algorithmic transition specification that §2.2 actually checks: at temperature $\varphi$, each round executes one capped Gibbs step per predictor $j\in[p]$, one uniform swap, $B$ neighbour swaps on a symmetric simple graph $N(\cdot)$, and one independence proposal from $\pi_0$, in a fresh uniformly random order drawn independently of the state (with $L$ burn-in and $4$ measured rounds at $\varphi=1$). Route `F`: fixed transition design of the v3 sampler, verified in code; then note that $q_\varphi$-reversibility/invariance (Lemma 3) is *proved* in Step 2 from `D`, `I1`, `I2`, `I3`, `S3`. (Alternatively, if S3 is kept as an abstract invariance hypothesis, treat Lemma 3 as code-conformance verification of S3 and state the exact Gibbs kernel and per-round $\pi_0$-draw count explicitly in S4/S5.)
  2. In §2.1 row **S4**, replace "A proved identity (Lemma 4 of THM4.md)" with "Fixed design definition of the primary Rao–Blackwellised inclusion estimator, verified in code" (noting that $\bar\pi(h_j)=\mathrm{PIP}_j$ is proved from S3 and S4 in Lemma 4).

---

## CN-3 `[important]` — Missing feasibility condition $\mathcal S\subseteq\Omega$ in S5 (hidden assumption in Part 4)

- **Location:** `MERGED.md` §1.1 (line 57), §2.2 (row S5, line 155), §2.3 (row S5, line 180), §3 Step 10 (line 243).
- **Problem:** Part 4 (line 78) concludes: "If the $\mathrm{HPM}$ is scored then $\widehat{\mathrm{HPM}}=\mathrm{HPM}$." Because other mechanisms besides $\pi_0$ draws also enter the scored set $\mathcal S$ (Gibbs/swap candidates, block tables, inherited calibration models, final local search, and LS0), this implication requires **$\mathcal S\subseteq\Omega$** (every scored model is feasible; otherwise an infeasible model outside $\Omega$ could outscore $\mathrm{HPM}$). Unlike `THM4.md` §1.4 and §3.6, `MERGED.md` omits $\mathcal S\subseteq\Omega$ from §1.1, S5, §2.2, and Step 10. It also omits in S5/S2 that ledger ingestion (including inherited calibration models) does not feed back into particle transitions.
- **Why it matters:** Without $\mathcal S\subseteq\Omega$, Part 4's HPM guarantee does not follow from the listed assumptions.
- **Concrete fix:** Add to **S5** (§2.3) and §1.1: "Every scored model lies in $\Omega$ ($\mathcal S\subseteq\Omega$), and scoring/ledger updates do not feed back into the particles." In §2.2 row S5, cite the v3 feasibility guards that enforce $\mathcal S\subseteq\Omega$: `cpp/v3_score.h:230` (scorer rejects $|S|>K$), `cpp/v3_start.h:92` (tables skip $|U|>K$), `cpp/v3_core.cpp:425` (inherited models checked against $K$, scored without touching the particle cache or RNG), and `cpp/v3_engine.h:397` (local search / LS0 skip additions beyond $K$, executed after all islands finish). Also tighten the HPM export citation from `v3_run.R:141–149` to `v3_run.R:141–142` (lines `143–149` are the non-completed guard).

---

## CN-4 `[important]` — Random-calibration clause in §1.2 conflicts with Part 5 ($N\to\infty$)

- **Location:** `MERGED.md` §1.1 (line 50), §1.2 (**Part 5**, lines 80–84; **Random calibration**, line 86), §3 Step 12 (line 249), §3 Use of each assumption (line 251).
- **Problem:** §1.1 and `L-14` define a frozen calibration as the grid, $N$, and $L$. §1.2 line 86 then states: "If the calibration is random and independent of the final streams, **parts 1–5** hold conditionally on it." In `THM4.md`, Theorem 4 had only parts 1–4 (at fixed $N$), so conditioning on a random calibration $(\text{grid}, N, L)$ was well-posed. Once Remark 4.1 moved into the theorem as Part 5 (which sends $N\to\infty$ at fixed grid and $L$), conditioning on a random calibration that includes $N$ while sending $N\to\infty$ is inconsistent. Furthermore, Step 12 lists `*(I1, I4, I5.)*`—omitting **I2**, which supplies the independence between calibration and final streams—and invokes Lemma 1(b) without specifying the measurable/Polish space or the sense of conditional weak convergence in Part 5(d) for a sequence of runs $(N=1,2,\dots)$.
- **Why it matters:** The random-calibration statement is ill-posed as written when applied to Part 5, and Step 12 misreports its assumption dependencies.
- **Concrete fix:** Restrict the main **Random calibration** clause to **parts 1–4** (for a random calibration $(\text{grid}, N, L)$ taking values in a countable/Polish space and independent of the final streams), and add a separate sentence for **part 5** stating that if $(\text{grid}, L)$ is random and independent of the entire sequence of streams for $N=1,2,\dots$, then parts 5(a)–(c) hold conditionally a.s. and in 5(d) the conditional laws converge weakly to $\mathcal N_{p+1}(0,\Sigma)$ (or $\mathcal N_{p+1}(0,\Sigma/R)$) a.s. Add `I2` to Step 12's header and to the `I2` entry on line 251.

---

## CN-5 `[minor]` — Engine conformance inaccuracies in §2.2 (`S4` missing `given I1`; `I5` preflight description)

- **Location:** `MERGED.md` §2.2 (row I5, line 150; row S4, line 154).
- **Problem:** Direct inspection of `Scripts/SMC_BVS/core` at tag `method-v3.1.1-listpip` (`7100bb3b`) shows two minor conformance inaccuracies:
  1. Row **S4** claims conformance `Yes` without qualification. While the recording-before-draw ordering holds unconditionally (`v3_engine.h:128–131, 354–356`), the recorded values being the exact conditional inclusion probabilities $o_j(\cdot,1)$ (`v3_engine.h:126`, `plogis_log`) and $\widehat{\mathrm{PIP}}_{r,j}$ being their exact arithmetic mean (`v3_engine.h:364`; `v3_run.R:162`) hold only **given I1** (consistent with row S5, which states `Yes, given I1`).
  2. Row **I5** describes `v3_fit.R:115–117, 144–162` as "memory preflight before launch". In `method-v3.1.1-listpip` (default `ls0 = TRUE`, `v3.ls0_cap = "ell_n_plus_mode"`), `v3_preflight` on the SMC branch runs with `ls0_worst_case = TRUE` (`v3_fit.R:114–115, 145`) and checks **both** memory and worst-case LS0 runtime against `allocation$hours` (`v3_fit.R:43–48, 65`). It still precedes the final streams, so I4/I5 are unaffected.
- **Why it matters:** Engine conformance rows should be accurate and consistent with the exact tagged v3.1.1 implementation.
- **Concrete fix:** Change row **S4** to `Yes, given I1` (noting that the record-before-draw order holds unconditionally). In row **I5**, update "memory preflight before launch" to "memory and (in default v3.1 mode) worst-case LS0 time preflight before launch (`v3_fit.R:43–48, 65, 114–117, 144–162`)".

---

## CN-6 `[minor]` — Stale `THM4.md` section pointers in "unchanged" ledger rows `L-11`, `L-13`, `L-14`, `L-15`

- **Location:** `MERGED.md` §2.3 (lines 165–169), referencing `Theory_work/LEDGER.md` rows `L-11`, `L-13`, `L-14`, `L-15`.
- **Problem:** `MERGED.md` retains `L-11`–`L-15` verbatim to avoid triggering `REVISIT`. However, `Theory_work/LEDGER.md` shows that only Theorem 4 uses `L-11`–`L-17` (so editing them affects no other theorem), and four of those rows contain hard-coded internal pointers to the superseded `THM4.md` layout: `L-11` cites "Section 1.1", `L-13` cites "Lemma 0" and "§1.6", `L-14` cites "Lemma 1(b)", and `L-15` cites "Section 3.8" and "Memory preflight precedes launch" (see CN-5). Neither §1.6 nor §3.8 exists in `MERGED.md`.
- **Why it matters:** Under `Docs/HQ/THEORY_PROTOCOL.md`, a Haiku agent checks the theorem file against `Theory_work/LEDGER.md` word for word at the end of each phase. Retaining broken legacy section references either breaks that check or forces the rewritten Theorem 4 file to keep obsolete numbering.
- **Concrete fix:** Propose light `CHANGES` edits to `L-11`, `L-13`, `L-14`, and `L-15` to strip the legacy `THM4.md` section numbers (and update `L-15` from "Memory preflight" to "Preflight"), making each ledger row self-contained.

---

## CN-7 `[minor]` — Scope of Guarded delivery relative to Part 5, and minor $h\equiv 0$ slip in Step 8

- **Location:** `MERGED.md` §1.2 (**Guarded delivery**, line 88) and §3 Step 8 (line 229).
- **Problem:** Two minor slips introduced alongside the new material:
  1. **Guarded delivery** (line 88) states "every probability bound above for an error event bounds the joint probability of delivery and that error", but now sits beneath **Part 5** ($N\to\infty$). The coupling transfers the finite-$N$ probability bounds (parts 1–4 and the fixed-$N$ tail in 5(a)), not the asymptotic $N\to\infty$ claims in 5(a)–(d) (where a fixed time allocation stops large-$N$ runs).
  2. In Step 8 (line 229), the lower-tail MGF $\mathbb E\,e^{-Nvz_T}\le\exp\{-Ncv/(1+Tv)\}$ in (9.4) is derived under "$h\equiv 1$: $A_T=z_T$, $B_T=0$", where $B_T=0$ drops the $v$-term; the lower-tail MGF actually takes $h\equiv 0$ ($A_T=0$, $B_T=z_T$, $P=0$).
- **Why it matters:** Clarifies that Guarded delivery does not claim an $N\to\infty$ guarded limit, and removes an elementary sign/index slip from the Lemma 9 sketch before Phase 2.
- **Concrete fix:** In **Guarded delivery**, write "every finite-$N$ probability bound above (parts 1–4 and the fixed-$N$ tail in part 5(a)) for an error event". In Step 8 (line 229), state "$h\equiv 1$ gives the first bound ($A_T=z_T, B_T=0$) and $h\equiv 0$ gives the second ($A_T=0, B_T=z_T$)."
