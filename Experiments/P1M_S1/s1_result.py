#!/usr/bin/env python3
"""s1_result.py -- one S1 fit's result record (result.json + result.md) from the engine outputs, truth.json and s1_score.R's json.
Python 3 standard library only, read-only on every input.  Run with `python3 -I`.

  # 1. (only if MPM != S0 and MPM != HPM) the MPM's engine F by an eval-only re-run:
  python3 -I s1_result.py --make-models --eval eval.bin.json --truth truth.json --out models.json      # {"S0","MPM","HPM"}
  #    then s1_truth_variants.py make --models mpm.json --only MPM --no-default-models ... (explicit-form eval, separate --out; see its doc)
  # 2. the result:
  python3 -I s1_result.py --eval eval.bin.json --truth truth.json --out-dir RESULT_DIR [--eval-mpm RESCORE/MPM/eval.bin.json [--truth-mpm ...]]
        [--data-diag diag.json] [--fit fit.bin] [--fit-json fit.bin.json] [--fit-info info_meta.json] [--islands island_1.bin ... island_R.bin]
        [--cost cost_<run_id>.json] [--gen gen.json] [--score score.json] [--run-id ID] [--setting-id ID]

SOURCES (a missing optional source leaves its fields null and says so in `missing`):
  --eval FILE      eval.bin.json (the `smcbvs4 eval` sidecar; fields as read by results/gc1m/gc_readback.py -> gb_readback.fit_row
                   and compare_overlap_v2.py): selection.{hpm, mpm (ORIGINAL 1-based columns), F_hpm, F_S0, hpm_eq_S0, mpm_eq_S0,
                   outcome_class}, pip.eq.{min_true, argmin_true, sup_null, argsup_null (0-based KEPT index!), n_null_gt_0.1,
                   n_null_gt_0.5}, evidence.{logZ, logZ_r, sigma_hat (= sd of the island log Z; the E2 flag is sd > 1), R_eff},
                   fit.meta.{flags, N, Rp, tier, local_certified, timings}, status, fit_status, data.{n, p, p_raw, K}.
  --fit FILE       fit.bin: sections pip_eq (f64 per KEPT column), orig (i32, kept -> original 1-based), hpm_S (i32 0-based kept), read
                   with the container layout of INTERFACES 5.1 (sha256 verified). Gives the true PIPs, sum PIP, max null PIP and its
                   column exactly (as pip_read.py does) and cross-checks eval's numbers. Without --eval it also supplies mpm / hpm.
  --fit-json FILE  fit.bin.json (merge sidecar): peak_rss_kb, timings, logZ, island_isa, binary.sha256.
  --fit-info FILE  output of `smcbvs4 info fit.bin --meta 1` (json with a `meta` object): flags, N, Rp, logZ, hpm_F, timings when
                   no eval is available.
  --islands FILES  the final-run island_r.bin files: section st_ess (f64 [T]) and meta {N, r} -> min ESS / N over stages and islands
                   (the engine's own low_empirical_ESS rule is ess < N/2, merge.h:486); the sidecar island_r.bin.json gives `seconds`.
  --truth FILE     truth.json (s1_raw_writer.py): S0, beta, sigma, X_sha256, y_sha256, nu_pop, nu_sample.
  --eval-mpm FILE  eval.bin.json of an eval-only re-run whose truth.json names the MPM (s1_truth_variants.py): selection.F_S0 there is the
                   engine's F(MPM) (needed for failure_type only when MPM != S0 and MPM != HPM). --truth-mpm FILE checks that the re-run's
                   truth.json hash equals the eval's inputs["truth.json"] and that its S0 equals the MPM; S0_dropped_columns must be 0.
  --data-diag FILE s1_data_diag.R json (works at p = 1e6): max null |z| and its column, beta_min ratio, min true |z|.
  --score FILE     OPTIONAL core cross-check, p <= 5000 only (s1_score.R refuses p > 20000): F of S0 / MPM / HPM under the frozen v3.1.1 core and
                   Q / yscale2 for the noise sigma-hat. Never the primary source: the engine's F are (frozen core cannot score at 1e5, 1e6).
  --cost FILE      optional sacct summary, json. Format = tools/slurm/p1m_cost.py's cost_<run_id>.json:
                     {"run_id": "...", "billed_core_h": 12.3,
                      "stages": {"setup": S, "calibrate": S, "islands": S, "merge": S, "eval": S}}
                   with S = {"tasks": k, "wall_s_max": seconds (longest task of the stage), "billed_core_h": CPUTimeRAW/3600 summed,
                             "max_rss_bytes": B, "states": ["COMPLETED"], "nodes": [...]}. (`wall_s` is accepted for `wall_s_max`.)
                   If not given, eval.bin.json's cost.sacct (a cost json passed to `eval --cost`) is used when present.
  --gen FILE       gen.json of gen_s1_1m.R: setting_id, rep, data_seed, data_md5.

DEFINITIONS (S1 SPEC section 10; harness/diagnostics.R failure_type_of):
  MPM = {j : pip_eq_j > 0.5};  HPM = engine HPM (final local search included).  S0 = {1..10}.
  failure_type: "none" if MPM = S0; else "search" if F(S0) > F(MPM), "statistical" otherwise (F = log prior + log marginal, ENGINE values:
  F(S0) = eval selection.F_S0; F(MPM) = F_hpm if MPM = HPM, else the --eval-mpm re-run's selection.F_S0, else (cross-check only) the core's;
  if none is available: "unclassified (no F(MPM): run the eval-only re-run of the MPM)"; if the fit did not complete: "other" -- a wall-time
  kill is "computational" and is recorded by the launcher). F(S0), F(HPM), F(S0) - F(HPM) (= -selection.F_hpm_minus_F_S0) and the engine's
  outcome_class are eval.bin.json's; the core's values (--score, p <= 5000) sit beside them with the |difference| (identity: <= 1e-8).
  pi_hat(S0) = exp(F(S0) - log Z) with the engine's F(S0) and log Z (a ratio to a noisy estimate, not a probability bound).  sigma_hat_logZ = evidence.sigma_hat (island spread).
  sigma_noise_hat = sqrt((b0 + Q_MPM/2) / (a0 + n/2 - 1) * yscale2): the harness's noise estimate given the MPM (diag_smcbvs).
  min ESS/N: over the final islands' st_ess / N (needs --islands); island and stage (1-based) of the minimum are reported.
  Cost: billed core-h = CPUTimeRAW/3600 from --cost; critical-path wall = sum over stages of wall_s_max (islands run in parallel).
"""
import argparse, array, glob, hashlib, json, math, os, struct, sys

