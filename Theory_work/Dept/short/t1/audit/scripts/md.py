import pickle, re, os, sys, collections
exec(open(os.path.join(sys.argv[2], 'report_common.py'), encoding='utf8').read()) if os.path.exists(os.path.join(sys.argv[2], 'report_common.py')) else None
ROOT = sys.argv[1]; SCR = sys.argv[2]
OUT = os.path.join(ROOT, 'Theory_work/Dept/short/t1/audit/U_usage_ledger.md')
d = pickle.load(open(SCR + '/units.pkl', 'rb')); units = d['units']; FL = d['filelines']
byid = {u['id']: u for u in units}
pg = pickle.load(open(SCR + '/pagesinfo.pkl', 'rb'))
sec = pickle.load(open(SCR + '/secinfo.pkl', 'rb'))
U = pickle.load(open(SCR + '/usage.pkl', 'rb'))
W = pickle.load(open(SCR + '/working.pkl', 'rb'))
Lz = pickle.load(open(SCR + '/lean.pkl', 'rb'))
R1 = pickle.load(open(SCR + '/rep1.pkl', 'rb'))
l2u = d['label2unit_ids']
cl = U['cl_core']; ctx = U['ctx']; bg = U['background']; cls = U['cls']; ult = U['ult']; direct = U['direct']
FILES = ['A0a_setting', 'A0b_notation', 'A0c_tools', 'A0d_cited', 'A0e_design', 'A0f_proof_D', 'A0g_proof_S', 'A0h_proof_M', 'A0i_cited_proofs', 'A1_thm1']
SH = lambda f: f.split('_')[0]
def seg(u): return ';'.join('%s:%d-%d' % (SH(f), s, e) for f, s, e in u['segs'])
def pgs(u):
    o = pg[u['id']]
    return ('%d' % o['pg0']) if o['pg0'] == o['pg1'] else '%d-%d' % (o['pg0'], o['pg1'])
def nm(u): return re.sub(r'\s+', ' ', (u['label'] or u['title'] or '(preamble)')).replace('|', '/')[:46]
def cons(uid):
    s = sorted(set(ult[uid]) - {'A0intro'})
    return ','.join(s) if s else '-'
def pp(ids): return sum(pg[i]['pp'] for i in ids)
def ln(ids): return sum(byid[i]['lines'] for i in ids)
def nb(ids): return sum(byid[i]['nb'] for i in ids)
TLK = ('lemma', 'proposition', 'definition', 'remarkA', 'remark', 'theorem', 'corollary')
M = []
def w(s=''): M.append(s)

a0 = [u for u in units if u['segs'][0][0] != 'A1_thm1']
a1 = [u for u in units if u['segs'][0][0] == 'A1_thm1']
a1core = U['a1core']; a1comm = U['a1comm']
A0cl = sorted([i for i in cl if byid[i]['segs'][0][0] != 'A1_thm1'])

