Overall: Lemma C is correct at line level with $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$, and $C_{\rm cert}/\varphi<C_{\rm sel}$ holds for S1 and for the equicorrelated arm (given Lemma D); rows N5-a, N5-b, N5-c, N5-e and the two window rows are credible as routed; the open matter is N5-d, which cannot pass as a property of code, and I recommend carrying it as a split definition row and moving the core of C2 off it (CF-1 to CF-3).

# Theorem 5, phase 1 restart, round 1: review by Council-Fable (CF)

Reviewed: `MERGED.md` at `dept/theory-t5` ce43f5d6. Read: the brief, `THEORY_PROTOCOL.md`, `LEDGER.md`, `THM4.md`
(§§1–2, Lemmas 3–6), Theorem 2 `PROPOSAL_FINAL.md` (§§0–2), T5U `PROPOSAL.md` (§§3–4), this round's `CITE_VERIFY.md`,
the earlier records (T2 items 4, 9, 11; T5U items 2–4), and the engine files cited in §3.2. `Scripts/SMC_BVS/core` at
HEAD has no diff from `method-v3.1.1-listpip` (commit 7100bb3b); I checked. Not read: `DRAFT_*.md`, other reviews.

## Remarks

**CF-1 [important]. N5-d cannot be recorded as passed in any form that claims a property of code. Carry it as two
definition rows.** *Location:* §3.2 (N5-d), §6.1.
*Problem.* The row is routed F as "a property of the code", but no code exists at the tag. The protocol's phase-1 stop
needs a passed test for every assumption. "Specification accepted, conformance pending" (option (i)) is a pending
status under another name. Also, one row covers two independent pieces: the subset closure (used only by C2) and
PathSearch (used only by SP-1). Owner choice 3 may drop PathSearch, and the two may be implemented at different tags.
*Why it matters.* As written, phase 1 cannot close, and C2 is tied to PathSearch for no reason.
*Fix.*
1. Split: **N5-d1 (closure)**, used by C2; **N5-d2 (PathSearch)**, used by SP-1.
2. Write each as a **definition of the reported object**, not as a claim about an implementation. Example for N5-d1:
   "The method of Theorem C2 is the final run followed by check (H): for each candidate $\hat S$ with (H1) and (H2),
   every subset of $\hat S$ joins the scored set; $\widehat{\mathrm{HPM}}$, $\mathcal T$ and the list outputs are those of
   the enlarged set." Test: Route F, by construction (as L-26, "definition of the reported best model"). Conformance
   cell: "**No: not implemented at `method-v3.1.1-listpip`**", stated plainly in the theorem, as L-11 does for exact
   arithmetic. A definition can pass; a conformance claim cannot.
3. Print a label with C2(closure part) and SP-1: "statement about the augmented method; no released engine implements it".
4. Move the six implementation items and the four checks of §3.2 to a **release gate** (not a ledger status): no fit is
   called certified, and no paper sentence says the engine runs (H) or PathSearch, before that gate passes.
5. Record in the gate that under owner choice 2(i) the engine changes, so the conformance of L-13 and L-22 to L-27
   (read "at tag method-v3.1.1-listpip") must be re-read at the new tag. The row texts do not change, so no REVISIT;
   but the evidence is tag-specific. Under choice 2(ii) (post-processing) the Theorem 4 rows are untouched. For the
   theory record 2(ii) is the cleaner choice.
This is option (ii) of §6.1 in substance, with a form that lets phase 1 close honestly. The owner should confirm that a
theorem about a not-yet-implemented step is acceptable at signature.

**CF-2 [important]. The N5-d specification is not yet exact in four places.** *Location:* §3.2, row text and items 2–3.
1. *Candidates of (H).* The row and item 3 never fix the list of $\hat S$; "default: …" is only in §2.2. A conformance
   read needs a definite list. Fix: "exactly these candidates, fixed before any score of check (H) is made: the best
   scored model at that time; the returned model of the final local search; the returned model of LS0. Each is tested."
   Also: the row says each search is "a deterministic function of the data and of the scored set". The search endpoints
   are not functions of the scored set. Write "of the data and of the run's outputs at the time it runs".
