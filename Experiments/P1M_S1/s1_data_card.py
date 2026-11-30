#!/usr/bin/env python3
"""s1_data_card.py -- data card of an S1 raw.bin (run it inside the generation job, after s1_raw_writer.py).  Python 3 stdlib only.

  python3 -I s1_data_card.py --raw raw.bin --truth truth.json [--engine /path/smcbvs4] [--pairs 2000] [--seed 1] [--out card.json]

Checks (prep never checks the layout: ADVISER_A trap A), reading ONLY the columns it needs (X is 4 GB at p = 10^6; column j is the
contiguous n doubles at offset(X_cm) + 8 n j):
  1. container: `smcbvs4 info raw.bin --verify 1` (if --engine; rc and status recorded) and an independent re-parse of the header /
     table: kind 1, mode 0, sections X_cm f64 dims [n, p], y f64 [n], meta json; length == 8 n p.
  2. column-major layout and the AR(1) design: mean lag-1 correlation of ADJACENT columns (j, j+1) (for a permuted copy: of the columns at
     the permuted positions of j and j+1, from perm_inv.i32 next to truth.json; the OLS check uses truth.json's permuted S0 as is) over --pairs random j plus the pairs
     inside 1..11, expected rho = 0.6 (a row-major or transposed write gives ~ 0); lag-2 expected rho^2 = 0.36; sample column means ~ 0 and
     variances ~ 1.
  3. y = X beta + eps with sigma = 1: least squares of y on columns S0 (no intercept) -- every |bhat_j - beta_j| / se_j <= 4, residual
     variance RSS / (n - s0) in [0.8, 1.2] (sd of that ratio ~ sqrt(2/(n - s0)) = 0.064 at n = 500).
  Tolerances are explicit (TOL below; the lag tolerances grow to 5 x (1 - rho^(2k)) / sqrt(n x pairs) when that exceeds the base value, i.e. at tiny n); `pass` = all checks pass. Exit 0 if pass, 3 otherwise (the card is written either way).
"""
import argparse, hashlib, json, math, os, random, struct, subprocess, sys

TOL = {"lag1_abs": 0.02, "lag2_abs": 0.03, "col_mean_abs_z": 6.0, "col_var_rel": 0.25, "ols_z": 4.0, "resid_var": (0.8, 1.2)}
HDR = struct.Struct("<8sIIIIQ32s32s32s")
SEC = struct.Struct("<48sIIQQQQ32s8s")


def read_table(path):
    with open(path, "rb") as fh:
        h = fh.read(HDR.size)
        magic, ver, kind, mode, ns, fbytes, th, ch, rsv = HDR.unpack(h)
        tbl = fh.read(SEC.size * ns)
    ents = {}
    for i in range(ns):
        name, dt, nd, d0, d1, off, ln, sha, r8 = SEC.unpack_from(tbl, i * SEC.size)
        ents[name.split(b"\0")[0].decode()] = {"dtype": dt, "ndim": nd, "dims": (d0, d1), "offset": off, "length": ln}
    return {"magic": magic, "version": ver, "kind": kind, "mode": mode, "n_sections": ns, "file_bytes": fbytes}, ents


class Cols:
    def __init__(self, path, ent, n):
        self.fh = open(path, "rb"); self.off = ent["offset"]; self.n = n; self.cache = {}

    def col(self, j):                         # 1-based
        if j not in self.cache:
            self.fh.seek(self.off + 8 * self.n * (j - 1))
            b = self.fh.read(8 * self.n)
            if len(b) != 8 * self.n:
                raise ValueError("short read of column %d" % j)
            self.cache[j] = list(struct.unpack("<%dd" % self.n, b))
            if len(self.cache) > 4096:
                self.cache.pop(next(iter(self.cache)))
        return self.cache[j]


def mean(v):
    return sum(v) / len(v)


def corr(a, b):
    ma, mb = mean(a), mean(b)
    sab = sum((x - ma) * (y - mb) for x, y in zip(a, b))
    saa = sum((x - ma) ** 2 for x in a); sbb = sum((y - mb) ** 2 for y in b)
    return sab / math.sqrt(saa * sbb)


