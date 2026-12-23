IMPORTANT: 0  NITPICK: 6

# Theorem 3 (misspecification) and Corollary 2 (many candidates), phase 2, round 1: judge rulings

**No fix touches the signed statement. Nothing goes back to phase 1. No round 2 is needed: phase 2 is at a safe
stop on the judge's side, once the final file is written with the edits below and the Haiku check is clean.**

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop". Branch
`dept/theory-t3` at `63fe9290`; `phase2/round1/MERGED.md` at `86919658`, the text the council read. Signed files
and ledger on main `c494e06d`.
Read: `BRIEF_PROVERS.md`, `BRIEF_COUNCIL.md`, `REVIEW_CA.md`, `REVIEW_CF.md`, `REVIEW_CN.md`; of `MERGED.md` the
header, Part M, C.0–C.14, D.1 from (4a), D.2, D.3 and Parts E to H in full, Parts A, B and I by script. Signed
inputs: `Dept/t2/THM2.md` (§1.1, §1.2), `Dept/t1/THM1.md` (Part A §1.3), `Dept/cor3/COR3.md` (Proposition SH; the
pointers to this corollary), `Dept/b1/COR2G.md` (Part II, Remarks 1 and 4), [LS] v1.2, ledger Note 7. Not read: the
two drafts.

**What I checked myself.**
- **Frozen text, by script.** Part A equals §1.1–§1.5 of `phase1/PROPOSAL_FINAL.md` character for character (211
  lines; file hash `adebb9eb8ee0307a`). The row L-08 in §1.2 and the nine rows of Part B equal the "Exact
  statement" cells on main; all ten have status "passed". Corollary 2(i), "Then" … "only the constants.", equals
  `THM1.md` on main. The text of [P1F] §7 is inside Part I, unchanged. The hashes of [T1F], [T2], [LS] v1.2, [PM]
  and [C3] in the header are right.
- **Theorem 3, read step by step.** C.6: the ratio $\varrho_n(S)$ and (C.4). C.7: Lemma H, the bound on
  $E_x\Delta^2$, and (C.6a), whose right side does not involve $\epsilon$. Lemma L: A8(b) enters there and nowhere
  else, coordinate by coordinate. C.8: the exact gain (C.9), the bound on $Q_T-Q_S$, and (C.10) with
  $-\tfrac d2\log(n+1)$ against $C_{1,P}\log\log n$. I found no failing step. The events $\Omega_0$ and
  $\Omega_0\cap\Omega_1$ are fixed before $\epsilon$, $S$ and $n$.
- **Corollary 2.** C.11 cites [T1F] and [LS] v1.2 only. C.12 restates Theorem 2 as signed. C.13 applies it to the
  candidate problem; the transfer line (O-11) is right once the loss is a Borel function (N1 below).
- **CA-1's path.** With $n\ge4$, a non-constant response, two non-constant columns and a third column $tz$: for
  $t>0$ the standardised third column does not depend on $t$, and at $t=0$ the column is dropped. So the model
  probabilities are not continuous on the whole set of data sets with a defined posterior. The sentence of C.0 is
  wrong as written; its conclusion (Borel functions) is right.
- **CA-2's example, in outline.** Fresh independent samples at each $n$ of two independent standard normal
  candidates and an independent standard normal response. $P\{(n-1)r_n^2\ge\tfrac32\log n\}$ is of order
  $n^{-7/8}/\sqrt{\log n}$, which is not summable; by independence over $n$ the event occurs infinitely often almost
  surely; on it the odds bound of D.1, item 3, gives $\pi(\{1\})/\pi(\emptyset)\ge\tfrac13$, so
  $\Pi(\emptyset\mid D_n)\le\tfrac34$. The remark is right.
- **CF-1 and CA-3's witness for A10.** With $p_n\to\infty$, equal correlation $\rho\in(0,1)$ and one active predictor
  with a fixed effect: every principal block of the correlation matrix has smallest eigenvalue $1-\rho$ (or 1 for a
  single predictor), so A5 and A7′(a) hold; A7′(b) holds from some index on because $t_{n,p}\to0$; the projected
  support has $p_n-1$ elements. Right.
