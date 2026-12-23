"""D5 part F: point Theorem 1's citations of the old twin labels at the surviving items (A2:* = Team T2's items,
A0t:* = the D5 additions), both in A0t_tools.tex. The old labels stay alive as crosswalk lemmas (A0c_tools.tex,
A0i_cited_proofs.tex) for the later sections (A3-A7, B*), which this script must NOT be run on.

Usage:
  python d5_cites.py [--apply] [--md OUT.md] FILE [FILE ...]
    FILE: Theorem 1's own text -- appendix/A1_thm1.tex, appendix/A0e_design.tex (design block), appendix/A0c_tools.tex
          (scale and Hellinger lemmas) -- or the units tex_wp/T1_*.tex (same text), tex_wp/O1a/*.tex.
    Without --apply: dry run, prints one line per citation (file, line, old, new).
    --apply: rewrites the files in place. Idempotent: a second run finds nothing to change.
    --md: writes the table of all citations found (Markdown).

Rules.
  * A citation is "Lemma~" or "Lemmas~" (optional), then \\ref{OLD}, then its item letters "(x)" joined by ", ",
    " and~", ", and~" or "~and~". Only letters that OLD really has are read: "(2c)" in "\\ref{lem:B-aux-chi}(a)
    and~(2c)" is a local item of the proof and stays where it is.
  * Each letter goes to its target in MAP; equal targets merge ((d) and (b) of lem:B-score are both A2:smoother(e)).
    One target: "Lemma~\\ref{T}(i)"; two or more: "Lemmas~\\ref{T1}(i) and~\\ref{T2}(j)".
  * An unlettered citation is changed only for lem:B-aux-mix (it has no letters); other unlettered citations of the
    old labels stay (the crosswalk lemma answers them) and are listed as "kept".
  * lem:B-post is not mapped (Theorem 1 does not cite it; A2:summaries numbers its items 1-3).
"""
import re, sys, pathlib

# letter -> (target label, target item or None). Verified by reading both statements (D5_TOOLS_REPORT.md, s.2).
MAP = {
    "lem:B-score": {
        "a": ("A2:closedform", None),
        "b": ("A2:smoother", "e"),
        "c": ("A2:smoother", "d"),
        "d": ("A2:smoother", "e"),
        "e": ("A2:invariance", None),
        "f": ("A0t:ridgefit", None),
        "g": ("A0t:condlaw", "a"),
        "h": ("A0t:condlaw", "b"),
    },
    "lem:B-aux-det": {"a": ("A0t:det", "a"), "b": ("A2:smoother", "e"), "c": ("A0t:det", "b")},
    "lem:B-aux-chi": {"a": ("A2:chisq", "a"), "b": ("A2:chisq", "b")},
    "lem:B-aux-prior": {"a": ("A2:weights", "a")},  # (b) dropped in D5 final (no consumer; A0t:weights(c) removed)
    "lem:B-aux-tail": {"a": ("A0t:weights", "a"), "b": ("A0t:weights", "b"), "c": ("A2:weights", "c")},
    "lem:B-aux-mix": {},  # unlettered: whole lemma
}
WHOLE = {"lem:B-aux-mix": "A0t:mix"}
# notes printed with a mapping (cases where the old item was slightly wider than the surviving one)
NOTES = {
    ("lem:B-aux-prior", "a"): "A2:weights(a) is stated for k<k'; for k=k' both sides are 1",
    ("lem:B-aux-tail", "c"): "A2:weights(c) is stated for j>=1; for j=0 the left side is 1",
    ("lem:B-score", "d"): "lambda=0: the unconditional 1<=D'/D of A2:smoother(e)",
}
OLD = sorted(set(MAP) | {"lem:B-post"}, key=len, reverse=True)

REF = re.compile(r"(?P<pre>Lemmas?~)?\\ref\{(?P<lab>" + "|".join(re.escape(l) for l in OLD) + r")\}")
SEP = re.compile(r"(?:,\s*and~|,\s*|\s+and~|~and~)")
LET = re.compile(r"\(([a-z])\)")


