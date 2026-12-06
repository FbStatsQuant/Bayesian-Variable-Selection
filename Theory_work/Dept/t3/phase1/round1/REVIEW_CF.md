Overall: the assumptions are credible as tagged (ten passed ledger rows, no NEW, no CHANGES; the L-08 REVISIT is discharged), the three statement changes hide no new or stronger assumption and the LOCK v1.1 conclusions follow; two items need a fix before the freeze (the Lean delta is missing; signed note 3 leans on a commentary remark), the rest is minor.

# Theorem 3 + Corollary 2, phase 1, round 1: review of Council-Fable (seat CF)

Reviewed: `round1/MERGED.md` at `dept/theory-t3` `ef0b4fea`. Read: the brief, the protocol, `LEDGER.md` (rows L-01 … L-10,
Notes 2 and 4, the change log), [LS] (A8–A10, §1a, Thm M, Cor M1), [PM] §0a–§4, §7, §8, §10, [T2] §1, [T1] §1 and §4,
[C3] C.6. Not read: `DRAFT_*.md`, any other review. `CITE_VERIFY.md` was not present when this file was written;
"Literature items" below says what stands or falls with what.

## What was checked, and the result

| Check | How | Result |
|---|---|---|
| The ten quoted rows (§1.2, §2.2) against the "Exact statement" cells of `LEDGER.md` | script, table escapes removed | identical, all ten (L-08 included) |
| Theorem 3 (i)–(iii) and the $f_0$ paragraph against [LS] l.328–338 | `diff` | identical |
| Corollary 2(i) against [T1] §1.3, "Then" … "only the constants" | `diff` | identical; [T1] differs from `a7782099` only in its status line |
| Corollary 2(ii) against the signed Theorem 2 ([T2] §1.2) | read clause by clause | (a), (b), the $O_P$ paragraph and the constants match, with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $\lvert\mathcal C\rvert$, $s_{\mathcal C}$ substituted |
| Display (2) against Lemma D⁺ ([C3] C.6) | read | same display, same hypotheses, same $c_H$, $M_0$, $n_0(M)$, $C_1$ |
| Sketch of Theorem 3 against [PM] | read §1–§4, §7 | every part of A8 is used where §3.2 says; (b) enters through Lemma L only |
| Sketch of Corollary 2 against [PM] §8 | read | Lemma R-M1(a)–(e) gives what §3.3 says; the expectation form is not in [PM] (its §0a says so) and transfers by R-M1(d) |
| S-1, S-2 (the two added derivations) | redone by hand | hold, with one missing qualifier (CF-4) |
| §3.5 (A8(b) cannot be dropped) | algebra redone | the sketch is correct as far as it goes (CF-8) |
| Note 12 (the $\sqrt2$ example) | order-of-magnitude check | plausible: the log odds of the true model against the null are $(C_\beta^2/4-\tfrac12)\log n+O_P(\sqrt{\log n})$ |
| Lean delta | searched `Lean/` in this worktree | **absent from the proposal** (CF-1) |

## The brief's four checks

**1. Credibility of each assumption.**
- *L-08(a), Theorem 3 (i)–(iii).* Route F is valid: one i.i.d. sequence from one fixed law, a fixed finite candidate
  set, and the three conditions under which the target exists, is unique and lies in the working family. Nothing
  here is stronger than what the theorem needs to be stated at all. Passed row; no objection.
- *L-08(b), Theorem 3 (iii).* Route L (implied by a verified stronger condition) is valid as a sufficient condition.
  The row says "its necessity is not claimed"; the signed text must not say more (CF-2).
- *L-08 REVISIT.* Discharged. The row is quoted verbatim before the theorem, the theorem text itself never carried the
  parenthesis, and note 2 is scoped "in this theorem". Nothing else in the statement depends on the deleted words.
- *L-09 (A9′), L-10 (A10), Corollary 2.* Routes valid as in the ledger. A9′ is A1 for the candidate data and the
  proposal says plainly (S-3, first plain-English sentence) that it is strong: the only misspecification allowed is
  left-out predictors with a normal, independent remainder. A10 does not follow from A2 (Note 4); note 7 says so.