w('# U: baseline length ledger and usage map (Team T1, CP-A, agent U)')
w()
w('Branch `dept/theory-t1-short`, read-only. Sources: `Manuscript/jrssb_draft/appendix/*.tex`, `main.pdf`, `Theory_work/Dept/*`, `Lean/SmcBvs/`. Scripts live outside the repo (scratchpad); every number below is script output. Machine-readable tables (all 132 paper units, every label, every Lean declaration, the closure edges, the dropped edges, all working-proof hits): `U_usage.tsv` (blocks `#TABLE name` / `#COLS`).')
w()
w('**Method and what is exact.**')
w('- *Lines*: `wc -l` of the files (exact). A **unit** is a statement environment plus its proof (also when the proof sits in another file, matched by `\\begin{proof}[Proof of ...\\ref{..}]`), or a `\\subsubsection`/`\\paragraph` with its prose. Units partition every line of the ten files (checked: per-file sum of unit lines = file lines).')
w('- *Pages*: `main.pdf` (243 pp, built 2026-12-07 in the same commit d5167480 as the tex; PDF page = printed page). `pdftotext` per page; each unit start was located by its printed title (numbered statement or heading), 110 of 132 anchors found, the rest (short preambles/paragraph intros) interpolated by line count. Fractions are line-rank within the page, so **page counts are approximate to about 0.1 pp**; the first/last page of a unit is reliable.')
w('- *References*: `\\ref/\\eqref/\\cref/\\Cref/\\autoref` (no macro wraps `\\ref` in this project). A reference to an equation/table label is attributed to the unit that contains the label. Comments are stripped. **Textual mentions without `\\ref` are invisible to the scripts** (e.g. "Lemma A.8" typed by hand; none seen in the closure).')
RAW_A0 = [x for x in U['raw_cl'] if byid[x]['segs'][0][0] != 'A1_thm1']
ndrop = collections.Counter(r[0] for r in U['dropped'])
w('- *Closure*: the raw `\\ref` graph over-approximates, because many references are forward mentions ("this lemma is used in the proof of Proposition X", remarks that name the propositions, the assumptions table of A1 naming Prop C). Raw closure of the A1 core: **%d §A.1 units, %d lines**. I removed four kinds of edge, mechanically (list in TSV block `dropped_edges_heuristic`; %d section-label refs, %d from remarks to theorem-like units, %d from lemma-like units outside A0a to the five A0a Propositions A.1-A.5, %d from A1 core to A1 commentary), then read the citing line of every edge leaving the A1 roots and of every edge into the large units. The kept closure is therefore a **judged** one, not pure regex output.' % (len(RAW_A0), ln(RAW_A0), ndrop['NAV'], ndrop['M1'], ndrop['M2'], ndrop['M3']))
w('- *Unit granularity*: a unit is counted whole even if Theorem 1 cites only part (a) of it. The closure line counts are upper bounds at unit level; the TSV block `closure_edges_kept` lists the cited parts (regex, approximate).')
w()
w('## 0. Findings that change the picture (read first)')
w('1. **Theorem 2 (`A2_thm2.tex`) contains no `\\ref` into §A.1 or §A.2 at all** (its only outside labels are `thm:select`, `cor:fixed`, `sec:res-select`); it is self-contained. So by `\\ref` nothing in §A.1 is "SHARED with Thm 2". Sharing, if any, is by duplicated content (R1 audit), not by citation. The charter sentence "both rely on the shared §A.1" is not borne out at the label level.')
NLAB = len([x for x in A0cl if byid[x]['kind'] in TLK])
w('2. **Theorem 1 uses %d units of §A.1 (%d labelled lemma/proposition/definition/remark + %d prose units): %d lines, %.1f pp**; with the implicit "setting" paragraphs and the notation background (my judgement) **%d lines, %.1f pp of the 3393 lines, 55.7 pp** of §A.1 (§2). Not used by Theorem 1: Propositions A.1 (`thm:th-dist`, whose proof `prop:B-D-explicit` is not cited by anything), A.3, A.4, A.5 (only the roadmap sentence and each other cite them) and the A0h units `lem:B-pop`, `lem:B-F1`, `lem:B-F2`, `lem:B-lil`, `lem:B-aux-below` and four remarks; `lem:B-red` is the only A0h unit Theorem 1 cites. The units that serve **Theorem 2 by content** (`thm:th-select`, `lem:B-floor`, `lem:B-unif`, `prop:B-fd`, `lem:B-aux-fd`, `prop:B-cutoff`, `rem:B-csel`: 634 lines) are cited only by **Cor 2G (A4)**, not by A2 (§3).' % (len(A0cl), NLAB, len(A0cl) - NLAB, ln(A0cl), pp(A0cl), ln(A0cl) + ln(sorted(ctx)) + ln(list(bg)), pp(A0cl) + pp(sorted(ctx)) + pp(list(bg))))
w('3. A1_thm1.tex contains three `\\todo{...}` notes that print in `main.pdf` (l.18-19, p.103: match the three complements with the numbered remarks after Theorem 1; l.119-123, p.105: check that the forms (b)-(e) of the inputs agree with Prop B-contract and Lemmas B-aux-core, B-aux-transfer, B-hell "as ported in Appendix A.0", i.e. that M_0^{(k)}, the pointwise bound (e) and the number 33 match; l.452-454, p.110: relation to Corollary 3, "insert the cross-reference to A.5 or delete this remark"). They are part of the 680 lines (10 lines) and need resolving, not counting, in the rewrite. 25 `\\todo` notes exist in the appendix files in all (A1:3, A3:5, A4:9, A5:2, A6:1, A7:4, B_assumptions:1).')
w()

# ------------------------------------------------ PART 1
w('## 1. Paper length ledger')
w()
w('### 1.1 Per file (exact lines; pages from the PDF)')
w()
w('| file | lines | pp (start-end) | pages | lines/page |')
w('|---|---|---|---|---|')
tl = 0
for f in FILES:
    fi = sec['files'][f]; tl += fi['lines'] if f != 'A1_thm1' else 0
    w('| %s.tex | %d | %.2f-%.2f | %.2f | %.1f |' % (f, fi['lines'], fi['p0'], fi['p1'], fi['p1'] - fi['p0'], fi['lines'] / (fi['p1'] - fi['p0'])))
w('| **A0a-A0i (§A.1 sources)** | **%d** | 47.31-102.98 | 55.67 | 61.0 |' % tl)
w('| A0_preliminaries.tex + A_proofs.tex (intro, `\\input` lines) | 45+11 | 47.0-47.3 | 0.3 | - |')
w()
w('So A1_thm1.tex = **680 lines = 12.0 pp** (57 lines/page; pp 103-114.97) and the §A.1 sources = **3393 lines = 55.7 pp** (pp 47-102.98) agree with the brief (≈12 pp and ≈56 pp). A0 averages 61 lines/page (A0c only 44/page, A0b 119/page because of its notation tables, A0i 63/page).')
w()
w('### 1.2 §A.2 = A1_thm1.tex, per unit (line ranges are in the file; "core" = lines 1-456, "commentary" = 457-680)')
w()
w('| unit | label / title | lines | n-b lines | pages | pp |')
w('|---|---|---|---|---|---|')
for u in a1:
    if u['kind'] == 'preamble': continue
    w('| %s %s | %s | %d (%s) | %d | %s | %.2f |' % (u['id'], u['kind'][:5], nm(u), u['lines'], seg(u).replace('A1:', ''), u['nb'], pgs(u), pg[u['id']]['pp']))
