# CHECK_F3_part1: independent check of the shortened Cor 2G, Part I (units s0, s1, s2, s3)

Checker: third Fable of Team C2G. I wrote none of the text under review. Date: 2026-12-08, 23:24 CST (round 2).
Frozen reference: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (**P1:line**). New text, in
`Theory_work/Dept/short/c2g/tex/`, **as committed in `eab8942d`**: `c2g_s0.tex` (103 lines, last change 23:18),
`c2g_s1.tex` (174, 23:17), `c2g_s2.tex` (250, 23:17), `c2g_s3.tex` (268, 23:17); 795 lines against 961. Notes:
`tex/notes/c2g_s{0,1,2,3}_corr.md`.
**This is the signed record for CP-B.** Final state: commit **`54df4e4e`** (`c2g_s0.tex` 103 lines, `c2g_s1.tex` 175,
`c2g_s2.tex` 250, `c2g_s3.tex` 268; 796 lines against 961); see the last section, "Final re-check at 54df4e4e and
check of the correspondence record". If a unit changes again, the changed passages must be re-checked.

**Round 2 (23:24).** After round 1 (files of 22:59–23:11) the orchestrator applied nine wording edits (should-fix
2–4 and three minor items). A word-level diff of each unit against the version I had signed shows exactly these
nine edits and nothing else. Each was re-checked as mathematics and is correct (list below). The four units were
rebuilt together: 0 tex errors, 0 undefined `A4:` references, 0 multiply defined labels, 0 overfull boxes, 14 pages.
Line numbers in sections A–F refer to the round-1 files; in `c2g_s0.tex` every line after 70 moved down by one.

## Status

| Unit | Finished | A math | B same proof | C constants, statements | D cross-unit | E complete | F clarity |
|---|---|---|---|---|---|---|---|
| `c2g_s0` | yes | OK | yes | identical; permitted changes exact; (D6) generalised (decision 1, adopted) | OK | OK | fixed in round 2 |
| `c2g_s1` | yes | OK | yes | identical | OK | n/a | fixed in round 2 |
| `c2g_s2` | yes | OK | yes | identical; permitted changes exact | OK | Part I(i) proved | fixed in round 2 |
| `c2g_s3` | yes | OK | yes | identical; permitted changes exact | OK | Part I(ii) proved | fixed in round 2 |

## Round 2: the nine edits of `eab8942d`, re-checked

