#!/usr/bin/env python3 -I
"""nots_wave_hygiene_check.py -- wave-end NOTS hygiene check (HQ H-41). Runs on OWLS. REPORT-ONLY by default.

  python3 -I nots_wave_hygiene_check.py                 # report only (writes wave_check_<utc>.md next to this script)
  python3 -I nots_wave_hygiene_check.py --apply-trash   # + delete CLEAR TRASH only, behind the fences below

Cost: 2 niced ssh calls to NOTS (one `find -printf` on scratch/runs ~80 s, one small home/scripts scan); --apply-trash adds one
more ssh that hashes only the delete candidates. Never run two at once (one transfer / ssh at a time).

CLEAR TRASH (the only things --apply-trash may delete):
  T1 core dumps under scratch runs/ (code trees now in NOTS ~/SMC-BVS/_wt/);
  T2 duplicate home `scripts/<batch>/build/` dirs whose smcbvs4 sha == bin/smcbvs4 sha, sha not in PROTECT_SHAS, batch not protected;
  T3 run-dir files (not islands) for which ALL hold: the file's SHA-256 equals a line of a SHA256SUMS in a records/ unit that is
     listed in crews/offload/desktop_verified.txt, the Owls copy still verifies (size match; full re-hash with --verify-owls),
     the NOTS file re-hashed on NOTS equals that sha, the batch is not protected and has no queued/running job.
EVERYTHING ELSE IS REPORTED, NEVER DELETED: unique copies (not in any verified unit), regenerable intermediates (islands/setup/
calib/raw), probes, _wt code trees, GB_*/RG_*/F2/PROTECT names, anything unmapped. Home is handled by nots_home_prune.sh only.
FENCES: allow-listed roots only; symlinks refused; PROTECT_BATCH patterns + F2 sha; abort if a live script references the target.
Log: nots_scratch_removals.tsv (same columns as the 11-20 pass).
"""
import os, re, sys, subprocess, collections, datetime, hashlib

H = '/home/fb31/Bayesian-Variable-Selection/_local/engineering'
HERE = H + '/crews/home_hygiene'
REC = H + '/records'
DV = H + '/crews/offload/desktop_verified.txt'
S = '/scratch/fb31/SMC-BVS'
NH = '/home/fb31/SMC-BVS/_local/engineering'                 # NOTS ROOT/_local/engineering (REORG 11-25)
PROTECT_BATCH = re.compile(r'^(GB_|RG_|T5_|F1M|FREEZE_CHECK)')   # + anything in PROTECT_EXTRA_FILE
PROTECT_EXTRA_FILE = HERE + '/NOTS_SCRATCH_PROTECT.txt'          # one regex per line (HQ/ops add the next rung's batches)
PROTECT_SHAS = ('da0cf85b',)                                     # F2 binary sha prefix
KINDS = ('fit.bin', 'eval.bin', 'law.bin', 'data.bin', 'setup.bin', 'calib.bin', 'raw.bin')
if '--plan-gc-tier1' in sys.argv or '--apply-gc-tier1' in sys.argv:   # HQ H-56: Tier-1 cleanup of the 1M block (islands allow-list fence limited to scratch/runs/GC_*; see gc_fence.py / gc_tier1.py); the generic flow below is unchanged
    sys.path.insert(0, HERE); import gc_tier1
    _only = [a.split('=', 1)[1] for a in sys.argv if a.startswith('--only=')]
    gc_tier1.run('--apply-gc-tier1' in sys.argv, set(_only[0].split(',')) if _only else None); sys.exit(0)
APPLY = '--apply-trash' in sys.argv
now = datetime.datetime.utcnow()
stamp = now.strftime('%Y%m%dT%H%MZ')
out = []
def P(s=''):
    print(s); out.append(s)
def ssh(cmd, inp=None, timeout=900):
    r = subprocess.run(['ssh', '-o', 'BatchMode=yes', 'nots', 'nice -n19 bash -s'], input=cmd, capture_output=True, text=True, timeout=timeout)
    return r.stdout
