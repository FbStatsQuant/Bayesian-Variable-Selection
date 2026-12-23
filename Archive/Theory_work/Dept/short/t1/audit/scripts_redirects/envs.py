r"""List theorem-like environments and \paragraph / \subsubsection blocks of the given tex files with line ranges.
Output JSON: envs.json = list of {file, kind, title, label, start, end, proof_start, proof_end}
Usage: python -I envs.py <repo-root> <out.json> file1 file2 ...   (files relative to Manuscript/jrssb_draft)"""
import re, sys, json, os
root, out = sys.argv[1], sys.argv[2]
files = sys.argv[3:]
ENV = r"(lemma|proposition|remark|remarkA|definition|theorem|corollary|corollaryx)"
res = []
for f in files:
    lines = open(os.path.join(root, "Manuscript", "jrssb_draft", f), encoding="utf-8").read().split("\n")
    n = len(lines)
    def code(i):
        return re.sub(r"(?<!\\)%.*$", "", lines[i])
    i = 0
    items = []
    while i < n:
        c = code(i)
        m = re.search(r"\\begin\{" + ENV + r"\}(\[(.*)\])?", c)
        if m:
            kind = m.group(1)
            title = m.group(3) or ""
            # title may continue on later lines if bracket not closed
            if m.group(2) is None and re.search(r"\\begin\{" + ENV + r"\}\[", c):
                j = i
                buf = c
                while "]" not in buf[buf.index("["):] and j + 1 < n:
                    j += 1
                    buf += code(j)
                title = buf[buf.index("[") + 1:buf.rindex("]")] if "]" in buf else buf
            # find end
            j = i
            while j < n and not re.search(r"\\end\{" + kind + r"\}", code(j)):
                j += 1
            lab = None
            for k in range(i, min(j + 1, i + 6)):
                lm = re.search(r"\\label\{([^}]*)\}", code(k))
                if lm:
                    lab = lm.group(1)
                    break
            # proof right after
            ps = pe = None
            k = j + 1
            while k < n and code(k).strip() == "":
                k += 1
            if k < n and re.search(r"\\begin\{proof\}", code(k)):
                ps = k + 1
                e = k
                while e < n and not re.search(r"\\end\{proof\}", code(e)):
                    e += 1
                pe = e + 1
            items.append(dict(file=f, kind=kind, title=title, label=lab, start=i + 1, end=j + 1, proof_start=ps, proof_end=pe))
            i = (pe if pe else j + 1)
            continue
        m = re.search(r"\\(paragraph|subsubsection|subsection|section)\*?\{", c)
        if m:
            # title = balanced braces
            s = c[m.end():]
            depth = 1
            t = ""
            for ch in s:
                if ch == "{":
                    depth += 1
                elif ch == "}":
                    depth -= 1
                    if depth == 0:
                        break
                t += ch
            lab = None
            for k in range(i, min(i + 3, n)):
                lm = re.search(r"\\label\{([^}]*)\}", code(k))
                if lm:
                    lab = lm.group(1)
                    break
            items.append(dict(file=f, kind=m.group(1), title=t, label=lab, start=i + 1, end=None, proof_start=None, proof_end=None))
        i += 1
    # paragraph/section ends: next paragraph/section start - 1 (but environments inside are skipped by construction? no: use next item of kind in heading set)
    heads = [k for k, it in enumerate(items) if it["kind"] in ("paragraph", "subsubsection", "subsection", "section")]
    for a, k in enumerate(heads):
        nxt = None
        for k2 in range(k + 1, len(items)):
            if items[k2]["kind"] in ("paragraph", "subsubsection", "subsection", "section"):
                nxt = items[k2]["start"] - 1
                break
        items[k]["end"] = nxt if nxt else n
    res.extend(items)
json.dump(res, open(out, "w"), indent=1)
for it in res:
    print(it["file"].split("/")[-1], it["kind"], it["start"], it["end"], it["proof_start"], it["proof_end"], it["label"], "|", it["title"][:70])
