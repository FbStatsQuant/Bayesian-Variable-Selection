import re, os, sys, pickle, collections
ROOT = sys.argv[1]; SCR = sys.argv[2]
LEAN = os.path.join(ROOT, 'Lean')
SRC = os.path.join(LEAN, 'SmcBvs')

def modpath(m):
    return m.replace('.', '/') + '.lean'
files = {}
for dp, dn, fn in os.walk(SRC):
    for f in fn:
        if f.endswith('.lean'):
            p = os.path.join(dp, f)
            rel = os.path.relpath(p, LEAN).replace('\\', '/')
            files[rel] = open(p, encoding='utf8').read().split('\n')
            if files[rel][-1] == '':
                files[rel] = files[rel][:-1]
def imports(rel):
    out = []
    for l in files[rel]:
        m = re.match(r'\s*import\s+(SmcBvs\S*)', l)
        if m:
            out.append(modpath(m.group(1)))
    return out
def closure(root):
    seen = set(); st = [root]
    while st:
        x = st.pop()
        if x in seen: continue
        seen.add(x)
        for y in imports(x):
            if y not in files:
                print('WARN missing', y, 'imported by', x); continue
            st.append(y)
    return seen
cD = closure('SmcBvs/ThmD/Proof.lean')
cS = closure('SmcBvs/ThmS/Proof.lean')
inter = cD & cS
onlyD = cD - cS
onlyS = cS - cD
def tot(s): return sum(len(files[f]) for f in s)
print('ThmD closure', len(cD), tot(cD)); print('ThmS closure', len(cS), tot(cS))
print('shared', len(inter), tot(inter)); print('T1-only', len(onlyD), tot(onlyD)); print('T2-only', len(onlyS), tot(onlyS))
allf = set(files)
print('all files', len(allf), tot(allf), 'not in either', sorted(allf - cD - cS))

# ---------- declarations
KW = r'(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom|example|noncomputable section)'
MOD = r'(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)\s+)*'
DECL = re.compile(r'^(?:@\[[^\]]*\]\s*)?' + MOD + r'(theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom)\b\s*([^\s:({\[]*)')
CMD = re.compile(r'^(?:@\[|/-|--|namespace\b|end\b|section\b|open\b|variable\b|universe\b|set_option\b|attribute\b|local\b|scoped\b|notation\b|macro\b|syntax\b|omit\b|include\b|mutual\b|private\b|protected\b|noncomputable\b|theorem\b|lemma\b|def\b|abbrev\b|structure\b|class\b|inductive\b|instance\b|opaque\b|axiom\b|example\b|#|import\b|deriving\b|export\b|initialize\b|elab\b|declare_syntax_cat\b|termination_by\b|decreasing_by\b|macro_rules\b|infix|prefix|postfix|unsafe\b|partial\b|nonrec\b)')

def strip_comments(lines):
    """Return lines with comments blanked (keeps line numbering)."""
    out = []; depth = 0
    for l in lines:
        res = []; i = 0
        while i < len(l):
            if depth > 0:
                if l.startswith('-/', i):
                    depth -= 1; i += 2
                elif l.startswith('/-', i):
                    depth += 1; i += 2
                else:
                    i += 1
                continue
            if l.startswith('/-', i):
                depth += 1; i += 2; continue
            if l.startswith('--', i):
                break
            res.append(l[i]); i += 1
        out.append(''.join(res))
    return out

