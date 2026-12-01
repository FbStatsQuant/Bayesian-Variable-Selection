#!/usr/bin/env python3
"""evidence_md.py -- THM5-Fable F2: build EVIDENCE.md from the extracted tables.

usage (from Theory_work/Dept/thm5/fable):  python3 tools/evidence_md.py
inputs : data/evidence_s1s2.tsv (tools/evidence_s1s2.R), data/evidence_v4.tsv (tools/evidence_v4.py),
         data/floors_cell*.json (tools/floors_v4.R), data/cap_window.tsv (tools/cap_window.R),
         tools/EVIDENCE.template.md (the text; {{T1}}..{{T7}}, {{FACTS}} are filled here)
output : EVIDENCE.md
The log pi_0(S0) column is copied from START_MASS_2026-12-01.md section 1 (Engineering); nothing here recomputes it.
"""
import csv, json, math, os

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
D = os.path.join(HERE, "data")

# START_MASS section 1, column "log pi0(S0)" (natural log), copied by hand and checked against the report
PI0 = {"1M SNR 3 shuffled (901-perm)": -23.038, "1M SNR 2 shuffled (902)": -51.625, "1M SNR 1.5 shuffled (903)": -41.300,
       "1M SNR 1 shuffled (904)": -75.565, "1M SNR 3 index order (901)": -1.006,
       "S1_02 rep 1": -35.282, "S1_02 rep 2": -27.248, "S1_03 rep 1": -8.933, "S1_03 rep 2": -0.676, "S1_04 rep 1": -8.485,
       "S1_04 rep 2": -3.868, "S1_06 rep 1": -29.638, "S1_06 rep 2": -44.398, "S1_07 rep 1": -9.792, "S1_07 rep 2": -13.927,
       "S2_030 rep 1": -18.259, "S2_030 rep 2": -19.388, "S2_070 rep 1": -32.835, "S2_070 rep 2": -27.881, "S2_089 rep 1": -42.261,
       "S2_089 rep 2": -41.402, "S2_090 rep 1": -28.619, "S2_090 rep 2": -40.552, "S2_120 rep 1": -34.786, "S2_120 rep 2": -31.232}
CELL = {"L_p1e6_c901_snr3_perm_r01": "901_p1e6", "L_p1e6_c902_snr2_perm_r01": "902_p1e6", "L_p1e6_c903_snr1p5_perm_r01": "903_p1e6",
        "L_p1e6_c904_snr1_perm_r01": "904_p1e6", "L_p1e6_c901_snr3_r01": "901_p1e6", "R1a_p5000_S1_07_r01": "007_p5000",
        "R1b_p1e5_c907_snr2_r01": "907_p1e5", "R1c_p1e5_c907_snr2_perm_r01": "907_p1e5"}


def read(f):
    with open(os.path.join(D, f)) as fh:
        return list(csv.DictReader(fh, delimiter="\t"))


def num(x):
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


def g(x, d=3):
    """number -> short text: fixed d decimals, or 2-digit scientific below 1e-3"""
    v = num(x)
    if v is None:
        return str(x)
    if v == 0:
        return "0"
    if abs(v) < 1e-3:
        return "%.1e" % v
    return ("%." + str(d) + "f") % v


def yes(x):
    return "yes" if str(x).lower() == "true" else "no"


def table(head, rows):
    out = ["| " + " | ".join(head) + " |", "|" + "---|" * len(head)]
    out += ["| " + " | ".join(str(c) for c in r) + " |" for r in rows]
    return "\n".join(out)


