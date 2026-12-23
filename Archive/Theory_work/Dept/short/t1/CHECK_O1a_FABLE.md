# CHECK_O1a_FABLE — gating non-author read of O1a (CT Fable, 2026-12-09)

**Object.** Paper port `fd03c11b` (one commit on `eaed4e1d`, branch `port/o1a-final`) and the units
`tex_wp/O1a/{T1_contraction,T1_thm1}.tex`, against Lean `e65714b78918baece5600a1ba67b3603c10b39ff`
(`lean/thm1-short-o1m`). I wrote none of this text. Everything was read through `git show` / `git diff`; no
checkout, switch or commit was made. This file is the only file written in the repository.

## Verdict: **PASS WITH FIXES**

- Mathematics of `prop:B-contract`, its proof, Remark `T1s:rem-sm` and the four Theorem 1 passages: **exact, no
  mathematical fix**.
- Paper-against-Lean correspondence at `e65714b7`: **holds**.
- Port `eaed4e1d..fd03c11b`: **clean** (byte-identical to the units after the two mechanical steps; independent
  build 190 pp, 0 errors, 0 undefined references, 0 undefined citations).
- **One required fix, wording only (R1):** "The formal proof" in the Remark has no referent anywhere in the
  manuscript. It does not touch the mathematics or the Lean correspondence and needs no second gate.

What I did not verify: the NOTS job 3164335 result itself (taken from `STATE.md` l.14). I read the Lean
statements and proofs at the SHA; I did not compile Lean.

---

## 1. Required fix

**R1. `Manuscript/jrssb_draft/appendix/A1_thm1.tex` l.449–451 (`fd03c11b`); the same sentence in
`tex_wp/O1a/T1_contraction.tex` l.113–115.**

Current text:
> The formal proof takes $s\ge\sz$ and assumes the same inequality on its good design set for supports of size at
> most $2s+j_t$, $j_t=\lceil32t/\log n\rceil$, which also covers every support used.

Problem. The manuscript never mentions a formalisation (`git grep -i -E "formal proof|formalis|Lean|machine-checked"`
over all `.tex` at `fd03c11b`: this line is the only hit). A reader takes "the formal proof" to be the proof just
given, looks there for $s$ and for "its good design set", and finds neither. The sentence is true, but it points at
nothing.

Replacement, either of:

- (a) self-contained, no mention of a formalisation (my recommendation unless the paper will describe the Lean
  development elsewhere):
  ```latex
  The same proof holds if, for some $s\ge\sz$, the inequality is assumed directly, on a set of designs that replaces
  $\mathcal E_2(q)$, for supports of size at most $2s+j_t$, $j_t=\lceil32t/\log n\rceil$: this also covers every
  support used.
  ```
- (b) naming it:
  ```latex
  The machine-checked (Lean) version of this proposition takes $s\ge\sz$ and assumes the same inequality on its
  good set of designs for supports of size at most $2s+j_t$, $j_t=\lceil32t/\log n\rceil$, which also covers every
  support used.
  ```

Both are exact: a draw outside $\mathcal U_t$ on $\mathcal E_1$ has $\abs{\supp u}\le2\sz+j_t\le2s+j_t$. Apply the
same text to the unit so the "byte-identical after the mechanical steps" property of the port is kept.

---

## 2. Paper against Lean at `e65714b7`

### 2.1 Statements read

| Lean object | File:lines at `e65714b7` | Content |
|---|---|---|
| `SmcBvs.dist1_good` | `Lean/SmcBvs/Dist/Dist1.lean:79–95` | contraction bound, good-set form |
| `D1.dH_sq_good` | `Lean/SmcBvs/Dist/Dist1/Pointwise.lean:60–71` (proof to l.136) | pointwise bound |
| `E2_raw` | `Lean/SmcBvs/ThmD/E2Raw.lean:20–48` | $\mathcal E_2(q)$ ⇒ raw inequality for $\abs{\supp u}\le q$ |
| `window_O1` | `Lean/SmcBvs/ThmD/E2Raw.lean:52–74` | $2s+\lceil32t/\log n\rceil\le\lceil C_qM\log n\rceil$ |
| `supSize_le_qwin_O1` | `Lean/SmcBvs/ThmD/E2Raw.lean:78–95` | the same with the cap $p$: $\le q_n(M)$ |
| caller | `Lean/SmcBvs/ThmD/Proof.lean:138–156` (`hG`, `hmain`) | $G:=\mathcal E^+_{\rm des}(q_n(M))$ fed to `dist1_good` |
| definitions | `Design/B2.lean:33, 36, 40–42` (`Cq`, `qwin`, `mcut`), `:204` (`NDAvg`), `:277–294` (`supSize`, `E1`, `E2`, `Edes`); `Design/BR.lean:314` (`EdesPlus`); `Dist/LemmaX/Defs.lean:31–34` (`badX`) | |

