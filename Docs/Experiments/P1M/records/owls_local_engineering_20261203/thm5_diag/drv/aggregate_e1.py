"""THM5-DIAG E1 aggregation (lead THM5-DIAG, 2026-12-01). Reads each E1/<dataset>/ CSV set written by thm5_scan_core.h
and writes E1/<dataset>/summary.json plus E1/E1_SUMMARY.csv (one row per dataset). Pure post-processing; every value is
computed from the CSVs named in the field comments.
usage: python3 aggregate_e1.py <E1 dir>
"""
import csv, json, math, os, sys

E1 = sys.argv[1]
PHIS = [0.25, 0.5, 0.75, 0.9, 1.0]

def rd(d, f):
    p = os.path.join(d, f)
    return list(csv.DictReader(open(p))) if os.path.exists(p) else []

def fl(x):
    try:
        return float(x)
    except Exception:
        return float("nan")

def summarise(d):
    s = {"dataset": os.path.basename(d)}
    lat = rd(d, "lattice.csv"); mv = rd(d, "lattice_moves.csv")
    if not lat:
        return None
    s0 = int(lat[-1]["size"]); full = (1 << s0) - 1
    F = {int(r["mask"]): fl(r["F"]) for r in lat}
    order = [int(r["truth_orig"]) for r in rd(d, "lattice_order.csv")]
    pos = {o: i for i, o in enumerate(order)}
    add = {}   # (mask, i) -> (dF1, dF0) for adding truth i to mask
    for r in mv:
        if r["move"] == "add":
            add[(int(r["mask"]), pos[int(r["j_orig"])])] = (fl(r["dF1"]), fl(r["dF0"]))
    s["s0"] = s0; s["F_S0"] = F[full]
    # lattice argmax and S0 rank within the lattice (lattice.csv F)
    best = max(F, key=lambda m: F[m]); s["lattice_argmax_is_S0"] = best == full; s["lattice_argmax_F_minus_F_S0"] = F[best] - F[full]
    # lattice dead ends at phi: A != S0 with every missing-truth addition blend <= 0 (lattice_moves.csv)
    def blend(t, phi): return (1 - phi) * t[1] + phi * t[0]
    for phi in PHIS:
        dead = [m for m in F if m != full and all(blend(add[(m, i)], phi) <= 0 for i in range(s0) if not m >> i & 1)]
        s[f"lattice_dead_ends_phi{phi}"] = len(dead)
        if phi == 1.0:
            s["lattice_dead_ends_phi1_examples"] = [{"mask": m, "size": bin(m).count("1"), "F_minus_F_S0": F[m] - F[full]} for m in sorted(dead, key=lambda m: -F[m])[:5]]
    # truth additions with dF1 < 0 < dF0 (blend positive for phi < dF0/(dF0-dF1)): H-P candidates (lattice_moves.csv)
    hp = [(m, i, t) for (m, i), t in add.items() if t[0] < 0 < t[1]]
    s["truth_adds_total"] = len(add); s["truth_adds_dF1_pos"] = sum(1 for t in add.values() if t[0] > 0)
    s["truth_adds_dF1_neg_dF0_pos"] = len(hp)
    s["truth_adds_dF1_neg_dF0_pos_max_phi_star"] = max((t[1] / (t[1] - t[0]) for _, _, t in hp), default=None)
    # reachability from B = start mode n S0 by truth additions with blend > 0 at fixed phi (lattice_moves.csv)
    ps = {r["base_id"]: r for r in rd(d, "ls0_path.csv")}
    B = 0
    if "mode_cap_S0" in ps and ps["mode_cap_S0"]["members_orig"]:
        for o in ps["mode_cap_S0"]["members_orig"].split(";"):
            B |= 1 << pos[int(o)]
    s["mode_cap_S0_mask"] = B; s["mode_cap_S0_size"] = bin(B).count("1")
    for phi in PHIS:
        R = {B}; st = [B]
        while st:
            m = st.pop()
            for i in range(s0):
                if not m >> i & 1 and blend(add[(m, i)], phi) > 0 and (m | 1 << i) not in R:
                    R.add(m | 1 << i); st.append(m | 1 << i)
        s[f"S0_reachable_from_modecapS0_phi{phi}"] = full in R
        s[f"n_reachable_from_modecapS0_phi{phi}"] = len(R)
    # greedy truth cascade from B at phi=1 (best truth addition each step)
    m = B; path = []
    while m != full:
        i, t = max(((i, add[(m, i)]) for i in range(s0) if not m >> i & 1), key=lambda x: x[1][0])
        path.append({"add": order[i], "dF1": t[0], "dF0": t[1]})
        if t[0] <= 0:
            break
        m |= 1 << i
    s["greedy_truth_cascade_from_modecapS0"] = {"reached_S0": m == full, "steps": path}
    # null competition on the lattice (null_summary.csv): bases where the best null addition beats every missing truth
    ns = {r["base_id"]: r for r in rd(d, "null_summary.csv")}
    beat = []; margins = []
    for mm in range(full):
        r = ns.get(f"lat{mm}")
        if not r:
            continue
        bn, bt = fl(r["best_null_dF1"]), fl(r["best_missing_truth_dF1_fast"])
        margins.append(bt - bn)
        if bn > bt:
            beat.append(mm)
    s["lattice_bases_best_null_beats_best_truth"] = len(beat)
    s["lattice_min_truth_minus_null_margin"] = min(margins) if margins else None
    # the same along the greedy cascade
    m = B; cm = []
    for st_ in path:
        r = ns.get(f"lat{m}")
        if r:
            cm.append(fl(r["best_missing_truth_dF1_fast"]) - fl(r["best_null_dF1"]))
        m |= 1 << pos[st_["add"]]
    s["greedy_cascade_min_truth_minus_null_margin"] = min(cm) if cm else None
    # S0 local optimality / null shell (null_summary.csv lat<full>, deletion_odds.csv, addition_odds.csv)
    r = ns.get(f"lat{full}", {})
    s["S0_best_null_add_dF1"] = fl(r.get("best_null_dF1")); s["S0_best_null_add_orig"] = r.get("best_null_orig")
    s["S0_n_null_dF1_pos"] = int(r.get("n_null_dF1_pos_fast", -1)) if r else None
    do = [x for x in rd(d, "deletion_odds.csv") if x["base_id"] == "S0"]
    s["S0_max_truth_del_logodds"] = max((fl(x["log_del_odds"]) for x in do), default=None)
    s["S0_max_truth_del_orig"] = max(do, key=lambda x: fl(x["log_del_odds"]))["j_orig"] if do else None
    ao = rd(d, "addition_odds.csv")
    a0 = [x for x in ao if x["base_id"] == "S0"]
    if a0:
        s["S0_log_sum_add_odds"] = fl(a0[0]["log_sum_add_odds_fast"]); s["S0_max_add_term_log"] = fl(a0[0]["max_term_log_engine"])
    other = [x for x in ao if x["base_id"] != "S0"]
    s["S0plusk_log_sum_add_odds_max"] = max((fl(x["log_sum_add_odds_fast"]) for x in other), default=None)
    dk = [x for x in rd(d, "deletion_odds.csv") if x["base_id"] != "S0" and x["j_is_truth"] == "1"]
    s["S0plusk_max_truth_del_logodds"] = max((fl(x["log_del_odds"]) for x in dk), default=None)
    # superset deletions: at S0+k, can the null be deleted favourably (dF1 for k < 0 means deletion favoured)
    sd = [x for x in rd(d, "superset_deletions.csv") if x["base_id"] != "S0" and x["j_is_truth"] == "0"]
    s["S0plusk_null_dF1_max"] = max((fl(x["dF1"]) for x in sd), default=None)
    # pair interactions at S0 (pair_interactions.csv)
    pi = [x for x in rd(d, "pair_interactions.csv") if x["base_id"] == "S0"]
    Is = [fl(x["I"]) for x in pi]
    if Is:
        s["pairs_n"] = len(Is); s["pairs_max_I"] = max(Is); s["pairs_min_I"] = min(Is)
        s["pairs_n_I_gt_1"] = sum(1 for v in Is if v > 1); s["pairs_n_I_gt_2"] = sum(1 for v in Is if v > 2)
        top = max(pi, key=lambda x: fl(x["I"]))
        s["pairs_max_I_pair"] = {k: top[k] for k in ("k_orig", "l_orig", "I", "dF1_k", "dF1_l", "dF1_pair", "l_in_Nk")}
        s["pairs_max_dF1_pair"] = max(fl(x["dF1_pair"]) for x in pi)
        big = [x for x in pi if fl(x["I"]) > 1]
        s["pairs_I_gt_1_frac_neighbours"] = (sum(1 for x in big if x["l_in_Nk"] == "1" or x["k_in_Nl"] == "1") / len(big)) if big else None
    # LS0 path (ls0_path.csv) and trap (trap_summary.csv)
    lp = [x for x in rd(d, "ls0_path.csv") if x["base_id"].startswith("ls0_")]
    s["ls0"] = [{k: x[k] for k in ("base_id", "size", "miss", "add", "F_engine", "F_stored", "abs_diff", "move_from_prev")} for x in lp]
    s["ls0_returned_is_S0"] = bool(lp) and lp[-1]["miss"] == "0" and lp[-1]["add"] == "0"
    s["ls0_returned_F_minus_F_S0"] = fl(lp[-1]["F_engine"]) - F[full] if lp else None
    s["ls0_max_abs_diff_vs_stored"] = max((fl(x["abs_diff"]) for x in lp), default=None)
    ts = rd(d, "trap_summary.csv")
    if ts:
        t = ts[0]
        s["trap"] = {k: t[k] for k in t}
    fv = rd(d, "fast_vs_engine.csv")
    if fv:
        s["fast_vs_engine_max_abs_diff"] = fl(fv[0]["max_abs_diff"]); s["fast_vs_engine_n"] = int(fv[0]["n_compared"])
    inp = os.path.join(d, "inputs.json")
    if os.path.exists(inp):
        j = json.load(open(inp))
        if "data_check" in j:
            s["F_S0_record_absdiff"] = j["data_check"]["F_S0_absdiff"]
    return s

