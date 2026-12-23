import os, re, glob, json, collections, csv
SCR = os.environ.get('A1MAP_WORK', os.path.dirname(os.path.abspath(__file__)))
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'build_map.py'), encoding='utf8').read())
OUT = os.path.join(ROOT, 'Theory_work', 'Dept', 'short')
os.makedirs(OUT, exist_ok=True)

GNAME = {'T1': 'Thm 1 (+Cor 2(i)) A1_thm1', 'T2': 'Thm 2 (+Cor 1) A2_thm2', 'T3': 'Thm 3 (+Cor 2(ii)) A3_thm3',
         'C2G': 'Cor 2G A4', 'C3': 'Cor 3 A5', 'T4': 'Thm 4 A6', 'T5': 'Thm 5 A7', 'MAIN': 'main text'}

# ---------------------------------------------------------------- working proofs and Lean: name patterns
WP = collections.OrderedDict([
    ('THM1', 'Theory_work/Dept/t1/THM1.md'), ('THM2', 'Theory_work/Dept/t2/THM2.md'), ('THM3', 'Theory_work/Dept/t3/THM3.md'),
    ('COR2G', 'Theory_work/Dept/b1/COR2G.md'), ('COR3', 'Theory_work/Dept/cor3/COR3.md'), ('THM4', 'Theory_work/Dept/t4/THM4.md'),
    ('THM5', 'Theory_work/Dept/t5/THM5.md'), ('LS', 'Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md')])
LEANFILES = sorted(glob.glob('Lean/SmcBvs/**/*.lean', recursive=True)) + ['Lean/SmcBvs.lean'] + \
    sorted(glob.glob('Lean/PAPER_DELTA*.md')) + sorted(glob.glob('Lean/CP1*.md'))
LEANFILES = [f.replace('\\', '/') for f in LEANFILES]

