#!/usr/bin/env python3
"""collect_fit.py RUN_ID [--no-result] -- runs ON NOTS (stdlib; nice'd; reads sidecars and small section tables; shipped over ssh stdin): for ONE finished fit it writes into $RUN/collect/
  sacct_dump.txt (every attempt, -D), cost.json (s1_result.py's --cost format + partition, nodes, pre-engine wait of the islands), blocks.json (where the S0 columns sit in setup.bin:
  `blk` / `blk_ptr` / data.bin `kept`), and, unless --no-result, runs s1_result.py (the deployed data code) into $RUN/result/ (result.json + result.md).
Prints NEED_MPM_RESCORE when MPM != S0 and MPM != HPM (then run stage_evalonly with the MPM alone and call this again; it passes --eval-mpm when rescore/MPM exists)."""
import glob, json, os, re, subprocess, sys

rid = sys.argv[1]; no_result = "--no-result" in sys.argv
SCRATCH = "/scratch/fb31/SMC-BVS"; SCR = SCRATCH + "/_deploy/p1m_s1"; RUNS = SCRATCH + "/runs/p1m_s1"; RUN = "%s/%s" % (RUNS, rid)
sys.path.insert(0, SCR + "/s1code/P1M_S1"); sys.dont_write_bytecode = True
import s1_result as R                                         # noqa: E402  (read_sections)
os.makedirs(RUN + "/collect", exist_ok=True)
J = lambda p: json.load(open(p))
subs = [json.loads(l) for l in open(RUNS + "/submissions.jsonl") if l.strip()]
mine = [s for s in subs if s["fit"] == rid]; ids = sorted({s["job"] for s in mine}); stage_of = {s["job"]: s["stage"] for s in mine}
fmt = "JobID,JobName%60,Partition,State,Submit,Eligible,Start,End,Elapsed,ElapsedRaw,AllocCPUS,NNodes,NodeList,CPUTimeRAW,MaxRSS,ExitCode"
dump = subprocess.run(["sacct", "-D", "-P", "-S", "2026-11-01", "-j", ",".join(ids), "--format=" + fmt], stdout=subprocess.PIPE, universal_newlines=True).stdout
open(RUN + "/collect/sacct_dump.txt", "w").write(dump)
stages = {}; hdr = dump.splitlines()[0].split("|"); rows = [[l.split("|")[hdr.index(c)] for c in ("JobID", "JobName", "State", "Partition", "Submit", "Eligible", "Start", "End", "ElapsedRaw", "AllocCPUS", "CPUTimeRAW", "MaxRSS", "NodeList", "ExitCode")] for l in dump.splitlines()[1:]]
def mem(v):
    m = re.fullmatch(r"([0-9.]+)([KMG]?)", v or "")
    return float(m.group(1)) * {"": 1, "K": 1024, "M": 2 ** 20, "G": 2 ** 30}[m.group(2)] if m and v else None
for f in rows:
    jid = f[0]; base = jid.split("_")[0].split(".")[0]
    if base not in stage_of: continue
    st = stage_of[base]; S = stages.setdefault(st, {"tasks": set(), "wall_s_max": 0, "billed_core_h": 0.0, "max_rss_bytes": None, "states": set(), "nodes": set(), "partitions": set(), "attempts": 0, "elapsed": []})
    if "." in jid:                                              # a step row: MaxRSS only
        v = mem(f[11]); 
        if v is not None: S["max_rss_bytes"] = max(S["max_rss_bytes"] or 0, v)
        continue
    S["tasks"].add(jid); S["attempts"] += 1; S["states"].add(f[2].split(" ")[0]); S["partitions"].add(f[3]); S["nodes"].add(f[12]); el = int(f[8] or 0)
    S["wall_s_max"] = max(S["wall_s_max"], el); S["billed_core_h"] += int(f[10] or 0) / 3600.0; S["elapsed"].append(el)
eng = {}
for k in range(1, 65):
    p = "%s/island_%d.bin.json" % (RUN, k)
    if os.path.exists(p):
        s = J(p).get("seconds"); eng[k] = s.get("total") if isinstance(s, dict) else s
