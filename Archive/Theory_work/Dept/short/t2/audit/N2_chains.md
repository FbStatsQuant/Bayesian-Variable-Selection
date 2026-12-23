# N2 Audit: Redundancy and Logic-Chain Audit of THM2.md Parts C & D

**Author:** N2 (Neon, Team T2)  
**Scope:** Line-by-line audit of **Part C** (`THM2.md` L432–688, 257 lines) and **Part D** (`THM2.md` L689–783, 95 lines); total **352 lines**.  
**Owner rule (2026-12-08):** Same mathematical proof, only shorter (strategy, skeleton, key ideas, and main lemmas in the same roles are fixed). Allowed: (1) cut tangents, (2) remove duplicated steps/estimates, (3) inline lemmas used only once, (4) compress bookkeeping, (5) tighten the writing; plus exact `CITATION` where a published theorem states exactly a step the proof already does. Different good events/decompositions, different union-bound orders, and replacement arguments are classified `ROUTE-CHANGE` (owner options only) and excluded from the ranked proposal.  
**Frozen:** Statement of Theorem 2 / Corollary 1 (`THM2.md` §1.1–§1.4), assumptions A1–A7′, constants $j_0, C_*, c_0, C_{\rm sel}, C_q$, and rate $r_n=\sqrt{\log n/n}$.  
**Downstream check (`git grep` across `Theory_work/Dept/` and `Manuscript/jrssb_draft/appendix/`):** Zero external theorems or appendix files cite any lemma of Part C or any step of Part D (`A3_thm3.tex` and `B_assumptions.tex` cite only Part A; `THM5.md` uses only Theorem 2(b) as `(IN)`).

---

## 1. Headline Budget (`SAME-PROOF` Only)

