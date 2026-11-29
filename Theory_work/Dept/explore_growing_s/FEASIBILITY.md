# Growing sparsity: feasibility analysis (supporting file for ROUTE.md)

**Lead-G, Theory Dept, 2026-11-28. EXPLORATION ONLY.** No locked proof, lemma, LOCK file or paper file is changed.
Branch `dept/theory-explore-s`. Inputs:
- adviser notes `notes/ASTRA_D_SIZE.md` (Astra 6.2, Thm D, size, windows);
- `notes/FABLE_S_M1.md` (Fable 5.2, Thm S, Cor S1, Cor M1);
- `notes/LEADG_LITERATURE.md` (Lead-G, literature).

Cross-check record: `CROSSCHECK.md`. The proposed proof routes are in **`ROUTE.md`**.

Tags (kept from the notes): **C** = CHECKED (line read), **D** = DERIVED (computation shown in a note), **G** = GUESS.
Paths are relative to `Theory_work/`. [LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md` (LOCK v1.0.1).

**Question.** Can A2 ($s_0\le s$, $s$ fixed) be relaxed to $s_0=s_0(n)\to\infty$ with the method and prior exactly as
coded ($g=n$, BB(1,p), IG(0.01,0.01) on the response scale, MPM)? The target is $s_0\log p=o(n)$.

---

## 1. Answer per result

| result | verdict | best growth (with route) | rate | what it costs | confidence |
|---|---|---|---|---|---|
| **Thm D** | **PARTLY** (YES under a signal-energy condition; NO under A6 alone beyond $\sqrt n$) | $s_0\log(p\vee n)=o(n)$ if the population SNR $U=\operatorname{Var}(x^\top\beta^*)/\sigma_*^2=O(s_0\log n)$; $s_0=o(\sqrt n)$ under A6 alone | $\epsilon_n^2\asymp s_0\log n/n$ (energy condition); $[(1+s_0)\log n+s_0^2]/n$ (A6 alone) | energy condition; A4/A5 on windows of $O(s_0)$ predictors (not $c\log n$); one new lemma | 80% (route) / 95% (obstruction) |
| **Thm S(a)** (inclusion) | **PARTLY** (likely YES at the target) | **target $s_0\log p=o(n)$** via the D′ size lemma (window upgrade); fallback without that lemma $[s_0\log(p\sqrt n)+C_MU]\log(ep)\le c\,n/L^4$ (one log short) | $r_n$ kept | $C_\beta\asymp\sqrt{s_0}$ (score-level counterexample suggests it is needed, D 70%); energy $U=O(s_0\log n)$; A4′/A5′ on $O(s_0)$ windows (upgrade) or $c\,s_0\log n$ (fallback); floor on $(2A+3)s_0+2$ | 65–75% (upgrade) / 70% (fallback) |
| **Thm S(b)** (exact selection) | **PARTLY**; **NO** for the locked rate on classes with $s_0/\sqrt{\log n}\to\infty$ | $s_0=o(\sqrt{n/\log n})$ | $s_0r_n$ (sharp up to $\sqrt{\log n}$) | $C_\beta\asymp\sqrt{s_0}$ (route R-min; $C_{\rm sel}\approx8\sqrt{(6A^2+6A+5)s_0}$ at the enlarged strong window), or fixed $C_\beta$ for $s_0\le n^a$, $a<\tfrac12$ (new lemma, 65%) | 80–85% |
| **Cor S1** | **PARTLY** (as S(b)) | $s_0=o(\sqrt{n/\log n})$ | $s_0r_n$ | none beyond S′(b): the $\sqrt{s_0}$ growth of $C_\beta$ is absorbed by the fixed $\underline b$ | 80–85% |
| **Cor M1** (Thm M feeds nothing) | **PARTLY**: (i) as D′, (ii) as S′ at $s:=s_{\mathcal C}$, $p:=\lvert\mathcal C\rvert$ | as D′ / S′ | as D′ / S′ | none new; energy, windows and thresholds checked in candidate noise units ($U_{\mathcal C}=O((1+s_{\mathcal C})\log n)$ for the natural rate) | 80% |
| **Overall** | **PARTLY** | density up to the target (with energy); inclusion to the target if the D′ lemma holds, one log short otherwise; exact selection only to $\sqrt{n/\log n}$ | | | 80% |

*(Table revised after the adviser cross-check; `CROSSCHECK.md` lists each change.)*

**Two written obstructions** (they make "NO" a valid verdict for the parts they cover):
1. **Exact posterior-mass selection needs $s_0=o(\sqrt n)$** (Lead-G; verified by Fable). This is the Prop LB proof
   (`Wave3/W3-POST/lemmas/LB_rate_lower_bound.md` l.24–30) read for general $s_0$. It uses only
   $w(s_0+1)/w(s_0)=(s_0+1)/(2p-1-s_0)$, $D_S/D_{S_0}\le n+1$ and $Q_S\le Q_{S_0}$ for $S\supseteq S_0$. For **every design and
   every data set** with $1\le s_0<p$, $s_0+1\le K$:
   $$1-\Pi(S_0\mid D_n)\ \ge\ \frac x{1+x},\qquad x=\frac{(p-s_0)(s_0+1)}{(2p-1-s_0)\sqrt{n+1}}\ \ge\ \frac{s_0+1}{3\sqrt{n+1}}\quad(p\ge 2s_0-1).$$
   The bound needs a one-column extension to be admissible ($s_0<p$, $s_0+1\le K$). The displayed form uses $p\ge2s_0-1$.
   In general $x\asymp\min\{s_0,p-s_0\}/\sqrt n$, and for $p=s_0$ the sum is empty. Consequences:
   - a uniform $O_P(r_n)$ bound (the locked rate of Thm S(b)) is refuted on any class allowing $s_0/\sqrt{\log n}\to\infty$
     with $p\ge2s_0-1$. For slowly growing $s_0$, e.g. $\log\log n$, the bound is still below $r_n$ (Astra);
   - $\Pi(S_0\mid D_n)\to1$ forces $s_0=o(\sqrt n)$ on such designs;
   - for $s_0\gg\sqrt n$ the bound saturates: $\Pi(S_0\mid D_n)\le1/(1+x)\to0$.

   At $s_0=1$ this is the locked Prop LB. Simulation (Fable §1.5): the typical value is $(s_0+1)\sqrt{\log p/(\pi n)}$.
   **C+D, 97%**, re-derived by both advisers.
2. **Density consistency fails under A6 alone once $s_0\gtrsim\sqrt n$** (Astra). Take $p=s_0=\lfloor n^{0.6}\rfloor$
   (or $s_0\approx a\sqrt n$), i.i.d. Gaussian rows with correlation $(I+\mathbf 1\mathbf 1^\top)/2$, all $\beta_j=1$, $\sigma_*=1$.
   A1, A3–A6 hold (A4 and A5 even globally, eigenvalues $\ge\frac12$). The coded update is
   $v\mid S,y\sim\mathrm{IG}(a_0+n/2,\ b_0s_y^2+Q^c_S/2)$ (`Dept/wave1_plan/MASTER_PROOF_PLAN.md:50`, **C** by Lead-G).
   With $s_y^2\approx(s_0^2+s_0)/2\gg n$, the prior rate $b_0s_y^2$ pushes the posterior noise variance above the truth for
   every $S$, so $\Pi(d_H>\delta\mid D_n)\to1$. At $s_0\approx a\sqrt n$, $v\ge1+b_0a^2/2$ w.p.→1. **D, 95%** (a short
   formal write-up is in the D′ effort; Fable re-derived the posterior mean bound $E[v]\gtrsim1+2b_0s_y^2/n$). The obstacle is
   the **response-scale terms of the coded posterior combined with unbounded signal energy**, not the model prior. The IG
   rate $b_0s_y^2$ alone gives the counterexample, and the $g=n$ shrinkage residual adds a further $O(U/n)$ bias. Under
   A6 alone the signal energy can be of order $s_0^2$. At $U/n\to a^2/2>0$ the example still fails (Astra, D14).

**HPM/MPM obstruction** (Fable §2, **D**, 85%). On designs with i.i.d. Gaussian nulls independent of $(x_{S_0},\varepsilon)$,
$P(\text{some single null beats }S_0)\approx1-e^{-\rho'_n}$, $\rho'_n=(s_0+1)/(2\sqrt{\pi n\log(2p\sqrt n/(s_0+1))})$.
So $P(\mathrm{HPM}=S_0)\to0$ when $s_0/\sqrt{n\log p}\to\infty$. This was checked by simulation, e.g. $(10^4,10^5,400)$:
frequency 0.30 against a predicted 0.29. The window $\sqrt{n/\log n}\ll s_0\ll\sqrt{n\log p}$ for HPM/MPM is **open**.

---

## 2. Why the coded prior behaves this way (brief item 4, stated plainly)

- **The per-variable prior penalty shrinks with model size.** One fixed model of size $k+1$ against its size-$k$
  submodel costs $\log\frac{2p-1-k}{k+1}\approx\log(2p/(k+1))$, not $\log p$ ([LB] l.24; Fable §1.1, **C**). The size marginal is
  geometric with ratio $(p-k)/(2p-1-k)\le\frac12$. The coded Beta$(1,p)$ inclusion prior is the boundary case $u=1$ of
  CSvdV's Example 5, which needs $u>1$, so it **fails CSvdV (2.2)** for every $A_4>0$ (Lead-G literature L2, **C+D**).
- **The net per-variable penalty is the Occam factor alone.** $\binom pk$ competitors cancel the $\log p$ part, which
  leaves $\tfrac12\log(n+1)-\log\frac{k+1}{2}+O(1)$ against an $O(1)$-in-expectation gain per null. A single null therefore
  enters iff roughly $z_j^2>2\log(2p\sqrt{n+1}/(k+1))$ (Fable (1.2), **D**). The margin over the null maximum is positive only
  for $k\lesssim2\sqrt{n\log p}$, and **there is none near the cap** $K=\lfloor n/2\rfloor$.
- **So the coded prior IS the obstacle for exact selection** (obstruction 1, matching Rossell 2022 §5.2:
  spurious mass $\lesssim(p_t+1)/\sqrt n$ for Zellner $\tau=1$ with a Beta-Binomial prior). It is **not** the obstacle for
  density or inclusion. Supersets are harmless there, and posterior size control survives:
  - globally by the Markov bound T02(i♯), any $s_0\le K$, cutoff $m^\sharp\asymp s_0\log(p\sqrt n)/\log2$ ([T03R] l.49–99,
    `Wave3/W3-POST/lemmas/L1a_size_tail.md` l.58–59 "nothing requires $s_0$ fixed", **C**);
  - at $O(s_0+U/\log n)$ by Astra's new truncated-numerator lemma (ROUTE D′ step 4, **D**, pending line check).
- **What the literature does instead** (all **C**, `notes/LEADG_LITERATURE.md`):
  - CSvdV, YWJ and NH use a $p$-power per-variable penalty ((2.2) with $A_4>1$; $p^{-\kappa}$ with $g\asymp p^{2\alpha}$;
    $n\tau_1^2\sim p^{2+3\delta}$);
  - SL uses a hard size cap $\bar r_n$.

  Only CSvdV and YWJ allow growing $s_0$ ($s_0\log p\lesssim n$), and only with that penalty. SL and NH assume a bounded
  true size (SL (4), NH Cond. 4.3).

---

## 3. Exactly which steps break (integrated break-point table)

"Survives" means: for $s_0\to\infty$, with the text as written. Sources and line numbers are those cited in the two adviser
notes (Astra = A#, Fable = F#), spot-checked by Lead-G where marked ✓.

### 3.1 Shared (assumptions, constants, quantifiers)

| # | step | file:line | quantity | dependence on $s_0$ | survives? | replacement + cost |
|---|---|---|---|---|---|---|
| 1 | A2 and "constants are maxima over this range" | [LS] l.56–59 ✓ | finite max over $s_0\le s$ | every constant | **no** | A2′: $s_0\le\bar s_n$ deterministic, inequalities checked row-wise at $\bar s_n$ |
| 2 | A4–A5 quantifier "for every fixed $c$, sets of $\le c\log n$" | [LS] l.31–36, 66–80 ✓ | window size | windows needed are $\propto s_0$ (D′) or $s_0\log n$ (S′) | **no** (no fixed $c$ covers them) | A4′/A5′ at an explicit row window $q_n$ with the same $L,c_\psi$ (no diagonal rate otherwise; Astra) |
| 3 | $C_q=2(s(A+2)+4)/\log2$, $q_n(M)=\lceil C_qM\log n\rceil$ | D:165–181 ✓; [LS] l.194–197 | window | linear in $s$, times $M\log n$ | no (as a fixed window) | D′: $q=\min\{p,s_0+\lceil32t/\log n\rceil\}=O(s_0+U/\log n)$, i.e. $O(s_0)$ iff $U=O(s_0\log n)$; S′ Markov route: $s_0+m^\sharp_n(\omega_n)$, $m^\sharp-s_0\asymp[s_0\log(p\sqrt n)+C_MU]/\log2$; S′ with the upgrade: as D′. Use the actual clipped sizes (a fixed $c\log n$ may suffice for slow or clipped sequences) |
| 4 | Signal energy $M_E=2s^2\bar b^2$, $M_C=2s\bar b^2$ | D §3.3 ✓; [FL] l.96–99; B1:15–21 | energy budget | $s_0^2$ (triangle inequality from A6) | yes-with-rate-loss below $\sqrt n$; **no** above (obstruction 2) | energy condition A6″: $U\le\bar\Lambda s_0\bar b^2$ (e.g. $\lambda_{\max}\operatorname{Corr}(x_{S_0})\le\bar\Lambda$) or $U=O(s_0\log n)$ |
| 5 | $n_B$: $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ | D:165; [B2] l.32–34; [DES] l.63–65 | design-event onset | $C_q\propto s$ | only $s_0=O(\sqrt n/\log n)$ | use B2core's per-row hypothesis $q\log(ep/q)\le c_2n/L^4$ at the actual $q$ |
| 6 | L-RAND(U): $K^\circ_\eta=\max_{s_0'\le s}K_\eta(s_0')$ obtained by contradiction | [S] l.127–131, 197–198; [RD] l.66–77 | uniform $O_P$ constants | supremum over unboundedly many classes with no formula | **no** (fails outright) | explicit per-$n$ expectation bound built on [ER] (W3-POST2 Prop ER), with tracked constants (F-R7) |
| 7 | Threshold convention / $n_c$ at one fixed window $c$ | [LS] l.40–43 | onset | moving window | no | row-wise inequalities; the onset becomes a hypothesis at $q_n$ |

### 3.2 Thm D (Astra)

| # | step | file:line | quantity | dependence | survives? | replacement + cost |
|---|---|---|---|---|---|---|
| D1 | Raw-sparsity max (R-b) | D:72–77 | worst constant over $s_0^r\le s$ | finite max | no | row-wise at $s_0$ |
| D2 | Evidence bracket $\kappa^2$, $c_{\rm IG}$, $c^\sharp=\kappa^2/c_{\rm IG}$ | [P1]:58, 214–221, 317–353; X:141–147 | log-cost | $O(1+M_E+B)$ | yes-with-rate-loss | keep the additive log-costs in $t$; or impose the energy condition |
| D3 | Threshold $M_X=\max(16,(A+1)s,\log C_5)$, $\log C_5=\log2+(s+1)\log4+3B/2+\frac s2\log(8A+4)$ | X:33–42 | min level | $\Theta_A(1+s+B)$ | yes-with-rate-loss | $t\ge D[(1+s_0)\log n+B]$ |
| D4 | In-sample constants $\Lambda,C_Q,C_v,C_X$ | X:33–36, 149–171 | radius constant | $\Theta_A(1+B)$ | yes-with-rate-loss | keep $B/t$ and $2b/n$ additive |
| D5 | Hellinger constant $C^2=C_X^2+C_X/2+1+C_T$; $c_H=1/(4C^2)$, $M_0=C^2M_X$ | DX:56–72; D:148–171 | Thm D constants | $C^2=\Theta((1+B)^2)$ ⇒ $c_H=\Theta(s^{-4})$, $M_0=\Theta(s^6)$ under A6 | no fixed pair | state the bound with $e^{-ct}$ at $t_n$. The literal DIST-1 radius is $\Theta_A(s_0^3\sqrt{\log n/n})$ under A6 envelopes (a sufficient radius, not a lower bound) |
| D6 | X onset (d): $n^{1/8}\ge e^{s}\sqrt{(8A+4)/c_D}$ | X:56, 113–121 | onset | $e^{s}$ | **no** at polynomial $s_0$ ($s_0\le\frac18\log n$) | exact extension-count identity $H_j=\binom{s+j}j\prod_{i<j}\frac{p-s-i}{2p-1-s-i}\le2^s$ for $j\ge s$, removing $(j+1)^s\le e^{sj}$ |
| D7 | X onset (g): $\sqrt n\ge2c^\sharp e^{1+B/2}$ | X:59, 144–147 | onset | $e^{B/2}$, $B=\Theta(s^2)$ | no if $s_0^2\gg\log n$ | absorb into $t$ on the log scale |
| D8 | X onsets (a–c, e, f) | X:44–58 | onsets | $C_m=O_A(1+s)$; $(B+\bar b)\lesssim n$ | yes-with-rate-loss | evaluate at the actual $t$; in the final D′ route only $m=O(t)=o(n)$ is needed (so $\log(1/r)=o(\log n)$); the earlier $(m+s)\log n\ll n$ restriction is obsolete |
| D9 | Intermediate-size tail X4(b,c) | X:103–136 | union cost $\exp(O(s\log n))$, $j_1=\lceil32t/\log n\rceil$ | $s$ | yes-with-rate-loss | **new truncated-numerator lemma** (ROUTE D′ step 4): Occam gain on $d$ columns, weak floor (unanchored) only on $d$-sets, $d=O(s_0+U/\log n)$ |
| D10 | Coarse BB tail X4(a) | X:138–147; [SZ] l.37–76 | cutoff $m=\min\{K,\lceil8t/\log2\rceil\}$ | $O(s_0\log n)$ | yes | geometric-tail argument reused with the new cutoff (not the literal X cutoff); no design floor through $m$ |
| D11 | Transfer (H, T; $d_1=\min(p,2s+\lceil32t/\log n\rceil)$, $C_T=4[34(A+7)+8]$, $c=\frac12$, $C'=33$) | DX:23–63; H.md:33–42; T.md:22–34 | transfer | $d_1\log n=O(t)$ | yes | reused; the new comparison uses $\min(p,s_0+d)$ rather than $2s+d$ |
| D12 | Bridge entropy B2core | B2core:9–19, 15 | $q\log(ep/q)\le c_2n/L^4$, $c_2=10^{-5}$ | $q$ | yes-with-condition | at $q=O(s_0)$: $s_0\log(ep)=o(n)$ |
| D13 | Assembly onsets $n_M,n_R,6^{1/c_H}$ | D:141–145, 165–171 | onsets | $6^{1/c_H}$ binds when $C^2=\Theta(s^4)$ | yes-with-rate-loss | explicit inequalities at $t_n$ |
| D14 | Response-scaled IG rate $b_0s_y^2$ | MASTER_PROOF_PLAN.md:50 ✓; X:164–167 | posterior $v$ | $s_y^2\asymp1+U$ | **no** when $U\gg n$, and also at $U/n\to a^2/2>0$ (obstruction 2) | assume $U=o(n)$ (consistency) or $U=O(s_0\log n)$ (natural rate) |

### 3.3 Thm S, Cor S1 (Fable)

| # | step | file:line | quantity | dependence | survives? | replacement + cost |
|---|---|---|---|---|---|---|
| S1 | Rate of S(b) | [LS] l.209–211; [LB] l.24–30 ✓ | $\delta_n=O_P(r_n)$ | $\delta_n\ge x/(1+x)$, $x\gtrsim s_0/\sqrt n$ | **no** (obstruction 1) | rate $s_0r_n$; $s_0=o(\sqrt{n/\log n})$ |
| S2 | Superset sum $K_{s_0,j_1}=\sum_i(j_1+2+i)^{s_0}2^{-i}$ | [P3] l.271–275; [T03R] l.183–185 | constant | $\approx e^{s_0\log s_0}$ | no | negative-binomial series $E\Upsilon_n\le2[(1-q_n)^{-(s_0+1)}-1]$, which is $\le4(s_0+1)q_n$ when $(s_0+1)q_n\le\frac12$ (regime (E)); keep the full expression outside (E) (F-R1) |
| S3 | Tail beyond $j_0$ | [T03R] l.194–197 | $(\log n)^{(j_0+1)/2}/n$ after prefactor $(2p)^{s_0}(n+1)^{s_0/2}$ | $\exp\{(A+\frac12)s_0\log\log n\}/n$ | **no beyond $s_0\approx\log n/\log\log n$** (where the verbatim proof stops) | $j_0'=\lceil(2A+2)s_0\rceil+1$ (F-R3); floor window $(2A+3)s_0+2$ |
| S4 | Deleted-set count $2^{s_0}$ | [T03R] l.194–197; [P3] l.342–350 | $2^{s_0}\kappa_n$, $\kappa_n\approx n^{-2}$ | $2^{s_0}$ | no beyond $s_0\approx2\log_2n$ | $\sum_{|I|=k}w(m-k)/w(m)\le(2p)^k/k!$ (F-R2) |
| S5 | Noise union (G4): $C_*=C_{\rm fd}(s_0,A)$ | [P3] l.194; [F2] l.9–15 ✓ | $C_{\rm fd}=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$ | $\approx(6A^2+3A+5)s_0$ at $j_0$; **recomputed at the enlarged $j_0'$: $(6A^2+6A+5)s_0$, i.e. $41s_0$ at $A=2$** (Astra) | yes-with-loss | keep; $C_\beta\asymp\sqrt{s_0}$ |
| S6 | $c_0(s,A)=\max\{4C_{\rm fd},32[s(A+1)+2]\}$, $C_{\rm sel}=4\sqrt{c_0}$ | [F2] l.9–15 ✓; [LS] l.202–203 ✓ | beta-min constant | $c_0$ **linear**; $C_{\rm sel}\approx8\sqrt{(6A^2+3A+5)s_0}\approx47.3\sqrt{s_0}$ at $j_0$, $\approx8\sqrt{(6A^2+6A+5)s_0}\approx51.2\sqrt{s_0}$ at $j_0'$ ($A=2$) | yes-with-loss | (a): needed on the score-level counterexample (§3.4, D 70%); (b): removable for $s_0\le n^a$ (Lemma S-strat). Use $C_{\rm sel}(\bar s_n,A)$ throughout (uniform over the class) |
| S7 | (C10) $n\ge c/(c-c_0)$ | [T03R] l.201; [T♯] l.37–38 | onset | $c_0$ grows | no for fixed $C_\beta$ | $C_{\beta,n}\ge(1+\varepsilon)C_{\rm sel}(s_0,A)$; then $n\ge1+1/\varepsilon$ |
| S8 | Signal vs prefactor | [P3] l.303–312, 342–350 | $\min(L\log n/32,n/5)$ vs $e^{s_0(A+1)\log n}$ | needs $n/5\ge(s_0(A+1)+2)\log n$ | yes | none |
| S9 | Underfit term (iv), factor $(1+e^{\rho_n}\Upsilon_n)$ | [P3] l.366–378 | $\kappa_ne^{s_0q_n}$ | $e^{s_0q_n}$ | yes for $s_0\lesssim\sqrt{n\log n}$ | self-normalised bound over supersets (F-R8) |
| S10 | Size cutoff $m^\sharp$ | [T03R] l.49–61 | $C_m=(s_0(1+A)+(s_0+2)/2)/\log2+1$ | $m^\sharp\asymp[s_0\log(p\sqrt n)+C_MU]/\log2$ at $\omega_n$ | yes | reuse (Markov route; [T03R] E3 says Markov cannot do better); or replace by the D′ size bound at cutoff $d-1$ (upgrade) |
| S11 | Size tail $\Theta^\sharp$; $C_\Lambda,c^\sharp,c_{\rm den}$ | [T03R] l.74–99; [P1] l.324–360; [ER] l.17–29 | tail constant | $e^{C_MM}$ | yes | $\omega_n=\frac12\log n+C_MM_n$ (F-R5) |
| S12 | Weak window (F$_w$) on $S_0\cup J$, $|J|\le m^\sharp$ | [FL] l.26–33, 119–129 | window | $\asymp s_0\log(p\sqrt n)$ | no (A4–A5 are only on $c\log n$ sets) | A4′, A5′ at $c\,\bar s_n\log n$ (+$\bar s_n^2$ without A6″) |
| S13 | Strong window A7′(a), $|J|\le j_0$ | [LS] l.87–121 ✓; [FL] l.104–117 | floor window | $(2A+2)s_0+2$ | as a hypothesis yes; as $\le c\log n$ no | A7″(a) on $(2A+3)s_0+2$; sample transfer needs $s_0\log p\le cn$ |
| S14 | Design event B2core at $q'=s_0+m^\sharp$ | [B2c] l.15, 79–86 | $q'\log(ep/q')\le c_2n/L^4$ | $q'\asymp s_0\log n$ | yes-with-condition | $s_0\log(p\sqrt n)\log(ep)\le cn/L^4$: **the binding constraint of S′(a)** |
| S15 | $\delta_n,\varepsilon_n$ of [P3] | [P3] l.197–203, 232–254 | $C_A(m_n+s_0)\log n/N$ | $s_0(\log n)^2/n$, $s_0(\log n)^3/n$; plus $O(M\log^2n/n)$ at the shifted window | yes in regime (E) with A6″; under A6 alone the $M\asymp s_0^2$ term can diverge (e.g. $s_0\asymp\sqrt n/(\log n)^{3/4}$) | the D′ size bound (upgrade) removes it ($\delta_n=O(s_0\log n/N)$); relax $e^{2\epsilon_n}\le4$ to $\epsilon_n\le c\log n$ ($q_n=n^{-1/2+o(1)}$ suffices for the far tail) |
| S16 | HPM = MPM = $S_0$ via $\delta_n<\frac12$ | [T♯] l.31–33 | | needs $s_0q_n\to0$ | yes in regime (E) | wider window: new max-type argument (open) |
| S17 | Cor S1 index $n^*$: $C_\beta^2(A+\frac12)\log n/n\le\varphi^2\underline b^2$ | [LS] l.247–251 ✓ | onset | $C_\beta=C_{\rm sel}+1\asymp\sqrt{s_0}$ | yes | needs $s_0\log n\le c(A)\varphi^2\underline b^2n$; automatic in regime (E) |
| S18 | Expectation form (note 7) via [ER] "Fix $s_0\ge1$" | [ER] l.8–15, 44–55 | $E T_{\rm sup}\le e^{\rho_n}2K_{s_0,0}q_n$ | via S2, S4, S5, $c_{\rm den}$ | no as stated | same proof with R1–R5: it becomes the base of the new uniformity (row 6) |
| S19 | $P(\mathcal B_n^c)\le(8+24M/\sigma_*^2)/(n-1)$ | [P1] l.237 | bracket failure | via $M$ | yes if $M=o(n)$ | for an expectation-form rate control it at the claimed rate (e.g. X:E2), not only by Chebyshev |
| S20 | $\rho_n=8(M+\sigma_*^2)/(N\varphi_0^2\sigma_*^2)$ | [P3] l.201 | superset factor | via $M$ | yes if $M=O(n)$ | none |
| S21 | $\delta''_n=3\sqrt{\log n/N}+(12b_0+8)(M+\sigma_*^2)/(N\sigma_*^2)$, used as $\delta''_n\le1$ in `lem:SvsSp` | [P3] l.200, 287–300 | signal-gain denominator $E_n\le N\sigma_*^2(1+\delta''_n)$ | via $M$ | yes if $M\le N\sigma_*^2/8.2$; for larger $M=O(n)$, $C_{\rm sel}$ is multiplied by $\sqrt{(1+\delta''_n)/2}$ | this is the rider of §3.4: the $8$ is the $g$-prior shrinkage, the $12b_0=0.12$ the IG rate |

### 3.4 Interaction found in integration (Lead-G rider, corrected by both advisers)

**Original rider (Lead-G).** The response-scaled IG rate also enters the model score
$\pi(S\mid y)\propto\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$, so large signal energy damps the log-likelihood gains. The draft
concluded that S′(a) beyond $\sqrt n$ needs $U=o(n)$.

**As corrected (Fable, Astra; adopted):**
1. **The effect is real and already in the locked proof** (Fable, C). [P3] `lem:ongood`(c) bounds every underfit
   denominator by $E_n=2b+\|e\|^2+\frac2{n+1}\|y_c\|^2\le N\sigma_*^2(1+\delta''_n)$. `lem:SvsSp` then uses $\delta''_n\le1$ (new
   row S21). So it is a constant to track, not a new mechanism.
2. **The IG part is tiny; the $g$-prior shrinkage part dominates.**
   - Astra: the ridge residual floor $Q_S\ge N/(n+1)$ ([P3] smoother (b)) caps the IG-only attenuation at about 2%.
   - Fable: in $\delta''_n$ the shrinkage contributes $8$ against $12b_0=0.12$ for the IG rate, so the true damping is
     about $[1+1.02(1+U)/N]^{-1}$.

   Both are of order $U/n$. The damping is one-sided: `lem:onesup` drops $2b$, so the superset bounds do not change.
3. **The damping alone needs only $U=O(n)$.** With $M\le N\sigma_*^2/8.2$ the locked constants hold. For larger $M=O(n)$,
   $C_{\rm sel}$ is multiplied by $\sqrt{(1+\delta''_n)/2}$. Neither adviser finds a necessity.
4. **What actually binds S′(a) (Markov route) is the cutoff shift** (Fable C+D; Astra concurs). The evidence of $S_0$ loses
   $e^{-\Theta(U)}$ through $C_\Lambda$ ([P1] l.332) and $c_{\rm den}$ ([ER] l.19–20), so $m^\sharp$ moves by $C_MU/\log2$, and the
   design-event condition becomes $[s_0\log(p\sqrt n)+C_MU]\log(ep)\le cn/L^4$. **Hypothesis adopted:** $U=O(s_0\log n)$
   (A6″), or the general display. With the window upgrade (ROUTE §4) the window is $O(s_0+U/\log n)$, so the requirement is
   $(s_0+U/\log n)\log p=o(n)$.
5. Regime (E) under A6 alone is unaffected ($U\lesssim s_0^2=o(n/\log n)$).

**Worst-case weak-effect counterexample for S(a)** (Fable §3, **D**, 70%). Take $m$ weak true predictors, mutually
uncorrelated, with $\theta_w=-t$, and one strong $j$ with $\operatorname{Corr}(x_j,x_w)=1/\sqrt{2m}$, so the floor $\varphi^2=1-1/\sqrt2$ is
fixed. Set $\theta_j=t\sqrt{m/2}$. Then $j$ is invisible once $W$ is dropped. So inclusion of $j$ needs
$\varphi b_j\gtrsim0.76\sqrt m\sqrt{\log(p\sqrt n)/n}$. **At score level (noise ignored), $C_\beta\asymp\sqrt{1+s_w}$ is
needed for S(a) on this route's assumptions** (D, 70%). Both advisers ask that it not be called "necessary" until a
noise-level proof that the posterior excludes $j$ is written (open item 5). It matches the generic $\sqrt{s_0\log p/n}$ beta-min of CSvdV Thm 5 and YWJ Thm 1 with $L\asymp s_0$ (literature L2, L4).

---

## 4. What replaces each broken step (summary; details in ROUTE.md)

| broken step | replacement | cost |
|---|---|---|
| A2, finite maxima, L-RAND(U) (rows 1, 6, 7, D1) | row-wise statements with constants as explicit functions of $s_0$; per-$n$ expectation bound from [ER] | none in rate; new uniformity lemma |
| A4–A5 windows (rows 2, 3, S12) | A4′/A5′ on explicit row windows: $O(s_0)$ for D′, $c\,s_0\log n$ for S′ | sparse sub-Gaussian + weak floor on $O(s_0)$ or $O(s_0\log n)$ sets; random designs need $q\log p=o(n)$ |
| Energy $M_E=2s^2\bar b^2$ (row 4, D14) | A6″: $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2\le\bar\Lambda s_0\bar b^2$ (bounded upper sparse eigenvalue on $S_0$), or $U=O(s_0\log n)$ | new assumption; under A6 alone, D′ is limited to $s_0=o(\sqrt n)$ with rate $[(1+s_0)\log n+s_0^2]/n$ |
| X onsets with $e^{s}$, $e^{B/2}$ (D6, D7) | exact extension count $H_j\le2^s$; log-scale absorption into $t$ | none |
| Intermediate-size union (D9) | truncated-numerator lemma (Gaussian small-ball on $d=O(s_0)$ columns + residual-rank test) | new lemma, 2 adviser-days + check |
| Superset sum, $2^{s_0}$, tail beyond $j_0$ (S2–S4) | negative-binomial series; $(2p)^k/k!$; $j_0'=\lceil(2A+2)s_0\rceil+1$ | rate $s_0r_n$; floor window $+s_0$ |
| $c_0$, $C_{\rm sel}$, (C10) (S5–S7) | $C_{\beta,n}\ge(1+\varepsilon)C_{\rm sel}(s_0,A)\asymp\sqrt{s_0}$; or Lemma S-strat (fixed $C_\beta$, $s_0\le n^a$, $a<\frac12$, only for (b)) | beta-min $\sqrt{s_0\log(p\sqrt n)/n}$ (R-min) |
| Underfit factor $e^{s_0q_n}$ (S9) | self-normalised bound over supersets | none; keeps rate $r_n$ for S(a) |
| Locked S(b) rate (S1) | rate $s_0r_n$ | sharp up to $\sqrt{\log n}$ (obstruction 1) |

---

## 5. Literature (summary; full record with line numbers in `notes/LEADG_LITERATURE.md`, all CHECKED)

| paper | prior | true-size condition | growth allowed | beta-min | key result |
|---|---|---|---|---|---|
| Song & Liang 2015, JRSSB 77:947 | indep. $\lambda_n=r_n/P_n$ + **hard cap** $\bar r_n$; Gaussian slab; IG | (4) strictly sparse = **bounded** for Thms 2, 3, S; (3) bounded $\ell_1$ for Thm 1 | none for selection | via identifiability Cond. 3 | Thm 1–2 (density), Thm 3 (screening), SLs Thm S / Cor S1 (MAP) |
| CSvdV 2015, AoS 43:1986 | dimension prior (2.2), exp. decreasing ($A_4>1$ for selection); Laplace slab; known $\sigma$ | any $s_0$ (Thms 1–3); $s_n\le p^a$, $a<A_4-1$, $s_n\lambda\sqrt{\log p}/\|X\|\to0$ (Thm 4, Cor 1) | rates $s_0\log p/n$; selection to $s_0=o(\sqrt{n/\log p})$ at $\lambda\asymp1$ | $\sqrt{s_0\log p}/\|X\|$ ($\sqrt{\log p}/\|X\|$ only under mutual coherence) | Thm 1 (dimension), Thm 2 (recovery), Thm 4 (no supersets), Thm 5 + Cor 1 (selection) |
| Narisetty & He 2014, AoS 42:789 | $q_n\sim p^{-1}$, $n\tau_1^2\sim n\vee p^{2+3\delta}$ | Cond. 4.3: **$|t|$ fixed** | none | Cond. 4.4 $\asymp|t|\log(\sqrt n\vee p)$ | Thm 4.1, 4.2, Cor 4.1 |
| YWJ 2016, AoS 44:2497 | $g\asymp p^{2\alpha}$, $\pi(\gamma)\propto p^{-\kappa|\gamma|}$ | Assumption D($s^*$): $s^*\lesssim n/\log p$ | **$s_0\log p\lesssim n$** | $C_1(L+\tilde L+\alpha+\kappa)\log p/n$, $L=O(s_0)$ worst case | Thm 1 ($\pi(\gamma^*\mid Y)\ge1-c_1p^{-1}$) |
| Rossell 2022, BA 17:565 (added) | **Zellner $\tau$, $g=\tau n$; Beta-Binomial; IG** | B2 $p_t\ll\min\{\bar p,n\}$ | spurious mass $\lesssim(p_t+1)/\sqrt{\tau n}$ (§5.2, Lemma S16) | Prop 9: $\propto p_t\log p/n$ | the closest analogue: at $\tau=1$ it matches obstruction 1 |

**Fixed-$g$ prior without a size penalty.** Of these, only Rossell treats $g=n$ ($\tau=1$) with a Beta-Binomial prior. Its
spurious-model rate $(p_t+1)/\sqrt n$ is the upper-bound counterpart of obstruction 1. The two together say the coded prior
controls supersets in posterior mass exactly up to $s_0\ll\sqrt n$. YWJ (Assumption C discussion) recommend $g=n$ only
for low dimension and take $g\asymp p^{2\alpha}$ for high dimension. NH show inconsistency under fixed prior parameters
(their §3 example). **UNVERIFIED:** Yang & Pati 2017 and Martin et al. 2017 (seen only through Rossell's summary), and
Rossell's supplement S3/S11.

---

## 6. Open items (from the notes)

1. HPM = S0 and MPM = S0 in the window $\sqrt{n/\log n}\ll s_0\ll\sqrt{n\log p}$ (heuristic yes; route 40%).
2. **Answered in the cross-check: yes, conditional on D′ step 4.** Every use of (F$_w$) in [T03R] is indexed by the cutoff,
   and the only essential use is the Occam determinant ratio (Fable). Set the cutoff at $d-1$ and charge $|S|\ge d$ to the
   D′ bound. The weak window becomes $O(s_0+U/\log n)$ and S′(a) reaches $s_0\log p=o(n)$ (Fable 65% joint; Astra 85%
   conditional on D′, 75% for her stronger-floor variant). **The open item is now the line check of D′ step 4**, on
   which D′ and this upgrade both rest.
3. The sharp density rate under A6 alone between $s_0\log n$ and the $\sqrt n$ frontier.
4. Lemma S-strat with the ridge corrections; the best $\tau(A,a)$.
5. A full noise-level proof of the S(a) weak-effect counterexample.
6. $\log p$ vs $\log n$ in the sufficient condition for $\Pi(S_0)\to1$ (truth $s_0\sqrt{\log p/n}\to0$; proof $s_0\sqrt{\log n/n}\to0$).