cost = {"run_id": rid, "billed_core_h": round(sum(S["billed_core_h"] for S in stages.values()), 4), "stages": {}}
for st, S in stages.items():
    d = {"tasks": len(S["tasks"]), "attempts": S["attempts"], "wall_s_max": S["wall_s_max"], "billed_core_h": round(S["billed_core_h"], 4), "max_rss_bytes": S["max_rss_bytes"],
         "states": sorted(S["states"]), "nodes": sorted(S["nodes"]), "partitions": sorted(S["partitions"])}
    if st == "islands" and eng:
        d["engine_seconds_total"] = {"min": min(eng.values()), "mean": sum(eng.values()) / len(eng), "max": max(eng.values())}
        d["elapsed_s_mean"] = sum(S["elapsed"]) / len(S["elapsed"]); d["pre_engine_wait_mean_s"] = d["elapsed_s_mean"] - d["engine_seconds_total"]["mean"]
    cost["stages"][st] = d
json.dump(cost, open(RUN + "/collect/cost.json", "w"), indent=1, sort_keys=True)
# where the S0 columns sit in the setup blocks
import struct
def rd(path, names):                                            # integer sections by length / dims[0]: 8 bytes per item -> int64, 4 -> int32 (no hash check: sizes only)
    out = {}
    with open(path, "rb") as fh:
        h = fh.read(128); ns = struct.unpack_from("<I", h, 20)[0]; tbl = fh.read(128 * ns)
        for i in range(ns):
            o = 128 * i; nm = tbl[o:o + 48].split(b"\0")[0].decode()
            if nm in names:
                d0, d1, off, ln = struct.unpack_from("<4Q", tbl, o + 56); item = ln // d0 if d0 else 4
                fh.seek(off); out[nm] = list(struct.unpack("<%d%s" % (d0, {8: "q", 4: "i"}[item]), fh.read(ln)))
    return out
blocks = {}
try:
    d = rd(RUN + "/data.bin", {"kept"}); s = rd(RUN + "/setup.bin", {"blk", "blk_ptr", "pos", "nb_ptr"})
    kept = d["kept"]; blk = s["blk"]; ptr = s["blk_ptr"]; pos = s["pos"]
    idx = {c: i for i, c in enumerate(kept)}; sizes = [ptr[i + 1] - ptr[i] for i in range(len(ptr) - 1)]
    S0 = J(RUN + "/truth.json")["S0"]; ids_ = sorted({blk[idx[c]] for c in S0 if c in idx})
    sj = J(RUN + "/setup.bin.json")
    blocks = {"S0": S0, "S0_blocks": ids_, "S0_in_one_block": len(ids_) == 1, "S0_block_sizes": [sizes[b] for b in ids_], "n_blocks": len(sizes), "max_block_size": max(sizes),
              "S0_col_to_block": {str(c): blk[idx[c]] for c in S0 if c in idx}, "S0_col_to_pos": {str(c): pos[idx[c]] for c in S0 if c in idx}, "kept_p": len(kept), "setup_sidecar_B": sj.get("B"),
              "partners_per_predictor": ({"mean": (s["nb_ptr"][-1] - s["nb_ptr"][0]) / float(len(s["nb_ptr"]) - 1), "max": max(s["nb_ptr"][i + 1] - s["nb_ptr"][i] for i in range(len(s["nb_ptr"]) - 1)),
                                          "n_entries": len(s["nb_ptr"]) - 1, "total_directed": s["nb_ptr"][-1] - s["nb_ptr"][0], "source": "setup.bin nb_ptr (CSR pointer of the partner lists)"} if "nb_ptr" in s else "nb_ptr section not found"),
              "note": "block ids / sizes from setup.bin blk / blk_ptr (kept-column index space via data.bin kept); a block is exactly enumerated when its size <= the block cap (setup_sidecar_B / 14 at n 500)"}
except Exception as e:                                          # noqa
    blocks = {"error": repr(e)}
json.dump(blocks, open(RUN + "/collect/blocks.json", "w"), indent=1, sort_keys=True)
sel0 = (J(RUN + "/eval.bin.json").get("selection") or {}) if os.path.exists(RUN + "/eval.bin.json") else {}
isl_c = cost["stages"].get("islands", {})
ro = {"run_id": rid, "S0_in_one_block": blocks.get("S0_in_one_block"), "S0_blocks": blocks.get("S0_blocks"), "S0_block_sizes": blocks.get("S0_block_sizes"), "max_block_size": blocks.get("max_block_size"),
      "S0_in_store": sel0.get("S0_in_store"), "S0_store_rank": sel0.get("S0_store_rank"), "prov_hpm_phase": sel0.get("prov_hpm_phase"), "prov_hpm_mech": sel0.get("prov_hpm_mech"),
      "prov_hpm_phi": sel0.get("prov_hpm_phi"), "prov_local_certified": sel0.get("prov_local_certified"), "prov_ls0_moves": sel0.get("prov_ls0_moves"), "outcome_class": sel0.get("outcome_class"),
      "mpm_eq_S0": sel0.get("mpm_eq_S0"), "hpm_eq_S0": sel0.get("hpm_eq_S0"), "F_S0": sel0.get("F_S0"), "F_hpm_minus_F_S0": sel0.get("F_hpm_minus_F_S0"),
      "island_pre_engine_wait_mean_s": isl_c.get("pre_engine_wait_mean_s"), "island_elapsed_mean_s": isl_c.get("elapsed_s_mean"), "island_partitions": isl_c.get("partitions"), "billed_core_h": cost["billed_core_h"]}