- **Seed labels in the ledger, by script.** The users cells contain exactly "Thm D (density)", "Thm S(a)
  (inclusion)", "Thm S(b)", "Cor S1", "Cor M1 (many candidates)" and "Thm M (any law)", in rows L-01 … L-10. One
  other cell contains a seed label: the statement of L-07 ("Thm S note 5"), which is row text.

The three seats agree that the frozen text is unchanged, that every signed clause is proved, and that every lemma
is proved in the file, a signed input or a verified citation. No seat disputes that a statement is true.

## Remark table

| Remark | Ruling | Item | Reason |
|---|---|---|---|
| CA-1, CF-3, CN-1 (C.0: continuity on the whole set; Lemma R(d): the outer-probability parenthesis) | NITPICK, apply | N1 | Sustained in part; ruled below against HQ's convention. One sentence is false and one parenthesis proves less than it says. The conclusion stands, and the fix is three exact texts. |
| CA-2 (D.2, note 11: the almost-sure claim needs one sequence) | NITPICK, apply | N2 | True, with a valid example. It concerns commentary outside the signed statement, and one sentence closes it. |
| CF-1, CA-3 (Lemma R(e): the two examples) | NITPICK, apply | N3 | True: statement (e) says "from the full-model A1–A7′", and the example for A10 checks A2 only and needs $p_n\to\infty$. The signed note 7 says only "from A2", which is proved. |
| CF-2 ([C3] is cited twice) | NITPICK, apply | N4 | True. The second citation is a pointer in note 2, not an input. |
| CF-4 (C.9 has no entry for the "Distance" bullet) | NITPICK, apply | N5 | True: F.1 says every assertion of §1.1 is listed. |
| CN-2, and CF's aside (the letter $c$ in D.1 (4a)) | NITPICK, apply | N6 | Notation in commentary; two seats tripped on it. |

REJECT: none. Not adopted from CA-1: a written proof that the posterior is a Borel kernel, and the request to keep
the outer-probability convention for "any other event that needs it" in this file. HQ's ruling asks for neither.

**Ruling on CA-1 against HQ's measurability ruling.** HQ ruled for all five theorems: the paper states the
outer-probability convention once, in the setting, uses ordinary probability for measurable events, and has one
supplement remark that the events are Borel; no per-theorem measurability proof.
1. *So no measurability proof is owed in this file.* What is owed is that the one remark be true. The sentence of
   C.0 claims continuity where there is none. Corrected, it says: Borel on each of finitely many Borel cells, hence
   Borel. That is the remark HQ asks for, and no more.
2. *The transfer line (O-11) uses ordinary expectations.* The loss is a bounded Borel function of the candidate
   data, so $E^*\mathcal L_n(D_n^{\mathcal C})=\int\mathcal L_n\,dP'_n$ is the definition of the law $P'_n$. The
   parenthesis in Lemma R(d) offers outer probabilities for a set that might not be measurable; as CA says, that
   gives an inequality, not the equality. It is not needed, because every event and loss in the conclusions is
   Borel, and it is deleted. This matches HQ's ruling: ordinary probability for measurable events.
3. *Not important.* No step of a signed clause fails. The Borel property was claimed and is true; only the reason
   given for it was wrong. Two seats rated the same point minor. Theorem 3 uses no measurability beyond $\Omega_0$
   and $\Omega_1$.

Nothing theorem-breaking was raised in this round, by the council or by me.

## Required fixes

None for the provers in a new round. The six nitpicks are applied in the final file, with the texts below.

## Edits for the final file, `Theory_work/Dept/t3/THM3.md`

`THM3.md` = `phase2/round1/MERGED.md` (`dept/theory-t3` `86919658`) with the edits E0, E1 and N1 … N6 and no other.
No edit is inside Part A, Part B or the signed block of Part I. Texts in block quotes are exact.

