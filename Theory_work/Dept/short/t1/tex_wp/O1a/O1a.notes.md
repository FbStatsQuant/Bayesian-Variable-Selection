# O1a — notes (writer W2, Team T1, 2026-12-09)

Option O1a (owner-approved 2026-12-09): the design event $\mathcal E_{\rm des}(q)$ replaces the transfer lemma in the
pointwise step of `prop:B-contract`; every constant is kept ($C_T$ stays in $C_{\rm ct}$ as slack). Written in the
working proofs' notation, from `tex_wp/T1_contraction.tex` and `tex_wp/T1_thm1.tex` as they stood on 2026-12-09
(after `298f244f`). Interface as decided by the lead: the probability of the design event stays in the remainder; the
proposition gains no A4 at a window and no level $M$.

Files: `O1a/T1_contraction.tex` (114 lines, from 140; 105 without the remark `T1s:rem-sm`), `O1a/T1_thm1.tex` (227 lines, from 224). Compile:
see the end of this file.

## 1. Old ↔ new, every changed passage

### `T1_contraction.tex`
| Old (`tex_wp/T1_contraction.tex`) | New (`O1a/T1_contraction.tex`) | Kind | What changed / why the rest is unchanged |
|---|---|---|---|
| 1–42 `lem:B-aux-transfer` + proof | — | REMOVED (O1a) | no user left (grep below) |
| — | 1–2 | new comment header | — |
| 44–53 setting | 4–16 | O1a | "$\Px$ an arbitrary law" → "a law under which every $\Var(x_j)$ is positive and finite"; one sentence importing $\zeta_i$ and $\mathcal E_{\rm des}(q)=\mathcal E_1\cap\mathcal E_2(q)$ from the design events. Rest verbatim (two support symbols, retained-design reading of (C), (ND), $m_n(t)$) |
| 55–60 constants, range | 17–24 | O1a | constants verbatim; adds the integer $q\ge1$ with $\min\{p,\sz+m_n(t)\}\le q$ ($m_n(t)$ of the full design); $G_t$ is defined before the display (it was the first item of the list) |
| 61–66 display `eq:B-contract` | 25–30 | O1a | left side verbatim; remainder $\Ps(G_t^c)$ (written out as four complements) → $\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}$ |
| 67–76 four events, good event, $t\ge16$ | 31–40 | O1a | 2nd item: "$\mathcal T_{1,t}$, design only, $\Ps\le e^{-t}$" → "$\mathcal E_{\rm des}(q)$, design only" (no probability bound claimed); good event with $\mathcal E_{\rm des}(q)$ in place of $\mathcal T_{1,t}$; rest verbatim |
| 80–84 constants and events | 44–48 | O1a | $d_{\rm tr}$, $\mathcal T_{1,t}$ and its bound removed; added: $\mathcal E_{\rm des}(q)$ is Borel ($\mathcal E_1$ closed conditions on $\hat s_j^2$; $\mathcal E_2(q)$ by `eq:B-aux-E2`); $j_t$, the bound on $\mathcal I_t^c$ verbatim |
| 86–94 fixed design given the design | 50–58 | UNCHANGED | verbatim |
| 96–107 measurability, Tonelli, Fubini | 60–71 | UNCHANGED | verbatim |
| 109–126 pointwise bound (transfer) | 73–90 | O1a (replacement) | see §4; conclusion now without $\eta_n^2$ |
| 128–133 bound on the good event | 92–98 | O1a (one clause) | $(C_X^2+1+C_X/2+C_T)t/n=C_{\rm ct}^2t/n$ → $(C_X^2+1+C_X/2)t/n\le C_{\rm ct}^2t/n$ "as $C_T\ge0$"; rest verbatim |
| — | 107–114 remark `T1s:rem-sm` | NEW (HQ condition) | paper against Lean; see §6b |
| 135–139 probability bound | 100–105 | O1a | union $G_t^c\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$ → $G_t^c\cup\mathcal E_{\rm des}(q)^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$; $3e^{-t}+2e^{-t/2}$ → $2e^{-t}+2e^{-t/2}$, and $2e^{-t}\le e^{-t/2}$ for $t\ge16$; result $\le\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}+3e^{-t/2}$ |

