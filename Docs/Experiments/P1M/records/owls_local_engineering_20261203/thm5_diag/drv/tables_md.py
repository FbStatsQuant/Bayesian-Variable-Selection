"""THM5-DIAG: markdown tables for the report from E1/<ds>/summary.json and nots_out/<run>/E2/island_meta.csv.
usage: python3 tables_md.py <thm5_diag dir> > tables.md"""
import csv, json, os, sys
R = sys.argv[1]
E1 = os.path.join(R, "E1")
order = ["903_perm", "902_perm", "901_perm", "901_idx", "904_perm", "R1c", "R1b", "R1a",
         "S1_02_rep1", "S1_02_rep2", "S1_03_rep1", "S1_03_rep2", "S1_04_rep1", "S1_04_rep2", "S1_06_rep1", "S1_06_rep2",
         "S1_07_rep1", "S1_07_rep2", "S2_030_rep1", "S2_030_rep2", "S2_070_rep1", "S2_070_rep2", "S2_089_rep1", "S2_089_rep2",
         "S2_090_rep1", "S2_090_rep2", "S2_120_rep1", "S2_120_rep2"]
S = {d: json.load(open(os.path.join(E1, d, "summary.json"))) for d in order if os.path.exists(os.path.join(E1, d, "summary.json"))}
f2 = lambda x: "NA" if x is None else (f"{x:.2f}" if isinstance(x, float) else str(x))
yn = lambda b: "yes" if b else "no"
print("### Table 1. Truth lattice and LS0 (files: E1/<ds>/lattice*.csv, null_summary.csv, ls0_path.csv, summary.json)\n")
print("| dataset | mode∩S₀ | S₀ reachable from mode∩S₀ by truth additions, φ = 1 / 0.9 / 0.5 / 0.25 | lattice dead ends φ = 1 (of 1023) | truth additions Δ₁>0 (of s₀·2^(s₀−1)) | Δ₁<0<Δ₀ (H-P candidates) | lattice bases where best null beats best missing truth | LS0: moves → returned | LS0 return − F(S₀) |")
print("|---|---|---|---|---|---|---|---|---|")
for d, s in S.items():
    reach = " / ".join(yn(s[f"S0_reachable_from_modecapS0_phi{p}"]) for p in ("1.0", "0.9", "0.5", "0.25"))
    ls = s["ls0"]; mv = "; ".join(x["move_from_prev"] for x in ls[1:]) or "0 moves"
    last = ls[-1]
    ret = "S₀" if s["ls0_returned_is_S0"] else f"miss {last['miss']}/add {last['add']}"
    print(f"| {d} | {s['mode_cap_S0_size']} | {reach} | {s['lattice_dead_ends_phi1.0']} | {s['truth_adds_dF1_pos']}/{s['truth_adds_total']} | {s['truth_adds_dF1_neg_dF0_pos']} | "
          f"{s['lattice_bases_best_null_beats_best_truth']} | {mv} → {ret} | {f2(s['ls0_returned_F_minus_F_S0'])} |")
print("\n### Table 2. Null shell at S₀ (files: E1/<ds>/null_summary.csv, deletion_odds.csv, addition_odds.csv, pair_interactions.csv, trap_summary.csv)\n")
print("| dataset | F(S₀) | lattice argmax = S₀ | best null Δ₁ at S₀ (#Δ₁>0) | max truth deletion log-odds at S₀ | log Σ addition odds at S₀ | max over S₀+k (top-20) of log Σ addition odds | max truth deletion log-odds at S₀+k | pairs: max I / #I>1 / #I>2 / share of I>1 that are graph neighbours | best single move from LS0 return / best two-move | fast vs engine max |Δ| |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
for d, s in S.items():
    t = s.get("trap", {})
    print(f"| {d} | {s['F_S0']:.4f} | {yn(s['lattice_argmax_is_S0'])} | {f2(s['S0_best_null_add_dF1'])} ({s['S0_n_null_dF1_pos']}) | {f2(s['S0_max_truth_del_logodds'])} | "
          f"{f2(s.get('S0_log_sum_add_odds'))} | {f2(s.get('S0plusk_log_sum_add_odds_max'))} | {f2(s.get('S0plusk_max_truth_del_logodds'))} | "
          f"{f2(s.get('pairs_max_I'))} / {s.get('pairs_n_I_gt_1')} / {s.get('pairs_n_I_gt_2')} / {f2(s.get('pairs_I_gt_1_frac_neighbours'))} | "
          f"{f2(float(t['best_single_dF'])) if t else 'NA'} / {f2(float(t['best_two_move_dF'])) if t else 'NA'} | {s.get('fast_vs_engine_max_abs_diff', 0):.1e} |")
runs = {"903_perm": "L_p1e6_c903_snr1p5_perm_r01", "902_perm": "L_p1e6_c902_snr2_perm_r01", "901_perm": "L_p1e6_c901_snr3_perm_r01",
        "901_idx": "L_p1e6_c901_snr3_r01", "904_perm": "L_p1e6_c904_snr1_perm_r01", "R1c": "R1c_p1e5_c907_snr2_perm_r01",
        "R1b": "R1b_p1e5_c907_snr2_r01", "R1a": "R1a_p5000_S1_07_r01"}
print("\n### Table 3. E2(c) per-island read of island_*.bin (files: nots_out/<run>/E2/island_meta.csv, pip_by_island_round.csv)\n")
print("| dataset | islands MPM = S₀ | islands HPM = S₀ | min over islands of min true PIP | max over islands of max null PIP (var) | min/max per-round PIP of the weakest truth | max per-round PIP of any tracked null | max |Σ_h rb_round/(N·Hm) − pip_r| |")
print("|---|---|---|---|---|---|---|---|")
for d, run in runs.items():
    p = os.path.join(R, "nots_out", run, "E2", "island_meta.csv")
    if not os.path.exists(p):
        continue
    m = list(csv.DictReader(open(p)))
    pr = list(csv.DictReader(open(os.path.join(R, "nots_out", run, "E2", "pip_by_island_round.csv"))))
    tr = {}
    for x in pr:
        if x["is_truth"] == "1":
            tr.setdefault(x["var_orig"], []).append(float(x["pip_round"]))
    weak = min(tr, key=lambda k: min(tr[k]))
    nul = max(float(x["pip_round"]) for x in pr if x["is_truth"] == "0")
    mx = max(m, key=lambda x: float(x["max_null_pip"]))
    print(f"| {d} | {sum(int(x['mpm_eq_S0']) for x in m)}/{len(m)} | {sum(int(x['hpm_eq_S0']) for x in m)}/{len(m)} | {min(float(x['min_true_pip']) for x in m):.4f} | "
          f"{float(mx['max_null_pip']):.4f} ({mx['argmax_null_orig']}) | {weak}: {min(tr[weak]):.4f}/{max(tr[weak]):.4f} | {nul:.4f} | {max(float(x['max_abs_rbsum_minus_pip']) for x in m):.1e} |")
