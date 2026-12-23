"""HQ API independent check of THM5 phase 1 (2026-12-01). Replaces a Theory subscription checker (owner rule).
  python thm5_p1_check.py build|count|submit|wait <outdir>"""
import json, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from smcthm_batch import MODEL, numbered, git_show, count, submit, wait

R = "origin/dept/theory-thm5"; T = "origin/dept/theory"; D = "Theory_work/Dept/thm5/"
LOCK = (T, "Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md")
SAMP = [(T, "Theory_work/Wave3/W3-SAMP/STATEMENT.md"), (T, "Theory_work/Wave3/W3-SAMP/lemmas/MR_identities.md"),
        (T, "Theory_work/Wave3/W3-SAMP/lemmas/C_theorem.md"), (T, "Theory_work/Wave3/W3-SAMP/lemmas/LT_theorem.md")]
def f(*names): return [(R, D + n) for n in names]
JOBS = {
 "thm5_ab_shell": (f("STATEMENT.tex", "PROOF_PLAN.md", "astra/SHELL.md") + SAMP[:2],
   "Check Theorem 5 parts (a) and (b) (the finite-data 'shell certificate' and its Hoeffding version) in STATEMENT.tex, "
   "their proofs/plan in PROOF_PLAN.md and astra/SHELL.md, and the non-vacuity example (n=500, p=1e6). Is the bound "
   "|PIP_hat_j - PIP_j| <= omega_j + (1-omega_j) max(beta_j, tau) correct as stated, for the sampler as defined "
   "(recorded Gibbs conditional probabilities at full temperature, averaged)? Is the MPM conclusion right? Is the "
   "Hoeffding step correct (Hoeffding 1963, ineq. (2.6))? Any hidden assumption (independence, what is random, "
   "conditioning on the frozen grid)?"),
 "thm5_c_inherit": (f("STATEMENT.tex", "PROOF_PLAN.md", "astra/DERIVATION.md", "astra/HARD_STEPS.md") + [LOCK] + SAMP,
   "Check Theorem 5 part (c): under Theorem 2(b) (lock: Thm S(b)) plus (H-visit) [the share of particles that never "
   "visit the truth during burn-in tends to 0], the reported PIPs are consistent and MPM = HPM = truth with "
   "probability -> 1, for every start law, column order, grid, N, R, L. Check every step of the large-n inheritance "
   "argument (DERIVATION.md, HARD_STEPS.md, PROOF_PLAN.md): quantifiers, uniformity in N/R/L, how H-visit is used, "
   "whether the conclusion follows and whether H-visit is stated precisely enough to be a theorem hypothesis."),
 "thm5_obstructions": (f("STATEMENT.tex", "astra/OBSTRUCTIONS.md", "astra/FIXEDQ.md", "astra/LOCAL.md", "astra/HIGHDIM.md") + [LOCK],
   "Check the three counterexamples in astra/OBSTRUCTIONS.md (with background FIXEDQ/LOCAL/HIGHDIM): each claims to "
   "satisfy ALL of Theorem 2's assumptions (lock Thm S(b): A1-A7') while defeating any design/posterior-only condition "
   "for the particles to find the truth: (1) i.i.d. Gaussian predictors, p = n^alpha, alpha > 1, a basin of about "
   "n/log n nulls fitting the noise that single moves cannot leave; (2) two correlated nulls fitting opposite noise "
   "extremes holding a particle at truth+2; (3) 'every conditional inclusion probability points the right way' fails. "
   "Check that each satisfies every assumption (including A5, A6 bounded SNR, A7') and that the claimed failure "
   "follows. Also judge the meta-claim that NO condition on the design and posterior alone can replace (H-visit)."),
}
SYSTEM = """You are an independent referee line-checking NEW mathematical work in a research project on a sequential Monte Carlo
sampler for Bayesian variable selection (finite model space; tempering; Gibbs sweeps; islands). Context files define the
sampler and already-proved identities (take them as true as stated, but check their hypotheses where used). Ignore any
status, score or verdict the files assert. Check every step: constants, quantifier order, uniformity, what is random and
what is conditioned on, independence, the use of each cited result within its hypotheses. A counterexample, a false
inequality, a missing case or a hidden assumption is what matters; do not report style or presentation.
Severity: ERROR = claim false, or a false step with no easy repair; GAP = unjustified/missing step, claim plausibly true
with a repair you describe; MINOR = local slip; OK. Give file:line for every finding.
End with one line per claim you were asked about, nothing after the last:
CHECK <short claim id> VERDICT=<OK|MINOR|GAP|ERROR|UNCHECKABLE> FINDINGS=<count of GAP+ERROR>"""

def build(out):
    reqs = []
    for cid, (files, task) in JOBS.items():
        body = "\n\n".join(f"=== FILE {p} (git {r}) ===\n{numbered(git_show(r, p))}" for r, p in files)
        reqs.append({"custom_id": cid, "params": {"model": MODEL, "max_tokens": 64000, "output_config": {"effort": "high"},
                     "system": SYSTEM, "messages": [{"role": "user", "content": body + "\n\n=== TASK ===\n" + task}]}})
    out.mkdir(parents=True, exist_ok=True)
    (out / "requests.json").write_text(json.dumps(reqs), encoding="utf-8"); print("built", len(reqs))

if __name__ == "__main__":
    {"build": build, "count": count, "submit": submit, "wait": wait}[sys.argv[1]](Path(sys.argv[2]))