### `T1_thm1.tex` (everything else is byte-identical; `diff` shows only these four hunks)
| Old (`tex_wp/T1_thm1.tex`) | New (`O1a/T1_thm1.tex`) | What changed |
|---|---|---|
| 32–34 conventions, *Events* | 32–35 | $\mathcal T_{1,t}$ → $\mathcal E_{\rm des}(q_n(M))$, "at the level $t$ and $q=q_n(M)$"; $\mathcal E^+=\mathcal E_{\rm des}(q_n(M))\cap\mathcal E_0$ made explicit |
| 97–99 Step 2 | 98–102 | the law's form now includes "every predictor with positive finite variance" (A4, first sentence); **new check**: $t\le M\log n$, $M\ge1$, A2, `prop:B-conc`(g) give $\sz+m_n(t)\le s+m_n(M\log n)\le\lceil C_qM\log n\rceil$, so $\min\{p,\sz+m_n(t)\}\le q_n(M)$; "applies at $(n,t)$ and $q=q_n(M)$" |
| 118–120 Step 5, $\mathcal G$ | 121–123 | $\mathcal G:=G_t\cap\mathcal E_{\rm des}(q_n(M))\cap\mathcal I_t\cap\mathcal H_t$; the bound $\Ps(\mathcal T_{1,t}^c)\le e^{-t}$ removed |
| 133–139 Step 5, union bound | 136–142 | adds $\mathcal E_{\rm des}(q_n(M))^c\subseteq\mathcal E^{+c}$; union without $\mathcal T_{1,t}^c$; $e^{-t}+2e^{-t}+2e^{-t/2}$ → $2e^{-t}+2e^{-t/2}$; "$3e^{-t}\le e^{-t/2}$" → "$2e^{-t}\le e^{-t/2}$". The right side $5n^Ae^{-c_2n/L^4}+3n^{-2c_HM}$ is unchanged |

The opening sentences (l.9–12) name no transfer step ("One design event (Lemma B-des) supplies every condition of
that bound" stays true, now also for the second event); unchanged.

**Unchanged, checked:** ($\alpha$) and ($\beta$) are word for word the same and still receive the same right side
$5n^Ae^{-c_2n/L^4}+3n^{-2c_HM}$; $c_H$, $M_0$, $C_1$ (`A1:eq:consts`), $n_0^{\rm A}$, $n_0(M)$, `A1:eq:arith`, Steps 0, 1,
3, 4, the complements and the corollary are byte-identical. Every constant keeps its value: $C_\star=C_{\rm ct}$ still
contains $C_T$, so $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $C_1=33/C_\star^2$ do not move.

## 2. The proposition, old against new, clause by clause

| Clause | Old (`tex_wp/T1_contraction.tex` 44–76) | New (`O1a/T1_contraction.tex` 4–40) |
|---|---|---|
| Law of $x$ | arbitrary law $\Px$ on $\R^p$ | a law with every $\Var(x_j)\in(0,\infty)$ (**added hypothesis**) |
| Noise, $\sz$, $p\le n^A$, retained design, two supports | as written | unchanged |
| Constants $c_{\rm ct},C_{\rm ct},C'_{\rm ct},M_{\rm ct},n_{\rm ct}$, $C_T$, dependence on $(\sz,A,\mathsf B,\mathsf B',c_D)$ | as written | unchanged (values and dependence; none depends on $q$) |
| Range | $n\ge n_{\rm ct}$, $M_{\rm ct}\log n\le t\le\sqrt n$ | unchanged |
| Window | — | integer $q\ge1$ with $\min\{p,\sz+m_n(t)\}\le q$, $m_n(t)$ of the full design (**added hypothesis**) |
| Display, left side | as written | unchanged |
| Display, remainder | $3e^{-c_{\rm ct}t}+\Ps(G_t^c)$ | $3e^{-c_{\rm ct}t}+\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}$ (weaker by the design failure) |
| Event 1 | $G_t$ | $G_t$ (same definition) |
| Event 2 | $\mathcal T_{1,t}$: design only, $\Ps\{\mathcal T_{1,t}^c\}\le e^{-t}$ | $\mathcal E_{\rm des}(q)$: design only; no probability bound stated |
| Events 3, 4 | $\mathcal I_t$ ($\le2e^{-t}$), $\mathcal H_t$ ($\le2e^{-t/2}$ on $G_t$) | unchanged |
| Good-event clause | mass $\le e^{-t/2}$ on $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$ | same, on $G_t\cap\mathcal E_{\rm des}(q)\cap\mathcal I_t\cap\mathcal H_t$ |
| $t\ge16$ on the range | yes | yes |
| Distribution-free | yes | no (finite positive variances); but no A4 window, no $L$, no level $M$ |

