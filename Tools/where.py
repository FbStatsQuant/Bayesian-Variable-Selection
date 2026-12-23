#!/usr/bin/env python3
"""where.py -- where did a file go in the December 2026 reorganisation?

  python3 Tools/where.py Theory_work/Dept/t1/THM1.md     print the new path of an old path (file or folder)
  python3 Tools/where.py --verify                        check every file of the tag pre-unify-2026-12-22:
                                                         it must exist at its new path in the index
Old paths in Lean comments, signed theory texts and frozen records were left as written; use this to follow them.
"""
import subprocess, sys

TAG = "88e6d501"   # main before the move; also the local tag pre-unify-2026-12-22
D = "Theory_work/Dept/"
# (old prefix, new prefix), first match wins. A prefix ending in "/" is a folder; anything else is one file.
RULES = [
    (D + "t1/", "Theory/results/thm1/"), (D + "t2/", "Theory/results/thm2/"), (D + "t3/", "Theory/results/thm3_cor2/"),
    (D + "b1/", "Theory/results/cor2g/"), (D + "cor3/", "Theory/results/cor3/"), (D + "t4/", "Theory/results/thm4/"),
    (D + "t5/evidence/", "Experiments/visit_study/"), (D + "t5/", "Theory/results/thm5/"),
    (D + "wave1_plan/", "Theory/locked_statements/"),
    *[(D + f, "Theory/dept/" + f) for f in ("BRIEF.md", "DECISIONS.md", "LOG.md", "QUEUE.md", "PROTOCOL.md")],
    ("Theory_work/FOLLOW_UPS.md", "Theory/FOLLOW_UPS.md"), ("Theory_work/PAPER_ARGUMENTS.md", "Theory/PAPER_ARGUMENTS.md"),
    ("Theory_work/Wave3/HQ_DECISIONS.md", "Docs/HQ/HQ_DECISIONS.md"),
    ("Scripts/SMC_BVS/core/", "Sampler/core/"), ("Scripts/SMC_BVS/engine_v4/", "Sampler/engine_v4/"),
    ("Scripts/SMC_BVS/tests/", "Sampler/tests/"), ("Scripts/Tools/", "Tools/"),
    ("Docs/Writing/paper_smcbvs/figures/", "Experiments/S1S2/paper_tables/figures/"),
    ("Docs/Writing/advisor_brief/scripts/build_brief_tables.R", "Experiments/S1S2/brief_tables/scripts/build_brief_tables.R"),
    ("Docs/Writing/advisor_brief/tables/", "Experiments/S1S2/brief_tables/tables/"),
    ("Docs/Writing/advisor_brief/figures/", "Experiments/S1S2/brief_tables/figures/"),
    ("Docs/Experiments/", "Docs/Engineering/"),
    ("Papers/Core_bibliography/INDEX.txt", "Docs/Literature/bibliography/INDEX.txt"),
    ("Papers/README.md", "Docs/Literature/bibliography/README.md"),
    (".github/workflows/theory-ci.yml", "Archive/.github/workflows/theory-ci.yml"),
    # stayed in place
    *[(k, k) for k in (
        ".github/", ".gitattributes", ".gitignore", "README.md", "POLICIES.md", "POLICIES_CHANGES.md", "Lean/", "Manuscript/",
        "Experiments/", "Docs/README.md", "Docs/HQ/README.md", "Docs/HQ/OWLS_HANDOFF/", "Docs/HQ/THEORY_BACKLOG.md",
        "Docs/HQ/THEORY_PROTOCOL.md", "Docs/HQ/THEORY_SCHEDULE.md", "Docs/Literature/", "Docs/Methodology/METHODOLOGY_v3.md",
        "Docs/Methodology/METHODOLOGY_v3.sha256", "Docs/Methodology/SPEC_anyXY_v2.md", "Docs/Records/DATA_INDEX.md",
        "Docs/Writing/JRSSB_STYLE/", "Docs/Writing/BRIEF.md", "Docs/Writing/DECISIONS.md", "Docs/Writing/LOG.md",
        "Docs/Writing/QUEUE.md", "Docs/Writing/README.md", "Docs/Writing/.gitignore")],
    # everything else: same path below Archive/
    ("Docs/", "Archive/Docs/"), ("Results/", "Archive/Results/"), ("Scripts/", "Archive/Scripts/"),
    ("Theory_work/", "Archive/Theory_work/"),
]


# folders that were divided: asking for the whole folder prints this note
SPLIT = {
    "Scripts/SMC_BVS": "Sampler/ (core, engine_v4, tests); the rest is in Archive/Scripts/SMC_BVS/",
    "Theory_work/Dept": "Theory/ (signed results, locked statements, department files) and Experiments/visit_study/; "
                        "the rest is in Archive/Theory_work/Dept/",
    "Docs/Writing": "Docs/Writing/ (department files); drafts are in Archive/Docs/Writing/, simulation tables in Experiments/S1S2/",
    "Docs/HQ": "Docs/HQ/ (current); the old HQ files are in Archive/Docs/HQ/",
}


def where(old):
    for a, b in RULES:
        if a.endswith("/"):
            if old.startswith(a):
                return b + old[len(a):]
            if old == a[:-1]:
                return b.rstrip("/")
        elif old == a:
            return b
    return None


# Files removed on purpose after the move (path at the move). Add a line when you delete a file.
REMOVED = {
    "Lean/SmcBvs/Dist/LemmaX/Core.lean",   # Lean revision 2026-12-22: only unused lemmas (Lean/DECISIONS.md)
    "Lean/SmcBvs/Size/Tail.lean",          # the same
    "Manuscript/jrssb_draft/main.pdf",     # owner decision 2026-12-23: out-of-date build; the source stays
}


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True, check=True).stdout


def main():
    if len(sys.argv) != 2 or sys.argv[1] in ("-h", "--help"):
        print(__doc__); return 2
    if sys.argv[1] != "--verify":
        old = sys.argv[1][2:] if sys.argv[1].startswith("./") else sys.argv[1]
        new = SPLIT.get(old.rstrip("/")) or where(old)
        print(new or "unknown path"); return 0 if new else 1
    now = {}
    for l in git("ls-files", "-s", "-z").split("\0"):
        if l:
            meta, p = l.split("\t", 1); now[p] = meta.split()[1]
    lost, changed, gone, n = [], [], [], 0
    for l in git("ls-tree", "-r", "-z", TAG).split("\0"):
        if l:
            meta, p = l.split("\t", 1); n += 1; q = where(p)
            if q in REMOVED and q not in now: gone.append(q)
            elif q not in now: lost.append((p, q))
            elif now[q] != meta.split()[2]: changed.append((p, q))
    print(f"{n} files at {TAG}: {n-len(lost)-len(changed)-len(gone)} identical, {len(changed)} edited, {len(gone)} removed on purpose, {len(lost)} missing")
    for p, q in changed: print("  edited ", q)
    for p, q in lost: print("  MISSING", p, "->", q)
    return 1 if lost else 0


if __name__ == "__main__":
    sys.exit(main())
