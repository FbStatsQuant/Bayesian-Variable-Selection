"""Run with Python 3.10+ and a private built jrssb_draft directory as sole argument.
Requires main.aux, main.log, main.synctex.gz and pdftotext -bbox-layout main.pdf bbox.html.
Only writes ../USAGE_MAP_NOW.md. Source-specific checks target the Phase 1B baseline.
"""
import bisect
import collections
import gzip
import re
import subprocess
import sys
from pathlib import Path
from xml.etree import ElementTree as ET

OUT = Path(__file__).resolve().parents[1]
ROOT = OUT.parents[3]
D = ROOT / "Manuscript/jrssb_draft"
BUILD = Path(sys.argv[1])
REMOTE = "origin/theory/p1b-cor2g"

def git(*args):
    return subprocess.check_output(["git", "-C", str(ROOT), *args]).decode("utf8")

# Resolve the concurrently updated branch just once, so both A4 files use one commit.
remote_commit = git("rev-parse", REMOTE).strip()
files = {p.stem: p for p in sorted(D.rglob("*.tex"))}
a0 = ["A0_preliminaries", "A0a_setting", "A0b_notation", "A0t_tools", "A0c_tools",
      "A0e_design", "A0i_cited_proofs"]
t1, t2 = "A1_thm1", "A2_thm2"
targets = a0 + [t1, t2]
group = {f: ("A0" if f in a0 else dict(A1="T1", A2="T2", A3="T3", A4="C2G",
         A5="C3", A6="T4", A7="T5").get(f[:2], "MAIN")) for f in files}
def clean(s):
    return re.sub(r"(?<!\\)%[^\n]*", "", s).splitlines()
src = {f: clean(p.read_text("utf8")) for f,p in files.items()}

def groups(s):
    out, depth = [], 0
    for i,c in enumerate(s):
        if c == "{" and (i == 0 or s[i-1] != "\\"):
            if not depth: start = i+1
            depth += 1
        elif c == "}" and (i == 0 or s[i-1] != "\\"):
            depth -= 1
            if not depth: out.append(s[start:i])
    return out

aux = {}
for line in (BUILD / "main.aux").read_text("utf8").splitlines():
    if line.startswith(r"\newlabel{"):
        g = groups(line)
        if len(g) >= 2:
            fields = groups(g[1])
            if len(fields) >= 4: aux[g[0]] = fields

def number(k):
    val = aux[k][0]
    m = re.fullmatch(r"\\ref\s*\*\{([^}]+)\}",val)
    return number(m[1]) if m else val.strip("{}")

labs = {}
for f in targets:
    assert (BUILD/"appendix"/files[f].name).read_bytes() == files[f].read_bytes(), f
    for n,s in enumerate(src[f],1):
        for k in re.findall(r"\\label\{([^}]+)\}",s):
            assert k not in labs and k in aux,k
            labs[k] = (f,n)

# Physical source extents, using horizontal records only, excluding header/footer.
pos = collections.defaultdict(lambda: collections.defaultdict(list))
tags = {}
boxes = []
with gzip.open(BUILD/"main.synctex.gz","rt",encoding="utf8") as stream:
    for line in stream:
        if line.startswith("Input:"):
            _, tag, path = line.rstrip().split(":",2)
            tags[tag] = Path(path.replace("\\","/")).stem
        elif re.match(r"^\{\d+",line): page = int(line[1:]); boxes.clear()
        elif m := re.match(r"^[\[(](\d+),",line): boxes.append(m[1])
        elif line.startswith((")","]")): boxes.pop()
        elif m := re.match(r"^x(\d+),(\d+):(-?\d+),(-?\d+)",line):
            f, y = tags[m[1]], int(m[4])/65536
            if f in targets and boxes and boxes[-1]==m[1] and 74 <= y <= 726:
                pos[f,int(m[2])][page].append(y)

def extent(f,spans):
    pages = collections.defaultdict(list)
    for a,b in spans:
        for n in range(a,b+1):
            for p,ys in pos[f,n].items(): pages[p].extend(ys)
    return pages, sum(min(1,(max(ys)-min(ys)+12)/650.43) for ys in pages.values())
