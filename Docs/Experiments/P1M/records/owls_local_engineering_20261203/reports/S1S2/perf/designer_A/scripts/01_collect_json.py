#!/usr/bin/env python3
# 01_collect_json.py -- one row per SMC-BVS record (json only), written to out/smcbvs_records.tsv
import json, glob, os, sys, csv
E = "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
out = sys.argv[1]
rows = []
for f in sorted(glob.glob(E + "/runs/S1S2/smcbvs/S*/rep_*.json")):
    d = json.load(open(f))
    s = d.get("summary", {}) or {}; dp = d.get("diag_post", {}) or {}; dd = d.get("diag_data", {}) or {}
    snr3 = d.get("snr_three_ways", {}) or {}
    def L(v):
        if v is None: return ""
        if not isinstance(v, list): v = [v]
        return ",".join(map(str, v))
    def g(x, k):
        v = x.get(k); return "NA" if v is None or isinstance(v, (dict, list)) else v
    rows.append(dict(setting_id=d["setting_id"], rep=d["rep"], status=d["status"], n=d["n"], p=d["p"], s0=d["s0"],
        nu_pop=g(snr3, "nu_pop"), nu_sample=g(snr3, "nu_sample"), sigma2=d.get("sigma2", "NA"),
        support=L(d.get("support")), selected=L(d.get("selected")),
        hpm=L(s.get("hpm")),
        TP=d.get("TP"), FP=d.get("FP"), FN=d.get("FN"), success=int(bool(d.get("success"))),
        runtime_sec=d.get("runtime_sec", "NA"), tier=g(s, "tier"), escalated=int(bool(s.get("escalated"))),
        N=g(s, "N_particles"), n_stages=g(s, "n_stages_final"), min_ess_over_N=g(s, "min_ess_over_N"),
        log_Z=g(s, "log_Z"), log_Z_r_sd=g(s, "log_Z_r_sd"), eflags=L(d.get("eflags")).replace(",","|"),
        warnings=str(s.get("engine_warnings", "")).replace("\t", " "),
        logpost_S0=g(dp, "logpost_S0"), logpost_sel=g(dp, "logpost_selected"), logpost_hpm=g(dp, "logpost_hpm"),
        pi_S0=g(dp, "pi_S0"), min_true_pip=g(dp, "min_true_pip"), max_null_pip=g(dp, "max_null_pip"),
        sum_pip=g(dp, "sum_pip"), beta_min_ratio=g(dd, "beta_min_ratio"), lambda_min_S0=g(dd, "lambda_min_S0"),
        max_corr_null_true=g(dd, "max_abs_corr_null_true"), failure_type=d.get("failure_type", "NA"),
        data_md5=d.get("data_md5", "NA"), host=d.get("host", "NA")))
with open(out, "w", newline="") as fh:
    w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()), delimiter="\t"); w.writeheader(); w.writerows(rows)
print(len(rows), "rows ->", out)