w()
core_u = [byid[i] for i in a1core]; comm_u = [byid[i] for i in a1comm]
w('Core (statement-relevant: conventions, inputs I-1..I-7, constants, Lemmas dep/support/joint, proof of Thm 1, notes, uniqueness, a.s. form, Cor 2(i)): **456 lines, %.2f pp**. Commentary (Prop S, Prop C, "constants", reading): **224 lines, %.2f pp**. Within the core: inputs I-1..I-7 = 105 lines (1.79 pp), constants+Lemma dep = 46, support lemma = 24, joint lemma = 36, proof of Thm 1 (incl. uniformity remark and assumptions table) = 120 (2.21 pp), complements (notes 3, 5, 8) = 47, proof of Cor 2(i) = 32 (0.65 pp).' % (pp(a1core), pp(a1comm)))
w()
w('### 1.3 §A.1 per section (`\\subsubsection` ranges; unit-level detail in TSV `paper_units`, section-level in `paper_sections`)')
w()
w('| file:range | section | lines | pp |')
w('|---|---|---|---|')
for s in sec['sec']:
    if s['file'] == 'A1_thm1' or s['lines'] <= 6: continue
    t = re.sub(r'\s+', ' ', s['title']).replace('\\ref{', '').replace('}', '')[:60]
    w('| %s:%d-%d | %s | %d | %.2f |' % (SH(s['file']), s['start'], s['end'], t, s['lines'], s['p1'] - s['p0']))
w()
w('Largest single A0 units: `lem:B-aux-core` 242 lines (3.6 pp, Lemma X of the working proofs), `prop:B-conc` 224 (3.7 pp, statement A0d + proof A0i), `lem:B-aux-fd` 206 (3.3 pp), `thm:th-mis` 226 (3.8 pp), `thm:th-select` 142, `lem:B-floor` 112, `prop:B-contract` 112 (1.7 pp).')
w()
w('### 1.4 `Theory_work/Dept/t1/THM1.md` (995 lines) by part')
w()
w('| part | lines | | part | lines |')
w('|---|---|---|---|---|')
ps = [(i, e, t) for (i, e, t) in R1['parts'] if i > 1]
half = (len(ps) + 1) // 2
for k in range(half):
    a = ps[k]; b = ps[k + half] if k + half < len(ps) else None
    def pn(x):
        t = re.sub(r'[`(].*$', '', x[2]).strip()
        return '%s (l.%d-%d)' % (t[:34], x[0], x[1])
    w('| %s | %d | | %s | %s |' % (pn(a), a[1] - a[0] + 1, pn(b) if b else '', (b[1] - b[0] + 1) if b else ''))
w()
w('Part C (the proof), lines per subsection: ' + ', '.join('%s %d' % (t.split(' ')[0], e - i + 1) for (i, e, lv, t) in R1['thm_rows'] if lv == 3 and re.match(r'C\.\d', t)) + '. Part D (commentary, Props S and C): ' + ', '.join('%s %d' % (t.split(' ')[0], e - i + 1) for (i, e, lv, t) in R1['thm_rows'] if lv == 3 and re.match(r'D\.\d', t)) + '. Part C is the proof of record (357 lines); C.1 (the pinned inputs as consumed, 80 lines) and C.4 (proof of Theorem 1, 85 lines) are its two big blocks. Heading ledger: TSV `thm1md_sections`.')
w()

# ------------------------------------------------ PART 2
w('## 2. Dependency closure of Theorem 1 + Corollary 2(i) in the paper')
w()
w('Roots: the 26 core units of A1 (lines 1-456, which include Corollary 2(i)). Commentary units (Prop S, Prop C) were closed separately: they add **no** A0 unit beyond the core closure, so the closure below also covers them.')
w()
ctxl = sorted(ctx); bgl = list(bg)
tot_l = ln(A0cl) + ln(ctxl) + ln(bgl); tot_p = pp(A0cl) + pp(ctxl) + pp(bgl)
w('| item | units | lines | n-b lines | pp |')
w('|---|---|---|---|---|')
w('| §A.2 core (A1 lines 1-456) | %d | %d | %d | %.2f |' % (len(a1core), ln(a1core), nb(a1core), pp(a1core)))
w('| §A.1 units in the closure (explicit `\\ref` closure, judged) | %d | %d | %d | %.2f |' % (len(A0cl), ln(A0cl), nb(A0cl), pp(A0cl)))
w('| + "Setting of the next lemma" paragraphs of closure lemmas (implicit) | %d | %d | %d | %.2f |' % (len(ctxl), ln(ctxl), nb(ctxl), pp(ctxl)))
w('| + notation/setting background (A0b all; A0a setting paragraphs) not otherwise in closure | %d | %d | %d | %.2f |' % (len(bgl), ln(bgl), nb(bgl), pp(bgl)))
w('| **§A.1 part Theorem 1 uses (upper bound)** | %d | **%d** | %d | **%.1f** |' % (len(A0cl) + len(ctxl) + len(bgl), tot_l, nb(A0cl) + nb(ctxl) + nb(bgl), tot_p))
w('| **Theorem 1 + Cor 2(i), paper total (core + used §A.1)** | | **%d** | | **%.1f** |' % (ln(a1core) + tot_l, pp(a1core) + tot_p))
w('| (for reference: A1 commentary, Props S and C) | %d | %d | | %.2f |' % (len(a1comm), ln(a1comm), pp(a1comm)))
w()
w('The implicit rows are my judgement (notation and setting are needed by any proof); the explicit closure row is the hard number. Without implicit rows the total is %d + %d = %d lines.' % (ln(a1core), ln(A0cl), ln(a1core) + ln(A0cl)))
w()
w('### 2.1 Units in the closure (whole units; "where (pages)" runs from the statement to the proof when they are in two files, so `pp 61-91` is a span, not 30 pages; "used by" = results reaching the unit through `\\ref` chains, A1comm = Thm 1 commentary)')
w()
def gcs_of(i):
    gc = collections.Counter()
    for g, lst in direct.get(i, {}).items(): gc['A0' if g.startswith('A0:') else g] += len(lst)
    return ' '.join('%s:%d' % (g, c) for g, c in sorted(gc.items()) if g != 'A0intro') or '-'
