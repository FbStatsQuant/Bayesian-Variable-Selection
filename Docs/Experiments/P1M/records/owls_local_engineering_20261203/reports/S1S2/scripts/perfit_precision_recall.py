#!/usr/bin/env python3
"""perfit_precision_recall.py -- per-fit precision and recall for S1/S2, all methods, from the record JSONs (read-only).
precision = TP/(TP+FP) (NA when n_selected = 0), recall = TP/(TP+FN) = TP/s0, F1 = 2TP/(2TP+FP+FN).
Writes reports/S1S2/final/perfit_precision_recall_S{1,2}.tsv. Usage: perfit_precision_recall.py [--out DIR]"""
import json, glob, os, sys, csv
ENG = "/home/fb31/Bayesian-Variable-Selection/_local/engineering"; RUNS = f"{ENG}/runs/S1S2"
OUT = sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else f"{ENG}/reports/S1S2/final"
METHODS = ["smcbvs", "asi", "lasso_cv", "scad", "susie", "bas_mc3"]
cols = ["suite", "setting_id", "rep", "method", "status", "n_selected", "s0", "TP", "FP", "FN", "precision", "recall", "F1", "exact", "file"]
def num(x):
    return x if isinstance(x, (int, float)) and not isinstance(x, bool) else None
for suite in (1, 2):
    rows = []
    for m in METHODS:
        for f in sorted(glob.glob(f"{RUNS}/{m}/S{suite}_*/rep_*.json")):
            d = json.load(open(f)); tp, fp, fn = num(d.get("TP")), num(d.get("FP")), num(d.get("FN"))
            ok = None not in (tp, fp, fn)
            prec = (tp / (tp + fp) if tp + fp > 0 else None) if ok else None
            rec = (tp / (tp + fn) if tp + fn > 0 else None) if ok else None
            f1 = (2 * tp / (2 * tp + fp + fn) if 2 * tp + fp + fn > 0 else None) if ok else None
            rows.append([suite, d.get("setting_id"), d.get("rep"), m, " ".join(str(d.get("status")).split()), d.get("n_selected"), d.get("s0"),
                         tp, fp, fn, prec, rec, f1, d.get("success"), os.path.relpath(f, ENG)])
    p = f"{OUT}/perfit_precision_recall_S{suite}.tsv"
    with open(p, "w", newline="") as fh:
        w = csv.writer(fh, delimiter="\t", lineterminator="\n"); w.writerow(cols)
        for r in rows: w.writerow(["NA" if v is None else (f"{v:.6g}" if isinstance(v, float) else v) for v in r])
    from collections import Counter
    c = Counter(r[3] for r in rows); na = Counter(r[3] for r in rows if r[10] is None)
    print(p, len(rows), dict(c), "precision NA (n_selected=0 or missing TP/FP):", dict(na))