json.dump(ro, open(RUN + "/collect/readout.json", "w"), indent=1, sort_keys=True)
print("readout:", json.dumps(ro, sort_keys=True))

# ---- timing.json (owner's focus: TIME). sacct prints the cluster's LOCAL time: converted to UTC with this host's offset.
import calendar, time as _t
OFFS = _t.localtime().tm_gmtoff
def U(x):                                                       # sacct local string -> epoch UTC (None for Unknown / None)
    try: return calendar.timegm(_t.strptime(x, "%Y-%m-%dT%H:%M:%S")) - OFFS
    except Exception: return None
iso = lambda e: None if e is None else _t.strftime("%Y-%m-%dT%H:%M:%SZ", _t.gmtime(e))
jobrows = []
for l in dump.splitlines()[1:]:
    f = dict(zip(hdr, l.split("|")))
    jid = f["JobID"]; base = jid.split("_")[0].split(".")[0]
    if "." in jid or base not in stage_of: continue
    jobrows.append({"stage": stage_of[base], "job": jid, "partition": f["Partition"], "state": f["State"].split(" ")[0], "submit": U(f["Submit"]), "eligible": U(f["Eligible"]), "start": U(f["Start"]), "end": U(f["End"]),
                    "elapsed_s": int(f["ElapsedRaw"] or 0), "cpus": int(f["AllocCPUS"] or 0), "nnodes": f["NNodes"], "node": f["NodeList"]})
core = [r for r in jobrows if r["stage"] in ("datagen", "setup", "calibrate", "islands", "merge", "eval")]
def union(rs):
    iv = sorted((r["start"], r["end"]) for r in rs if r["start"] and r["end"]); tot = 0.0; cur = None
    for a, b in iv:
        if cur is None: cur = [a, b]
        elif a <= cur[1]: cur[1] = max(cur[1], b)
        else: tot += cur[1] - cur[0]; cur = [a, b]
    return tot + (cur[1] - cur[0] if cur else 0.0)
emt = os.path.getmtime(RUN + "/eval.bin.json") if os.path.exists(RUN + "/eval.bin.json") else None
first_sub = min([r["submit"] for r in core if r["submit"]] or [None]) if core else None
dg = [r for r in core if r["stage"] == "datagen"]; su = [r for r in core if r["stage"] == "setup"]
dg_el = dg[-1]["elapsed_s"] if dg else None; su_sub = min([r["submit"] for r in su if r["submit"]] or [None]) if su else None
T = {"run_id": rid, "tz_offset_s_of_sacct": OFFS, "first_job_submitted_utc": iso(first_sub), "first_chained_job_submitted_utc": iso(su_sub), "eval_json_mtime_utc": iso(emt)}
if first_sub and emt: T["a_literal_end_to_end_s"] = round(emt - first_sub, 1)
if dg_el is not None and su_sub and emt:
    T["b_stated_length_s"] = round(dg_el + (emt - su_sub), 1); T["b_components"] = {"datagen_running_s": dg_el, "first_chained_submit_to_eval_mtime_s": round(emt - su_sub, 1)}
T["c_running_time_union_s"] = round(union(core), 1); T["c_running_time_union_incl_extras_s"] = round(union(jobrows), 1)
if "b_stated_length_s" in T: T["waiting_s_b_minus_c"] = round(T["b_stated_length_s"] - T["c_running_time_union_s"], 1)
rel = None
if "--release-utc" in sys.argv:
    rel = calendar.timegm(_t.strptime(sys.argv[sys.argv.index("--release-utc") + 1], "%Y-%m-%dT%H:%M:%SZ"))
