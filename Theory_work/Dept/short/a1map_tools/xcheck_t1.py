"""Cross-check of A1_USAGE_MAP against Team T1's ledger (U_usage.tsv on origin/dept/theory-t1-short).

Run after write_md.py, from anywhere:  A1MAP_WORK=<scratch> python xcheck_t1.py
Reads the ledger with `git show <ref>:<path>` (ref default origin/dept/theory-t1-short; fetch first), the map's
CSV, and graph.json / report.json from $A1MAP_WORK. Appends (or replaces) section 12 of A1_USAGE_MAP.md.
"""
import os, json, csv, subprocess, collections, re
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
WORK = os.environ.get('A1MAP_WORK', HERE)
REF = os.environ.get('T1_LEDGER_REF', '05e44cd9')          # T1 ledger declared final at this commit
C2G_REF = os.environ.get('C2G_LEDGER_REF', 'origin/dept/theory-c2g-short')
F3PATH = 'Theory_work/Dept/short/t1/audit/F3_items.tsv'
EPATH = 'Theory_work/Dept/short/c2g/w1/E_ledger.md'
LPATH = 'Theory_work/Dept/short/t1/audit/U_usage.tsv'
OUT = os.path.join(ROOT, 'Theory_work', 'Dept', 'short', 'A1_USAGE_MAP.md')

sha = subprocess.run(['git', '-C', ROOT, 'log', '-1', '--format=%h', REF, '--', LPATH], capture_output=True, text=True).stdout.strip()
esha = subprocess.run(['git', '-C', ROOT, 'log', '-1', '--format=%h', C2G_REF, '--', EPATH], capture_output=True, text=True).stdout.strip()
tsv = subprocess.run(['git', '-C', ROOT, 'show', f'{REF}:{LPATH}'], capture_output=True, text=True, encoding='utf8').stdout
blocks = {}; cur = None; cols = None
for L in tsv.split('\n'):
    if L.startswith('#TABLE'): cur = L.split('\t')[1]; blocks[cur] = []; cols = None
    elif L.startswith('#COLS'): cols = L.split('\t')[1:]
    elif L and cur: blocks[cur].append(dict(zip(cols, L.split('\t'))))

mine = {r['id']: r for r in csv.DictReader(open(os.path.join(ROOT, 'Theory_work', 'Dept', 'short', 'A1_USAGE_MAP.csv'), encoding='utf8'))}
G = json.load(open(os.path.join(WORK, 'graph.json')))
R = json.load(open(os.path.join(WORK, 'report.json')))
tunits = {u['id']: u for u in B} if (B := blocks['paper_units']) else {}
tlabs = {l['label']: l for l in blocks['labels']}
MAP = {'T1-only': 'T1-ONLY', 'T1+later': 'LATER-ALSO', 'later-only': 'LATER-ONLY', 'DEAD-CHAIN': 'UNUSED', 'UNREF': 'UNUSED',
       'ROADMAP-ONLY': 'UNUSED', 'T1-commentary-only': 'T1-ONLY', 'SHARED-T2': 'JOINT'}
GRP = collections.OrderedDict([('T1 (A1)', (['T1'], ['n_A1core', 'n_A1comm'])), ('T2 (A2)', (['T2'], ['n_A2'])), ('T3 (A3)', (['T3'], ['n_A3'])),
       ('Cor 2G (A4)', (['C2G'], ['n_A4'])), ('Cor 3 (A5)', (['C3'], ['n_A5'])), ('Thm 4 (A6)', (['T4'], ['n_A6'])),
       ('Thm 5 (A7)', (['T5'], ['n_A7'])), ('main+B', (['MAIN'], ['n_main', 'n_Bass', 'n_B2']))])

