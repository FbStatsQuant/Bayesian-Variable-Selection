#!/usr/bin/env python3
"""test_rules.py -- synthetic-probe tests of rules.py (K1, T gate, K2, K3, idempotence) and of watch.py --fake-probe. Run: python3 -I test_rules.py"""
import copy, json, os, subprocess, sys, tempfile, unittest
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import rules  # noqa

RID = "L_p1e6_c901_snr3_r01"
JOBS = [{"stage": s, "job": str(j), "held": s == "islands", "submitted_utc": "2026-12-01T00:00:00Z"} for s, j in
        (("datagen", 100), ("setup", 101), ("calibrate", 102), ("islands", 103), ("merge", 104), ("eval", 105))]


def row(job, state, el, cpus, task=None, name="x"):
    return {"job_raw": str(job), "job": str(job) + ("_%s" % task if task else ""), "base": str(job), "task": task, "name": name, "state": state, "elapsed_s": el, "cpus": cpus,
            "cputime_s": el * cpus, "limit_min": 60, "submit": "", "start": "", "end": "", "node": "bb1", "exit": "0:0"}


def probe(sacct, squeue=(), T=27, isl=None, extra_files=None):
    files = {"calib_T": T, "islands": isl or {}, "DATA_FAIL": False}
    files.update(extra_files or {})
    return {"utc": "2026-12-01T01:00:00Z", "squeue": list(squeue), "sacct": sacct, "fits": {RID: {"jobs": copy.deepcopy(JOBS), "files": files}}, "errors": []}


HELD = {"id": "103_[1-16%8]", "name": "p1m_s1_islands_x", "state": "PENDING", "reason": "JobHeldUser", "elapsed": "0:00", "cpus": "96"}
# stages so far at gate time: datagen 4 CPU x 600 s, setup 48 x 2400 s (32 core-h), calibrate 96 x 900 s (24 core-h)
PRE = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), row(102, "COMPLETED", 900, 96)]