**E0 (title, header, Part M).**
1. Title: "# Theorem 3 (misspecification) and Corollary 2 (many candidates): final proof (THM3)".
2. Replace the first paragraph (l.3–6, from "Prover-F, 2026-12-06." to "(these two are under `Dept/t3/`).") by:
   > **Status: Theorem 3 + Corollary 2, final proof; phase 2 safe stop on the judge's side (round 1 of 4; `phase2/round1/JUDGE_RULINGS.md`, `dept/theory-t3` ‹commit›). Awaiting the Haiku ledger check and the signature of HQ and its two advisers (HQ sign-off under owner delegation).** This file is `phase2/round1/MERGED.md` (`dept/theory-t3` `86919658`) with the edits of that ruling and no other. Records of the round (briefs, drafts, merge, council reviews, ruling): `phase2/round1/`; DRAFT_F and DRAFT_A are the two provers' drafts there. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Paths are relative to `Theory_work/` unless they start with `Docs/`, `Lean/`, `phase1/` or `phase2/` (these two are under `Dept/t3/`).
3. Remove Part M whole. In "What this file is", delete the sentence "Part M is the record of the merge." Where the
   text says "(Part M)" (F.5; H), write "(`phase2/round1/MERGED.md`, Part M)".

**E1 (G, open points).** G-4 becomes:
> **G-4. Owed at the final signature (not mathematics; `phase2/round1/JUDGE_RULINGS.md`, "Owed at the final signature").** The [LS] edit with its script comparison; the pointers in Corollary 3; the seed labels in the ledger's users cells; ledger Note 7 extended.

**N1 (C.0; Lemma R(d); C.13 Step 4).**
1. C.0, replace the paragraph "**Probabilities (HQ's convention, stated once).** …" by:
   > **Probabilities (HQ's convention, stated once).** Every posterior probability in this file is a Borel function of the data. The data sets split into finitely many Borel cells, one for each set of candidates that are constant in the sample and for a constant or non-constant response. On a cell with a defined posterior the retained candidates, the set of models and the prior are fixed; there the model probabilities are ratios of continuous functions ((I-2) below), and the posterior probability of a Borel set of draws given a model is an integral against the Gaussian and inverse-gamma laws of Lemma P, whose parameters are continuous in the data. Across cells they need not be continuous: a candidate that becomes constant in the sample is dropped, and the set of models changes. So a posterior probability, and a loss set to 1 where no posterior is defined, is a bounded Borel function of the data, and its $P^*$-mean is an ordinary expectation. All events are taken Borel, and $P^*$ of a Borel event is an ordinary probability. Where a set is not known to be measurable, $P^*$ of it is read as its outer probability. This is HQ's ruling for all five theorems (`Wave3/HQ_DECISIONS.md` on main: the outer-probability convention is stated once, in the setting, with one remark that the events are Borel; no per-theorem measurability proof). In Corollary 2 the events are those of Theorems 1 and 2.
2. C.10, Lemma R(d): replace from "So every event in those conclusions has the form" to the end of item (d),
   the parenthesis included, by:
   > So every event in those conclusions has the form $\{D_n^{\mathcal C}\in\mathcal B\}$ with $\mathcal B$ a Borel set of candidate data sets, and every loss is a bounded Borel function of $D_n^{\mathcal C}$ (C.0). Let $P'_n$ be the law of $D_n^{\mathcal C}$ under $P^*$; it is the law of $n$ i.i.d. copies of $(x',y)$. By the definition of the law of a random element, $P^*(D_n^{\mathcal C}\in\mathcal B)=P'_n(\mathcal B)$ and $E^*g(D_n^{\mathcal C})=\int g\,dP'_n$ for every bounded Borel $g$. These are ordinary probabilities and expectations; no outer probability is needed here.
3. C.13, Step 4, the transfer line: replace "So $\mathcal L_n(D_n^{\mathcal C})$ is a function of the candidate data
   alone, with values in $[0,1]$, and (Lemma R(d))" by "So $\mathcal L_n$ is a Borel function of the candidate data
   alone, with values in $[0,1]$ (C.0), and (Lemma R(d))". After the sentence that ends "its probability is at least
   $1-2C_Er_n$ on the same range of $n$." add:
   > For every tie rule this event contains the Borel event $\{\mathcal L_n(D_n^{\mathcal C})<\tfrac12\}$ ((I-4), item 2), whose probability is at least $1-2C_Er_n$ by the cross-check below. So the bound does not depend on the tie rule.

