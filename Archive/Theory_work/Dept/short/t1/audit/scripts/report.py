import pickle, re, os, sys, collections
ROOT = sys.argv[1]; SCR = sys.argv[2]
OUTDIR = os.path.join(ROOT, 'Theory_work/Dept/short/t1/audit')
d = pickle.load(open(SCR + '/units.pkl', 'rb')); units = d['units']; FL = d['filelines']
byid = {u['id']: u for u in units}
pg = pickle.load(open(SCR + '/pagesinfo.pkl', 'rb'))
sec = pickle.load(open(SCR + '/secinfo.pkl', 'rb'))
U = pickle.load(open(SCR + '/usage.pkl', 'rb'))
W = pickle.load(open(SCR + '/working.pkl', 'rb'))
Lz = pickle.load(open(SCR + '/lean.pkl', 'rb'))
l2u = d['label2unit_ids']
cl = U['cl_core']; ctx = U['ctx']; bg = U['background']; cls = U['cls']; ult = U['ult']; direct = U['direct']
FILES = ['A0a_setting', 'A0b_notation', 'A0c_tools', 'A0d_cited', 'A0e_design', 'A0f_proof_D', 'A0g_proof_S', 'A0h_proof_M', 'A0i_cited_proofs', 'A1_thm1']
SHORT = lambda f: f.split('_')[0]

def segstr(u):
    return ';'.join('%s:%d-%d' % (SHORT(f), s, e) for f, s, e in u['segs'])
def pgs(u):
    o = pg[u['id']]
    return ('%d' % o['pg0']) if o['pg0'] == o['pg1'] else '%d-%d' % (o['pg0'], o['pg1'])
def name(u):
    t = re.sub(r'\s+', ' ', (u['label'] or u['title'] or '(preamble)'))
    return t
def cons(uid):
    s = sorted(set(ult[uid]) - {'A0intro'})
    return ','.join(s) if s else '-'
def pp(ids): return sum(pg[i]['pp'] for i in ids)
def lines(ids): return sum(byid[i]['lines'] for i in ids)

# ---------------- cited parts for edges
REFRX = re.compile(r'\\(?:ref|eqref|cref|Cref)\{([^}]*)\}')
PART = re.compile(r'^(?:~|\s)*((?:\([A-Za-z0-9\u2032\'\\$^+{}.]+\)(?:~|\s|,|and|or|--|\u2013)*)+)')
def cited_parts(src_uid, tgt_uid):
    out = []
    for a in byid[src_uid]['atoms']:
        for (lab, ln) in a['refs']:
            if l2u.get(lab) != tgt_uid: continue
            line = FL[a['file']][ln - 1]
            for m in REFRX.finditer(line):
                if lab in [x.strip() for x in m.group(1).split(',')]:
                    mm = PART.match(line[m.end():m.end() + 60])
                    if mm: out.append(mm.group(1).strip(' ,~'))
    return sorted(set(out))

# ---------------- label table
labdef = {}
for u in units:
    for a in u['atoms']:
        for (lb, ln) in a['labels']:
            labdef.setdefault(lb, (u['id'], a['file'], ln))
labrefs = collections.defaultdict(list)   # label -> (group, file, line, consumer unit or '')
for (lab, grp, rel, i) in U['ext']:
    labrefs[lab].append((grp, rel, i, ''))
for (lab, cu, grp, f, ln, _) in U['uref']:
    tu = l2u.get(lab)
    g = grp
    labrefs[lab].append(('SELF' if tu == cu else g, 'appendix/%s.tex' % f, ln, cu))
GR = ['A0', 'A1core', 'A1comm', 'A2', 'A3', 'A4', 'A5', 'A6', 'A7', 'Bass', 'B2', 'main', 'A0intro']

# ---------------- THM1.md ledger
thm = open(os.path.join(ROOT, 'Theory_work/Dept/t1/THM1.md'), encoding='utf8').read().split('\n')
if thm[-1] == '': thm = thm[:-1]
heads = []; fence = False
for i, l in enumerate(thm, 1):
    if l.startswith('```'): fence = not fence; continue
    if not fence and re.match(r'#{1,4} ', l):
        heads.append((i, len(l.split(' ')[0]), l.lstrip('# ').strip()))
thm_rows = []
for k, (i, lv, t) in enumerate(heads):
    e = (heads[k + 1][0] - 1) if k + 1 < len(heads) else len(thm)
    thm_rows.append((i, e, lv, t))
