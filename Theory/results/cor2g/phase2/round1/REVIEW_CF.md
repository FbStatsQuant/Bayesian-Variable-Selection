Overall: I re-derived every step of the proof and found no failing step and no counterexample, the signed statement and the ledger texts are verbatim, and "about 240" is a reading and not a change; one completeness fix is required (the hypothesis (FG) of Proposition 5.1(a) is not stated in the proof file), and the other eight remarks are minor.

# Corollary 2G (B1), phase 2, round 1 — review, seat CF (Council-Fable)

Reviewed: `phase2/round1/MERGED.md` at `e637cd3a`, against `phase1/PROPOSAL_FINAL.md` §3 and `Theory_work/LEDGER.md`
on main. Not read: `DRAFT_A.md`, `DRAFT_F.md`, other reviews. Nothing edited, committed or pushed.

Counts: 1 [important], 8 [minor].

## 1. Frozen text

- **Statement, notes, plain English.** A script compared §A of the proof with §3 of `PROPOSAL_FINAL.md` line by line
  (blank lines ignored): 79 lines against 79, no difference.
- **Ledger texts.** A script compared the statement cells of L-01–L-07, L-09, L-10, L-28–L-33, L-43 and Notes 3 and 5
  in §B with the ledger: all 16 rows and both notes are verbatim. The file pins main `45a9ef37`; main is now
  `7f43cb07`, and the 16 statement cells and the two notes are identical at both commits.
- **"About 240".** It is a reading, not a change. The text of the statement is untouched, and §10 item 4 only says
  which quantity equals 240: $\varkappa\,C_*(5,2,26)=1.24\times193.9=240.4$, the constant at the same $\varkappa$ with
  the unenlarged window. I recomputed $C_*(5,2,626)=3803.3$, $\varkappa C_*=4716$, $C_*(5,2,26)=193.9$ and
  $C_{\rm sel}(5,2)=4\sqrt{775.5}=111.4$. The reading is strained, though (CF-4).
- **Constants of the statement.** $C_*$, $c_0^\varkappa$ and $C_{\rm sel}(s,A,\varkappa)$ in §3.1 are those of the
  signed §5.3 (l.649–650). $j_*=j_0^\varkappa$. The proof's $c_H$, $M_0$ do not depend on $c_w$ (nor on $L$, which the
  statement allows).

## 2. Correctness: what I re-derived

Every displayed inequality below was recomputed, with the constants.

| Part | Steps recomputed | Result |
|---|---|---|
| §1.1 Lemma B, nets | (a); (b) with $1.21\cdot64\le80$, $v=160c^4$; (c); the two net bounds | correct |
| §1.2 Lemma E3 | probability ($51^2/2560\ge1$, union $3e^{-3}e^{-t}$); (i); (ii) against the definitions of $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$ in L-DES §3 | correct |
| §1.3 Lemma SC | (a); (c), both halves, with $2^{3d/2}e^{-3R_0^2}\le e^{-2R_0^2}$; (b) with the radius $16\varkappa(2d+x)$ and the $\lambda_{\rm LM}$ identity | correct. With $9$ in place of $16$ the net step gives $5^de^{-9d/8}$, which is not $\le1$; $16$ is needed |
| §1.4 Lemma PR | spans, block inverse, $2\delta/(1-2\delta)\le3\delta$, $(1-2\delta)^{-1}\le1+5\delta$ | correct |
| §2 Part I(i) | the two identities for $\lambda$; Lemma 2.1 ($9e^{-t}$); all eight items of Lemma 2.2; §2.4 Steps 1–5 ($C_j\vartheta/(4\varkappa)=4$, $C_5e^{-2t}$); §2.5; §2.6; §2.7; the window inequality; the choice of $t$ and $n_0(M)$ | correct |
| §3 Part I(ii) | Lemma 3.1 ($12/n$; (S1)–(S6)); Lemma 3.2; Lemma 3.3 (a)–(c); (U1)–(U3); Lemma 3.5 with the identity $(A+\frac12)\{\frac12-a(\varkappa-1)\}-(a+\frac12)\vartheta=\frac\varkappa2(A-a)$; §3.5 (a), (b) | correct |
| §4 transfer | Lemmas 4.1, 4.2; Proposition 4.3 (i), (ii) | correct |
| §5.1–§5.5 (FG) ⇒ (K) | kernel claim; (5.1); (5.2), (5.3); Lemmas 5.2, 5.3, 5.4; the three cases of the clip | correct |
| §5.6 | (FG-0) ⇒ (FG), (FG-H) ⇒ (FG), with the constants | correct |
| §5.7 (FJ) ⇒ (K) | Jacobian; (2a) with $d\mathsf s\,d\mathsf q=2\sqrt3\,r\,dx\,dr$; (2b); (2c); (2d); (2e); Steps 3–5 | correct |
| §5.8 | (L1); (L2) steps 1–6 | correct, given Odlyzko's theorem (round-1 item 14) |
| §6 | Remarks 1–5, including the likelihood-ratio bound of 5(a) and the Chebyshev form of 5(b) | correct |
| §7 | Lemma 7.1 (every hypothesis; $E[(w^\top x)^2u^2]=w_1^2+v\lVert w_{-1}\rVert^2$); Proposition 7.2 steps (1)–(6), both sides, including the Mills-ratio derivative | correct |

