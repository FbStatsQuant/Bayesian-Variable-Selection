import os
SP = os.path.dirname(os.path.abspath(__file__))
p = os.path.join(SP, "build_removed.py")
b = open(p, encoding="utf-8").read()

def rep(old, new):
    global b
    assert old in b, old[:80]
    b = b.replace(old, new, 1)

rep('"MV": "moved (labels unchanged)"', '"MV": "moved"')
# own-block ranges for 'used elsewhere'
rep('''def used_elsewhere(r):
    labs = r["labs"]''', '''OWNB = {
 "A1.1-7": [(A0I, 203, 401), (A0E, 1, 89), (A0D, 97, 121)],
 "A1.1-9": [(A0I, 203, 401), (A0E, 1, 89), (A0D, 97, 121)],
 "A1.1-12": [(A0I, 203, 401), (A0E, 1, 89), (A0D, 97, 121)],
 "A1.1-8": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-13": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-14": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-15": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-16": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-6": [(A0D, 18, 74)],
}
def used_elsewhere(r):
    labs = r["labs"]
    own = [(r["f"], r["a"], r["b"])] + OWNB.get(r["id"], [])''')
rep('''            if f == r["f"] and r["a"] <= l <= r["b"]:
                continue''', '''            if any(f == of and oa <= l <= ob for of, oa, ob in own):
                continue''')
# proof rows: no label of their own (their labels belong to the statement rows)
rep('row("A1.1-12", ["prop:B-conc"],', 'row("A1.1-12", [],')
rep('row("A1.1-16", ["prop:B-contract"],', 'row("A1.1-16", [],')
# A1-25 new location
rep('("label", "prop:B-A5"))\nrow("A1-26"', '("text", "`prop:B-A5`, existing (`B_assumptions.tex`:88)"))\nrow("A1-26"')
# fate rendering without repeating the fate name
rep('''        P("| %s | %s | %s | `%s:%d-%d` | %d | **%s**: %s | %s | %s |" % (r["id"], labs, r["title"], short(r["f"]), r["a"], r["b"], n, FATE_NAME[r["code"]], r["fate"], newloc(r), used_elsewhere(r)))''',
'''        nm = FATE_NAME[r["code"]]
        txt = r["fate"]
        if txt.lower().startswith(nm.lower()):
            txt = txt[len(nm):]
            txt = txt if txt[:1] in ":; ,." or not txt else " " + txt
            txt = txt.lstrip(":; ,.") if False else txt
        else:
            txt = ": " + txt
        P("| %s | %s | %s | `%s:%d-%d` | %d | **%s**%s | %s | %s |" % (r["id"], labs, r["title"], short(r["f"]), r["a"], r["b"], n, nm, txt, newloc(r), used_elsewhere(r)))''')
rep('"Lines by fate (frozen files)")', '"Lines by fate (frozen files)")') if False else None
rep('P("Lines of A0f and A1 not in any row', 'P("(The rows of block `A1.1` overlap -- e.g. the design proof is inside the design lemma\'s family -- so its totals are not a partition.)")\nP()\nP("Lines of A0f and A1 not in any row')
rep('("moved (labels unchanged)", "moved")' , '("moved (labels unchanged)", "moved")') if False else None
rep('**moved** (label unchanged; to §A.2 or, where stated, to Appendix B)', '**moved** (label unchanged; to §A.2 or, where stated, to Appendix B)') if False else None
open(p, "w", encoding="utf-8").write(b)
print("patched 3")
