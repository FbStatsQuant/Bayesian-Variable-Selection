# ROUTE: proof plans for growing $s_0$ (Thm D′, S′(a), S′(b), S1′, M1′)

**Lead-G, Theory Dept, 2026-11-28. EXPLORATION ONLY.** This file is a plan, not a proof. Nothing locked is changed.
Each route is meant to live **beside** the current DEFINITIVE proofs. Every new assumption here is a LOCK change, for the
owner to decide. The supporting analysis is in `FEASIBILITY.md`; the derivations are in `notes/ASTRA_D_SIZE.md` (Astra) and
`notes/FABLE_S_M1.md` (Fable); the adviser cross-check is in `CROSSCHECK.md`.
Method and prior stay **exactly as coded**: $g=n$, BB(1,p) with $w(k)=\frac12\binom{2p-1}k^{-1}$,
$K=\min\{p,\lfloor n/2\rfloor\}$, IG$(0.01,0.01)$ on the response scale, MPM. No route needs a code or prior change.

## 0. Summary

| result | route | growth | rate | key costs | confidence | effort (adviser-days, full protocol) |
|---|---|---|---|---|---|---|
| **Thm D′** | DIST-1 core re-run row-wise, plus a new truncated-numerator lemma | $s_0\log(p\vee n)=o(n)$ | $\epsilon_n^2\asymp(1+s_0)\log n/n$ | energy $U=O(s_0\log n)$; A4′/A5′ on $O(s_0)$ windows | 80% | 8–10 |
| Thm D′ (A6 alone) | same, $B=O(1+s_0^2)$ | $s_0=o(\sqrt n)$ (**sharp** in the worst case) | $[(1+s_0)\log n+s_0^2]/n$ | windows $O(s_0+s_0^2/\log n)$ | 75% | +1 |
| **Thm S′(b)** | R-min: T03R/P3 core with R1–R7 | $s_0=o(\sqrt{n/\log n})$ (**sharp up to logs**, obstruction) | $s_0r_n$ | $C_{\beta,n}\asymp\sqrt{s_0}$; floors on $(2A+3)s_0+2$; A4′/A5′ on $c\,s_0\log n$ (+$\bar s_n^2$ under A6 alone), or $O(s_0+s_0^2/\log n)$ with the D′ size bound | 80–85% | 8 |
| Thm S′(b), fixed $C_\beta$ | R-strat: new Lemma S-strat | $s_0\le n^a$, $a<\frac12$ | $s_0r_n$ | floor on $(\tau+1)s_0$ | 65% | +3–4 |
| **Cor S1′** | S′(b) + fixed $\underline b$ | $s_0=o(\sqrt{n/\log n})$ | $s_0r_n$ | nothing beyond S′(b) | 80–85% | +0.5 |
| **Thm S′(a)**, upgrade (adopted after cross-check) | R-min + R8 + the D′ size bound in place of the Markov window | **$s_0\log p=o(n)$ (the target)** | $r_n$ (kept) | $C_{\beta,n}\asymp\sqrt{s_0}$ (score-level counterexample, D 70%); $U=O(s_0\log n)$; weak floor (unanchored) on $O(s_0)$ sets | 65% (Fable, joint) – 75% (Astra, stronger-floor variant); rests on the line check of D′ step 4 | +2–3 on top of D′ |
| Thm S′(a), fallback | R-min + self-normalised underfit bound R8, Markov window | $[s_0\log(p\sqrt n)+C_MU]\log(ep)\le c\,n/L^4$ (one log short) | $r_n$ | as above, windows $c\,s_0\log n$ | 70% | +2 |
| **Cor M1′** | Lemma R-M1 verbatim + D′/S′ at $s:=s_{\mathcal C}$, $p:=\lvert\mathcal C\rvert$ | as D′/S′ | as D′/S′ | none new | 80% | 1 |
| HPM/MPM beyond $\sqrt{n/\log n}$ | new max-type argument | to $o(\sqrt{n\log p})$ (obstruction beyond) | — | incoherence on the posterior bulk | 40% | 6–10 |

