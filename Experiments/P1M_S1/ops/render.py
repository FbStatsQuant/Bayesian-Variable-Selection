#!/usr/bin/env python3
"""render.py TREE_DIR RUN_ID... -- NO-SUBMIT render of a fit's manifests and stage plan from a built tree (build_tree.py output). Prints, per fit: the data/arm parameters, the per-stage
resources of its profile, the submission graph, every engine command line the stage scripts will run (with $RUN expanded), the manifest templates (params, inputs, budget) and
the invariants it checks (arm F2 as frozen: N 2500, R' 16, refine_m 1, I_max 0, class A mode V, island ISA, seed = data seed = the S1 formula, run dir, merge inputs = all islands).
Exit 1 if an invariant fails.   python3 -I render.py TREE RUN_ID [RUN_ID...]"""
import json, os, re, sys

tree = sys.argv[1]; rids = sys.argv[2:]
fj = json.load(open(os.path.join(tree, "fits.json"))); tj = json.load(open(os.path.join(tree, "TREE.json")))
bad = 0
for rid in rids:
    f = next(x for x in fj["fits"] if x["run_id"] == rid); prof = fj["profiles"][f["profile"]]
    seed = 500000000 + 1000000 * f["suite"] + 1000 * f["cell"] + f["rep"]; rp = f.get("Rp", 16)
    run = "%s/runs/%s/%s" % (tj["scripts_dir"].split("/_local/")[0] if False else "/scratch/fb31/SMC-BVS", fj["batch"], rid)
    print("=" * 100); print("FIT %s  [%s]" % (rid, f["label"]))
    print("  data: n %d p %d SNR %s cell %d rep %d suite %d%s | data_seed = engine seed = %d | %s | keep_flat %s" % (
        f["n"], f["p"], f["snr"], f["cell"], f["rep"], f["suite"], (" from_settings " + f["from_settings"]) if f["from_settings"] else "", seed,
        ("column-permuted, perm seed %d" % f["permute"]) if f["permute"] else "index order", f["keep_flat"]))
    print("  profile %-6s  " % f["profile"] + "  ".join("%s %s/%s/%s" % (k, *prof[k]) for k in ("datagen", "setup", "calibrate", "islands", "merge", "eval")) + "  | islands: array 1-%d %%8, SUBMITTED HELD (T gate)" % rp)
    print("  graph: datagen -> setup -> calibrate -> islands[1-%d, held] -> merge (not on the %s GPU nodes) -> eval(+post);  afterok; --kill-on-invalid-dep; constraint sapphirerapids; account/partition commons, qos nots_commons" % (rp, "27"))
    md = os.path.join(tree, "manifests", rid); ms = {}
    for fn in sorted(os.listdir(md)):
        ms[fn[:-5]] = json.load(open(os.path.join(md, fn)))
    ok = []
    def inv(name, cond):
        global bad
        ok.append((name, bool(cond)))
        if not cond: bad += 1
    for cmd in ("prep", "setup", "calibrate", "island", "merge", "eval", "post"):
        m = ms[cmd]
        print("  manifest %-9s params %s" % (cmd, json.dumps({k: v for k, v in m["params"].items() if k not in ("threads",)}, sort_keys=True)))
        print("            %-9s inputs %s  | budget task_seconds %s" % ("", ", ".join(os.path.basename(k) for k in m["inputs"]), m["budget"]["task_seconds"]))
    for cmd in ("calibrate", "island", "merge"):
        p = ms[cmd]["params"]
        inv("%s: N 2500, refine_m 1, I_max 0, Rp %d, seed = data_seed = %d, n %d, p %d, design AR" % (cmd, rp, seed, f["n"], f["p"]),
            (p["N"], p["refine_m"], p["I_max"], p["Rp"], p["seed"], p["data_seed"], p["n"], p["p"], p["design"]) == (2500, 1, 0, rp, seed, seed, f["n"], f["p"], "AR"))
    inv("mode V, code commit F2 in every manifest", all(m["mode"] == "V" and m["binary"]["git_commit"] == fj["f2_commit"] for m in ms.values()))
    inv("merge inputs = data, setup, calib + %d islands" % rp, len(ms["merge"]["inputs"]) == 3 + rp and all(("island_%d.bin" % r) in " ".join(ms["merge"]["inputs"]) for r in range(1, rp + 1)))
    inv("all inputs under %s" % run, all(k.startswith(run + "/") for m in ms.values() for k in m["inputs"]))
    inv("eval truth_sha256 = the run's truth.json; no gen manifest in the tree", ms["eval"]["params"]["truth_sha256"] == "@sha256:" + run + "/truth.json" and "gen" not in ms)
    rm = json.load(open(os.path.join(tree, "run_manifests", rid + ".json")))
    inv("run manifest: code_commit F2, run dir %s" % run, rm["code_commit"] == fj["f2_commit"] and rm["paths"]["run_dir"] == run)
    for st in ("datagen", "setup", "calibrate", "islands", "merge", "eval"):
        txt = open(os.path.join(tree, "stage_%s.sbatch" % st)).read()
        for l in txt.splitlines():
            if re.search(r'"\$BIN" |Rscript |python3 -I "\$S1C|p1m_manifest.py" fill', l) and not l.startswith("#"):
                print("  [%-9s] %s" % (st, l.strip()[:230]))
    print("  invariants: " + ("ALL PASS" if all(c for _, c in ok) else "FAILED: " + "; ".join(n for n, c in ok if not c)))
    for n, c in ok:
        print("    [%s] %s" % ("ok" if c else "FAIL", n))
sys.exit(1 if bad else 0)