| # | Where (file of `eab8942d`) | Edit | Check |
|---|---|---|---|
| 1 | `c2g_s0.tex:70` (D1) | "under the floor they are $\ge g$, and $h(g)\ge\frac n{n+1}\big(1-\frac1{(n+1)g}\big)$" | OK: $h$ is increasing and $h(g)=\frac n{n+1}\big(1-\frac1{(n+1)g+1}\big)$ |
| 2 | `c2g_s0.tex:53–54` size cap | "$s_0\le\min(\bar m_n,K_{\rm cap})$ (as $s_0\le s\le\bar m_n$, $s_0\le p$, $s\le n/2$), so $S_0\in\Om^w$" | OK ($s$ is an integer, so $s\le\lfloor n/2\rfloor$); same as P1:99 |
| 3 | `c2g_s1.tex:36` | "nonsingular for every $\mathsf D\subseteq\Cc$ (A9$''$)" | OK; restores P1:213 |
| 4 | `c2g_s2.tex:188` (D9)(ii) | "($\log(1+\lambda)\ge\lambda-\lambda^2/2$)" | OK; it is the inequality that gives $\nu\lambda^2/2$ |
| 5 | `c2g_s3.tex:21–22` | "$\mathsf W_J$ as in §2.4, $\chi^2_J$ of (E5$'$)" | OK; (E5$'$) is where $\chi^2_J$ is defined (`c2g_s2.tex:98`) |
| 6 | `c2g_s3.tex:27` | "$\bar\varkappa_n$ as in §2.2, $C_N$ of §2.1" | OK |
| 7–9 | `c2g_s3.tex:51, 54, 55` | the three tags read "Lemma~\ref{…}"; "(Bare numbers: lemmas.)" removed | OK; references resolve in the build |

No statement, constant, event or step is touched by these edits. The round-1 should-fix list is therefore closed;
of the round-1 minor items, the three that were applied are closed and the others need no action.

## Blocking for CP-B (errors, same-proof violations)

**None.** No mathematical error, no gap in a step, no changed event, decomposition, union bound, estimate or
constant was found in any of the four units.

## Should fix (round 1; wording only; ALL APPLIED and re-checked in round 2)

1. **DONE in the 23:11 version of `c2g_s1.tex` (re-checked: lines 65–67 now use $\mathsf y$; the other six edits of
   that version are wording only).** `c2g_s1.tex:65–67` (proof of Lemma E3, old P1:247–251). The shorthand
   $x_q:=q\log(9p)+t+3$ collided with $x_d:=d(\log p+1)+t$ of §2.3 (`c2g_s2.tex:58`).
2. `c2g_s0.tex:65–70`, closure of (D1) (old marker P1:117). Correct, but the last inference for the lower bound is
   left to the reader. Fix (about 70 characters), after "spanning $\operatorname{col}(X_{c,S})$": "under the floor they
   are $\ge g$, and $h(g)\ge\frac n{n+1}\big(1-\frac1{(n+1)g}\big)$".
3. `c2g_s3.tex:27`: "$C_N$ as in §2.2": $C_N$ is a constant of §2.1 (`c2g_s2.tex:12`). `c2g_s3.tex:21–22`: "$\chi^2_J$
   … as in §2.4": $\chi^2_J$ is defined in (E5$'$), §2.3 (`c2g_s2.tex:98`); the old text has the same slip
   (P1:655–656). Fix: "$C_N$ of §2.1" and "$\chi^2_J$ of (E5$'$)".
4. `c2g_s3.tex:51–55`: the tags "[\ref{A4:lem3.3}(a), …]" with the note "(Bare numbers: lemmas.)" are harder to read
   than anything in the old list. Fix: "Lemma~\ref{…}" in the three tags (about +60 characters; the writer's notes,
   §4 item 5, offer it).

## Decisions for the orchestrator (not errors; all three adopted by the orchestrator, 23:19)

1. **(D6) is stated with a general floor $g$** (`c2g_s0.tex:87–90`; old P1:131–133 had the floor $N\varphi_0^2$).
   `W2_RULES.md` §3 does not list this change; the s0 notes record it ("brief's choice"). Same proof
   (`lem:B-aux-det`(c) gives it directly), and its single use, (U3) at `c2g_s3.tex:206`, takes $g=N\varphi_0^2$ from
   (F$_\lambda$) and is exactly the old inequality. My view: keep it (it matches the new (D5) and removes a forward
   reference to $\varphi_0$); add it to the list of permitted changes in the CP-B record.
2. **Cuts outside the tangent list of `CP_A.md` §3** (rule 13 says "nothing else"). All are commentary or
   restatements; none carries a step; each is recorded in the unit's notes. For the record: P1:638–639 second
   sentence ("The size tail above the cutoff is not needed …"; `c2g_s3.tex:4–5`); P1:448–450 (when (d)–(f) bind) and
   P1:560 ("If $d_t\ge\bar m_n$ …") in `c2g_s2`; P1:301 (order of the proofs of Lemma SC) in `c2g_s1`; P1:43–48 (the
   letter-clash paragraph, replaced by one sentence as K0 of CP-A planned) in `c2g_s0`. I see no loss.
3. `c2g_s1.tex:56`, Lemma E3(ii): "the events … of Lemma~\ref{lem:B-des}". Today the events are defined in
   Section `sec:B-cited` (`A0d_cited.tex`:75–96) and used by `lem:B-des`. The wording is right only after T1's
   planned merge (s1 notes, §4 item 3). Integration item.

## Minor (round 1; the first three were applied and re-checked in round 2)

- `c2g_s1.tex:36`: "$\Corr(x_{\mathsf D})$ is nonsingular (A9$''$)" lost "for every $\mathsf D\subseteq\Cc$" (P1:213).
- `c2g_s0.tex:53–54`: "If $\pret=p$ and $n\ge2s$, then $S_0\in\Om^w$" lost its reason (P1:99:
  $s_0\le\min(\bar m_n,K_{\rm cap})$, as $s_0\le s\le\bar m_n$ and $s_0\le\min\{p,n/2\}$). One clause.
- `c2g_s2.tex:187–188`, (D9)(ii): the inequality used, $\log(1+\lambda)\ge\lambda-\lambda^2/2$, is not named. One clause.
- `c2g_s3.tex:69`: (S1) now reads "(E0) holds", so it also contains (C), which P1:702 did not list. True and unused.
- The two facts "$d+2\sqrt{dx}+2x\le2d+3x$" and "$R_0^2\le48(d+x)$ as $\varkappa<\frac32$" are stated three times
  (`c2g_s1.tex:109–110`, `c2g_s2.tex:76–78`, `c2g_s3.tex:87–89`). Consistent; s2 and s3 could cite Lemma SC.
- `c2g_s2.tex:40–52`: tags use plain names ("E3", "\S2.5") instead of `\ref`; consistent with the manual numbering.
- `c2g_s0.tex:7–10`: the "Inputs" list does not name `lem:B-des`, which §1.2 cites (same as P1:30–32).
- `c2g_s3.tex:93`: the vector in (F$_\lambda$) is $a$ with coordinates $a_j$ (rule 3.2); Lemma 3.2 has a constant
  $a_j$ (`c2g_s3.tex:131`). Local scopes; no confusion in context.

## A. Line check of the new text (every display recomputed)

**`c2g_s0`.** Opening, Inputs, Symbols ($\varkappa\ge1$ is in R2, $K\ge1$ in R1: `03_assumptions.tex`:211, 221): OK.
§0.1 (`lem:B-scale`(a)–(d),(f) are deterministic; (P0)): OK. §0.2: `lem:B-score`(h) is the right item (response scale:
$v\sim\mathrm{IG}(\nu,b+Q_S/2)$ with $b=b_0s_y^2$, $Q_S=s_y^2\,\mathrm{RSS}_S$); the translation sentence is exact
($M_S=U^\top\mathsf M_SU$; $U^\top P_{X_S}U$ is the projection onto $\operatorname{col}(X_{c,S})$ because $CP_{X_S}=P_{X_S}$;
$G_S$ unchanged); (0.1) OK. Size cap, (0.2), §0.3: OK. (D1): push-through identity, $h(\lambda)=\frac{n\lambda}{(n+1)\lambda+1}$,
$0\le h<\frac n{n+1}$, $h$ increasing, so all three claims hold: OK (see should-fix 2). (D2): OK. (D3): three bounds
from `lem:B-aux-prior`(a), `lem:B-aux-tail`(b),(c); $\sum_Sw=1$: $p\,B(k+1,2p-k)=\frac12/\binom{2p-1}k$ and the integral
form is the one the paper states (`02_model_method.tex`:131): OK (also checked exactly for $p=2,3,7,40,200$). (D4): OK.
(D5) both halves from (D1) under their separate hypotheses: OK. (D6): OK. (D7), two claims, `lem:B-post`(a),(b): OK.
(D10) from (D5)(upper) on $(S_0,S)$: OK. (D11): OK.

**`c2g_s1`.** Lemma B (a),(b),(c): OK ($\frac{\sqrt2+1}2=1.2071\le1.21$; $1.21\cdot64=77.44\le80$;
$\lambda=\tau/(2v)\le1/(2\mathsf c)$; $e^{-n\tau^2/(4v)}$, $4v=640c^4$). Nets: OK. Lemma E3: probability
($51^2/2560=1.016$; $3e^{-3}=0.149$), (i), (ii) ($\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$): OK. "What the design event
gives": `lem:B-des`(i),(iii),(iv),(v) under their hypotheses; (iii) gives $c_\psi/4\ge g_0$: OK. Lemma SC (a), (c),
(b): OK ($\frac{2}{1-1/4}\le3$; $\frac32d\log2\le R_0^2$; $5e^{-2}<1$; $6\mathsf b^3\ge16\mathsf b$). Display (LM), stated
for all real $d,x>0$: the two-line proof is right (the difference is exactly $-x$); also checked numerically on
200,000 random pairs $(d,x)$. Lemma PR: OK ($\frac{2\delta}{1-2\delta}\le3\delta$, $(1+3\delta)\delta\le2\delta$,
$(1-2\delta)^{-1}\le1+5\delta$).

**`c2g_s2`.** §2.1: the two identities for $\lambda$ recomputed; OK. §2.2: OK. Lemma 2.1: (D) $e^{-t}$; (N1$'$)
$4e^{-t}$; (S): radius $48[q(A\log n+2)+(\log n)^2]\le C_R^2(\log n)^2$, count $\frac6{e-1}=3.49\le4$; total $9e^{-t}$: OK.
Lemma 2.2: (E0), (E1$'$) ($25.3+2+1.7=29$; $29n\le44N$), (N2$'$) ($3.4\{10d+6Ad\log n+8t\}\le(34+21A)(d\log n+t)$),
(N3$'$), (E2$'$), (E3$'$), (E4$'$), (E5$'$): OK; the items listed as valid for $1\le t\le(\log n)^2$ use only (a)–(c).
§2.4 Steps 1–5: OK (Step 5: $16\cdot4^{s_0}e^{\rho_w}e^{-2t}\le C_5e^{-2t}\le e^{-t}$). §2.5: OK
($\Lambda\ge32C_x,8C_P,8B$ give $\lambda_S/4$; $\Lambda\ge48/\log2$ and $t\le8n/\Lambda$ give $3t$). (D9): laws OK; closures:
(ii) Chernoff at $\lambda=\sqrt{2x/\nu}$ gives $e^{-2x+x}$: OK; (i) at $u=2\lambda_{\rm LM}$ the Chernoff bound is exactly
the left side of (LM) at $d=2\nu$: OK; (iii) $\E e^{\chi^2_r/4}=2^{r/2}$ and Markov: OK. §2.6 bullets: OK. The line for
$C_X$ (old gap, P1:592): $2v(2C_d+4)t+4(C_P+\Lambda)t\le C_Xt$ with $v\le2$, and $C_v\le C_X$: OK. Proposition 2.7
($5e^{-t}$, $10e^{-t}$): OK. (D8), window inequality, $C_\star^2t/n$: OK. Proof of Part I(i): OK.

**`c2g_s3`.** §3.1 and the line $C_*(5,2,26)=184+3\log27=193.8875$: OK. Lemma 3.1: probability $9/n+3/n$; radius of
(G4$'$): $s_0+x_G\le(Aj_*+j_*+2s+1)\log n\le(\log n)^2$ by the named condition of $n_{\rm II}$: OK. (S1), (F$_\lambda$)
through $\mathcal E_2(q)$ ($a^\top G_Ta\ge\frac n2\Var(w^\top\zeta)\ge\frac n4\varphi^2\lVert a\rVert^2\ge N\varphi_0^2\lVert a\rVert^2$): OK.
(S2) with (3.1) ($n^3\le(n+1)^2(n-1)$): OK. (S3)–(S6): OK. Lemma 3.2: OK. Lemma 3.3 (b), (a), (c): OK ($\frac12e^{1.3}\le e$;
radius $2(8+3A)(c_w+s)\le C_R^2$). (U2) (i)–(iii), (U3): OK. Lemma 3.5 (identity $\frac\varkappa2(A-a)$ recomputed): OK.
§3.5 (a), (b), PIP bound, HPM/MPM: OK.

## B. Same proof (old step → new place; the correspondence notes were verified against both texts)

| CP-A step | Old (P1) | New | Verdict |
|---|---|---|---|
| K0–K3 intro, reduction, coordinates, window | 11–109 | s0:2–61 | same |
| K4 (D1)–(D7), (D10), (D11) | 111–136, 157–171 | s0:62–102 | same; (D1), $\sum w=1$, (D5) closed as in `w1/A_linecheck_part1.md` §1.3; (D6) in general form |
| K5 Lemma B, nets | 175–208 | s1:4–31 | same (in-house proof, compressed) |
| K6 whitened blocks, Lemma E3, design event | 210–279 | s1:33–89 | same |
| K7 Lemma SC | 281–360 | s1:91–149 | same; Remark SC (1), (2) inline; (LM) labelled |
| K8 Lemma PR | 362–390 | s1:151–174 | same |
| K9–K10 constants, level, sequences, $n_{\rm I}$ | 399–453 | s2:7–55 | same; only $\delta_n$ changed (rule 4) |
| K11 $\mathcal E_t$, Lemmas 2.1, 2.2 | 455–519 | s2:57–125 | same events, same counts |
| K12 §2.4 Steps 1–5 | 521–564 | s2:127–167 | same |
| K13–K16 far, good, Prop. 2.7, Hellinger, Part I(i) | 566–631, 137–156 | s2:169–250 | same; (D8), (D9) moved in; $C_X$ line added |
| K17 §3.1, $n_{\rm II}$ | 641–689 | s3:7–56 | same; two redundant conditions dropped (rule 6) |
| K18 $\mathcal G_n$, Lemma 3.1 | 691–766 | s3:58–123 | same event; (S1)–(S3) by citation at $t=\log n$; (F$_\lambda$) by the $\mathcal E_2(q)$ form (rule 9) |
| K19 Lemmas 3.2, 3.3 | 768–827 | s3:125–175 | same |
| K20 (U2), (U3), Lemma 3.5 | 829–922 | s3:177–234 | same; (U1) is (D11) |
| K21 §3.5 | 924–960 | s3:236–268 | same; the union of $\mathcal G_n^c$ and the two tail events is named $\mathcal B_\varepsilon$ |

Nothing was strengthened, weakened or replaced. The only items that are not word-for-word reductions are the ones
`W2_RULES.md` §3 prescribes, plus (D6) (decision 1) and the name $\mathcal B_\varepsilon$ (same event).

## C. Constants and statements

- **Mechanical comparison** (script, formula by formula, after normalising macros): every formula of P1:399–410
  (§2.1), of the conditions (a)–(f) (P1:436–447) and of the statements of Lemmas 3.2, 3.3, 3.5, (U2), (U3), $K_\varepsilon$
  is found unchanged in the new units. In P1:417–431 the only formula not found is $\delta_n$ (rule 4). In §3.1 the
  only ones are $\tilde\delta_n$ (now "$\varepsilon_2$ at $t=\log n$, that is" the same expression) and dropped
  parentheticals. In §1 the differences are displays set inline. By reading: the 15 retained conditions of
  $n_{\rm II}$, $C_{\mathfrak q}$, $\mathfrak q_n$, $\lambda_n$, and all of $\Delta^{\rm s}_n,\omega^{\rm s}_n,\varepsilon'_n,\varepsilon^\flat_n,\iota_n,\upsilon_n,\delta''_n$ are identical.
- **Lemma statements.** Lemmas B, E3, SC (a)–(c), PR, 2.1, 2.2, Prop. 2.7, Lemmas 3.1, 3.2, 3.3, 3.5: same hypotheses
  and conclusions, except: the standing line "$n\ge\max\{n_{\rm I},n_c\}$" (resp. $n_{\rm II}$) said once per section; the
  two inline facts in Lemma SC; (E3$'$), (S1), (S2), (S3) as below.
- **Permitted changes, each done exactly, each use valid:**
  - $\delta_n$ with $\log(9n^A)$ (`c2g_s2.tex:31`): $\delta_n(q,t)\le\delta_n$ for $2\le p\le n^A$, $t\le(\log n)^2$. Uses:
    hypothesis of Lemma E3 in Lemma 2.1; Lemma PR with $\delta=\delta_n$ (said at `c2g_s2.tex:105`; in §3 the same
    holds on $\mathcal E_3(q,\log n)$); conditions (b), (e) and the sequences of §3.1. Every use needs an upper bound only.
    $n_{\rm I}$, $n_{\rm II}$ are now free of $p$.
  - (D5) in two halves (`c2g_s0.tex:81–86`). Lower half: (U2)(iii) with the floor on $T=S'$ and $\eta(N\varphi_0^2)=\eta_n$.
    (D10) = upper half on $(S_0,S)$: Step 1 of §2.4 ($g_0$ on $S_0$ by (WF)), Lemma 3.2 ($N\varphi_0^2$ on $S_0$ by
    (F$_\lambda$) at $J=\emptyset$). The floor is on the right set in each use.
  - (D8), (D9) in §2.8, §2.6 with their labels; absent from `c2g_s0`.
  - (E3$'$) first clause for $1\le t\le(\log n)^2$; at $t=\log n$ it is (S3) clause 1 with
    $\tilde\delta_n=\varepsilon_2(\log n)=44K^2\sqrt{\log n/n}+1.5C_N(q+1)\log n/n$, the old formula (P1:662). (S2) clauses 1–2
    are (E1$'$), (N2$'$) at $t=\log n$ exactly. (S2) clause 3, (S3) clause 2, (S4), (S5), (S6) are unchanged.
  - (F$_\lambda$) by $\mathcal E_3\subseteq\mathcal E_2(q)$ (Lemma E3(ii)); P1:728–736 dropped; no `lem:B-floor`.
  - $n_{\rm II}$: "$n\ge5$", "$\log n\ge2$" dropped; their three uses ((U2) $n\ge4$; (U3) $\log2+\frac12\log(n+1)\le\log n$;
    Lemma 3.3(b)) follow from $\log n\ge8$, which the list now states. "$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$" kept and
    named at the radius of (G4$'$).
  - (3.1) is in Lemma 3.1 (S2); used in Lemma 3.2 and (U2)(iii). (D7) third claim, (U1), Lemma `A4:cor3.4`,
    Remark `A4:remSC`: removed; nothing refers to them.
- **Labels.** All labels of rule 3.1 for Part I are defined once; no `\todo`, `\Aimp`; no reference to a removed item.

## D. Cross-unit consistency

Checked every use across units: §3 uses Lemma 2.1 at $t=\log n$, conditions (a)–(c), (E0), (E1$'$), (N2$'$), (E3$'$),
(Dev), (N1$'$), (S), $C_R$, $\bar\varkappa_n$, $\delta_n$, $\mathrm{BF}_J$, $\mathsf W_J$, $S_J$: all stated in `c2g_s2` with
these names and ranges. §2 and §3 use Lemmas B, E3, SC, PR, (WF), (DG), (E), (C), (LM): stated in `c2g_s1`. All use
(P0), (0.1), (0.2), §0.2, §0.3, (D1)–(D7), (D10), (D11): stated in `c2g_s0`. (D9)(i) cites `\eqref{A4:eqLM}`, which
`c2g_s1.tex:143–145` states for all real $d,x>0$. A build of the four units together (two pdflatex passes, in my
scratch directory): 0 tex errors, 0 undefined `A4:` references, 0 multiply defined labels, 0 overfull boxes, 14
pages. The only wording slips are should-fix 3.

## E. Completeness

Part I(i) is proved at `c2g_s2.tex:240–250` with $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, which depend
only on $(s,A,c_\psi,\bar\kappa,K,\varkappa)$ (so not on $c_w$, and not on $L$); $n_0(M)$ depends on $L$, $c_w$, $n_{c_w+s}$.
Part I(ii)(a), (b) (three claims), with $C_{\rm sel}(s,A,\varkappa)=4\{\max_{s_0\le s}c_0^\varkappa\}^{1/2}$ free of $c_w$ and
the onsets depending on $c_w$, is proved at `c2g_s3.tex:236–268`. Both match the statement
(`04_main_results.tex`:266–287).

## F. Clarity

No cut made a step harder to check than in the old text, apart from the four should-fix items and the minor items
above. The bracket tags on $n_{\rm I}$, $n_{\rm II}$, the written radius arithmetics, the $C_X$ line and the standing
lines are gains.

## What I did and did not do

Did: read the rules, the plan, the statement, all of P1, the old line check and the cited `lem:B-*` statements; read
each unit in full in its final form and recomputed every display and numeric step; checked each cited lemma's
hypotheses at the point of use; verified the correspondence notes against both texts; ran the mechanical formula
comparison, the exact check of $\sum_Sw=1$, a numeric check of (LM) and of $C_*$, and the build.
Did not: re-prove the outside lemmas `lem:B-*` (statements and hypotheses only); run numeric tests of the matrix
inequalities or the Gamma tails (no numpy/scipy on this machine; they are checked by hand above); check Part II or
the remark unit (second Fable's scope).

## Signed verdict

| Unit | Same proof | Correct |
|---|---|---|
| `c2g_s0` | yes | yes |
| `c2g_s1` | yes | yes |
| `c2g_s2` | yes | yes |
| `c2g_s3` | yes | yes |

The verdict is for the four files of commit `eab8942d` (round 2). The round-1 should-fix items were wording; all
are applied and re-checked.

**Summary (15 lines; lines 10–14 describe round 1, now closed as stated in "Round 2").**
1. All four Part I units are finished and were checked in their final form (795 lines against 961).
2. Blocking for CP-B: nothing. No error, no gap, no same-proof violation.
3. Every display and numeric step was recomputed; every cited lemma's hypotheses were checked at the point of use.
4. Same proof: all 22 steps K0–K21 map to the new text with the same events, model classes, union bounds and counts ($9e^{-t}$, $12/n$, $5e^{-t}$, $10e^{-t}$).
5. Constants: §2.1, §3.1, (a)–(f), the 15 kept conditions of $n_{\rm II}$ and every lemma statement are identical (script and reading); the only changed formula is $\delta_n$.
6. Permitted changes are done exactly and every use is valid: $\delta_n$ with $\log(9n^A)$; (D5) in two halves with (D10) as its consequence (floor on the right set in all three uses); (E3$'$) at $t=\log n$ gives (S3) clause 1 with the old $\tilde\delta_n$; (F$_\lambda$) through $\mathcal E_2(q)$; (3.1) in Lemma 3.1.
7. Closures are correct: (D1) by eigenvalues, $\sum_Sw=1$, (D5), the two Gamma tails (upper tail through the new display (LM) of Lemma SC(b)), the chi-square bound, the $C_X$ line, both radius arithmetics.
8. Cross-unit: every item one unit takes from another is stated there under the same name; joint build of the four units has 0 errors and 0 undefined `A4:` references.
9. Completeness: Part I(i) and I(ii) are proved with $c_H$, $M_0$, $C_{\rm sel}$ as defined and with the dependence claims of the statement.
10. Should fix 1 (already done at 23:11 and re-checked): `c2g_s1.tex:65–67`, the symbol $x_q$ collided with $x_d$ of §2.3; now $\mathsf y$.
11. Should fix 2: `c2g_s0.tex:65–70`, add the last inference of the lower bound in (D1) (one clause).
12. Should fix 3–4: `c2g_s3.tex:21–22, 27` ("$C_N$ of §2.1", "$\chi^2_J$ of (E5$'$)"); `c2g_s3.tex:51–55`, write "Lemma" in the tags instead of "(Bare numbers: lemmas.)".
13. Decision 1: (D6) is now stated with a general floor $g$; harmless and recorded in the notes, but not on the list of `W2_RULES.md` §3; accept it explicitly in the CP-B record.
14. Decision 2–3: a few commentary sentences were cut beyond the CP-A tangent list (no step lost); Lemma E3(ii) says "events of Lemma B-des", right only after T1's merge.
15. Verdict for each of `c2g_s0`, `c2g_s1`, `c2g_s2`, `c2g_s3`: same proof yes; correct yes. Signed, third Fable, 2026-12-08 23:17 CST; re-signed for commit `eab8942d` after round 2, 23:24 CST.

## Final re-check at 54df4e4e and check of the correspondence record

Date: 2026-12-08, 23:50 CST. Text checked: the four Part I units as committed in `54df4e4e` (the working tree is
identical to that commit for these four files).

### 1. Part I re-check

`git diff eab8942d 54df4e4e -w` on the four units, and a word-level diff against the versions I signed in round 2:
only `c2g_s1.tex` changed, in exactly two places.

| Where | New text | Check |
|---|---|---|
| `c2g_s1.tex:56–57`, Lemma E3(ii) | "… and so does $\mathcal E_0$ if $s_0\le q$; that is, $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$ when $s_0\le q$" | OK. $\mathcal E^+_{\rm des}(q)=\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$, and $\mathcal E_0$ is obtained only for $s_0\le q$; the old wording (P1:237–238) left the condition off the inclusion. Every use is covered: §1.2 assumes $s_0\le q$; §2.8 and (F$_\lambda$) use only $\mathcal E_3\subseteq\mathcal E_2(q)$, which is unconditional |
| `c2g_s1.tex:173–174`, end of the proof of Lemma PR | "The second display is $\mathsf A=\emptyset$, where $\rho=\mathsf s=\mathsf W_{\mathsf D}-\sqrt n\,\bar u_{\mathsf D}\bar\varepsilon$ and $\lVert\bar u_{\mathsf D}\rVert\le\delta$ give the coefficient $\delta$" | OK. With $\mathsf A=\emptyset$: $J=\mathsf D$, $\mathsf v=u_{\mathsf D}$, $\rho=\mathsf s_J=\mathsf s$, so $\lVert\rho\rVert\le\lVert\mathsf W_{\mathsf D}\rVert+\delta\sqrt n\lvert\bar\varepsilon\rvert$, and $\widehat G\succeq(1-2\delta)I$ gives the factor $1+5\delta$. Same facts as P1:379, 384, 388 |

Nothing else changed. No statement's content, constant, event or step is affected.

**Part I: same proof, correct, at 54df4e4e: yes** (each of `c2g_s0`, `c2g_s1`, `c2g_s2`, `c2g_s3`).

### 2. The correspondence record for Part I, checked against the text

Record checked: `cpb_front.md` §3 (items 1–9, 13–17 concern Part I) and §4; the four notes files
`tex/notes/c2g_s{0,1,2,3}_corr.md`, parts 1–3.

**(a) Is the list of `cpb_front.md` §3 complete?** Not quite. Every difference that matters mathematically is
there. The following differences between the frozen Part I and the four units are in the unit notes but not in §3:

| # | Missing from §3 | Where | Proposed addition |
|---|---|---|---|
| C1 | Lemma E3(ii) ends "… $\subseteq\mathcal E^+_{\rm des}(q)$ when $s_0\le q$" (the old text attached "if $s_0\le q$" to $\mathcal E_0$ only) and its parenthetical pointer (P1:238) is dropped; the proof of Lemma PR has a closing clause on the coefficient $\delta$ | `c2g_s1.tex:56–57, 173–174` | a new item: "Lemma E3(ii): the inclusion is stated 'when $s_0\le q$' (a precision of the same claim; Astra). Lemma PR: one closing clause in the proof" |
| C2 | The hypotheses "$n\ge\max\{n_{\rm I},n_c\}$" (§2) and "$n\ge\max\{n_{\rm II},n_c\}$, on $\mathcal G_n$" (§3) are standing lines; Lemmas 2.1, 2.2, Prop. 2.7, Lemmas 3.1, 3.2, 3.3, 3.5 and §3.4 no longer repeat them | `c2g_s2.tex:4–5`, `c2g_s3.tex:59, 126` | a new item (it changes the wording of seven statements, not their content) |
| C3 | Item 8 omits one marker closure: P1:267 ("reconcile the constant"), closed by "(iii) ($\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$)", with "(iv)$'$" corrected to "(iv)" | `c2g_s1.tex:80–81` | add to item 8 |
| C4 | Item 9 is not the full list of explicitness additions. Not named there: the "used at" tags on the conditions of $n_{\rm I}$ and $n_{\rm II}$ (with "$\log n\ge8$" stated in the $n_{\rm II}$ list); the two claims of (D3) named in §2.5; "$t\ge\log C_5$" in Step 5; "(2.1) holds ($M\ge C_\star^2M_{0\star}$; $\log n\ge M/C_\star^2$)"; "$\lambda\le\lambda\varkappa<1$"; "$\rho_n\le1$" in §3.5(a); the clauses added in `eab8942d` ((D1) last inference; $\log(1+\lambda)\ge\lambda-\lambda^2/2$) | rows of kind X in the notes | end item 9 with "…; the 'used at' tags on the threshold conditions; and the further one-clause justifications listed as kind X in the tables of Appendix B" |
| C5 | Item 17 is not the full list of commentary cuts outside the tangent list. Also cut (all commentary, restatement or provenance; none carries a step): P1:34–36 (two sentences of "Results used as inputs"), 142–143 (where `lem:B-hell`(b) is stated), 153 ("These are laws under the posterior, not under the data"), 349 (pointer to `lem:B-aux-chi`(a)), 451–453 in part ("In addition $n\ge n_c$ … is required"), 466–468 (parenthetical of Lemma 2.1), 556–557 ("for every data set in the domain"), 630–631 ("through condition (a), $n_0(M)\ge e^{s/c_w}$"), 659–660 ("they dominate the sequences at $t=\log n$"), 960 ("(b) also uses $n_\beta$"). P1:400 is not cut but moved to the end of §2.8 | notes of s0, s1, s2, s3 | add these line numbers to item 17 |
| C6 | Form only: four displays are now inline or a sentence with the same bound (P1:528, 594, 614, 752); the union of $\mathcal G_n^c$ and the two tail events of §3.5 is named $\mathcal B_\varepsilon$; the titles of §0, §0.1, §0.2, §0.4 are shorter; (D4) no longer points to `lem:B-score`(f); local letters $\mathsf y$ (proof of Lemma E3) and $\mathsf m$ (proof of (E2$'$)) | notes | one sentence in §3, or a pointer to Appendix B |

**(b) Is each Part I item of §3 accurate?** Yes: items 1–7, 13, 14, 15, 16 are stated exactly as the text has
them (item 16: (E0) adds (C), and (E1$'$) adds the bound on $\bar\varepsilon$; item 4: $\tilde\delta_n$ is the old
formula; item 9: $[2v(2C_d+4)+4(C_P+\Lambda)]t$ with $v\le2$ is the line of `c2g_s2.tex:208`). Items 8, 9, 17 are
accurate but incomplete (C3, C4, C5). The paragraph "Not changed" is accurate.

`cpb_front.md` §4 (table): the Part I rows are accurate. Two additions: the row of removed commentary names six
pieces but not the rest of the CP-A tangent list (P1:390, 414–415, 532, 540–541, 606, 619–620, all cut); and
eq. (3.1), moved from (U2) into Lemma 3.1 (S2) and used by Lemma 3.2 and (U2)(iii), is a "moved" item with no row
(it is item 7 of §3).

**(c) Do the notes tables tile the old text, and do they point to the right new lines?**
- Tiling (script over the old-line column of the four tables): P1:11–960 is covered with no gap of content. The
  only old lines in no row are blank lines and eight environment delimiters (P1:113, 171, 263, 351, 715, 766, 831,
  893). (D8), (D9) (P1:137–156) are covered by the s2 table.
- New lines: `c2g_s1_corr.md`, `c2g_s2_corr.md`, `c2g_s3_corr.md` point to the right lines of the final files,
  exactly. `c2g_s0_corr.md` was written for the 102-line file; the final file has 103 lines, so its rows from (D1)
  on are off by one: (D1) 65–71, (D2) 72–73, (D3) 74–78, (D4) 79–81, (D5) 82–87, (D6) 88–91, (D7) 92–94, (D10)
  95–98, (D11) 99–102 (and $\nu$, $w$ are on line 36, not 37, in its constants table). Nowhere is a pointer off by
  more than one line.
- Stale text in the notes (no effect on the mathematics): `c2g_s3_corr.md` §4 item 5 still describes the tags as
  "[\ref{…}]" with the note "(Bare numbers: lemmas.)"; they now read "Lemma~\ref{…}" and the note is gone. The
  clauses added in `eab8942d` are not recorded in `c2g_s0_corr.md` (two), `c2g_s2_corr.md` (one) and
  `c2g_s3_corr.md` (three wording edits); the size lines of `c2g_s0_corr.md` (102 lines, 8,738 characters) and
  `c2g_s3_corr.md` (20,537 characters) predate them.

**(d) Constants (part 2 of the notes), checked as strings on the final units.** Script, formula by formula after
normalising macros, re-run at `54df4e4e`, and the two blocks read side by side:
- old §2.1 (P1:402–409): $M_E$, $M_C$, $B$, $g_0$, $c_D$, $\rho_w$, $\vartheta$, $\lambda$, $\Gamma$, $C_j$, $C_N$, $C_d$, $C_P$,
  $C_x$, $\Lambda$, $C_Q$, $\bar b$, $C_\beta'$, $C_v$, $C_X$, $C_\star$, $C_5$, $M_{0\star}$, $c_H$, $M_0$: all 25 identical
  (`c2g_s2.tex:9–17`).
- old §2.2 (P1:420–430, 438–446): (2.1), $j_1$, $d_t$, $C_R$, $\bar\varkappa_n$, $\varepsilon_1$, $\varepsilon_2$, $\varepsilon_3$,
  $\Delta_n$, $\omega_n$, $\lambda_2$ and every sub-condition of (a)–(f): identical; $\delta_n$ differs by the one
  permitted symbol.
- old §3.1 (P1:643–687): $j_*$, $C_A$, $\tau_j$, $C_*$, $c_0^\varkappa$, $C_{\rm sel}$, $c$, $c'$, $\varphi_0$, $\eta_n$, $\rho_n$,
  $J_n$, $J^{\rm samp}_n$, $K_{s_0,j_1}$, $\delta''_n$, $\upsilon_n$, $\Delta^{\rm s}_n$, $\omega^{\rm s}_n$, $\varepsilon'_n$,
  $\varepsilon^\flat_n$, $\iota_n$, $\lambda_n$, $\mathfrak q_n$, $C_{\mathfrak q}$ and the 15 kept conditions of $n_{\rm II}$:
  identical (`c2g_s3.tex:9–55`); $\tilde\delta_n$ is the old expression, introduced as "$\varepsilon_2$ at $t=\log n$".
- The constants tables of the four notes list these with the right new lines (s0: off by one, as in (c)).
  Their statement "no constant changed, added or removed" is true.

**Correspondence record for Part I: complete and accurate: yes, with these corrections** (C1–C6 to `cpb_front.md`
§3; the two additions to §4; the line shift and the stale sentences in `c2g_s0_corr.md`, `c2g_s3_corr.md`,
`c2g_s2_corr.md`). None of the corrections concerns a step, a statement's content or a constant.

Signed, third Fable, 2026-12-08 23:50 CST, for commit `54df4e4e`.
