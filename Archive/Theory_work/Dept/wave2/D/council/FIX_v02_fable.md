# FIX_v02_fable — exceptional-set accounting in D-3.1(c) and §6 Step 5 (adviser Fable, 2026-11-28)

**Status: DRAFT fix text, not applied.** For cross-check by Astra and Lead-D, then the v0.2 pass.
Target: `Theory_work/Dept/wave2/D/PROOF.md` v0.1 (commit `0a59d7a2`, LF-normalised sha256 `e53abe71913037f6`).
Adopted finding (Lead-D: SUBSTANTIVE, wording only): §5 adds $\{p_{\rm ret}<p\}$ to the exceptional set, but
Lemma D-3.1(c) says the convention is invoked only on $\mathcal D_n^c\cup\mathcal N$. Data sets with
$2\le p_{\rm ret}<p$ are in $\mathcal D_n$ and can be in $G_t$, so the statement of (1.1) does not pay for them.

**What does not change.** The bound $P^*(\mathfrak E_n)\le3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}$, items ($\alpha$), ($\beta$), every
constant and threshold of §3.3, Lemma D-3.1(a), (b), and Steps 0–2 and 4.

Each block below is an exact substring of PROOF.md v0.1 (OLD) and its replacement (NEW). Line numbers are v0.1's.
R1–R4 are the requested fix. R5 is a consequential edit to Step 3 that I recommend in the same pass.

---

## R1. §5 preamble, sentence on $p_{\rm ret}<p$ and the definition of $\mathfrak E_n$ (l.220–222)

OLD (starts mid-line 220, after "after T5-R4). "):

```
Data sets with $p_{\rm ret}<p$ (some column constant in the sample) are also put
in the exceptional set. Let
$$\mathfrak E_n:=\{\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\}\quad\text{(with this convention)}.$$
```

NEW:

```
Write $\mathcal D_n:=\{p_{\rm ret}\ge2\}$ for the domain event in the
remainder of (1.1) ([DIST]:31).

The proof uses a larger exceptional set, as [DIST]:152 does: every data set with $p_{\rm ret}<p$ (some column constant
in the sample) is also counted as a failure. Since $p\ge2$ (A3), $\mathcal D_n^c\subseteq\{p_{\rm ret}<p\}$, so the
exceptional set is $\{p_{\rm ret}<p\}\cup\{y\text{ constant}\}$. Let
$$\mathfrak E_n:=\{\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\},\quad\text{with }\Pi\{\cdot\mid D_n\}\text{ read as 1 on }\{p_{\rm ret}<p\}\cup\{y\text{ constant}\}.$$
Two facts fix what the larger set costs.
- The event in Thm D (read with [LS] §0: failures are $p_{\rm ret}<2$ or $y$ constant) is a subset of $\mathfrak E_n$,
  because reading a posterior probability as 1 on more data sets only adds data sets. So
  $P^*(\mathfrak E_n)\le n^{-c_HM}$ proves Thm D.
- The data sets with $2\le p_{\rm ret}<p$ lie in $\mathcal D_n$, so the remainder event of (1.1) need not contain them.
  The statement of (1.1) therefore does not pay for them. The design event does:
  $\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c$, with $\mathcal E_1$ the first design event of L-DES §3 (Lemma D-3.1(a)).
  Lemma D-3.1(c) and §6, Step 5 count the design failure once.
```

---

## R2. Lemma D-3.1(c), statement (l.229–230)

OLD:

```
(c) The convention costs nothing beyond the remainder of (1.1). The data sets where the convention is invoked lie in
$\mathcal D_n^c\cup\mathcal N$, and $\mathcal D_n^c\subseteq G_t^c$ is already charged in (1.1).
```

NEW:

```
(c) Work in the unit-noise problem (§6, Step 1). Let $n\ge n_0^{\rm A}$ and $M_{0\star}\log n\le t\le\sqrt n$, so that
(1.1) applies with the master constants of §3.3. Let
$G_t:=\mathcal D_n\cap(E;M_E)\cap(C;M_C)\cap(ND;c_D,m_n(t))$; its complement is the remainder event of (1.1). Let
$\mathcal G:=G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$ be the good event of the proof of (1.1)
(`DIST12.md:50–63`). Let $\mathrm{Bad}_t$ be the bad set of (1.1) with the master constants (displayed in §6, Step 3).
Then:
- (c1) The convention is invoked exactly on $\{p_{\rm ret}<p\}\cup\mathcal N$, and
  $\{p_{\rm ret}<p\}\cup\mathcal N\subseteq\mathcal E_{\rm des}^c\cup\mathcal N$.
- (c2) On $(\mathcal G\cap\mathcal E_{\rm des})\setminus\mathcal N$ the posterior is defined, the convention is not
  invoked, and $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}$.
- (c3) $P^*(\mathcal G^c\cup\mathcal E_{\rm des}^c)\le3e^{-c_\star t}+P^*(G_t^c\cup\mathcal E_{\rm des}^c)$.
```