# (regex, [items], evidence class, evidence)
NAMES = [
    (r'L-SCALE|\[SCA\]', ['lem:B-scale'], 'PORTER', 'A1_thm1.tex:51 (I-1) cites lem:B-scale where THM1.md:199 (I-1) cites [SCA] = shared/L-SCALE.md'),
    (r'Lemma D-1\.[12]', ['lem:B-window'], 'PORTER', 'A1_thm1.tex:62 (I-2) cites lem:B-window where THM1.md:209 (I-2) cites [PD] Lemma D-1.1, D-1.2'),
    (r'L-DES|\[DES\]', ['lem:B-des', 'prop:B-conc'], 'PORTER', 'A1_thm1.tex:68 (I-3) cites prop:B-conc + lem:B-des where THM1.md:215 (I-3) cites [DES] = shared/L-DES.md'),
    (r'\[D12\]|DIST-1\b|DIST12', ['prop:B-contract', 'lem:B-aux-transfer'], 'PORTER', 'A1_thm1.tex:90 (I-4) cites prop:B-contract, lem:B-aux-core, -transfer, lem:B-hell where THM1.md:231 (I-4) cites [D12] = W3-DIST/lemmas/DIST12.md (DIST-1)'),
    (r'Lemma X\b|\[X\]', ['lem:B-aux-core'], 'PORTER', 'A1_thm1.tex:101 "(b) Core (Lemma lem:B-aux-core, given the design, with A1)" = THM1.md:238 "(b) Core ([D12] D.4 Step 1; Lemma X given the design, with A1)"'),
    (r'L-HELL|\[HL\]', ['lem:B-hell'], 'PORTER+TITLE', 'A1_thm1.tex (I-4)(e) cites lem:B-hell; shared/L-HELL.md "Hellinger reduction"'),
    (r'Lemma D-3\.1', ['lem:B-D-exc'], 'PORTER', 'A1_thm1.tex:127 (I-5) cites lem:B-D-exc where THM1.md:254 (I-5) cites [PD] Lemma D-3.1'),
    (r'Lemma R-M1', ['lem:B-red'], 'PORTER', 'A1_thm1.tex:151 (I-7) cites lem:B-red where THM1.md:273 (I-7) cites [PM] Lemma R-M1; [PM] §8.1 "the candidate problem is an A1 instance"'),
    (r'\[PM\][^\n]{0,60}?Lemma M0', ['lem:B-pop'], 'STRUCTURE', '[PM] §2 Lemma M0 (population) = first lemma of A0h (lem:B-pop, Population least squares); A0h follows [PM] section by section'),
    (r'\[PM\][^\n]{0,60}?Lemma F1|L-FIX', ['lem:B-F1'], 'STRUCTURE', '[PM] §3.1 Lemma F1 = lem:B-F1 (label keeps the name)'),
    (r'\[PM\][^\n]{0,60}?Lemma F2|L-FIX', ['lem:B-F2'], 'STRUCTURE', '[PM] §3.2 Lemma F2 = lem:B-F2 (label keeps the name)'),
    (r'\[PM\][^\n]{0,60}?Lemma L\b|L-LIL', ['lem:B-lil'], 'STRUCTURE', '[PM] §4 Lemma L (score LIL) = lem:B-lil'),
    (r'L-POST', ['lem:B-post'], 'TITLE', 'shared/L-POST.md "posterior summaries" = lem:B-post "Posterior summaries"'),
    (r'\[T2\][^\n]{0,30}?Lemma A\.6', ['lem:B-post'], 'PORTER', 'A3_thm3.tex:109 (I-4): "Lemma lem:B-post(a),(b), which is Lemma THM2 Part A, Lemma A.6"'),
    (r'L-SCORE|\[SC\]', ['lem:B-score'], 'TITLE', 'shared/L-SCORE.md "the coded score and the conditional posterior" = lem:B-score "Score and conditional posterior"'),
    (r'L-FLOOR', ['lem:B-floor'], 'TITLE', 'shared/L-FLOOR.md "two-floor bridge" = lem:B-floor "Two floors"; A0e_design.tex:1 comment "two-floor bridge"'),
    (r'L-RAND', ['lem:B-unif'], 'TITLE', 'shared/L-RAND.md "uniform fixed-design form and random-design transfer" = lem:B-unif; A0e_design.tex:1 comment "uniform transfer"'),
    (r'L-T03|T03\u266f|Theorem FD', ['prop:B-fd', 'lem:B-aux-fd'], 'TITLE', 'shared/L-T03sharp.md "fixed-design selection core"; THM2 "Theorem FD ... n >= n_FD" = lem:B-aux-fd/eq:B-fd-nfd; AMBIGUOUS between the two'),
    (r'\[ER\]|Prop\. ER|Proposition ER', ['prop:B-fd-exp', 'prop:B-S-exp'], 'TITLE', '[ER] = W3-POST2 C_expectation.md (expectation bound); AMBIGUOUS between prop:B-fd-exp and prop:B-S-exp'),
    (r'\[PD\]', ['sec:B-proof-D'], 'STRUCTURE', '[PD] = Dept/wave2/D/PROOF.md, the earlier proof of Thm D that A0f ports (A0f_proof_D.tex:1)'),
    (r'\[PM\]', ['sec:B-proof-M'], 'STRUCTURE', '[PM] = Dept/wave2/M/PROOF.md, the earlier proof of Thm M / Cor M1 that A0h ports'),
    (r'\[S\](?=[ ,;.)\u00a7])', ['sec:B-proof-S'], 'STRUCTURE', '[S] = Dept/wave2/S/PROOF.md (COR2G.md:169), the earlier proof of Thm S / Cor S1 that A0g ports'),
    (r'Proposition SH', ['lem:B-aux-below'], 'RELATED', 'NOT the same item: COR3 Prop SH treats the same sqrt2 example; COR3.md:880 says lem:B-aux-below states less'),
    (r'\bThm D\b|\bThmD\b', ['thm:th-dist'], 'NAME!=ITEM', 'LS "Thm D" is the signed Theorem 1 (LS v1.2 added the size clause); Prop A.1 is the earlier draft Thm 3.1. Listed for traceability only'),
    (r'\bThm S\b', ['thm:th-select'], 'NAME!=ITEM', 'LS "Thm S" is the signed Theorem 2; Prop A.2 is the earlier draft Thm 3.3'),
    (r'\bCor S1\b', ['cor:th-fixed'], 'NAME!=ITEM', 'LS "Cor S1" is the signed Corollary 1; Prop A.3 is the earlier draft Cor 3.5'),
    (r'\bThm M\b', ['thm:th-mis'], 'NAME!=ITEM', 'LS "Thm M" is the signed Theorem 3; Prop A.4 is the earlier draft Thm 3.6'),
    (r'\bCor M1\b', ['cor:th-many'], 'NAME!=ITEM', 'LS "Cor M1" is the signed Corollary 2; Prop A.5 is the earlier draft Cor 3.7'),
]
for lab in sorted(A0LABELS):
    NAMES.append((re.escape(lab) + r'(?![A-Za-z0-9-])', [lab], 'EXACT', 'the LaTeX label itself'))
# printed numbers of the paper (e.g. "Lemma A.6") are NOT searched in the working proofs: THM2.md numbers its own
# lemmas A.1-A.7, B.1-B.5 and THM2's "Lemma A.6 (posterior summaries)" is not the paper's Lemma A.6 (see notes).

def scan_names(files):
    hits = collections.defaultdict(lambda: collections.defaultdict(list))  # item -> file -> [(line, pattern)]
    for f in files:
        L = open(f, encoding='utf8').read().split('\n')
        for rx, items, ev, why in NAMES:
            p = re.compile(rx)
            for i, s in enumerate(L, 1):
                for m in p.finditer(s):
                    for it in items:
                        hits[it][f].append((i, m.group(0), ev))
    return hits

