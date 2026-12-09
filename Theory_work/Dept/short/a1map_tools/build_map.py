"""Build the §A.1 usage map: units, citation graph, reachability, classes, users, pages."""
import re, os, glob, json, collections, csv

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', '..'))
SCR = os.environ.get('A1MAP_WORK', os.path.dirname(os.path.abspath(__file__)))
D = os.path.join(ROOT, 'Manuscript', 'jrssb_draft')
os.chdir(ROOT)

A0FILES = ['A0_preliminaries.tex', 'A0a_setting.tex', 'A0b_notation.tex', 'A0c_tools.tex', 'A0d_cited.tex',
           'A0e_design.tex', 'A0f_proof_D.tex', 'A0g_proof_S.tex', 'A0h_proof_M.tex', 'A0i_cited_proofs.tex']
APPX = 'Manuscript/jrssb_draft/appendix/'

def rd(path):
    return open(path, encoding='utf8').read().split('\n')

src = {f: rd(APPX + f) for f in A0FILES}

# ---------------------------------------------------------------- aux: printed numbers and pages
aux = {}
for L in open(os.path.join(SCR, 'build', 'main.aux'), encoding='utf8'):
    m = re.match(r'\\newlabel\{([^}]*)\}\{\{([^}]*)\}\{(\d+)\}\{(.*)\}\{([^}]*)\}\{\}\}\s*$', L.strip())
    if m:
        aux[m.group(1)] = dict(num=m.group(2), page=int(m.group(3)), title=m.group(4), anchor=m.group(5))

lp = json.load(open(os.path.join(SCR, 'build', 'linepos.json')))
POS = lp['pos']
TOP, BOT = 72.27 * 65536, 722.7 * 65536

def frac(v):
    return min(1.0, max(0.0, (v - TOP) / (BOT - TOP)))

def page_info(fn, a, b):
    """pages and approximate page length of lines a..b of file fn (synctex): sum over pages of the vertical extent."""
    per = {}
    for i in range(a, b + 1):
        d = POS.get(f'{fn}:{i}')
        if not d: continue
        for pg, (lo, hi) in d.items():
            pg = int(pg)
            q = per.get(pg)
            per[pg] = [min(q[0], lo), max(q[1], hi)] if q else [lo, hi]
    if not per:
        return None, None, 0.0
    line = 14 * 65536 / (BOT - TOP)          # one text line, added per page for the first line's height
    approx = sum(frac(hi) - frac(lo) + line for lo, hi in per.values())
    return min(per), max(per), round(min(approx, len(per)), 2)

# ---------------------------------------------------------------- parse units
THM = ('lemma', 'proposition', 'definition', 'remark', 'remarkA')
ENVRE = re.compile(r'\\(begin|end)\{(lemma|proposition|definition|remark|remarkA|proof|table)\}')
LABRE = re.compile(r'\\label\{([^}]*)\}')
REFRE = re.compile(r'\\(?:eq)?ref\{([^}]*)\}')
SECRE = re.compile(r'\\(sub)*section\*?\{')
PARRE = re.compile(r'\\paragraph\{')
MERGE_NEXT = ('Setting of the next lemma', 'A signal below the threshold', 'Explicit form',
              'Expected posterior loss under')

def is_comment(s):
    return s.strip().startswith('%')

units = []      # dicts: id, kind, file, a, b, labels(list), title, sec, stmt_end
label_unit = {}  # label -> unit id
label_line = {}  # label -> (file, line)

def para_title(line):
    m = re.search(r'\\paragraph\{(.*)', line)
    if not m:
        return None
    s = m.group(1)
    depth = 1; out = ''
    for ch in s:
        if ch == '{': depth += 1
        elif ch == '}':
            depth -= 1
            if depth == 0: break
        out += ch
    return out

