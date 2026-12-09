"""CP-B fixes to the units in tex/ (lead, 2026-12-09), from CHECK_F3.md (B1-F1, B1-F2, B2-F1, B3-F1, B4-F1, B4-F2,
B5-F1), CHECK_F2_translit.md (F1, F2) and audit/ASTRA_CPB_review.md (majors 1, 2, 4; minors 6, 8).
Each pair (old, new) must match exactly once.  Run once:  python fixes_cpb.py     Then re-run the tex_wp scripts."""
import io, pathlib, sys
here = pathlib.Path(__file__).resolve().parent
R = lambda s: s  # raw strings below

FIX = {
"T1_core.tex": [
 # F2-translit F1 / Astra major 5: the centring matrix is defined where it is first used
 (R(r"""$P^\perp_{\one}X=X$, $\norm{X_j}^2=n-1$ for every $j$, and $\vartheta^*\in\R^p$."""),
  R(r"""$P^\perp_{\one}X=X$ for the centring matrix $P^\perp_{\one}:=I_n-\one\one^\top/n$, $\norm{X_j}^2=n-1$ for every $j$, and
$\vartheta^*\in\R^p$.""")),
 # Astra major 4: overfull display of the constants (28.96pt)
 (R(r"""  C_{X,1}:=3A+5,\qquad C_{X,2}:=2\bar s+1+\frac{\bar s(A+2)+5}{\log2},\qquad
  C_{X,3}:=34\,C_{X,1}+3,\qquad C_{X,4}:=34(A+1)+2,\\"""),
  R(r"""  C_{X,1}:=3A+5,\qquad C_{X,2}:=2\bar s+1+\frac{\bar s(A+2)+5}{\log2},\\
  C_{X,3}:=34\,C_{X,1}+3,\qquad C_{X,4}:=34(A+1)+2,\\""")),
 # B1-F1 (required)
 (R(r"""All column spaces and $\mu$ lie in $\one^\perp$, so $\norm{P_Se}^2$,
$e^\top\mathsf M^{(c)}_Se$ ($c>0$) and $e^\top(I-\mathsf M_S)\mu$ are unchanged when $e$ is replaced by $\mathsf e$."""),
  R(r"""All column spaces and $\mu$ lie in $\one^\perp$, so $P_S\mathsf e=P_Se$ and
$\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$ for every $c>0$; hence $\norm{P_Se}^2$, $e^\top\mathsf M^{(c)}_Se$ and
$e^\top(I-\mathsf M_S)\mu$ are unchanged when $e$ is replaced by $\mathsf e$.""")),
 # B1-F2 (optional)
 (R(r"""the union over sizes gives"""),
  R(r"""the union over the at most $p^k$ sets of each size $k\le m$, at level $x=x_k$, gives""")),
],
"T1_design.tex": [
 # B4-F2 / Astra major 1 (the event uses >=)
 (R(r"""and Lemma~\ref{lem:B-aux-subg}(i) for $\bar\zeta_j$ with $\mathsf c^2=L^2/n$
(since"""),
  R(r"""and Lemma~\ref{lem:B-aux-subg}(i) for $\bar\zeta_j$ with $\mathsf c^2=L^2/n$ (its proof gives the same bound for
$\P(\abs Y\ge t)$;
since""")),
 # B4-F1 (required) / Astra major 1
 (R(r"""$\tfrac12<\tfrac34-\tfrac14<\mathsf w_j-\bar\zeta_j^2\le\mathsf w_j<\tfrac43$"""),
  R(r"""$\tfrac12=\tfrac34-\tfrac14<\mathsf w_j-\bar\zeta_j^2\le\mathsf w_j<\tfrac43$""")),
 # Astra major 4: overfull Gram-floor chain (3.91pt)
 (R(r"""\begin{equation}\label{eq:B-aux-centred}
  u^\top G_Tu=n\,w^\top\hat\Sigma^\zeta w=\sum_i(a+w^\top\zeta_i)^2\ge\tfrac n2\big\{a^2+\Var(w^\top\zeta)\big\}
  \ge\tfrac n2\,w_T^\top\Corr(x_T)w_T\ge\tfrac{c_\psi}2\norm w^2\ge\tfrac{c_\psi}4\norm u^2 ,
\end{equation}"""),
  R(r"""\begin{equation}\label{eq:B-aux-centred}
\begin{split}
  u^\top G_Tu&=n\,w^\top\hat\Sigma^\zeta w=\sum_i(a+w^\top\zeta_i)^2\ge\tfrac n2\big\{a^2+\Var(w^\top\zeta)\big\}\\
  &\ge\tfrac n2\,w_T^\top\Corr(x_T)w_T\ge\tfrac{c_\psi}2\norm w^2\ge\tfrac{c_\psi}4\norm u^2 ,
\end{split}
\end{equation}""")),
],
"T1_contraction.tex": [
 # Astra major 2 / B3-F1: the coded truth coordinatewise on R; which p, K enter on a design that lost columns
 (R(r"""independent of the design (unit noise), $\sz=\abs{\supp\bstar}$ and $p\le n^A$. On $\{p_{\mathrm{ret}}\ge2\}$, with $R$ the set
of retained columns, put $\mu:=P^\perp_{\one}\Xr\bstar$ and let $\vartheta^*:=\DX\bstar$ be restricted to $R$. Two support
sizes enter: the population size $\sz$, and the retained size $r:=\abs{\supp\vartheta^*}=\abs{R\cap\supp\bstar}\le\sz$,
with $r=\sz$ when no column is removed. In (C), (ND) and $m_n(t)$ the true model is $\supp\vartheta^*$ and its size is
$r$; the conditions"""),
  R(r"""independent of the design (unit noise), $\sz=\abs{\supp\bstar}$ and $p\le n^A$, $A\ge1$. On $\{p_{\mathrm{ret}}\ge2\}$, with
$R$ the set of retained columns, put $\vartheta^*:=(d_j\beta^*_j)_{j\in R}$ and $\mu:=P^\perp_{\one}\Xr\bstar$; a removed
column is constant in the sample, so $\mu=X\vartheta^*$. Two support
sizes enter: the population size $\sz$, and the retained size $r:=\abs{\supp\vartheta^*}=\abs{R\cap\supp\bstar}\le\sz$,
with $r=\sz$ when no column is removed. In (C), (ND) and $m_n(t)$ the design is the retained one: the true model is
$\supp\vartheta^*$, its size is $r$, and $p$, $K$ there are $p_{\mathrm{ret}}$ and $\min(p_{\mathrm{ret}},\lfloor n/2\rfloor)$,
as in the prior; the conditions""")),
],
"T1_scale_hell.tex": [
 # Astra minor 8: (e) preserves each assumption that holds
 (R(r"""unchanged, so Assumptions~A2--A6 and~A7$'$ hold with the same constants for the transformed problem."""),
  R(r"""unchanged, so each of Assumptions~A2--A6 and~A7$'$ that holds for the original problem holds with the same
    constants for the transformed problem.""")),
 # Astra minor 8: the Gaussian law is that of the fitted density of the draw
 (R(r"""By~(b), given $x$ the draw $\mathsf T(S,\vartheta,\sigma^2)$ built from $(\Xr,\yr)$ has law"""),
  R(r"""By~(b), given $x$ the fitted density of the draw $\mathsf T(S,\vartheta,\sigma^2)$ built from $(\Xr,\yr)$ is that of""")),
 # B5-F1 (recommended)
 (R(r"""Also $\abs{\tilde\beta_j}\sd(x_j)/\tilde\sigma=\abs{\beta^*_j}\sd(x_j)/\sigs$, and
Assumptions~A2--A5"""),
  R(r"""Also $\abs{\tilde\beta_j}\sd(x_j)/\tilde\sigma=\abs{\beta^*_j}\sd(x_j)/\sigs$ and
$\Var(x^\top\tilde\beta)/\tilde\sigma^2=\Var(x^\top\bstar)/\sigs^2$ (Assumptions~A6 and~A7$'$(b)), and
Assumptions~A2--A5""")),
],
"T1_thm1.tex": [
 # F2-translit F2: q_n is written q_n(M) (the design unit uses q_n for q_n(1))
 (R(r"""$t:=M\log n/C_\star^2$ and $q_n:=q_n(M)$. We show"""),
  R(r"""$t:=M\log n/C_\star^2$; the window is $q_n(M)$ throughout. We show""")),
 (R(r"""hold on sets of at most $q_n$
predictors. Since $n\ge n_M$"""),
  R(r"""hold on sets of at most $q_n(M)$
predictors. Since $n\ge n_M$""")),
 # Astra minor 6: Step 1 is about data sets with a defined posterior
 (R(r"""passing to the complement, $B_n$ has the same posterior probability whether it is"""),
  R(r"""passing to the complement, on a data set with a defined posterior $B_n$ has the same posterior probability whether it is""")),
 # B2-F1 (required)
 (R(r"""And $n\ge n_0^{\rm A}\ge n_{0\star}$. So
Proposition~\ref{prop:B-contract} applies at $(n,t)$ with the constants of Section~\ref{A1:sec:const}."""),
  R(r"""And $n\ge n_0^{\rm A}\ge n_{0\star}$. By
A1--A3 the unit-noise law is of the form of Proposition~\ref{prop:B-contract} (i.i.d.\ rows, normal noise independent of
the design, $p\le n^A$), with $s_0\le s$. So the proposition applies at $(n,t)$ with the constants of
Section~\ref{A1:sec:const}.""")),
 (R(r"""Lemma~\ref{lem:B-des} applies at this $n$ with $q=q_n$: i.i.d.\ rows (A1);
$2\le p\le n^A$ (A3); positive finite variances and the inequalities of A4 and A5 on sets of at most $q_n$ predictors
(Step~0); $n\ge\max\{3,n_B\}$ and $1\le M\le\sqrt n/\log n$, which give the condition of~(P); and $s_0\le q_n$
((P$^+$), A2)."""),
  R(r"""Lemma~\ref{lem:B-des} applies at this $n$ with $q=q_n(M)$: i.i.d.\ rows (A1);
$2\le p\le n^A$ (A3); positive finite variances and the inequalities of A4 and A5 on sets of at most $q_n(M)$ predictors
(Step~0); $n\ge\max\{3,n_B\}$ and $1\le M\le\sqrt n/\log n$, which give the condition of~(P); and $s_0\le q_n(M)$
((P$^+$), A2).""")),
 (R(r"""(Lemma~\ref{lem:B-des}(iv); A6, and A5 on $q_n$ for (C)); and (ND; $c_D,m_n(t)$) holds,
because $0\le t\le M\log n$ (Lemma~\ref{lem:B-des}(v)(W); A5 on $q_n$)."""),
  R(r"""(Lemma~\ref{lem:B-des}(iv); A6, and A5 on $q_n(M)$ for (C)); and (ND; $c_D,m_n(t)$) holds,
because $0\le t\le M\log n$ (Lemma~\ref{lem:B-des}(v)(W); A5 on $q_n(M)$).""")),
 # Astra minor 6: {p_ret < p} is outside E_1 by the definition of E_1
 (R(r"""set with $\pret<p$ lies in $\mathcal E_1^c\subseteq\mathcal E^{+c}$ (Lemma~\ref{lem:B-des}(i)), whether or not its posterior"""),
  R(r"""set with $\pret<p$ lies in $\mathcal E_1^c\subseteq\mathcal E^{+c}$ (on $\mathcal E_1$ every column has positive sample
variance, so it is retained), whether or not its posterior""")),
 # Astra major 4: overfull display of the "each clause alone" proposition (55.67pt)
 (R(r"""\[
  \Ps\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM}
  \qquad\text{and}\qquad
  \Ps\big[\Pi\{\abs S>s_0+C_1M\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM},
\]"""),
  R(r"""\begin{align*}
  \Ps\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]&\le n^{-c_HM},\\
  \Ps\big[\Pi\{\abs S>s_0+C_1M\mid D_n\}>n^{-c_HM}\big]&\le n^{-c_HM},
\end{align*}""")),
 # Astra minor 8: no eigenvalue of an empty matrix
 (R(r"""Then $x_T^\top\delta_T$ is almost surely constant, and with $w_j:=\sd(x_j)\delta_j$,
\[
  0=\Var(x_T^\top\delta_T)=w^\top\Corr(x_T)\,w\ \ge\ \lmin\{\Corr(x_T)\}\,\norm w^2 .
\]
If $T\ne\emptyset$ this forces $w=0$, hence $\delta=0$ because the standard deviations are positive: a contradiction. So"""),
  R(r"""Then $x_T^\top\delta_T$ is almost surely constant. If $T\ne\emptyset$, then with $w_j:=\sd(x_j)\delta_j$,
\[
  0=\Var(x_T^\top\delta_T)=w^\top\Corr(x_T)\,w\ \ge\ \lmin\{\Corr(x_T)\}\,\norm w^2 ,
\]
which forces $w=0$, hence $\delta=0$ because the standard deviations are positive: a contradiction. So""")),
],
}

bad = 0
out = {}
for name, pairs in FIX.items():
    f = here / name
    s = io.open(f, encoding="utf-8", newline="").read()
    nl = "\r\n" if "\r\n" in s else "\n"
    s = s.replace("\r\n", "\n")
    for old, new in pairs:
        c = s.count(old)
        if c != 1:
            bad += 1
            print("MISMATCH (%d matches) in %s: %s" % (c, name, old[:70].replace("\n", " ")))
            continue
        s = s.replace(old, new)
    out[f] = s.replace("\n", nl)
if bad:
    sys.exit(1)
for f, s in out.items():
    io.open(f, "w", encoding="utf-8", newline="").write(s)
    print("ok", f.name, len(FIX[f.name]), "fixes")