# part totals (level-2 or level-1)
parts = []
for k, (i, e, lv, t) in enumerate(thm_rows):
    if lv <= 2:
        e2 = len(thm)
        for (i2, e2_, lv2, t2) in thm_rows[k + 1:]:
            if lv2 <= lv: e2 = i2 - 1; break
        parts.append((i, e2, t))

# ---------------- write TSV
tsv = []
def block(name, cols, rows):
    tsv.append('#TABLE\t' + name)
    tsv.append('#COLS\t' + '\t'.join(cols))
    for r in rows:
        tsv.append('\t'.join(str(x).replace('\t', ' ').replace('\n', ' ') for x in r))
    tsv.append('')

# paper_units
rows = []
for u in units:
    o = pg[u['id']]
    dd = direct.get(u['id'], {})
    gcount = collections.Counter()
    for g, lst in dd.items():
        gcount[g if not g.startswith('A0:') else 'A0'] += len(lst)
    rows.append([u['id'], u['segs'][0][0], segstr(u), u['lines'], u['nb'], '%.2f' % o['p_start'], '%.2f' % o['p_end'], '%.3f' % o['pp'],
                 'anchor' if o['located'] else 'interp', u['kind'], u['label'] or '', re.sub(r'\s+', ' ', u['title'])[:90],
                 'Y' if u['id'] in cl else '', 'Y' if u['id'] in ctx else '', 'Y' if u['id'] in bg else '', cls[u['id']],
                 ','.join(sorted(set(ult[u['id']]) - {'A0intro'})) or '-', ';'.join('%s=%d' % kv for kv in sorted(gcount.items())) or '-',
                 ','.join(l for l in u['labels'])[:200]])
block('paper_units', ['id', 'file', 'line_segments', 'lines', 'nonblank_noncomment_lines', 'pos_start(page.frac)', 'pos_end', 'pp', 'page_method', 'kind', 'label', 'title',
                      'in_thm1_closure', 'implicit_context', 'background', 'class', 'ultimate_consumers', 'direct_ref_counts_by_group', 'labels_defined'], rows)
# paper_files
rows = []
for f in FILES:
    fi = sec['files'][f]
    rows.append([f + '.tex', fi['lines'], '%.2f' % fi['p0'], '%.2f' % fi['p1'], '%.2f' % (fi['p1'] - fi['p0']), '%.1f' % (fi['lines'] / max(fi['p1'] - fi['p0'], 1e-9))])
block('paper_files', ['file', 'lines(wc -l)', 'pos_start', 'pos_end', 'pages', 'lines_per_page'], rows)
rows = [[s['file'], s['start'], s['end'], s['lines'], '%.2f' % (s['p1'] - s['p0']), '%.2f' % s['p0'], re.sub(r'\s+', ' ', s['title'])] for s in sec['sec']]
block('paper_sections', ['file', 'start', 'end', 'lines', 'pp', 'pos_start', 'title'], rows)
# labels
rows = []
for lb, (uid, f, ln) in sorted(labdef.items(), key=lambda kv: (FILES.index(kv[1][1]), kv[1][2])):
    refs = labrefs.get(lb, [])
    cnt = collections.Counter(r[0] for r in refs)
    lst = ['%s:%d[%s]' % (r[1].replace('appendix/', '').replace('.tex', '').replace('sections/', 's/'), r[2], r[0]) for r in refs if r[0] != 'SELF']
    if len(lst) > 70: lst = lst[:70] + ['...(+%d)' % (len(lst) - 70)]
    rows.append([lb, uid, '%s:%d' % (f, ln), lb.split(':')[0] if ':' in lb else '', cls[uid]] + [cnt.get(g, 0) for g in GR + ['SELF']] + [' '.join(lst)])
block('labels', ['label', 'unit', 'defined_at', 'prefix', 'unit_class'] + ['n_' + g for g in GR + ['SELF']] + ['refs(file:line[group])'], rows)
# dropped edges
rows = [[r[0], r[1], r[2], r[3], '%s:%d' % (r[4], r[5])] for r in U['dropped'] if r[0] != 'NAV']
nav = sum(1 for r in U['dropped'] if r[0] == 'NAV')
block('dropped_edges_heuristic', ['rule(M1=from a remark to a theorem-like unit; M2=from a lemma-like unit outside A0a to an A0a Proposition; M3=from A1 core to A1 commentary; section-label refs NAV are not listed, 208 of them)', 'src_unit', 'tgt_unit', 'label', 'at'], rows)
# closure edges
rows = []
for s in sorted(U['edges']):
    if s in cl:
        for t in U['edges'][s]:
            rows.append([s, name(byid[s])[:40], t, name(byid[t])[:40], '|'.join(cited_parts(s, t))])
