"""Paper ledger, dependency closure, usage map. Writes pickle + tsv pieces into scratchpad."""
import re, os, glob, json, sys, pickle

ROOT = sys.argv[1]
SCR = sys.argv[2]
APP = os.path.join(ROOT, 'Manuscript/jrssb_draft/appendix')
MS = os.path.join(ROOT, 'Manuscript/jrssb_draft')

A0 = ['A0a_setting', 'A0b_notation', 'A0c_tools', 'A0d_cited', 'A0e_design', 'A0f_proof_D',
      'A0g_proof_S', 'A0h_proof_M', 'A0i_cited_proofs']
FILES = A0 + ['A1_thm1']
THEOREMLIKE = r'(?:lemma|proposition|theorem|corollary|definition|remarkA|remark|assumption|claim)'
BEGIN_TL = re.compile(r'\\begin\{(' + THEOREMLIKE + r')\*?\}(\[(?:[^\[\]]|\[[^\]]*\])*\])?')
END_TL = re.compile(r'\\end\{(' + THEOREMLIKE + r')\*?\}')
BEGIN_PF = re.compile(r'\\begin\{proof\}(\[(.*)\])?')
END_PF = re.compile(r'\\end\{proof\}')
SEC = re.compile(r'\\(subsubsection|subsection|paragraph)\*?\{')
LABEL = re.compile(r'\\label\{([^}]*)\}')
REF = re.compile(r'\\(?:ref|eqref|cref|Cref|autoref|pageref|nameref|crefrange)\{([^}]*)\}')


def strip_comment(l):
    # remove % comments not preceded by backslash
    out = []
    i = 0
    while i < len(l):
        c = l[i]
        if c == '\\' and i + 1 < len(l):
            out.append(l[i:i + 2]); i += 2; continue
        if c == '%':
            break
        out.append(c); i += 1
    return ''.join(out)


def heading_title(lines, i):
    """Read the braced argument of a sectioning command starting on line index i (may span lines)."""
    s = ' '.join(lines[i:i + 4])
    m = SEC.search(s)
    j = m.end(); depth = 1; out = []
    while j < len(s) and depth:
        c = s[j]
        if c == '{': depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0: break
        out.append(c); j += 1
    return re.sub(r'\s+', ' ', ''.join(out)).strip()


atoms = []   # dict(file,start,end,kind,title,label,tl,parent)
filelines = {}
for f in FILES:
    raw = open(os.path.join(APP, f + '.tex'), encoding='utf8').read().split('\n')
    if raw and raw[-1] == '':
        raw = raw[:-1]
    filelines[f] = raw
    clean = [strip_comment(l) for l in raw]
    n = len(raw)
    # boundaries
    cur_section = None  # current subsubsection / paragraph heading title
    starts = []  # (line_no(1-based), kind, info)
    depth_tl = 0; depth_pf = 0
    for i, l in enumerate(clean):
        ln = i + 1
        if depth_tl == 0 and depth_pf == 0:
            m = SEC.search(l)
            if m:
                kind = {'subsubsection': 'subsubsection', 'subsection': 'subsection', 'paragraph': 'paragraph'}[m.group(1)]
                starts.append((ln, kind, heading_title(clean, i)))
        mt = BEGIN_TL.search(l)
        if mt and depth_pf == 0:
            if depth_tl == 0:
                starts.append((ln, 'tl', (mt.group(1), (mt.group(2) or '')[1:-1])))
            depth_tl += 1
        elif mt:
            pass
        me = END_TL.search(l)
        if me and depth_pf == 0:
            depth_tl -= 1
            if depth_tl == 0:
                starts.append((ln + 1, 'prose_after_tl', None))
        mp = BEGIN_PF.search(l)
        if mp and depth_tl == 0:
            if depth_pf == 0:
                starts.append((ln, 'proof', mp.group(2) or ''))
            depth_pf += 1
        mpe = END_PF.search(l)
        if mpe and depth_tl == 0:
            depth_pf -= 1
            if depth_pf == 0:
                starts.append((ln + 1, 'prose_after_proof', None))
    # ensure start
    starts.sort(key=lambda x: x[0])
    if not starts or starts[0][0] != 1:
        starts.insert(0, (1, 'preamble', None))
    # collapse equal line starts keeping order (a section heading then TL on same line is rare)
    # build atoms
    secstack = {'subsection': '', 'subsubsection': '', 'paragraph': ''}
    atoms_f = []
    for k, (ln, kind, info) in enumerate(starts):
        end = (starts[k + 1][0] - 1) if k + 1 < len(starts) else n
        if end < ln:
            continue
        a = dict(file=f, start=ln, end=end, kind=kind, info=info)
        atoms_f.append(a)
    # fill titles / enclosing section
    cur_ss = ''; cur_par = ''
    for a in atoms_f:
        if a['kind'] in ('subsection', 'subsubsection'):
            cur_ss = a['info']; cur_par = ''
        elif a['kind'] == 'paragraph':
            cur_par = a['info']
        a['sec'] = cur_ss; a['par'] = cur_par
    atoms += atoms_f