**N2 (D.2).** Replace the first sentence, "Let the law of $(x_{\mathcal C},y)$ and the candidate set be fixed,
$2\le|\mathcal C|<\infty$, and assume A9′.", by:
> Let the law of $(x_{\mathcal C},y)$ and the candidate set be fixed, $2\le|\mathcal C|<\infty$; let $(x_{\mathcal C,i},y_i)$, $i\ge1$, be one i.i.d. sequence from that law, with $D_n^{\mathcal C}$ its first $n$ pairs (the sampling clause of A8); and assume A9′. This is how "a fixed law" in note 11 is read. A9′ at each $n$ says that the $n$ pairs are i.i.d.; it does not say that the samples of different sizes come from one sequence, and Theorem 3 is a statement along one sequence.

The rest of D.2 is unchanged. Note 11 in Part A is not edited: it is commentary, and D.2 is its reading of record.
CA's example is recorded in this ruling, not in the file.

**N3 (C.10, Lemma R(e)).**
1. The example for A7′: "Let $(x_1,x_2,x_3)$ be jointly Gaussian" becomes "Let $(x_1,x_2,x_3)$ be centred jointly
   Gaussian", and "$\varepsilon\sim N(0,1)$" becomes "$\varepsilon\sim N(0,1)$ independent of $(x_1,x_2,x_3)$".
2. The paragraph "*A10 does not follow from A2* …": its first sentence becomes
   > *A10 does not follow from A2, nor from the full-model A1–A7′* (ledger Note 4 on L-10; the computation). Let $p=p_n\to\infty$ with $3\le p_n\le n^A$. Let $x_1,\dots,x_p$ be centred jointly Gaussian with unit variances and common correlation $\rho\in(0,1)$, $y=\beta^*_1x_1+\varepsilon$ with a fixed $\beta^*_1\ne0$ and $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$, and $\mathcal C=\{2,\dots,p\}$.

   The computation stays. Its last clause, "and $|S_0^{\mathcal C}|=p-1$ exceeds any fixed $s_{\mathcal C}$ once
   $p>s_{\mathcal C}+1$.", becomes:
   > and $|S_0^{\mathcal C}|=p_n-1\to\infty$, so A10 fails for every fixed $s_{\mathcal C}$. The full model satisfies A1–A7′: A2 with $s=1$; A3; A4 with $L=1$ (Gaussian); every principal block of the correlation matrix has smallest eigenvalue $1-\rho$, or 1 for a single predictor, so A5 holds with $c_\psi=1-\rho$ and A7′(a) with $\varphi^2=1-\rho$; A6 with $\bar\kappa=\beta_1^{*2}/\sigma_*^2$; A7′(b) with any fixed $C_\beta$ from some index on, because $b_1=|\beta^*_1|/\sigma_*$ is fixed and $t_{n,p}\to0$. A9′ holds for $\mathcal C$: the rows are jointly Gaussian, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual of the projection is normal, independent of the candidates, with positive variance.

**N4 (header; H).** Header, the line of [C3]: replace "Cited once, in D.3 (commentary), for Proposition SH. It is
not an input of Theorem 3 or of Corollary 2." by:
> Cited in D.3 (commentary), for Proposition SH, and in C.9, note 2, as a pointer to the hypothesis of Corollary 3 (I-b). It is not an input of Theorem 3 or of Corollary 2, and it is never cited for Corollary 2(i).

H, "Internal inputs": "[C3] Proposition SH (commentary only)" becomes "[C3] Proposition SH (commentary only) and,
as a pointer in C.9, note 2, the hypothesis of Corollary 3 (I-b)".

