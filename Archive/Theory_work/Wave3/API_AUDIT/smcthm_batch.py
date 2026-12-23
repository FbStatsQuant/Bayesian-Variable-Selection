"""HQ API line check of the NEW SMC-THM bounds (2026-12-01). Replaces a Theory subscription checker (owner rule).
  python smcthm_batch.py build|count|submit|wait <outdir>
Model Claude Fable 5.2, effort high. Key read from C:/Users/felip/.anthropic/bvs_audit_key (never printed)."""
import json, subprocess, sys, time
from pathlib import Path
import anthropic

ROOT = Path(__file__).resolve().parents[3]
KEY = Path("C:/Users/felip/.anthropic/bvs_audit_key")
MODEL = "claude-fable-5-2"
A = "origin/dept/theory-smcthm-astra"
T = "origin/dept/theory"
CTX = [(A, "Theory_work/Dept/smcthm/astra/A2_DERIVATION.md"),
       (A, "Theory_work/Dept/smcthm/astra/T5_CHECK.md"),
       (A, "Theory_work/Dept/smcthm/astra/EXAMPLES.md"),
       (T, "Docs/Theory/proofs/T12_T8_frozen_run_identities/STATEMENT.md"),
       (T, "Theory_work/Wave3/W3-SAMP/STATEMENT.md"),
       (T, "Theory_work/Wave3/W3-SAMP/lemmas/MR_identities.md"),
       (T, "Theory_work/Wave3/W3-SAMP/lemmas/C_theorem.md"),
       (T, "Theory_work/Wave3/W3-SAMP/lemmas/LT_theorem.md")]

SYSTEM = """You are an independent referee line-checking NEW mathematical derivations in a research project on a sequential
Monte Carlo (SMC) sampler for Bayesian variable selection on a finite model space. You receive the sampler's formal
definition and already-proved identities (context; take them as true as stated, but check their hypotheses hold where
used) and the new derivations to check. Ignore any status, score or verdict the files assert.

Check every step: constants, the order of quantifiers, what is conditioned on (frozen grid/calibration), independence
claims, martingale structure, the use of each cited identity within its hypotheses, union bounds, and whether the stated
bound follows. A counterexample, a false inequality, a missing case, a hidden assumption (e.g. a mixing or positivity
condition used but not stated) is what matters. Do not report style, notation or presentation issues.

Severity: ERROR = the claim as stated is false, or a step is false with no easy repair; GAP = a step is unjustified or
missing but the claim is plausibly true with a repair you describe; MINOR = a local slip not affecting the claim;
OK = no problem found after checking.

Output: for each claim listed in the task, a section with what you checked and each finding (severity, file:line, the
problem, and for GAP/ERROR a counterexample or the missing argument). Then exactly one line per claim, nothing after:
CHECK <claim id> VERDICT=<OK|MINOR|GAP|ERROR|UNCHECKABLE> FINDINGS=<count of GAP+ERROR>"""

TASKS = {
 "thm4_bounds": """Claims to check (all in Theory_work/Dept/smcthm/astra/A2_DERIVATION.md):
T4a: per-island relative evidence variance Var(Z_r/Z) <= T(M_n - 1)/N, with M_n = max_S Pi(S|D_n)/pi_0(S), given the
     frozen grid, for every N, with no mixing assumption.
T4b: the simultaneous bound on all inclusion-probability errors, max_j |PIP_hat_j - PIP_j| <= M_n * epsilon with
     probability >= 1 - alpha (epsilon as defined in the file), with no denominator or side condition.
T4c: the HPM-discovery bound (the exact best model is among the models scored except with the stated small probability).
Check the martingale decomposition over T+1 generations that the file uses, and whether the bounds hold for the
sampler as defined (resampling scheme, MCMC moves invariant at each temperature, independent islands).""",
 "thm5_rate": """Claims to check (all in Theory_work/Dept/smcthm/astra/T5_CHECK.md):
T5r: the particle-rate form, section "Limits of the converse" (around l.33): if M_n(T+1)/N -> 0 in probability then
     E|W - 1| <= sqrt(M_n(T+1)/N) and the probability of never drawing S_0 is <= exp[-N pi(S_0)/M_n] (as stated there),
     and that this yields the inheritance of selection consistency claimed in the file.
T5c: the new one-stage converse (from about l.25): start concentration is NECESSARY for a relative-evidence guarantee
     that holds over every N, R and grid.
Also check, as context, that the equicorrelated counterexample in astra/EXAMPLES.md shows log pi_0(S_0) -> -infinity
under the stated design (claim id EX1).""",
}

def git_show(ref, path):
    return subprocess.run(["git", "-C", str(ROOT), "show", f"{ref}:{path}"], capture_output=True, text=True,
                          encoding="utf-8", check=True).stdout

def numbered(text):
    return "\n".join(f"{i+1:4d}| {l}" for i, l in enumerate(text.splitlines()))

def build(out):
    files = "\n\n".join(f"=== FILE {p} (git {r}) ===\n{numbered(git_show(r, p))}" for r, p in CTX)
    reqs = [{"custom_id": cid, "params": {"model": MODEL, "max_tokens": 64000, "output_config": {"effort": "high"},
             "system": SYSTEM, "messages": [{"role": "user", "content": files + "\n\n=== TASK ===\n" + task}]}}
            for cid, task in TASKS.items()]
    out.mkdir(parents=True, exist_ok=True)
    (out / "requests.json").write_text(json.dumps(reqs), encoding="utf-8")
    print("built", len(reqs))

def client():
    return anthropic.Anthropic(api_key=KEY.read_text().strip())

def count(out):
    c, reqs = client(), json.loads((out / "requests.json").read_text(encoding="utf-8"))
    tot = sum(c.messages.count_tokens(model=MODEL, system=q["params"]["system"], messages=q["params"]["messages"]).input_tokens for q in reqs)
    print(f"input tokens {tot}; batch input ${tot*4/1e6:.2f}; worst-case batch output ${len(reqs)*64000*20/1e6:.2f}")

def submit(out):
    reqs = json.loads((out / "requests.json").read_text(encoding="utf-8"))
    b = client().messages.batches.create(requests=reqs)
    (out / "batch_id.txt").write_text(b.id); print("submitted", b.id)

def wait(out):
    c, bid = client(), (out / "batch_id.txt").read_text().strip()
    while c.messages.batches.retrieve(bid).processing_status != "ended":
        time.sleep(60)
    res = out / "results"; res.mkdir(exist_ok=True)
    for r in c.messages.batches.results(bid):
        if r.result.type != "succeeded":
            (res / f"{r.custom_id}.md").write_text(f"RESULT {r.result.type}\n"); continue
        m = r.result.message
        txt = "".join(b.text for b in m.content if b.type == "text")
        (res / f"{r.custom_id}.md").write_text(f"stop_reason: {m.stop_reason}\nusage: {m.usage}\n\n{txt}", encoding="utf-8")
    print("done")

if __name__ == "__main__":
    {"build": build, "count": count, "submit": submit, "wait": wait}[sys.argv[1]](Path(sys.argv[2]))
