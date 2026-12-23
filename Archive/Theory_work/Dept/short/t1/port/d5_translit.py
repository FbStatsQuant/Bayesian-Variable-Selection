"""D5 part B: the conventions of Section A.1 (A0a_setting, A0b_notation) and what is left of A0c_tools /
A0i_cited_proofs, from the legacy notation of Section A.1 to the working proofs' notation (dictionary
Theory_work/Dept/short/t1/SYMBOLS_FINAL.md, rows C1-C13 and Section 3). Style of tex_wp/tr1_apply.py, tr2_apply.py.

Usage:  python d5_translit.py <srcdir> <outdir>
  <srcdir>, <outdir>: directories holding A0a_setting.tex, A0b_notation.tex, A0c_tools.tex, A0i_cited_proofs.tex
  (they may be the same directory). The sources are the files at c1ee9f97 for A0a/A0b; A0c/A0i are the D5 versions
  (twins replaced by crosswalks), on which only the macro-for-macro rules run (they are no-ops there: a check).

Rule kinds:
  M  macro-for-macro (safe everywhere; idempotent);
  S  the theta/vartheta/v/sigma^2/tau^2 swap (SYMBOLS_FINAL s.3), applied simultaneously through placeholders, only
     to A0a/A0b, and only to a file that is still in the legacy notation (no \\tau^2 in it);
  H  exact-context edits (table rows whose 'Defined in' moved, rows of objects that no longer exist, the proof-domain
     paragraph, the sentence that ties the appendix's letters to the main text). They are the hand edits of
     D5_TOOLS_REPORT.md; each must match exactly once (or the stated number of times).
"""
import re, sys, pathlib, collections

src, out = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])

# ---- M: macro-for-macro rules (SYMBOLS_FINAL C1, C7, C8, C10, C11, C12, C13) ----
MACRO = [
    ("C13 \\P^* -> \\Ps", r"\\P\^\*", r"\\Ps"),
    ("C13+ \\E^* -> \\Es (companion of C13; dictionary silent)", r"\\E\^\*", r"\\Es"),
    # a macro that becomes a letter keeps a space after a control word (\mid\Dn -> \mid D_n)
    ("C1 P^\\perp_{\\one} -> C", r"(\\[A-Za-z]+)?P\^\\perp_\{\\one\}", lambda m: (m[1] + " " if m[1] else "") + "C"),
    ("C8 \\DX -> D_x", r"(\\[A-Za-z]+)?\\DX(?![A-Za-z])", lambda m: (m[1] + " " if m[1] else "") + "D_x"),
    ("C7 d_j -> \\hat s_j", r"(?<![A-Za-z\\])d_j(?![A-Za-z])", r"\\hat s_j"),
    ("C10 \\Pin{.} -> \\Pi(.\\mid D_n)", r"\\Pin\{([^{}]*)\}", r"\\Pi(\1\\mid D_n)"),
    ("C10 \\Dn -> D_n", r"(\\[A-Za-z]+)?\\Dn(?![A-Za-z])", lambda m: (m[1] + " " if m[1] else "") + "D_n"),
    ("C11 \\mathsf D_ -> D_", r"\\mathsf D_", "D_"),
    ("C12 \\SSq_ -> Q_", r"\\SSq_", "Q_"),
]

