# SYMBOLS_FINAL — binding dictionary, §A.1 (legacy) notation → working proofs' notation

TR1, Team T1, 2026-12-08 ~23:45 CST. Binding for the transliteration of `T1_core.tex`, `T1_contraction.tex`,
`T1_alt_E2.tex`, `T1_design.tex`, `T1_scale_hell.tex`. Pure change of symbols: no mathematics, no reordering.

Sources of the target names (the "working proofs' notation"):
- **WP-A1** `Manuscript/jrssb_draft/appendix/A1_thm1.tex` l.21–46 (conventions) — and l.91–118 only where quoted below;
- **WP-A2** `Manuscript/jrssb_draft/appendix/A2_thm2.tex` l.33–40 ("Standing notation"), Part A l.45–203, Part B l.204–388;
- **WP-T1** `Theory_work/Dept/short/t1/tex/T1_thm1.tex` (preferred when two target names exist);
- **LEG** = legacy table `Manuscript/jrssb_draft/appendix/A0b_notation.tex` (Tables B-not-1..4, scale table l.150–162);
  macros: `Manuscript/jrssb_draft/macros.tex`, `main.tex` l.72 (`\Ps`=$P^*$), l.80 (`\pret`=$p_{\mathrm{ret}}$).

Inventory: scripted (`\cmd` tokens and single letters carrying `_`/`^`, comments stripped) over the five units; every
symbol that occurs is in a row below or is a generic TeX operator (`\le`, `\frac`, `\norm`, `\abs`, `\log`, …), which
is unchanged. Unit codes: **co** = T1_core, **ct** = T1_contraction, **E2** = T1_alt_E2, **de** = T1_design,
**sh** = T1_scale_hell.

## 1. Symbols that CHANGE