def main():
    s, v = read("evidence_s1s2.tsv"), read("evidence_v4.tsv")
    v1m = [r for r in v if r["suite"] == "1M"]
    vr1 = [r for r in v if r["suite"] == "R1"]
    rows = [("v4", r) for r in v1m] + [("v3", r) for r in s] + [("v4", r) for r in vr1]
    ids = {id(r): i + 1 for i, (_, r) in enumerate(rows)}
    short = lambda r: r["dataset"].replace("1M ", "").replace(" (S1_07 rep 1 data)", "")
    fl = {k: json.load(open(os.path.join(D, "floors_cell%s.json" % c))) for k, c in CELL.items()}

    # T1: data, design, budgets
    t1 = []
    for e, r in rows:
        t1.append([ids[id(r)], r["dataset"], "v3.1.1" if e == "v3" else "v4 mode V", yes(r["success"]), r["n"], r["p"], r["s0"], r["design"],
                   r["K"], r["B"], r["N"], r["Rp"], ("%s%s" % (r["tier"], " (escalated)" if r["escalated"] == "TRUE" else "")) if e == "v3" else "V",
                   r["T"], r["L"], r["Hm"], r["ell"]])
    T1 = table(["#", "data set", "engine", "success (MPM = S₀)", "n", "p", "s₀", "design", "K", "B", "N", "R′", "tier", "T", "L", "Hm", "ℓ"], t1)

    # T2: masses, PIPs, selections
    t2 = []
    for e, r in rows:
        est = r["logPi_S0_est"] if e == "v3" else r["logPi_S0_occ"]
        est_txt = g(est) if num(est) <= num(r["logPi_S0_bound"]) + 1e-9 else "not usable (raw %s > bound)" % g(est)
        t2.append([ids[id(r)], short(r), g(PI0[r["dataset"]]) if r["dataset"] in PI0 else "not computed", est_txt, g(r["logPi_S0_bound"]),
                   g(r["min_true_pip"]), g(r["max_null_pip"]), "−%s / +%s" % (r["mpm_fn"], r["mpm_fp"]),
                   "−%s / +%s" % (r["hpm_fn"], r["hpm_fp"]), g(r["F_hpm_minus_F_S0"], 2)])
    T2 = table(["#", "data set", "log π₀(S₀)", "log Π(S₀\\|D) estimate", "log Π(S₀\\|D) upper bound", "min true PIP", "max null PIP",
                "MPM vs S₀ (missed / added)", "HPM vs S₀ (missed / added)", "F(HPM) − F(S₀)"], t2)

    # T3: island agreement and sampler state
    t3 = []
    for e, r in rows:
        if e == "v3":
            t3.append([ids[id(r)], short(r), "not stored", "not stored", g(r["logZ_r_sd"]), g(r["logZ_r_range"]), "not stored", g(r["ess_min_over_N"]),
                       g(r["distinct_last_min_over_N"]), "/".join(yes(r[k]) for k in ("E1", "E2", "E3"))])
        else:
            t3.append([ids[id(r)], short(r), g(r["island_pip_max_range"], 4), g(r["island_pip_max_sd"], 4), g(r["logZ_r_sd"]), g(r["logZ_r_range"]),
                       g(r["R_eff"], 2), g(r["ess_min_over_N"]), "not stored", "/".join(yes(r[k]) for k in ("E1", "E2", "E3"))])
    T3 = table(["#", "data set", "island PIP: max range over all columns", "island PIP: max SD over all columns", "SD of log Ẑ_r", "range of log Ẑ_r",
                "R_eff", "min ESS/N (final bridge)", "min distinct/N after the last stage", "flags E1/E2/E3"], t3)

    # T4: HPM provenance, local search, LS0
    t4 = []
    for e, r in rows:
        if e == "v3":
            t4.append([ids[id(r)], short(r), "not stored", "limit hit: %s; certified local max: %s" % (yes(r["final_local_limit"]), yes(r["local_certified"])),
                       "improved: %s; changed the HPM: %s; limit hit: %s (move counts not stored)" % (
                           yes(r["ls0_improved"]), yes(r["ls0_hpm_changed"]), yes(r["ls0_local_limit"]))])
        else:
            prov = "block tables of the start law" if r["hpm_phase"] == "table" else "%s at φ = %s, %s" % (r["hpm_phase"], g(r["hpm_phi"], 4), r["hpm_mech"])
            t4.append([ids[id(r)], short(r), prov, "%s moves, %s" % (r["ls_moves"], r["ls_termination"]),
                       "start mode size %s; moves made: %s (allowed %s); %s; F(returned) − F(HPM) = %s; changed the HPM: %s" % (
                           r["ls0_mode_size"], r["ls0_moves"], r["ls0_cap"], r["ls0_termination"], g(r["ls0_returned_F_minus_hpm_F"], 2), yes(r["ls0_hpm_changed"]))])
    T4 = table(["#", "data set", "where the HPM was first scored", "final local search (from the HPM)", "LS0 (from the start mode)"], t4)

    # T5: stored list
    t5 = []
    for e, r in rows:
        if e == "v3":
            in50 = r["S0_rank_top50"] != "NA"
            t5.append([ids[id(r)], short(r), r["list_n"], g(r["top50_S0_weight"]) if in50 else "S₀ not in the top 50; ≤ %s" % g(math.exp(num(r["logPi_S0_bound"]))),
                       "[%s, %s]" % (g(r["list_superset_lower"]), g(r["list_superset_upper"])), g(r["top50_weight"]), g(r["top50_superset_weight"]),
                       r["S0_rank_top50"] if in50 else "—", "not stored"])
        else:
            t5.append([ids[id(r)], short(r), r["list_n"], g(r["list_S0_weight"]) if r["S0_in_store"] == "True" else "0 (S₀ not in the list)",
                       "[%s, %s]" % (g(r["list_superset_lower"], 4), g(r["list_superset_upper"], 4)), "not stored", "not stored",
                       str(int(r["S0_store_rank"]) + 1) if r["S0_in_store"] == "True" else "—", "%s (top model %s S₀)" % (g(r["occ_top1"]), "=" if r["top1_is_S0"] == "True" else "≠")])
    T5 = table(["#", "data set", "list size", "list share at S₀", "list share of supersets of S₀: [lower, upper] bound", "top-50 share of the list",
                "top-50 share that is a superset of S₀", "rank of S₀ in the list", "terminal occupancy of the most visited model"], t5)

    # T6: design floors
    t6 = []
    for e, r in rows:
        if e == "v3":
            t6.append([ids[id(r)], short(r), g(r["lam_S0"]), g(r["lam_S0_Jy"]), g(r["lam_S0_Jt"]), g(r["lam_S0_Jp"]), g(r["lam_S0_Jall"]) if num(r["lam_S0_Jall"]) > 1e-10 else "0 (more columns than n − 1)",
                       g(r["max_corr_null_truth"]), g(r["max_corr_null_y"]), "—", "—", "—"])
        else:
            f = fl[r["run"]]
            t6.append([ids[id(r)], short(r), g(f["lam_S0"]), g(f["lam_S0_Jy"]), g(f["lam_S0_Jt"]), "not computed" if r["suite"] == "1M" or "R1a" not in r["dataset"] else "see row 14", g(f["lam_S0_Jy_Jt"]) + " (J_y ∪ J_t only)",
                       g(f["max_corr_null_truth"]), g(f["max_corr_null_y"]), g(r["min_true_abs_z"], 2), g(r["max_null_abs_z"], 2), r["beta_min_ratio"]])
    T6 = table(["#", "data set", "λ(S₀)", "λ(S₀ ∪ J_y)", "λ(S₀ ∪ J_t)", "λ(S₀ ∪ J_p)", "λ(S₀ ∪ all J)", "max \\|cor\\| null–truth", "max \\|cor\\| null–y",
                "min true \\|z\\|", "max null \\|z\\|", "β-min ratio"], t6)

    # T7: cap-size windows
    cw = read("cap_window.tsv")
    T7 = table(["data set", "n", "p", "K", "λ, y-window", "λ, t-window", "λ, random windows: min", "median", "max"],
               [[r["dataset"], r["n"], r["p"], r["K"], g(r["lam_y_window"]), g(r["lam_t_window"]), g(r["lam_random_min"]), g(r["lam_random_median"]),
                 g(r["lam_random_max"])] for r in cw])

    # FACTS: computed, not typed
    allr = [r for _, r in rows]
    ok = [r for r in allr if yes(r["success"]) == "yes"]
    bad = [r for r in allr if yes(r["success"]) == "no"]
    fd = [num(r["F_hpm_minus_F_S0"]) for r in bad]
    bnd_ok = [num(r["logPi_S0_bound"]) for r in ok]
    bnd_bad = [num(r["logPi_S0_bound"]) for r in bad]
    sup_ok = sorted((num(r["list_superset_lower"]), r["dataset"]) for r in ok)
    sup_bad = [num(r["list_superset_upper"]) for r in bad]
    mt_ok = sorted((num(r["min_true_pip"]), r["dataset"]) for r in ok)
    mn_ok = sorted((num(r["max_null_pip"]), r["dataset"]) for r in ok)
    pi_ok = [PI0[r["dataset"]] for r in ok if r["dataset"] in PI0]
    pi_bad = [PI0[r["dataset"]] for r in bad if r["dataset"] in PI0]
    lam = lambda r, k: num(r[k]) if k in r else fl[r["run"]][k]
    F = []
    F.append("- Counts: %d data sets, %d successes, %d failures." % (len(allr), len(ok), len(bad)))
    F.append("- Successes with HPM = S₀: %d of %d. Failures with F(HPM) − F(S₀) > 0: %d of %d (smallest %s, largest %s)." % (
        sum(yes(r["hpm_eq_S0"]) == "yes" for r in ok), len(ok), sum(x > 0 for x in fd), len(bad), g(min(fd), 2), g(max(fd), 2)))
    F.append("- Upper bound on log Π(S₀|D): successes from %s to %s (mass at most %s to %s); failures from %s to %s." % (
        g(min(bnd_ok)), g(max(bnd_ok)), g(math.exp(min(bnd_ok))), g(math.exp(max(bnd_ok))), g(min(bnd_bad)), g(max(bnd_bad))))
    F.append("- log π₀(S₀) (START_MASS): successes from %s to %s; failures from %s to %s." % (g(min(pi_ok)), g(max(pi_ok)), g(min(pi_bad)), g(max(pi_bad))))
    F.append("- Smallest min true PIP among successes: %s (%s), then %s (%s). Largest max null PIP among successes: %s (%s)." % (
        g(mt_ok[0][0]), mt_ok[0][1], g(mt_ok[1][0]), mt_ok[1][1], g(mn_ok[-1][0]), mn_ok[-1][1]))
    F.append("- List share of supersets of S₀, lower bound: successes, three smallest %s; number of successes with lower bound ≥ 0.95: %d of %d. "
             "Failures, upper bound: at most %s, except %s." % (
                 "; ".join("%s (%s)" % (g(a), b) for a, b in sup_ok[:3]), sum(a >= 0.95 for a, _ in sup_ok), len(ok),
                 g(max(x for x in sup_bad if x < 0.5)), "; ".join("%s (%s)" % (g(num(r["list_superset_upper"])), r["dataset"]) for r in bad if num(r["list_superset_upper"]) >= 0.5)))
    for k, nm in (("lam_S0", "λ(S₀)"), ("lam_S0_Jy", "λ(S₀ ∪ J_y)"), ("lam_S0_Jt", "λ(S₀ ∪ J_t)")):
        a, b = [lam(r, k) for r in ok], [lam(r, k) for r in bad]
        F.append("- %s: successes from %s to %s; failures from %s to %s." % (nm, g(min(a)), g(max(a)), g(min(b)), g(max(b))))
    v4ok = [r for r in v if yes(r["success"]) == "yes"]
    F.append("- v4 island agreement: largest range of a per-island PIP over all columns, successes: %s; failure (904): %s." % (
        g(max(num(r["island_pip_max_range"]) for r in v4ok), 4), g([num(r["island_pip_max_range"]) for r in v if yes(r["success"]) == "no"][0], 4)))
    FACTS = "\n".join(F)

    tpl = open(os.path.join(HERE, "tools", "EVIDENCE.template.md")).read()
    for k, val in (("T1", T1), ("T2", T2), ("T3", T3), ("T4", T4), ("T5", T5), ("T6", T6), ("T7", T7), ("FACTS", FACTS)):
        assert "{{%s}}" % k in tpl, k
        tpl = tpl.replace("{{%s}}" % k, val)
    open(os.path.join(HERE, "EVIDENCE.md"), "w").write(tpl)
    print(FACTS)


if __name__ == "__main__":
    main()
