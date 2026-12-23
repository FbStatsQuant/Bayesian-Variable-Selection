#!/usr/bin/env python3
"""budget.py -- the cap of PROTOCOL.md section 3.8. Used by submit.sh; standard library only (Python 3.6 or later).

  budget.py status --root ROOT
  budget.py check  --root ROOT --list FILE --tasks N --threads T --seconds S --max-running M --new-gb G [--explained 1]
  budget.py idle   --root ROOT        exit code 0 only if no task of the study is queued or running

Rule: spent + reserved for tasks queued or running + 5 + the new wave <= 100 billed core-hours, where
  spent     allocated threads x elapsed time of the finished tasks (sacct), over the jobs in ROOT/ledger.tsv
  reserved  allocated threads x time limit of every task in the ledger that has not finished
  new wave  tasks x threads x time limit
A running task is reserved at its full limit and not also counted as spent. A job that sacct does not know is taken as
wholly unfinished. Also: at most 150 tasks in all, 50 of ours at once, 600 of the account, 5 GB.
Slurm's accounts are searched by the names of our jobs, so a job that is missing in the ledger (lost or damaged file) is
found, and nothing more is submitted until the ledger is repaired.
Stop rule: more than 5% of the finished tasks failed for technical reasons. --explained 1 passes it, once the cause is known.
"""
import argparse
import csv
import os
import subprocess
import sys

CAP_H, RERUN_H, MAX_TASKS, MAX_AT_ONCE, MAX_ACCOUNT, MAX_GB = 100.0, 5.0, 150, 50, 600, 5.0
MAX_FAILED = 0.05
KINDS = ("build", "data", "ref", "fit", "score")
FINISHED = {"COMPLETED", "FAILED", "TIMEOUT", "CANCELLED", "OUT_OF_MEMORY", "NODE_FAIL", "PREEMPTED", "BOOT_FAIL", "DEADLINE", "REVOKED"}


def run(cmd):
    env = dict(os.environ, SLURM_BITSTR_LEN="0")       # never shorten 123_[1-3,8,...]
    r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True, env=env)
    if r.returncode:
        sys.exit("REFUSED: %s failed: %s" % (cmd[0], r.stderr.strip()))
    return [line for line in r.stdout.splitlines() if line.strip()]


def task_numbers(jobid):
    """'123_7' -> {7}; '123_[1-3,8%10]' -> {1,2,3,8}: tasks that never started are one line in sacct."""
    part = jobid.split("_", 1)[1].strip("[]").split("%")[0]
    out = set()
    for piece in part.split(","):
        lo, _, hi = piece.partition("-")
        out.update(range(int(lo), int(hi or lo) + 1))
    return out


def ledger(root):
    path = os.path.join(root, "ledger.tsv")
    if not os.path.exists(path):
        return []
    with open(path) as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    for r in rows:
        for k in ("tasks", "threads", "seconds", "max_running"):
            r[k] = int(r[k])
        r["done"] = set()
        r["spent_h"] = 0.0
        r["states"] = {}
    return rows


def add_accounts(jobs):
    """Fill in spent hours and finished tasks from sacct. Returns the ids of our jobs that the ledger does not have."""
    by_id = {j["jobid"]: j for j in jobs}
    unknown = set()
    lines = run(["sacct", "-n", "-P", "-X", "-D", "-u", os.environ["USER"], "-S", "2026-12-01",
                 "--name=" + ",".join("exv311_" + k for k in KINDS), "-o", "JobID,AllocCPUS,ElapsedRaw,State"])
    for line in lines:
        jobid, cpus, elapsed, state = line.split("|")[:4]
        j = by_id.get(jobid.split("_")[0])
        state = state.split()[0]                       # "CANCELLED by 123"
        if j is None:
            unknown.add(jobid.split("_")[0])
        if j is None or "_" not in jobid or state not in FINISHED:
            continue
        tasks = task_numbers(jobid)
        j["done"] |= tasks & set(range(1, j["tasks"] + 1))
        j["spent_h"] += int(cpus or 0) * int(elapsed or 0) / 3600.0
        j["states"][state] = j["states"].get(state, 0) + len(tasks)
    return sorted(unknown)


def rows_of(path):
    """The units of a list, without the number of the task."""
    if path == "-" or not os.path.exists(path):
        return set()
    with open(path) as f:
        return {line.rstrip("\n").split("\t", 1)[1] for line in f.readlines()[1:] if "\t" in line}