# reasons for the class disagreements, keyed by label; each names the deciding edge(s) with file:line
REASON = {
    'lem:B-F1': 'MAP-POSITIONAL: map follows `lem:B-red` → A8 setting paragraph A0h:21-101 (positional rule) → `lem:B-F2` (cited at A0h:97) → `lem:B-F1` (A0h:195). Ledger has no positional edge; its only users are the Prop A.4 proofs (dead) → DEAD-CHAIN.',
    'lem:B-F2': 'MAP-POSITIONAL: as for `lem:B-F1`; the deciding sentence is A0h:97 ("By Lemma~\\ref{lem:B-F2}(a), almost surely only finitely many $n$ …") inside the A8 setting paragraph above `lem:B-red`.',
    'lem:B-pop': 'MAP-POSITIONAL: same chain (`lem:B-F2` cites `lem:B-pop` at A0h:210) adds T1 to Cor 3\'s direct use (A5_cor3.tex:21, 32). Ledger: later-only (A5).',
    'prop:B-D-explicit': 'EXTENT: map counts the "Setting of the next lemma" paragraph A0f:65-80 as part of `lem:B-D-exc`; it contains the forward pointer A0f:71 "Step~1 of the proof of Proposition~\\ref{prop:B-D-explicit}". Ledger keeps A0f:65-80 as a separate prose unit (outside its closure), so nothing used cites `prop:B-D-explicit` → DEAD-CHAIN.',
    'lem:B-aux-core': 'LEDGER-FOLLOWS-PARAGRAPH: ledger reaches it from Cor 2G: `lem:B-floor` (A0e:202) → `eq:B-csel` → its paragraph "Fixed-design selection." A0d:160-177 → `thm:th-select` (A0d:176) → proof A0g → `prop:B-fd` (A0g:103) → `lem:B-aux-fd` → `lem:B-aux-core` (A0i:1004). The map does not follow refs to lemmas/propositions from titled paragraphs of A0a-A0e (rule `mention`), so Cor 2G stops at A0d:160-177 → T1-ONLY.',
    'lem:B-aux-mix': 'LEDGER-FOLLOWS-PARAGRAPH: same Cor 2G chain as `lem:B-aux-core` (then `lem:B-aux-core` → `lem:B-aux-mix`).',
    'thm:th-select': 'LEDGER-FOLLOWS-PARAGRAPH: ledger: A0d:176 in the paragraph of `eq:B-csel` (reached from `lem:B-floor`, Cor 2G) cites `thm:th-select`. Map: that ref is a `mention`, and refs to Props A.1-A.5 from outside their proofs are `backref` → UNUSED (RAW: LATER-ALSO).',
    'prop:B-fd': 'LEDGER-FOLLOWS-PARAGRAPH: ledger: via A0d:173 (same paragraph) and the proof of `thm:th-select` (A0g:103). Map: both edges sit behind the `mention`/`backref` rules → UNUSED.',
    'rem:B-csel': 'LEDGER-FOLLOWS-PARAGRAPH: ledger: cited at A0d:175 in the paragraph of `eq:B-csel`. Map: `mention` → UNUSED.',
    'lem:B-unif': 'LEDGER-FOLLOWS-PARAGRAPH: ledger: cited by the proof of `thm:th-select` (A0g:76, 77, 91, 107), which its Cor 2G chain reaches. Map: that proof is unreached → UNUSED.',
    'lem:B-aux-fd': 'LEDGER-FOLLOWS-PARAGRAPH: ledger: via `prop:B-fd`\'s proof (A0i:1067). Map: unreached → UNUSED.',
    'tab:B-not-1': 'MAP-SECTION-REF: map: refs to "Section~\\ref{sec:B-notation}" (e.g. A0f:49) reach the "Notation." paragraph, which cites the tables (A0b:5, range Tables 9–12). Ledger drops all 208 section-label refs (NAV) and puts the tables inside its prose unit A0b:5-143 → UNREF.',
}
for t in ('tab:B-not-2', 'tab:B-not-3', 'tab:B-not-4'): REASON[t] = REASON['tab:B-not-1']

# ---------------------------------------------------------------- comparisons
cls_rows, user_rows, ext_rows, miss = [], [], [], []
ext = G['ext_cites']
for lab, m in mine.items():
    if lab.startswith('PF:') or m['kind'] == 'section':
        continue
    t = tlabs.get(lab)
    if t is None: miss.append(lab); continue
    myc = collections.Counter(g for g, f, i in ext.get(lab, []))
    for name, (mg, tc) in GRP.items():
        a = sum(myc.get(g, 0) for g in mg); b = sum(int(t[c] or 0) for c in tc)
        if a != b: user_rows.append((lab, name, a, b))
    if m['kind'] == 'equation':
        continue
    u = tunits[t['unit']]
    if MAP.get(u['class'], u['class']) != m['cls']:
        cls_rows.append((lab, m['printed'], m['cls'], m['cls_raw'], u['class'], u['ultimate_consumers'], REASON.get(lab, 'UNEXPLAINED')))
    segs = u['line_segments']
    if segs.split(';')[0].split(':')[-1] != m['lines']:
        ma, mb = map(int, m['lines'].split('-'))
        f0, r0 = segs.split(';')[0].split(':'); ta, tb = map(int, r0.split('-'))
        why = []
        if ';' in segs: why.append('E2 ledger adds the remote proof/pieces (' + segs.split(';', 1)[1] + '); the map keeps them as separate `PF:` rows')
        if ma < ta: why.append(f'E3 map includes the preceding setting paragraph l.{ma}-{ta - 1}')
        if ta < ma and m['kind'] == 'table': why.append('E5 ledger has no table units; the tables sit inside its prose unit A0b:5-143')
        if tb > mb + 1: why.append(f'E4 ledger includes the text after the item l.{mb + 1}-{tb} (map: separate untitled block)')
        elif tb == mb + 1: why.append('E1 ledger counts the trailing blank/comment line')
        if mb > tb: why.append(f'E6 map extends to l.{mb}')
        ext_rows.append((lab, m['file'].split('_')[0], m['lines'], segs, m['n_lines'], u['lines'], '; '.join(why) or '?'))

