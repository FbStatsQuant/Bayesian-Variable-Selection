#!/usr/bin/env python3
"""test_result.py -- (d, mocked) s1_result.py on hand-made engine records: failure_type rule, F sources, cost format, make-models.
  python3 -I test_result.py SCRATCH_DIR
No engine, no R. Cases: MPM = S0 -> none; MPM = HPM != S0 with F_hpm > F_S0 -> statistical, F_hpm < F_S0 -> search (no re-run needed);
MPM != S0, != HPM with an eval-only re-run: F(MPM) < F(S0) -> search, > -> statistical; without it -> unclassified; fit not completed -> other;
a --eval-mpm from another fit / with dropped columns is refused; cost json (p1m_cost.py format) -> billed core-h, critical path, states."""
import json, os, subprocess, sys, hashlib

scratch = sys.argv[1]; os.makedirs(scratch, exist_ok=True)
P1 = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
fails = 0


def ok(c, m):
    global fails
    print("[%s] %s" % ("PASS" if c else "FAIL", m))
    fails += 0 if c else 1


S0 = list(range(1, 11))


def ev(mpm, hpm, F_S0=-100.0, F_hpm=-99.0, status="completed", logZ=-98.0):
    return {"status": status, "fit_status": status, "data": {"n": 500, "p": 1000000, "p_raw": 1000000, "K": 250},
            "selection": {"hpm": hpm, "mpm": mpm, "F_S0": F_S0, "F_hpm": F_hpm, "F_hpm_minus_F_S0": F_hpm - F_S0, "S0_dropped_columns": 0, "outcome_class": "x",
                          "hpm_eq_S0": hpm == S0, "mpm_eq_S0": mpm == S0},
            "pip": {"eq": {"min_true": 0.9, "argmin_true": 4, "sup_null": 0.2, "argsup_null": 999, "n_null_gt_0.1": 3, "n_null_gt_0.5": 0}},
            "evidence": {"logZ": logZ, "logZ_r": [-98.1, -97.9], "sigma_hat": 0.1, "R_eff": 1.9},
            "fit": {"meta": {"hpm_F": F_hpm, "flags": {"E1": False, "E2": False, "E3": False, "low_empirical_ESS": False, "checks_passed_final": True}, "N": 2500, "Rp": 2, "tier": 0, "local_certified": True,
                             "timings": {"merge_islands_seconds": 1.0}}}, "cost": {"eval_wall_s": 5.0}}


def sha(p):
    return hashlib.sha256(open(p, "rb").read()).hexdigest()


def put(name, obj):
    p = os.path.join(scratch, name); json.dump(obj, open(p, "w")); return p


truth = put("truth.json", {"S0": S0, "beta": [1.0] * 10, "sigma": 1.0, "design": "AR", "rho": 0.6, "seed": 1, "X_sha256": "a", "y_sha256": "b",
                           "generator_info": {"setting_id": "MOCK", "rep": 1, "n": 500, "p": 1000000, "nu_pop": 2.0, "nu_sample": 2.1, "data_md5": "m", "data_md5_R_version": "R 4.5.2"}})
diag = put("diag.json", {"n": 500, "p": 1000000, "beta_min": 0.5, "beta_min_ratio": 4.0, "max_null_abs_z": 5.1, "max_null_col": 777, "min_true_abs_z": 6.0,
                         "definition": {"z": "z"}})
cost = put("cost.json", {"run_id": "MOCK", "billed_core_h": 321.5, "stages": {
    "setup": {"tasks": 1, "wall_s_max": 600, "billed_core_h": 1.0, "max_rss_bytes": 2 ** 33, "states": ["COMPLETED"]},
    "calibrate": {"tasks": 1, "wall_s_max": 1200, "billed_core_h": 30.0, "max_rss_bytes": 2 ** 34, "states": ["COMPLETED"]},
    "islands": {"tasks": 16, "wall_s_max": 900, "billed_core_h": 280.0, "max_rss_bytes": 2 ** 35, "states": ["COMPLETED"]},
    "merge": {"tasks": 1, "wall_s_max": 300, "billed_core_h": 8.0, "max_rss_bytes": 2 ** 36, "states": ["COMPLETED"]},
    "eval": {"tasks": 1, "wall_s_max": 100, "billed_core_h": 2.5, "max_rss_bytes": 2 ** 33, "states": ["COMPLETED"]}}})


