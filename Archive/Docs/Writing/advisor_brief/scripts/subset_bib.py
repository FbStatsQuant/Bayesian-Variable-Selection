"""Write refs.bib = the entries of ../paper_smcbvs/refs.bib (copied unchanged) and of refs_extra.bib cited in main.aux.
Run from advisor_brief/ after one LaTeX pass with the full bibliography."""
import re, pathlib
aux = pathlib.Path("main.aux").read_text()
keys = set()
for m in re.finditer(r"\\citation\{([^}]*)\}", aux):
    keys.update(k.strip() for k in m.group(1).split(","))
src = pathlib.Path("../paper_smcbvs/refs.bib").read_text() + "\n" + "".join(l for l in pathlib.Path("refs_extra.bib").read_text().splitlines(True) if not l.startswith("%"))
entries = re.split(r"(?=^@)", src, flags=re.M)
out, found = [], set()
for e in entries:
    m = re.match(r"@\w+\{([^,]+),", e)
    if m and m.group(1).strip() in keys:
        out.append(e.rstrip() + "\n"); found.add(m.group(1).strip())
missing = keys - found
assert not missing, f"missing keys: {missing}"
hdr = "% refs.bib -- the works cited in this brief: entries of the paper's refs.bib (copied unchanged) and of refs_extra.bib.\n\n"
pathlib.Path("refs.bib").write_text(hdr + "\n".join(out))
print(len(found), "entries")
