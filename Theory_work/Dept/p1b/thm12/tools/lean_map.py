"""Rebuild ../LEAN_MAP.md from the working tree, the verified handoff and the two short tags."""
import collections
import hashlib
from pathlib import Path
import re
import runpy
import subprocess
import sys

OUT = Path(__file__).resolve().parents[1]
ROOT = OUT.parents[3]
L = ROOT/"Lean"
H = L/"tasks/SHORT/HANDOFF_MAP.md"
api = runpy.run_path(str(L/"scripts/lean_length.py"))
lib = api["Library"](api["Source"]())
decl = api["decls"](lib)
D = {}
for m,n,kind,full,total,code,refs in decl:
    f=m.removeprefix("SmcBvs.").replace(".","/")+".lean"
    D[f,n]=(full.removeprefix("SmcBvs."),code)
handoff = {}
for l in H.read_text("utf8").splitlines():
    if not l.startswith("| "): continue
    cells=l.strip("|").strip().split(" | ",2)
    if len(cells)<3: continue
    name,ds,_=cells
    pairs=[]
    for d,f,n in re.findall(r"\x60([^\x60]+)\x60 ([\w/]+\.lean):(\d+)",ds):
        key=f,int(n)
        assert key in D and (D[key][0]==d or D[key][0].endswith("."+d) or
                             D[key][0].split(".")[-1]==d.split(".")[-1]), (key,d,D.get(key))
        pairs.append(key)
    handoff[name]=pairs

def git(*args):
    return subprocess.check_output(["git","-C",str(ROOT),*args])
def short(ref):
    return git("rev-parse","--short=12",ref).decode().strip()
def keys(prefix):
    matches=[p for name,p in handoff.items() if name.startswith(prefix)]
    assert len(matches)==1,(prefix,len(matches))
    return matches[0]

def lookup(f,ns):
    f+=".lean"
    out=[]
    for name in ns.split():
        matches=[k for k,(d,c) in D.items() if k[0]==f and (d==name or d.endswith("."+name))]
        assert len(matches)==1,(f,name,matches)
        out.extend(matches)
    return out
def source(spec):
    if not spec: return []
    result=[]
    for p in spec.split(";"):
        if "/" in p and ":" in p:
            f,ns=p.split(":")
            result.extend(lookup(f,ns))
        else:result.extend(keys(p))
    return list(dict.fromkeys(result))
def formatdecl(pairs):
    byfile=collections.defaultdict(list)
    for f,n in pairs:
        d,c=D[f,n]
        byfile[f].append(f"\x60{d}\x60 L{n} ({c})")
    return "<br>".join(f"\x60{f}\x60 — "+", ".join(ds) for f,ds in byfile.items()) or "—"
def hdr(*cols):
    return ["| "+" | ".join(cols)+" |","|"+"|".join("---" for _ in cols)+"|"]
a,b=[set.union(*(lib.main_closure(n) for n in group)) for group in api["THEOREMS"].values()]
c=lib.closure("SmcBvs.Cor2G.Proof")
req="ThmD ThmS Dist Design Probability LinAlg Hellinger Posterior Prior Scale Size".split()
def modulegroup(m): return m.split(".")[1]
mods={m for m in lib.text if m.startswith("SmcBvs.")}
reqmods={m for m in mods if modulegroup(m) in req}
def sums(s):
    return f"{lib.total(s)[0]:,} / {lib.total(s)[1]:,}"
def tu(s):
    return f"{len(s)} files, {sums(s)}"
out=["# Paper-to-Lean map for Theorems 1 and 2","",
     f"The six signed mains reach **{len(a|b)} Lean files**. Thm 1 alone accounts for **{sums(a-b)}** raw/code lines, "
     f"Thm 2 alone for **{sums(b-a)}**, and their intersection for **{sums(a&b)}**. "
     "Cor 2G is an independent import overlay. A line can belong to its closure and either theorem.","",
     f"Lean source tree \x60{short('HEAD:Lean/SmcBvs')}\x60. Tags \x60lean-thm1-short\x60 ({short('lean-thm1-short^{}')}) and "
     f"\x60lean-thm2-short\x60 ({short('lean-thm2-short^{}')}) agree on the two proofs. Since those tags, the working tree added the Cor2G directory "
     "and changed one documentation line in each of ThmD/Companion, ThmS/Proof and ThmS/Statement. "
     "The proof declarations, source line numbers and line totals for the two theorems agree with the tags.","",
     "## Statement locks","",
     "The guard is \x60Lean/scripts/statement_guard.sh\x60. Its strict files are \x60lean-toolchain\x60, \x60lakefile.toml\x60, "
     "\x60lake-manifest.json\x60, \x60SmcBvs/ThmD/Statement.lean\x60 and \x60SmcBvs/ThmS/Statement.lean\x60 under \x60Lean/\x60. "
     "The six locked theorem headers live in \x60ThmD/Proof.lean\x60 and \x60ThmS/Proof.lean\x60. "
     "The definitions in their elaborated types are covered as well. Baselines are \x60Lean/tasks/SHORT/guard/{BASELINE_INFO,files.sha256,headers.txt,elab.txt}\x60. "
     "Definition hosts listed in files.sha256 include Assumptions/Basic, Design/B2, Hellinger/Basic, LinAlg/LambdaMin, Model/Data, Model/Truth, "
     "Posterior/Basic, Prior/ModelPrior, Prior/Slab and ThmD/Companion.",""]
