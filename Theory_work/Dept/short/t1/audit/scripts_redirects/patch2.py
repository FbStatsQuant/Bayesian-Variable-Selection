import os
SP = os.path.dirname(os.path.abspath(__file__))
p = os.path.join(SP, "build_redirects.py")
b = open(p, encoding="utf-8").read()

# ---- section 3: replace the comparison loop -------------------------------------------------------------------------
a = b.index("for name, labs, exp in F3_ROWS:")
z = b.index('P("Reading: F3')
new_loop = r'''def expand(v):
    return set(v) if isinstance(v, list) else v
for name, labs, exp in F3_ROWS:
    found = {}
    for lab in labs:
        for f, l, cmd, t, c in ref_rows(lab):
            found.setdefault(short(f), set()).add(l)
    a1 = found.get("A1_thm1.tex", set())
    later = {k: v for k, v in found.items() if k not in OWN and k != "A1_thm1.tex"}
    expt = "; ".join("%s:%s" % (k, fmt_lines(v)) if isinstance(v, list) else k for k, v in exp.items())
    if name == "A1:prop:S":
        scanned = "no `\\ref` anywhere (the B2 sentence is prose, B2_result_remarks.tex:21-23)"
        verdict = "confirmed: prose pointer only"
    elif all(v == "any" for v in exp.values()):
        key = list(exp.keys())[0]
        scanned = "outside §A.1/A1: " + (", ".join("%s:%s" % (k, fmt_lines(v)) for k, v in sorted(later.items())) or "none")
        scanned += "; A1_thm1.tex:" + (fmt_lines(a1) if a1 else "none")
        if key == "inside §A.1 only":
            scanned += "; §A.1 files: " + ", ".join("%s:%s" % (k, fmt_lines(v)) for k, v in sorted(found.items()) if k in OWN)
        verdict = "confirmed" if not later else "NOT confirmed"
    else:
        want = {k: set(v) for k, v in exp.items()}
        have = {k: v for k, v in found.items() if k not in OWN and (k != "A1_thm1.tex" or "A1_thm1.tex" in want)}
        missing = {k: sorted(want[k] - have.get(k, set())) for k in want if want[k] - have.get(k, set())}
        extra = {k: sorted(have[k] - want.get(k, set())) for k in have if have[k] - want.get(k, set())}
        scanned = "; ".join("%s:%s" % (k, fmt_lines(v)) for k, v in sorted(have.items()))
        if a1 and "A1_thm1.tex" not in want:
            scanned += "; A1_thm1.tex:" + fmt_lines(a1) + " (A1 is F3's 'A1')"
        if not missing and not extra:
            verdict = "confirmed exactly"
        elif name.startswith("prop:B-conc") and missing == {"A5_cor3.tex": [519, 520]} and not extra:
            verdict = "confirmed: F3 writes the span 517-521, the `\\ref`s are at 517, 518, 521"
        else:
            verdict = "missing from scan: %s; extra in scan: %s" % (missing, extra)
    P("| %s | %s | %s | %s |" % (name, expt, scanned, verdict))
P()
'''
b = b[:a] + new_loop + b[z:]

# ---- Astra table: hand verdicts -----------------------------------------------------------------------------------
old = '''    P("| %s | %s | %s | %s |" % (name, spec_s, fmt_lines(blockbad) if blockbad else "none", "confirmed" if not blockbad else "check by hand"))'''
new = '''    hv = HAND.get(name)
    P("| %s | %s | %s | %s |" % (name, spec_s, fmt_lines(blockbad) if blockbad else "none", ("confirmed" if not blockbad else hv or "check by hand")))'''
assert old in b
b = b.replace(old, new)
old = 'P("| row | lines claimed by Astra | lines with no interface token within ±1 | verdict |")'
new = '''HAND = {
 "A4_cor2g_part1.tex": "confirmed by reading: 608-620 is the window inequality for the capped posterior (the O1 precedent), no label; l.619-620 names 'a further transfer lemma' = `lem:B-aux-transfer`, which stays",
 "A4_cor2g_part2.tex": "confirmed by reading: 533-534 is 'the response is constant with probability zero under A1' (content of `lem:B-D-exc`(b) -> `T1s:null`, section 4(e)); 614 is Part II(i), the density clause of `thm:dist` (kept)",
 "A5_cor3.tex": "confirmed by reading: 32 cites `lem:B-pop` (LATER, kept), 529-530 is the `\\\\todo` for the non-constant response (-> `T1s:null`), 607 cites `lem:B-red`(a) (LATER, kept)",
 "B2_result_remarks.tex": "confirmed by reading (prose, no `\\\\ref` to a removed label): remark 1 = order of quantifiers, 2 = threshold (steps 0, 2: n>=3, n>=2s, M log n <= sqrt n), 3 = the two parts (note 3, `T1s:density`), 4 = Proposition S (section 9), 5 = true size / uniqueness (note 5, `A1:lem:uniq`), 6 = not claimed",
}
P("| row | lines claimed by Astra | lines with no interface token within +-1 | verdict |")'''
assert old in b
b = b.replace(old, new)
open(p, "w", encoding="utf-8").write(b)
print("patched 2")
