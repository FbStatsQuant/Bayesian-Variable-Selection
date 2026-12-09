"""TR1 diff check: strip every dictionary symbol (old AND new form) from source and transliterated line, compare the rest.
Independent of tr1_apply.py (written as deletions, not as the forward map).  Usage: python tr1_check.py"""
import pathlib, re

here = pathlib.Path(__file__).resolve().parent
src = here.parent / "tex"

# Each entry: a regex that matches an old or a new dictionary form.  Longest forms first.
STRIP = [
    r"\\mathcal E\^\{\\rm (?:if|tr|int|post)\}_t", r"\\mathcal T_\{1,t\}", r"\\mathcal I_t", r"\\mathcal H_t", r"G_t",
    r"\\mathcal [GZ]_t", r"\\mathcal [HL]_[12]",
    r"P\^\\perp_\{\\one\}", r"(?<![A-Za-z\\_{^])C(?![A-Za-z_'])",          # centring matrix (bare C)
    r"(?<![A-Za-z\\_{^])W(?![A-Za-z_'])", r"W_(?=[{k])",                   # VC sets renamed C -> W (and C_{..}, C_k)
    r"(?<![A-Za-z\\_{^])C_(?=[{k])",
    r"(?<![A-Za-z\\_{^])C(?=X=|e,|\\yr)",                                 # centring glued to X, e, \yr
    r"\\sqrt v\\,", r"\\sigma(?=\\mathsf M)",
    r"\\vartheta", r"\\theta", r"\\sigma\^2", r"(?<![A-Za-z\\])v(?![A-Za-z])",
    r"\\DX(?![A-Za-z])", r"D_x", r"\\Dn(?![A-Za-z])", r"D_n",
    r"\\mathsf D_", r"(?<![A-Za-z\\])D_", r"\\SSq_", r"(?<![A-Za-z\\])Q_",
    r"\\P\^\*", r"\\Ps(?![A-Za-z])",
    r"s_0\^\{\\rm ret\}", r"(?<![A-Za-z\\])(?<!\\mathrm )r(?![A-Za-z{])",
    r"\\hat s_j", r"(?<![A-Za-z\\{_^])d_j",
    r"\\tilde y(?==\\mathsf y)", r"(?<=so \$)y(?==\\mathsf y)",
]
PAT = re.compile("|".join("(?:%s)" % s for s in STRIP))

def norm(line):
    s = PAT.sub("", line)
    s = re.sub(r"(\\[A-Za-z]+) (?=[^A-Za-z])", r"\1", s)   # the space a substitution leaves after a control word
    return re.sub(r"\s+", " ", s).strip()

total_changed = total_residual = 0
for name in ["T1_core", "T1_contraction", "T1_alt_E2"]:
    a = (src / (name + ".tex")).read_text(encoding="utf-8").split("\n")
    b = (here / (name + ".tex")).read_text(encoding="utf-8").split("\n")
    print(f"== {name}: {len(a)} source lines, {len(b)} new lines", "(same count)" if len(a) == len(b) else "(LINE COUNT DIFFERS)")
    changed = [i for i in range(min(len(a), len(b))) if a[i] != b[i]]
    resid = [i for i in changed if norm(a[i]) != norm(b[i])]
    total_changed += len(changed); total_residual += len(resid)
    print(f"   changed lines: {len(changed)}; lines differing beyond dictionary symbols: {len(resid)}")
    for i in resid:
        print(f"   l.{i+1}\n     old: {norm(a[i])}\n     new: {norm(b[i])}")
print(f"TOTAL changed {total_changed}, residual {total_residual}")
