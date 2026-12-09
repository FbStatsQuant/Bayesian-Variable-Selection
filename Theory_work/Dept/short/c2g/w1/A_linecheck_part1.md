# W1-A: formal line check of Cor 2G, Part I (§0–§3), and closure of its TODO markers

Worker: second Fable, Team C2G. Date: 2026-12-08. Branch `dept/theory-c2g-short` (read-only; this file is the only output).

**Object checked.** `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`, all 961 lines, written **P1:line** below.
Other files: **T** = `appendix/A0c_tools.tex`, **I** = `appendix/A0i_cited_proofs.tex`, **E** = `appendix/A0e_design.tex`,
**C** = `appendix/A0d_cited.tex`, **P2** = `appendix/A4_cor2g_part2.tex`, **R** = `appendix/B2_result_remarks.tex`,
**S3** = `sections/03_assumptions.tex`, **S2** = `sections/02_model_method.tex`, **S4** = `sections/04_main_results.tex`
(all under `Manuscript/jrssb_draft/`).

**What was done.** Every display of §0.4, §2 and §3 was recomputed by hand, and every hypothesis of a cited lemma was
checked at its point of use. §1 (Lemmas B, E3, SC, PR) was recomputed in full because the good events rest on it.
Numeric checks were run locally (pure arithmetic, seconds): the constants of §6 below, the matrix inequalities
(D1), (D5), (D10) on 300 random designs, the two Gamma tails and the chi-square tail on a grid, and
$\sum_k\binom pkw(k)=1$ for $p\in\{2,3,7,40\}$. All passed.

**What was not done.** `Theory_work/Dept/b1/COR2G.md` was read for §0.4 and §8–§10 only; its §1–§3 were not compared
line by line with the tex. The one literature citation proposed (§1.3 below) was located by section, not read in the book.

**Verdict in one line.** No mathematical error was found in §0–§3. All numeric steps close. There are 11 open
markers in P1, all closable inside the same route (§1.3, §7), and 9 gaps of explicitness (§7), none of which
changes a statement, a named constant or a rate.

Conventions used below (all in force in the tex, three of them silently): $\varkappa\ge1$ (S3:221), $K\ge1$ (S3:211),
$L\ge1$, $A\ge1$, $b_0=a_0=0.01$ (S2:111), $N=n-1$.

---

## 1. Line check of (D1)–(D11) (P1:111–171)

### 1.1 Verdict table

| Item | P1 lines | True as written? | Cited source enough, under its hypotheses? | Verdict |
|---|---|---|---|---|
| (D1) | 114–117 | Yes (all three claims) | **No.** I:141–152 (`lem:B-aux-ridge`(b), $c=1$) gives $0\preceq M_S\preceq P_S$ and monotonicity only. The factor $\frac n{n+1}$ and the lower bound are in the *proof* of `lem:B-score`(f) (T:119–125), not in its statement (T:61–62) | **GAP** (open marker P1:117). Closure in §1.3(a) |
| (D2) | 118–119 | Yes | Yes: T:52–54 (`lem:B-score`(b)) and I:54–55 (`lem:B-aux-det`(b)) | OK |
| (D3) | 120–124 | Yes (all four claims) | First three: yes, I:106 (`aux-prior`(a)), I:127–128 (`aux-tail`(b),(c)); all need $p\ge2$, which holds. Fourth, $\sum_Sw(\lvert S\rvert)=1$: **no**, I:125–126 gives only $\le2$ | **GAP** (open marker P1:124). Closure in §1.3(b) |
| (D4) | 125–127 | Yes | Yes: I:146–147 (`aux-ridge`(a), $c=1$, $u=y_c$). The reference to `lem:B-score`(f) is not needed | OK |
| (D5) | 128–130 | Yes | No source cited | **GAP** (open marker P1:130). It is a two-line corollary of (D1): §1.3(c) |
| (D6) | 131–133 | Yes | Yes: I:56–57 (`aux-det`(c)), after $(I-P_S)\mu_c=(I-P_S)X_{c,J(S)}\theta^*_{J(S)}$ | OK |
| (D7) | 134–136 | Yes | Yes: T:12–18 (`lem:B-post`(a),(b),(d)); the lemma is for any probability on models | OK; third claim unused (§1.4) |
| (D8) | 137–146 | Yes | Yes: T:216–224 (`lem:B-hell`(a)) with $\mu^\dagger=x^\top\beta$, $\sigma_\dagger=1$; the in-sample identity is written out and is correct | OK |
| (D9) | 147–156 | Yes (laws, and all three tail bounds) | Laws: yes, but the item is T:67–69 (`lem:B-score`(**h**), response scale), not (g) as cited at P1:149 and P1:72. Tail bounds: **no source** | **GAP** (open markers P1:155, P1:156). Closures in §1.3(d),(e) |
| (D10) | 157–163 | Yes | Proved in place from (D1); the proof is correct | OK (depends on (D1)) |
| (D11) | 164–170 | Yes | Proved in place from (D1)–(D3); correct. Needs $2b+Q_S>0$, true for a non-constant response | OK |

Two remarks on hypotheses.

1. **Coordinates.** Every `lem:B-*` item is stated in $\R^n$ for the centred matrix $X$ and the standardised
   response; §0.2 works in $\R^N$ with $X_c=U^\top X$ and the unstandardised $y_c=U^\top y^{\rm r}$. The translation
   is exact ($M_S=U^\top\mathsf M_SU$, $P_S=U^\top P_{X_S}U$, $G_S$ unchanged, $2b+Q_S=s_y^2(2b_0+\mathrm{RSS}_S)$, and the
   Loewner order is preserved by $A\mapsto U^\top AU$), but it is nowhere said. One sentence in §0.2 closes this.
2. **No circularity.** (D1), (D2), (D5), (D6) concern the design only. They are used at P1:511 and P1:744–747 to
   *prove* that the response is not constant; this is legitimate because $Q_S=\lVert y_c\rVert^2-t_S$ is defined
   without dividing by $s_y$.

### 1.2 The two claims of the orchestrator

- **"(D5) is a two-line corollary of (D1)": confirmed.** See §1.3(c).
- **"(D10) is the upper half of (D5) with a general floor $g$, so (D5) and (D10) can be one item": confirmed, with one
  condition on how the merged item is stated.** (D5) as written (P1:128) puts the floor on the *larger* set $T$.
  (D10) needs the floor only on the *smaller* set $S_0$, and its two uses need exactly that: at P1:529 the floor is
  $g_0$ on $S_0$ (WF), and at P1:777 it is $N\varphi_0^2$ on $S_0$ (F$_\lambda$ at $J=\emptyset$) while $S_J$ has up to
  $\bar\jmath>j_*$ extra elements, where no floor $N\varphi_0^2$ is available. So the merged item must state the two
  halves under separate hypotheses, as in §1.3(c). Stated that way it serves P1:529, P1:777, P1:856 and P2:710.

### 1.3 Closures of the open markers of §0.4 (the short proofs)

**(a) (D1): the factor $\frac n{n+1}$ and the lower bound (marker P1:117).** No published source: the matrix is
specific to this prior. Two lines:

> Let $S\ne\emptyset$ and $X_{c,S}=\sum_{l\le r}\sqrt{\lambda_l}\,u_lv_l^\top$, with $\lambda_1,\dots,\lambda_r>0$ the positive
> eigenvalues of $G_S$, $v_l$ orthonormal eigenvectors and $u_l$ orthonormal in $\R^N$. Since
> $H_S^{-1}v_l=v_l/\{(n+1)\lambda_l+1\}$,
> $$M_S=\sum_{l\le r}m(\lambda_l)\,u_lu_l^\top,\qquad m(\lambda):=\frac{n\lambda}{(n+1)\lambda+1}=\frac n{n+1}\Big(1-\frac1{(n+1)\lambda+1}\Big),\qquad P_S=\sum_{l\le r}u_lu_l^\top .$$
> As $0<m(\lambda)<\frac n{n+1}$, $0\preceq M_S\preceq\frac n{n+1}P_S$. If $\lambda_{\min}(G_S)\ge g>0$ then $r=\lvert S\rvert$ and
> every $m(\lambda_l)\ge\frac n{n+1}\big(1-\frac1{(n+1)g}\big)$. Monotonicity in $S$ is `lem:B-aux-ridge`(b).

