import os, re, json, collections, subprocess
SCR = os.environ.get('A1MAP_WORK', os.path.dirname(os.path.abspath(__file__)))
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'report.py'), encoding='utf8').read())

def esc(s):
    return str(s).replace('|', '\\|').replace('\n', ' ')

md = []
P = md.append
CL = CLASSES
tot = {c: [0, 0, 0.0] for c in CL}; totr = {c: [0, 0, 0.0] for c in CL}
for fn, d in per_file.items():
    for c in CL:
        for k in range(3):
            tot[c][k] += d[c][k]; totr[c][k] += d[c + '_raw'][k]

P('# §A.1 usage map (shared appendix of the JRSS-B draft)')
P('')
P('Bookkeeping only: citation graph, sizes and locations. No mathematical judgement. Machine-readable companion: '
  '`A1_USAGE_MAP.csv` (one row per labelled item and per "Proof of …" block, all columns).')
P('')
P('- **Source:** `main` at `c65882c3`, files `Manuscript/jrssb_draft/appendix/A0*.tex` (§A.1, printed pp 47–102).')
P('- **Build:** fresh scratch build (MiKTeX `pdflatex` ×3 + `bibtex`, with `-synctex=1`), 243 pages, same page count as the '
  'committed `main.pdf`. Printed numbers and label pages are read from `main.aux`; line→page positions from `main.synctex.gz`. '
  'No build product is committed. Regenerate with `a1map_tools/` (see its README).')
P('- **Approximate pages** = sum over pages of the vertical extent of the item\'s lines (SyncTeX). Accuracy ±0.2 pp per item; '
  'the four notation tables of A0b float onto pp 52–55 inside A0c, so A0b/A0c figures carry ~1 pp of overlap. The per-file '
  'approximations sum to 58.8 pp for the 56 printed pages.')
P('- **Line ranges** of an item include its proof (the `proof` environment that follows it, and any text between), and the '
  'preceding "Setting of the next lemma." / "Explicit form." / "A signal below the threshold." / "Expected posterior loss …" paragraph. '
  'This is stated in the notes column wherever it applies.')
P('')
P('## 1. Findings from the graph (facts, not judgements)')
P('')
t1roots = sorted(root_edges['T1'], key=lambda l: (ORDER[label_line[l][0]], label_line[l][1]))
P(f'1. **Thm 1 (+Cor 2(i)), `A1_thm1.tex`** cites {len(t1roots)} §A.1 labels directly: ' + ', '.join(f'`{l}` ({printed(l)})' for l in t1roots) + '.')
P('2. **Thm 2 (+Cor 1), `A2_thm2.tex` cites no §A.1 item**: no `\\ref`/`\\eqref` to an A0 label, no printed number, no '
  'prose name (searched: "Lemma/Proposition/Section/Appendix + name or number", "Thm D/S/M", "Appendix A.0", "earlier", '
  '"auxiliary proposition"). Its Parts A–C restate their own lemmas (§9 lists the title matches). '
  '**Hence T2-ONLY = 0 and JOINT = 0 under the citation graph.**')
for g in LATER:
    rs = sorted(root_edges[g], key=lambda l: (ORDER[label_line[l][0]], label_line[l][1]))
    P(f'   - {GNAME[g]}: ' + (', '.join(f'`{l}`' for l in rs) if rs else '**none**'))
P('3. **Main text** (`sections/*.tex`, `B_assumptions.tex`, `B2_result_remarks.tex`) cites no §A.1 label and names no §A.1 item.')
P('4. **The five auxiliary Propositions A.1–A.5** (`thm:th-dist`, `thm:th-select`, `cor:th-fixed`, `thm:th-mis`, `cor:th-many`) '
  'and their proof blocks are cited by none of A1–A7 or the main text. Under the filtered closure they are UNUSED. '
  'Parts of their proof sections are still reached through lemmas: `lem:B-D-exc` and `prop:B-D-explicit` (A0f) from Thm 1, '
  'and `lem:B-pop`, `lem:B-F1`, `lem:B-F2`, `lem:B-red` (A0h) from Thm 1 and Cor 3.')
P('5. In the working proofs, the LS names "Thm D / Thm S / Cor S1 / Thm M / Cor M1" denote the **signed** Theorem 1, Theorem 2, '
  'Corollary 1, Theorem 3, Corollary 2 (LS v1.2/v1.3). Propositions A.1–A.5 are the **earlier** draft statements (Thm 3.1, 3.3, '
  'Cor 3.5, Thm 3.6, Cor 3.7: header comments of A0f/A0g/A0h). The Lean files `ThmD/*.lean` and `ThmS/*.lean` cite the old labels '
  '`thm:th-dist`, `thm:th-select` for Theorem 1 and Theorem 2. These are name collisions, flagged per row.')