def solve_ols(cols, y):
    """No-intercept least squares via the normal equations (Cholesky). Returns (bhat, se, rss)."""
    k = len(cols); n = len(y)
    A = [[sum(a * b for a, b in zip(cols[i], cols[j])) for j in range(k)] for i in range(k)]
    c = [sum(a * b for a, b in zip(cols[i], y)) for i in range(k)]
    L = [[0.0] * k for _ in range(k)]
    for i in range(k):
        for j in range(i + 1):
            s = A[i][j] - sum(L[i][t] * L[j][t] for t in range(j))
            L[i][j] = math.sqrt(s) if i == j else s / L[j][j]

    def chol_solve(rhs):
        z = [0.0] * k
        for i in range(k):
            z[i] = (rhs[i] - sum(L[i][t] * z[t] for t in range(i))) / L[i][i]
        x = [0.0] * k
        for i in reversed(range(k)):
            x[i] = (z[i] - sum(L[t][i] * x[t] for t in range(i + 1, k))) / L[i][i]
        return x
    b = chol_solve(c)
    rss = sum((y[i] - sum(b[j] * cols[j][i] for j in range(k))) ** 2 for i in range(n))
    inv_diag = []
    for j in range(k):
        e = [0.0] * k; e[j] = 1.0
        inv_diag.append(chol_solve(e)[j])
    s2 = rss / (n - k)
    return b, [math.sqrt(s2 * d) for d in inv_diag], rss


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--raw", required=True); ap.add_argument("--truth", required=True); ap.add_argument("--engine")
    ap.add_argument("--pairs", type=int, default=2000); ap.add_argument("--seed", type=int, default=1); ap.add_argument("--out")
    a = ap.parse_args(argv)
    truth = json.load(open(a.truth)); S0 = [int(j) for j in truth["S0"]]; beta = [float(b) for b in truth["beta"]]
    rho = float((truth.get("generator_info") or {}).get("rho_generating", truth["rho"])); sigma = float(truth["sigma"])   # truth rho is 0 (IND) on a permuted copy
    card = {"raw": a.raw, "checks": {}}
    hdr, ents = read_table(a.raw)
    xe, ye = ents["X_cm"], ents["y"]
    n, p = xe["dims"]
    ok_struct = (hdr["kind"] == 1 and hdr["mode"] == 0 and hdr["version"] == 1 and sorted(ents) == ["X_cm", "meta", "y"] and xe["dtype"] == 1 and xe["ndim"] == 2
                 and xe["length"] == 8 * n * p and ye["dtype"] == 1 and ye["dims"] == (n, 0) and ye["length"] == 8 * n and hdr["file_bytes"] == os.path.getsize(a.raw))
    card.update({"n": n, "p": p, "header": {k: (v.decode().rstrip("\0") if isinstance(v, bytes) else v) for k, v in hdr.items()}})
    card["checks"]["container_structure"] = {"pass": bool(ok_struct), "X_cm_dims": list(xe["dims"]), "X_cm_bytes": xe["length"], "expected_bytes": 8 * n * p}
    if a.engine:
        r = subprocess.run([a.engine, "info", a.raw, "--verify", "1"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
        st = None
        try:
            st = json.loads(r.stdout).get("status")
        except ValueError:
            pass
        card["checks"]["engine_info_verify"] = {"pass": r.returncode == 0 and st == "completed", "rc": r.returncode, "status": st}
    X = Cols(a.raw, xe, n)
    pm = (truth.get("generator_info") or {}).get("permuted")
    pos = lambda j: j                                      # original AR(1) column j -> its column in the file
    if pm:                                                 # permuted copy (s1_raw_writer.py --permute): AR structure sits at inv[j]
        import array
        pj = json.load(open(os.path.join(os.path.dirname(os.path.abspath(a.truth)), pm["sidecar"])))
        inv = array.array("i"); inv.frombytes(open(os.path.join(os.path.dirname(os.path.abspath(a.truth)), pj["files"]["inverse"]), "rb").read())
        okp = len(inv) == p and sorted(inv) == list(range(1, p + 1)) and hashlib.sha256(inv.tobytes()).hexdigest() == pj["perm_inv_i32_sha256"]
        card["checks"]["permutation_sidecar"] = {"pass": bool(okp), "note": "perm_inv.i32 is a permutation of 1..p matching perm.json's sha256"}
        pos = lambda j: inv[j - 1]
        card["permuted"] = {"seed": pm["seed"], "S0_original": pm["S0_original"], "S0_permuted": truth["S0"]}
    with open(a.raw, "rb") as fh:
        fh.seek(ye["offset"]); y = list(struct.unpack("<%dd" % n, fh.read(8 * n)))
    rng = random.Random(a.seed)
    js = sorted(set(list(range(1, min(p, 11))) + [rng.randint(1, p - 1) for _ in range(min(a.pairs, max(p - 1, 1)))]))
    js = [j for j in js if j < p]
    r1 = [corr(X.col(pos(j)), X.col(pos(j + 1))) for j in js]
    j2 = [j for j in js if j + 2 <= p][:min(len(js), 500)]
    r2 = [corr(X.col(pos(j)), X.col(pos(j + 2))) for j in j2]
    cm, cv = [], []
    for j in rng.sample(range(1, p + 1), min(p, 200)):
        c = X.col(j); m = mean(c); cm.append(m * math.sqrt(n)); cv.append(sum((x - m) ** 2 for x in c) / (n - 1))
    tol1 = max(TOL["lag1_abs"], 5 * (1 - rho ** 2) / math.sqrt(n * len(r1)))     # sampling slack for tiny n: 5 x sd of the mean of len(r) pair correlations
    tol2 = max(TOL["lag2_abs"], 5 * (1 - rho ** 4) / math.sqrt(n * len(r2)))
    card["checks"]["lag1_corr"] = {"mean": mean(r1), "expected": rho, "pairs": len(r1), "min": min(r1), "max": max(r1),
                                   "tol": tol1, "pass": abs(mean(r1) - rho) <= tol1}
    card["checks"]["lag2_corr"] = {"mean": mean(r2), "expected": rho ** 2, "pairs": len(r2), "tol": tol2, "pass": abs(mean(r2) - rho ** 2) <= tol2}
    card["checks"]["column_moments"] = {"cols": len(cm), "max_abs_sqrt_n_mean": max(abs(x) for x in cm), "mean_var": mean(cv), "min_var": min(cv), "max_var": max(cv),
                                        "pass": max(abs(x) for x in cm) <= TOL["col_mean_abs_z"] and abs(mean(cv) - 1) <= TOL["col_var_rel"] / 5}
    if S0:
        b, se, rss = solve_ols([X.col(j) for j in S0], y)
        z = [(b[i] - beta[i]) / se[i] for i in range(len(S0))]
        rv = rss / (n - len(S0))
        card["checks"]["ols_on_S0"] = {"bhat": b, "beta": beta, "se": se, "z": z, "max_abs_z": max(abs(v) for v in z), "resid_var": rv, "expected_resid_var": sigma ** 2,
                                       "pass": max(abs(v) for v in z) <= TOL["ols_z"] and TOL["resid_var"][0] <= rv / sigma ** 2 <= TOL["resid_var"][1]}
    card["tolerances"] = TOL
    card["pass"] = all(c["pass"] for c in card["checks"].values())
    txt = json.dumps(card, indent=1, allow_nan=False)
    if a.out:
        tmp = "%s.tmp.%d" % (a.out, os.getpid())
        with open(tmp, "w") as fh:
            fh.write(txt + "\n"); fh.flush(); os.fsync(fh.fileno())
        os.replace(tmp, a.out)
    print(txt)
    return 0 if card["pass"] else 3


if __name__ == "__main__":
    sys.exit(main())
