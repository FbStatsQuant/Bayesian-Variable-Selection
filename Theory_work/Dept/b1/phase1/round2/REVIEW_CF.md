Overall: All nine required fixes are made and I found nothing that breaks the theorem; of the deferred rows every route stands on the records except the widest (FG) text, whose residual clause with a $V$ that is random given $W$ rests on no record, so the judge must pick the (FG) text.

# B1, phase 1, round 2 — fix-check, Council-Fable (CF)

Read: `round2/MERGED.md` (all), `round1/JUDGE_RULINGS.md`, both `CITE_VERIFY.md`, the ledger on main `903fe9dc`
(L-02, L-04, L-05, L-07, L-10, L-28, L-29), and line 299 of the Theorem 2 citation record (item 8). Not read: the
round-2 drafts, other reviews.
Re-derived at sketch level this round: (FG-0) $\Rightarrow$ (FG); (FG) $\Rightarrow$ (K) with constants in
$(k,C_0,c_0,a_0)$ only; (FJ) $\Rightarrow$ (K); Lemma R1 and the example showing that A2 is needed; SC(a), SC(b),
SC(c) as printed; the sample-projection error; the §4.3(a) support-containment proof; the numbers $626$ and
$4.7\times10^3$. Nothing is line-checked.

## Required fixes

| Item | Verdict | Reason (location) |
|---|---|---|
| J1-1 | FIXED | Part II assumes (FG) or (FJ); (K) is an internal lemma with the optimised $R$ (§2.3, §5.1, §5.2 step 5); the two round-1 conditions and item 1 carry no test; local and fourth-moment cases are Remark (5); the limits are in the statement; "design-agnostic" is gone. One wording residue in the plain English (CF2-1). Point 6: see the row table. |
| J1-2 | FIXED | (FG) has bounds free of $n$, $E[wU]=0$, $EU^2=1$, and §5.2 steps 2 and 4 say where they are used; E3, E4, E5, E2 corrected; (FJ) printed with all hypotheses and $t_3$ excluded; E8 labelled local; gated example symmetric; both council arrays in §4.2. Both arrays violate (FG) as now written ($\lambda_{\min}E[ww^\top]\to0$; unbounded $V$). |
| J1-3 | FIXED | The judge's sentence opens Part I (§3); "size-capped posterior" in §0 and the plain English; §1.2 and §2.6 say "not replaced here; open", with the points labelled heuristics and item 13's limits stated. |
| J1-4 | FIXED | $c_w$ fixed in the Setting; one window $c=c_w+s_{\mathcal C}$ and the $c_w$-dependence in Remark (3); Remark (2) and §6.3 corrected; (SZ) and (SZ-P) separated, bridge with $c_w\ge C_{\rm sz}M'$ (§2.5). |
| J1-5 | FIXED | (R1) on item 12 only; Lemma R1 with proof and the general form (§2.2); the bound on $\varkappa$ inside (R2), with the numbers and the lack-of-fit sentence; record on items 5 and 11; E5b; floor at $j_0^\varkappa$ as a NEW row; $C_*$ at $j_0^\varkappa$ (§5.3); growth near the threshold (§3, §6.1). The lemma lists A2, which the ruling's list omitted; the proposal is right (see L-29 below). |
| J1-6 | FIXED | "When A10 holds outside A9′" (a)–(c) in §4.3 with the verified counterparts; the nonlinear-effect sentence replaced; "whatever the law" narrowed in §0 and §3; §1.2 adds the A10 restriction; L-10 test proposed. |
| J1-7 | FIXED | SC(a) proved in the file with $b=4LK$ (checked line by line: the AM–GM split, $Ee^{\lvert\xi\rvert/b}\le\sqrt2$, the expansion for $\lvert s\rvert\le1/(4b)$); SC(b) on $d+x\le\sqrt n$ with $3e^{-x}$; SC(c) with $R_0$, $R_1=4R_0$ and the value at $\lambda\varkappa_n=1-1/\log n$; the projection step with $\rho=s_J-\widehat G_{J0}\widehat G_{00}^{-1}s_0$, the event, $\Delta_n$ and (DG) first; no conditioning on $X$; §1.2 row and $\mathcal E_3$ as ruled. |
| J1-8 | FIXED | §6.1 is the judge's table (A, B, C, 0) and sub-choices; old options, P-SZ and items 15–17 are one "not adopted" line; §6.6 empty. |
| J1-9 | FIXED | One label A9″, text equal to L-28 word for word; NEW; L-09 untouched; L-07 "uses"; no "(R0)", no "(R)" (searched); header sentence replaced by the verdicts. |

## Deferred ledger rows: does the route stand on the records?

