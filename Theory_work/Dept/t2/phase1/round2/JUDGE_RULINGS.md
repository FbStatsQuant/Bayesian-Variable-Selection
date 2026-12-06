IMPORTANT: 0  NITPICK: 4

# Theorem 2 + Corollary 1, phase 1, round 2: judge rulings (Judge2)

All five required fixes are resolved. The two remarks of CA and the three observations of CF are nitpicks (N2-1 … N2-4, after merging one duplicate). No round 3 is needed.

Read: `round2/MERGED.md` in full, the three fix-checks, `round1/JUDGE_RULINGS.md`, the ledger at main `91f0a385` (rows L-01 … L-07 as written from round 1), [PF] Step 6, `C_expectation.md` (statement, Lemmas C1, C2, proof), `EXPERIMENT_PLAN.md` §2.1–§2.3. Recomputed by me: every figure named in CA2-1, CA2-2 and CF's observations.

**No pause condition holds.** Round 2 of 5. Nobody disputes that the statement is true; no council member reports a theorem-breaking issue and I found none. No Empirical route exists.

One correction of my own round-1 text: I wrote "at least 86 at $p=10^6$" (ledger Note 2, J1-5 item 4) and "$c_{\max}\le7.70$" (J1-5 item 3) from rounded table entries. The exact values are $85.71$ and $7.7038$. The provers' "$G\ge85$" and "$c_{\max}\le7.71$" are right, and Note 2 is corrected below.

## J1 items

