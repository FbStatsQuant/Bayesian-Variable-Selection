#!/usr/bin/env python3
"""SMC-BVS Lean length ledger (proof-shortening campaign, 2026-12-08).

Counts the lines of the Lean files each main theorem depends on: the transitive closure of `SmcBvs.*` imports of
the module that proves the main (Mathlib excluded). Lines are counted raw and as "code" lines (comments, doc
comments and blank lines removed; Lean block comments nest).

Usage (from anywhere; python3 >= 3.8, stdlib only):
  Lean/scripts/lean_length.py                      # working tree, markdown ledger on stdout
  Lean/scripts/lean_length.py --ref lean-thm2-original   # read the files from a git ref instead
  Lean/scripts/lean_length.py --modules            # per-module table (lines, code, imports, which mains use it)
  Lean/scripts/lean_length.py --decls              # declaration inventory (TSV: module, line, kind, name, lines, code)
  Lean/scripts/lean_length.py --graph              # module import graph (SmcBvs edges only)
  Lean/scripts/lean_length.py --compare REF        # ledger of the working tree next to REF, with the delta

`Thm 1` = union of the closures of thm_th_dist, thm_th_dist_window, thm_th_dist_density,
thm_th_dist_window_density; `Thm 2` = union of thm_th_select and cor_fixed_effects. A main is found by its
`theorem <name>` declaration anywhere under SmcBvs/ (mains may move between files on the short branches).
"""
import argparse
import os
import re
import subprocess
import sys

MAINS = ["thm_th_dist", "thm_th_dist_window", "thm_th_dist_density", "thm_th_dist_window_density",
         "thm_th_select", "cor_fixed_effects"]
THEOREMS = {"Thm 1 (+ Cor 2(i))": MAINS[:4], "Thm 2 (+ Cor 1)": MAINS[4:]}

LEAN_ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))


# ---------------------------------------------------------------- file access (working tree or git ref)
class Source:
    def __init__(self, ref=None):
        self.ref = ref
        if ref:
            top = subprocess.run(["git", "-C", LEAN_ROOT, "rev-parse", "--show-toplevel"], capture_output=True,
                                 text=True, check=True).stdout.strip()
            self.top = top
            self.prefix = os.path.relpath(LEAN_ROOT, top).replace(os.sep, "/")
            out = subprocess.run(["git", "-C", top, "ls-tree", "-r", "--name-only", ref, "--", self.prefix],
                                 capture_output=True, text=True, check=True).stdout.split()
            self.paths = sorted(p[len(self.prefix) + 1:] for p in out)
        else:
            self.paths = []
            for d, _, fs in os.walk(os.path.join(LEAN_ROOT, "SmcBvs")):
                for f in fs:
                    self.paths.append(os.path.relpath(os.path.join(d, f), LEAN_ROOT).replace(os.sep, "/"))
            if os.path.exists(os.path.join(LEAN_ROOT, "SmcBvs.lean")):
                self.paths.append("SmcBvs.lean")
            self.paths.sort()

    def read(self, rel):
        if self.ref:
            return subprocess.run(["git", "-C", self.top, "show", f"{self.ref}:{self.prefix}/{rel}"],
                                  capture_output=True, check=True).stdout.decode("utf-8")
        with open(os.path.join(LEAN_ROOT, rel), encoding="utf-8") as fh:
            return fh.read()


def mod_of(rel):
    return rel[:-5].replace("/", ".")


def rel_of(mod):
    return mod.replace(".", "/") + ".lean"


