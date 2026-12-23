# O3 audit: THM2 Parts A (Lemmas A.1–A.7) and B (Lemmas B.1–B.5)

O3 (Opus 5.5, Team T2), CP-A phase, 2026-12-08. Sources read in full: `short/t2/TEAM_RULES.md`, `short/BRIEF.md`,
`t2/THM2.md` (932 lines). Read for overlap: `appendix/A2_thm2.tex` (Parts A, B = tex l.43–388), `A0c_tools.tex`,
`A0d_cited.tex`, `A0e_design.tex`, `A0i_cited_proofs.tex` (l.1–330, 1087–1109), `t1/THM1.md` (§C.1), `t3/THM3.md`
(l.355–380), `Lean/CP1_thm2.md`, `Lean/PAPER_DELTA_thm2.md`, `short/t2/audit/A1_itemgraph_auto.md`.

**Owner rule (relayed by the lead, overrides the brief):** same proof, only shorter. Every row carries a class:
SAME-PROOF (kind: *cut tangent* / *remove duplicate* / *inline single-use* / *compress bookkeeping* / *tighten writing*),
CITATION-EXACT, or OWNER OPTION (route change, or a citation that is not exact). The ranked list (§7) uses only the first
two classes. Owner options are listed in §6, briefly. The citation table is §5 and the §A.1 / Thm 1 overlap table is §4.

Line numbers are THM2.md unless marked "tex". The tex Parts A–B mirror THM2.md sentence by sentence (spot-checked:
headers, B.1, B.3, B.5); a saving in THM2.md lines carries over at about 1.3 tex lines per md line.

**Current length.** Part A = l.171–280 = **110 lines** (A.1 13, A.2 14, A.3 7, A.4 27, A.5 18, A.6 13, A.7 9).
Part B = l.281–431 = **151 lines** (intro 3, B.1 12, B.2 12, B.3 40, B.4 7, B.5 69 + 2-line remark).
Together **261 md lines**, and tex l.43–388 = **346 tex lines** (≈ 6.5 of the 15 pp of §A.3).

---

## 1. Usage map: which items Parts C and D use

The map is a grep of THM2.md l.153–783 plus a read of each step. It also lists uses outside THM2, because those constrain renumbering.

