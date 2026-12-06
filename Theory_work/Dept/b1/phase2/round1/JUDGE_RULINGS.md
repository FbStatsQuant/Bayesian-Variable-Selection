IMPORTANT: 5  NITPICK: 11

# Corollary 2G (B1), phase 2, round 1: judge rulings

Judge, 2026-12-06. Read: `phase2/round1/MERGED.md` (dept/theory-b1 `1d80e26d`), `BRIEF_COUNCIL.md`, `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`, `phase1/PROPOSAL_FINAL.md`, the ledger on main `1e31c2b6`, and the cited passages of `wave2/M/PROOF.md`, `L-SCALE`, `L-SIZE`, `L-HELL`, `W3-DIST/lemmas/X.md` §4 and §7, `wave2/D/PROOF.md` §6, [P3] `lem:ongood`, `lem:onesup`, `lem:SvsSp`, and [LS] §0 and Thm S(a). Not read: `DRAFT_*.md`.

Counts are after merging duplicates. REJECT: 0. Each remark below was checked against the proof file and the cited input.

## Pause check

**No pause condition holds.** Round 1 of 4. No seat disputes the statement, and no seat reports a failing step of the mathematics or a counterexample. No experiment exists.

**Frozen text: unchanged.** I re-ran the comparison. §A of the proof equals §3 of `PROPOSAL_FINAL.md` line for line (79 lines against 79). The 16 statement cells of §B and Notes 3 and 5 equal the ledger on main `1e31c2b6`. The file pins main `45a9ef37`; the cells are the same at both commits. The provers re-pin the hash in the last round.

## Remarks

| Remark | Level | Edit | One-line reason |
|---|---|---|---|
| CF-1, CN-1, CA-4 | **IMPORTANT** | J7-1 | Confirmed: §5.1 opens "Assume (FG)" and the file never defines (FG). Proposition 5.1(a) carries two of the three families. |
| CA-1, CN-3 | **IMPORTANT** | J7-2 | Confirmed: §0.2 and `wave2/M/PROOF.md` l.108–111 put the draw on the response scale, so the map is $\theta_j/\hat s_j$ and $v$; the lemma prints $s_y\theta_j/\hat s_j$ and $s_y^2v$. The cited formulas also cover only $p_{\rm ret}=p$, and the lemma claims the whole domain. |
| CN-2 | **IMPORTANT** | J7-3 | Confirmed: nothing forces $c_w\log n\ge s$, so $n_0(M)$ can lie where $\bar m_n$ is not defined. |
| CA-2, first part | **IMPORTANT** | J7-3 | Confirmed: for $\log n<M_{0\star}$ the interval (2.1) is empty, so the definition of $n_{\rm I}$ imposes nothing there, while Lemma 2.1 and §3 use (a)–(c) at such $n$. |
| CA-3, CF-9 | **IMPORTANT** | J7-4 | Confirmed: [X] §4 is a bound at a level $t$ on events of the fixed-design core; (SZ) for the reference is not that statement. Remark 2 of the signed statement rests on it. The head sentence on Part II is false in the full-cap case. |
| CF-2 | **IMPORTANT** (raised from minor) | J7-5 | Confirmed: (U2) and (F$_\lambda$) rest on "the proof of a cited lemma goes through", and those lemmas assume the Gaussian model. This is not an input used as stated, and it is the one place where B1 touches a Gaussian hypothesis. |
| CA-2 second part, CF-3, CN-4 | NITPICK | N7-1 | Correct: (S2) claims $b>0$ without proof and §3.5 points to (E2′), which is not available at $t=\log n$. One line closes it. |
| CA-5, CN-5 | NITPICK | N7-2 | Correct: the identity does not send a negative multiple of $e_1$ to $\sqrt\ell\,e_1$. |
| CA-6, CF-8, CN-7 | NITPICK | N7-3 | Hoeffding is proved in the file (short), so no verifier record is needed. The density sentence of (2e) is completed. The weak law stays a named standard fact. |
| CA-7 | NITPICK | N7-4 | Correct: the $t_3$ sentence cites the proposal for an order it does not derive. Only the lower bound is needed. |
| CA-8 | NITPICK | N7-5 | Correct: two descriptions are wrong (§10 item 1, §3.1). |
| CF-4 | NITPICK | N7-6 | "About 240" is a reading. See the section below. |
| CF-5 | NITPICK | N7-7 | Correct: [DIST] Lemma H ends "(not line-checked.)"; the checked form is L-HELL@1.0. |
| CF-6, CN-8(b) | NITPICK | N7-8 | Correct: section numbers inside the frozen texts are the proposal's. |
| CF-7 | NITPICK | N7-9 | Correct: $L$, $A$, $e$ carry two meanings each inside one section. |
| CN-6 | NITPICK | N7-10 | Correct: Thm S(a) of [LS] (l.264) also concludes $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$; the proposition does not write it. |
| CN-8(a) | NITPICK | N7-11 | Correct: the quantifier over $s_0$ in $n_{\rm II}$ comes after quantities that depend on $s_0$. |

