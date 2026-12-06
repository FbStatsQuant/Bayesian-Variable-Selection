Overall: All five required fixes (J7-1 to J7-5), all eleven nitpicks (N7-1 to N7-11, including the "about 240" reading note under §A), and all verbatim checks pass completely, with no remaining or newly introduced step-breaking issues.

## Fix-check table

| Item | Status | Reason and location |
|---|---|---|
| J7-1 | FIXED | `(FG)` is copied word for word from `PROPOSAL_FINAL.md` §2.3 (including the two follow-up sentences) between rules before Prop. 5.1 with the required pointer (l. 1165–1179); $m$ is defined in §5.1 (l. 1191); §B "Who uses what" (l. 209–210) and Remarks 5(b)–(c) (l. 1616, 1624) point to §5. |
| J7-2 | FIXED | Lemma 4.2 (l. 1098–1133) uses response-scale draws ($\beta_{{\rm draw},j}=\theta_j/\hat s_j$, variance $v$, citing `wave2/M/PROOF.md` l. 108–111 and L-SCALE §3), gives exact $H_n$-formulas for $G_S$, $X_{c,S}^\top y_c$, $\|y_c\|^2$, covers $2\le p_{\rm ret}<p$ from `[DIST]`/`[LS]` §0 with explicit $w(k)$ and cap in $p_{\rm ret}$, notes §0.2/`wave2/M` are for $p_{\rm ret}=p$, and states $\Psi_i$ is common to both experiments. |
| J7-3 | FIXED | $c_w\log n\ge s$ is added to §2.2(a) while keeping $q\ge 1$ for $s=0$ (l. 588–589); (a)–(c) hold for every $n\ge n_{\rm I}$ with $(\log n)^2$ in (b), separated from (d)–(f) on (2.1) (l. 587–603); §0.2–§0.3 (l. 280–282, 293), Lemma 2.1 (l. 614–616), $n_0(M)$ (l. 777), and $n_{\rm II}$ (l. 824–833) are updated with $n_{\rm I}, n_0(M), n_{\rm II}\ge e^{s/c_w}$. |
| J7-4 | FIXED | Lemma 6.1 (l. 1515–1551) proves `(SZ)` for $G_n$ using only checked lemmas as stated (L-SCALE items 1 and 5, L-DES (P$^+$), (i), (iv)′, L-SIZE-S@1.0 explicit form, `[P1]` `lem:prior`(c),(d)), with Prover-A's derivation marked strictly as a cross-check (l. 1558–1567); Lemma 6.2 (l. 1569–1578) and Prop. 6.3 (l. 1580–1600) state exact bridge levels ($M'>c_H M$ in (i), $M'=1$ in (ii), plus §10 item 1 l. 1827–1831); head point 2 (l. 73–77) and Remark 2(a),(c) (l. 1503–1506, 1602–1606) correctly state the full-cap case with CA's $p=\bar m_n=2$ example. |
| J7-5 | FIXED | Written out completely in-file: (F$_\lambda$) (l. 864–876), (D11)/(U1) (l. 343–349, 957–958), (U2) and (3.1) for $\rho_n$ (l. 913, 959–986), $2s_0+3x_G\le C_*\log n$ in (S5) (l. 890–892), (S6) (l. 895–900), plus sweep items ((0.1) l. 274–278, (D8) in-sample identity l. 321–326, (D9) l. 327–336, Lemma SC(b) Chernoff arithmetic l. 500–505, §2.4/§3.3 geometric sums l. 692–696, 942–943, §2.6 $v$-step l. 730–735); §0 states the rule (l. 222) and §8 reflects it (l. 1741–1766). |
| N7-1 | FIXED | Lemma 3.1 derives $s_y^2\ge\frac12$ and $b>0$ from (S3) and $t_{S_0}\ge 0$ (l. 848–849, 883–884); §3.5 (l. 1042) and §8 U10 (l. 1773) cite this derivation. |
| N7-2 | FIXED | §5.1 (l. 1208–1210) sets $R_\tau:=I$ when $\tau=\sqrt\ell\,e_1$ (including $\tau=0$) and $R_\tau:=I-2\mathsf u\mathsf u^\top/\|\mathsf u\|^2$ with $\mathsf u=\tau-\sqrt\ell\,e_1$ otherwise, with the check $2\mathsf u^\top\tau=\|\mathsf u\|^2$. |
| N7-3 | FIXED | Hoeffding's lemma (convexity proof) and inequality are proved in §5.4 (l. 1276–1287); §5.7(2e) adds uniform continuity for $\int\psi p_\epsilon\to\int\psi\,d\mu_n$ and the open-set/outer-regularity density step (l. 1422–1427); §5.8(6) names the weak law for finite-mean i.i.d. variables (l. 1493), §7(2) uses Chebyshev (l. 1675), and §10 item 3 / §11 match (l. 1836–1839, 1878–1881). |
| N7-4 | FIXED | §5.7 (l. 1444–1454) explicitly derives $P(U^2>x)\ge x^{-3/2}/(3\pi)$ ($x\ge 1$), $P(\sum U_i^2>2n)\ge c n^{-1/2}$, and $P(\chi^2_n>2n)\le e^{-n/8}$ via `[P3]` `lem:chi`(a), replacing "of order $n^{-1/2}$" with "at least $c n^{-1/2}$". |
| N7-5 | FIXED | §10 item 1 reads "shown to be contained in $\mathcal E^+_{\rm des}(q)$ (Lemma E3(ii))" (l. 1820); §3.1 notes "except $\upsilon_n$, which tends to $1$" (l. 807). |
| N7-6 ("about 240" reading note) | FIXED | Placed directly under §A outside the frozen text with exact ruled wording (l. 85–86) and cross-referenced in §10 item 4 (l. 1840–1844); §A itself is unchanged. |
| N7-7 | FIXED | (D8) (l. 317–326), §8 (l. 1741, 1751), and §11 (l. 1873) cite L-HELL@1.0 `(H-pop)` (general-target form) in place of `[DIST]` Lemma H, with the in-sample identity written out. |
| N7-8 | FIXED | Crosswalk notes added outside the frozen text immediately under the §A heading (l. 83–85) and §B heading (l. 179–180), and ledger Note 6 is reproduced in §B (l. 204). |
| N7-9 | FIXED | Free level renamed $\Theta$ (§3.3–§3.5, l. 926, 950–951, 1016, 1039–1064), Lemma PR sets renamed $(\mathsf A,\mathsf D)$ (§1.2, §1.4, l. 384–394, 517–540), net matrix renamed $\mathsf F$ (§1.1–§1.2, l. 377–379, 411–418), §7 sign renamed $\mathsf{sg}$ (l. 1633–1668), and §0 "Symbols" extended (l. 230–236). |
| N7-10 | FIXED | Proposition 4.3(ii) statement (l. 1140) and proof (l. 1155–1156) include $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$) via (D7) item 4. |
| N7-11 | FIXED | §3.1 $n_{\rm II}$ (l. 824–831) scopes "for every $1\le s_0\le s$" at the start and writes $\max_{1\le s_0\le s}\{(1+\iota_n(s_0))\,4\varkappa\,C_*(s_0)\}\le c'$ (l. 829). |

## Verbatim and input checks (script-verified)
- **§A (l. 89–174) vs `PROPOSAL_FINAL.md` §3:** exact byte-for-byte match.
- **`(FG)` definition (l. 1170–1177) vs `PROPOSAL_FINAL.md` §2.3 (l. 155–162):** exact byte-for-byte match.
- **§B ledger table and Notes 3, 5, 6 (l. 183–204) vs `main:Theory_work/LEDGER.md` (`160f8cd8`):** exact verbatim match on all 16 statement cells and all three notes.
- **Lemma 6.1 inputs:** every invoked lemma (`L-SCALE` items 1 and 5, `L-DES` (P$^+$), (i), (iv)′, `L-SIZE-S@1.0` explicit form in `L-SIZE.md` §3.1 / `W3-DIST/work/C_size/S.md` l. 31–44, `[P1]` `lem:prior`(c),(d)) is applied strictly as stated under its checked hypotheses, and all newly written-out algebraic steps in §§0–7 check out.

## New or open remarks
None (`CN2-*`: 0 `[important]`, 0 `[minor]`).
