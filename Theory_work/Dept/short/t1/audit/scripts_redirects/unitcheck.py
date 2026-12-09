r"""Check the writers' units: refs to labels that are undefined anywhere, or that are defined only in text that is removed.
Usage: python -I unitcheck.py <root>"""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
sys.argv = [sys.argv[0], sys.argv[1]]
from common import *
ud, ur = unit_scan()
REMOVED = {"sec:B-proof-D", "eq:B-D-constants", "lem:B-D-exc", "prop:B-D-explicit", "rem:B-D-as",
           "A1:sec:inputs", "A1:eq:C2", "A1:lem:dep", "A1:sec:support", "A1:lem:support", "A1:eq:C4", "A1:sec:joint",
           "A1:lem:joint", "A1:eq:C5", "A1:sec:A5", "A1:prop:C"}
print("units:", [os.path.basename(f) for f in unit_files()])
print("labels defined in units:", {k: v for k, v in sorted(ud.items())})
print()
for lab, rs in sorted(ur.items()):
    in_paper = lab in DEFS
    in_units = lab in ud
    tag = []
    if lab in REMOVED: tag.append("TARGET-REMOVED")
    if not in_paper and not in_units: tag.append("UNDEFINED")
    if tag:
        print(lab, tag, [(n, l) for n, l, t in rs])
