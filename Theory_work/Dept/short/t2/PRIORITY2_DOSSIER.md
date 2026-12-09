# Priority-2 dossier: two candidate route changes for Theorem 2 + Corollary 1

Author: F2 (Team T2), 2026-12-08. **Sketch level. No proof is written here and nothing is executed.** Assumptions,
statement and frozen constants are unchanged in both candidates. Floor used throughout: the same-proof plan of
`CP_A.md` §4, **≈ 480 lines of THM2.md ≈ 11.7 pp** (Part B ≈ 120, Part C ≈ 190, Part D ≈ 66; 41 lines ≈ 1 page).

What I read for this file: `A0i_cited_proofs.tex` l.442–561 and l.815–1085 in full; `A4_cor2g_part1.tex` l.120–279 and
l.700–765; `audit/O4` §7, `audit/N1` X10–X11 and §3, `audit/F3` §I.0–I.C, `audit/O2` §1–2; headers and declaration
lists of the Lean files named below (not their proofs). Every claim I did not check myself is marked UNVERIFIED.

## 0. Summary

| | P1: the §A.1-style core (Part C) | P2: one concentration statement (Part B) |
|---|---|---|
| Thm 2 length vs floor (BRIEF metric: tools count) | 480 → **≈ 447 lines, ≈ 10.9 pp** (−0.8 pp) | 480 → **≈ 472 lines, ≈ 11.5 pp** (−0.2 pp) |
| appendix as a whole | same −0.8 pp | ≈ −1.2 pp, **only if** the lemma is printed once for Thm 2 and Cor 2G |
| already written and checked in the paper | 5 of its 6 steps (`lem:B-aux-fd`) | the lemma itself (`A4:lemE3`, signed with Cor 2G) |
| new mathematics | one step: the size-tail denominator (≈ 8 lines) | none; a port and an inclusion check |
| frozen constants, onsets | none moves | none moves; internal $n_B$, $c_1$, $c_2$ change |
| Lean statements and `FDConclusion` | unchanged | unchanged |
| Lean work | ≈ 1.2–1.6k lines of `ThmS/FD` rewritten, net ≈ −0.5k | none required; optional new module ≈ 0.6–0.9k |
| coordination | T2 only | T1, Cor 2G (out of T2's scope), manager |

Recommendation at the end (§4): **neither is clearly worth it against 11.7 pp; if one is opened, P1 first.**

---

## 1. Candidate P1: the §A.1-style core (Part C)

### 1.0 How P1 relates to `lem:B-aux-fd` (`A0i_cited_proofs.tex` l.815–1064)

`lem:B-aux-fd` is a complete proof of Theorem FD: same two conclusions, same class hypotheses (E), (F$_\lambda$),
(F$_w$), (BM), same $j_0$, $C_{\rm fd}=C_*$, $c_0$, same $m^\sharp_n$. Compared with the signed Part C, step by step:

| step | signed Part C | `lem:B-aux-fd` | P1 |
|---|---|---|---|
| good event | (G1)–(G4); (G2) over all $T$, $\lvert T\rvert\le m^\sharp_n+s_0$ | (G1), **(G2) for $S_0$ only**, (G3), (G4) (Step 1) | = `lem:B-aux-fd` |
| scale of $b=b_0s_y^2$ | separate event $\mathcal B_n$, Chebyshev | **on the good event** ((2c)) | = `lem:B-aux-fd` |
| $Q^c$ against projections | $\eta_n$ corrections, $E_n$, C.4(c), (d) | **one two-sided bound** (`lem:B-score`(f)), baseline $\mathsf a_J$ ((2a), (2b)) | = `lem:B-aux-fd` |
| size tail, denominator | Laplace window, Taylor, $\{E'\le2N\}$ | **the same Laplace window** (Step 3) | **goes further**: closed form and a Gamma lower bound |
| supersets | C.5, C.6 | Step 4, one chain, factor $2^j$ | = `lem:B-aux-fd` |
| underfitting | C.7, C.8; $\min(V_S/8,n/5)$ by cases | Step 5; the same $\min$ by concavity; same $\frac14$, $\frac18$, $\frac n5$, $\frac1{32}$ | = `lem:B-aux-fd` |
| (G4), threshold $C_*\log n$ | own union bound | own union bound, same count | = both (kept) |
| assembly | C.9, two paragraphs | Step 6, one $\mathcal U$ | = `lem:B-aux-fd` (already in the same-proof plan) |

So: **P1 = `lem:B-aux-fd` as written, with one step replaced (the denominator of the size tail).** It keeps the signed
(G4) and the signed statement of Theorem FD. Of my earlier options, C2, C3 and C5 are inside `lem:B-aux-fd` (C5 in a
cleaner form than mine: no monotone substitution is needed). C1 is the one new step. **C4 and C6 are left out**: C4
((G4) without its own union bound) is one seat's derivation and changes how $C_*$ is read; C6 changes `FDConclusion`.

A correction to the brief's premise. Thm 1's `lem:B-aux-core` Step 3 (l.552–553) uses $\Gamma(a+1)\ge(a/e)^a$, which
gives $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$: a factor $a=\bar a_n\approx n/2$. The signed window gives $\sqrt n$. With the
present cutoff ($R_{m^\sharp_n}\le n^{-(s_0+2)/2}$) the factor $n$ leaves a bound of order 1, not $n^{-1/2}$. **So Thm 1's
step cannot be copied as it stands.** Two repairs, both inside the frozen window:
- **(a), proposed:** the sharper bound $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ (two lines, below). Nothing else moves.
- **(b), fallback:** keep Thm 1's bound and take the cutoff one half-power deeper, $R_m\le n^{-(s_0+3)/2}$ (in Lean:
  `mcut n p s0 K (log n/6)` in place of `mcut … 0`; `window_min_le` covers every $t\le\log n$). This moves the
  internal cutoff, hence the windows of (F$_w$) and (G3) and the check of B.5(iv) (it still fits: the slack in
  $C_q\log n$ is $\frac{sA+3.5s+6.5}{\log2}\log n-(2s+1)$). UNVERIFIED beyond this arithmetic.

### 1.1 Sketch

Skeleton (statements in one line; "=" means verbatim from the signed text or from `lem:B-aux-fd`):

1. **Setting, classes $\mathcal X_n(p)$, $\mathcal X^{\rm BM}_n(p)$, losses, Theorem FD, (C.1).** = signed.
2. **Two-sided bound.** $\|(I-P_T)y_c\|^2\le Q^c_T$ for every $T$; $Q^c_T\le\|(I-P_T)y_c\|^2+\mathsf r\|y_c\|^2$,
   $\mathsf r\le\frac2{n+1}$, when $\lambda_{\min}(G_T)\ge N\varphi_0^2\ge1$. (= `lem:B-score`(f); one line from A.4(b), (c).)
3. **Lemma C.1.** = signed, plus (c): $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ for $\nu>0$.
4. **Good event.** (G1), (G3), (G4) = signed; (G2′) $\|P_{S_0}e_c\|^2\le C_As_0\log n$. $P_e(\mathcal G_n^c)\le5/n$.
5. **On $\mathcal G_n$** (= `lem:B-aux-fd` (2a)–(2c)): $\|y_c\|^2\le4n(M+1)$, $\mathsf r\|y_c\|^2\le8(M+1)$;
   $\mathsf a_J:=2b+\|(I-P_{S_0\cup J})e_c\|^2\in[N(1-\bar\delta_n),2n]$ for $|J|\le m^\sharp_n$; $b_0/2\le b\le8b_0(M+1)$.
6. **Size tail.** $E_e[\mathbf 1_{\mathcal G_n}\pi(|S|>m^\sharp_n)]\le C_Tn^{-1/2}$.
7. **Supersets.** $E_e[\mathbf 1_{\mathcal G_n}\sum_{j_1<|J|\le m^\sharp_n}\ell(S_0\cup J)/\ell(S_0)]\le e^{\bar\rho}K_{s_0,j_1}(c_qr_n)^{j_1+1}$, $\bar\rho=16(M+1)$.
8. **Underfitting.** (a) $\ell(S)/\ell(S')\le(2p)^{s_0}(n+1)^{s_0/2}$ always; (b) on $\mathcal G_n$, if $|J'|\le j_0$ and
   $S$ misses a member of $J^{\rm samp}$: $\ell(S)/\ell(S')\le2^{s_0}e^{\bar\rho}n^{-2}$.
9. **Proof of Theorem FD.** = `lem:B-aux-fd` Step 6 (one family $\mathcal U$; the superset term added for $Z^{\rm(i)}$).

Steps that differ from the signed proof, with the key inequality:

- **(4), (5): one event for $S_0$.** $\|(I-P_{S_0\cup J})e_c\|^2=\|e_c\|^2-\|P_{S_0}e_c\|^2-\chi^2_J$, so (G1), (G2′), (G3)
  give the lower bound of $\mathsf a_J$; the union over all $T$ in the signed (G2) is not needed.
- **(5): scale on the good event.** $\|y_c\|^2\ge\|(I-P_{S_0})e_c\|^2\ge N/2$ and $\|y_c\|^2\le2nM+2\|e_c\|^2$, so
  $b\in[b_0/2,8b_0(M+1)]$ on $\mathcal G_n$. The event $\mathcal B_n$ and its Chebyshev bound go.
- **(6): the one new step.** On $\mathcal G_n$ the score is monotone in $b$, so
  $\pi(S)\le\frac{w(|S|)}{w(s_0)}\cdot\frac{D_S^{-1/2}(2b_-+Q^c_S)^{-\nu}}{D_{S_0}^{-1/2}(2b_++Q^c_{S_0})^{-\nu}}$. The numerator
  integrates over $\mathbb R^N$ to a constant free of $S$ (signed (C.2)). For the denominator, (2) gives
  $Q^c_{S_0}\le\|e_c\|^2+\bar\rho/2$; with $x:=b_++(\|e_c\|^2+\bar\rho/2)/2$ the factor $e^{\|e_c\|^2/2}$ of $1/f_0$ is
  absorbed by $$\Gamma(\nu)\,x^{-\nu}e^{x}\ \ge\ \Gamma(\nu)\,\nu^{-\nu}e^{\nu}\ \ge\ e^{-1/2}\nu^{-1/2}\qquad(x>0),$$
  the first step because $x-\nu\log x$ is least at $x=\nu$, the second by C.1(c). Proof of C.1(c): $g(t)=\nu\log t-t$
  has $g'(\nu)=0$, $g''\ge-1/\nu$ on $t\ge\nu$, so $\Gamma(\nu+1)\ge\int_\nu^{\nu+\sqrt\nu}e^{g}\ge\sqrt\nu\,e^{-1/2}\nu^\nu e^{-\nu}$.
  Result: the same $\sqrt n\,\sqrt{D_{S_0}}\,R_m$ as signed. The window $I$, Taylor's formula, $c_{\rm IG}$ and
  $\{E'\le2N\}$ go.
- **(7).** $\big(\frac{2b+Q^c_{S_0}}{2b+Q^c_S}\big)^\nu\le\big(1+\frac{\chi^2_J+\mathsf r\|y_c\|^2}{\mathsf a_J}\big)^\nu\le\exp\{\frac{\mathsf u_n}2\chi^2_J+\bar\rho\}$,
  then the signed truncation and C.1(b). $\eta_n$, $\rho_n$, C.4(d) go.
- **(8)(b).** $2b+Q^c_S\ge\mathsf a_J+V_S$ and $2b+Q^c_{S'}\le\mathsf a_J+\mathsf r\|y_c\|^2$, so the factor is at most
  $e^{\bar\rho}(1+V_S/\mathsf a_J)^{-\nu}\le e^{\bar\rho}\exp\{-\min(V_S/8,n/5)\}$ ($\nu\ge n/2$, $\mathsf a_J\le2n$, concavity of
  $\log$). $V_S\ge\frac14\Delta_S$ from (G4) and $c_0\ge4C_*$, and $c_0/32\ge s_0(A+1)+2$: as signed. $E_n$, C.4(c) go.

### 1.2 Estimated length against the floor

| block (THM2.md lines) | floor | P1 |
|---|---|---|
| setting, Theorem FD, notation, two-sided bound | 32 | 33 |
| C.1 | 12 | 14 |
| size tail | 34 | 15 |
| good event and its probability | 19 | 17 |
| consequences on $\mathcal G_n$ | 18 | 13 |
| supersets | 19 | 16 |
| underfitting | 25 | 20 |
| $n_0$, proof of Theorem FD | 20 | 20 |
| blank lines | 11 | 9 |
| **Part C** | **190** | **≈ 157** |

Part C: 190 → ≈ 157 lines (4.6 → 3.8 pp). **Whole proof: 480 → ≈ 447 lines, 11.7 → ≈ 10.9 pp (−7%).** With the
fallback of the stopping rule (keep `lem:B-aux-fd`'s window in the size tail): ≈ 167, whole proof ≈ 11.1 pp. Adding C4
would take 6 more lines. For comparison, `lem:B-aux-fd` as printed is 250 tex lines (≈ 190 THM2.md lines) with its
notation and explicit constants; the figure above assumes the same compression as the same-proof plan.

### 1.3 Error risk

- **Frozen constants.** None moves. $C_*$: threshold of (G4), taken verbatim. $c_0$: $4C_*$ in $V_S\ge\frac14\Delta_S$,
  $\frac1{32}$ through the unchanged $\min(V_S/8,n/5)$, strictness through $n\ge c/(c-c_0)$. $j_0$: window of
  (F$_\lambda$), count in (G4), tail exponent $\frac{j_0+1}2\ge s_0(A+\frac12)+1$. $C_q$, $n_{C_q+1}$: untouched under
  repair (a), because $m^\sharp_n$ and the class are unchanged. $C_E$, $n_E$: $C_{\rm FD}$ and $n_{\rm FD}$ still depend
  only on $(s_0,A,M,\varphi_0,g_0,c)$. $C_{\rm sel}$: untouched (Part B).
- **Already proved in the paper, and by whom checked.** Steps (4), (5), (7), (8), (9) are `lem:B-aux-fd` Steps 1, 2,
  4, 5, 6. Check record: the appendix councils `Dept/proofs_fix/COUNCIL_R1/FABLE.md:76`, `NEON.md:40` (all nine onset
  conditions, Steps 1–6 incl. (G1)–(G4)) and `COUNCIL_R2`. Same constants as the signed text: `audit/O4` §3 and §7,
  `audit/N1` X11. I re-read l.815–1064 for this dossier and found no step that fails; that is one more reading, not
  a line check. The signed THM2.md was checked separately (THM2.md §5, §7 P2-2); P1 would retire that text for Part C.
- **New.** Step (6): the denominator through the Gamma bound, and C.1(c). The closed-form idea was reached
  independently by the lead, N2 and me; the self-contained Gamma bound and the exact constant are mine alone
  (**UNVERIFIED by a second seat**). The `proofs_fix` record for Thm 1's own Gamma line (l.552) I did not look up
  (**UNVERIFIED**).
- **Where it could fail.** (i) The porting of `lem:B-aux-fd` from $\mathbf 1^\perp\subset\mathbb R^n$ to the contrast
  coordinates of §A.3, and from `lem:B-score`, `lem:B-aux-det` to A.4, A.5: `lem:B-aux-fd` uses rank-one determinant
  updates where A.4(e) uses interlacing; both give the same bound, but the citation map must be redone. (ii) The $n_0$
  list changes (it becomes `eq:B-fd-nfd`); a dropped condition would be the typical slip. (iii) Repair (a) versus
  Thm 1's cruder Gamma bound, as explained in §1.0: a writer who copies Thm 1's line loses a factor $\sqrt n$.
- **Not a risk for the theorem, but a cost:** the Lean core follows THM2.md, not `lem:B-aux-fd` (§1.4).

### 1.4 Lean impact

Signed Lean statements (`thm_th_select`, `cor_fixed_effects`), `FDClass`, `Ziv`, `Zi`, `BM`, `msharp` and the black box
`FDConclusion` (`ThmS/Integrate.lean:41`): **unchanged**. Shared modules and `ThmS/{Statement,Consts,Design,Reduce,
Integrate,Summaries,Proof}`: untouched. In `ThmS/FD` (4,744 lines, 3,893 code; code lines from `audit/O2` §1.2):

| file (code lines) | under P1 |
|---|---|
| `SizeScale` (147) | deleted |
| `SizeDen` (292) | rewritten: closed form and Gamma bound, est. 100–140 |
| `SizeTail` (312) | `sizeTail_general` (125) restated on the good event; prior-tail lemmas kept |
| `GoodDefs` (62), `GoodG12` (147), `Good` (44) | (G2) redefined for $S_0$ only; its union bound goes (est. −60) |
| `OnGood` (294) | rewritten around $\mathsf a_J$; `onGood_c`, `onGood_En`, `onGood_d` go (est. → 180) |
| `Super` (328) | the one-superset proof redone with the two-sided bound (est. 150 lines touched) |
| `Under` (336) | `under_ratio_good` (81) and `u_score` redone (est. 150 touched); signal and crude bounds kept |
| `Threshold` (261), `Frame` (265) | `NCond` list and its "eventually" proofs change (est. 100 touched) |
| `UnderMass` (195), `Assembly` (264), `Main` (322) | constants only ($e\to e^{\bar\rho}$), est. 60 touched |
| `GoodG34` (163), `SuperExp` (220), `Chi` (209), `Defs` (34) | untouched |

Rough size (**UNVERIFIED**: from headers and declaration lists, nothing built): about 440 code lines deleted outright,
about 1.0–1.3k rewritten, net `ThmS/FD` ≈ 3.9k → ≈ 3.3k code lines. Lean has no Gamma lower bound today: Thm 1's Lean
size tail (`Dist/LemmaX/{SizeTail,DenAux}`) also uses a window (`den_analytic`), not the paper's Gamma line. The
same-proof plan needs no Lean change at all, so all of this is extra work.

### 1.5 Verification plan

1. F2 writes Part C along §1.1, each line tagged with its source line in `A0i_cited_proofs.tex` or "new".
2. One Opus seat does a clause-by-clause diff against `lem:B-aux-fd`: every inequality is an A0i line or is on the
   "new" list. Expected new list: step (6) denominator, C.1(c), the changed $n_0$ conditions.
3. Two independent line checks (one Neon, one Opus, blind to each other) of the new list and of the frozen-constant
   map of §1.3.
4. Astra reviews the whole Part C; the Fables answer in writing.
5. Lean prototype, only if HQ wants evidence before the owner's go: the Gamma bound and the closed-form denominator
   as one light single-file check (Lean Dept); then `OnGood`.

Stopping rule: if step (6) fails a check and is not repaired inside C.1(c), keep `lem:B-aux-fd`'s Step 3 as printed
(+10 lines; P1 is then exactly the older proof). If any check touches (G4), $V_S\ge\frac14\Delta_S$, the $\frac1{32}$
step or the $j_0$ exponent, stop P1 and return to the same-proof plan: P1 takes those lines verbatim, so a discrepancy
there means a porting error.

### 1.6 Confidence

Correctness: high, because five of six steps are printed and council-checked with the same frozen constants and the
sixth is eight lines reached by three seats; the residual doubt is the port, not the mathematics. Length: ±10%; it
rests on block counts and on my earlier drafted text for the same-proof plan, not on a written P1.

---

## 2. Candidate P2: one concentration statement (Part B)

### 2.1 Sketch

Source: `A4:lemB` and `A4:lemE3` (`A4_cor2g_part1.tex` l.177–263; working proof `Dept/b1/COR2G.md` §1.1–1.2).

1. **B.1′** (= `A4:lemB`). For $\mathsf x$ with $E\mathsf x^2=1$ and sub-Gaussian factor $c\ge1$:
   (a) $Ee^{\lambda\mathsf x^2}\le(1-2\lambda c^2)^{-1/2}$; (b) $P\{|n^{-1}\sum(\mathsf x_i^2-1)|\ge\tau\}\le2e^{-n\tau^2/(640c^4)}$,
   $0<\tau\le1$; (c) $P\{|n^{-1}\sum\mathsf x_i|\ge\tau\}\le2e^{-n\tau^2/(2c^2)}$.
2. **B.2′** (= `A4:lemE3` without its whitened-block item (i)). Let $\delta:=51L^2\sqrt{\{q\log(9p)+t+3\}/n}\le\frac18$ and
   $\Gamma_T\succ0$ for $|T|\le q$. Off probability $e^{-t}$, for every $w$ with at most $q$ nonzero entries:
   $|n^{-1}\sum_i(w^\top\zeta_i)^2-\operatorname{Var}(w^\top\zeta)|\le\delta\operatorname{Var}(w^\top\zeta)$ and
   $|n^{-1}\sum_iw^\top\zeta_i|\le\delta\operatorname{sd}(w^\top\zeta)$. This event lies in
   $\mathcal E_1\cap\mathcal E_2(q)$, and gives $\|\mu\|^2\le2(n-1)\operatorname{Var}(x^\top\beta^*)$.
3. **B.5′.** $\mathcal A_n:=\mathcal E_3(q_n,\log n)$. (o) $P(\mathcal A_n^c)\le1/n$. (i), (iii)–(vii): verbatim, because they
   are deterministic on $\mathcal E_1\cap\mathcal E_2(q_n)$. (ii): $M_E=2\bar\kappa$ from A6. Lemma B.4 goes.
4. **Step 4.** $n_{A,L}$ goes ($1/n\le r_n$); $n_B$ becomes the onset of $\delta\le\frac18$ at $(q_n,\log n)$.

What differs from the signed proof: B.1–B.3 use one-sided Chernoff bounds for one direction, a net with the
augmented vector $(1,\zeta_T)$ and two events; here there is one two-sided Bernstein bound, two nets and one event.
The key step is the inclusion, at $\delta\le\frac18$: $\hat s_j^2/\operatorname{Var}(x_j)\in[1-\delta-\delta^2,\frac32(1+\delta)]\subseteq[\frac12,2]$,
and $n^{-1}\sum(a+w^\top\zeta_i)^2\ge(1-\delta)a^2+(1-2\delta)\operatorname{Var}\ge\frac12(a^2+\operatorname{Var})$.

**Constants (the check the brief asks for).** I re-did the inclusion arithmetic and the probability count of
`A4:lemE3` ($51^2/2560\ge1$; $p^{q'}(2\cdot9^{q'}+5^{q'})e^{-q\log(9p)-t-3}\le e^{-t}$) and the Bernstein step of `A4:lemB`(b)
($E|Y|^k\le1.21\,k!(8c^2)^k\le\frac{k!}2\,160c^4(8c^2)^{k-2}$): they hold. Since the new event is inside
$\mathcal E_1\cap\mathcal E_2(q_n)$ and the window is the same $q_n=\min\{p,\lceil C_q\log n\rceil\}$:
**$\varphi_0=\varphi/2$, $g_0=c_\psi/8$, $c=C_\beta^2/16$, $C_q$ and the onset $n_{C_q+1}$ all survive unchanged.** $\Gamma_T\succ0$
holds because B.5 is stated at an $n$ where A5 holds on sets of at most $q_n$ predictors.

### 2.2 Estimated length against the floor

Two ways of counting, and they give different answers.

- **Thm 2 with the tools it uses (the BRIEF §2 metric).** At the floor B.1–B.3 are ≈ 49 lines. `A4:lemB`, the net
  paragraph and `A4:lemE3` without item (i) are ≈ 65 tex lines ≈ 50 THM2.md lines. The replacement is as long as what
  it replaces. The gain is B.4, the proof of (o), $n_{A,L}$ and $n_B$: **Part B 120 → ≈ 112; whole proof 480 → ≈ 472
  lines, 11.7 → ≈ 11.5 pp.**
- **Appendix as a whole.** Cor 2G prints `A4:lemE3` in any case. If it is printed once, in the shared tools, the text
  standing in §A.3 Part B falls to ≈ 70 lines (F3's figure) and the appendix loses ≈ 50 lines ≈ 1.2 pp; more if
  Thm 1 uses the same lemma (T1's decision; LATER for Cor 2G). **Thm 2's own count does not fall by this.**

### 2.3 Error risk

- **Frozen constants and onsets.** None moves (§2.1). Internal objects that change: $c_1$, $c_2$ disappear; $n_B$
  becomes "$n\ge166{,}464\,L^4\{(C_q\log n+1)(\log9+A\log n)+\log n+3\}$ from there on", still a function of $(s,A,L)$;
  $M_E=2\bar\kappa$ in place of $2s^2\bar\kappa/\varphi^2$; $P(\mathcal A_n^c)\le1/n$. So $C_E$, $n_E$ keep their stated
  dependence. Note 3 of the signed text names $\mathcal A_n$ and "$P^*(\mathcal A_n)\to1$": still true.
- **Already proved, and by whom checked.** `A4:lemB`, `A4:lemE3`: proved in COR2G.md §1.1–1.2, signed 2026-12-06 by HQ
  under owner delegation (advisers Fable and Astra agree; lemma table row at COR2G.md l.1694). I did not read that
  council record (**UNVERIFIED**); I re-derived the two lemmas' arithmetic as said above.
- **New.** Only the port: predictors in place of Cor 2G's candidates, and the remark that A5 gives $\Gamma_T\succ0$.
- **Where it could fail.** (i) The lemma needs $\Gamma_T\succ0$; the signed B.3 does not. Fine for Thm 2; for a shared
  copy, Cor 3's use is unchecked (F3, **UNVERIFIED**). (ii) `A4_cor2g_part1.tex` still carries seven `\todo` port
  notes, one of them next to this lemma's use (constant $c_\psi/4$ against $g_0=c_\psi/8$): the tex is not final.
  (iii) Thm 2 (§A.3) would depend on a lemma that stands in Cor 2G's section: it must move to the tools, which edits
  a file outside T2's scope.

### 2.4 Lean impact

Signed Lean statements and `FDConclusion`: unchanged. In Lean, B.1–B.3 and B.5(o), (ii) are Thm 1's design modules,
shared (`Design/{B1,B2,LDes,BR}`, `LinAlg/Net`, `Probability/SubExp`: 3,481 lines, 2,787 code); `ThmS/Design.lean`
(284 code) holds B.5(i)–(vi). `A4:lemE3` is not in Lean. Two options:
- **Leave Lean as it is.** Lean keeps proving the event by Thm 1's route; the paper uses `lemE3`; one more row in
  `PAPER_DELTA_thm2.md`. No Lean work. Lean already takes (E) from Thm 1's $\mathcal E_0$ with $M_E=2\bar\kappa$ (row R1).
- **Formalise `lemE3`.** A new design module, est. 600–900 lines (**UNVERIFIED**; Gaussian decoupling for (a), two
  nets, the inclusion). The old modules can go only if Thm 1's Lean also switches (T1), so net Lean length rises
  unless both theorems move.

### 2.5 Verification plan

1. Manager and T1 lead decide first whether `lemE3` becomes a shared tool. Stopping rule: if not, stop. P2 then has
   no length benefit for Thm 2.
2. F3 writes Part B′: `lemB`, `lemE3` ported, B.5′.
3. One Opus seat diffs it against COR2G.md §1.1–1.2 line by line.
4. Two independent line checks (Neon, Opus) of the port, the inclusion at $\delta\le\frac18$, and the new $n_B$.
5. Astra reviews Part B′. No Lean prototype is needed for the first Lean option.

### 2.6 Confidence

Correctness: high, because the lemma is signed and I re-did its arithmetic, and B.5 is untouched on the smaller
event. Length: the "≈ −8 lines for Thm 2" figure is solid to ±5 lines; the appendix figure depends on a placement
decision that is not T2's.

---

## 3. Note on ST-1 ($C_{\rm sel}=2\sqrt{c_0}$); not a candidate

F3's identity holds at the level of Part B, as the lead found: for $u=\theta^*_J$, $\tilde u_j=\theta^*_j\operatorname{sd}(x_j)/\hat s_j=\beta^*_j\operatorname{sd}(x_j)$,
so $\Delta_S=\min_\gamma\|X_{S'}(\theta^*_J,-\gamma)\|^2\ge\frac n2\varphi^2b_j^2\ge\frac{C_\beta^2}4\log n$ for $j\in J_n\setminus S$. Part C cannot
see this: its signal step is $\Delta_S\ge N\varphi_0^2\theta^{*2}_j$ with $J^{\rm samp}$ defined through $\theta^*_j$ and $\varphi_0$,
and each of $\varphi_0^2=\varphi^2/4$ and $\theta^{*2}_j\ge b_j^2/2$ already carries one of the two losses. To realise ST-1:
- **Theorem FD's class.** Replace the threshold on $\theta^*_j$ by a hypothesis on the lost signal: a set
  $J^\circ\subseteq S_0$ with (SIG) $\|(I-P_S)\mu\|^2\ge c\log n$ for every $S$ with $|S\setminus S_0|\le j_0$ that misses a
  member of $J^\circ$; BM becomes $J^\circ=S_0$. (F$_\lambda$) stays for the ridge corrections only. C.8(a) moves to
  Part B (it becomes the display above), and Step 2 uses $c:=C_\beta^2/4$.
- **Lean.** `Jsamp`, `BM`, `Ziv` (`FD/Defs.lean:60–69`) and so `FDConclusion` change; `Integrate.lean:243` instantiates
  `(Cβ^2/4)`; `design_step` proves (SIG); `Under.signal_lower` moves. `Csel` in `ThmS/Consts.lean` changes, so the two
  signed mains change meaning: a new CP1 signature.
- **Paper.** §1.1 ($C_{\rm sel}$), Corollary 1's $n^*$, §6.4; and Cor 2G, which repeats $c=C_\beta^2/16$ (its (S6)).
A statement change: owner only. UNVERIFIED beyond the display above.

## 4. Recommendation

**Is either "clearly worth it" against 11.7 pp? No.** P1 takes ≈ 0.8 pp off the proof of Theorem 2 (to ≈ 10.9 pp,
−7%). Its error risk is low, since it is the paper's own older core plus one eight-line step, and no statement,
constant or Lean statement moves. But it retires the owner-signed Part C in favour of the older text, and it costs a
rewrite of about a third of `ThmS/FD` in Lean (≈ 1.2–1.6k lines for a net ≈ −0.5k), where the same-proof plan costs
none. P2 does not shorten Theorem 2 by the BRIEF's measure (≈ −0.2 pp); its real gain, ≈ 1.2 pp, is an appendix-wide
one that exists only if the concentration lemma is printed once for Thm 2 and Cor 2G, which is a joint decision with
T1 and touches a result outside T2's scope. **If HQ opens one route change, P1 first**, with repair (a) for the size
tail and the stopping rule of §1.5; P2 belongs with the one-copy-of-tools decision (CP_A D5), not with tonight's.
Together they would bring the proof to ≈ 439 lines ≈ 10.7 pp.

## LATER (outside T2's scope; not developed)

- Cor 2G: if `A4:lemE3` moves to the shared tools, `A4_cor2g_part1.tex` l.175–263 become a reference (≈ −85 tex lines there).
- Thm 1: `prop:B-conc`(a), (c) could be replaced by the same lemma (its item (ii) gives $\mathcal E^+_{\rm des}$); T1's call.
- Thm 1: `lem:B-aux-core` Step 3 and Thm 2's size tail would share C.1(c) if both use the closed form.
