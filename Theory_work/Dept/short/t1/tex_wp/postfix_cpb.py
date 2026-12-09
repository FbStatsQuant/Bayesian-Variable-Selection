"""Fixes that exist only in the working-notation copies (CHECK_F2_translit.md F3, F4, F5).  Run AFTER tr1_apply.py and
tr2_apply.py:   python postfix_cpb.py
F3: in the proof of the transfer lemma (T1_contraction.tex l.14-41) the threshold tau -> r (tau^2 is the standardised
    variance in this notation; r is free again since the retained size is s_0^ret).
F4: the original-units draw keeps sigma^2 (dictionary rule C4).   F5: the standardised response is written out."""
import io, pathlib, re
here = pathlib.Path(__file__).resolve().parent
BS = chr(92)

f = here / "T1_contraction.tex"
L = io.open(f, encoding="utf-8", newline="").read().split("\n")
n = 0
for i in range(13, 41):                       # lines 14..41
    if L[i].lstrip().startswith("%"):
        continue
    # after a control word (as in "\to\tau") the replacement needs a space
    new, k1 = re.subn(r"(?<=[A-Za-z])" + re.escape(BS + "tau") + r"(?![A-Za-z])", " r", L[i])
    new, k2 = re.subn(re.escape(BS + "tau") + r"(?![A-Za-z])", "r", new)
    L[i] = new; n += k1 + k2
assert n == 17, n
io.open(f, "w", encoding="utf-8", newline="").write("\n".join(L))
print("T1_contraction: tau -> r,", n, "tokens")

f = here / "T1_scale_hell.tex"
s = io.open(f, encoding="utf-8", newline="").read()
PAIRS = [
 ("$(S,%stheta,v)%smapsto(S,%sbeta(%stheta),v)$ is a bijection" % (BS, BS, BS, BS),
  "$(S,%stheta,v)%smapsto(S,%sbeta(%stheta),%ssigma^2)$, $%ssigma^2=v$, is a bijection" % (BS, BS, BS, BS, BS, BS)),
 ("the same standardised vector $%stilde y$" % BS,
  "the same standardised vector $%stilde y=C%syr/s_y$" % (BS, BS)),
]
for old, new in PAIRS:
    assert s.count(old) == 1, old
    s = s.replace(old, new)
io.open(f, "w", encoding="utf-8", newline="").write(s)
print("T1_scale_hell: 2 fixes")
