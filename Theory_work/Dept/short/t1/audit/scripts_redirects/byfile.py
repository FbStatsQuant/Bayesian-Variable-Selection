"""For each label: refs grouped by file (line numbers). Usage: python -I byfile.py scan.json label..."""
import json, sys
d = json.load(open(sys.argv[1]))
refs = d["refs"]
for lab in sys.argv[2:]:
    by = {}
    for r in refs.get(lab, []):
        by.setdefault(r[0].replace("appendix/", ""), []).append(r[1])
    print(lab, "| defs:", d["defs"].get(lab), "|", {k: v for k, v in sorted(by.items())})
