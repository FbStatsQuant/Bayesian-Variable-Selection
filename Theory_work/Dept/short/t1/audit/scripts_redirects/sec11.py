P("## 11. Other labels defined inside the ranges the writers rewrite")
P()
P("Labels that the HQ list does not name but that sit in text being replaced (A0c l.141-315, A0d l.75-159, A0e l.1-89, A0i l.18-47, 141-160, 203-814). For each: references from outside its own block "
  "(surviving text only; references from A0f/A1 removed text are not counted). A label with outside references must be defined in the new units or aliased; the last column says whether a unit defines it now.")
P()
P("| label | defined at | outside references | unit defines it now |")
P("|---|---|---|---|")
BLOCKS = [("appendix/A0c_tools.tex", 141, 315), ("appendix/A0d_cited.tex", 75, 159), ("appendix/A0e_design.tex", 1, 89),
          ("appendix/A0i_cited_proofs.tex", 18, 47), ("appendix/A0i_cited_proofs.tex", 141, 160), ("appendix/A0i_cited_proofs.tex", 203, 814)]
def in_block(f, l):
    return any(f == bf and a <= l <= z for bf, a, z in BLOCKS)
rows11 = []
for lab, locs in DEFS.items():
    for f, l in locs:
        if in_block(f, l):
            outside = [(short(rf), rl) for rf, rl, cmd, t, c in ref_rows(lab) if not in_block(rf, rl) and not is_removed_class(c)]
            by = {}
            for rf, rl in outside:
                by.setdefault(rf, set()).add(rl)
            rows11.append((f, l, lab, by))
rows11.sort(key=lambda r: (r[0], r[1]))
for f, l, lab, by in rows11:
    ob = "; ".join("%s:%s" % (k, fmt_lines(v)) for k, v in sorted(by.items())) or "-"
    P("| `%s` | %s:%d | %s | %s |" % (lab, short(f), l, ob, ("`%s:%d`" % ud[lab][0]) if lab in ud else ("**no**" if by else "no (not needed)")))
P()
P("Reading: a row with outside references and `**no**` is a label that must be kept by a unit, aliased, or its referring line rewritten; rows with `-` are internal to the rewritten block (the writers may rename them freely, e.g. `eq:B-aux-zeta`, `eq:B-aux-E2`).")
P()
