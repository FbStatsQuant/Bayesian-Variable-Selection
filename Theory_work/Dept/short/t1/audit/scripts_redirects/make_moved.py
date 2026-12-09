"""Create tex/T1_moved_to_appB.tex: three comment lines + verbatim copy of A1_thm1.tex l.456-547.
Usage: python -I make_moved.py <repo-root>"""
import sys, io, hashlib
root = sys.argv[1]
src = root + "/Manuscript/jrssb_draft/appendix/A1_thm1.tex"
dst = root + "/Theory_work/Dept/short/t1/tex/T1_moved_to_appB.tex"
lines = open(src, encoding="utf-8", newline="").read().split("\n")
chunk = lines[455:547]  # l.456..547 (1-indexed, inclusive)
assert chunk[0].startswith("%%%%"), chunk[0]
assert chunk[1].startswith(r"\subsubsection{The constants, and a slack of order $M$ that cannot be avoided}"), chunk[1]
assert chunk[90].startswith("The constants of the proof have $C_1/c_H=132$"), chunk[90]
hdr = [
    r"% T1_moved_to_appB.tex -- MOVED VERBATIM from Manuscript/jrssb_draft/appendix/A1_thm1.tex l.456--547 (A1:sec:slack: values of the constants, A1:lem:super, A1:prop:S with proof, closing sentence l.546); no word changed.",
    r"% HQ ruled (CP-A, D3) that it leaves Section A.2 and moves to Appendix B, next to prop:B-A5 (B_assumptions.tex l.88); the qualifier $s\ge1$ of A1:prop:S is kept. It supports B2_result_remarks.tex l.21--23 (remark 4 on Theorem 1: $C_1\ge2c_H$).",
    r"% Labels unchanged (A1:sec:slack, A1:lem:super, A1:prop:S). Open pointers inside it: A1:lem:dep (l.462 of the source) and A1:eq:consts (l.461) must be redirected at assembly; see short/t1/REDIRECTS.md, section 'The moved unit'.",
]
out = "\n".join(hdr + chunk) + "\n"
open(dst, "w", encoding="utf-8", newline="\n").write(out)
# verify byte-for-byte identity of the copied part
a = "\n".join(lines[455:547]) + "\n"
b = open(dst, encoding="utf-8", newline="").read().split("\n", 3)[3]
print("verbatim:", a == b, "lines in file:", out.count("\n"), "sha256(chunk)=", hashlib.sha256(a.encode()).hexdigest()[:16])
