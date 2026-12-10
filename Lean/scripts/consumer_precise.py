#!/usr/bin/env python3
"""SMC Lean P1B-THM12: precise live-consumer scan for deleted declarations (evidence for CONSUMER_EVIDENCE.md §2).

Usage (from the repo root, after `git fetch origin`):
  python Lean/scripts/consumer_precise.py <before-ref> <after-ref>     e.g.  c95875ee0 0452d4495

Deleted = declarations listed by `lean_length.py --ref <before> --decls` and not by `--ref <after> --decls`.
For every live branch below, every Lean file that differs from the branch's merge-base with origin/main (outside the
files this pod owns) is scanned with comments stripped. A QUALIFIED use counts when it is a suffix of a deleted
qualified name; a bare use counts unless the file defines its own declaration with that bare name (names of at most
4 characters are ignored as bare uses: they are local variables in practice). Prints the candidate hits per branch.
"""
import csv, subprocess, re, io, collections, sys, os
HERE=os.path.dirname(os.path.abspath(__file__))
def decls(ref):
    out=subprocess.run([sys.executable,os.path.join(HERE,'lean_length.py'),'--ref',ref,'--decls'],capture_output=True,text=True,encoding='utf-8',errors='replace').stdout
    d={}
    for r in csv.reader(io.StringIO(out),delimiter='	'):
        if len(r)>=4 and r[0]!='module': d[r[3]]=(r[0],r[2],r[5] if len(r)>5 else '')
    return d
b,a=decls(sys.argv[1]),decls(sys.argv[2])
deleted=sorted(set(b)-set(a)); added=sorted(set(a)-set(b))
print("deleted decls:",len(deleted),"code lines:",sum(int(b[n][2] or 0) for n in deleted),"| added:",len(added), added[:8])
print(dict(collections.Counter(b[n][0] for n in deleted)))
def git(*a):
    return subprocess.run(['git',*a],capture_output=True,text=True,encoding='utf-8',errors='replace').stdout
own=('Lean/SmcBvs/Dist/','Lean/SmcBvs/ThmD/','Lean/SmcBvs/ThmS/','Lean/SmcBvs/Frame/','Lean/SmcBvs/Design/B2.lean','Lean/SmcBvs/Design/BR.lean')
live=['thm4','cor3','cand-cor3','thm5','p1b-cor2g','p1b-thm3-cor2','fix-main-cor2g','cand-thm3']
bare={}
for q in deleted: bare.setdefault(q.split('.')[-1],[]).append(q)
out=[]
out.append("origin/main %s: consumers on main are tested by the full library build (check.sh), not by grep." % git('rev-parse','--short=12','origin/main').strip())
for br in live:
    ref='origin/lean/'+br
    sha=git('rev-parse','--short=12',ref).strip()
    if not sha: continue
    mb=git('merge-base','origin/main',ref).strip()
    files=[f for f in git('diff','--name-only',mb,ref,'--','Lean/SmcBvs','Lean/SmcBvs.lean').split('\n') if f.endswith('.lean') and not f.startswith(own)]
    hits=set()
    for f in files:
        txt=git('show',ref+':'+f)
        if not txt: continue
        code=re.sub(r'/-.*?-/','',txt,flags=re.S)
        code='\n'.join(re.sub(r'--.*$','',l) for l in code.split('\n'))
        localbare={d.split('.')[-1] for d in re.findall(r"^\s*(?:private |protected |noncomputable |@\[[^\]]*\]\s*)*(?:theorem|lemma|def|abbrev|structure|instance|inductive)\s+([A-Za-z_][\w\.']*)",code,flags=re.M)}
        for m in re.finditer(r"(?<![\w'.])((?:[A-Za-z_][\w']*\.)*)([A-Za-z_][\w']*)(?![\w'])",code):
            pre,nm=m.group(1),m.group(2)
            if nm not in bare: continue
            used=pre+nm
            for q in bare[nm]:
                if pre:
                    if q.endswith('.'+used): hits.add((f,used,q,'QUALIFIED'))
                elif nm not in localbare and len(nm)>4:
                    hits.add((f,used,q,'bare'))
    out.append("%s %s (merge-base %s): %d branch-specific Lean files outside pod-owned paths; candidate hits: %d" % (ref,sha,mb[:12],len(files),len(hits)))
    for h in sorted(hits)[:60]: out.append("    "+" | ".join(h))
print('\n'.join(out))
