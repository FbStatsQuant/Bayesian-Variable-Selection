"""TR1: list every citation of the seven legacy tools in the T1 units of tex_wp/, with the item letters cited.
Usage: python tr1_cites.py"""
import pathlib, re
here = pathlib.Path(__file__).resolve().parent
LABELS = ["lem:B-score", "lem:B-post", "lem:B-aux-det", "lem:B-aux-chi", "lem:B-aux-prior", "lem:B-aux-tail", "lem:B-aux-mix"]
UNITS = ["T1_core", "T1_contraction", "T1_design", "T1_scale_hell", "T1_thm1"]
pat = re.compile(r"\\ref\{(" + "|".join(re.escape(l) for l in LABELS) + r")\}((?:\s*(?:,|and|~)?\s*~?\(\w+\))*)")
for u in UNITS:
    f = here / (u + ".tex")
    for ln, line in enumerate(f.read_text(encoding="utf-8").split("\n"), 1):
        if line.lstrip().startswith("%"):
            continue
        for m in pat.finditer(line):
            items = re.findall(r"\((\w+)\)", m.group(2)) or ["(whole)"]
            ctx = line[max(0, m.start() - 30): m.end() + 30]
            print(f"{u}\tl.{ln}\t{m.group(1)}\t{','.join(items)}\t{ctx}")
