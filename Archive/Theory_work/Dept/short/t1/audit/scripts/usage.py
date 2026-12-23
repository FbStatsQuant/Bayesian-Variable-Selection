import pickle, re, os, sys, glob, collections
ROOT = sys.argv[1]; SCR = sys.argv[2]
MS = os.path.join(ROOT, 'Manuscript/jrssb_draft')
d = pickle.load(open(SCR + '/units.pkl', 'rb'))
units = d['units']; FL = d['filelines']
pg = pickle.load(open(SCR + '/pagesinfo.pkl', 'rb'))
byid = {u['id']: u for u in units}
l2u = {}
for u in units:
    for lb in u['labels']:
        l2u.setdefault(lb, u['id'])

REF = re.compile(r'\\(?:ref|eqref|cref|Cref|autoref|pageref|nameref|crefrange)\{([^}]*)\}')
def strip_comment(l):
    out = []; i = 0
    while i < len(l):
        c = l[i]
        if c == '\\' and i + 1 < len(l):
            out.append(l[i:i + 2]); i += 2; continue
        if c == '%': break
        out.append(c); i += 1
    return ''.join(out)

A0FILES = set(['A0a_setting', 'A0b_notation', 'A0c_tools', 'A0d_cited', 'A0e_design', 'A0f_proof_D', 'A0g_proof_S', 'A0h_proof_M', 'A0i_cited_proofs'])
GROUP = {'A2_thm2': 'A2', 'A3_thm3': 'A3', 'A4_cor2g_part1': 'A4', 'A4_cor2g_part2': 'A4', 'A5_cor3': 'A5', 'A6_thm4': 'A6',
         'A7_thm5': 'A7', 'B_assumptions': 'Bass', 'B2_result_remarks': 'B2', 'A0_preliminaries': 'A0intro', 'A_proofs': 'A0intro'}
GROUPS = ['A1core', 'A1comm', 'A2', 'A3', 'A4', 'A5', 'A6', 'A7', 'Bass', 'B2', 'main', 'A0intro']

# external (non-unit) refs: list of (label, group, file, line)
ext = []
files = [os.path.join(MS, 'appendix', os.path.basename(p)) for p in glob.glob(os.path.join(MS, 'appendix', '*.tex'))]
files += [os.path.join(MS, 'main.tex'), os.path.join(MS, 'macros.tex')] + glob.glob(os.path.join(MS, 'sections', '*.tex'))
for p in sorted(files):
    base = os.path.splitext(os.path.basename(p))[0]
    if base in A0FILES or base == 'A1_thm1':
        continue
    rel = os.path.relpath(p, MS).replace('\\', '/')
    if rel.startswith('appendix/'):
        grp = GROUP.get(base, 'other:' + base)
    else:
        grp = 'main'
    for i, l in enumerate(open(p, encoding='utf8').read().split('\n'), 1):
        l = strip_comment(l)
        for m in REF.finditer(l):
            for lab in m.group(1).split(','):
                ext.append((lab.strip(), grp, rel, i))
# unit refs
uref = []   # (label, unit_id(consumer), group, file, line)
for u in units:
    for a in u['atoms']:
        for (lab, ln) in a['refs']:
            f = a['file']
            if f == 'A1_thm1':
                grp = 'A1core' if ln <= 456 else 'A1comm'
            else:
                grp = 'A0'
            uref.append((lab, u['id'], grp, f, ln, id(a)))
# which unit owns a given ref? a['refs'] belongs to atom a which belongs to unit u -- but atoms are attached to unit with possibly different file location. ok.
# BUT: units list atoms; refs inside a deferred proof atom correctly belong to the statement's unit.

PROPS = {'U006', 'U009', 'U011', 'U013', 'U014'}
THEOREMLIKE_KINDS = ('lemma', 'proposition', 'definition', 'remarkA', 'remark', 'theorem', 'corollary')
def navigational(lab):
    uid = l2u.get(lab)
    return uid is not None and byid[uid]['kind'] in ('subsection', 'subsubsection') and lab == byid[uid]['labels'][0]