| Item | Ruling | Checked in `round2/MERGED.md` |
|---|---|---|
| J1-1 | **RESOLVED** | All eight sub-items. Two regimes with $\log p\le\log(p\sqrt n)\le(1+\tfrac1{2a})\log p$ (§2.3 L-07(b)(i), §4.2). Narisetty–He Remark 5 is gone from §2.3 and §4.2; §6 row 3 marks it not cited. Item 6 is core; the core list reads "L-07(b): 4, 5, 6, 7; item 3 for the two-term rate". Rossell's (9) has $\gg$. The necessity sentence has its four qualifiers. Item 18 is out of §4.2 and corrected in §6. Item 14: §2.2.3, and Corollary 2 is listed as stronger in rate. Item 12: *Statistica Sinica*. Item 1(d): "same type, not nested". Header and §6: "All 18 items: VERIFIED", with the version read. |
| J1-2 | **RESOLVED** | §2.1 last row and §2.3: route Literature, core item 15(b), supporting item 2. Both precisions are stated (a fact about Song and Liang's proofs; raw coefficients with fixed $\sigma^*$). "Fundamental (it defines the corollary)" is deleted. The tag is unchanged and cites Note 1 on L-07. |
| J1-3 | **RESOLVED** | §3.1. Row A7′(b) has the three sentences as ruled. Row A7′(a) limits (B2), (C3), (C6)(b), (C7) to at most $j_0$ nulls and adds the use at $J=\emptyset$ in the size tail. A4 is two rows; "only" covers the sub-Gaussian clause. Every row lists Step 6. I opened the new pointers into `C_expectation.md` (Lemma C1 uses (E), (F$_0$); Lemma C2 the data-free $b_-$; the proof uses (C5), (C8), (C10)); they are right. |
| J1-4 | **RESOLVED** | §1.1 defines "has a defined posterior". §1.2 (a), last sentence, and §1.2 (b) are my texts word for word. The Markov sentence is note 7 with its onset. Note 3 has the row condition and the sentence for $s_0=p$ or $s_0=K$. Note 5 has the domain phrase. §1.3 is unchanged; note 8 says what Corollary 1 inherits. §1.5 lists Δ0–Δ3; §0 says four proposals and "two-sided … at rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$". |
| J1-5 | **RESOLVED** | The four fixes are made as ruled: the Reading sentence is mine and "just above the necessary side $\sqrt2$" is deleted; the S2 bullet uses the two real pairings (43.2 and 38.3; 39 and 49; 2.61 and 2.56); "Part (a) is not reached either" covers S1, S2 and every cell of the $p\ge10^4$ plan, with the unit variances confirmed from the plan (§2.2 header "law of x (unit variances)", §2.1 $\sigma_*=1$; I read both); §0 names S2. CA's two points are qualifications of numbers outside these four fixes; they are ruled below. |

§2.2 equals ledger rows L-01 … L-07 at main `91f0a385` (all three council members confirm; unchanged from round 1, which I compared by script).

## Remarks and observations

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CA2-1 | minor | NITPICK | N2-1 | Correct, recomputed: at $(n,p,s_0)=(1000,10^6,5)$, $C_{\rm sel}t_{n,p}=14.64$, so $G=48.8$ (strong) and $81.3$ (weak) with $\varphi=0.5$. "$G\ge85$ at $p=10^6$" holds on the tabulated rows $n=200,400$ only. The conclusion stands: (b) is reached in no cell. It does not break the theorem and touches no assumption, so it is not a round-3 item; the line must still be made exact. |
| CF, observation 2 | — | NITPICK | N2-1 | Same number. Correct: the smallest tabulated gap is $85.71$, so Note 2 may not say "at least 86". Corrected below. |
| CA2-2 | minor | NITPICK | N2-2 | Correct, recomputed: $C_{\rm sel}(5,A_n)=102.6972$ at $(50,1000)$, below the printed bound $102.7$. The comparison is $2.61$ against more than $102$, so nothing depends on it. |
| CF, observation 3 | — | NITPICK | N2-3 | Correct: the plan has an optional MIS arm at $p=10^4$ (§2.2) that §4.5 does not name. It is misspecified, so it is outside Theorem 2; its effects are at most 1 and the omitted variable raises the noise variance, so the bound holds for it too. |
| CF, observation 1 | — | NITPICK | N2-4 | Correct, no change: $7.7038$ is the largest S1 value, so "$c_{\max}\le7.71$" is right and my "$7.70$" was the rounded entry. |

Edits for the final phase-1 file. They change no statement, assumption, route or use-map entry, so they need no council round:

- **N2-1.** §0, last bullet: "and 86 to 220 at $p=10^6$ (rounded, with $\varphi=0.5$)" becomes "and 86 to 220 at $p=10^6$ on the tabulated rows $n=200$ and $400$ (rounded, with $\varphi=0.5$)". §4.5, first bullet of "What follows": "$G\ge85$ at $p=10^6$" becomes "$G\ge85$ at $p=10^6$ on the tabulated rows $n=200$ and $400$", and one sentence is added after the parenthesis: "At the conditional $n=1000$ cell the same formula gives $G\approx49$ (strong) and $81$ (weak); in every other cell of the plan (b) is not reached because the strong set is empty (next bullet)."
- **N2-2.** §4.5, S2 line of "Part (a) is not reached either": "against $C_{\rm sel}\ge102.7$" becomes "against $C_{\rm sel}>102.69$".
- **N2-3** (optional). §4.5, plan list: add "and the optional MIS arm, which is misspecified and outside Theorem 2".
- **N2-4.** No edit.

## Ledger rulings

| Row | Ruling | Exact status | Exact text changes |
|---|---|---|---|
| L-01 … L-06 | **stay passed** | passed | none. Test and Evidence as written at main `91f0a385`; I read them and they are my round-1 texts. |
| L-07 (A7′), parts (a) and (b) | **passed** (J1-1 and J1-2 resolved) | passed | Test: unchanged. Evidence: append "; T2 phase 1 R2 JUDGE_RULINGS.md (dept/theory-t2 ‹commit›)", where ‹commit› is the commit that adds this file. Note 1: unchanged. Note 2: replaced by the text below. |

**Note 2 on L-07, exact text (replaces the round-1 text):**

> **Note 2 (scope).** The range $C_\beta>C_{\rm sel}(s,A)\ge45.25$ required by Theorem 2 is a proof constant and is not sharp. No simulated or planned cell satisfies (b) with such a $C_\beta$. On the tabulated cells the shortfall is a factor of at least 43 in S1 and at least 85 at $p=10^6$ with $n=200$ and $400$ (both with $\varphi=0.5$), and at least 39 in S2 before $\varphi$. In every cell of S1, S2 and the $p\ge10^4$ plan the largest effect is below the threshold ($c_{\max}\le7.99<45.25$), so the strong set $J_n$ of Theorem 2(a) is empty. The simulations are not instances of Theorem 2.

No row text (the "Exact statement" column) changes, so no theorem is marked REVISIT. Suggested change-log line: "Theorem 2 judge, phase 1 R2 (dept/theory-t2 ‹commit›): L-07 passed; Note 2 on L-07 corrected (85 on the tabulated rows; scope stated for all cells). No row text changed."

## Phase-1 safe stop

| Condition (protocol, "Safe stop", phase 1) | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Holds.** J1-1 … J1-5 resolved. |
| Nothing theorem-breaking in the last round | **Holds.** None reported by the council; none found by me. |
| Every assumption has a passed test recorded in the ledger | **Holds once the manager writes this ruling**: L-01 … L-06 are passed on main; L-07 becomes passed. The hypothesis of Corollary 1 is carried as Note 1 on L-07, with its test. |
| The sketch uses every assumption | **Holds.** §3.1 gives a use with file, step and lines for A1, A2, A3, both clauses of A4, A5, A6, A7′(a) and A7′(b); Corollary 1's hypothesis is used in [PF] Step 5. |
| The Haiku ledger check is clean | Open; it comes after this ruling. |
| The owner approves | Open. |

N2-1 and N2-2 should be in the file that goes to the Haiku check and to the owner. Neither is a condition of the safe stop.

For the owner at approval, unchanged from round 1: Δ2 strengthens the locked statement; L-07(b) passes on form and rate only, and no simulated or planned cell reaches the constant of the theorem (Note 2).

## Phase 2

**Phase 2 is needed.** The protocol asks for it for every theorem, and Δ2 adds a conclusion whose proof has not been checked under this protocol. It starts only after the owner approves phase 1. The statement and the assumptions are frozen as §1.1–§1.3 and §2.2 of the final phase-1 file; any change goes back through phase 1.

Exact scope:

1. **Unchanged parts: a proof-matches check.** Theorem 2(a), the $O_P$ and PIP claims of (b), and Corollary 1 against [PF] Steps 0–5 with `L-FLOOR.md`, `L-SCORE.md`, `L-POST.md`, `L-RAND.md` (U) and `L-T03sharp.md`.
   - Δ0: the posterior of §1.1 against `L-SCORE.md` Setting, (1)(a), (2)(a).
   - Δ1: $C_*(k,A)$, $c_0$, $C_{\rm sel}$ against [T03R] (C10) and `P3/STATEMENT.md:21`.
   - Δ3: "defined posterior" against the proof domain $\mathcal D_n$; the $J_n=\emptyset$ sentence and the PIP inequality against [PF] Step 4; the wording of Corollary 1 against [PF] Step 5.
2. **Δ2: the proof of this part, in full.**
   - The expectation bound: [PF] Step 6 (1)–(3) and Prop. ER case (i) (`C_expectation.md`: statement, Lemmas C1 and C2, proof), with its hypotheses G, (E), (F$_0$), (F$_\lambda$), (F$_w$), BM($c$) matched on $\mathcal A_n$; $C_E=C^\circ+1$ and $n_E=\max\{n'',n_{A,L}\}$; dependence on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ only; the loss 1 off the domain.
   - $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n$: Markov at $\tfrac12$ and `L-POST.md` 2.
   - The notes that rest on Δ2: note 7 (Markov with its onset), note 3 (the lower-bound line from Prop. LB on $\mathcal A_n$, with the row condition), note 5 (the rule "$\mathrm{PIP}_j>q$"), note 8 (what Corollary 1 inherits).
3. **Status of every lemma used** (protocol: proved, an input from another theorem, or a verified citation). The phase-2 file must class each of: [T03R] / `L-T03sharp.md`, `L-RAND.md` (U), B1, B2-core and B2, `BRIDGE.md` Lemma BS, Prop. ER, Prop. LB, and the [P1]/[P3] lemmas they cite. All are department results with earlier check records, none is a literature citation; the phase-2 council and judge rule whether each record stands or the lemma is written out.

Out of scope: O-2, O-3, O-9, the null model, and any sharpening of $C_{\rm sel}$.
