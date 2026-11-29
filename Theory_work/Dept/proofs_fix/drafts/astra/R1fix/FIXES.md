# R1 fix drafts for T1, T4, T5, T6 and T9

Install the three TeX files in `tex/fragments/` and the revised script in `tex/`. Regenerate `paper_core.diff` from the final default (core-only) application after all seats’ revisions are integrated. All paper anchors below use c4255bef.

## T1 — B.2 introduction

Target: 05b_tools.tex, lines 5–7.
**OLD**

~~~tex
The results of this section hold for every data set; no probability enters. Items marked ``used as stated'' are
standard facts whose proofs are not reproduced; Section~\ref{sec:B-cited} lists them with the other results that the
proofs use without proof.
~~~

**NEW**

~~~tex
The results of this section hold for every data set; no probability enters.
~~~

New application entry (previously absent):

~~~python
 ('05b_tools.tex', 5, 7, 'replace', '05b_F1_intro.tex', None),
~~~

Verified that the first sentence is verbatim and no “used as stated” marker remains in the patched 05b.

## T4 — Application and instructions

Target: tex/apply_package.py. The exact old and new code for every changed hunk follows (− old, + new). The complete replacement is the sibling apply_package.py.

~~~diff
--- old/tex/apply_package.py
+++ new/tex/apply_package.py
@@ -5,12 +5,30 @@
   SECTIONS_DIR  a COPY of Docs/Writing/paper_smcbvs/sections at c4255bef (edited in place).
   --with-lock   also apply the two LOCK CHANGE proposals (F16, F17) to 03_theory.tex.
   --with-f5     also apply the F5 recommendation to 01_model.tex.