This is the computation of T:119–125. The weaker bound that `lem:B-score`(f) *states*,
$M_S\succeq\big(\frac n{n+1}-\frac1{(n+1)g}\big)P_S$, is **not** enough for the proof: it serves P1:529 and P1:842–844, but
at P1:863 (eq. (3.1)) it gives $8n^2(M_E+1)/\{(n+1)N^2\varphi_0^2\}$, and $n^2\le(n+1)(n-1)$ is false. So the exact
form must stay, with the two lines above.

**(b) (D3): $\sum_{S\subseteq[p]}w(\lvert S\rvert)=1$ (marker P1:124).** One line, from the integral form of $w$ that the paper
already states (S2:131; computed at `A2_thm2.tex`:85):

> $w(k)=\int_0^1q^k(1-q)^{p-k}\,p(1-q)^{p-1}dq$, so
> $\sum_{k=0}^p\binom pkw(k)=\int_0^1\big\{\sum_k\binom pkq^k(1-q)^{p-k}\big\}p(1-q)^{p-1}dq=\int_0^1p(1-q)^{p-1}dq=1$.

(The integral is $p\,B(k+1,2p-k)=p\,k!\,(2p-k-1)!/(2p)!=\frac12/\binom{2p-1}k$.) No outside citation is needed.
*Option, not recommended:* its single use (P1:575) survives with `lem:B-aux-tail`(a) ($\le2$): the display becomes
$4(2p)^{s_0}(n+1)^{s_0/2}e^{-3t}\le2^{s_0+2}e^{-2t}\le e^{-t}$. That changes a signed display for no gain.

**(c) (D5), merged with (D10) (marker P1:130).** No published source. Proposed single item:

> **(D5)** Let $S\subseteq T\subseteq[p]$, $g>0$, $\eta(g):=1/\{(n+1)g\}$.
> *(upper)* If $S=\emptyset$ or $\lambda_{\min}(G_S)\ge g$: $M_T-M_S\preceq\frac n{n+1}\big[(P_T-P_S)+\eta(g)P_S\big]$.
> *(lower)* If $T\ne\emptyset$ and $\lambda_{\min}(G_T)\ge g$: $M_T-M_S\succeq\frac n{n+1}\big[(P_T-P_S)-\eta(g)P_T\big]$.
> *Proof.* (upper) $M_T\preceq\frac n{n+1}P_T$ and $M_S\succeq\frac n{n+1}(1-\eta(g))P_S$, both by (D1) ($M_\emptyset=P_\emptyset=0$).
> (lower) $M_T\succeq\frac n{n+1}(1-\eta(g))P_T$ and $M_S\preceq\frac n{n+1}P_S$, by (D1). $\square$
> *Consequence (the present (D10)).* For $S\supseteq S_0$ with $s_0=0$ or $\lambda_{\min}(G_{S_0})\ge g$: apply (upper) to
> $(S_0,S)$ and $u=y_c$; $(P_S-P_{S_0})y_c=(P_S-P_{S_0})e$ by (0.1) and $\lVert P_{S_0}y_c\rVert\le\lVert y_c\rVert$.

Here $u^\top(P_T-P_S)u=\lVert(P_T-P_S)u\rVert^2$ because $\operatorname{col}(X_{c,S})\subseteq\operatorname{col}(X_{c,T})$. The present (D5)
is the case $g=N\varphi_0^2$ with both floors, which follows because $G_S$ is a principal submatrix of $G_T$. Saving:
about 4 tex lines and one marker.

**(d) (D9): the two Gamma tail bounds (marker P1:155).** For $\mathsf G\sim\mathrm{Gamma}(\nu,1)$, $x>0$:
$\P(\mathsf G\ge\nu+\sqrt{2\nu x}+x)\le e^{-x}$ and $\P(\mathsf G\le\nu-\sqrt{2\nu x})\le e^{-x}$.

- *Published form.* Boucheron, Lugosi and Massart (2013), *Concentration Inequalities*, Section 2.4 (sub-gamma
  random variables): a centred Gamma variable with shape $a$ and scale $b$ is sub-gamma on the right tail with
  variance factor $ab^2$ and scale $b$, and on the left tail with variance factor $ab^2$ and scale $0$; a variable
  that is sub-gamma on the right with $(v,c)$ satisfies $\P\{X>\sqrt{2vt}+ct\}\le e^{-t}$. With $a=\nu$, $b=1$ these
  are exactly the two bounds, for every real $\nu>0$. **Status of this citation:** the section and the tail
  inequality were confirmed by a web search (the table of contents lists "2.4 Sub-gamma random variables", p. 27);
  the Gamma example is quoted from memory and the search did not surface it. It must be read in the book by the
  citation desk before it is used. (Search hits used: <https://www.hse.ru/data/2016/11/24/1113029206/Concentration%20inequalities.pdf>,
  <https://arxiv.org/pdf/2011.02258>.) Laurent and Massart (2000), Lemma 1, does **not** cover it: it is for chi-square
  variables, and $\nu=0.01+n/2$ is not a half-integer.
- *Cleaner closure (recommended): three lines, and the first is already in the proof.*
  Upper: $\P(\mathsf G\ge\nu+\sqrt{2\nu x}+x)=\P(2\mathsf G\ge d+2\sqrt{dx}+2x)$ with $d:=2\nu$, and
  $\E e^{2\lambda\mathsf G}=(1-2\lambda)^{-d/2}$; by Chernoff's bound at $\lambda_{\rm LM}$ the probability is at most
  $e^{-\lambda_{\rm LM}(d+2\sqrt{dx}+2x)}(1-2\lambda_{\rm LM})^{-d/2}\le e^{-x}$, **which is the display of P1:343–348**: that
  arithmetic never uses that $d$ is an integer. Lower: $\log(1+\lambda)\ge\lambda-\lambda^2/2$ gives
  $\E e^{-\lambda(\mathsf G-\nu)}=e^{\nu\{\lambda-\log(1+\lambda)\}}\le e^{\nu\lambda^2/2}$ for $\lambda\ge0$; Chernoff's bound at
  $\lambda=\sqrt{2x/\nu}$ gives $e^{-2x+x}$.

**(e) (D9): $\P(\chi^2_r\ge2d\log2+4x)\le e^{-x}$ for $r\le d$ (marker P1:156).** No named source has this form. One line:

> $\E e^{\chi^2_r/4}=2^{r/2}\le2^{d/2}$, so by Markov's inequality $\P(\chi^2_r\ge u)\le2^{d/2}e^{-u/4}$, which is $e^{-x}$ at
> $u=2d\log2+4x$.

*Option (list only).* `lem:B-aux-chi`(a) (I:90–91, Laurent–Massart Lemma 1) gives $2\lvert S\rvert+3t$ at P1:590, and
$2\lvert S\rvert+3t\le(2C_d+3)t\le(2C_d+4)t$, so $C_X$ and every later constant are unchanged. It changes one signed
intermediate display and saves nothing over the one-line proof, so it is not recommended.

**(f) §1.2: "reconcile the constant" (marker P1:267).** There is nothing to reconcile. $g_0:=c_\psi/8$ is the *same*
constant in C:87 and at P1:270, and `lem:B-des`(iii) (E:38–39) states $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$. So (WF)
holds as written, (DG) holds with $c_D=g_0/(1+g_0)$ (E:48–49), and $M_C=M_E/g_0=16\bar\kappa/c_\psi$ (E:10) matches
P1:274. Delete the marker. In the same line, "(iv)$'$" must read "(iv)": `lem:B-des` has no item (iv)$'$ (E:40–45).

### 1.4 Where each (D) item and each sub-claim is used

| Item, sub-claim | Uses in §1–§3 (P1 lines) | Elsewhere |
|---|---|---|
| (D1) $M_S\succeq0$ | 746 ($t_{S_0}\ge0$) | |
| (D1) $M_S\preceq P_S$ | 150 (D9), 511 (E3$'$), 568 (Far), 744 (S3); also 505, 580 | P2:712 |
| (D1) $M_S\preceq\frac n{n+1}P_S$ | 161 (D10); (D5) | |
| (D1) monotone in $S$ | 169 (D11), 527 ($Q_{S_0}\ge Q_{S_J}$), 854 ($\mathsf x\ge0$) | P2:713 |
| (D1) lower bound under a floor | 161 (D10), 842 (U2(i)); (D5) | |
| (D2) $1\le D_S\le(n+1)^{\lvert S\rvert}$ | 574 (Far) | P2:707 |
| (D2) ratio bound | 169 (D11), 855 (U2(iii)) | |
| (D3) $w(k)/w(k')\le(2p)^{k'-k}$ | 168 (D11), 855 (U2(iii)) | |
| (D3) $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2(j+1)^{s_0}2^{-j}$ | 543–544 (Step 3), 812 (Lemma 3.3(a)) | |
| (D3) $1/w(s_0)\le2(2p)^{s_0}$ | 574–575 (Far) | |
| (D3) $\sum_Sw(\lvert S\rvert)=1$ | 574–575 (Far): **its only use**, and the text does not say which claim of (D3) is meant | |
| (D4) | 569 (Far) only; the variational formula is used only to get $Q_{S_0}\le\lVert e\rVert^2+\rho'$ | P2:713 |
| (D5) lower half | 856 (U2(iii)) only | P2:710 |
| (D5) upper half, as stated | **not used in §1–§3** (its role is played by (D10)) | P2:710 |
| (D6) | 871 (U3) only (891 is inside the variant) | |
| (D7) PIP bound | 951 | |
| (D7) $\pi(S_0)>\frac12\Rightarrow\HPM=\MPM=S_0$ | 956 | |
| (D7) $1-\PIP_j\le\pi(S\not\supseteq J)$ | **never used**, in P1 or P2. Part I(ii)(a) claims no PIP statement (S4:276–279). Cut | |
| (D8) | 615–616 only | |
| (D9) laws, Gamma tails, chi-square tail | 583–590 only | |
| (D10) | 529 ($g=g_0$), 777 ($g=N\varphi_0^2$) | |
| (D11) | 555 (Step 4), 833 ((U1), a verbatim restatement) | |

Single-use items that could be inlined at their point of use: (D4), (D6), (D8), (D9). Inlining moves text and
saves few lines; the real savings are the merge (D5)/(D10), the cut in (D7), and dropping (U1) (cite (D11) at
P1:905). (U2)(iii) (P1:853–855) repeats the first two factors of the proof of (D11); if (D11) is stated as
$\ell(S)/\ell(S')\le(2p)^{\lvert J(S)\rvert}(n+1)^{\lvert J(S)\rvert/2}\big(\frac{2b+Q_{S'}}{2b+Q_S}\big)^\nu$ with the last factor $\le1$,
(U2)(iii) starts from it (saving 2–3 lines).

