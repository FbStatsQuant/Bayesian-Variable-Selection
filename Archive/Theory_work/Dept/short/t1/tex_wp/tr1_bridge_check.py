"""TR1: completeness check of the bridge.  For every legacy-tool item cited by the T1 units (tr1_cites.py), extract the
math symbols of the item's STATEMENT (plus the lemma's setting) from the legacy files and classify each one:
  BRIDGE:<row>  -> differs between the notations, covered by a row of Table T1s:tab-bridge (T1_bridge.tex)
  SAME          -> same meaning in both notations (named in the bridge's "same" list, or generic)
  GAP           -> not classified: must be added to the bridge / SYMBOLS_FINAL s.5
Usage: python tr1_bridge_check.py"""
import pathlib, re, subprocess, sys

here = pathlib.Path(__file__).resolve().parent
app = here.parents[4] / "Manuscript" / "jrssb_draft" / "appendix"
A0c = (app / "A0c_tools.tex").read_text(encoding="utf-8").split("\n")
A0i = (app / "A0i_cited_proofs.tex").read_text(encoding="utf-8").split("\n")
A0a = (app / "A0a_setting.tex").read_text(encoding="utf-8").split("\n")
A0b = (app / "A0b_notation.tex").read_text(encoding="utf-8").split("\n")
rng = lambda L, a, b: "\n".join(L[a - 1:b])

SETTING_SCORE = ("A0c l.34-46", rng(A0c, 34, 46))
ITEMS = {  # (label, item) -> list of (where, text)
    ("lem:B-score", "a"): [SETTING_SCORE, ("A0c l.50", rng(A0c, 50, 50))],
    ("lem:B-score", "b"): [SETTING_SCORE, ("A0c l.51-53", rng(A0c, 51, 53))],
    ("lem:B-score", "d"): [SETTING_SCORE, ("A0c l.55", rng(A0c, 55, 55))],
    ("lem:B-score", "e"): [SETTING_SCORE, ("A0c l.56-59", rng(A0c, 56, 59))],
    ("lem:B-score", "f"): [SETTING_SCORE, ("A0c l.60-61", rng(A0c, 60, 61))],
    ("lem:B-score", "g"): [SETTING_SCORE, ("A0c l.62-65", rng(A0c, 62, 65))],
    ("lem:B-score", "h"): [SETTING_SCORE, ("A0c l.66-68", rng(A0c, 66, 68))],
    ("lem:B-aux-det", "b"): [SETTING_SCORE, ("A0i l.49-50", rng(A0i, 49, 50)), ("A0i l.54-55", rng(A0i, 54, 55))],
    ("lem:B-aux-chi", "a"): [("A0i l.88", rng(A0i, 88, 88)), ("A0i l.90-91", rng(A0i, 90, 91))],
    ("lem:B-aux-prior", "a"): [("A0i l.104", rng(A0i, 104, 104)), ("A0i l.106", rng(A0i, 106, 106))],
    ("lem:B-aux-tail", "a"): [("A0i l.123", rng(A0i, 123, 123)), ("A0i l.125-126", rng(A0i, 125, 126))],
    ("lem:B-aux-tail", "b"): [("A0i l.123", rng(A0i, 123, 123)), ("A0i l.127", rng(A0i, 127, 127))],
    ("lem:B-aux-tail", "c"): [("A0i l.123", rng(A0i, 123, 123)), ("A0i l.128", rng(A0i, 128, 128))],
    ("lem:B-aux-mix", "(whole)"): [SETTING_SCORE, ("A0i l.162-175", rng(A0i, 162, 175))],
    # surviving conventions (not cited by item, but read by Theorem 1's text)
    ("A0a conventions", "l.1-72"): [("A0a l.1-72", rng(A0a, 1, 72))],
    ("A0b conventions", "l.1-16,143-177"): [("A0b l.1-16", rng(A0b, 1, 16)), ("A0b l.143-177", rng(A0b, 143, 177))],
}