strict=[]
for l in (L/"tasks/SHORT/guard/files.sha256").read_text("utf8").splitlines():
    h,f,policy=l.split()
    if policy=="strict" and hashlib.sha256(git("show",f"HEAD:Lean/{f}")).hexdigest()!=h:strict.append(f)
out += ["Stored strict hashes compared with LF Git blobs at this snapshot. Differing strict files: "+
        (", ".join(f"\x60{f}\x60" for f in strict) or "none")+". "
        "The ThmS statement edit updates a paper label in a doc comment. The guard checks the entire file. "
        "The two \x60Lean/verify/THM{1,2}_SHORT_FABLE.md\x60 reports record the short-tag verification. This inventory did not rebuild Lean or rerun the elaborated guard.","",
        "## Import budgets","",
        "Each cell gives raw / code lines. The repository counter removes blank lines and nested comments for code lines. "
        "The proof roots are \x60SmcBvs.ThmD.Proof\x60, \x60SmcBvs.ThmS.Proof\x60 and \x60SmcBvs.Cor2G.Proof\x60. "
        "Each closure follows transitive project imports once per file. It excludes Mathlib, build outputs and archives. "
        "File reachability does not measure which declarations a theorem uses.",""]
out+=hdr("Directory under SmcBvs","All","Thm 1 only","Thm 2 only","Both","Neither theorem","Cor 2G overlay")
def budget(label,s):
    return "| "+label+" | "+" | ".join(sums(x) for x in (s,s&(a-b),s&(b-a),s&a&b,s-(a|b),s&c))+" |"
for g in req:out.append(budget(g,{m for m in mods if modulegroup(m)==g}))
out.append(budget("**Requested directories**",reqmods))
for g in ("Model","Assumptions","Cor2G"):
    out.append(budget(g,{m for m in mods if modulegroup(m)==g}))
out.append(budget("**All project directories**",mods))
out+=["",f"Thm 1 total: {tu(a)}. Thm 2 total: {tu(b)}. The union is {tu(a|b)}. "
      f"Cor 2G reaches {tu(c)}, including {tu(c&reqmods)} from the requested directories. "
      "The standalone aggregate import file \x60Lean/SmcBvs.lean\x60 is outside these directories.","",
      "## Paper blocks and their declarations","",
      "Paths in these tables are relative to \x60Lean/SmcBvs/\x60. L is the declaration’s current source line, followed by its code-line count in parentheses. "
      "Each row identifies declarations carrying that paper argument. A declaration can serve several rows. "
      "The mappings use the verified short handoff and the live declaration inventory. Paper lines refer to the current appendix files, "
      "so old working-proof numbers such as B.5 are unnecessary for locating a result.",""]
def sect(h):
    out.extend(["### "+h,""]+hdr("Paper lines and block","Lean file, declaration, line (code lines)","Correspondence"))
def row(label,spec="",note=""):
    out.append(f"| {label} | {formatdecl(source(spec))} | {note or 'Direct counterpart.'} |")