def pg(pages):
    runs=[]
    for page in sorted(pages):
        if runs and runs[-1][1]+1==page: runs[-1][1]=page
        else: runs.append([page,page])
    return ", ".join(str(a) if a==b else f"{a}–{b}" for a,b in runs) or "—"

# The PDF heading supplies the additive page budget, including whitespace to the next heading.
# Some versions of pdftotext emit XML 1.0 control characters in ligatures.
xml = re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", "", (BUILD/"bbox.html").read_text("utf8"))
page_nodes = ET.fromstring(xml).findall(".//{*}page")
heads = {}
for p,node in enumerate(page_nodes,1):
    for w in node.findall(".//{*}word"):
        if abs(float(w.get("xMin"))-72) < .1 and re.fullmatch(r"A\.[1-4](?:\.\d+)?\.",w.text or ""):
            heads.setdefault(w.text[:-1],p+(float(w.get("yMin"))-72)/648)
def heading_key(k):
    return aux[k][3].split(".")[0] in {"subsection","subsubsection"}
headkeys = [k for k in labs if heading_key(k)]
hnums = [number(k) for k in headkeys] + ["A.4"]
assert all(n in heads for n in hnums)
def budget(k):
    n = number(k)
    i=hnums.index(n)
    after=next((v for v in hnums[i+1:] if v.count(".") <= n.count(".")),None)
    return heads[after]-heads[n]

# Identify labelled object boundaries, independent of neighbouring text.
spans = {}
kinds = {}
units = {}  # congruence classes for two labels on one lemma
primary = {}
for f in targets:
    lines=src[f]
    stack=[]; envs=[]
    for i,s in enumerate(lines,1):
        for m in re.finditer(r"\\(begin|end)\{(lemma|definition|proposition|remarkA|proof|table|equation)\}",s):
            typ=m[2]
            if m[1]=="begin": stack.append((typ,i))
            else:
                t,a=stack.pop(); assert t==typ
                envs.append((a,i,t))
    assert not stack
    envs.sort()
    fs=[k for k,(ff,n) in labs.items() if ff==f]
    for k in fs:
        _,n=labs[k]; s=lines[n-1]; anc=aux[k][3].split(".")[0]
        if heading_key(k):
            deeper=lambda j: j!=k and labs[j][1]>n and heading_key(j) and number(j).count(".")<=number(k).count(".")
            a,b=n,next((labs[j][1]-1 for j in fs if deeper(j)),len(lines))
            typ="section"
        elif anc=="paragraph*":
            a,b,typ=n,next((i-1 for i in range(n+1,len(lines)+1) if r"\paragraph{" in lines[i-1]),len(lines)),"paragraph"
        elif anc in {"lemma","proposition","definition","remarkA","table","equation"}:
            a,b,typ=next(e for e in envs if e[2]==anc and e[0]<=n<=e[1])
        elif anc=="AMS":
            a=next(i for i in range(n,0,-1) if r"\[" in lines[i-1])
            b=next(i for i in range(n,len(lines)+1) if r"\]" in lines[i-1])
            typ="equation"
        elif k in {"A2:snr","A2:superset","A2:signal","A2:assemble","A2:M"}:
            # Proof anchors mark a particular argument, narrower than the enclosing proof.
            bounds={"A2:snr":(73,78),"A2:superset":(281,293),"A2:signal":(324,328),
                    "A2:assemble":(346,355),"A2:M":(425,431)}
            a,b=bounds[k]; typ="proof anchor"
        else: raise ValueError((k,anc))
        spans[k]=[(a,b)]; kinds[k]=typ
        if typ in {"lemma","proposition","definition","remarkA"}:
            pk=primary.setdefault((f,a),k)
            units[k]=pk
            for pa,pb,pt in envs:
                if pt!="proof" or pa<=b: continue
                gap="\n".join(lines[b:pa-1]).strip()
                named=re.search(r"\\begin\{proof\}\[Proof of .*?\\ref\{([^}]+)\}",lines[pa-1])
                if (not gap and not named) or (named and named[1]==k):
                    spans[k].append((pa,pb))
                if not named and not gap: break
        else: units[k]=k
    for k in fs:
        if len(spans[k])==1 and k=="lem:B-hell":
            assert False, "proof attachment"