# unlabelled units: compare with the ledger unit that overlaps most
def segl(u):
    for s in u['line_segments'].split(';'):
        f, r = s.split(':'); a, b = r.split('-'); yield f, int(a), int(b)
UNL = {
    'bg': 'LEDGER-PROSE: ledger classes prose units only by `\\ref`s to labels they contain (none here); it counts this unit as Thm 1 "background" (its §2), outside the classes. Map reaches it through section refs / the positional rule.',
    'nobg': 'LEDGER-PROSE: ledger classes prose units only by `\\ref`s to labels they contain; map reaches it through a section ref or the positional rule (setting text above an item that is reached).',
    'A0f': 'MAP-POSITIONAL: map: setting text of A0f above `lem:B-D-exc` (cited by A1_thm1) → T1-ONLY. Ledger: prose unit of the proof of Prop A.1, which nothing uses.',
    'A0h21': 'MAP-POSITIONAL: map: setting paragraph above `lem:B-red` (cited by A1_thm1 and A5) → LATER-ALSO. Ledger: used only by the dead Prop A.4/A.5 proofs → DEAD-CHAIN.',
    'csel': 'LEDGER-FOLLOWS-PARAGRAPH: same as `thm:th-select` (ledger: later-only via Cor 2G; map: also reached by T1 through "Section~\\ref{sec:B-cited}", A0f:65).',
    'grpfd': 'LEDGER-FOLLOWS-PARAGRAPH: A0i paragraphs of the `prop:B-fd` proof group; reached in the ledger through the Cor 2G chain above; unreached in the map.',
    'constX': 'LEDGER-FOLLOWS-PARAGRAPH: holds `eq:B-aux-CX`; ledger adds Cor 2G through `lem:B-aux-core` (chain above). Map: T1-ONLY.',
    'grpX': 'LEDGER-PROSE: heading paragraph of the `prop:B-contract` proof group (no label); map attaches it to `prop:B-contract` (T1-ONLY).',
    'host': 'EXTENT: untitled commentary inside the ledger\'s unit of its host; class follows the host (see the host\'s row).',
}
unl_rows = []
tu = [u for u in blocks['paper_units'] if u['file'].startswith('A0')]
for (uid, kind, fn, a, b, title, c, cr, plo, phi, apx, n, host, notes) in R['unit_rows']:
    if kind not in ('unlabelled', 'section'): continue
    ab = fn.split('_')[0]
    best, ov = None, 0
    for u in tu:
        for f, x, y in segl(u):
            if f == ab and min(b, y) - max(a, x) + 1 > ov: ov = min(b, y) - max(a, x) + 1; best = u
    if best is None:
        unl_rows.append((uid, f'{ab}:{a}-{b}', c, '—', '—', 'not in the ledger (A0_preliminaries is outside its file set)')); continue
    if MAP.get(best['class'], best['class']) == c: continue
    if host and best['label'] == host: r = UNL['host']
    elif fn.startswith('A0f'): r = UNL['A0f']
    elif fn.startswith('A0h') and a == 21: r = UNL['A0h21']
    elif fn.startswith('A0d') and a == 160: r = UNL['csel']
    elif fn.startswith('A0i') and a in (821, 841): r = UNL['grpfd']
    elif fn.startswith('A0i') and a == 408: r = UNL['constX']
    elif fn.startswith('A0i') and a == 402: r = UNL['grpX']
    else: r = UNL['bg'] if best['background'] == 'Y' else UNL['nobg']
    unl_rows.append((uid, f'{ab}:{a}-{b}', c + ('' if c == cr else f' ({cr})'), f'{best["id"]} {best["line_segments"]}', best['class'], r))

# ---------------------------------------------------------------- write section 12
L = []
P = L.append
P('## 12. Cross-check against Team T1\'s ledger, T1\'s F3 item list and the Cor 2G E-ledger')
P('')
P(f'Sources: (1) T1 ledger `{LPATH}` + `U_usage_ledger.md` at `{REF}` (declared final; the two files last changed in `{sha}`), §12.1-12.5; '
  f'(2) T1 `{F3PATH}` at `{REF}` (judged ON-T1 / LATER / OFF per item), §12.6; (3) Cor 2G `{EPATH}` §3 at `{esha}`, §12.7; '
  '(4) hand-typed mentions without `\\ref`, which neither \\ref-based ledger sees, §12.8.')
