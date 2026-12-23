"""Build the manuscript files of the shortened Cor 2G from the seven units.
Usage (from the repo root of the c2g branch):  python Theory_work/Dept/short/c2g/integrate.py <target repo root>
Writes <target>/Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex and A4_cor2g_part2.tex."""
import sys
src = 'Theory_work/Dept/short/c2g/tex/'
dst = sys.argv[1].rstrip('/') + '/Manuscript/jrssb_draft/appendix/'
def unit(u):
    return open(src + u + '.tex', encoding='utf-8').read().replace('\r\n', '\n').rstrip('\n') + '\n'
head1 = ('% Appendix A4 (part 1): proof of Corollary 2G, Part I (shortened proof, 2026-12-09; same proof as the original,\n'
         '% which is kept at tag proof-cor2g-original).  Part II is in A4_cor2g_part2.tex.\n'
         '% Source units: Theory_work/Dept/short/c2g/tex/c2g_s0..s3.tex (branch dept/theory-c2g-short).\n'
         '% Local helpers: internal numbering of this proof (sections 0--3) is written \S0, ..., \S3.\n')
macros = open(src + 'c2g_macros.tex', encoding='utf-8').read().replace('\r\n', '\n')
macros = ''.join(l + '\n' for l in macros.splitlines() if not l.startswith('% Local helpers of the Cor 2G proof'))
part1 = head1 + macros + '\n' + '\n'.join(unit(u) for u in ['c2g_s0', 'c2g_s1', 'c2g_s2', 'c2g_s3'])
head2 = ('% A4_cor2g_part2.tex -- Proof of Corollary 2G, continued (shortened proof, 2026-12-09): Part II (transfer lemma,\n'
         '% family proposition), then the proofs of the remark claims and of Proposition B-R2(b),(c).\n'
         '% Source units: Theory_work/Dept/short/c2g/tex/c2g_p2a.tex, c2g_p2b.tex, c2g_rem.tex.  Labels: A4:*.\n')
part2 = head2 + '\n' + '\n'.join(unit(u) for u in ['c2g_p2a', 'c2g_p2b', 'c2g_rem'])
for name, text in [('A4_cor2g_part1.tex', part1), ('A4_cor2g_part2.tex', part2)]:
    open(dst + name, 'w', encoding='utf-8', newline='\n').write(text)
    print(name, len(text.splitlines()), 'lines')