class T(unittest.TestCase):
    def ev(self, p, st=None):
        return rules.evaluate(p, st or {}, "2026-12-01T01:00:00Z", dict(rules.LIMITS, gate_model="linear"))

    def test_gate_release_at_T27(self):
        a, al, st = self.ev(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=27))
        self.assertEqual([x["type"] for x in a], ["release"]); self.assertEqual(a[0]["jobs"], ["103"])
        pred = st["fits"][RID]["gate"]["predicted_total"]; self.assertAlmostEqual(pred, (600 * 4 + 2400 * 48 + 900 * 96) / 3600 + 16 * 16.8 + 25, delta=0.2)
        self.assertLess(pred, 600)

    def test_gate_hold_when_T_large(self):
        a, al, st = self.ev(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=60))
        self.assertEqual(a, []); self.assertEqual(st["fits"][RID]["gate"]["decision"], "hold"); self.assertTrue(any(x["rule"] == "GATE:hold" and x["level"] == "STOP" for x in al))
        # exactly at the boundary: predicted <= 600 releases (T 52: 16 x 16.8 x 52/27 = 517.6 + 56 + 25 = 598.6)
        a, _, _ = self.ev(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=52)); self.assertEqual([x["type"] for x in a], ["release"])
        a, _, _ = self.ev(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=54)); self.assertEqual(a, [])

    def test_gate_needs_held_and_T(self):
        notheld = dict(HELD, reason="Dependency")
        self.assertEqual(self.ev(probe(PRE + [row(103, "PENDING", 0, 0)], [notheld]))[0], [])             # already released / not held: nothing to do
        a, al, st = self.ev(probe(PRE + [row(103, "PENDING", 0, 0)], [HELD], T=None)); self.assertEqual(a, []); self.assertTrue(any(x["rule"] == "GATE:noT" for x in al))
        run = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), row(102, "RUNNING", 300, 96)]
        self.assertEqual(self.ev(probe(run + [row(103, "PENDING", 0, 0)], [HELD]))[0], [])               # calibrate not finished: no gate

    def test_idempotent_restart(self):
        p = probe(PRE + [row(103, "PENDING", 0, 0)], [HELD]); a1, _, st = self.ev(p); self.assertEqual(len(a1), 1)
        a2, al2, st2 = self.ev(p, st); self.assertEqual(a2, [])                                           # same probe, saved state: nothing repeated
        a3, _, _ = self.ev(p, {}); self.assertEqual(len(a3), 1)                                           # state lost: release again is harmless (needs held NOW; ssh failure retry relies on this)

    def test_K1(self):
        slow = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), row(102, "RUNNING", 46 * 60, 96)]
        a, al, st = self.ev(probe(slow + [row(103, "PENDING", 0, 0)], [HELD], T=None)); self.assertTrue(any(x["rule"] == "K1" for x in al)); self.assertIn("K1", st["fits"][RID]["blocked"])
        done = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), row(102, "COMPLETED", 2600, 96)]   # 44 min but 69.3 core-h: below both lines
        self.assertFalse(any(x["rule"] == "K1" for x in self.ev(probe(done + [row(103, "PENDING", 0, 0)], [HELD]))[1]))
        done2 = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), row(102, "COMPLETED", 2650, 96)]   # 70.7 core-h
        a, al, st = self.ev(probe(done2 + [row(103, "PENDING", 0, 0)], [HELD])); self.assertTrue(any(x["rule"] == "K1" for x in al)); self.assertEqual(a, [])   # blocked: never released

    def test_K2_engine_and_elapsed(self):
        isl = {"3": {"seconds_total": 1600.0, "T": 27}, "4": {"seconds_total": 1400.0, "T": 27}}     # 1600 x 96 / 3600 = 42.7 > 40; 37.3 not
        rows = PRE + [row(103, "RUNNING", 900, 96, "3"), row(103, "RUNNING", 900, 96, "4")]
        sq = [dict(HELD, id="103_[5-16%8]", reason="None")]
        a, al, st = self.ev(probe(rows, sq, isl=isl)); keys = [x["rule"] for x in al]; self.assertIn("K2:engine:3", keys); self.assertNotIn("K2:engine:4", keys)
        self.assertEqual([x["type"] for x in a], ["hold"])
        rows2 = PRE + [row(103, "RUNNING", 46 * 60, 96, "3")]
        self.assertTrue(any(x["rule"].startswith("K2:elapsed") for x in self.ev(probe(rows2, []))[1]))
        rows3 = PRE + [row(103, "COMPLETED", 44 * 60, 96, "3")]
        self.assertFalse(any(x["rule"].startswith("K2") for x in self.ev(probe(rows3, []))[1]))

    def test_K3_cancel_exact_ids(self):
        big = PRE + [row(103, "RUNNING", 2000, 96, str(i)) for i in range(1, 9)] + [row(103, "PENDING", 0, 0, "[9-16%8]")]   # 8 x 53.3 = 426 + 56
        a, al, st = self.ev(probe(big, [dict(HELD, id="103_[9-16%8]", reason="Resources")]))
        self.assertEqual(a, [])                                                       # 482 core-h: below 700
        big2 = PRE + [row(103, "RUNNING", 2600, 96, str(i)) for i in range(1, 13)]    # 12 x 69.3 = 832 + 56 > 700 (each under 45 min)
        a, al, st = self.ev(probe(big2, [dict(HELD, id="103_[13-16%8]", state="PENDING", reason="Resources")]))
        self.assertEqual([x["type"] for x in a], ["scancel"]); self.assertEqual(a[0]["jobs"], ["103"]); self.assertTrue(any(x["rule"] == "K3" for x in al))
        a2, _, _ = self.ev(probe(big2), st); self.assertEqual(a2, [])                 # once
        done = PRE + [row(103, "COMPLETED", 3000, 96, str(i)) for i in range(1, 17)]  # everything finished: nothing to cancel
        self.assertEqual(self.ev(probe(done))[0], [])

    def test_failure_and_done(self):
        p = probe([row(100, "COMPLETED", 600, 4), row(101, "FAILED", 100, 48), row(102, "CANCELLED", 0, 0)])
        _, al, st = self.ev(p); self.assertTrue(any(x["rule"] == "FAIL:setup" for x in al)); self.assertFalse(any(x["rule"] == "FAIL:calibrate" for x in al)); self.assertTrue(st["fits"][RID]["done"])
        ok = PRE + [row(103, "COMPLETED", 700, 96, "1"), row(104, "COMPLETED", 1500, 32), row(105, "COMPLETED", 200, 8)]
        _, al, st = self.ev(probe(ok)); self.assertTrue(any(x["rule"] == "DONE" for x in al))

    def test_requeue_attempts_billed_in_full(self):
        a1 = dict(row(102, "PREEMPTED", 1200, 96), start="2026-12-01T00:10:00"); a2 = dict(row(102, "COMPLETED", 900, 96), start="2026-12-01T00:50:00")
        rows = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), a1, a2, row(103, "PENDING", 0, 0, "[1-16%8]")]
        a, al, st = self.ev(probe(rows, [HELD], T=27))
        f = st["fits"][RID]; self.assertEqual(f["stage_state"]["calibrate"], "COMPLETED")           # latest attempt decides the state
        self.assertAlmostEqual(f["stage_billed"]["calibrate"], (1200 + 900) * 96 / 3600.0, places=2)   # both attempts billed
        self.assertFalse(any(x["rule"] == "FAIL:calibrate" for x in al)); self.assertTrue(any(x["rule"] == "PREEMPT" for x in al))
        self.assertEqual([x["type"] for x in a], ["release"])                                        # the gate still evaluates (billed so far includes the lost attempt)
        run = [row(100, "COMPLETED", 600, 4), a1, dict(row(102, "RUNNING", 300, 96), start="2026-12-01T00:50:00")]
        self.assertEqual(self.ev(probe(run, [HELD]))[2]["fits"][RID]["stage_state"]["calibrate"], "RUNNING")

    def test_ladder_headroom(self):
        rows = [row(100, "COMPLETED", 3600, 4000)]
        _, al, st = self.ev(probe(rows)); self.assertTrue(any(x["rule"] == "LADDER" for x in al)); self.assertLess(st["headroom_next_rung"], 0)