TOK = re.compile(r"[^\W\d][\w'!?.]*|\w[\w'!?.]*", re.UNICODE)
decls = []   # dict
for rel in sorted(files):
    L = files[rel]; C = strip_comments(L)
    ns = []   # namespace stack entries: ('ns', name) or ('sec', None)
    # find command starts (col 0 lines whose stripped text starts a command)
    starts = []   # (line_index, kind, name, fullname)
    cur_ns_at = {}
    for i, l in enumerate(C):
        raw = L[i]
        if not l.strip():
            continue
        if l[0] in ' \t':
            continue
        m = re.match(r'namespace\s+(\S+)', l)
        if m:
            ns.append(('ns', m.group(1))); starts.append((i, 'ns', m.group(1), None)); continue
        m = re.match(r'section\b\s*(\S*)', l)
        if m:
            ns.append(('sec', m.group(1))); starts.append((i, 'sec', '', None)); continue
        m = re.match(r'end\b\s*(\S*)', l)
        if m:
            if ns: ns.pop()
            starts.append((i, 'end', '', None)); continue
        m = re.match(r'(?:@\[[^\]]*\]\s*)?' + MOD + r'(theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom|example)\b\s*([^\s:({\[]*)', l)
        if m:
            kind, name = m.group(1), m.group(2)
            prefix = '.'.join(n for t, n in ns if t == 'ns')
            if name.startswith('_root_.'):
                full = name[len('_root_.'):]
            elif name:
                full = (prefix + '.' + name) if prefix else name
            else:
                full = ''
            priv = bool(re.match(r'(?:@\[[^\]]*\]\s*)?(?:\w+\s+)*private\b', l))
            starts.append((i, 'decl', (kind, name, full, priv), None)); continue
        # attribute line preceding a declaration: "@[simp]" alone on a line or with decl on next line
        if l.startswith('@['):
            starts.append((i, 'attr', '', None)); continue
        # other commands (open, variable, ...), also `/-` handled (blanked) -> blank lines excluded above
        starts.append((i, 'other', '', None))
    # build ranges for decls: from start (extending upward over attached doc comment/attributes) to next start - 1
    n = len(L)
    for k, st in enumerate(starts):
        if st[1] != 'decl': continue
        i0 = st[0]
        # extend upward for attribute lines directly above
        j = k - 1
        while j >= 0 and starts[j][1] == 'attr' and starts[j][0] == i0 - (k - j):
            i0 = starts[j][0]; j -= 1
        # extend upward over a docstring `/-- ... -/` directly above (no blank in between)
        t = i0 - 1
        if t >= 0 and L[t].rstrip().endswith('-/'):
            # walk up to the start of the comment
            u = t
            while u >= 0 and not L[u].lstrip().startswith('/-'):
                u -= 1
            if u >= 0 and L[u].lstrip().startswith('/--'):
                i0 = u
        nxt = starts[k + 1][0] if k + 1 < len(starts) else n
        # the next start might be preceded by a doc comment: shrink back over docstring/blank/comment lines
        e = nxt - 1
        while e > st[0] and (not C[e].strip()):
            e -= 1
        # a docstring or attr block belonging to the next start: the C[] is blank for comment lines, so e already trimmed
        kind, name, full, priv = st[2]
        body = '\n'.join(C[st[0]:e + 1])
        decls.append(dict(file=rel, kind=kind, name=name, full=full, start=i0 + 1, end=e + 1, lines=e + 1 - i0, priv=priv,
                          text=body, ns='.'.join(n_ for t, n_ in []), order=len(decls)))
    # non-decl command text (other / attr / ns lines): pseudo-decl for references
    misc = []
    for k, st in enumerate(starts):
        if st[1] in ('other',):
            nxt = starts[k + 1][0] if k + 1 < len(starts) else n
            misc.append('\n'.join(C[st[0]:nxt]))
    decls.append(dict(file=rel, kind='<misc>', name='', full='', start=0, end=0, lines=0, priv=False, text='\n'.join(misc), order=len(decls)))

# short-name index
real = [d for d in decls if d['kind'] != '<misc>']
byshort = collections.defaultdict(list)
for d in real:
    if d['name']:
        byshort[d['name'].split('.')[-1]].append(d)
# tokens per decl
for d in decls:
    toks = TOK.findall(d['text'])
    d['toks'] = collections.Counter(t.rstrip('.') for t in toks)