P('')

P('## 2. Closure rules (how "reachable" is computed)')
P('')
P('Nodes are LaTeX labels and text units of A0*.tex. An edge X→Y means "the text of X cites Y". Roots: every `\\ref`/`\\eqref` '
  'to an A0 label in A1_thm1 (T1), A2_thm2 (T2), A3_thm3 (T3), A4_cor2g_part1/2 (C2G), A5_cor3 (C3), A6_thm4 (T4), A7_thm5 (T5), '
  'and the main text (MAIN). Two closures are reported.')
P('')
P('**FILTERED (column `class`, primary).** Edges followed:')
P('- every `\\ref`/`\\eqref` in the statement or proof of a lemma, proposition, definition or remark, and in a "Proof of …" block;')
P('- every ref in a titled `\\paragraph` inside a proof section (A0f, A0g, A0h, A0i);')
P('- from section intros and titled `\\paragraph`s of the statement files (A0_preliminaries, A0a–A0e): only refs to definitional '
  'labels (`def:`, `eq:`, `tab:`, `sec:`, `app:`); refs there to lemmas/propositions/remarks are recorded as `mention`;')
P('- structural: a proposition → its "Proof of" blocks; Prop A.1 → `prop:B-D-explicit` (A0f:131 "We prove Proposition A.1 in the '
  'following form") and → §A.1.9; Props A.2/A.3 → §A.1.10; Props A.4/A.5 → §A.1.11; each A0d proposition → the A0i intro and its own '
  'A0i paragraph group (the `\\paragraph{Proposition X …}` + following "Constants"/"Notation of the proof");')
P('- positional: a labelled item depends on its subsection intro and the titled setting paragraphs above it in the same '
  'subsection (in A0i: only those of its own proof group);')
P('- a ref to a section label → that section\'s intro and its titled paragraphs (not its lemmas).')
P('')
P('Not followed (FILTERED), but followed in RAW: (i) **backref** — a ref to one of Props A.1–A.5 or to a proof section '
  '(§A.1.9–§A.1.12) from anywhere except those propositions and their own proofs (these are mostly "is used in the proof of …" '
  'pointers); (ii) **mention** — see above; (iii) **index** — refs inside the notation tables; (iv) **commentary** — refs in '
  'untitled text blocks after an item. Never followed: refs in section headings and in the titles of proof blocks / A0i group '
  'paragraphs (self-pointers).')
P('')
P('**RAW (column `cls_raw`).** All of the above edges followed. Where RAW differs from FILTERED, the notes say so.')
P('')
P('**Class (HQ rule).** T1 = reachable from A1_thm1 (Thm 1 + Cor 2(i)); T2 = from A2_thm2 (Thm 2 + Cor 1); later = T3, C2G, C3, T4, T5. '
  'T1-ONLY / T2-ONLY / JOINT if reachable from T1/T2 only; LATER-ALSO if reachable from T1 or T2 **and** a later result; LATER-ONLY; '
  'UNUSED = reachable from no proof (the notes say if the main text or a working proof still names it). '
  'Untitled commentary blocks inherit the class of the item they follow (flagged).')
P('')

P('## 3. Summary per file (FILTERED closure; units partition each file, nested displays not double-counted)')
P('')
P('Cells: items / .tex lines / ≈pages. "Items" here are text units: labelled items with their proofs, "Proof of" blocks, section intros, '
  'titled paragraphs, untitled blocks.')
P('')
P('| file | lines | pages (printed) | ≈pp | ' + ' | '.join(CL) + ' |')
P('|---|---|---|---|' + '---|' * len(CL))
for fn, d in per_file.items():
    P(f'| {fn} | {d["lines"]} | {d["pages"]} | {d["approx"]} | ' + ' | '.join(
        (f'{d[c][0]} / {d[c][1]} / {d[c][2]:.1f}' if d[c][0] else '—') for c in CL) + ' |')
P(f'| **total** | {sum(d["lines"] for d in per_file.values())} | 47–102 | {sum(d["approx"] for d in per_file.values()):.1f} | ' +
  ' | '.join(f'**{tot[c][0]} / {tot[c][1]} / {tot[c][2]:.1f}**' for c in CL) + ' |')
P('')
P('RAW closure, same layout:')
P('')
P('| file | ' + ' | '.join(CL) + ' |')
P('|---|' + '---|' * len(CL))
for fn, d in per_file.items():
    P(f'| {fn} | ' + ' | '.join((f'{d[c + "_raw"][0]} / {d[c + "_raw"][1]} / {d[c + "_raw"][2]:.1f}' if d[c + '_raw'][0] else '—') for c in CL) + ' |')
