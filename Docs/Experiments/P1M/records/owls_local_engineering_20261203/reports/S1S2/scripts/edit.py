# Add Hamming/TP/FP/F1 columns to the S2 and S1-interim SMC-BVS deliverables (md + tsvs), from compute.py outputs.
import csv, sys, shutil, datetime, re
W = sys.argv[1]; REP = "/home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2"
now = datetime.datetime.now(datetime.timezone.utc); STAMP = now.strftime("%Y%m%dT%H%M%SZ"); UTC = now.strftime("%Y-%m-%d %H:%MZ")
rd = lambda p: list(csv.DictReader(open(p), delimiter="\t"))
f2 = lambda x: f"{float(x):.2f}"; f3 = lambda x: f"{float(x):.3f}"
def quad(d, mark=""):  # H, TP, FP, F1 cells
    return [f2(d["mean_hamming"]) + mark, f2(d["mean_TP"]) + mark, f2(d["mean_FP"]) + mark, f3(d["mean_F1"]) + mark]
QH = ["mean Hamming", "mean TP", "mean FP", "mean F1"]
def cells(line): return [c.strip() for c in line.strip().strip("|").split("|")]
def row(cs): return "| " + " | ".join(cs) + " |"
def edit_table(lines, header_pred, after_col, getq):
    """insert 4 cols after column index after_col in the table whose header satisfies header_pred; getq(cells)->4 strings or None."""
    i = next(k for k, l in enumerate(lines) if l.startswith("|") and header_pred(cells(l)))
    h = cells(lines[i]); lines[i] = row(h[:after_col + 1] + QH + h[after_col + 1:])
    s = cells(lines[i + 1]); lines[i + 1] = row(s[:after_col + 1] + ["---"] * 4 + s[after_col + 1:])
    k = i + 2; n = 0
    while k < len(lines) and lines[k].startswith("|"):
        c = cells(lines[k]); q = getq(c); assert q is not None, lines[k]
        lines[k] = row(c[:after_col + 1] + q + c[after_col + 1:]); k += 1; n += 1
    return i, n
def insert_after(lines, pred, new):
    i = next(k for k, l in enumerate(lines) if pred(l)); lines[i + 1:i + 1] = new; return i
def backup(f):
    b = f"{REP}/{f}.bak_{STAMP}"; shutil.copy2(f"{REP}/{f}", b); return b
def append_tsv(f, keyf, M, mkeyf, cols):
    L = open(f"{REP}/{f}").read().rstrip("\n").split("\n"); hdr = L[0].split("\t"); out = ["\t".join(hdr + cols)]
    for l in L[1:]:
        r = dict(zip(hdr, l.split("\t"))); m = M[keyf(r)]; out.append(l + "\t" + "\t".join(str(m[c]) for c in cols))
    open(f"{REP}/{f}", "w").write("\n".join(out) + "\n")
TCOLS = ["mean_hamming", "mean_TP", "mean_FP", "mean_FN", "mean_F1"]
CHANGE = f"Changelog: {UTC} added Hamming/TP/FP/F1 columns (HQ request)."

# ================= S2 =================
M2 = {r["setting_id"]: r for r in rd(f"{W}/S2_settings_metrics.tsv")}
G2 = {r["group"]: r for r in rd(f"{W}/S2_groups.tsv")}
key4 = lambda n, rho, bt, nu: (str(n), str(rho), str(bt), str(nu))
M2k = {key4(r["n"], r["rho"], r["beta_type"], r["nu"]): r for r in M2.values()}
for f in ["S2_smcbvs_deliverable.md", "S2_smcbvs_settings.tsv", "S2_smcbvs_success_vs_nu.tsv"]: print("backup", backup(f))
L = open(f"{REP}/S2_smcbvs_deliverable.md").read().split("\n")
assert L[0].startswith("# S2"); L[1:1] = ["", CHANGE]
CONV2 = ("**Selection-quality columns (added " + UTC + ", HQ request).** Ŝ is the record's `selected` set (the MPM). Per fit: Hamming = |Ŝ Δ S0| = FP + FN, "
         "TP, FP, and F1 = 2TP / (2TP + FP + FN). A failed or missing record counts as Ŝ = ∅ (TP = 0, FP = 0, FN = s, F1 = 0); in S2 all 12,000 records are ok, so this "
         "convention is never used. Each column is the mean over the 100 fits of the row (or over all fits of a pooled group). Checks that hold in every row: mean Hamming = mean FP + mean FN, "
         "mean TP + mean FN = s (5 at n = 50, 10 at n = 100), and F1 = 1 exactly on every exact recovery. Per-setting values, with mean FN and mean |Ŝ|: `S2_smcbvs_selection_metrics.tsv`.")