Remainder check: $\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}+\Ps(\mathcal I_t^c)+\Ps(G_t\cap\mathcal H_t^c)\le\Ps\{\cdot\}+2e^{-t}+2e^{-t/2}$,
and $2e^{-t}\le e^{-t/2}$ iff $t\ge2\log2$, true for $t\ge16$; so $\le\Ps\{\cdot\}+3e^{-t/2}=\Ps\{\cdot\}+3e^{-c_{\rm ct}t}$. ✔

## 3. Added hypotheses and where Theorem 1 verifies them

| Hypothesis of the new proposition | Verified in `O1a/T1_thm1.tex` |
|---|---|
| every $\Var(x_j)\in(0,\infty)$ | Step 2 (l.98–99): A4, first sentence ("Every predictor has positive finite variance"); unchanged by the scale reduction of Step 1 (same design, Lemma B-scale(e)) |
| integer $q\ge1$ with $\min\{p,\sz+m_n(t)\}\le q$ | Step 2 (l.100–101), at $q=q_n(M)\ge1$: $t\le M\log n$ (Step 2), $M\ge M_0\ge1$, A2 ($\sz\le s$), `prop:B-conc`(g) (monotone in $t$; $m_n(M\log n)+s\le\lceil C_qM\log n\rceil$). This is the step where $t\le M\log n$ is already used. (Step 4's (W) of `lem:B-des`(v) uses the same inequality for (ND); it is left as it is.) |
| the design-failure term in the remainder | counted once, inside $\Ps(\mathcal E^{+c})$ (Step 5, l.136: $\mathcal E_{\rm des}(q_n(M))^c\subseteq\mathcal E^{+c}$); Theorem 1 uses the four events, not the display |

The statement, the proof and Theorem 1 say the same thing about $q$: an integer $q\ge1$ with
$\min\{p,\sz+m_n(t)\}\le q$, $m_n(t)$ formed from $(n,p,\sz)$; the proof uses exactly this inequality (l.81–82);
Theorem 1 takes $q=q_n(M)$ and checks exactly this inequality (Step 2).

## 4. The new pointwise paragraph (`O1a/T1_contraction.tex` 73–90), step by step
1. On the good event, a draw $\notin\mathcal U_t$ has $\abs S\le s_0^{\rm ret}+j_t$ (definition of $\mathcal U_t$). Lemma B-hell(a) as before.
2. On $\mathcal E_{\rm des}(q)$ every column is retained (`lem:B-des`(i): $\hat s_j^2\ge\Var(x_j)/2>0$), so $p_{\rm ret}=p$,
   $s_0^{\rm ret}=\sz$, and the retained cutoff is the full one.
3. $\abs S\le m_n(t)$: $S\in\Om$ gives $\abs S\le K$; $\log n\ge8$ ($n\ge n_X\ge e^8$) gives $32/\log n\le3/\log2$, so
   $\sz+j_t\le\sz+\lceil3t/\log2\rceil\le$ the second term of `T1s:mn`. This is the **deterministic first assertion of (2c)**
   (Astra CPB finding 7), restated in one line so the paragraph does not lean on the noise event $\mathcal Z_t$.
   The chain does not claim $\sz+j_t\le m_n(t)$ (false when the cap $K$ binds; Astra CPA finding 3).
4. $\abs{\supp u}\le\min\{p,\sz+\abs S\}\le\min\{p,\sz+m_n(t)\}\le q$ (hypothesis on $q$).
5. $a'=a+u^\top\E x$, $w_j=u_j\sd(x_j)$: $\Delta(x)=a'+w^\top\zeta$; finite positive variances give $\E\zeta=0$ and
   $\E_x\Delta^2=a'^2+\Var(w^\top\zeta)$ (also for $u=0$); on $\mathcal E_2(q)$ (for every $a$ and every $w$ with
   $\abs{\supp w}\le q$) this is $\le\frac2n\sum_i\Delta(x_i)^2$.
