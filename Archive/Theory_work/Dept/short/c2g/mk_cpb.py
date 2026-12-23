"""Assemble COR2G_SHORT.md (the CP-B document) from cpb_front.md, the frozen statement, and the writers' notes.
Run from the repo root:  python Theory_work/Dept/short/c2g/mk_cpb.py"""
import re
base = 'Theory_work/Dept/short/c2g/'
front = open(base + 'cpb_front.md', encoding='utf-8').read()
st = open('Manuscript/jrssb_draft/sections/04_main_results.tex', encoding='utf-8').read().splitlines()
statement = '\n'.join(st[233:329])          # lines 234-329, verbatim
out = [front.rstrip(), '',
       '## Appendix A. The statement, verbatim (`sections/04_main_results.tex` lines 234-329; frozen)', '',
       '```latex', statement, '```', '',
       '## Appendix B. Correspondence notes of the seven units (old ↔ new, step by step)', '',
       'Each unit\'s notes file is reproduced in full: (1) correspondence table, (2) constants and numeric factors,',
       '(3) items removed, merged, inlined or moved, (4) open points, (5) counts. Sources: `tex/notes/*_corr.md`.', '']
for u in ['c2g_s0', 'c2g_s1', 'c2g_s2', 'c2g_s3', 'c2g_p2a', 'c2g_p2b', 'c2g_rem']:
    t = open(base + f'tex/notes/{u}_corr.md', encoding='utf-8').read()
    t = re.sub(r'^(#+) ', lambda m: '##' + m.group(1) + ' ', t, flags=re.M)   # demote headings by two levels
    out += [f'### B.{u}', '', t.rstrip(), '']
open(base + 'COR2G_SHORT.md', 'w', encoding='utf-8', newline='\n').write('\n'.join(out) + '\n')
print('written', sum(len(x.splitlines()) + 1 for x in out), 'lines')