**Not reachable (written obstructions, FEASIBILITY §1):**
- (O1) $\Pi(S_0\mid D_n)\to1$ needs $s_0=o(\sqrt n)$ whenever $p\ge2s_0-1$ (in general the barrier is on
  $\min\{s_0,p-s_0\}$). This holds deterministically, for every such design, signal and data set, and it refutes the
  locked rate $r_n$ on classes with $s_0/\sqrt{\log n}\to\infty$. So no route gives exact posterior-mass selection at
  $s_0\log p=o(n)$ with the coded prior and plentiful nulls.
- (O2) Under A6 alone, density consistency fails for $s_0\gtrsim\sqrt n$. The cause is the response-scale terms of the
  coded posterior: the IG rate $b_0s_y^2$ alone suffices, and the $g=n$ shrinkage residual adds to it, when the signal
  energy is of order $s_0^2\gtrsim n$. An energy condition removes this.
- (O3) $P(\mathrm{HPM}=S_0)\to0$ when $s_0/\sqrt{n\log p}\to\infty$, on designs with independent Gaussian nulls.

---

## 1. Common assumption layer A2′+ (used by every route; each item is a LOCK change)

- **A2′ (growing sparsity).** $0\le s_0=s_0(n)\le\bar s_n$, with $\bar s_n$ deterministic. $s_0\ge1$ is required for selection.
  Every constant is an explicit function of $(\bar s_n,A,L,c_\psi,\bar b,\varphi)$ and every onset is an explicit
  inequality at the row $n$. No "maximum over $s_0\le s$" is used.
- **A4′, A5′ (row windows).** A4 and A5 with the same $L$, $c_\psi$, required at row $n$ on all sets of at most $q_n$
  predictors, for the route's explicit $q_n$:
  - D′: $q_n=\min\{p,\ s_0+\lceil32t_n/\log n\rceil\}$ with $t_n=D[(1+s_0)\log n+U_n]$, i.e. $O(s_0)$ when $U_n=O(s_0\log n)$;
  - S′ (Markov route): $q_n=\min\{p,\ s_0+m^\sharp_n(\omega_n)\}$, $\omega_n=\frac12\log n+C_MU_n$, so
    $m^\sharp_n-s_0\asymp[s_0\log(p\sqrt n)+C_MU_n]/\log2$. In regime (E) under A6 alone this is $c(\bar s_n\log n+\bar s_n^2)$;
  - S′ (upgrade, ROUTE §4): $q_n=\min\{p,s_0+d\}$ as for D′. The weak floor is then needed **unanchored** on all
    $d$-subsets (D′ step 4).

  This replaces the "for every fixed $c$, eventually" quantifier, which gives no diagonal rate (Astra).
- **A6″ (signal energy; replaces the A6 envelope $M_E=2s^2\bar b^2$).** $U_n:=\operatorname{Var}(x^\top\beta^*)/\sigma_*^2\le\bar U_n$
  with $\bar U_n=O(s_0\log n)$ for the natural density rate and for S′(a) (both the Markov and the upgrade routes). In
  general S′(a) needs $[s_0\log(p\sqrt n)+C_M\bar U_n]\log(ep)\le cn/L^4$ (Markov) or $(s_0+\bar U_n/\log n)\log p=o(n)$ (upgrade).
  $\bar U_n=o(n)$ suffices for density consistency. For the signal-gain damping alone, $\bar U_n\le N/8.2$ keeps the locked
  constants (FEASIBILITY §3.4).
  Sufficient: A6 plus $\lambda_{\max}\{\operatorname{Corr}(x_{S_0})\}\le\bar\Lambda$, which gives $U\le\bar\Lambda s_0\bar b^2$.
  It is not needed for S′(b)/S1′ in regime (E), where A6 already gives $U\le s_0^2\bar b^2=o(n/\log n)$.
