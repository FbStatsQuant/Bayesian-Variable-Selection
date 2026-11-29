# Cross-check by Fable: FEASIBILITY.md and ROUTE.md (growing s0), 2026-11-28

Reviewed at commit 593944ab: `FEASIBILITY.md`, `ROUTE.md`, `notes/FABLE_S_M1.md`, `notes/ASTRA_D_SIZE.md`,
`notes/LEADG_LITERATURE.md`. I did not read `notes/XCHECK_ASTRA.md` (kept independent).
Sources re-read for this check (paths relative to `Theory_work/`): [T03R] `Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md`
l.40–215; [P3] `.../P3/PROOF_v2.tex` l.36–62, 160–380; [P1] `.../P1/PROOF_v3.tex` l.232–376 (grep);
[ER] `Wave3/W3-POST2/lemmas/C_expectation.md`; [LS] l.28–60; [B2] l.28–34; [B2c] l.9–19; [FL] l.24–34, 94–130.
Tags: **C** = line read, **D** = my computation, **G** = guess. Nothing was changed except this file.

| item | verdict |
|---|---|
| 1. Verdict table | AGREE-WITH-CHANGES |
| 2. Break-point table | AGREE-WITH-CHANGES |
| 3. Integration rider (§3.4) | AGREE-WITH-CHANGES |
| 4. Window upgrade (ROUTE §4) | AGREE that it works, conditional on D′ step 4; raise from 50% (G) to 65% (D) |
| 5. A2′+ layer and S′ routes | AGREE-WITH-CHANGES |

## 1. Verdict table (FEASIBILITY §1, ROUTE §0): AGREE-WITH-CHANGES

- **D, S(b), S1, M1: AGREE** with verdict, growth, rate and confidence. I re-derived obstruction 2: the posterior mean
  of $v$ is at least $2b_0s_y^2/n\approx b_0a^2$ at $s_0\approx a\sqrt n$ (**D**), and obstruction 1 including the constant
  $\frac13$ at $p=2s_0-1$ (**D**).
- **S(a): change the growth entry.** By item 4 the target $s_0\log p=o(n)$ is reachable for inclusion, conditional on
  the D′ step-4 lemma (65%). Keep "$s_0\log(p\sqrt n)\log(ep)\le cn$" as the fallback that does not need that lemma (70%).
- **S(a): change the energy cost** as in item 3: not "$U=o(n)$" but "$U=O(s_0\log n)$" for the Markov-window route.
- **S(a): tag the word "necessary".** The $\sqrt{1+s_w}$ counterexample is score-level only (noise ignored), **D, 70%**
  (my note §3 and §8.5). The table and ROUTE §4 print it as a fact.
- **Overall row:** "inclusion one log short" becomes "inclusion to the target if the D′ lemma holds; one log short otherwise".
- **(O1) in ROUTE §0:** add the qualifier $p\ge2s_0-1$; in general the barrier is on $\min\{s_0,p-s_0\}$ (ROUTE §5 already says this).

## 2. Break-point table (FEASIBILITY §3.1–3.3): AGREE-WITH-CHANGES

