#!/usr/bin/env python3
"""test_writer.py -- (b) s1_raw_writer.py / s1_data_card.py against the UNMODIFIED engine (tag p1m-freeze-F2, built in scratch).

  S1_ENGINE=/path/smcbvs4 python3 -I test_writer.py SCRATCH_DIR GENDIR
GENDIR = a gen_s1_1m.R output (X.f64, y.f64, gen.json; n = 50, p = 200 here). Checks: engine `info --verify 1` rc 0 and every section hash;
`prep` accepts raw.bin (status completed, n, p); layout equal to a raw.bin written by the engine's own `gen` at the same n, p (header
fields, section names / order / dtype / ndim / dims / offsets of X_cm and y, 64-byte alignment); meta keys compared (differences printed);
truth.json keys (no spec / params / alpha; S0, beta, sigma 1, design AR, rho 0.6, seed, X_sha256, y_sha256 = the container's section hashes);
raw.bin.json status completed; the writer's self-check REJECTS a transposed container and a wrong-size input; --permute (inverse
permutation, column mapping, sorted permuted S0, beta alignment, prep accepts, data card passes); --delete-flat. Exit 1 on any failure."""
import hashlib, importlib.util, json, os, shutil, struct, subprocess, sys
sys.dont_write_bytecode = True

scratch, gendir = sys.argv[1], sys.argv[2]
ENGINE = os.environ["S1_ENGINE"]
HERE = os.path.dirname(os.path.abspath(__file__)); P1 = os.path.dirname(HERE)
spec = importlib.util.spec_from_file_location("w", os.path.join(P1, "s1_raw_writer.py")); w = importlib.util.module_from_spec(spec); spec.loader.exec_module(w)
fails = 0


def ok(cond, msg):
    global fails
    print("[%s] %s" % ("PASS" if cond else "FAIL", msg))
    if not cond:
        fails += 1


def run(*cmd, **kw):
    r = subprocess.run(list(cmd), stdout=subprocess.PIPE, stderr=subprocess.PIPE, universal_newlines=True, **kw)
    return r


def table(path):
    h = open(path, "rb").read(128)
    magic, ver, kind, mode, ns, fb, th, ch, rsv = w.HDR.unpack(h)
    tb = open(path, "rb").read(128 + 128 * ns)[128:]
    ents = []
    for i in range(ns):
        name, dt, nd, d0, d1, off, ln, sha, r8 = w.SEC.unpack_from(tb, 128 * i)
        ents.append((name.split(b"\0")[0].decode(), dt, nd, d0, d1, off, ln, sha.hex()))
    return (magic, ver, kind, mode, ns), fb, ents


def meta_of(path):
    _, _, ents = table(path)
    e = [x for x in ents if x[0] == "meta"][0]
    with open(path, "rb") as fh:
        fh.seek(e[5]); return json.loads(fh.read(e[6]).decode())


