# T1_contraction — notes (writer W2, Team T1, 2026-12-08)

Files: `T1_contraction.tex` (transfer lemma, setting, `prop:B-contract`, its proof), `T1_alt_E2.tex` (alternate
pointwise paragraph, uncounted). Both compile with `measure.py`: **3 pp** and **1 pp**, 0 errors, 0 overfull boxes
(12 and 4 undefined references to labels outside the unit, expected).

Rulings applied: owner rule, R1 (constants exact), R2 (§A.1 notation), labels kept, **R3 hold LIFTED by the T1 lead
during the run** (statement narrowed to unit noise and $\kappa_0=\tfrac12$; "General noise variance" removed), transfer
lemma kept, two support symbols ($r$ retained, $\sz$ population).

## (a) Correspondence table

| Old location | New location | Kind | Why the mathematics is unchanged |
|---|---|---|---|
| A0i:684–697 `lem:B-aux-transfer` statement | T1_contraction:1–13 | UNCHANGED | verbatim; same $\eta_n^2(d,\delta)$ |
| A0i:699–701 class $\mathcal W$, $\mathcal W_0$, $\hat\Px$ | 16–18 | WRITING | same classes; the threshold is renamed $r\to\tau$ (bound variable) because $r$ is now the retained size |
| A0i:703–709 number of traces | 20–25 | WRITING | same VC-dimension, Sauer, BBL05 §3, union over $\binom pd\le p^d$ supports, count $p^d(N+1)^{2(d+1)}$ |
| A0i:711–718 relative deviations | 27–31 | WRITING / EXACT-CITATION | same citation (Anthony–Shawe-Taylor 1993 via BBL05 Thm 5.1), $N=2n$, same AM–GM step; the displayed consequence is put inline |
| A0i:720–725 all real parameters | 33–38 | WRITING | same rational approximation $(a_k,u_k,\tau_k)$, same $\epsilon_k$, same two inclusions, Fatou |
| A0i:727–729 integration | 40–41 | WRITING | same layer-cake formula |
| A0d:123–128 setting paragraph | 44–53 | WRITING (+ two symbols) | same law; $\varepsilon_i\sim\Normal(0,1)$ (unit noise, R3 lifted); "the true model and its size are those of $\vartheta^*$" made explicit: $r:=\abs{\supp\vartheta^*}=\abs{R\cap\supp\bstar}\le\sz$ |
| A0d:130–139 existential statement + display | 55–66 | TANGENT (R3 lifted) | general $\kappa_0$, general $\sigs^2$ cut; the names $c_{\rm ct},C_{\rm ct},C'_{\rm ct},M_{\rm ct},n_{\rm ct}$ kept and now *defined* with the former "Moreover" values; display `eq:B-contract` verbatim |
| A0d:140–142 "Moreover" clause | 56–60 | DUPLICATE→merged | becomes the statement itself: $c_{\rm ct}=\frac12$, $C'_{\rm ct}=33$, $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$, $C_T=4[34(A+7)+8]$, $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$ (the last two were stated only in the old proof, A0i:802–803); range $t\le n^{1-\kappa_0}=\sqrt n$ |
| A0d:143–153 four events, good event, $t\ge16$ | 67–76 | UNCHANGED | same four events and probabilities |
| A0d:156–158 remark on $\mathcal E^{\rm int}_t$ | — | TANGENT | motivation only; the role of $\bar\varepsilon$ is visible in the pointwise paragraph (Lemma B-hell(b)) |
| A0i:733–742 unit-noise constants and events | 80–84 | BOOKKEEPING | constants now fixed in the statement; $\mathcal E^{\rm int}_t$ defined once (statement); same $j_t$, $d_{\rm tr}=\min\{p,2\sz+j_t\}$, $\mathcal E^{\rm tr}_t$, same two probability bounds |
| A0i:744–757 fixed design given the design, $\mathcal E^{\rm post}_t$ | 86–94 | WRITING | same decomposition of $\yr$, same appeal to B-score(e),(h); displays made inline; size clause of $\mathcal U_t$ named as $\abs S>r+j_t$ (two symbols) |
| A0i:758–771 measurability, Tonelli, Fubini | 96–107 | WRITING | same Borel stratification by retained set $R$, same continuity/closed-condition argument, same representation of the draw (B-score(h)), Tonelli, Fubini; the null constant-response set is now named explicitly as $\P_e$-null (it was implicit) |
| A0i:773–775 (draw, $\abs S$ bound) | 109–111 and 128–129 | WRITING (+ two symbols) | split: the draw is taken at the head of the pointwise paragraph; $\abs S\le r+j_t\le\sz+33t/\log n$ (one sentence: $r\le\sz$, $j_t\le33t/\log n$) moved to the good-event paragraph |
| A0i:775–792 pointwise step (B-hell(a), support, transfer, B-hell(b), $\eta_n^2\le C_Tt/n$) | 109–126 (**one isolated paragraph** "The pointwise bound.") | WRITING (+ two symbols) | same steps and inequalities; $\abs{\supp u}\le\min\{p,\abs S+\sz\}\le\min\{p,r+j_t+\sz\}\le d_{\rm tr}$ made explicit; $\min\{1,z\}\le z$ named; ends with the bound $d_H^2\le(\sigma^2-1)^2+\bar\varepsilon^2/2+\norm{X_S\vartheta_S-\mu}^2/(2n)+\eta_n^2$, $\eta_n^2\le C_Tt/n$ |
| A0i:789–796 final $d_H^2$ bound, $C_{\rm ct}$, image under B-scale(f) | 128–133 | WRITING | same sum $(C_X^2+1+C_X/2+C_T)t/n$; the three inputs $(\sigma^2-1)^2\le C_X^2t/n$, $\norm{\cdot}^2\le C_Xt$, $\bar\varepsilon^2\le2t/n$ written out; uses only the conclusion of the pointwise paragraph |
| A0i:798–803 probability bound | 135–139 | UNCHANGED (wording) | same inclusion, same union bound $e^{-t}+2e^{-t}+2e^{-t/2}$, $3e^{-t}\le e^{-t/2}$ for $t\ge16$ |
| A0i:805–812 general noise variance | — | DUPLICATE (R3 lifted) | Theorem 1's Step 1 does the scale reduction before applying the proposition (ZC-3) |
| (new) | T1_alt_E2:14–31 | ALTERNATE (O1a, uncounted) | see §(f) |