The priority items of the brief:

- **Size-capped posterior.** (0.2) and the identification of $\Pi^w$ with the method run at the cap
  $\min(\bar m_n,K_{\rm cap})$ are right. Every bound in §§2–3 is a ratio $\ell(S)/\ell(S_0)$ or a conditional law
  given $S$. No step uses a model above $\bar m_n$, and no step conditions on the design.
- **Window inequality.** It is exactly $\mathcal E_2(q)$ applied to the affine function $\Delta$, whose slope is
  supported on $S\cup S_0$ with at most $q$ elements. With Lemma H and the in-sample identity it gives
  $d_H^2\le C_\star^2t/n$. Lemma T is not needed for $\Pi^w$.
- **Selection noise bound.** (S5) gives $N_S\le\varkappa(1+\iota_n)C_*\log n$. With $(1+\iota_n)4\varkappa C_*\le c'$
  from $n_{\rm II}$ this is $N_S\le\Delta_S/4$, and (U3) follows. $C_{\rm sel}$ is the signed constant.
- **Counterexample.** The upper bound that is new in the merge is correct. It uses the union bound for the maximum,
  the upper side of (D5), the determinant lower bound of [P3] `lem:det` at the floor $N/2$, and $\log(1+x)\le x$. I
  read `lem:det` and `cor:diff`; both give what is used.

Inputs I read at the cited place and compared with their use: L-DES §3 (events; items (i)–(iii), (iv)′, (v)); L-FLOOR
Step 3; [P3] `lem:smoother`, `cor:diff`, `lem:det`, `lem:prior`, `lem:signal`, `lem:ongood`, `lem:SvsSp`,
`lem:signalgain`; [DIST] Lemma H; [X] (F1), (F2) and the $v$, $\theta$ steps of §6; the interface of L-HELL and of
L-SCALE. Not re-read: the proofs of Thm D and Thm S (used for the reference only), L-POST, [P1] beyond the quoted
statements, [T03R], the proofs inside L-SCALE, and the Odlyzko record. I did not rerun the numerical checks of §9.
This is a review, not a line check.

## 3. Completeness

- **Lemmas.** Every lemma is proved in the file, or is an input with a named location, or rests on the one verified
  citation (Odlyzko), with the exceptions in CF-1, CF-2, CF-5 and CF-9.
- **Textbook facts.** Plancherel, Riemann–Lebesgue and Fourier inversion are no longer used: the Fourier step uses
  only Fubini and the Gaussian integral. Hoeffding's lemma and inequality are stated with the right constants. See
  CF-8 for what I would add.
- **Boundary cases.** The table in §9 is right in every row I checked ($\varkappa=1$; $\vartheta\downarrow0$;
  $S_0=\emptyset$ with $\bar m_n=0$; the cap at both ends; $p$ small; the three families at their constants). One case
  is missing in §3 (CF-3).
- **(R2), L-30.** Its justification is visible: the note at the head, the two places where the bound is used (§2.4
  and §3.3–§3.5), the boundary row of §9, and §7.
- **Theorem 5.** The file says at the head and in §6, Remark 2 that its bridge does not chain to Part I.

## 4. Remarks

**CF-1 [important]. §5 (Proposition 5.1(a), §§5.1–5.6) and §6 Remark 5(c): (FG) is never stated in the proof file.**
- *Problem.* §5.1 opens with "Assume (FG)". The file gives no definition. The proof then uses, one by one, the
  clauses of a definition that exists only in `PROPOSAL_FINAL.md` §2.3 (l.155–162): the design form
  $x=B_n^\top w+L_n^\top z$, $\lVert W\rVert\le C_0$, $\lambda_{\min}E[ww^\top]\ge c_0$, $z$ independent of $(W,V,e)$,
  $U=V+a_ne$, $\lvert V\rvert\le C_0$, $a_n\ge a_0$, $E[wU]=0$, $EU^2=1$, and i.i.d. rows. §5 does not say where the
  definition is.