for fn in A0FILES:
    lines = src[fn]
    n = len(lines)
    # top-level envs
    spans = []
    stack = []
    for i, L in enumerate(lines, 1):
        if is_comment(L):
            continue
        for m in ENVRE.finditer(L):
            if m.group(1) == 'begin':
                rest = L[m.end():]
                opt = None
                if rest.startswith('['):
                    d = 0; o = ''
                    for ch in rest:
                        if ch == '[': d += 1
                        if ch == ']':
                            d -= 1
                            if d == 0: break
                        o += ch
                    opt = o[1:]
                stack.append((m.group(2), i, opt))
            else:
                env, a, opt = stack.pop()
                if not stack:
                    spans.append(dict(env=env, a=a, b=i, opt=opt))
    covered = set()
    cur_sec = None
    sec_heads = []
    for i, L in enumerate(lines, 1):
        if SECRE.search(L) and not is_comment(L):
            lab = LABRE.search(L)
            sec_heads.append((i, lab.group(1) if lab else None))
    def sec_of(i):
        s = None
        for a, lab in sec_heads:
            if a <= i: s = lab
        return s
    # statement units, proofs, tables
    fileunits = []
    for k, sp in enumerate(spans):
        env = sp['env']
        if env in THM or env == 'table':
            labs = [m.group(1) for i in range(sp['a'], sp['b'] + 1) for m in LABRE.finditer(lines[i - 1])]
            lab = labs[0]
            title = sp['opt'] or ''
            if env == 'table':
                cap = re.search(r'\\caption\{([^}]*)\}', '\n'.join(lines[sp['a'] - 1:sp['b']]))
                title = cap.group(1) if cap else ''
            u = dict(id=lab, kind=env, file=fn, a=sp['a'], b=sp['b'], stmt_a=sp['a'], stmt_b=sp['b'], title=title,
                     notes=[])
            fileunits.append(u)
        elif env == 'proof':
            if sp['opt'] and 'Proof of' in sp['opt']:
                refs = REFRE.findall(sp['opt'])
                part = re.search(r'\}\s*(\([ivx]+\))', sp['opt'])
                pid = 'PF:' + refs[0] + (part.group(1) if part else '')
                u = dict(id=pid, kind='proof-block', file=fn, a=sp['a'], b=sp['b'], stmt_a=sp['a'], stmt_b=sp['a'],
                         title=re.sub(r'~?\\ref\{([^}]*)\}', lambda m: ' ' + aux.get(m.group(1), {}).get('num', m.group(1)), sp['opt']).replace('  ', ' '),
                         proves=refs[0], notes=[])
                fileunits.append(u)
            else:
                # attach to previous statement unit; gap lines join it
                prev = fileunits[-1]
                assert prev['kind'] in THM, (fn, sp)
                gap = [j for j in range(prev['b'] + 1, sp['a']) if lines[j - 1].strip() and not is_comment(lines[j - 1])]
                if gap:
                    prev['notes'].append(f'{len(gap)} text line(s) between statement and proof (l.{gap[0]}-{gap[-1]}) counted with the item')
                prev['b'] = sp['b']
    fileunits.sort(key=lambda u: u['a'])
    # merge "setting of the next lemma"-type paragraphs into the next unit
    for i, L in enumerate(lines, 1):
        t = para_title(L)
        if t and any(t.startswith(x) or x in t for x in MERGE_NEXT):
            nxt = min((u for u in fileunits if u['a'] > i), key=lambda u: u['a'])
            nxt['notes'].append(f'includes the preceding paragraph "{t.strip()}" (l.{i}-{nxt["a"]-1})')
            nxt['a'] = i
    for u in fileunits:
        for j in range(u['a'], u['b'] + 1):
            covered.add(j)
    # section units: heading + intro until first paragraph/unit
    starts = sorted([u['a'] for u in fileunits] + [i for i, L in enumerate(lines, 1) if PARRE.search(L) and not is_comment(L)]
                    + [a for a, _ in sec_heads])
    secunits = []
    for a, lab in sec_heads:
        nxt = [s for s in starts if s > a]
        b = (nxt[0] - 1) if nxt else n
        u = dict(id='INTRO:' + lab, seclabel=lab, kind='section', file=fn, a=a, b=b, stmt_a=a, stmt_b=a, title=re.sub(r'.*section\*?\{', '', lines[a - 1])[:90], notes=[])
        secunits.append(u)
        for j in range(a, b + 1): covered.add(j)
    # unlabelled blocks: remaining non-blank lines, split at paragraph starts and at units
    ublocks = []
    curb = None
    for i, L in enumerate(lines, 1):
        if i in covered:
            if curb: ublocks.append(curb); curb = None
            continue
        if PARRE.search(L) and not is_comment(L):
            if curb: ublocks.append(curb)
            curb = dict(a=i, b=i, title=para_title(L))
            continue
        if not L.strip() or is_comment(L):
            continue
        if curb is None:
            curb = dict(a=i, b=i, title=None)
        curb['b'] = i
    if curb: ublocks.append(curb)
    for ub in ublocks:
        # trim: drop blocks that are only \input/\makeatletter etc. (A0_preliminaries preamble)
        txt = [lines[j - 1] for j in range(ub['a'], ub['b'] + 1) if lines[j - 1].strip() and not is_comment(lines[j - 1])]
        if all(re.match(r'\s*\\(input|makeatletter|makeatother|@ifundefined|providecommand)', t) for t in txt):
            kind = 'preamble'
        else:
            kind = 'unlabelled'
        uid = f'U:{fn[:-4]}:{ub["a"]}-{ub["b"]}'
        secunits.append(dict(id=uid, kind=kind, file=fn, a=ub['a'], b=ub['b'], stmt_a=ub['a'], stmt_b=ub['b'],
                             title=(ub['title'] or '(text)').strip(), notes=[]))
    allu = fileunits + secunits
    for u in allu:
        u['sec'] = sec_of(u['a']) if u['kind'] != 'section' else u['seclabel']
        # trim trailing blank lines
        while u['b'] > u['a'] and (not lines[u['b'] - 1].strip() or is_comment(lines[u['b'] - 1])):
            u['b'] -= 1
        u['labels_inside'] = [m.group(1) for i in range(u['a'], u['b'] + 1) for m in LABRE.finditer(lines[i - 1]) if not is_comment(lines[i - 1])]
        for lab in u['labels_inside']:
            label_unit[lab] = u['id']
    for i, L in enumerate(lines, 1):
        for m in LABRE.finditer(L):
            label_line[m.group(1)] = (fn, i)
    units.extend(allu)