P('')
P(f'(1) is compared row by row with this map, '
  'by label for labelled items and by largest line overlap for prose units. Class names: the ledger\'s T1-only → T1-ONLY, '
  'T1+later → LATER-ALSO, later-only → LATER-ONLY, DEAD-CHAIN / UNREF / ROADMAP-ONLY → UNUSED. The two were built independently.')
P('')
P('**Where they agree.**')
P(f'- Direct `\\ref` users: for every A0 label, the per-group occurrence counts (A1, A2, A3, A4, A5, A6, A7, main + B files) are equal in both: '
  f'{len(user_rows)} disagreements.')
P('- Both find that Thm 2 (`A2_thm2.tex`) cites no §A.1 label, so there is no T2-ONLY or JOINT material; that A6 and A7 cite nothing; '
  'that A3 cites only `lem:B-post`.')
P(f'- Class: the two maps agree on {sum(1 for l, m in mine.items() if not l.startswith("PF:") and m["kind"] not in ("section", "equation") and l in tlabs) - len(cls_rows)} '
  f'of {sum(1 for l, m in mine.items() if not l.startswith("PF:") and m["kind"] not in ("section", "equation") and l in tlabs)} labelled items (equations and sections excluded; '
  '"Proof of" blocks are merged into their proposition in the ledger).')
if miss: P(f'- Labels in this map but not in the ledger: {", ".join("`" + x + "`" for x in miss)}.')
P('')
P('**Reason codes.** MAP-POSITIONAL = this map\'s rule "an item depends on the setting text above it in its subsection" decides it. '
  'MAP-SECTION-REF = this map follows "Section~\\ref{…}" into the section\'s titled paragraphs; the ledger drops all section refs. '
  'LEDGER-FOLLOWS-PARAGRAPH = the ledger follows refs from a titled setting paragraph of A0a-A0e (here the paragraph that holds `eq:B-csel`, '
  'A0d:160-177) to lemmas and propositions, which this map records as `mention` and does not follow. LEDGER-PROSE = the ledger classes prose '
  'units only by the labels they contain. EXTENT = the units are cut differently. Neither rule is "right": they are the judged edges §6 lists.')
P('')
P(f'### 12.1 Class disagreements, labelled items ({len(cls_rows)})')
P('')
P('| label | printed | map (RAW) | ledger (consumers) | reason |')
P('|---|---|---|---|---|')
for lab, pr, c, cr, tc, cons, r in cls_rows:
    P(f'| `{lab}` | {pr} | {c} ({cr}) | {tc} ({cons}) | {r} |')
P('')
P('Net effect on the split: the ledger moves `lem:B-aux-core` and `lem:B-aux-mix` (≈4.8 pp) from T1-ONLY to "shared with Cor 2G", '
  'and puts the selection chain (`thm:th-select` + proof, `prop:B-fd`, `lem:B-unif`, `rem:B-csel`, `lem:B-aux-fd`; ≈9 pp) under Cor 2G instead of UNUSED. '
  'This map puts `lem:B-F1`, `lem:B-F2`, `lem:B-pop` and `prop:B-D-explicit` on the Thm 1 side, where the ledger has them dead or later-only. '
  'Each case turns on one sentence: A0d:173-176 (ledger) or A0h:97 and A0f:71 (map).')
P('')
P(f'### 12.2 Direct-user disagreements ({len(user_rows)})')
P('')
if user_rows:
    P('| label | group | map | ledger |'); P('|---|---|---|---|')
    for r in user_rows: P('| `%s` | %s | %d | %d |' % r)
else:
    P('None: every A0 label has the same number of `\\ref`/`\\eqref` occurrences from each consumer group in both.')
P('')
P(f'### 12.3 Prose units with different classes ({len(unl_rows)})')
P('')
P('| map unit | lines | map class (RAW) | ledger unit | ledger class | reason |')
P('|---|---|---|---|---|---|')
for r in unl_rows: P('| `%s` | %s | %s | %s | %s | %s |' % r)
P('')
P(f'### 12.4 Line-range differences, labelled items ({len(ext_rows)})')
P('')
P('Codes: E1 the ledger counts one trailing blank/comment line; E2 the ledger joins the proof that sits in another file (or stray lines) to the '
  'statement, the map keeps a separate `PF:` row; E3 the map includes the "Setting of the next lemma." (or "Explicit form.", "A signal below '
  'the threshold.", "Expected posterior loss …") paragraph before the item; E4 the ledger includes the commentary after the item, which the map '
  'lists as an untitled block (§7); E5 tables. Sizes in this map\'s §4 are therefore not comparable one to one with the ledger\'s.')
