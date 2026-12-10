# R1 Lean memo: Lemma 9(b) for every horizon; (c) becomes its case t = T−1

Draft for commit B, held until `lean-thm4-original`. Patch: `b/R1.patch`. Base: A6 at `0710e3b5` (863 lines). Lean read at
`origin/lean/thm4` = `9367a05c`.

**Applying the patch.** The paths are scratch paths (`a/A6_orig.tex`, `b/R1/A6.tex`), so re-target them to
`Manuscript/jrssb_draft/appendix/A6_thm4.tex`. The hunk lines keep CRLF:
- re-target with a binary-safe tool, because Git Bash `sed` strips the CR;
- apply with `git -c core.autocrlf=false apply`, because this machine has `core.autocrlf=true` globally.

Checked: the patch applies on its own to the `0710e3b5` A6 and reproduces the draft byte for byte. It also stacks with R2 in either order (856 lines).

## 1. What changed in the paper (A6 line numbers at 0710e3b5)

| Line(s) | Old | New |
|---|---|---|
| 473 | (b) "With $k:=T+1$, for all $0\le u<2/k$ and $v\ge0$," | "For every $0\le t\le T$, with $k:=t+1$, for all $0\le u<2/k$ and $v\ge0$," |
| 475 (display `A6:e-exb`) | $\E\,e^{N(uA_T-vB_T)}\le\exp\{Nc[\frac{Pu}{1-ku/2}-\frac{(1-P)v}{1+kv}]\}$ | the same with $A_t,B_t$; the right side is unchanged |
| 499–501, proof of (b) | the iteration starts at $u_T:=u$, $v_T:=v$ and runs over $t=T,\dots,0$ | it starts at $u_t:=u$, $v_t:=v$ and runs over $r=t,\dots,0$: (a) at $r$ with $(u_r,v_r)$. $A_{-1}=cP$ and $B_{-1}=c(1-P)$ do not depend on $t$, so the end value is the same constant with $k=t+1$ iterates |
| 510–511 | "…\eqref{A6:e-psi} with $j=k=T+1$ and $u<2/(T+1)$ gives \eqref{A6:e-exb}." | "…\eqref{A6:e-psi} with $j=k$ gives \eqref{A6:e-exb}." (one line) |
| 513–517, proof of (c), 5 lines | re-ran the iteration of (b) for $T$ steps, for $h\equiv1$ and for $h\equiv0$ | 2 lines: "Take $t=T-1$ in (b), so $k=T$". If $h\equiv1$: $P=1$, $B_{T-1}=0$ and $A_{T-1}=z_T\Phi_T(1)=z_T$ by \eqref{A6:e-tele}, so (b) with $v=0$ is the first bound. If $h\equiv0$: $P=0$, $A_{T-1}=0$, $B_{T-1}=z_T$, so (b) with $u=0$ is the second |
| 563, Lemma 10 (B) proof | "By Markov's inequality and \eqref{A6:e-exb}," | "… \eqref{A6:e-exb} at $t=T$," (one cross-reference, forced by the new form of (b)) |

**Unchanged:**
- the labels `A6:lem9`, `A6:e-ex`, `A6:e-exb`, `A6:e-exc` and `A6:e-psi`;
- the statement of (a) and the display `A6:e-exc`;
- the item letters (a), (b), (c), so l.862's "Lemma 9(c)" stays valid.

Only the env body of `A6:lem9` and the display `A6:e-exb` change, as intended. All 45 labels are present, all 62 lock spans are present and all names in `lean_cited.txt` are present. No hunk lies outside l.473–563.

**Exponents that the statement prints (checked):**
- (c) at $t=T-1$ has $k=T$, so the evidence has **$T$ steps**, as before. `A6:e-exc` is unchanged, so the second and third tails of Part 2 keep $\exp\{-\tfrac{2N}{TM}(\sqrt{1+\delta}-1)^2\}$ and $\exp\{-\tfrac N{TM}(1-\sqrt a)^2\}$.
- Lemma 10 (B) still uses (b) at $t=T$, $k=T+1$, so $e^{-Ncs^2/(4(T+1))}$ and the printed $\exp\{-Ns^2/(4(T+1)M)\}$ are unchanged.
- $T\ge1$ (a grid has at least one stage), so $t=T-1\ge0$.

## 2. TeX lines saved
863 → 859: **−4**. FABLE estimated −4..−5.

## 3. Lean impact, by module and declaration (`origin/lean/thm4` 9367a05c)