rows = []
for name in sorted(os.listdir(E1)):
    d = os.path.join(E1, name)
    if os.path.isdir(d):
        s = summarise(d)
        if s:
            json.dump(s, open(os.path.join(d, "summary.json"), "w"), indent=1)
            rows.append(s)
cols = ["dataset", "s0", "F_S0", "lattice_argmax_is_S0", "mode_cap_S0_size", "S0_reachable_from_modecapS0_phi1.0", "S0_reachable_from_modecapS0_phi0.5",
        "lattice_dead_ends_phi1.0", "lattice_dead_ends_phi0.5", "truth_adds_dF1_pos", "truth_adds_total", "truth_adds_dF1_neg_dF0_pos",
        "lattice_bases_best_null_beats_best_truth", "greedy_cascade_min_truth_minus_null_margin", "S0_best_null_add_dF1", "S0_max_truth_del_logodds",
        "S0_log_sum_add_odds", "S0plusk_log_sum_add_odds_max", "S0plusk_null_dF1_max", "pairs_max_I", "pairs_n_I_gt_1", "pairs_I_gt_1_frac_neighbours",
        "ls0_returned_is_S0", "ls0_returned_F_minus_F_S0", "ls0_max_abs_diff_vs_stored", "fast_vs_engine_max_abs_diff"]
with open(os.path.join(E1, "E1_SUMMARY.csv"), "w") as f:
    w = csv.writer(f); w.writerow(cols)
    for s in rows:
        w.writerow([s.get(c) for c in cols])
print(f"{len(rows)} datasets summarised")
