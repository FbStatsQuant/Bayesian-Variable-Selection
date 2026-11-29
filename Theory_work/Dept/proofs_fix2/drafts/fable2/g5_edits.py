#!/usr/bin/env python3
"""G5 rename bundle (Fable-2 draft): the approved/amended edits as data, with a checker.

Every edit is (row, file, line at 05290403, old substring, new substring). Each old substring occurs exactly once
on its line; no edit changes the number of lines, so all line numbers stay those of 05290403.

Usage:
  python3 g5_edits.py check  SECTIONS_DIR           verify every old substring against an unedited copy
  python3 g5_edits.py apply  SECTIONS_DIR           edit a COPY of .../paper_smcbvs/sections in place
  python3 g5_edits.py table                         print the edit table (Markdown) used in NOTES.md
  python3 g5_edits.py fragments SECTIONS_DIR OUTDIR write the prose fragments from an unedited copy
"""
import pathlib
import sys

G, H = '05g_proof_M.tex', '05h_cited_proofs.tex'

EDITS = [
 # --- a: VC class in the proof of lem:B-aux-transfer (class letters only; member sets C_{a,u,r}, C_k, C stay)
 ('a', H, 672, r'\mathcal C', r'\mathcal W'),
 ('a', H, 673, r'\mathcal C_0', r'\mathcal W_0'),
 ('a', H, 681, r'\mathcal C', r'\mathcal W'),
 ('a', H, 685, r'\mathcal C_0', r'\mathcal W_0'),
 ('a', H, 687, r'\mathcal C_0', r'\mathcal W_0'),
 ('a', H, 690, r'\mathcal C_0', r'\mathcal W_0'),
 ('a', H, 693, r'\mathcal C', r'\mathcal W'),
 ('a', H, 696, r'\mathcal C_0', r'\mathcal W_0'),
 ('a', H, 698, r'\mathcal C', r'\mathcal W'),
 # --- c: statement of lem:B-aux-below (generic law first, then the copies; no row x_i beside coordinate x_1)
 ('c', G, 556, r'let the rows $(x_i,\yr_i)$, $i\le n$, be i.i.d.\ with',
               r'let the generic observation $(x,\yr)$ satisfy'),
 ('c', G, 561, r'is independent of $x$.',
               r'is independent of $x$, and let the data be $n$ independent copies of $(x,\yr)$.'),
 # --- d: d_1 -> d_{\rm tr} in the proof of prop:B-contract
 ('d', H, 709, r'd_1', r'd_{\rm tr}'),
 ('d', H, 711, r'd_1', r'd_{\rm tr}'),
 ('d', H, 751, r'd_1', r'd_{\rm tr}'),
 ('d', H, 754, r'd_1', r'd_{\rm tr}'),
 ('d', H, 755, r'd_1', r'd_{\rm tr}'),
 ('d', H, 757, r'd_1', r'd_{\rm tr}'),
 ('d', H, 760, r'(d_1,e^{-t})', r'(d_{\rm tr},e^{-t})'),
 ('d', H, 760, r'\,d_1\log n', r'\,d_{\rm tr}\log n'),
 ('d', H, 764, r'd_1', r'd_{\rm tr}'),
 # --- e: proof of lem:B-aux-det(b): write the column X_j, not x
 ('e', H, 73, r'Put $x:=X_j$ and $B:=X_SX_S^\top$', r'Put $B:=X_SX_S^\top$'),
 ('e', H, 76, r'x^\top\{I+(n+1)B\}^{-1}x', r'X_j^\top\{I+(n+1)B\}^{-1}X_j'),
 ('e', H, 77, r'x^\top(I+B)^{-1}x', r'X_j^\top(I+B)^{-1}X_j'),
 # --- i: one clause where lem:B-aux-fd re-defines the lost signal
 ('i', H, 977, r'$\mathsf d_S:=\norm{(I-P_S)\mu}^2$ satisfies',
               r'$\mathsf d_S:=\norm{(I-P_S)\mu}^2$ (formed here with $P_S$, not with $\mathsf M_S$ as in the proof of '
               r'Lemma~\ref{lem:B-aux-core}) satisfies'),
 # --- j: b_+ -> b'_+ in Step 3 of the proof of lem:B-aux-fd (b_- has the same value in both proofs and stays)
 ('j', H, 899, r'$b_+:=8b_0(\mathsf B+1)$', r"$b'_+:=8b_0(\mathsf B+1)$"),
 ('j', H, 899, r'\mathrm{ig}_{b_+}(v)', r"\mathrm{ig}_{b'_+}(v)"),
 ('j', H, 904, r'(2b_++\mathsf Q_{\Sz})', r"(2b'_++\mathsf Q_{\Sz})"),
 ('j', H, 905, r'\frac{b_+}{b_-}', r"\frac{b'_+}{b_-}"),
 ('j', H, 905, r'\mathsf m_{b_+}', r"\mathsf m_{b'_+}"),
 ('j', H, 910, r'\mathsf m_{b_+}', r"\mathsf m_{b'_+}"),
 ('j', H, 924, r'\mathsf m_{b_+}', r"\mathsf m_{b'_+}"),
 # --- n: chain of sets in the proof of prop:B-conc(f): T_l, so that the start is not typeset as S_0
 ('n', H, 348, r'$S_l:=S\cup\{j_1,\dots,j_l\}$. Each $S_l$ with $l\ge1$ has $1\le\abs{S_l}\le q'+"'"+r'$, so $\lmin(G_{S_l})',
               r'$T_l:=S\cup\{j_1,\dots,j_l\}$ for $0\le l\le r$, so that $T_0=S$. Each $T_l$ with $l\ge1$ has '
               r'$1\le\abs{T_l}\le q'+"'"+r'$, so $\lmin(G_{T_l})'),
 ('n', H, 351, r'\frac{\mathsf D_{S_l}}{\mathsf D_{S_{l-1}}}', r'\frac{\mathsf D_{T_l}}{\mathsf D_{T_{l-1}}}'),
 # --- o: say once, in the proof of lem:B-aux-core, why e and \mathsf e may be mixed
 ('o', H, 443, r'for every $c>0$.',
               r'for every $c>0$. Likewise $u^\top\mathsf e=u^\top e$ for every $u\in\one^\perp$, in particular for '
               r'$u=\mu$ and $u=(I-\mathsf M_S)\mu$. So $\norm{P_Se}^2$, $e^\top\mathsf M^{(c)}_Se$ and '
               r'$e^\top(I-\mathsf M_S)\mu$ do not change when $e$ is replaced by $\mathsf e$.'),
 # --- p: \E -> \E_e in the proof of lem:B-aux-fd
 ('p', H, 896, r'\E\big[', r'\E_e\big['),
 ('p', H, 928, r'\E\{', r'\E_e\{'),
 ('p', H, 930, r'\E\big[', r'\E_e\big['),
 ('p', H, 940, r'\E[', r'\E_e['),
 ('p', H, 956, r'\E\Big[', r'\E_e\Big['),
 ('p', H, 962, r'\E[', r'\E_e['),
 ('p', H, 1017, r'\E[', r'\E_e['),
 ('p', H, 1036, r'\E[', r'\E_e['),
 # --- q: C_t -> C_{\rm add} (constants of lem:B-aux-fd)
 ('q', H, 818, r'C_t:=', r'C_{\rm add}:='),
 ('q', H, 818, r':=C_t\,r_n', r':=C_{\rm add}\,r_n'),
 ('q', H, 1018, r'C_t^{\,j_0+1}', r'C_{\rm add}^{\,j_0+1}'),
 ('q', H, 1019, r'C_t^{\,j_0+1}', r'C_{\rm add}^{\,j_0+1}'),
 ('q', H, 1031, r'C_t^{\,j_0+1}', r'C_{\rm add}^{\,j_0+1}'),
 ('q', H, 1031, r'\mathsf k_0C_t', r'\mathsf k_0C_{\rm add}'),
 ('q', H, 1036, r'\mathsf k_0C_t', r'\mathsf k_0C_{\rm add}'),
]