# section a
i = insert_after(L, lambda l: l.startswith("Section c's per-setting failure split"), ["", CONV2 + " Here: means over the 100 fits of the setting."])
edit_table(L, lambda c: c[:2] == ["setting", "(n, p, s)"], 6, lambda c: quad(M2[c[0]]))
# section b: in-cell
insert_after(L, lambda l: l.startswith("Cells show successes / 100 with the Wilson"),
             ["", "Added " + UTC + ": after the success cell, each cell also gives mean Hamming (H), mean TP, mean FP and mean F1 over the 100 fits of that setting; conventions as in section a (failed or missing record = Ŝ = ∅; none occur)."])
i = next(k for k, l in enumerate(L) if l.startswith("| n | ρ | beta-type | ν = 0.05"))
NU = [c.replace("ν = ", "") for c in cells(L[i])[3:]]
k = i + 2
while L[k].startswith("|"):
    c = cells(L[k]); n, rho, bt = c[:3]
    for j, nu in enumerate(NU):
        m = M2k[key4(n, rho, bt, nu)]; c[3 + j] += f" · H {f2(m['mean_hamming'])} TP {f2(m['mean_TP'])} FP {f2(m['mean_FP'])} F1 {f3(m['mean_F1'])}"
    L[k] = row(c); k += 1
# section c pooled
insert_after(L, lambda l: l.startswith("Per setting: see section a. Pooled:"),
             ["", "Mean Hamming / TP / FP / F1 (added " + UTC + "): means over all fits of the group (tasks column); failed or missing record = Ŝ = ∅ (none occur); conventions as in section a."])
edit_table(L, lambda c: c[:3] == ["group", "tasks", "successes"], 2, lambda c: quad(G2[c[0]]))
# finding 2, nu = 6 table
insert_after(L, lambda l: l.startswith("At ν = 6, by n and ρ (200 fits per cell"),
             ["", "Mean Hamming / TP / FP / F1 (added " + UTC + "): over the same 200 fits (both beta-types; 1,200 in the last row); conventions as in section a."])
edit_table(L, lambda c: c[:3] == ["n", "ρ", "E2 (both types)"], 6,
           lambda c: quad(G2["nu6 all" if c[0] == "**all**" else f"nu6 n = {c[0]}, ρ = {c[1]}"]))
# paragraph after Headline (before section a)
P2 = ["## Selection quality: Hamming / TP / FP / F1 (added " + UTC + ")", "",
      "- At low ν SMC-BVS typically selects few or no variables: for ν ≤ 1.22 the MPM is empty in 89.1% of fits at n = 50 and 85.2% at n = 100 (96.8% and 98.8% at ν = 0.05). Mean Hamming is 4.94 of s = 5 (n = 50) and 9.84 of s = 10 (n = 100), almost all FN (mean FP 0.03 and 0.02); mean F1 is 0.03.",
      "- Errors are FN-dominated at every ν: pooled over S2, mean FP is 0.05 and mean FN is 6.53; FP = 0 in 96.1% of all fits, and no setting has mean FP above 0.29 (S2_090).",
      "- Mean F1 rises with ν to 0.72 (n = 50) and 0.78 (n = 100) at ν = 6, with mean Hamming 1.76 and 2.87.",
      "- Beta-type 2 at ρ > 0 (success 0–6 / 100) is partially recovered: at ν = 6 mean TP is 2.81 / 5 (ρ = 0.35) and 1.90 / 5 (ρ = 0.7) at n = 50, and 6.08 / 10 and 3.71 / 10 at n = 100, with mean FP ≤ 0.13; mean F1 is 0.53–0.74. Pooled over ν, its mean F1 (0.19–0.21) is above beta-type 1 (0.13–0.14), although its exact-recovery count is far lower.",
      "- *Reading (OURS, not tested):* the MPM is conservative: when the signal is weak it drops true covariates rather than adding false ones. For beta-type 2 at ρ > 0 the adjacent, correlated true covariates are partly represented by a subset of the block, so exact recovery fails while part of S0 is still found.", ""]
