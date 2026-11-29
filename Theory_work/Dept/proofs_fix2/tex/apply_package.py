#!/usr/bin/env python3
"""Apply the round-2 (G1-G10) fix package to a copy of paper_smcbvs/sections at writing/main 05290403.

Usage: python3 apply_package.py SECTIONS_DIR [--with-lock]
  SECTIONS_DIR  a COPY of Docs/Writing/paper_smcbvs/sections at 05290403 (edited in place).
  --with-lock   also apply the LOCK CHANGE proposals (G1, G2) to 03_theory.tex.
Before writing, verify every selected target against its SHA-256 at 05290403. Prepare all edits in memory from
those verified inputs. Each edit replaces the substring OLD, which must occur exactly once within the indicated
line range (or, for OLD=None, the whole line range), by NEW. Fragment bodies are fragment files after the line '%%'.
"""
import hashlib
import pathlib
import sys
HERE = pathlib.Path(__file__).resolve().parent
FR = HERE / 'fragments'

BASE_SHA256 = {
    '03_theory.tex': 'ebdac566ce675029d75623fd138deb9db072fcca7e7a77aac799c79d3cee4311',
    '05a_notation.tex': 'f51f67be4cef768daf9b665b9872eb5be2b011064ec4d704e8d2a12d8f1920fb',
    '05b_tools.tex': 'b6637d7d898d340187e8690dc66dcfe5412cf6eb2e00e58082c27dd92fbca445',
    '05c_cited.tex': '1fa16c35a01bd385122d2be87e87c4ba3863d946ab5df10928db0e347a73684a',
    '05d_design.tex': '93327198cddaa732db2e2d184df8ef91566567055b51ce3836c9335812171e4e',
    '05e_proof_D.tex': '37f2d827458ecb249b97012a3c900dbf09be590e6423d58fa1abf0c7805a6063',
    '05f_proof_S.tex': '91f7955e2cf6baab642be3960cc0ccf6d3d8b14ec71ede0a735279b666d17d0a',
    '05g_proof_M.tex': '1589dee324dd27127a450b4f24bbb774ea8acf7857ab8845c493e526cd0ac461',
    '05h_cited_proofs.tex': 'e3786eca5c6936cbdde25e57bc5bdeaaf318c0f8db5161bddaaf58afe4096d4f',
}


def body(name):
    lines = (FR / name).read_text(encoding='utf-8').splitlines(True)
    i = [l.rstrip('\n') for l in lines].index('%%') + 1
    return ''.join(lines[i:])

