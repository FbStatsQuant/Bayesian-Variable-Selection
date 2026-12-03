# compute per-fit selection metrics (Hamming, TP, FP, FN, F1) for S2 and S1-interim SMC-BVS; no reruns, reads json only.
import json, os, csv, sys
E = "/home/fb31/Bayesian-Variable-Selection/_local/engineering"
REP = E + "/reports/S1S2"
STG = E + "/staging/S1_interim_20261127T014708Z"
OUT = sys.argv[1]

def rec(f, s0):
    """per-fit metrics; failed/missing/unreadable -> empty selection."""
    if f is not None and os.path.exists(f):
        try: r = json.load(open(f))
        except Exception: r = {"status": "failed: unreadable"}
    else: r = {"status": "missing"}
    ok = r.get("status") == "ok"
    if ok:
        TP, FP, FN = int(r["TP"]), int(r["FP"]), int(r["FN"]); suc = bool(r["success"]); nsel = int(r["n_selected"])
        assert TP + FN == s0 and TP + FP == nsel, (f, r)
    else:
        TP, FP, FN, suc, nsel = 0, 0, s0, False, 0
    F1 = 2 * TP / (2 * TP + FP + FN)
    if suc: assert F1 == 1.0 and FP == 0 and FN == 0, f
    return dict(ok=ok, suc=suc, TP=TP, FP=FP, FN=FN, H=FP + FN, F1=F1, nsel=nsel, status=r.get("status"))

def agg(rs):
    k = len(rs); m = lambda key: sum(x[key] for x in rs) / k
    d = dict(fits=k, successes=sum(x["suc"] for x in rs), mean_hamming=m("H"), mean_TP=m("TP"), mean_FP=m("FP"),
             mean_FN=m("FN"), mean_F1=m("F1"), mean_n_selected=m("nsel"),
             frac_empty=sum(x["nsel"] == 0 for x in rs) / k, frac_FP0=sum(x["FP"] == 0 for x in rs) / k,
             n_failed_or_missing=sum(not x["ok"] for x in rs))
    assert abs(d["mean_hamming"] - d["mean_FP"] - d["mean_FN"]) < 1e-12
    return d

def wtsv(path, rows, cols):
    with open(path, "w", newline="") as fh:
        w = csv.writer(fh, delimiter="\t", lineterminator="\n"); w.writerow(cols)
        for r in rows: w.writerow([r[c] for c in cols])

# ---------------- S2 ----------------
S = list(csv.DictReader(open(REP + "/S2_smcbvs_settings.tsv"), delimiter="\t"))
s2 = []  # per-record
for st in S:
    s0 = int(st["s"])
    for rp in range(1, 101):
        x = rec(f"{E}/runs/S1S2/smcbvs/{st['setting_id']}/rep_{rp:03d}.json", s0)
        x.update(setting_id=st["setting_id"], rep=rp, n=int(st["n"]), s0=s0, rho=st["rho"], beta_type=st["beta_type"], nu=st["nu"])
        s2.append(x)
assert len(s2) == 12000
rows = []
for st in S:
    rs = [x for x in s2 if x["setting_id"] == st["setting_id"]]
    d = agg(rs); assert d["successes"] == int(st["successes"]), st["setting_id"]
    assert abs(d["mean_TP"] + d["mean_FN"] - int(st["s"])) < 1e-12
    rows.append(dict(setting_id=st["setting_id"], n=st["n"], p=st["p"], s0=st["s"], rho=st["rho"], beta_type=st["beta_type"], nu=st["nu"],
                     denominator=d["fits"], **{k: v for k, v in d.items() if k != "fits"}))
cols = ["setting_id", "n", "p", "s0", "rho", "beta_type", "nu", "denominator", "successes", "mean_hamming", "mean_TP", "mean_FP", "mean_FN",
        "mean_F1", "mean_n_selected", "frac_empty", "frac_FP0", "n_failed_or_missing"]
wtsv(OUT + "/S2_settings_metrics.tsv", rows, cols)
# pooled groups for S2 section c + finding 2 + headline
def grp(lab, pred):
    rs = [x for x in s2 if pred(x)]; d = agg(rs); d["group"] = lab; return d
G = [grp("all S2", lambda x: True), grp("n = 100", lambda x: x["n"] == 100), grp("n = 50", lambda x: x["n"] == 50)]
NUS = ["0.05", "0.09", "0.14", "0.25", "0.42", "0.71", "1.22", "2.07", "3.52", "6"]
for n in (50, 100):
    for nu in NUS: G.append(grp(f"n = {n}, ν = {nu}", lambda x, n=n, nu=nu: x["n"] == n and x["nu"] == nu))
for n in (100, 50):
    for rho in ("0", "0.35", "0.7"):
        for bt in ("1", "2"): G.append(grp(f"n = {n}, ρ = {rho}, beta-type {bt}", lambda x, n=n, rho=rho, bt=bt: x["n"] == n and x["rho"] == rho and x["beta_type"] == bt))