dropped = []   # (rule, src, tgt, label, file, line)
def keep(src, tgt, lab, f, ln):
    s = byid[src]; t = byid[tgt]
    if navigational(lab):
        dropped.append(('NAV', src, tgt, lab, f, ln)); return False
    if s['kind'] in ('remark', 'remarkA') and t['kind'] in THEOREMLIKE_KINDS:
        dropped.append(('M1', src, tgt, lab, f, ln)); return False
    if s['segs'][0][0] == 'A1_thm1' and s['segs'][0][1] <= 456 and t['segs'][0][0] == 'A1_thm1' and t['segs'][0][1] > 456:
        dropped.append(('M3', src, tgt, lab, f, ln)); return False
    if tgt in PROPS and s['segs'][0][0] != 'A0a_setting' and s['kind'] in THEOREMLIKE_KINDS:
        dropped.append(('M2', src, tgt, lab, f, ln)); return False
    if tgt in PROPS and s['segs'][0][0] == 'A0c_tools' and s['kind'] in ('paragraph',):
        dropped.append(('M2', src, tgt, lab, f, ln)); return False
    return True
# edges unit -> unit
edges = collections.defaultdict(set)
redges = collections.defaultdict(set)
unresolved = collections.Counter()
for (lab, cu, grp, f, ln, _) in uref:
    tu = l2u.get(lab)
    if tu is None:
        unresolved[lab] += 1; continue
    if tu != cu and keep(cu, tu, lab, f, ln):
        edges[cu].add(tu); redges[tu].add(cu)

# raw closure (all refs, no rules)
raw_edges = collections.defaultdict(set)
for (lab, cu, grp, f, ln, _) in uref:
    tu = l2u.get(lab)
    if tu and tu != cu: raw_edges[cu].add(tu)
# roots
a1core = [u['id'] for u in units if u['segs'][0][0] == 'A1_thm1' and u['segs'][0][1] <= 456]
a1comm = [u['id'] for u in units if u['segs'][0][0] == 'A1_thm1' and u['segs'][0][1] > 456]
def closure(roots):
    seen = set(roots); st = list(roots)
    while st:
        x = st.pop()
        for y in edges[x]:
            if y not in seen:
                seen.add(y); st.append(y)
    return seen
cl_core = closure(a1core)
def raw_closure(roots):
    seen = set(roots); st = list(roots)
    while st:
        x = st.pop()
        for y in raw_edges[x]:
            if y not in seen:
                seen.add(y); st.append(y)
    return seen
raw_cl = raw_closure(a1core)
cl_comm = closure(a1comm)
cl_all = cl_core | cl_comm

# direct consumers per unit (terminal groups from non-unit files and from A1 units)
direct = collections.defaultdict(lambda: collections.defaultdict(list))   # unit -> group -> [(file,line,label)]
for (lab, grp, rel, i) in ext:
    tu = l2u.get(lab)
    if tu: direct[tu][grp].append((rel, i, lab))
for (lab, cu, grp, f, ln, _) in uref:
    tu = l2u.get(lab)
    if tu and tu != cu and keep(cu, tu, lab, f, ln):
        key = grp if grp != 'A0' else 'A0:' + cu
        direct[tu][key].append(('appendix/%s.tex' % f, ln, lab))

# ultimate consumer groups: fixpoint
ult = {u['id']: set() for u in units}
changed = True
while changed:
    changed = False
    for u in units:
        uid = u['id']; s = set(ult[uid])
        for g, lst in direct[uid].items():
            if g.startswith('A0:'):
                s |= ult[g[3:]]
            else:
                s.add(g)
        if s != ult[uid]:
            ult[uid] = s; changed = True

