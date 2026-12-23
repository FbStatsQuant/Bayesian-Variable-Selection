#!/usr/bin/env python3
"""s1_truth_variants.py -- truth.json variants naming other models, for ENGINE-side rescoring by an eval-only re-run (and, at p = 5000, the
score identity engine vs v3.1.1 core). Python 3 stdlib only.

WHY (ADVISER_A section 2, ADVISER_B M1/M2): `smcbvs4 eval` scores whatever S0 its truth.json names: selection.F_S0 = F(model_post(D, S0)),
with F_hpm and F_hpm_minus_F_S0 beside it and outcome_class; there is no score command. The frozen core cannot score at p >= 1e5 (dense
p x p Gram), so the engine's F is the score at 1e5 / 1e6. The model that needs an eval-only re-run is the MPM when it differs from S0 and
from the HPM (failure_type compares F(S0) with F(MPM)); S0 and HPM are already in the fit's own eval.

EVAL-ONLY RESCORING = the EXPLICIT form of `smcbvs4 eval` with NO --manifest (the driver's eval manifest pins truth_sha256 to the run's own
truth.json: a new truth file is refused with "content hash differs from the manifest") and a SEPARATE --out, so the fit's eval.bin is
never overwritten:
    smcbvs4 eval --fit fit.bin --data data.bin --truth RESCORE/<name>/truth.json --out RESCORE/<name>/eval.bin --threads T
                 [--n-draws 200 --n-x 100 --n-test 200]      (hyphen / underscore spelling are equivalent on the tag: io::arg_*; the
                                                              Monte Carlo sizes only affect eval's dist.* rows, not selection.*)
Eval arguments on the tag (src/eval/run.cpp `run`): --fit --data --truth --out are required; --truth_sha256 optional; --law, --cost,
--rel_cut, --max_models, --n_draws, --n_x, --n_gh, --n_test, --threads, --seed optional. Require selection.S0_dropped_columns == 0 in each.

  python3 -I s1_truth_variants.py make    --truth truth.json --out-dir RESCORE [--p P] [--drop COL] [--null-col COL] [--random-size 10] [--seed 1]
                                          [--models extra_models.json] [--only NAME[,NAME...]] [--no-default-models]
                                          [--bin smcbvs4] [--fit fit.bin] [--data data.bin] [--threads 4] [--mc "--n-draws 200 --n-x 100 --n-test 200"]
      -> RESCORE/<name>/truth.json (one per model), RESCORE/variants.json {name: {model, truth, out, command}}, RESCORE/models.json {name: model}
         (for s1_score.R, p <= 20000), RESCORE/eval_commands.sh (the exact explicit-form commands, one per model; `bash` it or paste), and
         the commands are printed.
      Default models: S0 (identity), S0_minus_<c> (drop --drop, default the largest S0 column), S0_plus_<c> (add --null-col, default the first
      column outside S0 = a neighbour of the last truth), random_<k> (seeded uniform k-subset of 1..p, p from --p or generator_info.p), plus every
      entry of --models ({"MPM": [...]}, e.g. from `s1_result.py --make-models`). --only keeps just the named models (e.g. --only MPM
      --no-default-models --models mpm.json for the single MPM rescoring).
      A variant's truth.json is the original with S0 replaced and beta aligned to it (the true beta_j where j is a true column, else 0.0);
      sigma, design, rho, seed, hashes unchanged, plus "truth_variant": {"name", "of_truth_sha256"} (top-level, ignored by eval).
      eval needs a non-empty, strictly increasing 1-based S0 with len(beta) = len(S0).
  python3 -I s1_truth_variants.py compare --variants RESCORE/variants.json --score score_variants.json [--tol 1e-8]
      (p = 5000 identity rung: score_variants.json = `Rscript s1_score.R --dir GENDIR --models RESCORE/models.json --out score_variants.json`)
      reads RESCORE/<name>/eval.bin.json -> selection.F_S0 (engine), compares with the core's F: prints and writes RESCORE/identity.json with per
      model engine F, core F, |dF| and `pass` = every |dF| <= tol and every S0_dropped_columns == 0.
"""
import argparse, hashlib, json, os, random, sys


def jload(p):
    with open(p) as fh:
        return json.load(fh)


