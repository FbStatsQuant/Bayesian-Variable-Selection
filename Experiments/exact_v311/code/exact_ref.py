"""exact_ref.py -- the reference answer (oracle_score.py), its comparison with the C++ program, and the score checks.

  python exact_ref.py enum --root ROOT --bundle BUNDLE --id g1_p18_k01
      reads data/<id>/ and exact/<id>.cpp.json, writes exact/<id>.ref.json. Exit code 4 if any check fails.
  python exact_ref.py fits --root ROOT --bundle BUNDLE [--id ID ...]
      scores the models of all finished fits with the reference program, writes exact/<id>.scores.json. Exit code 4 if a
      score of the sampler is off.

Models are written with columns counted from 1, as in R. oracle_score.py counts from 0: its column j is j + 1 here. The
two functions to_zero and to_one below are the only place where this is converted.
"""
import argparse
import hashlib
import json
import math
import os
import sys
import time

import mpmath as mp
import numpy as np

TOL = 1e-8          # agreement of numbers
NEAR = 1e-6         # HPM gap below which the scores are looked at with 80 digits
TIE_DIGITS = 60     # equal to this many digits = exact tie
MPM_TOL = 1e-8      # exact PIP this close to 0.5: MPM unresolved


def to_zero(model):
    return tuple(int(j) - 1 for j in model)


def to_one(model):
    return tuple(int(j) + 1 for j in model)


def text_to_model(s):
    return tuple(int(j) for j in s.split(";")) if s else ()