U = {u['id']: u for u in units}
A0LABELS = set(label_line)
_ORD = {f: k for k, f in enumerate(A0FILES)}
RANGERE = re.compile(r'\\(?:eq)?ref\{([^}]*)\}\s*(?:--|---)\s*~?\\(?:eq)?ref\{([^}]*)\}')
def refs_in_line(L):
    """labels cited on a line, with range citations X--Y expanded to the labels of the same kind in between"""
    out = []
    for m in REFRE.finditer(L):
        out += [x.strip() for x in m.group(1).split(',')]
    for m in RANGERE.finditer(L):
        x, y = m.group(1), m.group(2)
        if x in A0LABELS and y in A0LABELS:
            px = (_ORD[label_line[x][0]], label_line[x][1]); py = (_ORD[label_line[y][0]], label_line[y][1])
            pre = x.split(':')[0]
            for lab in A0LABELS:
                pl = (_ORD[label_line[lab][0]], label_line[lab][1])
                if lab.split(':')[0] == pre and px < pl < py:
                    out.append(lab)
    return out
assert all(l in label_unit for l in A0LABELS), [l for l in A0LABELS if l not in label_unit]

# ---------------------------------------------------------------- edges
edges = collections.defaultdict(set)     # node -> nodes ; nodes are unit ids or labels
edge_why = {}
edges_raw_only = collections.defaultdict(set)   # edges followed only in the RAW closure
def add(a, b, why, raw_only=False):
    if a != b:
        (edges_raw_only if raw_only else edges)[a].add(b); edge_why.setdefault((a, b), why)
