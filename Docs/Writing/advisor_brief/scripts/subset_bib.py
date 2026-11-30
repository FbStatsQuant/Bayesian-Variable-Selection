"""Write refs.bib = the entries of ../paper_smcbvs/refs.bib cited in main.aux (copied unchanged).
Run from advisor_brief/ after one LaTeX pass with the full bibliography."""
import re, pathlib
aux = pathlib.Path("main.aux").read_text()
keys = set()
for m in re.finditer(r"\\citation\{([^}]*)\}", aux):
    keys.update(k.strip() for k in m.group(1).split(","))
src = pathlib.Path("../paper_smcbvs/refs.bib").read_text()
entries = re.split(r"(?=^@)", src, flags=re.M)
out, found = [], set()
for e in entries:
    m = re.match(r"@\w+\{([^,]+),", e)
    if m and m.group(1).strip() in keys:
        out.append(e.rstrip() + "\n"); found.add(m.group(1).strip())
missing = keys - found
assert not missing, f"missing keys: {missing}"
hdr = "% refs.bib -- subset of the paper's refs.bib (entries copied unchanged): the works cited in this brief.\n\n"
pathlib.Path("refs.bib").write_text(hdr + "\n".join(out))
print(len(found), "entries")