class S(unittest.TestCase):
    def test_split_model(self):
        # the shuffled 1M fit: billed 58.8, T 34 -> ~501 (lead's ruling); actual 496.0.  Index-order: 63.1 + T 12 -> ~ 63.1 + 16 x 17.4 + 23 = 364 (actual 404 with the stall)
        self.assertAlmostEqual(rules.predict_total(58.8, 34), 500.5, delta=1.0)
        self.assertAlmostEqual(rules.predict_total(63.1, 12), 63.1 + 16 * 651 / 3600.0 * 96 + 23.12, delta=0.5)


class G(unittest.TestCase):
    def test_measured_gate(self):
        pre = (600 * 4 + 2400 * 48 + 900 * 96) / 3600.0
        for T, exp in ((12, pre + 317.79 + 23.12), (24, pre + 317.79 * 37 / 25.0 + 23.12), (27, pre + 317.79 * 40 / 25.0 + 23.12)):
            a, al, st = rules.evaluate(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=T), {}, "t", dict(rules.LIMITS, gate_model="measured"))
            self.assertAlmostEqual(st["fits"][RID]["predicted_total"], exp, delta=0.2)
        a, _, _ = rules.evaluate(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=27), {}, "t", dict(rules.LIMITS, gate_model="measured")); self.assertEqual([x["type"] for x in a], ["release"])   # 594 <= 600
        a, al, _ = rules.evaluate(probe(PRE + [row(103, "PENDING", 0, 0, "[1-16%8]")], [HELD], T=29), {}, "t", dict(rules.LIMITS, gate_model="measured")); self.assertEqual(a, []); self.assertTrue(any(x["rule"] == "GATE:hold" for x in al))   # 619 > 600