Accepted without an edit: CF's "not remarks" (the seven proof-level departures of §10 item 1 change no statement; the two routes for (S5) stay as they are); CA-6 and CF-8 on the block-inverse identity, interlacing and the Gram isometry (no record, no proof needed).

## Required fixes

Every fix is inside the proof file. None touches §A or a statement cell of §B.

**J7-1. Define (FG) in the proof file.** Location: §5, immediately before Proposition 5.1.
- Insert the definition of (FG) word for word from `PROPOSAL_FINAL.md` §2.3: from "**(FG) Gaussian-innovation candidates with a Gaussian-smoothed residual.**" to "$E[wU]=0$ and $EU^2=1$.", and the two sentences that follow ("The joint law of $(W,V)$ may change with $n$ within these bounds. The condition is on the **projection residual** $U$.").
- Add the pointer "(signed proposal, §2.3; a definition, not a ledger row)".
- In §5.1 say that $m$ is the length of $z_i$.
- §6, Remarks 5(b) and 5(c), and §B "Who uses what" point to this place.
- The manager verifies the copy by diff. No ledger step.

**J7-2. Lemma 4.2: the map of a draw and the retained columns.** Location: §4, proof of Lemma 4.2 (l.967–976).
1. Replace "$\beta_{{\rm draw},j}=s_y\theta_j/\hat s_j$ and variance $s_y^2v$" by: the draw $(\theta,v)$ is on the response scale (§0.2), so $\beta_{{\rm draw},j}=\theta_j/\hat s_j$ for $j\in S$, $\beta_{{\rm draw},j}=0$ otherwise, and the variance is $v$. Cite `wave2/M/PROOF.md` l.108–111 and L-SCALE §3 for this map.
2. Replace "for the standardised data" by the statistics actually used: $G_S$, $X_{c,S}^\top y_c$ and $\lVert y_c\rVert^2$, each a function of $n^{-1}X^\top CX$, $n^{-1}X^\top Cy$, $n^{-1}y^\top Cy$ and $\hat s$.
3. Cover $2\le p_{\rm ret}<p$. State the posterior on that part of the domain from its definition, with the exact location (the method run on the retained columns, with $p_{\rm ret}$ in the prior weights and in the cap; omitted columns have slope zero). The retained set is a function of $H_n$, so $\Psi_1,\Psi_2,\Psi_3$ are measurable on the whole domain. §0.2 and the cited lines of `wave2/M` describe $p_{\rm ret}=p$ only; say so.
4. Say in one sentence that $\Psi_i$ is the same function in the two experiments, which is what (K) needs.

**J7-3. The thresholds of Part I.** Location: §2.2 (definition of $n_{\rm I}$), Lemma 2.1, §0.2, §0.3, §2.8, §3.1.
1. Add to condition (a): $c_w\log n\ge s$. Keep $q\ge1$ for $s=0$. In §0.2 and §0.3 say that $\bar m_n$, hence $\Pi^w$, is defined only for such $n$ (the Setting), and that every statement of §§2–3 is for $n\ge n_{\rm I}$.
2. Separate the two kinds of condition. Conditions (a), (b), (c) are required for every $n\ge n_{\rm I}$, with $t$ replaced by $(\log n)^2$ in (b); they do not refer to (2.1). Conditions (d), (e), (f) are required for every $n\ge n_{\rm I}$ and every $t$ in (2.1).
3. Correct the parenthesis of Lemma 2.1 to match, and the phrase "only conditions (a)–(c) of §2.2 are used" in $n_{\rm II}$.
4. State the dependence: $n_0(M)$ and $n_{\rm II}$ depend on $c_w$ also through $e^{s/c_w}$. The signed statement already says that both depend on $c_w$.