sect("§A.1 · Setting, notation and shared tools")
row("A0_preliminaries 27–42 · section guide","","Section guide and inputs.")
row("A0a 7–30 · truth, law, support, standardised effects","Model/Truth:TruthSeq trueMean rowLaw iidLaw S0 zeta beff")
row("A0a 31–56 · posterior, fitted density, summaries and rates","Posterior/Basic:postProb betaOrig sigma2Orig fittedMean;ThmS/Statement:postModel pip IsHPM mpm rN;Hellinger/Basic:phi hellinger dH epsN")
row("A0a 57–68 · windows, exceptional data","ThmD/Companion:SubGaussianAt NoNearCollinearityAt;ThmS/Statement:nWindow;Model/Data:Exceptional")
row("A0b 3–121 · notation tables 9–12","Model/Data:Data retained pret Xstd ystd;Prior/ModelPrior:wPrior varpi modelPrior;LinAlg/SpectralCore:Hmat Dfac Msmooth Qscore;Design/B2:E1 E2 mcut","Index of definitions. The detailed rows below locate the associated lemmas.")
row("A0b 122–156 and A0t 6–20 · three scales, domain, thresholds, standing notation","Posterior/Basic:betaOrig sigma2Orig;Model/Data:sy dcol Exceptional;ThmS/Statement:nWindow;Design/B2:qwin")
row("A0t 22–41 · A2:slab, completed square","A.1 slab;LinAlg/SpectralCore:J_eq_Qscore_add")
row("A0t 42–63 · A2:closedform, prior normalisation","A.2 closed;A.2 (end)","Lean takes the finite model weights directly.")
row("A0t 64–77 · A2:invariance","A.3 invariance;Model/Data:Xstd","Response reduction is explicit. Design standardisation is built into the data definition.")
row("A0t 78–112 · A2:smoother (a)–(e)","A.4(a);A.4(b);A.4(c);A.4(d);A.4(e)","The literal resolvent helper was removed. The determinant comparison uses rank-one updates (R3).")
row("A0t 113–143 · A0t:condlaw, both scales","Posterior/ClosedForm:inner_u cond_law_integral igMeasure;Dist/LemmaX/CondLaw:slabG_mul_likG_eq cond_theta;Dist/LemmaX/P1Aux:twoB_Qc","Integral and per-model forms of the Gaussian and inverse-gamma calculations.")
row("A0t 144–156 · A0t:ridgefit","LinAlg/SpectralCore:Qscore_eq_dot Qscore_ge_proj one_sub_Msmooth_le_of_lambdaMin")
row("A0t 157–180 · A0t:det","LinAlg/SpectralCore:Msmooth_symm Qscore_eq_dot;LinAlg/SpectralDet:Dfac_eq_prod;ThmS/FD/Under:signal_lower","Related spectral identities and the projected-signal application of (b). No standalone match located for the full inverse/determinant/ones-vector identity in (a).")
row("A0t 181–208 · A0t:mix","Dist/LemmaX/ContrastMarg:mgen inner_gen lintegral_mgen;Dist/LemmaX/P1:lemNum","Contrast marginal, unit integral and its expectation application.")
row("A0t 209–238 · A2:weights (a)–(d)","A.5(a);A.5(b);A.5(c);A.5(d)","Lean uses the Thm 1 cutoff at t = 0 (R4).")
row("A0t 239–254 · A0t:weights","Prior/Lemmas:qPrior_le_pow lem_prior_c_tail wPrior_ge lem_prior_d")
row("A0t 255–272 · A2:summaries (1)–(3)","A.6 summaries")
row("A0t 273–289 · A2:chisq (a),(b)","C.1(a);C.1(b);Probability/ChiSquare:laurentMassart_upper","Tail and truncated-moment forms.")
row("A0t 290–313 · A2:scalar (i)–(iv)","B.1 (i);B.1 (ii);B.1 (iii);B.1 (iv)")
row("A0t 314–332 · A2:sampvar","B.2 sample")
row("A0t 333–378 · A2:isometry","B.3 lower")
row("A0c 11–15 · lem:B-post","A.6 summaries","Crosswalk to A2:summaries.")
row("A0c 17–28 · lem:B-score","A.2 closed;A.4(d);A.4(e);A.3 invariance;Posterior/ClosedForm:cond_law_integral;LinAlg/SpectralCore:one_sub_Msmooth_le_of_lambdaMin","Crosswalk to the closed form, spectral, affine and conditional-law rows.")
row("A0c 30–93 · lem:B-scale (a)–(f)","T1.1 Scale")
row("A0c 95–155 · lem:B-hell","T1.6 Hellinger")
row("A0e 6–26 and 55–211 · lem:B-des = prop:B-conc","T1.3a;T1.3b;T1.3c","Variance, isometry, signal energy, Gram floors, window, determinant and ND conclusions.")
row("A0e 27–31 · lem:B-aux-subg","B.1 (i);B.1 (ii);B.1 (iii);B.1 (iv)","Crosswalk to A2:scalar.")
row("A0e 33–53 and 213–215 · lem:B-window and level M = 1","T1.2 Window")
row("A0i 10–14 · lem:B-aux-det","A.4(e);ThmS/FD/Under:signal_lower","Crosswalk to A0t:det (see limitation above) and A2:smoother(e).")
row("A0i 16–18 · lem:B-aux-chi","C.1(a);C.1(b)","Crosswalk to A2:chisq.")
row("A0i 20–23 · lem:B-aux-prior","A.5(a);Prior/Lemmas:wPrior_succ_mul","Crosswalk to weight ratios.")
row("A0i 25–28 · lem:B-aux-tail","Prior/Lemmas:qPrior_le_pow lem_prior_c_tail wPrior_ge lem_prior_e","Crosswalk to the weight sum, tail and superset count.")
row("A0i 30–32 · lem:B-aux-mix","Dist/LemmaX/ContrastMarg:mgen lintegral_mgen","Crosswalk to A0t:mix.")
out.append("")
sect("§A.2 · A1_thm1.tex")
row("10–38 · conventions and model","Model/Data:Exceptional;Posterior/Basic:postProb;Hellinger/Basic:dH;ThmD/Companion:SubGaussianAt NoNearCollinearityAt")
row("39–66 · fixed design, E/C/ND and cutoff","Dist/LemmaX/Core:Setting;Design/B2:mcut;Dist/LemmaX/Constants:Par")
row("67–87 · ridge quadratic forms","LinAlg/SpectralCore:McSmooth_one QcScore_eq_Jc_min McSmooth_posSemidef McSmooth_le_proj QcScore_mono_c QcScore_antitone_cols")
row("89–118 · constants, onset and sandwich","T1.4-C","Existential witnesses differ. The handoff records C_X at A = 1 as 10,344 on paper and 12,672 in Lean.")
row("119–145 · fixed-design lemma and proof setup","T1.4-stmt")
for i,(span,title) in enumerate([("146–161","signal and noise"),("162–199","noise event"),("200–227","models above m"),("228–272","intermediate sizes"),("273–295","small models losing signal"),("296–330","remaining models"),("331–336","conclusion")],1):
    row(f"{span} · core step {i}, {title}",f"T1.4-Step {i}",
        "Lean obtains the true-model denominator by a window integral. The paper uses the Gamma bound." if i==3 else "")
