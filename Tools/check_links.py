#!/usr/bin/env python3
"""check_links.py -- relative Markdown links in the live index documents must point to tracked files or folders."""
import posixpath, re, subprocess, sys
files = subprocess.run(["git", "ls-files", "-z"], capture_output=True, text=True, check=True).stdout.split("\0")[:-1]
known = set(files)
for f in files:
    while "/" in f:
        f = f.rsplit("/", 1)[0]; known.add(f)
docs = [f for f in files if f.endswith(".md") and (
    "/" not in f or re.fullmatch(r"(Docs|Theory|Sampler|Experiments|Manuscript|Tools|Archive|Lean)/README\.md", f)
    or re.fullmatch(r"Docs/[A-Za-z]+/(.*/)?README\.md", f) or f.startswith("Docs/HQ/OWLS_HANDOFF/"))]
bad = 0
for d in docs:
    for t in re.findall(r"\]\(([^)\s]+)\)", open(d, encoding="utf-8").read()):
        if re.match(r"[a-z0-9-]+://|mailto:|#", t): continue
        # Git paths and Markdown URLs use forward slashes on every host.
        p = posixpath.normpath(posixpath.join(posixpath.dirname(d), t.split("#")[0]))
        if p not in known: bad += 1; print(f"{d}: broken link {t}")
print(f"{len(docs)} documents, {bad} broken links"); sys.exit(bool(bad))