- **A7″(a) (strong floor; selection only).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for $|J|\le j_0'$,
  $j_0':=\lceil(2A+2)s_0\rceil+1$ (was $\lceil(2A+1)s_0\rceil+1$). The checkable sufficient form is all sets of at most $(2A+3)s_0+2$
  predictors. For R-strat: $|J|\le\tau s_0$, $\tau=\lceil(2A+2)/(1-2a)\rceil+1$.
- **A7″(b) (beta-min; selection only).** $\varphi b_{\min}\ge C_{\beta,n}\sqrt{\log(p\sqrt n)/n}$ with
  $C_{\beta,n}\ge(1+\varepsilon)C_{\rm sel}(\bar s_n,A)$ (use $\bar s_n$ for uniformity over the class; $C_{\rm sel}$ increases in
  $k$). Here $C_{\rm sel}(k,A)=4\sqrt{c_0(k,A)}$, with $c_0$ as in eq:B-csel but **recomputed at the enlarged window $j_0'$**:
  $C_*=2k+3[Aj_0'+k+\log(j_0'+1)+1]$, leading coefficient $6A^2+6A+5$. So $C_{\beta,n}\approx8\sqrt{(6A^2+6A+5)\bar s_n}$, about
  $51.2\sqrt{\bar s_n}$ at $A=2$ (route R-min). Alternatively, a fixed $C_\beta>C'_{\rm sel}(A,a)$ when
  $s_0\le n^a$ (route R-strat).
- **Regimes.** (E) exact selection: $\bar s_n\sqrt{\log n/n}\to0$. (I) inclusion, Markov route:
  $[\bar s_n\log(p\sqrt n)+C_M\bar U_n]\log(ep)\le c_wn/L^4$; with the upgrade, $\bar s_n\log p=o(n)$ and $\bar U_n=O(\bar s_n\log n)$.
  (D) density: $(1+\bar s_n)\log(p\vee n)+\bar U_n=o(n)$.
- **Cap and transfer conditions (selection).** The completed models must be admissible: $(2A+3)s_0+2\le K$ (or the
  clipped form) and $2(s_0+m_n)\le n$. The sample transfer of A7″(a) needs $s_0\log p\le cn$.
- A1, A3 ($p\le n^A$) and A6 (per coordinate) are unchanged. A8, A9′ and A10 (with $s_{\mathcal C}$ growing as in A2′) are
  unchanged.

---

## 2. Thm D′ (owner of the derivation: Astra; `notes/ASTRA_D_SIZE.md` §"ROUTE for D′")