def classify(uid):
    u = byid[uid]
    dd = direct[uid]
    tot = sum(len(v) for v in dd.values())
    if tot == 0:
        return 'UNREF'
    if set(dd.keys()) <= {'A0intro'}:
        return 'ROADMAP-ONLY'
    s = ult[uid] - {'A0intro'}
    if not s:
        return 'DEAD-CHAIN'
    later = s - {'A1core', 'A1comm', 'A2'}
    if 'A1core' in s:
        if 'A2' in s:
            return 'SHARED-T2' + ('+later' if later else '')
        if later:
            return 'T1+later'
        return 'T1-only'
    if 'A2' in s:
        return 'T2-not-T1' + ('+later' if later else '')
    if 'A1comm' in s:
        return 'T1-commentary-only' + ('+later' if later else '')
    return 'later-only'

# consistency: units with A1core in ult must equal cl_core
inc = set(uid for uid in ult if 'A1core' in ult[uid])
print('closure check: closure', len(cl_core), 'ult-A1core', len(inc), 'diff', sorted(cl_core ^ inc)[:10])

# implicit context paragraphs
ctx = set()
for uid in cl_core:
    u = byid[uid]
    f, s, e = u['segs'][0]
    if u['kind'] in ('lemma', 'proposition', 'definition', 'remarkA', 'remark'):
        # previous unit in same file
        prevs = [v for v in units if v['segs'][0][0] == f and v['segs'][0][1] < s]
        if prevs:
            pv = max(prevs, key=lambda v: v['segs'][0][1])
            if pv['kind'] == 'paragraph' and re.match(r'(Setting of the next lemma|Constants|Notation of the proof|Setting and notation)', pv['title']) and pv['id'] not in cl_core:
                ctx.add(pv['id'])
background = [u['id'] for u in units if u['segs'][0][0] == 'A0b_notation'] + \
             [u['id'] for u in units if u['segs'][0][0] == 'A0a_setting' and u['id'] in ('U000', 'U001', 'U002', 'U003', 'U004')]
background = [b for b in background if b not in cl_core]

pickle.dump(dict(raw_cl=raw_cl, uref=uref, ext=ext, edges={k: sorted(v) for k, v in edges.items()}, cl_core=cl_core, cl_comm=cl_comm, ctx=ctx, background=background,
                 ult={k: sorted(v) for k, v in ult.items()}, direct={k: {g: v for g, v in dd.items()} for k, dd in direct.items()},
                 dropped=dropped, cls={u['id']: classify(u['id']) for u in units}, unresolved=dict(unresolved), a1core=a1core, a1comm=a1comm),
            open(SCR + '/usage.pkl', 'wb'))

# printout
def tot(ids, key='lines'):
    return sum(byid[i][key] for i in ids)
def pp(ids):
    return sum(pg[i]['pp'] for i in ids)
A0cl = [i for i in cl_core if byid[i]['segs'][0][0] != 'A1_thm1']
A1cl = [i for i in cl_core if byid[i]['segs'][0][0] == 'A1_thm1']
print('A1 core units', len(a1core), tot(a1core), 'lines; pp %.2f' % pp(a1core))
print('closure A0 units', len(A0cl), tot(A0cl), 'lines nb', tot(A0cl, 'nb'), 'pp %.2f' % pp(A0cl))
print('ctx', sorted(ctx), tot(list(ctx)), 'bg', len(background), tot(background))
print('comm closure extra A0:', [i for i in cl_comm - cl_core if byid[i]['segs'][0][0] != 'A1_thm1'])
print('unresolved labels:', len(unresolved), list(unresolved.items())[:30])
cls = collections.Counter()
for u in units:
    if u['labels'] and u['segs'][0][0] != 'A1_thm1' or u['labels']:
        cls[classify(u['id'])] += 1
print(cls)
for u in units:
    if u['kind'] in ('lemma', 'proposition', 'definition', 'remarkA', 'remark') and u['segs'][0][0] != 'A1_thm1':
        print(u['id'], u['label'], u['lines'], classify(u['id']), 'CL' if u['id'] in cl_core else '', sorted(ult[u['id']]))