# ---------------------------------------------------------------- comment stripping
def code_mask(text):
    """Return, per line, True if the line has a non-blank character outside comments (block comments nest)."""
    out, depth, in_str, line_has = [], 0, False, False
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c == "\n":
            out.append(line_has)
            line_has = False
            i += 1
            continue
        if depth > 0:
            if text.startswith("/-", i):
                depth += 1; i += 2; continue
            if text.startswith("-/", i):
                depth -= 1; i += 2; continue
            i += 1
            continue
        if in_str:
            line_has = True
            if c == "\\":
                i += 2; continue
            if c == '"':
                in_str = False
            i += 1
            continue
        if text.startswith("/-", i):
            depth = 1; i += 2; continue
        if text.startswith("--", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
            continue
        if c == '"':
            in_str = True; line_has = True; i += 1; continue
        if c == "'" and i + 2 < n and text[i + 2] == "'":   # char literal such as '"'
            line_has = True; i += 3; continue
        if not c.isspace():
            line_has = True
        i += 1
    if text and not text.endswith("\n"):
        out.append(line_has)
    return out


def count(text):
    lines = text.count("\n") + (0 if text.endswith("\n") or not text else 1)
    return lines, sum(code_mask(text))


# ---------------------------------------------------------------- modules
IMPORT_RE = re.compile(r"^import\s+(\S+)", re.M)


class Library:
    def __init__(self, src):
        self.src = src
        self.text, self.imports, self.lines, self.code = {}, {}, {}, {}
        for rel in src.paths:
            if not rel.endswith(".lean") or rel.startswith("archive/"):
                continue
            m = mod_of(rel)
            t = src.read(rel)
            self.text[m] = t
            self.imports[m] = [i for i in IMPORT_RE.findall(t) if i == "SmcBvs" or i.startswith("SmcBvs.")]
            self.lines[m], self.code[m] = count(t)
        self.main_mod = {}
        for name in MAINS:
            pat = re.compile(r"^\s*(?:(?:private|protected|nonrec)\s+)*theorem\s+(?:SmcBvs\.)?" + re.escape(name)
                             + r"(?:\s|$)", re.M)
            hits = [m for m, t in self.text.items() if pat.search(t)]
            if len(hits) > 1:
                sys.exit(f"lean_length: main {name}: expected one defining module, found {hits}")
            self.main_mod[name] = hits[0] if hits else None   # absent at this ref (e.g. Thm 2 at lean-thm1-original)

    def closure(self, mod):
        seen, todo = set(), [mod]
        while todo:
            m = todo.pop()
            if m in seen or m not in self.text:
                continue
            seen.add(m)
            todo.extend(self.imports[m])
        return seen

    def main_closure(self, name):
        return self.closure(self.main_mod[name]) if self.main_mod[name] else set()

    def total(self, mods):
        return sum(self.lines[m] for m in mods), sum(self.code[m] for m in mods)


# ---------------------------------------------------------------- declarations
DECL_RE = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|nonrec|unsafe|partial|scoped)\s+)*"
                     r"(theorem|lemma|def|abbrev|structure|class|instance|inductive|opaque|example)\b\s*([^\s:({\[]*)")
# paper references quoted in a declaration's doc comment (THM1.md / THM2.md labels, PROOF.md / X.md sections, ...)
REF_RE = re.compile(r"(?:THM[12]\.md|PROOF\.md|X\.md|BRIDGE|LOCK|W3-DIST|COR2G\.md)(?:\s*(?:v[0-9.]+)?\s*(?:§\s*[0-9A-Z][\w.]*"
                    r"(?:[–-][0-9][\w.]*)?|[A-Z]\.[0-9]+(?:\.[0-9]+)*|L-[\wΔ′]+|Step\s*[0-9]+|Lemma\s+[\w.]+))?"
                    r"|L-[A-ZΔ][\wΔ′()]*|Lemma\s+[A-Z][\w.′]*|§A\.[0-9.]+|[a-z]{1,3}:[a-z][\w-]+")
BOUNDARY_RE = re.compile(r"^(namespace|end|section|open|variable|universe|set_option|#|noncomputable section|"
                         r"attribute|local notation|notation|scoped|macro|syntax|elab)\b")


def decls(lib):
    rows = []
    for m in sorted(lib.text):
        lines = lib.text[m].split("\n")
        mask = code_mask(lib.text[m])
        mask += [False] * (len(lines) - len(mask))
        ns = []
        starts = []          # (decl line idx, kind, full name, doc start idx)
        bounds = set()
        doc_start = None     # first line of a doc comment / attribute block directly above a declaration
        for i, ln in enumerate(lines):
            s = ln.strip()
            if doc_start is None and (ln.startswith("/--") or (ln.startswith("@[") and not DECL_RE.match(ln))):
                doc_start = i
            if not ln[:1].isspace():
                mm = DECL_RE.match(ln)
                if mm and mask[i]:
                    kind, nm = mm.group(1), mm.group(2) or "(anonymous)"
                    full = ".".join(ns + [nm]) if nm and not nm.startswith("_root_.") else nm
                    ds = doc_start if doc_start is not None and doc_start <= i else i
                    starts.append((i, kind, full, ds))
                    doc_start = None
                    continue
                b = BOUNDARY_RE.match(ln)
                if b and mask[i]:
                    bounds.add(i)
                    w = ln.split()
                    if w[0] == "namespace" and len(w) > 1:
                        ns.extend(w[1].split("."))
                    elif w[0] == "end" and len(w) > 1 and ns:
                        k = len(w[1].split("."))
                        if ns[-k:] == w[1].split("."):
                            del ns[-k:]
                    doc_start = None
        cut = sorted(set(x[3] for x in starts) | bounds | {len(lines)})
        for (i, kind, full, ds) in starts:
            end = min(c for c in cut if c > i)
            while end - 1 > i and not lines[end - 1].strip():
                end -= 1
            n_all = end - ds
            n_code = sum(mask[ds:end])
            refs = sorted(set(r.strip(" .,;:") for r in REF_RE.findall(chr(10).join(lines[ds:i + 1]))))
            rows.append((m, i + 1, kind, full, n_all, n_code, "; ".join(refs)))
    return rows


