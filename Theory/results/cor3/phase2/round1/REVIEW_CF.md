Overall: the frozen text is unchanged, and I found no failing step and no counterexample in (I-a), (I-b), (II-a), (II-b), the notes, the sharpness proposition or the constants; the nine remarks are all minor (one missing line in the derivation of Lemma D⁺, the wording of two readings, and record-keeping).

# Corollary 3, phase 2, round 1: review by Council-Fable (CF)

Reviewed: `phase2/round1/MERGED.md` at `dept/theory-cor3` `ac9e72eb`. Not read: `DRAFT_*.md`, other reviews.
Counts: [important] 0, [minor] 9.

## What was checked, and how

| Check | Result |
|---|---|
| Part A against `phase1/PROPOSAL_FINAL.md` §0–§1.7 (by script, heading levels unshifted) | identical, 180 lines |
| Row texts L-01 … L-10 against `Theory_work/LEDGER.md` on main `45a9ef37` (by script) | all ten match |
| Lemma D⁺ block against signed §3.4 (by script) | identical, 8 lines |
| Pins of Lemma D⁺ (recomputed, LF-normalised) | `917441014785cc60`, `92a063a7dd52b1b4`, `111c31af7990b881`: all match, in the working tree and at `97b9b890` |
| Part B against the signed tags of §2.1 | same rows, same ledger IDs, no NEW, no CHANGES |
| Use of Lemma D⁺ against [PD] §3.3, Lemma D-3.1(a), (b), (c2), (c3), §6 Steps 0–5 | matches, except one missing line (CF-1) |
| Cited lemmas read at the source: [SC] (1)(a), (c), (2)(c); [HL] §4; [DES] §3 (P), (P⁺), (i), (ii), (iv)′; [PM] Lemma M0, Lemma L, Lemma R-M1; [LS] §0, Thm M, Cor M1, Thm S note 5; L-SCALE §3 | each is used as stated there |
| Every step of C.1–C.7 and C.9 recomputed by hand | no error found |
| Constants (O-6) recomputed | $C_L=162L^2$, $1/(29L^2)$, 8, $n\ge4/\varphi^2$, $C_R$: all correct |
| Proposition SH (O-5) recomputed, and simulated independently | correct; simulation agrees with the formula (CF-4) |
| Boundary cases of Part E | covered |

**Frozen text (brief item 1).** No change. The three open readings:
- **F-1 (note 4): a reading.** See CF-2 for the one sentence it still needs.
- **F-2 (note 5): a reading.** The frozen sentence is true under both parses. Read as "if" with all centred
  candidates, it is Lemma N5(c), last sentence. Read as "if and only if" with the centred candidates of the model, it
  is Lemma N5(c), first sentence. See CF-3 for the example.
- **F-3 (note 7): a reading.** The note is outside the statement, and "[PM] Lemma L" is what the note itself names.

**Correctness (brief item 2), the steps recomputed.**
- *Lemma V.* $1-A^2=(1-\rho)^2/(1+\rho^2)\le2\epsilon^2\le\tfrac18$ gives $7\rho^2-16\rho+7\le0$, roots $0.5896$ and
  $1.6961$, $1+\rho^2\le3.877$, $|\rho^2-1|\le2.79\times2.697\,\epsilon=7.52\,\epsilon$.
- *Lemma M4.* $8\int_0^\infty s^3e^{-s^2/(2a)}ds=16a^2$ with $a=L^2\varsigma^2$.
- *Lemma HL.* $P(W^2>\omega^2/2)\ge1/(512L^4)$; $512\times1.582=810$; $810/841<1$; $16\times1620=25920<162^2$.
- *Lemma SB, Lemma ID.* The split at $\|Z\|\le\rho_0$ and $|h^\top Z|<t_0$ gives $p_0=\lambda_\Gamma/(2\rho_0^2)$;
  $\eta_0^2\le\tfrac14(1-e^{-1})p_0$ excludes the value 1 of the minimum.
- *Lemma Q, Lemma C, Lemma SL.* The coefficient $(\lambda+1)/\{(n+1)\lambda+1\}$ decreases in $\lambda$; the identities
  (iii), (iv) hold as written; $(n-0.98)/(n-1.98)\le2$ for $n\ge3$.
- *(I-b).* (5.1), the bound $4k/\{\lambda_{\min}(R)\min_j\Sigma_{jj}\}$ and the decomposition of $(n-1)\hat c_{Su}$ are
  correct; A8(b) is used once, as stated.
- *(II-a).* $|U|\le2s_{\mathcal C}+C_1M\le m_M\le(C_qM+1)\log n$, and $n_0(M)\ge n_{C_qM+1}$ by [PD] §3.3, so Lemma HL
  applies. The event inclusion and the probability are those of [PD] §6 Step 5.