-Each edit names the target line range at c4255bef and checks that the old text is found exactly once.
+Before writing, verify each selected target against its SHA-256 at c4255bef and require the new
+05h file to be absent. Prepare all edits in memory using those verified inputs. For substring
+edits, also assert that the old text occurs exactly once within the indicated line range.
 Fragment bodies are the fragment files minus their leading '%' header (or up to a line '%%').
 """
-import pathlib, sys
+import hashlib
+import pathlib
+import sys
 HERE = pathlib.Path(__file__).resolve().parent
 FR = HERE / 'fragments'
+
+BASE_SHA256 = {
+    '01_model.tex': 'b73f43efd180e1bc6c37349f1d71a295da8d71246fae31459ba076c179d37c92',
+    '03_theory.tex': 'ac6860dd401b74d973156bd402bfc7217faecc46574cbc35a2992be2492e04ea',
+    '05_proofs.tex': 'ad4e0327cb9ca53c33466e4ac3d028e787ac25323433d32b3d8f303a990f6351',
+    '05a_notation.tex': '781498a7a47112c85a17f8b1576f207baf997658e61bd1611efe61f480231789',
+    '05b_tools.tex': 'c58e356da3bf69a9dab31b292dedb1dad0d44045c95729913c766d03829bfe2d',
+    '05c_cited.tex': '135d91192d903d8088034990739a39e6c97c42a6c70b7bbe3b7ab753a92ca237',
+    '05d_design.tex': 'd2ceed1b3cff08a3f5a63ef49f02af574bd93aa37a7d44df56e418a0e5f9665a',
+    '05e_proof_D.tex': 'd6b1a0c51795773b6202a9acc395ae27fed72a517cc215e95bcde6cc3c71bdd8',
+    '05f_proof_S.tex': '911b288346608f476ffb8e0340cfe8ff67c21f48ab11362c904f9accb1826f54',
+    '05g_proof_M.tex': 'd9b7b5ef0785e6543c6eba42cd48fc829f1138a6b81a4a186d44dfd02539bf40',
+}
+
 
 def body(name):
     lines = (FR / name).read_text().splitlines(True)
@@ -36,6 +54,7 @@
  ('05_proofs.tex', 26, 26, 'after',
   "\\IfFileExists{sections/05h_cited_proofs.tex}{\\input{sections/05h_cited_proofs}}{}\n", None),
  ('05a_notation.tex', 71, 71, 'replace', '05a_F2_notation_row.tex', None),
+ ('05b_tools.tex', 5, 7, 'replace', '05b_F1_intro.tex', None),
  ('05b_tools.tex', 97, 98, 'replace', '05b_B2c_score.tex', None),
  ('05b_tools.tex', 99, 99, 'replace', '05b_B2d_score.tex', None),
  ('05b_tools.tex', 105, 105, 'replace', '05b_B2f_score.tex', None),
@@ -54,6 +73,8 @@
  ('05d_design.tex', 191, 191, 'after', '05d_F2_csel_remark.tex', None),
  ('05d_design.tex', 225, 255, 'replace', '05d_F10_unif_proof.tex', None),
  ('05e_proof_D.tex', 13, 15, 'replace', '05e_F14_uniformity.tex', None),
+ ('05f_proof_S.tex', 105, 105, 'replace', '05f_F10_constants.tex',
+  "$K_\\varepsilon$ and $N^\\circ_{\\varepsilon/2}$ are existence constants.\n"),
  ('05g_proof_M.tex', 547, 547, 'after', '05g_F3_below_threshold.tex', None),
 ]
 LOCK = [
@@ -71,8 +92,22 @@
     byfile = {}
     for e in edits:
         byfile.setdefault(e[0], []).append(e)
+    new_section = sec / '05h_cited_proofs.tex'
+    if new_section.exists() or new_section.is_symlink():
+        sys.exit(f'{new_section}: expected absent at c4255bef')
+    inputs = {}
+    for f in byfile:
+        path = sec / f
+        if not path.is_file() or path.is_symlink():
+            sys.exit(f'{path}: expected a regular file at c4255bef')
+        data = path.read_bytes()
+        if hashlib.sha256(data).hexdigest() != BASE_SHA256[f]:
+            sys.exit(f'{path}: SHA-256 differs from c4255bef')
+        inputs[f] = data.decode('utf-8').splitlines(True)
+
+    outputs = {}
     for f, es in byfile.items():
-        lines = (sec / f).read_text().splitlines(True)
+        lines = inputs[f]
         for (_, a, b, mode, frag, old) in sorted(es, key=lambda e: (-e[2], -e[1])):
             new = body(frag) if frag.endswith('.tex') else frag
             if not new.endswith('\n') and old is None:
@@ -85,10 +120,11 @@
             else:
                 assert block.count(old) == 1, (f, a, b, old, block)
                 lines[a-1:b] = [block.replace(old, new)]
-        (sec / f).write_text(''.join(lines))
-        print('patched', f, len(es), 'edit(s)')
-    print('copy 05h_cited_proofs.tex into', sec)
-    (sec / '05h_cited_proofs.tex').write_text((HERE / '05h_cited_proofs.tex').read_text())
+        outputs[f] = ''.join(lines)
+    outputs[new_section.name] = (HERE / new_section.name).read_text(encoding='utf-8')
+    for filename, content in outputs.items():
+        (sec / filename).write_text(content, encoding='utf-8')
+        print('applied', filename)
 
 if __name__ == '__main__':
     main()
~~~

Verified all ten digests against the read-only checkout and its git blobs at c4255bef. On separate fresh copies, changing each target in turn or seeding an existing 05h caused the script to exit with every file byte-identical to its pre-run state. Tested all four flag combinations and a second application in each mode. F5 and LOCK modified only their selected optional sections. All required fragments and 05h are read before the first write.

Target: PROOFS_FIXES.md, “How to use this package”, lines 12–25 (application and bibliography bullets). Retain the subsequent compile record, section order and dependency notes, updating the build record after integration. The patch headers use a/Docs/Writing/... and b/Docs/Writing/..., so -p1 is relative to the Writing checkout root.

**OLD**

~~~markdown
- `tex/05h_cited_proofs.tex` is a **new file**. It is Section B.8, "Proofs of the results of Section B.3", and is
  input after 05g. It holds:
  - the auxiliary lemmas `lem:B-aux-*`;
  - the proofs of Propositions B.7, B.9, B.10, B.11, B.12 and B.13, in that order.
- `tex/fragments/*.tex` holds one fragment per edit. Each fragment has a header with
  `% TARGET: <file> l.<a>–<b> at c4255bef; ACTION: …`, `% SOURCE:` and `% NEW BIB:`.
- `tex/apply_package.py SECTIONS_COPY [--with-lock] [--with-f5]` applies every edit to a copy of `sections/`:
  - it checks each old text against c4255bef;
  - it copies `05h` into place;
  - it applies the LOCK CHANGE items (F16, F17) and the F5 Section-1 edit only with their flags.
- `tex/refs_additions.bib` holds four new entries to append to `refs.bib`. The DOIs were checked at doi.org on
  2026-11-28.
- `tex/paper_core.diff` is the unified diff of `sections/` for all non-LOCK, non-F5 edits plus the new 05h. A
  transcriber can read it instead of applying the fragments by hand.
~~~

**NEW**

~~~markdown
- **Primary route for the core edits.** From the root of a fresh Writing checkout at c4255bef (the directory containing `Docs/`), run `patch -p1 < paper_core.diff`, using the path to the supplied `tex/paper_core.diff` for the redirection. The patch applies the core section edits and creates `sections/05h_cited_proofs.tex` under `Docs/Writing/paper_smcbvs/`.
- **Checked alternative, including optional edits.** On a fresh copy of the base sections run `python3 tex/apply_package.py SECTIONS_COPY [--with-lock] [--with-f5]` from the package directory. Choose `--with-lock` for approved Section 3 changes F16 and F17 and `--with-f5` for the Section 1 column rename. The script checks the SHA-256 of every selected existing target against c4255bef and requires 05h to be absent before writing. Substring edits additionally check for a single occurrence in their target line range. Choose one application route per copy.
- **Bibliography for either route.** Append the four entries in `tex/refs_additions.bib` to the paper’s `refs.bib` once, then rebuild the bibliography and paper.
- **Reading individual edits.** Headers in `tex/fragments/` identify the target, base lines, source and any new bibliography entries. The new B.8 follows 05g and contains the auxiliary lemmas and the proofs of Propositions B.7, B.9, B.10, B.11, B.12 and B.13, in that order.
~~~

## T5 — Proof of lem:B-unif

Target: tex/fragments/05d_F10_unif_proof.tex, proof body; paper lines 225–255. The sibling fragment includes updated provenance.

**OLD**

~~~tex
\begin{proof}
Let $C_{\rm E}$ and $n_{\rm fd}$ be those of Lemma~\ref{lem:B-aux-fd} for $(\sz,A,\mathsf B,\varphi_0,g_0,c_{\rm bm})$,
and put $K_\eta:=C_{\rm E}/\eta$ and $N_\eta:=n_{\rm fd}$. Both depend only on $(\eta,\sz,A,\mathbf c)$. Let $n\ge N_\eta$.
Every member of $\mathcal X_n$ satisfies the hypotheses of Lemma~\ref{lem:B-aux-fd}(i) at this $n$, and every member of
$\mathcal X^{\rm BM}_n$ those of Lemma~\ref{lem:B-aux-fd}(ii). Since $\delta^{\rm inc}$ and $\delta^{\rm ex}$ are Borel and
nonnegative, Markov's inequality gives
$\P_e\{\delta^{\rm inc}>K_\eta r_n\}\le C_{\rm E}r_n/(K_\eta r_n)=\eta$ for every member of $\mathcal X_n$, and the same
bound for $\delta^{\rm ex}$ on $\mathcal X^{\rm BM}_n$. Take the supremum over each class.
\end{proof}
~~~

**NEW**

~~~tex
\begin{proof}
Apply Proposition~\ref{prop:B-fd}(a),(b) at level $\eta$ with its common $K_\eta,N_\eta$, which depend only on $(\eta,\sz,A,\mathbf c)$.
For $n\ge N_\eta$, each member of $\mathcal X_n$ satisfies the hypotheses of~(a), and each member of $\mathcal X_n^{\rm BM}$ those of~(b).
Taking the supremum of the respective tail probabilities over each class proves the bounds.
\end{proof}
~~~

Verified that 05c_F10_fd_thresholds.tex supplies simultaneous constants at each admissible design, and that the tuple in the B.4 definition is exactly $\mathbf c=(\mathsf B,\varphi_0,g_0,c_{\rm bm})$. Both classes use the same fixed support size and dimension exponent. Taking suprema introduces no extra parameter.

## T6 — Uniform constants in the assembly

Target: 05f_proof_S.tex, line 105, final sentence. Preserve the preceding “it.” on the same line.

**OLD**

~~~tex
$K_\varepsilon$ and $N^\circ_{\varepsilon/2}$ are existence constants.
~~~

**NEW**

~~~tex
By Step~3, $K_\varepsilon=K^\circ_{\varepsilon/2}$ and $N^\circ_{\varepsilon/2}$ are the maxima over $1\le s'_0\le s$ of the multipliers and onsets, respectively, from Lemma~\ref{lem:B-unif} at level $\varepsilon/2$.
~~~

New application entry (previously absent):

~~~python
 ('05f_proof_S.tex', 105, 105, 'replace', '05f_F10_constants.tex',
  "$K_\\varepsilon$ and $N^\\circ_{\\varepsilon/2}$ are existence constants.\n"),
~~~

Verified the support-size maxima against Step 3, lines 75–79, and the level substitution against Step 4, lines 94–101. The onset described here is the maximum of the fixed-design onsets; the assembled onset additionally includes the other terms on line 99.

## T9 — Inventory of Appendix B edits

Target: PROOFS_FIXES.md, opening F1 paragraph, lines 70–71.

**OLD**

~~~markdown
Every result that Appendix B used without proof is now proved in the appendix. No statement of Appendix B changes
(the one exception, F10, is listed under F10). Section 3 is untouched.
~~~

**NEW**

~~~markdown
Appendix B now supplies proofs for the items flagged in F1. The B.3 heading and introduction describe the results used by the assemblies and point to their proofs in B.8. In the existing statements and definitions, `eq:B-csel` gives the explicit $C_{\rm fd}(k,A)$ used in $c_0(k,A)$ (F2), Proposition B.11 specifies common tail multipliers and onsets for each tolerance (F10), the sum defining $R_m$ starts at $\max\{0,m+1\}$ (F12), and clause (W) requires $M\ge1$ and $0\le t\le M\log n$ (F13). Proposition B.10 identifies $C_X$ with the constant of `lem:B-aux-core` at $\bar s=\sz$. All these edits are in Appendix B. The Section 3 proposals F16 and F17 are separate opt-in changes.
~~~

Verified against 05c_intro, 05c_F2_csel_eq, 05c_F10_fd_thresholds, 05c_F12_tail, 05d_F13_window and 05c_CX_pointer. The two Section 3 proposals have their own opt-in entries.

## Compile check

The fresh full-option paper copy at `.rc_tmp/astra/r1fix/paper/` received the integrated R1 package with these drafts overlaid and the four bibliography entries appended. Draft-mode pdfLaTeX, BibTeX and three further pdfLaTeX passes exited successfully. The final run reached 99 pages with no undefined references or citations, duplicate labels or overfull boxes. This build covers the five assigned fixes; the other advisers' R2 edits belong to the integration build.