- *Why it matters.* Proposition 5.1(a) carries two of the three families of Part II and Remark 5(c). A checker
  cannot verify Lemmas 5.2–5.4 or the two reductions of §5.6 from this file. Phase 2 asks that every step be complete.
- *Fix.* Copy the definition of (FG) word for word from `PROPOSAL_FINAL.md` §2.3 into §5, before Proposition 5.1,
  with its location. It is not a ledger row, so no ledger step is needed. No mathematics changes: I checked §§5.1–5.6
  against the signed definition and every clause that is used is there.

**CF-2 [minor]. §3.4 (U2); §3.2 (F$_\lambda$); §3.3 Lemma 3.2: three steps are "the proof of a cited lemma goes
through", and the cited lemmas assume the Gaussian model.**
- *Problem.* [P3] `lem:ongood` and `lem:SvsSp` are stated under "Assume G, R, SE … on $\mathcal G_n$", with G the
  Gaussian model and $\mathcal G_n$ the good event of [P3]. They are not inputs used as stated. The file lists what
  their proofs need. L-FLOOR Step 3 is stated for $j_0$ and is used with $j_0^\varkappa$.
- *Why it matters.* B1 exists to remove the Gaussian residual, and this is the one place where a lemma with G in its
  statement is used. I read the three proofs with the substitutions (G1) → (S2), SE → (F$_\lambda$) with interlacing,
  `lem:ongood`(a) → (S2), $\delta_n$ → $\tilde\delta_n$, $j_0$ → $j_0^\varkappa$ with $s+j_*\le q$. They go through
  and (U2) is correct.
- *Fix.* Write the two short proofs in the file: (U2) is about ten lines (the bounds on $E_n$ are already there) and
  (F$_\lambda$) is three. Or keep the citation and add the substitution table above. Change the §8 entry for (U2)
  from "input" to "proved here, following [P3]".

**CF-3 [minor]. §3.2 (S2) and §3.5: the response is not shown to be non-constant on $\mathcal G_n$.**
- *Problem.* (S2) asserts $0<b$, and §3.5 says the data set is in the proof domain "as in §2.8". §2.8 uses (E2′).
  (E2′) needs $s_0\log n\le t$, which fails at $t=\log n$ when $s_0\ge2$; Lemma 2.2 itself lists (E2′) among the items
  that need the lower end of (2.1).
- *Fix.* One line in (S2): by (D1) and (S3), $\lVert y_c\rVert^2\ge Q_{S_0}\ge N(1-\tilde\delta_n)>0$, so the response
  is not constant and $b>0$. Point §3.5, the U10 line of §8 and the "Failure convention" row of §9 to it.

**CF-4 [minor]. §A, "What $\varkappa>1$ costs", and §10 item 4: "about 240".**
- *Problem.* The sentence pairs "$j_0^\varkappa=626$ against $j_0=26$" (a comparison of $\varkappa=1.24$ with
  $\varkappa=1$) with "$\varkappa C_*$ about $4.7\times10^3$ against about 240". Read in the same way, the second
  number would be $193.9$. The proof's reading (same $\varkappa$, unenlarged window) makes the sentence true, but
  $1.24\times C_*(5,2,26)$ is not a quantity of the theorem: the signed §5.3 defines $C_*$ at $j=j_0^\varkappa$.
- *Why it matters.* Nothing in the corollary depends on the number. A reader will take it as the value at
  $\varkappa=1$.
- *Fix.* Keep the reading note and make no change in phase 2. Ask the judge to record it for the owner as an erratum
  for the next time the statement is opened: "against about 194 at $\varkappa=1$", or "against about 240 at the
  window $j_0=26$".

**CF-5 [minor]. §0.4 (D8): the Hellinger step cites an unchecked copy.**
- *Problem.* (D8) cites [DIST] Lemma H. At `W3-DIST/STATEMENT.md` l.322–325 its proof ends "(not line-checked.)".
  The checked form is the shared lemma `Dept/wave2/shared/L-HELL.md`, DEFINITIVE v1.0, items (H-pop) and (H-id), which
  the signed sketch (§5.3) names.
- *Fix.* Cite L-HELL@1.0 (H-pop), (H-id) in (D8), §8 and §11. The content is the same and I re-derived it, with
  $d_H^2=1-\iint\sqrt{fg}$ as in [LS].

