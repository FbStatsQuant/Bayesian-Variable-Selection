import os
SP = os.path.dirname(os.path.abspath(__file__))
p = os.path.join(SP, "build_redirects.py")
b = open(p, encoding="utf-8").read()

def rep(old, new, count=1):
    global b
    assert old in b, old[:70]
    b = b.replace(old, new) if count == 0 else b.replace(old, new, count)

# 1. action text and class tag in label_block
rep('''            P("%s:%d  [%s]  %s%s" % (short(f), l, c, t, act))
        P("```")
    P()

for lab in ["sec:B-proof-D"''', '''            elif code == "DEAD" and not is_removed_class(c):
                act = "   => ACTION: this sentence is rewritten; it must not cite the label"
            tag = c if "[" in c else "survives: " + c
            P("%s:%d  [%s]  %s%s" % (short(f), l, tag, t, act))
        P("```")
    P()

for lab in ["sec:B-proof-D"''')
# 2. md kind regex
rep('|assembly of Thm D|§6 Step",', '|assembly of Thm D",')
# 3. section 9 line
rep('"line 45 (source l.497)"', '"45 (source l.497)"')
# 4. B1 wording
rep('text that survives "\n "(listed in section 2.2)', '§A.1 text that survives "\n "(listed in section 2.2)')
# 5. PROOF hits: only count when the match starts on this line
rep('''        if PROOF.search(code) or (PROOF.search(code + " " + (ls[i] if i < len(ls) else ""))):
            hits["b"].append((rel, i, line.strip()))''', '''        nxt = re.sub(r"(?<!\\\\)%.*$", "", ls[i]) if i < len(ls) else ""
        mm = PROOF.search(code + " " + nxt)
        if mm and mm.start() < len(code):
            hits["b"].append((rel, i, line.strip()))''')
# 6. extra prose hits (e) and (f)
rep('''hit_block("(d) older names''', '''for rel in LISTED:
    ls = lines_of(rel)
    for i, line in enumerate(ls, 1):
        code = re.sub(r"(?<!\\\\)%.*$", "", line)
        if re.search(r"constant with probability|The non-constant response is not part|response is non-constant almost surely|non-constant response \\(", line):
            hits["e"].append((rel, i, line.strip()))
        if re.search(r"transfer lemma would|core lemma|proof of the core|fixed-design core", code):
            hits["f"].append((rel, i, line.strip()))
hit_block("(d) older names''')
rep('hits = {"a": [], "b": [], "c": [], "d": []}', 'hits = {"a": [], "b": [], "c": [], "d": [], "e": [], "f": []}')
rep('''P("Prose mentions of `Proposition~\\\\ref{thm:th-dist}` without''', '''hit_block("(e) prose mentions of the content of `lem:B-D-exc`(b) (the response is constant with probability 0 under A1) -> anchor `T1s:null`", "e",
          "`A0e_design.tex`:86 (remark on `lem:B-des`: 'The non-constant response is not part of the event; under Assumption A1 it holds P*-almost surely'), `A4_cor2g_part2.tex`:533 ('the response is constant with probability zero under A1', Cor 2G's size-tail step) and `A5_cor3.tex`:529 (the `\\\\todo`) are prose pointers to the null fact whose paper proof is `lem:B-D-exc`(b); none carries a `\\\\ref`. This is **not** in F3's table or Astra's finding 8 (Astra lists A4p2:533-534 but under 'Uses ... Step 1 and the level-1 design event'). New anchor: `T1s:null`. `A0e`:86 is inside the text of the merged `lem:B-des` (writer of `T1_design.tex`); A3:725 and the `sections/02`, `sections/03` hits are the definition of a valid data set and need no anchor.")
hit_block("(f) prose names of moved items ('core lemma', 'transfer lemma', 'proof of the core lemma')", "f",
          "`A4_cor2g_part1.tex`:619 ('a further transfer lemma would be needed') names `lem:B-aux-transfer`, which STAYS (ruling 6); `A4_cor2g_part2.tex`:543, 545, 549 name the core lemma and its proof ('the events and the bounds of the core lemma from inside its proof'), i.e. `lem:B-aux-core` and the events $\\\\mathcal G_t,\\\\mathcal H_1,\\\\mathcal H_2$ of its Step 7, kept. `A4_cor2g_part2.tex`:1, 6 use 'transfer lemma' for Cor 2G's own Part II (a different result).")
P("Prose mentions of `Proposition~\\\\ref{thm:th-dist}` without''')
open(p, "w", encoding="utf-8").write(b)
print("patched")
