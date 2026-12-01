#!/usr/bin/env python3
"""rules.py -- the kill rules and the T gate of the p = 1e6 S1 test (PROPOSAL_1M_S1.md v3 section 3, ADVISER_A section 6, ADVISER_B M3/M4). PURE: evaluate(probe, state) -> (actions, alerts, state).
No ssh, no files, no clock but the `now` argument. The watcher (watch.py) feeds it the probe.py output and executes the actions.

RULES (billed core-h = Slurm CPUTimeRAW / 3600 of the allocation = CPUs x elapsed; for a running job it is what has accrued so far)
  K1  calibrate billed > 70 core-h OR elapsed > 45 min                      -> ALERT, block the fit (the island array is never released; a pending/held array is held again)
  T GATE  after calibrate COMPLETED: T = len(grid) - 1 read from calib.bin (section table); predicted fit total
          = billed so far (datagen + setup + calibrate) + Rp x 16.8 x T / 27 + 25 (merge + eval)   [16.8 billed core-h per island at T 27, ADVISER_B M3]
          <= 600 -> `scontrol release` the HELD island array;  > 600 -> keep it held and ALERT (ask the lead)
  K2  a finished island: engine seconds.total x AllocCPUS / 3600 > 40 core-h; a running (or timed-out) island elapsed > 45 min   -> ALERT, hold the array's pending tasks, block
  K3  the fit's billed so far (every stage, every task) > 700 core-h        -> scancel every unfinished job id of the fit (exact ids) and ALERT
IDEMPOTENT: every action has a precondition read from the probe (held / unfinished) and a flag in the state; a restart with the state lost repeats nothing harmful:
  a release needs the array to be held NOW; a scancel needs an unfinished job NOW; a hold needs a pending array NOW; an alert key is raised once per fit."""
import copy

LIMITS = {"k1_core_h": 70.0, "k1_min": 45.0, "k2_core_h": 40.0, "k2_min": 45.0, "k3_core_h": 700.0, "gate_core_h": 600.0, "merge_eval_core_h": 25.0,
          "island_core_h_at_Tref": 16.8, "T_ref": 27.0, "Rp": 16,
          # Phase 3 (lead): the T-scaled formula under-predicted the index-order 1M fit (207.6 vs 404). Gate model now MEASURED on that fit (collect cost.json): per-island billed mean, merge + eval billed
          "gate_model": "split", "split_fixed_s": 86.0 + 35.0, "split_sampling_s_at_T12": 375.0, "split_pre_engine_s": 155.0, "split_cpus": 96, "meas_merge_eval_core_h_split": 23.12, "meas_island_mean_core_h": 317.79 / 16, "meas_T": 12.0, "meas_T_offset": 13.0, "meas_merge_eval_core_h": 22.63 + 0.49, "cap_total": 3000.0, "rung_reserve": 700.0}
TERMINAL = {"COMPLETED", "FAILED", "CANCELLED", "TIMEOUT", "OUT_OF_MEMORY", "NODE_FAIL", "BOOT_FAIL", "DEADLINE", "PREEMPTED", "REVOKED"}
BAD_END = TERMINAL - {"COMPLETED"}
TRIPWIRE_ISLAND = 16          # lead: after SNR 1.5, the lowest-ESS island being island 16 again holds SNR 1 (set files["tripwire"] False to disarm)


def predict_total(billed_so_far, T, L=LIMITS):
    """Predicted billed core-h of the whole fit at the gate. measured (default): billed so far + Rp x (measured mean billed per island of the index-order 1M fit, T 12)
    x (T + 13) / (12 + 13) + the measured merge + eval billed of that fit. 'linear' = the old islands-linear-in-T formula (16.8 core-h at T 27), kept for reference."""
    if L.get("gate_model") == "split":      # lead's ruling (TGATE_RULING_shuffled_snr3.md): only the sampling part scales with T + 13; load, other engine time and the pre-engine wait do not
        per_island_s = L["split_fixed_s"] + L["split_sampling_s_at_T12"] * (float(T) + L["meas_T_offset"]) / (L["meas_T"] + L["meas_T_offset"]) + L["split_pre_engine_s"]
        return billed_so_far + L["Rp"] * per_island_s / 3600.0 * L["split_cpus"] + L["meas_merge_eval_core_h_split"]
    if L.get("gate_model") == "measured":
        return billed_so_far + L["Rp"] * L["meas_island_mean_core_h"] * (float(T) + L["meas_T_offset"]) / (L["meas_T"] + L["meas_T_offset"]) + L["meas_merge_eval_core_h"]
    return billed_so_far + L["Rp"] * L["island_core_h_at_Tref"] * float(T) / L["T_ref"] + L["merge_eval_core_h"]


