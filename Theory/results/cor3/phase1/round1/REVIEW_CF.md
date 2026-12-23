Overall: the assumption set is credible and nothing hidden is assumed, but phase 1 cannot close yet: the model-size input D⁺ is a checked proof display (not a signed conclusion) that must be made a named, pinned lemma, and the tests for L-09 and L-10 need their scope written for the omitted-predictor case, where A10, not A9′, is the binding condition.

# Corollary 3, phase 1, round 1: review, seat CF (Council-Fable)

2026-12-06. Read: `MERGED.md`, `Docs/HQ/THEORY_PROTOCOL.md`, `Theory_work/LEDGER.md`, [LS] v1.1, [PD] v1.1 (whole file),
[HL], [SC], [PM] §6 and §8, [DES] §3. Not read: the drafts, other reviews, `dept/theory-b1`.
**`CITE_VERIFY.md` was not in the folder when I wrote this.** Every statement below about a literature item is
therefore conditional on the record; for each row I say which items it stands or falls with.

## Remarks

**CF-1 [important]. §3.4 step 2, §3.6, §4 O-1: the model-size bound D⁺.**
*Finding.* It is none of "a conclusion of a signed result" and "a hidden new assumption". It is a **checked proof
display**. I verified it line by line:
- [PD] Lemma D-3.1(c2): on $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$,
  $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}$, where $\mathrm{Bad}_t$ (Step 3) carries the clause
  $|S|>s_0+C'_\star t/\log n=s_0+(C'_\star/C_\star^2)M$.
- [PD] Lemma D-3.1(b), (c3) and §6 Step 5: $P^*(\mathcal G^c\cup\mathcal E_{\rm des}^{+c}\cup\mathcal N)\le n^{-c_HM}$.
- Together these give D⁺ exactly (with $n^{-2c_HM}$ inside, which is stronger). No law condition beyond A1–A6 enters.
- The transfer to the candidate problem is sound: [PM] Lemma R-M1(a)–(d) makes the candidate data a literal A1–A3
  instance, so the whole proof of Theorem D.1 applies, not only its conclusion.

*Problem.* The locked statements say the opposite of what (II-a) needs: [LS] Thm D and Cor M1(i) have no size clause,
and [PD] §2.4 states "Thm D has no size clause … DIST-1's own size clause is used only through the event inclusion of
§6, Step 3, where it is dropped". The protocol's "taken as given" rule covers conclusions only. The ledger's REVISIT
mechanism tracks assumption rows, not proof displays, so a later change to the proof of Theorem 1 (the last theorem in
the protocol order, not yet run) would not flag Corollary 3.
*Fix.* Accept option (a), with three conditions.
1. State D⁺ in the Corollary 3 file as a named lemma with its full display, and prove it in phase 2 by citing
   [PD] v1.1 Lemma D-3.1(b), (c2), (c3) and §6 Steps 3–5 at a pinned sha, plus [PM] Lemma R-M1(a)–(d). §3.6 should
   say "Cor M1(i): **not** the conclusion; Lemma D⁺ from the proof".
2. The manager records the cross-dependency: any change to [PD] §5–§6, or to Theorem 1 in its own protocol run, marks
   Corollary 3 REVISIT.
3. Theorem 1's phase 1 brief asks for the size clause in the statement (option (b)), so the dependency later becomes a
   conclusion. No waiting is needed now.

Option (c) is correct but weaker and is not needed. If the judge rejects (a), (II-a) must be withdrawn; nothing else
in the proposal depends on D⁺.

**CF-2 [important]. §2.3, L-09 (A9′): the Fundamental route is valid, but the proposed test text is incomplete.**
*What stands.* A9′ is A1 for the candidate data, verbatim ([PM] R-M1(a): "A9′ verbatim"). L-01 passed on the
Fundamental route, so the same ruling covers the Gaussian part of L-09. **No literature item is load-bearing for
L-09**: items 4, 7, 8 only show where it holds, item 9 serves the [LS] remark, item 10 is an analogy. The row does not
fall if any of them fails verification.
*What is missing.*
- (a) **The nonsingularity clause is not covered by "A1 for the candidates".** A1 has no such clause, and candidate A5
  gives $\lambda_{\min}>0$ only on sets of at most $c\log n$ candidates, not on all of $\mathcal C$ with
  $|\mathcal C|\le n^A$. The test needs its own sentence for it: it is the uniqueness condition of the target (the
  argument proposed for L-08(a)), with item 4, displays (5)–(6), or item 7 ($\Sigma\succ0$) as the literature form, if
  the record confirms. Known limit to state: an exact linear dependence among the candidates (a full set of dummy
  columns, compositional predictors).
- (b) **Scope.** The test must say plainly that under A9′ the candidate model is *correctly specified*. Relative to a
  larger model A1, A9′ holds exactly when the left-out signal is affine in the candidates plus an independent normal
  term ([LS] structural remark), holds for jointly Gaussian predictors, and fails in the binary example. These limits
  are in the proposal's "Known limits"; they belong in the Test cell itself.