per = {}
for st in ("datagen", "setup", "calibrate", "islands", "merge", "eval", "evalonly", "r0score"):
    rs = [r for r in jobrows if r["stage"] == st]
    if not rs: continue
    qw = [r["start"] - r["eligible"] for r in rs if r["start"] and r["eligible"]]
    per[st] = {"tasks": len({r["job"] for r in rs}), "attempts": len(rs), "queue_wait_s_start_minus_eligible": {"max": max(qw) if qw else None, "mean": sum(qw) / len(qw) if qw else None, "each": qw if len(qw) <= 20 else None},
               "cpus_per_task": sorted({r["cpus"] for r in rs}), "nnodes": sorted({r["nnodes"] for r in rs}), "nodes": sorted({r["node"] for r in rs}), "partitions": sorted({r["partition"] for r in rs}),
               "running_union_s": round(union(rs), 1), "submit_utc_min": iso(min([r["submit"] for r in rs if r["submit"]] or [None]))}
T["per_stage"] = per
isl = [r for r in jobrows if r["stage"] == "islands" and r["start"] and r["end"]]
ev = sorted([(r["start"], 1) for r in isl] + [(r["end"], -1) for r in isl]); cur = peak = 0; pk_t = None
for t_, d_ in ev:
    cur += d_
    if cur > peak: peak, pk_t = cur, t_
at_peak = [r for r in isl if pk_t is not None and r["start"] <= pk_t < r["end"]]
isub = min([r["submit"] for r in jobrows if r["stage"] == "islands" and r["submit"]] or [None])
T["islands"] = {"array_submitted_utc": iso(isub), "released_utc": iso(rel), "held_interval_s": (rel - isub) if (rel and isub) else None,
                "held_interval_note": "submit -> scontrol release by the T gate (watcher); the Slurm queue wait above is Start - Eligible, counted separately",
                "first_island_start_utc": iso(min([r["start"] for r in isl] or [None])), "last_island_end_utc": iso(max([r["end"] for r in isl] or [None])),
                "peak_concurrent_islands": peak, "peak_at_utc": iso(pk_t), "peak_partitions": sorted({r["partition"] for r in at_peak}), "peak_nodes": sorted({r["node"] for r in at_peak}),
                "per_island": [{"job": r["job"], "partition": r["partition"], "node": r["node"], "start": iso(r["start"]), "end": iso(r["end"]), "elapsed_s": r["elapsed_s"], "cpus": r["cpus"]} for r in sorted(isl, key=lambda r: r["job"])]}
json.dump(T, open(RUN + "/collect/timing.json", "w"), indent=1, sort_keys=True)
print("timing: " + json.dumps({k: T.get(k) for k in ("first_job_submitted_utc", "eval_json_mtime_utc", "a_literal_end_to_end_s", "b_stated_length_s", "c_running_time_union_s", "waiting_s_b_minus_c")}) + " islands: " + json.dumps({k: T["islands"][k] for k in ("held_interval_s", "peak_concurrent_islands", "peak_partitions")}))

# ---- island logZ for every island; for a low_empirical_ESS fit the FULL st_ess / st_phi / grid (verify=True) of every island whose min ESS/N < 0.5 and of the min-ESS island (the lead's explanation file needs them)
isl_files = sorted(glob.glob(RUN + "/island_*.bin"), key=lambda p_: int(re.findall(r"island_(\d+)", p_)[0]))
logz = {}; mins = {}
for f_ in isl_files:
    k_ = int(re.findall(r"island_(\d+)", f_)[0]); sj_ = J(f_ + ".json"); logz[k_] = sj_.get("logZ")
    try:
        ss_ = R.read_sections(f_, ["st_ess"], verify=True); N_ = sj_.get("N") or 2500; e_ = [float(x) for x in ss_["st_ess"]]; mins[k_] = (min(e_) / N_, 1 + e_.index(min(e_)))
    except Exception as ex_:
        mins[k_] = (None, str(ex_))
json.dump({"logZ_by_island": logz, "min_ess_over_N_by_island": {k_: {"min_ess_over_N": v_[0], "stage": v_[1]} for k_, v_ in mins.items()}}, open(RUN + "/collect/island_logZ.json", "w"), indent=1, sort_keys=True)
try:
    fl_ = ((J(RUN + "/eval.bin.json").get("fit") or {}).get("meta") or {}).get("flags") or {}
except Exception:
    fl_ = {}