def _core_h(r):
    return (r.get("cputime_s") or 0) / 3600.0


def rung_gate(s, stage_state, files, override=False):
    """Is the fit CLEAN, so that the next rung may start? (HQ tightened gate, Phase 4.) clean = every stage COMPLETED AND no kill rule fired (no K1/K2/K3, no cancel, no FAIL alert)
    AND the data card PASSED AND eval.bin.json fit.meta.flags.checks_passed_final is TRUE (any of E1 / E2 / E3 / low_empirical_ESS makes it false). A lead override (file
    <watch dir>/OVERRIDE_<run_id>) makes it clean for the gate only; the reasons are still listed."""
    reasons = []
    bad = [k for k, v in stage_state.items() if v != "COMPLETED"]
    if bad:
        reasons.append("stages not COMPLETED: %s" % ",".join("%s=%s" % (k, stage_state[k]) for k in bad))
    kills = [k for k in s.get("alerts", {}) if k.startswith(("K1", "K2", "K3", "FAIL:", "DATA_FAIL"))] + (["cancelled"] if s.get("cancelled") else []) + list(s.get("blocked") or [])
    if kills:
        reasons.append("kill rule / failure: %s" % ",".join(sorted(set(kills))))
    if files.get("card_pass") is not True:
        reasons.append("data card not PASS (%r)" % files.get("card_pass"))
    # tripwire (lead, ISLAND16_CHECK.md): the island with the lowest min ESS/N is island 16 AGAIN -> hold even if checks_passed_final is true
    mins = {k: v["min_ess_over_N"] for k, v in (files.get("islands") or {}).items() if isinstance(v.get("min_ess_over_N"), (int, float))}
    if mins and min(mins, key=mins.get) == str(TRIPWIRE_ISLAND) and files.get("tripwire", True):
        reasons.append("tripwire: the lowest-ESS island is island %d (min ESS/N %.4f, stage %s)" % (TRIPWIRE_ISLAND, mins[str(TRIPWIRE_ISLAND)], files["islands"][str(TRIPWIRE_ISLAND)].get("min_ess_stage")))
    fl = files.get("eval_flags") or {}
    if fl.get("checks_passed_final") is not True:
        on = [k for k in ("E1", "E2", "E3", "low_empirical_ESS") if fl.get(k)]
        reasons.append("checks_passed_final is %r (flags on: %s)" % (fl.get("checks_passed_final"), ",".join(on) or "none listed"))
    return {"clean": (not reasons) or bool(override), "reasons": reasons, "override": bool(override) and bool(reasons)}