# ---- H rules that must run BEFORE the swap (they quote legacy text) ----
H_PRE = {
"A0a_setting.tex": [
    ("H-a1 model marginal sentence (\\pis has no counterpart)",
     r"$\Pin{S}$ is the posterior probability $\pis{S}$ of Section~\ref{sec:model-prior}, and",
     r"$\Pin{S}$ is the posterior probability of $S$ in Section~\ref{sec:model-prior}, and"),
],
"A0b_notation.tex": [
    ("H-b1 row C: defined where C is defined now",
     r"$P^\perp_{\one}$ & centring matrix $I_n-n^{-1}\one_n\one_n^\top$ & \eqref{eq:standardise} \\",
     r"$P^\perp_{\one}$ & centring matrix $I_n-n^{-1}\one_n\one_n^\top$ & \eqref{eq:standardise}; Sec.~\ref{sec:B-posttools} \\"),
    ("H-b2 row s.d.: defined where hat s_j is defined now",
     r"sample s.d.\ of $\yr$ (divisor $n-1$) & \eqref{eq:standardise} \\",
     r"sample s.d.\ of $\yr$ (divisor $n-1$) & \eqref{eq:standardise}; Sec.~\ref{sec:B-posttools} \\"),
    ("H-b3 row X, y: standardised response is tilde y (C9)",
     r"$X$, $X_j$, $y$ & standardised design",
     r"$X$, $X_j$, $\tilde y$ & standardised design"),
    ("H-b4 row z_S: X_S^T tilde y (C9)",
     r"$X_S^\top X_S$, $X_S^\top y$, $(n+1)G_S+I$",
     r"$X_S^\top X_S$, $X_S^\top\tilde y$, $(n+1)G_S+I$"),
    ("H-b5 row Q_S: tilde y (C9)",
     r"$\SSq_S$ & $y^\top y-n\,z_S^\top H_S^{-1}z_S$ ($\SSq_\emptyset=y^\top y=n-1$)",
     r"$\SSq_S$ & $\tilde y^\top\tilde y-n\,z_S^\top H_S^{-1}z_S$ ($\SSq_\emptyset=\tilde y^\top\tilde y=n-1$)"),
    ("H-b6 row D_S: defined in the tools section (lem:B-score is a crosswalk)",
     r"($\mathsf D_\emptyset=1$) & Lemma~\ref{lem:B-score} \\",
     r"($\mathsf D_\emptyset=1$) & Sec.~\ref{sec:B-posttools} \\"),
    ("H-b7 row posterior probability: \\pis goes",
     r"$\pi(S)$, $\pis{S}$ & prior $\varpi(\abs S)$ and posterior probability of model $S$; $\pis{S}=\Pin{S}$ &",
     r"$\pi(S)$, $\Pin{S}$ & prior $\varpi(\abs S)$ and posterior probability of model $S$ &"),
    ("H-b8 row proof domain: the object no longer exists (C, 'defined posterior')",
     "$\\mathcal P_n$ & proof domain $\\{p_{\\mathrm{ret}}\\ge2,\\ P^\\perp_{\\one}\\yr\\ne0\\}$ & Sec.~\\ref{sec:B-notation} \\\\\n",
     ""),
    ("H-b9 row upsilon_n, M_S, P_{X_S}, r_g: moved to the tools section",
     r"$\upsilon_n(\lambda)=\{(n+1)\lambda+1\}/(\lambda+1)$; $nX_SH_S^{-1}X_S^\top$; projection onto the span of $X_S$; $(1+1/g)/(n+1)$ & Lemma~\ref{lem:B-score} \\",
     r"$\upsilon_n(\lambda)=\{(n+1)\lambda+1\}/(\lambda+1)$, the $f$ of Lemma~\ref{A2:smoother}; $nX_SH_S^{-1}X_S^\top$; projection onto the span of $X_S$; $(1+1/g)/(n+1)$ & Sec.~\ref{sec:B-posttools}; Lemma~\ref{A0t:ridgefit} \\"),
    ("H-b10 rows of the mixture density: lem:B-aux-mix -> A0t:mix",
     r"Lemma~\ref{lem:B-aux-mix}", r"Lemma~\ref{A0t:mix}", 2),
    ("H-b11 proof domain paragraph: P_n -> 'defined posterior' (dictionary row 4 of s.5)",
     r"""\paragraph{The proof domain.} As stated in Section~\ref{sec:theory-setting}, the proofs work on data sets with at
least two non-constant columns and a non-constant response,
\[
  \mathcal P_n:=\{p_{\mathrm{ret}}\ge2\}\cap\{P^\perp_{\one}\yr\ne0\},
\]
and every probability statement counts a data set outside $\mathcal P_n$ as a failure. Concretely, a posterior
probability of a bad set is read as $1$, and a posterior probability of a good set as $0$, outside $\mathcal P_n$.""",
     r"""\paragraph{The proof domain.} As stated in Section~\ref{sec:theory-setting}, the proofs work on data sets with a
defined posterior (Section~\ref{sec:model-prior}): at least two non-constant columns and a non-constant response.
Every probability statement counts any other data set as a failure. Concretely, on such a data set a posterior
probability of a bad set is read as $1$, and a posterior probability of a good set as $0$."""),
    ("H-b12 three scales: original-units variance is v; tie to the main text's letters",
     r"""original & $\beta_j=\vartheta_j/d_j$, $j\in S$ & $\sigma^2$ \\
\bottomrule
\end{tabular}
\end{center}
""",
     r"""original & $\beta_j=\vartheta_j/d_j$, $j\in S$ & $\sigma^2=@V@$ \\
\bottomrule
\end{tabular}
\end{center}
Sections~\ref{sec:model} and~\ref{sec:results} write $(\theta_S,v)$ for the standardised working parameters,
$\mathcal D_n$ for the data, and $@dj@$, $@DX@$, $@PP@$ for $\hat s_j$, $D_x$, $C$. This appendix writes
$(@VT@_S,@TAU@)$ for the standardised draw, $(@TH@_S,@V@)=(s_y@VT@_S,s_y^2@TAU@)$ for the response scale and $D_n$ for the data.
"""),
],
}