P(f'| **total** | ' + ' | '.join(f'**{totr[c][0]} / {totr[c][1]} / {totr[c][2]:.1f}**' for c in CL) + ' |')
P('')

# labelled-item class totals
lab_tot = collections.Counter(); lab_pp = collections.defaultdict(float)
for r in csvrows:
    if r['kind'] in ('section', 'equation'): continue
    lab_tot[r['cls']] += 1; lab_pp[r['cls']] += float(r['approx_pages'])
P('Labelled items only (lemmas, propositions, definitions, remarks, tables, "Proof of" blocks; displays and sections excluded), FILTERED: ' +
  '; '.join(f'{c} {lab_tot[c]} items ≈{lab_pp[c]:.1f} pp' for c in CL) + '.')
P('')

P('## 4. Items (one row per labelled item and per "Proof of" block)')
P('')
P('Columns: printed number and title; `file:lines` (item incl. proof); printed pages; size (.tex lines / ≈pp); class FILTERED (RAW); '
  'reached from; direct users outside §A.1. Full user lists, working-proof and Lean matches follow in §5.')
cur = None
for r in csvrows:
    if r['file'] != cur:
        cur = r['file']
        P('')
        P(f'### {cur}')
        P('')
        P('| id | printed — title | lines | pp | size | class (raw) | reached from | direct users outside §A.1 |')
        P('|---|---|---|---|---|---|---|---|')
    ext = []
    if r['used_by_T1_A1_thm1']: ext.append('T1: ' + r['used_by_T1_A1_thm1'])
    if r['used_by_T2_A2_thm2']: ext.append('T2: ' + r['used_by_T2_A2_thm2'])
    if r['used_by_later']: ext.append(r['used_by_later'])
    if r['used_by_main_text']: ext.append('MAIN: ' + r['used_by_main_text'])
    cls = r['cls'] + ('' if r['cls_raw'] == r['cls'] else f' ({r["cls_raw"]})')
    P(f'| `{r["id"]}` | {esc(r["printed"])} — {esc(r["title"])[:80]} | {r["lines"]} | {r["pages"]} | {r["n_lines"]} / {r["approx_pages"]} | '
      f'{cls} | {r["reach"] or "—"} | {esc("; ".join(ext))[:400] or "—"} |')
P('')

P('## 5. Detail per item')
P('')
P('For each item: (a) §A.1-internal users as `citing-unit@file:line` (`[kind]` when the edge is not followed in FILTERED; units: '
  '`U:file:a-b` = unlabelled block, `INTRO:sec` = section intro, `PF:x` = "Proof of x" block); (b)–(e) users outside §A.1; '
  'working proofs and Lean as `"matched name" [evidence] l.lines` (evidence classes in §8); the first FILTERED path from a T1 root.')
P('')
for r in csvrows:
    P(f'**`{r["id"]}`** — {esc(r["printed"])}, {esc(r["title"])} — `{r["file"]}:{r["lines"]}`, pp {r["pages"]}, {r["n_lines"]} lines, ≈{r["approx_pages"]} pp — **{r["cls"]}**' +
      ('' if r['cls_raw'] == r['cls'] else f' (RAW: {r["cls_raw"]})'))
    P('')
    P(f'- (a) §A.1: {esc(r["used_by_secA1_internal"]) or "—"}')
    P(f'- (b) Thm 1 `A1_thm1.tex`: {r["used_by_T1_A1_thm1"] or "—"}')
    P(f'- (c) Thm 2 `A2_thm2.tex`: {r["used_by_T2_A2_thm2"] or "—"}')
    P(f'- (d) later: {r["used_by_later"] or "—"}')
    P(f'- (e) main text: {r["used_by_main_text"] or "—"}')
    P(f'- working proofs / LS: {esc(r["working_proofs"]) or "—"}')
    P(f'- Lean: {esc(r["lean"]) or "—"}')
    if r['T1_via']: P(f'- T1 path: `{r["T1_via"]}`')
    if r['notes']: P(f'- notes: {esc(r["notes"])}')
    P('')

P('## 6. Hinge edges of the Thm 1 closure (FILTERED)')
P('')
P('An edge is a hinge if deleting it alone removes units from the Thm 1 closure. Listed with the units it carries. '
  'These are the places where one sentence decides whether material is on the Thm 1 side.')