| Section | Current (`THM2.md`) | `SAME-PROOF` target | Est. saving | Key `SAME-PROOF` drivers |
|---|---:|---:|---:|---|
| **Part C** (L432–688) | 257 lines | **146 lines** | **111 lines (−43%)** | Inline single-use C.7 & C.8 into C.9 (−31); inline single-use C.5 into C.6 & kill $\upsilon_n,\epsilon_n,\Xi_j,q_n$ (−15); remove duplicated scale event $\mathcal B_n$ & $\{E'>2N\}$ in C.2 by reusing $\mathcal G_n$ (−16); share $Z^{\rm(iv)}/Z^{\rm(i)}$ assembly & cut remarks (−17); kill $\delta''_n,\rho_n,E_n$ & halve $n_0$ (−26); deduplicate C.3 union-bound pattern (−6). |
| **Part D** (L689–783) | 95 lines | **47 lines** | **48 lines (−51%)** | Compress & merge Steps 2–4 (−15); single Markov/$O_P$/excluded-set paragraph for Steps 5–6 & Note 7 (−12); tighten Step 1 (−9), Step 7+Note 8 (−2), Step 8 Notes 3 & 5 (−10). |
| **Total C + D** | **352 lines** | **193 lines** | **159 lines (−45%)** | **100% VERIFIED** (§4); zero external citations; zero route changes. |

*(Optional exact `CITATION` item T-03 saves 6 more lines $\to$ **187 lines (−47%)**. Four `ROUTE-CHANGE` owner options in §6 could save ~37 more lines if ever approved by the owner.)*

---

## 2. §5 Audit Table (Parts C and D)

Tags: **R** = redundancy; **L** = long logic chain / bookkeeping; **D** = dead weight; **T** = better tool.  
Class: `SAME-PROOF (<allowed kind>)`, `CITATION` (exact), or `ROUTE-CHANGE` (owner option only).

| id | tag | class | location (`THM2.md`) | what | proposal | est. saving | risk / what must be re-checked |
|---|---|---|---|---|---|---:|---|
| **R-01a** | **R** | `SAME-PROOF` (remove duplicated steps) | L666–681 | Proof of Theorem FD repeats the entire decomposition and expectation calculation separately for $Z^{\rm(iv)}$ (L666–673) and $Z^{\rm(i)}$ (L675–681), and splits $Z^{\rm(iv)}$ into $\bigcup_{j\in J^{\rm samp}}\mathcal U_j$ (losing a factor $s_0$ and requiring a $J^{\rm samp}=\emptyset$ branch). | Keep both classes and both losses $Z^{\rm(iv)}, Z^{\rm(i)}$; apply Lemma C.9 directly to $\mathcal U:=\{S\in\Omega:|S|\le m^\sharp_n, S\not\supseteq J^{\rm samp}\}$ (under BM($c$), $J^{\rm samp}=S_0$ so $\mathcal U$ is the exact underfitting set). Then $Z^{\rm(iv)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+\mathbf 1_{\mathcal G_n}\pi(\mathcal U)$ and $Z^{\rm(i)}$ adds only $\mathbf 1_{\mathcal G_n}e\Upsilon_n$; take expectations once. | ~14 lines | **Zero (VERIFIED §4.1).** Edge cases $J^{\rm samp}=\emptyset$ ($\mathcal U=\emptyset$), $s_0=K,p$ hold trivially. |
| **R-01b** | **R** | `ROUTE-CHANGE` | L443, L448, L454, L666–681, L709, L730 | Separate class $\mathcal X_n^{\rm BM}(p)$ and two losses $Z^{\rm(iv)}, Z^{\rm(i)}$ in Theorem FD and Part D Steps 2 & 4. | Owner option (see §6 RC-1): replace by a single loss $W:=\pi(\{S\not\supseteq J^{\rm samp}\}\cup\{S\supsetneq S_0\})$ on $\mathcal X_n(p)$ alone. | ~9 extra lines | **Owner option** (changes Theorem FD statement/decomposition). |
| **R-02** | **R** | `SAME-PROOF` (remove duplicated estimates) | L502–506, L516, L520, L523–525 vs L532, L558–559, L564–566 | Lemma C.2 proves a separate scale event $\mathcal B_n=\{b_-\le b_0s_y^2\le b_+\}$ via Chebyshev on $\Delta$ (L502–506) and $\{E'\le2N\}$ via $e^{-N/8}$ (L523–525), duplicating $\|y_c\|^2,b,s_y^2$ bounds of Lemma C.4(a)–(b) and (G1). | Keep Lemma C.2's exact role ($E_e\pi(|S|>m^\sharp_n)\le C_Tn^{-1/2}$) and exact contrast-marginal / $F(v)$ proof, but place C.3–C.4 before C.2. On $\mathcal G_n$: $E'\le2N$ (by G1), $b\le6b_0(M+1)=:b_+$ (C.4(a)), and $Ns_y^2=\|y_c\|^2\ge Q^c_{S_0}\ge N/2\Rightarrow b\ge b_0/2=:b_-$ (C.4(b)). Thus $\mathcal G_n\subseteq\mathcal B_n\cap\{E'\le2N\}$, paying $P_e(\mathcal G_n^c)\le5/n$ off $\mathcal G_n$ instead of Chebyshev + $e^{-N/8}$. | ~14 lines | **Low (VERIFIED §4.2).** Uses only $\mathsf M_{S_0}\succeq0$ (Lemma A.4(b)) and C.4(a)–(b); requires $n\ge n_0$. |
| **R-03** | **R** | `ROUTE-CHANGE` | L533, L540–543 vs L534–535 | Event (G2) runs a union bound over all $1\le|T|\le m^\sharp_n+s_0$ but is used only for $S=S_0\cup J$ in C.4(b). | Owner option (see §6 RC-2): drop (G2) from $\mathcal G_n$ using $\|P_{S_0\cup J}e_c\|^2=N_\emptyset+\chi^2_J$ on (G3)$\cap$(G4). | ~8 extra lines | **Owner option** (changes the good event $\mathcal G_n$). |
| **R-04** | **R** | `SAME-PROOF` (remove duplicated steps) | L540–547 | The identical $2d+3x$ chi-square union-bound calculation (from Lemma C.1(a)) is written out three times for (G2), (G3), (G4). | State the 1-line union-bound pattern once ("$M$ variables $\preceq_{\rm st}\chi^2_d$ are all $\le2d+3(\log M+\log n)$ outside prob. $1/n$") and apply it to (G2), (G3), (G4) in 4 lines. | ~4 lines | **Zero (VERIFIED).** Keep exact $2s_0+3x\le C_*\log n$ for (G4) (tight for frozen $C_*$). |
| **R-05** | **R** | `SAME-PROOF` (remove duplicated steps) | L654 vs L656–657 | Conditions $n_0\ge c/(c-L_*)$ and $n/5\ge(s_0(A+1)+2)\log n$ are listed at L654 and immediately repeated verbatim at L656–657. | Delete the duplicate restatement at L656–657. | ~2 lines | **Zero.** |
| **R-06** | **R** | `SAME-PROOF` (remove duplicated steps) | L466 vs L576; L577 vs L591 | "(inside $\Omega$ or not)" is repeated at L576; the weight-determinant product $\frac{w(s_0+j)}{w(s_0)}(n+1)^{-j/2}(1+1/g_0)^{j/2}$ is displayed twice (L577, L591). | Keep "for all $S\subseteq[p]$" once at L466 (needed when $S'\notin\Omega$); inlining C.5 into C.6 (L-03) displays the product once. | ~3 lines | **Zero.** |
| **R-07** | **R** | `SAME-PROOF` (tighten the writing) | L452, L456, L490, L554, L588, L650, L673, L726, L733, L738 | "depends only on $(\dots)$" is repeated 10 times across Parts C and D. | State parameter-dependence conventions cleanly once at Part C's setting and once at Part D's $(C_E,n_E)$, preserving every clause of Theorem 2 / Corollary 1. | ~4 lines | **Low.** Verify exact parameter lists in Theorem 2(b) and Corollary 1. |
| **R-08** | **R** | `SAME-PROOF` (remove duplicated steps) | L705–711 vs L371–383 | Part D Step 2 re-lists and re-checks all six properties (i)–(vi) of Lemma B.5 already labelled `(E)`, `(F_\lambda)`, `(F_w)`, `BM(c)` in Lemma B.5. | Compress Step 2 to two lines citing Lemma B.5(o)–(vii) directly (and merge Steps 2–4; L-08). | ~6 lines | **Zero.** Keep explicit check of $s_0(n)\le K$ and $c>L_*(s_0,A)$. |
| **R-09** | **R** | `SAME-PROOF` (remove duplicated steps) | L737–742, L752–754, L779–780 | The Markov / $K_\varepsilon=C_E/\varepsilon$ / $n'_\varepsilon$ / excluded-data-set ($Z=1>K_\varepsilon r_n$) argument appears three times: Step 5, Step 6, and Step 8 Note 7. | State once immediately after (D.1) for any $[0,1]$-valued loss equal to $1$ on excluded data sets with $E^*Z\le C_Er_n$; apply in one phrase to (a), (b), and Note 7. | ~7 lines | **Zero (VERIFIED).** |
| **R-10** | **R** | `SAME-PROOF` (remove duplicated steps) | L762–767 vs L781–782; L758–760 vs L775–778 | Step 8 Note 8 (L781–782) repeats Corollary 1's parameter dependence (Step 7). | Fold Note 8 into one clause at the end of Step 7; tighten Note 5 to 3 lines using Lemma A.6(1) and Markov. | ~4 lines | **Zero.** |
| **L-01a** | **L** | `SAME-PROOF` (compress bookkeeping / cut tangents) | L488, L511–512 | Lemma C.2 is stated for general $0\le m\le K$ (only $m=m^\sharp_n$ is used) and takes a 2-step detour for $\rho$: $nM/(N\varphi_0^2)\le\frac32M/\varphi_0^2$, then divides by $n$. | Specialise C.2 directly to $m^\sharp_n$; simplify $\rho=(\|\mu\|^2+\|\theta^*\|^2)/n\le M+\frac{M}{N\varphi_0^2}\le M+\frac{M}{2\varphi_0^2}$ directly ($N\ge2$). | ~3 lines | **Zero (VERIFIED).** |
| **L-01b** | **L** | `ROUTE-CHANGE` | L498–501, L513–519 | Lemma C.2's denominator uses $m^c_{b_+}(S_0)$, IG envelope $\kappa$, $F(v)$, Taylor expansion on split interval $I$, and $c'_{\rm IG}$. | Owner option (see §6 RC-3 / T-01): replace by direct $b$-monotonicity, $x-\log x\ge1$, and Stirling's lower bound. | ~14 extra lines | **Owner option** (replacement proof for C.2 denominator). |
| **L-02** | **L** | `SAME-PROOF` (compress bookkeeping) | L551–574, L614–618 | Sequences $\delta''_n$ (L552), $\rho_n$ (L552), and variable $E_n$ (L560–561) are carried through C.4–C.9 only to be bounded by constants ($\delta''_n\le1\Rightarrow E_n\le2N$, $\rho_n\le1$). | Put $N\varphi_0^2\ge17(M+1)$ in $n_0$. Since $\varphi_0\in(0,1]$ and $2(12b_0+8)=16.24<17$, this implies $N\varphi_0^2\ge1$, $\rho_n\le1$ (so C.4(d) directly gives $\le1$), AND $2b+\frac{2}{n+1}\|y_c\|^2\le N/2$, so C.4(c) directly gives $2b+Q^c_S\le2N+V_S$ without naming $E_n$ or $\delta''_n$. | ~12 lines | **Low (VERIFIED §4.4).** Preserves exact $2N$ cap giving $V_S/8$ for frozen $32=4\times8$. |
| **L-03** | **L** | `SAME-PROOF` (inline lemmas used only once + compress bookkeeping) | L575–603 (Lemmas C.5 & C.6) | Lemma C.5 is used **only once** (in C.6(a)). Introduces four transient symbols $\upsilon_n, \epsilon_n, \Xi_j, q_n$ ($q_n$ also collides with Lemma B.5's $q_n$ at L364). | Inline C.5 into C.6 (keeping the exact same Lemma C.1(b) truncated moment $\mathbf 1\{\chi^2_J\le\tau_j\}$!). Under $\bar\delta_n+\frac1n\le\frac{\log2}{C_A\log n}$ in $n_0$, $\frac{\nu n}{(n+1)N(1-\delta_n)}\le\frac12+\frac{\log2}{C_A\log n}$, giving $e^{\dots\chi^2_J}\le 2^j e^{\chi^2_J/2}$ directly on $\chi^2_J\le\tau_j$. The $2^j$ cancels $2^{-j}$ in Lemma A.5(c), leaving $c_qr_n$ directly (killing $\upsilon_n,\epsilon_n,\Xi_j,q_n$). | ~15 lines | **Low (VERIFIED §4.3).** Preserves exact $c_q=\sqrt{eC_A(1+1/g_0)}$ and exact C.1(b) mechanism. |
| **L-04** | **L** | `SAME-PROOF` (inline lemmas used only once + compress bookkeeping) | L604–649 + L659–664 (Lemmas C.7, C.8, (C.5), C.9) | Linear chain of single-use intermediate lemmas: C.7(b)$\to$C.8(b)$\to$(C.5)$\to$C.9$\to$Thm FD, plus C.7(a)$\to$C.9 and C.8(a)$\to$(C.5). Unneeded generality: arbitrary $L\ge4C_*$ in C.8(b), arbitrary $\mathcal U,\kappa_n(\mathcal U)$ in C.9. | Inline single-use C.7 and C.8 into Lemma C.9 (same role: bounding the underfitting mass) for $\mathcal U=\{S\in\Omega:|S|\le m^\sharp_n,S\not\supseteq J^{\rm samp}\}$: Part 1 proves $\ell(S)/\ell(S')\le en^{-2}$ for $|J'(S)|\le j_0$ (using $2b+Q^c_S\le2N+V_S$, L-02); Part 2 assembles $\pi(\mathcal U)$ and bounds the $|J'|>j_0$ tail expectation by $C_Ur_n$. | ~31 lines | **Low (VERIFIED §4.4).** Tight constants for frozen $c_0$ ($4C_*$, $32=4\times8$) preserved verbatim. |
| **L-05** | **L** | `SAME-PROOF` (compress bookkeeping) | L650–654 (Threshold $n_0$) | Lists 11 conditions with heavy overlap ($N\ge4\log n$, $3\sqrt{\log n/N}\le1$, $\delta_n\le\frac12$, $N\varphi_0^2\ge1$ are implied by others). | Collapse to **5 non-redundant conditions** (§3.2): $n\ge16$; $\bar\delta_n+\frac1n\le\frac{\log2}{C_A\log n}$; $N\varphi_0^2\ge17(M+1)$; $c_qr_n\le\frac12$; $n\ge c/(c-L_*)$ and $\frac n5\ge(s_0(A+1)+2)\log n$. | ~4 lines | **Low (VERIFIED §3.2).** Keeps $n\ge16$ for Lemma C.2's $I\subseteq[\frac34,\frac54]$. |
| **L-06** | **L** | `SAME-PROOF` (compress bookkeeping) | L446, L465, L558, L657 | Repeats handling of the $P_e$-null event $\{Cy^r=0\}$ across Part C. | On $\mathcal G_n$ ($n\ge n_0$), $\|Cy^r\|^2=\|y_c\|^2\ge Q^c_{S_0}\ge N/2>0$ deterministically, so $\mathcal G_n\subseteq\{Cy^r\ne0\}$ (absorbed automatically by $\mathbf 1_{\mathcal G_n^c}$ in Theorem FD). | ~2 lines | **Zero (VERIFIED §4.2).** Still note $\{Cy^r=0\}$ is $P_e$-null for Part D Step 3 / Note 3. |
| **L-07** | **L** | `SAME-PROOF` (tighten the writing) | L693–704 (Part D Step 1) | Verbose 12-line unit-noise reduction. | Tighten to 7 lines retaining every exact check (Lemma A.3(i), defined-posterior equivalence, unchanged $S_0,b_j,J_n,n_\beta$, A1–A7′). | ~5 lines | **Zero.** |
| **L-08** | **L** | `SAME-PROOF` (remove duplicated steps + tighten the writing) | L705–736 (Part D Steps 2–4) | Splits fixed-design transfer into three verbose steps repeating Lemma B.5 items and running Fubini prose twice. | Merge Steps 2–4 into one concise 17-line "Transfer from Theorem FD" step (keeping both $Z^{\rm(iv)}$ and $Z^{\rm(i)}$, exact measurability off $\mathcal A_n$, and $C^\circ=\max_{s_0'\le s}C_{\rm FD}(s_0')$). | ~15 lines *(incl. R-08)* | **Zero.** |
| **D-01** | **D** | `SAME-PROOF` (cut tangents) | L535, L560, L606, L620, L659 | Unused hypothesis "$|S|\le m^\sharp_n$" carried in (G4), C.4(c), C.7(b), C.8, and (C.5) (none of their proofs uses it). | Drop "$|S|\le m^\sharp_n$" from C.4(c) and Part 1 of the underfitting lemma (and from (G4) if desired; $|J'(S)|\le j_0$ already bounds $|S|<s_0+j_0$). | ~2 lines | **Zero (VERIFIED).** |
| **D-02** | **D** | `SAME-PROOF` (cut tangents) | L549, L647–648, L663–664, L683–687 | Purely expository/audit commentary inside §4 Part C ("(G4) is where $C_*$ comes from…", "This is where $j_0$ comes from…", "The two parts of $L_*$…", and 5-line "*Use of the class hypotheses*"). | Delete non-proof commentary from §4. | ~10 lines | **Zero.** |
| **D-03** | **D** | `SAME-PROOF` (cut tangents) | L720–721, L735, L745–747, L756–757 | Meta-commentary & redundant parentheticals in Part D: L720–721, L735 ("The first bound is a by-product…" — note the bound itself IS used via Markov, only the commentary is dead weight), L745–746, L746–747 (misplaced forward remark in Step 5), L756–757 (already at L267–269). | Delete these five non-proof remarks/parentheticals. | ~6 lines | **Zero.** |
| **D-04** | **D** | `SAME-PROOF` (remove duplicated steps + tighten the writing) | L768–783 (Part D Step 8) | Step 8 repeats Notes 7 & 8 (already in Steps 5–7) and states Notes 3 & 5 verbosely (Note 5 says "(not in the statement)" and is unused by `THM5.md`). | Delete Notes 7 & 8 from Step 8; tighten Notes 3 & 5 to 6 lines total (saving 10 lines). *(If HQ confirms §1.4 notes need not live in §4, dropping Notes 3 & 5 saves 6 more lines + 10 for Lemma A.7.)* | ~10 lines | **Low** (keeping 6-line Notes 3 & 5 preserves full coverage of §1.2–§1.4). |
| **T-01** | **T** | `ROUTE-CHANGE` | L510–519 | Lemma C.2 denominator integral via $F(v)$ and Taylor expansion. | Owner option (see §6 RC-3): closed-form $x-\log x\ge1$ + Stirling's lower bound. | *(in L-01b)* | **Owner option** (replacement proof). |
| **T-02** | **T** | `ROUTE-CHANGE` | L475, L481–483, L591–602 | Truncated moment $E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]$ (Lemma C.1(b)) in Lemma C.6(b). | Owner option (see §6 RC-4): exact chi-square MGF at $t_n=\frac12(1-\frac{1}{C_A\log n})$. | ~6 extra lines | **Owner option** (replacement argument for C.6(b)). |
| **T-03** | **T** | `CITATION` (exact) | L472–481 (Lemma C.1(a)) | 6-line self-contained Chernoff proof of chi-square upper & lower tails. | Cite **Laurent & Massart (2000), *Ann. Statist.* 28(5), 1302–1338, Lemma 1** (p. 1325 — **PAGE TO VERIFY**; Lemma 1 with $a_1=\dots=a_d=1$ states verbatim $P(\chi^2_d\ge d+2\sqrt{dx}+2x)\le e^{-x}$ and $P(\chi^2_d\le d-2\sqrt{dx})\le e^{-x}$). | ~6 lines | **Low.** Exact match; excluded from `SAME-PROOF`-only count per brief (noted as optional +6 saving). |

*(Checked and kept: "(inside $\Omega$ or not)" at L466 is NOT dead weight — when $S\in\Omega$ is underfitting with $|S|$ near $K$, $S'=S\cup S_0$ can lie outside $\Omega$, so $\ell(S)$ must be defined for all $S\subseteq[p]$.)*

---

## 3. Complete $\varepsilon$/Constant Bookkeeping & Threshold $n_0$ Audit (`SAME-PROOF`)

### 3.1 Internal sequences in Part C

| Symbol (`THM2.md`) | Definition | Tight or slack? | Fate in `SAME-PROOF` proposal |
|---|---|---|---|
| $N=n-1$, $\eta_n=\frac{1}{(n+1)N\varphi_0^2}$ | Contrast dim.; ridge error | $\eta_n$ has slack (absorbed into $1$) | **Keep** (compact shorthands). |
| $C_A=8+3A$, $\tau_j=C_Aj\log n$, $C_m$ | (G2)/(G3) threshold; $m^\sharp_n+s_0\le C_m\log n$ | Slack (enter only $C_{\rm FD},n_{\rm FD}$) | **Keep.** |
| $\delta_n=3\sqrt{\frac{\log n}{N}}+\frac{C_A(m^\sharp_n+s_0)\log n}{N}$ | Lower bound on $Q^c_S/N$ | **Needs $\delta_n\log n\to0$** (cannot replace by $\delta_n\le\frac12$ alone because of the superset exponent $\frac{\nu n}{(n+1)N(1-\delta_n)}\chi^2_J$!) | **Keep**, bounded uniformly by $\bar\delta_n:=3\sqrt{\frac{\log n}{N}}+\frac{C_AC_m(\log n)^2}{N}$. |
| $\delta''_n$ (L552) | $3\sqrt{\frac{\log n}{N}}+\frac{(12b_0+8)(M+1)}{N}$ | **Pure slack** (used only as $\delta''_n\le1\Rightarrow E_n\le2N$) | **ELIMINATE** (`compress bookkeeping`). |
| $\rho_n$ (L552) | $\frac{8(M+1)}{N\varphi_0^2}$ | **Pure slack** (used only as $\rho_n\le1\Rightarrow e^{\rho_n}\le e$) | **ELIMINATE** (`compress bookkeeping`; replace by $1$ via $N\varphi_0^2\ge17(M+1)$). |
| $E_n$ (L561) | $2b+\|e_c\|^2+\frac{2}{n+1}\|y_c\|^2$ | **Upper cap $2N$ is TIGHT** (gives $V_S/8$ for frozen $32=4\times8$); lower bound $N/2$ is unused once denominator is $2N+V_S$ | **ELIMINATE** as named symbol: prove $2b+Q^c_S\le2N+V_S$ directly (§4.4). |
| $\upsilon_n$ (L577), $\epsilon_n$ (L587) | $\frac{1+(0.02n+1)/(n^2-1)}{1-\delta_n}$, $(\upsilon_n-1)C_A\log n/2$ | **Slack:** only need $(\upsilon_n-1)\tau_j/2\le j\log2$, NOT $\epsilon_n\to0$ | **ELIMINATE BOTH** (`compress bookkeeping`, §4.3). |
| $\Xi_j$ (L590), $q_n$ (L591) | Level-$j$ sum; geometric ratio | Slack ($q_n$ also collides with Lemma B.5's $q_n$!) | **ELIMINATE BOTH** (use $c_qr_n$ directly). |
| $b_-,b_+,\kappa,\bar\rho,c'_{\rm IG},c_{\rm den},C_T$ | Lemma C.2 constants | Pure slack (absorbed into $C_{\rm FD}$) | **Keep** in `SAME-PROOF` Lemma C.2 (with $b_+=6b_0(M+1)$ matching C.4(a)). |

### 3.2 Every threshold condition in "The threshold $n_0$" (L650–654)

| # | Original condition (L652–654) | Where used | Status in `SAME-PROOF` |
|---:|---|---|---|
| 1 | $n\ge16$ | Lemma C.2 ($I\subseteq[\frac34,\frac54]$); also $\log n\ge1$, $2\sqrt{n+1}\le n$, $\frac{0.01n+0.5}{n^2-1}\le\frac{1}{2n}$, $\frac{n^2}{4(n+1)}\ge\frac n5$ | **KEEP** as $(1')$: $n\ge16$. |
| 2 | $N\ge4\log n$ | Lemma C.3 (G1): $2\log n\le\sqrt{N\log n}$ | **REDUNDANT** — implied by $(2')$ ($3\sqrt{\log n/N}\le\bar\delta_n<\frac12\Rightarrow N\ge36\log n$). |
| 3 | $3\sqrt{\log n/N}\le1$ | Lemma C.4(a): $\|y_c\|^2\le4n(M+1)$ | **REDUNDANT** — implied by $(2')$. |
| 4 | $\bar\delta_n\le\frac12$ | Lemma C.4(b): $\delta_n\le\frac12$ | **REDUNDANT** — implied by $(2')$ ($\frac{\log2}{C_A\log n}<\frac12$ for $n\ge16$). |
| 5 | $N\varphi_0^2\ge1$ | Lemma C.4(c): $n\eta_n\le1$ | **REDUNDANT** — implied by $(3')$ ($N\varphi_0^2\ge17(M+1)\ge17>1$). |
| 6 | $\delta''_n\le1$ | Lemma C.7(b): $E_n\le2N$ | **MERGED** into $(2')+(3')$: $\|e_c\|^2\le\frac32N$ and $(12b_0+8)(M+1)\le\frac12N$ (as $\varphi_0\le1$, $2(12b_0+8)=16.24<17$). |
| 7 | $\rho_n\le1$ | Lemma C.4(d) / Thm FD | **MERGED** into $(3')$: $N\varphi_0^2\ge17(M+1)\ge8(M+1)$. |
| 8 | $e^{2\epsilon_n}\le4$ | Lemma C.6(b) | **REPLACED** by $(2')$: $\bar\delta_n+\frac1n\le\frac{\log2}{C_A\log n}$. |
| 9 | $q_n\le\frac12$ | Lemma C.6(b) geometric tail | **KEEP** as $(4')$: $c_qr_n\le\frac12$ ($c_q=\sqrt{eC_A(1+1/g_0)}$). |
| 10 | $n\ge c/(c-L_*)$ | (C.5): $(1-\frac1n)c\ge L_*$ | **KEEP (TIGHT)** — exact consequence of strict $c>L_*$ ($C_\beta>C_{\rm sel}$). |
| 11 | $n/5\ge(s_0(A+1)+2)\log n$ | (C.5): $\min(\frac{L_*\log n}{32},\frac n5)\ge(s_0(A+1)+2)\log n$ | **KEEP** as $(5')$ alongside $n\ge c/(c-L_*)$. |

**Minimal 5-condition `SAME-PROOF` $n_0$** (depends only on $(s_0,A,M,\varphi_0,g_0,c)$):
$$(1')\ n\ge16;\quad (2')\ \bar\delta_n+\tfrac1n\le\tfrac{\log2}{C_A\log n};\quad (3')\ N\varphi_0^2\ge17(M+1);\quad (4')\ c_qr_n\le\tfrac12;\quad (5')\ n\ge\tfrac{c}{c-L_*}\text{ and }\tfrac n5\ge\big(s_0(A+1)+2\big)\log n.$$

### 3.3 Exact tightness map vs. frozen constants ($j_0, C_*, c_0, C_{\rm sel}, C_q$)

- **TIGHT (constants cannot be coarsened without breaking frozen constants):**
  1. **(G4) tail** (L546–547): $N_S\le2s_0+3[j_0\log p+s_0\log2+\log(j_0+1)+\log n]\le C_*\log n$ — tight for frozen $C_*$.
  2. **Signal-minus-noise** (L630): $\Delta_S\ge L_*\log n\ge4C_*\log n$, $N_S\le C_*\log n\Rightarrow V_S\ge\frac14\Delta_S$ — tight for the $4C_*$ branch of $c_0$ and the factor $4$ in $32=4\times8$.
  3. **Denominator cap $2N$** (L617): $2b+Q^c_S\le2N+V_S\Rightarrow\nu\frac n{n+1}\frac{V_S}{2N+V_S}\ge\min(\frac{V_S}{8},\frac n5)$ — tight for the factor $8$ in $32=4\times8$ (using $3N$ breaks $32$).
  4. **Prior+determinant exponent** (L631): $(2p)^{|J|}(n+1)^{|J|/2}\le e^{s_0(A+1)\log n}$ — tight for $s_0(A+1)$ inside $c_0$.
  5. **Strict gap $(1-1/n)c\ge L_*$** (L660): tight for strict $C_\beta>C_{\rm sel}$; forces $n\ge c/(c-L_*)$.
  6. **Tail cutoff $j_0=\lceil(2A+1)s_0\rceil+1$** (L645): $\frac{j_0+1}{2}\ge s_0(A+\frac12)+1$ absorbs $n^{As_0}(n+1)^{s_0/2}$ with $n^{-1}$ to spare.
- **SLACK (uniform constants completely safe):** Lemma C.2 constants ($b_-,b_+,\kappa,\bar\rho,c'_{\rm IG},c_{\rm den},C_T$); C.4(a) constants ($4,6$); $\rho_n\le1$; $\upsilon_n/\epsilon_n$ excess; $c_q$; $K_{s_0,j_1}$; the cap $n/5$ (any $c'n$ works via $n_0$); the $+2$ inside $s_0(A+1)+2$.

---

## 4. Explicit Algebraic Verification of `SAME-PROOF` Shortenings (All VERIFIED)

### 4.1 Shared $Z^{\rm(iv)}/Z^{\rm(i)}$ assembly without $\bigcup_{j\in J^{\rm samp}}\mathcal U_j$ (R-01a) — **VERIFIED**
Put $\mathcal U:=\{S\in\Omega:|S|\le m^\sharp_n,\,S\not\supseteq J^{\rm samp}\}$. Every $S\in\mathcal U$ misses some $j\in J^{\rm samp}\subseteq S_0$, hence is underfitting (if $J^{\rm samp}=\emptyset$, $\mathcal U=\emptyset$). For any $(X,\theta^*)\in\mathcal X_n(p)$, $Z^{\rm(iv)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+\mathbf 1_{\mathcal G_n}\pi(\mathcal U)$. On $\mathcal X_n^{\rm BM}(p)$, $J^{\rm samp}=S_0$ and $S_0\in\Omega$ ($s_0\le K$), so every $S\in\Omega\setminus\{S_0\}$ with $|S|\le m^\sharp_n$ is either in $\mathcal U$ or a strict superset $S=S_0\cup J$ ($1\le|J|\le m^\sharp_n$), giving $Z^{\rm(i)}\le\pi(|S|>m^\sharp_n)+\mathbf 1_{\mathcal G_n^c}+\mathbf 1_{\mathcal G_n}\pi(\mathcal U)+\mathbf 1_{\mathcal G_n}e\Upsilon_n^{>0}$.

### 4.2 Reusing $\mathcal G_n\subseteq\mathcal B_n\cap\{E'\le2N\}\cap\{Cy^r\ne0\}$ in Lemma C.2 (R-02, L-06) — **VERIFIED**
Assume $n\ge n_0$. On $\mathcal G_n$: (1) by (G1) and $3\sqrt{\log n/N}\le\bar\delta_n<\frac12$, $E'=\|e_c\|^2\le\frac32N\le2N$; (2) by C.4(a), $\|y_c\|^2\le4n(M+1)$, so $s_y^2=\|y_c\|^2/N\le\frac{4n}{N}(M+1)\le6(M+1)$ (as $n\ge16\Rightarrow n/N\le\frac{16}{15}<\frac32$) and $b=b_0s_y^2\le6b_0(M+1)=:b_+$; (3) by Lemma A.4(b) ($\mathsf M_{S_0}\succeq0$) and C.4(b) at $S_0$, $Ns_y^2=\|y_c\|^2\ge Q^c_{S_0}\ge N(1-\delta_n)\ge N/2>0$, so $Cy^r\ne0$ and $b\ge b_0/2=:b_-$. Thus $\mathcal G_n\subseteq\mathcal B_n\cap\{E'\le2N\}\cap\{Cy^r\ne0\}$ deterministically! In Lemma C.2's assembly: on $\mathcal G_n$, (C.3) and (C.4) give $\pi(|S|>m^\sharp_n)\mathbf 1_{\mathcal G_n}\le\frac{\kappa^2}{c_{\rm den}}\sqrt{D_{S_0}}\sqrt n\,\mathsf N_{\mathcal E_{m^\sharp_n}}/\varpi(S_0)$; off $\mathcal G_n$, use $\pi\le1$ and $P_e(\mathcal G_n^c)\le5/n\le5/\sqrt n$. Taking $E_e$ yields $E_e\pi(|S|>m^\sharp_n)\le(2^{s_0/2}\kappa^2/c_{\rm den}+5)n^{-1/2}$.

### 4.3 Compressing $\upsilon_n,\epsilon_n,\Xi_j,q_n$ in C.5+C.6 (keeping Lemma C.1(b)) (L-03) — **VERIFIED**
For $n\ge16$, $\frac{\nu n}{(n+1)N}=\frac12+\frac{0.01n+0.5}{n^2-1}\le\frac12(1+\frac1n)$ (since $0.98n^2-n-1>0$ for $n\ge2$). Under $(2')$ ($\bar\delta_n+\frac1n\le\frac{\log2}{C_A\log n}$), $\delta_n\le\bar\delta_n<\frac12$, so $2(1-\delta_n)\ge1$ and
$$\frac{\nu n}{(n+1)N(1-\delta_n)}\le\frac12+\frac{\delta_n+1/n}{2(1-\delta_n)}\le\frac12+\delta_n+\frac1n\le\frac12+\frac{\log2}{C_A\log n}.$$
On $\mathcal G_n$, (G3) gives $\chi^2_J\le\tau_j=C_Aj\log n$, hence $\frac{\nu n}{(n+1)N(1-\delta_n)}\chi^2_J\le\frac12\chi^2_J+j\log2$, so $\exp(\frac{\nu n}{(n+1)N(1-\delta_n)}\chi^2_J)\le2^je^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\}$. Defining $\Upsilon_n^{>j_1}:=\sum_{j=j_1+1}^{m^\sharp_n}\sum_{|J|=j}\frac{w(s_0+j)}{w(s_0)}\big(\frac{4(1+1/g_0)}{n+1}\big)^{j/2}e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\}$, Lemma C.1(b) gives $E_e[e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\}]\le(eC_A\log n)^{j/2}$, and Lemma A.5(c) ($2(j+1)^{s_0}2^{-j}$) cancels $4^{j/2}=2^j$, giving $E_e\Upsilon_n^{>j_1}\le2\sum_{j>j_1}(j+1)^{s_0}(c_qr_n)^j\le2K_{s_0,j_1}(c_qr_n)^{j_1+1}$ for $c_qr_n\le\frac12$ with the exact original $c_q=\sqrt{eC_A(1+1/g_0)}$.

### 4.4 Eliminating $\delta''_n,\rho_n,E_n$ in C.4 & C.7+C.8+C.9 (L-02, L-04) — **VERIFIED**
Under $(2')$ and $(3')$ ($N\varphi_0^2\ge17(M+1)$, $\varphi_0\in(0,1]$):
- $N\varphi_0^2\ge1$ gives $n\eta_n\le1$, so Lemma A.4(c) gives $I-\mathsf M_S\preceq(I-P_S)+\frac{2}{n+1}P_S$.
- On $\mathcal G_n$: $\|e_c\|^2\le\frac32N$ (by $(2')$) and $2b+\frac{2}{n+1}\|y_c\|^2\le(12b_0+8)(M+1)\le\frac{16.24}{34}N<\frac12N$ (by $(3')$). Hence $0<2b+Q^c_S\le2b+\|e_c\|^2+\frac{2}{n+1}\|y_c\|^2+V_S\le2N+V_S$.
- For any $B\ge N/2$: $\nu\frac{n}{n+1}\frac{\eta_n\|y_c\|^2}{B}\le\frac{8n^3(M+1)}{(n+1)^2N^2\varphi_0^2}\le\frac{8(M+1)}{N\varphi_0^2}\le1$ (using $\nu\le n$, $(n+1)^2N\ge n^3$).
- In $\ell(S)/\ell(S')$ for $S\in\mathcal U$ with $|J'(S)|\le j_0$: $x:=\frac{t_{S'}-t_S}{2b+Q^c_S}\in[0,1)$ satisfies $x\ge\frac{n}{n+1}\frac{V_S-\eta_n\|y_c\|^2}{2N+V_S}$ in both signs of $V_S-\eta_n\|y_c\|^2$ (if $\ge0$, enlarging the denominator to $2N+V_S$ decreases the quotient; if $<0$, RHS $<0\le x$). Dropping $V_S\ge0$ in the negative term and using $B=2N\ge N/2$:
  $$\nu x\ge\nu\frac{n}{n+1}\frac{V_S}{2N+V_S}-1\ge\min\Big(\frac{V_S}{8},\frac n5\Big)-1,$$
  using $\frac{V}{2N+V}\ge\min(\frac{V}{4N},\frac12)$, $\nu\ge n/2$, $\frac{n^2}{8(n^2-1)}>\frac18$, and $\frac{n^2}{4(n+1)}\ge\frac n5$ ($n\ge16$). Combined with $\Delta_S\ge N\varphi_0^2\theta_j^{*2}\ge L_*\log n$ (using $(5')$), $V_S\ge\frac14\Delta_S\ge\frac{L_*}{4}\log n$ (from (G4) and $L_*\ge4C_*$), and $(2p)^{|J|}(n+1)^{|J|/2}\le e^{s_0(A+1)\log n}$ (from $2\sqrt{n+1}\le n$), this yields $\ell(S)/\ell(S')\le en^{-2}$.

---

## 5. Ranked Proposal: Shortest `SAME-PROOF` Organisation of Parts C & D

**Target length: ~193 lines** (current **352 lines**; **−159 lines / −45%**, 100% `SAME-PROOF`, 0 citations, 0 route changes, 100% VERIFIED). *(With the single exact `CITATION` T-03 for Lemma C.1(a): **~187 lines / −47%**.)*

### Part C: The fixed-design core (~146 lines; current 257 lines)
1. **Setting, Theorem FD, contrast coordinates, and $n_0$ (~31 lines; was 46).**  
   Keep both classes $\mathcal X_n(p), \mathcal X_n^{\rm BM}(p)$ and both losses $Z^{\rm(iv)}, Z^{\rm(i)}$ in Theorem FD verbatim. Set up contrast coordinates, (C.1) for all $S,T\subseteq[p]$, shorthand $\eta_n,C_A,\tau_j,C_m,\delta_n,\bar\delta_n$, and the 5-condition threshold $n_0$ of §3.2 (eliminating $\delta''_n,\rho_n$ and the duplicate restatement at L656–657). State the constant-dependence convention once.
2. **Lemma C.1 (Chi-square facts; ~12 lines; was 13).**  
   Keep both (a) (self-contained tails + $2d+3x$ + monotonicity) and (b) ($E[e^{\chi^2_d/2}\mathbf 1\{\chi^2_d\le\tau\}]\le(e\tau/d)^{d/2}$). *(Optional exact `CITATION` T-03 trims 6 lines from (a).)*
3. **Good event $\mathcal G_n$ and Lemma C.3 (Good-event probability; ~18 lines; was 24).**  
   Keep the exact same good event $\mathcal G_n=\text{(G1)}\cap\text{(G2)}\cap\text{(G3)}\cap\text{(G4)}$ (dropping the unused $|S|\le m^\sharp_n$ from (G4) and the remark at L549). Prove $P_e(\mathcal G_n^c)\le5/n$ by stating the $2d+3x$ union-bound pattern once and applying it to (G2), (G3), (G4).
4. **Lemma C.4 (Bounds on $\mathcal G_n$; ~14 lines; was 24).**  
   For $n\ge n_0$, on $\mathcal G_n$: (a) $\|y_c\|^2\le4n(M+1)$, $b_-:=b_0/2\le b\le6b_0(M+1)=:b_+$, and $Cy^r\ne0$ (lower bound from $Ns_y^2=\|y_c\|^2\ge Q^c_{S_0}\ge N/2$); (b) $Q^c_S\ge N(1-\delta_n)\ge N/2$ for $S\supseteq S_0$, $|S|\le m^\sharp_n+s_0$; (c) $2b+Q^c_S\le2N+V_S$ for underfitting $S$ with $|J'(S)|\le j_0$ (no $E_n$, no $\delta''_n$, no unused $|S|\le m^\sharp_n$); (d) $\nu\frac{n}{n+1}\frac{\eta_n\|y_c\|^2}{B}\le1$ whenever $B\ge N/2$ (no $\rho_n$).
5. **Lemma C.2 (Size tail in expectation; ~26 lines; was 42).**  
   Keep the exact same strategy (contrast marginals $m^c_{b'}$, envelope $\kappa$, numerator $E_e\mathsf N=\varpi$, denominator $F(v)$ Taylor expansion on $I\subseteq[\frac34,\frac54]$) and same conclusion $E_e\pi(|S|>m^\sharp_n)\le C_Tn^{-1/2}$ ($n\ge n_0$). Remove the duplicated scale event $\mathcal B_n$/Chebyshev and $\{E'>2N\}$/$e^{-N/8}$ by noting $\mathcal G_n\subseteq\mathcal B_n\cap\{E'\le2N\}$ (Lemma C.4(a)–(b) and (G1)) and paying $P_e(\mathcal G_n^c)\le5/n$ off $\mathcal G_n$; specialise to $m^\sharp_n$ and simplify $\rho\le M+M/(2\varphi_0^2)$.
6. **Lemma C.6′ (Superset sums, with single-use Lemma C.5 inlined; ~14 lines; was 29).**  
   Define $\Upsilon_n^{>j_1}$ with factor $\big(\frac{4(1+1/g_0)}{n+1}\big)^{j/2}e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\}$ (eliminating $\upsilon_n,\epsilon_n,\Xi_j,q_n$). Prove (a) on $\mathcal G_n$, $\sum_{j=j_1+1}^{m^\sharp_n}\sum_{|J|=j}\ell(S_0\cup J)/\ell(S_0)\le e\Upsilon_n^{>j_1}$ (inlining C.5 and using $\frac{\nu n}{(n+1)N(1-\delta_n)}\le\frac12+\frac{\log2}{C_A\log n}$, §4.3); (b) $E_e\Upsilon_n^{>j_1}\le2K_{s_0,j_1}(c_qr_n)^{j_1+1}$ via Lemma C.1(b) and Lemma A.5(c).
7. **Lemma C.9′ (Underfitting models, with single-use Lemmas C.7 & C.8 inlined; ~21 lines; was 52).**  
   For $\mathcal U:=\{S\in\Omega:|S|\le m^\sharp_n,\,S\not\supseteq J^{\rm samp}\}$ and $n\ge n_0$, on $\mathcal G_n$: (1) if $S\in\mathcal U$ and $|J'(S)|\le j_0$, then $\ell(S)/\ell(S')\le en^{-2}$ (inlining C.8(a), (G4) noise subtraction, and $E_n$-free C.7(b), §4.4); (2) $\pi(\mathcal U)\le2^{s_0}en^{-2}(1+e\Upsilon_n^{>0})+2^{s_0}(2p)^{s_0}(n+1)^{s_0/2}e\Upsilon_n^{>j_0}$ (inlining C.7(a)), and the second term has expectation $\le C_Ur_n$ via Lemma C.6′(b) and $(\log n)^{j_0/2}n^{-1/2}\le(j_0/e)^{j_0/2}$.
8. **Proof of Theorem FD (~10 lines; was 27).**  
   Use the shared decomposition of §4.1 for $Z^{\rm(iv)}$ and $Z^{\rm(i)}$ (adding only $\mathbf 1_{\mathcal G_n}e\Upsilon_n^{>0}$ for $Z^{\rm(i)}$ under BM($c$)) and take expectations once via Lemmas C.2, C.3, C.6′(b), and C.9′. Set $n_{\rm FD}:=n_0$. Cut L683–687 audit summary.

### Part D: Theorem 2, Corollary 1, and notes (~47 lines; current 95 lines)
1. **Step 1 (Unit-noise reduction & losses; ~7 lines; was 16).**  
   Tighten the Lemma A.3(i) reduction to $\alpha^*=0,\sigma_*=1$ preserving defined posteriors, $S_0,b_j,J_n,n_\beta$, and A1–A7′; define $Z_n^{(a)},Z_n^{(b)}\in[0,1]$.
2. **Step 2 (Transfer from Theorem FD — merges Steps 2–4; ~17 lines; was 32).**  
   Cite Lemma B.5(o)–(vii) directly to get $(X,\theta^*)\in\mathcal X_n(p)$ (and $\mathcal X_n^{\rm BM}(p)$ under A7′(b)) on $\mathcal A_n$, and a.s. on $\mathcal A_n$ the posterior equals $\pi_{X,\theta^*,e}$ (Lemma A.3(ii)), giving $Z_n^{(a)}\le Z^{\rm(iv)}$ and $Z_n^{(b)}=Z^{\rm(i)}$. Set $C^\circ,n^\circ$ as maxima over $s_0'\le s$, extend $Z^{\rm(iv)},Z^{\rm(i)}$ by $0$ off $\mathcal A_n$, apply Fubini using $e\perp X^r$ (A1) and $5n^Ae^{-c_2n/L^4}\le r_n$ ($n\ge n_{A,L}$) to get (D.1) with $C_E:=C^\circ+1$ and $n_E:=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$. Cut L720–721 and L735 commentary.
3. **Step 3 (Theorem 2(a) and (b) — merges Steps 5–6; ~13 lines; was 25).**  
   State once: for any $[0,1]$-valued loss $Z$ equal to $1$ on excluded sets with $E^*Z\le C_Er_n$, taking $K_\varepsilon:=C_E/\varepsilon$ and $n'_\varepsilon:=\min\{n\ge n_E:C_Er_n<\varepsilon\}$ gives $K_\varepsilon r_n<1$ (as $r_n$ decreases on $n\ge3$), so excluded sets lie in $\{Z>K_\varepsilon r_n\}$ and Markov gives $P^*(Z>K_\varepsilon r_n)\le\varepsilon$ (also proving Note 7). Apply to $Z_n^{(a)}$ plus Lemma A.6(3) and $J_n=\emptyset$ for **(a)**; apply to $Z_n^{(b)}$ plus (D.1), Lemma A.6(1) for PIPs, and Lemma A.6(2) on $\{Z_n^{(b)}<\frac12\}$ with Markov for HPM/MPM for **(b)**. Cut L745–747 and L756–757.
4. **Step 4 (Corollary 1; ~4 lines; was 6).**  
   Set $C_\beta:=C_{\rm sel}(s,A)+1$; $\log(p\sqrt n)\le(A+\frac12)\log n$ and decreasing $\log n/n$ on $n\ge3$ give $n_\beta\le n^*$, and Step 3 applies with $C_E,n_E$ free of $C_\beta$ (also proving Note 8).
5. **Step 5 (Notes 3 and 5; ~6 lines; was 16).**  
   *Note 3* (3 lines): on $\mathcal A_n$ no predictor is dropped and $Cy^r\ne0$ a.s., so Lemma A.7 gives $E^*Z_n^{(b)}\ge P^*(\mathcal A_n)/(1+\sqrt{n+1})$ with $P^*(\mathcal A_n)\to1$ by Lemma B.5(o). *Note 5* (3 lines): Lemma A.6(1) gives the first claim, and on $\{Z_n^{(b)}<\min(q,1-q)\}$ we get $\{j:\mathrm{PIP}_j>q\}=S_0$; Markov with (D.1) bounds the complement by $C_Er_n/\min(q,1-q)$.

---

## 6. `ROUTE-CHANGE` Owner Options (Not in Proposal; Not Developed Further)

1. **RC-1 (R-01b — Unified fixed-design loss $W$; est. −9 extra lines):** Replace the two classes $\mathcal X_n(p),\mathcal X_n^{\rm BM}(p)$ and two losses $Z^{\rm(iv)},Z^{\rm(i)}$ in Theorem FD by the single loss $W:=\pi(\{S\in\Omega:S\not\supseteq J^{\rm samp}\}\cup\{S\in\Omega:S\supsetneq S_0\})$ on $\mathcal X_n(p)$ alone. Then $Z^{\rm(iv)}\le W$ always and $Z^{\rm(i)}=W$ under BM($c$), collapsing Theorem FD and Part D Step 2–4's dual Fubini checks into one.
2. **RC-2 (R-03 — Drop (G2) from $\mathcal G_n$; est. −8 extra lines):** Replace $\mathcal G_n=\text{(G1)}\cap\text{(G2)}\cap\text{(G3)}\cap\text{(G4)}$ by $\text{(G1)}\cap\text{(G3)}\cap\text{(G4)}$. Since (G2) is only used in Lemma C.4(b) on sets $S=S_0\cup J$ ($|J|\le m^\sharp_n$), and $S=\emptyset$ is underfitting with $|J'(\emptyset)|=0\le j_0$, orthogonal decomposition gives $\|P_{S_0\cup J}e_c\|^2=N_\emptyset+\chi^2_J\le(C_*+C_Am^\sharp_n)\log n$ deterministically on (G3)$\cap$(G4), avoiding the union bound over all $T$ of size $\le m^\sharp_n+s_0$.
3. **RC-3 (T-01 / L-01b — Closed-form Lemma C.2 denominator via $x-\log x\ge1$ and Stirling; est. −14 extra lines):** Instead of bounding $m^c_{b_+}(S_0)/f_0$ via the $v$-integral, $F(v)$, Taylor's theorem on the split interval $I$, and $c'_{\rm IG}$, bound $\ell(S)/\ell(S_0)$ directly by monotonicity of $b\mapsto(2b+Q)^{-\nu}$, substitute only $m^c_{b_-}(S)$, and bound the remaining factor $e^{-E'/2}(b_++Q^c_{S_0}/2)^\nu/\Gamma(\nu)\le 2\sqrt e\,e^{b_++\bar\rho/2}\sqrt n$ pointwise using $\log x\le x-1$ and Stirling's lower bound $\Gamma(\nu)\ge\frac{1}{2\sqrt e}\nu^{\nu-1/2}e^{-\nu}$ (also relaxing $n\ge16$ to $n\ge5$).
4. **RC-4 (T-02 — Untruncated chi-square MGF in Lemma C.6; est. −6 extra lines):** Instead of truncating $e^{\chi^2_J/2}$ with $\mathbf 1\{\chi^2_J\le\tau_j\}$ and invoking Lemma C.1(b), split the superset exponent at $t_n:=\frac12(1-\frac{1}{C_A\log n})\in(0,\frac12)$, absorb the excess on (G3) into $e^j$, drop the indicator, and take the exact chi-square MGF $E_e[e^{t_n\chi^2_J}]=(C_A\log n)^{j/2}$, eliminating Lemma C.1(b).

---

## 7. Verification Status

- **VERIFIED:** Every `SAME-PROOF` item (R-01a, R-02, R-04–R-10, L-01a, L-02–L-08, D-01–D-04), all 5 conditions of $n_0$, all tightness boundaries for frozen constants ($j_0,C_*,c_0,C_{\rm sel},C_q$), and all algebraic steps in §4. **No `SAME-PROOF` step is UNVERIFIED.**
- **TO VERIFY (only if optional `CITATION` T-03 is adopted):** exact page number `p. 1325` of Laurent & Massart (2000), *Ann. Statist.* **28**(5), 1302–1338, Lemma 1 (the lemma statement and number are standard).