wp_hits = scan_names(list(WP.values()))
lean_hits = scan_names(LEANFILES)
WPSHORT = {v: k for k, v in WP.items()}

def fmt_hits(h, short):
    out = []
    for f, lst in h.items():
        names = collections.OrderedDict()
        for i, nm, ev in lst:
            names.setdefault((nm, ev), []).append(i)
        parts = []
        for (nm, ev), ls in names.items():
            ls = sorted(set(ls))
            lstr = ','.join(map(str, ls[:8])) + (f',…(+{len(ls)-8})' if len(ls) > 8 else '')
            parts.append(f'"{nm}" [{ev}] l.{lstr}')
        out.append(f'{short(f)}: ' + '; '.join(parts))
    return ' || '.join(out)

# ---------------------------------------------------------------- rows
def unit_of(x):
    return U[x] if x in U else U[label_unit[x]]

rows = []
def row_for(node):
    if node in A0LABELS:
        fn, ln = label_line[node]
        if node.startswith('sec:') or node.startswith('app:'):
            iu = U[label_unit[node]]
            # whole subsection range: from heading to the line before the next heading of same or higher level in this file
            heads = [u['a'] for u in units if u['file'] == fn and u['kind'] == 'section' and u['a'] > iu['a']]
            a = iu['a']; b = (min(heads) - 1) if heads else len(src[fn])
            if node == 'app:prelim': fn, a, b = 'A0_preliminaries.tex', iu['a'], len(src[fn])
            kind = 'section'; title = aux.get(node, {}).get('title', iu['title'])
            nested = False
        else:
            u = U[label_unit[node]]
            if u['id'] == node or u['kind'] == 'table':
                a, b = u['a'], u['b']; nested = False; kind = u['kind']; title = u['title']
            else:
                # equation nested in a unit
                L = src[fn]; a = ln
                while a > 1 and 'begin{equation' not in L[a - 1]: a -= 1
                b = ln
                while b < len(L) and 'end{equation' not in L[b - 1]: b += 1
                nested = True; kind = 'equation'; title = aux.get(node, {}).get('title', '')
                title = f'display in {u["id"]}' + (f' ({u["title"]})' if u['kind'] == 'unlabelled' else '')
    else:
        u = U[node]; fn, a, b = u['file'], u['a'], u['b']; nested = False; kind = u['kind']; title = u['title']
    return fn, a, b, nested, kind, title

def via(node, g):
    starts = sorted(root_edges[g])
    prev = {s: None for s in starts}; q = collections.deque(starts)
    while q:
        x = q.popleft()
        if x == node: break
        for y in sorted(edges.get(x, ())):
            if y not in prev: prev[y] = x; q.append(y)
    if node not in prev: return ''
    p = [node]
    while prev[p[-1]] is not None: p.append(prev[p[-1]])
    return ' > '.join(reversed(p))

def ext_users(node, groups):
    labs = [node] if node in A0LABELS else []
    if node in U:
        labs += U[node]['labels_inside']
    labs = list(dict.fromkeys(labs))
    out = []
    for lab in labs:
        for g, f, i in ext_cites.get(lab, []):
            if g in groups:
                out.append(f'{f}:{i}' + ('' if lab == node else f' ({lab})'))
    return list(dict.fromkeys(out))

def int_users(node):
    labs = [node] if node in A0LABELS else []
    if node in U: labs += U[node]['labels_inside']
    labs = list(dict.fromkeys(labs))
    own = label_unit.get(node, node)
    out = []
    for lab in labs:
        for f, i, cu, k in cites.get(lab, []):
            if cu == own or cu == node: continue
            out.append(f'{cu}@{f[:-4]}:{i}' + ('' if k == 'ref' else f'[{k}]') + ('' if lab == node else f' ({lab})'))
    return list(dict.fromkeys(out))

ORDER = {f: k for k, f in enumerate(A0FILES)}
nodes = sorted(A0LABELS, key=lambda l: (ORDER[label_line[l][0]], label_line[l][1])) + \
    [u['id'] for u in units if u['kind'] == 'proof-block']
nodes.sort(key=lambda x: (ORDER[row_for(x)[0]], row_for(x)[1]))

