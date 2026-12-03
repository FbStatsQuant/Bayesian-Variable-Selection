#!/usr/bin/env python3
"""E2 (1M part): read-only extraction from the 8 stored p1m_s1 records (JSON only). Writes under E2/<id>/ only.
Run: nice -n 19 python3 -I e2_1m.py
"""
import csv, json, os

REC = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/records/p1m_s1"
OUT = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/thm5_diag/E2"
IDS = {
    "901_perm": "L_p1e6_c901_snr3_perm_r01",
    "901_idx": "L_p1e6_c901_snr3_r01",
    "902_perm": "L_p1e6_c902_snr2_perm_r01",
    "903_perm": "L_p1e6_c903_snr1p5_perm_r01",
    "904_perm": "L_p1e6_c904_snr1_perm_r01",
    "R1a": "R1a_p5000_S1_07_r01",
    "R1b": "R1b_p1e5_c907_snr2_r01",
    "R1c": "R1c_p1e5_c907_snr2_perm_r01",
}


def J(path):
    with open(path) as f:
        return json.load(f)


def fv(value, src):
    return {"value": value, "source": src}


def wj(obj, path):
    with open(path, "w") as f:
        json.dump(obj, f, indent=1, sort_keys=False)
        f.write("\n")


for did, rec in IDS.items():
    rd = os.path.join(REC, rec)
    od = os.path.join(OUT, did)
    os.makedirs(od, exist_ok=True)
    ev = J(rd + "/eval.bin.json")
    fit = J(rd + "/fit.bin.json")
    m = ev["fit"]["meta"]
    sel = ev["selection"]
    tr = J(rd + "/truth.json")
    gi = tr["generator_info"]
    res = J(rd + "/result/result.json")
    EV = lambda f: f"{rec}/eval.bin.json:{f}"
    FB = lambda f: f"{rec}/fit.bin.json:{f}"
    F_S0 = sel["F_S0"]

    # design: NEVER the top-level truth.json design/rho label (known wrong for the permuted copies)
    design = {
        "dgp": "AR(1) rho = 0.6 in ORIGINAL column order" if gi.get("rho_generating") == 0.6 else "see generator_info",
        "source": f"{rec}/truth.json:generator_info.rho_generating = {gi.get('rho_generating')}; generator_info.data_generator = {gi.get('data_generator')}",
        "permuted": gi.get("permuted"),
        "ignored_field": "truth.json top-level design/rho NOT reported (known label issue for permuted copies; see LABEL_AUDIT_20261201.md)",
    }
    meta = {"dataset": did, "record": rd, "n": ev["data"]["n"], "p": ev["data"]["p"], "K": ev["data"]["K"],
            "snr": gi.get("snr"), "setting_id": gi.get("setting_id"), "design": design,
            "S0_in_file_index_space_1based": tr["S0"], "S0_source": f"{rec}/truth.json:S0"}

    # ---- a) ls0.json
    ls0 = {
        **meta,
        "stored": {
            "fit.meta.ls0": fv(m["ls0"], EV("fit.meta.ls0")),
            "fit.meta.ls": fv(m["ls"], EV("fit.meta.ls (second local-search summary as stored; its meaning is per engine docs, not verified here)")),
            "ls0_cap": fv(m["ls0_cap"], EV("fit.meta.ls0_cap")),
            "ls0_moves": fv(m["ls0_moves"], EV("fit.meta.ls0_moves")),
            "mode_size": fv(m["mode_size"], EV("fit.meta.mode_size (size of the start mode)")),
            "mode": fv(m["mode"], EV("fit.meta.mode")),
            "hpm_before_ls0_F": fv(m["hpm_before_ls0_F"], EV("fit.meta.hpm_before_ls0_F")),
            "hpm_before_local_F": fv(m["hpm_before_local_F"], EV("fit.meta.hpm_before_local_F")),
            "hpm_F": fv(m["hpm_F"], EV("fit.meta.hpm_F")),
            "flags_ls0_improved": fv(m["flags"]["ls0_improved"], EV("fit.meta.flags.ls0_improved")),
            "flags_ls0_hpm_changed": fv(m["flags"]["ls0_hpm_changed"], EV("fit.meta.flags.ls0_hpm_changed")),
            "flags_ls0_local_limit": fv(m["flags"]["ls0_local_limit"], EV("fit.meta.flags.ls0_local_limit")),
            "ls0_seconds": fv(m["timings"]["ls0_seconds"], EV("fit.meta.timings.ls0_seconds")),
            "tail_local_seconds": fv(m["timings"]["tail_local_seconds"], EV("fit.meta.timings.tail_local_seconds")),
            "selection_prov_ls0_moves": fv(sel["prov_ls0_moves"], EV("selection.prov_ls0_moves")),
            "selection_prov_mode_size": fv(sel["prov_mode_size"], EV("selection.prov_mode_size")),
        },
        "derived": {
            "F_S0": fv(F_S0, EV("selection.F_S0")),
            "ls0_centre_F_minus_F_S0": fv(m["ls0"]["centre_F"] - F_S0, "derived: fit.meta.ls0.centre_F - selection.F_S0"),
            "ls0_returned_F_minus_F_S0": fv(m["ls0"]["returned_F"] - F_S0, "derived: fit.meta.ls0.returned_F - selection.F_S0"),
            "ls0_returned_F_minus_centre_F": fv(m["ls0"]["returned_F"] - m["ls0"]["centre_F"], "derived"),
            "ls0_returned_F_minus_hpm_F": fv(m["ls0"]["returned_F"] - m["hpm_F"], "derived: fit.meta.ls0.returned_F - fit.meta.hpm_F"),
            "ls0_returned_F_equals_F_S0_abs_diff_lt_1e-8": fv(abs(m["ls0"]["returned_F"] - F_S0) < 1e-8, "derived (the returned model is S0 itself or an F-tie; its members are not stored)"),
            "ls0_centre_F_equals_F_S0_abs_diff_lt_1e-8": fv(abs(m["ls0"]["centre_F"] - F_S0) < 1e-8, "derived (start mode scores F(S0))"),
            "ls0_centre_F_equals_hpm_F_abs_diff_lt_1e-8": fv(abs(m["ls0"]["centre_F"] - m["hpm_F"]) < 1e-8, "derived"),
        },
        "fit.bin.json": {
            "ls0_or_path_fields": fv([k for k in fit if "ls" in k.lower() and "ls0" in k.lower()], f"{rec}/fit.bin.json keys containing 'ls0'"),
            "has_hpm_F": fv(fit.get("hpm_F"), FB("hpm_F")),
            "has_timings_ls0_seconds": fv(fit["timings"].get("ls0_seconds"), FB("timings.ls0_seconds")),
            "note": "fit.bin.json carries no LS0 summary beyond hpm_F and timings.ls0_seconds; the LS0 summary lives in eval.bin.json fit.meta.",
        },
        "not_stored": {
            "path": "not stored: no list of moves, move types (add/delete/swap) or variables in any JSON (eval.bin.json, fit.bin.json, island_*.bin.json, collect/*.json, result/result.json)",
            "start_mode_members": "not stored in JSON (only mode_size and centre_F); the start mode itself is in setup.bin (binary, on NOTS)",
            "returned_model_members": "not stored in JSON (only returned_F)",
            "note": "ls0 and ls keys stored: " + ", ".join(sorted(m["ls0"].keys())),
        },
    }
    wj(ls0, od + "/ls0.json")

    # ---- b) provenance.json
    prov = {
        **meta,
        "hpm_ev_full": fv(sel["prov_hpm_ev"], EV("selection.prov_hpm_ev (identical to fit.meta.hpm_ev: %s)" % (sel["prov_hpm_ev"] == m["hpm_ev"]))),
        "phase": fv(sel["prov_hpm_phase"], EV("selection.prov_hpm_phase")),
        "stage": fv(sel["prov_hpm_ev"].get("stage"), EV("selection.prov_hpm_ev.stage")),
        "round": fv(sel["prov_hpm_ev"].get("round"), EV("selection.prov_hpm_ev.round")),
        "phi": fv(sel["prov_hpm_phi"], EV("selection.prov_hpm_phi")),
        "mechanism": fv(sel["prov_hpm_mech"], EV("selection.prov_hpm_mech")),
        "island": fv(sel["prov_hpm_ev"].get("island"), EV("selection.prov_hpm_ev.island (0 = pilot/calibration or table, 1..16 = final islands; per hpm_ev.phase)")),
        "particle": fv(sel["prov_hpm_ev"].get("particle"), EV("selection.prov_hpm_ev.particle")),
        "hpm_incomplete": fv(m.get("hpm_incomplete"), EV("fit.meta.hpm_incomplete")),
        "hpm": fv(sel["hpm"], EV("selection.hpm (file index space, 1-based)")),
        "hpm_F": fv(sel["F_hpm"], EV("selection.F_hpm")),
        "F_S0": fv(F_S0, EV("selection.F_S0")),
        "F_hpm_minus_F_S0": fv(sel["F_hpm_minus_F_S0"], EV("selection.F_hpm_minus_F_S0")),
        "hpm_eq_S0": fv(sel["hpm_eq_S0"], EV("selection.hpm_eq_S0")),
        "mpm_eq_S0": fv(sel["mpm_eq_S0"], EV("selection.mpm_eq_S0")),
        "mpm": fv(sel["mpm"], EV("selection.mpm")),
        "S0_in_store": fv(sel["S0_in_store"], EV("selection.S0_in_store")),
        "S0_store_rank": fv(sel["S0_store_rank"], EV("selection.S0_store_rank")),
        "outcome_class": fv(sel["outcome_class"], EV("selection.outcome_class")),
        "hpm_tp_fp_fn_hamming": fv([sel["hpm_tp"], sel["hpm_fp"], sel["hpm_fn"], sel["hpm_hamming"]], EV("selection.hpm_tp/fp/fn/hamming")),
        "ls0_improved": fv(m["flags"]["ls0_improved"], EV("fit.meta.flags.ls0_improved")),
        "ls0_hpm_changed": fv(m["flags"]["ls0_hpm_changed"], EV("fit.meta.flags.ls0_hpm_changed")),
        "pi_hat_S0": fv(res.get("pi_hat_S0"), f"{rec}/result/result.json:pi_hat_S0"),
        "other_fields_in_hpm_ev_not_interpreted": "seg, sub, unit, xph, position, tier, iter are reported verbatim in hpm_ev_full; their meaning is defined in the engine, not asserted here",
    }
    wj(prov, od + "/provenance.json")

    # ---- c) pip_stored
    islands = []
    for i in range(1, 17):
        b = J(f"{rd}/island_{i}.bin.json")
        islands.append({"island": i, "logZ": b["logZ"], "init_hash": b.get("init_hash"), "output_hash": b.get("output_hash"),
                        "T": b.get("T"), "L": b.get("L"), "Hm": b.get("Hm"), "N": b.get("N"), "B": b.get("B"), "seed": b.get("seed"),
                        "seconds_island": b["seconds"]["island"], "status": b.get("status")})
    pi_res = {p["island"]: p for p in res["ess"]["per_island"]}
    for r_ in islands:
        e_ = pi_res[r_["island"]]
        r_["min_ess"] = e_["min_ess"]; r_["min_ess_over_N"] = e_["min_ess_over_N"]; r_["stage_of_min_ess"] = e_["stage_of_min"]
    logZ_r_eval = ev["evidence"]["logZ_r"]
    collect_ilz = os.path.join(rd, "collect/island_logZ.json")
    ilz = J(collect_ilz) if os.path.exists(collect_ilz) else None
    ess_fl = os.path.join(rd, "collect/ess_flagged.json")
    isl16 = os.path.join(rd, "collect/island16.json")
    extra_stage_files = {}
    if os.path.exists(ess_fl):
        x = J(ess_fl)
        extra_stage_files["collect/ess_flagged.json"] = {"flags": x["flags"], "global_min": x["global_min"],
                                                         "islands_with_per_stage_ess": {k: {"T": v["T"], "n_st_ess": len(v["st_ess"]), "min_st_ess": min(v["st_ess"]), "logZ": v["logZ"]} for k, v in x["islands"].items()}}
    if os.path.exists(isl16):
        x = J(isl16)
        extra_stage_files["collect/island16.json"] = {k: (x[k] if k not in ("grid", "st_ess", "st_phi") else f"list[{len(x[k])}] (per-stage, in file)") for k in x}
    with open(od + "/pip_stored.csv", "w", newline="") as f:
        w = csv.writer(f)
        cols = ["island", "logZ_island_bin_json", "logZ_r_eval_bin_json", "logZ_collect_island_logZ", "min_ess", "min_ess_over_N", "stage_of_min_ess", "init_hash", "output_hash"]
        w.writerow(cols)
        for r_ in islands:
            i = r_["island"]
            w.writerow([i, r_["logZ"], logZ_r_eval[i - 1], (ilz["logZ_by_island"][str(i)] if ilz else "not stored"),
                        r_["min_ess"], r_["min_ess_over_N"], r_["stage_of_min_ess"], r_["init_hash"], r_["output_hash"]])
    true_pip = res["pip"]["true_pip"]
    with open(od + "/pip_true.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["column_1based_file_index_space", "pip_merged"])
        for k, v in true_pip.items():
            w.writerow([k, v])
    pj = {
        **meta,
        "per_island_logZ_stored": fv([r_["logZ"] for r_ in islands], f"{rec}/island_<i>.bin.json:logZ (i=1..16); also eval.bin.json:evidence.logZ_r; also collect/island_logZ.json:logZ_by_island when present"),
        "collect_island_logZ_json_present": ilz is not None,
        "per_island_min_ESS_stored": fv([[r_["island"], r_["min_ess"], r_["min_ess_over_N"], r_["stage_of_min_ess"]] for r_ in islands], f"{rec}/result/result.json:ess.per_island[].min_ess/min_ess_over_N/stage_of_min"),
        "min_ess_global": fv({k: v for k, v in res["ess"].items() if k != "per_island"}, f"{rec}/result/result.json:ess"),
        "per_stage_ESS_files": extra_stage_files or "none present (collect/ess_flagged.json and collect/island16.json absent)",
        "merged_pip_summary": fv({"T": {k: v for k, v in ev["pip"]["T"].items() if k != "reliability"},
                                  "eq": {k: v for k, v in ev["pip"]["eq"].items() if k != "reliability"},
                                  "Z": {k: v for k, v in ev["pip"]["Z"].items() if k != "reliability"}},
                                 EV("pip.{T,eq,Z} (argmin_true/argsup_null are 0-based in eval.bin.json; result.json uses 1-based)")),
        "island_spread_of_pip": fv(ev["pip"]["island_spread"], EV("pip.island_spread (max over ALL columns of the across-island sd/range of pip; the per-island PIP vectors themselves are not in JSON)")),
        "max_null_and_true_pip_merged": fv({k: res["pip"][k] for k in ("min_true", "argmin_true", "max_null", "argmax_null", "n_null_gt_0.1", "n_null_gt_0.5", "sum_pip", "source")}, f"{rec}/result/result.json:pip"),
        "true_pip_merged_10": fv(true_pip, f"{rec}/result/result.json:pip.true_pip (also in pip_true.csv)"),
        "occupancy_per_island_logZ_occ": fv(m["occ"], EV("fit.meta.occ: per-M occupancy log Z estimates per island (log_Z_occ_r); NOT a PIP")),
        "storage_answer": {
            "per_round_PIP": "NOT stored in these JSON files (no rb_round / per-round field)",
            "per_island_PIP": "NOT stored in these JSON files (only the across-island spread summary pip.island_spread)",
            "per_island_MPM": "NOT stored in these JSON files",
            "per_island_logZ": "stored (island_i.bin.json:logZ)",
            "per_island_min_ESS": "stored (result/result.json ess.per_island)",
            "where_else": "island_<i>.bin (binary, NOTS) is where per-island/round PIP would be read by the lead",
        },
    }
    wj(pj, od + "/pip_stored.json")

    print(did, "ok  ls0 moves", m["ls0"]["moves"], m["ls0"]["termination"], "hpm_ev", sel["prov_hpm_phase"], sel["prov_hpm_ev"]["island"])
