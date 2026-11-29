#!/usr/bin/env python3
"""Apply the proofs-appendix fix package to a copy of paper_smcbvs/sections at writing/main c4255bef.

Usage: python3 apply_package.py SECTIONS_DIR [--with-lock] [--with-f5]
  SECTIONS_DIR  a COPY of Docs/Writing/paper_smcbvs/sections at c4255bef (edited in place).
  --with-lock   also apply the two LOCK CHANGE proposals (F16, F17) to 03_theory.tex.
  --with-f5     also apply the F5 recommendation to 01_model.tex.
Each edit names the target line range at c4255bef and checks that the old text is found exactly once.
Fragment bodies are the fragment files minus their leading '%' header (or up to a line '%%').
"""
import pathlib, sys
HERE = pathlib.Path(__file__).resolve().parent
FR = HERE / 'fragments'

def body(name):
    lines = (FR / name).read_text().splitlines(True)
    if any(l.rstrip('\n') == '%%' for l in lines):
        i = [l.rstrip('\n') for l in lines].index('%%') + 1
    else:
        i = 0
        while i < len(lines) and lines[i].startswith('%'):
            i += 1
    return ''.join(lines[i:])

# (file, first line, last line, mode, fragment-or-text, old substring or None)
#   mode 'replace': replace lines a..b (or only the substring `old` inside them) by the body
#   mode 'after'  : insert the body after line b
EDITS = [
 ('05_proofs.tex', 4, 5, 'replace',
  "% The parts are kept in separate files: notation (05a), deterministic tools (05b), results used by the assemblies (05c),\n"
  "% random design (05d), proofs of Theorem 3.1 (05e), of Theorem 3.3 and Corollary 3.5 (05f), of Theorem 3.6 and Corollary 3.7 (05g),\n"
  "% proofs of the results of 05c (05h).\n", None),
 ('05_proofs.tex', 13, 14, 'replace',
  "Section~\\ref{sec:B-cited} the results on which the assemblies rest (proved in Section~\\ref{sec:B-cited-proofs}),",
  "Section~\\ref{sec:B-cited} the results that the proofs use without proof,"),
 ('05_proofs.tex', 26, 26, 'after',
  "\\IfFileExists{sections/05h_cited_proofs.tex}{\\input{sections/05h_cited_proofs}}{}\n", None),
 ('05a_notation.tex', 71, 71, 'replace', '05a_F2_notation_row.tex', None),
 ('05b_tools.tex', 97, 98, 'replace', '05b_B2c_score.tex', None),
 ('05b_tools.tex', 99, 99, 'replace', '05b_B2d_score.tex', None),
 ('05b_tools.tex', 105, 105, 'replace', '05b_B2f_score.tex', None),
 ('05b_tools.tex', 146, 152, 'replace', '05b_B3a_scale.tex', None),
 ('05b_tools.tex', 189, 190, 'replace', '05b_F11_scale_remark.tex',
  "Quantities that depend on the design alone, such as $\\vartheta^*$\nof Section~\\ref{sec:B-notation}, are unaffected, because $\\Xr$ is unchanged.\n"),
 ('05b_tools.tex', 212, 227, 'replace', '05b_B4_hell_proof.tex', None),
 ('05c_cited.tex', 1, 11, 'replace', '05c_intro.tex', None),
 ('05c_cited.tex', 30, 30, 'replace', '05c_F12_tail.tex', None),
 ('05c_cited.tex', 131, 131, 'replace', '05c_CX_pointer.tex',
  "and $C_X$ is a constant of the proof, through the following\n"),
 ('05c_cited.tex', 151, 159, 'replace', '05c_F2_csel_eq.tex', None),
 ('05c_cited.tex', 168, 169, 'replace', '05c_F10_fd_thresholds.tex', None),
 ('05d_design.tex', 42, 42, 'replace', '05d_F13_window.tex', None),
 ('05d_design.tex', 55, 56, 'replace', '05d_F15_centering.tex', None),
 ('05d_design.tex', 191, 191, 'after', '05d_F2_csel_remark.tex', None),
 ('05d_design.tex', 225, 255, 'replace', '05d_F10_unif_proof.tex', None),
 ('05e_proof_D.tex', 13, 15, 'replace', '05e_F14_uniformity.tex', None),
 ('05g_proof_M.tex', 547, 547, 'after', '05g_F3_below_threshold.tex', None),
]
LOCK = [
 ('03_theory.tex', 54, 54, 'replace', 'LOCK_03_F16_empty_truth.tex', None),
 ('03_theory.tex', 429, 429, 'replace', 'LOCK_03_F17_cap.tex', None),
]
F5 = [
 ('01_model.tex', 53, 53, 'replace', '$X_j$ of $X$ then has mean zero and $\\norm{X_j}^2', '$x_j$ of $X$ then has mean zero and $\\norm{x_j}^2'),
 ('01_model.tex', 141, 141, 'replace', 'If $X_j$ is orthogonal', 'If $x_j$ is orthogonal'),
]

def main():
    sec = pathlib.Path(sys.argv[1])
    edits = list(EDITS) + (LOCK if '--with-lock' in sys.argv else []) + (F5 if '--with-f5' in sys.argv else [])
    byfile = {}
    for e in edits:
        byfile.setdefault(e[0], []).append(e)
    for f, es in byfile.items():
        lines = (sec / f).read_text().splitlines(True)
        for (_, a, b, mode, frag, old) in sorted(es, key=lambda e: (-e[2], -e[1])):
            new = body(frag) if frag.endswith('.tex') else frag
            if not new.endswith('\n') and old is None:
                new += '\n'
            block = ''.join(lines[a-1:b])
            if mode == 'after':
                lines[b:b] = [new]
            elif old is None:
                lines[a-1:b] = [new]
            else:
                assert block.count(old) == 1, (f, a, b, old, block)
                lines[a-1:b] = [block.replace(old, new)]
        (sec / f).write_text(''.join(lines))
        print('patched', f, len(es), 'edit(s)')
    print('copy 05h_cited_proofs.tex into', sec)
    (sec / '05h_cited_proofs.tex').write_text((HERE / '05h_cited_proofs.tex').read_text())

if __name__ == '__main__':
    main()
