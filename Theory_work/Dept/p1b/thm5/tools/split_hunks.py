"""Split the commit-A staging file into core / core+Z7 / full (core+Z7+Z8) versions.
Usage: python split_hunks.py staging/A7_A.tex outdir
"""
import sys

src = open(sys.argv[1], encoding="utf-8", newline="").read()
z7a = (r"$\Ps(\mathcal G_n^c)\to0$ (Lemma~\ref{A7:improve}).",
       r"$4/n+2/\log^2n+2/\log n\to0$.")
z7b = (r"$\Ps(\mathcal E_n^c)\to0$ (Lemma~\ref{A7:design}(i)",
       r"$\Ps(\mathcal E_n^c)\le4/n$ (Lemma~\ref{A7:design}(i)")
z8 = (r"By Section~\ref{A6:guard} (condition S6), on $C_n$ every output of the released method equals that of the uninterrupted run.",
      "By condition S6, the guarded call differs from the uninterrupted run only in that it may\n"
      "stop at a checkpoint, and a call that returns with completed status was stopped at none and has executed every\n"
      "operation of the uninterrupted run with the same variates. So on $C_n$ every output of the released method equals\n"
      "that of the uninterrupted run.")
for a, _ in (z7a, z7b, z8):
    assert src.count(a) == 1, a
core = src
for a, b in (z7a, z7b, z8):
    core = core.replace(a, b)
out = sys.argv[2]
open(out + "/A7_core.tex", "w", encoding="utf-8", newline="").write(core)
open(out + "/A7_core_z7.tex", "w", encoding="utf-8", newline="").write(src.replace(*z8))
