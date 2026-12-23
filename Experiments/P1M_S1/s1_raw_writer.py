#!/usr/bin/env python3
"""s1_raw_writer.py -- wrap gen_s1_1m.R's flat X.f64 / y.f64 into the engine's raw.bin container + truth.json.

  python3 -I s1_raw_writer.py --dir GENDIR --out raw.bin --truth truth.json [--design AR] [--check-finite 1]
  python3 -I s1_raw_writer.py --x X.f64 --y y.f64 --gen gen.json --out raw.bin --truth truth.json
  writes raw.bin, raw.bin.json (status completed), truth.json

Python 3 stdlib (+ numpy only for the optional --check-finite); streams X in 64 MiB chunks (X is 4 GB at n = 500, p = 10^6; the
process stays below ~0.2 GB). No engine code is imported or called.

CONTAINER (engine_v4 INTERFACES.md section 5.1, include/v4/format.h, src/common/format.cpp Writer::write, tag p1m-freeze-F2),
reproduced field for field -- all little-endian:
  FileHeader 128 B  <8s I I I I Q 32s 32s 32s>  magic "SMCBVS4\\0", format_version 1, kind 1 (raw), mode 0 (none), n_sections 3,
                    file_bytes, table_sha256, content_sha256, reserved zeros
  SectionEntry[3] 128 B each  <48s I I 2Q Q Q 32s 8s>  name (NUL padded), dtype, ndim, dims[2], offset, length, sha256, reserved
  sections, each at a 64-byte aligned offset, zero padded to 64; file_bytes = the final aligned offset.
  table_sha256   = SHA-256 of the section-table bytes
  content_sha256 = SHA-256 of (header with table_sha256 and content_sha256 zeroed || section table)   = the file identity
  Sections, in the order the engine's `gen` adds them: X_cm (dtype 1 f64, ndim 2, dims [n, p], column-major), y (f64, ndim 1,
  dims [n, 0]), meta (dtype 9 json, ndim 1, dims [bytes, 0]). The file is written to <out>.tmp.<pid>, fsync'd, renamed, and the
  directory fsync'd, like Writer::write.

meta (what `gen` writes: truth_json + kind/mode/inputs/binary) -- prep reads none of it (prep.cpp: kind, X_cm dims, X_cm, y;
the raw content hash goes into data.bin meta.inputs). The binary block cannot be produced outside the engine; it is replaced by
{"external_writer": ...}. Extra keys (design, params, seed, source, ...) are provenance only.

truth.json (contract: ADVISER_A section 1): what eval reads is eval/model.cpp truth_from_json: S0 (1-based), beta (aligned with
S0), sigma (> 0), design and rho (TOP LEVEL), seed. Written: {generator, generator_info, design "AR", rho 0.6, seed, sigma 1, S0, beta,
X_sha256, y_sha256, raw_content_sha256}. NO `spec` key (a `spec` makes eval draw test rows with gen::generate_test_rows, whose
spec_from_json refuses s0 > 5; S1 has s0 = 10: the fit would be paid for and eval would fail), NO `params`, NO `alpha` (eval reads
alpha / block / extra_noise_var from `params`, then from the top level; absent = 0 / 20 / 0). All generator details (setting_id,
snr, n, p, nu_pop, nu_sample, data_md5, R version, ...) sit under `generator_info`, which eval does not read. With no `spec`, eval draws
the test rows from the design law (draw_x, "eval_philox"): design AR, rho = 0.6 = the S1 covariance Sigma_jk = rho^|j-k| (design_cov).
`design` must be one of IND, AR, ADJ-OPP, BLK, FAC (design_cov throws otherwise): "AR" is exact for S1. Hashes as gen writes them:
X_sha256 / y_sha256 (SHA-256 of the X_cm / y section bytes = of the flat files), raw_content_sha256.

SELF-CHECK (prep never checks length = 8 n p or the layout; a transposed or row-major write passes every hash): before and after the
write the writer asserts sizes of the flat files (= 8 n p, 8 n), and after the write re-opens raw.bin and verifies magic, version,
kind 1, mode 0, n_sections 3, file_bytes = file size, table / content hash, section names X_cm, y, meta, dtypes, ndim, dims == (n, p)
in that ORDER (n rows first, column-major payload), length == 8 n p, 64-byte aligned non-overlapping offsets and every section SHA-256
(a full re-read, --no-verify-sections skips it). Any failure deletes raw.bin and exits non-zero. Layout itself (column-major) is
checked on the data by s1_data_card.py (lag-1 correlation of ADJACENT COLUMNS = 0.6).

--permute SEED (ADVISER_B M5, the permuted rung: the layout-free search test): a fixed uniform column permutation of X. Definition:
perm[k] = the ORIGINAL (1-based) column placed at new position k (k = 1..p), drawn by python's random.Random(SEED).shuffle on [1..p]
(deterministic; the arrays themselves are stored, so nothing depends on the Python version): X'[:, k] = X[:, perm[k]]. A true column c
moves to position inv[c] (inv[perm[k]] = k); truth.json then names S0' = sorted(inv[c] : c in S0) with beta re-aligned to the SORTED
support (the writer requires and eval needs a strictly increasing S0), and `generator_info.permuted` records the seed and sidecar names.
y is unchanged. Sidecars next to --truth: perm.i32 / perm_inv.i32 (little-endian int32, p entries, 1-based values), perm.json
{seed, p, python, sha256 of both, S0_original, S0_permuted, beta_permuted_order, note}. NOT truth.json keys the engine might parse.
The permuted flat file is written as X_perm.f64 next to X.f64 (one pass, `os.pread` per column), then wrapped like any other.
With --permute the truth `design` defaults to IND, rho 0: the permuted design is not AR in index order, and eval's dist.* rows (predictive
Hellinger / KL, which assume the index-order covariance) are NOT valid for it; selection.*, pip.*, evidence.* are. (Override with --design.)
Check on the data: s1_data_card.py finds the AR(1) structure at the permuted positions (corr of columns inv[j], inv[j+1] = 0.6).

--delete-flat (option): after the container passed the full self-check and raw.bin.json / truth.json are written, delete the flat X.f64,
y.f64 (and X_perm.f64); the data then lives only in raw.bin (s1_data_diag.R, s1_score.R and s1_data_card.py read raw.bin directly).

raw.bin.json: like gen, `<out>.json` = {"status": "completed", "command": "gen", "raw", "raw_content_sha256", "X_sha256", "y_sha256",
"truth", "external_writer", "binary"} (tools/slurm/p1m_manifest.py refuses to start a stage whose input record is not completed).
"""
import argparse, hashlib, json, os, struct, sys