- *L-01, L-02 (through L-09, L-10).* Correctly tagged as not separate hypotheses.
- *Candidate forms of L-03 … L-07.* The candidate problem is a Gaussian linear model in its own right (R-M1(a)), so
  each Test applies to it as it stands; A4 and A5 are also inherited from the full design, A6 from the full model.
  A7′ is not inherited and is stated as a hypothesis. No objection. L-07(b): form and rate only, never the constant
  (Note 2), as the proposal says.

**2. The statement changes.**
- *Theorem 3, wording (J-2).* No assumption hidden. I recommend the proposed title. It is still short of A8(a) by one
  condition ($\sigma^2_{\mathcal C}>0$), which the first plain-English sentence states; that is acceptable for a title.
- *Corollary 2(i), Theorem 1's size clause.* No new assumption: the clause is proved under exactly the hypotheses of
  the density bound (A5 gives the non-degeneracy for the size tail), and the centre $\lvert S_0^{\mathcal C}\rvert$ is
  unique by the nonsingularity clause of A9′. The v1.1 conclusion follows: $\{d_H>\epsilon_n\}$ is a subset of the
  event of (2), with the same $c_H$, $M_0$, $n_0(M)$.
- *Corollary 2(ii)(b), all of Theorem 2(b) (J-1).* No new assumption: under A9′, A10, $2\le\lvert\mathcal C\rvert\le n^A$,
  the candidate A4–A6 and A7′, the candidate law sequence is a member of the class of the signed Theorem 2, and the
  loss is a function of $D_n^{\mathcal C}$ alone. The v1.1 conclusions follow ($2C_Er_n\to0$). I recommend the proposed
  form. A corollary proved by "apply Theorem 2" should not state less than Theorem 2 gives.

**3. Use.** Every assumption is used where the sketch says; none is missing. The two derivations hold (S-2 with the
qualifier of CF-4).

**4. Commentary and Lean.** §3.5 and note 12 are plausible as sketched. The Lean delta is missing (CF-1).

## Literature items: what stands or falls with what

No row Test rests on an item of §6 part B. Every route in §2.3 rests on records of earlier runs (part A), which the
judge has already accepted.

| Item | What depends on it | If it fails |
|---|---|---|
| V-1 (Song and Liang, Corollary 2: "$\subset\xi$", in probability; no exact-support result) | signed note 1 only ("(iii) adds exclusion, which they do not prove"). The earlier record (Cor 3 R1, item 6) quotes the display as "$\pi(\tilde s\mid D_{ns})\to_p1$", which reads as exact support | note 1 must be reworded before the freeze; no assumption, no route and no conclusion changes. The L-08(a) Test ("same type, not nested") is not affected either way |
| V-2 (Hartman–Wintner) | proof of (iii), Lemma L; a proof input, not an assumption test | phase 2 needs one verified statement with second moments only; (b) or (c) of V-2 is enough |
| V-3 (strong law) | proof of (i)–(iii), Lemma F2 | as V-2; also in Mathlib |
| V-4 (stable limit) | §3.5 only (commentary) | the remark is deleted; with CF-2 fixed, nothing signed changes |
| V-5 | note 12 (commentary), internal sources | deleted or line-checked in phase 2 |

## Remarks

**CF-1. Lean delta: absent. [important]**
*Location.* Whole file; §5 O-9 says "Lean. Not examined."
*Problem.* The brief asks for a Lean delta that is complete for every statement change. [T1] has one (§4, L-Δ1 … L-Δ6);
this proposal has none, although it changes Corollary 2(i) and (ii)(b).
*Why it matters.* The Lean Department reads the delta, not the theorem file. [PM] §10 says of Cor M1 "Thm S Step 6,
the note (7) form, is not consumed"; under J-1 that sentence becomes false.
*Fix.* Add a section "Delta for the Lean Department". It is short. I found no declaration, in `Lean/` of this
worktree, that mentions A8, A9′, A10, Thm M or Cor M1 (searched `*.lean` and `*.md`); [T1] L-Δ5 reports the same for
`lean/thm1` at `721cbf6f`. The provers should confirm on the current Lean branch. Content:
1. Baseline: no declaration for Theorem 3 or Corollary 2; nothing compiled depends on either.
2. Theorem 3: no formal change. The predicate for A8 is the same (the deleted parenthesis has no formal content);
   (i)–(iii) unchanged; title, plain English and notes are wording. The LIL axiom P6 in O-form is enough for (iii).