# Merge unlabelled setups for purpose of following citations only.
support={k:list(v) for k,v in spans.items()}
support["lem:B-scale"].append((30,41))
support["lem:B-des"].append((6,26))
for k in ("A0t:condlaw","A0t:ridgefit","A0t:det","A0t:mix"):
    support[k].append((114,117))
support["A2:scalar"].append((290,294))
support["A2:sampvar"].append((290,294))
support["A2:isometry"].append((290,294))
support["lem:B-aux-core"].append((89,118))
support["prop:B-contract"].append((340,352))
support["A2:FD"].append((108,129))

ref=re.compile(r"\\(?:ref|eqref|[cC]ref|autoref|pageref)\*?\s*\{([^}]+)\}")
part=r"\((?:[a-z]|\d+|[ivx]+|[A-Z](?:\$\^\+\$)?)\)"
items=re.compile(r"^[~\s]*(?:(?:items?|parts?|clauses?)\s*[~\s]*)?("+part+r"(?:(?:[~\s]*(?:,|--|–|and|to)[~\s]*)+"+part+r")*)",re.I)
prefix=re.compile(r"(?:items?|parts?|clauses?)\s*[~\s]*("+part+r"(?:(?:[~\s]*(?:,|--|–|and|to)[~\s]*)+"+part+r")*)[~\s]+of[~\s]+(?:Lemma|Proposition|Definition)[~\s]*$",re.I)
def tidy(s):
    return re.sub(r"[\s~]+"," ",s.replace("$^+$","+")).strip()
class Hit(tuple):
    __slots__=()
    def __new__(cls,k,n,q="",how="ref"): return super().__new__(cls,(k,n,q,how))
def scan(f,lines):
    txt="\n".join(lines)
    ends=[m.start() for m in re.finditer("\n",txt)]
    matches=list(ref.finditer(txt)); hits=[]
    for i,m in enumerate(matches):
        line=bisect.bisect_left(ends,m.start())+1
        pre=prefix.search(txt[max(0,m.start()-120):m.start()])
        post=items.match(txt[m.end():m.end()+120])
        q=tidy((pre or post)[1]) if pre or post else ""
        if post:
            nested=re.match(part,txt[m.end()+post.end():])
            if nested:q+=tidy(nested[0])
        for k in (x.strip() for x in m[1].split(",")):
            if k in labs: hits.append(Hit(k,line,q,"alias" if m[0].startswith(r"\ref*") else "ref"))
        if i==0: continue
        prev=matches[i-1]; x,y=prev[1],m[1]
        if x in labs and y in labs and re.fullmatch(r"[\s~]*[-–]{1,3}[\s~]*",txt[prev.end():m.start()]):
            if labs[x][0]==labs[y][0] and kinds[x]==kinds[y]:
                for k,(ff,p) in labs.items():
                    if ff==labs[x][0] and kinds[k]==kinds[x] and labs[x][1]<p<labs[y][1]:
                        hits.append(Hit(k,line,"","range"))
    # Named working-proof imports in printed T3 TODOs. The working-proof numbers
    # are a different counter (in particular, old A.6 = current A.11).
    if f=="A3_thm3":
        for i,s in enumerate(lines,1):
            if m:=re.search(r"THM2 Part A, Lemma A\.(\d+)",s):
                k,q={"1":("A2:slab","square identity"),"2":("A2:closedform",""),
                     "4":("A2:smoother","(a),(b),(c),(e)"),"6":("A2:summaries","(1),(2)")}[m[1]]
                hits.append(Hit(k,i,q,"prose"))
    # Pronouns with an unambiguous labelled antecedent, and a clause reference
    # separated from its list by an inline formula in both versions of A4.
    for i,s in enumerate(lines,1):
        if f=="A4_cor2g_part1":
            if "its items (i), (iii)" in s:
                q="(i),(iii),(iv),(v)" if "(iv), (v)" in lines[i] else "(i),(iii),(v)"
                hits.append(Hit("lem:B-des",i,q,"prose"))
            if "the events" in s and r"\ref{lem:B-des}" in s:
                hits.append(Hit("lem:B-des",i,"design events","prose"))
        if f==t1:
            for phrase,k,q in [("By its parts","lem:B-scale","(d),(f)"),("By part~(e)","lem:B-scale","(e)"),
                               ("give the condition of~(P)","lem:B-des","(P)"),
                               ("By (P$^+$)","lem:B-des","(P+)")]:
                if phrase in s:hits.append(Hit(k,i,q,"prose"))
        if f=="A0t_tools" and "The identity is~(a). By~(b)" in s:
            hits.append(Hit("A2:smoother",i,"(a),(b)","prose"))
            hits.append(Hit("A2:smoother",i+1,"(c)","prose"))
        if f=="A0c_tools" and "items 1, 2 and 3 of Lemma" in s:
            hits.append(Hit("A2:summaries",i,"(1),(2),(3)","prose"))
    return sorted(set(hits),key=lambda h:(h[1],h[0],h[2],h[3]))