def sha256(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def write_json(obj, path):
    tmp = "%s.tmp%d" % (path, os.getpid())
    with open(tmp, "w") as f:
        json.dump(obj, f, indent=1)          # Python writes the shortest text that gives the same double
    os.replace(tmp, path)


def check_bundle(bundle):
    """Check every file against SHA256SUMS; one hash per part, computed as in common.R."""
    with open(os.path.join(bundle, "SHA256SUMS")) as f:
        lines = f.read().splitlines()
    parts = {}
    for line in lines:
        h, name = line.split("  ", 1)
        if sha256(os.path.join(bundle, name)) != h:
            sys.exit("wrong hash: " + name)
        parts.setdefault(name.split("/")[0], []).append(line)
    one = lambda k: hashlib.sha256("\n".join(sorted(parts[k])).encode()).hexdigest()
    return {"core": one("core"), "enum": one("enum"), "oracle": one("oracle_score.py"), "code": one("code")}


def load_data(root, ds):
    d = os.path.join(root, "data", ds)
    with open(os.path.join(d, "meta.json")) as f:
        meta = json.load(f)
    for v in ("X", "y"):
        if sha256(os.path.join(d, v + ".bin")) != meta["sha256_" + v]:
            sys.exit("DATA_HASH: %s of %s does not match meta.json" % (v, ds))
    X = np.fromfile(os.path.join(d, "X.bin"), dtype="<f8").reshape((meta["n"], meta["p"]), order="F")
    y = np.fromfile(os.path.join(d, "y.bin"), dtype="<f8")
    return np.asarray(X, dtype=float), np.asarray(y, dtype=float), meta


# --- the rules for ambiguous decisions (section 3.2) -----------------------------------------------------------------

def decide_hpm(near, score80):
    """Exact HPM among the models within NEAR of the best. score80(model) gives the 80-digit score.

    Higher score; if the scores are equal to TIE_DIGITS digits: fewer predictors, then the lexicographically smaller set.
    Returns (model, number of exactly tied models)."""
    with mp.workdps(80):
        s = {m: score80(m) for m in near}
        best = max(s.values())
        tied = [m for m in near if abs(s[m] - best) <= mp.mpf(10) ** (-TIE_DIGITS) * abs(best)]
    return min(tied, key=lambda m: (len(m), m)), len(tied)


def decide_mpm(pips):
    """(MPM, unresolved) from the exact PIPs; pips[j] belongs to column j + 1."""
    unresolved = any(abs(q - 0.5) <= MPM_TOL for q in pips)
    return [j + 1 for j, q in enumerate(pips) if q > 0.5], unresolved


# --- mode enum -------------------------------------------------------------------------------------------------------

def slot_absent(root, ds):
    """True if ds is a slot of a D3 cell that ran out of candidates (the cell then has fewer than 20 data sets)."""
    if "_k" not in ds or os.path.isdir(os.path.join(root, "data", ds)):
        return False
    f = os.path.join(root, "data", "search_%s.json" % ds.split("_k")[0].replace("test_", ""))
    if not os.path.exists(f):
        return False
    with open(f) as h:
        st = json.load(h)
    return st["exhausted"] and int(ds.split("_k")[1]) > st["n_success"]


def run_enum(args, oracle):
    if slot_absent(args.root, args.id):
        print("no such data set (short D3 cell):", args.id)
        return 0
    start = (time.perf_counter(), time.process_time())
    out = os.path.join(args.root, "exact", args.id + ".ref.json")
    X, y, meta = load_data(args.root, args.id)
    with open(os.path.join(args.root, "exact", args.id + ".cpp.json")) as f:
        cpp = json.load(f)
    if cpp["sha256_X"] != meta["sha256_X"] or cpp["sha256_y"] != meta["sha256_y"]:
        sys.exit("DATA_HASH: the C++ result was made from other bytes")
    if os.path.exists(out):
        with open(out) as f:
            old = json.load(f)
        if old["sha256_X"] == meta["sha256_X"] and old["sha256_y"] == meta["sha256_y"]:
            print("exists:", args.id, "pass" if old["pass"] else "FAIL")
            return 0 if old["pass"] else 4
        sys.exit(out + " was made from other data")

    # 1. reference enumeration
    t0 = (time.perf_counter(), time.process_time())
    sc = oracle.Scorer(X, y)
    ex = sc.enumerate_exact()
    t_enum = (time.perf_counter() - t0[0], time.process_time() - t0[1])
    if ex["status"] != "exact":
        sys.exit("reference program: status " + ex["status"])
    retained = [j + 1 for j in ex["original_indices"]]
    pips = ex["pips"]
    ref_first = to_one(ex["hpm"])
    log_z = ex["log_Z_full"]

    # 2. the HPM, with 80 digits if another model is within NEAR
    top_models = [text_to_model(s) for s in cpp["top_model"]]
    ref_score = lambda m: sc.score(to_zero(m))
    cache80 = {}

    def mp80(m):
        if m not in cache80:
            r = oracle.mp_reference(X, y, to_zero(m))
            with mp.workdps(80):
                cache80[m] = {"score": mp.mpf(r["score"]), "log_m": mp.mpf(r["log_m"]), "text": r["score"]}
        return cache80[m]

    t0 = (time.perf_counter(), time.process_time())
    near = [m for m, s in zip(top_models, cpp["top_score"]) if s >= cpp["hpm_score"] - NEAR]
    if ref_first not in near:
        near.append(ref_first)
    ambiguous = ex["hpm_margin"] < NEAR or cpp["margin"] < NEAR
    near_truncated = len(near) >= len(top_models) and len(top_models) < ex["enumerated"]
    hpm, n_tied = decide_hpm(near, lambda m: mp80(m)["score"]) if ambiguous else (ref_first, 1)

    # 3. 80-digit scores: empty model, exact HPM, three closest competitors
    competitors = [m for m in top_models if m != hpm][:3]
    precise = []
    for m in dict.fromkeys([(), hpm] + competitors):          # without repeats; the empty model comes first
        r = mp80(m)
        cpp_score = cpp["top_score"][top_models.index(m)] if m in top_models else None
        row = {"model": list(m), "score_80": r["text"], "ref_error": float(ref_score(m) - r["score"]),
               "cpp_error": None if cpp_score is None else float(cpp_score - r["score"])}
        if m == ():
            row["ref_log_m_error"] = float(sc.log_m_empty - r["log_m"])
            row["cpp_log_m_error"] = float(cpp["log_m0"] - r["log_m"])
        precise.append(row)
    t_mp = (time.perf_counter() - t0[0], time.process_time() - t0[1])

    # 4. checks
    ok = lambda x: x is not None and abs(x) <= TOL
    pip_diff = max(abs(pips[j - 1] - q) for j, q in zip(cpp["retained"], cpp["pip"])) if retained == cpp["retained"] else None
    mpm, unresolved = decide_mpm(pips)
    cpp_hpm = tuple(cpp["hpm"])
    same_hpm = cpp_hpm == ref_first or (ambiguous and cpp_hpm in near and ref_first in near)
    checks = {
        "same_retained_columns": retained == cpp["retained"],
        "same_number_of_models": ex["enumerated"] == cpp["n_models"],
        "log_Z": ok(log_z - cpp["log_Z"]),
        "log_m0": ok(sc.log_m_empty - cpp["log_m0"]),
        "pips": ok(pip_diff),
        "best_score": ok(ex["hpm_score"] - cpp["hpm_score"]),
        "hpm": same_hpm,
        "score_gap": ok(ex["hpm_margin"] - cpp["margin"]),
        "mpm": unresolved or mpm == cpp["mpm"],
        "digits80_ref": all(ok(r["ref_error"]) for r in precise) and ok(precise[0]["ref_log_m_error"]),
        "digits80_cpp": all(r["cpp_error"] is None or ok(r["cpp_error"]) for r in precise) and ok(precise[0]["cpp_log_m_error"]),
        "near_tie_list_complete": not (ambiguous and near_truncated),
    }
    if meta["g"] == 3:          # the reference confirms the PIP of c that the search accepted
        checks["d3_pip_of_c"] = ok(pips[meta["positions"]["c"] - 1] - meta["f_search"])
    passed = all(checks.values())

    # 5. description of the posterior (section 3.1)
    score = ref_score(hpm)
    cum, n90 = 0.0, None
    for i, s in enumerate(cpp["top_score"]):
        cum += math.exp(s - log_z)
        if cum >= 0.9:
            n90 = i + 1
            break
    dist = [abs(q - 0.5) for q in pips]
    j_near = int(np.argmin(dist))
    K = cpp["K"]
    describe = {"hpm_probability": math.exp(score - log_z), "score_gap": ex["hpm_margin"],
                "n_models_90": n90, "n_models_90_text": str(n90) if n90 else "more than %d" % len(top_models),
                "nearest_pip_distance": dist[j_near], "nearest_pip_column": j_near + 1,
                "mass_at_K": cpp["size_mass"][K], "mass_at_K_minus_1": cpp["size_mass"][K - 1], "mass_at_K_minus_2": cpp["size_mass"][K - 2],
                "mean_size": float(sum(pips))}
    if meta["g"] == 2:
        c, last = meta["positions"]["c"], meta["p"]
        describe["d2_pip_c"], describe["d2_pip_copy"] = pips[c - 1], pips[last - 1]
        describe["d2_split"] = pips[c - 1] >= 0.10 and pips[last - 1] >= 0.10
    write_json({"id": args.id, "sha256_X": meta["sha256_X"], "sha256_y": meta["sha256_y"], "code": args.code,
                "pass": passed, "checks": checks,
                "differences": {"log_Z": log_z - cpp["log_Z"], "log_m0": sc.log_m_empty - cpp["log_m0"], "max_pip": pip_diff,
                                "best_score": ex["hpm_score"] - cpp["hpm_score"], "score_gap": ex["hpm_margin"] - cpp["margin"],
                                "mean_size_vs_cpp_sizes": float(sum(pips)) - sum(k * m for k, m in enumerate(cpp["size_mass"]))},
                "retained": retained, "K": K, "n_models": ex["enumerated"], "log_Z": log_z, "log_m0": sc.log_m_empty, "pip": pips,
                "hpm": list(hpm), "hpm_score": score, "hpm_ambiguous": ambiguous, "n_tied": n_tied, "hpm_first_ref": list(ref_first),
                "mpm": mpm, "mpm_unresolved": unresolved, "size_mass": cpp["size_mass"], "describe": describe, "digits80": precise,
                "seconds": {"enum_elapsed": t_enum[0], "enum_cpu": t_enum[1], "digits80_elapsed": t_mp[0], "digits80_cpu": t_mp[1],
                            "digits80_models": len(cache80), "total_elapsed": time.perf_counter() - start[0], "total_cpu": time.process_time() - start[1]}}, out)
    print("reference %s: %s, %d models, enumeration %.1f s, 80 digits %.1f s for %d models" %
          (args.id, "pass" if passed else "FAIL " + ",".join(k for k, v in checks.items() if not v), ex["enumerated"], t_enum[0], t_mp[0], len(cache80)))
    return 0 if passed else 4


# --- mode fits -------------------------------------------------------------------------------------------------------

def attempt_done(d):
    """DONE exists and the files it names still have their hashes (same rule as attempt_done in common.R)."""
    if not os.path.exists(os.path.join(d, "DONE")):
        return False
    with open(os.path.join(d, "DONE")) as f:
        rows = [line.split("  ", 1) for line in f.read().splitlines()]
    return bool(rows) and all(os.path.exists(os.path.join(d, name)) and sha256(os.path.join(d, name)) == h for h, name in rows)


def finished_fits(root, ds):
    """(arm, s, extract) of every delivered fit of a data set, from its first complete attempt."""
    for arm in ("main", "T", "P"):
        base = os.path.join(root, "fits", arm, ds)
        for s in sorted(os.listdir(base)) if os.path.isdir(base) else []:
            for a in sorted(os.listdir(os.path.join(base, s))):
                d = os.path.join(base, s, a)
                if attempt_done(d):
                    with open(os.path.join(d, "extract.json")) as f:
                        x = json.load(f)
                    if x.get("status") == "completed":
                        yield arm, int(s[1:]), x
                    break


def run_fits(args, oracle):
    ids = args.ids or sorted(f[:-9] for f in os.listdir(os.path.join(args.root, "exact")) if f.endswith(".ref.json"))
    bad = 0
    for ds in ids:
        start = (time.perf_counter(), time.process_time())
        X, y, meta = load_data(args.root, ds)
        with open(os.path.join(args.root, "exact", ds + ".ref.json")) as f:
            ref = json.load(f)
        sc = oracle.Scorer(X, y)
        cache = {}

        def score(m):
            m = tuple(sorted(m))
            if m not in cache:
                cache[m] = sc.score(to_zero(m))
            return cache[m]

        rows = []
        for arm, s, x in finished_fits(args.root, ds):
            top = [text_to_model(t) for t in x["top_store_models"]]
            err = [a - score(m) for m, a in zip(top, x["top_store_scores"])]
            row = {"arm": arm, "s": s,
                   # technical part: is the sampler's score formula right?
                   "checks": {"hpm_score_error": x["hpm_F"] - score(x["hpm"]), "log_m0_error": x["log_m0"] - sc.log_m_empty,
                              "top_store_max_error": max(abs(e) for e in err), "n_top_store": len(top), "distinct": len(set(top)) == len(top)},
                   # accuracy part: not read by gate_check.R
                   "accuracy": {"hpm_regret": score(ref["hpm"]) - score(x["hpm"]), "hpm_score_ref": score(x["hpm"]),
                                "mpm_score_ref": score(x["mpm"]) if len(x["mpm"]) <= sc.K else None,
                                "exact_mpm_score_ref": score(ref["mpm"]) if len(ref["mpm"]) <= sc.K else None,
                                "mass_found": math.fsum(math.exp(score(m) - ref["log_Z"]) for m in set(top))}}
            c = row["checks"]
            c["pass"] = abs(c["hpm_score_error"]) <= TOL and abs(c["log_m0_error"]) <= TOL and c["top_store_max_error"] <= TOL and c["distinct"]
            bad += not c["pass"]
            rows.append(row)
        write_json({"id": ds, "sha256_X": meta["sha256_X"], "sha256_y": meta["sha256_y"], "fits": rows,
                    "elapsed_s": time.perf_counter() - start[0], "cpu_s": time.process_time() - start[1]},
                   os.path.join(args.root, "exact", ds + ".scores.json"))
        print("scores %s: %d fits, %d with a wrong score" % (ds, len(rows), sum(not r["checks"]["pass"] for r in rows)))
    return 4 if bad else 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["enum", "fits"])
    ap.add_argument("--root", required=True)
    ap.add_argument("--bundle", required=True)
    ap.add_argument("--id", action="append", dest="ids")
    args = ap.parse_args()
    args.code = check_bundle(args.bundle)
    sys.dont_write_bytecode = True          # leave the bundle as it is
    sys.path.insert(0, args.bundle)
    import oracle_score
    if args.mode == "fits":
        return run_fits(args, oracle_score)
    code = 0
    for args.id in args.ids or []:
        code = max(code, run_enum(args, oracle_score))
        if code:
            break                           # a failed check stops the study (section 3.2)
    return code


if __name__ == "__main__":
    sys.exit(main())
