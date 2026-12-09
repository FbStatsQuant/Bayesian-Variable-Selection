"""TR2 transliteration: legacy §A.1 symbols -> working-proofs symbols. Usage: python tr2.py <srcdir> <outdir>"""
import re, sys, pathlib, collections

src, out = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])

# ---- rules shared by both units (macro-for-macro, safe) ----
COMMON = [
    # (name, regex, replacement)
    ("d_j -> \\hat s_j", r"(?<![A-Za-z\\])d_j(?![A-Za-z])", r"\\hat s_j"),
    ("P^\\perp_{\\one} -> C", r"P\^\\perp_\{\\one\}", "C"),
    ("\\DX -> D_x", r"\\DX(?![A-Za-z])", "D_x"),
]

# ---- design unit: coded truth only (no draw symbols occur) ----
DESIGN = COMMON + [
    ("\\vartheta^* -> \\theta^*", r"\\vartheta\^\*", r"\\theta^*"),
    ("C11 \\mathsf D_. -> D_. (determinant ratio)", r"\\mathsf D_", "D_"),
]

# ---- scale/hell unit: F7 swap, done in stages through placeholders ----
SCALE = [
    # standardised draw (legacy (S,theta_S,v)) -> (S,vartheta_S,tau^2): exact contexts, by hand
    ("std draw (S,\\theta_S,v)", r"\(S,\\theta_S,v\)", "(S,@VT@_S,@TAU@)"),
    ("std draw s_y^2v", r"\(S,s_y\\theta_S,s_y\^2v\)", "(S,s_y@VT@_S,s_y^2@TAU@)"),
    ("std draw (s_y/so)^2v", r"\(S,\(s_y/\\sigma_\\circ\)\\theta_S,\(s_y/\\sigma_\\circ\)\^2v\)",
     r"(S,(s_y/\\sigma_\\circ)@VT@_S,(s_y/\\sigma_\\circ)^2@TAU@)"),
    # standardised response y -> \tilde y (one place)
    ("std response y -> \\tilde y", r"the same standardised vector \$y\$", r"the same standardised vector $\\tilde y$"),
    # response-scale draw variance sigma^2 -> v (only where it is the draw's variance)
    ("draw var: T map", r"\\mathsf T\(S,\\vartheta,\\sigma\^2\):=\(S,\\sigma_\\circ\\vartheta,\\sigma_\\circ\^2\\sigma\^2\)",
     r"\\mathsf T(S,\\vartheta,@V@):=(S,\\sigma_\\circ\\vartheta,\\sigma_\\circ^2@V@)"),
    ("draw var: (S,\\vartheta,\\sigma^2)", r"\(S,\\vartheta,\\sigma\^2\)", "(S,\\\\vartheta,@V@)"),
    ("draw var: subscript S,\\vartheta,\\sigma^2", r"_\{S,\\vartheta,\\sigma\^2\}", "_{S,\\\\vartheta,@V@}"),
    ("draw var: (S,\\vartheta_S,\\sigma^2)", r"\(S,\\vartheta_S,\\sigma\^2\)", "(S,\\\\vartheta_S,@V@)"),
    ("draw var: fitted density phi", r"x\^\\top\\beta\(\\vartheta\),\\sigma\^2\\\}", r"x^\\top\\beta(\\vartheta),@V@\\}"),
    ("draw var: draw with sigma^2>0", r"For every draw with \$\\sigma\^2>0\$", r"For every draw with $@V@>0$"),
    ("draw var: law sigma_o^2 sigma^2", r"x\^\\top\\tilde b\),\\sigma_\\circ\^2\\sigma\^2\\\}", r"x^\\top\\tilde b),\\sigma_\\circ^2@V@\\}"),
    ("draw var: N(tilde a+..,sigma^2)", r"\\Normal\(\\tilde a\+x\^\\top\\tilde b,\\sigma\^2\)", r"\\Normal(\\tilde a+x^\\top\\tilde b,@V@)"),
    ("draw var: map to (S,beta,.)", r"\(S,\\beta\(\\vartheta\),\\sigma\^2\)", r"(S,\\beta(\\vartheta),@V@)"),
    ("draw var: every sigma^2>0 (hell)", r"every \$\\sigma\^2>0\$", r"every $@V@>0$"),
    ("draw var: (sigma^2/sigma_dag^2-1)", r"\(\\sigma\^2/\\sigma_\\dagger\^2-1\)", r"(@V@/\\sigma_\\dagger^2-1)"),
    ("draw var: (m_1,w_1)", r"\\beta\(\\vartheta\),\\sigma\^2\)\$ and", r"\\beta(\\vartheta),@V@)$ and"),
    ("draw var: a_sigma root", r"\\sqrt\{\\sigma\^2\\sigma_\\dagger\^2\}\}\{\\sigma\^2\+\\sigma_\\dagger\^2\}",
     r"\\sqrt{@V@\\sigma_\\dagger^2}}{@V@+\\sigma_\\dagger^2}"),
    ("draw var: 4(sigma^2+sigma_dag^2)", r"4\(\\sigma\^2\+\\sigma_\\dagger\^2\)", r"4(@V@+\\sigma_\\dagger^2)"),
    ("draw var: q:=sigma^2/", r"\\mathsf q:=\\sigma\^2/\\sigma_\\dagger\^2", r"\\mathsf q:=@V@/\\sigma_\\dagger^2"),
    # response-scale coefficients and coded truth: \vartheta -> \theta (all remaining)
    ("\\vartheta -> \\theta (response scale, coded truth)", r"\\vartheta(?![A-Za-z])", r"\\theta"),
    # placeholders
    ("@VT@ -> \\vartheta", r"@VT@", r"\\vartheta"),
    ("@TAU@ -> \\tau^2", r"@TAU@", r"\\tau^2"),
    ("@V@ -> v", r"@V@", "v"),
    ("C10 \\Pin{\\cdot} -> \\Pi(\\cdot\\mid D_n) (macro hides \\Dn)", r"\\Pin\{\\cdot\}", r"\\Pi(\\cdot\\mid D_n)"),
] + COMMON

UNITS = {"T1_design.tex": DESIGN, "T1_scale_hell.tex": SCALE}

report = []
for fn, rules in UNITS.items():
    text = (src / fn).read_text(encoding="utf-8")
    counts = collections.OrderedDict()
    for name, pat, rep in rules:
        text, k = re.subn(pat, rep, text)
        counts[name] = counts.get(name, 0) + k
    assert "@" not in re.sub(r"%.*", "", text).replace("\\@", ""), "placeholder left"
    (out / fn).write_text(text, encoding="utf-8", newline=chr(10))
    report.append((fn, counts))

for fn, counts in report:
    print("==", fn)
    for k, v in counts.items():
        print(f"  {v:4d}  {k}")