P('')
P('| label | file | map lines | ledger segments | map n | ledger n | why |')
P('|---|---|---|---|---|---|---|')
for r in ext_rows: P('| `%s` | %s | %s | %s | %s | %s | %s |' % r)
P('')
P('### 12.5 Ledger content this map does not cover')
P('')
P('The ledger also has: §A.2 (`A1_thm1.tex`) per unit, a THM1.md section ledger, who cites the Theorem 1 statements, and the Lean import '
  'closures with per-declaration zero-reference candidates (Theorem 1 closure 65 files / 17694 lines, 13830 shared with Theorem 2). '
  'This map\'s Lean column instead matches docstring/comment names to paper items (§5, §8); the two Lean views do not conflict: the ledger also '
  'finds no Lean declaration named after `lem:B-D-exc` or `lem:B-red`, and both note that `ThmD`/`ThmS` carry the old labels.')
P('')

# ================================================================ (2) F3 items
def gshow(ref, path):
    return subprocess.run(['git', '-C', ROOT, 'show', f'{ref}:{path}'], capture_output=True, text=True, encoding='utf8').stdout
F3 = list(csv.DictReader(gshow(REF, F3PATH).splitlines(), delimiter='\t'))
ucls = collections.defaultdict(dict)
for (uid, kind, fn, a, b, title, c, cr, plo, phi, apx, n, host, notes) in R['unit_rows']:
    for i in range(a, b + 1): ucls[fn][i] = (uid, c)
E_T1, E_RAW = G['edges'], G['edges_raw_only']
roots_t1 = sorted({lab for lab, us in G['ext_cites'].items() for g, f, i in us if g == 'T1'})
def bfs_path(target):
    prev = {s_: None for s_ in roots_t1}; q = collections.deque(roots_t1)
    while q:
        x = q.popleft()
        if x == target: break
        for y in sorted(E_T1.get(x, ())):
            if y not in prev: prev[y] = x; q.append(y)
    if target not in prev: return ''
    pth = [target]
    while prev[pth[-1]] is not None: pth.append(prev[pth[-1]])
    return ' > '.join(reversed(pth))
def t1lines(lab):
    return ', '.join(f'{f}:{i}' for g, f, i in G['ext_cites'].get(lab, []) if g == 'T1')
f3_rows = []
for r in F3:
    fn = r['file']
    if not fn.startswith('A0'): continue
    a, b = map(int, r['lines'].split('-'))
    cnt = collections.Counter(); cl = {}
    for i in range(a, b + 1):
        if i in ucls[fn]: u, c = ucls[fn][i]; cnt[u] += 1; cl[u] = c
    if not cnt: continue
    main = cnt.most_common(1)[0][0]
    on = lambda c: c in ('T1-ONLY', 'LATER-ALSO'); lat = lambda c: c in ('LATER-ONLY', 'LATER-ALSO')
    f3 = r['label']; f3on = f3.startswith('ON-T1'); f3lat = f3.startswith('LATER')
    mc = cl[main]
    dis = (f3on != on(mc)) or (f3lat and not lat(mc))
    minor = [f'`{u}`={cl[u]}' for u in cnt if u != main and on(cl[u]) != f3on]
    if not dis and not minor: continue
    if dis:
        if main in mine and f3 != 'LATER' and t1lines(main) and not f3on:
            why = f'CITED-BY-T1: A1_thm1.tex `\\ref`s it ({t1lines(main)}); F3 judges it off the Theorem 1 path ({r["kind_of_cut"] or "-"}: {r["reason"]}).'
        elif f3.startswith('LATER') and on(mc):
            why = (f'CITED-BY-T1: A1_thm1.tex `\\ref`s it ({t1lines(main)}); F3: LATER ({r["reason"]}).' if t1lines(main)
                   else f'MAP-POSITIONAL: map reaches it from Thm 1 by `{bfs_path(main)}`; F3: LATER ({r["reason"]}).')
        elif not f3on and on(mc):
            why = f'JUDGED vs GRAPH: F3 {f3} ({r["kind_of_cut"] or "-"}: {r["reason"]}); the map\'s `\\ref` graph reaches it: `{bfs_path(main)}`.'
        else:
            why = f'F3 {f3}; map {mc}.'
    else:
        why = 'agree on the main unit; minor units differ (listed).'
    f3_rows.append((f'{fn.split("_")[0]}:{r["lines"]}', r['item'][:60], f3 + (f' ({r["on_path_lines"]} of {r["n"]} lines)' if r['on_path_lines'] else ''),
                    f'`{main}`={mc}', '; '.join(minor) or '—', why))