hits={f:scan(f,s) for f,s in src.items()}
pod=dict.fromkeys(("A2:slab A2:closedform A0t:condlaw A0t:ridgefit A0t:weights A2:summaries A2:chisq lem:B-scale").split(),"whole")
pod.update({"A2:smoother":"(a)–(e)","A2:weights":"(a),(c)","A2:scalar":"(iv)",
            "lem:B-des":"events, (i)–(v)","lem:B-hell":"(a)"})

# Dependency graph with proof units (both statement and proof; crosswalks are directional).
# Navigation and index text are recorded in the direct inventory. A reference to a heading
# does not itself cite every assertion in that section.
graph=collections.defaultdict(set)
def covers(sp,n): return any(a<=n<=b for a,b in sp)
for k,(f,n) in labs.items():
    u=units[k]
    if kinds[k]=="section": continue
    if kinds[k]=="table" or k=="A2:partA": continue
    for lab,line,_,how in hits[f]:
        if covers(support[k],line) and how!="alias":
            graph[u].add(units[lab])
    # The outer lemma owns nested displays; reaching any such display reaches its proof too.
    if kinds[k] in {"lemma","definition","proposition","remarkA"}:
        for other,(ff,p) in labs.items():
            if f==ff and covers(spans[k],p) and kinds[other] in {"equation","proof anchor"}:
                graph[u].add(units[other]); graph[units[other]].add(u)

def closure(todo):
    seen=set(); todo=list(todo)
    while todo:
        u=todo.pop()
        if u not in seen:
            seen.add(u); todo.extend(graph[u]-seen)
    return seen

roots=["T1","T2","T3","C2G","C3","T4","T5","MAIN"]
def result_roots(g, keep_plan):
    return {units[k] for f in files if group[f]==g for k,n,q,h in hits[f]
            if h!="alias" and (keep_plan or not (f==t2 and 20<=n<=23))
            and (labs[k][0] in a0 or group[labs[k][0]]!=g)}
reach={g:closure(result_roots(g,False)) for g in roots}
raw_t2=closure(result_roots("T2",True))
def owners(k): return [g for g in roots if units[k] in reach[g]]
def category(k):
    o=set(owners(k))
    later=o&set(roots[2:-1])
    t=o&{"T1","T2"}
    if later:return "Later + T1/T2" if t else "Later only"
    if t=={"T1","T2"}:return "Both"
    if t:return next(iter(t))+" only"
    return "MAIN only" if o else "UNUSED"
mat=[k for k,(f,n) in labs.items() if f in a0 and units[k]==k and kinds[k] in {"lemma","definition","proposition","remarkA"}]
def codes(xs):
    return ", ".join(f"\x60{x}\x60" for x in xs) or "—"
def rows(header):
    return [header,"|"+"|".join("---" for _ in range(header.count("|")-1))+"|"]

