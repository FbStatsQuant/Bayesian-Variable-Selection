# Commit 1 (zero-Lean), lead theorist's files: `A0e_design.tex`, `A2_thm2.tex`

Lead (Fable 5.2), 2026-12-09. Items Z1, Z2, Z5 and the `A0e` part of Z6 of `PLAN.md`. Z2 was added after the
pre-check (`PRECHECK.md` I7): it closes a gap between the paper and Lean (§2, step 5).
Gates on the working tree with the other writers' edits present: `build_check.sh` 0 errors, 0 undefined, 0 multiply
defined, 190 pp; `lock_check.py` PASS (26 protected labels identical, incl. `lem:B-des` and `app:thm2`). LF endings.

## 1. What changed

### `A0e_design.tex` (215 → 216 file lines; printed text −2 lines)
| Old | New |
|---|---|
| `lem:B-aux-subg` (crosswalk, unused) | deleted |
| `lem:B-window`, proof 8 lines | statement identical; proof 7 lines |
| chain `eq:B-aux-zeta`, `eq:B-aux-centred` inside the proof of `lem:B-des`(e) | **new Lemma `lem:B-gram`** (Gram form of the lower isometry), placed before `lem:B-des`: on $\mathcal E_{\rm des}(q)$, $u^\top G_Tu\ge\frac n4\lambda_{\min}\{\operatorname{Corr}(x_T)\}\lVert u\rVert^2$ for $1\le|T|\le q'$. **Floor form only** (`PRECHECK.md` I5): this is what Lean's `gram_floor_one` exports (at $c_\psi:=n\lambda_{\min}$; trivial when it is 0). The quadratic-form inequality $u^\top G_Tu\ge\frac n2(\Theta_Tu)^\top\operatorname{Corr}(x_T)(\Theta_Tu)$ appears only as a step of the proof; it becomes a statement in commit 2 (R2) with a Lean re-export. Both old labels kept. This is PLAN's item "(vi)" |
| `lem:B-des` statement (events, estimates (a)–(g), (P), (P$^+$), (i)–(v)) | **identical** (see §3) |
| proof of (a), (c) | one paragraph, same content |
| proof of (b), Probability: repeats the Chernoff display of `A2:sampvar` for $\xi_i$ | cites the bound for $\P(W\ge\frac43)$ in the proof of `A2:sampvar`, which uses only that its variables are i.i.d., have second moment 1 and the sub-Gaussian bound; $\sum_i(\mathsf u_i-\bar{\mathsf u})^2\le\sum_i(\mathsf u_i-\E\mathsf u_1)^2$ replaces the step through $\bar\xi$ |
| proof of (e), 15 lines | two lines from `lem:B-gram` |
| proofs of (d), (f), (g), (P), (P$^+$), (i)–(v) | unchanged |
| paragraph "The level $M=1$" | deleted; its content is in the proof of `A2:design` (o) ($1\le\sqrt n/\log n$ for $n\ge3$; window $c=C_q+1$ is in the statement of `A2:design`) and in Cor 3's own text (`A5` 518–520) |

Printed lemma numbers do not move: Lemma A.20 is now the window, A.21 `lem:B-gram`, A.22 `lem:B-des` as before.