# prose fragments (whole-line replacements built from the edits above): name -> (file, first line, last line)
FRAGMENTS = {
 'G5_05g_c_below_statement.tex': (G, 556, 561),
 'G5_05h_e_det_column.tex': (H, 73, 77),
 'G5_05h_n_conc_chain.tex': (H, 347, 352),
 'G5_05h_o_core_noise.tex': (H, 442, 443),
 'G5_05h_i_fd_lost_signal.tex': (H, 976, 977),
}


def load(d):
    return {f: (pathlib.Path(d) / f).read_text().split('\n') for f in {e[1] for e in EDITS}}


def check(d):
    files, bad = load(d), 0
    for row, f, ln, old, new in EDITS:
        n = files[f][ln - 1].count(old)
        if n != 1:
            bad += 1
            print(f'FAIL row {row} {f}:{ln} old occurs {n} times: {old!r}')
    # overlap check: two edits on one line must not touch overlapping spans
    by = {}
    for row, f, ln, old, new in EDITS:
        s = files[f][ln - 1].find(old)
        by.setdefault((f, ln), []).append((s, s + len(old), row))
    for k, v in by.items():
        v.sort()
        for a, b in zip(v, v[1:]):
            if a[1] > b[0]:
                bad += 1
                print('FAIL overlap', k, a, b)
    print(f'{len(EDITS)} edits on {len(by)} lines; failures: {bad}')
    return bad == 0


def patched(d):
    files = load(d)
    for row, f, ln, old, new in EDITS:
        line = files[f][ln - 1]
        assert line.count(old) == 1, (row, f, ln, old)
        files[f][ln - 1] = line.replace(old, new)
    return files


def main():
    cmd = sys.argv[1]
    if cmd == 'check':
        sys.exit(0 if check(sys.argv[2]) else 1)
    if cmd == 'apply':
        assert check(sys.argv[2])
        for f, lines in patched(sys.argv[2]).items():
            (pathlib.Path(sys.argv[2]) / f).write_text('\n'.join(lines))
        print('applied')
    if cmd == 'table':
        print('| row | file | line | old substring | new substring |')
        print('|---|---|---|---|---|')
        for row, f, ln, old, new in EDITS:
            print(f'| {row} | {f.split("_")[0]} | {ln} | `{old}` | `{new}` |')
    if cmd == 'fragments':
        files, out = patched(sys.argv[2]), pathlib.Path(sys.argv[3])
        for name, (f, a, b) in FRAGMENTS.items():
            head = f'% TARGET: {f} l.{a}–{b} at 05290403; ACTION: replace\n%%\n'
            (out / name).write_text(head + '\n'.join(files[f][a - 1:b]) + '\n')
            print('wrote', name)


if __name__ == '__main__':
    main()