def evaluate(probe, state, now, L=LIMITS, overrides=()):
    st = copy.deepcopy(state) if state else {}
    st.setdefault("fits", {})
    actions, alerts = [], []
    sq = probe.get("squeue", []); sa = probe.get("sacct", [])
    cumulative = 0.0
    for rid, fit in sorted(probe.get("fits", {}).items()):
        s = st["fits"].setdefault(rid, {"alerts": {}, "blocked": [], "released": None, "gate": None, "cancelled": None, "done": False})
        jobs = {j["stage"]: [] for j in fit["jobs"]}
        for j in fit["jobs"]:
            jobs[j["stage"]].append(j["job"])
        bases = {j["job"] for j in fit["jobs"]}
        rows = [r for r in sa if r["base"] in bases]
        sqr = [q for q in sq if q["id"].split("_")[0] in bases]
        stage_of = {j["job"]: j["stage"] for j in fit["jobs"]}
        by_stage = {}
        for r in rows:
            by_stage.setdefault(stage_of[r["base"]], []).append(r)
        # a requeued (scavenge) job has one row per ATTEMPT (sacct -D): billing sums every attempt; the STATE of a task is its latest attempt
        def latest(rs):
            d = {}
            for r in rs:
                k = r["job"]; key = (r.get("start") or "") if r.get("start") not in (None, "Unknown", "None") else "9999"
                if k not in d or key >= d[k][0]:
                    d[k] = (key, r)
            return [v[1] for v in d.values()]
        by_stage_latest = {k: latest(v) for k, v in by_stage.items()}
        npreempt = sum(1 for r in rows if r["state"] == "PREEMPTED")
        billed = sum(_core_h(r) for r in rows)
        cumulative += billed
        stage_billed = {k: round(sum(_core_h(r) for r in v), 3) for k, v in by_stage.items()}
        files = fit.get("files", {})

        def alert(key, level, msg):
            if key in s["alerts"]:
                return
            s["alerts"][key] = now
            alerts.append({"utc": now, "fit": rid, "rule": key, "level": level, "msg": msg})

        def state_of(stage):
            rs = by_stage_latest.get(stage, [])
            if not rs:
                return None
            sts = {r["state"] for r in rs}
            return "RUNNING" if "RUNNING" in sts else ("PENDING" if sts & {"PENDING", "CONFIGURING", "REQUEUED"} else sorted(sts)[0] if len(sts) == 1 else "/".join(sorted(sts)))

        unfinished_ids = sorted({r["base"] for r in latest(rows) if r["state"] not in TERMINAL} | {q["id"].split("_")[0] for q in sqr})
        # ---- K3 (first: it cancels)
        if billed > L["k3_core_h"] and unfinished_ids and not s["cancelled"]:
            actions.append({"type": "scancel", "fit": rid, "jobs": unfinished_ids, "rule": "K3", "reason": "billed %.1f > %.0f core-h" % (billed, L["k3_core_h"])})
            s["cancelled"] = now
            alert("K3", "STOP", "fit billed %.1f core-h > %.0f: scancel of %s (K3)" % (billed, L["k3_core_h"], ",".join(unfinished_ids)))
        # ---- K1
        for r in by_stage.get("calibrate", []):
            if _core_h(r) > L["k1_core_h"] or r["elapsed_s"] / 60.0 > L["k1_min"]:
                alert("K1", "STOP", "calibrate %s billed %.1f core-h (limit %.0f), elapsed %.1f min (limit %.0f): fit blocked, islands stay held (K1)"
                      % (r["job"], _core_h(r), L["k1_core_h"], r["elapsed_s"] / 60.0, L["k1_min"]))
                if "K1" not in s["blocked"]:
                    s["blocked"].append("K1")
        # ---- K2
        isl_rows = by_stage.get("islands", [])
        cpus = max([r["cpus"] for r in isl_rows] or [0]) or 96
        for k, v in sorted((files.get("islands") or {}).items(), key=lambda kv: int(kv[0])):
            sec = v.get("seconds_total")
            if isinstance(sec, (int, float)) and sec * cpus / 3600.0 > L["k2_core_h"]:
                alert("K2:engine:%s" % k, "STOP", "island %s engine seconds.total %.0f s x %d CPUs = %.1f core-h > %.0f (K2)" % (k, sec, cpus, sec * cpus / 3600.0, L["k2_core_h"]))
                if "K2" not in s["blocked"]:
                    s["blocked"].append("K2")
        for r in isl_rows:
            if r["elapsed_s"] / 60.0 > L["k2_min"] and r["state"] in ("RUNNING", "TIMEOUT"):
                alert("K2:elapsed:%s" % r["job"], "STOP", "island task %s elapsed %.1f min > %.0f (state %s) (K2)" % (r["job"], r["elapsed_s"] / 60.0, L["k2_min"], r["state"]))
                if "K2" not in s["blocked"]:
                    s["blocked"].append("K2")
        if "K2" in s["blocked"] and not s.get("k2_hold"):
            for j in jobs.get("islands", []):
                pend = [q for q in sqr if q["id"].split("_")[0] == j and q["state"] == "PENDING"]
                if pend:
                    actions.append({"type": "hold", "fit": rid, "jobs": [j], "rule": "K2", "reason": "K2: hold the pending island tasks"})
                    s["k2_hold"] = now
        # ---- T gate
        cal_state = state_of("calibrate")
        isl_job = (jobs.get("islands") or [None])[-1]
        held_now = bool(isl_job) and any(q["id"].split("_")[0] == isl_job and q["state"] == "PENDING" and "Held" in q["reason"] for q in sqr)
        T = files.get("calib_T")
        pre = sum(stage_billed.get(k, 0.0) for k in ("datagen", "setup", "calibrate"))
        pred = predict_total(pre, T, L) if isinstance(T, (int, float)) else None
        if cal_state == "COMPLETED" and held_now and not s["released"] and not s["cancelled"]:
            if s["blocked"]:
                alert("GATE:blocked", "INFO", "T gate not evaluated: fit blocked by %s; islands stay held" % ",".join(s["blocked"]))
            elif pred is None:
                alert("GATE:noT", "WARN", "calibrate COMPLETED but T is not readable from calib.bin (grid section): islands stay held (ask)")
            elif pred <= L["gate_core_h"]:
                actions.append({"type": "release", "fit": rid, "jobs": [isl_job], "rule": "GATE", "reason": "T %d: predicted fit total %.1f <= %.0f core-h" % (T, pred, L["gate_core_h"])})
                s["released"] = now
                s["gate"] = {"T": T, "billed_so_far": round(pre, 2), "predicted_total": round(pred, 1), "decision": "release", "utc": now}
                alert("GATE:release", "INFO", "T gate: T = %d, billed so far %.1f, predicted fit total %.1f <= %.0f (model %s; see TGATE_RULING_shuffled_snr3.md): releasing the island array %s" % (T, pre, pred, L["gate_core_h"], L.get("gate_model"), isl_job))
            else:
                s["gate"] = {"T": T, "billed_so_far": round(pre, 2), "predicted_total": round(pred, 1), "decision": "hold", "utc": now}
                alert("GATE:hold", "STOP", "T gate: T = %d, billed so far %.1f, predicted fit total %.1f > %.0f core-h (model %s): islands %s stay HELD; ask the lead" % (T, pre, pred, L["gate_core_h"], L.get("gate_model"), isl_job))
        elif s["gate"] is None and pred is not None:
            s["gate_preview"] = {"T": T, "predicted_total": round(pred, 1)}
        # ---- stage failures / completion (information)
        for stg in ("datagen", "setup", "calibrate", "islands", "merge", "eval"):   # a CANCELLED dependant (Slurm, kill-on-invalid-dep) is the cascade, not a new fault
            bad = [r for r in by_stage_latest.get(stg, []) if r["state"] in BAD_END and r["state"] not in ("CANCELLED", "PREEMPTED")]
            if bad:
                alert("FAIL:%s" % stg, "WARN", "stage %s: %s (job %s)" % (stg, ",".join(sorted({r["state"] for r in bad})), ",".join(sorted({r["job"] for r in bad}))))
        if files.get("DATA_FAIL"):
            alert("DATA_FAIL", "STOP", "the data card / diagnostics FAILED: no DATA_OK; downstream stages are cancelled by Slurm (afterok)")
        ev = state_of("eval")
        if ev == "COMPLETED" and not s["done"]:
            s["done"] = now
            alert("DONE", "INFO", "eval COMPLETED: fit done, billed %.1f core-h" % billed)
        if npreempt:
            alert("PREEMPT", "INFO", "%d attempt(s) preempted so far (scavenge); every attempt is billed (sacct -D)" % npreempt)
        # ---- RUNG GATE (HQ, Phase 4): the next rung may start only if this fit is CLEAN
        if ev == "COMPLETED" and files.get("eval_flags") is not None:
            g = rung_gate(s, {k: state_of(k) for k in ("datagen", "setup", "calibrate", "islands", "merge", "eval")}, files, rid in overrides)
            s["rung"] = g
            if g["clean"] and "RUNG:clean" not in s["alerts"]:
                alert("RUNG:clean", "INFO", "rung gate: CLEAN%s (all stages COMPLETED, no kill rule, card PASS, checks_passed_final TRUE%s): the next rung may start" % (" [lead override]" if g["override"] else "", "" if not g["override"] else " NOT met"))
            elif not g["clean"]:
                alert("RUNG:hold", "STOP", "RUNG HOLD (next rung must NOT be submitted): %s" % "; ".join(g["reasons"]))
        if (s["cancelled"] or any(r["state"] in BAD_END and r["state"] != "PREEMPTED" for r in latest(rows))) and not unfinished_ids:
            s["done"] = s["done"] or now
        s["billed_core_h"] = round(billed, 2); s["stage_billed"] = stage_billed
        s["stage_state"] = {k: state_of(k) for k in ("datagen", "setup", "calibrate", "islands", "merge", "eval")}
        s["held_now"] = held_now; s["T"] = T; s["predicted_total"] = None if pred is None else round(pred, 1)
        s["unfinished_jobs"] = unfinished_ids; s["last_probe_utc"] = probe.get("utc")
    st["cumulative_billed_core_h"] = round(cumulative, 2)
    st["headroom_next_rung"] = round(L["cap_total"] - L["rung_reserve"] - cumulative, 1)
    if st["headroom_next_rung"] < 0 and "ladder" not in st.setdefault("global_alerts", {}):
        st["global_alerts"]["ladder"] = now
        alerts.append({"utc": now, "fit": "*", "rule": "LADDER", "level": "STOP", "msg": "billed so far %.1f + %.0f > cap %.0f: no next rung without HQ (m3)" % (cumulative, L["rung_reserve"], L["cap_total"])})
    st["last_eval_utc"] = now
    return actions, alerts, st