i = next(k for k, l in enumerate(L) if l.startswith("## a. Exact recovery for all 120 settings")); L[i:i] = P2
open(f"{REP}/S2_smcbvs_deliverable.md", "w").write("\n".join(L))
append_tsv("S2_smcbvs_settings.tsv", lambda r: r["setting_id"], M2, None, TCOLS)
append_tsv("S2_smcbvs_success_vs_nu.tsv", lambda r: key4(r["n"], r["rho"], r["beta_type"], r["nu"]), M2k, None, TCOLS)
shutil.copy2(f"{W}/S2_settings_metrics.tsv", f"{REP}/S2_smcbvs_selection_metrics.tsv")

# ================= S1 interim =================
M1 = {r["setting_id"]: r for r in rd(f"{W}/S1_settings_metrics.tsv")}
G1 = {r["group"]: r for r in rd(f"{W}/S1_groups.tsv")}
EF = {(r["setting_id"], r["rep"]): r for r in rd(f"{W}/S1_eflag_fits.tsv")}
for f in ["S1_smcbvs_interim.md", "S1_smcbvs_interim_settings.tsv"]: print("backup", backup(f))
L = open(f"{REP}/S1_smcbvs_interim.md").read().split("\n")
assert L[0].startswith("# S1"); L[1:1] = ["", CHANGE]
CONV1 = ("**Selection-quality columns (added " + UTC + ", HQ request; same snapshot 01:47Z).** Ŝ is the record's `selected` set (the MPM). Per fit: Hamming = |Ŝ Δ S0| = FP + FN, "
         "TP, FP, and F1 = 2TP / (2TP + FP + FN); s0 = 10. A failed or missing record counts as Ŝ = ∅ (TP = 0, FP = 0, FN = 10, F1 = 0); no finished record is failed. "
         "**Interim denominator = finished reps**, as for success: the 19 pending tasks are excluded, including the 2 superseded S1_08 timeout jsons (reps 12, 17), which are pending, not failures. "
         "Values of † cells are not final and will change. Checks that hold in every row: mean Hamming = mean FP + mean FN, mean TP + mean FN = 10, F1 = 1 exactly on every exact recovery. "
         "Per-setting values, with mean FN and mean |Ŝ|: `S1_smcbvs_interim_selection_metrics.tsv`.")
insert_after(L, lambda l: l.startswith("† = not final. \"range at 100\""), ["", CONV1 + " Here: means over the finished fits of the setting."])
edit_table(L, lambda c: c[:2] == ["setting", "(n, p, SNR)"], 6,
           lambda c: quad(M1[c[0].split()[0]], " †" if M1[c[0].split()[0]]["final"] == "FALSE" else ""))
# section b cells
PANEL = {"(500, 500)": ("500", "500"), "(500, 5000)": ("500", "5000"), "(1000, 500)": ("1000", "500"), "(1000, 5000)": ("1000", "5000")}
M1k = {(r["n"], r["p"], str(float(r["snr"]))): r for r in M1.values()}
insert_after(L, lambda l: l.startswith("Filled points are final (100 / 100 reps)"),
             ["", "Added " + UTC + ": after the success cell, each cell also gives mean Hamming (H), mean TP, mean FP and mean F1 over the finished fits of that setting (interim denominator; † = not final, values will change); conventions as in section a."])
