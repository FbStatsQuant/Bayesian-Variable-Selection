#!/usr/bin/env python3
"""demo_fake_watch.py -- runs watch.py --fake-probe (dry: nothing is executed anywhere) on synthetic probes: T gate release / hold, K1, K2, K3, then a restart on the saved state."""
import json, os, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); OPS = os.path.dirname(HERE); sys.path.insert(0, OPS)
import test_rules as tr  # noqa

def run(d, name, p, again=False):
    pf = os.path.join(d, name + ".json"); json.dump(p, open(pf, "w"))
    r = subprocess.run([sys.executable, "-I", os.path.join(OPS, "watch.py"), "--wdir", d, "--fake-probe", pf, "--once"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True)
    print("### %s%s" % (name, " (restart on the saved state)" if again else ""))
    for l in r.stdout.splitlines():
        if "watcher" not in l: print("  " + l[21:])
    if r.returncode: print(r.stderr)

PEND = [tr.row(103, "PENDING", 0, 0, "[1-16%8]")]
with tempfile.TemporaryDirectory() as d:
    run(d, "gate_T27_release", tr.probe(tr.PRE + PEND, [tr.HELD], T=27)); run(d, "gate_T27_release", tr.probe(tr.PRE + PEND, [tr.HELD], T=27), True)
for name, p in (("gate_T60_hold", tr.probe(tr.PRE + PEND, [tr.HELD], T=60)),
                ("K1_calibrate_46min", tr.probe([tr.row(100, "COMPLETED", 600, 4), tr.row(101, "COMPLETED", 2400, 48), tr.row(102, "RUNNING", 46 * 60, 96)] + PEND, [tr.HELD], T=None)),
                ("K2_island_engine_42core_h", tr.probe(tr.PRE + [tr.row(103, "RUNNING", 900, 96, "3")], [dict(tr.HELD, id="103_[5-16%8]", reason="None")], isl={"3": {"seconds_total": 1600.0, "T": 27}})),
                ("K3_billed_832", tr.probe(tr.PRE + [tr.row(103, "RUNNING", 2600, 96, str(i)) for i in range(1, 13)], [dict(tr.HELD, id="103_[13-16%8]", reason="Resources")]))):
    with tempfile.TemporaryDirectory() as d:
        run(d, name, p)
