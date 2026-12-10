#!/usr/bin/env python3
"""Assemble A6_thm4.tex from the base A6 plus the workers' staging units.

Each worker owns one disjoint line range [a, b] (1-based, inclusive) of the BASE A6 and writes its replacement text to
`Theory_work/Dept/p1b/thm4/tex/U<k>.tex`. The file `tex/units.txt` has one unit per line: `a b U<k>.tex`
('#' starts a comment). A unit file that does not exist yet keeps the base lines.

Usage, from the repo root:
  python Theory_work/Dept/p1b/thm4/tools/splice.py [base]       # writes A6_thm4.tex
  python Theory_work/Dept/p1b/thm4/tools/splice.py [base] --check  # only validates the units
The default base is the merge-base with origin/main. To give a worker its range, run
`git show <base>:Manuscript/jrssb_draft/appendix/A6_thm4.tex | sed -n 'a,bp'`.
"""
import pathlib, subprocess, sys

A6 = "Manuscript/jrssb_draft/appendix/A6_thm4.tex"
TEX = pathlib.Path("Theory_work/Dept/p1b/thm4/tex")
CRLF, LF = chr(13) + chr(10), chr(10)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    check = "--check" in sys.argv
    base = args[0] if args else subprocess.run(["git", "merge-base", "HEAD", "origin/main"], capture_output=True,
                                               text=True, check=True).stdout.strip()
    raw_base = subprocess.run(["git", "show", f"{base}:{A6}"], capture_output=True, check=True).stdout
    eol = CRLF if CRLF.encode() in raw_base else LF  # keep the base line endings (A6 is CRLF)
    lines = raw_base.decode("utf-8").replace(CRLF, LF).splitlines(keepends=True)
    units = []
    for raw in (TEX / "units.txt").read_text(encoding="utf-8").splitlines():
        s = raw.split("#")[0].split()
        if s:
            units.append((int(s[0]), int(s[1]), s[2]))
    units.sort()
    for (a1, b1, f1), (a2, b2, f2) in zip(units, units[1:]):
        if a2 <= b1:
            sys.exit(f"overlap: {f1} [{a1},{b1}] and {f2} [{a2},{b2}]")
    if units and (units[0][0] < 1 or units[-1][1] > len(lines)):
        sys.exit("unit out of range")
    out, pos, report = [], 1, []
    for a, b, f in units:
        out += lines[pos - 1:a - 1]
        p = TEX / f
        if p.exists():
            new = p.read_text(encoding="utf-8").replace(CRLF, LF)
            if new and not new.endswith("\n"):
                new += "\n"
            out.append(new)
            report.append(f"{f}: base l.{a}-{b} ({b - a + 1}) -> {new.count(chr(10))}")
        else:
            out += lines[a - 1:b]
            report.append(f"{f}: missing, base kept ({b - a + 1})")
        pos = b + 1
    out += lines[pos - 1:]
    total = sum(x.count("\n") for x in out)
    print("\n".join(report))
    print(f"A6: {len(lines)} -> {total} lines")
    if not check:
        with open(A6, "w", encoding="utf-8", newline=eol) as fh:
            fh.write("".join(out))


if __name__ == "__main__":
    main()