n_f3 = sum(1 for r in F3 if r['file'].startswith('A0'))
n_dis = sum(1 for x in f3_rows if not x[-1].startswith('agree'))
P(f'### 12.6 T1 `F3_items.tsv` (judged path labels) vs this map ({n_dis} disagreements on the main unit, {len(f3_rows) - n_dis} minor-only, of {n_f3} A0 items)')
P('')
P('F3 is a judged reading by Team T1 (ON-T1 = needed by the Theorem 1 proof, LATER = needed only by later results, OFF = not needed, with a '
  'kind of cut), not a citation graph. Comparison: ON-T1 ↔ this map\'s T1-ONLY or LATER-ALSO (reached from A1_thm1); LATER ↔ not reached '
  'from A1_thm1 but reached from a later result. Each F3 row is compared with the map unit that covers most of its lines ("main"); other '
  'map units inside the row whose T1 status differs are listed as "minor". Every ON-T1 row of F3 is also T1-reached in this map: '
  'the disagreements are all of one kind, F3 OFF/LATER where the `\\ref` graph reaches the text from Thm 1.')
P('')
P('| F3 lines | item | F3 | map, main unit | minor units that differ | reason |')
P('|---|---|---|---|---|---|')
for x in f3_rows: P('| %s | %s | %s | %s | %s | %s |' % tuple(str(y).replace('|', '\\|') for y in x))
P('')
P('Rows marked CITED-BY-T1 are the ones to settle first: A1_thm1.tex cites the label directly, so cutting it needs an edit in A1_thm1.tex too.')
P('')

# ================================================================ (3) Cor 2G E-ledger §3
etxt = gshow(C2G_REF, EPATH)
sec3 = etxt[etxt.find('## 3.'):etxt.find('## 4.')]
erows = {}
for EL in sec3.split('\n'):
    m = re.match(r'\|\s*`([^`]+)`\s*\|\s*([^|]+)\|\s*([^|]*)\|\s*(\d+)\s*\|\s*([^|]*)\|', EL)
    if m:
        uses = []
        for u in m.group(5).split(';'):
            mm = re.match(r'\s*(p[12]):(\d+)', u)
            if mm: uses.append(('A4_cor2g_part1.tex' if mm.group(1) == 'p1' else 'A4_cor2g_part2.tex', int(mm.group(2))))
        erows[m.group(1)] = dict(defined=m.group(2).strip(), what=m.group(3).strip(), n=int(m.group(4)), uses=uses)
myC = collections.defaultdict(list)
for lab, us in G['ext_cites'].items():
    for g, f, i in us:
        if g == 'C2G': myC[lab].append((f, i))
e_rows = []
for lab in sorted(set(erows) | set(myC)):
    in_a1 = lab in G['label_line']
    e = erows.get(lab); m_ = myC.get(lab, [])
    if not in_a1:
        continue
    en = e['n'] if e else 0
    eset = sorted(set(e['uses'])) if e else []; mset = sorted(set(m_))
    pr = mine[lab]['printed'] if lab in mine else ''
    epr = re.search(r'(Lemma|Proposition|Definition) A\.\d+', e['what']) if e else None
    ok = en == len(m_) and eset == mset
    note = []
    if en != len(m_): note.append(f'count E {en} vs map {len(m_)}')
    if eset != mset: note.append('lines differ: E-only ' + ', '.join(f'{f}:{i}' for f, i in eset if (f, i) not in mset) + '; map-only ' + ', '.join(f'{f}:{i}' for f, i in mset if (f, i) not in eset))
    if epr and pr and epr.group(0) != pr: note.append(f'printed number E "{epr.group(0)}" vs map "{pr}"')
    e_rows.append((lab, pr, en, len(m_), 'agree' if not note else '; '.join(note)))
n_e_dis = sum(1 for x in e_rows if x[-1] != 'agree')
P(f'### 12.7 Cor 2G E-ledger §3 (outgoing references of A4) vs this map: {n_e_dis} disagreements')
P('')
P(f'E §3 lists 16 outside labels / 57 uses; {sum(1 for l in erows if l in G["label_line"])} of the labels are §A.1 labels, '
  f'{sum(v["n"] for l, v in erows.items() if l in G["label_line"])} uses (the rest point to `B2_result_remarks.tex` and `04_main_results.tex`). '
  'Compared: number of uses, the exact file:line set, and the printed number.')
P('')
P('| §A.1 label | printed (map) | uses (E) | uses (map, C2G) | result |')
P('|---|---|---|---|---|')
for x in e_rows: P('| `%s` | %s | %s | %s | %s |' % x)
P('')
P('E §3 also records (its "Note on `lem:B-hell`") that the title "Hellinger bound" is printed twice in the PDF, Lemma A.9 (p. 58, `lem:B-hell`) '
  'and Lemma A.81 (p. 136): the second is A3_thm3.tex:331 `A3:H`, "Hellinger bound for two Gaussian conditional laws", Theorem 3\'s own '
  'restatement (see §12.8, title twins). E §4.3 flags A1_thm1.tex:454 and A3_thm3.tex:894 as stale "A.5" pointers; §12.8 confirms both.')
