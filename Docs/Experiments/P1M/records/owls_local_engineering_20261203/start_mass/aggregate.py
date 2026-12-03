#!/usr/bin/env python3
"""START-MASS aggregator: reads the driver outputs (1M: nots_out/*.start_mass.json; S1/S2: out_v3/*.json) and the 1M fit
records (eval.bin.json, fit.bin.json), prints the markdown table rows and writes table.json. Read-only on records."""
import json, math, glob, os
SM = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass"
REC = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/records/p1m_s1"
L10 = 1 / math.log(10)
def L(x): return [] if x is None else (x if isinstance(x, list) else [x])
def f(x, d=2): return "—" if x is None else (f"{x:.{d}f}")
rows = []
ONE_M = [("L_p1e6_c901_snr3_perm_r01", "SNR 3 shuffled (901-perm)"), ("L_p1e6_c902_snr2_perm_r01", "SNR 2 shuffled (902)"),
         ("L_p1e6_c903_snr1p5_perm_r01", "SNR 1.5 shuffled (903)"), ("L_p1e6_c904_snr1_perm_r01", "SNR 1 shuffled (904)"),
         ("L_p1e6_c901_snr3_r01", "SNR 3 index order (901)")]
for rid, lab in ONE_M:
    p = f"{SM}/nots_out/{rid}.start_mass.json"
    if not os.path.exists(p) or os.path.getsize(p) == 0: print("MISSING", rid); continue
    j = json.load(open(p)); e = json.load(open(f"{REC}/{rid}/eval.bin.json"))
    sel, ev = e["selection"], e["evidence"]
    F0, lzo, lzt, lz = sel["F_S0"], ev["logZ_occ"]["M1"], ev["logZ_T"], ev["logZ"]
    m = j["mode"]; lp = j["log_pi0_S0"]
    rows.append(dict(suite="1M", dataset=lab, run=rid, n=j["n"], p=j["p"], K=j["K"], J=j["J"],
        log_pi0_S0=lp["routeA_log_gamma0_minus_logZbar0"], B1=lp["routeB1_sampler_chain_log"], B2=lp["routeB2_sampler_cum_rows"],
        mode_log_pi0=m["log_pi0_routeA"], mode_lg0_check=m["log_pi0_stored_lg0_minus_logZbar0"], mode_size=m["size"],
        mode_miss=len(m["misses_truth"]), mode_add=len(m["adds_false"]), mode_S=m["S_orig"], mode_ties=m["ties"],
        S0_blocks=j["S0_blocks_count"], S0_block_detail=[(b["block"], b["size"], b["k_b"]) for b in j["S0_blocks"]],
        post_value=F0 - lzo, post_bound=F0 - lzt, post_raw=F0 - lz, raw_below_T=lz < lzt,
        post_src="fit occupancy: F_S0 − logZ_occ.M1 (≤ bound F_S0 − logZ_T); eval.bin.json", mpm_eq_S0=sel["mpm_eq_S0"],
        n_start_draws=2500 * 16, hashes=(j["data_bin_hash"], j["setup_bin_hash"])))
for p in sorted(glob.glob(f"{SM}/out_v3/S*_rep*.json")):
    j = json.load(open(p))
    if "log_pi0_S0" not in j: print("INCOMPLETE", p); continue
    lp = j["log_pi0_S0"]; m = j["mode"]; ft = j["fit"]; dc = j["data_check"]
    rows.append(dict(suite="S1" if j["setting_id"].startswith("S1") else "S2", dataset=f'{j["setting_id"]} rep {j["rep"]}',
        run=j["record"], n=j["n"], p=j["p"], K=j["K"], J=j["J"],
        log_pi0_S0=lp["v3_start_logmass"], B1=lp["routeB1_sampler_chain_log"], B2=lp["routeB2_sampler_cum_rows"],
        mode_log_pi0=m["log_pi0_direct"], mode_lg0_check=m["log_pi0_lg0_minus_logZbar0"], mode_size=m["size"],
        mode_miss=len(L(m["misses_truth"])), mode_add=len(L(m["adds_false"])), mode_S=L(m["S"]), mode_ties=m["ties"],
        S0_blocks=j["S0_blocks_count"], S0_block_detail=[(b["block"], b["size"], b["k_b"]) for b in L(j["S0_blocks"])],
        post_value=ft["log_pi_S0_evidence"], post_bound=ft["log_pi_S0_list_bound"], post_raw=ft["log_pi_S0_evidence"],
        raw_below_T=ft["logZ_below_logZ_list"], mpm_eq_S0=ft["success"],
        post_src="fit estimate: logpost_S0 − log_Z (≤ bound logpost_S0 − log_Z_list); rds", data_check=dc,
        n_start_draws=max(2500, j["n"], j["p"]) * 4,
        md5=(j["data_md5"], j["record_data_md5"], j.get("owls_r460_record_md5"), j.get("owls_r460_md5_match"))))
json.dump(rows, open(f"{SM}/table.json", "w"), indent=1, default=str)
print("| suite | dataset | n | p | log π₀(S₀) | log₁₀ π₀(S₀) | start mode: log π₀, size, misses/adds | blocks holding S₀ (size:k_b) | log Π(S₀\|D) [source] | MPM = S₀ | N·R′·π₀(S₀) |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
for r in rows:
    if r["suite"] == "1M":
        post = f'{f(r["post_value"],3)} (≤ {f(r["post_bound"],3)})' + (f'; raw {f(r["post_raw"],3)} not used (log Ẑ < log Z_T)' if r["raw_below_T"] else '')
    elif r["raw_below_T"]:
        post = f'≤ {f(r["post_bound"],3)} (bound; raw {f(r["post_raw"],3)} is below it, not used)'
    else:
        post = f'{f(r["post_value"],3)} (≤ {f(r["post_bound"],3)})'
    det = ", ".join(f"{s}:{k}" for _, s, k in r["S0_block_detail"])
    print(f'| {r["suite"]} | {r["dataset"]} | {r["n"]} | {r["p"]} | {f(r["log_pi0_S0"],3)} | {f(r["log_pi0_S0"]*L10,2)} | '
          f'{f(r["mode_log_pi0"],3)}, |S| {r["mode_size"]}, −{r["mode_miss"]} / +{r["mode_add"]} | {r["S0_blocks"]} ({det}) | {post} | {"yes" if r["mpm_eq_S0"] else "no"} | {r["n_start_draws"] * math.exp(r["log_pi0_S0"]):.2g} |')
print()
for r in rows:
    print(r["dataset"], "A-B1", r["log_pi0_S0"] - r["B1"], "A-B2", (r["log_pi0_S0"] - r["B2"]) if isinstance(r["B2"], float) else r["B2"],
          "mode A-lg0", r["mode_log_pi0"] - r["mode_lg0_check"], "ties", r["mode_ties"], r.get("data_check", {}).get("F_S0_absdiff"), r.get("md5"))
