#!/usr/bin/env python3
"""Apply the A6 (bounded signal-to-noise ratio, LOCK v1.1) package to a copy of paper_smcbvs/sections at
writing/main 0fd2cb7c.

Usage: python3 apply_package.py SECTIONS_DIR [--with-lock]
  SECTIONS_DIR  a COPY of Docs/Writing/paper_smcbvs/sections at 0fd2cb7c (edited in place).
  --with-lock   also apply the LOCK CHANGE edits to 03_theory.tex (the new Assumption A6 and its consequences
                in Section 3).  The appendix edits assume the new A6, so the package is meant to be applied
                with this flag; without it only Appendix B changes.
Before writing, verify every selected target against its SHA-256 at 0fd2cb7c. Prepare all edits in memory from
those verified inputs. Each edit replaces the substring OLD, which must occur exactly once within the indicated
line range (or, for OLD=None, the whole line range), by NEW; (first, 'after') inserts NEW after line `first`.
Fragment bodies are fragment files after the line '%%'. Line numbers are those of the files at 0fd2cb7c.
"""
import hashlib
import pathlib
import sys
HERE = pathlib.Path(__file__).resolve().parent
FR = HERE / 'fragments'

BASE_SHA256 = {'03_theory.tex': '939da452bfabeac48063ccb06f9d6825f983366d5b4adac428e65d568782d804',
 '05a_notation.tex': 'f51f67be4cef768daf9b665b9872eb5be2b011064ec4d704e8d2a12d8f1920fb',
 '05b_tools.tex': 'b6637d7d898d340187e8690dc66dcfe5412cf6eb2e00e58082c27dd92fbca445',
 '05c_cited.tex': '1c082eaf8ef728b35b54b66d05283257be12eb6cc912618290b0f3c14cf0dd0d',
 '05d_design.tex': 'e3849ec3f1fd210d142efc6e7427a12582735f9ecab29d65de4029fda92d37c4',
 '05e_proof_D.tex': '37f2d827458ecb249b97012a3c900dbf09be590e6423d58fa1abf0c7805a6063',
 '05f_proof_S.tex': '91f7955e2cf6baab642be3960cc0ccf6d3d8b14ec71ede0a735279b666d17d0a',
 '05g_proof_M.tex': '6e867ddf9e995a2408209fa7c696d2e96bcdecae80c69b1ab290a9d3bfbf1555',
 '05h_cited_proofs.tex': '0f224555c4bb9f034fe57116bdc3b60f2d23ddd01a7c12950e5b6b22e5bb121f'}


def body(name):
    lines = (FR / name).read_text(encoding='utf-8').splitlines(True)
    i = [l.rstrip('\n') for l in lines].index('%%') + 1
    return ''.join(lines[i:])

