#!/usr/bin/env python3
"""nots_delete_verified.py -- owner order 2026-11-24 (HQ, option 1): delete NOTS scratch copies of regenerable *.bin
files ONLY when (1) their Owls records unit is listed in crews/offload/desktop_verified.txt, (2) the unit's SHA256SUMS
has the same sha for that file, and (3) a FRESH sha256 on NOTS (taken in the same remote call, right before rm) equals it.
Fence: /scratch/fb31/SMC_Engineering_Department/runs/**/{calib,setup,data,raw}.bin only; never a path in protected.tsv
or matching the protect regexes. rm by full literal path. Every outcome is logged.

Usage: nots_delete_verified.py <tsv> [--apply]     (tsv columns: path, bytes, sha256, unit; header line skipped)
Without --apply: dry run (lists what would be checked/deleted; no ssh).
"""
import os, re, subprocess, sys, datetime

DEPT = "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
REC = f"{DEPT}/records"
CREW = f"{DEPT}/crews/nots_cleanup_20261124"
VERIFIED = f"{DEPT}/crews/offload/desktop_verified.txt"
PROTECTED = f"{CREW}/protected.tsv"
REMOVALS = f"{DEPT}/crews/home_hygiene/nots_scratch_removals.tsv"
LOG = f"{CREW}/deleted_offload.tsv"
FENCE = re.compile(r"^/scratch/fb31/SMC_Engineering_Department/runs/[A-Za-z0-9._/-]+/(calib|setup|data|raw)\.bin$")
PROTECT_RE = re.compile(r"/runs/(GB_|RG_|T5_|F1M|FREEZE_CHECK)")
SHA_RE = re.compile(r"^[0-9a-f]{64}$")


def unit_sha(unit, base):
    p = os.path.join(REC, unit, "SHA256SUMS")
    if not os.path.isfile(p):
        return None
    for line in open(p):
        parts = line.split()
        if len(parts) == 2 and os.path.basename(parts[1].lstrip("*")) == base:
            return parts[0]
    return None


def main():
    tsv, apply = sys.argv[1], "--apply" in sys.argv
    verified = {l.strip() for l in open(VERIFIED) if l.strip()}
    protected = {l.split("\t")[0] for l in open(PROTECTED)} if os.path.exists(PROTECTED) else set()
    todo, skipped = [], []
    for i, line in enumerate(open(tsv)):
        if i == 0:
            continue
        path, size, sha, unit = line.rstrip("\n").split("\t")[:4]
        why = None
        if not FENCE.match(path) or ".." in path: why = "outside fence"
        elif path in protected or PROTECT_RE.search(path): why = "protected"
        elif not SHA_RE.match(sha): why = "bad sha"
        elif unit not in verified: why = "unit not desktop-verified"
        elif unit_sha(unit, os.path.basename(path)) != sha: why = "unit SHA256SUMS differs/missing"
        if why: skipped.append((path, size, unit, why))
        else: todo.append((path, size, sha, unit))
    gb = sum(int(t[1]) for t in todo) / 1e9
    print(f"eligible {len(todo)} files {gb:.2f} GB; skipped {len(skipped)}")
    for s in skipped: print("SKIP", s[3], s[0])
    if not apply or not todo:
        return
    # one remote call: fresh sha, compare, rm by literal path (stdin: '<sha> <size> <path>' per line)
    remote = ("set -u; while read -r want size p; do "
              "[ -f \"$p\" ] || { echo \"MISSING $p\"; continue; }; "
              "got=$(nice -n 19 ionice -c3 sha256sum -- \"$p\" | cut -d' ' -f1); "
              "sz=$(stat -c %s -- \"$p\"); "
              "if [ \"$got\" = \"$want\" ] && [ \"$sz\" = \"$size\" ]; then rm -f -- \"$p\" && echo \"DELETED $p\" || echo \"RMFAIL $p\"; "
              "else echo \"MISMATCH $p $got $sz\"; fi; done")
    stdin = "".join(f"{sha} {size} {path}\n" for path, size, sha, unit in todo)
    r = subprocess.run(["timeout", "14400", "ssh", "nots", remote], input=stdin, capture_output=True, text=True)
    info = {t[0]: t for t in todo}
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    new_log = not os.path.exists(LOG)
    freed = 0
    with open(LOG, "a") as lg, open(REMOVALS, "a") as rm:
        if new_log: lg.write("utc\tresult\tpath\tbytes\tsha256\tunit\n")
        for line in r.stdout.splitlines():
            res, p = line.split(" ", 2)[:2]
            path, size, sha, unit = info.get(p, (p, "0", "", ""))
            lg.write(f"{now}\t{res}\t{path}\t{size}\t{sha}\t{unit}\n")
            if res == "DELETED":
                freed += int(size)
                rm.write(f"{now}\t1\tscratch-regenerable-bin\t{path}\t{size}\t{sha}\t{unit}\t"
                         "owner order 11-24 (HQ option 1): unit in desktop_verified.txt, NOTS fresh sha == unit SHA256SUMS\n")
    print(r.stdout[-3000:]); print("STDERR:", r.stderr[-1000:]); print(f"rc {r.returncode}; freed {freed/1e9:.2f} GB")


if __name__ == "__main__":
    main()