MAGIC = b"SMCBVS4\x00"
FORMAT_VERSION = 1
K_RAW, M_NONE = 1, 0
D_F64, D_JSON = 1, 9
CHUNK = 64 << 20
GENERATOR = "S1S2/harness/generate.R + s1_raw_writer.py"
HDR = struct.Struct("<8sIIIIQ32s32s32s")
SEC = struct.Struct("<48sIIQQQQ32s8s")
assert HDR.size == 128 and SEC.size == 128


def align64(x):
    return (x + 63) & ~63


def sha256_file(path, expect_bytes=None):
    h = hashlib.sha256(); n = 0
    with open(path, "rb") as fh:
        while True:
            b = fh.read(CHUNK)
            if not b:
                break
            h.update(b); n += len(b)
    if expect_bytes is not None and n != expect_bytes:
        raise SystemExit("%s: %d bytes, expected %d" % (path, n, expect_bytes))
    return h.hexdigest()


def check_finite(path):
    """Every f64 finite. numpy if importable (python3 -I hides the user site: run without -I to use it), else pure Python."""
    try:
        import numpy as np
        fin = lambda b: bool(np.isfinite(np.frombuffer(b, dtype="<f8")).all())
    except ImportError:
        import math
        fin = lambda b: all(map(math.isfinite, memoryview(b).cast("d")))   # little-endian host assumed (x86-64)
    with open(path, "rb") as fh:
        while True:
            b = fh.read(CHUNK)
            if not b:
                break
            if not fin(b):
                raise SystemExit("%s: non-finite entry" % path)