BR = {  # token -> bridge row (differs) ; "SAME" -> same in both
    r"\theta": "BRIDGE:1/2 (scales exchanged)", r"\vartheta": "BRIDGE:1/2 (scales exchanged)",
    "v": "BRIDGE:1/2 (scales exchanged)", r"\sigma": "BRIDGE:2 (response-scale variance; sigma^2 of original units SAME)",
    "y": "BRIDGE:1 (standardised response y -> tilde y; generic y of a density SAME)",
    r"\DX": "BRIDGE:3", "d": "BRIDGE:3 (d_j; d of chi^2_d is a dummy: SAME)",
    r"\perp": "BRIDGE:4 (P^perp_1 -> C; 1^perp hyperplane SAME)", r"\SSq": "BRIDGE:5", "D": "BRIDGE:5 (\\mathsf D_S -> D_S)",
    r"\Dn": "BRIDGE:6", r"\Pin": "BRIDGE:6", r"\pis": "BRIDGE:6", "P*": "BRIDGE:6 (\\P^* -> \\Ps)",
    "mathcalP": "BRIDGE:4 (proof domain)",
}
SAME = set(r"""\mathsf \mathrm \mathcal \mathbf \operatorname \text \emph \textup \tfrac \frac \binom \sqrt \le \ge \leq \geq \in \notin
\subseteq \subset \cup \cap \setminus \mapsto \to \propto \preceq \succeq \ne \infty \int \sum \prod \sup \min \max \log \exp \det
\lmin \lambda \alpha \beta \Gamma \pi \phi \varpi \upsilon \zeta \varepsilon \epsilon \kappa \psi \chi \tau \circ \sigs \bstar
\one \R \set \abs \norm \ind \P \E \Px \Normal \IG \Om \Xr \yr \praw \pret \top \cdot \dots \ldots \quad \qquad \big \Big \bigg
\left \right \label \ref \eqref \citet \citep \item \begin \end \emph \enumerate \alph \bar \hat \tilde \rn \bbmin \PIP \HPM
\MPM \argmax \sd \Var \Corr \lfloor \rfloor \lceil \rceil \ \, \; \! \dagger \mathbf \Sz \sz \tstar \mu \nu \delta \rho \eta
\gamma \Sigma \Theta \xi \theta_min \paragraph \subsubsection \subsection \tilde \widehat \section \bar \underline \overline
\colon \mid \vert \lvert \rvert \lVert \rVert \langle \rangle \partial \nabla \times \otimes \star \ast \forall \exists
\liminf \limsup \lim \inf \arg \small \centering \toprule \midrule \bottomrule \caption \raggedright \arraybackslash
\linewidth \hline \table \tabular \center \fi \makeatletter \makeatother \tbp \sc \bf \it \rm \hbox \vbox \mathbb \S
\emptyset \sim \supp \supseteq \Pi \noindent \par \medskip \smallskip \bigskip \textbf \textit \footnote \todo \cite""".split())
LETTERS_SAME = set("ABCEFGHIJKLMNOPQRSTUVWXZabcefghijklmnopqrstuwxz")  # letters whose meaning does not change
# (P: the projections P_{X_S}, P_x; P^perp_1 is caught through \perp, P^* through "P*")

def symbols(text):
    text = "\n".join(l for l in text.split("\n") if not l.lstrip().startswith("%"))
    math = re.findall(r"\$\$(.+?)\$\$|\$(.+?)\$|\\\[(.+?)\\\]|\\begin\{(?:equation|align)\*?\}(.+?)\\end", text, re.S)
    out = []
    for groups in math:
        m = "".join(groups)
        for tok in re.findall(r"\\P\^\*|\\mathcal\s*P|\\[A-Za-z]+|(?<![\\A-Za-z])[A-Za-z](?![A-Za-z])", m):
            if tok == r"\P^*":
                tok = "P*"
            elif tok.startswith(r"\mathcal") and tok.endswith("P"):
                tok = "mathcalP"
            out.append(tok)
    return out

gaps = 0
for (lab, item), parts in ITEMS.items():
    toks = []
    for where, t in parts:
        toks += symbols(t)
    seen = {}
    for t in toks:
        if t in seen:
            continue
        if t in BR:
            seen[t] = BR[t]
        elif t in SAME or (len(t) == 1 and t in LETTERS_SAME):
            seen[t] = "SAME"
        else:
            seen[t] = "GAP"
    diff = {k: v for k, v in seen.items() if v != "SAME"}
    g = [k for k, v in diff.items() if v == "GAP"]
    gaps += len(g)
    print(f"{lab} ({item}) [{'; '.join(w for w, _ in parts)}]: {len(seen)} distinct symbols, "
          f"{len(diff) - len(g)} differ (bridged), {len(g)} gaps")
    for k, v in sorted(diff.items()):
        print(f"    {k:12s} {v}")
print("TOTAL GAPS:", gaps)