w('| unit | label | lines | pp | where (pages) | class | used by (transitive) | direct refs |')
w('|---|---|---|---|---|---|---|---|')
for i in A0cl:
    u = byid[i]
    w('| %s | %s | %d | %.2f | %s (pp %s) | %s | %s | %s |' % (i, nm(u), u['lines'], pg[i]['pp'], seg(u), pgs(u), cls[i], cons(i), gcs_of(i)))
w()
w('Large chains inside the closure: `prop:B-contract` (A0d 130-159 + proof A0i 732-813) cites `lem:B-aux-core` (Lemma X; 242 lines) and `lem:B-aux-transfer` (Lemma T; 49 lines); `lem:B-aux-core` cites the seven small auxiliary lemmas (`aux-subg/det/chi/prior/tail/ridge/mix`, 174 lines) and the constants paragraph; `prop:B-conc` (224) and `lem:B-des` (72) form the design event; `lem:B-D-exc` (50) is the exceptional-set lemma that Thm 1 uses in place of Prop A.1. `lem:B-red` (53) is cited only by Cor 2(i).')
w()
notcl = [u for u in a0 if u['kind'] in TLK and u['id'] not in cl]
w('### 2.2 Labelled §A.1 units NOT in the closure of Theorem 1 / Cor 2(i)')
w()
bycl = collections.defaultdict(list)
for u in notcl: bycl[cls[u['id']]].append(u)
w('| class (see 3.1) | units | lines | names (lines) |')
w('|---|---|---|---|')
for c in ['later-only', 'DEAD-CHAIN', 'UNREF']:
    us = bycl.get(c, [])
    w('| %s | %d | %d | %s |' % (c, len(us), sum(u['lines'] for u in us), '; '.join('%s (%d)' % (re.sub(r'^(lem|prop|def|rem|thm|cor):', '', nm(u)), u['lines']) for u in us)))
rest = [u for u in notcl if cls[u['id']] not in ('later-only', 'ROADMAP-ONLY', 'DEAD-CHAIN', 'UNREF')]
if rest:
    w('| other | %d | %d | %s |' % (len(rest), sum(u['lines'] for u in rest), '; '.join('%s [%s]' % (nm(u), cls[u['id']]) for u in rest)))
unl = [u for u in a0 if u['kind'] not in TLK and u['id'] not in cl and u['id'] not in ctx and u['id'] not in bg and u['kind'] != 'preamble']
w()
w('Unlabelled prose units (section intros, "Setting..." paragraphs, constants paragraphs) outside the closure, context and background: %d units, %d lines (TSV `paper_units`). Not in the closure of Thm 1 in total, labelled and unlabelled: %d lines of §A.1.' % (len(unl), ln([u['id'] for u in unl]), 3393 - tot_l))
w()

# ------------------------------------------------ PART 3
w('## 3. Usage map (charter rule 2)')
w()
w('Consumer groups: A1core/A1c (Thm 1 core/commentary), A2 (Thm 2), A3 (Thm 3), A4 (Cor 2G, both parts), A5 (Cor 3), A6 (Thm 4), A7 (Thm 5), Bass (B_assumptions), B2 (B2_result_remarks), main (main.tex, sections/*). `A0intro` (the roadmap sentences in A0_preliminaries.tex, A_proofs.tex) is ignored in the classes. "Used by" is transitive (a lemma cited only by a lemma that Cor 3 cites is "used by A5").')
w()
w('### 3.1 Classes of the labelled units in A0 and A1 (lines)')
w()
cc = collections.defaultdict(lambda: [0, 0])
for u in units:
    if u['kind'] in TLK:
        cc[cls[u['id']]][0] += 1; cc[cls[u['id']]][1] += u['lines']
w('| class | meaning | units | lines |')
w('|---|---|---|---|')
mean = {'T1+later': 'Thm 1 closure and also used by A4/A5/A3 (shared with later results)', 'T1-only': 'reached from Thm 1/Cor 2(i) only', 'SHARED-T2': 'reached from Thm 1 and Thm 2', 'later-only': 'not Thm 1, used by A3/A4/A5', 'ROADMAP-ONLY': 'cited only in the roadmap sentence', 'DEAD-CHAIN': 'cited only by units that nothing uses', 'UNREF': 'no `\\ref` to any of its labels', 'T1-commentary-only': 'only by Prop S / Prop C'}
for c in ['T1-only', 'T1+later', 'SHARED-T2', 'T1-commentary-only', 'later-only', 'ROADMAP-ONLY', 'DEAD-CHAIN', 'UNREF']:
    w('| %s | %s | %d | %d |' % (c, mean.get(c, ''), cc[c][0], cc[c][1]))