def parse_letters(text, pos, lab):
    """Read the letters after \\ref{lab} at pos; return (letters, end position)."""
    valid = MAP.get(lab, {})
    letters, end = [], pos
    m = LET.match(text, pos)
    if not m or m.group(1) not in valid:
        return letters, end
    letters.append(m.group(1)); end = m.end()
    while True:
        s = SEP.match(text, end)
        if not s:
            break
        m = LET.match(text, s.end())
        if not m or m.group(1) not in valid:
            break
        letters.append(m.group(1)); end = m.end()
    return letters, end


def render(pre, targets):
    """targets: ordered list of (label, [items])."""
    parts = []
    for lab, items in targets:
        its = [i for i in items if i]
        parts.append("\\ref{%s}" % lab + (", ".join("(%s)" % i for i in its) if its else ""))
    if len(parts) == 1:
        body = parts[0]
    elif len(parts) == 2:
        body = parts[0] + " and~" + parts[1]
    else:
        body = ", ".join(parts[:-1]) + " and~" + parts[-1]
    if pre is None:
        return body
    return ("Lemma~" if len(parts) == 1 and pre == "Lemma~" else "Lemmas~") + body


def convert(text):
    out, rows, last = [], [], 0
    for m in REF.finditer(text):
        lab, pre = m.group("lab"), m.group("pre")
        letters, end = parse_letters(text, m.end(), lab)
        old = text[m.start():end]
        line = text.count("\n", 0, m.start()) + 1
        if lab in WHOLE and not letters:
            new = render(pre, [(WHOLE[lab], [])])
            note = ""
        elif letters and lab in MAP:
            targets = []
            for L in letters:
                t, i = MAP[lab][L]
                for tl, its in targets:
                    if tl == t:
                        if i not in its:
                            its.append(i)
                        break
                else:
                    targets.append((t, [i]))
            new = render(pre, targets)
            note = "; ".join(NOTES[(lab, L)] for L in letters if (lab, L) in NOTES)
        else:
            rows.append((line, old, "(kept: crosswalk)", ""))
            continue
        out.append(text[last:m.start()]); out.append(new); last = end
        rows.append((line, old, new, note))
    out.append(text[last:])
    return "".join(out), rows


def main(argv):
    apply = "--apply" in argv
    md = None
    if "--md" in argv:
        k = argv.index("--md"); md = argv[k + 1]; del argv[k:k + 2]
    files = [a for a in argv if not a.startswith("--")]
    table = []
    for f in files:
        p = pathlib.Path(f)
        text = p.read_text(encoding="utf-8")
        # comments are left alone: each comment is masked by one NUL, converted, and put back in order
        comments = []

        def mask(m):
            comments.append(m.group(0))
            return "\0"
        masked = re.sub(r"(?<!\\)%[^\n]*", mask, text)
        new_masked, rows = convert(masked)
        parts = new_masked.split("\0")
        assert len(parts) == len(comments) + 1
        new_text = parts[0] + "".join(c + s for c, s in zip(comments, parts[1:]))
        name = p.parent.name + "/" + p.name
        for line, old, newc, note in rows:
            o, n = old.replace("\n", " "), newc.replace("\n", " ")
            print(f"{name}\tl.{line}\t{o}\t->\t{n}" + (f"\t[{note}]" if note else ""))
            table.append((name, line, o, n, note))
        if apply and new_text != text:
            p.write_text(new_text, encoding="utf-8", newline="\n")
    if md:
        with open(md, "w", encoding="utf-8", newline="\n") as fh:
            fh.write("| file | line | old citation | new citation | note |\n|---|---|---|---|---|\n")
            for r in table:
                fh.write("| `%s` | %d | `%s` | `%s` | %s |\n" % r)
    return table


if __name__ == "__main__":
    main(sys.argv[1:])
