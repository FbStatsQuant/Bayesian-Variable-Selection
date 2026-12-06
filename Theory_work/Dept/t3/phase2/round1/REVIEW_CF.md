Overall: the proof is correct and complete as far as I can check it (no failing step, no counterexample, the frozen text is unchanged, every lemma is proved in the file, a signed input or a verified citation); four minor remarks, none on the mathematics of a signed clause.

# Theorem 3 + Corollary 2, phase 2, round 1: review of Council-Fable (seat CF)

Reviewed: `phase2/round1/MERGED.md` at `dept/theory-t3` `86919658`, read in full (Parts A–I). Signed files read on
main `c494e06d`: `LEDGER.md`, `Dept/t1/THM1.md` (Part A §1.3; Part C, C.7), `Dept/t2/THM2.md` (§1.1–§1.2, Lemmas
A.1, A.2, A.4, A.6), `Dept/cor3/COR3.md` (Proposition SH), `Wave3/HQ_DECISIONS.md` (the probability convention).
Citation record: `phase1/round1/CITE_VERIFY.md` (V-2, V-3, V-4). Not read: the drafts, the other seats' reviews.

## 1. Frozen text

| Check (script) | Result |
|---|---|
| Part A against `phase1/PROPOSAL_FINAL.md` §1.1–§1.5 | identical, character for character (211 lines) |
| Row L-08 (in §1.2) and the nine rows of Part B against the ledger on main | identical; all ten have status "passed" |
| Corollary 2(i), "Then" … "only the constants.", against `THM1.md` on main | identical |
| Part I, the delta, against `PROPOSAL_FINAL.md` §7 | identical; the phase-2 notes follow it and change nothing in it |

No statement and no assumption changes. Corollary 2(i) is proved by citation of `THM1.md` (Part C, C.7) and [LS]
v1.2 only (C.11); `COR3.md` is not cited for it anywhere. (`COR3.md` is cited in two other places: CF-2.)

## 2. Correctness

Every display of Part C was re-derived. No error found.

**The inputs from `THM2.md`.** (I-1)–(I-4) are Lemma A.1 (the identity in its proof), A.2, A.4(a), (b), (c), (e) and
A.6 items 1–2, as stated there; the line numbers are right. Lemma A.4(c) at $g=1$ gives
$\mathsf M\succeq\frac{n^2}{(n+1)^2}P$, hence the "+2" of Lemma F1(iii). C.12 restates Theorem 2 as signed.

**Theorem 3.**
- *Lemma P.* The exponent, the power of $\tau^2$ after integrating $\vartheta$ out, and the change of scale are
  right; the conditional mean $\bar\theta_S$ does not depend on $v$, which is what (C.7) needs.
- *Lemmas M0, F1, F2.* Right. The floor on $n^{-1}\mathbb Z_S^\top\mathbb Z_S$ by interlacing on the sample matrix is
  valid.
- *(ii), C.6.* The ratio $\varrho_n(S)$ is a valid lower bound ($2.02=2+2b_0$), and its limit is
  $\sigma^2_S/\sigma^2_{\mathcal C}>1$. The exact exponent in the closing remark,
  $n^{-1}\log\{\pi(S)/\pi(\mathcal C)\}\to-\tfrac12\log(\sigma^2_S/\sigma^2_{\mathcal C})$, is right; it is a rate for the
  ratio along a path, from a path-dependent index, and the text claims no more.
- *(i), C.7.* Lemma H: the affinity integral, $1-A\le(v_1/v_2-1)^2$ and $1-B\le\Delta^2/(4v_2)$ are right. The
  formula $\Delta(x)=a_\Delta+(x-m)^\top\delta$, the bound $E_x\Delta^2\le e_n+\kappa_n\|\delta\|^2$, the identity for
  $\hat D_S^{-1}\bar\theta_S$ and the trace bound are right. The $\epsilon$-free form (C.6a) is correct: its right
  side is a function of the data and of $S$ only, it tends to 0 on $\Omega_0$, and Markov's inequality then gives
  every $\epsilon$ on the same event. The empty model is handled.