P('')
P('| units lost | edge | why (file:line) | units carried |')
P('|---|---|---|---|')
for n, a, b, why, lost in hinges[:25]:
    P(f'| {n} | `{a}` → `{b}` | {esc(why)} | {", ".join(f"`{x}`" for x in lost)} |')
P('')

P('## 7. Unlabelled blocks (candidates for OFF-PATH material)')
P('')
P('Every non-blank stretch of A0 text outside a labelled item. "Titled" = starts with `\\paragraph{…}`; "untitled" = commentary after '
  'an item (its host). Class: FILTERED (RAW); untitled blocks inherit their host\'s class. Outgoing refs listed so that a reader can '
  'see what the block points to.')
P('')
P('| block | kind | title / first words | lines | pp | size | class (raw) | host | refs out |')
P('|---|---|---|---|---|---|---|---|---|')
for (uid, kind, fn, a, b, title, c, cr, plo, phi, apx, n, host, notes) in [x for x in json.load(open(os.path.join(SCR, 'report.json')))['unit_rows']]:
    if kind not in ('unlabelled', 'section'): continue
    first = src[fn][a - 1].strip()
    if kind == 'unlabelled' and title == '(text)':
        t = 'untitled: ' + re.sub(r'\s+', ' ', first)[:70]
        k = 'untitled'
    elif kind == 'section':
        t = 'section heading + intro'; k = 'intro'
    else:
        t = title[:70]; k = 'titled'
    outs = sorted(set(l for i in range(a, b + 1) for m in REFRE.finditer(src[fn][i - 1]) for l in m.group(1).split(',') if l in A0LABELS))
    P(f'| `{uid}` | {k} | {esc(t)} | {a}-{b} | {plo}-{phi} | {n} / {apx} | {c}' + ('' if c == cr else f' ({cr})') +
      f' | {("`" + host + "`") if host else "—"} | {", ".join(outs) or "—"} |')
P('')

P('## 8. Working-proof and Lean name correspondences used in §5')
P('')
P('The working proofs cite source documents and their own lemma names, almost never the paper\'s labels. A name is mapped to a '
  '§A.1 item only on the evidence below. PORTER = the porter put the §A.1 label and the working-proof name side by side (same '
  '"(I-k)" input item) in the tex; STRUCTURE = A0 file ports that source section by section, same order and name; TITLE = same '
  'title only (weaker); RELATED/NAME!=ITEM = not the same item, listed for traceability; EXACT = the label string itself. '
  'Printed numbers ("Lemma A.6") are **not** matched: THM2.md numbers its own lemmas A.1–A.7, B.1–B.5, and its "Lemma A.6 '
  '(posterior summaries)" is THM2\'s own lemma, not the paper\'s Lemma A.6 (the paper\'s Lemma A.6 = `lem:B-post` has the same title).')
P('')
P('| pattern | §A.1 item(s) | evidence | basis |')
P('|---|---|---|---|')
for rx, items, ev, why in NAMES:
    if ev == 'EXACT': continue
    P(f'| `{esc(rx)}` | {", ".join(f"`{i}`" for i in items)} | {ev} | {esc(why)} |')
P('| any A0 label string | that label | EXACT | the label itself |')
P('')
P('Searched files: ' + ', '.join(f'`{v}`' for v in WP.values()) + f'; Lean: {len(LEANFILES)} files under `Lean/SmcBvs/**`, '
  '`Lean/SmcBvs.lean`, `Lean/PAPER_DELTA*.md`, `Lean/CP1*.md`. Unmapped source names seen in the working proofs (no §A.1 '
  'counterpart established): L-SIZE, [P1], [P3], [T03R], [DIST] Lemma S/T, [PD] Lemma D⁺, COR3 Lemmas A/C/HL/N/Q, THM3 Lemmas '
  'P/M0/F1/F2/R (these are THM3\'s own lemmas, restated in A3_thm3.tex §§ "Lemma P", "Lemma M0", …; by title they parallel '
  '`lem:B-score`/`lem:B-pop`/`lem:B-F1`/`lem:B-F2`/`lem:B-red`, which A3_thm3.tex does not cite).')
P('')

