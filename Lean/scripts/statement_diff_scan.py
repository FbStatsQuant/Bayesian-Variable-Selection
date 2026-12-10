#!/usr/bin/env python3
"""Statement-diff scan (P1B-THM12): which shared declarations did the pod
delete, move or RE-SIGN, and which of them does a live consumer use?

A name scan cannot see a re-signed declaration (same name, new statement).
This scan compares, for every declaration in the pod-side files, the
statement text on BASE (main) against HEAD, and then looks for uses in the
consumer directories.

  python Lean/scripts/statement_diff_scan.py BASE_REF HEAD_REF \
      [--consumer REF:DIR ...] [--pod DIR ...] [--all]

Defaults: consumers = HEAD:{Cor3,Cor2G,Cor2,ThmM,Thm4,Thm5}. Compared files = Lean/SmcBvs/** outside those
directories.  With `--pod DIR` (repeatable) the compared files are those under Lean/SmcBvs/DIR/ instead,
and DIR is dropped from the default consumers (e.g. `--pod Thm4` scans a Thm 4 trim against the other
consumer directories, Thm5 among them). theorem/lemma: the text up to the first `:=` is compared;
def/abbrev/structure/class/inductive/instance: the whole declaration
(a changed body changes what a consumer unfolds).  `variable` lines in
scope are part of the compared text.  Whitespace and comments are ignored.

MEANING = the compared text is unchanged but mentions (resolved by namespace
or a file-level `open`) a def/structure that is CHANGED or MEANING, i.e. the
`ldes_window` / `DesConclusions` situation.

Output: one block per declaration that is DELETED / MOVED / CHANGED / MEANING and has
at least one consumer hit (with --all: also those with no hit).  A hit is a
word-bounded occurrence of the last name component (or, for a structure,
of `.field` for one of its BASE fields) in comment-stripped consumer code.
Short generic names give false positives; read the hit lines.
Exit status 0 always; the count line at the end is the result.
"""
import re
import subprocess
import sys

CONSUMER_DIRS = ["Cor3", "Cor2G", "Cor2", "ThmM", "Thm4", "Thm5"]
KW = r"theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom"
DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*"
    r"(?:(?:private|protected|noncomputable|unsafe|partial|nonrec|scoped|local)\s+)*"
    r"(" + KW + r")\s+([^\s:({\[⦃]+)")
BREAK = re.compile(r"^(namespace|end|section|open|variable|universe|set_option|"
                   r"attribute|@\[|/--|/-!|#|omit|include|macro|syntax|notation|"
                   r"local notation|scoped notation|mutual)\b|^/-")


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True,
                          encoding="utf-8", errors="replace").stdout


def strip_comments(s):
    out, i, depth, n = [], 0, 0, len(s)
    while i < n:
        if s.startswith("/-", i):
            depth += 1
            i += 2
        elif depth and s.startswith("-/", i):
            depth -= 1
            i += 2
        elif depth:
            if s[i] == "\n":
                out.append("\n")
            i += 1
        elif s.startswith("--", i):
            j = s.find("\n", i)
            i = n if j < 0 else j
        else:
            out.append(s[i])
            i += 1
    return "".join(out)


def norm(s):
    return re.sub(r"\s+", " ", s).strip()


def parse(text):
    """-> dict qualified name -> (kind, compared text, fields)"""
    lines = strip_comments(text).split("\n")
    stack, variables, decls = [], [], {}
    opens = set(re.findall(r"[A-Za-z_][A-Za-z0-9_.]*",
                           " ".join(re.findall(r"^\s*open\s+(.*)$", "\n".join(lines), re.M))))
    i, n = 0, len(lines)
    while i < n:
        ln = lines[i]
        m = re.match(r"^namespace\s+(\S+)", ln)
        if m:
            stack.append(("ns", m.group(1), len(variables)))
            i += 1
            continue
        m = re.match(r"^(?:noncomputable\s+)?section\b\s*(\S*)", ln)
        if m:
            stack.append(("sec", m.group(1), len(variables)))
            i += 1
            continue
        if re.match(r"^end\b", ln):
            if stack:
                _, _, nv = stack.pop()
                del variables[nv:]
            i += 1
            continue
        if re.match(r"^variable\b", ln):
            j = i + 1
            while j < n and (lines[j].startswith(" ") and lines[j].strip()):
                j += 1
            variables.append(norm(" ".join(lines[i:j])))
            i = j
            continue
        m = DECL.match(ln)
        if not m:
            i += 1
            continue
        kind, name = m.group(1), m.group(2)
        j = i + 1
        while j < n and not (DECL.match(lines[j]) or BREAK.match(lines[j])):
            j += 1
        body = "\n".join(lines[i:j])
        if kind in ("theorem", "lemma"):
            k = body.find(":=")
            cmp_text = body if k < 0 else body[:k]
        else:
            cmp_text = body
        fields = []
        if kind in ("structure", "class"):
            fields = re.findall(r"^\s+([A-Za-z_][A-Za-z0-9_']*)\s*:", body, re.M)
        if name.startswith("_root_."):
            q = name[len("_root_."):]
        else:
            q = ".".join([s[1] for s in stack if s[0] == "ns"] + [name])
        if kind == "instance" and (name.startswith(":") or not name):
            i = j
            continue
        decls[q] = (kind, norm(" | ".join(variables) + " || " + cmp_text), fields, opens)
        i = j
    return decls


def tree(ref, pred):
    out = {}
    for f in git("ls-tree", "-r", "--name-only", ref, "--", "Lean/SmcBvs").split("\n"):
        if f.endswith(".lean") and pred(f):
            out[f] = git("show", f"{ref}:{f}")
    return out