os.makedirs(scratch, exist_ok=True)
d1 = os.path.join(scratch, "w1"); shutil.rmtree(d1, ignore_errors=True); shutil.copytree(gendir, d1)
gen = json.load(open(os.path.join(d1, "gen.json"))); n, p = gen["n"], gen["p"]
raw, tj = os.path.join(d1, "raw.bin"), os.path.join(d1, "truth.json")
r = run(sys.executable, "-I", os.path.join(P1, "s1_raw_writer.py"), "--dir", d1, "--out", raw, "--truth", tj, "--check-finite", "1")
ok(r.returncode == 0, "writer exit 0 (%s)" % r.stderr.strip()[:200])
# ---- engine accepts it
r = run(ENGINE, "info", raw, "--verify", "1"); info = json.loads(r.stdout)
ok(r.returncode == 0 and info["status"] == "completed" and info["verified"] is True and info["kind"] == "raw", "engine `info --verify 1`: rc %d, status %s, verified %s, kind %s" % (r.returncode, info["status"], info["verified"], info["kind"]))
r = run(ENGINE, "prep", "--in", raw, "--out", os.path.join(d1, "data.bin"), "--threads", "2"); pj = json.loads(r.stdout)
ok(r.returncode == 0 and pj["status"] == "completed" and pj["prep_status"] == "ok" and pj["n"] == n and pj["p"] == p and pj["dropped"] == [], "engine `prep` accepts it: rc %d, n %d, p %d, dropped %s" % (r.returncode, pj["n"], pj["p"], pj["dropped"]))
# ---- same layout as the engine's own gen
eraw = os.path.join(scratch, "engine_raw.bin")
r = run(ENGINE, "gen", "--design", "AR", "--n", str(n), "--p", str(p), "--seed", "7", "--rho", "0.6", "--s0", "5", "--out", eraw, "--truth", os.path.join(scratch, "engine_truth.json"))
ok(r.returncode == 0, "engine gen at the same n, p exit 0")
(hm, fb1, e1), (hm2, fb2, e2) = (table(raw)[0], table(raw)[1], table(raw)[2]), (table(eraw)[0], table(eraw)[1], table(eraw)[2])
ok(hm == hm2, "header magic/version/kind/mode/n_sections equal to the engine's: %s" % (hm,))
ok([(x[0], x[1], x[2], x[3], x[4], x[5], x[6]) for x in e1[:2]] == [(x[0], x[1], x[2], x[3], x[4], x[5], x[6]) for x in e2[:2]], "X_cm and y entries (name, dtype, ndim, dims, offset, length) equal to the engine's")
ok([x[0] for x in e1] == [x[0] for x in e2] == ["X_cm", "y", "meta"] and all(x[5] % 64 == 0 for x in e1), "section names / order X_cm, y, meta; offsets 64-byte aligned")
ok(e1[2][1] == e2[2][1] == 9 and e1[2][2] == e2[2][2] == 1, "meta dtype json (9), ndim 1")
m1, m2 = meta_of(raw), meta_of(eraw)
print("      meta keys: engine-only %s | ours-only %s" % (sorted(set(m2) - set(m1)), sorted(set(m1) - set(m2))))
ok(set(m2) - set(m1) == {"spec", "sigma"} - set(m1) or set(m2) - set(m1) <= {"spec"}, "meta: the only engine key we omit is `spec` (by contract: a spec makes eval call the engine generator, refusing > 5 truths)")
ok(m1["kind"] == "raw" and m1["mode"] == "none" and m1["inputs"] == {} and "binary" in m1, "meta kind/mode/inputs/binary present")
# ---- truth.json and raw.bin.json
t = json.load(open(tj)); rj = json.load(open(raw + ".json"))
ok(not ({"spec", "params", "alpha"} & set(t)), "truth.json has no spec / params / alpha (keys: %s)" % sorted(t))
ok(t["design"] == "AR" and t["rho"] == 0.6 and t["sigma"] == 1.0 and t["seed"] == gen["data_seed"] and t["S0"] == gen["support"] and t["beta"] == gen["beta_support"], "truth: design AR, rho 0.6, sigma 1, seed, S0 (1-based sorted), beta aligned")
secs = {s["name"]: s for s in info["sections"]}
ok(t["X_sha256"] == secs["X_cm"]["sha256"] and t["y_sha256"] == secs["y"]["sha256"] and t["raw_content_sha256"] == info["content_sha256"], "X_sha256 / y_sha256 / raw_content_sha256 = the engine's section / content hashes")
ok(rj["status"] == "completed" and rj["command"] == "gen" and rj["raw_content_sha256"] == info["content_sha256"] and rj["X_sha256"] == t["X_sha256"], "raw.bin.json: status completed, hashes")
ok(t["generator_info"]["nu_pop"] == gen["meta"]["nu_pop"] and t["generator_info"]["data_md5"] == gen["data_md5"]["value"], "generator_info carries nu_pop and the harness data_md5")
tmp_leftovers = [f for f in os.listdir(d1) if ".tmp." in f]
ok(not tmp_leftovers, "no tmp files left behind %s" % tmp_leftovers)
# ---- the self-check rejects what prep would accept silently
tr = os.path.join(scratch, "transposed.bin")
mb = w.jbytes({"kind": "raw"})
# a container with dims swapped (p, n) but a valid length: build it through write_raw with a y of length p
yp = os.path.join(scratch, "y_p.f64"); open(yp, "wb").write(b"\0" * (8 * p))
try:
    w.write_raw(os.path.join(d1, "X.f64"), yp, p, n, mb, tr, w.sha256_file(os.path.join(d1, "X.f64")), w.sha256_file(yp))
    r2 = run(ENGINE, "info", tr, "--verify", "1")
    ok(r2.returncode == 0, "(control) the engine's reader accepts the transposed container: hashes are valid")
    try:
        w.verify_raw(tr, n, p); ok(False, "verify_raw must reject dims (p, n) when (n, p) is expected")
    except SystemExit as e:
        ok("dims" in str(e), "verify_raw rejects the transposed container: %s" % str(e)[:110])
except SystemExit as e:
    ok(False, "could not build the transposed control: %s" % e)
bad = os.path.join(scratch, "badx"); shutil.rmtree(bad, ignore_errors=True); shutil.copytree(gendir, bad)
with open(os.path.join(bad, "X.f64"), "ab") as fh:
    fh.write(b"\0" * 8)