**`AbstractFeynmanKac`**
- `Flow.Run.lem9`, l.1029: `{t} (ht : t ≤ T)`, `hku : (t+1)*u < 2`. Its right side is $\exp\{N(\frac{u}{1-(t+1)u/2}\Gamma_t f-\frac{v}{1+(t+1)v}\Gamma_t g)\}$. This **is** the new (b), stated for general tests $f,g\ge0$ with $f+g\le1$. The paper's $A_t$ is `post t` of $H_t^h$, and $\Gamma_t(H_t^h)=\Gamma_T(h)=cP$. **Unchanged.**
- `Flow.Run.lem9_iterate`, l.983, and `lem9_conditional`, l.964: per horizon $t$, with $t+1$ iterates. These are the proof of (b) as now written. **Unchanged.**
- `Flow.Run.evidence_exp_plus`, l.1066, and `evidence_exp_minus`, l.1074: `lem9` at a horizon $t<T$ with $(f,g)=(G_t,0)$ and $(0,G_t)$. They use `z_eq_post` ($z_{t+1}$ is `post t` of $G_t$) and `gamma_G`. This is exactly the new (c) argument: the paper's $H^1_{T-1}=Q_T1=\bar G_{T}$ is a function on $E_{T-1}$, and $A_{T-1}=z_T$. **Unchanged.**
- `Dynamics.evidenceMoments`, l.1306: it instantiates `evidence_exp_plus`/`minus` at $t:=T-1$ (it writes $T=t+1$, from `D.horizon_pos`). This is the paper's "(c) is (b) at $t=T-1$" word for word. **Unchanged.**
- `Dynamics.lem10_B_upper`, l.1547: it uses `I.lem9 le_rfl` at l.1569, which is "(b) at $t=T$", the new cross-reference at old l.563. **Unchanged.**

**`AnalyticHelpers`**
- `exp_convex_triangle_le` is (a).
- `psiPlus`, `psiMinus`, `psiPlus_iter_le` and `psiMinus_iter_ge` are `A6:e-psi`, which is unchanged.

The docstring "Lemma `A6:lem9`(b)" at l.10 and l.79 stays correct.

**Summary:**
- restated: none;
- merged: none;
- bypassed: none;
- unused: none.

The Lean has had the per-horizon form all along, and the paper now matches it more closely than before. The old (c) re-ran the iteration; Lean never did that.

**Stale pointers only:**
- the A6 line numbers in `THEORY_HANDOFF` §1.1;
- `CP1_thm4.md`;
- the LEAN_MAP row "503–563": everything after l.473 moves by up to −4.

## 4. Estimated Lean-line delta
**0.**

## 5. Lean-proof sketch of the new step ((c) from (b))
```
-- paper (c), first bound, Lean form (already present):
theorem evidence_exp_plus (I) {t} (ht : t < T) (hu : 0 ≤ u) (hku : (t+1)*u < 2) :
    ∫ exp (N*u*z (t+1)) ≤ exp (N*(u/(1-(t+1)*u/2) * gamma (t+1) 1)) :=
  by simpa [gamma_G, z_eq_post] using I.lem9 ht.le (G t) 0 … hu le_rfl hku   -- v = 0
-- evidence_exp_minus: the same with (f,g) = (0, G t) and u = 0.
-- evidenceMoments: write T = t+1 (horizon_pos) and apply both at t, i.e. paper t = T-1, k = T.
```

## 6. Risks
- **Low (mathematics).** (b) at $t<T$ uses only (a) at $r\le t$ and $A_{-1}=cP$, $B_{-1}=c(1-P)$, neither of which depends on $t$. Lean already proves this form.
- **Notation.** The proof of (b) now indexes the iteration by $r$, because $t$ is the fixed horizon. Elsewhere $r$ is the island index, but A6 already uses $r$ as a local summation index in Part 2 (l.415). I avoided the word "horizon" in the statement of (b), because A6 uses "horizon" for the $s$ of the backward functions, and $A_t$ is still built from the backward functions of horizon $T$.
- **Readability of (c).** It is now terse: two lines that rely on $H^{0}_{T-1}=0$ (linearity) and on \eqref{A6:e-tele}. A non-author step check should confirm that it reads without "it can be shown".
- **Consumers.** None outside A6: A7 cites none of `A6:lem9`, `e-exb` or `e-exc` (grep). The only Lean impact is the comment line numbers.


**Correction (LEAN_CORRESPONDENCE_B.md, at lean-thm4-original d4274727):** the `AnalyticHelpers` names exist, but that module is not on the dependency path of the nine `thm_smc_*`. The declarations on the path are `AbstractFK.triangle_exp`, `psi_plus_iterate` and `psi_minus_iterate` (and, for Hoeffding, `AbstractFK.lemHoeff`, not `hoeffding_mgf_le`). The Lean delta of 0 is unchanged.