*Why it matters.* The corollary is titled "under misspecification" and its headline rests on an assumption that says
the working model is right for the candidates. A referee will raise it. See CF-6 for the wording of the statement.
*Fix.* Record L-09 as Route F with (a) and (b) in the Test cell; list the literature as supporting only.

**CF-3 [important]. §2.3 "Rows already passed", L-10 (A10): status conflict, and the realism of A10 under A9′.**
*Status.* The council brief says L-10 has no recorded test. The ledger on main and on this branch shows L-10
**passed**, with evidence "B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 93448be9); B1 R2 CITE_VERIFY, V-L10", and
the Test cell points to "the theorem file, §4.3" of B1. The proposal takes the row as passed. The judge should rule
which holds. If Corollary 3 is to be independent of B1, its safe stop should not rest on a record that lives only on
`dept/theory-b1`.
*Substance.* In the setting of Part II the recorded sufficient routes do not apply. Under A9′,
$E[y\mid x_{\mathcal C}]=\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}$, so the active set of the conditional
mean **is** $S_0^{\mathcal C}$, and "Proposition 3: $S_0\subseteq S_{f^0}$" is circular there. What remains is the
"same form" route (a fixed sparsity bound on the target; Bühlmann and van de Geer (A5)(b)), which is valid. But the
row is the binding one for omitted predictors, and the file should show when it holds. Two derived facts (mine; the
provers should check them):
- *Fails.* Jointly Gaussian predictors with equal correlation $\rho\in(0,1)$, one active predictor left out with
  effect $\beta^*_O$: $\gamma_j=\beta^*_O\,\rho/\{1+(|\mathcal C|-1)\rho\}$ for **every** candidate $j$. Then A9′, A4
  and A5 hold, and $|S_0^{\mathcal C}|=|\mathcal C|$ (up to cancellation), so A10 fails as soon as
  $|\mathcal C|>s_{\mathcal C}$. "No beta-min" in the headline does not rescue this case: it is excluded by A10.
- *Holds.* Jointly Gaussian predictors with correlation $\rho^{|j-k|}$ (a Markov chain): each left-out active
  predictor projects on its nearest candidate on each side only, so
  $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+2\,|S_0\setminus\mathcal C|$. If the S1 and S2 designs of the paper are of
  this type, as I understand, both A9′ and A10 hold there for every candidate subset; the provers should confirm from
  the simulation specification before saying so.

*Fix.* Add these two cases to §2.3 as the reading of A10 under A9′ (in the proposal's words: A10 is an assumption on
$\gamma$), and have the judge either confirm the existing L-10 record for Corollary 3 or re-record the test with
pointers that do not depend on B1.

**CF-4 [minor]. §2.3, L-08(a): route valid.**
The Fundamental route stands by itself: finite second moments, nonsingular $\operatorname{Var}(x_{\mathcal C})$ and
$\sigma^2_{\mathcal C}>0$ are exactly the conditions under which $\beta^{\mathcal C}$, $\sigma^2_{\mathcal C}$ and $f_0$
exist, are unique and are not degenerate, and "one fixed law, fixed finite $\mathcal C$" is the classical setting. The
ledger already holds this ruling for the array form (L-28). Items 1, 3, 4 are supporting; **the row does not fall with
any of them.** Item 6 ("implied by a stronger condition, to be checked") should be dropped from the test unless the
record shows that Song and Liang's conditions give a nonsingular candidate covariance; it adds risk and no support.

**CF-5 [minor]. §2.3 and §2.2, L-08(b).**
- *Route.* Literature is the only route proposed, so **the row stands or falls with item 1** (White 1980,
  *International Economic Review*), with item 3 as the second chance. It passes if the record shows a finite-moment
  condition on products of regressors and the squared projection residual, in the same form or stronger (then
  "implied by a verified stronger condition", as for L-04 and L-05). Item 2 cannot carry it: the mean is assumed linear
  there, so its residual is the true error, not the projection residual. Items 1 and 2 are JSTOR articles; if the
  verifier could not open item 1, the owner must fetch it before the row can pass.
- *Use.* A8(b) is used correctly and only in (I-b), §3.3 step 3. The statement that it cannot be removed for a
  $\sqrt n$ rate is plausible (a normalised i.i.d. sum is tight only with finite variance), but it is asserted, not
  proved. Either prove it in phase 2 as a remark or do not say it.
- *Ledger text.* The row contains "(used only for exact support)". After Corollary 3 that sentence is false, and the
  Haiku check compares files with the ledger word for word. The tag should be **CHANGES L-08 (wording only)**: delete
  the parenthesis or write "(not used for consistency or inclusion)". Thm M is then marked REVISIT for a wording
  change only.

**CF-6 [minor]. §0 headline, §1.4, §1.7: say what Part II is; novelty.**
- Add one sentence to the statement or its plain English: "Under A9′ the candidate problem is a correctly specified
  Gaussian linear model; in Part II 'misspecification' means only that predictors may have been left out of the
  candidate set." Genuine misspecification is Part I only.