### `A2_thm2.tex` (500 → 496 lines, 46,656 → 45,509 bytes, about −0.25 pp; Z2 adds 11 lines)
| Old (line numbers at a504edfa) | New |
|---|---|
| 5–29: statement pointer, organisation, "Where each assumption enters", Plan, source sentence, Notation | statement pointer; one Plan paragraph (with the assumption behind each of (E), (F$_\lambda$), (F$_w$), BM); source sentence; Notation |
| 24–25: "… they are listed at the end of this section" | "The only cited result is this pair of tail bounds; the other facts used without proof are elementary and standard." (O-3 ruling: pointer dropped) |
| 33–34: Part B recalls `A2:sampvar`, `A2:isometry` | Part B recalls Section `sec:B-design`: $\mathcal E_0$, $\mathcal E^+_{\rm des}(q)$, $g_0$, $M_E=2\bar\kappa$, $n_B$ |
| `A2:design`: $\mathcal A_n:=\mathcal E_1\cap\mathcal E_2(q_n)$, $M_E:=2s^2\bar\kappa/\varphi^2$, own definition of $n_B$ | $\mathcal A_n:=\mathcal E^+_{\rm des}(q_n)$, $q_n=q_n(1)$; $M_E=2\bar\kappa$, $g_0$, $n_B$ of `lem:B-des` |
| (o) $P(\mathcal A_n^c)\le4pe^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ | (o) $P(\mathcal A_n^c)\le5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ (`lem:B-des`(P$^+$)); the printed bound and $n_{C_q+1}$ are unchanged |
| items (i)–(iv), (vi), (vii) | identical text |
| proof (o): own window computation, `A2:sampvar`, `A2:isometry` | hypotheses of `lem:B-des` checked at $q=q_n(1)$, then (P$^+$) |
| proof (i) | `lem:B-des`(i) |
| proof (ii) (`A2:snr`): A7$'$(a) and the triangle inequality | `lem:B-des`(iv): $\lVert\mu\rVert^2\le2\bar\kappa(n-1)$ on $\mathcal E_0$ (A6) |
| "An identity", (B.1) | `lem:B-gram` |
| proof (iii): (B.1) + A7$'$(a) | `lem:B-gram` + A7$'$(a) |
| proof (iv): (B.1) + A5 | `lem:B-des`(iii) |
| size check, proofs (vi), (vii) | unchanged; (vii) adds that $\mathcal E_0$ is a continuous condition |
| $m^\sharp_n$ = cutoff of `A2:weights`(d), the least $m\ge s_0$ with $R_m\le n^{-(s_0+2)/2}$ | **Z2:** $m^\sharp_n:=m_n(0)$, display (C.0) `A2:eq:cut` in the opening, with its three properties proved there ($s_0\le m^\sharp_n\le K$; $R_{m^\sharp_n}\le n^{-(s_0+2)/2}$; $m^\sharp_n+s_0\le C_m\log n$, new $C_m=3s_0+1+\{s_0(A+1)+2\}/\log2$). The six citations of `A2:weights`(d) point to (C.0). `A2:weights` itself (file `A0t`, protected) is untouched; its item (d) is no longer used and goes in commit 2 |
| size check in `A2:design`: $s_0+m^\sharp_n\le C_q\log n$ through $C_m$ | through `lem:B-des`(g) at $M=1$: $s_0+m_n(0)\le s+m_n(\log n)\le\lceil C_q\log n\rceil$ |
| Part C otherwise | unchanged (the internal $C_m$, hence $\bar\delta_n$ and $n_0$, changes value) |
| Part D Steps 1–7, (M) | unchanged except "as in Lemma `A2:design` and before it" in Steps 2–3 |
| Step 8, rule "$\mathrm{PIP}_j>q$" (l.487–490) | **kept** (O-3 ruling), same content in five lines: claim first, then the proof, then the general inequality of `A2:summaries`(1) |
| Step 8, "In-probability form", "Constants in Corollary 1" | one paragraph, same content |
| l.498–500 "Facts used without proof" | **dropped** (O-3 ruling); the Laurent–Massart sentence is in the opening |

Removed labels (referenced nowhere): `lem:B-aux-subg`, `A2:snr`, `A2:eq:B.1`. New label: `lem:B-gram`.

## 2. Old → new step map (mathematics)

1. Design event of Theorem 2: $\mathcal E_1\cap\mathcal E_2(q_n)$ → $\mathcal E_1\cap\mathcal E_2(q_n)\cap\mathcal E_0$. Probability
   bound: $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$ (`lem:B-des`(P$^+$); $c_2<c_1$, $p\ge2$).
