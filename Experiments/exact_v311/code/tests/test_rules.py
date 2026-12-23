"""The rules for ambiguous HPM and MPM in exact_ref.py, without any data."""
import os
import sys

import mpmath as mp

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import exact_ref as er  # noqa: E402

failed = 0


def check(name, ok):
    global failed
    failed += not ok
    print(("ok      " if ok else "FAILED  ") + name)


mp.mp.dps = 80
base = mp.mpf(-100) / 3
hpm = lambda s: er.decide_hpm(list(s), s.get)
check("equal scores: fewer predictors first", hpm({(1, 2, 3): base, (4, 9): base}) == ((4, 9), 2))
check("equal scores and size: lexicographically smaller", hpm({(3, 4): base, (2, 9): base, (2, 10): base}) == ((2, 9), 3))
check("a difference in digit 30 decides, no tie", hpm({(1,): base, (5, 6): base + mp.mpf(10) ** -28}) == ((5, 6), 1))
check("a difference in digit 70 is a tie", hpm({(1,): base, (5, 6): base + mp.mpf(10) ** -68}) == ((1,), 2))
check("MPM: strictly above 0.5", er.decide_mpm([0.6, 0.4, 0.50001]) == ([1, 3], False))
check("MPM: 0.5 + 0.9e-8 is unresolved", er.decide_mpm([0.6, 0.5 + 0.9e-8])[1])
check("MPM: 0.5 - 1.1e-8 is resolved", er.decide_mpm([0.6, 0.5 - 1.1e-8]) == ([1], False))
check("columns: 0-based (0, 5) is 1-based (1, 6), and back", er.to_one((0, 5)) == (1, 6) and er.to_zero((1, 6)) == (0, 5))
print("%d checks FAILED" % failed if failed else "all checks passed")
sys.exit(1 if failed else 0)
