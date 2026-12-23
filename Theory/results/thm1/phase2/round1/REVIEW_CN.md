Overall: The phase-2 proof of Theorem 1, Corollary 2(i), the signed notes, and both commentary propositions (Propositions S and C) is complete, rigorous, and preserves the frozen text verbatim, with only one minor quantifier cleanup in Part D.

## Summary of checks

1. **Frozen text and pins (Check 1, script-verified).**
   - Part A (§1.1–§1.5) is character-for-character identical to `phase1/PROPOSAL_FINAL.md` §1.1–§1.5.
   - Part B (L-01–L-06, L-09, L-10) matches `main:Theory_work/LEDGER.md` verbatim (with L-10's documented markdown table unescaping `\|` → `|`).
   - Part I (L-Δ1–L-Δ6) matches `phase1/PROPOSAL_FINAL.md` §4 verbatim.
   - All five LF-normalised sha256 pins (`[PD]` `917441014785cc60`, `[PM]` `92a063a7dd52b1b4`, `[D12]` `111c31af7990b881`, `[DES]` `7574af0fb7d0be6d`, `[SCA]` `86da8d247fc6ef2e`) match the repository files, and `[PD]`, `[PM]`, `[D12]` are untouched.

2. **Correctness of Part C (Check 2, line-checked).**
   - *Constants and dependence (C.2, Lemma C.2):* $C'_\star=33$, $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $C_1=33/C_\star^2=132\,c_H$. Since $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, and $c_D=(c_\psi/8)/(1+c_\psi/8)$ depend only on $(c_\psi,\bar\kappa)$, the maxima over $0\le k\le s$ in (I-4) make $(c_H,M_0,C_1)$ functions of $(s,A,c_\psi,\bar\kappa)$ only; $L$ enters $n_0(M)$ only through $n_B$ and $n_R$.
   - *Retained vs population support (Lemma C.3):* $S_0^{\rm ret}\subseteq S_0$ gives $B_n\subseteq\mathrm{Bad}_t$ on every data set with a defined posterior, with equality on $\mathcal E_1\supseteq\mathcal E^+_{\rm des}$.
   - *Joint density-and-size bound (Lemma C.3a):* Derived cleanly from (I-4) (`[D12]` D.0–D.5), keeping $|S|\le s_0^{\rm ret}+\lceil32t/\log n\rceil\le s_0^{\rm ret}+33t/\log n$ (using $t/\log n\ge M_{0\star}\ge16\ge1$) alongside the sparsity bound $|\operatorname{supp}u|\le d_1$ and the pointwise Hellinger bound (D.3), with `[PD]` Lemma D-3.1(c2) as an independent cross-check.
   - *Theorem 1 (C.4):* Step 1 applies `[SCA]` item 4 to the complement $\{d_H\le\epsilon_n,\ |S|\le s_0+C_1M\}$ and preserves $s_0$, the defined-posterior domain, and the A4–A5 onsets. Step 3 keeps both clauses of $\mathrm{Bad}_t$. Step 4 verifies all interfaces of (I-3), including $s_0\le q_n$ and the clipped window $\min\{p,s_0+m_n(t)\}\le q_n$, giving $G_t^c\subseteq\mathcal E^{+c}$. Step 5 proves $\mathfrak F_n\subseteq F_n^+\subseteq\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N$, counts the design failure once via $\mathcal G^c\cup\mathcal E^{+c}=\mathcal E^{+c}\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$, and checks $3e^{-t}\le e^{-t/2}$ ($t\ge16>2\log3$) and numerics ($\alpha$), ($\beta$).
   - *Notes 3, 5, 8 and Corollary 2(i) (C.5–C.8):* Note 3 follows by subset monotonicity. Lemma C.6 (Note 5) correctly proves uniqueness of the sparse triple $(\alpha,\beta,\sigma)$ using $2s\le(C_qM+1)\log n$ and A5 for $n\ge n_0(M)$. Corollary 2(i) (C.7) proves uniqueness of $(\alpha_{\mathcal C},\beta^{\mathcal C})$ from nonsingular $\operatorname{Var}(x_{\mathcal C})$ in A9′, invokes `[PM]` Lemma R-M1(a)–(d), and matches Lemma D⁺ of `Dept/cor3/COR3.md` C.6. Note 8 (C.8) applies the first Borel–Cantelli lemma to measurable covers $\mathfrak F'_n\supseteq\mathfrak F_n$ with the same outer-probability bounds $n^{-c_HM}$ for $c_HM>1$.

3. **Commentary propositions (Check 3, line-checked).**
   - *D.1 (Note 4):* $C_1=132\,c_H\le33$, $C_1M\ge528$, $c_HM\ge4$ verified.
   - *D.2 (Lemma D.2 and Proposition S):* Checked against `[T2]` Part A (Lemmas A.2, A.4(d), (e), A.5) and signed Corollary 1 of Theorem 2 (`Dept/t2/THM2.md`). Every inequality holds: $D_T/D_{S_\circ}\le(n+1)^j$, $Q_T\le Q_{S_\circ}$, prior product $\ge3^{-j}$ for $p\ge2k_\circ+2j-3$, $P^*(\mathcal A_n^c)\le2C_Er_n\to0$, and $\lfloor C_1M\rfloor+1\ge2c_HM$ for all $M\ge M_0$ giving $C_1\ge2c_H$. See `CN-1` for one minor quantifier bound on $M_0$.
   - *D.3 (Proposition C, advisers' defence of A5):* Line-checked in full for $n\ge3$:
     - (i) A1–A4 and A6 hold ($s_0=0$, $L=1$, $\bar\kappa>0$), while A5 fails at $c=2$ on $T=\{1,2\}$ for every $n\ge3$.
     - (ii) Rank-one $G_S=(n-1)\mathbf 1_k\mathbf 1_k^\top$ and $X_SX_S^\top=k\,uu^\top$ give $D_k=f(k(n-1))\in[n,n+1)$ (since $f(n-1)=n$) and $Q_k=(n-1)(1-h(k(n-1))r^2)\in[(n-1)(1-r^2),n-1]$; prior factor $q_k\in[3^{-k},(2/3)^k]$ for $1\le k\le\lfloor n/2\rfloor$ and $p=n\ge3$; ratio inequality $(2b_0+n-1)/(2b_0+Q_k)\le(n-1)/Q_k\le(1-r^2)^{-1}$ holds a.s. on $\{r^2<1\}$; geometric sum $\sum_{j\ge1}(2/3)^j=2$ yields both sides of (ii) and (ii′).
     - (iii) Rotation invariance of $N_n(0,I_n)$ given $z$ yields $r^2=g_1^2/\sum_{i=1}^{n-1}g_i^2<1$ a.s. ($n-1\ge2$) and $E^*r^2=1/(n-1)$; Markov's inequality on $r^2$, $-\log(1-x)\le x/(1-x)\le2x$ on $[0,\tfrac12]$, and $\nu=0.01+n/2\le n-1$ (valid for all $n\ge3$) give $P^*\{(1-r^2)^{-\nu}\le e^{2/\delta}\}\ge1-\delta$ for $n\ge2/\delta+1$.
     - (iv) For every fixed $m\ge0$ and $\gamma>\tfrac12$, $P^*[\Pi(|S|>m\mid D_n)>n^{-\gamma}]\to1$, so display (1) fails at every level with $c_HM>\tfrac12$. See `CN-1` for adding $M_0\ge1$ and $C_1>0$ explicitly in l. 664.
     - *Honesty of the "not claimed" list (l. 743–745):* Honest and exact — it explicitly disclaims necessity of A5's $1/n$ rate or $c\log n$ window, any statement about the density clause, and any statement about near-collinear designs, and confirms `NEC.md` is not used.

4. **Completeness, boundary cases, and Lean delta (Check 4).**
   - Every lemma is proved in the file, cited from an exact pinned or signed source, or a standard classical fact; no new literature citations are introduced.
   - All boundary cases in F.2 ($p=2$, $q_n=p$, $s_0=0$, $s=0$, varying $s_0$, $M=M_0$, non-integer $C_1M$, $s_0>K$, dropped columns, $|\mathcal C|=2$, $S_0^{\mathcal C}=\emptyset$, $n=3$ in Proposition C) are verified and sound.
   - Part I (L-Δ1–L-Δ10) covers every statement change and phase-2 proof alignment cleanly.

---

## Numbered remarks

### CN-1 `[minor]`
- **Location:** `phase2/round1/MERGED.md`, D.2 Proposition S (l. 582, 585, 601) and D.3 Proposition C(iv) (l. 664, 730).
- **Problem:** Proposition S states "Let $c_H>0$, $M_0$ and $C_1>0$ be numbers..." without requiring $M_0\ge1$ (and Proposition C(iv) l. 664 writes "whatever the constants $c_H>0$, $M_0$, $C_1$" without $M_0\ge1$ and $C_1>0$). If $M_0\le0$ were allowed in Proposition S, then a choice of $M\ge M_0$ with $M\le-1/C_1$ would make $j:=\lfloor C_1M\rfloor+1\le0$ (violating the hypothesis $j\ge1$ of Lemma D.2) and $\epsilon_n=\sqrt{M\log n/n}$ non-real; similarly, in Proposition C(iv) l. 730, $m:=\lfloor C_1M\rfloor\ge0$ relies on $C_1>0$ (together with $c_HM>\tfrac12\Rightarrow M>0$).
- **Why it matters:** Theorem 1 (§1.1–§1.2) already has $M_0\ge1$ and $C_1>0$, so both propositions are intended for that domain; stating the sign bounds explicitly makes the applications of Lemma D.2 ($j\ge1$) and Proposition C(iv) ($m\ge0$) literally self-contained.
- **Concrete fix:** In Proposition S (l. 582), change "$M_0$ and $C_1>0$" to "$M_0\ge1$ and $C_1>0$". In Proposition C(iv) (l. 664), change "$c_H>0$, $M_0$, $C_1$" to "$c_H>0$, $M_0\ge1$, $C_1>0$".
- **Suggested level:** `[minor]`