| item | used downstream by | outside THM2 |
|---|---|---|
| A.1 (general $a,\mathsf A,Y$; min formula) | A.2 ($a=n$); C.2 eq. (C.2) ($a=N$, contrast coords); C.2 *Denominator* (min formula at $\theta=\theta^*_{S_0}$); A.4 setting | THM3 (I-1): the completing-square identity |
| A.2 (+ prior-agreement remark l.199–200) | A.3, A.7, (C.1); remark = Δ0 clause "Beta(1,p) mixture" (§6.2) | THM3 (I-2); tex label `A2:closedform` cited by `B_assumptions.tex:14` |
| A.3 (i), (ii) | Step 1 (i), Step 3 (ii) only | – |
| A.4(a) | definition of $Q$ via $\mathsf M$ (C setting, proofs of (b),(d)) | THM3 (I-3) |
| A.4(b) $0\preceq\mathsf M\preceq\frac n{n+1}P$ | C.4(b), C.5, C.7(b) | THM3 (I-3) |
| A.4(c) | C.4(c), C.5, C.7(b) | THM3 (I-3) |
| A.4(d) (matrix $\mathsf M_{\mathsf A}\preceq\mathsf M_{\mathsf A'}$) | **only its scalar consequence $Q_{\mathsf A'}\le Q_{\mathsf A}$**: A.7, C.5 ($t_S\ge t_{S_0}$), C.7(a),(b) | – |
| A.4(e): product, $D\le(n+1)^k$ | C.2 ($D_{S_0}\le(n+1)^{s_0}$) | THM3 (I-3) (product form only) |
| A.4(e): $D'/D\le(n+1)^j$ | A.7, C.7(a) | – |
| A.4(e): $D'/D\ge f(g)^j$ | C.5 (determinant factor) | – |
| l.235–236 "Applied to $\mathsf A=X_S$…" | nothing cites it (restatement of (a),(d),(e)) | – |
| A.5 ratio formula | A.7, proofs of (a)–(c) | – |
| A.5(a) | C.7(a) | – |
| A.5(b) | **only** the proof of A.5(d) | – |
| A.5(c) | C.6(b), always with $s_0\ge1$ (Part C fixes $s_0\ge1$); the $s_0=0$ case in its proof is unused | – |
| A.5(d) | B.5(iv), class def. (l.438), C.2, C.3 ($C_m$, l.553) | – |
| A.6 (1),(2),(3) + extension-by-zero note | Steps 5 (3), 6 (1),(2), note 5 (1) | THM3 (I-4) items 1, 2; THM5 note (1) |
| A.7 | **only** Step 8, note 3 | Lean: not formalised ("A.7 only for note 3 (not needed)", CP1_thm2 l.166) |
| B.1(i) | B.1(ii) proof; B.2 ($|\bar Z|$ tail) | – |
| B.1(ii) | B.1(iv) proof; B.3 one-direction moments | – |
| B.1(iii) $EY^2\le\kappa^2$ | **only** to derive $L\ge1$ in B.2, B.3, B.1(iv). But **A4 (L-04) already states "a fixed $L\ge1$"**: dead weight | – |
| B.1(iv) | B.2 only | – |
| B.2 (both halves of $\mathcal E_1$) | lower half: B.5(i) ($p_{\rm ret}=p$), (v); upper half: B.5(ii) ($|\theta^*_j|\le\sqrt2b_j$) and (B.1) ($\|\tilde u\|^2\ge\frac12\|u\|^2$). **Both halves are needed** | – |
| B.3 (incl. measurability) | B.5(o), (B.1), (vii) | – |
| B.4 | **only** B.5(ii) | – |
| B.5(o) | Step 4 ($n_{A,L}$), Step 8 note 3 | – |
| B.5(i)–(iv), (vi) | Step 2 (class membership), Step 3 ((vi): $J_n\subseteq J^{\rm samp}$) | – |
| B.5(v) | **only** B.5(vi) | – |
| B.5(vii) | Step 3, Step 4 (joint Borel $g_n$ for Fubini): needed | – |
| remark l.429–430 | Step 4 restates the dependence itself | – |

Upper-tail halves and two-sided bounds: every two-sided bound in Parts A and B is used on both sides. B.2: both halves,
see above. B.3: $\mathcal E_2$ is one-sided, but its net argument needs the one-direction *upper* tail, which bounds
$\beta$. A "lower tail only" proof of B.3 does not exist on this skeleton (§6, O-7). A.4(e): both ratio bounds are used.

---

## 2. Audit table

Saving = THM2.md lines (tex ≈ ×1.3). "Class" per the owner rule.

| id | tag | class | location | what | proposal | est. saving | risk / what must be re-checked |
|---|---|---|---|---|---|---|---|
| AB-1 | D | SAME-PROOF (remove duplicate) | B.1(iii) l.289, 294–295; "$L\ge1$" claims l.290 ("then $K\ge1$"), 302, 319 | $L\ge1$ is derived from $EY^2\le\kappa^2$, but A4 states $L\ge1$ | Delete B.1(iii), the "$K\ge1$" clause and both "$L\ge1$" derivations. State in the Part B intro: "$L\ge1$ is the constant of A4". | 3 | B.2, B.3 still use $L\ge1$ (e.g. $2e^{-n/8L^2}\le2e^{-n/8L^4}$; $\lambda\le1/(4L^2)$). It now comes from A4, which their applications already assume. The lemma hypotheses must say "$L\ge1$". |
| AB-2 | R | SAME-PROOF (remove duplicate estimate) | B.1(iv) l.289–290, 295–298; B.2 proof l.306–308 | B.1(iv) bounds the MGF of $Z^2-1$. This is the same computation as B.3 "One direction" (l.331–340) in the special case $a=0$, $u=e_j$ | Prove the one-direction bound once, as a short lemma before B.2 (moved verbatim from B.3), with upper threshold $\frac43$ instead of $2$: $P(n^{-1}\sum X_i^2\notin[\frac45,\frac43])\le2e^{-n/(6912L^4)}$. B.2 uses it at $a=0,u=e_j$, and B.3 uses it on the net. Derivation in §3.1. | 8 | Internal constant $c_1$ changes from $1/576$ to $1/6912$. It is not frozen and $c_2=10^{-5}\le c_1$ still holds. B.3's net constants also change: §3.1 checks them, and $c_2$ survives. The §A.1 copy (`prop:B-conc`) keeps $1/576$. If the paper keeps both copies, two values of $c_1$ appear (see AB-17). |
| AB-3 | L | SAME-PROOF (inline single-use) | B.4 l.354–360 | used only in B.5(ii) | Inline it as two sentences in B.5(ii): "$\operatorname{Var}(x^\top\beta^*)=w^\top\operatorname{Corr}(x_{S_0})w\ge\varphi^2\sum_{S_0}b_j^2$ (A7′(a) at $J=\emptyset$), so $b_j\le\sqrt{\bar\kappa}/\varphi$ by A6." | 5 | none. §3 "where each assumption enters" (l.150) must be updated. |
| AB-4 | L | SAME-PROOF (inline single-use) | B.5(v) l.378, 392 | used only in (vi) | Fold it into (vi): "On $\mathcal E_1$, $\theta^{*2}_j=\hat s_j^2\beta^{*2}_j\ge b_j^2/2$, so …" | 1 | none |
| AB-5 | R | SAME-PROOF (remove duplicate) | B.5(iv) l.411–415 and Part C l.553 | the bound $s_0+m^\sharp_n\le2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}\log n$ is derived twice | Add one line to A.5(d): "If $p\le n^A$ and $n\ge3$: $s_0+m^\sharp_n\le C_m\log n$, $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$." Then B.5(iv) needs only "$C_m(s_0)\le C_q$", checked coefficient by coefficient in one line, and C.3 cites A.5(d). | 3 (+1 in Part C) | Check $C_m\le C_q$: $(2s+1)\log2+sA+\frac s2+1\le2sA+4s+8$. Holds. The clipped form $\min\{p,\cdot\}\le q_n$ (l.416–417) must stay. |
| AB-6 | L | SAME-PROOF (compress bookkeeping) | B.5(iii) l.405–407 | size check $|T|\le q_n$ in 3 lines through $3.16(\dots)$ | "$s_0+j_0\le(2A+2)s+2\le\frac{2sA+4s+8}{\log2}\le C_q\log n$ (coefficientwise, $\log n\ge1$)." | 2 | arithmetic only. $1/\log2>1$ is used. |
| AB-7 | D | SAME-PROOF (cut tangent) | remark l.429–430 | repeats what Step 4 states (l.726) and what the proof shows | delete | 2 | Step 4 must keep its own dependence sentence (it does). |
| AB-8 | L | SAME-PROOF (tighten writing) | B.5(vii) l.382–383, 425–427 | measurability, 3 + 3 lines | one sentence in the statement and one in the proof (closed conditions, continuous maps on $\{p_{\rm ret}=p\}$, Borel threshold sets) | 3 | It must still give a jointly Borel $g_n$ in Step 4. Keep the words "finitely many closed conditions" from B.3. |
| AB-9 | D | SAME-PROOF (cut tangent) | A.5(c) l.241, 250–251 | the case $s_0=i=0$ and the factor 2 serve $s_0=0$, but Part C fixes $s_0\ge1$ | State (c) for $s_0\ge1$ only: $\le\binom{s_0+j}j2^{-j}\le(j+1)^{s_0}2^{-j}$, without the factor 2. | 1 | C.6(b) constant $2K_{s_0,j_1}$ can stay as written (it is an upper bound) or become $K_{s_0,j_1}$. Same as §A.1 `lem:B-aux-prior(b)`. |
| AB-10 | L | SAME-PROOF (inline single-use) | A.5(b) l.240, 248 | used only inside the proof of (d) | Move (b) into the proof of (d) as one clause. | 1 | none |
| AB-11 | D | SAME-PROOF (cut tangent) | l.235–236 | nothing cites the "Applied to $\mathsf A=X_S$" paragraph | delete. The applications cite A.4(a),(d),(e) directly. | 2 | grep confirms no citation. THM3 cites A.4 items, not this paragraph. |
| AB-12 | L | SAME-PROOF (inline single-use) | A.3 l.202–208 | a two-line corollary of A.2, used by Steps 1, 3 | Make it a remark after A.2 with the two facts ($\tilde y$ invariant under $y^r\mapsto(y^r-a\mathbf1)/\sigma$; standardising $X$ returns $X$). Steps 1 and 3 cite "the remark after A.2". | 3 | Renumbering: the A.4–A.7 labels shift unless "A.3" is kept as a remark label. **THM3 cites A.4 and A.6 by number** (l.358–373, 1039–1042). Keep the numbering or update THM3's (I-3), (I-4) pointers. |
| AB-13 | D/L | SAME-PROOF (cut tangent), **borderline** | B.3 *Reduction* l.324–329 (kernel $\mathcal N$, Moore–Penrose root) | degenerate $\Gamma_T$. But B.3 is applied only at $q=q_n$ and $n$ at which A5 holds on all $|T|\le q_n$ (Step 2, B.5 hypothesis), so $\lambda_{\min}(\Gamma_T)\ge c_\psi/n>0$ and $\Gamma^w=\operatorname{diag}(1,\Gamma_T)\succ0$ | Add the hypothesis "$\Gamma_T$ nonsingular for $|T|=q'$" to B.3. Drop the kernel paragraph and put $B:=(\Gamma^w)^{-1/2}\hat W(\Gamma^w)^{-1/2}$. | 5 | It adds A5 to B.3's hypotheses: the lemma role is the same, the hypothesis set is larger. Note 3 uses $P(\mathcal A_n)$ only at $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$, where A5 holds. **Lead decides whether this counts as SAME-PROOF.** The §A.1 copy keeps the general form. |
| AB-14 | T | CITATION-EXACT (number to verify) | B.3 *Net* l.342–344 | volume argument for a $\frac1{10}$-net of a unit sphere of dimension $r$, size $\le21^r$ | Cite Vershynin (2018), *HDP*, Cor. 4.2.13: $\mathcal N(S^{r-1},\varepsilon)\le(1+2/\varepsilon)^r$, net points in the set. At $\varepsilon=\frac1{10}$ this is $21^r$, the same constant. | 2 | NUMBER TO VERIFY (see §4). The net must lie on the sphere. Vershynin's Def. 4.2.1 puts net points in $K$ (TO VERIFY). The proof is currently self-contained. |
| AB-15 | T | CITATION-EXACT | C.1(a) l.473–481 (Part C, checked on request) | upper and lower $\chi^2$ tails = Laurent–Massart Lemma 1 with $a_i\equiv1$ | Cite LM (2000), Lemma 1. Keep the two one-line add-ons ($2\sqrt{dx}\le d+x$; stochastic monotonicity in $d$). | 3.5 (Part C) | Explicit constants are identical. §A.1 `lem:B-aux-chi` already cites it. Lean G-C1 proves its own Chernoff (no conflict). |
| AB-16 | L | SAME-PROOF (tighten writing) | A.4(d) l.216, 226–227 | matrix monotonicity is stated but only the scalar consequence is used | Keep the statement, or state it as scalar only. The existing two-line proof gives both. | 0–1 | THM3 does not use (d). **No new proof** (the 1-line proof from A.1's min formula would be a replacement proof: O-9). |
| AB-17 | R | SAME-PROOF (remove duplicate) — **paper only** | tex l.43–388 vs §A.1 | Parts A, B are re-proved verbatim or nearly verbatim in §A.1 (table §4): `lem:B-post`, `lem:B-score`, `lem:B-aux-det`, `lem:B-aux-prior`, `prop:B-cutoff`, `prop:B-lb`, `lem:B-aux-subg`, `prop:B-conc`(a),(c),(d), `lem:B-floor`, `lem:B-window`(a) | In `A2_thm2.tex`, replace these by pointers to the §A.1 labels. Keep only what §A.1 lacks in exact form: A.1 general (or rewire C.2 to `lem:B-aux-mix`, a Part C matter), A.4(b),(c) in the sharp $\frac n{n+1}$ form, and A.4(e)'s deterministic lower bound $f(g)^j$. | ≈ 270 tex lines (≈ 5 pp) | **Shared-tool matter: report only.** The §A.1 copies stay regardless (Thm 1, Cor 2G, Thm 3 use them; itemgraph: `lem:B-floor` direct C2G; `lem:B-post` direct T3, C2G; `prop:B-conc` direct T1). Under the brief's accounting the used §A.1 lemmas then count toward Thm 2's length: the paper total drops, Thm 2's counted length much less. THM2.md, which is self-contained by design, is unaffected unless HQ allows it to cite the paper appendix. |
| AB-18 | D | SAME-PROOF (cut tangent) — **conditional** | A.7 l.271–279 + Step 8 note 3 l.769–774 | used only by note 3, which is a signed note, not a clause of Thm 2 / Cor 1. Identical to §A.1 `prop:B-lb` (proof A0i l.1087–1109) | Paper: cite `prop:B-lb` (removes the duplicate). THM2.md: keep, unless HQ rules that note 3 may point to the paper's copy. | 9 md (+ ~4 of Step 8) | Note 3 is in the signed §1.4, so it needs a proof somewhere. Lean does not formalise it. |
| AB-19 | L | SAME-PROOF (compress bookkeeping) | B.2 proof l.305–311 after AB-2 | three tail events, then the arithmetic | with AB-2: "off $\{W\notin[\frac45,\frac43]\}\cup\{|\bar Z|\ge\frac12\}$: $n(W-\bar Z^2)\ge0.55n\ge\frac{n-1}2$ and $\le\frac43n\le2(n-1)$" | (inside AB-2) | n ≥ 3 |
| AB-20 | R | SAME-PROOF (tighten writing) | §3 l.147–151 ("where each assumption enters") | cites B.2, B.3, B.4, B.5 items. It duplicates the Part C/D "use of hypotheses" paragraphs | Update it after AB-1 to AB-5. Optionally merge it with l.683–687. | 0–3 | bookkeeping only |

Items examined and **kept** (needed, already minimal): A.1 (its generality in $a$ is used twice, with $a=n$ and $a=N$, plus
the min formula in C.2); A.2 and its prior-agreement remark (Δ0); A.4(a),(b),(c),(e) (THM3 imports them; the sharp
$\frac n{n+1}$ is what makes $\eta_n\|y_c\|^2=O(1/n)$ in C.5 and C.7); A.5(a),(d); A.6 with the extension-by-zero note;
B.1(i),(ii); B.2, both halves; B.3's one-direction bound, net and union bound; B.5(o),(i)–(iv),(vi),(vii); the hypothesis
$n\ge2s$; $n_B$.

---

## 3. Worked derivations for proposals that change mathematics

### 3.1 AB-2: one one-direction lemma serves both B.2 and B.3 (SAME-PROOF: duplicate estimate)

**Lemma B.1′ (one direction; this is B.3's "One direction", moved and reused).** Let $(a,u)$ with $u$ $q$-sparse,
$\sigma^2:=\operatorname{Var}(u^\top\zeta)$, $a^2+\sigma^2=1$, $X_i:=a+u^\top\zeta_i$, under A4 on $q$-sets with $L\ge1$. Then
$P(n^{-1}\sum_iX_i^2\notin[\frac45,\frac43])\le2e^{-n/(6912L^4)}$.

*Check (all from B.3 l.333–340, with only the upper threshold changed).* The moments are as in l.334–336:
$EX^4\le128L^4$ and $EX^{2k}/k!\le\frac32(8L^2)^k$ for $k\ge2$. The lower tail is unchanged:
$P(\bar{X^2}\le\frac45)\le e^{-n/(6400L^4)}$. Upper tail: $Ee^{\lambda X^2}\le e^{\lambda+192\lambda^2L^4}$ for $0\le\lambda\le1/(16L^2)$, so
$P(\bar{X^2}\ge\frac43)\le\exp(-\frac{\lambda n}3+192n\lambda^2L^4)$. At $\lambda=1/(1152L^4)$ (and $1152L^4\ge16L^2$) the
exponent is $-\frac n{3456L^4}+\frac{192n}{1152^2L^4}=-\frac n{3456L^4}+\frac n{6912L^4}=-\frac n{6912L^4}$. Since $6400<6912$,
the two tails sum to at most $2e^{-n/(6912L^4)}$.

**B.2 from B.1′.** Take $a=0$, $u=e_j$ ($\sigma=1$). Then $W_j\in[\frac45,\frac43]$ except with probability
$2e^{-n/(6912L^4)}$. B.1(i) gives $P(|\bar Z|\ge\frac12)\le2e^{-n/(8L^2)}\le2e^{-n/(6912L^4)}$. Off both events,
$n(W-\bar Z^2)\ge n(\frac45-\frac14)=0.55n\ge\frac{n-1}2$, and $n(W-\bar Z^2)\le\frac43n\le2(n-1)$ for $n\ge3$. So
$P(\mathcal E_1^c)\le4p\,e^{-c_1n/L^4}$ with **$c_1:=1/6912$**, and $\mathcal E_1$ is unchanged.

**B.3 with the new one-direction interval.** On the net, $\xi_0^\top B\xi_0\in[\frac45,\frac43]$. Then
$\beta\le\sqrt{4/3}+\beta/10$, so $\beta\le\frac{10}9\cdot1.15470=1.28300$, and
$\|\xi\|_B\ge\sqrt{0.8}-\beta/10=0.894427-0.128300=0.766127$, whose square is $0.58695\ge\frac12$. Union bound: the
one-direction failure is now $2e^{-n/(6912L^4)}$, so one needs $(\log2+2+2\log21)c_2\le1/6912$. Here
$(0.6931+2+6.0890)\cdot10^{-5}=8.78\times10^{-5}\le1.447\times10^{-4}$, so **$c_2=10^{-5}$ is unchanged**.

**Effect on Part D:** B.5(o) still reads $4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ (since $c_2\le c_1$). $n_{A,L}$ and
$n_E$ are unchanged. B.1(iv) (6 lines) and two lines of the B.2 proof go. **Saving ≈ 8 lines.** Status: algebra
checked by hand in this note; UNVERIFIED by a second reader.

### 3.2 AB-5: $C_m\le C_q$
$C_q-C_m=\frac{2sA+4s+8-(2s_0+1)\log2-s_0A-s_0/2-1}{\log2}\ge\frac{sA+(4-2\log2-\frac12)s+7-\log2}{\log2}>0$ for $s_0\le s$.
Hence $s_0+m^\sharp_n\le C_m\log n\le C_q\log n\le\lceil C_q\log n\rceil$. Then $|S_0\cup J|\le\min\{p,s_0+m^\sharp_n\}\le q_n$, as in l.415.

### 3.3 AB-6: $s_0+j_0\le C_q\log n$
$s_0+j_0\le(2A+2)s+2$, and $C_q\log n\ge C_q\log3>C_q=\frac{2sA+4s+8}{\log2}>2sA+2s+2$, coefficient by coefficient.

### 3.4 AB-13 (borderline): B.3 without the kernel step
If $\lambda_{\min}(\Gamma_T)>0$ for all $|T|=q'$, then $\Gamma^w=\operatorname{diag}(1,\Gamma_T)\succ0$ and $R=\mathbb R^{1+q'}$.
Put $B:=(\Gamma^w)^{-1/2}\hat W(\Gamma^w)^{-1/2}$ and $\xi=(\Gamma^w)^{1/2}v$. The rest of l.331–352 is verbatim, with $r=1+q'$. Under
the B.5 hypotheses, A5 at $n$ gives $\lambda_{\min}(\Gamma_T)\ge c_\psi/n>0$ for $1\le|T|\le q_n$. UNVERIFIED whether the
lead counts the added hypothesis as "same proof".

---

## 4. Overlap with §A.1 and Theorem 1

THM2 is self-contained. THM1.md proves none of these lemmas: it consumes department files through (I-1)–(I-7). Its design
event is [DES] §3 = paper `lem:B-des`/`prop:B-conc`, the same events $\mathcal E_1$, $\mathcal E_2(q)$, constants $c_1=1/576$,
$c_2=10^{-5}$, $n_B$ (THM1 l.215). In the paper, §A.1 holds every Part A/B lemma.

| THM2 item | §A.1 label (file:line) | same / stronger / weaker | which copy could go (report only) |
|---|---|---|---|
| A.1 (general $a$) | `lem:B-score`(g) conjugacy ($a=n$, A0c:48); `lem:B-aux-mix` (the $(n-1)$-dim mixture with IG(0.51), A0i:162) = THM2 (C.2); `lem:B-score`(c) min formula; `lem:B-aux-ridge`(a) | covered in pieces. No single general-$a$ lemma | A2 keeps A.1 unless Part C is rewired to `lem:B-aux-mix` (Part C auditor) |
| A.2 | `lem:B-score`(a) (+(g)) | same | A2 copy |
| A.2 remark (two prior descriptions) | `eq:score` / main text | same | A2 copy |
| A.3 | `lem:B-score`(e); `lem:B-scale`(a) | same (stronger: full posterior) | A2 copy |
| A.4(a) | `lem:B-score`(f) first clause | same | A2 copy |
| A.4(b) | `lem:B-score`(f): $\mathsf M\preceq P$ only; `lem:B-aux-ridge`(b) | **weaker** (no factor $\frac n{n+1}$) | keep A2's (Part C uses the sharp form). Unifying = O-6 |
| A.4(c) | `lem:B-score`(f): $I-\mathsf M\preceq(I-P)+\frac{1+1/g}{n+1}P$ | **weaker** | as above |
| A.4(d) | `lem:B-score`(c) (scalar $Q$ monotone) | same as what is used | A2 copy |
| A.4(e) product, $1\le D\le(n+1)^k$ | `lem:B-score`(b) | same | A2 copy |
| A.4(e) $D'/D\le(n+1)^j$ | `lem:B-aux-det`(b) | same | A2 copy |
| A.4(e) $D'/D\ge f(g)^j$ | `lem:B-score`(d) (one column, iterate); `prop:B-conc`(f)/`lem:B-des`(v)(DG) on the design event, $c_D(n+1)=(n+1)/(1+1/g_0)$: **the same number as C.5** | deterministic $j$-column form not stated | keep A2's, or cite `lem:B-score`(d) + a one-line induction |
| A.5 ratio, (a) | `eq:score`; `lem:B-aux-prior`(a) | same | A2 copy |
| A.5(c) | `lem:B-aux-prior`(b) ($s_0\ge1$, no factor 2) / `lem:B-aux-tail`(c) (factor 2) | stronger / same | A2 copy |
| A.5(d) | `def:B-msharp` with $m^\sharp_n:=m^\sharp_n(\frac12\log n)$ + `prop:B-cutoff` at $\varrho=\frac12\log n$: $n^{-(s_0+1)/2}e^{-\varrho}=n^{-(s_0+2)/2}$, **the same cutoff** | same | A2 copy |
| A.6 | `lem:B-post`(a),(b),(d) (+(c) extra) | same | A2 copy |
| A.7 | `prop:B-lb` (proof A0i:1087) | same | A2 copy (AB-18) |
| B.1 | `lem:B-aux-subg` (A0i:18) | **verbatim** | A2 copy |
| B.2 | `prop:B-conc`(a) (proof A0i:211) | **verbatim**, $c_1=1/576$ | A2 copy |
| B.3 | `prop:B-conc`(c) (proof A0i ~l.260–330) | same event, $c_2$, net; §A.1 uses seminorms instead of Moore–Penrose | A2 copy |
| B.4 | inside `lem:B-floor` Step 2 (A0e:144–151) | same | A2 copy |
| B.5 (o)–(vii) | `lem:B-floor` (A0e:102–259) with $M^{\rm sel}_E=2s^2\bar\kappa/\varphi^2$, $\varphi_0$, $g_0$, $c_\beta=C_\beta^2/16$, (H$_n$) | **same items, same constants** | A2 copy |
| $\lceil C_q\log n\rceil\le(C_q+1)\log n$ (B.5 hyp.) | `lem:B-window`(a) | same | A2 copy |
| $n_B$ | `prop:B-conc`(d) (same definition, variable $N$) | same | A2 copy |

Also out of my scope, but noted: §A.1 holds a **second complete proof route** of the selection result:
`thm:th-select`, `A0g_proof_S` (186 lines, no direct reference in the itemgraph), `prop:B-fd`/`prop:B-fd-exp`/`lem:B-aux-fd`
(≈ 250 lines), used by Cor 2G and Cor 3 through `lem:B-floor`. That is a paper-level redundancy for the manager.

**Lean (pointers only).** ThmS reuses Thm 1's design event (CP1_thm2 l.165–178: B.1–B.3 = `Probability/SubExp` 867,
`Design/B1` 282, `Design/B2` 823, `Design/LDes` 711, `LinAlg/Net` 272; B.4 replaced by Thm 1's $\mathcal E_0$, `Design/BR`).
AB-2 (new $c_1$) and AB-13 would be paper-only deltas. Lean need not change: it already proves the old constants, which
are stronger than needed. Add PAPER_DELTA rows if adopted.

---

## 5. Citation table

| candidate | source, number | hypotheses there | check against our setting | constants | class / saving |
|---|---|---|---|---|---|
| $\chi^2$ tails (C.1(a)) | Laurent & Massart (2000), *Ann. Statist.* 28(5), **Lemma 1** (page TO VERIFY, §4) | $Y_1..Y_D$ i.i.d. $N(0,1)$, $a_i\ge0$, $Z=\sum a_i(Y_i^2-1)$, $x>0$: $P(Z\ge2|a|_2\sqrt x+2|a|_\infty x)\le e^{-x}$, $P(Z\le-2|a|_2\sqrt x)\le e^{-x}$ | $\chi^2_d=\sum_{i\le d}Y_i^2$, $a_i=1$, $|a|_2=\sqrt d$, $|a|_\infty=1$: exactly C.1(a)'s two tails. ✓ (Every C.1(a) use has an integer $d\ge1$ and an exact $\chi^2$ law: G1, G2 via monotonicity, G3, G4, C.2.) | explicit, identical | **CITATION-EXACT**, ≈3.5 lines (Part C). §A.1 already cites it |
| covering number of a sphere (B.3 net) | Vershynin, *HDP* (2018), **Cor. 4.2.13** (NUMBER TO VERIFY); net def. **Def. 4.2.1** (TO VERIFY) | $\mathcal N(B^n_2,\varepsilon)\le(2/\varepsilon+1)^n$, "same for $S^{n-1}$" (TO VERIFY that the sphere clause is in the statement) | sphere of $R$ (dimension $r$) is isometric to $S^{r-1}$; $\varepsilon=\frac1{10}$ gives $21^r$; net points must lie on the sphere (needed: one-direction bound at unit $\xi_0$) | explicit, identical | **CITATION-EXACT** if the sphere clause is confirmed; ≈2 lines |
| operator norm on a net | Vershynin *HDP* Lemma 4.4.1 (TO VERIFY) | $\|A\|\le(1-\varepsilon)^{-1}\sup_{x\in\mathcal N}\|Ax\|$ | applied to $A=B^{1/2}$ gives l.346's $\beta\le\sqrt2/0.9$; the lower bound step is not in the lemma | explicit | exact for one line; **saving 0** → do not cite |
| Cauchy interlacing; Courant–Fischer; Loewner order reversed by inversion | Horn & Johnson, *Matrix Analysis*, 2nd ed. (2013): interlacing for principal submatrices **Thm 4.3.28 / Cor. 4.3.37 — NUMBER TO VERIFY**; Courant–Fischer Thm 4.2.6 (TO VERIFY); inverse order Cor. 7.7.4 (TO VERIFY) | Hermitian $A$, principal submatrix of order $m$; $A\succeq B\succ0\Rightarrow B^{-1}\succeq A^{-1}$ | used as stated in A.4(d),(e), C.4(c) | exact | CITATION-EXACT, **saving 0**: already "used without proof" in §8. Adds rigour bookkeeping only |
| sub-Gaussian tails and moments (B.1(i),(ii)) | Vershynin *HDP* Prop. 2.5.2 (TO VERIFY) | equivalence of properties up to **absolute constants** | A4 is an MGF bound with constant $L$ relative to the variance. The proposition's (v)⇒(i),(ii) loses absolute factors | absolute only | **OWNER OPTION** (not exact); saving ≤1 line → not worth it |
| Bernstein for sub-exponential sums (B.1(iv), B.2, B.3 one direction) | Vershynin *HDP* Thm 2.8.1 / Cor. 2.8.3; Lemma 2.7.6 ($\|X^2\|_{\psi_1}=\|X\|^2_{\psi_2}$); centring Exercise 2.7.10 (all TO VERIFY) | independent, mean-zero, sub-exponential | $X_i^2-1$: mean zero ✓, $\psi_1\le C(|a|+CL\sigma)^2$ needs the MGF→$\psi_2$ conversion | absolute only | **OWNER OPTION**; ≈ −10 lines, $c_1,c_2$ become absolute constants. $C_E$, $n_E$ stay functions of $(s,A,L,\dots)$ |
| sample covariance of sub-Gaussian vectors (all of B.1–B.3) | Wainwright (2019) *HDS* **Thm 6.5** (NUMBER TO VERIFY; I recall eq. (6.12): $\|\hat\Sigma-\Sigma\|_2/\sigma^2\le c_1(\sqrt{d/n}+d/n)+\delta$ w.p. $\ge1-c_2e^{-c_3n\min(\delta,\delta^2)}$) | i.i.d., **zero-mean**, $\sigma$-sub-Gaussian vectors | whitened $\eta=\Gamma_T^{-1/2}\zeta_T$ is exactly $L$-sub-Gaussian by A4 ✓. The intercept coordinate is not zero-mean. Fix with independent signs $\epsilon_i$: $\epsilon_i(1,\eta_i)$ is zero-mean, isotropic and $L$-sub-Gaussian, since $E\cosh(\lambda(v_1+v^\top\eta))\le e^{\lambda^2(v_1^2+L^2\|v\|^2)/2}$, and $\hat W$ is unchanged. Needs $\Gamma_T\succ0$ (A5) | absolute only | **OWNER OPTION / route change**; replaces ≈64 lines by ≈12 |
| two-sided sub-Gaussian matrices | Vershynin *HDP* Thm 4.6.1, eq. (4.22) (TO VERIFY) | independent, mean-zero, isotropic, sub-Gaussian rows | as above (sign trick, whitening, MGF→$\psi_2$) | absolute only | **OWNER OPTION** (same as above) |
| NIG conjugacy (A.1, A.2) | textbook marginal likelihood (e.g. Bernardo & Smith 1994; O'Hagan & Forster; NUMBER TO VERIFY) | conjugate NIG with prior precision matrix | our prior precision is $(G+I)/n$ and the shape is $a_0+n/2$ with $n$-dim likelihood; no source states this parametrisation | – | **OWNER OPTION** (translation needed); ≤4 lines → not recommended |

The self-contained → cited trade-off is the lead's and HQ's decision. Only the Laurent–Massart row and, once its number
is verified, the covering-number row meet the "exact" bar.

---

## 6. Owner options (not adopted, not developed further)

- **O-1 Two-sided sparse isometry replaces $\mathcal E_1$** (route change; the brief's item 2). The event
  $\mathcal E_2^\pm(q)$ is $\frac12(a^2+\operatorname{Var})\le n^{-1}\sum(a+u^\top\zeta_i)^2\le\frac32(a^2+\operatorname{Var})$ for all $a$ and all
  $q$-sparse $u$. It implies $\mathcal E_1$'s uses: $\hat s_j^2/\operatorname{Var}\in[\frac n{2(n-1)},\frac{3n}{2(n-1)}]$; (B.1) with
  $\frac{n-1}3\ge\frac{n-1}4$; $\|\mu\|^2\le\frac32ns^2\bar\kappa/\varphi^2\le nM_E$; $g_0$ via $\frac{2c_\psi}9\ge\frac{c_\psi}8$; $\theta^{*2}_j\ge b_j^2/2$.
  So $M_E$, $\varphi_0$, $g_0$, $c$ and frozen $C_{\rm sel}$ are preserved. The net is a 1-line quadratic-form lemma with
  $\varepsilon=\frac14$ and $9^r$ points, with one-direction interval $[\frac34,\frac54]$, tails $e^{-n/(4096L^4)}$ and $e^{-n/(12288L^4)}$. $c_2=10^{-5}$
  survives: $(\log2+2+2\log9)10^{-5}=7.09\times10^{-5}\le1/12288$. B.2 disappears, and with it $c_1$. ≈ −25 lines beyond §7.
  Constraint for any such route: the frozen $C_{\rm sel}=4\sqrt{c_0}$ pins the loss product at $\le16$. It needs
  (lower constant of $\mathcal E_1$) $\ge\frac12$ and (isometry lower)/(variance upper) $\ge\frac14$.
- **O-2** Wainwright Thm 6.5 (or Vershynin Thm 4.6.1) with the sign trick for B.1–B.3. Absolute constants. ≈ −50 lines.
- **O-3** Vershynin Bernstein (Thm 2.8.1) for the one-direction tails. Absolute constants. ≈ −10 lines.
- **O-4** (E) via Thm 1's signal event $\mathcal E_0$ with $M_E=2\bar\kappa$ (Lean R1). Longer on paper (+≈5 lines). Not recommended.
- **O-5** Note 3 / A.7 by pointer to `prop:B-lb` in THM2.md too (−13 lines). Needs HQ to allow THM2.md to cite the paper appendix.
- **O-6** Weaken A.4(b),(c) to §A.1's `lem:B-score`(f) forms to unify with §A.1. Then $\rho_n$ becomes a bounded constant
  $\asymp(M+1)(1+1/g)$ instead of $o(1)$, and Part C constants change (UNVERIFIED in full). This is a Part C route change,
  and THM3 imports the sharp forms.
- **O-7** "Lower tail only" for B.3: rejected. The net step needs an upper bound on $\beta=\sup\|\xi\|_B$, and no
  deterministic bound exists. A different technique (small-ball/Oliveira-type citation, absolute constants) would be a route change.
- **O-8** NIG citation for A.1–A.2 (see §5). Not recommended.
- **O-9** A.4(d) re-proved in one line from A.1's min formula (extend $\theta$ by zeros). This is a replacement proof, so it is withdrawn under the rule. Saving 1 line.

---

## 7. What I would do (SAME-PROOF and CITATION-EXACT only), ranked by saving

| rank | item(s) | saving (md lines) |
|---|---|---|
| 1 | **Paper only (AB-17): in `A2_thm2.tex`, replace the verbatim §A.1 duplicates by pointers.** Keep A.1, the sharp A.4(b),(c) and A.4(e)'s lower bound, plus a short glue paragraph mapping B.5 to `lem:B-floor` (same constants) | ≈ 270 **tex** lines (≈ 5 pp); Thm 2's counted length per brief §2 drops less (the used §A.1 parts count) |
| 2 | AB-2 + AB-19: one one-direction lemma for B.2 and B.3 ($c_1=1/6912$, $c_2$ unchanged) | 8 |
| 3 | AB-3, AB-4, AB-10, AB-12: inline single-use B.4, B.5(v), A.5(b), A.3 (keep the A-numbering for THM3) | 10 |
| 4 | AB-5, AB-6: size bookkeeping (C_m once, in A.5(d); one-line windows) | 5 (+1 Part C) |
| 5 | AB-1, AB-7, AB-8, AB-9, AB-11: cut $L\ge1$ derivations, the B.5 remark, the "Applied to" paragraph, the $s_0=0$ case; compress (vii) | 11 |
| 6 | AB-13 (borderline; lead decides): drop the kernel/Moore–Penrose step using A5 at $n$ | 5 |
| 7 | AB-14, AB-15 (CITATION-EXACT, numbers to verify for AB-14): covering number; Laurent–Massart for C.1(a) | 2 (+3.5 Part C) |
| 8 | AB-18 (paper): A.7 → `prop:B-lb` | 9 (paper) |

**Target, THM2.md self-contained** (ranks 2–5, 7): Part A 110 → **≈ 104**; Part B 151 → **≈ 122** (≈ 117 with rank 6).
Parts A+B **261 → ≈ 221–226 lines (−13 to −15%)**, plus ≈5 lines in Part C (AB-5, AB-15). The cuts per part:
- Part A −6: AB-9 1, AB-10 1, AB-11 2, AB-12 3, less the 1 line AB-5 adds.
- Part B −29: AB-1 3, AB-2 8, AB-3 5, AB-4 1, AB-5 3, AB-6 2, AB-7 2, AB-8 3, AB-14 2. With AB-13 (5) it is −34.

With O-5 (A.7 by pointer) it would be a further −9 in Part A.

**Target, paper `A2_thm2.tex`** (rank 1 + ranks 2–8 on what remains): Parts A+B **346 tex → ≈ 70–80 tex lines**.

Honest note: with the same proof and self-containedness, Parts A and B are already tight. About 85% of their length is
mathematics that every route must contain: the sub-Gaussian moments, the one-direction tails, the net and union bound, and
the floors with frozen constants. The large saving is the paper duplicate (rank 1), which is a shared-tool decision. The next largest is O-1/O-2, which are owner options.

UNVERIFIED: §3.1 and §3.2 are hand-checked by me only. The citation numbers marked TO VERIFY have not been checked
against the sources. AB-13's classification is for the lead.