out=["# Current usage of §§A.1–A.3","",f"Manuscript at \x60{git('rev-parse','--short=12','HEAD').strip()}\x60. "
     f"The private pdfLaTeX/BibTeX build has **{len(page_nodes)} pages**. The final additional pdfLaTeX pass confirmed stable cross-references. "
     "Source lines are inclusive. All appendix filenames below have the suffix \x60.tex\x60.","","## Page budget","",
     "A heading-to-heading budget uses the top of the printed heading and a 648 bp text area. It includes intervening whitespace and deferred floats. "
     "Endpoints share pages. The file inventory also gives the pages where the source actually prints. "
     "Three notation tables float into the tools subsection. Their measured extents are reassigned to the notation file in the last column. "
     "The allocation leaves float separation space with the surrounding text.",""]
out+=rows("| Section | First–last PDF page | Heading-to-heading pages |")
for k in ("app:prelim","app:thm1","app:thm2"):
    start=heads[number(k)]
    out.append(f"| §{number(k)} | {int(start)}–{int(start+budget(k))} | {budget(k):.2f} |")
out += [f"| **Combined** | **{int(heads['A.1'])}–{int(heads['A.4'])}** | **{heads['A.4']-heads['A.1']:.2f}** |",""]
out+=rows("| File | Source lines | Source prints on pp. | Allocated pages |")
floats=sum(extent(a0[2],spans[f"tab:B-not-{i}"])[1] for i in (2,3,4))
for f in targets:
    k=next(k for k in labs if labs[k][0]==f and heading_key(k))
    size=budget(k)
    if f==a0[0]:size=heads["A.1.1"]-heads["A.1"]
    if f==a0[2]:size+=floats
    if f==a0[3]:size-=floats
    pages,_=extent(f,[(labs[k][1],len(src[f]))])
    out.append(f"| \x60{f}.tex\x60 | 1–{len(src[f])} | {pg(pages)} | {size:.2f} |")

out+=["","## Closure of the shared tools","",
      "The counting unit here is a numbered §A.1 mathematical result. The two labels on Lemma A.22 (design events) share one node. "
      "The ledger below also reports reachability for every heading, table and display. Start from citations in each result file and follow citations in the cited statement, its proof and its attached setup. "
      "Entering a displayed equation within a lemma reaches its enclosing proof. Crosswalks lead to their source lemmas. Cited §A.2/§A.3 results can lead back to §A.1. "
      "Section headings, the notation tables and the labelled algebra paragraph are navigation endpoints. A table or roadmap entry alone does not establish that its listed lemmas are used. "
      "Section references do not recursively import an entire proof. The filtered closure excludes the range catalogue in the plan at A2_thm2 lines 20–23 and the self-indexing title at A0t line 113. "
      "The direct ledger retains both. UNUSED means no external root reaches the label under this rule. Definitions and conventions may still be used by writing their symbols.",""]
out+=rows("| Reached from | Distinct results | Labels |")
for c in ["T1 only","T2 only","Both","Later + T1/T2","Later only","MAIN only","UNUSED"]:
    ks=[k for k in mat if category(k)==c]
    out.append(f"| {c} | {len(ks)} | {codes(ks)} |")
out+=["","Including the §A.3 plan’s broad citation ranges also puts these numbered results in the T2 closure: "+
      codes(k for k in mat if units[k] in raw_t2-reach["T2"])+".",
      "",f"**{len(mat)} distinct numbered results**. The MAIN column is independent of theorem ownership. The detailed ledger gives each later result by name. "
      "For all §A.1 label keys, including structural labels and aliases, the keys reached from no root are "+
      codes(k for k in labs if labs[k][0] in a0 and not owners(k))+".","",
      "T4 and T5 have zero direct hits on the 98 labels inventoried here. A7 cites the main selection theorem and A6 results under their own labels. "
      "The two UNUSED lemma names are crosswalks. Their targets, A2:scalar and A0t:mix, have live users. "
      "Reaching a multi-part lemma follows the proof as a whole. The direct-site qualifiers below give finer evidence for individual clauses.","",
      "## Pod 1 branch comparison","",
      f"Compared both A4 files as printed here with \x60git show {REMOTE}:…\x60 at \x60{remote_commit[:12]}\x60. "
      "Pod 1’s as-stated contract is marked separately in the label ledger, including inputs reached through the old crosswalk labels.",""]