P('## 9. `A2_thm2.tex` (Thm 2) has its own lemmas on §A.1 topics (title matches only)')
P('')
P('A2 cites no §A.1 item (§1). Its own lemmas whose titles name the same topic as a §A.1 item (title/topic match only, contents not compared):')
P('')
A2T = [('A2:closedform', 45 + 20, 'closed form of the posterior', 'lem:B-score'),
       ('A2:invariance', 87, 'invariance', 'lem:B-scale'),
       ('A2:smoother', 101, 'smoother and determinant', 'lem:B-score, lem:B-aux-det'),
       ('A2:weights', 137, 'prior weights and the size cutoff', 'lem:B-aux-prior, lem:B-aux-tail, def:B-msharp, prop:B-cutoff'),
       ('A2:summaries', 164, 'posterior summaries', 'lem:B-post'),
       ('A2:ratelb', 188, 'rate lower bound', 'prop:B-lb (+ its proof A0i:1087-1109)'),
       ('A2:scalar', 210, 'scalar facts', 'lem:B-aux-subg'),
       ('A2:design', 309, 'the design event and the floors', 'lem:B-des, lem:B-floor'),
       ('A2:FD', 411, 'fixed-design bound', 'prop:B-fd, lem:B-aux-fd'),
       ('A2:chisq', 434, 'chi-square facts', 'lem:B-aux-chi')]
P('| A2 label | A2_thm2.tex line | A2 title | §A.1 item on the same topic |')
P('|---|---|---|---|')
for lab, ln, t, a0 in A2T:
    # verify the line number from the file
    L = rd(APPX + 'A2_thm2.tex')
    real = next(i for i, s in enumerate(L, 1) if '\\label{' + lab + '}' in s)
    P(f'| `{lab}` | {real} | {t} | {a0} |')
P('')
P('Title match only; whether the contents agree is for the orchestrators.')
P('')

P('## 10. Overlap lists')
P('')
P('Prepared by a helper agent (Sonnet) from the .tex sources; line references spot-checked. Verdicts: IDENTICAL (same text up to '
  'macros), RESTATED, SPECIALISED, RELATED.')
P('')
ov = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'overlap.md'), encoding='utf8').read().split('\n')
start = next(i for i, l in enumerate(ov) if l.startswith('Paths are relative'))
for l in ov[start:]:
    P(re.sub(r'^## ', '### ', re.sub(r'^### ', '#### ', l)))
P('')

P('## 11. Notes and ambiguities')
P('')
P('- **Section citations are coarse.** "Section~\\ref{sec:B-cited}" etc. are mapped to the section intro and its titled '
  'paragraphs, not to its lemmas. A reader who needs a specific paragraph should check the citing line (listed in §5 (a)).')
P('- **Forward pointers inside items are followed.** E.g. `lem:B-D-exc` (A0f:71) points to "Step 1 of the proof of '
  'Proposition A.25", which puts `prop:B-D-explicit` in the Thm 1 closure; `lem:B-red` sits below the A8 setting paragraph '
  '(A0h:21-101), which cites `lem:B-F2` (A0h:97), which puts `lem:B-F2`, `lem:B-F1`, `lem:B-pop` on the Thm 1 side. §6 lists all such hinges.')
P('- **Remark numbering.** `rem:th-floor` and `rem:th-thresholds` use the main `remark` counter and print as Remark 2 and Remark 3, '
  'the same numbers as main-text remarks (the A0 remarks `remarkA` print as Remark A.x).')
P('- **Printed numbers** come from this build; any edit to A0*.tex renumbers. The CSV keys on labels.')
P('- **Prose names inside the tex:** besides `\\ref`, A4_cor2g_part1.tex:396 has a `\\todo` naming "assembly of Thm D §6" '
  '([D] source, not a §A.1 label); A3_thm3.tex:894 a `\\todo` naming "Proposition SH, Appendix A.5" (COR3, not §A.1); '
  'A1_thm1.tex:120 a `\\todo` naming "Appendix A.0" (= §A.1, the four items cited there are counted via their `\\ref`s).')
P('- **Named events.** $\\mathcal E_0,\\mathcal E_1,\\mathcal E_2,\\mathcal E^+_{\\rm des}$ are defined in A0d:75-95 and '
  '`lem:B-des`; $\\mathcal P_n$ (proof domain) in A0b:165-171; $\\mathcal B_0$ in `rem:B-F2-event`; $m^\\sharp_n$ in `def:B-msharp`. '
  'A2_thm2.tex and the main text use the same symbols with their own definitions (A2:231-262, 04:49-57), so symbol use is '
  'not counted as a citation.')
P('- **Untitled blocks** were not followed for dependencies; most are commentary after an item, but A0d:67-73 ("Two further '
  'objects of a fixed design …") defines objects used with `def:B-fd`, and A0a:84-87 states how $n_0(M)$ is read in Prop A.1.')
P('')
open(os.path.join(OUT, 'A1_USAGE_MAP.md'), 'w', encoding='utf8').write('\n'.join(md) + '\n')
print('written', len(md), 'lines')
print({c: tot[c] for c in CL})
print({c: totr[c] for c in CL})
print(dict(lab_tot), {k: round(v, 1) for k, v in lab_pp.items()})