r = run(sys.executable, "-I", os.path.join(P1, "s1_raw_writer.py"), "--dir", bad, "--out", os.path.join(bad, "raw.bin"), "--truth", os.path.join(bad, "truth.json"))
ok(r.returncode != 0 and not os.path.exists(os.path.join(bad, "raw.bin")), "wrong X size (n p + 1 doubles): writer exits non-zero, no raw.bin (%s)" % r.stderr.strip().split("\n")[-1][:90])
# ---- data card
r = run(sys.executable, "-I", os.path.join(P1, "s1_data_card.py"), "--raw", raw, "--truth", tj, "--engine", ENGINE, "--pairs", "150")
card = json.loads(r.stdout)
ok(r.returncode == 0 and card["pass"], "data card passes (lag-1 %.3f, OLS max |z| %.2f, resid var %.3f)" % (card["checks"]["lag1_corr"]["mean"], card["checks"]["ols_on_S0"]["max_abs_z"], card["checks"]["ols_on_S0"]["resid_var"]))
# the card must FAIL on a row-major (transposed-payload) container: same bytes read as p x n columns
rm = os.path.join(scratch, "rowmajor"); os.makedirs(rm, exist_ok=True)
import array
xa = array.array("d"); xa.frombytes(open(os.path.join(d1, "X.f64"), "rb").read())
rows = [[xa[j * n + i] for j in range(p)] for i in range(n)]
flat = array.array("d", [v for row in rows for v in row])                  # row-major dump of the n x p matrix
open(os.path.join(rm, "X.f64"), "wb").write(flat.tobytes()); shutil.copy(os.path.join(d1, "y.f64"), rm); shutil.copy(os.path.join(d1, "gen.json"), rm)
r = run(sys.executable, "-I", os.path.join(P1, "s1_raw_writer.py"), "--dir", rm, "--out", os.path.join(rm, "raw.bin"), "--truth", os.path.join(rm, "truth.json"))
ok(r.returncode == 0, "(control) writer wraps a row-major dump: it cannot know the layout")
r = run(sys.executable, "-I", os.path.join(P1, "s1_data_card.py"), "--raw", os.path.join(rm, "raw.bin"), "--truth", os.path.join(rm, "truth.json"), "--pairs", "150")
ok(r.returncode == 3 and not json.loads(r.stdout)["pass"], "data card FAILS on a row-major layout (rc %d; lag-1 mean %.3f)" % (r.returncode, json.loads(r.stdout)["checks"]["lag1_corr"]["mean"]))
# ---- --permute and --delete-flat
d2 = os.path.join(scratch, "w2"); shutil.rmtree(d2, ignore_errors=True); shutil.copytree(gendir, d2)
raw2, tj2 = os.path.join(d2, "raw.bin"), os.path.join(d2, "truth.json")
r = run(sys.executable, "-I", os.path.join(P1, "s1_raw_writer.py"), "--dir", d2, "--out", raw2, "--truth", tj2, "--permute", "5", "--delete-flat")
ok(r.returncode == 0, "writer --permute 5 --delete-flat exit 0 (%s)" % r.stderr.strip()[-150:])
ok(not any(os.path.exists(os.path.join(d2, f)) for f in ("X.f64", "y.f64", "X_perm.f64")), "flat files deleted after the self-check")
pj = json.load(open(os.path.join(d2, "perm.json")))
perm = list(struct.unpack("<%di" % p, open(os.path.join(d2, "perm.i32"), "rb").read())); inv = list(struct.unpack("<%di" % p, open(os.path.join(d2, "perm_inv.i32"), "rb").read()))
ok(sorted(perm) == list(range(1, p + 1)) and all(inv[perm[k] - 1] == k + 1 for k in range(p)), "perm is a permutation of 1..p and inv[perm[k]] = k")
ok(hashlib.sha256(open(os.path.join(d2, "perm.i32"), "rb").read()).hexdigest() == pj["perm_i32_sha256"], "perm.json sha256 of perm.i32")
t2 = json.load(open(tj2)); S0o = gen["support"]; bo = dict(zip(gen["support"], gen["beta_support"]))
ok(t2["S0"] == sorted(inv[c - 1] for c in S0o) and all(t2["beta"][i] == bo[perm[t2["S0"][i] - 1]] for i in range(len(S0o))), "permuted S0 sorted, beta re-aligned: beta'_(position k) = beta of original column perm[k]")
ok(not ({"spec", "params", "alpha", "perm", "permutation"} & set(t2)) and t2["design"] == "IND" and t2["rho"] == 0.0, "permuted truth.json: no spec/params/alpha/perm keys; design IND (eval dist.* not valid); permutation only in the sidecar")
X0 = array.array("d"); X0.frombytes(open(os.path.join(d1, "X.f64"), "rb").read())
e = [x for x in table(raw2)[2] if x[0] == "X_cm"][0]
with open(raw2, "rb") as fh:
    good = True
    for k in (0, 1, 57, p - 1):
        fh.seek(e[5] + 8 * n * k); col = array.array("d"); col.frombytes(fh.read(8 * n))
        good &= list(col) == list(X0[(perm[k] - 1) * n:perm[k] * n])
ok(good, "X'[:, k] == X[:, perm[k]] on columns 1, 2, 58, p of the permuted container")
r = run(ENGINE, "prep", "--in", raw2, "--out", os.path.join(d2, "data.bin")); ok(r.returncode == 0, "engine prep accepts the permuted raw.bin")
r = run(sys.executable, "-I", os.path.join(P1, "s1_data_card.py"), "--raw", raw2, "--truth", tj2, "--engine", ENGINE, "--pairs", "150")
card2 = json.loads(r.stdout)
ok(r.returncode == 0 and card2["pass"], "data card passes on the permuted copy (AR structure found at the permuted positions: lag-1 %.3f)" % card2["checks"]["lag1_corr"]["mean"])
print("test_writer: %d failure(s)" % fails); sys.exit(1 if fails else 0)
