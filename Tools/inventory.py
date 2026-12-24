#!/usr/bin/env python3
"""inventory.py -- the folder tables of INVENTORY.md.

  python3 Tools/inventory.py --write    refresh the tables (between the two markers) with today's file counts
  python3 Tools/inventory.py --check    every tracked file is under a described folder, every description still points
                                        at something, and the tables in INVENTORY.md are up to date
Add a line to FOLDERS when you add a folder. Status: live = in use, edit here; frozen = in use, do not edit;
record = finished, kept as evidence next to live work; archive = not used.
"""
import re, subprocess, sys

FOLDERS = [
 ("Theory", "", ""),
 ("Theory/results/thm1", "record", "Theorem 1 (fitted density): signed statement, proof, reviews"),
 ("Theory/results/thm2", "record", "Theorem 2 (model selection)"),
 ("Theory/results/thm3_cor2", "record", "Theorem 3 (misspecified errors) and Corollary 2 (many settings)"),
 ("Theory/results/cor2g", "record", "Corollary 2G, Parts 1 and 2 (many settings, general errors)"),
 ("Theory/results/cor3", "record", "Corollary 3 (coefficients)"),
 ("Theory/results/thm4", "record", "Theorem 4 (the sampler's estimates)"),
 ("Theory/results/thm5", "record", "Theorem 5 and Corollary 4 (search: reaching and visiting the target model)"),
 ("Theory/locked_statements", "frozen", "locked statements, master proof plan, transcription checklist"),
 ("Theory/dept", "live", "Theory department: brief, decisions, log, queue, protocol"),
 ("Theory/README.md", "live", "index, and the table of all results"),
 ("Theory/FOLLOW_UPS.md", "live", "ideas for later (growing sparsity and others); nothing active"),
 ("Theory/PAPER_ARGUMENTS.md", "live", "arguments and answers for the paper and referees"),
 ("Lean", "", ""),
 ("Lean/SmcBvs", "live", "the Lean 4 library: all theorems, one library for both papers"),
 ("Lean/scripts", "live", "build, statement guard and axiom check (`check.sh` covers 50 main theorems)"),
 ("Lean/plan", "record", "statement and checkpoint reviews"),
 ("Lean/tasks", "record", "task briefs and reports per theorem"),
 ("Lean/verify", "record", "independent verification reports"),
 ("Lean/*", "live", "README, STATUS, HANDOFF, checkpoint files, paper-versus-Lean deltas, pins"),
 ("Sampler", "", ""),
 ("Sampler/core", "frozen", "SMC-BVS v3.1.1, the reference sampler (R and C++), plus visit logging that is off by default"),
 ("Sampler/engine_v4", "live", "`smcbvs4`, the large-p engine (C++, p up to 10^6), at its freeze `p1m-freeze-F2`; includes the competitor wrappers and the Slurm driver"),
 ("Sampler/tests", "live", "regression tests of the core"),
 ("Sampler/README.md", "live", "index"),
 ("Experiments", "", ""),
 ("Experiments/S1S2", "live", "main simulation study (16 + 120 settings, 6 methods): generator, harness, Slurm scripts"),
 ("Experiments/S1S2/paper_tables", "live", "scripts, tables and figures made from the S1/S2 records"),
 ("Experiments/S1S2/brief_tables", "record", "tables of the advisor brief, and the script that makes them"),
 ("Experiments/P1M_S1", "record", "data, scoring and operations code of the p = 10^6 test"),
 ("Experiments/visit_study", "record", "how often the sampler visits the target model (evidence for Theorem 5 / Corollary 4)"),
 ("Experiments/exact_v311", "record", "version 3.1.1 against the exact posterior on 200 small problems: plan, results, scripts, tables"),
 ("Experiments/README.md", "live", "index"),
 ("Manuscript", "", ""),
 ("Manuscript/jrssb_draft", "live", "the long draft (176 pages) with all results and proofs: common source of both papers"),
 ("Manuscript/README.md", "live", "index, and how the two papers divide the results"),
 ("Docs", "", ""),
 ("Docs/HQ", "live", "current HQ brief, succession instructions, decisions, past handoffs and theory protocol"),
 ("Docs/Writing", "live", "Writing department: brief, decisions, log, queue, JRSS-B style notes"),
 ("Docs/Engineering/P1M", "record", "Engineering department files of the large-p project: spec, decisions, ledger, reviews"),
 ("Docs/Engineering/data_apps", "live", "shortlist of real-data applications"),
 ("Docs/Literature", "live", "comparator and competitor notes; bibliography index (no paper PDFs)"),
 ("Docs/Methodology", "frozen", "METHODOLOGY_v3 (checksummed) and the any-(X, y) specification"),
 ("Docs/Records", "live", "DATA_INDEX: where the data outside Git lives"),
 ("Docs/README.md", "live", "index"),
 ("Tools", "", ""),
 ("Tools", "live", "path lookup, inventory, links, handoff checks, frozen checksums and pre-push scan"),
 (".github", "live", "issue and pull-request templates; the repo-check workflow"),
 ("*", "live", "README, INVENTORY, POLICIES (binding) and its change list, Git settings"),
 ("Archive", "", ""),
 ("Archive/README.md", "live", "index of the archive"),
 ("Archive/Theory_work/Dept", "archive", "the Theory department's finished side work"),
 ("Archive/Theory_work/Dept/short", "archive", "proof-shortening campaign"),
 ("Archive/Theory_work/Dept/p1b", "archive", "assumption-reduction campaign (Phase 1B)"),
 ("Archive/Theory_work/Dept/wave2", "archive", "definitive proofs behind the first Lean work (Lean files cite them)"),
 ("Archive/Theory_work/Wave1", "archive", "closed theory wave 1"),
 ("Archive/Theory_work/Wave1C", "archive", "closed theory wave 1C"),
 ("Archive/Theory_work/Wave2", "archive", "closed theory wave 2"),
 ("Archive/Theory_work/Wave3", "archive", "theory programme by tickets, with the old HQ roster and holds"),
 ("Archive/Theory_work/INFRA", "archive", "claim registry and its old GitHub check"),
 ("Archive/Theory_work/Old_Projects", "archive", "snapshots of earlier projects"),
 ("Archive/Theory_work/State_of_Project", "archive", "State of the Project report, v1.0 and v1.1"),
 ("Archive/Theory_work/Pause_2026-11", "archive", "notes of the November pause"),
 ("Archive/Theory_work/*", "archive", "old index and ledger"),
 ("Archive/Docs/Theory", "archive", "theory as of October, before the waves (T01 to T39)"),
 ("Archive/Docs/Writing", "archive", "November drafts, advisor brief, assignments, reviews"),
 ("Archive/Docs", "archive", "old HQ files, campaign charters, plans, master methodology, run records"),
 ("Archive/Scripts/Campaigns", "archive", "frozen October campaign, SMC-BVS v2.2.1 (checksummed)"),
 ("Archive/Scripts/Exact", "archive", "exact-posterior code for small p; useful if the papers need an exact comparison"),
 ("Archive/Scripts/Benchmarks", "archive", "first benchmark wrappers (n = 200 study)"),
 ("Archive/Scripts", "archive", "v2.1 method code, data generators, older benchmark code"),
 ("Archive/Results", "archive", "summary tables of the October runs"),
 ("Archive/.github", "archive", "the retired theory check"),
]
B, E = "<!-- inventory:begin -->", "<!-- inventory:end -->"
files = subprocess.run(["git", "ls-files", "-z"], capture_output=True, text=True, check=True).stdout.split("\0")[:-1]
entries = [(p, s, d) for p, s, d in FOLDERS if s]