w()
a0unref = [u for u in a0 if u['kind'] in TLK and cls[u['id']] == 'UNREF']
a0dead = [u for u in a0 if u['kind'] in TLK and cls[u['id']] in ('DEAD-CHAIN', 'ROADMAP-ONLY')]
w('**Units that nothing uses** (no consumer outside the roadmap sentence): UNREF (no `\\ref` at all) %d units / %d lines in A0 (+ `A1:prop:S` and `A1:prop:C`, 167 lines, in A1; prop:C is named once in A1\'s own "Where each assumption is used" table, a mention, so no result uses either); DEAD-CHAIN (referenced only by units that themselves have no consumer, e.g. Props A.1/A.3/A.4/A.5 and their lemmas) %d units / %d lines in A0. Total %d units, %d lines in A0; %d units in all of A0+A1. All are statement-level units (lemma, proposition, remark); listed in 2.2.' % (len(a0unref), ln([u['id'] for u in a0unref]), len(a0dead), ln([u['id'] for u in a0dead]), len(a0unref) + len(a0dead), ln([u['id'] for u in a0unref + a0dead]), cc['UNREF'][0] + cc['ROADMAP-ONLY'][0] + cc['DEAD-CHAIN'][0]))
w()
w('### 3.2 Unit table: labelled A0 units not in the closure (the closure units, with the same columns, are in 2.1; "direct refs" = number of `\\ref` occurrences from each group, `A0` = other A0 units, counted even when they are dead)')
w()
w('| unit | label | lines | pp | where | class | used by (transitive) | direct refs |')
w('|---|---|---|---|---|---|---|---|')
for u in a0:
    if u['kind'] not in TLK or u['id'] in cl: continue
    i = u['id']
    w('| %s | %s | %d | %.2f | %s | %s | %s | %s |' % (i, nm(u), u['lines'], pg[i]['pp'], seg(u), cls[i], cons(i), gcs_of(i)))
w()
w('Of the A0 units with class `later-only`/`T1+later`, the consumers are A4 (Cor 2G) and A5 (Cor 3) and, for `lem:B-post`, A3. **A6 (Thm 4) and A7 (Thm 5) cite nothing in A0/A1 or the A1 labels**; A3 (Thm 3) cites `lem:B-post` once and is otherwise self-contained (it re-proves its inputs under `A3:` labels). B_assumptions and B2 cite no A0 label (B2 cites `eq:thm1` twice).')
w()
w('A1 units (labels `A1:*`), who cites them from outside A1: ' + '; '.join('%s [%s]' % (re.sub(r'^A1:', '', nm(u)), cls[u['id']]) for u in a1 if u['kind'] in TLK) + '. Group detail in TSV `labels`.')
w()
# statement labels
w('### 3.3 Who cites the Theorem 1 / Corollary 2(i) statements (labels `thm:dist`, `eq:thm1`, `cor:many`, `eq:cor2i`, `app:thm1`; all frozen)')
w()
labrefs = collections.defaultdict(list)
for (lab, grp, rel, i) in U['ext']: labrefs[lab].append((grp, rel, i))
for (lab, cu, grp, f, ln_, _) in U['uref']: labrefs[lab].append((grp if grp != 'A0' else 'A0', 'appendix/%s.tex' % f, ln_))
w('| label | A0 (§A.1) | A1 | A2 | A3 | A4 | A5 | A6 | A7 | Bass | B2 | main |')
w('|---|---|---|---|---|---|---|---|---|---|---|---|')
for lab in ['thm:dist', 'eq:thm1', 'cor:many', 'eq:cor2i', 'app:thm1']:
    c = collections.Counter()
    for (g, rel, i) in labrefs.get(lab, []): c['A1' if g in ('A1core', 'A1comm') else g] += 1
    w('| %s | %s |' % (lab, ' | '.join(str(c.get(g, 0)) for g in ['A0', 'A1', 'A2', 'A3', 'A4', 'A5', 'A6', 'A7', 'Bass', 'B2', 'main'])))
w()
w('(`cor:many` is Corollary 2 as a whole: its (i) is ours; (ii) is Thm 3 and Thm 2 territory. `thm:dist`, `eq:thm1`, `cor:many`, `eq:cor2i` are defined in `sections/04_main_results.tex`; file:line of every hit: TSV block `thm1_statement_refs`.) In words: **A3 (Thm 3), A4 (Cor 2G), A5 (Cor 3), B_assumptions, B2 and the main text cite the Theorem 1 / Corollary 2(i) statements; A2, A6 and A7 do not.** `eq:cor2i` (the Corollary 2(i) display) is cited by A3 and A5 only (and inside A1).')
w()
# working proofs
w('### 3.4 Working proofs: which pins cited by `THM1.md` are also cited elsewhere')
w()
w('Cells: number of lines in the file that match, with the first line numbers (full hits with text: TSV `working_proof_cites`). Patterns are regexes on the cited name; "bare" patterns can be local numbering of another file (flagged). THM4.md and THM5.md match none of the pins.')
w()
files_ = ['THM2', 'THM3', 'COR2G', 'COR3', 'THM4', 'THM5']
items = []
for r in W:
    if r[0] not in items: items.append(r[0])