2. *Path length.* Item 2 says "stop after $K$ additions" without saying which $K$. SP-1 needs the path to reach
   $\min(p,k'_{\rm fix})$ steps. Fix: name it ($K$ of $\Omega$, as in T5U §3.1), state the number of exact scores
   (at most $K(K+1)/2$), and tie SP-1 to it in the row.
3. *Ranking statistic.* "$|t|$-statistic" is not defined. Define it without a variance estimate, so the order exists
   on every data set: $|\hat\beta_j|\big/\sqrt{(G_F^{-1})_{jj}}$, equivalently $|x_j^\top(I-P_{F\setminus j})y|/\lVert(I-P_{F\setminus j})x_j\rVert$.
   This is also the quantity the ranking step of §4.7 bounds.
4. *Eligibility.* "Nonzero residualised column" is exact only under I1. Say that the row is "given I1" and name the
   numerical rule the code will use (the engine's existing rank rule), so the later read has a line to check.
Two smaller additions to the checks: (a) in post-processing mode, re-scoring every stored model must reproduce its
stored $F$ bit for bit (same standardisation, same scorer); (b) item 1 should list which outputs **may** change
(`hpm`, `hpm_F`, provenance, `near_ties`, top store, list fields, flags; under choice 2(i) with PathSearch before the
final local search also `local_search`, `hpm_before_local`, E3, LS0 fields), and state that stream positions do not.

**CF-3 [important]. Split Theorem C2: its core needs neither N5-d, nor $C_{\rm sel}$, nor Theorem 2.** *Location:* §2.2, §4.5–4.6.
*Problem.* §4.5 says Lemma C does not use Theorem 2, $C_{\rm sel}$ or the sampler. But C2 is stated as one claim that
depends on the OPEN row N5-d and on (IN).
*Why it matters.* The part that can be signed now is hidden behind the part that cannot.
*Fix.* State two parts.
- **C2(i) (containment).** Under A1–A4, A6, the floor of A7′(a) on the window $u$ (not $\max\{j_0,u\}$), and A7′(b)
  with $\varphi\,C_\beta>\sqrt{2u}+\sqrt2$: with probability tending to one **no** $S\in\Omega$ with $|S|\le u$ and
  $S\not\supseteq S_0$ is add-stationary. So $P^*(\text{(H) passes at some }\hat S\not\supseteq S_0)\to0$. This is a
  statement about the posterior only. It needs no A5, no $C_{\rm sel}$ and no engine row. It also gives note (ii)
  directly (the displayed statement of C2 does not).
- **Engine reading of C2(i), available at the current tag.** A search that ends with `no_improvement` at a model $C$
  has scored every feasible single addition to $C$ and found none strictly better. I read this:
  `cpp/v3_engine.h:394–399` (every flip is scanned; an addition is skipped only when $|C|\ge K$), `:407–415`
  (termination only when the best neighbour does not exceed $F(C)$); $F=\log\varpi+\log m$, so the comparison is the
  one of (H2). Make it a small NEW Route-F row (say N5-f), conformance Yes given I1. Then, for the shipped engine: a
  `no_improvement` endpoint of size at most $u$ contains $S_0$ with probability tending to one.
- **C2(ii) (best model).** Add the closure (N5-d1), the window $\max\{j_0,u\}$, $C_\beta>C_{\rm sel}$ and (IN): then
  $\hat H=S_0$. Only this part carries the label of CF-1.
The window row A7′$^u$(a) is then used by C2(i) on the window $u$ alone, and it is new only when $u>j_0$, as now.

**CF-4 [minor]. Sharpness is over-claimed.** *Location:* §0(a) ("cannot be lowered"), §2.2 note (i) ("is needed and
cannot be dropped"), §5 ("The term $\sqrt2$ … is exact").
The counterexample is correct (I re-derived the limit $\tfrac12(\varphi C_\beta)^2-1$ and the null limit $-1$, and the
hypotheses of Theorem 2(b) hold in it). It shows that Lemma C fails when $\varphi C_\beta<\sqrt2$, so the factor
$1/\varphi$ and the level $\sqrt2$ are necessary for any certificate based on add-stationarity. It does not show that
$\sqrt{2u}$ is needed: between $\sqrt2$ and $\sqrt{2u}+\sqrt2$ (1.41 to 7.07 at $u=16$) nothing is proved. The
$\sqrt{2u}$ comes from a union bound over $p^u$ null sets; for an orthogonal design the direction $h_{S,j}$ does not
depend on $S$ and the noise amplitude is $O_P(1)$. It also does not show that the conclusion of C2 fails (the text
says so at the end of §5, but note (i) does not). *Fix:* "Lemma C fails below $\sqrt2/\varphi$; whether the term
$\sqrt{2u}$ can be reduced is open."

**CF-5 [minor]. "At Theorem 2's own constant" needs one sentence of context.** *Location:* §2.2 note (i), §5 final statement.
The comparison holds because $C_{\rm sel}\ge45.25$ is a conservative proof constant (Theorem 2, note 1; failure is
proved only below $\sqrt2$). The structural fact is that the certificate needs $\varphi^2b_{\min}$ where selection
needs $\varphi\,b_{\min}$. If $C_{\rm sel}$ is later sharpened below $C_{\rm cert}/\varphi$, C2 becomes the binding
condition. *Fix:* add "this holds at the present value of $C_{\rm sel}$, which is not sharp". The max form of the
hypothesis is right and should stay.

**CF-6 [minor]. Align the two window rows with this round's citation record.** *Location:* §3.3.
The route is valid: both rows are implied by (4.5) of Zhang–Huang (W-1, VERIFIED, stronger), the route of the passed
rows L-07(a) and L-31. Three wording points from `CITE_VERIFY.md` ("New" 1–3) should enter the row text:
- W-1 gives the correlation floor only for centred predictors; say so (ours are centred).
- W-2 and W-3 are floors on **uncentred** Gram matrices; they are "same type", not "same form", and no floor transfers.
- "All three cited conditions are stronger than ours" is not right for W-2: its window is $Ks^*$ with the paper's own
  $K$, and $k'_{\rm fix}\approx1{,}181\,s$ at S1's values is not shown to be within it. Write "W-1 and W-3 cover the
  window; W-2 backs the type only".
For readability of A7⁺(a), add one line: when $p\le k'_1$ the row is the floor $\lambda_{\min}\{\operatorname{Corr}(x)\}\ge\varphi^2$
for the whole predictor vector.

**CF-7 [minor]. Lemma D: two points for phase 2.** *Location:* §4.4, §7 (V-2).
The sketch is sound and I agree with each step (A4 for single predictors is enough; products need no independence;
fixed window, so entrywise control is enough). (a) Exercise 2.7.10 is an exercise in the edition read; use the
verifier's two-line centring step. (b) Add to the conclusion what (C.3) uses silently: every column of $S_0$ is
retained and $S_0\in\Omega$ for large $n$. The comparison for the equicorrelated arm rests on Lemma D only for
$(s,A)$ with $C_{\rm sel}<56.6$ (at $A=1$: $s\le2$).

**CF-8 [minor]. SP-0 is an event statement except for $s_0=1$.** *Location:* §2.4.
The partition depends on the data. "If $S_0$ lies inside one block" is an event whose probability no row controls.
*Fix:* "On the event that $S_0$ lies inside one block, $S_0\in\mathcal S$. For $s_0=1$ this event is the retention of
one column, so (SP) holds." (Blocks have at most $B\le16$ predictors, so the event needs $s_0\le16$.)

**CF-9 [minor]. Conformance reads: small corrections; all four rows confirmed.** *Location:* §3.2.
- N5-a: "every offer to the best-model record is also an offer to the store" has one exception,
  `cpp/v3_core.cpp:502` (`offer_hpm` alone, numerical-failure branch; never a completed fit). Say so. Also close the
  cache argument: one cache insertion makes no ledger event, the centre of the final local search
  (`cpp/v3_engine.h:382` with `emit_centre=false`, called at `cpp/v3_core.cpp:456`); the centre is the current best
  model, already offered.
- N5-e: `v3_setup.R:65–67` should read `66–70`. Add `cpp/v3_core.cpp:145–146, 274`: `check_B` rejects every $B$ outside
  $1..16$ in C++, so the bound holds for every setup, not only the production one.
- N5-c: "Used in … the last clause of the large-sample reading of T(3)" points to nothing: that reading (§2.1) has no
  best-model clause. Either add the clause there or write "Corollary V only".

**CF-10 [minor]. Corollary V: keep remarks apart from the statement.** *Location:* §2.5, last paragraph.
The two implications take (V½) and (V0) as hypotheses only, as required. The sentence on total-variation convergence
cites `phase1/round1/MERGED.md`, Proposition 5.4(1), a superseded file that is not an input of this round. Mark it
"remark, not used" or remove it. The three sufficient conditions follow from T(2), T(3) and Theorem 4 part 2; label
them "sufficient conditions, not assumed".

**CF-11 [minor]. Slips.** §0(a): $9.35/0.5=18.70$, not $18.72$. §2.2 note (ii): "the theorem says" should be "Lemma C
gives" (see CF-3).

## Checked and found correct

- **(C.1)** Re-derived: prior ratio $(k+1)/(2p-1-k)$; both Schur complements; $Q_S$ as the minimum of the stated
  quadratic; $\Delta_j=(x_j^\top B_Sy)^2/\{(1+\tfrac1n)c_j+\tfrac1n\}$. **(C.2)** $c_j\le a_j$, price
  $\le\log(2p)+\tfrac12\log(n+1)$ on every data set.
- **(C.3)–(C.10)** Units, the good event (count $s2^s(u+1)p^u$, failure probability $2/\log n$,
  $\tau_n^2\le(2u+o(1))\ell_n$), the denominator, the numerator, bounds (A1) and (A2), both cases. The margin is
  $\tfrac12(\varphi C_\beta-\sqrt{2u})^2-1$, positive exactly when $\varphi C_\beta>\sqrt{2u}+\sqrt2$. A6 is needed
  (it bounds $\lVert\tilde y\rVert^2$); A5 is not.
- **Constants.** $C_{\rm sel}(1,1)=45.25$, $(2,1)=55.43$, $(10,1)=106.13$, $(5,2)=111.39$ from the formula of Theorem 2.
  $C_{\rm cert}(12,16,20)=6.31,7.07,7.74$. S1: $14.14<45.25$. Equicorrelated: $10.0<45.25$. Both hold for every
  $(s,A)$, and for every cap up to $u=225$ (S1) and $u=467$ (equicorrelated), so owner choice 1 does not affect them.
- **Theorem T.** (FK) is Lemma 5 with Lemma 6(a),(c) of `THM4.md`. Parts 1–5 and the large-sample readings follow as
  sketched; I re-derived T(2) (the telescoping bound) and the count $(B+5)\delta_z$. **C1**, the converse of C2,
  **Corollary G**: correct.
- **SP-1.** $k_{\rm stage}=1{,}181$, $k'_{\rm fix}=11{,}810$, $C_{\rm path}\approx1.33\times10^4$ agree with the sketch
  and with T5U §3. Sketch level only.
- **Route F reads.** N5-a (`v3_ledger.h:35–57, 78, 89–113`; `v3_util.h:121–126`; `v3_core.cpp:358–362, 407–409, 427,
  510`; `v3_run.R:210, 219–220, 245–268`; `v3_fit.R:176`), N5-b (`v3_start.h:76–98`; `v3_core.cpp:372–387, 408`),
  N5-c (`v3_engine.h:89–101, 113–192, 286–292, 324–327`), N5-e (`v3_preprocess.R:22`; `v3_core.cpp:410`): conformance
  **Yes, given I1**, with the corrections of CF-9.
- **Use and tags.** Every listed row is used where stated. Twelve Theorem 4 rows as given, L-01 to L-07 as "uses",
  no CHANGES, no REVISIT. The only missing piece is the row proposed in CF-3.