- *Lemma L.* A8(b) enters here and only here, as the finite variance of the coordinates $j\ge1$ of $Zu$; the law of
  the iterated logarithm is applied to each coordinate separately, with both signs, as the record states it
  (Einmahl and Li, (1.1)–(1.2)). The zero-variance case is covered.
- *(iii), C.8.* $\mathrm{RSS}_T-\mathrm{RSS}_S=\mathsf u^\top(P_{\mathbb Z_S}-P_{\mathbb Z_T})\mathsf u$ is exact, the
  bound (C.9) follows, and in Step 2 the sign remark makes the division valid. The Occam term
  $-\tfrac d2\log(n+1)$ beats $C_{1,P}\log\log n$. $T=\emptyset$ and $T=\mathcal C$ are covered. Lemma A.6, item 2,
  gives $\mathrm{HPM}=\mathrm{MPM}=T$ for every tie rule once $\pi(T)>\tfrac12$.
- *One event.* $\Omega_0$ and $\Omega_0\cap\Omega_1$ are fixed before $\epsilon$, $S$ and $n$; every conclusion is
  pointwise on them.

**Corollary 2(ii).**
- The candidate sequence of laws satisfies the hypotheses of Theorem 2 exactly (Lemma R(a)–(c) and the assumed
  candidate A4–A6, A7′), with $1\le s_0=|S_0^{\mathcal C}|\le s_{\mathcal C}$ at every $n$.
- *O-11.* The loss $\mathcal L_n$ takes the value 1 where no posterior is defined, and both that event and
  $\Pi(S_0^{\mathcal C}\mid d)$ are decided by the candidate data set; so $E^*\mathcal L_n(D_n^{\mathcal C})=\int\mathcal L_n\,dP'_n$,
  and $P'_n$ is the $n$-th law of a sequence in the class of Theorem 2(b). The bound is the signed one, with the
  candidate indices. Correct.
- *The rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$.* It is part of the signed conclusion and transfers
  as an event of the candidate data. The cross-check (Markov at $\tfrac12$, then Lemma A.6 item 2) is also right and
  gives the same constant.
- The PIP inequality for a dropped candidate, and the case of a dropped member of $S_0^{\mathcal C}$ (loss 1), are
  right.

**Note 7.**
- Inheritance of the candidate A4, A5, A6: right.
- The example for A7′(b) is right: $E[x_1\mid x_2,x_3]=\rho x_2$, the residual is $N(0,2-\rho^2)$ and independent of
  the candidates, $\beta^{\mathcal C}=(1/n,0)$, and the full model satisfies A1–A6 and A7′ with any fixed $C_\beta$
  from some index on.
- The computation for A10 is right; one sentence is missing (CF-1).

## 3. Commentary

**Proposition N is proved.** Item 3 was redone: $H_{\{1\}}=n^2$, $D_{\{1\}}=n$,
$Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$, prior ratio $\tfrac13$, $q<1$, and $(n-1)/\{2(n-0.98)\}\ge\tfrac13$. In (4a) the two
verified statements are used as the record gives them, and the lemma "same type" is correct (it is the convergence
of types argument) and is needed, since the record has the density for Feller's limit and the explicit norming for
Durrett's. In (4b) the limit law of $(n-1)r^2/n^{4/\gamma-1}$ and the portmanteau step are right.

**It does not claim more than it proves.** It claims: for this law (iii) fails although A8(a) holds; and no
condition "every score has a finite moment of order $q$", $q<2$, can replace (b). Both are shown. It says that
necessity of (b) is not shown and that the boundary case is open. (In (4a) the letter $c$ is the constant of the
tail and also, two lines earlier, the scale in "the law of $cU$"; a second letter would help the reader. Not a
numbered remark.)

Notes 11 and 12: right. Proposition SH is as quoted, and the example meets the other hypotheses of (ii)(b) with
$\varphi\,b^{\mathcal C}_1=C_\beta t_{n,\mathcal C}$ exactly.

## 4. Completeness

- Every lemma is proved in the file (P, M0, F1, F2, H, L, R, "same type"), is an exact input from a signed file
  ((I-1)–(I-4), (I-7), (I-8), Proposition SH), or is a verified citation ((I-5), (I-6), and the two of D.1). No
  citation is new.
