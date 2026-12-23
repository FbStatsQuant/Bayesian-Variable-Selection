#!/usr/bin/env python3
"""Step/label stability checker for Pod 6 (Theorem 5 / Corollary 4, appendix/A7_thm5.tex).

Compares A7 at REV (default: the working tree) with A7 at the BASE commit (default 8701b940 = main) and checks
  (a) labels      : every base \\label of A7 is still present, once, in the same relative order;
  (b) environments: the sequence of theorem-like environments (kind, label) is unchanged (free, i.e. not '@env' locked,
                    environments may only be added/removed at the very end, after the last locked one, so no numbering
                    shifts); for every '@env' locked label the optional title and the STATEMENT body are unchanged;
  (c) displays    : the content of every \\label'd equation/align/multline/gather is unchanged;
  (d) anchors     : every '@anchor' of tools/lockspans.txt (paragraph/step names, item letters, ...) still exists and
                    the anchors appear in the same order as at base; every other line of lockspans.txt (constants,
                    formulas) is a fixed string that must still be present;
  (f) A6 citations: every A6 label (and app:thm4) cited by A7 at base is still cited at REV and still defined,
                    in the source of REV and, if a build exists, in its main.aux.
All comparisons are on comment-stripped, \\todo-stripped, whitespace-normalised LaTeX source (wording of free text is not
compared).  Every failure carries a key (env:A7:lemM, disp:A7:C1, anchor:..., span:..., label:..., envseq, a6cite:...);
tools/stepstable_exceptions.txt waives keys (one per line, '#' comments), for approved v1/B adjustments.

Usage (any directory of the repo):  python tools/stepstable.py [REV|WORKTREE] [--base BASE]
Env: BASE (default 8701b940), BUILD_DIR (dir of a build.sh build; default ${TMPDIR:-/tmp}/pod6_build).
"""
import os, re, subprocess, sys, pathlib, tempfile

A7 = "Manuscript/jrssb_draft/appendix/A7_thm5.tex"
HERE = pathlib.Path(__file__).resolve().parent
ENVS = ("theorem|corollary|corollaryx|remark|remarkA|lemma|proposition|definition|AsixDef|claim|conjecture|assumption|fact|example")
DISP = "equation|align|multline|gather|eqnarray"


def toplevel():
    return subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, check=True).stdout.decode().strip()


def git_bytes(*a):
    return subprocess.run(["git", *a], capture_output=True, check=True).stdout


def git_show(rev, path):
    return git_bytes("show", f"{rev}:{path}").decode("utf-8")


def strip_comments(s):
    return "\n".join(re.sub(r"(?<!\\)%.*", "", ln) for ln in s.split("\n"))


def strip_cmd(s, cmd):
    """Remove \\cmd{...} with balanced braces (used for \\todo)."""
    out, i, key = [], 0, "\\" + cmd + "{"
    while True:
        j = s.find(key, i)
        if j < 0:
            out.append(s[i:]); break
        out.append(s[i:j]); k, depth = j + len(key), 1
        while k < len(s) and depth:
            depth += {"{": 1, "}": -1}.get(s[k], 0) if s[k - 1] != "\\" else 0
            k += 1
        i = k
    return "".join(out)


def norm(s):
    return re.sub(r"\s+", " ", strip_cmd(strip_comments(s), "todo")).strip()


def labels(tex):
    return re.findall(r"\\label\{([^}]*)\}", strip_comments(tex))


def envs(tex):
    """[(kind, label, title, body)] in source order; body = statement text after the optional title."""
    t = strip_comments(tex)
    out = []
    for m in re.finditer(r"\\begin\{(" + ENVS + r")\}", t):
        kind, pos = m.group(1), m.end()
        title = ""
        mm = re.compile(r"\s*\[").match(t, pos)
        if mm:  # balanced [...]
            k, depth = mm.end(), 1
            while k < len(t) and depth:
                depth += {"[": 1, "]": -1}.get(t[k], 0)
                k += 1
            title, pos = t[mm.end():k - 1], k
        end = t.find("\\end{" + kind + "}", pos)
        body = t[pos:end]
        lab = re.search(r"\\label\{([^}]*)\}", t[m.end():end])
        out.append((kind, lab.group(1) if lab else None, norm(title), norm(body)))
    return out


