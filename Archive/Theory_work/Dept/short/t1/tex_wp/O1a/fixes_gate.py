"""Gate fixes to the O1a unit (lead, 2026-12-09): CHECK_F3.md section "O1a" (O1a-F1, F2, F3) and
audit/ASTRA_O1a_review.md (findings 1-5).  Each pair must match exactly once.  Run once: python fixes_gate.py"""
import io, pathlib, sys
here = pathlib.Path(__file__).resolve().parent

FIX = {
"T1_contraction.tex": [
 # O1a-F1: the two readings of m_n(t)
 (r"""$G_t:=\{p_{\mathrm{ret}}\ge2\}\cap(\mathrm E;\mathsf B)\cap(\mathrm C;\mathsf B')\cap(\mathrm{ND};c_D,m_n(t))$. Then""",
  r"""$G_t:=\{p_{\mathrm{ret}}\ge2\}\cap(\mathrm E;\mathsf B)\cap(\mathrm C;\mathsf B')\cap(\mathrm{ND};c_D,m_n(t))$, where (C),
(ND) and this $m_n(t)$ are those of the retained design, as in the setting. Then"""),
 # O1a-F2: retention by the definition of E_1
 (r"""On $\mathcal E_{\rm des}(q)$ every column is
retained (Lemma~\ref{lem:B-des}(i)), so $p_{\mathrm{ret}}=p$""",
  r"""On $\mathcal E_1\supseteq\mathcal E_{\rm des}(q)$ every column is
retained, because $\hat s_j^2\ge\Var(x_j)/2>0$ for every $j$; so $p_{\mathrm{ret}}=p$"""),
 # O1a-F3 (required) and Astra finding 1: scope of the second-moment claim
 (r"""The
inequality on supports of size at most $\min\{p,\sz+m_n(t)\}$, as here, or at most $2s+j_t\ge2\sz+j_t$, as the formal
proof assumes, therefore covers every support the proof uses; the inequality itself needs only finite second moments.""",
  r"""Thus
the window $\min\{p,\sz+m_n(t)\}$ of the proposition covers every support used here. The formal proof takes $s\ge\sz$
and assumes the same inequality on its good design set for supports of size at most $2s+j_t$,
$j_t=\lceil32t/\log n\rceil$, which also covers every support used. Finite second moments of the coordinates make the
population integral finite; positive variances enter only in deducing the inequality from $\mathcal E_2(q)$."""),
],
"T1_thm1.tex": [
 # Astra finding 5: partial retention is covered by the remainder
 (r"""with the same centre $s_0$; a design that has lost columns is dealt with inside the proposition
($\abs S>s_0+x$ implies $\abs S>s_0^{\rm ret}+x$). Also""",
  r"""with the same centre $s_0$. Any design that loses a column belongs to
$\mathcal E_1^c\subseteq\mathcal E_{\rm des}(q_n(M))^c$ and is covered by the remainder. Also"""),
],
"O1a.notes.md": [
 # Astra finding 1 (notes)
 (r"""   The remark also says the inequality itself needs only finite second moments (Lean's `MemLp … 2`).""",
  r"""   Finite coordinate second moments (`MemLp … 2`) give integrability of the square. On the good design set,
   `dist1_good` separately assumes the displayed empirical bound."""),
 # Astra finding 2
 (r"""4. **Lean.** Per Astra CPA finding 4: the Lean contraction lemma's hypotheses gain the finite-variance assumption and the
   $q$-condition, its remainder gains $\mathcal E_{\rm des}(q)^c$, and its caller supplies $q=q_n(M)$; the transfer chain
   leaves Theorem 1's import closure. Not sized here.""",
  r"""4. **Lean.** At `9a4379c2`, `dist1_good` assumes finite coordinate second moments and the raw inequality on $G$ for
   supports through $2s+j_t$. Its remainder charges designs outside $G$. The caller obtains the inequality from the
   design window. See Section 6b for the paper's corresponding window. The direct transfer import in `Dist1.lean` at
   this revision has been removed at `84d9bdd7`."""),
 # Astra finding 3
 (r"""No other file of the draft (sections, other appendices, supplement) cites them; in `tex_wp/` only the old
`T1_contraction.tex` and `T1_alt_E2.tex` do. So **all three keys leave the bibliography** once A0i's transfer lemma
and the introduction sentence at A0i l.9–10 go. That sentence ("… and, in Lemma B-aux-transfer, Sauer's lemma and a
deviation inequality of Vapnik–Chervonenkis type") is outside both of my files; whoever owns the A0i introduction must
drop it. `lem:B-aux-transfer` is cited only in A0i and `A1_thm1.tex` (both replaced).""",
  r"""Only the checked `tex_wp/T1_contraction.tex` cites these keys in the working-notation TeX files. For manuscript
integration, replace the A0i contraction block beginning at line 402 and the old A1 theorem proof. Revise both A0i
introductory passages at lines 8–10 and 14–16 and update the event list at `A0b_notation.tex` line 122. The three
bibliography entries then have no remaining TeX citation. (Line numbers of the pre-port files. After the port of
2026-12-09 the transfer lemma lives in `A1_thm1.tex`; the integration of O1a replaces it there and updates the
contraction rows of `A0b_notation.tex`.)"""),
 # Astra finding 4: line references (to the file as reviewed, commit 83934cd5)
 (r"""| 109–126 pointwise bound (transfer) | 73–92 |""", r"""| 109–126 pointwise bound (transfer) | 73–90 |"""),
 (r"""| 128–133 bound on the good event | 94–100 |""", r"""| 128–133 bound on the good event | 92–98 |"""),
 (r"""| 135–139 probability bound | 102–105 |""", r"""| 135–139 probability bound | 100–105 |"""),
 (r"""the proof uses exactly this inequality (l.84–85);""", r"""the proof uses exactly this inequality (l.81–82);"""),
 (r"""## 4. The new pointwise paragraph (`O1a/T1_contraction.tex` 73–92), step by step""",
  r"""## 4. The new pointwise paragraph (`O1a/T1_contraction.tex` 73–90), step by step"""),
],
}

bad = 0
out = {}
for name, pairs in FIX.items():
    f = here / name
    s = io.open(f, encoding="utf-8", newline="").read()
    crlf = "\r\n" in s
    s = s.replace("\r\n", "\n")
    for old, new in pairs:
        c = s.count(old)
        if c != 1:
            bad += 1
            print("MISMATCH (%d matches) in %s: %s" % (c, name, old[:70].replace("\n", " ")))
            continue
        s = s.replace(old, new)
    out[f] = s.replace("\n", "\r\n") if crlf else s
if bad:
    sys.exit(1)
for f, s in out.items():
    io.open(f, "w", encoding="utf-8", newline="").write(s)
    print("ok", f.name, len(FIX[f.name]), "fixes")