# labels per atom (label's line -> atom)
def atom_of(f, ln):
    for a in atoms:
        if a['file'] == f and a['start'] <= ln <= a['end']:
            return a
    return None

# Assign each atom's own text for refs/labels
for a in atoms:
    f = a['file']; L = filelines[f]
    txt = [strip_comment(l) for l in L[a['start'] - 1:a['end']]]
    a['labels'] = []
    a['refs'] = []
    for off, l in enumerate(txt):
        for m in LABEL.finditer(l):
            a['labels'].append((m.group(1), a['start'] + off))
        for m in REF.finditer(l):
            for lab in m.group(1).split(','):
                a['refs'].append((lab.strip(), a['start'] + off))
    a['text'] = '\n'.join(txt)

# ---- Build units: merge tl atom with following proof (same file) ; extra proofs "Proof of Proposition~\ref{X}" attach to unit X
units = []   # dict(id,label,kind,title,pieces=[(file,start,end)], ...)
label2unit = {}
atom_unit = {}
def new_unit(a, uid, kind, title, label):
    u = dict(id=uid, kind=kind, title=title, label=label, atoms=[a], file=a['file'], sec=a['sec'], par=a['par'])
    units.append(u); atom_unit[id(a)] = u
    return u

byfile = {}
for a in atoms:
    byfile.setdefault(a['file'], []).append(a)

# first pass: create units for tl atoms and heading atoms; prose atoms attach later
cnt = 0
for f in FILES:
    al = byfile[f]
    for idx, a in enumerate(al):
        k = a['kind']
        if k == 'tl':
            env, opt = a['info']
            lab = None
            for (lb, ln) in a['labels']:
                if lb.split(':')[0] in ('lem', 'thm', 'prop', 'cor', 'def', 'rem', 'ass', 'A1') or True:
                    lab = lb; break
            title = opt
            u = new_unit(a, 'U%03d' % cnt, env, title, lab); cnt += 1
        elif k in ('subsection', 'subsubsection', 'paragraph', 'preamble'):
            u = new_unit(a, 'U%03d' % cnt, k, a['info'] or '', None); cnt += 1
        # proofs/prose handled below
# second pass
for f in FILES:
    al = byfile[f]
    last_u = None  # last unit created (structural context)
    last_tl = None
    for idx, a in enumerate(al):
        k = a['kind']
        if id(a) in atom_unit:
            last_u = atom_unit[id(a)]
            last_tl = last_u if k == 'tl' else None
            continue
        if k == 'proof':
            m = re.search(r'\\ref\{([^}]*)\}', a['info'] or '')
            target = None
            if m:
                target = ('label', m.group(1))
            elif last_tl is not None:
                target = ('unit', last_tl)
            if target and target[0] == 'unit':
                u = target[1]; u['atoms'].append(a); atom_unit[id(a)] = u; last_tl = None
            elif target:
                a['proof_of'] = target[1]
                # defer
                a['deferred'] = True
        elif k == 'prose_after_tl':
            # attach to the preceding tl unit if it exists (text after \end, up to next struct), else structural
            pass
    # prose after proof/tl: attach to previous unit in file order
