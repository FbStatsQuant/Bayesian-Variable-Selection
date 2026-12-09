"""Measure the printed length of tex units with the paper's own preamble. No frozen file is edited.

Usage:  python measure.py <unit.tex> [more units ...]      (paths relative to the repo root, or absolute)
Builds in a temporary directory outside the repo and prints the page count of the compiled units.
Undefined cross-references are expected (the units are compiled outside the paper); they barely change the length.
"""
import pathlib
import re
import subprocess
import sys
import tempfile

BS = chr(92)  # backslash, kept out of string literals on purpose

here = pathlib.Path(__file__).resolve().parent
root = here.parents[4]
draft = root / "Manuscript" / "jrssb_draft"
pre = (draft / "main.tex").read_text(encoding="utf-8").split(BS + "begin{document}")[0]
pre = pre.replace(BS + "input{macros}", BS + "input{" + (draft / "macros").as_posix() + "}")
units = []
for u in sys.argv[1:]:
    f = pathlib.Path(u)
    if not f.is_absolute():
        f = root / f
    units.append(BS + "input{" + f.with_suffix("").as_posix() + "}")
body = (pre + BS + "begin{document}\n" + BS + "appendix" + BS + "section{Proofs}\n"
        + "\n".join(units) + "\n" + BS + "end{document}\n")
work = pathlib.Path(tempfile.mkdtemp())
(work / "measure.tex").write_text(body, encoding="utf-8")
for _ in range(2):
    subprocess.run(["pdflatex", "-interaction=nonstopmode", "measure.tex"], cwd=work,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
log_file = work / "measure.log"
log = log_file.read_text(encoding="latin-1", errors="replace") if log_file.exists() else ""
m = re.search(r"Output written on .*?\((\d+) pages?", log, re.S)
print("pages:", m.group(1) if m else "no PDF produced")
print("errors:", len(re.findall(r"^! ", log, re.M)), "| undefined references:", len(re.findall(r"Reference `", log)))
print("work dir:", work.as_posix())
