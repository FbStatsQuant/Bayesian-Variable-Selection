# CIT-A: cite-and-delete audit, probability and random-design results of §A.1 (Team T1, CP-A)

Agent CIT-A (Opus 5.5), 2026-12-08, branch `dept/theory-t1-short`. Scope: `A0i_cited_proofs.tex` (Lemmas B-aux-subg,
B-aux-chi, B-aux-transfer; Proposition B-conc proof), `A0d_cited.tex` (B-conc statement, Proposition B-cutoff),
`A0e_design.tex` (Lemma B-des and what follows), `A0c_tools.tex` (Lemma B-window). Line numbers are those of the frozen tex.

## 0. Revision: owner rule (TEAM_BRIEF §9) applied

This report follows TEAM_BRIEF §9 (same proof, only shorter). Every item gets one of three verdicts:
- **EXACT-STEP**: the published result states exactly a step our proof takes. Cite it and delete our proof of that step.
- **KEEP**: no exact match.
- **OWNER OPTION**: a published result or another event would replace the step. Listed in §6 only, not developed.

Separately, each item lists the same-proof cuts that need no citation, tagged TANGENT / DUPLICATE / INLINE /
BOOKKEEPING / WRITING. **Main finding.** Exact citations save almost nothing (about 3 lines). The yield is in duplicates:
- Lemma B-des restates Proposition B-conc.
- §A.3 re-proves B-conc(a), (c) and Lemma B-aux-subg verbatim.
- Three parallel window computations.

The two large cuts change the proof, so they go in the owner options (§6):
- transfer $\to\mathcal E_2$: about 70 paper lines and 1,306 Lean lines;
- Oliveira (2016) for $\mathcal E_2$: about 60 paper lines.

## 1. Sources checked, and what was verified