# ---------------------------------------------------------------- reports
def ledger(lib, label):
    out = [f"### Lean length ledger: {label}", "",
           "| main | defining module | modules in closure | lines | code lines |", "|---|---|---:|---:|---:|"]
    for name in MAINS:
        c = lib.main_closure(name)
        t, k = lib.total(c)
        out.append(f"| `{name}` | `{lib.main_mod[name] or '(absent)'}` | {len(c)} | {t} | {k} |")
    out += ["", "| theorem (union of its mains' closures) | modules | lines | code lines |", "|---|---:|---:|---:|"]
    clos = {}
    for th, ms in THEOREMS.items():
        c = set().union(*(lib.main_closure(x) for x in ms))
        clos[th] = c
        t, k = lib.total(c)
        out.append(f"| {th} | {len(c)} | {t} | {k} |")
    a, b = clos.values()
    for lab, c in (("shared by Thm 1 and Thm 2", a & b), ("Thm 1 only", a - b), ("Thm 2 only", b - a),
                   ("all six mains", a | b),
                   ("library modules not under any main", set(lib.text) - (a | b) - {"SmcBvs"})):
        t, k = lib.total(c)
        out.append(f"| {lab} | {len(c)} | {t} | {k} |")
    t, k = lib.total(set(lib.text))
    out.append(f"| whole library (SmcBvs/ + SmcBvs.lean) | {len(lib.text)} | {t} | {k} |")
    return "\n".join(out)


def modules_table(lib):
    users = {m: [] for m in lib.text}
    for name in MAINS:
        for m in lib.main_closure(name):
            users[m].append(name)
    tag = lambda u: ("T1+T2" if any(x in MAINS[:4] for x in u) and any(x in MAINS[4:] for x in u)
                     else "T1" if any(x in MAINS[:4] for x in u) else "T2" if u else "-")
    rev = {m: sorted(k for k in lib.text if m in lib.imports[k]) for m in lib.text}
    short = lambda xs: " ".join(x.replace("SmcBvs.", "") for x in xs)
    out = ["module\tlines\tcode\tused_by\tn_mains\timports(SmcBvs)\timported_by"]
    for m in sorted(lib.text):
        out.append(f"{m}\t{lib.lines[m]}\t{lib.code[m]}\t{tag(users[m])}\t{len(users[m])}\t"
                   f"{short(lib.imports[m])}\t{short(rev[m])}")
    return "\n".join(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--ref")
    ap.add_argument("--modules", action="store_true")
    ap.add_argument("--decls", action="store_true")
    ap.add_argument("--graph", action="store_true")
    ap.add_argument("--compare")
    a = ap.parse_args()
    lib = Library(Source(a.ref))
    if a.modules:
        print(modules_table(lib)); return
    if a.decls:
        print("module\tline\tkind\tname\tlines\tcode")
        for r in decls(lib):
            print("\t".join(str(x) for x in r))
        return
    if a.graph:
        for m in sorted(lib.text):
            for i in lib.imports[m]:
                print(f"{m} -> {i}")
        return
    print(ledger(lib, a.ref or "working tree"))
    if a.compare:
        base = Library(Source(a.compare))
        print()
        print(f"### delta: working tree minus {a.compare} (code lines; negative = shorter)")
        print()
        print("| scope | base code | now code | delta |")
        print("|---|---:|---:|---:|")
        for lab, ms in list(THEOREMS.items()) + [("all six mains", MAINS)]:
            c0 = set().union(*(base.main_closure(x) for x in ms))
            c1 = set().union(*(lib.main_closure(x) for x in ms))
            k0, k1 = base.total(c0)[1], lib.total(c1)[1]
            print(f"| {lab} | {k0} | {k1} | {k1 - k0:+d} |")


if __name__ == "__main__":
    main()