No `sorry`/`admit` and no `axiom` declaration in `Lean/SmcBvs/**`; no file or import of `Dist/Transfer` in the live
tree (it exists only under `Lean/archive/`).

### 2.2 Clause-by-clause map, `prop:B-contract` ↔ `dist1_good`

| Paper (`A1_thm1.tex` at `fd03c11b`) | Lean (`Dist1.lean`) | Match |
|---|---|---|
| every $\Var(x_j)$ finite (l.341) | `MemLp (x j) 2` (l.83) | yes |
| every $\Var(x_j)$ positive (l.341) | not a hypothesis of `dist1_good`; `hvar` only in `E2_raw` (`E2Raw.lean:21`) and in `ldes_window` (`BR.lean:412`) | yes, this is the last sentence of the Remark |
| unit noise, $p\le n^A$, $\sz\le\bar s$ | `tr.σ n = 1`, `tr.α n = 0`, `2 ≤ p`, `p ≤ n^A`, `(tr.S0 n).card ≤ s` (l.82–83) | yes (paper allows any $\alpha^*$; Lean has reduced it) |
| $M_{\rm ct}\log n\le t\le\sqrt n$, $n\ge n_{\rm ct}$ | l.80–81 | yes |
| good designs $G_t\cap\mathcal E_{\rm des}(q)$ | arbitrary $G$ with five conjuncts (l.84–91) | see below |
| — retention, from $\mathcal E_1$ (l.415–416) | `∀ j, ¬ IsConstVec (xcol (DX X) j)` (l.85) | yes |
| — (E; $\mathsf B$), (C; $\mathsf B'$) | l.86–87 | yes |
| — (ND; $c_D,m_n(t)$), retained $=$ full on $\mathcal E_1$ (l.416–417) | `NDAvg … (mcut n p |S0| (capK n p) t)` (l.88–89); `mcut` is `eq:B-mnt` (`B2.lean:40–42`) | yes |
| — $\E_x(a+u^\top x)^2\le\frac2n\sum_i(a+u^\top x_i)^2$ for $\abs{\supp u}\le q$, from $\mathcal E_2(q)$ (l.420–423) | the same inequality, assumed, for `supSize u ≤ 2*s + ⌈32*t/log n⌉₊` (l.90–91) | same inequality, different sufficient window; §2.3 |
| left side of `eq:B-contract`, $C'_{\rm ct}=33$, level $e^{-t/2}$, failure convention | l.92–94 (`Exceptional D ∨ …`, `33 * t / log n`, `exp (-(t/2))`) | yes |
| remainder $3e^{-t/2}+\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}$ | `3 * exp (-(t/2)) + iidLaw {X ∉ G}` (l.95) | yes |
| union $2e^{-t}+2e^{-t/2}\le3e^{-t/2}$ (l.440–441) | `hsum`, `hfin` (l.239–258) | yes |
| $d_H^2\le(C_X^2+C_X/2+1)\,t/n\le C_{\rm ct}^2t/n$, $C_T\ge0$ slack (l.432–433) | `Pointwise.lean:133–136` (`nlinarith [mul_nonneg hCT hq]`) | yes |

So the proposition is `dist1_good` at $G=G_t\cap\mathcal E_{\rm des}(q)$, $s=\sz$, with the raw inequality supplied by
`E2_raw`. The reading is visible from the statement plus the Remark: the Remark names the raw inequality, says it is
the only use of $\mathcal E_2(q)$, and gives both windows.

### 2.3 The two support chains

- **Paper.** Draw outside $\mathcal U_t$, on $\mathcal E_1$: $\abs S\le K$ ($S\in\Om$) and
  $\sz+j_t\le\sz+\lceil3t/\log2\rceil\le$ second term of `eq:B-mnt` ($32/\log n\le4<3/\log2$ as $\log n\ge8$), so
  $\abs S\le m_n(t)$; then $\abs{\supp u}\le\min\{p,\sz+\abs S\}\le\min\{p,\sz+m_n(t)\}\le q$ (l.417–420). The chain
  does not claim $\sz+j_t\le m_n(t)$, correctly (the cap $K$ may bind). Theorem 1 supplies
  $\min\{p,s_0+m_n(t)\}\le q_n(M)$ from `lem:B-des`(g) (Step 2, l.518–519). Every support used is covered.