allitems = ['PD file [PD] (wave2/D/PROOF.md)', 'Lemma D-3.1', 'Lemma D-1.1 / D-1.2', 'D12 file [D12] (DIST12.md)', 'D12 steps D.1-D.5 (bare, ambiguous)', 'Lemma X (X.md)', 'DES file [DES] (L-DES.md)', "DES items (P), (P+), (iv)', (v)(W)/(DG)", 'SCA file [SCA] (L-SCALE.md)', 'SCA items', 'Lemma R-M1', 'PM file [PM] (wave2/M/PROOF.md)', 'BRIDGE.md / Lemma BR', 'L-SCORE.md', 'Lemma C.3 / C.3a / C.6 (any file numbering)', 'Proposition S', 'Proposition C']
w('| THM1.md cites | THM2 | THM3 | COR2G | COR3 | THM4 | THM5 |')
w('|---|---|---|---|---|---|---|')
for it in allitems:
    cells = []
    for f in files_:
        ls = sorted(set(r[3] for r in W if r[0] == it and r[1] == f))
        cells.append('-' if not ls else '%d: %s%s' % (len(ls), ','.join(map(str, ls[:5])), '...' if len(ls) > 5 else ''))
    w('| %s | %s |' % (it.replace('|', '/'), ' | '.join(cells)))
w()
w('Reading of the matrix (each hit checked by eye in the lines printed in the TSV):')
w('- **THM2 cites none of [PD], [D12], Lemma X, [DES], [SCA], [PM]**; it cites `L-SCORE.md` (3 lines) and `BRIDGE.md` (l.801, Lemma BS, not Lemma BR) and the L-SIZE/L-HELL/L-POST/L-FLOOR/L-RAND family (8 lines). The THM2 hits for "D.1-D.5" and "Lemma C.3/C.6" are THM2\'s own numbering (its (D.1) display, its Lemmas C.3, C.6), **not** THM1.md. So at the working-proof level the two proofs share `L-SCORE.md` and `BRIDGE.md` only.')
w('- **COR2G** re-runs Lemma X, DIST-1 and the assembly for a windowed prior (l.168-169 key list; l.498 "re-runs Lemma X ([X] §§2-7), DIST-1 ([D12] D.2-D.4) and the assembly of Thm D ([D] §6)"; l.715 replaces Lemma T; l.1097, 1707, 1822 use Thm D / [D] Theorem D.1), and uses [DES] (357-390, 1473-1475, 1695-1821) and [SCA] (190, 195, 1470-1471, 1689-1821). It is the main downstream consumer of the pinned files.')
w('- **COR3** cites [PD] (l.11, 16, 640, 1024, 1156-1157), Lemma D-3.1(b) (l.20, 641, 1024, 1157), [DES] (l.12, 20, 629-633, 685, 1021, 1155), Lemma R-M1(a) (l.20, 719, 963, 1023, 1156), and **Corollary 2(i) of THM1.md as an input** (l.13, 48, 555-566, 573, 1017, 1045, 1127, 1152).')
w('- **THM3** cites [PM] Lemma R-M1 (l.224, 1068, 1154) and [PM] (20 lines), and `[T1]`/`[T1F]` = THM1.md (l.11, 40, 60, 82, 88, 1216, 1222: the setting §1.1, Cor 2(i), and its Lean delta L-Δ5). **THM2, THM4 and THM5 do not cite THM1.md or the Theorem 1 result** (their grep hits for "Theorem 1" are Durrett Theorem 1.7.1 in THM4 l.544-545 and W3-POST Theorem 1 in THM2 l.808).')
w('- Not cited by any other working proof: Lemma D-1.1/D-1.2 (window and range), Propositions S and C of THM1.md Part D (commentary), THM1.md C.3, C.3a, C.6 (internal to THM1; other files that print "C.6" mean their own numbering). **Reverse direction:** THM1.md cites THM2.md at l.12, 38 (setting, [T2] §1.1: the posterior) and, in Part D (commentary, l.528-735) and the tables at l.757-758, 891, 906: [T2] §1.3 Corollary 1 with §1.4 note 8, and Lemmas A.1, A.2, A.4(a),(d),(e), A.5. Part C (l.171-527, the proof of record) has no `[T2]`/THM2 citation (checked by grep), so a renumbering of THM2 Part A lemmas touches THM1 commentary and the l.38 setting sentence, not its proof.')
w()

# ------------------------------------------------ PART 4
w('## 4. Lean ledger')
w()
decls = [x for x in Lz['decls'] if x['kind'] != '<misc>']
cD, cS, inter, onlyD, onlyS = Lz['cD'], Lz['cS'], Lz['inter'], Lz['onlyD'], Lz['onlyS']
sz = Lz['sizes']
def tot(s): return sum(sz[f] for f in s)
w('Import closure computed from `import SmcBvs.*` lines (exact); lines = `wc -l`. The Theorem 1 mains (`check.sh` MAINS) are `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`, all four in `ThmD/Proof.lean`; the other two MAINS, `thm_th_select` and `cor_fixed_effects`, are Theorem 2 / Corollary 1 (`ThmS/Proof.lean`). The Theorem 1 closure is the import closure of `ThmD/Proof.lean` (the brief\'s definition).')
w()
w('| set | files | lines |')
w('|---|---|---|')
w('| **Theorem 1 closure (`ThmD/Proof.lean`)** | %d | **%d** |' % (len(cD), tot(cD)))
w('| Theorem 2 closure (`ThmS/Proof.lean`) | %d | %d |' % (len(cS), tot(cS)))
w('| shared by both | %d | %d |' % (len(inter), tot(inter)))
w('| T1-only | %d | %d |' % (len(onlyD), tot(onlyD)))
w('| T2-only | %d | %d |' % (len(onlyS), tot(onlyS)))
w('| in neither (`Design/Basic`, `Size/Tail`, `ThmD/NonVacuity`) | 3 | %d |' % (sz['SmcBvs/Design/Basic.lean'] + sz['SmcBvs/Size/Tail.lean'] + sz['SmcBvs/ThmD/NonVacuity.lean']))
w('| whole library `SmcBvs/` (93 files; `SmcBvs.lean` adds 34) | 93 | %d |' % sum(sz.values()))
w()
w('So Theorem 1 depends on **%d lines**, %d of them (%.0f%%) also needed by Theorem 2; the T1-only part is %d lines in %d files: %s.' % (tot(cD), tot(inter), 100 * tot(inter) / tot(cD), tot(onlyD), len(onlyD), ', '.join(sorted(f[len('SmcBvs/'):-5] + ' ' + str(sz[f]) for f in onlyD))))
w()
def tr(x): return sum(v for k, v in x.items() if (k.startswith('s_') or k.startswith('d_')) and isinstance(v, int))
dbyf = collections.defaultdict(list)
for x in decls: dbyf[x['file']].append(x)
w('### 4.1 The Theorem 1 closure by directory (per file: TSV `lean_files`; per declaration: TSV `lean_decls`). T1/SH = lines in files only Thm 1 imports / shared with Thm 2; z = zero-reference candidates (count/lines)')
w()
def isdead(x): return x['name'] and tr(x) == 0 and not x['ismain'] and x['kind'] in ('theorem', 'lemma', 'def', 'abbrev', 'structure', 'class', 'inductive')
def grp(f):
    p = f[len('SmcBvs/'):-5].split('/')
    return '/'.join(p[:2]) if p[0] == 'Dist' and len(p) > 1 and p[1] in ('LemmaX', 'Transfer', 'Dist1') else p[0]