def is_consumer(f):
    parts = f.split("/")
    return len(parts) > 2 and parts[2] in CONSUMER_DIRS


def main():
    args = sys.argv[1:]
    show_all = "--all" in args
    args = [a for a in args if a != "--all"]
    cons, pods = [], []
    while "--pod" in args:
        k = args.index("--pod")
        pods.append(args[k + 1].strip("/"))
        del args[k:k + 2]
    while "--consumer" in args:
        k = args.index("--consumer")
        cons.append(args[k + 1])
        del args[k:k + 2]
    base, head = args[0], args[1]
    if not cons:
        cons = [f"{head}:{d}" for d in CONSUMER_DIRS if d not in pods]
    if pods:
        def compared(f):
            return any(f.startswith(f"Lean/SmcBvs/{d}/") for d in pods)
        print("POD " + " ".join(pods))
    else:
        def compared(f):
            return not is_consumer(f)
    print(f"BASE {base} = {git('rev-parse', base).strip()}")
    print(f"HEAD {head} = {git('rev-parse', head).strip()}")

    def collect(ref):
        d = {}
        for f, t in tree(ref, compared).items():
            for q, v in parse(t).items():
                d[q] = (f,) + v
        return d

    B, H = collect(base), collect(head)
    ctext = {}
    for c in cons:
        ref, d = c.split(":")
        print(f"CONSUMER {c} @ {git('rev-parse', ref).strip()}")
        for f, t in tree(ref, lambda f, d=d: f.startswith(f"Lean/SmcBvs/{d}/")).items():
            ctext[f"{ref}:{f}"] = strip_comments(t).split("\n")

    def hits(pat):
        rx = re.compile(pat)
        out = []
        for f, ls in ctext.items():
            for k, l in enumerate(ls, 1):
                if rx.search(l):
                    out.append(f"    {f}:{k}: {l.strip()[:150]}")
        return out

    counts = {"DELETED": 0, "MOVED": 0, "CHANGED": 0}
    live = {"DELETED": 0, "MOVED": 0, "CHANGED": 0}
    for q in sorted(B):
        f, kind, txt, fields, _ = B[q]
        if q not in H:
            status = "DELETED"
        elif H[q][2] != txt:
            status = "CHANGED" + (" +MOVED" if H[q][0] != f else "")
        elif H[q][0] != f:
            status = "MOVED"
        else:
            continue
        key = status.split()[0]
        counts[key] += 1
        last = q.split(".")[-1]
        pat = r"(?<![A-Za-z0-9_'!?])" + re.escape(last) + r"(?![A-Za-z0-9_'!?])"
        hs = hits(pat)
        if fields and key != "MOVED":
            newf = set(H[q][3]) if q in H else set()
            for fl in fields:
                if fl in newf and key == "CHANGED" and False:
                    continue
                hs += hits(r"\." + re.escape(fl) + r"(?![A-Za-z0-9_'!?])")
        if hs:
            live[key] += 1
        if hs or show_all:
            where = f if q not in H or H[q][0] == f else f"{f} -> {H[q][0]}"
            print(f"\n{status} [{kind}] {q}   ({where})   consumer hits: {len(hs)}")
            for h in hs[:12]:
                print(h)
            if len(hs) > 12:
                print(f"    ... {len(hs) - 12} more")

    # MEANING: text unchanged, but the compared text mentions a def/structure
    # whose own text changed (transitively through defs/structures).
    DEFK = ("def", "abbrev", "structure", "class", "inductive", "instance", "opaque")
    flagged = {q: "CHANGED" for q in B if q in H and H[q][2] != B[q][2]}
    seeds = {q for q in flagged if H[q][1] in DEFK}
    via = {}

    def mentions(q, d):
        """does declaration q (at HEAD) mention the def d?"""
        txt, opens = H[q][2], H[q][4]
        dns, last = d.rsplit(".", 1)
        qns = q.rsplit(".", 1)[0] if "." in q else ""
        for m in re.finditer(r"(?<![A-Za-z0-9_'!?.])((?:[A-Za-z_][A-Za-z0-9_]*\.)*)"
                             + re.escape(last) + r"(?![A-Za-z0-9_'!?])", txt):
            qual = m.group(1).rstrip(".")
            if qual:
                if d == qual + "." + last or d.endswith("." + qual + "." + last):
                    return True
                continue
            if qns == dns or qns.startswith(dns + "."):
                return True
            if any(dns == o or dns.endswith("." + o) for o in opens):
                return True
        return False

    grew = True
    while grew:
        grew = False
        for q in H:
            if q in flagged or q not in B:
                continue
            for d in seeds:
                if d != q and mentions(q, d):
                    flagged[q] = "MEANING"
                    via[q] = d
                    if H[q][1] in DEFK:
                        seeds.add(q)
                    grew = True
                    break
    nm = nl = 0
    for q in sorted(q for q in flagged if flagged[q] == "MEANING"):
        nm += 1
        last = q.split(".")[-1]
        hs = hits(r"(?<![A-Za-z0-9_'!?])" + re.escape(last) + r"(?![A-Za-z0-9_'!?])")
        if hs:
            nl += 1
        if hs or show_all:
            print(f"\nMEANING [{H[q][1]}] {q}   ({H[q][0]})   via {via[q]}   consumer hits: {len(hs)}")
            for h in hs[:12]:
                print(h)
            if len(hs) > 12:
                print(f"    ... {len(hs) - 12} more")
    counts["MEANING"], live["MEANING"] = nm, nl

    print("\nSUMMARY " + "  ".join(
        f"{k}: {counts[k]} ({live[k]} with consumer hits)" for k in counts))


if __name__ == "__main__":
    main()