**N5 (C.9; H).** C.9, new bullet after the first one:
> - **§1.1, "Distance".** The affinity $\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ does not depend on the dominating measure: for two dominating measures pass to their sum; the two densities change by the same factor, and the integral does not change. "Song and Liang's squared distance divided by 2": their $d(f_1,f_2)^2=\iint(f_1^{1/2}-f_2^{1/2})^2=2d_H^2$ (record of Theorem 1, `Dept/t1/phase1/round1/CITE_VERIFY.md`, item 15, VERIFIED; restated in `phase1/round1/CITE_VERIFY.md`, V-1). It is the sentence of the signed Theorem 1 ([T1F] §1.1). No step of the proof uses it.

H, the row of Song and Liang: "Used in" gains "; the distance of §1.1 (their $d=\sqrt2\,d_H$)", and "Record" gains
"; Theorem 1 phase 1 R1 `CITE_VERIFY.md`, item 15". No citation is new: both are in verifier records.

**N6 (D.1 (4a)).** In the lemma "same type" and in the sentence after it, the scale constant is written $c_0$:
"then $Y$ has the law of $c_0U$ for some $c_0\in(0,\infty)$"; "along a subsequence $c_{n'}\to c_0\in(0,\infty)$, and by
Slutsky's lemma $c_{n'}X_{n'}\Rightarrow c_0U$"; "$Y$ has the law of $c_0U$, $c_0>0$, so $P(Y=0)=0$". The letter $c$
stays for the constant of the tail, in $\Lambda:=c^{1/a}Y$ and elsewhere.

## Ledger rulings

**None now.** No row text, Test, Evidence, Status or "Theorems using it" cell changes with this ruling. No NEW
row, no CHANGES, no REVISIT. The two ledger writes below are made at the final signature, not before.

## Owed at the final signature

‹commit› = the commit that carries this file on `dept/theory-t3`.

**1. [LS], lock v1.3, with its script comparison.**
- The manager copies from Part A of `THM3.md`, with the lock's labels: A8 (the parenthesis "(used only for exact
  support)" leaves (b), so the text equals ledger row L-08); Thm M (title, plain English, notes 1–5; (i)–(iii) and
  the paragraph on $f_0$ do not change); Cor M1 item (ii), the paragraph "Meaning of $O_P$", notes 6–9, and the
  plain English other than item (i). Item (i) and its plain English are already in v1.2 and do not change.
- The two parentheticals of the (math) block of Cor M1 move as signed: the inherited hypotheses to note 7, the
  $\sqrt2$ example to a note of Cor M1 marked as commentary (note 12 here). Keep that example under Cor M1: the
  signed Theorem 2, note 4, points to "[LS] Cor M1(ii)" for it, and `THM2.md` is not edited.
- **A point for HQ, not a gate.** The lock's Thm S still has its v1.1 text; the signed Theorem 2 (`THM2.md`) has
  more in (b): the expectation bound and the rate. In v1.3, Cor M1(ii)(b) will carry both, so with the label
  "Thm S" it would say more than the lock's own Thm S(b). Two ways out: align the lock's Thm S with the signed
  Theorem 2 in the same lock change (as v1.2 did for Thm D), or let Cor M1(ii) in the lock name the signed
  Theorem 2 instead of "Thm S". I recommend the first. If Thm S is aligned, keep the label "note (5)" on its
  paragraph "Meaning of $O_P$", so that the pointers of Corollary 3 stay valid.
- Record: `Dept/t3/LS_V13_DIFF.md`, old and new texts, as `Dept/t1/LS_V12_DIFF.md` does for v1.2. Script comparison:
  each changed span of the lock equals the signed text under the label substitutions (Thm D, Thm S, Thm M, Cor M1
  for Theorem 1, Theorem 2, Theorem 3, Corollary 2; equation numbers dropped). The judge checks the scope, as for
  v1.2.

**2. Corollary 3: pointers only.** The [LS] edit changes Thm M and Cor M1, so the rule in the header of `COR3.md`
fires again: REVISIT for citations and pins only. No edit inside its Part A (its signed statement) is needed:
- the header names the lock v1.3 and `Dept/t3/THM3.md` as the signed source of Theorem 3 and Corollary 2. This is
  the one edit that is due;