G = collections.OrderedDict()
for f in sorted(cD):
    g = grp(f)
    o = G.setdefault(g, dict(files=0, lines=0, t1=0, sh=0, decls=0, zn=0, zl=0, head=''))
    o['files'] += 1; o['lines'] += sz[f]
    o['t1' if f in onlyD else 'sh'] += sz[f]
    ds = dbyf[f]; o['decls'] += len(ds)
    dd_ = [x for x in ds if isdead(x)]
    o['zn'] += len(dd_); o['zl'] += sum(x['lines'] for x in dd_)
    if not o['head']:
        main_f = 'SmcBvs/' + g + '.lean'
        o['head'] = Lz['heads'].get(main_f, Lz['heads'].get(f, ('', '')))[0][:70].replace('|', '/')
w('| group | files | lines | T1 | SH | decls | z | header title of the group root file |')
w('|---|---|---|---|---|---|---|---|')
for g, o in G.items():
    w('| %s | %d | %d | %d | %d | %d | %d/%d | %s |' % (g, o['files'], o['lines'], o['t1'], o['sh'], o['decls'], o['zn'], o['zl'], o['head']))
w()
w('T1-only files (3864 lines): ' + '; '.join('%s %d (%d decls)' % (f[len('SmcBvs/'):-5], sz[f], len(dbyf[f])) for f in sorted(onlyD)) + '.')
w()
w('The Lean docs do not name appendix labels (no `lem:B-*` in `Lean/*.md`); they name the working-proof sources. Mapping to paper units below is **inferred** from the headers, `Lean/STATUS.md` and the TEAM_BRIEF §4 map, not stated by Lean: `Scale/Basic` ↔ `lem:B-scale` (+ `lem:B-score` is `LinAlg/Spectral*`, `Posterior/*`); `Hellinger/Reduction` ↔ `lem:B-hell`; `Design/{B1,B2,LDes,BR}`, `LinAlg/Net`, `Probability/SubExp` ↔ `prop:B-conc` + `lem:B-des`; `Dist/LemmaX/*`, `Prior/Lemmas`, `Probability/{ChiSquare,Gaussian}` ↔ `lem:B-aux-core` and the aux lemmas; `Dist/Transfer*` ↔ `lem:B-aux-transfer`; `Dist/Dist1*` ↔ the assembly of `prop:B-contract` (D12 D.4); `ThmD/{Proof,Numeric,Companion}` ↔ `A1_thm1` Steps 0-5 and `lem:B-window`; there is **no Lean counterpart of Corollary 2(i)** (`CP1_thm1_size.md` L-Δ5: "no Corollary 2 declaration exists") nor of notes 5, 8 and Part D (L-Δ10: "not formalised"). I did not find a Lean declaration named after `lem:B-D-exc` or `lem:B-red`.')
w()
inT1 = [x for x in decls if x['file'] in cD]
deadall = [x for x in inT1 if x['name'] and tr(x) == 0 and not x['ismain'] and x['kind'] in ('theorem', 'lemma', 'def', 'abbrev', 'structure', 'class', 'inductive')]
w('### 4.2 Declarations in the Theorem 1 closure and zero-reference candidates')
w()
kc = collections.Counter(x['kind'] for x in inT1)
w('%d top-level declarations in the %d closure files (%s). Declaration line ranges are from a text scan of top-level commands (docstring and attributes included), exact up to commentary lines at column 0. A **reference** is a token equal to the full or a partially qualified name, or (counted separately as "dot") a dotted token whose last component is the short name. Counts per file class are in TSV `lean_decls`; "ZERO" = no other declaration anywhere in `Lean/SmcBvs/` (T1, shared, T2-only, and the three loose files) has a token for it.' % (len(inT1), len(cD), ', '.join('%s %d' % kv for kv in kc.most_common())))
w()
w('**Candidate dead code: %d declarations, %d lines (%.1f%% of the closure) have zero textual references outside their own body and are not a `check.sh` main.** Textual evidence only: it ignores `simp`-set membership by attribute, instance resolution, `example`/`#eval` use, and references from `Lean/*.md`; a name that appears in a docstring only is still "zero". I spot-checked eight by `grep -rn` (`Edes_prob_sample5`, `B1_1_upper_centered`, `colProj_unique`, `lem_prior_c`, `lintegral_exp_quad`, `zrow_DX`, `postProb_dH_affine`, `ldes_truth`): all appear only in their own declaration and in comments.' % (len(deadall), sum(x['lines'] for x in deadall), 100 * sum(x['lines'] for x in deadall) / tot(cD)))
w()
byf = collections.defaultdict(list)
for x in deadall: byf[x['file']].append(x)
w('Zero-reference declarations by file (name, lines): ' + ' || '.join('**%s**: %s' % (f[len('SmcBvs/'):-5], ', '.join('%s (%d)' % (x['full'].replace('SmcBvs.', ''), x['lines']) for x in byf[f])) for f in sorted(byf)) + '.')
w()
w('I did not investigate why each is unused. Some are documented API: `Design/Basic.lean` (a loose file outside the closure) names `Edes_prob_sample5`, `Edes_prob_data` and `ldes_truth` in its header as the L-DES interface, and `Lean/*.md` may name others. Deleting any of them is a Lean Dept decision (and, since `lake build` compiles every file, deletion saves only lines, not build risk, unless a later edit would otherwise have to repair them).')
w()
shr = [x for x in inT1 if x['name'] and not x['ismain'] and tr(x) > 0 and (x['s_shared'] + x['s_T2only'] + x['d_shared'] + x['d_T2only'] == 0) and x['file'] in inter]
w('Declarations in **shared** files that only T1-side files reference (T2 does not use them; moving or trimming them would not touch Thm 2): %d declarations, %d lines (TSV `lean_decls`: `file_class=shared` with `refs_*_shared=refs_*_T2only=0`).' % (len(shr), sum(x['lines'] for x in shr)))
w()
w('### 4.3 Where the Theorem 1 mains sit')
w()
w('| declaration | file:range | lines |')
w('|---|---|---|')
for x in decls:
    if x['ismain'] and x['file'] in cD:
        w('| %s | %s:%d-%d | %d |' % (x['full'], x['file'][len('SmcBvs/'):-5], x['start'], x['end'], x['lines']))