**CF-6 [minor]. §A: section numbers inside the frozen statement point to the proposal.**
- *Problem.* The statement refers to "§2.3" for (K), "§2.5" for the bridge and "§5.3" for $C_*$ and $\delta_n$. In
  the proof file those numbers are the good event, the far models and Lemma 5.3.
- *Fix.* One line under the heading of §A, outside the frozen text: section numbers inside the statement are those
  of `PROPOSAL_FINAL.md`; here (K) is in §4, the bridge in §6 Remark 2, $C_*$ in §3.1 and $\delta_n$ in §2.2.

**CF-7 [minor]. Notation clashes that will slow a line check.**
- *Problem.* §0 lists three clashes; more remain. $L$ is the A4 constant and also a free level in Lemma 3.3(c),
  Corollary 3.4, Lemma 3.5 and §3.5. $A$ is the exponent of A3 and also a set in §1.2 and Lemma PR. $e$ is the
  contrast noise $U^\top\varepsilon$, the Gaussian part in (FG), and the sign in §7, where "$e_i$" (sign) and "$e$"
  (contrast noise, in $\chi^2_j$) occur in the same paragraph. $v$ is the variance draw, the statistic of §5 next
  to $V$, and the variance ratio of §7. $t$ is the level in §2 and $O^\top U$ in §5. $q$ is the window and the
  Bernoulli probability of §7.
- *Fix.* Rename the free level in §3 (for example $\mathsf M$), the sets of Lemma PR (for example $A_0\subset B_0$)
  and the sign of §7 (for example $\varsigma$), and extend the "Symbols" paragraph to the rest.

**CF-8 [minor]. Standard facts (brief items 3 and 4; §10 item 3).**
- *Hoeffding's lemma and inequality.* No proof is needed in the file. Give one source line for each (they are
  stated correctly, with the right constants). The inequality in the form used follows from the lemma and Chernoff's
  bound in three lines, so only the lemma needs a source. A verifier record is the judge's call; I would not require
  one.
- *Law of large numbers.* §7 has bounded variables, so Chebyshev is enough; §5.8 needs the weak law with a finite
  mean and its truncated form. No record needed.
- *One step to write out.* §5.7 (2e), last sentence: "Hence $\mu_n$ has a density bounded by $I_{\rm FJ}/(2\pi)^2$".
  Add the reason: the inequality for continuous $\psi\ge0$ gives $\mu_n(O)\le C\lvert O\rvert$ for open $O$, hence
  for Borel sets by outer regularity of Lebesgue measure, so $\mu_n$ is absolutely continuous with density at most
  $C$. Also say why $\int\psi\,p_\epsilon\to\int\psi\,d\mu_n$ ($\psi$ is bounded and uniformly continuous).
- *No other elementary fact needs writing out.* The block-inverse identity, Cauchy interlacing, the Gram-matrix
  isometry of (L2) step 1, the count of sign vectors in a subspace, and $\lambda_{\min}\ge\det/\operatorname{trace}$ for
  a $2\times2$ matrix are fine as they stand.

**CF-9 [minor]. §6 Remark 2: the reference size bound has no exact location.**
- *Problem.* "(SZ) holds for the reference $G_n$ (the size bound of the density core, [X] §4; an input, not
  re-derived here)". The statement's Remark 2 says (SZ) is known under A9′ and under (K), so this input carries a
  sentence of the signed statement. [X] §4 gives a bound at a level $t$ on an event; (SZ) is the form with
  $C_{\rm sz}M\log n$ and $n^{-M}$.
- *Fix.* Give the exact item (the signed §2.5 names "X §4; T02(i♯)"; the shared form is L-SIZE, Lemma S) and the one
  line that turns it into (SZ) for the reference. The transfer step under (K) is correct as written.

## 5. Not remarks

- **Proof-level departures from the sketch (§10 item 1).** All seven are departures of proof, not of statement: no
  ledger row and no line of §3 of the proposal quotes the radius $9\varkappa(2d+x)$, Lemma T, Lemma V(a) or the 12th
  power.
- **Two routes for (S5) (§10 item 2).** The route in the proof is complete. The Variant is a sound cross-check; it
  gives the bound with probability tending to one, which is enough for the $O_P$ statements.
- **Scope of (L2).** With $A=1$ the setting has $p\le n$, so the sign-design failure concerns $A>1$ only. This does
  not affect the sentence in "Limits of Part II", which is about the comparison.