- **Lean.** $\abs S\le\sz+j_t$ (`hb3`) and $\abs{\supp u}\le\abs S+\sz$ (`supp_card_le`), so
  $\abs{\supp u}\le2\sz+j_t\le2s+j_t$ (`Pointwise.lean:94–99`); $m_n(t)$ is not used. The caller gets
  $2s+j_t\le q_n(M)$ from `supSize_le_qwin_O1`. Every support used is covered.
- Both windows dominate the true bound $\min\{p,\sz+m_n(t),2\sz+j_t\}$ stated in the Remark. (Stronger than the
  Remark needs: on the range of the proposition, $\sz\le\sqrt n/16$ and $j_t\le4\sqrt n+1$, so
  $\min\{p,2\sz+j_t\}\le\min\{p,\sz+m_n(t)\}$ in each of the three cases of $m_n(t)$ (second term; $K=p$;
  $K=\lfloor n/2\rfloor$). Hence $\mathcal E_2(q)$ with the paper's $q$ gives Lean's hypothesis at $s=\sz$, and the
  paper statement is literally an instance of the Lean one.)

### 2.4 Remark `T1s:rem-sm`, clause by clause (l.444–454)

| Clause | Check |
|---|---|
| "$\mathcal E_2(q)$ only through $\E_x(a+u^\top x)^2\le\frac2n\sum_i(a+u^\top x_i)^2$, for $a=\hat\alpha-\alpha^*$, $u=\beta(\theta)-\bstar$ of a draw outside $\mathcal U_t$" | true: the only use is l.420–423; $\mathcal E_1$ is used separately for retention |
| "$\mathcal E_2(q)$ gives it when $\abs{\supp u}\le q$, by the centring $a'$, $w_j$" | true; this is `E2_raw` (`E2Raw.lean:26–48`) |
| "On $\mathcal E_1$ such a draw has $\abs S\le\min\{m_n(t),\sz+j_t\}$, so $\abs{\supp u}\le\min\{p,\sz+m_n(t),2\sz+j_t\}$" | true ($s_0^{\rm ret}=\sz$ on $\mathcal E_1$) |
| "the window $\min\{p,\sz+m_n(t)\}$ … covers every support used" | true |
| "The formal proof takes $s\ge\sz$ … supports of size at most $2s+j_t$ … also covers" | true against `Dist1.lean:83, 90–91`; **wording: R1** |
| "Finite second moments … make the population integral finite" | true; Lean `hInt` (`Pointwise.lean:101–102`) |
| "positive variances enter only in deducing the inequality from $\mathcal E_2(q)$ and retention from $\mathcal E_1$" | true; Lean: `hvar` in `E2_raw` and `ldes_window` only |

### 2.5 Proposition, proof and Theorem 1: steps checked

All exact:

- $\Delta(x)=a'+w^\top\zeta$, $\supp w=\supp u$, $\E_x\Delta^2=a'^2+\Var(w^\top\zeta)$ (cross term zero),
  $\le\frac2n\sum_i\Delta(x_i)^2$ on $\mathcal E_2(q)$, uniformly in the data-dependent $(a,u)$.
- $\E_x\min\{1,\Delta^2/4\}\le\frac1{2n}\sum_i\Delta_i^2=\bar\varepsilon^2/2+\norm{X_S\theta_S-\mu}^2/(2n)$ by
  `lem:B-hell`(b).
- $(C_X^2+1+C_X/2)\,t/n$; $j_t\le33t/\log n$; inclusion of the display set in $\mathcal U_t$.
- Complement of the good event $=G_t^c\cup\mathcal E_{\rm des}(q)^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$;
  the posterior is defined on $\mathcal H_t$.
- $2e^{-t}\le e^{-t/2}$ for $t\ge16$.
- $\mathcal E_{\rm des}(q)$ Borel: consistent with the proof of `A2:isometry` (`A0t_tools.tex` l.347–348).
- Theorem 1 Step 2: A4's first sentence is "Every predictor has positive finite variance"
  (`sections/03_assumptions.tex` l.60); `lem:B-des`(g) is deterministic in $(n,p,\sz)$, so it is the full-design
  $m_n$ the proposition asks for; $q_n(M)\ge1$.
- Step 3: column loss $\subseteq\mathcal E_1^c$.
- Step 5: $\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N=\mathcal E^{+c}\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)\cup\mathcal N$
  (both inclusions hold); $\Ps(\AoneF_n)\le5n^Ae^{-c_2n/L^4}+3n^{-2c_HM}$.

---

## 3. Port diff `eaed4e1d..fd03c11b`

Read in full (4 files; `fd03c11b` is a single commit on `eaed4e1d`).