**J7-4. Remark 2: the size bound for the reference, the bridge, and the full-cap case.** Location: §6 Remark 2; head note, point 2 (l.48–49); §8 (row "Remarks 1–5"); §9 (row "$\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$"); §10 item 5; §11.
1. *The reference.* State and prove, as a lemma of §6, that (SZ) holds for $G_n$ under A9″, A10 and the candidate A3–A6. Derive it from checked inputs with exact locations: the size tail of [X] §4 ($\pi(\lvert S\rvert>m_n(t))\le e^{-1.5t}$ on its event, with the formula for $m_n(t)$), and [D] §6, Steps 1, 4 and 5, for the unit-noise reduction, the design events and their probability. Take $t=DM'\log n$ with a fixed $D$; show that $t$ is in the admissible range, that $m_n(t)\le C_{\rm sz}M'\log n$ for $p\le n^A$, and that the two probabilities are at most $n^{-M'}$ for large $n$. A checked shared item may be used instead (the signed §2.5 names T02(i♯); the shared form is L-SIZE-S@1.0), with its exact item and the line that turns it into (SZ).
2. *The bridge.* Replace "with a cap $\bar m_n\ge(C_{\rm sz}/\eta)M'\log n$ the bridge then carries Part I to $\Pi$" by the exact statement and its proof. For (i): the level $M'$ at which the two posterior masses and the two failure probabilities add to at most $n^{-c_HM}$ (a fixed $M'>c_HM$ works, with the slack in $5n^{-4c_HM}$ and $10n^{-4c_HM}$ of §2.8). For (ii): $M'=1$, since $n^{-1}\le r_{n,\varkappa}$. The signed §2.5 writes $M'=\max\{1,c_HM\}$; list the strict inequality in §10 item 1 as a proof-level detail. §2.5 is not part of the statement of §3.
3. *The full-cap case.* Replace head point 2 by a true sentence, for example: "*Theorem 5's bridge does not chain to Part I, except in the full-cap case.* Part I is about $\Pi^w$. When $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$ (possible only when $p\le c_w\log n$), $\Pi^w=\Pi$ and Part I is a statement about the method's posterior. Otherwise the engine does not compute $\Pi^w$, and Part I reaches $\Pi$ only through the bridge of Remark 2, whose size bound is known under A9′ and under (K) only. Theorem 5 takes $\Pi$ as its input." Make the last sentence of Remark 2 agree. Add CA's example to Remark 2 in one sentence: $p=\bar m_n=2$, independent standard Gaussian candidates, an independent fair-sign residual; then $\Pi^w=\Pi$, Part I applies with $K=\varkappa=1$, and (K) fails by (L1).
4. If the derivation of point 1 does not close from checked inputs, stop and report to the manager. Remark 2 of the signed statement says the bound is known under A9′, so that would be a phase-1 matter. I expect it to close.

**J7-5. No step may rest on "the proof of a cited lemma goes through".** Location: §3.2 ((F$_\lambda$), (S5) first line, (S6)), §3.3 (Lemma 3.2, the $\rho_n$ arithmetic), §3.4 ((U1), (U2)), §8.
1. Write the proof of (U2) in the file, in the symbols of §3: the bound $2b+Q_S\le E_n+V_S$ (from (D1) with the floor $N\varphi_0^2\ge1$, both for $S=\emptyset$ and $S\ne\emptyset$), and the ratio bound with $\min(V_S/8,n/5)$ (prior (D3), determinant (D2), quadratic forms (D5), the bounds on $E_n$). About fifteen lines.
2. Write the Rayleigh-quotient computation of (F$_\lambda$) with $j_0^\varkappa$ and $s+j_*\le q$, and the two lines of (U1) from (D1)–(D3).
3. Write the one-line arithmetic behind $\nu\frac n{n+1}\frac{\eta_n\lVert y_c\rVert^2}{N/2}\le\rho_n$ in Lemma 3.2, the line $2s_0+3x_G\le C_*\log n$ in (S5), and the three facts used for (S6).
4. Sweep §§2–3 for the same pattern. Rule for the file: an item of another file is used only as stated and under its stated hypotheses; a step taken from inside another proof is written out here.
5. §8: (U2), (F$_\lambda$), (U1) become "proved here, following [P3] `lem:ongood`(c), `lem:SvsSp`; L-FLOOR Step 3; [T03R] (C6)(a)".