# (file, first line, last line or 'after', OLD substring or None, NEW text or fragment name)
EDITS = [
 ('05a_notation.tex', 66, 66, '$c_\\psi$, $\\bar b$ &', '$c_\\psi$, $\\bar\\kappa$ &'),
 ('05a_notation.tex', 94, 94, "$\\mathcal E_{\\rm des}(q)$, $q'$ & design events at a window $q$; $q'=\\min(q,p)$ &", "$\\mathcal E_{\\rm des}(q)$, $\\mathcal E_0$, $\\mathcal E^+_{\\rm des}(q)$, $q'$ & design events at a window $q$; signal event $\\mathcal E_0$ and $\\mathcal E^+_{\\rm des}(q)=\\mathcal E_{\\rm des}(q)\\cap\\mathcal E_0$; $q'=\\min(q,p)$ &"),
 ('05a_notation.tex', 95, 95, '$\\mathcal E_{\\rm des}(q_n(M))$ in Section~\\ref{sec:B-proof-D}', '$\\mathcal E^+_{\\rm des}(q_n(M))$ in Section~\\ref{sec:B-proof-D}'),
 ('05a_notation.tex', 99, 99, '$M_E$, $M_C$ & $2s^2\\bar b^2$, $2s\\bar b^2$ &', '$M_E$, $M_C$, $M^{\\rm sel}_E$ & $2\\bar\\kappa$, $16\\bar\\kappa/c_\\psi$ (Theorem~\\ref{thm:th-dist}); $2s^2\\bar\\kappa/\\varphi^2$ (Theorem~\\ref{thm:th-select}) &'),
 ('05b_tools.tex', 155, 155, 'The standardised effects $b_j$ are unchanged, so', 'The standardised effects $b_j$ and the ratio $\\Var(x^\\top\\bstar)/\\sigs^2$ are unchanged, so'),
 ('05c_cited.tex', 87, 'after', None, 'A6_05c_signal_event.tex'),
 ('05c_cited.tex', 94, 95, None, 'A6_05c_conc_b.tex'),
 ('05d_design.tex', 7, 7, '$\\mathcal E_2(q)$, $\\mathcal E_{\\rm des}(q)$ and the constants', '$\\mathcal E_2(q)$, $\\mathcal E_{\\rm des}(q)$, $\\mathcal E_0$, $\\mathcal E^+_{\\rm des}(q)$ and the constants'),
 ('05d_design.tex', 10, 12, None, 'A6_05d_constants.tex'),
 ('05d_design.tex', 20, 'after', None, 'A6_05d_des_Pplus.tex'),
 ('05d_design.tex', 32, 36, None, 'A6_05d_des_iv.tex'),
 ('05d_design.tex', 53, 'after', None, 'A6_05d_des_Pplus_proof.tex'),
 ('05d_design.tex', 60, 61, None, 'A6_05d_des_iv_proof.tex'),
 ('05d_design.tex', 70, 70, 'Second, $\\mathcal E_{\\rm des}(q)$ is a function of $x_1,\\dots,x_n$; the proofs condition on it before the', 'Second, $\\mathcal E_{\\rm des}(q)$ and $\\mathcal E^+_{\\rm des}(q)$ are functions of $x_1,\\dots,x_n$; the proofs condition on them before the'),
 ('05d_design.tex', 101, 101, '(E; $M_E$): $\\norm\\mu^2\\le nM_E$.', '(E; $M^{\\rm sel}_E$): $\\norm\\mu^2\\le nM^{\\rm sel}_E$.'),
 ('05d_design.tex', 113, 113, 'The constants $(M_E,\\varphi_0,g_0,c_\\beta)$ depend only on $(s,\\bar b,\\varphi,c_\\psi,C_\\beta)$', 'The constants $(M^{\\rm sel}_E,\\varphi_0,g_0,c_\\beta)$ depend only on $(s,\\bar\\kappa,\\varphi,c_\\psi,C_\\beta)$'),
 ('05d_design.tex', 131, 136, None, 'A6_05d_floor_step2.tex'),
 ('05e_proof_D.tex', 28, 28, '$\\mathsf B=M_E=2s^2\\bar b^2$', '$\\mathsf B=M_E=2\\bar\\kappa$'),
 ('05e_proof_D.tex', 29, 29, "$\\mathsf B'=M_C=2s\\bar b^2$", "$\\mathsf B'=M_C=16\\bar\\kappa/c_\\psi$"),
 ('05e_proof_D.tex', 31, 31, '$(s,A,\\bar b,c_\\psi)$', '$(s,A,\\bar\\kappa,c_\\psi)$'),
 ('05e_proof_D.tex', 36, 36, '$(s,A,c_\\psi,\\bar b)$, a fortiori only on $(s,A,L,c_\\psi,\\bar b)$', '$(s,A,c_\\psi,\\bar\\kappa)$, a fortiori only on $(s,A,L,c_\\psi,\\bar\\kappa)$'),
 ('05e_proof_D.tex', 44, 44, '$(s,A,L,c_\\psi,\\bar b)$', '$(s,A,L,c_\\psi,\\bar\\kappa)$'),
 ('05e_proof_D.tex', 65, 65, 'The design event of this section is taken at the window $q_n(M)$:', 'The design event of this section is taken at the window $q_n(M)$ and includes the signal event $\\mathcal E_0$ of Section~\\ref{sec:B-cited}:'),
 ('05e_proof_D.tex', 67, 67, '\\mathcal E^M_{\\rm des}:=\\mathcal E_{\\rm des}(q_n(M))=\\mathcal E_1\\cap\\mathcal E_2(q_n(M)).', '\\mathcal E^M_{\\rm des}:=\\mathcal E^+_{\\rm des}(q_n(M))=\\mathcal E_1\\cap\\mathcal E_2(q_n(M))\\cap\\mathcal E_0.'),
 ('05e_proof_D.tex', 135, 135, '$(s,A,L,c_\\psi,\\bar b)$', '$(s,A,L,c_\\psi,\\bar\\kappa)$'),
 ('05e_proof_D.tex', 150, 150, 'Assumptions~\\ref{a:th-sparse}--\\ref{a:th-bs} hold with the same constants.', 'Assumptions~\\ref{a:th-sparse}--\\ref{a:th-bs} hold with the same constants; for Assumption~\\ref{a:th-bs}, $\\Var(x^\\top\\tilde\\beta)=\\Var(x^\\top\\bstar)/\\sigs^2\\le\\bar\\kappa$, and the event $\\mathcal E_0$ is the same for both problems.'),
 ('05e_proof_D.tex', 169, 169, '(Lemma~\\ref{lem:B-des}(P)). On $\\mathcal E^M_{\\rm des}$ the', '(Lemma~\\ref{lem:B-des}(P)); and $\\sz\\le q_n(M)$ (Lemma~\\ref{lem:B-des}(P$^+$)). On $\\mathcal E^M_{\\rm des}$ the'),
 ('05e_proof_D.tex', 171, 171, 'unit noise; Assumptions~\\ref{a:th-sparse} and~\\ref{a:th-bs}); and', 'unit noise; Assumption~\\ref{a:th-bs}, and Assumption~\\ref{a:th-nec} through $q_n(M)$ for (C)); and'),
 ('05e_proof_D.tex', 173, 173, 'By Lemma~\\ref{lem:B-des}(P) and $p\\le n^A$,', 'By Lemma~\\ref{lem:B-des}(P$^+$) and $p\\le n^A$,'),
 ('05e_proof_D.tex', 174, 177, None, 'A6_05e_step4_bound.tex'),
 ('05e_proof_D.tex', 191, 191, 'Lemma~\\ref{lem:B-des}(P) with $p\\le n^A$, as in Step~4,', 'Lemma~\\ref{lem:B-des}(P$^+$) with $p\\le n^A$, as in Step~4,'),
 ('05f_proof_S.tex', 24, 25, None, 'A6_05f_step0_scale.tex'),
 ('05f_proof_S.tex', 34, 34, '\\mathbf c:=(M_E,\\varphi_0,g_0,c_\\beta)=(2s^2\\bar b^2,', '\\mathbf c:=(M^{\\rm sel}_E,\\varphi_0,g_0,c_\\beta)=(2s^2\\bar\\kappa/\\varphi^2,'),
 ('05f_proof_S.tex', 36, 36, '$(s,\\bar b,\\varphi,c_\\psi,C_\\beta)$', '$(s,\\bar\\kappa,\\varphi,c_\\psi,C_\\beta)$'),
 ('05f_proof_S.tex', 39, 39, '(E; $M_E$)', '(E; $M^{\\rm sel}_E$)'),
 ('05f_proof_S.tex', 47, 47, '$\\mathsf B=M_E$', '$\\mathsf B=M^{\\rm sel}_E$'),
 ('05f_proof_S.tex', 79, 79, '$(\\eta,s,A,\\bar b,\\varphi,c_\\psi,C_\\beta)$', '$(\\eta,s,A,\\bar\\kappa,\\varphi,c_\\psi,C_\\beta)$'),
 ('05f_proof_S.tex', 101, 101, '$(s,A,L,c_\\psi,\\bar b,\\varphi,C_\\beta)$', '$(s,A,L,c_\\psi,\\bar\\kappa,\\varphi,C_\\beta)$'),
 ('05f_proof_S.tex', 154, 154, '$(s,A,L,c_\\psi,\\bar b,\\varphi,C_\\beta)$', '$(s,A,L,c_\\psi,\\bar\\kappa,\\varphi,C_\\beta)$'),
 ('05f_proof_S.tex', 168, 168, '$\\mathsf B=M_E$', '$\\mathsf B=M^{\\rm sel}_E$'),
 ('05f_proof_S.tex', 174, 174, '$(s,A,\\bar b,\\varphi,c_\\psi,C_\\beta)$', '$(s,A,\\bar\\kappa,\\varphi,c_\\psi,C_\\beta)$'),
 ('05g_proof_M.tex', 511, 511, None, 'A6_05g_red_e.tex'),
 ('05g_proof_M.tex', 521, 521, '$\\Corr(x_T)$. $b^{\\mathcal C}_j$ and Assumption~\\ref{a:th-id}(a)', 'A6_05g_red_e_proof.tex'),
 ('05g_proof_M.tex', 531, 531, '$(s_{\\mathcal C},A,L,c_\\psi,\\bar b)$', '$(s_{\\mathcal C},A,L,c_\\psi,\\bar\\kappa)$'),
 ('05h_cited_proofs.tex', 233, 239, None, 'A6_05h_conc_b_proof.tex'),
]
# LOCK CHANGE: every edit of Section 3 (applied with --with-lock)
LOCK = [
 ('03_theory.tex', 206, 208, None, 'LOCK_03_A6_statement.tex'),
 ('03_theory.tex', 210, 212, None, 'LOCK_03_A6_words.tex'),
 ('03_theory.tex', 214, 218, None, 'LOCK_03_A6_fair.tex'),
 ('03_theory.tex', 220, 223, None, 'LOCK_03_A6_use.tex'),
 ('03_theory.tex', 229, 229, '$s,A,L,c_\\psi,\\bar b$', '$s,A,L,c_\\psi,\\bar\\kappa$'),
 ('03_theory.tex', 355, 355, '$(s,A,L,c_\\psi,\\bar b,\\varphi,C_\\beta)$', '$(s,A,L,c_\\psi,\\bar\\kappa,\\varphi,C_\\beta)$'),
 ('03_theory.tex', 567, 569, 'those hold, since they concern sets of candidates only. Assumptions~\\ref{a:th-bs} and~\\ref{a:th-id}(b) are not\ninherited, since the effects $b^{\\mathcal C}_j$ are measured in units of $\\sigma_{\\mathcal C}$, and\nAssumption~\\ref{a:th-id}(a) is not inherited, since it is anchored at $\\Sz^{\\mathcal C}$ rather than $\\Sz$.', 'LOCK_03_A6_inherited.tex'),
 ('03_theory.tex', 518, 518, 'Without nonsingularity $\\beta^{\\mathcal C}$ is not unique and the equivalence fails.', 'LOCK_03_Ga_remark.tex'),
]


def text(new, substring):
    if new.endswith('.tex') and '\n' not in new:
        new = body(new)
        if substring:
            assert new.endswith('\n'), new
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
            sys.exit(f'{path}: expected a regular file at 0fd2cb7c')
        data = path.read_bytes()
        if hashlib.sha256(data).hexdigest() != BASE_SHA256[f]:
            sys.exit(f'{path}: SHA-256 differs from 0fd2cb7c')
        inputs[f] = data.decode('utf-8').splitlines(True)
    outputs = {}
    for f, es in byfile.items():
        lines = inputs[f]
        # group edits by line range; several substring edits may share one range, other ranges must be disjoint
        groups = {}
        for (_, a, b, old, new) in es:
            groups.setdefault((a, b), []).append((old, new))
        spans = sorted((a + 0.5, a + 0.5) if b == 'after' else (a, b) for (a, b) in groups)
        for (a1, b1), (a2, b2) in zip(spans, spans[1:]):
            assert b1 < a2, (f, 'overlapping line ranges', (a1, b1), (a2, b2))
        for (a, b) in sorted(groups, key=lambda k: -(k[0] + (0.5 if k[1] == 'after' else 0))):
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