| Row (§6.2) | Stands? | Basis |
|---|---|---|
| (R2), fixed $\varkappa$ | yes | Text equals the ruling's. Item 5 (Def. 11.4, Lemma 11.4, p. 22; weaker, one coordinate) and item 11 (Prop. 7, pp. 17–18) are VERIFIED as described; item 8 supporting; the necessity sentence is limited as ruled. |
| (R2), $\varkappa=1$ | yes | Text equals the ruling's. Same records; item 5, Lemma 11.4 gives the two cases named. |
| A7′$^\varkappa$(a) | yes | Text as ruled. The L-07(a) test on main already reads (4.5) of Zhang and Huang as a bound on every set, so a larger fixed window is covered. |
| (FG-0) | yes | The joint law is an instance of the class VERIFIED in V-E6 (claim 1); the added clauses only narrow it. The residual form $h(W)+\tau e$ and all four constants follow (re-derived). |
| (FG-fixed) | in part | As (FG). |
| (FG), proposed | in part | *Design clause:* stands (V-E6 claim 1 in dummy coding; $k=0$ by V-E7, Example 2.10). The bounds are regularity. *Residual clause:* stands for $V$ a function of $W$ (through (FG-0)) and for $V\equiv0$. A $V$ that is random given $W$ is on no record, and that clause is what carries the unequal-variance and shape content. "(FG-0) implies (FG)" is true, but it shows that (FG) contains one verified instance, which is weaker than L-04, where the whole verified class implies the row. See the note below. |
| (FJ) | yes | Same form as V-E7: Gaussian design with general $\Sigma$ (Example 2.10, p. 9) and an independent bounded error. The record also holds the p. 2 sentence ("continuous, symmetric, bounded noise"), which the proposed test does not cite and should. One difference to print: (FJ) does not ask symmetry and does ask a bounded density. The uniform-only fallback is not needed. |
| (K), if printed | conditional | The test is the ruling's. It stands when the family rows pass; the family proposition is in the file and I re-derived both cases; the failure cases are printed. With (FG-0) in place of (FG) it covers the narrower family only. |
| L-10 test | yes | (A5)(b), Cor. 1, Prop. 3 and the p. 6 sentence are quoted as VERIFIED in V-L10; the L-02 items are on main; the note of J1-6 1(c) is carried; the extension of Prop. 3 is marked as derived, and the derivation in §4.3(a) is correct. |
| L-07 note | yes | A note, no route; it matches the ruling and §4.3(b). |
| L-29 addition | yes, with L-02 | The lemma applies A4 to the full signal, a direction with at most $s$ nonzero entries only under A2. Prover-A's example checks: signal $N(0,1)+H_n$ with variance 2, A4 holds on sparse directions (common part at most $\sqrt{d/n}\,\lVert w\rVert$), projection zero, and the standardised residual is of order $\sqrt n$ with probability of order $1/n$. The list must be L-01, L-02, L-04, L-06, L-10. |

**Note on (FG).** A second instance of the same verified class would carry the random-$V$ clause. Take
$x=\operatorname{loc}(W)+Lz$ and $y=d^\top x+c(H)+\tau e$, with $H$ a hidden discrete factor that may depend on $W$,
$z$ and $e$ independent of $(W,H)$, and the dummies of $W$ among the candidates. Given $(W,H)$ the continuous
variables are Gaussian with a common covariance and additive means, as in V-E6 claim 1. The factor does not shift
the candidates, which is the case the verifier's flag 2 allows. The projection residual is
$c(H)-E[c(H)\mid W]+\tau e$: bounded, random given $W$, with a conditional variance that depends on $W$. If the
judge wants the widest text, this derivation belongs in the file beside (FG-0), and the test then names two
instances. Without it, (FG-0) is the text whose route stands in full.

## Remark

**CF2-1 [minor]. Residue of J1-1, point 5. §3, plain English of Part II, last sentence.**
- *Problem.* "It is known to break down, for this proof, … for sign-valued designs with at least twice as many
  candidates as observations" is false as written: with a normal residual (A9′) Part II holds on such designs. The
  qualifier of the statement is missing, and so is "elsewhere it is not known".
- *Fix.* "…and, for sign-valued designs with at least twice as many candidates as observations, whenever the
  unexplained part is independent with a fixed law whose fourth moment differs from the normal value. Outside the two
  cases above nothing is known."

## Notes (not remarks; no ruling asked)

- The statement of Part I uses $K$ for both the sub-Gaussian constant of (R1) and the cap $\min\{p,\lfloor n/2\rfloor\}$
  (§3, Setting and I(i)). The statement is frozen after phase 1.
- The Theorem 2 items marked "match to be confirmed" have no B1 record. No row depends on them: the Gaussian design is
  carried by V-E7, and the L-02 items and (4.5) are already on main. Drop them from the (FG) and (FJ) tests or have
  the verifier confirm them.