def disps(tex):
    d = {}
    for m in re.finditer(r"\\begin\{(" + DISP + r")(\*?)\}(.*?)\\end\{\1\2\}", strip_comments(tex), re.S):
        for lab in re.findall(r"\\label\{([^}]*)\}", m.group(3)):
            d[lab] = norm(m.group(3))
    return d


def read_spec(path):
    envs_l, anchors, spans = [], [], []
    for ln in path.read_text(encoding="utf-8").splitlines():
        s = ln.strip()
        if not s or s.startswith("#"):
            continue
        if s.startswith("@env "):
            envs_l.append(s[5:].strip())
        elif s.startswith("@anchor "):
            anchors.append(norm(s[8:]))
        else:
            spans.append(norm(s[6:] if s.startswith("@span ") else s))
    return envs_l, anchors, spans


def first_pos(hay, needle):
    return hay.find(needle)


def a6_cites(tex):
    out = []
    for m in re.finditer(r"\\[A-Za-z]*ref\*?\{([^}]*)\}", strip_comments(tex)):
        for l in m.group(1).split(","):
            l = l.strip()
            if l.startswith("A6:") or l == "app:thm4":
                out.append(l)
    return out


def main():
    args = sys.argv[1:]
    base = os.environ.get("BASE", "8701b940")
    if "--base" in args:
        i = args.index("--base"); base = args[i + 1]; del args[i:i + 2]
    rev = args[0] if args else "WORKTREE"
    os.chdir(toplevel())
    base = git_bytes("rev-parse", base).decode().strip()
    old = git_show(base, A7)
    try:
        new = pathlib.Path(A7).read_text(encoding="utf-8") if rev.upper() == "WORKTREE" else git_show(rev, A7)
    except (OSError, subprocess.CalledProcessError):
        print(f"FAIL [a7missing] {A7} not found at {rev}")
        print("STEPSTABLE FAIL")
        sys.exit(1)
    exc_file = HERE / "stepstable_exceptions.txt"
    waived = set()
    if exc_file.exists():
        waived = {x.split("#")[0].strip() for x in exc_file.read_text(encoding="utf-8").splitlines()}
        waived.discard("")
    locked_envs, anchors, spans = read_spec(HERE / "lockspans.txt")
    fails, waivedlist = [], []

    def fail(key, msg):
        if key in waived or key.split(":", 1)[-1] in waived:
            waivedlist.append(f"WAIVED [{key}] {msg}")
        else:
            fails.append(f"FAIL [{key}] {msg}")

    # (a) labels: present, once, same relative order
    ol, nl = labels(old), labels(new)
    dup = sorted({l for l in nl if nl.count(l) > 1})
    for l in dup:
        fail(f"label:{l}", "label defined more than once in A7")
    seen = set(); ol_u = [l for l in ol if not (l in seen or seen.add(l))]
    seen = set(); nl_u = [l for l in nl if not (l in seen or seen.add(l))]
    for l in ol_u:
        if l not in nl_u:
            fail(f"label:{l}", "label of the base removed")
    kept_new = [l for l in nl_u if l in set(ol_u)]
    kept_old = [l for l in ol_u if l in set(nl_u)]
    if kept_new != kept_old:
        fail("label:order", "relative order of the base labels changed: "
             + " | ".join(f"{a}->{b}" for a, b in zip(kept_old, kept_new) if a != b)[:300])

    # (b) theorem-like environments
    oe, ne = envs(old), envs(new)
    for l in locked_envs:
        if not any(e[1] == l for e in oe):
            fail(f"specerr:{l}", "'@env' label of lockspans.txt not found at base (fix the list)")

    def trim(seq):
        seq = [(k, l) for k, l, _, _ in seq]
        lk = [i for i, (k, l) in enumerate(seq) if l in locked_envs]
        return seq[: (lk[-1] + 1) if lk else 0]
    if trim(oe) != trim(ne):
        fail("envseq", f"sequence of locked theorem-like environments (and of those before the last one) changed: "
             f"{trim(oe)} -> {trim(ne)}")
    nmap = {e[1]: e for e in ne if e[1]}
    for k, l, t, b in oe:
        if l in locked_envs and l in nmap:
            _, _, t2, b2 = nmap[l]
            if k != nmap[l][0]:
                fail(f"env:{l}", f"kind changed {k} -> {nmap[l][0]}")
            if t != t2:
                fail(f"env:{l}", f"optional title changed: [{t}] -> [{t2}]")
            if b != b2:
                i = next((i for i, (x, y) in enumerate(zip(b, b2)) if x != y), min(len(b), len(b2)))
                fail(f"env:{l}", f"statement changed near char {i}: base ...{b[max(0, i - 40):i + 60]}... | rev ...{b2[max(0, i - 40):i + 60]}...")
        elif l in locked_envs:
            fail(f"env:{l}", "locked environment missing")

    # (c) labelled displays
    od, nd = disps(old), disps(new)
    for l, c in od.items():
        if l not in nd:
            fail(f"disp:{l}", "labelled display removed")
        elif nd[l] != c:
            i = next((i for i, (x, y) in enumerate(zip(c, nd[l])) if x != y), min(len(c), len(nd[l])))
            fail(f"disp:{l}", f"labelled display changed near char {i}: base ...{c[max(0, i - 30):i + 50]}... | rev ...{nd[l][max(0, i - 30):i + 50]}...")

    # (d) anchors (ordered) and spans (fixed strings)
    no, nn = norm(old), norm(new)
    base_pos = []
    for a in anchors:
        p = first_pos(no, a)
        if p < 0:
            fail(f"specerr:{a}", "'@anchor' of lockspans.txt not found at base (fix the list)")
        else:
            base_pos.append((p, a))
    base_order = [a for _, a in sorted(base_pos)]
    rev_pos = []
    for a in base_order:
        p = first_pos(nn, a)
        if p < 0:
            fail(f"anchor:{a}", "locked anchor missing")
        else:
            rev_pos.append((p, a))
    rev_order = [a for _, a in sorted(rev_pos)]
    present = {a for _, a in rev_pos}
    if rev_order != [a for a in base_order if a in present]:
        moved = [f"{x!r} != {y!r}" for x, y in zip(rev_order, [a for a in base_order if a in present]) if x != y][:3]
        fail("anchor:order", "locked anchors appear in a different order: " + " ; ".join(moved))
    for s in spans:
        if s not in no:
            fail(f"specerr:{s}", "span of lockspans.txt not found at base (fix the list)")
        elif s not in nn:
            fail(f"span:{s}", "locked span/constant missing")

    # (f) A6 citations
    oc, nc = a6_cites(old), set(a6_cites(new))
    oc_u = sorted(set(oc))
    for l in oc_u:
        if l not in nc:
            fail(f"a6cite:{l}", "A6 label cited by A7 at base is no longer cited")
    if rev.upper() == "WORKTREE":
        defs = set()
        for p in pathlib.Path("Manuscript/jrssb_draft").rglob("*.tex"):
            defs.update(labels(p.read_text(encoding="utf-8", errors="replace")))
    else:
        txt = git_bytes("grep", "-h", "-o", r"\\label{[^}]*}", rev, "--", "Manuscript/jrssb_draft").decode()
        defs = set(re.findall(r"\\label\{([^}]*)\}", txt))
    for l in oc_u:
        if l not in defs:
            fail(f"a6def:{l}", "A6 label cited by A7 is not defined in the source of the paper")
    bd = pathlib.Path(os.environ.get("BUILD_DIR") or pathlib.Path(os.environ.get("TMPDIR") or os.environ.get("TEMP") or tempfile.gettempdir()) / "pod6_build")
    aux = bd / "main.aux"
    aux_note = "no build aux (run build.sh); source-only check"
    if aux.exists():
        adefs = set(re.findall(r"\\newlabel\{([^}]*)\}", aux.read_text(encoding="utf-8", errors="replace")))
        aux_note = f"build aux {aux}"
        for l in oc_u:
            if l not in adefs:
                fail(f"a6def:{l}", f"A6 label cited by A7 is not defined in the build ({aux})")
        if rev.upper() == "WORKTREE" and aux.stat().st_mtime < pathlib.Path(A7).stat().st_mtime:
            aux_note += " [STALE: A7 is newer than the build; re-run build.sh]"

    print(f"base {base[:10]} vs {rev}: {len(ol_u)} labels, {len(oe)} theorem-like envs ({len(locked_envs)} locked), "
          f"{len(od)} labelled displays, {len(anchors)} anchors, {len(spans)} spans, {len(oc_u)} cited A6 labels; {aux_note}")
    for w in waivedlist:
        print(w)
    for f in fails:
        print(f)
    print("STEPSTABLE PASS" if not fails else f"STEPSTABLE FAIL ({len(fails)})")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
