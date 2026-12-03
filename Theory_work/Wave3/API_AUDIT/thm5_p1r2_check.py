"""HQ API re-check of THM5 phase 1 revision 2 (changed parts only). python thm5_p1r2_check.py build|count|submit|wait <outdir>"""
import json, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from smcthm_batch import MODEL, numbered, count, submit, wait, git_show
from thm5_p1_check import SYSTEM

C = "90d15fa3"; D = "Theory_work/Dept/thm5/"
FILES = [(C, D + f) for f in ["REVISION_R2.md", "STATEMENT.tex", "PROOF_PLAN.md", "PHASE1.md"]]
PREV = Path(__file__).parent / "thm5_p1" / "results"

def build(out):
    prev = "\n\n".join(f"=== PREVIOUS API REPORT {p.name} ===\n{p.read_text(encoding='utf-8')}" for p in sorted(PREV.glob("*.md")))
    body = "\n\n".join(f"=== FILE {p} (git {r}) ===\n{numbered(git_show(r, p))}" for r, p in FILES)
    task = ("This is a RE-CHECK of a revision. The previous independent reports (above) found: in part (c) two GAPs "
            "(quantifier scope/uniformity of b_n; b_n and outputs undefined off completed runs and on the exact branch), "
            "an ERROR in the meta-claim (non-implication vs 'no design/posterior condition can replace discovery') and a "
            "GAP F2, plus MINORs. REVISION_R2.md maps each item to its fix. For each item: is it fixed correctly in "
            "STATEMENT.tex / PROOF_PLAN.md, and did the fix introduce a new error? Then check that PHASE1.md (the plain "
            "text for the project owner) states the results, the open question and the decisions accurately, with no "
            "overclaim. Use claim ids: c-GAP1, c-GAP2, obs-F1, obs-F2, ab-items, PHASE1-accuracy, new-issues.")
    reqs = [{"custom_id": "thm5_r2", "params": {"model": MODEL, "max_tokens": 64000, "output_config": {"effort": "high"},
             "system": SYSTEM, "messages": [{"role": "user", "content": prev + "\n\n" + body + "\n\n=== TASK ===\n" + task}]}}]
    out.mkdir(parents=True, exist_ok=True)
    (out / "requests.json").write_text(json.dumps(reqs), encoding="utf-8"); print("built", len(reqs))

if __name__ == "__main__":
    {"build": build, "count": count, "submit": submit, "wait": wait}[sys.argv[1]](Path(sys.argv[2]))