block('closure_edges_kept', ['src', 'src_name', 'tgt', 'tgt_name', 'cited_parts(raw regex; approximate)'], rows)
# statement-label refs
rows = []
for lab in ['thm:dist', 'eq:thm1', 'cor:many', 'eq:cor2i', 'app:thm1']:
    for (g, rel, ln_, cu) in labrefs.get(lab, []):
        rows.append([lab, g, rel, ln_])
block('thm1_statement_refs', ['label', 'consumer_group', 'file', 'line'], rows)
# thm1 md
rows = [[i, e, e - i + 1, lv, t] for (i, e, lv, t) in thm_rows]
block('thm1md_sections', ['start', 'end', 'lines', 'level', 'heading'], rows)
# working cites
rows = [[r[0], r[1], r[2] + ':' + str(r[3]), r[4]] for r in W]
block('working_proof_cites', ['item', 'consumer', 'file:line', 'text(140 chars)'], rows)
# lean files
decls = [x for x in Lz['decls'] if x['kind'] != '<misc>']
dbyf = collections.defaultdict(list)
for x in decls: dbyf[x['file']].append(x)
def tr(x): return sum(v for k, v in x.items() if (k.startswith('s_') or k.startswith('d_')) and isinstance(v, int))
rows = []
for f in sorted(Lz['sizes']):
    b = 'T1only' if f in Lz['onlyD'] else 'shared' if f in Lz['inter'] else 'T2only' if f in Lz['onlyS'] else 'neither'
    ds = dbyf[f]
    dead = [x for x in ds if x['name'] and tr(x) == 0 and not x['ismain'] and x['kind'] in ('theorem', 'lemma', 'def', 'abbrev', 'structure', 'class', 'inductive')]
    h = Lz['heads'].get(f, ('', ''))
    rows.append([f, Lz['sizes'][f], b, len(ds), sum(x['lines'] for x in ds), len(dead), sum(x['lines'] for x in dead), h[0][:100], h[1][:140].replace('\t', ' '),
                 ','.join(map(str, Lz['statrefs'].get(f, [])[:6])), ','.join(sorted(os.path.relpath(i) if False else i for i in Lz['imports'][f]))[:300]])
block('lean_files', ['file', 'lines', 'class(T1only/shared/T2only/neither)', 'n_decls', 'decl_lines', 'n_zero_ref_cands', 'zero_ref_lines', 'title', 'source_line_in_header', 'STATUS.md_lines', 'imports'], rows)
rows = []
for x in decls:
    rows.append([x['file'], x['kind'], x['full'], x['start'], x['end'], x['lines'], x['bucket'], 'MAIN' if x['ismain'] else '', x['ambig'],
                 x['s_T1only'], x['s_shared'], x['s_T2only'], x['s_other'], x['d_T1only'], x['d_shared'], x['d_T2only'], x['d_other'],
                 'ZERO' if (x['name'] and tr(x) == 0 and not x['ismain']) else ''])
block('lean_decls', ['file', 'kind', 'full_name', 'start', 'end', 'lines', 'file_class', 'main', 'n_decls_sharing_short_name',
                     'refs_strict_in_T1only_files', 'refs_strict_in_shared_files', 'refs_strict_in_T2only_files', 'refs_strict_in_other_files',
                     'refs_dotnotation_T1only', 'refs_dotnotation_shared', 'refs_dotnotation_T2only', 'refs_dotnotation_other', 'zero_ref_candidate'], rows)
os.makedirs(OUTDIR, exist_ok=True)
open(os.path.join(OUTDIR, 'U_usage.tsv'), 'w', encoding='utf8', newline='\n').write('\n'.join(tsv))
pickle.dump(dict(thm_rows=thm_rows, parts=parts, nav=nav), open(SCR + '/rep1.pkl', 'wb'))
print('tsv written', len(tsv), 'lines; NAV dropped', nav)