row("338–397 · contraction, constants, conditioning on the design","T1.7b;Dist/LemmaX:lemmaX")
row("398–410 · measurability and Fubini","T1.7a")
row("411–429 · pointwise transfer to the population","T1.5 Transfer;T1.6 Hellinger","Current paper and Lean both use the design isometry. The old standalone transfer lemma is absent.")
row("430–442 · posterior and probability bounds","T1.7b")
row("444–454 · second-moment remark","ThmD/E2Raw:E2_raw window_O1 supSize_le_qwin_O1;Dist/Dist1/Pointwise:dH_sq_good","These prove the inequality and its window on the chosen proof route. The alternate sufficient hypothesis is a paper remark.")
row("456–494 · constants, dependence and arithmetic","T1.8 Constants;T1.4-C")
for label,loc,s in [
    ("500–503 · step 0, window","61–92","T1.2 Window"),
    ("504–513 · step 1, affine reduction","93–120 and 179–245","T1.1 Scale"),
    ("514–521 · step 2, level","125–156","Dist/Dist1:dist1_good"),
    ("522–525 · step 3, bad event","157–178","Dist/Dist1:dist1_good"),
    ("526–537 · step 4, design","122–124 and 136–156","Design/BR:ldes_window"),
    ("538–570 · step 5, union and numerical absorption","247–267","ThmD/Numeric:exists_onset_design")]:
    row(label,"ThmD/Proof:thm_th_dist_window;"+s,"Inside ThmD/Proof.lean L"+loc+".")