# (file, first line, last line, OLD substring or None, NEW text or fragment name)
EDITS = [
 # G3, G4 (Astra)
 ('05c_cited.tex', 177, 177, 'g_0,c_{\\rm bm})$', 'G4_05c_B11_constants.tex'),
 ('05c_cited.tex', 183, 183, 'c_{\\rm bm},g_0)$', 'G4_05c_B12_constants.tex'),
 ('05d_design.tex', 257, 257, 'depending only on $(\\eta,\\sz,A,\\mathbf c)$', 'G4_05d_B18_statement.tex'),
 ('05d_design.tex', 266, 266, 'depend only on $(\\eta,\\sz,A,\\mathbf c)$', 'G4_05d_B18_proof.tex'),
 ('05h_cited_proofs.tex', 833, 833, 'g_0,c_{\\rm bm})', 'G4_05h_nfd.tex'),
 ('05h_cited_proofs.tex', 837, 837, '$(\\sz,A,\\mathsf B,\\varphi_0,g_0)$', 'G4_05h_B42_multiplier.tex'),
 ('05h_cited_proofs.tex', 1048, 1049, None, 'G4_05h_B11_proof.tex'),
 ('05h_cited_proofs.tex', 1050, 'after', None, 'G3_05h_B11_close.tex'),
 # G6 (Astra), G7 (Astra, amended by Lead-Q)
 ('05h_cited_proofs.tex', 136, 137, 'For $s_0\\ge1$ this is', 'G6_05h_B37_overlap.tex'),
 ('05h_cited_proofs.tex', 892, 892, 'the case $J=\\emptyset$ of the display.', 'G7_05h_B42_lower.tex'),
 # G5 rows a, c, d, e, i, j, n, o, p (Fable-2): token edits, each OLD unique on its line
 ('05h_cited_proofs.tex', 672, 672, '\\mathcal C', '\\mathcal W'),  # G5(a)
 ('05h_cited_proofs.tex', 673, 673, '\\mathcal C_0', '\\mathcal W_0'),  # G5(a)
 ('05h_cited_proofs.tex', 681, 681, '\\mathcal C', '\\mathcal W'),  # G5(a)
 ('05h_cited_proofs.tex', 685, 685, '\\mathcal C_0', '\\mathcal W_0'),  # G5(a)
 ('05h_cited_proofs.tex', 687, 687, '\\mathcal C_0', '\\mathcal W_0'),  # G5(a)
 ('05h_cited_proofs.tex', 690, 690, '\\mathcal C_0', '\\mathcal W_0'),  # G5(a)
 ('05h_cited_proofs.tex', 693, 693, '\\mathcal C', '\\mathcal W'),  # G5(a)
 ('05h_cited_proofs.tex', 696, 696, '\\mathcal C_0', '\\mathcal W_0'),  # G5(a)
 ('05h_cited_proofs.tex', 698, 698, '\\mathcal C', '\\mathcal W'),  # G5(a)
 ('05g_proof_M.tex', 556, 556, 'let the rows $(x_i,\\yr_i)$, $i\\le n$, be i.i.d.\\ with', 'let the generic observation $(x,\\yr)$ satisfy'),  # G5(c)
 ('05g_proof_M.tex', 561, 561, 'is independent of $x$.', 'is independent of $x$, and let the data be $n$ independent copies of $(x,\\yr)$.'),  # G5(c)
 ('05h_cited_proofs.tex', 709, 709, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 711, 711, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 751, 751, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 754, 754, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 755, 755, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 757, 757, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 760, 760, '(d_1,e^{-t})', '(d_{\\rm tr},e^{-t})'),  # G5(d)
 ('05h_cited_proofs.tex', 760, 760, '\\,d_1\\log n', '\\,d_{\\rm tr}\\log n'),  # G5(d)
 ('05h_cited_proofs.tex', 764, 764, 'd_1', 'd_{\\rm tr}'),  # G5(d)
 ('05h_cited_proofs.tex', 73, 73, 'Put $x:=X_j$ and $B:=X_SX_S^\\top$', 'Put $B:=X_SX_S^\\top$'),  # G5(e)
 ('05h_cited_proofs.tex', 76, 76, 'x^\\top\\{I+(n+1)B\\}^{-1}x', 'X_j^\\top\\{I+(n+1)B\\}^{-1}X_j'),  # G5(e)
 ('05h_cited_proofs.tex', 77, 77, 'x^\\top(I+B)^{-1}x', 'X_j^\\top(I+B)^{-1}X_j'),  # G5(e)
 ('05h_cited_proofs.tex', 977, 977, '$\\mathsf d_S:=\\norm{(I-P_S)\\mu}^2$ satisfies', '$\\mathsf d_S:=\\norm{(I-P_S)\\mu}^2$ (formed here with $P_S$, not with $\\mathsf M_S$ as in the proof of Lemma~\\ref{lem:B-aux-core}) satisfies'),  # G5(i)
 ('05h_cited_proofs.tex', 899, 899, '$b_+:=8b_0(\\mathsf B+1)$', "$b'_+:=8b_0(\\mathsf B+1)$"),  # G5(j)
 ('05h_cited_proofs.tex', 899, 899, '\\mathrm{ig}_{b_+}(v)', "\\mathrm{ig}_{b'_+}(v)"),  # G5(j)
 ('05h_cited_proofs.tex', 904, 904, '(2b_++\\mathsf Q_{\\Sz})', "(2b'_++\\mathsf Q_{\\Sz})"),  # G5(j)
 ('05h_cited_proofs.tex', 905, 905, '\\frac{b_+}{b_-}', "\\frac{b'_+}{b_-}"),  # G5(j)
 ('05h_cited_proofs.tex', 905, 905, '\\mathsf m_{b_+}', "\\mathsf m_{b'_+}"),  # G5(j)
 ('05h_cited_proofs.tex', 910, 910, '\\mathsf m_{b_+}', "\\mathsf m_{b'_+}"),  # G5(j)
 ('05h_cited_proofs.tex', 924, 924, '\\mathsf m_{b_+}', "\\mathsf m_{b'_+}"),  # G5(j)
 ('05h_cited_proofs.tex', 348, 348, "$S_l:=S\\cup\\{j_1,\\dots,j_l\\}$. Each $S_l$ with $l\\ge1$ has $1\\le\\abs{S_l}\\le q'$, so $\\lmin(G_{S_l})", "$T_l:=S\\cup\\{j_1,\\dots,j_l\\}$ for $0\\le l\\le r$, so that $T_0=S$. Each $T_l$ with $l\\ge1$ has $1\\le\\abs{T_l}\\le q'$, so $\\lmin(G_{T_l})"),  # G5(n)
 ('05h_cited_proofs.tex', 351, 351, '\\frac{\\mathsf D_{S_l}}{\\mathsf D_{S_{l-1}}}', '\\frac{\\mathsf D_{T_l}}{\\mathsf D_{T_{l-1}}}'),  # G5(n)
 ('05h_cited_proofs.tex', 443, 443, 'for every $c>0$.', 'for every $c>0$. Likewise $u^\\top\\mathsf e=u^\\top e$ for every $u\\in\\one^\\perp$, in particular for $u=\\mu$ and $u=(I-\\mathsf M_S)\\mu$. So $\\norm{P_Se}^2$, $e^\\top\\mathsf M^{(c)}_Se$ and $e^\\top(I-\\mathsf M_S)\\mu$ do not change when $e$ is replaced by $\\mathsf e$.'),  # G5(o)
 ('05h_cited_proofs.tex', 896, 896, '\\E\\big[', '\\E_e\\big['),  # G5(p)
 ('05h_cited_proofs.tex', 928, 928, '\\E\\{', '\\E_e\\{'),  # G5(p)
 ('05h_cited_proofs.tex', 930, 930, '\\E\\big[', '\\E_e\\big['),  # G5(p)
 ('05h_cited_proofs.tex', 940, 940, '\\E[', '\\E_e['),  # G5(p)
 ('05h_cited_proofs.tex', 956, 956, '\\E\\Big[', '\\E_e\\Big['),  # G5(p)
 ('05h_cited_proofs.tex', 962, 962, '\\E[', '\\E_e['),  # G5(p)
 ('05h_cited_proofs.tex', 1017, 1017, '\\E[', '\\E_e['),  # G5(p)
 ('05h_cited_proofs.tex', 1036, 1036, '\\E[', '\\E_e['),  # G5(p)
]
LOCK = [
 ('03_theory.tex', 249, 249, 'When $p\\ge n/2$ our cap $K=\\lfloor n/2\\rfloor$ is of order $n$, far larger', 'LOCK_03_G1_cap_comparison.tex'),
 ('03_theory.tex', 453, 454, None, 'LOCK_03_G1_cap_prior.tex'),
 ('03_theory.tex', 568, 570, None, 'LOCK_03_G2_lower_bound.tex'),
]


