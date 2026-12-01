#!/usr/bin/env python3
"""evidence_v4.py -- THM5-Fable F2: one row per v4 record in records/p1m_s1 (5 1M runs + R1a, R1b, R1c).

Reads only the stored JSON records (read-only). No fit is run.
usage: python3 evidence_v4.py <out_dir>

Sources, per run directory REC/<run>/:
  truth.json            S0, generating cell / snr / rho, permutation flag
  calib.bin.json        K, B, rule, I_max, tier budgets (H, N_final, L, Hm)
  setup.bin.json        partition kind, block cap, number of blocks
  island_<r>.bin.json   N, T, L, Hm, kernel, log Z_r
  eval.bin.json         pip.eq (min true, sup null), pip.island_spread, pip.T, selection (MPM, HPM vs S0),
                        evidence (logZ, logZ_T, logZ_occ), fit.meta (ls, ls0, flags, occ, hpm provenance)
  collect/island_logZ.json   minimum ESS/N per island
  diag.json             |z| of truths and nulls, beta-min ratio
"""
import csv, glob, json, math, os, sys

REC = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/records/p1m_s1"
NAMES = {
    "L_p1e6_c901_snr3_perm_r01": "1M SNR 3 shuffled (901-perm)",
    "L_p1e6_c902_snr2_perm_r01": "1M SNR 2 shuffled (902)",
    "L_p1e6_c903_snr1p5_perm_r01": "1M SNR 1.5 shuffled (903)",
    "L_p1e6_c904_snr1_perm_r01": "1M SNR 1 shuffled (904)",
    "L_p1e6_c901_snr3_r01": "1M SNR 3 index order (901)",
    "R1a_p5000_S1_07_r01": "R1a p=5000 (S1_07 rep 1 data)",
    "R1b_p1e5_c907_snr2_r01": "R1b p=1e5 index order (907)",
    "R1c_p1e5_c907_snr2_perm_r01": "R1c p=1e5 shuffled (907)",
}


def load(d, f):
    with open(os.path.join(d, f)) as fh:
        return json.load(fh)


def main(out_dir):
    rows = []
    for run, name in NAMES.items():
        d = os.path.join(REC, run)
        tr, cal, su, ev, dg = (load(d, f) for f in ("truth.json", "calib.bin.json", "setup.bin.json", "eval.bin.json", "diag.json"))
        isl = [load(d, os.path.basename(f)) for f in sorted(glob.glob(os.path.join(d, "island_*.bin.json")))]
        ilz_path = os.path.join(d, "collect/island_logZ.json")      # present for four of the eight records
        ilz = load(d, "collect/island_logZ.json") if os.path.exists(ilz_path) else None
        gi = tr.get("generator_info", {})
        tier = cal["settings"]["tiers"][cal["tier_final"]]
        pe, sp, pT = ev["pip"]["eq"], ev["pip"]["island_spread"], ev["pip"]["T"]
        sel, evd, meta = ev["selection"], ev["evidence"], ev["fit"]["meta"]
        s0 = len(tr["S0"])
        occ1 = [o for o in meta["occ"] if o["M"] == 1][0]
        lz = [i["logZ"] for i in isl]
        mean = sum(lz) / len(lz)
        rows.append({
            "suite": "1M" if run.startswith("L_") else "R1", "dataset": name, "run": run, "engine": "e993ece2 mode " + ev["mode"],
            "success": sel["mpm_eq_S0"], "n": ev["data"]["n"], "p": ev["data"]["p"], "s0": s0,
            "design": "AR(1) rho=%s, truths = first 10 generated columns, SNR %s%s" % (
                gi.get("rho_generating"), gi.get("snr"), "; columns shuffled" if gi.get("permuted") else "; index order"),
            "beta_min_ratio": dg["beta_min_ratio"], "min_true_abs_z": dg["min_true_abs_z"], "max_null_abs_z": dg["max_null_abs_z"],
            "K": cal["settings"]["K"], "B": cal["settings"]["B"], "block_cap": su["B_blocks"], "partition": su["partition"],
            "blocks_J": su["J"], "calib_rule": cal["settings"]["rule"], "I_max": cal["settings"]["I_max"], "H": tier["H"],
            "N": isl[0]["N"], "Rp": len(isl), "T": "/".join(sorted({str(i["T"]) for i in isl})), "L": isl[0]["L"], "Hm": isl[0]["Hm"],
            "ell": tier["ell"], "kernel": isl[0]["kernel"],
            "logPi_S0_occ": sel["F_S0"] - evd["logZ_occ"]["M1"], "logPi_S0_bound": sel["F_S0"] - evd["logZ_T"],
            "logPi_S0_raw": sel["F_S0"] - evd["logZ"],
            "min_true_pip": pe["min_true"], "max_null_pip": pe["sup_null"], "n_null_gt_half": pe["n_null_gt_0.5"],
            "n_null_gt_0.1": pe["n_null_gt_0.1"],
            "island_pip_max_range": sp["max_range"], "island_pip_max_sd": sp["max_sd"],
            "mpm_eq_S0": sel["mpm_eq_S0"], "mpm_fn": sel["mpm_fn"], "mpm_fp": sel["mpm_fp"],
            "hpm_eq_S0": sel["hpm_eq_S0"], "hpm_fn": sel["hpm_fn"], "hpm_fp": sel["hpm_fp"],
            "F_hpm_minus_F_S0": sel["F_hpm_minus_F_S0"], "S0_in_store": sel["S0_in_store"], "S0_store_rank": sel["S0_store_rank"],
            "hpm_phase": meta["hpm_phase"], "hpm_mech": meta["hpm_mech"], "hpm_phi": meta["hpm_phi"],
            "ls_moves": meta["ls"]["moves"], "ls_termination": meta["ls"]["termination"],
            "ls0_mode_size": meta["mode_size"], "ls0_moves": meta["ls0"]["moves"], "ls0_cap": meta["ls0_cap"],
            "ls0_termination": meta["ls0"]["termination"], "ls0_returned_F_minus_hpm_F": meta["ls0"]["returned_F"] - meta["hpm_F"],
            "ls0_centre_F_minus_hpm_F": meta["ls0"]["centre_F"] - meta["hpm_F"], "ls0_hpm_changed": meta["flags"]["ls0_hpm_changed"],
            "E1": meta["flags"]["E1"], "E2": meta["flags"]["E2"], "E3": meta["flags"]["E3"],
            "logZ_r_sd": math.sqrt(sum((x - mean) ** 2 for x in lz) / (len(lz) - 1)), "logZ_r_range": max(lz) - min(lz),
            "R_eff": evd["R_eff"], "ess_min_over_N": min(v["min_ess_over_N"] for v in ilz["min_ess_over_N_by_island"].values()) if ilz else "not stored",
            "list_n": ev["store"]["size"], "list_S0_weight": math.exp(sel["F_S0"] - evd["logZ_T"]) if sel["S0_in_store"] else 0.0,
            # with pip_T = PIPs renormalised over the stored list:  1 - s0 (1 - min_j pip_T_j) <= superset weight <= min_j pip_T_j
            "list_superset_lower": max(0.0, 1 - s0 * (1 - pT["min_true"])), "list_superset_upper": pT["min_true"],
            "occ_top1": occ1["occ"], "top1_is_S0": sel["S0_store_rank"] == 0,
        })
    os.makedirs(out_dir, exist_ok=True)
    path = os.path.join(out_dir, "evidence_v4.tsv")
    with open(path, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()), delimiter="\t")
        w.writeheader()
        w.writerows(rows)
    print("wrote", path)


if __name__ == "__main__":
    main(sys.argv[1])