| # | object | §A.1 form (source) | working form (source) | units | note |
|---|---|---|---|---|---|
| C1 | centring matrix $I_n-\one\one^\top/n$ | `P^\perp_{\one}` $P^\perp_{\mathbf 1}$ (LEG tab.1; macros n/a) | `C` $C$ (WP-A1 l.24; WP-A2 l.33) | co, ct, de, sh | **clash**: bare $C$ = centring only. All constants keep a subscript ($C_X$, $C_{X,k}$, $C_T$, $C_{\rm ct}$, $C'_{\rm ct}$, $C_q$, $C_\star$, $C_1$). The VC sets of the transfer lemma (ct, proof of `lem:B-aux-transfer`: $C$, $C_{a,u,\tau}$, $C_k$) are renamed **$W$, $W_{a,u,\tau}$, $W_k$** (members of the class $\mathcal W$). `\one^\perp` (the hyperplane) is unchanged. |
| C2 | coded true coefficients $D\beta^*$ (response scale, retained columns) | `\vartheta^*` $\vartheta^*$ (LEG tab.3; co l.3; ct l.47) | `\theta^*` $\theta^*$ (WP-A1 l.35, l.80) | co, ct, de, sh | **θ/ϑ swap, see §3.** Also `\vartheta^*_j`, `\vartheta^*_S`, `\vartheta^*_{\Sz}`, `\vartheta^{*2}_j`. |
| C3 | response-scale coefficients of a draw | `\vartheta_S`, `\vartheta`, `\vartheta_j` (LEG scale table) | `\theta_S`, `\theta`, `\theta_j` (WP-A1 l.28–29) | co, ct, E2, sh | §3. Includes `\beta(\vartheta)`→`\beta(\theta)`, `\hat\alpha(\vartheta;\cdot)`→`\hat\alpha(\theta;\cdot)`, `f_{S,\vartheta,\sigma^2}`→`f_{S,\theta,v}`, `X_\emptyset\vartheta_\emptyset`→`X_\emptyset\theta_\emptyset`. |
| C4 | response-scale variance of a draw | `\sigma^2` *when it is the variance component of a response-scale draw* $(S,\vartheta_S,\sigma^2)$ (LEG scale table) | `v` (WP-A1 l.28–29; l.113–116 `(v-1)^2`) | co, ct, E2, sh | **context-dependent (by hand).** Rule: $\sigma^2$ paired with $\vartheta$ (draw, its IG law, $\abs{\sigma^2-1}$, $(\sigma^2-1)^2$, $\sigma^2\mathsf M_S$, fitted density $f_{S,\vartheta,\sigma^2}$) → $v$; $\sigma\mathsf M_S^{1/2}e'$ → $\sqrt v\,\mathsf M_S^{1/2}e'$ (forced). $\sigma^2$ **kept** in the original-units draw $(S,\beta,\sigma^2)$, in $\sigs$, $\sigma_\circ$, $\sigma_\dagger$, $\tilde\sigma^2$, $\sigma$ of A1, and generic Normal variances. |
| C5 | standardised-scale coefficients | `\theta_S`, `\theta` (LEG scale table) | `\vartheta_S`, `\vartheta` (WP-A1 l.27) | sh (l.37, 39) | §3. Not present in co/ct/E2. |
| C6 | standardised-scale variance | `v` (LEG scale table) | `\tau^2` (WP-A1 l.27) | sh (l.37, 39) | §3. **clash** $v$: after the change $v$ = response-scale variance only. |
| C7 | column sample s.d. (divisor $n-1$) | `d_j` $d_j$ (LEG tab.1) | `\hat s_j` (WP-A1 l.25; WP-A2 l.34) | E2, de, sh | $\hat s_j$ vs $s$, $s_0$, $s_y$: distinct (hat + index $j$). |
| C8 | diagonal of column s.d. | `\DX` $D_X$ (macros l.59) | `D_x` $D_x$ (WP-A1 l.35; WP-A2 l.35) | ct, de | $D_x$ (diag) vs $D_S$ (determinant, C11) vs $D_n$ (data, C10): subscripts $x$ / set / $n$, as in WP-A2. |
| C9 | standardised response | `y` $y$ (LEG tab.1) | `\tilde y` (WP-A1 l.26; WP-A2 l.36) | co (l.97), sh (l.37) | **clash** with the transformed raw response `\tilde y^{\mathrm r}` of `lem:B-scale` (sh): kept; resolution: $\tilde y$ *without* superscript r = standardised response; $\tilde y^{\mathrm r}$, $\bar{\tilde y}^{\mathrm r}$ = transformed raw response and its mean. Generic $y$ (row response, density argument) unchanged. |
| C10 | data set | `\Dn` $\mathcal D_n$ (macros l.53) | `D_n` (WP-T1 l.20; WP-A2 l.52) | ct | `\Dn^{\mathcal C}` (de/sh if any) → `D_n^{\mathcal C}`. |
| C11 | determinant ratio $\det H_S/\det(G_S+I)$ | `\mathsf D_S` (LEG tab.1) | `D_S` (WP-A2 l.38; WP-A1 l.476–477) | co, ct, de | also `\mathsf D_{\Sz}`, `\mathsf D_{\Sz\cup J}`, `\mathsf D_{T_l}`. |
| C12 | residual quadratic form $\tilde y^\top(I-\mathsf M_S)\tilde y$ (standardised) | `\SSq_S` $\mathrm{SS}_S$ (macros l.65) | `Q_S` (WP-A2 l.38) | co, ct | **clash check:** the core's `\mathsf Q_S`$=\mathsf y^\top(I-\mathsf M_S)\mathsf y=s_y^2Q_S$ (response scale) has no working name and is **kept sans-serif** (`\mathsf Q_S`); $Q_S$ (italic) = standardised form only. |
| C13 | law of the data | `\P^*` $\mathbb P^*$ (LEG l.13) | `\Ps` $P^*$ (WP-T1 passim; main.tex l.72) | ct | `\P` (row law) and `\P_e` unchanged. |
| C14 | the four events of the contraction bound | `\mathcal E^{\rm if}_t`, `\mathcal E^{\rm tr}_t`, `\mathcal E^{\rm int}_t`, `\mathcal E^{\rm post}_t` (ct l.65–71, 78–79, 92) | `G_t`, `\mathcal T_{1,t}`, `\mathcal I_t`, `\mathcal H_t` (WP-T1 l.31–32; WP-A1 l.100–112) | ct, E2 | in this order. $(\cdot)^c$ forms: `(\mathcal E^{\rm tr}_t)^c`→`\mathcal T_{1,t}^c` etc. (braces kept where the tex has them). **clash** $G_t$ (event) vs Gram $G_T$, $G_S$: kept as in WP-T1/WP-A1/WP-A2 (level $t$ vs set index); no unit uses both in one display. `\mathcal E^{\rm tr}(d,\delta)` (the transfer lemma's own event) is **kept**. |
| C15 | retained true-model size | `r` (ct l.48) | `s_0^{\rm ret}` (WP-T1 l.28; WP-A1 l.32) | ct, E2 | **clash** $s_0$/`\sz`/$r$: `\sz` renders $s_0$ = population size (= WP-T1); $r\to s_0^{\rm ret}$. `\supp\vartheta^*`→`\supp\theta^*` (= $S_0^{\rm ret}$, not given a new name: the tex never names it). |
| C16 | noise event of the core proof (local) | `\mathcal G_t` (co l.122) | `\mathcal Z_t` (new, local) | co | **clash**: WP-T1 l.116 uses $\mathcal G$ for the good event at level $t$; `\mathcal Z` is unused in the appendix. Item labels (G1)–(G3) are kept. |
| C17 | Markov events of the core proof (local) | `\mathcal H_1`, `\mathcal H_2` (co l.166, 193) | `\mathcal L_1`, `\mathcal L_2` (new, local) | co | **clash**: $\mathcal H_t$ is now the fourth contraction event (C14), and $\mathcal H_1$ would read as $\mathcal H_t$ at $t=1$. `\mathcal L` occurs only in A0h/A3 (other theorems). |

## 2. Symbols KEPT (no change)

Kept because the working notation has the same symbol (✓ = same rendering) or has no name for the object (internal).

| object | symbol (macro) | source of form | units | note |
|---|---|---|---|---|
| population true model / size | `\Sz` $S_0$, `\sz` $s_0$ | macros l.60–61; WP-T1 l.27 ✓ | all | in **co** $S_0:=\supp\theta^*$ of an abstract fixed design (its own truth); applied by **ct** with $s_0^{\rm ret}$ (C15). See §4 item 1. |
| bound on $s_0$ in the core | `\bar s` | co l.61; WP-T1 l.48 ✓ | co, ct | |
| raw design / response | `\Xr` $X^{\mathrm r}$, `\yr` $y^{\mathrm r}$ | macros l.50–51; WP-T1 l.18 ✓ | all | |
| standardised retained design | $X$, $X_j$, $X_S$, $X_T$ | WP-A2 l.35 ✓ | all | |
| true signal (centred, unit noise) | $\mu$ | WP-A1 l.299 ✓ | co, ct, E2, de, sh | |
| true coefficients, intercept, noise | `\bstar`, $\alpha^*$, $\varepsilon$, `\sigs` | WP-T1 ✓ | | |
| number of retained predictors | `p_{\mathrm{ret}}` | brief: must survive; renders as `\pret` | ct, de | not converted to `\pret` (same rendering; smallest change). |
| retained set | $R$ | ct l.46 | ct | internal. |
| model space; cap | `\Om` $\Omega$; $K$ | WP-A2 l.37 ✓ | co, E2 | $K$: WP-A2 $\min(p_{\rm ret},\lfloor n/2\rfloor)$ with $p$ for $p_{\rm ret}$ — same object. |
| Gram, $H$ | $G_T$, $H_T$ | WP-A2 l.38 ✓ | co | |
| smoother; ridge smoother | `\mathsf M_S`, `\mathsf M^{(c)}_T` | WP-A2 l.137 ($\mathsf M$) ✓; ridge internal | co, ct | **clash check** vs level $M$ (italic), $M_X$, $M_{\rm ct}$, $M_E$, $M_C$, $\mathcal M_1..\mathcal M_4$: distinct fonts/subscripts. |
| projection | $P_T$, $P_S$, $P_{X_S}$ | WP-A2 ($P_{\mathsf A}$) | co | |
| prior weight; normalised mass | $w(k)$; `\varpi` | WP-A2 l.39 ✓; $\varpi$ internal | co | $w_j$ (E2: $u_j\sd(x_j)$) is a vector coordinate, as in WP-T1 l.177. |
| prior constants | $a_0$, $b_0$ | WP-A2 ✓ | co | |
| IG shape $a_0+n/2$ | `\bar a_n` | brief: KEEP | co | WP-A2 l.39 / WP-A1 l.477 call it $\nu$; kept per brief (§4 item 2). |
| interface constants | `\mathsf B`, `\mathsf B'`, `\bar{\mathsf B}` | brief: keep (THM1.md $M,M'$ not used) | co, ct | **clash** with level $M$ avoided by keeping $\mathsf B$. |
| bad set of the core | `\mathcal U_t` | co l.83 | co, ct, E2 | WP-A1 l.106 calls it $B_X$, but that passage is replaced by WP-T1, which has no name; kept ($B_X$ would sit beside $B_n$ and $\mathsf B$). |
| fixed-design posterior | `\Pi_{X,\vartheta^*,e}` → `\Pi_{X,\theta^*,e}` | LEG tab.3 | co, ct | only the inner symbol changes (C2). |
| fixed-design internals | `\mathsf e`, `\mathsf y`, `\hat b`, `\mathsf Q_S`, `\mathsf d_S`, `\mathsf q(S)`, `\mathsf W_J`, `\mathsf H_t`, `\mathsf Y_t`, `\mathsf A_n`, `\mathsf x`, `\mathsf f`, `\mathsf m_c`, `\mathsf C_n(c)`, `\mathsf c_A`, `\mathsf u_{n,t}`, `\mathsf z`, `\mathsf v_n`, `\mathsf G`, `\mathsf G_1`, `\mathsf G_2`, $c_\sharp$, $x_k$, $j_t$, $b_\pm$, $\mathcal M_1..\mathcal M_4$, $S^+$ | co | co, ct | internal; `\mathsf H_t` (sans) ≠ $\mathcal H_t$ (C14); `\mathsf q(S)` ≠ window $q$, $q_n(M)$; `\mathsf f` ≠ density $f$. |
| core constants | $C_{X,1..8}$, $C_X$, $M_X$, $n_X$, $\eta_1$, $\eta_2$ | co l.53–68 | co, ct | internal. |
| contraction constants | $C_T$, $d_{\rm tr}$, $\eta_n^2(d,\delta)$, $c_{\rm ct}$, $C_{\rm ct}$, $C'_{\rm ct}$, $M_{\rm ct}$, $n_{\rm ct}$ | ct | ct, E2 | internal (WP-A1's $d_1$ not adopted, per brief). |
| noise of a fixed design; its law | $e$, `\P_e`, `\E_e`, $e'$ | LEG tab.3 | co, ct | internal. |
| sample-mean noise; row law; fresh-row expectation | $\bar\varepsilon$, `\Px` $P_x$, `\E_x` | LEG tab.4; WP-A1 ✓ | ct, E2, sh | |
| Hellinger objects | $d_H$, $f$, $f^*$, $f^\dagger$, $\mu^\dagger$, $\sigma_\dagger^2$, $\Delta(x)$, $\hat\alpha$, $\hat\mu$ | WP-A1 l.113–116 ✓ | ct, E2, sh | |
| scale-map objects | $a_\circ$, $\sigma_\circ$, $\mathsf T$, $\tilde f^*$, $(\tilde\alpha,\tilde\beta,\tilde\sigma^2)$, `\tilde y^{\mathrm r}` | LEG tab.4 | sh | see C9. |
| design-event objects | $\mathcal E_0$, $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_{\rm des}(q)$, $\mathcal E^+_{\rm des}(q)$, $q'$, $\zeta$, $\bar\zeta$, $\Theta_T$, $\Gamma$, `\mathsf Z_j`, `\mathsf w_j`, `\upsilon_n` | must survive (brief); WP-A2 Part B ($\zeta$, $\Gamma$) | de, E2 | `\upsilon_n` kept: WP-A2's $f(\lambda)$ would clash with the density $f$. |
| design constants | $g_0$, $c_D$, $M_E$, $M_C$, $c_1$, $c_2$, $n_B$, $L$, $c_\psi$, $\bar\kappa$, $A$, $s$, $C_q$, $q_n(M)$ | must survive; WP-T1 ✓ | de, E2 | |
| item names | (P), (P$^+$), (DG), (ND), (W), (E), (C), (G1)–(G3), (2a)–(2c), every `\label`, every item letter | brief | all | unchanged. |
| T1_thm1 events (for reference) | $\mathcal N$, $\mathcal E^+$, $\mathcal G$ | WP-T1 l.31–32, 116 | — | not in the four units; $\mathcal G$ motivates C16. |

## 3. The θ / ϑ / v / σ² / τ² clash (the two notations swap)

| scale | coefficients | variance | §A.1 (LEG) | working (WP-A1 l.27–29) |
|---|---|---|---|---|
| standardised (working model on $(X,\tilde y)$) | | | $\theta_S$, $v$ | **$\vartheta_S$, $\tau^2$** |
| response ($s_y\times$ standardised) | | | $\vartheta_S$, $\sigma^2$ | **$\theta_S$, $v$** |
| original units | $\beta_j=(\text{response coef})_j/\hat s_j$ | | $\beta$, $\sigma^2$ | $\beta$, $\sigma^2$ ($=v$ numerically) |
| coded truth $D_x\beta^*$ | | | $\vartheta^*$ | **$\theta^*$** |

So, in the target: **$\theta$ = response scale, $\vartheta$ = standardised scale; $v$ = response-scale variance, $\tau^2$ = standardised variance.**
The swap is applied simultaneously (never sequentially: a sequential replace would map $\theta\to\vartheta\to\theta$).
In co/ct/E2 only the response scale occurs (C2–C4); the standardised scale occurs only in sh l.37–39 (C5–C6).

## 4. Ambiguities left to the checker

1. **$S_0$/$s_0$ inside the core.** In `lem:B-aux-core` $S_0:=\supp\theta^*$ belongs to an abstract fixed design. Where the
   proposition applies it, the fixed design's $s_0$ is $s_0^{\rm ret}$ (ct says so explicitly: "its size clause reads
   $\abs S>s_0^{\rm ret}+j_t$"). On $\mathcal E^+$ (all columns retained, WP-T1 Step 4) the two coincide. Kept: the
   definition in co is local and explicit (WP-A1 l.33–36 made the same identification).
2. **`\bar a_n` vs $\nu$.** WP-A2/WP-A1 name the IG shape $\nu$; the brief lists `\bar a_n` as kept. Kept. A one-token
   switch if HQ prefers $\nu$ (no clash in co: $\nu$ does not occur there).
3. **$D_n$ next to $D_S$, $D_x$.** All three are WP-A2's own; no unit uses an index that could be both.
4. **Retained/population sizes vs `tex/WRITER_RULES.md` rule 7** ($r$ retained, $k$ population) and the draft
   `SYMBOLS.md` F9. This dictionary follows the brief and WP-T1 instead: population $s_0$ (`\sz`), retained
   $s_0^{\rm ret}$; $r\to s_0^{\rm ret}$ (C15); $k$ is not introduced. The draft `SYMBOLS.md` (another worker, read after
   this file was first written) agrees with §3 (its F7) and with the $\mathcal H_t$ / $\mathcal H_1,\mathcal H_2$ clash (its
   F14); it proposed no resolution for F14, C17 is ours.

## 5. The seam: symbols of the legacy tools that Theorem 1's text cites (added 2026-12-09, TR1)

Cited items (from `tex_wp/tr1_cites.py`): `lem:B-score` (a), (b), (d), (e), (f), (g), (h); `lem:B-aux-det` (b);
`lem:B-aux-chi` (a); `lem:B-aux-prior` (a); `lem:B-aux-tail` (a), (b), (c); `lem:B-aux-mix` (whole). `lem:B-post` is
not cited by the units. Plus the surviving conventions `A0a_setting.tex` l.1–72 and `A0b_notation.tex` l.1–16, 143–177.
These stay in the legacy notation; the bridge `tex_wp/T1_bridge.tex` (Table `T1s:tab-bridge`) translates them.
Every symbol of their statements is listed here; "same" = same meaning in both notations.

| legacy symbol (where) | in §A.2 | status / bridge row |
|---|---|---|
| standardised draw $(S,\theta_S,v)$ (B-score(g); A0a l.32; A0b scale table) | $(S,\vartheta_S,\tau^2)$ | changed — row 1 (C5, C6) |
| standardised response $y$ (B-score setting, (e), (f), (g)) | $\tilde y$ | changed — row 1 (C9). Generic $y$ (row response, density argument in A0a) same |
| response-scale draw $(S,\vartheta_S,\sigma^2)$, $\vartheta_S=s_y\theta_S$, $\sigma^2=s_y^2v$ (B-score(h); A0b) | $(S,\theta_S,v)$, $\theta_S=s_y\vartheta_S$, $v=s_y^2\tau^2$ | changed — row 2 (C3, C4) |
| coded truth $\vartheta^*=\DX\bstar$ (A0b l.158–160) | $\theta^*=D_x\bstar$ | changed — row 3 (C2, C8) |
| $d_j$, $\DX$ (eq:standardise via the B-score setting; A0b) | $\hat s_j$, $D_x$ | changed — row 3 (C7, C8) |
| $P^\perp_{\one}$ (B-score(h); A0b) | $C$ | changed — row 4 (C1); $\one^\perp$ same |
| proof domain $\mathcal P_n$ (A0b l.165–167) | "data sets with a defined posterior" (WP-T1 l.18–19) | changed — row 4 (new) |
| $\SSq_S$ (B-score setting, (a), (c), (f), (g), (h)) | $Q_S$ | changed — row 5 (C12) |
| $\mathsf D_S$ (B-score setting, (a), (b), (d); B-aux-det(b); B-aux-mix) | $D_S$ | changed — row 5 (C11) |
| $\Dn$, $\Pin{S}$, $\pis{S}$ (B-score setting, (a), (e), (g); A0a; A0b) | $D_n$, $\Pi(S\mid D_n)$ | changed — row 6 (C10; `\Pin`, `\pis` new) |
| $\P^*$ (A0a l.23; A0b l.13) | $\Ps$ | changed — row 6 (C13) |
| $\mathsf M_S$, $P_{X_S}$, $G_S$, $z_S$, $H_S$, $\Om$, $K$, $\varpi$, $w$, $\upsilon_n$, $\lambda_l$, $\lmin$, $g$, $\mathsf r_g$, $a_0$, $b_0$, $a_0+n/2=\bar a_n$, $s_y$, $a_\circ$, $\sigma_\circ$, $\Xr$, $\yr$, $X$, $X_S$, $p$ (= $\pret$) | same | same (named in the bridge's "same" list or generic). $\upsilon_n$ is WP-A2's $f(\lambda)$, kept (clash with the density $f$) |
| B-aux-mix: $\mathsf m_c(S;u)$, $\mathsf C_n(c)$, $\mathsf n_{S,v}$, $\mathrm{ig}_c$, $\one^\perp$, $du$, $v$ | same | same; $v$ there is an integration variable (the bridge says so) |
| B-aux-chi(a): $\chi^2_d$, $d$, $x$; B-aux-prior(a), B-aux-tail(a)–(c): $w$, $k$, $k'$, $m$, $j$, $s_0$ (a generic integer) | same | same |
| A0a: $x$, $x_j$, $\alpha^*$, $\bstar$, $\varepsilon$, $\sigs$, $\Sz$, $\sz$, $\Px$, $\zeta_j$, $\E^*$, $\phi$, $b_j$, $\bbmin$, $\PIP_j$, $\HPM$, $\MPM$, $f$, $f^*$, $d_H$, $\bar y^{\mathrm r}$, $\bar x^{\mathrm r}$, $r_n$, $\epsilon_n$, $M$, $c$, $n_c$, $\praw$; original-units draw $(S,\beta,\sigma^2)$ | same | same. $b_j$ (standardised effect) no longer clashes: WP-A1 (I-4)'s $b_j=\theta_j/\hat s_j$ is in the part WP-T1 replaces |
| A0b l.1–16: $\P$, $\P_e$, $\set p$, $\lmin$, $\lambda_{\max}$, candidate $x_{\mathcal C}$, $P_{x_{\mathcal C}}$, $p_{\mathcal C}$, $\Dn^{\mathcal C}$ | same ($\Dn^{\mathcal C}\to D_n^{\mathcal C}$, row 6) | same |

Mechanical check: `tex_wp/tr1_bridge_check.py` (output `tex_wp/bridge_check.out`): 0 unclassified symbols.
