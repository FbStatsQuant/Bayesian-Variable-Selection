"""Byte-identity check for locked files, with HQ-approved one-off exceptions.

Usage: python approved_hunks.py <sbase> <rev|WORKTREE> <path>...
For each path: REV content must equal sbase content, except that every approved hunk for that path
(approved_hunks.txt: path<TAB>old<TAB>new, one per line, '#' comments) is applied to the sbase content
first; each approved `old` must occur exactly once at sbase. Directories are expanded with git ls-tree.
Exit 1 on any difference.
"""
import os
import subprocess
import sys

here = os.path.dirname(os.path.abspath(__file__))
sbase, rev, paths = sys.argv[1], sys.argv[2], sys.argv[3:]


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, check=False).stdout


def show(commit, path):
    r = subprocess.run(["git", "show", f"{commit}:{path}"], capture_output=True)
    return r.stdout if r.returncode == 0 else None


approved = {}
with open(os.path.join(here, "approved_hunks.txt"), encoding="utf-8") as fh:
    for line in fh:
        line = line.rstrip("\n")
        if not line or line.startswith("#"):
            continue
        p, old, new = line.split("\t")
        approved.setdefault(p, []).append((old.encode(), new.encode()))

files = set()
for p in paths:
    files.update(git("ls-tree", "-r", "--name-only", sbase, "--", p).decode().split())
    if rev == "WORKTREE":
        files.update(git("ls-files", "-co", "--exclude-standard", "--", p).decode().split())
    else:
        files.update(git("ls-tree", "-r", "--name-only", rev, "--", p).decode().split())

fail = 0
for f in sorted(files):
    b = show(sbase, f)
    if rev == "WORKTREE":
        cur = open(f, "rb").read() if os.path.isfile(f) else None
    else:
        cur = show(rev, f)
    exp = b
    tag = ""
    for old, new in approved.get(f, []):
        if exp is not None and exp.count(old) == 0 and exp.count(new) == 1:
            continue  # already merged into main: nothing left to allow
        if exp is None or exp.count(old) != 1:
            print(f"    FAIL     {f}: approved hunk anchor not found exactly once at merge-base")
            fail = 1
            continue
        exp = exp.replace(old, new)
        tag = " (approved hunk applied)"
    if cur != exp:
        print(f"    FAIL     {f} differs from merge-base{tag}")
        fail = 1
    elif tag:
        print(f"    ok       {f}{tag}")
sys.exit(fail)