i = next(k for k, l in enumerate(L) if l.startswith("| (n, p) | SNR = 0.5"))
SN = [c.replace("SNR = ", "") for c in cells(L[i])[1:]]
k = i + 2
while L[k].startswith("|"):
    c = cells(L[k]); n, p = PANEL[c[0]]
    for j, snr in enumerate(SN):
        m = M1k[(n, p, str(float(snr)))]; t = " †" if m["final"] == "FALSE" else ""
        assert ("†" in c[1 + j]) == (m["final"] == "FALSE")
        c[1 + j] += f" · H {f2(m['mean_hamming'])} TP {f2(m['mean_TP'])} FP {f2(m['mean_FP'])} F1 {f3(m['mean_F1'])}{t}"
    L[k] = row(c); k += 1
# section c pooled
insert_after(L, lambda l: l.startswith("Per setting: section a. Pooled over finished fits:"),
             ["", "Mean Hamming / TP / FP / F1 (added " + UTC + "): means over the finished fits of the group; † = the group contains a not-final cell (S1_07, S1_08, S1_15, S1_16), so the value will change; conventions as in section a."])
GL = {"all S1": "all S1", "p = 500": "p = 500", "p = 5000": "p = 5000", "SNR ≤ 1": "SNR <= 1", "SNR ≥ 2": "SNR >= 2"}
edit_table(L, lambda c: c[:3] == ["group", "finished", "successes"], 2,
           lambda c: quad(G1[GL[c[0]]], "" if G1[GL[c[0]]]["all_final"] == "True" else " †"))
# section d per-fit
insert_after(L, lambda l: l.startswith("Flag definitions (engine `ext/smcbvs_core@7100bb3b/v3_run.R:182-203`): **low ESS** = some stage"),
             ["", "Hamming / TP / FP / F1 (added " + UTC + "): per fit, not means; definitions as in section a."])
def efq(c):
    r = EF[(c[0], c[1])]; return [r["H"], r["TP"], r["FP"], f3(r["F1"])]
i = next(k for k, l in enumerate(L) if l.startswith("| setting | rep | type | min ESS/N | exact? |"))
h = cells(L[i]); L[i] = row(h + ["Hamming", "TP", "FP", "F1"]); L[i + 1] = row(cells(L[i + 1]) + ["---"] * 4)
k = i + 2
while L[k].startswith("|"): c = cells(L[k]); L[k] = row(c + efq(c)); k += 1
P1 = ["## Selection quality: Hamming / TP / FP / F1 (added " + UTC + "; interim, finished fits)", "",
      "- SNR ≤ 1 (0 / 800 exact, all 8 cells final): mean Hamming is 8.75 of s0 = 10, almost all FN (mean FP 0.009; FP = 0 in 99.1% of fits). At SNR = 0.5 the MPM is empty in 82–85% of fits (mean TP 0.15–0.18, mean F1 0.03); at SNR = 1 it holds 2.15–2.52 true covariates on average (mean F1 0.33–0.38).",
      "- SNR ≥ 2 (740 / 781 exact): mean Hamming 0.05 †, mean F1 0.997 †. Of the 41 non-exact fits, 39 have exactly one false positive and all 10 true covariates, 1 has two false positives, and 1 misses one true covariate (S1_11). TP = 10 in 780 of 781 fits.",
      "- *Reading (OURS, not tested):* above the SNR threshold the failures are near misses (one spurious variable), and below it the method is conservative: it keeps a few true covariates and almost never adds false ones.", ""]
i = next(k for k, l in enumerate(L) if l.startswith("## a. Exact recovery for all 16 settings")); L[i:i] = P1
open(f"{REP}/S1_smcbvs_interim.md", "w").write("\n".join(L))
append_tsv("S1_smcbvs_interim_settings.tsv", lambda r: r["setting_id"], M1, None, TCOLS)
shutil.copy2(f"{W}/S1_settings_metrics.tsv", f"{REP}/S1_smcbvs_interim_selection_metrics.tsv")
print("done", STAMP)