def jbytes(obj):
    """UTF-8 json, sorted keys, compact, strict (no NaN/Infinity: the engine's parser rejects them)."""
    return json.dumps(obj, sort_keys=True, separators=(",", ":"), allow_nan=False).encode("utf-8")


def build_truth(gen, design, x_sha, y_sha):
    n, p = int(gen["n"]), int(gen["p"])
    S0 = [int(j) for j in gen["support"]]
    beta = [float(b) for b in gen["beta_support"]]
    if len(S0) != len(beta) or sorted(S0) != S0 or len(set(S0)) != len(S0) or (S0 and (S0[0] < 1 or S0[-1] > p)):
        raise SystemExit("gen.json: support / beta_support are not a valid 1-based sorted support")
    sigma2 = float(gen["sigma2"])
    if not sigma2 > 0:
        raise SystemExit("gen.json: sigma2 must be > 0")
    m = gen.get("meta", {})
    info = {"setting_id": gen["setting_id"], "suite": int(gen["suite"]), "cell": int(gen["cell"]), "rep": int(gen["rep"]), "n": n, "p": p,
            "s0": len(S0), "snr": float(gen["snr"]), "beta_type": m.get("beta_type", "griffin"), "sigma2": sigma2,
            "nu_pop": m.get("nu_pop"), "nu_sample": m.get("nu_sample"), "pve_pop": m.get("pve_pop"),
            "data_md5": (gen.get("data_md5") or {}).get("value"), "data_md5_how": (gen.get("data_md5") or {}).get("how"),
            "data_md5_R_version": (gen.get("data_md5") or {}).get("R_version"),
            "data_generator": m.get("generator"), "note": "eval ignores this object; see s1_raw_writer.py"}
    return {"generator": GENERATOR, "generator_info": info, "design": design, "rho": float(gen["rho"]), "seed": int(gen["data_seed"]),
            "sigma": sigma2 ** 0.5, "S0": S0, "beta": beta, "X_sha256": x_sha, "y_sha256": y_sha}


def build_meta(truth):
    meta = {k: truth[k] for k in ("generator", "generator_info", "design", "rho", "seed", "sigma", "S0", "beta")}
    meta.update({"kind": "raw", "mode": "none", "inputs": {},
                 "binary": {"external_writer": "s1_raw_writer.py", "note": "written outside smcbvs4; no engine binary block (not read by prep)"},
                 "source": {"gen_s1_1m.R": "Experiments/P1M_S1/gen_s1_1m.R", "generate.R": "Experiments/S1S2/harness/generate.R"}})
    return meta


