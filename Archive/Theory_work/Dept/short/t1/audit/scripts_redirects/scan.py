"""Scan all tex under Manuscript/jrssb_draft: label definitions and \ref-type references.
Writes scan.json: {"defs": {label: [[file,line],...]}, "refs": {label: [[file,line,cmd,text],...]}}
Handles \label{x}, \AfourLab{x}{..} (label A4:x), and \ref/\eqref/\pageref/\autoref/\cref/\Cref/\nameref with
comma-separated lists. Comment lines (leading %) are skipped for references but flagged.
Usage: python -I scan.py <repo-root>
"""
import re, sys, json, os, glob

root = sys.argv[1]
base = os.path.join(root, "Manuscript", "jrssb_draft")
files = sorted(glob.glob(os.path.join(base, "**", "*.tex"), recursive=True))
label_re = re.compile(r"\\label\{([^}]*)\}")
afour_re = re.compile(r"\\AfourLab\{([^}]*)\}")
ref_re = re.compile(r"\\(ref|eqref|pageref|autoref|cref|Cref|nameref|vref)\*?\{([^}]*)\}")
defs, refs = {}, {}
for f in files:
    rel = os.path.relpath(f, base).replace("\\", "/")
    with open(f, encoding="utf-8") as fh:
        lines = fh.read().split("\n")
    for i, line in enumerate(lines, 1):
        # strip comments (unescaped %)
        code = re.sub(r"(?<!\\)%.*$", "", line)
        commented = code.strip() == "" and line.strip().startswith("%")
        for m in label_re.finditer(code):
            defs.setdefault(m.group(1), []).append([rel, i])
        for m in afour_re.finditer(code):
            defs.setdefault("A4:" + m.group(1), []).append([rel, i])
        for m in ref_re.finditer(code):
            for lab in [x.strip() for x in m.group(2).split(",")]:
                refs.setdefault(lab, []).append([rel, i, m.group(1), line.strip()])
        # references inside comments (kept separately)
        if "%" in line:
            cm = re.search(r"(?<!\\)%(.*)$", line)
            if cm:
                for m in ref_re.finditer(cm.group(1)):
                    for lab in [x.strip() for x in m.group(2).split(",")]:
                        refs.setdefault(lab, []).append([rel, i, "COMMENT:" + m.group(1), line.strip()])
json.dump({"defs": defs, "refs": refs}, open(os.path.join(os.path.dirname(__file__), "scan.json"), "w"), indent=0)
print(len(files), "files;", len(defs), "labels;", sum(len(v) for v in refs.values()), "refs")
dup = {k: v for k, v in defs.items() if len(v) > 1}
print("duplicate labels:", dup)
undefined = sorted(k for k in refs if k not in defs)
print("refs to undefined labels:", undefined)