SCHEMA = "p1m.s1.result/1"
ESS_FRACTION = 0.5       # merge.h:486, low_empirical_ESS: some stage ESS < N/2


# ------------------------------------------------------------------------------------------------ container (INTERFACES 5.1)
def read_sections(path, names, verify=True):
    """{name: array('d'|'i') | parsed json} for the requested sections that exist."""
    out = {}
    with open(path, "rb") as fh:
        h = fh.read(128)
        if len(h) < 128 or h[:8] != b"SMCBVS4\x00":
            raise ValueError("bad magic: %s" % path)
        ns = struct.unpack_from("<I", h, 20)[0]
        size = struct.unpack_from("<Q", h, 24)[0]
        if os.path.getsize(path) != size:
            raise ValueError("file size mismatch (truncated transfer?): %s" % path)
        tbl = fh.read(128 * ns)
        ent = {}
        for i in range(ns):
            o = 128 * i
            nm = tbl[o:o + 48].split(b"\0")[0].decode()
            dt, nd = struct.unpack_from("<II", tbl, o + 48)
            d0, d1, off, ln = struct.unpack_from("<4Q", tbl, o + 56)
            ent[nm] = (dt, nd, d0, d1, off, ln, tbl[o + 88:o + 120])
        for nm in names:
            if nm not in ent:
                continue
            dt, nd, d0, d1, off, ln, sha = ent[nm]
            fh.seek(off)
            b = fh.read(ln)
            if verify and hashlib.sha256(b).digest() != sha:
                raise ValueError("section hash mismatch: %s in %s" % (nm, path))
            if dt == 9:
                out[nm] = json.loads(b.decode())
                continue
            a = array.array({1: "d", 2: "i"}[dt]) if dt in (1, 2) else None
            if a is None:
                raise ValueError("dtype %d not supported (%s)" % (dt, nm))
            a.frombytes(b)
            if sys.byteorder == "big":
                a.byteswap()
            out[nm] = a
    return out