## (b) Lines before → after

| Item | Before | After |
|---|---|---|
| Transfer lemma (statement + proof) | 47 (A0i:684–730) | 42 (1–42) |
| Setting paragraph | 6 (A0d:123–128) | 10 (44–53) |
| Proposition statement | 25 (A0d:130–154) | 23 (55–77) |
| Remark after statement | 3 (A0d:156–158) | 0 |
| Proof | 82 (A0i:732–813) | 62 (79–140) |
| **Statement + proof** | **116 (+4 blank/sep ≈ 120)** | **97 (44–140)** |
| **Unit total** | **≈ 167** | **140** |
| Alternate paragraph (uncounted) | — | 18 tex lines + 13 comment lines |

## (c) Removed, with reason
1. General $\kappa_0\in(0,1)$, general $\sigs^2$, existential constants depending on $\sigs^2,\kappa_0$ (A0d:131–133): TANGENT, R3 lifted by the lead.
2. "Moreover" as a separate clause (A0d:140–142): merged into the statement (DUPLICATE).
3. "General noise variance" (A0i:805–812, 8 lines): DUPLICATE of Theorem 1 Step 1 (ZC-3).
4. Remark A0d:156–158 on the role of $\mathcal E^{\rm int}_t$: TANGENT.
5. Duplicate definition of $\mathcal E^{\rm int}_t$ inside the proof (already in the statement): DUPLICATE.
6. Pointer "(Section `sec:B-cited-proofs`)" in the statement: BOOKKEEPING (statement now sits with its proof).
7. Displays turned inline: $\yr$ decomposition, $\mathcal E^{\rm post}_t$, the transfer consequence $\Px(C)\le2\hat\Px(C)+\eta^2$.

