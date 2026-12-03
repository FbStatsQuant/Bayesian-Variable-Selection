from pathlib import Path
from collections import Counter
import csv, json, re, hashlib
E=Path('/home/fb31/Bayesian-Variable-Selection/_local/engineering')
runs=E/'runs/S1S2'
reports=E/'reports/S1S2'
methods='smcbvs asi susie scad bas_mc3 lasso_cv'.split()
def table(path,names,rows):
    with open(path,'w') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(names); w.writerows(rows)
def indices(v):
    return set(v if isinstance(v,list) else [] if v is None else [v])
import sys
refresh='asi' in sys.argv
if refresh: methods=['asi']
rows=[]
for m in methods:
    for f in sorted((runs/m).glob('S[12]_*/rep_*.json')):
        d=json.loads(f.read_bytes())
        s,t=indices(d.get('selected')),indices(d.get('support'))
        ok=d.get('status')=='ok'
        rows.append((m,f.parent.name,int(f.stem[4:]),str(d.get('status')).split(':')[0].splitlines()[0],d.get('data_md5'),int(s==t and ok),len(s&t) if ok else 0,len(s-t) if ok else 0,len(t-s) if ok else d.get('s0'),d.get('runtime_sec'),d.get('wall_sec_harness'),d.get('diag_sec'),d.get('host'),int(f.with_suffix('.rds').exists())))
table('asi_refresh_json.tsv' if refresh else 'census_json.tsv','method setting rep status md5 exact tp fp fn rt wall diag host rds'.split(),rows)
seen={}
raw=0
for f in sorted((runs/'_logs/sacct').glob('*.tsv')):
    for a in csv.DictReader(f.open(),delimiter='\t'):
        raw+=1
        key=a['JobID'],a['task']
        if key not in seen or int(a['CPUTimeRAW'] or 0)>=int(seen[key]['CPUTimeRAW'] or 0):
            seen[key]=a
print('sacct raw and distinct',raw,len(seen))
table('census_sacct.tsv', ['JobID','task','JobName','Partition','State','CPUTimeRAW','ElapsedRaw','MaxRSS','CPU_model'],([a.get(k) for k in ['JobID','task','JobName','Partition','State','CPUTimeRAW','ElapsedRaw','MaxRSS','CPU_model']] for a in seen.values()))
# Catalog all supporting text/tables, excluding the entire performance project and authoring scripts.
inventory=[]
base=list((E/'logs').rglob('*'))+list((runs/'_logs').rglob('*'))
for f in reports.iterdir():
    if f.name in ['perf','scripts']:continue
    base.extend(f.rglob('*') if f.is_dir() else [f])
for f in sorted(base):
    if not f.is_file() or f.suffix in ['.png','.py','.R']:continue
    b=f.read_bytes()
    lines=b.decode(errors='replace').splitlines()
    verdict=[l for l in lines if 'VERDICT:' in l]
    bill=[l for l in lines if '-- billed CPU-h,' in l]
    issues=[l for l in lines if re.search(r'oom.kill|out_of_memory|time limit|killed again|refused|VERDICT: STOP|CANCELLED|OOM at',l,re.I)]
    inventory.append([str(f.relative_to(E)),len(lines),len(b),hashlib.sha256(b).hexdigest(),len(issues),issues[-1][:220] if issues else '',verdict[-1][:220] if verdict else '',bill[-1][:220] if bill else ''])
table('supporting_sources.tsv','path lines bytes sha256 issue_lines last_issue last_verdict last_billing'.split(),inventory)
