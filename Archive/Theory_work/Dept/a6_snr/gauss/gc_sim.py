#!/usr/bin/env python3
"""G-c sanity check: exact coded log posterior odds of {w, j} against {w} in the on/off construction.
Coded score ([W3P] section 0): columns centred with squared norm n-1, y centred with squared norm n-1,
G_S = X_S'X_S, H_S = (n+1)G_S + I, D_S = det H_S/det(G_S+I), Q_S = y'y - n z_S'H_S^{-1}z_S, z_S = X_S'y,
m(S) ~ D_S^{-1/2}(2 b0 + Q_S)^{-nu}, nu = 0.01 + n/2, prior w(k) = (1/2)/C(2p-1, k)."""
import sys, math
import numpy as np

def one(n, A, q, delta, b, rng, chunk=2000):
    p = int(math.floor(n ** A))          # candidates: 1 true + (p-1) nulls
    B = rng.random(n) < q
    w = rng.standard_normal(n)
    e = rng.standard_normal(n)
    u = np.where(B, 1.0, delta) * e
    y = b * w + u
    N = n - 1
    wc = w - w.mean(); yc = y - y.mean()
    ws = wc * math.sqrt(N) / np.linalg.norm(wc)     # standardised true column
    ys = yc * math.sqrt(N) / np.linalg.norm(yc)     # standardised response
    b0 = 0.01; nu = 0.01 + n / 2
    # true model {w}
    g = N; z = ws @ ys
    Q0 = N - n * z * z / ((n + 1) * g + 1)
    logD0 = math.log(((n + 1) * g + 1) / (g + 1))
    on = np.flatnonzero(B); N1 = on.size
    wson = ws[on]; yson = ys[on]
    logprior = -math.log(p - 1)                      # w(2)/w(1) = 1/(p-1)
    best = -np.inf; acc = []
    for start in range(0, p - 1, chunk):
        m = min(chunk, p - 1 - start)
        Z = rng.standard_normal((N1, m)) / math.sqrt(q)   # on-rows of the null columns
        s1 = Z.sum(0); s2 = (Z * Z).sum(0)
        nrm2 = s2 - s1 * s1 / n                            # centred squared norm
        sc = math.sqrt(N) / np.sqrt(nrm2)
        gwj = (wson @ Z) * sc                              # G_{w j}  (ws, ys are centred)
        zj = (yson @ Z) * sc
        # H = (n+1) G + I for G = [[N, gwj],[gwj, N]]
        h11 = (n + 1) * N + 1; h12 = (n + 1) * gwj
        detH = h11 * h11 - h12 * h12
        quad = (h11 * z * z - 2 * h12 * z * zj + h11 * zj * zj) / detH
        Q1 = N - n * quad
        detG1 = (N + 1) ** 2 - gwj ** 2
        logD1 = np.log(detH / detG1)
        lo = logprior - 0.5 * (logD1 - logD0) + nu * (np.log(2 * b0 + Q0) - np.log(2 * b0 + Q1))
        acc.append(lo)
    lo = np.concatenate(acc)
    mx = lo.max()
    lse = mx + math.log(np.exp(lo - mx).sum())           # log sum of odds over all one-null supersets
    return mx, lse

if __name__ == '__main__':
    A = float(sys.argv[1]); reps = int(sys.argv[2]); ns = [int(x) for x in sys.argv[3:]]
    q, delta, b = 0.25, 0.5, 1.0
    v = q + (1 - q) * delta ** 2
    rng = np.random.default_rng(20261201)
    print(f"A={A} q={q} delta={delta} b={b} v={v:.4f} rho={1/v:.4f} A(rho-1)-1/2={A*(1/v-1)-0.5:.4f}")
    for n in ns:
        r = np.array([one(n, A, q, delta, b, rng) for _ in range(reps)])
        lead = (A * (1 / v - 1) - 0.5) * math.log(n)
        corr = lead - (1 / v) * math.log(math.log(n ** A))
        print(f"n={n:7d} p={int(n**A):8d} reps={reps}: max log odds mean={r[:,0].mean():7.2f} min={r[:,0].min():7.2f} | "
              f"log sum odds mean={r[:,1].mean():7.2f} min={r[:,1].min():7.2f} | bound on Pi(S0): mean={np.mean(1/(1+np.exp(r[:,1]))):.4f} | "
              f"leading term={lead:6.2f}, with -rho*loglog p: {corr:6.2f}", flush=True)