def fsync_dir(path):
    d = os.path.dirname(os.path.abspath(path)) or "/"
    fd = os.open(d, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def write_atomic_bytes(path, data):
    tmp = "%s.tmp.%d" % (path, os.getpid())
    with open(tmp, "wb") as fh:
        fh.write(data); fh.flush(); os.fsync(fh.fileno())
    os.replace(tmp, path)
    fsync_dir(path)


def write_raw(xpath, ypath, n, p, meta_bytes, out, x_sha, y_sha):
    """Write the container (x_sha, y_sha = SHA-256 hex of the flat files, computed by the caller; re-verified on the copy
    stream, so a file that changes meanwhile aborts the write). Returns the content_sha256 (hex)."""
    xlen, ylen = n * p * 8, n * 8
    secs = [("X_cm", D_F64, 2, n, p, xlen, bytes.fromhex(x_sha)),
            ("y", D_F64, 1, n, 0, ylen, bytes.fromhex(y_sha)),
            ("meta", D_JSON, 1, len(meta_bytes), 0, len(meta_bytes), hashlib.sha256(meta_bytes).digest())]
    off = align64(HDR.size + SEC.size * len(secs))
    table = b""; offsets = []
    for name, dt, nd, d0, d1, length, sha in secs:
        offsets.append(off)
        table += SEC.pack(name.encode().ljust(48, b"\0"), dt, nd, d0, d1, off, length, sha, b"\0" * 8)
        off = align64(off + length)
    file_bytes = off
    th = hashlib.sha256(table).digest()
    zero = HDR.pack(MAGIC, FORMAT_VERSION, K_RAW, M_NONE, len(secs), file_bytes, b"\0" * 32, b"\0" * 32, b"\0" * 32)
    ch = hashlib.sha256(zero + table).digest()
    hdr = HDR.pack(MAGIC, FORMAT_VERSION, K_RAW, M_NONE, len(secs), file_bytes, th, ch, b"\0" * 32)
    tmp = "%s.tmp.%d" % (out, os.getpid())
    try:
        with open(tmp, "wb") as fh:
            fh.write(hdr); fh.write(table); pos = HDR.size + len(table)

            def pad_to(o):
                nonlocal pos
                fh.write(b"\0" * (o - pos)); pos = o

            for (name, dt, nd, d0, d1, length, sha), o in zip(secs, offsets):
                pad_to(o)
                if name == "meta":
                    fh.write(meta_bytes)
                else:
                    hh = hashlib.sha256()
                    with open(xpath if name == "X_cm" else ypath, "rb") as src:
                        while True:
                            b = src.read(CHUNK)
                            if not b:
                                break
                            hh.update(b); fh.write(b)
                    if hh.digest() != sha:
                        raise SystemExit("%s changed while writing" % (xpath if name == "X_cm" else ypath))
                pos += length
            pad_to(file_bytes)
            fh.flush(); os.fsync(fh.fileno())
        os.replace(tmp, out)
    except BaseException:
        try:
            os.unlink(tmp)
        except OSError:
            pass
        raise
    fsync_dir(out)
    return ch.hex()


def verify_raw(path, n, p, full=True):
    """Independent re-read of a raw.bin: returns the content hash (hex); raises SystemExit on any deviation."""
    def bad(msg):
        raise SystemExit("raw.bin self-check FAILED (%s): %s" % (path, msg))
    size = os.path.getsize(path)
    with open(path, "rb") as fh:
        h = fh.read(HDR.size)
        if len(h) < HDR.size:
            bad("short file")
        magic, ver, kind, mode, ns, fbytes, th, ch, rsv = HDR.unpack(h)
        if magic != MAGIC or ver != FORMAT_VERSION or kind != K_RAW or mode != M_NONE:
            bad("header (magic/version/kind/mode) = %r %d %d %d" % (magic, ver, kind, mode))
        if ns != 3 or fbytes != size or rsv != b"\0" * 32:
            bad("n_sections %d, file_bytes %d vs size %d" % (ns, fbytes, size))
        tbl = fh.read(SEC.size * ns)
        if hashlib.sha256(tbl).digest() != th:
            bad("table hash")
        if hashlib.sha256(HDR.pack(magic, ver, kind, mode, ns, fbytes, b"\0" * 32, b"\0" * 32, b"\0" * 32) + tbl).digest() != ch:
            bad("content hash")
        ents = {}
        for i in range(ns):
            name, dt, nd, d0, d1, off, ln, sha, r8 = SEC.unpack_from(tbl, i * SEC.size)
            name = name.split(b"\0")[0].decode()
            ents[name] = (dt, nd, d0, d1, off, ln, sha)
            if off % 64 or off < HDR.size + len(tbl) or off + ln > size or r8 != b"\0" * 8:
                bad("section %s: offset %d / length %d" % (name, off, ln))
        if sorted(ents) != ["X_cm", "meta", "y"]:
            bad("section names %s" % sorted(ents))
        dt, nd, d0, d1, off, ln, sha = ents["X_cm"]
        if (dt, nd, d0, d1) != (D_F64, 2, n, p) or ln != 8 * n * p:
            bad("X_cm dtype/ndim/dims/length = %d %d (%d, %d) %d; expected f64, 2, (n=%d, p=%d), %d bytes (dims order is n then p)" % (dt, nd, d0, d1, ln, n, p, 8 * n * p))
        dt, nd, d0, d1, off, ln, sha = ents["y"]
        if (dt, nd, d0, d1) != (D_F64, 1, n, 0) or ln != 8 * n:
            bad("y dtype/ndim/dims/length = %d %d (%d, %d) %d" % (dt, nd, d0, d1, ln))
        dt, nd, d0, d1, off, ln, sha = ents["meta"]
        if dt != D_JSON or nd != 1 or d0 != ln or d1 != 0:
            bad("meta dtype/dims")
        spans = sorted((e[4], e[4] + e[5], k) for k, e in ents.items())
        for (a0, a1, k0), (b0, b1, k1) in zip(spans, spans[1:]):
            if a1 > b0:
                bad("sections %s and %s overlap" % (k0, k1))
        if full:
            for k, e in ents.items():
                fh.seek(e[4]); hh = hashlib.sha256(); left = e[5]
                while left:
                    b = fh.read(min(CHUNK, left))
                    if not b:
                        bad("short read in %s" % k)
                    hh.update(b); left -= len(b)
                if hh.digest() != e[6]:
                    bad("section hash %s" % k)
        fh.seek(ents["meta"][4]); json.loads(fh.read(ents["meta"][5]).decode("utf-8"))
    return ch.hex()


def make_permutation(p, seed):
    import random
    perm = list(range(1, p + 1))
    random.Random(seed).shuffle(perm)
    inv = [0] * p
    for k, c in enumerate(perm):
        inv[c - 1] = k + 1
    return perm, inv


def write_permuted_x(xpath, n, p, perm, out):
    """X'[:, k] = X[:, perm[k]] (column-major, n doubles per column); one pass with pread, tmp + rename."""
    import array
    tmp = "%s.tmp.%d" % (out, os.getpid())
    colb = 8 * n
    fd = os.open(xpath, os.O_RDONLY)
    try:
        with open(tmp, "wb") as fh:
            for a0 in range(0, p, 1 << 14):
                chunk = b"".join(os.pread(fd, colb, (perm[k] - 1) * colb) for k in range(a0, min(p, a0 + (1 << 14))))
                if len(chunk) != colb * min(p - a0, 1 << 14):
                    raise SystemExit("short read while permuting")
                fh.write(chunk)
            fh.flush(); os.fsync(fh.fileno())
        os.replace(tmp, out)
    finally:
        os.close(fd)


def i32_bytes(v):
    import array
    a = array.array("i", v)
    if sys.byteorder == "big":
        a.byteswap()
    return a.tobytes()


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--dir", help="gen_s1_1m.R output directory (X.f64, y.f64, gen.json)")
    ap.add_argument("--x"); ap.add_argument("--y"); ap.add_argument("--gen")
    ap.add_argument("--out", required=True); ap.add_argument("--truth", required=True)
    ap.add_argument("--design", default=None, help="truth.json design name (IND|AR|ADJ-OPP|BLK|FAC; default AR = S1, rho from gen.json; IND with --permute)")
    ap.add_argument("--permute", type=int, default=None, metavar="SEED", help="fixed uniform column permutation (see the module doc)")
    ap.add_argument("--delete-flat", action="store_true", help="delete X.f64 / y.f64 (/ X_perm.f64) after raw.bin passed the self-check")
    ap.add_argument("--check-finite", type=int, default=0)
    ap.add_argument("--no-verify-sections", action="store_true", help="skip the full re-read of the written file in the self-check")
    a = ap.parse_args(argv)
    if a.dir:
        a.x = a.x or os.path.join(a.dir, "X.f64"); a.y = a.y or os.path.join(a.dir, "y.f64"); a.gen = a.gen or os.path.join(a.dir, "gen.json")
    if not (a.x and a.y and a.gen):
        ap.error("need --dir, or --x --y --gen")
    a.design = a.design or ("IND" if a.permute is not None else "AR")
    if a.design not in ("IND", "AR", "ADJ-OPP", "BLK", "FAC"):
        ap.error("--design must be one of the names eval/model.cpp design_cov knows")
    gen = json.load(open(a.gen))
    n, p = int(gen["n"]), int(gen["p"])
    if n < 3 or p < 1 or n > 2**31 - 1 or p > 2**31 - 1:
        raise SystemExit("bad n / p")
    for f, want in ((a.x, n * p * 8), (a.y, n * 8)):
        if os.path.getsize(f) != want:
            raise SystemExit("%s: %d bytes, expected %d (n=%d, p=%d)" % (f, os.path.getsize(f), want, n, p))
    if a.check_finite:
        check_finite(a.x); check_finite(a.y)
    xsrc = a.x; perm_info = None
    if a.permute is not None:
        perm, inv = make_permutation(p, a.permute)
        xsrc = os.path.join(os.path.dirname(os.path.abspath(a.x)), "X_perm.f64")
        write_permuted_x(a.x, n, p, perm, xsrc)
        S0o = [int(j) for j in gen["support"]]; bo = {int(j): float(b) for j, b in zip(gen["support"], gen["beta_support"])}
        S0p = sorted(inv[c - 1] for c in S0o)
        pos2orig = {inv[c - 1]: c for c in S0o}
        gen = dict(gen); gen["support"] = S0p; gen["beta_support"] = [bo[pos2orig[k]] for k in S0p]
        perm_info = {"seed": a.permute, "p": p, "S0_original": S0o, "S0_permuted": S0p, "beta_permuted_order": gen["beta_support"],
                     "definition": "perm[k] = original 1-based column at new position k; inv[perm[k]] = k; X'[:,k] = X[:,perm[k]]; S0' = sorted(inv[c] for c in S0)",
                     "algorithm": "random.Random(seed).shuffle(list(range(1, p + 1)))", "python": sys.version.split()[0],
                     "note": "design in truth.json is IND: eval dist.* rows (index-order covariance) are not valid for a permuted copy"}
    x_sha, y_sha = sha256_file(xsrc), sha256_file(a.y)       # one read each; write_raw re-checks them on its copy stream
    truth = build_truth(gen, a.design, x_sha, y_sha)
    truth["generator_info"]["rho_generating"] = float(gen["rho"])
    if a.design == "IND":
        truth["rho"] = 0.0                                   # IND ignores rho in eval's design_cov; keep the file self-consistent
    if perm_info:
        pdir = os.path.dirname(os.path.abspath(a.truth))
        write_atomic_bytes(os.path.join(pdir, "perm.i32"), i32_bytes(perm)); write_atomic_bytes(os.path.join(pdir, "perm_inv.i32"), i32_bytes(inv))
        perm_info["perm_i32_sha256"] = sha256_file(os.path.join(pdir, "perm.i32")); perm_info["perm_inv_i32_sha256"] = sha256_file(os.path.join(pdir, "perm_inv.i32"))
        perm_info["files"] = {"perm": "perm.i32", "inverse": "perm_inv.i32"}
        write_atomic_bytes(os.path.join(pdir, "perm.json"), json.dumps(perm_info, sort_keys=True, indent=1).encode() + b"\n")
        truth["generator_info"]["permuted"] = {"seed": a.permute, "sidecar": "perm.json", "S0_original": perm_info["S0_original"]}
    meta_bytes = jbytes(build_meta(truth))
    ch = write_raw(xsrc, a.y, n, p, meta_bytes, a.out, x_sha, y_sha)
    try:
        if verify_raw(a.out, n, p, full=not a.no_verify_sections) != ch:
            raise SystemExit("raw.bin self-check FAILED: content hash differs from the one written")
    except BaseException:
        try:
            os.unlink(a.out)
        except OSError:
            pass
        raise
    truth["raw_content_sha256"] = ch
    write_atomic_bytes(a.truth, jbytes(truth) + b"\n")
    rec = {"status": "completed", "command": "gen", "raw": a.out, "raw_content_sha256": ch, "X_sha256": x_sha, "y_sha256": y_sha,
           "truth": truth, "file_bytes": os.path.getsize(a.out), "self_check": "passed (sizes, header, table, dims == (n, p), offsets" +
           ("" if a.no_verify_sections else ", all section hashes") + ")",
           "external_writer": "s1_raw_writer.py", "binary": {"external_writer": "s1_raw_writer.py", "note": "not written by smcbvs4"}}
    write_atomic_bytes(a.out + ".json", json.dumps(rec, sort_keys=True, indent=1, allow_nan=False).encode("utf-8") + b"\n")   # raw.bin.json, like gen
    if a.delete_flat:
        for f in {a.x, a.y, xsrc}:
            os.unlink(f)
        rec["flat_files_deleted"] = True
    print(json.dumps({k: rec[k] for k in ("status", "raw", "raw_content_sha256", "X_sha256", "y_sha256", "file_bytes", "self_check")}))
    return 0


if __name__ == "__main__":
    sys.exit(main())