P('')

# ================================================================ (4) hand-typed mentions
H = json.load(open(os.path.join(WORK, 'handtyped.json')))
def row(h, what, effect):
    return (f'{h["file"]}:{h["line"]}', h['text'].replace('|', '\\|'), 'yes' if h['todo'] else '', what, effect)
ht = []
for h in H:
    f = h['file']
    if f.startswith('A0') and h['kind'] != 'old-name' and h['kind'] != 'printed' and h['kind'] != 'printed-eq':
        continue
    if h['kind'] in ('printed', 'printed-eq'):
        if h['same_line_ref']:
            ht.append(row(h, f'= {", ".join(h["resolves"])} (also `\\ref`d on the line)', 'none (the `\\ref` carries it)'))
        elif h['resolves']:
            ht.append(row(h, 'in this build resolves to ' + ', '.join(f'`{x}`' for x in h['resolves']) + (f' ({h["note"]})' if h['note'] else ''),
                          'STALE/COLLIDING printed number: the text means another item (context: ' + h['ctx'][:90].replace('|', '\\|') + ')'))
        else:
            ht.append(row(h, 'resolves to nothing in this build (there is no "A.0"; §A.1 is the shared appendix)',
                          'STALE pointer to §A.1 as a whole; no dependency lost (the items are `\\ref`d separately)'))
    elif h['kind'] == 'old-name':
        t = h['text']
        if t in ('Lemma M0', 'Lemma F1', 'Lemma F2'):
            ht.append(row(h, f'A3\'s own lemma (`A3:sec-*`), the source-doc name of ' + {'Lemma M0': '`lem:B-pop`', 'Lemma F1': '`lem:B-F1`', 'Lemma F2': '`lem:B-F2`'}[t],
                          'TWIN: Theorem 3 re-proves this §A.1 lemma instead of citing it; not a use'))
        elif t.startswith('Proposition SH'):
            ht.append(row(h, 'COR3 Proposition SH (not §A.1); related to `lem:B-aux-below`', 'none for §A.1'))
        elif 'D$^+' in t or 'D^+' in t:
            ht.append(row(h, 'COR3 Lemma D⁺ (not §A.1)', 'none for §A.1'))
        elif t in ('Appendix A.0',):
            continue
        elif t in ('DIST-1', '[X]'):
            ht.append(row(h, '= `prop:B-contract` / `lem:B-aux-core` by the porter\'s map (§8)', 'LATENT USE by Cor 2G of T1-ONLY items: the \\Aimp says the structure of the core/assembly is re-run and written out; if it is resolved by citing §A.1, `lem:B-aux-core` (and `prop:B-contract`) become LATER-ALSO'))
        elif t in ('Thm D', '[D]'):
            ht.append(row(h, '= [D] §6, the assembly of the old Thm D, i.e. the proof of `prop:B-D-explicit` (A0f) by structure', 'LATENT USE by Cor 2G of A0f material (map: T1-ONLY; F3: OFF): re-run and written out in A4'))
        elif t == '[S]':
            ht.append(row(h, '= [S] Steps 0-4, the old selection assembly = A0g (proof of Prop A.2) by structure', 'LATENT USE by Cor 2G of A0g material (map: UNUSED; U ledger: later-only via another route)'))
        elif t == 'L-SCALE':
            ht.append(row(h, '= `lem:B-scale`', 'none (A4 `\\ref`s `lem:B-scale` at A4_cor2g_part1.tex:51 and A4_cor2g_part2.tex:508)'))
        elif t in ('L-SIZE', '[DIST]'):
            ht.append(row(h, 'source-doc name with no established §A.1 counterpart (size tail / size cutoff; closest: `def:B-fd` m_n(t), `def:B-msharp`)', 'AMBIGUOUS: not mapped'))
        else:
            ht.append(row(h, 'source-doc name', 'see §8'))
    elif h['kind'] == 'positional':
        ht.append(row(h, 'positional phrase inside ' + h['file'] + ' (refers to that file\'s own next/previous lemma)', 'none for §A.1'))