P5 = {'thm:th-dist', 'thm:th-select', 'cor:th-fixed', 'thm:th-mis', 'cor:th-many'}
PROOFSEC = {'sec:B-proof-D', 'sec:B-proof-S', 'sec:B-proof-M', 'sec:B-cited-proofs'}
A0DPROPS = {'def:B-msharp', 'prop:B-cutoff', 'def:B-fd', 'prop:B-conc', 'prop:B-contract', 'prop:B-fd', 'prop:B-fd-exp', 'prop:B-lb'}

_A0I = src['A0i_cited_proofs.tex']
_GSTART = []
for _i, _L in enumerate(_A0I, 1):
    _t = para_title(_L)
    if _t:
        _r = [r for r in REFRE.findall(_t) if r in A0LABELS]
        if _r: _GSTART.append((_i, tuple(_r)))
def A0I_GROUP_OF_LINE(i):
    g = None
    for a, r in _GSTART:
        if a <= i: g = r
    return g
cites = collections.defaultdict(list)    # label -> list of (file, line, citing unit, followed?)
ROADMAP_TITLES = ('Auxiliary lemmas.', 'Notation.')
DEFPREF = ('def:', 'eq:', 'tab:', 'sec:', 'app:')
for u in units:
    lines = src[u['file']]
    STATEMENT_FILES = ('A0_preliminaries.tex', 'A0a_setting.tex', 'A0b_notation.tex', 'A0c_tools.tex', 'A0d_cited.tex', 'A0e_design.tex')
    roadmap = u['kind'] == 'section' or (u['kind'] == 'unlabelled' and (u['title'] in ROADMAP_TITLES or u['file'] in STATEMENT_FILES))
    u['roadmap'] = roadmap
    commentary = u['kind'] == 'unlabelled' and u['title'] == '(text)'
    u['commentary'] = commentary
    for i in range(u['a'], u['b'] + 1):
        L = lines[i - 1]
        if is_comment(L): continue
        heading = (u['kind'] == 'section' and i == u['a']) or (u['file'] == 'A0i_cited_proofs.tex' and u['kind'] == 'unlabelled' and i == u['a'] and PARRE.search(L) and u['title'] != '(text)')
        for lab in refs_in_line(L):
            if True:
                if lab not in A0LABELS: continue
                if heading:
                    kind = 'heading'
                elif u['kind'] == 'proof-block' and i == u['a'] and lab == u.get('proves'):
                    kind = 'title'
                elif roadmap and not lab.startswith(DEFPREF):
                    kind = 'mention'
                elif u['kind'] == 'table':
                    kind = 'index'
                elif commentary:
                    kind = 'commentary'
                else:
                    kind = 'ref'
                    src_ok = u['id'] in P5 or (u['kind'] == 'proof-block' and u['proves'] in P5)
                    if lab in P5 and not src_ok:
                        kind = 'backref'
                    if lab in PROOFSEC and not src_ok:
                        kind = 'backref'
                    if u['file'] == 'A0i_cited_proofs.tex' and u['kind'] == 'unlabelled' and lab in (A0I_GROUP_OF_LINE(u['a']) or ()):
                        kind = 'title'
                if kind in ('ref', 'backref', 'index', 'mention') and label_unit[lab] != u['id']:
                    add(u['id'], lab, f'{kind} {u["file"]}:{i}', raw_only=(kind != 'ref'))
                elif kind == 'commentary' and label_unit[lab] != u['id']:
                    add(u['id'], lab, f'{kind} {u["file"]}:{i}', raw_only=True)
                cites[lab].append((u['file'], i, u['id'], kind))