def run(tag, evj, extra=(), expect_rc=0):
    od = os.path.join(scratch, tag)
    r = subprocess.run([sys.executable, "-I", os.path.join(P1, "s1_result.py"), "--eval", evj, "--truth", truth, "--out-dir", od] + list(extra),
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
    if expect_rc == 0 and r.returncode != 0:
        print(r.stderr[-400:])
    return r, (json.load(open(os.path.join(od, "result.json"))) if r.returncode == 0 else None)


# none
r, j = run("none", put("e_none.json", ev(S0, S0, -100, -100)), ["--data-diag", diag, "--cost", cost])
ok(j["failure_type"] == "none" and j["mpm"]["eq_S0"] and j["mpm"]["true_found"] == 10 and j["mpm"]["false_positives"] == 0, "MPM = S0 -> none, 10/10, 0 FP")
ok(j["cost"]["billed_core_h_total"] == 321.5 and j["cost"]["critical_path_wall_s"] == 3100 and j["cost"]["all_completed"] and abs(j["cost"]["max_rss_gib_by_stage"]["merge"] - 64) < 1e-9, "cost: billed 321.5, critical path 600+1200+900+300+100 s, max RSS merge 64 GiB, all COMPLETED")
ok(j["data"]["max_null_abs_z"] == 5.1 and j["data"]["beta_min_ratio"] == 4.0 and j["data"]["nu_pop"] == 2.0, "data diag / nu_pop / nu_sample carried")
ok(abs(j["pi_hat_S0"] - __import__("math").exp(-2)) < 1e-12, "pi_hat(S0) = exp(F_S0 - logZ) = exp(-2)")
# MPM = HPM != S0
W = S0[:9] + [4242]
r, j = run("stat", put("e_stat.json", ev(W, W, F_S0=-100, F_hpm=-90)), ["--data-diag", diag])
ok(j["failure_type"] == "statistical" and j["mpm"]["true_found"] == 9 and j["mpm"]["false_positives"] == 1 and j["log_posterior"]["F_S0_minus_F_HPM"] == -10 and j["log_posterior"]["source"]["MPM"].startswith("engine eval F_hpm"), "MPM = HPM, F_hpm > F_S0 -> statistical; gap F(S0) - F(HPM) = -10; no re-run needed")
r, j = run("search", put("e_search.json", ev(W, W, F_S0=-100, F_hpm=-110)), [])
ok(j["failure_type"] == "search", "MPM = HPM, F_hpm < F_S0 -> search")
# MPM != HPM
M = S0[:8]; H = S0
e_m = ev(M, H, F_S0=-100, F_hpm=-100); p_e = put("e_m.json", e_m)
r, j = run("unclass", p_e, [])
ok(j["failure_type"].startswith("unclassified") and any("F(MPM)" in m for m in j["missing"]), "MPM != S0, != HPM, no re-run -> unclassified, listed under `missing`")
tm = put("truth_mpm.json", {"S0": M, "beta": [1.0] * 8, "sigma": 1.0, "design": "AR", "rho": 0.6, "seed": 1})
for tag, Fm, want in (("rs_search", -105.0, "search"), ("rs_stat", -95.0, "statistical")):
    em = ev(M, H, F_S0=Fm, F_hpm=-100); em["inputs"] = {"truth.json": sha(tm)}
    r, j = run(tag, p_e, ["--eval-mpm", put("e_%s.json" % tag, em), "--truth-mpm", tm])
    ok(r.returncode == 0 and j["failure_type"] == want and j["log_posterior"]["F_MPM"] == Fm and "re-run" in j["log_posterior"]["source"]["MPM"], "eval-only re-run F(MPM) = %g -> %s" % (Fm, want))
em = ev(M, H, F_S0=-105, F_hpm=-100); em["inputs"] = {"truth.json": "0" * 64}
r, _ = run("rs_badhash", p_e, ["--eval-mpm", put("e_bad.json", em), "--truth-mpm", tm], expect_rc=1)
ok(r.returncode != 0 and "truth.json" in r.stderr, "re-run whose truth hash differs from --truth-mpm is refused")
em = ev(M, H, F_S0=-105, F_hpm=-100); em["selection"]["S0_dropped_columns"] = 1
r, _ = run("rs_drop", p_e, ["--eval-mpm", put("e_drop.json", em)], expect_rc=1)
ok(r.returncode != 0 and "S0_dropped_columns" in r.stderr, "re-run with S0_dropped_columns != 0 is refused")
em = ev(M, H, F_S0=-105, F_hpm=-77.0)
r, _ = run("rs_other", p_e, ["--eval-mpm", put("e_other.json", em)], expect_rc=1)
ok(r.returncode != 0 and "another fit" in r.stderr, "re-run of another fit (hpm_F differs) is refused")
# not completed
r, j = run("other", put("e_other_st.json", ev(W, W, status="failed")), [])
ok(j["failure_type"] == "other" and not j["fit_status"]["completed"], "fit not completed -> failure_type other")
# core cross-check
sc = put("score.json", {"n": 500, "p": 5000, "scores": [{"name": "S0", "F": -100.0 + 1e-10}, {"name": "HPM", "F": -90.0}, {"name": "MPM", "F": -90.0}]})
r, j = run("core", put("e_core.json", ev(W, W, F_S0=-100, F_hpm=-90)), ["--score", sc])
ok(j["log_posterior"]["engine_vs_core_identity_1e-8"] is True and j["log_posterior"]["source"]["S0"] == "engine eval", "core cross-check recorded beside the engine's F (engine stays primary)")
# make-models
mm = os.path.join(scratch, "models.json")
subprocess.run([sys.executable, "-I", os.path.join(P1, "s1_result.py"), "--make-models", "--eval", p_e, "--truth", truth, "--out", mm], check=True, stdout=subprocess.PIPE)
ok(json.load(open(mm)) == {"S0": S0, "MPM": M, "HPM": H}, "--make-models writes S0 / MPM / HPM")
j = json.load(open(os.path.join(scratch, "none", "result.md").replace("result.md", "result.json")))
md = open(os.path.join(scratch, "none", "result.md")).read()
ok("failure_type" in md and "billed core-h" in md and "none" in md, "result.md written")
print("test_result: %d failure(s)" % fails); sys.exit(1 if fails else 0)