| Check | Result | Evidence |
|---|---|---|
| Contraction block $=$ unit after the mechanical steps | byte-identical | I rebuilt it: `a6112f36:tex_wp/O1a/T1_contraction.tex` minus 2 header lines, `T1s:mn`→`eq:B-mnt`, `d5_cites.py --apply` (3 citations, as reported) ≡ `A1_thm1.tex` l.339–454 |
| Theorem 1 passages $=$ unit diff | identical | all 7 `diff` hunks of `tex_wp/T1_thm1.tex` → `tex_wp/O1a/T1_thm1.tex` occur verbatim in the port (new l.33, 516, 523, 538, 553, 556, 559); the only other changes are the header comment (l.2, l.4) and the block |
| `tex_wp/O1a/` current $=$ `a6112f36` | identical | `diff` empty for both units |
| Constants | preserved | $c_{\rm ct}=\frac12$, $C'_{\rm ct}=33$, $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$, $C_T=4[34(A+7)+8]$, $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$ (l.355–356); §A.2.4 (l.456–493: $c_H$, $M_0$, $C_1$, $n_0^{\rm A}$, $n_0(M)$, arithmetic) is outside the diff |
| Half-budget checks ($\alpha$), ($\beta$) | preserved | l.565–568 outside the diff; they receive the same right side $5n^Ae^{-c_2n/L^4}+3n^{-2c_HM}$; Lean `h6'`, `hR'`, `hnum` (`Proof.lean:176–177, 251–254`) |
| Remainder $3e^{-t/2}$ | preserved | l.365, l.440 |
| Removals | clean | 0 hits in all `.tex` and `refs.bib` for `lem:B-aux-transfer`, `T_{1,t}`, `E^{\rm tr}`, `E^{\mathrm{tr}}`, `d_{\rm tr}`, `eta_n^2(`, `T1s:mn}`, `Sauer`, `Boucheron`, `AnthonyShawe`, `Vapnik`, `Chervonenkis`, "From the sample to the population", "distribution-free"; no remaining prose describes the proposition as holding for an arbitrary design law |
| `eq:B-mnt` | defined once (l.62), cited at l.359, l.418 and `A0b_notation.tex` l.89 | |
| Labels | removed: `lem:B-aux-transfer` only; added: `T1s:rem-sm` only; 403 labels, no duplicate | |
| `refs.bib` | 3 entries removed; every key cited in the manuscript is still defined | |
| `A0b_notation.tex` l.109 | $\mathcal T_{1,t}$ → $\mathcal E_{\rm des}(q)$; l.113 keeps $C_T$ | |
| Build (my own, scratch export of `fd03c11b`; pdflatex, bibtex, pdflatex ×3) | 190 pp; 0 errors; 0 undefined references; 0 undefined citations; 0 multiply defined labels; 0 BibTeX warnings; the same 3 pre-existing overfull boxes (19.1, 1.6, 15.9 pt, none in T1) | Proposition A.31 p.69, Remark A.32 p.70, §A.3 starts p.73: agrees with `O1a_PORT_REPORT.md` |

---

## 4. Optional remarks (no action needed for the gate)

1. **Witness constants differ from Lean, as before O1a.** Lean: `CT = 4*(34*(A+9)+2)`, `M0s = max M0 (2*s)`,
   `n0 = max nX 1600` (`Dist1.lean:98, 102`); paper: $C_T=4[34(A+7)+8]$, $M_X$, $n_X$. The Lean statements are
   existential in these, and the $C_T$ gap predates O1a (`Lean/archive/thm1-original/SmcBvs/Dist/Dist1.lean:94`).
   The correspondence is in structure, not in numerical witnesses; `O1a.notes.md` §6b already says so.
2. **$C_T$ is now a constant with no role in the paper's proof** ("as $C_T\ge0$", l.432–433). Kept as ordered.
   A reader may ask why it is there; it is a candidate for the Stage 2 trim.
3. **$m_n(t)$ in two senses in the statement** (l.358–361: full design for the condition on $q$, retained design
   inside $G_t$). Exact as written, and they agree on $\mathcal E_1$; a distinct symbol would read more easily.
4. **Step 3, l.523–524**, "is covered by the remainder": Theorem 1 uses the four events, not the display, and
   Step 5 (l.559–563) makes the same point. Redundant, not wrong.
5. **`O1a_PORT_REPORT.md` §1 item 2** says "the 4 hunks of `diff`"; `diff` prints 7 hunks in 4 passages. Cosmetic.
6. `O1a.notes.md` §6b quotes Lean at `9a4379c2`; the quoted statement is unchanged at `e65714b7`
   (`Dist1.lean:79–95`).
