"""Item-level reference graph of the appendix. Segments = labelled environments and paragraph / subsubsection blocks.
Usage: python itemgraph.py <jrssb_draft dir> <out.md>"""
import re, glob, os, sys, collections

root, out = sys.argv[1], sys.argv[2]
BS = chr(92)
files = sorted(glob.glob(os.path.join(root, 'appendix', '*.tex')) + glob.glob(os.path.join(root, 'sections', '*.tex')))
files = [f for f in files if os.path.basename(f) != 'A_proofs.tex']
envs = 'lemma|proposition|theorem|corollary|definition|remark'
start_re = re.compile(re.escape(BS) + r'(?:begin\{(' + envs + r')\}|(subsubsection|subsection|section|paragraph)\*?\{)')
lab_re = re.compile(re.escape(BS + 'label') + r'\{([^}]+)\}')
ref_re = re.compile(re.escape(BS) + r'(?:eq|c|C|auto)?ref\{([^}]+)\}')

segs = []          # dict(file, name, kind, l0, l1, text)
lab2seg = {}
for f in files:
    b = os.path.basename(f)[:-4]
    lines = open(f, encoding='utf-8', errors='replace').read().split('\n')
    starts = []
    for i, ln in enumerate(lines):
        if ln.lstrip().startswith('%'):
            continue
        m = start_re.search(ln)
        if m:
            starts.append((i, m.group(1) or m.group(2), ln.strip()[:90]))
    if not starts or starts[0][0] != 0:
        starts.insert(0, (0, 'head', '(file head)'))
    for k, (i, kind, title) in enumerate(starts):
        j = starts[k + 1][0] if k + 1 < len(starts) else len(lines)
        text = '\n'.join(l for l in lines[i:j] if not l.lstrip().startswith('%'))
        labs = lab_re.findall(text)
        main = None
        if kind in envs.split('|'):
            main = labs[0] if labs else None
        elif labs and kind != 'head' and lab_re.search(lines[i]):
            main = lab_re.search(lines[i]).group(1)
        name = main or (kind + ': ' + re.sub(r'\s+', ' ', title)[:60])
        idx = len(segs)
        segs.append(dict(file=b, name=name, kind=kind, l0=i + 1, l1=j, n=j - i, text=text, labs=labs))
        for l in labs:
            lab2seg[l] = idx

# merge: an env segment's proof often runs until the next start; fine.
out_edges = collections.defaultdict(set)
for i, s in enumerate(segs):
    for m in ref_re.finditer(s['text']):
        for l in m.group(1).split(','):
            l = l.strip()
            if l in lab2seg and lab2seg[l] != i:
                out_edges[i].add(lab2seg[l])

NONPROP = {'A0b_notation', 'A0_preliminaries'}   # index-like files: reachable, but do not propagate
roots = collections.OrderedDict()
def rootname(fn):
    if fn.startswith('A0'): return None
    if fn.startswith('A1'): return 'T1'
    if fn.startswith('A2'): return 'T2'
    if fn.startswith('A3'): return 'T3'
    if fn.startswith('A4'): return 'C2G'
    if fn.startswith('A5'): return 'C3'
    if fn.startswith('A6'): return 'T4'
    if fn.startswith('A7'): return 'T5'
    if fn.startswith('B'): return 'AppB'
    return 'main'
reach = collections.defaultdict(set)   # seg idx -> set of roots
direct = collections.defaultdict(set)
for r in ['T1', 'T2', 'T3', 'C2G', 'C3', 'T4', 'T5', 'AppB', 'main']:
    stack = [i for i, s in enumerate(segs) if rootname(s['file']) == r]
    seen = set(stack)
    for i in list(stack):
        for j in out_edges[i]:
            if rootname(segs[j]['file']) is None:
                direct[j].add(r)
    while stack:
        i = stack.pop()
        if segs[i]['file'] in NONPROP:
            continue
        for j in out_edges[i]:
            if j not in seen and rootname(segs[j]['file']) is None:   # traverse only inside A.1
                seen.add(j); stack.append(j)
    for i in seen:
        if rootname(segs[i]['file']) is None:
            reach[i].add(r)

with open(out, 'w', encoding='utf-8') as fo:
    fo.write('# Item-level reference graph of §A.1 (script: scratch itemgraph.py; label-based, prose references not seen)\n\n')
    fo.write('Segments = labelled environments (statement + following text up to the next segment) and paragraph/subsubsection blocks.\n')
    fo.write('`direct` = roots that reference the segment directly; `reach` = roots that reach it transitively through §A.1 '
             '(A0b notation tables and the A0 roadmap do not propagate). Roots: T1=A1, T2=A2, T3=A3, C2G=A4, C3=A5, T4=A6, T5=A7, AppB=B*, main=sections.\n\n')
    tot = collections.Counter(); totlines = 0
    cur = None
    for i, s in enumerate(segs):
        if rootname(s['file']) is not None:
            continue
        if s['file'] != cur:
            cur = s['file']
            fo.write(f'\n## {cur}\n\n| lines | n | segment | direct | reach | refs out (A0 only) |\n|---|---|---|---|---|---|\n')
        outs = sorted({segs[j]['name'] for j in out_edges[i] if rootname(segs[j]['file']) is None})
        r = reach.get(i, set())
        fo.write(f"| {s['l0']}-{s['l1']} | {s['n']} | {s['name']} | {' '.join(sorted(direct.get(i, set())))} | {' '.join(sorted(r))} | {', '.join(outs)[:400]} |\n")
        totlines += s['n']
        key = 'none' if not r else ('T1&T2' if {'T1', 'T2'} <= r else 'T1' if 'T1' in r else 'T2' if 'T2' in r else 'later-only')
        tot[(s['file'], key)] += s['n']
    fo.write('\n## Totals (tex lines) by file and reach class\n\n| file | T1 (maybe + later) | T2 | T1&T2 | later theorems only | no root reaches it |\n|---|---|---|---|---|---|\n')
    fl = sorted({k[0] for k in tot})
    for f in fl:
        fo.write(f"| {f} | {tot[(f,'T1')]} | {tot[(f,'T2')]} | {tot[(f,'T1&T2')]} | {tot[(f,'later-only')]} | {tot[(f,'none')]} |\n")
    fo.write(f"| ALL | {sum(v for k,v in tot.items() if k[1]=='T1')} | {sum(v for k,v in tot.items() if k[1]=='T2')} | {sum(v for k,v in tot.items() if k[1]=='T1&T2')} | {sum(v for k,v in tot.items() if k[1]=='later-only')} | {sum(v for k,v in tot.items() if k[1]=='none')} |\n")
    fo.write(f'\nTotal §A.1 tex lines: {totlines}\n')
t=open(out, encoding='utf-8').read(); print(t[t.index('## Totals'):])