---

## R3. Lemma D-3.1, proof of (c) (l.237–240)

OLD (starts mid-line 237, after "Remark 3). "):

```
(c) The proof of (1.1) (`DIST12.md:50–63`) defines the good event
$\mathcal G:=G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$ with $G_t\subseteq\mathcal D_n$. It shows
$\Pi(\text{bad set}\mid D_n)\le e^{-t/2}$ on $\mathcal G$ and $P^*(\mathcal G^c)\le P^*(G_t^c)+3e^{-t/2}$. On
$\mathcal G\setminus\mathcal N$ the posterior is defined, and $\mathcal N$ is null. So whatever value is assigned off
$\mathcal D_n\setminus\mathcal N$, (1.1) holds for the event read with the convention. ∎
```

NEW:

```
(c) The events are those of the proof of (1.1), run at this $n$ with $s_0^{\rm r}=|\operatorname{supp}\beta^*|$ (R-b),
$\sigma_*^2=1$ and the interface constants of §3.3. All line numbers are in `DIST12.md`.
- $G_t$ is the design-measurable event of l.51.
- $\mathcal T_{1,t}$ is the transfer event of l.28–29. It depends on the design only, and
  $P^*(\mathcal T_{1,t}^c)\le e^{-t}$.
- $\mathcal I_t=\{\bar\varepsilon^2\le2t/n\}$ (l.40), with $P^*(\mathcal I_t^c)\le2e^{-t}$.
- $\mathcal H_t$ is the event that the posterior gives mass at most $e^{-t/2}$ to the bad set of Lemma X (l.52–54), and
  $P^*(G_t\cap\mathcal H_t^c)\le2e^{-t/2}$ (l.55). On $\mathcal N$, where the posterior is not defined, read
  $\mathcal H_t$ as failing. $\mathcal N$ is null by (b), so no probability changes.

(c1) The first claim is the definition of the convention in this section. By (a),
$\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c\subseteq\mathcal E_{\rm des}^c$.

(c2) On $\mathcal E_{\rm des}$, $p_{\rm ret}=p\ge2$ by (a). Off $\mathcal N$, $y$ is non-constant. So the posterior is
defined and the convention is not invoked. On $\mathcal G$, l.56–61 give posterior mass at most $e^{-t/2}$ to the bad
set of (1.1) written with the proof constants $C$ and $C'=33$ of this instance. The master constants satisfy
$C_\star\ge C$ and $C'_\star\ge C'$ (R-b, R-c), so $\mathrm{Bad}_t$ is a subset of that set. Also $c_\star=\tfrac12$.
Hence $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-t/2}=e^{-c_\star t}$.

(c3) $\mathcal G^c=G_t^c\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$. Hence
$$\mathcal G^c\cup\mathcal E_{\rm des}^c=(G_t^c\cup\mathcal E_{\rm des}^c)\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c),$$
and the union bound gives
$P^*(\mathcal G^c\cup\mathcal E_{\rm des}^c)\le P^*(G_t^c\cup\mathcal E_{\rm des}^c)+e^{-t}+2e^{-t}+2e^{-t/2}$.
Here $t\ge M_{0\star}\log n\ge16>2\log3$ (l.21), so $3e^{-t}\le e^{-t/2}$ (l.63). The last three terms are therefore at
most $3e^{-t/2}=3e^{-c_\star t}$. This is the count of l.62 with $G_t^c\cup\mathcal E_{\rm des}^c$ in place of $G_t^c$.
No independence between the events is used. ∎
```

---

## R4. §6 Step 5, opening sentence and display (l.285–286)

OLD:

```
**Step 5 (collect).** By (1.1), Steps 3–4 and Lemma D-3.1(c),
$$P^*(\mathfrak E_n)\le3e^{-c_\star t}+5n^Ae^{-c_2n/L^4}=3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}.$$
```

NEW:

```
**Step 5 (collect; one joint union bound).** Let $G_t$ and $\mathcal G$ be the events of Lemma D-3.1(c) at this
$(n,t)$ (`DIST12.md:50–63`). The lemma applies, because $n\ge n_0^{\rm A}$ and Step 2 gives
$M_{0\star}\log n\le t\le\sqrt n$.

*Inclusion.* Take a data set in $(\mathcal G\cap\mathcal E_{\rm des}(q_n))\setminus\mathcal N$. By Lemma D-3.1(c2) the
posterior is defined, the convention of §5 is not invoked, and $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}$. By
Step 3, $\Pi\{d_H>\epsilon_n\mid D_n\}\le\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}\le n^{-c_HM}$. So the
data set is not in $\mathfrak E_n$. Hence
$$\mathfrak E_n\subseteq\mathcal G^c\cup\mathcal E_{\rm des}(q_n)^c\cup\mathcal N.$$

*The design failure is counted once.* By Step 4, $G_t^c\subseteq\mathcal E_{\rm des}(q_n)^c$, so
$G_t^c\cup\mathcal E_{\rm des}(q_n)^c=\mathcal E_{\rm des}(q_n)^c$. By Lemma D-3.1(b) and (c3), then L-DES (P) with
$p\le n^A$ (as in Step 4),
$$P^*(\mathfrak E_n)\le P^*\big(\mathcal G^c\cup\mathcal E_{\rm des}(q_n)^c\big)\le3e^{-c_\star t}+P^*\big(\mathcal E_{\rm des}(q_n)^c\big)\le3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}.$$
This is the right side of (1.1) with its remainder replaced by $P^*(\mathcal E_{\rm des}(q_n)^c)$. The statement of
(1.1) is not added to $P^*(\mathcal E_{\rm des}(q_n)^c)$: that would count the design failure twice.
```

(The items ($\alpha$), ($\beta$) and the closing paragraph of Step 5, l.287–292, stay as they are.)

---

## R5 (consequential, recommended). §6 Step 3, the convention parenthesis and the last display (l.268–270)

Reason: after R1 the phrase "off the domain" is no longer the set where the convention acts, and the last display of
Step 3 is not the event of (1.1) on $\{2\le p_{\rm ret}<p\}$. Step 5 (R4) uses only the inequality and the exponent
identity of Step 3, so nothing else moves.

OLD (a):

```
for every data set (with the convention, both sides are
1 off the domain).
```

NEW (a):

```
for every data set on which the posterior is
defined (under the convention of §5, both sides are read as 1 on $\{p_{\rm ret}<p\}\cup\mathcal N$).
```

OLD (b):

```
Therefore
$$\mathfrak E_n\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\}.$$
```

NEW (b):

```
Therefore
$$\mathfrak E_n\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\},$$
with the right side read under the convention of §5. On $\{2\le p_{\rm ret}<p\}$ this is not the event of (1.1), which
uses the posterior itself there. So Step 5 works with the good event of the proof of (1.1), not with its statement.
```

---

## Notes for the cross-check (not replacement text)

1. **Why the bound is unchanged.** $G_t^c\subseteq\mathcal E_{\rm des}^c$ (Step 4), so the design failure enters
   (c3) once. The three remaining terms are exactly those of `DIST12.md:62`.
2. **The fix cites the proof of (1.1), not only its statement.** `DIST12.md` §D.0–D.5 is on the consumes table at the
   checked sha `111c31af7990b881`, so the cited lines are covered. Astra may want the Role cell of the DIST-1 row in §1
   to say "display (1.1) and the good event of its proof (D.4)". That is an interface edit and is Astra's to draft.
3. **(R-b)/(R-c) inside (c2).** $\mathcal G$ is built with the proof constants of the instance
   $s_0^{\rm r}=|\operatorname{supp}\beta^*|$. $\mathrm{Bad}_t$ uses the master constants, which are at least as large.
   So $\mathrm{Bad}_t$ is the smaller set and the mass bound transfers. $n\ge n_{0\star}$ and $t\ge M_{0\star}\log n$
   cover the instance thresholds because the master values are maxima.
4. **Fallback if a seat rejects citing proof internals (not recommended).** From the statement of (1.1) alone,
   $\mathfrak E_n\subseteq\{\text{event of (1.1)}\}\cup\mathcal E_1^c\cup\mathcal N$, which gives
   $3n^{-2c_HM}+9n^Ae^{-c_2n/L^4}$. Item ($\beta$) then needs $18n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}$, so the factor 10
   in the definition of $n_R$ (§3.3) would become 18. That changes a threshold, not a locked constant.
5. **Under [LS] §0's convention alone** (no extra failures on $2\le p_{\rm ret}<p$), the Thm D event is inside
   $\mathcal G^c\cup\mathcal N$ and the statement of (1.1) suffices. The joint bound is what lets the proof keep the
   larger exceptional set of [DIST]:152 (and T-10's "$p_{\rm ret}=p$ on $\mathcal E_1$") at no cost.
6. **Checked, no edit needed:** §4 (4) last paragraph, §6 Step 1 (exceptional sets coincide under the reduction; still
   true for $\{p_{\rm ret}<p\}\cup\mathcal N$), §6.4, §7 and the T-10 row of §10.