for n in (50, 100):
    for rho in ("0", "0.35", "0.7"): G.append(grp(f"nu6 n = {n}, ρ = {rho}", lambda x, n=n, rho=rho: x["n"] == n and x["rho"] == rho and x["nu"] == "6"))
G.append(grp("nu6 all", lambda x: x["nu"] == "6"))
for n in (50, 100):
    for lo in (True, False): G.append(grp(f"n = {n}, ν {'≤ 1.22' if lo else '≥ 2.07'}", lambda x, n=n, lo=lo: x["n"] == n and ((float(x["nu"]) <= 1.22) == lo)))
gcols = ["group", "fits", "successes", "mean_hamming", "mean_TP", "mean_FP", "mean_FN", "mean_F1", "mean_n_selected", "frac_empty", "frac_FP0", "n_failed_or_missing"]
wtsv(OUT + "/S2_groups.tsv", G, gcols)

# ---------------- S1 interim ----------------
S1 = list(csv.DictReader(open(REP + "/S1_smcbvs_interim_settings.tsv"), delimiter="\t"))
pend = {(r["setting_id"], int(r["rep"])) for r in csv.DictReader(open(STG + "/pending.tsv"), delimiter="\t")}
assert len(pend) == 19
s1 = []
for st in S1:
    for rp in range(1, 101):
        if (st["setting_id"], rp) in pend: continue   # pending: excluded from the interim denominator (incl. S1_08 reps 12, 17 timeout jsons)
        f = f"{STG}/smcbvs/{st['setting_id']}/rep_{rp:03d}.json"
        x = rec(f, 10); x.update(setting_id=st["setting_id"], rep=rp, n=int(st["n"]), p=int(st["p"]), snr=float(st["snr"]), final=st["final"] == "TRUE")
        s1.append(x)
assert len(s1) == 1581
rows1 = []
for st in S1:
    rs = [x for x in s1 if x["setting_id"] == st["setting_id"]]
    d = agg(rs); assert d["fits"] == int(st["finished"]) and d["successes"] == int(st["successes"]), st["setting_id"]
    assert abs(d["mean_TP"] + d["mean_FN"] - 10) < 1e-12
    rows1.append(dict(setting_id=st["setting_id"], n=st["n"], p=st["p"], snr=st["snr"], s0=10, final=st["final"], denominator=d["fits"],
                      **{k: v for k, v in d.items() if k != "fits"}))
wtsv(OUT + "/S1_settings_metrics.tsv", rows1, ["setting_id", "n", "p", "snr", "s0", "final", "denominator", "successes", "mean_hamming", "mean_TP",
     "mean_FP", "mean_FN", "mean_F1", "mean_n_selected", "frac_empty", "frac_FP0", "n_failed_or_missing"])
def grp1(lab, pred):
    rs = [x for x in s1 if pred(x)]; d = agg(rs); d["group"] = lab; d["all_final"] = all(x["final"] for x in rs); return d
G1 = [grp1("all S1", lambda x: True), grp1("p = 500", lambda x: x["p"] == 500), grp1("p = 5000", lambda x: x["p"] == 5000),
      grp1("SNR <= 1", lambda x: x["snr"] <= 1), grp1("SNR >= 2", lambda x: x["snr"] >= 2)]
wtsv(OUT + "/S1_groups.tsv", G1, gcols + ["all_final"])
# per-fit rows for the E-flag fits (section d) and the success check
ef = [("S1_06", 28), ("S1_07", 23), ("S1_08", 92), ("S1_10", 54), ("S1_14", 51), ("S1_15", 5), ("S1_16", 4)]
with open(OUT + "/S1_eflag_fits.tsv", "w") as fh:
    fh.write("setting_id\trep\tsuc\tTP\tFP\tFN\tH\tF1\n")
    for s, rp in ef:
        x = [y for y in s1 if y["setting_id"] == s and y["rep"] == rp][0]
        fh.write(f"{s}\t{rp}\t{x['suc']}\t{x['TP']}\t{x['FP']}\t{x['FN']}\t{x['H']}\t{x['F1']}\n")
# distribution facts
def facts(lab, rs):
    from collections import Counter
    print(lab, "n_selected dist:", sorted(Counter(x["nsel"] for x in rs).items())[:15], "FP dist:", sorted(Counter(x["FP"] for x in rs).items())[:10])
for snr in (0.5, 1): facts(f"S1 SNR {snr}", [x for x in s1 if x["snr"] == snr])
for snr in (2, 3): facts(f"S1 SNR {snr}", [x for x in s1 if x["snr"] == snr])
for n in (50, 100):
    for nu in ("0.05", "1.22", "2.07", "3.52", "6"): facts(f"S2 n={n} nu={nu}", [x for x in s2 if x["n"] == n and x["nu"] == nu])
print("S2 success fits:", sum(x["suc"] for x in s2), "all F1==1:", all(x["F1"] == 1 for x in s2 if x["suc"]))
print("S1 success fits:", sum(x["suc"] for x in s1), "all F1==1:", all(x["F1"] == 1 for x in s1 if x["suc"]))
print("S1 non-ok finished:", sum(not x["ok"] for x in s1), " S2 non-ok:", sum(not x["ok"] for x in s2))