row("572–583 · each clause alone","T1.9 Note","The named corollaries give the density projection. The size-only projection is event monotonicity.")
row("585–605 · uniqueness of the sparse triple","","Paper complement, outside the six locked mains.")
row("607–613 · almost-sure form","","Paper complement via Borel–Cantelli.")
row("615–628 · Corollary 2(i), candidate restriction","ThmD/Proof:thm_th_dist","Application after restriction in the paper. The short Lean release has no standalone proof of this corollary.")
out.append("")
sect("§A.3 · A2_thm2.tex")
row("3–30 · statement, constants and plan","Stmt Theorem 2;Stmt Corollary 1;Design/B2:Cq")
row("31–107 · A2:design (o),(i)","B.5 (o);B.5 (i)")
row("A2:design (ii), A2:snr at 73–78","B.5 (ii)","Lean uses the signal-energy event with M_E = 2κ̄ (R1). The paper’s SNR subargument is bypassed.")
row("A2:design (iii),(iv), identity B.1 and size check at 80–100","B.5 (iii);B.5 (iv);A.5(d)")
row("A2:design (vi), (vii)","B.5 (v)","The paper combines the coordinate and beta-min conclusions under (vi). There is no (v). Lean uses a measurable subset at integration and does not require the full (vii) assertion.")
row("108–140 · fixed-design assumptions, losses, proposition A2:FD","Part C setting;Theorem FD (statement)")
row("141–154 · contrast coordinates and C.1","contrast coordinates;Dist/LemmaX/Contrast:exists_contrastBasis")
row("155–173 · A2:sizetail, contrast marginals and C.2","ThmS/FD/SizeTail:sizeTail_msharp;Dist/LemmaX/ContrastMarg:mgen inner_gen lintegral_mgen")
row("174–177 · envelope C.3","Dist/LemmaX/P1:thmTa")
row("178–182 · scale event","ThmS/FD/SizeScale:SG_bad_le SG_imp","Lean uses exponential tails for this step (R2).")
row("183–185 · numerator","Dist/LemmaX/P1:lemNum")
row("186–195 · denominator C.4","ThmS/FD/SizeDen:den_sign den_win win_pt")
row("196–204 · size-tail assembly","ThmS/FD/SizeTail:prior_tail_msharp sizeTail_general sizeTail_msharp")
row("206–234 · G1–G4 and A2:goodprob","good event (G1);C.3 P")
row("236–264 · A2:ongood (a)–(d)","C.4 (a)")
row("266–299 · A2:supersums, including A2:superset","C.5 one;C.6 superset")
row("301–335 · A2:sagainst (a),(b), C.5 and A2:signal","C.7(a);C.7(b)","The fit, signal, noise and final ratio are split across declarations.")
row("337–342 · threshold","threshold n")
row("343–355 · A2:assemble, C.6 and C.7","C.9 underfit")
row("357–374 · the two losses, then expectations","proof of Theorem FD — pointwise;proof of Theorem FD — expectations","The two named expectations share a splitting lemma.")
row("378–394 · step 1, scale and losses","Step 1 unit")
row("395–410 · steps 2–3, design and conditional posterior","Step 2 design;Step 3 posterior")
row("411–424 · step 4, integration and D.1","Step 4 integration")
row("425–432 · (M), outer Markov to Oₚ","ThmS/Summaries:outer_markov;ThmS/Proof:markov_real exists_rate_index")
row("433–452 · steps 5–6, (a) and (b), PIP/HPM/MPM","Step 5 (a);ThmS/Proof:thm_th_select")
row("453–458 · step 7, Corollary 1","Step 7 Corollary")
row("460–486 · step 8, A2:ratelb","","Paper-only lower rate bound; outside the signed selection statement.")
row("487–491 · fixed PIP threshold","ThmS/Summaries:postProb_model_sub_le","Summary inequality is available. The explicit arbitrary-q guarantee is a paper complement.")
row("492–497 · probability and constant-dependence complements","ThmS/Proof:thm_th_select exists_rate_index cor_fixed_effects","These follow from the proof and the order of quantification.")
row("498–500 · elementary inputs","C.1(a);B.3 lower","Bibliographic inventory; the two local entry points are the chi-square tails and the net argument.")
out+=["","## Per-file import membership","",
      "One row per module in the eleven requested directories. C2G records transitive imports from the Cor 2G proof, even when it consumes only a small portion of a file. "
      "Files outside both theorem closures remain visible.",""]
out+=hdr("Module under Lean/SmcBvs","Raw","Code","Thm 1 / Thm 2","C2G")
for m in sorted(reqmods):
    owners=("Both" if m in a&b else "Thm 1 only" if m in a else "Thm 2 only" if m in b else "Neither")
    out.append(f"| \x60{m[7:].replace('.','/')}.lean\x60 | {lib.lines[m]} | {lib.code[m]} | {owners} | {'Yes' if m in c else '—'} |")
out+=["","Source cross-checks include \x60Lean/tasks/SHORT/HANDOFF_MAP.md\x60, \x60Lean/PAPER_DELTA{,_thm2}.md\x60, "
      "\x60Theory_work/Dept/short/{t1,t2}/LEAN_HANDOFF.md\x60 and \x60short/t2/check/LEAN_DECLS.md\x60. "
      "The last file refers to the original tag. The declaration lines and counts above come from the current sources using \x60Lean/scripts/lean_length.py\x60.",""]
(OUT/"LEAN_MAP.md").write_bytes("\n".join(out).encode())
print("Raw / code lines:",sums(a-b),sums(b-a),sums(a&b),"; requested directories:",sums(reqmods&a&b))