csvrows = []
for node in nodes:
    fn, a, b, nested, kind, title = row_for(node)
    plo, phi, apx = page_info(fn, a, b)
    r, side, cls = classify(node)
    rr, side_r, cls_r = classify(node, REACHRAW)
    notes = []
    if node in U: notes += U[node]['notes']
    elif node in label_unit and label_unit[node] in U and U[label_unit[node]]['id'] == node: notes += U[node]['notes']
    if nested: notes.append('nested display: size counted in its container')
    if cls != cls_r: notes.append(f'RAW closure differs: {cls_r} (reached raw by {",".join(rr)})')
    pr = printed(node) if node in A0LABELS else ('proof of ' + printed(U[node]['proves']))
    wp = fmt_hits(wp_hits.get(node, {}), lambda f: WPSHORT[f])
    ln = fmt_hits(lean_hits.get(node, {}), lambda f: f.replace('Lean/', ''))
    row = collections.OrderedDict(
        id=node, printed=pr, title=re.sub(r'\s+', ' ', title).strip(), kind=kind, file=fn, lines=f'{a}-{b}', n_lines=b - a + 1,
        pages=(f'{plo}-{phi}' if plo else ''), approx_pages=apx,
        used_by_secA1_internal='; '.join(int_users(node)),
        used_by_T1_A1_thm1='; '.join(ext_users(node, ['T1'])),
        used_by_T2_A2_thm2='; '.join(ext_users(node, ['T2'])),
        used_by_later='; '.join(f'{g}:' + ', '.join(ext_users(node, [g])) for g in LATER if ext_users(node, [g])),
        used_by_main_text='; '.join(ext_users(node, ['MAIN'])),
        working_proofs=wp, lean=ln,
        reach=','.join(r), reach_raw=','.join(rr), side=side, cls=cls, cls_raw=cls_r,
        T1_via=via(node, 'T1') if 'T1' in r else '', notes=' | '.join(notes))
    csvrows.append(row)

# ---------------------------------------------------------------- partition units for totals
def unit_class(u):
    if u.get('commentary'):
        host = u.get('host')
        base = classify(host) if host else classify(u['id'])
        baser = classify(host, REACHRAW) if host else classify(u['id'], REACHRAW)
        return base[2], baser[2]
    return classify(u['id'])[2], classify(u['id'], REACHRAW)[2]

CLASSES = ['T1-ONLY', 'T2-ONLY', 'JOINT', 'LATER-ALSO', 'LATER-ONLY', 'UNUSED']
per_file = collections.OrderedDict()
for fn in A0FILES:
    d = dict(lines=len(src[fn]))
    lp_ = page_info(fn, 1, len(src[fn]))
    d['pages'] = f'{lp_[0]}-{lp_[1]}'; d['approx'] = lp_[2]
    for c in CLASSES: d[c] = [0, 0, 0.0]; d[c + '_raw'] = [0, 0, 0.0]
    per_file[fn] = d
unit_rows = []
for u in units:
    if u['kind'] == 'preamble': continue
    c, cr = unit_class(u)
    plo, phi, apx = page_info(u['file'], u['a'], u['b'])
    n = u['b'] - u['a'] + 1
    d = per_file[u['file']]
    d[c][0] += 1; d[c][1] += n; d[c][2] += apx
    d[cr + '_raw'][0] += 1; d[cr + '_raw'][1] += n; d[cr + '_raw'][2] += apx
    unit_rows.append((u, c, cr, plo, phi, apx, n))

# ---------------------------------------------------------------- hinge edges for T1 (filtered graph)
def reach_wo(starts, skip):
    seen = set(); st = list(starts)
    while st:
        x = st.pop()
        if x in seen: continue
        seen.add(x)
        for y in edges.get(x, ()):
            if (x, y) != skip: st.append(y)
    return seen
hinges = []
base = {x for x in REACH['T1'] if x in U}
for x in sorted(REACH['T1']):
    for y in sorted(edges.get(x, ())):
        lost = base - reach_wo(root_edges['T1'], (x, y))
        if lost:
            hinges.append((len(lost), x, y, edge_why.get((x, y), ''), sorted(lost)))
hinges.sort(key=lambda h: (-h[0], h[1], h[2]))

json.dump(dict(rows=csvrows, per_file=per_file, hinges=hinges[:25],
               unit_rows=[(u['id'], u['kind'], u['file'], u['a'], u['b'], u['title'], c, cr, plo, phi, apx, n, u.get('host'), u['notes'])
                          for (u, c, cr, plo, phi, apx, n) in unit_rows],
               ext=ext_cites, cites=cites), open(os.path.join(SCR, 'report.json'), 'w'), indent=0)

with open(os.path.join(OUT, 'A1_USAGE_MAP.csv'), 'w', newline='', encoding='utf8') as f:
    w = csv.DictWriter(f, fieldnames=list(csvrows[0].keys()))
    w.writeheader(); w.writerows(csvrows)
print('rows', len(csvrows))
for fn, d in per_file.items():
    print(fn, d['lines'], d['pages'], d['approx'], {c: (d[c][0], d[c][1], round(d[c][2], 1)) for c in CLASSES})
print('hinges'); [print(h[0], h[1], '->', h[2], h[3]) for h in hinges[:12]]