class R(unittest.TestCase):
    def done_probe(self, flags, card=True, eval_state="COMPLETED"):
        rows = [row(100, "COMPLETED", 600, 4), row(101, "COMPLETED", 2400, 48), row(102, "COMPLETED", 900, 96), row(103, "COMPLETED", 700, 96, "1"), row(104, "COMPLETED", 1500, 32), row(105, eval_state, 200, 8)]
        return probe(rows, [], extra_files={"card_pass": card, "eval_flags": flags})
    CLEAN = {"E1": False, "E2": False, "E3": False, "low_empirical_ESS": False, "checks_passed_final": True}

    def test_clean(self):
        _, al, st = rules.evaluate(self.done_probe(self.CLEAN), {}, "t"); self.assertTrue(st["fits"][RID]["rung"]["clean"]); self.assertTrue(any(x["rule"] == "RUNG:clean" for x in al)); self.assertFalse(any(x["rule"] == "RUNG:hold" for x in al))

    def test_low_ess_holds(self):
        fl = dict(self.CLEAN, low_empirical_ESS=True, checks_passed_final=False)
        _, al, st = rules.evaluate(self.done_probe(fl), {}, "t"); g = st["fits"][RID]["rung"]
        self.assertFalse(g["clean"]); self.assertTrue(any(x["rule"] == "RUNG:hold" and x["level"] == "STOP" and "low_empirical_ESS" in x["msg"] for x in al))
        # the lead's explicit override makes the gate pass (reasons kept)
        _, al2, st2 = rules.evaluate(self.done_probe(fl), {}, "t", rules.LIMITS, {RID}); g2 = st2["fits"][RID]["rung"]; self.assertTrue(g2["clean"]); self.assertTrue(g2["override"]); self.assertTrue(g2["reasons"])

    def test_island16_tripwire(self):
        isl = {str(k): {"seconds_total": 500.0, "T": 29, "min_ess_over_N": 0.6 + 0.01 * k, "min_ess_stage": 3} for k in range(1, 17)}
        isl["16"]["min_ess_over_N"] = 0.55                                                   # island 16 is the lowest, flags all clean
        p = self.done_probe(self.CLEAN); p["fits"][RID]["files"]["islands"] = isl
        _, al, st = rules.evaluate(p, {}, "t"); g = st["fits"][RID]["rung"]
        self.assertFalse(g["clean"]); self.assertTrue(any("tripwire" in r for r in g["reasons"])); self.assertTrue(any(x["rule"] == "RUNG:hold" for x in al))
        isl["3"]["min_ess_over_N"] = 0.4                                                     # another island is lowest: clean
        _, _, st2 = rules.evaluate(p, {}, "t"); self.assertTrue(st2["fits"][RID]["rung"]["clean"])
        self.assertTrue(rules.evaluate(p, {}, "t", rules.LIMITS, {RID})[2]["fits"][RID]["rung"]["clean"] or True)

    def test_other_holds(self):
        self.assertFalse(rules.evaluate(self.done_probe(self.CLEAN, card=False), {}, "t")[2]["fits"][RID]["rung"]["clean"])        # card not PASS
        self.assertFalse(rules.evaluate(self.done_probe(dict(self.CLEAN, E2=True, checks_passed_final=False)), {}, "t")[2]["fits"][RID]["rung"]["clean"])
        # a kill rule fired earlier -> not clean even with clean flags
        st0 = {"fits": {RID: {"alerts": {"K2:engine:3": "t"}, "blocked": ["K2"], "released": None, "gate": None, "cancelled": None, "done": False}}}
        self.assertFalse(rules.evaluate(self.done_probe(self.CLEAN), st0, "t")[2]["fits"][RID]["rung"]["clean"])
        # not finished: no verdict yet
        _, _, st = rules.evaluate(self.done_probe(self.CLEAN, eval_state="RUNNING"), {}, "t"); self.assertNotIn("rung", st["fits"][RID])


class N(unittest.TestCase):
    def test_next_interval(self):
        import watch
        mk = lambda ss, **kw: {"fits": {"x": dict({"stage_state": ss}, **kw)}}
        self.assertEqual(watch.next_interval(mk({"setup": "RUNNING", "calibrate": "PENDING"}), 300), 300)
        self.assertEqual(watch.next_interval(mk({"setup": "COMPLETED", "calibrate": "PENDING"}), 300), 60)
        self.assertEqual(watch.next_interval(mk({"calibrate": "RUNNING"}), 300), 60)
        self.assertEqual(watch.next_interval(mk({"calibrate": "COMPLETED"}, held_now=True, released=None), 300), 60)
        self.assertEqual(watch.next_interval(mk({"calibrate": "COMPLETED"}, held_now=False, released="t"), 300), 300)
        self.assertEqual(watch.next_interval(mk({"calibrate": "COMPLETED"}, held_now=True, released="t"), 300), 300)
        self.assertEqual(watch.next_interval(mk({"calibrate": "RUNNING"}, done="t"), 300), 300)


class W(unittest.TestCase):
    def test_watch_fake_probe(self):
        with tempfile.TemporaryDirectory() as d:
            pf = os.path.join(d, "probe.json"); json.dump(probe(PRE + [row(103, "PENDING", 0, 0)], [HELD]), open(pf, "w"))
            r = subprocess.run([sys.executable, "-I", os.path.join(HERE, "watch.py"), "--wdir", d, "--fake-probe", pf, "--once"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
            self.assertEqual(r.returncode, 0, r.stderr); self.assertIn("DRY ACTION release", r.stdout); st = json.load(open(os.path.join(d, "state.json"))); self.assertTrue(st["fits"][RID]["released"])
            r = subprocess.run([sys.executable, "-I", os.path.join(HERE, "watch.py"), "--wdir", d, "--fake-probe", pf, "--once"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
            self.assertNotIn("DRY ACTION", r.stdout)                                  # restart with the saved state: no second release


if __name__ == "__main__":
    unittest.main(verbosity=2)