# defer: attach everything else to previous unit in file order
for f in FILES:
    prev = None
    for a in byfile[f]:
        if id(a) in atom_unit:
            prev = atom_unit[id(a)]; continue
        if a.get('deferred'):
            continue
        if prev is None:
            continue
        # prose atoms: attach to preceding unit (which is tl/proof unit or structural)
        prev['atoms'].append(a); atom_unit[id(a)] = a_u = prev

# label -> unit (first define for non-deferred)
for u in units:
    for a in u['atoms']:
        for (lb, ln) in a['labels']:
            label2unit.setdefault(lb, u)
# deferred proofs: attach to unit of referenced label
for f in FILES:
    for a in byfile[f]:
        if a.get('deferred'):
            t = a['proof_of']
            u = label2unit.get(t)
            if u is None:
                print('WARN unresolved proof_of', t, f, a['start'])
                continue
            u['atoms'].append(a); atom_unit[id(a)] = u
            # prose atoms following a deferred proof (prose_after_proof) must go with it: handled below
# prose atoms after deferred proofs: they were skipped (prev==None?) -> attach to proof's unit
for f in FILES:
    al = byfile[f]
    for idx, a in enumerate(al):
        if id(a) not in atom_unit and a['kind'] in ('prose_after_proof', 'prose_after_tl') and idx > 0:
            pa = al[idx - 1]
            if id(pa) in atom_unit:
                u = atom_unit[id(pa)]; u['atoms'].append(a); atom_unit[id(a)] = u
            else:
                print('WARN orphan atom', f, a['start'], a['kind'])

# recompute label2unit including deferred proof labels
label2unit = {}
for u in units:
    for a in u['atoms']:
        for (lb, ln) in a['labels']:
            label2unit.setdefault(lb, u)

# unit metrics
def nonblank(f, s, e):
    n = 0
    for l in filelines[f][s - 1:e]:
        c = strip_comment(l).strip()
        if c:
            n += 1
    return n

for u in units:
    u['atoms'].sort(key=lambda a: (a['file'], a['start']))
    segs = []
    for a in u['atoms']:
        if segs and segs[-1][0] == a['file'] and segs[-1][2] + 1 == a['start']:
            segs[-1][2] = a['end']
        else:
            segs.append([a['file'], a['start'], a['end']])
    u['segs'] = segs
    u['lines'] = sum(e - s + 1 for (_, s, e) in segs)
    u['nb'] = sum(nonblank(f, s, e) for (f, s, e) in segs)
    u['labels'] = [lb for a in u['atoms'] for (lb, ln) in a['labels']]
    u['refs'] = [r for a in u['atoms'] for r in a['refs']]
    u['text'] = '\n'.join(a['text'] for a in u['atoms'])

# Hierarchical grouping: for subsubsection/paragraph structural units the 'lines' only cover their own intro text
# (up to the next tl/proof). Provide section totals separately.
pickle.dump(dict(units=units, filelines=filelines, label2unit_ids={k: v['id'] for k, v in label2unit.items()}), open(os.path.join(SCR, 'units.pkl'), 'wb'))
print('units', len(units), 'labels', len(label2unit))
# sanity: partition coverage per file
for f in FILES:
    cov = sum(a['end'] - a['start'] + 1 for a in byfile[f])
    got = sum(u['lines'] for u in units if u['file'] == f)  # approximate (units with segs in other files)
    print(f, len(filelines[f]), cov, got)