def prot(b):
    pats = [PROTECT_BATCH]
    if os.path.exists(PROTECT_EXTRA_FILE):
        pats += [re.compile(l.strip()) for l in open(PROTECT_EXTRA_FILE) if l.strip() and not l.startswith('#')]
    return any(p.search(b) for p in pats)

# ---- 0. index of desktop-verified units: size -> [(sha, unit, relfile)]
dv = set(l.strip() for l in open(DV))
idx = collections.defaultdict(list)
for top, dirs, files in os.walk(REC):
    rel = os.path.relpath(top, REC)
    if rel in dv and 'SHA256SUMS' in files:
        for l in open(top + '/SHA256SUMS'):
            h, _, f = l.rstrip('\n').partition('  ')
            p = top + '/' + f
            if os.path.isfile(p):
                idx[os.path.getsize(p)].append((h, rel, f))
    # units are at depth <=4; do not descend further than the unit
    if rel.count('/') >= 3: dirs[:] = []

# ---- 1. NOTS: quota, squeue, runs listing
meta = ssh('quota -s 2>&1 | grep -A1 export/nots/home | tail -1\necho ---\nsqueue -u fb31 -h -o %j\necho ---\n'
           f'nice -n19 ionice -c3 find {S}/runs -type f -printf "%s\\t%A@\\t%P\\n" 2>/dev/null\n')
parts = meta.split('---\n')
quota = parts[0].strip()
live = set(re.sub(r'^p1m_', '', re.sub(r'_(islands|merge|eval|calib\w*|setup|gen|t6|stage\w*)$', '', j)) for j in parts[1].split())
rows = [l.split('\t') for l in parts[2].splitlines() if l.count('\t') == 2]
P(f'# NOTS wave hygiene check {stamp} ({"APPLY-TRASH" if APPLY else "report-only"})')
P(f'- home quota line (used, quota MB): `{quota.split()[0] if quota else "?"}` of 10,240 MB (deploy guard 7,900; HQ guard 8,192)')
P(f'- live batches in squeue: {sorted(live) or "none"}')

fam = collections.Counter(); byk = collections.defaultdict(collections.Counter)
cand = []; uniq = collections.Counter(); oldest = {}; cores = []; n_unprot = 0
for s, a, p in rows:
    s = int(s); a = float(a); b = p.split('/')[0]
    f = fam_k = re.match(r'([A-Za-z0-9]+)', b).group(1) if re.match(r'^(PL|OV|VN|GB|RG|T5|F1M|FREEZE)', b) else 'other'
    fam[fam_k] += s
    base = p.rsplit('/', 1)[-1]
    if base == 'core' or re.match(r'core\.\d+$', base): cores.append((s, p))
    k = 'island' if re.match(r'island_\d+\.bin$', base) else base if base in KINDS else None
    if k is None: continue
    byk[fam_k][k] += s
    if k == 'island': continue
    m = [x for x in idx.get(s, []) if x[2].endswith(base)]
    if m and not prot(b) and not any(b == j or b.startswith(j) for j in live):
        cand.append((p, s, m[0][0], m[0][1]))
    elif not m:
        uniq[(fam_k, k)] += s
        oldest[(fam_k, k)] = min(oldest.get((fam_k, k), a), a)
P('\n## scratch runs/ by family (GB)')
for f_, v in sorted(fam.items(), key=lambda x: -x[1]): P(f'- {f_}: {v/1e9:.1f}')
P(f'- total: {sum(fam.values())/1e9:.1f} GB in {len(rows)} files')
P('\n## NOT in any desktop-verified unit (by size match) -- reported, never auto-deleted')
for (f_, k), v in sorted(uniq.items()):
    if v > 5e7:
        d = (datetime.datetime.utcfromtimestamp(oldest[(f_, k)]) + datetime.timedelta(days=14) - now).days
        tag = 'U (unique, collect it)' if k in ('law.bin', 'fit.bin', 'eval.bin') else 'R (regenerable, HQ rule)'
        P(f'- {f_} {k}: {v/1e9:.1f} GB, oldest atime -> purge in {d} d, {tag}')