3. Corollary 2(i): as [T1] L-Δ5 (one more witness $C_1$; the disjunction inside the one posterior probability; the
   actual size $\lvert S_0^{\mathcal C}\rvert$ of the candidate instance).
4. Corollary 2(ii)(b), if J-1 stands: two more witnesses $C_E$, $n_E$ depending on
   $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; the expectation with the loss set to 1 on data sets without a
   defined posterior; the rate $1-2C_Er_n$ for $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$; the starting index
   $\max\{n_{C_q+1},n_\beta,n_E\}$. The [PM] §10 row for Cor M1 then consumes the expectation form of Theorem 2.
5. Corollary 2(ii)(a): the empty-set clause ($=1$ on every data set with a defined posterior).
6. The old statements are consequences of the new ones (monotone event in (i); $2C_Er_n\to0$ in (ii)(b)).

**CF-2. Signed note 3 asserts what only the commentary supports. [important]**
*Location.* §1.5, note 3, last sentence: "It is not shown necessary, but it cannot be dropped (note 10)."; the freeze
line above the notes (notes 1–9 signed, 10–12 commentary).
*Problem.* "It cannot be dropped" is a mathematical claim whose only support is §3.5, which phase 2 "line-checks or
deletes". The ledger Test of L-08(b) says only "its necessity is not claimed".
*Why it matters.* If phase 2 deletes or corrects the remark, signed note 3 has to change, and a statement change in
phase 2 goes back through phase 1. The signed text would also say more about (b) than its ledger Test.
*Fix.* End note 3 at "It is a sufficient condition; its necessity is not claimed." (the ledger's words) and keep
"cannot be dropped" in note 10 alone. The same care for §3.2, last sentence ("§3.5 shows that the conclusion itself
can fail"): write "§3.5 (commentary) sketches a law on which the conclusion fails".

**CF-3. Signed note 1 depends on V-1, and the existing record reads the other way. [minor]**
*Location.* §1.5 note 1; §5 O-7; §6 V-1.
*Problem.* See the table above. The proposal names the point, but does not say that a signed note waits on it.
*Fix.* State in §1.5 that note 1 is frozen only once V-1 is VERIFIED with the full display; if the record is not in
before the ruling, the judge makes it a named pending item.

**CF-4. S-2: one qualifier missing, and the scope of (ii)(a) should be given in the ledger's words. [minor]**
*Location.* §2.4, S-2: "So the hypotheses of Corollary 2(i) and (ii)(a) hold for this design family with any
prespecified candidate set."
*Problem.* (ii) also requires $\lvert S_0^{\mathcal C}\rvert\ge1$. That fails for some prespecified sets: at $\rho=0$
with every active predictor left out, $\gamma=0$ and $S_0^{\mathcal C}=\emptyset$. Also, the sentence that follows puts
only (ii)(b) under the scope note, while ledger Note 2 also says that the strong set of Theorem 2(a) is empty on
every tabulated cell.
*What holds (redone).* A9′: jointly Gaussian rows, every principal block of $\Sigma$ nonsingular for $\lvert\rho\rvert<1$,
$\sigma^2_{\mathcal C}\ge\sigma_*^2>0$. A4 with $L=1$: $w^\top\zeta$ is centred normal. A5 and A7′(a): the eigenvalues of
the matrix $(\rho^{\lvert j-k\rvert})$ lie above $(1-\lvert\rho\rvert)/(1+\lvert\rho\rvert)$ (minimum of the spectral
density), and interlacing passes this to every principal block. A10: Markov property of the Gaussian AR(1) sequence,
so $s_{\mathcal C}\le\lvert S_0\cap\mathcal C\rvert+2\lvert S_0\setminus\mathcal C\rvert\le2s$.
*Fix.* "… (i) hold for any prespecified candidate set with $\lvert\mathcal C\rvert\ge2$, and those of (ii)(a) when in
addition $S_0^{\mathcal C}\ne\emptyset$"; add that, by Note 2, on the tabulated cells the strong set is empty, so (ii)(a)
is there the statement about the empty set.

**CF-5. J-3: a citation loop is possible. [minor]**
*Location.* §3.3 ("A second, independent input"), §4 (Corollary 3 row for Lemma D⁺), §5 O-1.
*Problem.* §4 has [C3] C.6 cite Corollary 2(i) in place of the pinned lemma; §3.3 and O-1 let Corollary 2(i) cite
"Lemma D⁺ at the pins of the signed Corollary 3". If both are done, each cites the other.
*Fix.* Whatever J-3 rules, Corollary 2(i) is anchored either on Theorem 1 (final) or directly on the pinned lines
([PD] §3.3, Lemma D-3.1, §6 Steps 0–5; [PM] R-M1(a)–(d); [D12] (1.1); L-SCALE §3 items 4–6), never on [C3] C.6;
[C3] then cites Corollary 2(i). On credibility the two inputs are equal: same display, same hypotheses.

**CF-6. The convention for other data sets in display (2). [minor]**
*Location.* §1.1, "Other data sets".
*Problem.* The setting uses Theorem 2's wording ("count as failures in every probability"). Display (2) is copied
from [T1], whose setting adds "on them every posterior probability in a display is read as 1". Without that sentence
the event inside $P^*[\cdot]$ in (2) is not defined on such data sets.
*Fix.* Add [T1]'s sentence to §1.1. No content changes.

**CF-7. Readability of the plain-English text. [minor]**
*Location.* §1.4.
*Problem and fix.* (a) Corollary 2(i): the sentence copied from [T1] §1.4 begins "the same holds for the candidate
problem", but the paragraph it referred to (Theorem 1's) is not here, and its opening clause repeats the sentence
before it. Only §1.3 is required verbatim; write "Theorem 1 holds for the candidate problem: …". (b) Theorem 3: the
sentence lists the moment and rank conditions but not the sampling clause; add "independent observations from one
fixed law". (c) §1.1 writes $C_q$ with $s$; in this file it is always computed at $s_{\mathcal C}$, so write it so.

**CF-8. §3.5: the sketch checks out; two loose ends. [minor]**
*Location.* §3.5; note 10; V-4.
*Checked.* $\beta^{\mathcal C}=0$, $\varepsilon_{\mathcal C}=y$, A8(a) holds, $E(x_1^2\varepsilon^2_{\mathcal C})=Ex_1^4=\infty$ for
$\gamma<4$; the tail index of the score is $\gamma/2\in(1,2)$; $n\bar x_1\bar y=O_P(1)$; $H_{\{1\}}=n^2$, $D_{\{1\}}=n$,
$Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$, prior ratio $1/3$; $(n-1)/(2(n-0.98))\ge1/3$ for $n\ge2$; hence
$\Pi(\emptyset\mid D_n^{\mathcal C})\le3/\sqrt n$ on $\{(n-1)r^2\ge3\log n\}$. No error found.
*Loose ends.* (a) The numbers of the "local arithmetic check" come from a script that is not in the repository. In
phase 2 either commit the script or drop the numbers; the argument does not need them. (b) The claim needs the
normal domain of attraction with norming $n^{1/a}$ and a continuous limit law; V-4 must return that exact statement.
*Fix.* As (a), (b); and CF-2, so that nothing signed waits on this remark.

## On the three flags

- **J-1:** the proposed form (all of Theorem 2(b)). No assumption depends on the choice. Phase 2 must write the one
  transfer line itself; [PM] does not contain it.
- **J-2:** the proposed title, with CF-7(b).
- **J-3:** no preference on credibility; see CF-5 for the one constraint.

Counts: [important] 2 (CF-1, CF-2); [minor] 6 (CF-3 … CF-8).