**Nitpicks (apply; no fix-check needed beyond the manager's diff).**
- **N7-1.** Proof of Lemma 3.1, after (S3): "By (D1), $t_{S_0}\ge0$, so $\lVert y_c\rVert^2\ge Q_{S_0}\ge N(1-\tilde\delta_n)\ge N/2$ by (S3). Hence $s_y^2\ge\frac12$, the response is not constant, and $b=b_0s_y^2>0$." Move "$0<b$" to (S3) or refer (S2) to this line. §3.5: replace "(as in §2.8)" by "(by (S1) and $s_y^2\ge\frac12$, Lemma 3.1)". §8, U9–U10: add "(S3) with (D1) in §3".
- **N7-2.** §5.1: $R_\tau:=I$ if $\tau=\sqrt\ell\,e_1$ (including $\tau=0$); otherwise $R_\tau:=I-2uu^\top/\lVert u\rVert^2$ with $u=\tau-\sqrt\ell\,e_1$.
- **N7-3.** §5.4: prove Hoeffding's lemma and the inequality in the file (the tilted-variance or the convexity argument, then Chernoff; under ten lines). §5.7 (2e): add that $\int\psi\,p_\epsilon\to\int\psi\,d\mu_n$ because $\psi$ is bounded and uniformly continuous, and that the bound for continuous $\psi\ge0$ gives $\mu_n(O)\le C\lvert O\rvert$ for open $O$, hence for Borel sets by outer regularity, so $\mu_n$ has a density at most $C$. §10 item 3 and §11: Hoeffding is "proved in §5.4"; the law of large numbers is named "the weak law for i.i.d. variables with a finite mean" (used in §5.8 (L2)); in §7 say that Chebyshev suffices. No verifier record is required for any of these.
- **N7-4.** §5.7, "*Why a bounded density is not enough*": derive the lower bound. $P\{\sum U_i^2>2n\}\ge P\{\max_iU_i^2>2n\}\ge\frac12nP(U^2>2n)\ge c\,n^{-1/2}$ for large $n$, from $P(U^2>x)\ge c'x^{-3/2}$ for the standardised $t_3$ law; under the reference $\sum U_i^2\sim\chi^2_n$ and $P(\chi^2_n>2n)\le e^{-cn}$; the event is an event of $H_n$. Replace "is of order $n^{-1/2}$" by "is at least $c\,n^{-1/2}$", or prove both sides as CA-7 shows.
- **N7-5.** §10 item 1: "is shown to contain $\mathcal E^+_{\rm des}(q)$" becomes "is shown to be contained in $\mathcal E^+_{\rm des}(q)$ (Lemma E3(ii))". §3.1: "all tending to $0$" excludes $\upsilon_n$, which tends to $1$.
- **N7-6.** See "About 240".
- **N7-7.** (D8), §8, §11: cite L-HELL@1.0, (H-pop) in its general-target form and (H-id) (`Dept/wave2/shared/L-HELL.md`, DEFINITIVE v1.0), in place of [DIST] Lemma H. Keep the sentence that the identity is algebra from $y_i=x_i^\top\beta+\varepsilon_i$.
- **N7-8.** One line under the heading of §A and one under §B, outside the frozen text: section numbers inside the frozen texts are those of `phase1/PROPOSAL_FINAL.md`; here (K) is in §4, the bridge in §6 Remark 2, $C_*$ in §3.1 and $\delta_n$ in §2.2; "theorem file, §4.3" in Note 3 is `PROPOSAL_FINAL.md` §4.3.
- **N7-9.** Rename the free level $L$ of Lemma 3.3(c), Corollary 3.4, Lemma 3.5 and §3.5, the sets $(A,B)$ of Lemma PR, and the sign $e_i$ of §7, each to a symbol not used elsewhere. Extend the "Symbols" paragraph of §0 to the remaining double uses ($v$, $t$, $q$, $e$, $U$). No mathematics changes.
- **N7-10.** Proposition 4.3(ii), statement and proof: add "By (D7) item 4, $1-\mathrm{PIP}_j\le1-\Pi(S\supseteq J_n\mid D_n^{\mathcal C})$ for $j\in J_n$, so $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$)."
- **N7-11.** §3.1, $n_{\rm II}$: put "for every $1\le s_0\le s$" at the start, and write $\max_{1\le s_0\le s}\{(1+\iota_n(s_0))\,4\varkappa\,C_*(s_0)\}\le c'$.

## "About 240"

**Ruling: a reading, not a statement change.** All three seats agree, and I recomputed the numbers.

- The sentence opens "At $s_0=5$, $A=2$, $\varkappa=1.24$", so both values of $\varkappa\,C_*$ are at $\varkappa=1.24$. They are taken at the two windows named just before: $1.24\,C_*(5,2,626)=1.24\times3803.3=4716$ and $1.24\,C_*(5,2,26)=1.24\times193.9=240.4$. Read this way the sentence is true as signed.
- The other reading (the second number at $\varkappa=1$) would give $193.9$. The signed text does not say that.
- Nothing in the corollary depends on the number. It sits in an explanatory bullet, not in a hypothesis or a conclusion.

**How it is recorded.**
1. No edit to §A. The text stays as signed.
2. The reading note moves up: one sentence directly under §A, outside the frozen text, in addition to §10 item 4: "Reading note: in 'What $\varkappa>1$ costs', both values of $\varkappa\,C_*$ are at $\varkappa=1.24$; 'about 240' is $1.24\,C_*(5,2,26)$, the value at the unenlarged window. At $\varkappa=1$ the constant is $C_*(5,2,26)=193.9$."
3. It is not an erratum of the statement, because the statement is not wrong. It is an optional wording clarification for the signer. I record it here as **W-1**: "against about $240$" could read "against about $240$ at the window $j_0=26$ (about $194$ at $\varkappa=1$)". If the signer wants W-1, it is a change of statement text and goes through phase 1 as a one-sentence wording ruling. It is not made by the provers in phase 2, and it is not a condition of sign-off.
4. No ledger entry: the sentence is not an assumption.

## Ledger rulings

**No "Exact statement", Test, Evidence or Status changes. No theorem is marked REVISIT.**

**One row note: ACCEPT, write now.** It settles what "the theorem file" means in the B1 Tests once the proof file exists (CF-6, CN-8(b)).

**Row note** (next free number; Note 6 on main `1e31c2b6`):

> **Note 6 (pointers in the B1 Tests; B1 judge, phase 2 R1).** In the Tests of L-10, L-29, L-32, L-33 and L-43 and in Note 3, "the theorem file" is `Theory_work/Dept/b1/phase1/PROPOSAL_FINAL.md`, and the section numbers are its section numbers (§2.2, §2.3, §4.2, §4.3). The proof file of Corollary 2G has its own numbering and carries a crosswalk under its §A.

**Suggested change-log line:**

> 2026-12-06: B1 judge, phase 2 R1 (dept/theory-b1 ‹commit›): Note 6 added (pointers in the B1 Tests resolve to phase1/PROPOSAL_FINAL.md). No row text, Test, Evidence or Status changed.

‹commit› is the commit that adds this file.

**Users cells:** unchanged; "(B1, proposed)" stays until phase 2 is signed (my ruling `phase1/LEDGER_RULING_L07.md`).

## Safe-stop check (phase 2)

| Condition | Verdict |
|---|---|
| Every approved issue resolved | Does not hold: J7-1 to J7-5 are open |
| Every step complete; every lemma proved, an input, or a verified citation | Does not hold until J7-1, J7-4 and J7-5 are done |
| Statement unchanged from phase 1 | Holds (§A and the 16 cells verified) |
| Haiku ledger check | Open (end of phase) |
| Signature | Open |
| Pause conditions | None: round 1 of 4, no dispute about the truth of the statement, no experiment |

**Is any issue unfixable within the signed statement? No.**
- J7-1, J7-2, J7-3 and J7-5 are text and bookkeeping inside the proof. Each seat checked that the mathematics goes through once they are written. J7-3 moves two thresholds that the statement already lets depend on $c_w$.
- J7-4 is the one item that touches a sentence of the signed statement (Remark 2, "known under A9′ and under (K)"). I expect the derivation to close from [X] §4 and [D] §6. If it does not, the provers report at once (J7-4, point 4).
- "About 240" needs no change.

**Verdict: no safe stop in round 1; a round 2 is needed.** Round 2 is a fix-check of J7-1 to J7-5 by the three seats. The nitpicks are applied in the same revision and verified by the manager's diff. A new remark is admissible in round 2 only if it breaks the theorem.
