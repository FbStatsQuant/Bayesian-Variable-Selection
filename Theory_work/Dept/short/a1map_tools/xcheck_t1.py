"""Cross-check of A1_USAGE_MAP against Team T1's ledger (U_usage.tsv on origin/dept/theory-t1-short).

Run after write_md.py, from anywhere:  A1MAP_WORK=<scratch> python xcheck_t1.py
Reads the ledger with `git show <ref>:<path>` (ref default origin/dept/theory-t1-short; fetch first), the map's
CSV, and graph.json / report.json from $A1MAP_WORK. Appends (or replaces) section 12 of A1_USAGE_MAP.md.
"""
import os, json, csv, subprocess, collections, re
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..', '..'))
WORK = os.environ.get('A1MAP_WORK', HERE)
REF = os.environ.get('T1_LEDGER_REF', 'origin/dept/theory-t1-short')
LPATH = 'Theory_work/Dept/short/t1/audit/U_usage.tsv'
OUT = os.path.join(ROOT, 'Theory_work', 'Dept', 'short', 'A1_USAGE_MAP.md')

sha = subprocess.run(['git', '-C', ROOT, 'log', '-1', '--format=%h', REF, '--', LPATH], capture_output=True, text=True).stdout.strip()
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
P('## 12. Cross-check against Team T1\'s ledger')
P('')
P(f'Ledger: `{LPATH}` and `U_usage_ledger.md` on `{REF}`, last changed in `{sha}` (Team T1, agent U). Compared row by row with this map, '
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

md = open(OUT, encoding='utf8').read()
cut = md.find('## 12. Cross-check')
if cut >= 0: md = md[:cut]
open(OUT, 'w', encoding='utf8').write(md.rstrip('\n') + '\n\n' + '\n'.join(L) + '\n')
print('section 12 written:', len(cls_rows), 'class,', len(user_rows), 'users,', len(unl_rows), 'prose,', len(ext_rows), 'extent; unexplained:',
      [r[0] for r in cls_rows if r[-1] == 'UNEXPLAINED'], 'missing:', miss)
