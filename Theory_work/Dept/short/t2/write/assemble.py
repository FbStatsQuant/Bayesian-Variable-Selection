"""Assemble THM2_SHORT.md from its parts. Run from the repository root:
    python Theory_work/Dept/short/t2/write/assemble.py
Parts: write/HEAD.md; sections 1-2 verbatim from the signed THM2.md; write/PART_AB.md and write/PART_CD.md between the
markers given below; write/TAIL.md. Prints line counts per part of section 4.
"""
import io, os, re, sys

ROOT = 'Theory_work/Dept'
SIGNED = os.path.join(ROOT, 't2', 'THM2.md')
W = os.path.join(ROOT, 'short', 't2', 'write')
OUT = os.path.join(ROOT, 'short', 't2', 'THM2_SHORT.md')


def read(p):
    return io.open(p, encoding='utf-8').read().replace('\r\n', '\n')


def cut(text, start_pat, end_pat=None):
    """Return text from the first line matching start_pat up to (not including) the first later line matching end_pat."""
    lines = text.split('\n')
    i = next(k for k, l in enumerate(lines) if re.match(start_pat, l))
    if end_pat is None:
        return '\n'.join(lines[i:]).rstrip('\n') + '\n'
    j = next(k for k in range(i + 1, len(lines)) if re.match(end_pat, lines[k]))
    return '\n'.join(lines[i:j]).rstrip('\n') + '\n'


signed = read(SIGNED)
sec12 = cut(signed, r'^## 1\. The signed statement', r'^## 3\. Organisation of the proof')
# verbatim check of sections 1-2
assert sec12 in signed

ab_all = read(os.path.join(W, 'PART_AB.md'))
cd_all = read(os.path.join(W, 'PART_CD.md'))
END = sys.argv[1] if len(sys.argv) > 1 else r'^## Deliverable'
ab = cut(ab_all, r'^## 3\. Organisation of the proof', END)
cd = cut(cd_all, r'^### Part C', END)

parts = [read(os.path.join(W, 'HEAD.md')), sec12, '\n', ab, '\n', cd, '\n', read(os.path.join(W, 'TAIL.md'))]
out = ''.join(parts)
io.open(OUT, 'w', encoding='utf-8', newline='\n').write(out)


def count(text, start_pat, end_pat):
    lines = text.split('\n')
    i = next(k for k, l in enumerate(lines) if re.match(start_pat, l))
    j = next((k for k in range(i + 1, len(lines)) if re.match(end_pat, lines[k])), len(lines))
    raw = j - i
    nonblank = sum(1 for l in lines[i:j] if l.strip())
    chars = sum(len(l) for l in lines[i:j])
    return raw, nonblank, chars


full = out
for name, a, b in [('section 4 preamble', r'^## 4\. Proof', r'^### Part A'), ('Part A', r'^### Part A', r'^### Part B'),
                   ('Part B', r'^### Part B', r'^### Part C'), ('Part C', r'^### Part C', r'^### Part D'),
                   ('Part D', r'^### Part D', r'^## 5\.'), ('section 4 total', r'^## 4\. Proof', r'^## 5\.')]:
    try:
        print('%-20s raw %4d  nonblank %4d  chars %6d' % ((name,) + count(full, a, b)))
    except StopIteration:
        print('%-20s (marker not found)' % name)
for name, a, b in [('SIGNED preamble', r'^## 4\. Proof', r'^### Part A'), ('SIGNED Part A', r'^### Part A', r'^### Part B'),
                   ('SIGNED Part B', r'^### Part B', r'^### Part C'), ('SIGNED Part C', r'^### Part C', r'^### Part D'),
                   ('SIGNED Part D', r'^### Part D', r'^## 5\.'), ('SIGNED section 4', r'^## 4\. Proof', r'^## 5\.')]:
    print('%-20s raw %4d  nonblank %4d  chars %6d' % ((name,) + count(signed, a, b)))
print('wrote', OUT, len(out.split('\n')), 'lines')