good16 = {k_: v_ for k_, v_ in mins.items() if v_[0] is not None}
if good16:
    k16 = min(good16, key=lambda k_: good16[k_][0]); tw = (k16 == 16)
    print("TRIPWIRE_ISLAND16: %s (lowest min-ESS island %s, ESS/N %.4f stage %s)" % ("YES: HOLD the next rung" if tw else "no", k16, good16[k16][0], good16[k16][1]))
    if 16 in good16:
        s16 = R.read_sections("%s/island_16.bin" % RUN, ["st_ess", "st_phi", "grid"], verify=True); sj16 = J("%s/island_16.bin.json" % RUN)
        json.dump({"island": 16, "N": sj16.get("N"), "T": sj16.get("T"), "logZ": sj16.get("logZ"), "lowest_ess_island": k16, "tripwire": tw, "st_ess": [float(x) for x in s16["st_ess"]], "st_phi": [float(x) for x in s16["st_phi"]], "grid": [float(x) for x in s16["grid"]]}, open(RUN + "/collect/island16.json", "w"), indent=1, sort_keys=True)
if fl_.get("low_empirical_ESS") or not fl_.get("checks_passed_final", True):
    good = {k_: v_ for k_, v_ in mins.items() if v_[0] is not None}; kmin = min(good, key=lambda k_: good[k_][0]) if good else None
    flagged = sorted({k_ for k_, v_ in good.items() if v_[0] < 0.5} | ({kmin} if kmin else set())); out_ = {"flags": fl_, "global_min": {"island": kmin, "min_ess_over_N": good[kmin][0], "stage": good[kmin][1]} if kmin else None, "islands": {}}
    for k_ in flagged:
        ss_ = R.read_sections("%s/island_%d.bin" % (RUN, k_), ["st_ess", "st_phi", "grid"], verify=True); sj_ = J("%s/island_%d.bin.json" % (RUN, k_))
        out_["islands"][str(k_)] = {"N": sj_.get("N"), "T": sj_.get("T"), "logZ": sj_.get("logZ"), "st_ess": [float(x) for x in ss_["st_ess"]], "st_phi": [float(x) for x in ss_["st_phi"]], "grid": [float(x) for x in ss_["grid"]]}
    json.dump(out_, open(RUN + "/collect/ess_flagged.json", "w"), indent=1, sort_keys=True)
    print("ess_flagged.json: islands %s (global min island %s ess/N %.4f stage %s); flags %s" % (flagged, kmin, good[kmin][0] if kmin else -1, good[kmin][1] if kmin else None, {k_: v_ for k_, v_ in fl_.items() if v_ and k_ in ("E1", "E2", "E3", "low_empirical_ESS")}))
print("cost: billed %.2f core-h; stages %s" % (cost["billed_core_h"], {k: (v["tasks"], v["attempts"], round(v["billed_core_h"], 2), v["partitions"]) for k, v in cost["stages"].items()}))
print("blocks:", {k: blocks.get(k) for k in ("S0_blocks", "S0_in_one_block", "S0_block_sizes", "n_blocks", "max_block_size", "setup_sidecar_B", "error")})
sel = (J(RUN + "/eval.bin.json").get("selection") or {}) if os.path.exists(RUN + "/eval.bin.json") else {}
mpm_eq, hpm_eq = sel.get("mpm_eq_S0"), sel.get("hpm_eq_S0")
if mpm_eq is False and not (RUN and os.path.exists(RUN + "/rescore/MPM/eval.bin.json")):
    try:
        m = J(RUN + "/rescore/models_from_eval.json") if os.path.exists(RUN + "/rescore/models_from_eval.json") else None
    except Exception:
        m = None
    print("NEED_MPM_RESCORE: MPM != S0 (HPM == S0: %s). If MPM == HPM no rescore is needed; otherwise run the MPM alone with stage_evalonly (tag MPM, models file {MPM: [...]}, 4th arg only)." % hpm_eq)
if not no_result:
    isl = sorted(glob.glob(RUN + "/island_*.bin"), key=lambda p: int(re.findall(r"island_(\d+)", p)[0]))
    cmd = [sys.executable, "-I", SCR + "/s1code/P1M_S1/s1_result.py", "--eval", RUN + "/eval.bin.json", "--truth", RUN + "/truth.json", "--fit", RUN + "/fit.bin", "--fit-json", RUN + "/fit.bin.json",
           "--islands"] + isl + ["--data-diag", RUN + "/diag.json", "--gen", RUN + "/gen/gen.json", "--cost", RUN + "/collect/cost.json", "--run-id", rid, "--out-dir", RUN + "/result"]
    sc = RUN + "/rescore/R0/score_variants.json"
    if os.path.exists(sc): cmd += ["--score", sc]
    if os.path.exists(RUN + "/rescore/MPM/eval.bin.json"): cmd += ["--eval-mpm", RUN + "/rescore/MPM/eval.bin.json", "--truth-mpm", RUN + "/rescore/MPM/truth.json"]
    r = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, universal_newlines=True)
    print("s1_result rc", r.returncode); print(r.stdout[-1500:])