- "[LS] Thm S note 5" (Part A §1.3, and C.7) stays valid: Thm S and its note 5 do not change in v1.3. C.7 may add
  "that is, Corollary 2, 'Meaning of $O_P$'";
- "the example of [LS] Cor M1(ii)" (Part A §1.5, note 3, and C.9) stays valid if the lock keeps the example under
  Cor M1, as item 1 asks. C.9 may add "(note 12 of Corollary 2)".

Nothing that Corollary 3 consumes changes: Theorem 3(i)–(iii) is word for word the same, and the $O_P$ bound of
Corollary 2(ii)(b) is the same sentence with the same indices. The pass goes through the judge of Corollary 3 and
a Haiku check, as its last one did.

**3. The seed labels in the users cells (ruled now, written at the signature).** With Theorem 3 + Corollary 2
signed, all five results of the lock are signed, so the pass recommended at the Theorem 1 signature can be made.
In the "Theorems using it" column only, in every row where they occur, by script:

| Seed label | Becomes |
|---|---|
| Thm D (density) | Theorem 1 (density) |
| Thm S(a) (inclusion) | Theorem 2(a) (inclusion) |
| Thm S(b) | Theorem 2(b) |
| Cor S1 | Corollary 1 |
| Thm M (any law) | Theorem 3 (any law) |
| Cor M1 (many candidates) | Corollary 2 (many candidates) |

Qualifiers and marks stay as they are. No other column is touched: the statement of L-07 keeps "Thm S note 5",
and Tests, Evidence, notes and the change log keep their labels. This is bookkeeping: no row change, no REVISIT.
It is not a gate for the signature; if time is short it may follow the merge. Change-log line:
> 2026-12-07: Theorem 3 + Corollary 2 SIGNED (HQ under owner delegation; final proof dept/theory-t3 ‹final commit›, merged to main). Per the Theorem 3 judge, phase 2 R1 ruling (dept/theory-t3 ‹commit›): in the "Theorems using it" cells the seed labels are replaced by the paper numbers (Thm D → Theorem 1, Thm S(a), Thm S(b) → Theorem 2(a), Theorem 2(b), Cor S1 → Corollary 1, Thm M → Theorem 3, Cor M1 → Corollary 2), qualifiers kept (bookkeeping; no row change, no REVISIT).

The date is that of the signature.

**4. Ledger Note 7, extended (HQ; `COR2G.md`, Part II and Remark 4).** Append to Note 7, exact text:
> Corollary 2G also does not claim what the signed Corollary 2(ii)(b) adds to the lock v1.1 (`Dept/t3/THM3.md`): the expectation bound $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n$ and the rate $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n$. Part II(ii) has the bound in probability, the PIP bound and the limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$, and its Remark 4 says that no expectation rate is claimed. So three things are not claimed under Corollary 2G: the model-size clause, the expectation bound and the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ (Theorem 3 judge, phase 2 R1, dept/theory-t3 ‹commit›; HQ).

Change-log line:
> 2026-12-07: Note 7 extended (HQ; Theorem 3 judge, phase 2 R1): Corollary 2G does not claim the model-size clause, the expectation bound of Corollary 2(ii)(b) or the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$; COR2G.md not edited. No row text, Test, Evidence, Status or users cell changed; no REVISIT.

`COR2G.md` is not edited. Its Remark 1 ("Under A9′ the conclusions of Part II are Cor M1") is read at the lock
v1.1, as Note 7 already says.

**5. Other.** The Lean delta (Part I) waits for the owner to reopen Lean. Writing takes the statements from the
lock v1.3. The paper states the outer-probability convention once, in the setting (HQ).

## Pause check

**No pause.** Round 1 of 4. No prover and no seat disputes that a statement is true or that the proof is correct.

## Phase-2 safe stop

**Verdict: SAFE STOP on the judge's side. No round 2.**

Protocol list:
1. *Every approved issue resolved.* There is no important issue. The six nitpicks have exact texts and are
   applied in the final file; the Haiku check confirms that nothing else moved (item 5 below).