# title twins and concept mentions outside A0 (curated: titles of §A.1 items that are not generic)
TW = {('A3_thm3.tex', 155): ('`lem:B-pop` "Population least squares"', 'TWIN: `A3:M0` restates it'),
      ('A3_thm3.tex', 248): ('`lem:B-F2` "Almost-sure limits"', 'TWIN: `A3:F2` restates it'),
      ('A3_thm3.tex', 331): ('`lem:B-hell` "Hellinger bound"', 'TWIN: `A3:H` (printed Lemma A.81) restates a Gaussian form of it'),
      ('A3_thm3.tex', 574): ('`lem:B-red` "The candidate problem"', 'TWIN: `A3:R` restates it'),
      ('A2_thm2.tex', 164): ('`lem:B-post` "Posterior summaries"', 'TWIN: `A2:summaries` (Thm 2 cites no §A.1 item)'),
      ('A2_thm2.tex', 188): ('`prop:B-lb` "Rate lower bound"', 'TWIN: `A2:ratelb` with its own proof'),
      ('A2_thm2.tex', 137): ('`lem:B-aux-prior` "Prior weights"', 'TWIN: `A2:weights`'),
      ('A1_thm1.tex', 9): ('`prop:B-contract` "contraction bound of the fixed-design core"', 'none (`\\ref`d at A1_thm1.tex:90 ff.)'),
      ('A1_thm1.tex', 366): ('`lem:B-scale` "scale reduction" (assumptions table)', 'none (`\\ref`d at A1_thm1.tex:51)'),
      ('A1_thm1.tex', 13): ('`lem:B-red` "the candidate problem"', 'none (`\\ref`d at A1_thm1.tex:151)'),
      ('A4_cor2g_part2.tex', 514): ('"design events of the proof of Theorem 1" = E^+_des of `lem:B-des`', 'none (A4 `\\ref`s `lem:B-des` at A4_cor2g_part2.tex:510)'),
      ('A3_thm3.tex', 640): ('"the two floors" (A7′ prose) ~ `lem:B-floor`', 'AMBIGUOUS: generic phrase about A7′(a)/(b), no citation intended?')}
for h in H:
    k = (h['file'], h['line'])
    if h['kind'] == 'title' and k in TW:
        ht.append((f'{h["file"]}:{h["line"]}', h['text'], 'yes' if h['todo'] else '', TW[k][0], TW[k][1])); TW.pop(k)
P(f'### 12.8 Hand-typed mentions without `\\ref` ({len(ht)} rows)')
P('')
P('Neither ledger sees these (both are `\\ref`-based; T1\'s U ledger says so in its method). Scanned: every .tex file of the draft, comment '
  'lines skipped, `\\todo`/`\\Aimp`/`\\AfourImp` text kept (it prints). Patterns: printed numbers ("Lemma A.6", "Appendix A.0", "(A.5)"), '
  'resolved against this build\'s `main.aux`; source-document names (Lemma X, DIST-1, L-*, [PD]/[PM]/[D]/[X]/[S]/[DIST], Thm D, Lemma M0/F1/F2, '
  'Proposition SH, Lemma D⁺); positional phrases ("this lemma", "the next lemma"); and the titles of §A.1 items (only the non-generic title '
  'hits outside A0 are listed: generic titles such as "The event" or "The constant" match everywhere). Inside A0 the "Setting of the next '
  'lemma." paragraphs are already handled by the map (merged into the next lemma; T1 treats them as implicit context).')
P('')
P('| file:line | text | in a todo | what it points to | effect on the usage map |')
P('|---|---|---|---|---|')
for x in ht: P('| %s | %s | %s | %s | %s |' % x)
P('')
P('Summary: no hand-typed mention adds a §A.1 dependency that the `\\ref` graph misses for Thm 1 or Thm 2. Seven printed numbers are stale or '
  'collide in this build: A1_thm1.tex:49 and :120 ("Appendix A.0"); A1_thm1.tex:454 ("(A.5)" prints as display (A.5) = `eq:th-hell`); '
  'A3_thm3.tex:89, :98, :103 ("Lemma A.1/A.2/A.4" of THM2 read as the paper\'s Propositions A.1, A.2, A.4); A3_thm3.tex:894 ("Appendix A.5" '
  'is Cor 2G here; Cor 3 is A.6). A3:109 ("Lemma A.6") matches the paper\'s Lemma A.6 by coincidence. The latent uses are Cor 2G\'s `\\Aimp` '
  'pointers to Lemma X / DIST-1 / [D] §6 / [S]: they say A4 re-runs the T1-ONLY core and the old assemblies. If those pointers are turned '
  'into citations instead of written-out steps, `lem:B-aux-core` and `prop:B-contract` change from T1-ONLY to LATER-ALSO.')
P('')

md = open(OUT, encoding='utf8').read()
cut = md.find('## 12. Cross-check')
if cut >= 0: md = md[:cut]
open(OUT, 'w', encoding='utf8').write(md.rstrip('\n') + '\n\n' + '\n'.join(L) + '\n')
print('section 12 written:', len(cls_rows), 'class,', len(user_rows), 'users,', len(unl_rows), 'prose,', len(ext_rows), 'extent; unexplained:',
      [r[0] for r in cls_rows if r[-1] == 'UNEXPLAINED'], 'missing:', miss)