# ---- S: the swap (A0a/A0b only). Standardised contexts first, by exact text; then the rest of \vartheta. ----
SWAP = [
    ("S std draw (S,\\theta_S,v)", r"\(S,\\theta_S,v\)", "(S,@VT@_S,@TAU@)"),
    ("S std variance sigma^2=s_y^2v", r"\\sigma\^2=s_y\^2v(?![A-Za-z])", r"\\sigma^2=s_y^2@TAU@"),
    ("S row response scale: coefficient s_y theta_S, variance s_y^2v",
     r"\$\\vartheta_S\$, \$\\sigma\^2\$ & response-scale coefficient \$s_y\\theta_S\$ and variance \$s_y\^2v\$",
     r"$@TH@_S$, $@V@$ & response-scale coefficient $s_y@VT@_S$ and variance $s_y^2@TAU@$"),
    ("S scale table: standardised", r"standardised & \$\\theta_S\$ & \$v\$", r"standardised & $@VT@_S$ & $@TAU@$"),
    ("S scale table: response",
     r"response & \$\\vartheta_S:=s_y\\theta_S\$ & \$\\sigma\^2:=s_y\^2v\$",
     r"response & $@TH@_S:=s_y@VT@_S$ & $@V@:=s_y^2@TAU@$"),
    ("S fitted density f_{S,\\vartheta,\\sigma^2}", r"_\{S,\\vartheta,\\sigma\^2\}", r"_{S,@TH@,@V@}"),
    ("S response-scale coefficients and coded truth: \\vartheta -> \\theta", r"\\vartheta(?![A-Za-z])", "@TH@"),
    ("S placeholders", r"@TH@", r"\\theta"),
    ("S placeholders", r"@VT@", r"\\vartheta"),
    ("S placeholders", r"@TAU@", r"\\tau^2"),
    ("S placeholders", r"@V@", "v"),
]

FULL = ["A0a_setting.tex", "A0b_notation.tex"]
MACRO_ONLY = ["A0c_tools.tex", "A0i_cited_proofs.tex"]

report = []
for fn in FULL + MACRO_ONLY:
    text = (src / fn).read_text(encoding="utf-8")
    counts = collections.OrderedDict()
    if fn in FULL:
        legacy = "\\tau^2" not in re.sub(r"%.*", "", text)
        if not legacy:
            print(f"{fn}: already in the working notation (\\tau^2 present); only the M rules run")
        else:
            for name, a, b, *n in H_PRE.get(fn, []):
                k = text.count(a)
                assert k == (n[0] if n else 1), f"{fn}: {name}: matched {k} times"
                text = text.replace(a, b)
                counts[name] = k
            for name, pat, rep in SWAP:
                text, k = re.subn(pat, rep, text)
                counts[name] = counts.get(name, 0) + k
    # the tie sentence quotes the main text's letters: protect them from the M rules (makes a re-run a no-op)
    text = text.replace(r"$d_j$, $D_X$, $P^\perp_{\one}$ for $\hat s_j$", "$@dj@$, $@DX@$, $@PP@$ for $\\hat s_j$")
    for name, pat, rep in MACRO:
        text, k = re.subn(pat, rep, text)
        counts[name] = counts.get(name, 0) + k
    # main-text letters quoted in the tie sentence (H-b12): restored after the M rules
    text = text.replace("@dj@", "d_j").replace("@DX@", "D_X").replace("@PP@", r"P^\perp_{\one}")
    assert not re.search(r"@[A-Za-z]+@", re.sub(r"%.*", "", text)), f"{fn}: placeholder left"
    (out / fn).write_text(text, encoding="utf-8", newline="\n")
    report.append((fn, counts))

for fn, counts in report:
    print("==", fn)
    for k, v in counts.items():
        if v:
            print(f"  {v:4d}  {k}")