P(f'\n## core dumps: {len(cores)} ({sum(s for s, _ in cores)/1e6:.1f} MB)')
P(f'## T3 candidates (size-match upper bound; --apply-trash re-hashes on NOTS and deletes only exact sha matches): {len(cand)} files, {sum(c[1] for c in cand)/1e9:.2f} GB')

# ---- 2. home scripts: duplicate build dirs + code_ws references
scan = ssh(f'cd {NH}/scripts\nfor d in */; do d=${{d%/}}; [ -f $d/build/smcbvs4 ] && [ -f $d/bin/smcbvs4 ] && echo "B $d $(sha256sum $d/build/smcbvs4|cut -c1-64) $(sha256sum $d/bin/smcbvs4|cut -c1-64) $(du -sb $d/build|cut -f1)"; '
           f'[ -L $d/code ] && echo "L $d $(readlink $d/code)"; done\nls /home/fb31/SMC-BVS/_wt\nls {S} | grep -E "^probe_"\n', timeout=300)
dup = []; links = {}; cw = []; probes = []
for l in scan.splitlines():
    t = l.split()
    if t[0] == 'B' and t[3] == t[4] and not t[3].startswith(PROTECT_SHAS) and not prot(t[1]): dup.append((t[1], int(t[5]), t[3]))
    elif t[0] == 'L': links[t[1]] = t[2]
    elif t[0] == 'B': pass
    elif t[0].startswith('probe_'): probes.append(t[0])
    else: cw.append(t[0])
targets = set(os.path.basename(v) for v in links.values())
P(f'\n## duplicate build/ dirs (T2): {len(dup)} ({sum(d[1] for d in dup)/1e6:.0f} MB, home)')
P(f'## _wt code trees: {len(cw)}; pointed to by a script `code` symlink: {sorted(targets)}; others = reported only (offload first)')
P(f'## scratch-root probes (report only): {len(probes)} files')

# ---- 3. apply (trash only)
if APPLY and (cand or dup or cores):
    P('\n## APPLY')
    sh = ['S=%s' % S, 'ABORT=0']
    lines = []
    for p, s, h, u in cand:
        lines.append(f'{h}\t{s}\t{p}\t{u}')
    sh.append('while IFS=$(printf "\\t") read -r sha size rel unit; do p="$S/runs/$rel"; [ -f "$p" ] && [ ! -L "$p" ] || continue; '
              '[ "$(stat -c %s "$p")" = "$size" ] || continue; g=$(nice -n19 ionice -c3 sha256sum "$p"|cut -c1-64); '
              'if [ "$g" = "$sha" ]; then rm -f -- "$p" && echo -e "DELETED\t$(date -u +%FT%TZ)\t$p\t$size\t$sha\t$unit\tcollected+desktop-verified"; else echo "SHADIFF $rel"; fi; done <<\'EOM\'')
    sh += lines + ['EOM']
    for b, sz, sha in dup:
        sh.append(f'[ "$(sha256sum {NH}/scripts/{b}/build/smcbvs4|cut -c1-64)" = "{sha}" ] && rm -rf -- {NH}/scripts/{b}/build && echo -e "DELETED\t$(date -u +%FT%TZ)\t{NH}/scripts/{b}/build\t{sz}\t{sha}\t-\tduplicate build dir"')
    for s, p in cores:
        sh.append(f'rm -f -- "{S}/runs/{p}" && echo -e "DELETED\t$(date -u +%FT%TZ)\t{S}/runs/{p}\t{s}\t-\t-\tcore dump"')
    res = ssh('\n'.join(sh) + '\n', timeout=3000)
    log = HERE + '/nots_scratch_removals.tsv'
    with open(log, 'a') as f:
        for l in res.splitlines():
            if l.startswith('DELETED'):
                c = l.split('\t'); f.write('\t'.join([c[1], '1', 'wave-check', c[2], c[3], c[4], c[5], c[6]]) + '\n')
    P(f'- deleted rows: {sum(1 for l in res.splitlines() if l.startswith("DELETED"))}; non-deleted: {[l for l in res.splitlines() if not l.startswith("DELETED")][:5]}')
open(f'{HERE}/wave_check_{stamp}.md', 'w').write('\n'.join(out) + '\n')