My rows are transcribed correctly, formulas included (S1–S18 against my rows 3–27; $C_{\rm fd}$, $C_m$, $47.3\sqrt{s_0}$,
$j_0'$ all match, and match [P3] l.47, l.194 and [T03R] l.164, l.194–197, **C**). Shared rows 1, 2, 6, 7 match
[LS] l.31–43, 56–59 (**C**). Requested changes:

1. **Missing rows (the energy channel).** My rows 15–16 were dropped: $P(\mathcal B_n^c)\le(8+24M/\sigma_*^2)/(n-1)$
   ([P1] l.237) needs $M=o(n)$; $\rho_n=8(M+\sigma_*^2)/(N\varphi_0^2\sigma_*^2)$ ([P3] l.201) needs $M=O(n)$. Add them.
2. **A row neither of us had.** $\delta''_n=3\sqrt{\log n/N}+(12b_0+8)(M+\sigma_*^2)/(N\sigma_*^2)$ ([P3] l.200), used as
   "$\delta''_n\le1$" in `lem:SvsSp` (l.300). This is the damping of item 3. It needs $M\le cN\sigma_*^2$, $c\approx1/8.2$.
   This omission is mine (my note, rows 14–16).
3. **Row 3 and S12:** the S′ window is $s_0+m^\sharp_n(\omega_n)$ with $\omega_n=\frac12\log n+C_MM_n$, so
   $m^\sharp-s_0\asymp[s_0\log(p\sqrt n)+C_MU]/\log2$. Row 3 prints the $U$-free form. Also D′'s $q$ is $O(s_0+U/\log n)$,
   which is $O(s_0)$ only when $U=O(s_0\log n)$.
4. **S2:** $E\Upsilon_n\le4(s_0+1)q_n$ holds only when $(s_0+1)q_n\le\frac12$ (regime (E)); add the condition.
5. **Step number:** FEASIBILITY §2 (l.70), row D9 and §4 call the truncated-numerator lemma "ROUTE D′ step 3". In
   ROUTE §2 it is step 4 (step 3 is the outer cutoff).
6. **Row 5 (cosmetic):** [B2] l.34 has $(C_q\sqrt n+1)(1+A\log n)\le c_2n/K^4$, in $n$, not $N$.

## 3. Integration rider (FEASIBILITY §3.4): AGREE-WITH-CHANGES

The effect is real, but the formula, its size and the threshold all need correcting.

1. **It is already in the locked proof (C).** [P3] `lem:ongood`(c) (l.210, 220) bounds every underfit denominator by
   $2b+Q^c_S\le E_n+V_S$, $E_n=2b+\|e\|^2+\frac2{n+1}\|y_c\|^2\le N\sigma_*^2(1+\delta''_n)$. `lem:SvsSp` (l.287–300) then uses
   $\nu\frac n{n+1}\frac{V_S}{2E_n}\ge V_S/(8\sigma_*^2)$ "once $\delta''_n\le1$". So the rider is a constant to track (R5), not a new mechanism.
2. **The damping formula misses the larger term (C+D).** The exact gain is $\nu\log(1+\Delta/(2b+Q^c_S))$, so "damped by
   the denominator" is right. But $Q^c_S$ also carries the g-prior shrinkage $\|P_Sy_c\|^2/(n+1)\approx U\sigma_*^2$. In
   $\delta''_n$ the IG rate contributes $12b_0=0.12$ and the shrinkage contributes $8$. The damping is therefore about
   $[1+1.02(1+U)/N]^{-1}$ (true size), not $Q_S/(2b_0+Q_S)\approx[1+0.02(1+U)/N]^{-1}$. Same order in $U/n$, about 50 times larger.
3. **It is one-sided in the proof (C).** `lem:onesup` (l.248) drops $2b$ ($2b+Q^c_S\ge Q^c_S$), so the superset bounds do
   not change. Only the signal side pays.
4. **$U=o(n)$ is sufficient for the damping but not the right threshold (D).** With $M\le cN\sigma_*^2$ ($c\approx1/8.2$,
   i.e. $\delta''_n\le1$), `lem:signalgain` holds with the locked constants and $C_{\rm sel}$ is unchanged. For larger $M$,
   $C_{\rm sel}$ is multiplied by $\sqrt{(1+\delta''_n)/2}$. So the damping alone needs only $U=O(n)$.
5. **Something stronger binds in the Markov-window route (C+D).** The evidence of $S_0$ loses $e^{-\Theta(U)}$:
   $C_\Lambda\ni(1+\frac1{2\varphi_0^2})(M+\sigma_*^2)/(2\sigma_*^2)$ ([P1] l.332; [T03R] l.76) and
   $c_{\rm den}\propto\exp\{-\bar\rho/\sigma_*^2\}$, $\bar\rho=M+M/(2\varphi_0^2)$ ([ER] l.19–20). So the cutoff moves by
   $C_MU/\log2$ and the design-event condition becomes
   $$[s_0\log(p\sqrt n)+C_MU]\log(ep)\le c\,n/L^4 .$$
   This needs $U\log p=O(n)$ with a small constant, which is stronger than $U=o(n)$. $U=O(s_0\log n)$ leaves the
   regime-(I) window unchanged. Also $P(\mathcal B_n^c)\to0$ by [P1]'s Chebyshev bound needs $M=o(n)$.
6. **Requested wording.** S′(a), Markov route: A6″ with $\bar U_n=O(s_0\log n)$, or in general the display above. S′(a)
   with the item-4 upgrade: $\bar U_n=o(n)$ is enough (the D′ window is $O(s_0+U/\log n)$). Regime (E) under A6 alone:
   harmless, as §3.4 says.

## 4. Window upgrade (ROUTE §4): it works, conditional on D′ step 4. 65% (D)

**What uses SE$_w$ = (F$_w$) on $S_0\cup J$, $|J|\le m^\sharp$ (C; complete list from [T03R] Lemma B and (C1)–(C10)).**

| use | where | what it needs |
|---|---|---|
| Occam factor $D_{S_0\cup J}/D_{S_0}\ge[(n+1)/(1+1/g_0)]^{\lvert J\rvert}$ | (B1), (C4), (C5) | weak floor on $S_0\cup J$: **the only essential use** |
| $\chi^2_J\sim\chi^2_{\lvert J\rvert}$ exactly | (B1), (G3), `prop:sup`(b) | full rank. Not essential: rank $\le\lvert J\rvert$ gives $\le_{\rm st}$, enough for (G3) ([OC] `A_occam.md` l.46–51, **C**); for `lem:chi`(b) the truncated moment increases with the rank while $\tau_j\ge j$ (**D**) |
| tail $\lvert J'\rvert>j_0$ in (C8) | (C6)(a) + (C5)(a) | crude fit bound (no floor) times the Occam factor above |

No floor is used by (G1), (G2), `lem:ongood`(b) or T02(i♯) ([T03R] l.99, l.174). The strong floor is used only for
$|J'|\le j_0$. [OC] l.44 states the same: "no other step uses (F$_w$)".

**Every one of these uses is indexed by the cutoff $m_n$ (C).** [P3] (i) and (iv) (l.352–378) split the models into
$\{|S|>m_n\}$, supersets of size $\le m_n$, and underfit models of size $\le m_n$. Models above the cutoff enter only
through Step 0 / (C9). So set $m_n:=d-1$, $d=\lceil32t/\log n\rceil$, and replace (C9) by D′ steps 3–4:
$\Pi(|S|\ge d\mid D_n)\le2e^{-2t}$ off probability $O(e^{-ct})$. The D′ bound covers **all** models of size $\ge d$,
supersets and underfit alike, so no exact-$\chi^2$ or Occam statement is needed there. What is left:

- SE$_w$ only on $S_0\cup J$, $|J|<d$: the window is $s_0+d=O(s_0+U/\log n)$, the same $q$ as D′.
- D′ step 4 needs the weak floor on **all** $d$-subsets (not anchored at $S_0$). A5′ must say this.
- The gap $j_0'<|J'|<d$ ($d\approx32Ds_0$ exceeds $j_0'\approx(2A+2)s_0$): R3 covers it with the crude bound plus the
  Occam factor inside the window. A7″(a) does not need to grow.
- (G2) at $m_n+s_0=O(s_0)$ gives $\delta_n=O(s_0\log n/N)\to0$ under the target. This also removes row S15's
  $s_0(\log n)^2$ and $s_0(\log n)^3$ conditions.
- **One threshold must be relaxed.** $\epsilon_n\asymp\delta_n\log n\asymp s_0(\log n)^2/n$ can diverge at the target
  edge, so "$e^{2\epsilon_n}\le4$" ((C5)(b)) fails. But $\epsilon_n=o(\log n)$, hence $q_n=n^{-1/2+o(1)}$, and R3 has
  polynomial slack: with $j_0'$ the tail is $n^{-s_0/2-1+o(s_0)}$ (**D**). S′(a) needs $q_n$ nowhere else, since R8 is self-normalised.
- Design entropy at $q=s_0+d$: $s_0\log(ep/s_0)\le c_2n/((32D+1)L^4)$, i.e. $s_0\log p=o(n)$. The constant is tiny
  ($c_2=10^{-5}$; $32D+1\approx130$ if $D\approx A+2$ at $A=2$, my estimate of the smallest usable $D$). The statement
  is asymptotic only.

**My check of D′ step 4 itself (D; sketch level, not a line check).** I re-derived these and they hold:
$X(G+I)^{-1}X^\top=F(I+F)^{-1}$; operator monotonicity gives $F_S(I+F_S)^{-1}\succeq c_DP_T$ on the $d$-column floor; the
small-ball bound $[eH/(dc_Dnv)]^{d/2}$; the low-$v$ branch; Anderson's lemma for the noncentral residual; the union
count against $r$; and the change of measure at the data-free $b_-$ ([P1] `thm:Ta`, `lem:num`). It needs $t\le cN$,
about $t\le N/(740A)$. Not checked: the exponential-tail versions of the denominator and bracket events (X:95, X §4),
and cap or clipping edge cases. I put the lemma at 80% and the reduction above at 85%, hence 65% jointly.

**Side benefit.** The same replacement cuts the A4′/A5′ windows of S′(b) and S1′ from $c\,s_0\log n$ to
$O(s_0+s_0^2/\log n)$ under A6 alone. The growth range of S′(b) does not change (O1).

## 5. A2′+ layer (ROUTE §1) and S′ routes (§3–4): AGREE-WITH-CHANGES

1. **R7 formula (ROUTE §3 step 8; the error is from my note).** $C_2n^{-1/2}e^{C_MM}$ is inconsistent with step 2. With
   $\omega_n=\frac12\log n+C_MM_n$ the size-tail term is $C_2n^{-1/2}$ ([ER] Lemma C2, l.34–42, at $m^\sharp_n(\omega_n)$). As
   printed, the term diverges in regime (E) under A6 alone ($M\asymp s_0^2$). Print
   $E[\delta_n;\mathcal A_n]\le C_1(s_0+1)q_n+C_2n^{-1/2}+C_3(1+M)/n$ and state that $m^\sharp$ is taken at $\omega_n$.
2. **A4′/A5′ for S′ and regime (I).** Write $q_n=s_0+m^\sharp_n(\omega_n)$ with the $U$-term (item 2.3), and define regime
   (I) by $[\bar s_n\log(p\sqrt n)+C_M\bar U_n]\log(ep)\le c_wn/L^4$. In regime (E) under A6 alone the window is
   $c(\bar s_n\log n+\bar s_n^2)$: FEASIBILITY S12 has it, ROUTE §1 does not.
3. **A6″.** Replace "$\bar U_n=o(n)$ … for S′(a) beyond $\sqrt n$" as in item 3.6.
4. **Cap conditions.** R8 needs $S'=S_0\cup J'\in\Omega$, i.e. $(2A+3)s_0+2\le K$ or the clipped form, and
   $2(s_0+m_n)\le n$. A2′ states only $s_0\le K$.
5. **Sample transfer of A7″(a).** It needs $s_0\log p\le cn$ (FEASIBILITY S13). Say so in ROUTE §1.
6. **Class constants.** A7″(b) uses $C_{\rm sel}(s_0(n),A)$ and S1′ uses $C_{\rm sel}(\bar s_n,A)$. Use $\bar s_n$ in both
   ($C_{\rm sel}$ is increasing in $k$), so that R7 is uniform over the class.
7. **S′(a) statement.** Say that the companion claim $\Pi(S\supsetneq S_0)=O_P(r_n)$ ([T♯] l.29) is dropped; it becomes
   $O_P(s_0r_n)$ in regime (E) and is false beyond $\sqrt n$ (my note §4.2).
8. **If the upgrade is adopted.** A5′ is unanchored on $d$-sets; the threshold "$e^{2\epsilon_n}\le4$" becomes
   "$\epsilon_n\le c\log n$"; R3 runs over $j_0'<|J'|<d$; ROUTE §6 order of work stays (D′ first).

## 6. Not settled here

- A line check of D′ step 4 (item 4) and of the exponential-tail denominator event it uses.
- The noise-level proof of the S(a) counterexample (still 70%).
- Whether the $U$-term in the D′ rate and in the cutoff is real. The bias of $v$ is only $O(U/n)$, so the $U/n$ term in
  $\epsilon_n^2$ may be an artefact of the evidence bound (**G**).
