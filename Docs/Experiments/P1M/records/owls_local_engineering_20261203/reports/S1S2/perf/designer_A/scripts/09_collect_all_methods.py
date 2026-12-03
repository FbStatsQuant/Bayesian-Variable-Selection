#!/usr/bin/env python3
# 09_collect_all_methods.py -- read-only pass over E/runs/S1S2/<method>/<setting>/rep_RRR.json for all six methods.
# Output: out/all_methods_records.tsv (one row per fit). _superseded is a sibling directory and is not read.
import json, glob, os
E = "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; D = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def L(v): return [] if v is None else (v if isinstance(v, list) else [v])
cols = ["method", "setting_id", "rep", "status", "n_selected", "TP", "FP", "FN", "success", "runtime_sec", "wall_sec_harness", "failure_type",
        "min_true_pip", "max_null_pip", "sum_pip", "host", "started", "finished", "data_md5", "selected"]
with open(os.path.join(D, "out/all_methods_records.tsv"), "w") as out:
    out.write("\t".join(cols) + "\n")
    for m in ["smcbvs", "asi", "bas_mc3", "susie", "lasso_cv", "scad"]:
        n = 0
        for f in sorted(glob.glob(f"{E}/runs/S1S2/{m}/S*/rep_*.json")):
            r = json.load(open(f)); dp = r.get("diag_post") or {}
            row = dict(method=m, setting_id=r.get("setting_id"), rep=r.get("rep"), status=r.get("status"), n_selected=r.get("n_selected"), TP=r.get("TP"), FP=r.get("FP"),
                       FN=r.get("FN"), success=r.get("success"), runtime_sec=r.get("runtime_sec"), wall_sec_harness=r.get("wall_sec_harness"), failure_type=r.get("failure_type"),
                       min_true_pip=dp.get("min_true_pip"), max_null_pip=dp.get("max_null_pip"), sum_pip=dp.get("sum_pip"), host=r.get("host"), started=r.get("started"),
                       finished=r.get("finished"), data_md5=r.get("data_md5"), selected=",".join(str(x) for x in L(r.get("selected"))))
            out.write("\t".join("NA" if row[c] is None else " ".join(str(row[c]).split()) for c in cols) + "\n"); n += 1
        print(m, n)