## (d) Labels
Kept: `lem:B-aux-transfer`, `prop:B-contract`, `eq:B-contract`. Dropped: none. Created: none.
Cited (outside the unit): `lem:B-aux-core`, `lem:B-score`, `lem:B-hell`, `lem:B-scale`, `def:B-fd`, `eq:th-dens`;
the alternate unit also cites `prop:B-conc`. `eq:B-aux-CX` is no longer cited from the statement (the constants are
named as "those of Lemma B-aux-core").

## (e) Doubts / things found in the source (not fixed silently)
1. **Tuple of the fixed-design lemma.** Per the lead, the statement uses $(A,\mathsf B,\mathsf B',\min\{c_D,1\})$, i.e. it
   assumes the other writer removes $\kappa_0$ from `lem:B-aux-core` (fixing $\kappa_0=\frac12$). If that lemma keeps
   $\kappa_0$ in its tuple, insert "$\kappa_0=\frac12$" in line 57. Values unchanged either way.
2. **$p$ inside $m_n(t)$, $K$ and (ND) for a partially retained design.** The source says only that "the true model and
   its size are those of $\vartheta^*$"; for the fixed design the number of columns is $p_{\rm ret}$, so $K$, $m_n(t)$ and
   the index set of (ND) are presumably formed with $p_{\rm ret}$. The source does not say which; I kept its wording
   (now with $r$). Worth one word from the lead/core writer ("formed from $(n,p_{\rm ret},r)$"). [Settled 2026-12-09 by the fix at l.50–52, see the last section.]
3. **Null constant response.** The source uses that $\{\yr$ constant$\}$ is $\P_e$-null for each design with
   $p_{\rm ret}\ge2$ only implicitly (via the fixed-design convention, A0d:22–23). I state it in one clause (line 100–101).
   Reason: $\{\yr$ constant$\}=\{P^\perp_{\one}\varepsilon=-X\vartheta^*\}$, a point for a nondegenerate Gaussian on $\one^\perp$.
4. **Bound variable renamed** $r\to\tau$ in the transfer lemma (clash with the retained size $r$). No other notation changed.
5. **A0i:402–406** (intro paragraph "three parts…") is outside this unit but now inaccurate (the proof is placed with the
   statement); whoever writes that section should drop it.
6. The size claim of the display: $\abs S>\sz+33t/\log n\Rightarrow\abs S>r+j_t$ holds also for $p_{\rm ret}<p$, since
   $r\le\sz$ — the one sentence at line 128–129 (Astra finding 2) replaces a support lemma.

## (f) Alternate unit `T1_alt_E2.tex` (O1a) — verification and what else changes
Checked against the tex, every inequality closes:
- On $\mathcal E_1$: $d_j^2\ge\Var(x_j)/2>0$ (A0d:78), so all $p\ge2$ columns are retained, $r=\sz$.
- Draw $\notin\mathcal U_t$, $S\in\Om$: $\abs S\le\sz+j_t$, hence $\abs S\le m_n(t)$ by core (2c) (A0i:520–523; needs
  $\log n\ge8$, true for $n\ge n_X$). The chain does **not** pass through $\sz+j_t\le m_n(t)$ (Astra finding 3).
- $t\le M\log n$, A2 ($\sz\le s$), B-conc(g) (monotone and $m_n(M\log n)+s\le\lceil C_qM\log n\rceil$):
  $\abs{\supp u}\le\min\{p,\sz+\abs S\}\le\min\{p,s+m_n(M\log n)\}\le q_n(M)$.
- $a'=a+u^\top\E x$, $w_j=u_j\sd(x_j)$: A4 gives $0<\Var(x_j)<\infty$, so $\E\zeta=0$ and $\E_x\Delta^2=a'^2+\Var(w^\top\zeta)$
  (also for $u=0$); on $\mathcal E_2(q_n(M))$ (A0d:81, $\abs{\supp w}\le q$) this is $\le\frac2n\sum_i\Delta(x_i)^2$.
- Then $\E_x\min\{1,\Delta^2/4\}\le\frac14\E_x\Delta^2\le\frac1{2n}\sum_i\Delta_i^2=\bar\varepsilon^2/2+\norm{X_S\vartheta_S-\mu}^2/(2n)$ by B-hell(b): the
  present conclusion with $\eta_n^2=0\le C_Tt/n$; $C_{\rm ct}$ unchanged (O1a).

What ELSE changes if it replaces the pointwise paragraph (also in the tex preamble comment):
1. `prop:B-contract` is no longer distribution-free: it gains A2, A4 at the window of $q_n(M)$, a level $M$ with
   $M_{\rm ct}\le M\le\sqrt n/\log n$ (B-conc(d)), the range $M_{\rm ct}\log n\le t\le\min\{\sqrt n,M\log n\}$, and an onset
   $\ge n_B(s,A,L)$ and the A4 threshold; its constants may then depend on $(s,L)$.
2. $\mathcal E^{\rm tr}_t$ is replaced by $\mathcal E_{\rm des}(q_n(M))$ (Theorem 1 already works on the smaller
   $\mathcal E^+_{\rm des}(q_n(M))$); its bound $e^{-t}$ by $\P\{\mathcal E_{\rm des}^c\}\le4pe^{-c_1n/L^4}+e^{-c_2n/L^4}$
   (B-conc(a),(c),(d)); the remainder "$3e^{-c_{\rm ct}t}$" becomes "$2e^{-t}+2e^{-t/2}+\P\{\mathcal E_{\rm des}(q_n(M))^c\}$"
   and the second item of the four-event list changes.
3. $d_{\rm tr}$, $\eta_n^2$, `lem:B-aux-transfer` (42 lines) and its two outside citations leave; $C_T$ stays as slack.
4. The proof of Theorem 1 (which consumes the four events) counts $\mathcal E_{\rm des}^c$ once inside its
   $\mathcal E^+_{\rm des}$ bound instead of $\mathcal E^{\rm tr}_t$, and must check $t\le M\log n$ where it applies the
   proposition. Per Astra (finding 2) it applies it at $C_{\rm ct}\sqrt{t/n}=\epsilon_n$, i.e. $t=M\log n/C_{\rm ct}^2\le M\log n$
   since $C_{\rm ct}\ge1$ — so the range holds; the lead should confirm against the Theorem 1 writer's text.
5. The alternate paragraph cites a **step of a proof** (core (2c)); if the core writer relabels its steps, (2c) must keep
   its letter or the one-line reason ($32/\log n\le3/\log2$ for $\log n\ge8$, and $\abs S\le K$) is restated here.
6. Lean: per Astra finding 4, the Lean contraction lemma's signature and caller change (not sized here).

## Changes after the checks (2026-12-09)

Fix applied to `T1_contraction.tex` by the lead (pairs: `tex/fixes_cpb.py`; `git diff c0c60397 298f244f`). Line numbers are
those of the file as it stands now (140 lines; 138 when delivered). Every line reference of section (a), (b), (e) above was
re-derived from this file on 2026-12-09.

| Line (now) | What changed | Source of the fix |
|---|---|---|
| 46 | "$p\le n^A$, $A\ge1$": the range of $A$ is stated, so that the call to the core is self-contained | Astra major 2 |
| 46–48 | The coded truth is defined coordinatewise on the retained columns: $\vartheta^*:=(d_j\beta^*_j)_{j\in R}$ (instead of "$\DX\bstar$ restricted to $R$"), with $\mu:=P^\perp_{\one}\Xr\bstar$ and the added reason "a removed column is constant in the sample, so $\mu=X\vartheta^*$" (one line added) | Astra major 2 |
| 50–52 | "In (C), (ND) and $m_n(t)$ the design is the retained one: the true model is $\supp\vartheta^*$, its size is $r$, and $p$, $K$ there are $p_{\mathrm{ret}}$ and $\min(p_{\mathrm{ret}},\lfloor n/2\rfloor)$, as in the prior" (one line added). This settles doubt (e) 2 | Astra major 2; CHECK_F3 B3-F1 (optional) |

Net effect: the setting paragraph has 10 lines (was 8) and everything after l.49 moved down by 2.