cfs=[f for f in files if group[f]=="C2G"]
new={f:scan(f,clean(git("show",remote_commit+":"+files[f].relative_to(ROOT).as_posix()))) for f in cfs}
def cset(hitlist):
    return {k for k,_,_,_ in hitlist if labs[k][0] in a0}
out+=rows("| File | Adds §A.1 label | Drops §A.1 label |")
for f in cfs+["Both A4 files"]:
    fs=cfs if f not in files else [f]
    old=set.union(*(cset(hits[x]) for x in fs)); nxt=set.union(*(cset(new[x]) for x in fs))
    out.append(f"| {f} | {codes(sorted(nxt-old))} | {codes(sorted(old-nxt))} |")
out+=["","The next table preserves line locations and explicit item qualifiers on both sides, including repeated citations to the same result.",""]
out+=rows("| A4 file | §A.1 label | Current line and clause | Pod 1 line and clause |")
def citations(hs,k):
    return ", ".join(str(n)+(f" {q}" if q else "")+(f" [{h}]" if h!="ref" else "") for lab,n,q,h in hs if lab==k) or "—"
for f in cfs:
    for k in sorted(cset(hits[f]) | cset(new[f])):
        out.append(f"| {f} | \x60{k}\x60 | {citations(hits[f],k)} | {citations(new[f],k)} |")
out+=["","In Part I’s design-event paragraph the explicit application of (iv) disappears from the list following Lemma B-des. "
      "The paragraph still discusses the energy conclusion. Pod 1’s stated preservation list covers the events and (i)–(v). "
      "Part I also cites §A.2’s ridge lemma in the current tree. Its sites appear in the A1 ledger below."]
out+=["","## Label and source ledger","",
      "Each row includes the defining line, printed number, measured source block, approximate pages, direct users and closure. "
      "Direct users include same-file references, roadmap prose and notation-table entries. The labels \x60[range]\x60, \x60[alias]\x60 and \x60[prose]\x60 mark an implied range member, a printed-number alias definition and a named working-proof import. "
      "Parentheses identify explicit item references at the cited site. A bare line cites the parent result. "
      "For headings the size is the unadjusted heading budget. For other items it is the vertical extent of the source on each printed page, "
      "plus one line of height per page (SyncTeX). A lemma includes its proof, a display includes its own lines only, and a proof anchor includes its local argument. Nested rows overlap.","",
      "T1, T2, T3, C2G, C3, T4 and T5 denote the appendix results in A1 through A7 in that order. A0 denotes an internal §A.1 reference. "
      "MAIN includes the sections and Appendix B. File stems and line numbers identify every site. A dash denotes an empty set.",""]
for f in targets:
    out+=["### "+f+".tex",""]
    out+=rows("| Label @ line | Printed | Block lines | PDF pp. | ≈pages | Direct users (file @ line) | Closure roots (§A.1) | Pod 1 as stated |")
    for k,(ff,n) in labs.items():
        if f!=ff:continue
        pages,size=extent(f,spans[k])
        if heading_key(k): size=budget(k); start=heads[number(k)]; pp=pg(range(int(start),int(start+size)+1))
        else:pp=pg(pages) if pages else aux[k][1]
        users=[f"**{group[j]}** {j} @ {citations(hits[j],k)}" for j in files if any(h[0]==k for h in hits[j])]
        blocks=" + ".join(str(a) if a==b else f"{a}–{b}" for a,b in spans[k])
        if k=="app:prelim":blocks+=" + A0 inputs"
        kind={"remarkA":"remark","section":"§"}.get(kinds[k],kinds[k])
        out.append(f"| \x60{k}\x60 @ {n} | {kind} {number(k)} | {blocks} | {pp} | {size:.2f} | "+
                   ("<br>".join(users) or "—")+" | "+(", ".join(owners(k)) or "UNUSED" if f in a0 else "·")+" | "+pod.get(k,"same lemma as lem:B-des" if k=="prop:B-conc" else "—")+" |")
    out.append("")
assert set(pod)<=set(labs)
(OUT/"USAGE_MAP_NOW.md").write_bytes(("\n".join(out).rstrip()+"\n").encode())
print(f"{len(labs)} labels; {len(mat)} mathematical items; unused:", [k for k in mat if category(k)=="UNUSED"])