**Statement target (per row).** Under A1, A2′, A3, A4′/A5′ at $q_n$, A6, A6″ and $s_0\le K$: for $t=D[(1+s_0)\log n+U]$ with
$D$ a large fixed constant and $t=o(n)$,
$$P^*\big[\Pi\{d_H(f,f^*)>C\sqrt{t/n}\ \text{or}\ |S|>s_0+C't/\log n\mid D_n\}>e^{-ct}\big]\le e^{-ct}.$$
With $U=O(s_0\log n)$ this is $\epsilon_n^2\asymp(1+s_0)\log n/n$, the natural rate up to $\log n$ vs $\log(p/s_0)$, and posterior
mass beyond $d=O(1+s_0)$ is at most $e^{-ct}$ ($s_0=0$ included). $s_0+C't/\log n$ is a valid weaker size certificate. The weak floor
alone suffices on these windows. In general $d=O(1+s_0+U/\log n)$. It holds throughout $s_0\log(p\vee n)=o(n)$. Under A6 alone (no A6″): $B=O(1+s_0^2)$ and
$\epsilon_n^2\asymp[(1+s_0)\log n+s_0^2]/n$ for $s_0=o(\sqrt n)$. Obstruction O2 shows $\sqrt n$ is the worst-case
frontier there.

**Route (step by step; reused vs new).**
1. **Scale and design events.** *Reused:* L-SCALE, B1, B2core and B2 at the exact $q$. *New:* a scalar relative
   sub-Gaussian bound for the true-direction sample variance, which gives $\|\mu\|^2/n\le2U$ and
   $\|\theta^*\|^2/n\le2s_0\bar b^2/n$ off $O(pe^{-cn/L^4})$. The design entropy condition is $q\log(ep/q)\le c_2n/L^4$ at the row,
   which replaces $n_B$.
2. **Evidence lower bound.** *Reused:* [P1] numerator/denominator and X §4, with $b_\pm$, $\kappa$ and $c_{\rm IG}$ evaluated
   at the row; their log-costs are $O(1+U)$. The negative log of the evidence certificate is
   $\log\binom{2p-1}{s_0}+\frac12\log D_0+\frac12\log n+\rho'/2+\log c^\sharp+O(1+\sqrt t+t/\sqrt n)$, so it costs
   $O((1+s_0)\log(p\vee n)+U)$.
3. **Outer cutoff.** *Reused:* the geometric BB tail X4(a): $\varpi(|S|>m)\le2^{1-m}$, $m=\min\{K,\lceil8t/\log2\rceil\}$, then
   Markov. No design floor through $m$ is needed.
4. **Intermediate models $d\le|S|\le m$, $d=\lceil32t/\log n\rceil$. NEW: truncated-numerator lemma** (replaces X4(b,c) and
   the large-window noise event). Choose $d$ columns $T(S)\subseteq S$ and define the common data event
   $F=\{\|P_T(y_c-\mu_c)\|^2\le H=C[d\log(ep/d)+d+t]\ \forall|T|=d\}\cap\{\|(I-P_S)y_c\|^2\ge Nr\ \forall|S|\le m\}$, with
   $r=\exp\{-32[1+(m\log(ep)+t)/N]\}$. Then:
   - $P_0(F^c)=O(e^{-t})$, from $\chi^2$ tails plus a Gaussian small-ball bound on a residual of rank $\ge N/2$;
   - for each $S$, the prior predictive gives $P_{S,v}(F)\le[4eH/(dc_Dnr)]^{d/2}\le e^{-8t}$ for $v\ge r/4$ (Occam gain on $d$
     directions, using only the floor on the $d$ columns), and $\le e^{-cN}$ for $v<r/4$;
   - change of measure **before** summing the prior weights, then Markov.

   The result is posterior mass $\le e^{-2t}$ on intermediate models, **with design conditions on $O(s_0)$ columns only**.
   This lemma is where the coded Occam factor $(n+1)^{-1/2}$ per variable does the work that a $p$-power prior penalty
   does in CSvdV/YWJ.
5. **Small models $|S|<d$.** *Reused with constants tracked:* X §§2, 5, 6 (X:82–90, 152–170). Keep $B/t$ and $2b/n=O(t/n)$
   additive before the Gamma inversion. The result is $|v-1|\le C\sqrt{t/n}$ and fitted error $\le Ct$.
6. **Transfer and assembly.** *Reused:* DX D.1–D.4, L-HELL (H) and T at $\min(p,s_0+d)$, $\delta=e^{-t}$. Aggregate the
   $e^{-ct}$ and $e^{-cn/L^4}$ remainders. All onsets ($n_M$, $n_R$, $6^{1/c_H}$, X (a)–(g)) become explicit row inequalities.
   The X onset (d) $e^{s}$ is removed by the exact count $H_j=\binom{s+j}j\prod_{i<j}\frac{p-s-i}{2p-1-s-i}\le2^s$ ($j\ge s$).

**New lemmas:** the truncated-numerator lemma (step 4), the scalar energy concentration (step 1), and the formal
write-up of O2. **Reused unchanged:** P1, L-SCALE, L-HELL, L-DES (B1/B2core/B2 at the row window), DX transfer, X4(a).
**Modified (constants only):** X §§2–6, DIST12 assembly.
**Costs:** the energy condition A6″; A4′/A5′ on $O(s_0)$ windows; Gaussian noise and the coded Gaussian ridge slab are
used essentially (the same as now).
**Confidence:** 80% overall (Astra 90% pending an independent line check of step 4; Lead-G discounts 10% because the
lemma is new and both change-of-measure directions need care). **Effort:** 8–10 adviser-days:
- 2 for the step-4 lemma and its check;
- 2 for energy, evidence and small models;
- 1 for transfer and assembly;
- 1 for O2 and cap edge cases;
- 2–4 for line checks, council and fixes.

---

## 3. Thm S′(b) and Cor S1′ (owner of the derivation: Fable; `notes/FABLE_S_M1.md` §4)

**Statement targets.**
- **S′(b).** Under A1, A2′ in regime (E), A3, A4′/A5′ at $q_n=s_0+m^\sharp_n$, A6, A7″(a), A7″(b) (R-min):
  $1-\Pi(S_0\mid D_n)=O_P(s_0r_n)$, $\max_j|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)$, and
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$. The companion lower bound (O1), $1-\Pi(S_0)\ge x/(1+x)\gtrsim s_0/\sqrt n$, shows
  the rate is sharp up to $\sqrt{\log n}$.
- **S1′.** The same, with $b_{\min}\ge\underline b$ fixed in place of A7″(b). The condition holds from the index $n^*$ with
  $C_{\rm sel}(\bar s_n,A)^2(A+\frac12)\log n/n\le\varphi^2\underline b^2/(1+\varepsilon)^2$, which exists in regime (E).

**Route R-min (no new idea; constants tracked).**
1. **Reduction.** *Reused:* S Step 0, L-SCORE(1)(e) and L-POST, unchanged.
2. **Design event.** *Reused:* L-FLOOR (o)–(vii) and L-DES, restated at the A4′/A5′/A7″(a) windows. The event probability
   uses B2core's per-row hypothesis at $q'=s_0+m^\sharp$, not $n_B$ (F-R6). The energy $M_E=2s_0^2\bar b^2$ is kept: in
   regime (E), $\rho_n$, $P(B_n^c)$ and $\Theta^\sharp$ stay controlled with $\omega_n=\frac12\log n+C_MM_n$ (F-R5).
3. **Size tail.** *Reused verbatim:* T02(i♯), E1 and E2 ([T03R] l.49–99; valid for any $s_0\le K$).
4. **Superset sum (R1, new inequality).** $E\Upsilon_n\le2[(1-q_n)^{-(s_0+1)}-1]$ (negative-binomial series), which is
   $\le4(s_0+1)q_n$ when $(s_0+1)q_n\le\frac12$ (regime (E)),
   and $E\Upsilon_n^{>j_1}\le2\binom{s_0+j_1+1}{j_1+1}q_n^{j_1+1}(1-q_n)^{-(s_0+j_1+2)}$. This replaces $K_{s_0,j_1}\approx e^{s_0\log s_0}$.
5. **Deleted-set count (R2, new inequality).** $\sum_{I\subseteq S_0,|I|=k}w(m-k)/w(m)\le(2p)^k/k!$. This replaces $2^{s_0}$.
6. **Tail beyond $j_0$ (R3).** Use $j_0'=\lceil(2A+2)s_0\rceil+1$. The bad term becomes
   $n^{-1}n^{-s_0/2}(C'\log n)^{(A+1)s_0+2}$, which is small for every $s_0$. (The verbatim proof stops at $s_0\approx\log n/\log\log n$.)
7. **Beta-min constant (R4).** Keep $C_*=C_{\rm fd}(s_0,A)$ and $c_0(s_0,A)$ explicit, and use $c_n=C_{\beta,n}^2/16\ge(1+\varepsilon)^2c_0$.
   (C10) then holds for $n\ge1+1/\varepsilon$. `lem:signalgain` needs $n/5\ge(s_0(A+1)+2)\log n$.
8. **Uniformity (R7, new; replaces L-RAND(U), which fails outright).** A per-$n$ fixed-design expectation bound, built
   on W3-POST2 Prop ER with R1–R5 inserted: $E[\delta_n;\mathcal A_n]\le C_1(s_0+1)q_n+C_2n^{-1/2}+C_3(1+M)/n$, with
   $C_i=C_i(A,\varphi_0,g_0)$ and $m^\sharp$ taken at $\omega_n=\frac12\log n+C_MM_n$. Keep the compensating $e^{-\omega_n}$ of
   [ER] Lemma C2. The draft's $C_2n^{-1/2}e^{C_MM}$ was an error: it diverges in (E) under A6 alone. Record $\delta''_n$ and
   $\rho_n$ separately ([P3] l.197–203). For the expectation form, control the bracket failure at the claimed rate (e.g. via
   X:E2); for the in-probability statement, $o(1)$ suffices. Then Markov and Fubini as in S Step 6. This also gives the per-$n$ form of note (5) and the I-1
   interface Cor M1 needs.
9. **Assembly.** HPM = MPM = $S_0$ via $\delta_n<\frac12$ (L-POST item 2). For S1′, check A7″(b) from $n^*$.

**Optional route R-strat (fixed $C_\beta$, $s_0\le n^a$, $a<\frac12$; new Lemma S-strat, 65%).** Stratify the rivals
$S=(S_0\setminus I)\cup J'$ by $k=|I|$ and $j'=|J'|$. The new inequality is the orthogonal noise decomposition
$\|P_{I\perp S}e\|^2\le\|P_{I\perp T}e\|^2+\|P_{J'\perp S_0}e\|^2$, $T=S_0\setminus I$. Its first term needs a union over $\binom{s_0}k$
sets only. This gives a gain linear in $k$ against a cost linear in $k$.
- Case $j'\le\tau k$: the fit gain is $\ge4k(A+1)\log n$.
- Case $j'>\tau k$: crude fit plus R1.

The result is beta-min $\sqrt{\log(p\sqrt n)/n}$ per coordinate, with a strong window $(\tau+1)s_0$. The ridge corrections
([P3] `lem:smoother`) in stratified form are not yet checked (G).

**Reused vs new.**
- *Reused:* T02(i♯), E1, E2, L-POST, L-SCORE, L-FLOOR/L-DES (at new windows), [P3] `lem:smoother`, `cor:diff`, `lem:det`,
  `lem:signal`, `lem:chi`, `lem:Gprob`, `lem:ongood`, `lem:onesup`, and Prop LB/[OC] Prop A2 (as the lower bound).
- *Modified:* [P3] `prop:sup`, `lem:signalgain`, Step 1, (iv); [T03R] (C5), (C8).
- *New:* R1, R2, the energy handling R5, the per-$n$ expectation bound R7, and optionally Lemma S-strat.

**Costs.** Rate $s_0r_n$. Beta-min $\sqrt{s_0\log(p\sqrt n)/n}$ (R-min), compatible with A6 iff
$s_0\log n\le c(A)\varphi^2\bar b^2n$. Floors on $(2A+3)s_0+2$. A4′/A5′ on $c\,s_0\log n$. Growth $s_0=o(\sqrt{n/\log n})$.
The growth of $p$ is unchanged.
**Confidence:** 85% (S′(b), S1′ via R-min); 65% (R-strat). **Effort:** R-min about 8 adviser-days
(R1–R3 1.5, R4 2, R5 1, R6 1.5, R7 1.5, assembly 0.5); S1′ +0.5; R-strat +3–4. Line checks and council come on top, under
the full protocol.

---

## 4. Thm S′(a) (inclusion of strong predictors; Fable R8 + Lead-G energy rider)

**Statement target.** Under A1, A2′ in regime (I), A3, A4′/A5′ at the route's $q_n$, A6, **A6″ with $U=O(s_0\log n)$**
(FEASIBILITY §3.4: the cutoff shift $C_MU$ is what binds), A7″(a) and the cap and transfer conditions: with
$J_n=\{j\in S_0:\varphi b_j\ge C_{\beta,n}\sqrt{\log(p\sqrt n)/n}\}$, $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. **The rate $r_n$ is kept, and
there is no $\sqrt n$ barrier.** The locked companion claim $\Pi(S\supsetneq S_0)=O_P(r_n)$ ([T♯] l.29) is **dropped**: it
becomes $O_P(s_0r_n)$ in regime (E) and is false beyond $\sqrt n$ (O1).

**Route.** Steps 1–8 of R-min, except:
- **R8 (new, self-normalised underfit bound).** For $|S\setminus S_0|\le j_0'$:
  $\Pi(S\not\supseteq J_n,|S\setminus S_0|\le j_0'\mid D)\le\max_{S'=S_0\cup J'}\sum_{I\subseteq S_0,I\cap J_n\neq\emptyset}\ell(S'\setminus I)/\ell(S')\le n^{-2}$.
  The denominator is all supersets rather than $S_0$, so the factor $e^{s_0q_n}$ disappears. The remaining pieces are
  $\Pi(|S\setminus S_0|>j_0')$ (R3) and $\Pi(|S|>m^\sharp)=O_P(n^{-1/2})$.
- The binding constraint is the weak window in the design event:
  $q'\log(ep/q')\le c_2n/L^4$ at $q'\asymp s_0\log(p\sqrt n)$, i.e. **$s_0\log(p\sqrt n)\log(ep)\le cn/L^4$**, one log short of the
  target.

**Upgrade to the target $s_0\log p=o(n)$ (adopted after the cross-check; D, 65–75%).** Both advisers agree it works,
conditional on D′ step 4.
- **What uses (F$_w$).** Every use of (F$_w$) on $S_0\cup J$ in [T03R] (Lemma B, (C1)–(C10)) is indexed by the cutoff
  $m_n$ (Fable, C):
  - the Occam determinant ratio $D_{S_0\cup J}/D_{S_0}\ge[(n+1)/(1+1/g_0)]^{|J|}$ in (B1), (C4), (C5) is the only
    essential use;
  - the exact $\chi^2_{|J|}$ law can be replaced by $\le_{\rm st}$ ([OC] l.46–51);
  - (G1), (G2), `lem:ongood`(b) and T02(i♯) use no floor.
- **The replacement.**
  1. Set $m_n:=d-1$, $d=\lceil32t/\log n\rceil$, $t=D[(1+s_0)\log n+U]$. Replace (C9) by D′ steps 3–4:
     $\Pi(|S|\ge d\mid D_n)\le2e^{-2t}$ off probability $O(e^{-ct})$. This covers supersets and underfit models alike.
  2. The weak floor is then needed only on $S_0\cup J$, $|J|<d$, plus **unanchored on all $d$-subsets** (for D′ step 4).
     The window is $O(s_0+U/\log n)=O(s_0)$.
  3. R3 runs over $j_0'<|J'|<d$, using the crude fit bound and the Occam factor inside the window. A7″(a) need not grow
     (Fable).
  4. (G2) at $m_n+s_0=O(s_0)$ gives $\delta_n=O(s_0\log n/N)$, which removes row S15's conditions.
  5. Relax "$e^{2\epsilon_n}\le4$" ((C5)(b)) to "$\epsilon_n\le c\log n$". Then $q_n=n^{-1/2+o(1)}$, and the far tail is
     $n^{-(1/2-o(1))s_0-1+o(1)}$ (both advisers). R8 is self-normalised and needs $q_n$ nowhere else.
  6. Design entropy at $q=s_0+d$: $s_0\log(ep/s_0)\le c_2n/((32D+1)L^4)$, i.e. $s_0\log p=o(n)$, with a tiny constant.
- **Variant (Astra, 75%).** Require the strong anchored floor through $s_0+d$. Then every $|S|<d$ omitting a strong $j$ has
  $L_S\ge N\varphi_0^2\theta_j^{*2}>\Lambda t$ once the beta-min constant is large enough. D′ step 5 discards it as far, and
  step 4 discards the rest by size. No selection sums are needed. The cost is a larger strong-floor window (about $32Ds_0$)
  and a larger explicit beta-min constant.
- **Confidence.** Fable: 80% for the D′ lemma × 85% for the reduction = 65% jointly. Astra: 85% for the sieve substitution
  conditional on D′, and 75% for the stronger-floor variant. **Lead-G records 65–75%.** Under only $U=o(n)$ the same $O(s_0)$
  cut is at most 50% (Astra).
- **Side benefit.** The same replacement cuts the S′(b)/S1′ windows to $O(s_0+s_0^2/\log n)$ under A6 alone. The growth
  range of S′(b) does not change (O1).

**The $\sqrt{s_0}$ in $C_{\beta,n}$ is probably needed here.** At score level (noise ignored), weak true effects can mask a
strong one: $C_\beta\gtrsim0.76\sqrt{1+s_w}$ (FEASIBILITY §3.4; Fable §3; D, 70%). A noise-level proof is not written. This
matches the generic beta-min of CSvdV Thm 5 and YWJ Thm 1.

**Confidence:** 65–75% for the upgrade (target reached); 70% for the Markov fallback. **Effort:** +2 adviser-days on top of
R-min (R8, larger windows); +2–3 for the upgrade, after D′ step 4 has been line-checked.

---

## 5. Cor M1′ (lower priority)

**Route.** Lemma R-M1 (`Dept/wave2/M/PROOF.md` §8.1) verbatim. Apply D′ for (i) and S′(a), S′(b) for (ii) to the candidate
problem with $s:=s_{\mathcal C}(n)$ (A10′: $|S_0^{\mathcal C}|\le\bar s_{\mathcal C,n}$) and $p:=|\mathcal C|$.
- Thm M (fixed $|\mathcal C|$, A8) feeds nothing and is not changed.
- R-M1(e) (A4, A5 inherited from the full design) holds at the enlarged windows.
- An absolute energy budget transfers, because $U_{\mathcal C}\le U$ ($x_{\mathcal C}^\top\beta^{\mathcal C}$ is a projection and
  $\sigma^2_{\mathcal C}\ge\sigma_*^2$). The natural rate, however, needs $U_{\mathcal C}=O((1+s_{\mathcal C})\log n)$ in **candidate**
  noise units, which a full-design budget indexed by a larger $s$ need not give (Astra). So check the candidate energy,
  windows and thresholds for each imported conclusion.
- The lower bound uses $p'=|\mathcal C|$: $x\asymp\min\{s_0^{\mathcal C},p'-s_0^{\mathcal C}\}/\sqrt n$. After good screening, exact
  selection inside $\mathcal C$ is possible with $s_0^{\mathcal C}\gg\sqrt n$ if the number of nulls in $\mathcal C$ is $o(\sqrt{n/\log n})$
  (lower bound D; matching upper bound G).

**Confidence:** 80%, given D′ and S′. **Effort:** 1 adviser-day (one-paragraph reduction plus interface checks).

---

## 6. Order of work, if the owner opens it

1. **D′ first, starting with an independent line check of step 4** (the truncated-numerator lemma). It has the widest
   reach, and both D′ and the S′(a) upgrade rest on it (both advisers).
2. **S′(b) + S1′ via R-min.** The changes are mechanical but many; the per-$n$ expectation bound R7 also fixes the
   uniformity gap.
3. **S′(a)** via R8 plus the window upgrade (fallback: the Markov window).
4. **M1′** (reduction).
5. Optional: R-strat (fixed $C_\beta$); the HPM/MPM window (research-grade, 40%).

**Paper-level message (if adopted).**
- The density result extends to growing sparsity $s_0\log(p\vee n)=o(n)$ at the natural rate, provided the total
  signal-to-noise ratio grows at most like $s_0\log n$.
- Inclusion of strong predictors extends to the same range (if the D′ lemma holds; otherwise up to one log factor), with
  a beta-min growing like $\sqrt{s_0\log p/n}$.
- Exact recovery of the true model in posterior probability is possible only for $s_0\ll\sqrt n$. This is a property of
  the fixed $g=n$ prior with no extra size penalty: the posterior always keeps mass of order $s_0/\sqrt n$ on one-variable
  supersets of $S_0$.