| Source | Verified against the text? | What it says (as published) |
|---|---|---|
| Boucheron, Lugosi, Massart, *Concentration Inequalities*, OUP 2013, §2.3 and **Theorem 2.1** | **yes** (pre-publication PDF of the book, ch. 2, p. 25; the theorem number is the same in print, the page may differ) | $X$ centred is in $\mathcal G(v)$ if $\log Ee^{\lambda X}\le\lambda^2v/2\ \forall\lambda$. §2.3: if $X\in\mathcal G(v)$, then $P\{X>t\}\vee P\{-X>t\}\le e^{-t^2/(2v)}$. Thm 2.1: if $EX=0$ and $P\{X>x\}\vee P\{-X>x\}\le e^{-x^2/(2v)}$ for all $x>0$, then $E X^{2q}\le2\,q!(2v)^q\le q!(4v)^q$ for every integer $q\ge1$. "$\operatorname{Var}\le v$" is only Exercise 2.16 |
| Vershynin, *High-Dimensional Probability*, CUP 2018 (1st ed.), **Theorem 4.6.1** | **yes** (author's 1st-edition PDF) | $A$ is $m\times n$ with independent, **mean zero**, sub-gaussian, **isotropic** rows, $K=\max_i\lVert A_i\rVert_{\psi_2}$. For $t\ge0$, $\sqrt m-CK^2(\sqrt n+t)\le s_n(A)\le s_1(A)\le\sqrt m+CK^2(\sqrt n+t)$ with probability $\ge1-2e^{-t^2}$. $C$ is an absolute constant. Also (4.22): $\lVert m^{-1}A^\top A-I_n\rVert\le K^2\max(\delta,\delta^2)$ with $\delta=C(\sqrt{n/m}+t/\sqrt m)$ |
| Oliveira, "The lower tail of random quadratic forms, with applications to OLS and restricted eigenvalue properties", arXiv:1312.2903 **v1**, **Theorem 3.1** | **yes** (arXiv v1 PDF). The journal version (PTRF 166, 2016, 1175–1194) is **not verified**: its numbering may differ | $A_1,\dots,A_n\in\mathbb R^{p\times p}$ are i.i.d. random psd matrices whose coordinates have bounded second moments, $\Sigma=EA_1$, $\hat\Sigma_n=n^{-1}\sum A_i$, and $h\in(1,\infty)$ satisfies $\sqrt{E[(v^\top A_1v)^2]}\le h\,v^\top\Sigma v$ for all $v$. Then for $\delta\in(0,1)$: $P\{\forall v:\ v^\top\hat\Sigma_nv\ge(1-7h\sqrt{(p+2\ln(2/\delta))/n})\,v^\top\Sigma v\}\ge1-\delta$. No mean zero; $\Sigma$ may be singular (the proof restricts to its range) |
| Laurent–Massart (2000), Lemma 1 | not re-verified in this pass (already cited in the text) | — |
| Boucheron–Bousquet–Lugosi (2005) Thm 5.1; Anthony–Shawe-Taylor (1993); Sauer (1972) | **not verified against the source** (already cited in the text; only the bibliographic record, ESAIM P&S 9:323–375, was confirmed) | — |
| Rudelson–Zhou (2013); Raskutti–Wainwright–Yu (2010); Wainwright (2019) Thm 6.5, 7.16; Vershynin (2012) Thm 5.39; Koltchinskii–Mendelson (2015); Hsu–Kakade–Zhang (2012) | **not verified against the source**, not counted | — |

**Constants.** $c_1=1/576$ and $c_2=10^{-5}$ are proof constants, not frozen:
- `LOCKED_STATEMENTS.md` v1.3 contains neither.
- THM1 §1.2 and note 2 say only that $n_0^{\rm A}$ "depends on the constants only".
- $n_B$ and $n_R$ are defined in Part C (C.2).
- THM2 uses $c_2$ only in Parts 3–4 (proof).
- The signed Lean statements (`ThmD/Proof.lean`) contain neither.

So changing $c_1$ or $c_2$ is not a statement change. It does move proof text in Thm 2 and in later results that quote
the numbers, so it is still kept out of the §9 cuts.

## 2. Length ledger (paper lines in tex; about 50 tex lines per page)

| Unit | Location | Lines | Path label | Used by |
|---|---|---|---|---|
| Lemma B-aux-subg | A0i 18–47 | 30 | SHARED (through B-conc) | B-conc (a), (b), (c) |
| Lemma B-aux-chi | A0i 87–101 | 15 | (a): ON-T1 (core G1, 2c) and LATER (Cor 2G); (b): ON-T2 only (A0i:980, Lemma B-aux-fd) | |
| B-conc statement and events | A0d 75–121 | 47 | SHARED | B-des, B-floor, A0f, A1 |
| B-conc proof (a) $\mathcal E_1$ | A0i 212–232 | 21 | SHARED | T1, T2, Cor 2G, Cor 3 |
| B-conc proof (b) $\mathcal E_0$, energy, coefficients | A0i 233–267 | 35 | ON-T1; LATER (Cor 2G) | Thm 2 does not use $\mathcal E_0$ (A0g Step 1; A2 $\mathcal A_n$) |
| B-conc proof (c) $\mathcal E_2$ | A0i 268–352 | 85 | SHARED | T1, T2, Cor 2G, Cor 3 |
| B-conc proof (d) $n_B$ | A0i 353–356 | 4 | SHARED | |
| B-conc proof (e) Gram floor | A0i 357–373 | 17 | SHARED | T1 (B-des iii); T2 (B-floor Step 4) |
| B-conc proof (f) DG, ND | A0i 374–384 | 11 | ON-T1 | Thm 2 does not cite (f) |
| B-conc proof (g) window for $m_n(t)$ | A0i 385–402 | 18 | ON-T1 | $m_n(t)$ is Prop B-contract's cutoff |
| Lemma B-aux-transfer | A0i 684–731 | 48 | ON-T1 only | refs only in A0i and A1 |
| Transfer bookkeeping in proof of Prop B-contract | A0i ~737–745, ~785–800 | ~15 | ON-T1 | |
| Lemma B-des, statement + proof + 3 remarks | A0e 18–88 | 71 | ON-T1 (A0f, A1); LATER (Cor 2G, Cor 3) | |
| Lemma B-floor, Remarks, classes, B-unif | A0e 90–288 | ~199 | ON-T2 (not T1) | out of T1 scope; cross-items only |
| Prop B-cutoff (statement A0d 41–46, proof A0i ~190–201) | | ~18 | ON-T2 only ($m^\sharp_n$: B-floor Step 4, B-aux-fd); OFF-T1 | |
| Lemma B-window | A0c 292–312 | 21 | (a) SHARED; (b) ON-T1 ($n_M$) | |

**Theorem 2 duplicates (in §A.3, T2's file).** Part B of `A2_thm2.tex` re-proves this audit's items:
- Lemma A2:scalar, lines 210–228 = B-aux-subg;
- Lemma A2:sampvar, lines 229–247 = B-conc(a);
- Lemma A2:isometry, lines 248–294 = B-conc(c), the same net, constants and arithmetic;
- (B.1) at line 358 = B-conc(e).

That is about 85 lines. The Thm 2 working proof (THM2.md lines 285–352) has the same lemmas.

**Lean (import closure of `ThmD/Proof.lean`; line counts).**

| File(s) | Lines |
|---|---|
| `Probability/SubExp.lean` | 867 |
| `Design/B1.lean` ($\mathcal E_1$, $c_1=1/576$ hard-coded) | 282 |
| `Design/B2.lean` | 823 |
| `Design/LDes.lean` | 711 |
| `Design/BR.lean` | 526 |
| `LinAlg/Net.lean` (the $1/10$-net, $21^d$) | 272 |
| `Dist/Transfer.lean` + `Dist/Transfer/{Comb,Rad,Ghost,PropR,Extend}.lean` | 186 + 1,120 = **1,306** |

Only `Dist/Dist1.lean` and `Dist/Dist1/Numeric.lean` import `Dist.Transfer`. Lean cannot cite, so EXACT-STEP citations
leave Lean unchanged.

## 3. Per-item verdicts

### Item 1a: Lemma B-aux-subg (A0i 18–47)
- **(i) and (ii): EXACT-STEP.** Our proofs of (i) and (ii) are 5 lines. Replace them by:
  1. $Y$ is centred: by Jensen, $e^{\lambda EY}\le e^{\mathsf c^2\lambda^2/2}$ for all $\lambda$, so $EY=0$.
  2. So $Y\in\mathcal G(\mathsf c^2)$, and BLM §2.3 gives $P\{Y>t\}\vee P\{-Y>t\}\le e^{-t^2/(2\mathsf c^2)}$. Add the two tails to get (i).
  3. BLM Thm 2.1 with $v=\mathsf c^2$ gives (ii): $EY^{2k}\le2\,k!(2\mathsf c^2)^k$, exactly our constant.

  Hypothesis check: centred (line 1); two-sided tail (line 2). Effect on constants: none. Saving: 3 lines. Lean: none.
- **(iii): KEEP.** BLM has it only as Exercise 2.16, which is not a stated result. 2 lines.
- **(iv): KEEP.** It has bespoke constants $16\lambda^2\mathsf c^4$ and $8\lambda^2\mathsf c^4$ that feed $c_1$. No source states them.
- **Same-proof cuts:**
  - DUPLICATE: §A.3 Lemma A2:scalar (19 lines) → "Lemma B-aux-subg". SHARED; T2 owns the line.
  - Used by: B-conc (a), (b), (c) only.

### Item 1b: Lemma B-aux-chi (A0i 87–101)
- **(a): KEEP, already at citation length.** The proof is "Lemma 1 of Laurent–Massart" plus one AM–GM step, about 1 line.
  Nothing more to cut.
- **(b): KEEP.** An elementary Gamma integral with $\Gamma(x+1)\ge(x/e)^x$, 3 lines.
  - Path label: ON-T2 only. Its single use is A0i:980, inside Lemma B-aux-fd (Prop B-fd).
  - For Theorem 1 it is OFF. It is listed here so that T1's ledger does not count it.
- Saving: about 0. Used by Thm 1 core ((a)), Thm 2 FD ((b)), Cor 2G ((a)).

### Item 2: Proposition B-conc (statement A0d 75–121, proof A0i 203–402)
- **(a) $\mathcal E_1$: KEEP.**
  - A textbook Bernstein bound (e.g. Vershynin 2018, Cor. 2.8.3, not verified in this pass) gives the step only with
    an unspecified absolute constant in place of $1/576$. That is not the same step.
  - Same-proof cut, DUPLICATE (6 lines): the upper-tail computation $P(\mathsf w\ge\tfrac43)\le e^{-n/(576L^4)}$ is
    written twice, in (a) (lines 219–221) and in (b) (lines 245–249). State it once, for a fixed $w$ with
    $\lvert\operatorname{supp}w\rvert\le q'$, and apply it to $e_j$ in (a) and to $w=(\beta^*_j\operatorname{sd}(x_j))_j$ in (b).
- **(b) $\mathcal E_0$: KEEP.**
  - Same-proof cut, DUPLICATE (8 lines in A0i, 3 in A1). The coefficient bound
    $\lVert\vartheta^*\rVert^2\le\lVert\mu\rVert^2/g_0$ is proved in three places:
    - B-conc(b) "Coefficients" (A0i 257–264);
    - Lemma B-des(iv);
    - A1 Step 4, bullet 3.

    Keep one, in B-conc(b), and let the other two point to it. The "Energy" sentence is likewise repeated in B-des(iv).
- **(c) $\mathcal E_2(q)$: KEEP.** No published theorem states this step.
  - Vershynin Thm 4.6.1 (verified) needs mean-zero, isotropic rows with an absolute $C$. Our rows
    $\check\zeta_i=(1,\zeta_{i,T}^\top)^\top$ are not mean zero (that is the intercept $a$), and $\mathsf R_T$ may be singular.
  - Our proof also fixes explicit numbers ($\tfrac45$, $2$, $1/6400$, $21^{1+q'}$) that give $c_2=10^{-5}$.
  - Rudelson–Zhou, Raskutti–Wainwright–Yu, Wainwright 6.5/7.16 and Hsu–Kakade–Zhang: not verified, and none is known
    to handle the intercept, the sparse-only A4 or the centring.
  - Oliveira Thm 3.1 (verified) fits the hypotheses (no mean zero, singular $\Sigma$ allowed, L4–L2 condition). But it
    replaces our degenerate-direction / Chernoff / net argument by a PAC-Bayes one, and it forces
    $c_2\lesssim5.4\times10^{-6}$ (§6, O-2). That makes it an **OWNER OPTION**, not EXACT-STEP.
  - Same-proof cuts:
    - TANGENT, about 12 lines, confidence M. Step 1 (degenerate directions, A0i 284–296) and the preimage device in
      Step 3 exist only for singular $\mathsf R_T$. Every consumer applies $\mathcal E_2(q)$ where A5 holds on the
      window, so $\operatorname{Corr}(x_T)\succ0$ for $\lvert T\rvert\le q'$:
      - T1 (I-3);
      - T2 (B-floor Step 0);
      - Cor 2G and Cor 3 through B-des with candidate A5.

      If (c) gets the hypothesis "$\lambda_{\min}\{\operatorname{Corr}(x_T)\}>0$ for $\lvert T\rvert=q'$", then
      $\mathsf R_T\succ0$, $\rho_T<\infty$ is immediate, and the net lives on the ellipsoid directly.

      Risk: this adds a hypothesis to a shared lemma. Check that Cor 2G (`A4_cor2g_part1.tex` 237–259) and Cor 3 call
      it only under A5 before cutting. If one does not, keep Step 1.
    - DUPLICATE, about 80 lines, SHARED (T2's file): §A.3 A2:isometry plus A2:sampvar (about 66 lines) duplicate (c)
      and (a). Replace them by "Proposition B-conc(a), (c)".
    - WRITING, about 5 lines: Step 4's arithmetic and the two tails can be tightened.
- **(d) $n_B$: KEEP** (4 lines). DUPLICATE, 3 lines: B-des (P), second sentence, and its proof restate it.
- **(e) Gram floor: KEEP** (deterministic algebra).
  - Same-proof cut, DUPLICATE (about 8 lines, SHARED). Three places compute the same quantity:
    - (e) itself;
    - B-floor Step 3 (the $\varphi_0$ floor);
    - §A.3 (B.1).

    All three are "on $\mathcal E_1\cap\mathcal E_2(q)$, $u^\top G_Tu\ge\tfrac n4\lambda_{\min}\{\operatorname{Corr}(x_T)\}\lVert u\rVert^2$
    for $1\le\lvert T\rvert\le q'$". State that display once in (e). Then A5 gives $c_\psi/4$ (T1), and A7′(a) gives
    $\varphi^2/4$ (T2).
- **(f) DG/ND: KEEP.** It is bespoke: determinant ratios through Lemma B-score(d). ON-T1. WRITING, 2 lines.
- **(g) window for $m_n(t)$: KEEP.** Bespoke arithmetic in our $C_q$.
  - Same-proof cut, DUPLICATE plus WRITING (about 12 lines across (g) and B-floor Steps 3–4, SHARED). Three
    computations show "a cutoff of the form $\sigma+\lceil(\text{linear in }\log n)/\log2\rceil$ is $\le\lceil C_q M\log n\rceil$":
    - (g) for $m_n(M\log n)+s$;
    - B-floor Step 3 for $s_0+j_0$;
    - B-floor Step 4 for $s_0+m^\sharp_n$.

    One inequality covers all three: for $n\ge3$, $M\ge1$, $0\le\sigma\le s$ and $\alpha\le sA+s+2+3M$,
    $3s+1+\alpha\log n/\log2\le C_qM\log n$. That would save about 12 lines.
  - (g) alone can be written in about 10 lines instead of 18.

**Lean for item 2.** `Design/B1.lean` proves (a), and `B2`/`LDes` plus `LinAlg/Net.lean` prove (c) by the same net.
Nothing changes under §9. Lean's B2 already states the Gram floor once (`gram_floor`) and the window once
(`window_arith`, `window_min_le`), so the paper duplicates above are paper-only.

### Item 3: Lemma B-aux-transfer (A0i 684–731)
- **Verdict: KEEP.** It is already at citation length. The two external facts are cited, not proved: Sauer, through BBL
  §3, and the Vapnik–Chervonenkis relative deviation in Anthony–Shawe-Taylor's form, through BBL Thm 5.1 (not verified
  against the source in this pass). What remains is ours:
  - the trace count (8 lines);
  - the rational-to-real extension (8 lines);
  - the layer-cake integration (3 lines).
- WRITING, about 4 lines: the trace count can be stated in 4 lines.
- **What the consumer needs.** Truncated Hellinger functionals, not plain second moments: $E_x\min\{1,\Delta(x)^2/4\}$
  with $\Delta(x)=a+u^\top x$ and $c=4$ (Lemma B-hell(a), A0c 213–224). The bound must hold for an **arbitrary** $P_x$
  (Prop B-contract is distribution-free), uniformly over $d_{\rm tr}$-sparse $u$, with failure probability $e^{-t}$ and
  $t$ up to $n^{1-\kappa_0}$ ($t\le\sqrt n$ in THM1 (I-4)).
- **Can one event serve both?**
  - Under A4, and on Theorem 1's path only, yes. At $t=M\log n/C_\star^2$,
    $d_1\le2s+\lceil32M/C_\star^2\rceil\le2s+32M+1\le C_qM\log n$ once $\log n\ge3$. That is automatic, since
    $n\ge n_M$ and $M\ge M_0\ge16$ force $n>10^4$. So $d_1\le q_n(M)$. On $\mathcal E_2(q_n(M))\subseteq\mathcal E^+$,
    writing $\Delta=a'+w^\top\zeta$:
    $$E_x\min\{1,\Delta^2/4\}\le\tfrac14E_x\Delta^2=\tfrac14\{a'^2+\operatorname{Var}(w^\top\zeta)\}\le\tfrac1{2n}\textstyle\sum_i\Delta(x_i)^2 .$$
    This is the bound of (I-4)(e) without the remainder $\eta_n^2$.
  - Signed precedent: COR2G §2.8 (lines 703–717) does exactly this ("This replaces Lemma T of [D12] D.1").
  - It changes the good event (it drops $\mathcal T_{1,t}$) and replaces a proof, so it is **OWNER OPTION O-1** (§6).
- Used by: Thm 1 only (A0i, A1). Lean `Dist/Transfer*` is imported only by `Dist/Dist1*`.

### Item 4: Lemma B-des (A0e 18–88)
- **Verdict: KEEP** as content (not a standard fact), with a large same-proof cut.
- **DUPLICATE, about 50 lines, ON-T1 / LATER:**
  - (P), (P$^+$) and (i)–(v) restate B-conc (a)–(g). Its 24-line proof is pointers ("(iii) Proposition B-conc(e)").
  - Merge the two: one proposition that defines the events, gives the two probability bounds, and lists the
    consequences on the event.
  - B-des's genuine additions fit in about 12 lines:
    - $\vartheta^*_j\ne0\iff\beta^*_j\ne0$;
    - the second inequality of (ii);
    - the unit-noise reading of (iv);
    - (W) = (g) + monotonicity;
    - $s_0\le q'$ under A2;
    - the summed probability $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5pe^{-c_2n/L^4}$.
  - Saving: statement 38 + proof 24 + remarks 8 − 12 added ≈ **50 lines**.
  - Labels: keep `lem:B-des` as an alias. References in A0f (7), A1 (5), A4 (3), A5 (4) and A0b (1) then still resolve.
  - Risk: low (relabelling). SHARED with LATER (Cor 2G, Cor 3), so the T1 lead must tell the manager.
- **TANGENT, 4 lines:** of the three remarks (A0e 82–88), the first repeats THM1 F.2 (clipping at $p$). The other two are
  used: conditioning, and "$M=1$ admissible" in B-floor Step 1.
- **Out of T1 scope, for T2's list:**
  - Remark B-csel "Values" and "When $p$ is a power of $n$" (about 28 lines): TANGENT for both theorems.
  - Remark B-floor-scope (7 lines): TANGENT.
  - Lemma B-unif (a 4-line wrapper): INLINE into A0g Step 3.

### Item 5: window and cutoff arithmetic (Prop B-cutoff; Lemma B-window; B-conc (d), (g))
- **Verdict: KEEP** (bespoke). No published result can be exact: the constants $C_q$, $m_n(t)$, $m^\sharp_n$ and $n_M$
  are ours. The steps are a geometric series and calculus.
- Prop B-cutoff is ON-T2 only, so it is OFF for T1's ledger.
- B-window (a), (b) are 4-line proofs, already short.
- Same-proof cut: the single window inequality of Item 2(g), about 12 lines, SHARED.
- Shortest rigorous form of (g): put $\mathsf N(t)$; it is monotone; then
  $m_n(M\log n)+s\le3s+1+(sA+s+2+3M)\log n/\log2$; and $(3s+1)\log2\le(sA+3s+3)\log n$ for $n\ge2$, $M\ge1$.
  About 8 lines.

## 4. Audit table

| ID | cat | location | what | action (kind) | saving (paper; Lean) | used elsewhere / SHARED | risk | conf |
|---|---|---|---|---|---|---|---|---|
| A1 | R4 | A0i 34–40 | proofs of subg (i), (ii) | cite BLM §2.3 + Thm 2.1 (EXACT-CITATION) | 3; 0 | SHARED | none | H |
| A2 | R1 | A2_thm2 210–294 | §A.3 re-proves subg, B-conc(a), (c) | point to §A.1 (DUPLICATE) | ~80 (T2's); Lean: check ThmS duplicates | SHARED (T2 owns) | none | H |
| A3 | R1 | A0e 18–80 | B-des restates B-conc | merge, alias label (DUPLICATE) | ~50; 0 | T1, Cor 2G, Cor 3 | low | H |
| A4 | R1 | A0i 219–221 vs 245–249 | upper tail written twice | state once (DUPLICATE) | 6; 0 | SHARED | none | H |
| A5 | R1 | A0i 257–264; A0e(iv); A1 Step 4 | coefficient/energy bound ×3 | keep one (DUPLICATE) | ~11; 0 | T1, Cor 2G | none | H |
| A6 | R1 | B-conc(e); B-floor Step 3; A2 (B.1) | Gram floor ×3 | one display (DUPLICATE) | ~8; 0 | SHARED | none | H |
| A7 | R1 | B-conc(g); B-floor Steps 3–4 | window arithmetic ×3 | one inequality (DUPLICATE + WRITING) | ~12; 0 | SHARED | low | M |
| A8 | R3 | A0i 284–296, Step 3 | singular-$\mathsf R_T$ generality | add A5-floor hypothesis (TANGENT) | ~12; Lean ~30 if mirrored | SHARED; check Cor 2G, Cor 3 | M (shared hypothesis) | M |
| A9 | R1 | B-des (P) 2nd sentence; proof | $n_B$ restated | delete (DUPLICATE) | 3; 0 | T1, T2 | none | H |
| A10 | R2 | A0i 684–731 | transfer trace count | tighter writing (WRITING) | ~4; 0 | T1 only | none | H |
| A11 | R3 | A0e 82–84 | remark repeating F.2 | cut (TANGENT) | 4; 0 | — | none | H |
| A12 | R2 | A0i 268–352 | general tightening of (c) | WRITING | ~5; 0 | SHARED | none | M |
| O-1 | R4 | A0i 684–731 + bookkeeping; A1 (I-4)(c), (e) | transfer replaced by $\mathcal E_2(q_n(M))$ | **OWNER OPTION** | ~70; **1,306** | T1 only (COR2G precedent) | changes event | H (math) |
| O-2 | R4 | A0i 268–352 | Oliveira Thm 3.1 in place of Steps 1–3 | **OWNER OPTION** | ~60 (+~66 in §A.3); 0 | SHARED | $c_2\to5\times10^{-6}$ | M |

Totals for T1's §A.1 under §9:
- **Exact citations:** about 3 lines.
- **Same-proof cuts:** about 115 lines, about 2.3 pp (A3–A12). Of these, 47 or more are SHARED and need the manager.
- **Theorem 2's file:** a further ~80 lines (A2).
- **Owner options:** ~130 paper lines and ~1,306 Lean lines more.

## 5. Top cuts (safe, in order)
1. **A2:** delete §A.3's re-proofs of subg, B-conc(a) and (c); point to §A.1. ~80 lines, T2's file, SHARED.
2. **A3:** merge Lemma B-des into Proposition B-conc. ~50 lines.
3. **A7 + A6:** one window inequality and one Gram-floor display. ~20 lines, SHARED.
4. **A5 + A4:** state the coefficient/energy bound and the one-direction upper tail once. ~17 lines.
5. **A8:** drop the singular-$\mathsf R_T$ generality in (c), after checking Cor 2G and Cor 3. ~12 lines.

## 6. Owner options (listed, not adopted)
- **O-1. Transfer → design event.**
  - Change: in Prop B-contract, replace the event $\mathcal E^{\rm tr}_t$ by the design condition $\mathcal E_2(d_{\rm tr})$.
    Then Thm 1 charges it to $\mathcal E^{+c}$, because $\mathcal E_2(q_n)\subseteq\mathcal E_2(d_{\rm tr})$ when
    $d_{\rm tr}\le q_n(M)$ (Item 3).
  - Prop B-contract then needs A4 on $d_{\rm tr}$-sparse sets, or the event, as a hypothesis. Its only consumer is
    Thm 1.
  - Effects:
    - It deletes Lemma B-aux-transfer, $\eta_n^2$, $C_T$, $\mathcal T_{1,t}$ and one $e^{-t}$ term.
    - $C_\star$ shrinks, which is allowed because $c_H$, $M_0$, $C_1$ are existential.
    - The frozen statement is unchanged.
  - Saving: ~70 paper lines (≈1.4 pp), 3 bibliography entries, **1,306 Lean lines** out of Thm 1's closure.
  - Precedent: COR2G §2.8.
- **O-2. Oliveira (2016) for $\mathcal E_2$.** Per $T$, apply Thm 3.1 to $A_i=\check\zeta_i\check\zeta_i^\top$ with
  $\Sigma=\mathsf R_T$ and $h=8\sqrt2L^2$. The value of $h$ comes from $E h_1^4\le128L^4$ in our Step 2. Then take a
  union bound over $T$ with $\delta=e^{-c_2n/L^4}/\binom p{q'}$.
  - Feasible only with $c_2\le5.4\times10^{-6}$, since $7.4c_2\le1/25088$ is needed. Not with $10^{-5}$.
  - Saving: about 60 lines in §A.1 and the same again in §A.3. Lean: none; the net route stays.
- **O-3 (not recommended).** Bernstein with absolute constants for (a) (Vershynin 2018, Cor. 2.8.3; not verified in
  this pass). It saves about 6 lines and makes $c_1$ implicit.

## 7. Open questions for the lead
1. Is O-1 worth taking to the owner now? It is the largest single Lean saving in this scope, and it reuses an event the
   proof already has. Cor 2G signed the same move.
2. A8 needs a check, owned by LATER, that Cor 2G and Cor 3 apply $\mathcal E_2$ only under A5 on the window.
3. A2 and A6 touch T2's §A.3. Route them to the manager as SHARED items.
