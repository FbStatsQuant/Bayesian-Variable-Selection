#!/usr/bin/env python3
"""fit_profile.py FITS_JSON RUN_ID STAGE -- print the sbatch resource overrides of a fit's profile for one stage: --cpus-per-task=C --mem=M --time=T (stdlib).
STAGE = rp prints the fit's island count R' (default 16)."""
import json, sys
fj = json.load(open(sys.argv[1]))
f = next(x for x in fj["fits"] if x["run_id"] == sys.argv[2])
if sys.argv[3] == "group":
    print(f["group"])
    sys.exit(0)
if sys.argv[3] == "rp":
    print(f.get("Rp", 16))
    sys.exit(0)
c, m, t = fj["profiles"][f["profile"]][sys.argv[3]]
print("--cpus-per-task=%s --mem=%s --time=%s" % (c, m, t))
