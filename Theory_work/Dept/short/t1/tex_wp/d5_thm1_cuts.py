"""D5 same-proof cuts (Astra CPB §D rows 1-4) applied identically to tex_wp/T1_thm1.tex and tex_wp/O1a/T1_thm1.tex.
Each pair must match exactly once in each file.  Run once from anywhere: python d5_thm1_cuts.py"""
import io, pathlib, sys
here = pathlib.Path(__file__).resolve().parent
FILES = [here / "T1_thm1.tex", here / "O1a" / "T1_thm1.tex"]

PAIRS = [
 # Row 1: roadmap
 (r"""After reduction to unit noise, the proof applies the contraction bound of Proposition~\ref{prop:B-contract} at the level
$t=M\log n/C_\star^2$. One design event (Lemma~\ref{lem:B-des}) supplies every condition of that bound, and one union
bound gives $n^{-c_HM}$. Section~\ref{A1:sec:compl} proves three complements, and Section~\ref{A1:sec:cor} proves
Corollary~\ref{cor:many}(i).""",
  r"""After reduction to unit noise, the proof applies Proposition~\ref{prop:B-contract} at $t=M\log n/C_\star^2$; one design
event (Lemma~\ref{lem:B-des}) supplies its conditions, and one union bound gives $n^{-c_HM}$."""),
 # Row 2: the arithmetic once (Step 3)
 (r"""\textbf{Step 3 (the event).} By~\eqref{A1:eq:arith}, $C_\star\sqrt{t/n}=\epsilon_n$ and
$C'_\star t/\log n=C_1M$. So $B_n$ is the set of display~\eqref{eq:B-contract} at these constants, with both clauses and
with the same centre $s_0$""",
  r"""\textbf{Step 3 (the event).} By~\eqref{A1:eq:arith}, $B_n$ is the set of display~\eqref{eq:B-contract} at these
constants, with both clauses and with the same centre $s_0$"""),
 (r""" Also $e^{-c_\star t}=n^{-2c_HM}\le n^{-c_HM}$.""", r""""""),
 # Row 2: the arithmetic once (Step 5)
 (r"""$\Pi(B_n\mid D_n)\le e^{-t/2}=n^{-2c_HM}\le n^{-c_HM}$. So it is not in $\AoneF_n$.""",
  r"""$\Pi(B_n\mid D_n)\le e^{-t/2}=n^{-2c_HM}\le n^{-c_HM}$ by~\eqref{A1:eq:arith}. So it is not in $\AoneF_n$."""),
 (r""" for $t\ge16$, and $e^{-t/2}=n^{-2c_HM}$. No independence""", r""" for $t\ge16$. No independence"""),
 # Row 3: each clause alone, one quantified sentence
 (r"""Assume A1--A6, with $c_H$, $M_0$, $C_1$ and $n_0(M)$ as in Section~\ref{A1:sec:const}. For every fixed $M\ge M_0$ and all
$n\ge n_0(M)$,
\begin{align*}
  \Ps\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]&\le n^{-c_HM},\\
  \Ps\big[\Pi\{\abs S>s_0+C_1M\mid D_n\}>n^{-c_HM}\big]&\le n^{-c_HM},
\end{align*}
with the same failure convention and with exceptional sets of data contained in $\AoneF_n$.
\end{proposition}
\begin{proof}
For every data set with a defined posterior, $\{d_H(f,f^*)>\epsilon_n\}$ and $\{\abs S>s_0+C_1M\}$ are subsets of $B_n$,
so each has posterior probability at most $\Pi(B_n\mid D_n)$. So the failure event of each clause is contained in
$\AoneF_n$, and $\Ps(\AoneF_n)\le n^{-c_HM}$ by Section~\ref{A1:sec:proof}.
\end{proof}""",
  r"""Assume A1--A6, with $c_H$, $M_0$, $C_1$ and $n_0(M)$ as in Section~\ref{A1:sec:const}. For every fixed $M\ge M_0$, all
$n\ge n_0(M)$ and each of the sets $B=\{d_H(f,f^*)>\epsilon_n\}$ and $B=\{\abs S>s_0+C_1M\}$,
$\Ps[\Pi(B\mid D_n)>n^{-c_HM}]\le n^{-c_HM}$, with the same failure convention and with exceptional sets of data
contained in $\AoneF_n$.
\end{proposition}
\begin{proof}
Each such $B$ is a subset of $B_n$, so $\Pi(B\mid D_n)\le\Pi(B_n\mid D_n)$ on every data set with a defined posterior. So
the failure event of each clause is contained in $\AoneF_n$, and $\Ps(\AoneF_n)\le n^{-c_HM}$ by Section~\ref{A1:sec:proof}.
\end{proof}"""),
 # Row 4: the candidate posterior described once
 (r"""(d) $\Pi(\cdot\mid\DnC)$ is, data set by data set, the posterior of Section~\ref{sec:model}
    computed from the data $(x'_i,y_i)_{i\le n}$ with $p'$ in place of $p$, with the same rule for dropping columns and
    the same failure convention.""",
  r"""(d) $\Pi(\cdot\mid\DnC)$ is, data set by data set, the posterior of Section~\ref{sec:model}
    computed from $(x'_i,y_i)_{i\le n}$ ($p'$ for $p$; the same column-dropping rule and failure convention)."""),
 (r"""\item \emph{Apply Theorem~\ref{thm:dist}} to the candidate problem: A1--A3 hold by item~2, with $s_\Cc$ in place of
    $s$, and A4--A6 are hypotheses. Its $f^*$ is $f_0$, its $S_0$ is $\SzC$ and its posterior is $\Pi(\cdot\mid\DnC)$, so
    display~\eqref{eq:thm1} for it is display~\eqref{eq:cor2i}, with $c_H$, $M_0$, $C_1$ of Section~\ref{A1:sec:const}
    computed at $s_\Cc$ and with $n_0(M)$ formed from the onset $n_{C_qM+1}$ of the candidate A4 and A5, $C_q$ computed
    at $s_\Cc$. By Section~\ref{A1:sec:const}, $C_1$ depends on $(s_\Cc,A,c_\psi,\bar\kappa)$ only. \qed""",
  r"""\item \emph{Apply Theorem~\ref{thm:dist}} to the candidate problem: A1--A3 hold by item~2 with $s_\Cc$ for $s$, and
    A4--A6 are hypotheses. By item~2(b), (d), display~\eqref{eq:thm1} for it is display~\eqref{eq:cor2i}, with $c_H$,
    $M_0$, $C_1$ of Section~\ref{A1:sec:const} and $C_q$ computed at $s_\Cc$, and $n_0(M)$ formed from the onset
    $n_{C_qM+1}$ of the candidate A4 and A5; $C_1$ depends on $(s_\Cc,A,c_\psi,\bar\kappa)$ only. \qed"""),
]

texts = {}
bad = 0
for f in FILES:
    s = io.open(f, encoding="utf-8", newline="").read().replace("\r\n", "\n")
    for old, new in PAIRS:
        c = s.count(old)
        if c != 1:
            bad += 1
            print("MISMATCH (%d) in %s: %s" % (c, f.name, old[:60].replace("\n", " ")))
        s = s.replace(old, new)
    texts[f] = s
if bad:
    sys.exit("nothing written")
for f, s in texts.items():
    io.open(f, "w", encoding="utf-8", newline="").write(s)
print("ok")