# global token -> set of decl indices
tokindex = collections.defaultdict(list)
for idx, d in enumerate(decls):
    for t, c in d['toks'].items():
        tokindex[t].append((idx, c))
# also last-component index for dot notation
lastindex = collections.defaultdict(list)
for t, lst in tokindex.items():
    if '.' in t:
        lastindex[t.split('.')[-1]].append((t, lst))

MAINS = ['thm_th_dist', 'thm_th_dist_window', 'thm_th_dist_density', 'thm_th_dist_window_density', 'thm_th_select', 'cor_fixed_effects']
def bucket(rel):
    if rel in onlyD: return 'T1only'
    if rel in inter: return 'shared'
    if rel in onlyS: return 'T2only'
    return 'other'
def refs_for(d):
    full = d['full']; short = d['name'].split('.')[-1] if d['name'] else ''
    res = {'s_' + b: 0 for b in ('T1only', 'shared', 'T2only', 'other')}
    res.update({'d_' + b: 0 for b in ('T1only', 'shared', 'T2only', 'other')})
    if not short: return res
    own = d['order']
    parts = full.split('.') if full else [short]
    cand = set('.'.join(parts[k:]) for k in range(len(parts)))
    for t in cand:
        for (idx, c) in tokindex.get(t, []):
            if idx == own: continue
            res['s_' + bucket(decls[idx]['file'])] += c
    for (t, lst) in lastindex.get(short, []):
        if t in cand: continue
        for (idx, c) in lst:
            if idx == own: continue
            res['d_' + bucket(decls[idx]['file'])] += c
    return res
for d in real:
    d.update(refs_for(d))
    d['ambig'] = len(byshort.get(d['name'].split('.')[-1], [])) if d['name'] else 0
    d['ismain'] = (d['name'].split('.')[-1] in MAINS) if d['name'] else False
    d['bucket'] = bucket(d['file'])
# file headers
heads = {}
for rel in files:
    L = files[rel]; title = ''; src = ''
    inb = False
    for l in L[:60]:
        if l.startswith('/-!'): inb = True; continue
        if inb:
            if not title and l.startswith('#'): title = l.lstrip('# ').strip()
            if not src and re.search(r'Source|source|Paper|PROOF\.md|THM[12]\.md|\.md', l): src = l.strip()
            if l.strip().endswith('-/'): break
    heads[rel] = (title, src)
st = open(os.path.join(LEAN, 'STATUS.md'), encoding='utf8').read().split(chr(10))
statrefs = {}
for rel in files:
    key = rel[len('SmcBvs/'):-len('.lean')]
    hits = [i + 1 for i, l in enumerate(st) if key in l or (('/' + key.split('/')[-1]) in l and key.split('/')[0] in l)]
    statrefs[rel] = hits
pickle.dump(dict(heads=heads, statrefs=statrefs, decls=[{k: v for k, v in d.items() if k not in ('text', 'toks')} for d in decls], cD=cD, cS=cS, inter=inter, onlyD=onlyD, onlyS=onlyS,
                 sizes={f: len(files[f]) for f in files}, imports={f: imports(f) for f in files}),
            open(SCR + '/lean.pkl', 'wb'))
# summary
inT1 = [d for d in real if d['file'] in cD]
def totrefs(d): return sum(d[k] for k in d if k.startswith('s_') or k.startswith('d_'))
dead = [d for d in inT1 if d['name'] and totrefs(d) == 0 and not d['ismain'] and d['kind'] in ('theorem', 'lemma', 'def', 'abbrev', 'structure', 'class', 'inductive')]
print('decls in T1 closure', len(inT1), 'zero-ref candidates', len(dead), sum(d['lines'] for d in dead))
t1only = [d for d in inT1 if d['name'] and not d['ismain'] and sum(d[k] for k in d if (k.startswith('s_') or k.startswith('d_')) and ('shared' in k or 'T2only' in k)) == 0 and totrefs(d) > 0]
print('decls in T1 closure with refs only from T1-only files:', len(t1only))