- (II-a) holds verbatim for the full problem under A1–A6 ($\mathcal C$ = all predictors, $\beta^{\mathcal C}=\beta^*$).
  It is a corollary of Theorem 1 as much as of Corollary 2, and the proposal should say so; it is the natural place
  for the size clause as well (CF-1, condition 3).
- §1.7 judges novelty against the paper's own selection results, and on that reading it is accurate. For the paper,
  "new" should be limited to "for this posterior": posterior contraction in prediction norm without a beta-min is
  known for other sparse priors (from memory: Castillo, Schmidt-Hieber and van der Vaart 2015, Theorem 2; for the
  verifier if it is cited), and fixed-dimensional contraction at $n^{-1/2}$ around the pseudo-true parameter is
  classical (item 11).
- (II-b) inherits ledger Note 2 on L-07: no simulated cell satisfies $C_\beta>C_{\rm sel}$. One sentence should say so.
  It supports the choice of (II-a) as headline.

**CF-7 [minor]. §3.2 route 2 and §3.3 step 2: Part I uses the inside of the proof of Thm M where the conclusion is enough.**
- (I-a): route 1 consumes only the conclusion of Thm M(i) and Lemma ID. Route 2 consumes [PM] §6 Steps 2–3. Fix: make
  route 1 the phase 2 proof and keep route 2 as a cross-check.
- (I-b) step 2 cites [PM] §6 Step 3 for the spread. It can be derived from checked lemmas and A8(a) alone, as (II-b)
  does: $E[v\mid S,D]\le2s_y^2$ by [SC] (1)(c) and (2)(c), $s_y^2\to\operatorname{Var}(y)$ and
  $\lambda_{\min}(G_S)/n\to$ a positive limit by the strong law. Then (I-b) uses Thm M(ii) as a conclusion and nothing
  else from [PM] except Lemma M0.

**CF-8 [minor]. §2.1 table, "own use" column.**
- A9′, (II-a): the entry "$f_0$ is a Gaussian linear law with the candidates' marginal" is true by the definition of
  $f_0$, without A9′. Lemmas V and HL are deterministic. So in (II-a) A9′ enters only through the input (R-M1: the
  truth is $f_0$). Write "none; through D⁺ only".
- A5 and A7′(b) are used only through the inputs. That is acceptable for the safe-stop rule "the sketch uses every
  assumption", since they are hypotheses of the inputs; the judge may want that reading stated once in the file.

**CF-9 [minor]. Header and §2.3: status of the inputs.**
The proposal says Theorem 3 and Corollary 2 "have not been through the protocol"; the brief calls Corollary 2 signed.
Their conclusions are taken as given here, as instructed. The file should state the conditionality in one line
("inputs as locked at [LS] v1.1; a change to either statement in its own protocol run marks Corollary 3 REVISIT"),
because the ledger does not track statement changes.

## Checked, no remark

- **Lemma V.** $1-A^2=(1-\rho)^2/(1+\rho^2)\le2\epsilon^2$ gives $\rho\in[0.59,1.70]$, $|\rho^2-1|\le7.6\,\epsilon$,
  $v+\sigma^2_{\mathcal C}\le3.9\,\sigma^2_{\mathcal C}$. Correct.
- **Lemma HL.** The identity (3.1) is [HL] §4, with no condition on the law. A4 gives
  $E(w^\top\zeta)^4\le16L^4\operatorname{Var}(w^\top\zeta)^2$; with the constant shift, $EW^4\le128L^4(EW^2)^2$ (uses
  $L\ge1$); Paley–Zygmund gives $1/(512L^4)$; $819.2\,L^4\epsilon^2<1$ under $\epsilon\le1/(29L^2)$; $C_L=162L^2$
  follows. A4 is used at the window $c=C_qM+1$, whose onset is already inside $n_0(M)$. This is a real own use of A4,
  at the right place.
- **Lemma ID** and (I-a) route 1: sound under A8(a); the compactness step needs tightness of $\|Z\|$, which holds.
- **(I-b).** The centring identity and the $O_P(n^{-1/2})$ bound are correct; A8(b) is exactly the finite second
  moment of $(x_S-Ex_S)\varepsilon_{\mathcal C}$.
- **(II-b).** The centre identity, the three bounds and $E[v\mid T,D]\le2s_y^2$ are correct. Step 2 uses only two
  moments of the residual and its independence of the design; normality enters through the input only, as stated.
  Consumes the conclusion of Cor M1(ii)(b) and checked lemmas; nothing beyond.
- **Norms.** Prediction norm for (II-a) is the right choice: under A5 alone standardised coefficients are not
  identified at the rate (note 2 is correct). $\phi_n(M)$ is a quantity of the law, not an assumption. Raw units fail
  in Part II (note 1 is correct). I agree with O-4: no fixed floor on $m_M$-sets.
- **Candidate forms of L-03 to L-07.** Under A9′ the candidate problem is an A1 instance, so the passed tests apply
  verbatim; inheritance of A4, A5, A6 is [PM] R-M1(e).
- **B1.** No mathematical dependence. The only contacts are the L-10 record (CF-3) and ledger pointers.
- **Missing assumptions.** None found.
