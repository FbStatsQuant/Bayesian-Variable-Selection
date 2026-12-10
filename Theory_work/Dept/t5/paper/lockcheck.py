r"""Lock check for the T5 paper-wording commit (HQ-approved scope, 2026-12-10).
Usage (repo root): python Theory_work/Dept/t5/paper/lockcheck.py [base]   (default: merge-base with origin/main)
PASS iff the only changes vs base are:
  - sections/06_discussion.tex: exactly hunk H1;  sections/01_introduction.tex: exactly hunk H2
    (each file must equal base with that single replacement applied);
  - main.tex: exactly one added line \input{appendix/C_visits} after \input{appendix/B2_result_remarks};
  - appendix/C_visits.tex: new file;  Theory_work/Dept/t5/paper/: this folder.
Everything else (incl. B_assumptions, B2_result_remarks, other sections and appendices) is byte-identical to base."""
import subprocess, sys

M = "Manuscript/jrssb_draft/"


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, check=True).stdout


base = sys.argv[1] if len(sys.argv) > 1 else git("merge-base", "HEAD", "origin/main").decode().strip()
H1_OLD = r"conclusions. The one certificate that needs no such hypothesis is proved for an augmented version of the method,"
H1_NEW = "\n".join([
    r"conclusions. We tested the visit hypotheses against a rule fixed before the runs (Appendix~\ref{app:visits}). On",
    r"the design of Section~\ref{sec:sim} with $\mathrm{SNR}=2$, the check of the majority condition (V$\tfrac12$) passed in $5$ of $6$",
    r"settings. At $n=200$, $p=10^4$ it failed: $3$ of the $50$ fits exceeded the $72$-hour wall-time limit and",
    r"count as failures under the rule, and $1$ of the $47$ fits that finished was a miss; in a sensitivity analysis that",
    r"counts only the finished fits, this setting passes. The equicorrelated design was not run because of its cost, so",
    r"the check of (V$\tfrac12$) is not passed and (V0) is not established; the autoregressive results support them only",
    r"in part. The one certificate that needs no such hypothesis is proved for an augmented version of the method,"])
H2_OLD = "from end to end; it does not measure the Monte Carlo error of the sampler.\n"
H2_NEW = H2_OLD + "\n".join([
    r"Appendix~\ref{app:visits} reports a separate check of the visit hypotheses of Corollary~\ref{cor:visit}; it",
    r"supports them only in part.", ""])
MAIN_OLD = "\\input{appendix/B2_result_remarks}\n"
MAIN_NEW = MAIN_OLD + "\\input{appendix/C_visits}\n"
expect = {M + "sections/06_discussion.tex": (H1_OLD, H1_NEW),
          M + "sections/01_introduction.tex": (H2_OLD, H2_NEW),
          M + "main.tex": (MAIN_OLD, MAIN_NEW)}

fail = []
changed = [l.split("\t") for l in git("diff", "--name-status", base, "--").decode().splitlines()]
changed += [["??", l[3:]] for l in git("status", "--porcelain", "--untracked-files=all").decode().splitlines()
            if l.startswith("??")]
for st, *paths in changed:
    p = paths[-1]
    if p in expect:
        old, new = expect[p]
        b = git("show", f"{base}:{p}").decode("utf-8")
        if b.count(old) != 1:
            fail.append(f"{p}: anchor not unique in base")
            continue
        with open(p, encoding="utf-8", newline="") as fh:
            if fh.read() != b.replace(old, new):
                fail.append(f"{p}: differs from base + approved hunk")
    elif p == M + "appendix/C_visits.tex" and st[0] in "A?":
        pass
    elif p.startswith("Theory_work/Dept/t5/paper/"):
        pass
    else:
        fail.append(f"{p}: out of scope ({st})")
names = [c[-1] for c in changed]
for p in expect:
    if p not in names:
        fail.append(f"{p}: approved change missing")
if fail:
    print("LOCKCHECK FAIL\n" + "\n".join(fail))
    sys.exit(1)
print(f"LOCKCHECK PASS (base {base[:10]}; changed: " + ", ".join(sorted(set(names))) + ")")