6. $\E_x\min\{1,\Delta^2/4\}\le\frac14\E_x\Delta^2\le\frac1{2n}\sum_i\Delta_i^2=\bar\varepsilon^2/2+\norm{X_S\theta_S-\mu}^2/(2n)$ by
   Lemma B-hell(b): the old conclusion with $\eta_n^2(d_{\rm tr},e^{-t})$ replaced by $0$.
Nothing else in the proof depends on how this paragraph is proved.

## 5. What leaves the bibliography
Grep of `Manuscript/jrssb_draft` (all `.tex` and `.bib`) for the three keys:
- `Sauer1972`: A0i_cited_proofs.tex l.9 (intro of the cited proofs, naming the transfer lemma) and l.705 (transfer proof).
- `AnthonyShaweTaylor1993`: A0i l.10 (same intro sentence) and l.712 (transfer proof).
- `BoucheronBousquetLugosi2005`: A0i l.706 and l.712 (transfer proof).
- `refs.bib` l.717, 726, 736 (the entries).
Only the checked `tex_wp/T1_contraction.tex` cites these keys in the working-notation TeX files. For manuscript
integration, replace the A0i contraction block beginning at line 402 and the old A1 theorem proof. Revise both A0i
introductory passages at lines 8–10 and 14–16 and update the event list at `A0b_notation.tex` line 122. The three
bibliography entries then have no remaining TeX citation. (Line numbers of the pre-port files. After the port of
2026-12-09 the transfer lemma lives in `A1_thm1.tex`; the integration of O1a replaces it there and updates the
contraction rows of `A0b_notation.tex`.)

## 6. Doubts
1. **Event 2 without a probability bound.** The lead's interface keeps $\Ps\{\mathcal E_{\rm des}(q)^c\}$ in the remainder, so
   the list states no bound for it (the old item stated $e^{-t}$). Theorem 1 does not need one from the proposition
   (it bounds $\mathcal E^{+c}$ itself, Step 4). If a reader wants it, `lem:B-des`(P) is the bound.
2. **$m_n(t)$ in two senses.** In $G_t$ it is the retained design's cutoff (setting); in the hypothesis on $q$ it is the
   full design's, said explicitly ("here … formed from $(n,p,\sz)$"). They coincide on $\mathcal E_1$, which is where the
   proof uses the hypothesis. A notation $m_n^{\rm full}(t)$ would avoid the double reading at the cost of a symbol.
3. **Step 2 vs Step 4 of Theorem 1.** The new check in Step 2 is the inequality that `lem:B-des`(v)(W) also derives in
   Step 4. I left Step 4 unchanged (lead: nothing else changes); a later pass could have Step 4 cite Step 2 instead.
4. **Lean.** At `9a4379c2`, `dist1_good` assumes finite coordinate second moments and the raw inequality on $G$ for
   supports through $2s+j_t$. Its remainder charges designs outside $G$. The caller obtains the inequality from the
   design window. See Section 6b for the paper's corresponding window. The direct transfer import in `Dist1.lean` at
   this revision has been removed at `84d9bdd7`.
5. `T1_alt_E2.tex` (in `tex/` and `tex_wp/`) is superseded by this unit.

## 6b. Paper against Lean (`9a4379c2`)

**Lean's hypothesis** (`git show 9a4379c2:Lean/SmcBvs/Dist/Dist1.lean`, theorem `dist1_good`, l.79–95), quoted:
```
(∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) →
∀ G : Set (Fin n → Fin (tr.p n) → ℝ),
  (∀ X ∈ G, (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧ … ∧ NDAvg … (mcut n (tr.p n) (tr.S0 n).card (capK n (tr.p n)) t) ∧
    ∀ (a : ℝ) (u : Fin (tr.p n) → ℝ), supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ →
      ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2) → …
  ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + tr.iidLaw n {D | (fun i => (D i).1) ∉ G}
```
That is: finite second moments of each coordinate, and on the design set $G$, for every $a\in\R$ and every $u$ with
$\abs{\supp u}\le2s+\lceil32t/\log n\rceil$, $\E_x(a+u^\top x)^2\le\frac2n\sum_i(a+u^\top x_i)^2$. Lean does not use $m_n(t)$ here.