# A0i proof groups: a titled paragraph whose title cites results starts a group; units after it belong to it
lines = src['A0i_cited_proofs.tex']
GROUP = {}
grp = None
for u in sorted([x for x in units if x['file'] == 'A0i_cited_proofs.tex'], key=lambda x: x['a']):
    if u['kind'] == 'unlabelled' and u['title'] != '(text)':
        refs = [r for r in REFRE.findall(para_title(lines[u['a'] - 1]) or '') if r in A0LABELS]
        if refs: grp = tuple(refs)
    GROUP[u['id']] = grp
# positional: every labelled unit / proof block depends on the intro and the titled setting paragraphs above it
# in its own subsection (in A0i: only those of its own proof group, plus the intro)
for u in units:
    if u['kind'] in THM or u['kind'] in ('proof-block', 'table'):
        for v in units:
            if v['file'] != u['file'] or v['sec'] != u['sec'] or v['a'] >= u['a']: continue
            if v['kind'] == 'section' or (v['kind'] == 'unlabelled' and v['title'] != '(text)' and v['title'] not in ROADMAP_TITLES):
                if u['file'] == 'A0i_cited_proofs.tex' and v['kind'] == 'unlabelled' and GROUP.get(v['id']) != GROUP.get(u['id']):
                    continue
                add(u['id'], v['id'], 'positional: setting text above it in the same subsection')
# commentary blocks: host = the labelled unit (or proof block) immediately above in the same file
for u in units:
    if u.get('commentary'):
        above = [v for v in units if v['file'] == u['file'] and v['b'] < u['a'] and v['kind'] not in ('unlabelled', 'preamble')]
        host = max(above, key=lambda v: v['b']) if above else None
        u['host'] = host['id'] if host else None
        if host and host['kind'] != 'section':
            u['notes'].append(f'commentary after {host["id"]}')
for lab, uid in label_unit.items():
    if lab != uid:
        add(lab, uid, 'label in unit')
        if not (uid.startswith('INTRO:') and lab == U[uid].get('seclabel')):
            add(uid, lab, 'unit contains label')
# proof blocks
for u in units:
    if u['kind'] == 'proof-block':
        add(u['proves'], u['id'], 'proved by')
# structural edges
STRUCT = [
    ('thm:th-dist', 'prop:B-D-explicit', 'A0f_proof_D.tex:131 "We prove Proposition A.1 in the following form"'),
    ('thm:th-dist', 'sec:B-proof-D', 'sec:B-proof-D is the proof of Proposition A.1 (A0_preliminaries.tex:29-31)'),
    ('thm:th-select', 'sec:B-proof-S', 'proof section (A0_preliminaries.tex:29-31)'),
    ('cor:th-fixed', 'sec:B-proof-S', 'proof section (A0_preliminaries.tex:29-31)'),
    ('thm:th-mis', 'sec:B-proof-M', 'proof section (A0_preliminaries.tex:29-31)'),
    ('cor:th-many', 'sec:B-proof-M', 'proof section (A0_preliminaries.tex:29-31)'),
]
for lab in ['prop:B-cutoff', 'prop:B-conc', 'prop:B-contract', 'prop:B-fd', 'prop:B-fd-exp', 'prop:B-lb']:
    STRUCT.append((lab, 'INTRO:sec:B-cited-proofs', 'its proof is in A0i (A0i_cited_proofs.tex:5-6); the intro of A0i fixes what the proofs use'))
for a, b, why in STRUCT:
    add(a, b, 'struct: ' + why)
# section -> its unlabelled blocks (conventions/setting text of the section)
for u in units:
    if u['kind'] == 'unlabelled' and u['sec'] and u['title'] != '(text)':
        add(u['sec'], u['id'], 'section contains titled paragraph')
# A0i: paragraph titles naming what they prove -> attach block group to those labels
for u in units:
    if u['file'] == 'A0i_cited_proofs.tex' and u['kind'] == 'unlabelled' and u['title'] != '(text)' and GROUP.get(u['id']):
        for r in GROUP[u['id']]:
            if r in A0DPROPS:
                add(r, u['id'], f'struct: A0i paragraph group (l.{u["a"]}) prepares the proof of {r}')

