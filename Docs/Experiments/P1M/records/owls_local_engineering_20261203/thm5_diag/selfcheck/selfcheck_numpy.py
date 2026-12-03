"""THM5-DIAG independent self-check of E1 quantities (lead THM5-DIAG, 2026-12-01).
Independent code path: numpy (LAPACK slogdet / solve on the full matrices, no Cholesky update, no engine code), written
from the target's definition (M §5): F(S) = log varpi(|S|) + log m(S),
  log m(S) = log C_n - 1/2 [log det((n+1) X_S'X_S + I) - log det(X_S'X_S + I)] - nu log(2 b0 + y'y - n z_S' H^-1 z_S),
  z = X'y, H = (n+1) X_S'X_S + I, nu = a0 + n/2, a0 = b0 = 0.01, log C_n = a0 log(2 b0) + lgamma(a0+n/2) - n/2 log pi - lgamma(a0),
  log w(k) = -log 2 - log C(2p-1, k), log varpi(k) = log w(k) - log sum_{k<=K} C(p,k) w(k), K = min(p, floor(n/2)).
Input: the standardised X, y of the dataset (exported by thm5_e1_v3.R from v3_preprocess on the regenerated data).
Compares with the E1 CSVs: lattice.csv F (all 1024 subsets), null_top.csv dF1 top-20 at S0 and three other bases,
addition_odds.csv log-sum at S0 and S0+top null, deletion_odds.csv at S0, pair_interactions.csv top-10 |I| at S0.
usage: python3 -I selfcheck_numpy.py <X.bin> <y.bin> n p <E1 dir> <out.json>
"""
import csv, json, math, sys
import numpy as np
from math import lgamma, log, pi

Xf, yf, n, p, d, outp = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5], sys.argv[6]
X = np.fromfile(Xf, dtype=np.float64).reshape((p, n)).T  # R column-major
y = np.fromfile(yf, dtype=np.float64)
a0 = b0 = 0.01
nu = a0 + n / 2
logCn = a0 * log(2 * b0) + lgamma(a0 + n / 2) - (n / 2) * log(pi) - lgamma(a0)
K = min(p, n // 2)
lch = lambda N, k: lgamma(N + 1) - lgamma(k + 1) - lgamma(N - k + 1)
logw = [-log(2) - lch(2 * p - 1, k) for k in range(K + 1)]
terms = np.array([lch(p, k) + logw[k] for k in range(K + 1)])
logWK = terms.max() + log(np.exp(terms - terms.max()).sum())
logprior = [lw - logWK for lw in logw]
z = X.T @ y
yty = float(y @ y)

def F(S):
    S = sorted(S); k = len(S)
    if k == 0:
        return logprior[0] + logCn - nu * log(2 * b0 + yty)
    XS = X[:, S]; G = XS.T @ XS
    H = (n + 1) * G + np.eye(k); A = G + np.eye(k)
    ldH = np.linalg.slogdet(H)[1]; ldA = np.linalg.slogdet(A)[1]
    zS = z[S]; Q = yty - n * float(zS @ np.linalg.solve(H, zS))
    return logprior[k] + logCn - 0.5 * (ldH - ldA) - nu * log(2 * b0 + Q)

rd = lambda f: list(csv.DictReader(open(f"{d}/{f}")))
o2i = lambda o: int(o) - 1   # S2_090: no dropped columns, orig = internal + 1 (checked below)
res = {}
lat = rd("lattice.csv")
mx = 0.0
for r in lat:
    S = [o2i(x) for x in r["members_orig"].split(";")] if r["members_orig"] else []
    mx = max(mx, abs(F(S) - float(r["F"])))
res["lattice_F_n"] = len(lat); res["lattice_F_max_abs_diff"] = mx
S0 = [o2i(x) for x in lat[-1]["members_orig"].split(";")]
F0 = F(S0)
# top-20 by dF1 at four bases: exact rank list from a full independent scan over all nulls
nt = rd("null_top.csv")
out = []
for base in ["lat%d" % (len(lat) - 1), "lat0", "lat341", "lat682"]:
    m = int(base[3:]); A = [S0[i] for i in range(len(S0)) if m >> i & 1]
    FA = F(A)
    cand = [c for c in range(p) if c not in A and c not in S0]
    d1 = sorted(((F(A + [c]) - FA, c) for c in cand), key=lambda t: (-t[0], t[1]))[:20]
    rows = [r for r in nt if r["base_id"] == base and r["rank_by"] == "dF1"]
    same = [int(r["k_orig"]) for r in rows] == [c + 1 for _, c in d1]
    dd = max(abs(float(r["dF1"]) - v) for r, (v, _) in zip(rows, d1))
    out.append({"base": base, "rank_list_identical": same, "max_abs_dF1_diff": dd})
res["null_top20_dF1"] = out
# addition odds at S0 and at S0 + best null
ao = {r["base_id"]: r for r in rd("addition_odds.csv")}
odds = []
best = int([r for r in nt if r["base_id"] == "lat%d" % (len(lat) - 1) and r["rank_by"] == "dF1" and r["rank"] == "1"][0]["k_orig"]) - 1
for bid, A in [("S0", S0), ("S0+%d" % (best + 1), sorted(S0 + [best]))]:
    FA = F(A)
    v = np.array([F(A + [c]) - FA for c in range(p) if c not in A])
    L = v.max() + log(np.exp(v - v.max()).sum())
    odds.append({"base": bid, "log_sum_add_odds_numpy": L, "engine_fast": float(ao[bid]["log_sum_add_odds_fast"]),
                 "abs_diff": abs(L - float(ao[bid]["log_sum_add_odds_fast"])), "max_term_numpy": float(v.max()),
                 "max_term_engine": float(ao[bid]["max_term_log_engine"])})
res["addition_odds"] = odds
do = [r for r in rd("deletion_odds.csv") if r["base_id"] == "S0"]
res["deletion_odds_S0_max_abs_diff"] = max(abs((F([s for s in S0 if s != o2i(r["j_orig"])]) - F0) - float(r["log_del_odds"])) for r in do)
pi_ = [r for r in rd("pair_interactions.csv") if r["base_id"] == "S0"]
pi_.sort(key=lambda r: -abs(float(r["I"])))
pd = []
for r in pi_[:10]:
    k, l = o2i(r["k_orig"]), o2i(r["l_orig"])
    I = F(S0 + [k, l]) - F(S0 + [k]) - F(S0 + [l]) + F0
    pd.append(abs(I - float(r["I"])))
res["pair_I_top10_max_abs_diff"] = max(pd)
res["F_S0_numpy"] = F0; res["F_S0_engine"] = float(lat[-1]["F"])
json.dump(res, open(outp, "w"), indent=1)
print(json.dumps(res, indent=1))