**Remark `T1s:rem-sm`** (`O1a/T1_contraction.tex` l.107–114, placed after the proof because it refers to the pointwise
paragraph). Checked against the proof, all three points hold:
1. The proof uses $\mathcal E_2(q)$ only through this second-moment inequality, for the pairs $a=\hat\alpha-\alpha^*$,
   $u=\beta(\theta)-\bstar$ of a draw outside $\mathcal U_t$ (pointwise paragraph, l.82–85). ($\mathcal E_1$ is used separately,
   only for retention, l.77–79; Lean has retention as its own conjunct of $G$.)
2. Such a $u$ has $\abs{\supp u}\le\min\{p,\sz+\abs S\}$; on $\mathcal E_1$, $s_0^{\rm ret}=\sz$, so $\abs S\le\sz+j_t$
   (definition of $\mathcal U_t$) and $\abs S\le m_n(t)$ (l.79–81); hence
   $\abs{\supp u}\le\min\{p,\sz+m_n(t),2\sz+j_t\}$. The inequality on supports $\le\min\{p,\sz+m_n(t)\}$ (paper, via the
   condition on $q$) or $\le2s+j_t\ge2\sz+j_t$ (Lean) covers every support the proof uses.
3. $\mathcal E_2(q)$ gives the inequality for $\abs{\supp u}\le q$ by the centring $a'=a+u^\top\E x$, $w_j=u_j\sd(x_j)$
   (l.82–85). This is Lean's `E2_raw` (`Lean/SmcBvs/ThmD/E2Raw.lean` l.20, on `origin/lean/thm1-short-o1`: finite second
   moments, positive variances and $\mathcal E_2(q)$ in standardised coordinates give the raw inequality for
   $\abs{\supp u}\le q$). Clause 2 is where the paper's window meets Lean's `window_O1` (l.52:
   $2s+\lceil32t/\log n\rceil\le\lceil C_qM\log n\rceil$ for $0\le t\le M\log n$, $M\ge1$, $\log n\ge3$).
   Finite coordinate second moments (`MemLp … 2`) give integrability of the square. On the good design set,
   `dist1_good` separately assumes the displayed empirical bound.

**Where the design event sits.** In Lean the design set $G$ of `dist1_good` stays arbitrary, and
$\mathcal E_1\cap\mathcal E_2(q_n(M))$ enters through Theorem 1's design event, which is shown to lie in $G$. The paper puts
$\mathcal E_{\rm des}(q)$ among the proposition's four events instead (and its failure in the remainder). The two agree
on what the proof uses: the same retention, the same second-moment inequality on every support a draw outside
$\mathcal U_t$ can have, and the failure of the design event counted once in Theorem 1 (inside $\mathcal E^{+c}$ in the paper;
inside $\{X\notin G\}$ in Lean).

**Not changed, as ordered:** the proposition's condition stays $\min\{p,\sz+m_n(t)\}\le q$ (chain through
$\abs S\le m_n(t)$), not Lean's $2s+j_t$.

**Noted, outside this brief:** Lean's `dist1_good` sets $C_T=4[34(A+9)+2]$, $M_{0s}=\max\{M_0,2s\}$ and onset
$\max\{n_X,1600\}$, against the paper's $C_T=4[34(A+7)+8]$, $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$ (Astra CPA finding 4 already
records the $C_T$ difference). The signed Lean statements are existential in the constants, so this does not affect them;
it is one more place where "the paper visibly matches the Lean form" holds in structure but not in numerical witnesses.

## 7. Compile
`python tex/measure.py tex_wp/_shim.tex tex_wp/O1a/<file>.tex` from the repo root:
- `O1a/T1_contraction.tex` (with the remark): 2 pp, 0 errors, 0 overfull boxes (18 undefined references, outside the unit).
- `O1a/T1_thm1.tex`: 4 pp, 0 errors, 0 overfull boxes (43 undefined references, outside the unit).