def owner(f):
    best = None
    for p, _, _ in entries:
        if p.endswith("*"):
            hit = f.startswith(p[:-1]) and "/" not in f[len(p) - 1:]; n = len(p) - 1
        else:
            hit = f == p or f.startswith(p + "/"); n = len(p)
        if hit and (best is None or n > best[0]): best = (n, p)
    return best and best[1]

count, lost = {p: 0 for p, _, _ in entries}, []
for f in files:
    o = owner(f)
    if o: count[o] += 1
    else: lost.append(f)
empty = [p for p, n in count.items() if n == 0]
for f in lost[:40]: print("not described:", f)
for p in empty: print("described but empty:", p)
out = []
for p, s, d in FOLDERS:
    if not s:
        n = sum(f.startswith(p + "/") for f in files)
        out += ["", f"### {p} ({n:,} files)", "", "| Path | Files | Status | What |", "|---|--:|---|---|"]; continue
    if p == ".github": out += ["", "### Root", "", "| Path | Files | Status | What |", "|---|--:|---|---|"]
    name = "(files at the top)" if p == "*" else p
    out.append(f"| `{name}` | {count[p]:,} | {s} | {d} |")
old = open("INVENTORY.md", encoding="utf-8").read()
new = re.sub(re.escape(B) + ".*?" + re.escape(E), lambda _: B + "\n" + "\n".join(out).strip() + "\n\n" + E, old, flags=re.S)
stale = new != old
if "--write" in sys.argv:
    open("INVENTORY.md", "w", encoding="utf-8").write(new); stale = False
if stale: print("INVENTORY.md is out of date: run python3 Tools/inventory.py --write")
print(f"{len(files):,} tracked files, {len(entries)} described paths, {len(lost)} files not described, {len(empty)} empty")
sys.exit(bool(lost or empty or stale))