- *(II-b).* (a) $\lambda_{\min}(G_T)\ge n\varphi^2/4$; (c) $n^2\lambda/\{(n+1)\lambda+1\}^2\le1/\lambda$; (d) $2/(n+1)$
  and $\|\theta^\circ\|^2\le2\bar\kappa\sigma^2_{\mathcal C}/\varphi^2$; (e) $E[s_y^2\mid\text{design}]\le(2\bar\kappa+1)\sigma^2_{\mathcal C}$;
  (f) $8s_{\mathcal C}+16(2\bar\kappa+1)s_{\mathcal C}=(24+32\bar\kappa)s_{\mathcal C}$ and $16n/(n+1)^2\le4$.
- *Note 1.* $H_T=n^2$, $0.4206$, $4/(\nu-2)$: correct. *Lemma N2.* Disjoint balls, $EV=2c$, concavity: correct; the
  cross-check affinity $(1+b^2c/(2n))^{-1/2}$ is correct. *Lemma N4.* Both parts correct for a nonempty target.
  *Lemma N5.* (a)–(e) correct; the two examples are correct. *Note 7.* Correct with [PM] Lemma L (4.1).
- *Proposition SH.* Prior weights $1,\tfrac13,\tfrac13$; $-\tfrac12\log D_S\le-\tfrac k2\log\tfrac{n+1}2$;
  $(2b_0+Q_\emptyset)/(2b_0+Q_S)\le1/(1-t_S)$; $\nu t_S=\tfrac12C_\beta^2L_n(1+o_P(1))$; total
  $-\tfrac12\log n\,(k-C_\beta^2/2)+o_P(\log n)$. Both bullets follow.

**Completeness (brief item 3).** Every lemma is proved in the file, is a conclusion of Theorem 3 or Corollary 2, is
Lemma D⁺ as pinned, or is a checked shared lemma named in Part D. No literature result is a step. Nothing uses the
theorem B1 or rows L-28 onward (see CF-8 for a name clash).

## Remarks

**CF-1 [minor]. C.6, derivation of Lemma D⁺, items 2–3: the scale step is missing.**
- *Problem.* $\mathrm{Bad}_t$ of [PD] §6 Step 3 is defined after Step 1 has reduced the data to unit noise
  ($y\mapsto(y-\alpha^*)/\sigma_*$). [PD] Step 1 states that the reduction leaves $\mathfrak E_n$ unchanged, and
  $\mathfrak E_n$ has the density clause only. The derivation identifies $\mathrm{Bad}_t$ with the bad set of Lemma D⁺
  in the original problem without saying why the size clause survives the reduction.
- *Why it matters.* The derivation is offered as complete from the lines it lists. The lemma is not in doubt.
- *Fix.* Add to item 2: "By [PD] §6 Step 1 and L-SCALE §3 item 4 (with item 6), for every set $\mathcal S$ of models
  $\Pi(d_H(f,f_0)>\epsilon_n\ \text{or}\ S\in\mathcal S\mid D)$ is the same for the original data and for the unit-noise
  data; take $\mathcal S=\{|S|>|S_0^{\mathcal C}|+C_1M\}$." Add `Dept/wave2/shared/L-SCALE.md` §3 items 4, 6 to Parts D
  and G.

**CF-2 [minor]. F-1 and Lemma N4: say exactly where the frozen sentence of note 4 holds.**
- *Problem.* F-1 says that with an empty target "a fixed multiplier may do". It does: under A8(a) and A8(b) with
  $S_0^{\mathcal C}=\emptyset$, Theorem 3(iii) gives $\Pi(S=\emptyset\mid D)\to1$ almost surely, so the display of (I-b)
  holds with every $M_n$, even bounded. So "the multiplier must diverge", read law by law, is false for these laws.
- *Why it matters.* The judge has to rule reading or change. My view: reading. The sentence explains why the
  statement, which covers all laws under A8, is written with $M_n\to\infty$; Lemma N4 proves this for every law with a
  nonempty target, and every law in (II-b) has one.
- *Fix.* In F-1 replace "may do" by the Theorem 3(iii) sentence above, and add: "The sentence is read as a statement
  about the class of laws: for every law with a nonempty target a fixed multiplier fails (Lemma N4)." No change to
  the frozen text.

**CF-3 [minor]. Lemma N5(d): the Rademacher example has an empty target.**
- *Problem.* With $y=\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$, $\beta^{\mathcal C}=0$ and $S_0^{\mathcal C}=\emptyset$. Under
  A8(b) the posterior then concentrates on the empty model (Theorem 3(iii)), which has no coefficient posterior. The
  matrix identity is correct, but the "two covariances" belong to models the posterior leaves.
- *Why it matters.* Note 5 compares posterior spread with sampling variability; the example should have both.
- *Fix.* Take $y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$. Then $\beta^{\mathcal C}=(1,1,1)$, $S_0^{\mathcal C}=\mathcal C$,
  $u$ is unchanged and the computation is the same. The frozen note fixes only $E(\varepsilon^2_{\mathcal C}\mid x_{\mathcal C})$,
  so this stays inside the signed text.

**CF-4 [minor]. Part E, numerical check of Proposition SH: the reported numbers do not support "agrees".**
- *Problem.* For $C_\beta=1.2$ the file reports medians $0.19,\ 0.10,\ 0.22,\ 0.26$ against predicted
  $0.18,\ 0.13,\ 0.10,\ 0.07$, and calls this agreement within noise. The last two are from 20 and 8 replications,
  are more than twice the prediction and go the wrong way.