def text(new, substring):
    if new.endswith('.tex') and '\n' not in new:
        new = body(new)
        if substring:
            assert new.endswith('\n') and new.count('\n') == 1, new
            new = new[:-1]
    return new


def main():
    sec = pathlib.Path(sys.argv[1])
    edits = list(EDITS) + (LOCK if '--with-lock' in sys.argv else [])
    byfile = {}
    for e in edits:
        byfile.setdefault(e[0], []).append(e)
    inputs = {}
    for f in byfile:
        path = sec / f
        if not path.is_file() or path.is_symlink():
            sys.exit(f'{path}: expected a regular file at 05290403')
        data = path.read_bytes()
        if hashlib.sha256(data).hexdigest() != BASE_SHA256[f]:
            sys.exit(f'{path}: SHA-256 differs from 05290403')
        inputs[f] = data.decode('utf-8').splitlines(True)
    outputs = {}
    for f, es in byfile.items():
        lines = inputs[f]
        # group edits by line range; several substring edits may share one range, other ranges must be disjoint
        groups = {}
        for (_, a, b, old, new) in es:
            groups.setdefault((a, b), []).append((old, new))
        spans = sorted((a, a if b == 'after' else b) for (a, b) in groups)
        for (a1, b1), (a2, b2) in zip(spans, spans[1:]):
            assert b1 < a2, (f, 'overlapping line ranges', (a1, b1), (a2, b2))
        for (a, b) in sorted(groups, key=lambda k: -k[0]):
            group = groups[(a, b)]
            if b == 'after':
                assert len(group) == 1
                new = text(group[0][1], False)
                lines[a:a] = [new if new.endswith('\n') else new + '\n']
                continue
            if any(old is None for old, _ in group):
                assert len(group) == 1
                new = text(group[0][1], False)
                lines[a-1:b] = [new if new.endswith('\n') else new + '\n']
                continue
            block = ''.join(lines[a-1:b])
            for old, new in group:
                assert block.count(old) == 1, (f, a, b, old)
                block = block.replace(old, text(new, True))
            lines[a-1:b] = [block]
        outputs[f] = ''.join(lines)
    for filename, content in outputs.items():
        (sec / filename).write_text(content, encoding='utf-8')
        print('applied', filename)


if __name__ == '__main__':
    main()
