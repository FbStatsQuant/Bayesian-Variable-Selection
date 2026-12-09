"""TR1: apply SYMBOLS_FINAL.md (C1-C17) to T1_core, T1_contraction, T1_alt_E2.  tex/ -> tex_wp/.  Comment lines untouched.
Usage: python tr1_apply.py   (from anywhere).  Prints per-file counts of each rule."""
import pathlib, re, collections, hashlib
BS = chr(92)
RB = BS + BS   # regex: a literal backslash
here = pathlib.Path(__file__).resolve().parent
src = here.parent / "tex"
L = lambda s: s.replace("~", BS)          # write rules with ~ for backslash

# (rule id, regex, replacement, files) -- applied in this order, line by line, outside comments
RULES = [
  ("C2/C3 vartheta->theta", re.escape(L("~vartheta")), L("~theta"), "all"),
  ("C4 sigma*M^{1/2} -> sqrt v", re.escape(L("~sigma~mathsf M_S^{1/2}")), L("~sqrt v~,~mathsf M_S^{1/2}"), "all"),
  ("C4 sigma^2 -> v (draw variance)", "(?<!"+RB+"beta,)" + re.escape(L("~sigma^2")), "v", "all"),   # (S,beta,sigma^2) = original units: kept
  ("C1 P^perp_1 -> C", re.escape(L("P^~perp_{~one}")), "C", "all"),
  ("C8 D_X -> D_x", re.escape(L("~DX")) + r"(?![A-Za-z])", "D_x", "all"),
  ("C10 Dn -> D_n", re.escape(L("~Dn")) + r"(?![A-Za-z])", "D_n", "all"),
  ("C11 mathsf D_ -> D_", re.escape(L("~mathsf D_")), "D_", "all"),
  ("C12 SSq_S -> Q_S", re.escape(L("~SSq_")), "Q_", "all"),
  ("C13 P^* -> Ps", re.escape(L("~P^*")), L("~Ps"), "all"),
  ("C14 E^if_t -> G_t", re.escape(L("~mathcal E^{~rm if}_t")), "G_t", "all"),
  ("C14 E^tr_t -> T_{1,t}", re.escape(L("~mathcal E^{~rm tr}_t")), L("~mathcal T_{1,t}"), "all"),
  ("C14 E^int_t -> I_t", re.escape(L("~mathcal E^{~rm int}_t")), L("~mathcal I_t"), "all"),
  ("C14 E^post_t -> H_t", re.escape(L("~mathcal E^{~rm post}_t")), L("~mathcal H_t"), "all"),
  ("C16 G_t -> Z_t (core)", re.escape(L("~mathcal G_t")), L("~mathcal Z_t"), "T1_core"),
  ("C17 H_1 -> L_1 (core)", re.escape(L("~mathcal H_1")), L("~mathcal L_1"), "T1_core"),
  ("C17 H_2 -> L_2 (core)", re.escape(L("~mathcal H_2")), L("~mathcal L_2"), "T1_core"),
  ("C9 y -> tilde y (core l.97)", re.escape("so $y=" + L("~mathsf y/s_y$")), "so $" + L("~tilde y=~mathsf y/s_y$"), "T1_core"),
  ("C7 d_j -> hat s_j", "(?<![A-Za-z"+RB+"{_^])d_j", L("~hat s_j"), "T1_alt_E2"),
  # C15: bare r (retained size) -> s_0^{ret}; not inside \rm, \mathrm r, words
  ("C15 r -> s_0^ret", "(?<![A-Za-z"+RB+"])(?<!"+RB+"mathrm )r(?![A-Za-z{])", L("s_0^{~rm ret}"), "T1_contraction T1_alt_E2"),
]
# C1 (VC sets of the transfer lemma proof, T1_contraction lines 14-41 only): C -> W
VC_LINES = range(14, 42)
VC = [("C1 VC set C -> W", "(?<![A-Za-z"+RB+"_{^])C(?![A-Za-z'])", "W", "T1_contraction")]

def apply(name, text):
    counts = collections.Counter()
    out = []
    for ln, line in enumerate(text.split("\n"), 1):
        if line.lstrip().startswith("%"):
            out.append(line); continue
        new = line
        rules = [r for r in RULES if r[3] == "all" or name in r[3].split()]
        if name == "T1_contraction" and ln in VC_LINES:
            rules = VC + rules
        for rid, pat, rep, _ in rules:
            # count, then substitute; guard against "\mid" + "v" -> "\midv"
            def sub(m, rep=rep, rid=rid):
                counts[rid] += 1
                return "\x00" + rep
            new = re.sub(pat, sub, new)
            new = re.sub("("+RB+"[A-Za-z]+)"+chr(0)+"(?=[A-Za-z])", lambda m: m.group(1)+" ", new)
            new = new.replace("\x00", "")
        out.append(new)
    return "\n".join(out), counts

for name in ["T1_core", "T1_contraction", "T1_alt_E2"]:
    f = src / (name + ".tex")
    raw = f.read_bytes()
    text = raw.decode("utf-8")
    new, counts = apply(name, text)
    (here / (name + ".tex")).write_text(new, encoding="utf-8", newline="")
    st = f.stat()
    print(f"== {name}: source {f.name} size {st.st_size} md5 {hashlib.md5(raw).hexdigest()}")
    for k, v in counts.items():
        print(f"   {k}: {v}")