---

## 2. Line check of the constants and thresholds

### 2.1 Constants of §2.1 (P1:399–415)

| Constant | Where it is consumed | Check |
|---|---|---|
| $M_E,M_C,B,g_0,c_D$ | (E), (C), (WF), (DG) (P1:270–274) | agree with E:10–13, C:87 |
| $\rho_w=2(M_E+1)/g_0$ | Step 1, P1:530 | $\frac n{(n+1)^2g_0}\cdot2N(M_E+1)\le\rho_w$ since $nN\le(n+1)^2$. OK |
| $\vartheta,\lambda$; two identities | P1:411–415; used at 537, 547 | recomputed: $1-\lambda\varkappa=\frac{2A+1-2A\varkappa}{2(2A+1)}=\frac\vartheta{2A+1}$; $\lambda(A+\frac12)-A=\frac{2A+1-2A\varkappa}{4\varkappa}=\frac\vartheta{2\varkappa}$. OK |
| $\Gamma=(4A+2)/\vartheta$ | Step 2, P1:537 | $1-\lambda_2\bar\varkappa_n\ge\vartheta/(4A+2)=1/\Gamma$ by (e). OK |
| $C_j=16\varkappa/\vartheta$ | Step 3, P1:552 | $C_j\vartheta/(4\varkappa)=4$. OK |
| $C_N=34+21A$ | (N2$'$), P1:502 | see §2.4 row 3. OK |
| $C_d=C_j+2$ | (E4$'$) P1:512; P1:590 | $\lvert S\rvert\log n\le(s_0+1)\log n+C_jt\le C_dt$. OK |
| $C_P=C_N(C_d+1)$, $C_x=C_N(C_d+2)/2$ | (E4$'$) P1:512–513 | $\lvert S\cup S_0\rvert\log n+t\le(C_d+2)t$. OK |
| $\Lambda=\max\{32C_x,8C_P,8B,48/\log2\}$ | Far, P1:571–573 | each of the four entries is used once (§2.4 rows 12–13). OK |
| $C_Q=C_P+2\sqrt{2C_x\Lambda}+\Lambda$ | Good, P1:581 | OK |
| $\bar b=0.04(M_E+1)$ | (E2$'$) P1:489 | $2b=0.02s_y^2\le0.04(M_E+1)$; hard-codes $b_0=0.01$. OK |
| $C_\beta'=\bar b+1+C_Q+29K^2$ | P1:582 | OK (uses $1/n\le\sqrt{t/n}$ and $t/n\le\sqrt{t/n}$) |
| $C_v=2(C_\beta'+6)$ | P1:588 | OK |
| $C_X=\max\{4(2C_d+4+C_P+\Lambda),C_v\}$ | P1:593–594 | first entry: **the line that produces it is not written** (§7, G5). OK once written |
| $C_\star=(C_X^2+K^2+C_X/2)^{1/2}$ | P1:616 | $C_X^2+\frac12(2K^2+C_X)$. OK |
| $C_5=16\cdot4^se^{\rho_w}$ | Step 5, P1:563 | $e^t\cdot2\cdot4^{s_0}e^t\cdot4e^{\rho_w}\cdot2e^{-4t}=16\cdot4^{s_0}e^{\rho_w}e^{-2t}$. OK |
| $M_{0\star}=\max\{16,(A+1)s,\log C_5\}$ | (2.1) | $(A+1)s$: P1:559, 575 and $s\log n\le t$; $\log C_5$: P1:563. **The entry $16$ is used by no step** (only $t\ge1$ is needed, and $\log C_5\ge\log16$). It is part of the signed $M_0$ and stays |
| $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$ | P1:623–629 | $5e^{-t}=5n^{-4c_HM}\le n^{-c_HM}$ as $n^{3c_HM}\ge10$. OK. The "$\max\{1,\cdot\}$" is idle ($C_\star^2M_{0\star}\ge16$) |

### 2.2 Condition → every place it is used

| Condition (P1:438–446) | Used at |
|---|---|
| (a) $n\ge e^8$ | only through $n\ge3$, $\log n\ge1$, and in §3 $n\ge5$, $\log n\ge2$. **Nothing in §2–§3 needs $\log n\ge8$** |
| (a) $n\ge2s$ | $S_0\in\Om^w$ (P1:99); (E0), (S1) |
| (a) $c_w\log n\ge s$ | $\bar m_n$ and $\Pi^w$ defined (P1:94–95) |
| (a) $q\ge1$, $s\le q$ | Lemma E3 ($q\ge1$); §1.2 ($s_0\le q$); (N2$'$) at $T=S_0$. Implied by $c_w\log n\ge s$ when $s\ge1$ |
| (b) $\delta_n\le\frac18$ | Lemma E3 hypothesis (P1:471); Lemma PR in (N2$'$), (E5$'$), (S4), (S5); $1-\delta_n-\delta_n^2\ge\frac34$ (P1:732) |
| (b) $\delta_nK\le1$ | (N2$'$) only (P1:501), hence also (S2) |
| (b) $640K^4(\log n)^2\le n$ | (N1$'$): $\tau\le1$ in Lemma B(b) (P1:472) |
| (c) $C_R\log n\le\sqrt n/(6\mathsf b^3)$ | Lemma SC(b) radius: (S) (P1:474), (G4$'$) (P1:718). Lemma SC(c) radius: P1:535, P1:809 |
| (c) $\bar\varkappa_n\le2$ | (N2$'$) P1:501; (E5$'$) P1:516; (S4) P1:750; (S5) P1:757 |
| (d) $\varepsilon_1+6C_Nt/N\le\frac12$ | (E2$'$), both bounds (P1:508–510) |
| (d) $\varepsilon_2\le\frac12$ | (E3$'$): $Q_S>0$ and $\varepsilon_3$ well defined (P1:490–491), hence Step 1 |
| (d) $\bar b+B+N(1+\varepsilon_1)\le2N$ | Far: $2b+Q_{S_0}\le2N$ (P1:572) |
| (d) $t\le8n/\Lambda$ | Far: $\frac n2\log2\ge3t$ (P1:573), as $8/\Lambda\le(\log2)/6$ |
| (d) $C_v\sqrt{t/n}\le1$ | Good: $\lvert\mathsf g\rvert\le6\sqrt{t/n}\le\frac12$ and $v\le2$ (P1:587–588) |
| (e) $\lambda_2\le1$ | Lemma SC(c) hypothesis (P1:536) |
| (e) $\lambda_2\bar\varkappa_n\le1-\vartheta/(4A+2)$ | Lemma SC(c) hypothesis and the factor $\Gamma^{j/2}$ (P1:536–537) |
| (e) $(1+\varepsilon_3)(\rho_w+\omega_n)\le2\rho_w$ | the factor $e^{\rho_w}$ (P1:538) |
| (f) both parts | Step 3: $e^{s_0}\tilde q\le n^{-\vartheta/(4\varkappa)}\le\frac12$ (P1:548) |

**Never used:** nothing, apart from the strength of $n\ge e^8$. **Redundant:** "$q\ge1$ and $s\le q$" when $s\ge1$.

### 2.3 $n_{\rm II}$ (P1:679–689): condition → use

| # | Condition | Used at |
|---|---|---|
| 1 | $n\ge n_{\rm I}$ ((a)–(c)) | Lemma 2.1 at $t=\log n$; Lemmas E3, SC, PR |
| 2 | $s+j_*\le q$ | (G4$'$) P1:717; (F$_\lambda$) P1:728; hence (S5), (U2), (U3) |
| 3 | $(Aj_*+j_*+2s+2)\log n\le(\log n)^2$ | **only** the radius of (G4$'$), P1:718. The text does not name it there, and the arithmetic is not written (§7, G3) |
| 4 | $\tilde\delta_n\le\frac12$ | (S2) P1:741; (S3) P1:746; $E_n\ge N/2$ P1:861 |
| 5 | $\delta''_n\le1$ | $E_n\le2N$ (P1:865) |
| 6 | $N\varphi_0^2\ge1$ | (U2)(i) (P1:843) |
| 7 | $\rho_n\le1$ | $e^{\rho_n}\le e$ (P1:815; $K_\varepsilon$ at P1:939) |
| 8 | $n\ge5$ | $\frac{n^2}{4(n+1)}\ge\frac n5$ (P1:867, needs $n\ge4$); $\log2+\frac12\log(n+1)\le\log n$ (P1:874, needs $n\ge5$). **Implied by #1** |
| 9 | $n/5\ge(c'/32)\log n$ | (U3): the minimum is $c'\log n/32$ (P1:875) |
| 10 | $(\bar\varkappa_n/\varkappa-1)\log n\le1$ | $\varsigma_n\le4/\log n$ (P1:800) |
| 11 | $\log n\ge2$ | $\varsigma_n\le2(\cdots)$ (P1:800). **Implied by #1** |
| 12 | $\lambda_n\ge\frac12$ | Lemma 3.3(b),(c) (P1:805–806, 817) |
| 13 | $\varepsilon^\flat_n\le0.1$ | $\frac12e^{1.2+0.1}\le e$ (P1:803–804) |
| 14 | $\max_{s_0}(1+\iota_n)4\varkappa C_*\le c'$ | (U3): $N_S\le\frac{c'}4\log n$ (P1:872) |
| 15 | $(1-\frac1n)c\ge c'$ | (U3): $\Delta_S\ge c'\log n$ (P1:871) |
| 16 | $C_{\mathfrak q}n^{-\vartheta}(\log n)^{\varkappa/2}\le\frac14$ | $\mathfrak q_n\le\frac12$ (P1:805–806); also gives $\rnk<1$ |
| 17 | $2^{1.5s}C_{\mathfrak q}^{\,j_*+1}(\log n)^{\varkappa j_*/2}n^{-\vartheta}\le1$ | Lemma 3.5 (P1:915–916) |

**Never used:** none. **Redundant:** #8 and #11 (implied by $n\ge n_{\rm I}\ge e^8$).

### 2.4 Converse: every inequality that needs a threshold → what supplies it

| # | Step (P1 line) | Inequality | Supplied by | Closes? |
|---|---|---|---|---|
| 1 | (N1$'$) 472 | $\tau=\sqrt{640K^4t/n}\le1$ | (b)$_3$, $t\le(\log n)^2$ | yes |
| 2 | (E1$'$) 500 | $25.3K^2\sqrt{nt}+2K^2t+1\le29K^2\sqrt{nt}$ | $\sqrt{640}=25.298$; $t\le\sqrt{nt}$ (as $t\le(\log n)^2\le n$); $1\le1.7K^2\sqrt{nt}$ (not written; trivial) | yes: $25.3+2+1.7=29$ |
| 2b | (E1$'$) 500 | $29K^2\sqrt{nt}\le N\varepsilon_1$ | $29n\le44N$, i.e. $n/N\le1.517$; $n\ge3$ | yes |
| 3 | (N2$'$) 501–502 | $1.7\cdot2\{\bar\varkappa_n(2d+3x_d)+2t\}\le C_N(d\log n+t)$ | $1+5\delta_n\le1.625\le1.7$ (b)$_1$; $\delta_n^2\cdot2K^2t\le2t$ (b)$_2$; $\bar\varkappa_n\le2$ (c)$_2$; then $3.4\{10d+6Ad\log n+8t\}=34d+20.4Ad\log n+27.2t$ and $34d\le34d\log n$, $20.4A\le21A$, $27.2\le34+21A$ | yes, with slack |
| 4 | (S) 474 | $48[q(A\log n+2)+(\log n)^2]\le C_R^2(\log n)^2$ | $A\log n+2\le(A+2)\log n$, $q\le(c_w+s)\log n$; then (c)$_1$ | yes |
| 5 | (S) 477 | $2\sum_{d\ge1}p^d\cdot3e^{-d\log p-d-t}\le4e^{-t}$ | $6/(e-1)=3.49$ | yes |
| 6 | (E2$'$) 507–510 | $s_0\log n\le t$; $\frac12\le s_y^2\le2M_E+2$ | (2.1) lower end; (d)$_1$; $\frac43\cdot1.5M_E=2M_E$ | yes |
| 7 | (E3$'$) 511 | $N(1-\varepsilon_1)-C_N(q\log n+t)\ge N(1-\varepsilon_2)$ | $n/N\le1.5$ | yes |
| 8 | (E5$'$) 515–516 | $2(2q+3q(A\log n+1)+3(\log n)^2)\le C_R^2(\log n)^2$; $2\sqrt2\le3$ | $10+6A\le48(A+2)$, $6\le48$; $\sqrt t\le\log n$ | yes |
| 9 | Step 2, 535–537 | $R_{0,j}^2\ge4j$; $R_{0,j}\le\sqrt n/(16\mathsf b)$; $\lambda_2\le1$; $\lambda_2\varkappa(R_{0,j})<1$ | $\bar\varkappa_n\ge1$; (c)$_1$ with $6\mathsf b^3\ge16\mathsf b$; (e)$_1$; (e)$_2$ | yes |
| 10 | Step 3, 548–552 | $e^{s_0}\tilde q\le\frac12$; $2n^{-\vartheta(j_1+1)/(4\varkappa)}\le2e^{-4t}$ | (f); $C_j\vartheta/(4\varkappa)=4$ | yes |
| 11 | Step 4–5, 559–563 | $A_n\le2\cdot4^{s_0}e^t$; $C_5e^{-2t}\le e^{-t}$ | $n^{(A+1)s_0}\le e^t$ and $(n+1)^{1/2}\le n$; $t\ge M_{0\star}\log n\ge\log C_5$ | yes |
| 12 | Far, 571 | $\lambda_S-2\sqrt{2C_x\lambda_S}-C_P-B\ge\lambda_S/4$ for $\lambda_S>\Lambda$ | $\Lambda\ge32C_x$ gives $2\sqrt{2C_x\lambda_S}\le\lambda_S/2$; $\Lambda\ge8C_P$, $\Lambda\ge8B$; also $B\le Bt$ (not written) | yes |
| 13 | Far, 572–575 | $2b+Q_{S_0}\le2N$; $\min\{\frac n2\log2,(\log2)\Lambda t/16\}\ge3t$; $2^{s_0+1}e^{-2t}\le e^{-t}$ | (d)$_3$; $\Lambda\ge48/\log2$ and (d)$_4$; $(s_0+1)\log2\le t$ (not written; from (2.1)) | yes |
| 14 | Good, 582–588 | $\lvert2\beta_S/n-1\rvert\le C_\beta'\sqrt{t/n}$; $0.02+2\sqrt{(n+0.02)t}+2t\le6\sqrt{nt}$; $6\sqrt{t/n}\le\frac12$ | $t\le n$; $5.03\le6$; (d)$_5$ with $C_v\ge12$ | yes |
| 15 | Good, 590 | $2\lvert S\rvert\log2+4t\le(2C_d+4)t$ | $\lvert S\rvert\log2\le\lvert S\rvert\log n\le C_dt$ | yes |
| 16 | Part I(i), 624–629 | $M_{0\star}\log n\le t\le(\log n)^2$; $10n^{-4c_HM}\le n^{-c_HM}$ | $M\ge M_0$; $n\ge e^{M/C_\star^2}$; $n\ge10^{1/(3c_H)}$ | yes |
| 17 | (G4$'$) 718 | $48(s_0+x_G)\le C_R^2(\log n)^2$ | $n_{\rm II}$ #3: $s_0+x_G\le\{Aj_*+2s_0+\log(j_*+1)+1\}\log n\le(Aj_*+j_*+2s+2)\log n\le(\log n)^2$, and $C_R^2\ge48$. **Not written** | yes |
| 18 | (S2)–(S3) 741–746 | $\lVert y_c\rVert^2\le4n(M_E+1)$; $N(1-\tilde\delta_n)\ge N/2$ | #4 | yes |
| 19 | (S4) 749 | $2j+3x_j\le C_Aj\log n$ | $5+3A+3=8+3A$ | yes |
| 20 | (3.1), 863 | $n^3\le(n+1)^2(n-1)$ | $n^2-n-1\ge0$ | yes |
| 21 | Lemma 3.3(a), 809 | $\bar\varkappa_n\tau_j\ge4j$; radius $\le C_R\log n$ | $C_A\log n\ge4$; $2C_Aq\log n\le48(c_w+s)(A+2)(\log n)^2$ (**not written**); (c)$_1$ | yes |
| 22 | Lemma 3.3(b), 800–806 | $\varsigma_n\le4/\log n$; $e^{2\varkappa\log\log n/\log n}\le e^{1.2}$; $\frac12e^{1.3}\le e$; $\mathfrak q_n\le\frac12$ | #10, #11; $2\varkappa\cdot\max_u(\log u/u)\le3/e=1.104$ (any $n$); $1.835\le2.718$; #12, #16 | yes |
| 23 | (U2), 843–867 | $\frac{2n+1}{(n+1)^2}\le\frac2{n+1}$; $E_n\le2N$; $\frac{n^2}{8(n^2-1)}\ge\frac18$; $\frac{n^2}{4(n+1)}\ge\frac n5$ | #6; #5; —; $n\ge4$ | yes |
| 24 | (U3), 871–876 | $\Delta_S\ge c'\log n$; $N_S\le\frac14\Delta_S$; exponent $\le-2\log n$ | #15; #14; #9 and $c'/32>s_0(A+1)+2$ | yes |
| 25 | Lemma 3.5, 908–916 | $(2p)^{s_0}(n+1)^{s_0/2}\mathfrak q_n^{(j_*+1)/\lambda_n}\le\rnk$ | identity $(A+\frac12)\{\frac12-a(\varkappa-1)\}-(a+\frac12)\vartheta=\frac\varkappa2(A-a)$ (recomputed); #17 | yes |
| 26 | §3.5, 927–939 | $12/n\le\varepsilon/3$; $n^{-2}\le\rnk$ | $n\ge36/\varepsilon$; $\rnk\ge n^{-1/2}$. ("$\rnk\le1$" at P1:938 is not needed) | yes |

**Inequalities with no condition supplying them:** none. Three are supplied but unnamed at the point of use (rows
17, 21, and row 13's last inequality).

### 2.5 One real gap in the definition of the thresholds (uniformity in $p$)

$\delta_n=51L^2\sqrt{\{q\log(9p)+(\log n)^2+3\}/n}$ (P1:425) contains $p=p_n$. So conditions (b), (e) and, through
$\Delta_n,\omega_n,\Delta^{\rm s}_n,\varepsilon^\flat_n,\iota_n$, conditions #13 and #14 of $n_{\rm II}$ depend on the sequence
$(p_n)$, and "the least integer such that…" then depends on it too. This contradicts "$n_{\rm I}$ depends on the
constants of §2.1, on $L$ and on $c_w$" (P1:451–452), P1:688, and the reading of $n_0(M)$ in the statement (S4:271).
**Fix inside the route:** define $\delta_n$ with $\log(9n^A)$ in place of $\log(9p)$ (then $\delta_n(q,t)\le\delta_n$ still
holds for every $2\le p\le n^A$ and nothing else changes), or require each condition "for every $2\le p\le n^A$".
No named constant moves. Conditions (f), #16 and #17 are already free of $p$.

---

## 3. Line check of the good events

### 3.1 Lemma `A4:lem2.1`: $\P(\mathcal E_t^c)\le9e^{-t}$ for $1\le t\le(\log n)^2$ (P1:465–478)

| Part | Cited lemma and its hypotheses, checked at this point | Count | Verdict |
|---|---|---|---|
| (D) | Lemma E3: $n\ge3$, integer $q\ge1$ (a); A4 at the window ($n\ge n_c$); $\delta_n(q,t)\le\delta_n\le\frac18$ ((b)$_1$, needs $t\le(\log n)^2$) | $e^{-t}$ | OK |
| (N1$'$) | Lemma B(b) for $\varepsilon$: $\E\varepsilon^2=1$ (P0), $c=K\ge1$ (R1), i.i.d. (A9$''$), $\tau\le1$ ((b)$_3$). Lemma B(c), $\tau=K\sqrt{2t/n}$ | $2e^{-t}+2e^{-t}$ | OK |
| (S), first family | Lemma SC(b), block $u_T$, $\lvert T\rvert=d\le q$: A4, (R2) at the window; (R1), (P0); $x=x_d>0$; $R_0\le C_R\log n\le\sqrt n/(6\mathsf b^3)$ (row 4, (c)$_1$); $\varkappa(R_0)\le\bar\varkappa_n$; Remark SC(1) | $\le p^d$ sets, $3e^{-x_d}$ each | OK |
| (S), second family | same, block $u_{S_0\cup J\mid S_0}$ of dimension $j$ in the set $S_0\cup J$, $\lvert S_0\cup J\rvert\le s+\bar m_n\le q$ (§0.3) | $\le p^j$ sets | OK |
| Total | $1+4+\frac6{e-1}\le9$ | | **OK** |

The lower end of (2.1) is indeed not used. Lemma SC(b) uses $\varkappa\ge1$ three times without saying so (P1:334,
336, 340).

### 3.2 Lemma `A4:lem2.2`, on $\mathcal E_t$ (P1:480–519)

| Item | Hypotheses checked | Needs | Verdict |
|---|---|---|---|
| (E0) | `lem:B-des`(i),(iii),(iv),(v): i.i.d. rows, $2\le p\le n^A$, $n\ge3$; A5 at the window; $s_0\le q$; A6; $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$ by Lemma E3(ii) (recomputed: $\mathcal E_1$ from $[1-\delta-\delta^2,\frac32(1+\delta)]\subseteq[\frac12,2]$; $\mathcal E_2$ from $1-2\delta\ge\frac12$; $\mathcal E_0$ from $n(1+\delta)\le2(n-1)$). $S_0\in\Om^w$ from $n\ge2s$ | $1\le t\le(\log n)^2$ | OK |
| (E1$'$) | (0.1), (N1$'$); rows 2, 2b | same | OK |
| (N2$'$) | Lemma PR, second display, $\mathsf D=T$, $\lvert T\rvert\le q$, $\delta=\delta_n\le\frac18$; (S) first family; row 3 | same | OK |
| (N3$'$) | deterministic; $0\preceq I-M_S\preceq I$. The restriction $\lvert S\cup S_0\rvert\le q$ is not needed for (N3$'$) itself | none | OK |
| (E2$'$) | (N3$'$) at $S=\emptyset$, (N2$'$) at $T=S_0$ ($1\le s_0\le q$; trivial if $s_0=0$); row 6 | (2.1) and (d)$_1$ | OK |
| (E3$'$) | (D1), (0.1), (E1$'$), (N2$'$) with $\lvert S\rvert\le q$; row 7 | only $1\le t\le(\log n)^2$ for the inequality; (d)$_2$ for positivity. **The lemma does not list it among the items valid for all such $t$, and §3 re-derives it** (§5) | OK |
| (E4$'$) | $\lvert S\cup S_0\rvert\le\bar m_n+s_0\le q$; (N2$'$), (N3$'$) | (2.1) lower end | OK |
| (E5$'$) | Lemma PR with $(\mathsf A,\mathsf D)=(S_0,S_0\cup J)$, $J\ne\emptyset$, $\lvert\mathsf D\rvert\le q$, $\delta_n\le\frac18$; (S) both families; (N1$'$); row 8; $1+5\delta_n\le2$ | $1\le t\le(\log n)^2$ | OK |

### 3.3 Lemma `A4:lem3.1`: $\P(\mathcal G_n^c)\le12/n$ and (S1)–(S6) (P1:699–766)

| Item | Hypotheses checked | Verdict |
|---|---|---|
| Probability | Lemma 2.1 at $t=\log n\in[1,(\log n)^2]$: $9/n$. (G4$'$): block $u_{S'\mid S}$ of dimension $\lvert J(S)\rvert\le s_0$ in $S'$, $\lvert S'\rvert\le s_0+j_*\le q$ (#2); Lemma SC(b) at $x=x_G$, radius by row 17 (#3) and (c)$_1$. Count: at most $(j_*+1)p^{j_*}$ sets $J'(S)$, fewer than $2^{s_0}$ sets $J(S)$; $3e^{-x_G}(j_*+1)p^{j_*}2^{s_0}=3/n$ | OK (row 17 to be written) |
| (S1) | as (E0). (F$_\lambda$): Lemma E3 displays for $w$ supported on $T$, $\lvert T\rvert\le q$; $1-\delta_n-\delta_n^2\ge0.859$; A7$'^\varkappa$(a) on the window $j_*=\jzk$; $\hat s_j^2\le2\operatorname{Var}(x_j)$; $\frac{3n}8\ge\frac N4$; principal submatrix | OK. "(WF)" in (S1) is not used in §3 once the variant (P1:882–892) is cut |
| (S2) | (E1$'$), (N2$'$) at $t=\log n$; $\lVert y_c\rVert^2\le2nM_E+2N(1+\tilde\delta_n)$, #4 | OK |
| (S3) | (D1), (0.1), (S2); $\tilde\delta_n$ is exactly $\varepsilon_2$ at $t=\log n$ (§5) | OK |
| (S4) | row 19; Lemma PR with $(S_0,S_J)$; $\lVert\mathsf W_{S_0}\rVert^2\le\bar\varkappa_nC_As_0\log n\le2C_Aq\log n$; $2\sqrt2\le3$; $\sqrt j\le j$ | OK |
| (S5) | $2s_0+3x_G\le C_*\log n$ (uses $\log p\le A\log n$, $1,\log2\le\log n$); Lemma PR with $(S,S')$, $\lvert S\rvert\le q$ so (S) applies; $(\sqrt{\bar\varkappa_nC_*\log n}+\Delta^{\rm s}_n)^2\le\bar\varkappa_nC_*\log n\{1+\Delta^{\rm s}_n/\sqrt{C_*\log n}\}^2$ as $\bar\varkappa_n\ge1$ | OK |
| (S6) | $\frac12\cdot\frac14\cdot C_\beta^2\cdot\frac{\log(p\sqrt n)}{\log n}\ge\frac{C_\beta^2}{16}$ as $p\ge2$ | OK |

### 3.4 The four tools (recomputed; one line each)

- **Lemma B** (P1:177–200): OK. $1.21\cdot64=77.44\le80$; $\lambda=\tau/(2v)\le1/(2\mathsf c)$ iff $\tau\le20c^2$.
- **Nets** (P1:202–208): OK ($9^d$, $5^d$; factors $2$).
- **Lemma E3** (P1:224–263): OK. $51^2/2560=1.016$; $3e^{-3}=0.149$.
- **Lemma SC** (P1:283–351): OK. (a): $\frac{2}{1-1/4}=\frac83\le3$. (c): $R_1=4R_0\le\sqrt n/(4\mathsf b)$; $2^{3d/2}e^{-3R_0^2}\le e^{-2R_0^2}$ as $1.04d\le4d$. (b): $5e^{-2}=0.68$; the arithmetic at $\lambda_{\rm LM}$ gives exactly $-x$.
- **Lemma PR** (P1:364–389): OK. $\frac{2\delta}{1-2\delta}\le\frac83\delta$; $(1+3\delta)\delta\le2\delta$; $(1+5\delta)(1-2\delta)\ge1$ for $\delta\le0.3$.

---

## 4. The constant $193.9$

Definitions (P1:643–645): $\vartheta=\frac12-A(\varkappa-1)$, $j_*=\lceil(A+\frac12)s_0/\vartheta\rceil+1$,
$C_*(s_0,A,j_*)=2s_0+3[Aj_*+s_0+\log(j_*+1)+1]$.

At $s_0=5$, $A=2$, $\varkappa=1$: $\vartheta=\frac12$; $j_*=\lceil2.5\cdot5/0.5\rceil+1=25+1=26$;
$$C_*(5,2,26)=10+3\,[\,52+5+\log27+1\,]=184+3\log27=184+9.887511=193.887511 .$$

| Quoted value | Where | Recomputed | Agrees |
|---|---|---|---|
| $j_0(5)=26$; $C_{\rm fd}(5,2)=184+3\log27=193.887\ldots$ | E:237–238 | $193.887511$ | yes ($C_*$ of P1 and S4:51 is $C_{\rm fd}$ of C:166) |
| $4C_{\rm fd}=775.5500\ldots>544$; $C_{\rm sel}(5,2)=111.394\ldots$ | E:238–240 | $775.550042$; $32(15+2)=544$; $4\sqrt{775.550042}=111.394796$ | yes |
| "at $\varkappa=1$ it is $C_*(5,2)=193.9$" | R:155 | $193.89$ | yes |
| $\jzk=626$ at $\varkappa=1.24$ | R:153 | $\vartheta=0.02$; exactly $25/(1-0.96)=625$; $j_*=626$ | yes |
| "about $4.7\times10^3$" | R:154 | $C_*(5,2,626)=10+3[1252+5+\log627+1]=3803.3228$; $\times1.24=4716.12$ | yes |
| "about $240$" (window $j_0$, same $\varkappa$) | R:155 | $1.24\times193.8875=240.42$ | yes |
| $C_{\rm sel}(1,1)=32\sqrt2\approx45.25$, $C_{\rm sel}(10,1)\approx106.1$ | S4:57 | $45.2548$, $106.132$ | yes |

Note for the rewrite: at $\varkappa=1.24$ the ratio is an exact integer ($625$), so the ceiling must be evaluated in
exact arithmetic (in floating point $\vartheta=0.020000000000000018$). The auditable script is in §6 (eight lines,
run here; output as in its comments); the exact-ratio form is $j_*=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$ with rational inputs.

---

## 5. Overlap between the two good events

### 5.1 Exact comparison

| Lemma 3.1 | Lemma 2.2 at $t=\log n$ | Exact? |
|---|---|---|
| (S1): $p_{\rm ret}=p$, $S_0\in\Om^w$, (WF), (DG), (E) | (E0) | identical (minus (C)); (S1) adds $\theta^{*2}_j\ge(b_j^{\Cc})^2/2$ and (F$_\lambda$) |
| (S2), clause 1: $\lvert\lVert e\rVert^2-N\rvert\le29K^2\sqrt{n\log n}$ | (E1$'$) | **identical** |
| (S2), clause 2: $\lVert P_Te\rVert^2\le C_N(\lvert T\rvert+1)\log n$ | (N2$'$) | **identical** |
| (S2), clause 3: $\lVert y_c\rVert^2\le4n(M_E+1)$, $b\le6b_0(M_E+1)$ | (E2$'$) upper: $s_y^2\le2(M_E+1)$ | **not the same.** (E2$'$) is sharper but needs $s_0\log n\le t$ and (d)$_1$, which fail at $t=\log n$ for $s_0\ge2$; (S2) uses the cruder $\lVert y_c\rVert^2\le2\lVert\mu\rVert^2+2\lVert e\rVert^2$ |
| (S3), clause 1: $Q_S\ge N(1-\tilde\delta_n)$ | (E3$'$) | **identical**: $\varepsilon_2\big\rvert_{t=\log n}=44K^2\sqrt{\log n/n}+1.5C_N(q\log n+\log n)/n=\tilde\delta_n$. The proof at P1:744–745 repeats P1:511 |
| (S3), clause 2: $s_y^2\ge\frac12$ | (E2$'$) lower | same fact, different derivation ((S3): $\lVert y_c\rVert^2\ge Q_{S_0}$; (E2$'$): cross term) |
| (S4), clause 1: $\lVert\mathsf W_J\rVert^2\le\bar\varkappa_n\tau_j$ | (S) plus $2j+3x_j\le C_Aj\log n$ | new arithmetic only ((E5$'$) uses the cruder radius $C_R\log n$) |
| (S4), clause 2: $\chi^2_J\le(1+5\delta_n)\lVert\mathsf W_J\rVert^2+j\,\omega^{\rm s}_n$ | (E5$'$): same with $\omega_n$ | same step (Lemma PR on $(S_0,S_J)$), different error sequence. $\Delta^{\rm s}_n\le\Delta_n$ and $\omega^{\rm s}_n\le\omega_n$ always; $\omega_n\le j\,\omega_n$; so (E5$'$) implies (S4) clause 2 with $\omega_n$ in place of $\omega^{\rm s}_n$ |
| $\upsilon_n$ | $1+\varepsilon_3$ | $\upsilon_n=\frac n{n+1}(1+\varepsilon_3)\big\rvert_{t=\log n}$: §3 keeps the factor $\frac n{n+1}$ of (D10), §2.4 drops it |
| (S5), (S6), (G4$'$) | none | §3 only |

So the orchestrator's reading is right for (S2) clauses 1–2 and (S3) clause 1 (exactly), and for (S4) clause 2 (same
step, other sequence). It is **not** right for (S2) clause 3 and (S3) clause 2, which are not (E2$'$).

### 5.2 A single "good event at level $t$" lemma, with the events and the decomposition unchanged

> **Lemma G.** Let $n\ge\max\{n_{\rm I},n_c\}$ and $1\le t\le(\log n)^2$, and let $\mathcal E_t$ be the event of §2.3. Then
> $\P(\mathcal E_t^c)\le9e^{-t}$, and on $\mathcal E_t$:
> (G0) = (E0), and $\theta^{*2}_j\ge(b^{\Cc}_j)^2/2$;
> (G1) = (E1$'$); (G2) = (N2$'$); (G3) = (N3$'$);
> (G4) $Q_S\ge N(1-\varepsilon_2(t))$ for $S\supseteq S_0$, $\lvert S\rvert\le q$; and if $\varepsilon_2(t)\le\frac12$: $s_y^2\ge\frac12$ (from
> $\lVert y_c\rVert^2\ge Q_{S_0}$) and $\lVert y_c\rVert^2\le4n(M_E+1)$;
> (G5) = (E5$'$).
> *If moreover $t$ satisfies (2.1)* (with (d)): (E2$'$) upper, $s_y^2\le2(M_E+1)$; and (E4$'$).

Then §2 uses Lemma G on (2.1). §3 sets $\mathcal G_n:=\mathcal E_{\log n}\cap$(G4$'$) exactly as now, and Lemma 3.1 keeps only
what is new: the $3/n$ of (G4$'$), (F$_\lambda$), (S4) clause 1, (S5), (S6) and $b\le6b_0(M_E+1)$.

What changes, in two tiers:

| Tier | Change | Named constants ($c_H$, $M_0$, $C_{\rm sel}$, $C_*$, $j_*$, $\rnk$) | Intermediate sequences | Thresholds |
|---|---|---|---|---|
| 1 | (S1) first sentence, (S2) clauses 1–2, (S3) become citations of Lemma G at $t=\log n$; $\tilde\delta_n$ becomes the name of $\varepsilon_2(\log n)$; the lower bound of (E2$'$) is taken from (G4) | none | none | none ((d)$_2$ replaces the use of (d)$_1$ for the lower bound; (d)$_1$ stays for the upper bound) |
| 2 | (S4) clause 2 and the additive term of (S5) use (G5) and $\Delta_n$: drop $\Delta^{\rm s}_n$, $\omega^{\rm s}_n$; set $\varepsilon^\flat_n:=\varepsilon'_n\bar\varkappa_nC_A\log n/2+\upsilon_n\omega_n/2$ and $1+\iota_n:=(1+5\delta_n)(\bar\varkappa_n/\varkappa)\{1+\Delta_n/\sqrt{C_*\log n}\}^2$ | none | $\varepsilon^\flat_n$, $\iota_n$ become larger; both still tend to $0$ ($\omega_n=O((\log n)^3/\sqrt n)$, $\Delta_n/\sqrt{\log n}=O((\log n)^{3/2}/\sqrt n)$) | the *value* of $n_{\rm II}$ can increase (conditions #13, #14); its list is unchanged |

Tier 1 changes nothing that is named anywhere. Tier 2 changes the value of a threshold that the statement does not
display; whether that is inside the owner rule is for the orchestrator. Not available: replacing (S2) clause 3 by
(E2$'$), or (E2$'$) by (S2) clause 3. The second would move $\bar b$ and $\rho_w$, hence $C_\star$, $c_H$ and $M_0$.

**Saving.** Tier 1: about 7–9 tex lines (P1:723 first sentence, 740, 744–745, part of 662 and of 705–707). Tier 2:
about 6–8 more (P1:665–666, 749–752 in part, the $\Delta^{\rm s}_n$ clause of 671–672). Total about 13–17 of 961 lines.
The overlap is real but small, because Lemma 3.1 already cites §2.3 for its event.

---

## 6. Auditable computation for §4 (for the appendix or the handoff)

```python
import math
from fractions import Fraction as F
def jstar(s0, A, kap):            # kap as a string, e.g. "1.24"
    return math.ceil((2*F(A)+1)*s0 / (1-2*F(A)*(F(kap)-1))) + 1
def Cstar(s0, A, j): return 2*s0 + 3*(A*j + s0 + math.log(j+1) + 1)
print(jstar(5,2,"1"), Cstar(5,2,26))                  # 26  193.887510598013
print(jstar(5,2,"1.24"), 1.24*Cstar(5,2,626))         # 626 4716.120321131154
print(1.24*Cstar(5,2,26), 4*math.sqrt(4*Cstar(5,2,26)))  # 240.42...  111.39479645958707
```

---

## 7. Other findings in §0–§3 (location, issue, fix inside the same route)

**Gaps of explicitness (G1–G9).** None changes a statement or a constant.

| # | Location | Issue | Fix |
|---|---|---|---|
| G1 | P1:425, 434–453, 680–689 | thresholds depend on the sequence $p_n$ through $\delta_n$ (§2.5) | $\log(9n^A)$ in $\delta_n$, or "for every $2\le p\le n^A$" |
| G2 | P1:592–594 | the line giving $\lVert\hat\mu-\mu\rVert^2\le C_Xt$ is missing | add: $\lVert\hat\mu-\mu\rVert^2\le2\lVert X_{c,S}(\theta-\hat\theta_S)\rVert^2+2\lVert M_Sy_c-\mu_c\rVert^2\le2v(2C_d+4)t+4(C_P+\Lambda)t\le C_Xt$, by $v\le2$ and $\lVert X_S\theta-\mu\rVert=\lVert X_{c,S}\theta-\mu_c\rVert$ |
| G3 | P1:718 | radius of (G4$'$): supplier ($n_{\rm II}$ #3) not named, arithmetic not written | row 17 of §2.4 |
| G4 | P1:809 | "the radius is at most $C_R\log n$" not shown | row 21 of §2.4 |
| G5 | P1:574–575 | which claims of (D3) are used ($\sum w=1$ and $1/w(s_0)\le2(2p)^{s_0}$), and $2^{s_0+1}\le e^t$ | name them; one clause |
| G6 | P1:334–340, 403, 451 | $\varkappa\ge1$ used silently (Lemma SC(b) three times; "$\lambda\le\lambda\varkappa$"); $K\ge1$ in Lemma B at $c=K$ | one sentence in "Symbols": $\varkappa\ge1$ (R2), $K\ge1$ (R1) |
| G7 | P1:72, 149 | the conditional laws on the response scale are `lem:B-score`(**h**), not (g); the passage from $\R^n$ to contrast coordinates is not stated | cite (h); one sentence in §0.2 (§1.1, remark 1) |
| G8 | P1:267 | "(iv)$'$" does not exist in `lem:B-des` | "(iv)" |
| G9 | P1:780 | Lemma 3.2 uses eq. (3.1), which is displayed later, at P1:862, inside (U2) | move (3.1) to Lemma 3.1 (it uses only $\nu\le n$ and (S2)) |

**Dead or duplicated text (savings inside the route).**

| # | Location | What | Lines |
|---|---|---|---|
| R1 | P1:882–892 | "Variant (a cross-check, not used by the proof)"; contains marker P1:890 | 11 |
| R2 | P1:824–827 | Lemma `A4:cor3.4` is cited by nothing: §3.5 (P1:936) uses Lemma 3.3(b),(c) directly | 4 |
| R3 | P1:832–833 | (U1) restates (D11) | 2 |
| R4 | P1:737–738 | "(An alternative form of the same step…)" | 2 |
| R5 | P1:353–359 | Remark SC, items (3), (4), (5): not used by any step ((1), (2) are used) | 4 |
| R6 | P1:390, 606, 619–620, 820–822, 878–880, 919–922 | commentary inside proofs (charter §3.1 lists it as off-path) | about 14 |
| R7 | P1:187–198 | Lemma B(b) at its stated constant $640$ follows in two lines from `lem:B-aux-subg`(iv) (I:25–27): Chernoff at $\lambda=\tau/(32c^4)\le1/(4c^2)$ gives $e^{-n\tau^2/(64c^4)}$. **Shared item**: only through the manager, and only if T1 keeps that lemma. Lemma B(a) stays (it is used at P1:310). List as an option | about 5 |
| R8 | P1:396, 637, 835, 868 | four "port" markers that point to nothing missing: every step they name is written out and was checked here | markers only |
| R9 | P1:725–726, 760 | pointers to `lem:B-floor`(iii),(vi): the two computations are written out in full, so the planned redirect of `lem:B-floor` (charter §2.2) does **not** break a Cor 2G step; the pointers can go | 2 |

**Minor.**

- P1:408: the entry $16$ of $M_{0\star}$ is idle (§2.1). P1:438: $e^8$ is stronger than anything used. P1:683–684:
  "$n\ge5$" and "$\log n\ge2$" are implied by $n\ge n_{\rm I}$. All three are harmless; the first is part of a named
  constant and must stay.
- $b_0$ is numeric in §2 ($\bar b=0.04(M_E+1)$, $\nu=0.01+n/2$) and symbolic in §3 ($6b_0(M_E+1)$, $(12b_0+8)$,
  P1:663, 706). Pick one.
- Notation: $\mathcal E_t$ (level $t\ge1$) collides with $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),\mathcal E_3(q,t)$; $c$ is the Lemma B
  constant, the window, $C_\beta^2/16$ and a vector (P1:729 says so); $v$ is $160c^4$ at P1:193 and the posterior
  variance; $\lambda$ is generic in Lemma SC and fixed in §2.1.
- P1:486–488: the size restriction in (N3$'$) is not needed. P1:938: "$\rnk\le1$" is not needed.
- P1:702: "(WF)" in (S1) has no use in §3 after R1.

**Marker count.** P1 has 11 open markers: 117, 124, 130, 155, 156 (§0.4), 267 (§1.2), 396, 637, 835, 868, 890. P2
has one more that touches Part I material (P2:708) and three "import" marks of (D1), (D4), (D5) at P2:710–713, which
the merged (D5) of §1.3(c) serves at $g=N/2$.

---

## 8. Summary (15 lines)

1. **Errors:** none found in §0–§3. Every display of (D1)–(D11), Lemmas B, E3, SC, PR, 2.1, 2.2, 3.1–3.5 and §2.4–§2.8, §3.5 was recomputed.
2. **Probabilities:** Lemma 2.1 gives $9e^{-t}$ ($1+4+6/(e-1)$) and Lemma 3.1 gives $12/n$; all hypotheses of Lemmas SC(b),(c), E3, PR hold at each use (radii, $\delta_n\le\frac18$, windows $\le q$, counts).
3. **Numeric steps:** all close ($25.3+2+1.7=29$; $3.4\{10d+6Ad\log n+8t\}\le(34+21A)(d\log n+t)$; $C_5e^{-2t}\le e^{-t}$ from $M_{0\star}\ge\log C_5$; the chain to $C_\star$; the 17 conditions of $n_{\rm II}$).
4. **Constant:** $C_*(5,2,26)=184+3\log27=193.8875$; agrees with `A0e_design.tex`:238 and `B2_result_remarks.tex`:155; $\jzk=626$, $4716$ and $240.4$ at $\varkappa=1.24$ also agree. An 8-line script is in §6.
5. **TODO closures (§1.3):** (D1) two lines by eigenvalues (the stated form of `lem:B-score`(f) is too weak for eq. (3.1), so the exact form must stay); $\sum_Sw=1$ one line from the Beta integral of S2:131; (D5) two lines from (D1); chi-square bound one line (Chernoff at $\frac14$); lower Gamma tail one line.
6. **Upper Gamma tail:** it is the display of P1:343–348 at $d=2\nu$ (that arithmetic holds for real $d$), so it costs no new proof. A published form exists (Boucheron–Lugosi–Massart 2013, §2.4), but its Gamma example was not read in the book; the in-house lines are the safer closure.
7. **Marker P1:267:** nothing to reconcile, $g_0=c_\psi/8$ is the same constant in C:87 and `lem:B-des`(iii) gives $c_\psi/4\ge g_0$; "(iv)$'$" must read "(iv)".
8. **(D5)/(D10):** can be one item, but only if the upper half carries the floor on the *smaller* set; as (D5) is now stated it would not cover the uses of (D10) at P1:529 and P1:777.
9. **Unused:** (D7) third claim (never used, cut); (D5) upper half within Part I (used in P2:710); Lemma `A4:cor3.4` (cited by nothing); the entry $16$ of $M_{0\star}$ and the strength of $n\ge e^8$ (idle but harmless).
10. **Gap G1 (the only one of substance):** the thresholds $n_{\rm I}$, $n_{\rm II}$ depend on the sequence $p_n$ through $\delta_n$; fix by $\log(9n^A)$ in $\delta_n$. No named constant moves.
11. **Gaps G2–G9:** one missing line for $C_X$ (P1:592), two radius arithmetics not written (P1:718, 809), $\varkappa\ge1$ used silently, `lem:B-score`(h) cited as (g), a forward reference to (3.1).
12. **Overlap of the good events:** (S2) clauses 1–2 and (S3) clause 1 are exactly (E1$'$), (N2$'$), (E3$'$) at $t=\log n$, with $\tilde\delta_n=\varepsilon_2(\log n)$; (S4) clause 2 is (E5$'$) with another error sequence; (S2) clause 3 and (S3) clause 2 are **not** (E2$'$).
13. **Single level-$t$ lemma (§5.2):** tier 1 changes nothing and saves 7–9 lines; tier 2 drops $\Delta^{\rm s}_n$, $\omega^{\rm s}_n$, changes $\varepsilon^\flat_n$, $\iota_n$ and the value of $n_{\rm II}$ only, and saves 6–8 more. No named constant changes in either.
14. **Other savings found:** about 39 lines of off-path or duplicated text in §1–§3 (R1–R6, R9), about 4 from merging (D5)/(D10), and an optional 5 from proving Lemma B(b) from `lem:B-aux-subg`(iv) (shared item, manager first).
15. **Redirect check:** the planned redirect of `lem:B-floor` does not break Part I; both of its computations are written out in §3.2.