2. Energy: $\lVert\mu\rVert\le\sqrt{2(n-1)}\,s\sqrt{\bar\kappa}/\varphi$ (A6, A7$'$(a), $\mathcal E_1$) → $\lVert\mu\rVert^2\le2\bar\kappa(n-1)$
   (A6, $\mathcal E_0$). $M_E$: $2s^2\bar\kappa/\varphi^2$ → $2\bar\kappa$ (smaller, since $s\ge1\ge\varphi$). Proposition `A2:FD` is used with
   this $M_E$; $C^\circ$, $n^\circ$, $C_E$, $n_E$ keep the dependence $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ of the statement.
3. Floors: one inequality (`lem:B-gram`) gives $c_\psi/4$ under A5 and $n\varphi^2/4$ under A7$'$(a); before, it was
   written in `A0e` (proof of (e)) and again in `A2` ((B.1)).
4. Everything downstream of `A2:design` (o), (i)–(iv), (vi), (vii) is untouched.
5. **Gap fix (Z2).** Before: the paper's $m^\sharp_n$ was the least admissible cutoff, Lean's `msharp` is
   `mcut n p s0 K 0` $=m_n(0)\ge$ the paper's. So (F$_w$) was asked on fewer sets in the paper, the class
   $\mathcal X_n(p)$ was larger than Lean's `FDClass`, and Proposition `A2:FD` was stated on more designs than Lean
   proves. Now the two cutoffs are the same object. The proof of Part C uses only the three properties listed above,
   so no step changes; Part B's (iv) asks the floor on more sets, all inside the same window $q_n$.

## 3. Deviation from the brief: the estimates (a)–(g) of `lem:B-des` are NOT dissolved

`lock_check.py` protects the whole statement environment of `lem:B-des` (Pod 1 as-stated list), and the items (P),
(P$^+$), (iii), (iv), (v) refer to (b), (d), (e), (f) by letter, so they cannot stay verbatim once (a)–(g) go. I kept the
statement identical and added the Gram inequality as its own lemma instead of an item (vi). Cost: the planned
`A0e` saving of Z1 (about 28 statement lines, 0.45 pp) is not realised; `A0e` is flat.
**To get it,** the manager must allow an item-level lock for `lem:B-des` (events, (P), (P$^+$), (i)–(v) kept up to the
letter references), and coordinate with Pod 1 and Cor 3, who cite only the events and (P$^+$), (i)–(v). I can then do
it in about 20 minutes: each of (P)–(v) gets the hypothesis its letter stood for, and the proof keeps its present order.

## 4. Savings against the plan

| | Plan (Z1 + Z5 in these files) | Done | Why |
|---|---|---|---|
| `A0e` | −40 to −55 lines | −2 printed lines | §3 (lock) |
| `A2` Part B | −30 to −38 lines | −16 | the lemma's items stay until R2 |
| Z2 | −10 lines (by deleting `A2:weights`(d)) | +11 | `A2:weights` is protected and in another writer's file; the definition is added in `A2`, (d) is deleted in commit 2 |
| `A2` opening and Part D | −35 to −50 lines | −9 | O-3: the rule stays; the facts list (3 long lines) went |
| **Total** | 1.4–1.9 pp | **about 0.2–0.3 pp** | |

## 5. Lean

None needed. `ThmS/Design.lean` (`design_step`) already works on `EdesPlus` at `qwin n p s A 1` with
`FDClass … (2κ̄) (φ/2) (c_ψ/8)` and takes (E) from `BR_E`; (F$_\lambda$) is `gram_floor_one`, which is `lem:B-gram`
specialised (stated in the floor form for that reason). `msharp` is now the paper's $m^\sharp_n$ (Lean's route choice
R4 is no longer a deviation). `PAPER_DELTA_thm2.md` row R1 (paper $M_E=2s^2\bar\kappa/\varphi^2$ vs Lean $2\bar\kappa$) can be closed.
The dropped list of elementary facts and the kept "$\mathrm{PIP}_j>q$" rule have no Lean counterpart.

## 6. Requests to other writers
See `REQUESTS.md` (one stale pointer in `A0b_notation.tex`).
