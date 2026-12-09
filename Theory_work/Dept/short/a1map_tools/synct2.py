import gzip,re,json,collections,os
B=os.path.join(os.environ.get('A1MAP_WORK', os.path.dirname(os.path.abspath(__file__))), 'build')
inputs={}
pos={}  # (file,line) -> [minpage,minv,maxpage,maxv]
page=None
rec=re.compile(r'^[\(hxkg\$](\d+),(\d+):(-?\d+),(-?\d+)')   # vbox records '[' excluded: they span whole pages
vmax=0
with gzip.open(os.path.join(B,'main.synctex.gz'),'rt',encoding='utf8',errors='replace') as f:
    for L in f:
        if L.startswith('Input:'):
            _,tag,path=L.rstrip('\n').split(':',2); inputs[tag]=os.path.basename(path)
        elif L.startswith('{'):
            try: page=int(L[1:])
            except: pass
        else:
            m=rec.match(L)
            if m and page is not None:
                fn=inputs.get(m.group(1),'?'); ln=int(m.group(2)); v=int(m.group(4))
                if v>vmax: vmax=v
                if v < 74*65536 or v > 730*65536: continue   # page-level boxes (v=0) and the footer
                k=f'{fn}:{ln}'
                d=pos.setdefault(k,{})
                p=d.get(page)
                if p is None: d[page]=[v,v]
                else: p[0]=min(p[0],v); p[1]=max(p[1],v)
json.dump({'vmax':vmax,'pos':pos},open(os.path.join(B,'linepos.json'),'w'))
print('vmax',vmax,len(pos))
