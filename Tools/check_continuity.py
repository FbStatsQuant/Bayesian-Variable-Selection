#!/usr/bin/env python3
"""Read-only succession checks. Run from the repository root. No network or T3 calls."""
import argparse
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

BRIEF = Path("Docs/HQ/README.md")
GUIDE = Path("Docs/HQ/Succession/README.md")
ROSTER = Path("_local/hq/CURRENT.md")
ROLES = ("Theory", "Lean", "Writing", "Engineering")
PRIVATE = {
    "thread or schedule": r"t3-thread:|mcp:(?:launch:)?[0-9a-f]{6}|(?:scheduled|delegated)-task:",
    "machine path": r"[a-z]:[\\/]users[\\/]|/(?:Users|home)/[^/\s]+/",
    "address": r"[\w.+-]+@[\w.-]+\.[a-z]{2,}",
    "credential": r"begin [a-z ]*private key|(?:password|token|api[_-]?key|secret)\s*[:=]\s*\S",
}


def git(*args):
    return subprocess.check_output(["git", "--no-optional-locks", *args], encoding="utf-8").strip()


def issues(public_only):
    if git("ls-files", "--", "_local/") or subprocess.run(
        ["git", "check-ignore", "--quiet", "--no-index", "--", ROSTER.as_posix()]
    ).returncode:
        yield "Keep the private roster ignored and all of _local untracked."
    for doc in (BRIEF, GUIDE):
        for n, line in enumerate(doc.read_text(encoding="utf-8").splitlines(), 1):
            for label, pattern in PRIVATE.items():
                if re.search(pattern, line, re.I):
                    yield f"{doc}:{n} possible {label} (value withheld)"

    brief = BRIEF.read_text(encoding="utf-8")
    for role in ROLES:
        if brief.count(f"| {role} |") != 1:
            yield f"Expected one current row for {role}."
    reviewed = re.search(r"Reviewed through `([a-f0-9]{40})`", brief)
    if not reviewed:
        yield "Missing reviewed commit in HQ brief."
    else:
        base = reviewed[1]
        if subprocess.run(["git", "merge-base", "--is-ancestor", base, "HEAD"]).returncode:
            yield "Reviewed commit unreachable. Check history depth and branch before transfer."
        else:
            print("Commits since review:", git("rev-list", "--count", base + "..HEAD"))
    last = git("log", "-1", "--format=%H", "--", BRIEF.as_posix())
    if last and git("log", "-1", "--format=%H", last + "..HEAD", "--", "Docs/HQ/HQ_DECISIONS.md"):
        yield "HQ decisions changed after the brief. Reconcile them before proceeding."
    if public_only:
        return

    if last and date.fromisoformat(git("show", "-s", "--format=%cs", last)) < date.today() - timedelta(days=14):
        print("Review the brief for changes since its last update (over two weeks ago).")
    if git("branch", "--show-current") != "main" or git("status", "--porcelain"):
        yield "HQ checkout is off main or dirty. Preserve work and reconcile first."
    if not ROSTER.is_file():
        yield "Private roster absent. Reconstruct from T3 before dispatch."
        return

    local = {}
    for entry in git("worktree", "list", "--porcelain", "-z").split("\0\0"):
        fields = dict(row.split(" ", 1) for row in entry.split("\0") if " " in row)
        if "branch" in fields:
            local[fields["branch"].removeprefix("refs/heads/")] = (fields["HEAD"], Path(fields["worktree"]))
    active = ROSTER.read_text(encoding="utf-8").split("## Transfer log", 1)[0]
    rows = re.findall(r"^- (\S+) at ([a-f0-9]{40}) in (.+)$", active, re.M)
    branches = [b for b, _, _ in rows]
    if len(rows) != 5 or branches.count("main") != 1:
        yield "Expected HQ and four manager checkouts in the private roster."
    for role in ROLES:
        if sum(b.startswith(f"dept/{role.lower()}-") for b in branches) != 1:
            yield f"Missing or duplicate appointment for {role}."
    for branch, sha, path in rows:
        if local.get(branch) != (sha, Path(path)) or not Path(path).is_dir():
            yield f"Reconcile the recorded checkout for {branch}."
    extra = sum(b.startswith("dept/") and b not in branches for b in local)
    if extra:
        print(f"Inspect {extra} additional department worktrees before reassignment. Preserve them.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ci", action="store_true", help="Only check the shared records.")
    errors = list(issues(parser.parse_args().ci))
    for error in errors:
        print("CHECK:", error)
    if errors:
        raise SystemExit(1)
    print("Handoff files passed. Confirm live assignments and schedules separately in T3.")