- HQ's probability convention is stated once (C.0) and used in Lemma R(d). One sentence of its justification is
  inexact (CF-3).
- Boundary cases: $|\mathcal C|=2$, empty and full target support, empty left-out set, empty strong set, small
  $|\mathcal C|$ against a proof window, dropped candidates and constant responses, $n<n_\beta$: all in F.2, all right.
- The Lean delta is the signed one; the phase-2 notes are consistent with the proof (the O-form of the law of the
  iterated logarithm is enough for (C.9)–(C.10)).

## Remarks

**CF-1. Lemma R(e), the example for A10: what it shows and what the lemma says. [minor]**
*Location.* C.10, statement (e) ("The candidate A7′ and A10 do not follow from the full-model A1–A7′") and the
paragraph "*A10 does not follow from A2*".
*Problem.* The example verifies A2 only, and it needs $p=p_n\to\infty$, which is not said: with $p$ fixed,
$s_{\mathcal C}:=p-1$ is a fixed bound and A10 holds. The signed note 7 says only "does not follow from A2", which the
computation proves; statement (e) says more.
*Why it matters.* As written, (e) is not fully proved for A10.
*Fix.* Add: "Take $p=p_n\to\infty$ with $p_n\le n^A$. The full model satisfies A1–A7′: A4 with $L=1$ (Gaussian);
the eigenvalues of the correlation matrix are $1-\rho$ and $1+(p-1)\rho$, so A5 and A7′(a) hold with
$c_\psi=\varphi^2=1-\rho$; A6 with $\bar\kappa=\beta_1^{*2}/\sigma_*^2$; A7′(b) from some index on, for fixed
$\beta^*_1$. A9′ holds (jointly Gaussian)." Or reduce (e) to the words of note 7.

**CF-2. `COR3.md` is cited twice, not once. [minor]**
*Location.* Header ("Cited once, in D.3 (commentary)"); C.9, note 2 ("the signed Corollary 3 (I-b) ([C3], Part A,
§1.2), whose hypothesis is A8(b)"); H, "Internal inputs" ("[C3] Proposition SH (commentary only)").
*Problem.* The citation in C.9 supports a sentence of signed note 2. It is not an input of a proof step and it is
not circular (it points to a hypothesis of a signed statement), but the header and H do not list it.
*Fix.* Header and H: "cited in D.3 (Proposition SH; commentary) and in C.9, note 2 (as a pointer: the hypothesis of
Corollary 3 (I-b)); not an input of Theorem 3 or of Corollary 2, and never cited for Corollary 2(i)".

**CF-3. C.0, the reason given for measurability. [minor]**
*Location.* C.0, "Probabilities": "the model probabilities are ratios of continuous functions on the open set of
data sets with a defined posterior".
*Problem.* Inside that open set the set of retained candidates changes, and with it $p_{\rm ret}$, $K$ and the
prior; the model probabilities are continuous on each piece on which the retained set is fixed, not on the whole
set. The conclusion (Borel functions) is unaffected: the pieces are finitely many Borel sets.
*Fix.* "… are, on each of the finitely many Borel sets on which the set of retained candidates is fixed, ratios of
continuous functions". Nothing else changes; Theorem 3 uses no measurability beyond $\Omega_0$ and $\Omega_1$.

**CF-4. C.9 does not cover the "Distance" bullet of §1.1. [minor]**
*Location.* C.9 (list of assertions of the signed text); F.1, row "§1.1 other assertions".
*Problem.* The bullet asserts that $d_H$ does not depend on the dominating measure and that it is "Song and Liang's
squared distance divided by 2". Neither has an entry, while F.1 says each assertion is listed.
*Fix.* One line in C.9: the affinity $\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ does not depend on $\nu$ (change of
dominating measure); Song and Liang's $d^2=\iint(f_1^{1/2}-f_2^{1/2})^2=2d_H^2$, locus in the record of Theorem 1
(`Dept/t1/phase1/round1/CITE_VERIFY.md`, the Song–Liang item, "their $d$ equals $\sqrt2\,d_H$"), as for the same
sentence of the signed Theorem 1.

Counts: [important] 0; [minor] 4 (CF-1 … CF-4).