# ---------------------------------------------------------------- roots (outside A0)
ROOTS = collections.OrderedDict([
    ('T1', ['A1_thm1.tex']), ('T2', ['A2_thm2.tex']), ('T3', ['A3_thm3.tex']),
    ('C2G', ['A4_cor2g_part1.tex', 'A4_cor2g_part2.tex']), ('C3', ['A5_cor3.tex']),
    ('T4', ['A6_thm4.tex']), ('T5', ['A7_thm5.tex'])])
MAINFILES = ['Manuscript/jrssb_draft/sections/' + os.path.basename(f) for f in sorted(glob.glob(os.path.join(D, 'sections', '*.tex')))] + \
    [APPX + 'B_assumptions.tex', APPX + 'B2_result_remarks.tex', 'Manuscript/jrssb_draft/main.tex', APPX + 'A_proofs.tex']
ext_cites = collections.defaultdict(list)   # label -> [(group, file, line)]
root_edges = collections.defaultdict(set)
def scan(path, group):
    for i, L in enumerate(rd(path), 1):
        if is_comment(L): continue
        for lab in refs_in_line(L):
            if lab in A0LABELS:
                ext_cites[lab].append((group, os.path.basename(path), i))
                root_edges[group].add(lab)
for g, fs in ROOTS.items():
    for f in fs: scan(APPX + f, g)
for f in MAINFILES: scan(f, 'MAIN')

def reach_from(starts, raw=False):
    seen = set(); st = list(starts)
    while st:
        x = st.pop()
        if x in seen: continue
        seen.add(x); st.extend(edges.get(x, ()))
        if raw: st.extend(edges_raw_only.get(x, ()))
    return seen
REACH = {g: reach_from(root_edges[g]) for g in list(ROOTS) + ['MAIN']}
REACHRAW = {g: reach_from(root_edges[g], raw=True) for g in list(ROOTS) + ['MAIN']}
LATER = ['T3', 'C2G', 'C3', 'T4', 'T5']

def classify(node, R=None):
    R = R or REACH
    r = [g for g in R if node in R[g]]
    t1, t2 = 'T1' in r, 'T2' in r
    later = [g for g in LATER if g in r]
    if t1 or t2:
        side = 'JOINT' if (t1 and t2) else ('T1' if t1 else 'T2')
        cls = 'LATER-ALSO' if later else {'JOINT': 'JOINT', 'T1': 'T1-ONLY', 'T2': 'T2-ONLY'}[side]
    elif later:
        side = '-'; cls = 'LATER-ONLY'
    else:
        side = '-'; cls = 'UNUSED'
    return r, side, cls

# ---------------------------------------------------------------- printed names
def printed(lab):
    a = aux.get(lab)
    if not a: return ''
    anc = a['anchor'].split('.')[0]
    kind = {'lemma': 'Lemma', 'proposition': 'Proposition', 'definition': 'Definition', 'remark': 'Remark',
            'remarkA': 'Remark', 'equation': 'Eq.', 'table': 'Table', 'subsubsection': '§', 'subsection': '§'}.get(anc, anc)
    num = a['num']
    if kind == 'Eq.': return f'({num})'
    if kind == '§': return f'§{num}'
    return f'{kind} {num}'

json.dump(dict(units=units, aux=aux, edges={k: sorted(v) for k, v in edges.items()}, edges_raw_only={k: sorted(v) for k, v in edges_raw_only.items()}, edge_why={f'{a}->{b}': w for (a, b), w in edge_why.items()},
               cites=cites, ext_cites=ext_cites, reach={g: sorted(v) for g, v in REACH.items()}, label_unit=label_unit,
               label_line=label_line), open(os.path.join(SCR, 'graph.json'), 'w'), indent=0)
print('units', len(units), collections.Counter(u['kind'] for u in units))
print('roots', {g: sorted(v) for g, v in root_edges.items()})
for g in REACH: print(g, len([x for x in REACH[g] if x in U]), 'raw', len([x for x in REACHRAW[g] if x in U]))