2. *Every step complete; every lemma proved, an input from another theorem, or a verified citation.* Yes. Proved
   in the file: Lemmas P, M0, F1, F2, H, L, R and "same type", and Proposition N. Signed inputs: [T2] Lemmas A.1,
   A.2, A.4, A.6 and Theorem 2; [T1F] for Corollary 2(i); [C3] Proposition SH for commentary. Verified citations:
   Etemadi (1981), Einmahl and Li (2005), Feller (1971), Durrett (2019), Song and Liang (2015). No citation is new.
3. *Statement unchanged from phase 1.* Yes: Part A is the signed text character for character, and no edit above
   touches it.
4. *Haiku ledger check clean.* Owed, on `THM3.md`.
5. *Signature.* Owed.

### What the Haiku ledger check must cover

File: `Theory_work/Dept/t3/THM3.md`. Ledger: `Theory_work/LEDGER.md` on main. Rule for every comparison: read `\|` in
a ledger cell as `|`.
1. Part A against §1.1–§1.5 of `phase1/PROPOSAL_FINAL.md`, character for character.
2. The row L-08 quoted in §1.2 and the nine statements of Part B against the "Exact statement" cells of
   L-01 … L-10, word for word; each row "passed", with no REVISIT.
3. Assumptions: every assumption named in §1.2 and §1.3 of Part A has a row in Part B (A8 is the row quoted in
   §1.2), and Part B lists no row from L-11 onward. A sentence that names another row to say that it is not used,
   and a ledger Note or Test that is quoted, are not uses and are not to be flagged.
4. Users cells, as they stand before the signature: "Thm M (any law)" in L-08; "Cor M1 (many candidates)" in
   L-01 … L-07, L-09, L-10.
5. `THM3.md` against `phase2/round1/MERGED.md` (`86919658`): every hunk maps to one of E0, E1, N1 … N6; no hunk
   inside Part A, Part B or the block of Part I that is [P1F] §7.
6. Hashes: the hashes named in the header equal the LF-normalised sha256 (first 16 hex) of the files on main.
7. Part I, L3-Δ0 … L3-Δ6, against §7 of `phase1/PROPOSAL_FINAL.md`, word for word.
8. §1.3(i), from "Then" to "only the constants.", against `Dept/t1/THM1.md` on main, Part A §1.3, word for word.

### Points for the signers (HQ and the two advisers)

1. **The statement is the signed one, unchanged, and the proof is complete.** Theorem 3 is proved in full in the
   file, on one event of probability one, from four lemmas of the signed Theorem 2 and two classical limit
   theorems with verified citations. Corollary 2(i) is the signed Corollary 2(i) of Theorem 1, by citation.
   Corollary 2(ii) is the signed Theorem 2 applied to the candidate problem.
2. **O-11, the advisers' carry-forward, is met.** The loss, set to 1 where no posterior is defined, is a bounded
   Borel function of the candidate data alone; its mean is the integral against the law of the candidate data,
   which belongs to the class of Theorem 2(b). The rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ follows,
   for every tie rule.
3. **Measurability (CA-1).** Ruled against HQ's convention: one remark, now correct (Borel on finitely many cells;
   not continuous where a column is dropped), ordinary probabilities and expectations for Borel events, and no
   measurability proof.
4. **Part D is proved and is not signed.** Proposition N: with A8(a) alone, and scores with every moment of order
   below 2 but one infinite variance, exact support can fail; so A8(b) cannot be replaced by a moment condition of
   lower order. Its necessity for a given law is not claimed, and the boundary case is open. The numbers of the
   phase-1 sketch are dropped. Note 11 is read along one i.i.d. sequence (CA-2). Note 12 is Proposition SH of the
   signed Corollary 3.
5. **Not claimed:** a rate in Theorem 3; anything for a candidate set chosen from the same data; a selection
   constant that a simulated cell meets ($C_\beta>C_{\rm sel}\ge45.25$, ledger Note 2).
6. **After the signature:** the four items under "Owed at the final signature". The $p=10^6$ design specification
   is still unread (G-6); it concerns the paper's sentence on the designs.