def folder_gb(root):
    total = 0
    for base, _, files in os.walk(root):
        for f in files:
            p = os.path.join(base, f)
            if os.path.exists(p):
                total += os.path.getsize(p)
    return total / 1e9


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["status", "check", "idle"])
    ap.add_argument("--root", required=True)
    ap.add_argument("--list", default="-")
    ap.add_argument("--kind", default="")
    for name in ("tasks", "threads", "seconds", "max-running"):
        ap.add_argument("--" + name, type=int, default=0)
    ap.add_argument("--new-gb", type=float, default=0.0)
    ap.add_argument("--explained", type=int, default=0)
    a = ap.parse_args()

    jobs = ledger(a.root)
    unknown = add_accounts(jobs)
    spent = sum(j["spent_h"] for j in jobs)
    reserved = at_once = 0.0
    for j in jobs:
        j["left"] = j["tasks"] - len(j["done"])
        reserved += j["left"] * j["threads"] * j["seconds"] / 3600.0
        at_once += min(j["left"], j["max_running"])
        print("  job %s %-28s %3d tasks, %3d unfinished, spent %.3f core-h, states %s" %
              (j["jobid"], j["kind"] + " " + os.path.basename(j["list"]), j["tasks"], j["left"], j["spent_h"], j["states"] or "-"))
    print("spent %.3f + reserved %.3f billed core-h; tasks so far %d; output %.3f GB" %
          (spent, reserved, sum(j["tasks"] for j in jobs), folder_gb(a.root)))
    # A fit killed for memory is an outcome of the fit, but Slurm marks its task OUT_OF_MEMORY: not counted here.
    failed = sum(n for j in jobs for s, n in j["states"].items()
                 if s not in ("COMPLETED", "CANCELLED") and not (s == "OUT_OF_MEMORY" and j["kind"] == "fit"))
    finished = sum(n for j in jobs for s, n in j["states"].items() if s != "CANCELLED")
    share = failed / float(finished) if finished else 0.0
    print("technical failures: %d of %d finished tasks (%.1f%%)" % (failed, finished, 100 * share))
    if unknown:
        print("NOT IN THE LEDGER, but in the accounts of Slurm: job %s" % ", ".join(unknown))
    if a.mode == "status":
        return 0
    if a.mode == "idle":
        return 1 if at_once or unknown or not jobs else 0

    new = a.tasks * a.threads * a.seconds / 3600.0
    total = spent + reserved + RERUN_H + new
    account = len(run(["squeue", "-h", "-r", "-u", os.environ.get("USER", ""), "-o", "%i"]))
    tests = [
        ("core-hours: spent %.3f + reserved %.3f + reruns %.0f + new %d x %d threads x %d s = %.3f -> %.3f <= %.0f" %
         (spent, reserved, RERUN_H, a.tasks, a.threads, a.seconds, new, total, CAP_H), total <= CAP_H + 1e-9),
        ("tasks in all: %d + %d <= %d" % (sum(j["tasks"] for j in jobs), a.tasks, MAX_TASKS), sum(j["tasks"] for j in jobs) + a.tasks <= MAX_TASKS),
        ("at once: %d + %d <= %d" % (at_once, min(a.tasks, a.max_running), MAX_AT_ONCE), at_once + min(a.tasks, a.max_running) <= MAX_AT_ONCE),
        ("tasks of the account in the queue: %d + %d <= %d" % (account, a.tasks, MAX_ACCOUNT), account + a.tasks <= MAX_ACCOUNT),
        ("output: %.3f + %.3f <= %.0f GB" % (folder_gb(a.root), a.new_gb, MAX_GB), folder_gb(a.root) + a.new_gb <= MAX_GB),
        ("every job of the study is in the ledger", not unknown),
        ("technical failures at most %.0f%%%s" % (100 * MAX_FAILED, ", or explained" if a.explained else ""), share <= MAX_FAILED or a.explained == 1),
        ("this list has no unfinished job", a.list == "-" or not any(j["list"] == a.list and j["left"] for j in jobs)),
        ("no unit of it is in another unfinished job of this kind",
         not any(j["kind"] == a.kind and j["left"] and (rows_of(j["list"]) & rows_of(a.list) or (a.list != "-" and not os.path.exists(j["list"]))) for j in jobs)),
    ]
    for text, ok in tests:
        print(("  ok      " if ok else "  REFUSED ") + text)
    return 0 if all(ok for _, ok in tests) else 1


if __name__ == "__main__":
    sys.exit(main())
