"""Size of the old text of each unit and of the new unit: lines, words, characters (comment lines excluded).
Run from the repo root:  python Theory_work/Dept/short/c2g/tex/count.py"""
def cnt(lines):
    t = ''.join(l for l in lines if not l.lstrip().startswith('%'))
    return len(lines), len(t.split()), len(t)
P1 = open('Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex', encoding='utf-8').readlines()
P2 = open('Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex', encoding='utf-8').readlines()
old = {'c2g_s0': P1[10:136] + P1[156:171], 'c2g_s1': P1[172:390], 'c2g_s2': P1[391:631] + P1[136:156],
       'c2g_s3': P1[632:961], 'c2g_p2a': P2[5:322], 'c2g_p2b': P2[324:427], 'c2g_rem': P2[428:731]}
budget = {'c2g_s0': 0.75, 'c2g_s1': 0.80, 'c2g_s2': 0.88, 'c2g_s3': 0.78, 'c2g_p2a': 0.72, 'c2g_p2b': 0.84, 'c2g_rem': 0.55}
to = [0, 0, 0]; tn = [0, 0, 0]
for u, o in old.items():
    try:
        n = open(f'Theory_work/Dept/short/c2g/tex/{u}.tex', encoding='utf-8').readlines()
    except FileNotFoundError:
        n = []
    a = cnt(o); b = cnt(n)
    for i in range(3):
        to[i] += a[i]; tn[i] += b[i]
    print(f"{u:8s} old {a[0]:4d} l {a[1]:5d} w {a[2]:6d} c | new {b[0]:4d} l {b[1]:5d} w {b[2]:6d} c | "
          f"ratio {b[2]/a[2]:.2f} | budget {budget[u]:.2f} = {int(budget[u]*a[2]):6d} c")
print('TOTAL old', to, 'new', tn, f"ratio {tn[2]/to[2]:.2f}")