# ------------------------------------------------------------------------------------------------ helpers
def jload(path):
    with open(path) as fh:
        return json.load(fh)


def dig(d, *keys, default=None):
    for k in keys:
        if isinstance(d, dict) and k in d:
            d = d[k]
        else:
            return default
    return d


def isnum(x):
    return isinstance(x, (int, float)) and not isinstance(x, bool) and math.isfinite(x)


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        for b in iter(lambda: fh.read(1 << 20), b""):
            h.update(b)
    return h.hexdigest()


def write_json_atomic(path, obj):
    tmp = "%s.tmp.%d" % (path, os.getpid())
    with open(tmp, "w") as fh:
        json.dump(obj, fh, indent=1, sort_keys=False, allow_nan=False, default=str)
        fh.write("\n")
        fh.flush(); os.fsync(fh.fileno())
    os.replace(tmp, path)


def clean(o):
    """NaN / inf -> None so that the json is strict."""
    if isinstance(o, float) and not math.isfinite(o):
        return None
    if isinstance(o, dict):
        return {k: clean(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [clean(v) for v in o]
    return o


def f3(x, nd=4):
    return "NA" if x is None else (("%.*g" % (nd, x)) if isinstance(x, float) else str(x))


# ------------------------------------------------------------------------------------------------ pieces
def pip_block(fit_bin, S0, eval_pip):
    """True PIPs, max null PIP (+ column), counts, sum, from fit.bin pip_eq (+ orig); cross-check with eval's pip.eq."""
    s = read_sections(fit_bin, ["pip_eq", "orig"], verify=True)
    if "pip_eq" not in s:
        return None
    v = s["pip_eq"]; n = len(v)
    orig = list(s["orig"]) if "orig" in s else list(range(1, n + 1))
    if len(orig) != n:
        raise ValueError("orig / pip_eq length mismatch")
    pos = {int(c): i for i, c in enumerate(orig)}
    S0set = set(S0)
    true_pip = {str(j): (v[pos[j]] if j in pos else None) for j in S0}      # None: S0 column dropped by preprocessing
    mx, mxc, n01, n05 = -1.0, None, 0, 0
    for i in range(n):
        if orig[i] in S0set:
            continue
        x = v[i]
        if x > mx:
            mx, mxc = x, orig[i]
        if x > 0.1:
            n01 += 1
        if x > 0.5:
            n05 += 1
    tv = [x for x in true_pip.values() if x is not None]
    res = {"source": "fit.bin pip_eq (+orig)", "n_kept": n, "true_pip": true_pip, "min_true": min(tv) if tv else None,
           "argmin_true": min((j for j in S0 if true_pip[str(j)] is not None), key=lambda j: true_pip[str(j)]) if tv else None,
           "max_null": mx if mxc is not None else None, "argmax_null": mxc, "n_null_gt_0.1": n01, "n_null_gt_0.5": n05, "sum_pip": sum(v)}
    if eval_pip:
        chk = {}
        for k_ref, k_eval in (("min_true", "min_true"), ("max_null", "sup_null")):
            if isnum(res.get(k_ref)) and isnum(eval_pip.get(k_eval)):
                chk[k_ref + "_abs_diff"] = abs(res[k_ref] - eval_pip[k_eval])
        for k in ("n_null_gt_0.1", "n_null_gt_0.5"):
            if k in eval_pip:
                chk[k + "_equal"] = res[k] == eval_pip[k]
        res["crosscheck_vs_eval"] = chk
    return res


def ess_block(island_files):
    best = None; N0 = None; rows = []
    for f in island_files:
        s = read_sections(f, ["st_ess", "meta"], verify=True)
        if "st_ess" not in s or "meta" not in s:
            raise ValueError("%s: no st_ess / meta (is it an island file?)" % f)
        N = float(s["meta"]["N"]); r = s["meta"].get("r"); e = s["st_ess"]
        if not len(e):
            continue
        m = min(range(len(e)), key=lambda i: e[i])
        row = {"file": os.path.basename(f), "island": r, "N": N, "T": len(e), "min_ess": e[m], "min_ess_over_N": e[m] / N, "stage_of_min": m + 1}
        sc = f + ".json"
        if os.path.isfile(sc):
            row["seconds"] = dig(jload(sc), "seconds")
        rows.append(row)
        if best is None or row["min_ess_over_N"] < best["min_ess_over_N"]:
            best = row
        N0 = N if N0 is None else N0
    if best is None:
        return None
    return {"min_ess_over_N": best["min_ess_over_N"], "island": best["island"], "stage": best["stage_of_min"], "N": best["N"],
            "n_islands_read": len(rows), "low_ESS_by_files": best["min_ess_over_N"] < ESS_FRACTION,
            "rule": "ess < N/2 (merge.h:486)", "per_island": rows}


def cost_block(cj, source):
    if not cj:
        return None
    st = cj.get("stages") or {}
    g = lambda s, *ks: next((st[s][k] for k in ks if s in st and isnum(st[s].get(k))), None)
    billed = {s: g(s, "billed_core_h") for s in st}
    wall = {s: g(s, "wall_s_max", "wall_s") for s in st}
    states = {s: st[s].get("states") for s in st}
    tot = cj.get("billed_core_h")
    if not isnum(tot):
        vals = [x for x in billed.values() if x is not None]
        tot = sum(vals) if vals else None
    cp = [x for x in wall.values() if x is not None]
    return {"source": source, "run_id": cj.get("run_id"), "billed_core_h_total": tot, "billed_core_h_by_stage": billed,
            "wall_s_max_by_stage": wall, "critical_path_wall_s": sum(cp) if cp else None,
            "max_rss_gib_by_stage": {s: (st[s].get("max_rss_bytes") / 2 ** 30 if isnum(st[s].get("max_rss_bytes")) else None) for s in st},
            "states_by_stage": states,
            "all_completed": bool(st) and all(x and all(y == "COMPLETED" for y in x) for x in states.values())}


def models_from(eval_json, truth):
    sel = eval_json["selection"]
    return {"S0": [int(j) for j in truth["S0"]], "MPM": [int(j) for j in sel["mpm"]], "HPM": [int(j) for j in sel["hpm"]]}


# ------------------------------------------------------------------------------------------------ main
def build(a):
    miss = []
    truth = jload(a.truth); S0 = sorted(int(j) for j in truth["S0"])
    ev = jload(a.eval) if a.eval else None
    if not ev:
        miss.append("eval.bin.json")
    gen = jload(a.gen) if a.gen else None
    sc = jload(a.score) if a.score else None
    fitj = jload(a.fit_json) if a.fit_json else None
    finfo = jload(a.fit_info) if a.fit_info else None
    meta = dig(ev, "fit", "meta") or dig(finfo, "meta") or {}
    status = (ev or {}).get("status"); fstatus = (ev or {}).get("fit_status", meta.get("status"))
    completed = status == "completed" and fstatus == "completed"

    # ---- selections
    sel_ev = (ev or {}).get("selection") or {}
    mpm = sel_ev.get("mpm"); hpm = sel_ev.get("hpm")
    fitbin = None
    if a.fit:
        fitbin = read_sections(a.fit, ["pip_eq", "orig", "hpm_S"], verify=True)
        orig = list(fitbin["orig"]) if "orig" in fitbin else None
        if mpm is None and "pip_eq" in fitbin:
            mpm = [(orig[i] if orig else i + 1) for i, x in enumerate(fitbin["pip_eq"]) if x > 0.5]
        if hpm is None and "hpm_S" in fitbin:
            hpm = sorted((orig[j] if orig else j + 1) for j in fitbin["hpm_S"])
    mpm = sorted(int(j) for j in mpm) if mpm is not None else None
    hpm = sorted(int(j) for j in hpm) if hpm is not None else None
    if mpm is None:
        miss.append("MPM (needs eval.bin.json or fit.bin)")
    S0set = set(S0)

    def sel_summary(m):
        if m is None:
            return None
        return {"set": m, "size": len(m), "eq_S0": m == S0, "true_found": len(S0set & set(m)), "of_true": len(S0),
                "false_positives": len(set(m) - S0set), "missed": sorted(S0set - set(m)), "false_positive_cols": sorted(set(m) - S0set)}

    # ---- F values: ENGINE (eval.bin.json) first. eval scores whatever S0 truth.json names: selection.{F_S0, F_hpm, F_hpm_minus_F_S0, outcome_class}.
    Fcore = {}
    for s_ in (sc or {}).get("scores", []):
        Fcore[s_["name"]] = s_.get("F")
    F_eng = {"S0": sel_ev.get("F_S0"), "HPM": sel_ev.get("F_hpm")}
    ev_mpm = jload(a.eval_mpm) if a.eval_mpm else None
    mpm_note = None
    if ev_mpm is not None:
        sm = ev_mpm.get("selection") or {}
        if sm.get("S0_dropped_columns", 1) != 0:
            raise SystemExit("--eval-mpm: S0_dropped_columns != 0 (the MPM names a column dropped by preprocessing)")
        if a.truth_mpm:
            tm = jload(a.truth_mpm)
            if sorted(int(j) for j in tm["S0"]) != (mpm or []):
                raise SystemExit("--truth-mpm: its S0 is not the MPM of --eval")
            if dig(ev_mpm, "inputs", "truth.json") != sha256_file(a.truth_mpm):
                raise SystemExit("--eval-mpm was not run with --truth-mpm (inputs[truth.json] hash differs)")
        else:
            mpm_note = "--truth-mpm not given: the re-run's truth.json was not checked against the MPM"
        if dig(ev_mpm, "fit", "meta", "hpm_F") != meta.get("hpm_F") and meta.get("hpm_F") is not None:
            raise SystemExit("--eval-mpm belongs to another fit (fit meta hpm_F differs)")
    F_mpm_eng = None; F_mpm_src = None
    if mpm is not None and S0 == mpm:
        F_mpm_eng, F_mpm_src = F_eng["S0"], "engine eval (MPM = S0)"
    elif mpm is not None and hpm is not None and mpm == hpm and isnum(F_eng["HPM"]):
        F_mpm_eng, F_mpm_src = F_eng["HPM"], "engine eval F_hpm (MPM = HPM)"
    elif ev_mpm is not None:
        F_mpm_eng, F_mpm_src = (ev_mpm.get("selection") or {}).get("F_S0"), "engine eval-only re-run (--eval-mpm)"
    F = {"S0": F_eng["S0"] if isnum(F_eng["S0"]) else Fcore.get("S0"), "HPM": F_eng["HPM"] if isnum(F_eng["HPM"]) else Fcore.get("HPM")}
    F["MPM"] = F_mpm_eng if isnum(F_mpm_eng) else Fcore.get("MPM")
    Fsrc = {"S0": "engine eval" if isnum(F_eng["S0"]) else ("v3.1.1 core (cross-check source only)" if isnum(Fcore.get("S0")) else None),
            "HPM": "engine eval" if isnum(F_eng["HPM"]) else ("v3.1.1 core (cross-check source only)" if isnum(Fcore.get("HPM")) else None),
            "MPM": F_mpm_src if isnum(F_mpm_eng) else ("v3.1.1 core (--score; cross-check source only)" if isnum(Fcore.get("MPM")) else None)}
    logZ = dig(ev, "evidence", "logZ", default=meta.get("logZ"))
    pi_hat = math.exp(F["S0"] - logZ) if isnum(F["S0"]) and isnum(logZ) else None
    g_eng = sel_ev.get("F_hpm_minus_F_S0")
    gap_hpm = -g_eng if isnum(g_eng) else (F["S0"] - F["HPM"] if isnum(F["S0"]) and isnum(F["HPM"]) else None)
    gap_mpm = F["S0"] - F["MPM"] if isnum(F["S0"]) and isnum(F["MPM"]) else None
    engine_vs_core = {k: abs(F[k] - Fcore[k]) for k in ("S0", "HPM", "MPM") if Fsrc[k] and not Fsrc[k].startswith("v3.1.1") and isnum(F.get(k)) and isnum(Fcore.get(k))}

    # ---- failure type (S1 SPEC section 10; harness/diagnostics.R failure_type_of): engine F
    if not completed and ev is not None:
        ftype = "other"
    elif mpm is None:
        ftype = "unclassified (no MPM)"
    elif mpm == S0:
        ftype = "none"
    elif isnum(F["S0"]) and isnum(F["MPM"]):
        ftype = "search" if F["S0"] > F["MPM"] else "statistical"
    else:
        ftype = "unclassified (no F(MPM): run the eval-only re-run of the MPM, s1_truth_variants.py)"
        miss.append("F(MPM): MPM differs from S0 and HPM; give --eval-mpm")

    # ---- PIPs
    pip_eval = dig(ev, "pip", "eq")
    pip = None
    if a.fit:
        pip = pip_block(a.fit, S0, pip_eval)
    elif pip_eval:
        nodrop = dig(ev, "data", "p") is not None and dig(ev, "data", "p") == dig(ev, "data", "p_raw")      # then kept index k = original column k + 1
        sh = (lambda i: i + 1) if nodrop else (lambda i: None)
        pip = {"source": "eval.bin.json pip.eq (true PIPs individually need --fit)", "min_true": pip_eval.get("min_true"),
               "argmin_true": sh(pip_eval["argmin_true"]) if isinstance(pip_eval.get("argmin_true"), int) and nodrop else None,
               "max_null": pip_eval.get("sup_null"), "argmax_null": sh(pip_eval["argsup_null"]) if isinstance(pip_eval.get("argsup_null"), int) and nodrop else None,
               "argmax_null_kept_index0": pip_eval.get("argsup_null"), "columns_note": "1-based original = kept index + 1 (no column dropped)" if nodrop else "columns dropped: pass --fit for original indices",
               "n_null_gt_0.1": pip_eval.get("n_null_gt_0.1"), "n_null_gt_0.5": pip_eval.get("n_null_gt_0.5")}
    else:
        miss.append("PIPs (--fit fit.bin or --eval)")

    # ---- ESS, flags
    ess = ess_block(a.islands) if a.islands else None
    if ess is None:
        miss.append("final-island ESS (--islands island_*.bin); only the engine's low_empirical_ESS flag is reported")
    fl = meta.get("flags") or {}
    flags = {k: fl.get(k) for k in ("E1", "E2", "E3", "low_empirical_ESS", "checks_passed_final", "local_limit", "final_local_limit",
                                    "ls0_local_limit", "near_tie_truncated", "occ_inhomogeneous", "ls0_improved", "ls0_hpm_changed")}
    flags["E_any"] = any(bool(fl.get(k)) for k in ("E1", "E2", "E3", "low_empirical_ESS")) if fl else None
    flags["local_certified"] = meta.get("local_certified")
    if not fl:
        miss.append("flags (eval.bin.json or --fit-info)")

    # ---- evidence, sigma-hats
    lzr = dig(ev, "evidence", "logZ_r")
    evid = {"logZ": logZ, "logZ_r": lzr, "sigma_hat_logZ": dig(ev, "evidence", "sigma_hat"), "R_eff": dig(ev, "evidence", "R_eff", default=meta.get("R_eff")),
            "Rp": meta.get("Rp"), "N": meta.get("N"), "tier": meta.get("tier"), "logZ_T": dig(ev, "evidence", "logZ_T", default=meta.get("logZ_T")),
            "logZ_minus_logZ_T": dig(ev, "evidence", "logZ_minus_logZ_T")}
    sig_noise = None
    if sc and isnum((next((x for x in sc["scores"] if x["name"] == "MPM"), {}) or {}).get("Q")) and isnum(sc.get("yscale2")):
        Q = next(x for x in sc["scores"] if x["name"] == "MPM")["Q"]; n = int(sc["n"])
        sig_noise = math.sqrt((sc.get("b0", 0.01) + Q / 2) / (sc.get("a0", 0.01) + n / 2 - 1) * sc["yscale2"])

    # ---- data
    dd = jload(a.data_diag) if a.data_diag else {}
    if not dd:
        miss.append("data diagnostics (--data-diag diag.json from s1_data_diag.R): max null |z|, beta_min ratio")
    gi = truth.get("generator_info") or {}
    data = {"n": dig(ev, "data", "n", default=dd.get("n") or gi.get("n")), "p": dig(ev, "data", "p_raw", default=dd.get("p") or gi.get("p")),
            "beta_min": dd.get("beta_min"), "beta_min_ratio": dd.get("beta_min_ratio"),
            "nu_pop": gi.get("nu_pop"), "nu_sample": gi.get("nu_sample"), "pve_pop": gi.get("pve_pop"),
            "max_null_abs_z": dd.get("max_null_abs_z"), "max_null_col": dd.get("max_null_col"), "min_true_abs_z": dd.get("min_true_abs_z"),
            "max_null_abs_t": dd.get("max_null_abs_t"), "z_definition": (dd.get("definition") or {}).get("z"),
            "data_md5": gi.get("data_md5"), "data_md5_R_version": gi.get("data_md5_R_version"), "X_sha256": truth.get("X_sha256"), "y_sha256": truth.get("y_sha256"),
            "permuted": gi.get("permuted"), "S0_in_file": S0}

    # ---- cost
    cj = jload(a.cost) if a.cost else dig(ev, "cost", "sacct")
    cost = cost_block(cj, a.cost or ("eval.bin.json cost.sacct" if cj else None))
    if cost is None:
        miss.append("billed core-h / wall (--cost cost_<run_id>.json, tools/slurm/p1m_cost.py format)")
    timing = {"engine_fit_timings": meta.get("timings") and {k: v for k, v in meta["timings"].items() if k != "phases"},
              "eval_wall_s": dig(ev, "cost", "eval_wall_s"), "merge_peak_rss_kb": dig(fitj, "peak_rss_kb"),
              "island_seconds": [r.get("seconds") for r in (ess or {}).get("per_island", [])] or None}

    inputs = {}
    for k in ("eval", "truth", "score", "fit", "fit_json", "fit_info", "cost", "gen", "eval_mpm", "truth_mpm", "data_diag"):
        f = getattr(a, k)
        if f:
            inputs[k] = {"path": f, "sha256": sha256_file(f)}
    res = {"schema": SCHEMA, "run_id": a.run_id or (gen or {}).get("setting_id"), "setting_id": a.setting_id or (gen or {}).get("setting_id") or dig(truth, "params", "setting_id"),
           "rep": (gen or {}).get("rep", dig(truth, "params", "rep")), "data_seed": truth.get("seed"), "S0": S0,
           "fit_status": {"status": status, "fit_status": fstatus, "completed": completed},
           "mpm": sel_summary(mpm), "hpm": sel_summary(hpm), "hpm_eq_mpm": (hpm == mpm) if (hpm is not None and mpm is not None) else None,
           "pi_hat_S0": pi_hat,
           "log_posterior": {"F_S0": F["S0"], "F_MPM": F["MPM"], "F_HPM": F["HPM"], "F_S0_minus_F_HPM": gap_hpm, "F_S0_minus_F_MPM": gap_mpm,
                             "source": Fsrc, "engine_F_S0": F_eng["S0"], "engine_F_HPM": F_eng["HPM"], "core_F_S0": Fcore.get("S0"), "core_F_HPM": Fcore.get("HPM"),
                             "core_F_MPM": Fcore.get("MPM"), "engine_vs_core_abs_diff": engine_vs_core,
                             "engine_vs_core_identity_1e-8": (max(engine_vs_core.values()) <= 1e-8) if engine_vs_core else None,
                             "engine_outcome_class": sel_ev.get("outcome_class")},
           "failure_type": ftype, "pip": pip, "ess": ess, "flags": flags, "evidence": evid, "sigma_noise_hat_given_MPM": sig_noise,
           "data": data, "cost": cost, "timing": timing, "inputs": inputs, "missing": miss}
    return clean(res)


def render_md(r):
    m, h, lp, pip, e, fl, d, c = r["mpm"], r["hpm"], r["log_posterior"], r["pip"] or {}, r["ess"], r["flags"], r["data"], r["cost"]
    L = ["# S1 result: %s (rep %s)" % (r["setting_id"], r["rep"]), "",
         "n = %s, p = %s, S0 = {1..%d}, data seed %s; fit status %s" % (d["n"], d["p"], len(r["S0"]), r["data_seed"], r["fit_status"]["status"]), ""]
    L += ["| quantity | value |", "|---|---|"]
    if m:
        L.append("| MPM | size %d, = S0: **%s**, true found %d/%d, false positives %d%s |" % (m["size"], m["eq_S0"], m["true_found"], m["of_true"], m["false_positives"],
               (" (cols %s)" % m["false_positive_cols"][:8]) if m["false_positives"] else ""))
    if h:
        L.append("| HPM | %s; size %d, true found %d/%d, false positives %d; HPM = MPM: %s |" % ("= S0" if h["eq_S0"] else "differs from S0", h["size"], h["true_found"], h["of_true"], h["false_positives"], r["hpm_eq_mpm"]))
    L += ["| pi_hat(S0) | %s |" % f3(r["pi_hat_S0"]),
          "| F(S0) - F(HPM) | %s (F(S0) %s, F(HPM) %s; sources %s) |" % (f3(lp["F_S0_minus_F_HPM"]), f3(lp["F_S0"], 10), f3(lp["F_HPM"], 10), lp["source"]),
          "| F(S0) - F(MPM) | %s |" % f3(lp["F_S0_minus_F_MPM"]),
          "| failure_type | **%s** |" % r["failure_type"],
          "| PIP: min true / max null (col) / null > 0.1 / null > 0.5 | %s / %s (%s) / %s / %s |" % (f3(pip.get("min_true")), f3(pip.get("max_null")), pip.get("argmax_null"), pip.get("n_null_gt_0.1"), pip.get("n_null_gt_0.5")),
          "| min ESS/N (island, stage) | %s |" % (("%s (island %s, stage %s)" % (f3(e["min_ess_over_N"]), e["island"], e["stage"])) if e else "not read (no --islands)"),
          "| flags E1 / E2 / E3 / low_ESS | %s / %s / %s / %s (checks_passed_final %s) |" % (fl["E1"], fl["E2"], fl["E3"], fl["low_empirical_ESS"], fl["checks_passed_final"]),
          "| log Z; sd of island log Z (sigma_hat) | %s; %s |" % (f3(r["evidence"]["logZ"], 8), f3(r["evidence"]["sigma_hat_logZ"])),
          "| noise sigma-hat given MPM | %s |" % f3(r["sigma_noise_hat_given_MPM"]),
          "| beta_min ratio; nu_pop; nu_sample | %s; %s; %s |" % (f3(d["beta_min_ratio"]), f3(d["nu_pop"]), f3(d["nu_sample"])),
          "| max null marginal abs z (col); min true abs z | %s (%s); %s |" % (f3(d["max_null_abs_z"]), d["max_null_col"], f3(d["min_true_abs_z"])),
          "| billed core-h; critical-path wall | %s; %s s |" % ((f3(c["billed_core_h_total"]), f3(c["critical_path_wall_s"])) if c else ("not provided", "not provided"))]
    if r["missing"]:
        L += ["", "Not available: " + "; ".join(r["missing"])]
    return "\n".join(L) + "\n"


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--make-models", action="store_true", help="write the models.json for s1_score.R (needs --eval, --truth, --out)")
    ap.add_argument("--eval"); ap.add_argument("--truth"); ap.add_argument("--score"); ap.add_argument("--fit"); ap.add_argument("--fit-json")
    ap.add_argument("--fit-info"); ap.add_argument("--eval-mpm"); ap.add_argument("--truth-mpm"); ap.add_argument("--data-diag"); ap.add_argument("--islands", nargs="*"); ap.add_argument("--cost"); ap.add_argument("--gen")
    ap.add_argument("--run-id"); ap.add_argument("--setting-id")
    ap.add_argument("--out"); ap.add_argument("--out-dir")
    a = ap.parse_args(argv)
    if a.make_models:
        if not (a.eval and a.truth and a.out):
            ap.error("--make-models needs --eval --truth --out")
        write_json_atomic(a.out, models_from(jload(a.eval), jload(a.truth)))
        print("models -> %s" % a.out)
        return 0
    if not (a.truth and a.out_dir) or not (a.eval or a.fit):
        ap.error("need --truth, --out-dir and --eval and/or --fit")
    if a.islands:
        a.islands = [f for g in a.islands for f in (sorted(glob.glob(g)) or [g])]
    os.makedirs(a.out_dir, exist_ok=True)
    r = build(a)
    write_json_atomic(os.path.join(a.out_dir, "result.json"), r)
    md = render_md(r)
    tmp = os.path.join(a.out_dir, "result.md.tmp.%d" % os.getpid())
    with open(tmp, "w") as fh:
        fh.write(md); fh.flush(); os.fsync(fh.fileno())
    os.replace(tmp, os.path.join(a.out_dir, "result.md"))
    print(md)
    return 0


if __name__ == "__main__":
    sys.exit(main())