w()
gl = {g: o['lines'] for g, o in G.items()}
big3 = gl.get('Dist/LemmaX', 0) + gl.get('Dist/Transfer', 0) + gl.get('Dist/Dist1', 0)
w('The four mains total 287 lines of the 343 in `ThmD/Proof.lean`. By group: Lemma X (`Dist/LemmaX*`) %d lines, Lemma T (`Dist/Transfer*`) %d, DIST-1 (`Dist/Dist1*`) %d: together %d lines, %.0f%% of the closure, of which %d lines sit in files that Theorem 2 also imports (Theorem 2 imports the Lemma X helper files but not Lemma X itself or Lemma T).' % (gl.get('Dist/LemmaX', 0), gl.get('Dist/Transfer', 0), gl.get('Dist/Dist1', 0), big3, 100 * big3 / tot(cD), sum(G[g]['sh'] for g in ('Dist/LemmaX', 'Dist/Transfer', 'Dist/Dist1') if g in G)))
w()
w('## 5. Exact versus approximate, and gaps')
w()
w('- **Exact**: all file line counts; unit partition and ranges; the import closures and their line sums; the page of each located unit start; the counts of `\\ref` occurrences per label and group (file:line in the TSV).')
w('- **Approximate**: page fractions and unit pp (±0.1 pp); 22 of 132 unit starts are interpolated (all short prose units); the closure (judged: %d edges removed by four mechanical rules, then the edges leaving the A1 roots and into the large units reread, **not every edge of every unit**); closure line counts are upper bounds at unit granularity; cited-part strings are regex output.' % len(U['dropped']))
w('- **Not resolved by the scripts**: references typed as plain text; `\\ref` inside macros (none found); references to main-text labels other than the four listed in 3.3 (16 labels such as `sec:model`, `eq:score` are unresolved because they are defined in `sections/`; they are statements, not proofs); Lean uses of a name through `open ... in` plus an unqualified token that collides with a different declaration of the same short name (flagged by `n_decls_sharing_short_name` in the TSV: this hides dead declarations, so the zero-reference list is a lower bound on that side), and any use that does not spell the name (e.g. `Foo.bar` reached through `open Foo` and the anonymous-constructor or `‹›` notation, or an `@[simp]`/instance attribute) is counted only if the token appears. The reverse error, a declaration listed as dead that is used without its name appearing, is possible but I found none in the eight spot checks.')
w('- **Method gap**: "used by" is based on `\\ref` only. Cor 2G (A4) and Cor 3 (A5) may reuse an A0 lemma by re-deriving it; those duplicates are R1 items, not usage. A2 re-proves its own inputs (A2 labels), so a Thm 2 / §A.1 overlap, if any, has to be found by reading, not by references.')
w('- The working-proof matrix (3.4) uses regexes on pin names; hits were read, but a citation by an unusual alias (e.g. "[D]" for `wave2/D/PROOF.md` in COR2G, found) could be missed in another file.')
open(OUT, 'w', encoding='utf8', newline='\n').write('\n'.join(M) + '\n')
print(len(M), 'lines')