def sha256_file(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def write_json_atomic(path, obj, compact=False):
    tmp = "%s.tmp.%d" % (path, os.getpid())
    with open(tmp, "w") as fh:
        json.dump(obj, fh, sort_keys=True, allow_nan=False, **({"separators": (",", ":")} if compact else {"indent": 1}))
        fh.write("\n"); fh.flush(); os.fsync(fh.fileno())
    os.replace(tmp, path)


def make(a):
    t = jload(a.truth); tsha = sha256_file(a.truth)
    S0 = sorted(int(j) for j in t["S0"]); beta_true = {int(j): float(b) for j, b in zip(t["S0"], t["beta"])}
    p = a.p or (t.get("generator_info") or {}).get("p")
    if not p:
        raise SystemExit("--p is required (not in truth.json generator_info)")
    models = {}
    if not a.no_default_models:
        drop = a.drop if a.drop else max(S0)
        null = a.null_col if a.null_col else next(j for j in range(1, p + 1) if j not in set(S0))
        rng = random.Random(a.seed)
        models = {"S0": S0, "S0_minus_%d" % drop: [j for j in S0 if j != drop], "S0_plus_%d" % null: sorted(S0 + [null]),
                  "random_%d" % a.random_size: sorted(rng.sample(range(1, p + 1), a.random_size))}
    if a.models:
        for k, v in jload(a.models).items():
            models[k] = sorted(int(j) for j in v)
    if a.only:
        keep = set(a.only.split(","))
        models = {k: v for k, v in models.items() if k in keep}
    os.makedirs(a.out_dir, exist_ok=True)
    var, cmds = {}, []
    for name, m in models.items():
        if not m or len(set(m)) != len(m) or m[0] < 1 or m[-1] > p:
            print("skip %s: empty / duplicated / out of range model" % name, file=sys.stderr); continue
        v = dict(t)
        v["S0"] = m; v["beta"] = [beta_true.get(j, 0.0) for j in m]
        v["truth_variant"] = {"name": name, "of_truth_sha256": tsha}
        d = os.path.join(a.out_dir, name); os.makedirs(d, exist_ok=True)
        path = os.path.join(d, "truth.json"); out = os.path.join(d, "eval.bin")
        write_json_atomic(path, v, compact=True)
        cmd = "%s eval --fit %s --data %s --truth %s --out %s --threads %d %s" % (a.bin, a.fit, a.data, path, out, a.threads, a.mc)
        var[name] = {"model": m, "truth": path, "out": out, "command": cmd.strip()}
        cmds.append(cmd.strip())
    write_json_atomic(os.path.join(a.out_dir, "variants.json"), var)
    write_json_atomic(os.path.join(a.out_dir, "models.json"), {k: v["model"] for k, v in var.items()})
    sh = os.path.join(a.out_dir, "eval_commands.sh")
    with open(sh, "w") as fh:
        fh.write("#!/bin/bash\n# eval-only rescoring: explicit form, NO --manifest, separate --out per model (the fit's eval.bin is never touched)\nset -u\n")
        for c in cmds:
            fh.write(c + " || echo \"FAILED: %s\" >&2\n" % c.split(" --truth ")[1].split(" ")[0])
    print("%d variants -> %s" % (len(var), a.out_dir)); print("\n".join(cmds)); return 0


def compare(a):
    var = jload(a.variants); sc = jload(a.score)
    core = {s["name"]: s for s in sc["scores"]}
    rows = []
    for name in var:
        ep = var[name]["out"] + ".json"
        r = {"name": name, "model": var[name]["model"], "size": len(var[name]["model"])}
        try:
            e = jload(ep); Fe = e["selection"]["F_S0"]
            r["engine_F"] = Fe; r["engine_status"] = e.get("status")
            r["S0_dropped_columns"] = e["selection"].get("S0_dropped_columns")
        except (OSError, KeyError, ValueError) as ex:
            r["error"] = "no engine value (%s: %s)" % (ep, ex); Fe = None
        Fc = (core.get(name) or {}).get("F")
        r["core_F"] = Fc; r["core_note"] = (core.get(name) or {}).get("note")
        r["abs_diff"] = abs(Fe - Fc) if Fe is not None and Fc is not None else None
        r["pass"] = r["abs_diff"] is not None and r["abs_diff"] <= a.tol and r.get("S0_dropped_columns", 1) == 0
        rows.append(r)
    res = {"tol": a.tol, "rows": rows, "max_abs_diff": max([r["abs_diff"] for r in rows if r["abs_diff"] is not None] or [None]), "pass": bool(rows) and all(r["pass"] for r in rows)}
    write_json_atomic(os.path.join(os.path.dirname(os.path.abspath(a.variants)), "identity.json"), res)
    for r in rows:
        print("%-22s size %2d  engine %s  core %s  |dF| %s  dropped %s  %s" % (r["name"], r["size"], r.get("engine_F", "NA"), r["core_F"], r["abs_diff"], r.get("S0_dropped_columns"), "ok" if r["pass"] else "FAIL"))
    print("identity: %s (max |dF| = %s, tol %g)" % ("PASS" if res["pass"] else "FAIL", res["max_abs_diff"], a.tol))
    return 0 if res["pass"] else 3


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sp = ap.add_subparsers(dest="cmd", required=True)
    m = sp.add_parser("make"); m.add_argument("--truth", required=True); m.add_argument("--out-dir", required=True); m.add_argument("--p", type=int)
    m.add_argument("--drop", type=int); m.add_argument("--null-col", type=int); m.add_argument("--random-size", type=int, default=10)
    m.add_argument("--seed", type=int, default=1); m.add_argument("--models"); m.add_argument("--only"); m.add_argument("--no-default-models", action="store_true")
    m.add_argument("--bin", default="smcbvs4"); m.add_argument("--fit", default="fit.bin"); m.add_argument("--data", default="data.bin"); m.add_argument("--threads", type=int, default=4)
    m.add_argument("--mc", default="", help="extra eval args, e.g. '--n-draws 200 --n-x 100 --n-test 200'")
    c = sp.add_parser("compare"); c.add_argument("--variants", required=True)
    c.add_argument("--score", required=True); c.add_argument("--tol", type=float, default=1e-8)
    a = ap.parse_args(argv)
    return make(a) if a.cmd == "make" else compare(a)


if __name__ == "__main__":
    sys.exit(main())
