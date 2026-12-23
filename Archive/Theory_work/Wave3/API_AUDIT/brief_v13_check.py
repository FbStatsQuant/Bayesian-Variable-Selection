"""HQ API accuracy check of advisor brief v13 (2026-12-01). Replaces Writing's subscription Fable check (owner rule).
  python brief_v13_check.py build|count|submit|wait <outdir>"""
import json, subprocess, sys, time
from pathlib import Path
import anthropic
sys.path.insert(0, str(Path(__file__).parent))
from smcthm_batch import KEY, MODEL, ROOT, numbered, git_show, count, submit, wait  # same helpers

W = "origin/writing/main"
T = "origin/dept/theory"
B = "Docs/Writing/advisor_brief/"
SEC = ["main.tex", "macros.tex", "sections/intro.tex", "sections/simulation.tex", "sections/scaling.tex",
       "sections/theory_setting.tex", "sections/theory_assumptions.tex", "sections/theory_results.tex",
       "sections/assumptions_backing.tex", "sections/misspec_discussion.tex"] + \
      [f"sections/backing/{a}.tex" for a in ["A1", "A2", "A3", "A4", "A5", "A6", "A7p", "A8", "A9p", "A10"]]

SYSTEM = """You are an independent referee checking the ACCURACY of a short advisor brief (LaTeX source) for a statistics
PhD project on Bayesian variable selection, against the project's LOCKED theorem and assumption statements. The brief is
deliberately short and plain; do not report style, length, notation preference or missing detail.

Report only RELEVANT problems:
- a theorem, corollary or assumption in the brief that differs in mathematical content from the lock (quantifiers,
  constants, conditions, conclusions), beyond plain-language paraphrase that keeps the meaning;
- a sentence (backing, intuition, discussion, simulation description) that states something false, overstated, or not
  implied by the lock, or that contradicts another part of the brief;
- a cited claim whose wording goes beyond what the source comment/quotes in the source support;
- numbers that are internally inconsistent across sections/tables.

Severity: ERROR = false or materially misleading; FIX = inaccurate or overstated but easily corrected (give the exact
replacement wording); OK = nothing relevant found. Give file:line for every finding.
End with exactly one line: BRIEF VERDICT=<OK|FIX|ERROR> FINDINGS=<count of FIX+ERROR>"""

def build(out):
    lock = f"=== FILE Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md (git {T}, LOCK v1.1) ===\n" + \
           numbered(git_show(T, "Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md"))
    brief = "\n\n".join(f"=== FILE {B}{s} (git {W}) ===\n{numbered(git_show(W, B + s))}" for s in SEC)
    task = ("Check the advisor brief v13 (files above, under Docs/Writing/advisor_brief/) against LOCK v1.1. "
            "Focus on: every assumption and result statement; the new A6 (bounded signal-to-noise ratio) statement and "
            "backing; the A9' backing; Theorem 3's and Corollary 2's plain text; the three new sentences (candidates "
            "chosen without the data; A7'(a) examples; Nishii / Sin & White / Lv & Liu); and the 1M scaling section's "
            "numbers vs its table.")
    reqs = [{"custom_id": "brief_v13", "params": {"model": MODEL, "max_tokens": 64000, "output_config": {"effort": "high"},
             "system": SYSTEM, "messages": [{"role": "user", "content": lock + "\n\n" + brief + "\n\n=== TASK ===\n" + task}]}}]
    out.mkdir(parents=True, exist_ok=True)
    (out / "requests.json").write_text(json.dumps(reqs), encoding="utf-8"); print("built", len(reqs))

if __name__ == "__main__":
    {"build": build, "count": count, "submit": submit, "wait": wait}[sys.argv[1]](Path(sys.argv[2]))
