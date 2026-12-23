"""HQ API statement-fidelity check of the Lean Theorem 1 under LOCK v1.1 (2026-12-01). Replaces HQ's subscription
statement check (owner rule). python lean_thm1_fidelity.py build|count|submit|wait <outdir>"""
import json, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from smcthm_batch import MODEL, numbered, git_show, count, submit, wait

L = "origin/lean/thm1"; T = "origin/dept/theory"
LEAN = ["Lean/SmcBvs/Model/Truth.lean", "Lean/SmcBvs/Model/Data.lean", "Lean/SmcBvs/Assumptions/Basic.lean",
        "Lean/SmcBvs/ThmD/Statement.lean", "Lean/SmcBvs/ThmD/Proof.lean", "Lean/SmcBvs/ThmD/Companion.lean", "Lean/SmcBvs/Posterior/Basic.lean", "Lean/SmcBvs/Prior/ModelPrior.lean", "Lean/SmcBvs/Prior/Slab.lean", "Lean/SmcBvs/Hellinger/Basic.lean", "Lean/SmcBvs/LinAlg/LambdaMin.lean", "Lean/SmcBvs/ThmD/NonVacuity.lean", "Lean/CP1_v1.1.md", "Lean/PAPER_DELTA.md"]
LOCK = ["Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md", "Theory_work/Dept/a6_snr/BRIDGE.md"]
SYSTEM = """You are an independent referee checking STATEMENT FIDELITY between a Lean 4 / Mathlib formalization and the
locked mathematical statement it claims to formalize (Theorem 1 = Thm D, consistency of the fitted density, of a
Bayesian variable-selection paper; LOCK v1.1, where A6 is a bounded signal-to-noise ratio). You do not check the proof.
Check that every assumption A1-A6 used by Theorem 1, every definition the statement depends on (data, truth sequence,
posterior, Hellinger distance, eps_n, the exceptional event), the quantifier order, the constants, and the conclusion
mean exactly what the lock says: no hypothesis stronger or weaker than the lock, no vacuity (e.g. an assumption that is
trivially true or unsatisfiable, a definition that collapses), no silently changed constant or event. Paraphrase that
keeps the meaning is fine; report deviations, with file:line and why they matter. Do not report style.
Severity: ERROR = the Lean statement does not formalize the lock (stronger/weaker/vacuous); FIX = a harmless-looking
but real mismatch to repair or record; OK. End with exactly one line:
FIDELITY VERDICT=<OK|FIX|ERROR> FINDINGS=<count of FIX+ERROR>"""

def build(out):
    files = [f"=== FILE {p} (git {L}) ===\n{numbered(git_show(L, p))}" for p in LEAN] + \
            [f"=== FILE {p} (git {T}) ===\n{numbered(git_show(T, p))}" for p in LOCK]
    task = ("Check that thm_th_dist and thm_th_dist_window in ThmD/Statement.lean, with the definitions they use, "
            "(statements at ThmD/Proof.lean l.37 and l.243; check only the statements and the definitions, not the proofs) formalize Theorem 1 (Thm D) of LOCK v1.1 with assumptions A1-A6, especially the new A6 BoundedSNR "
            "(evariance of the signal vs kappa-bar * sigma^2). Also say whether NonVacuity.lean shows the hypotheses "
            "can hold together, and whether an instance with beta* != 0 would be needed to show A6 has content.")
    reqs = [{"custom_id": "lean_thm1_v11", "params": {"model": MODEL, "max_tokens": 64000, "output_config": {"effort": "high"},
             "system": SYSTEM, "messages": [{"role": "user", "content": "\n\n".join(files) + "\n\n=== TASK ===\n" + task}]}}]
    out.mkdir(parents=True, exist_ok=True)
    (out / "requests.json").write_text(json.dumps(reqs), encoding="utf-8"); print("built", len(reqs))

if __name__ == "__main__":
    {"build": build, "count": count, "submit": submit, "wait": wait}[sys.argv[1]](Path(sys.argv[2]))