- *Independent run (mine).* Exact draw of the centred $3\times3$ Gram matrix of $(x_1,x_2,\varepsilon)$ (Wishart,
  $n-1$ degrees of freedom), the four model probabilities from (P1), 4000 replications per cell. Medians of
  $\Pi(1\in S\mid D)$ at $n=10^3,10^4,10^5,10^6$:

  | $C_\beta$ | simulated median | formula at $Z=0$ |
  |---|---|---|
  | 0.8 | 0.041, 0.019, 0.008, 0.004 | 0.038, 0.018, 0.008, 0.004 |
  | 1.2 | 0.172, 0.127, 0.100, 0.063 | 0.173, 0.131, 0.099, 0.074 |
  | 1.35 | 0.317, 0.290, 0.276, 0.271 | 0.316, 0.294, 0.273, 0.254 |

  So the formula is right and the file's own numbers are too noisy to show it.
- *Fix.* Replace the numbers by a run with enough replications, or delete the paragraph. Either put the script in
  the repository or describe the run so that it can be repeated. It is not a proof step.

**CF-5 [minor]. Proposition SH, closing paragraph: "the constant $C$ of the headline cannot be below 1" needs its scope.**
- *Problem.* $C=C_L\sqrt{M_0}$ is a function of $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$. The example has a target of
  size 1, so it says nothing when $s_{\mathcal C}=0$.
- *Fix.* Write: "for every choice of the constants with $s_{\mathcal C}\ge1$". Add the reason in one line: the example
  satisfies A3 and A4 with every $A\ge1$, $L\ge1$, A5 with every $c_\psi$ once $n\ge c_\psi$, and A6 with every
  $\bar\kappa>0$ once $\beta_n^2\le\bar\kappa$.

**CF-6 [minor]. C.9, note 8: one line is missing for (I-a).**
- *Problem.* The frozen note says the proof of (I-a) bounds $E_x\Delta(x)^2$. Lemma ID bounds
  $\|h\|^2=(\hat a-\alpha_{\mathcal C})^2+\|\beta-\beta^{\mathcal C}\|_2^2$.
- *Fix.* Add: "$E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$."

**CF-7 [minor]. Elementary facts (brief item 4): three need a line; the others can stay.**
- *Lemma N2.* "The two laws have the same design law … so $\mathrm{TV}=E[\ldots]$" uses: for two joint laws with the
  same marginal of the design, the total variation distance is the expectation of the conditional one. Add one line
  (densities with respect to the common design law times Lebesgue measure).
- *Note 1, Lemma N4(ii), Proposition SH.* They use the law of Gaussian quadratic forms given the design:
  $\|P_S\varepsilon\|^2\sim\sigma^2\chi^2_{|S|}$ and $\mathrm{RSS}_S\sim\sigma^2\chi^2_{n-1-|S|}$ when the centred
  columns of $S$ are linearly independent. Part D lists only "$\chi^2$ moments". Add the fact and the rank condition
  (true on $\mathcal E$, and almost surely in the two examples).
- *C.7 Step 2.* [DES] (P), second sentence, is applied at $M=1$ and needs $1\le\sqrt n/\log n$. This holds for every
  $n\ge3$ (the minimum is $e/2$ at $n=e^2$). Add the clause.
- No line needed: the two one-dimensional normal facts (note 1, Lemma N4), $-\log(1-u)\le u+u^2$, $P_SC=P_S$.

**CF-8 [minor]. Parts D and G and the header: pins, one unused item, one name clash.**
- *Pins.* The REVISIT line of the header covers [LS], [PD] §3.3, §5, §6 and DIST-1. (II-b) also rests on [DES] v1.1
  and [SC] (2)(c); Part I on [SC], [HL] §4 and [PM] Lemma M0. Give each a commit or sha as for Lemma D⁺ and add them
  to the REVISIT line.
- *Unused item.* (P3), second half ([SC] (1)(d)), is not used anywhere. Proposition SH uses the product formula
  $D_S=\prod_l\{(n+1)\lambda_l+1\}/(\lambda_l+1)$, which is in the proof of [SC] (1)(b). Correct the row.
- *Name clash.* The "B1", "B2" cited inside [DES] and [PD] are the W3-DIST bridge lemmas
  (`Wave3/W3-DIST/work/E_bridges/B1.md`), not the theorem B1 that the header excludes. Say so in one sentence.

**CF-9 [minor]. C.7, "Alternative to [DES]": two sentences of the file do not hold on its event.**
- *Problem.* On the alternative's event only the columns of $J$ are known to be retained. So "$p_{\rm ret}=|\mathcal C|$"
  (C.7 Step 2) and "all columns are retained on the events used" (Part E, dropped-column bullet) are not true there.
  Steps (b)–(f) still run, because they use only the columns of $T$, $T\in\Omega$ (as $p_{\rm ret}\ge|J|\ge|T|$) and
  the design-measurability of the event.
- *Fix.* Either mark the alternative as not the proof of record, or add these two clauses to it.
