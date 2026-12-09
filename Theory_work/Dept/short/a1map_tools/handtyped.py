"""Hand-typed mentions of §A.1 material (no \\ref): printed numbers, item titles, source-document names, positional phrases.

Scans every .tex file of Manuscript/jrssb_draft (comment lines skipped; \\todo text kept, since it prints). For each hit:
file:line, the matched text, what it resolves to in this build (printed number -> label via main.aux), and whether
a \\ref to that label sits on the same line (then the \\ref graph already has the dependency).
Writes $A1MAP_WORK/handtyped.json; used by xcheck_t1.py.
"""
import os, re, glob, json, collections
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
WORK = os.environ.get('A1MAP_WORK', HERE)
D = os.path.join(ROOT, 'Manuscript', 'jrssb_draft')

aux = {}
for L in open(os.path.join(WORK, 'build', 'main.aux'), encoding='utf8'):
    m = re.match(r'\\newlabel\{([^}]*)\}\{\{([^}]*)\}\{(\d+)\}\{(.*)\}\{([^}]*)\}\{\}\}\s*$', L.strip())
    if m: aux[m.group(1)] = dict(num=m.group(2), page=int(m.group(3)), title=m.group(4), anchor=m.group(5))
KIND = {'lemma': 'Lemma', 'proposition': 'Proposition', 'definition': 'Definition', 'remarkA': 'Remark', 'equation': 'eq',
        'table': 'Table', 'subsection': 'Section', 'subsubsection': 'Section', 'remark': 'Remark', 'AsixDef': 'Definition'}
bynum = collections.defaultdict(list)          # ('Lemma','A.6') -> labels
for lab, a in aux.items():
    k = KIND.get(a['anchor'].split('.')[0])
    if k: bynum[(k, a['num'])].append(lab)
G = json.load(open(os.path.join(WORK, 'graph.json')))
A0 = set(G['label_line'])

def resolve(word, num):
    w = word.rstrip('s').replace('Prop.', 'Proposition').replace('Lem.', 'Lemma')
    w = {'Appendix': 'Section', '§': 'Section'}.get(w, w)
    cands = bynum.get((w, num), [])
    if not cands and w in ('Lemma', 'Proposition', 'Definition', 'Remark'):   # shared counter: any kind with that number
        cands = [l for (k, n), ls in bynum.items() if n == num and k in ('Lemma', 'Proposition', 'Definition', 'Remark') for l in ls]
        if cands: return cands, f'no {w} {num}; that number is ' + ', '.join(f'{KIND[aux[c]["anchor"].split(".")[0]]} {num} = {c}' for c in cands)
    return cands, ''

PATS = [
    ('printed', re.compile(r'(Lemmas?|Propositions?|Prop\.|Definitions?|Remarks?|Tables?|Sections?|Appendix|§)[~\s]*(A\.\d+(?:\.\d+)*)')),
    ('printed-eq', re.compile(r'(?<![A-Za-z{])\((A\.\d+)\)')),
    ('old-name', re.compile(r'Lemma X\b|Lemma T\b|DIST-1|\bL-(?:DES|HELL|SCALE|SCORE|POST|FLOOR|RAND|SIZE|T03)\b|\bThm [DSM]\b|\bThm[DSM]\b|\bCor (?:S1|M1)\b|Proposition SH|Lemma D(?:-\d(?:\.\d)?|\$\^\+\$|\^\+)|R-M1|Lemma M0|Lemma F[12]\b|Lemma L\b|Theorem FD|\[(?:PD|PM|D12|DES|SCA|HL|SC|X|DIST|D|S)\]|Appendix A\.0')),
    ('positional', re.compile(r'(?i)the next lemma|the previous lemma|the lemma above|the preceding (?:lemma|proposition)|the following lemma|the lemma below|this lemma')),
]
TITLES = {}
for lab in A0:
    a = aux.get(lab)
    if a and a['anchor'].split('.')[0] in ('lemma', 'proposition', 'definition', 'remarkA', 'remark'):
        t = re.sub(r'\$[^$]*\$|\\[a-zA-Z]+|[{}~]', ' ', a['title']).strip()
        t = re.sub(r'\s+', ' ', t)
        if len(t.split()) >= 2 and 'Proposition' not in t: TITLES[t.lower()] = lab
TRE = re.compile('|'.join(re.escape(t) for t in sorted(TITLES, key=len, reverse=True)), re.I)

hits = []
files = sorted(glob.glob(os.path.join(D, 'appendix', '*.tex'))) + sorted(glob.glob(os.path.join(D, 'sections', '*.tex')))
for f in files:
    fn = os.path.basename(f)
    for i, L in enumerate(open(f, encoding='utf8'), 1):
        if L.lstrip().startswith('%'): continue
        refs = set(x.strip() for m in re.finditer(r'\\(?:eq)?ref\{([^}]*)\}', L) for x in m.group(1).split(','))
        intodo = bool(re.search(r'\\(todo|Aimp|AfourImp)\{', L))
        for kind, p in PATS:
            for m in p.finditer(L):
                txt = m.group(0); res, note = [], ''
                if kind == 'printed':
                    res, note = resolve(m.group(1), m.group(2))
                elif kind == 'printed-eq':
                    res = bynum.get(('eq', m.group(1)), [])
                hits.append(dict(file=fn, line=i, kind=kind, text=txt, resolves=res, note=note, todo=intodo,
                                 a0=[r for r in res if r in A0], same_line_ref=bool(set(res) & refs) if res else False,
                                 ctx=L.strip()[max(0, m.start() - 70):m.end() + 70]))
        for m in TRE.finditer(L):
            lab = TITLES[m.group(0).lower()]
            if lab in refs: continue
            if fn.startswith('A0') and label_in_file(lab, fn) if False else False: pass
            hits.append(dict(file=fn, line=i, kind='title', text=m.group(0), resolves=[lab], note='', todo=intodo, a0=[lab],
                             same_line_ref=False, ctx=L.strip()[max(0, m.start() - 70):m.end() + 70]))
json.dump(hits, open(os.path.join(WORK, 'handtyped.json'), 'w'), indent=0)
c = collections.Counter((h['kind'], h['file'][:3]) for h in hits)
print(len(hits), sorted(c.items()))
