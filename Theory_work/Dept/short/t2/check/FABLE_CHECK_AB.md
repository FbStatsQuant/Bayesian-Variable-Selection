# Independent Fable check, half A–B (F4): §3, preamble of §4, Part A, Part B of `THM2_SHORT.md`

F4 (Fable, wrote none of the text), 2026-12-08, 23:50 CST. Text checked: `Theory_work/Dept/short/t2/THM2_SHORT.md`
at commit e26669cb (working tree clean), lines 122–385, against the signed `Theory_work/Dept/t2/THM2.md` lines 126–430;
plus Lemma A.7 at its new place (short l.689–705) and every citation of Parts A–B from Parts C–D (short l.386–714).
"S" = line of `THM2_SHORT.md`; "T" = line of the signed `THM2.md`.

## 1. Verdict

**PASS WITH FIXES.** The mathematics of the half is correct and is the signed proof: 0 ERROR, 0 GAP, and no departure
from the same-proof rule in the text. Fixes asked: one false sentence in the Plan (AB-1), and the correspondence
deliverable is not yet in the form HQ ruled for CP-B (AB-4). Three optional wording points.

## 2. Findings

| id | severity | S | T | finding | exact fix |
|---|---|---|---|---|---|
| AB-1 | MINOR (the sentence is false as written; fix needed) | 140–141 | 159 | The Plan says "Every lemma is proved here. The only facts used without proof are elementary and are listed in §5." Since D6 was adopted, Lemma C.1(a) is not proved in the file: its proof (S 431–433) is the Laurent–Massart citation. | Replace by: "Every lemma is proved here, except the two tail bounds of Lemma C.1(a), which are cited there (Laurent and Massart 2000). The other facts used without proof are elementary and are listed in §5." |
| AB-2 | MINOR (optional) | 202 | 235–236 | "(d), (e) apply to $S\subseteq T$ ($\mathsf A'=X_T$, $j=\lvert T\rvert-\lvert S\rvert$)": for $T=S$ item (e) ($j\ge1$) does not literally apply. It does not matter: every use has $T\supsetneq S$ (S 535, 538: $S_0\cup J$, $\lvert J\rvert\ge1$; S 556–557: $S'\supsetneq S$ for an underfitting $S$; S 695–696: $S_0\cup\{j\}$) or is the one-matrix bound $D\le(n+1)^k$ (S 476). | None needed. If wanted: "apply to $S\subsetneq T$". |
| AB-3 | MINOR (optional) | 131 | 147 | "A1 in … Steps 1, 3, 4": Part D now has one heading "Steps 2–3" (S 630). The reference still resolves (A1 is used at S 642). | None needed. If wanted: "Steps 1–4". |
| AB-4 | RULE (the correspondence deliverable, not the proof text) | 7 | — | HQ directive 18 ("4.3 at CP-B: for each row: line ranges, the Lean declaration, each exceptional event with its probability, each $n_0$ condition"). At e26669cb: (a) `CORRESPONDENCE.md`, cited at S 7, does not exist; (b) in the writer's three tables (`write/PART_AB.md` l.281–355) the Lean-declaration column is empty in every row; (c) the "new lines" there are lines of `PART_AB.md`, not of `THM2_SHORT.md`. | When the lead assembles `CORRESPONDENCE.md`: add 118 to every "new line" of the A–B tables (PART_AB l.4 = S 122; I checked that PART_AB l.4–267 and S 122–385 are identical); fill the Lean column from `check/LEAN_DECLS.md`. Events, probabilities and thresholds are complete (§5 below). |
| AB-5 | MINOR (table) | 352–354 | 354–360 | Row "B.4" of the old ↔ new table says "inlined, at unit noise" but not that the displayed conclusion $\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$ of the signed lemma is no longer displayed (only its consequence $b_j\le\sqrt{\bar\kappa}/\varphi$; the writer says so in his list (iii) item 5). Nothing uses the sum bound (T 395 uses only the consequence). | Add to the row: "the sum bound is derived in the line, not displayed". |
| AB-6 | MINOR (outside my half; for the lead / F5) | 11, 726–728 | 14–15, 817 | Same root as AB-1: the head says "every lemma it uses is proved in it", and §5 says "Citations used in the proof: none … One exact citation is offered as an alternative for Lemma C.1(a)". But S 431–433 uses the citation as the proof, as HQ ruled (D6 adopted, in the main text). | Head: add "except Lemma C.1(a) (cited)". §5: "Citations used in the proof: one, in Lemma C.1(a): Laurent and Massart (2000), …, inequalities (4.3), (4.4)." |

No ERROR. No GAP. No RULE finding against the text of §3, the preamble, Part A or Part B.

## 3. Coverage (every signed item of the half; all checked in full)

Method: (1) a diff of T 126–430 against S 122–385: every line not named below as changed is byte-identical;
(2) each statement and proof re-derived by hand from the short text alone, the identical ones included; (3) the numbers
of B.2, B.3 and the new arithmetic recomputed by script (scratch, not in the repo).

| signed item | T | S | result |
|---|---|---|---|
| §3, four steps | 126–139 | 124–129 | compressed; same steps, events (E), (F$_\lambda$), (F$_w$), BM($c$), same probability $1-5n^Ae^{-c_2n/L^4}$. Correct. |
| §3 "one difference from [PF]" | 141–145 | — | cut; a remark on an older proof; nothing in the proof uses it. |
| §3 where each assumption enters | 147–151 | 131–135 | B.4 removed, A.5(d) added for A3; checked against the short text item by item: true (AB-3 optional). |
| Plan | 155–159 | 139–142 | compressed; "§5" is right (S 715). One false sentence: AB-1. |
| Standing notation | 161–169 | 144–152 | identical. |
| A.1 | 173–185 | 156–168 | identical; re-derived ($G+\frac1n(G+I)=\frac1nH$; completing the square; the two determinants give $D^{-1/2}$). |
| A.2 | 187–197 | 170–180 | identical except the closing remark on the shape $\nu$ (cut; the proof already has $\mathfrak a=a_0+n/2=\nu$). Re-derived. |
| two descriptions of the prior | 199–200 | 182–183 | identical; $p\,B(k+1,2p-k)=\frac12/\binom{2p-1}k$ re-derived. |
| A.3 | 202–208 | 185–191 | identical. |
| A.4 (a)–(d) | 210–216, 221–227 | 193–199, 204–210 | identical; re-derived. |
| A.4 (e) | 217–219, 227–233 | 200–201, 210–216 | statement now reads $1\le D'/D\le(n+1)^j$; the "$1\le$" is the signed T 236, and the proof now says why ($D'/D\ge\prod_{i\le j}f(\lambda_i(G'))\ge1$ as $f\ge f(0)=1$). Correct. **HQ item present and as signed (unconditional two-sided bound).** |
| A.4 application | 235–236 | 202 | folded into the statement; says the same for $T\supsetneq S$ (AB-2). |
| A.5 (a)–(c) | 238–241, 247–251 | 218–221, 228–232 | identical; re-derived ((c): at most one factor is $\le1$ instead of $\le\frac12$, hence the 2). |
| A.5 (d), signed part | 242–245, 251–255 | 222–225, 232–236 | identical; re-derived. |
| A.5 (d), new sentence | 411–412, 553 | 225–226, 236–237 | see §3.1. Correct; same $C_m$ as T 553. |
| A.6 (1)–(3) | 257–265 | 239–248 | identical. **(1) is for a general $B\subseteq2^{[p]}$: present.** |
| extension by zero | 267–269 | 240–241 | a parenthesis in the statement, same content. **Present.** |
| A.7 | 271–279 | 690–698 | moved to Step 8, word for word (diff: only the prefix "*Note 3.*"); statement and proof complete at S 690–698; its use S 700–705 follows it. Re-derived ($(p-s_0)(s_0+1)-(2p-1-s_0)=(s_0-1)(p-s_0-1)$). It still carries the number A.7 (cited as "[T2] Lemma A.7" by `Dept/t3/phase1/round1/REVIEW_CA.md:19`). |
| Part B opening, $c_1$, $c_2$ | 283–285 | 252–254 | identical. **$c_1=1/576$, $c_2=10^{-5}$ as signed.** |
| B.1 (i)–(iv) | 287–298 | 256–267 | identical. **(iii) present.** Re-derived (the constants 16 and 8 in (iv)). |
| B.2, $\mathcal E_1$ | 300–311 | 269–280 | identical. **Window $[\frac12,2]$; $\mu=1/(64L^4)$, $\lambda=1/(96L^4)$ as signed.** Exponents recomputed: $-1/512$, $-1/576$. |
| B.3, $\mathcal E_2(q)$ | 313–352 | 282–321 | identical. **Degenerate-direction step (kernel $\mathcal N$, Moore–Penrose root) present; $\mu=1/(640L^4)$, $\lambda=1/(384L^4)$, window $[\frac45,2]$ as signed.** Recomputed: $-1/6400$, $-1/768$; $(\log2+2+2\log21)c_2=8.782\times10^{-5}$; $0.7372^2=0.5436$. |
| B.4 | 354–360 | 352–354 | inlined at $\sigma_*=1$ into the proof of B.5(ii); the two lines are the signed proof with $\sigma_*=1$; correct in the unit-noise problem of the lemma (A6 reads $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa$). Used only there in the signed proof (T 395). |
| B.5 statement, constants, $n_B$ | 362–368 | 323–329 | identical. |
| B.5 (o) and proof | 369, 385–387 | 330, 346–348 | identical. |
| B.5 (i) and proof | 372, 389–390 | 333, 350 | proof compressed to "Lemma B.2 and A3"; Lemma B.2's last sentence (S 271–272) gives $p_{\rm ret}=p$ and $\operatorname{supp}\theta^*=S_0$. Sufficient. |
| B.5 (ii) and proof | 373, 394–396 | 334, 352–357 | signed proof with B.4 in front. Correct. |
| identity (B.1) | 398–403 | 359–364 | identical. **Inside the proof of B.5, for $\lvert T\rvert\le q_n$, as signed.** |
| B.5 (iii), (iv): size of $T$ | 405–407, 411–415 | 366–369 | new arithmetic; see §3.2. Correct. |
| B.5 (iii), (iv): floors | 408–409, 415–416 | 371–372, 374–375 | identical in content. |
| parenthesis "only the size clipped at $p$" | 416–417 | — | cut; the short text never claims $s_0+m^\sharp_n\le q_n$, only $\lvert T\rvert\le\min\{p,\lceil C_q\log n\rceil\}$ (S 369), so nothing is lost. |
| B.5 (v) | 378, 392 | 339, 377 | first sentence of (vi) and of its proof. **Still stated and proved for every $j$.** |
| B.5 (vi) | 379–381, 419–423 | 339–342, 378–381 | identical in content; the chain $\frac{b_j^2}2\cdot\frac{\varphi^2}4\cdot\frac n{\log n}\ge\frac{C_\beta^2}{16}$ re-derived. |
| B.5 (vii) | 382–383, 425–427 | 343–344, 383–384 | compressed (formulas for $X$, $\theta^*$ not repeated). Same content. |
| closing paragraph | 429–430 | — | cut; the dependence of $(M_E,\varphi_0,g_0,c)$ is read from their formulas at S 325. |

### 3.1 Lemma A.5(d), new sentence (S 225–226, 236–237)

Statement: if also $p\le n^A$, $A\ge1$, then $m^\sharp_n+s_0\le C_m\log n$, $C_m:=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$.
Check: by the signed part, $m^\sharp_n\le s_0+\lceil u\rceil\le s_0+u+1$ with
$u=\big(\log\binom p{s_0}+\frac{s_0+2}2\log n\big)/\log2$; $\binom p{s_0}\le p^{s_0}\le n^{As_0}$; so
$m^\sharp_n+s_0\le2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}\log n=2s_0+1+(C_m-2s_0-1)\log n\le C_m\log n$, the last step because
$\log n\ge1$ ($n\ge3$, standing notation S 152). Correct. $C_m$ is the constant of T 553, and the first inequality is
T 411–412; the sentence is the signed claim stated once, as CP-A v2 ruled. Numerical cross-check: for 1946 triples
$(n,p,s_0)$ with $A\in\{1,1.5,2,3\}$, $n\le400$, I computed $m^\sharp_n$ exactly from its definition (rational
arithmetic): $s_0\le m^\sharp_n\le$ the signed bound and $m^\sharp_n+s_0\le C_m\log n$ in every case (largest ratio 0.58).

Uses: S 367 (B.5(iv)): on $\mathcal A_n$, (i) gives $p_{\rm ret}=p$ and $s_0\le K$, A3 gives $p\le n^A$: hypotheses met.
S 502–503 (Part C): the class has $2\le p\le n^A$, $A\ge1$, $s_0\le K$, all columns retained: hypotheses met, and
$\delta_n\le\bar\delta_n=3\sqrt{\log n/N}+C_AC_m(\log n)^2/N$ is right; the $n_0$ condition $\bar\delta_n\le\frac12$ (S 582)
is the signed one (T 652). S 392, 439, 473 use the definitions of $m^\sharp_n$ and $R_m$ only; both are in A.5(d) as signed.

### 3.2 Size check for Lemma B.5(iii), (iv) (S 366–369), re-derived in full

Frozen window: $q_n=\min\{p,\lceil C_q\log n\rceil\}$, $C_q=2(s(A+2)+4)/\log2=(2sA+4s+8)/\log2$.
- $h:=\log n/\log2$. As $\log2<1$, $h\ge\log n$; as $n\ge3$, $\log n\ge1$. $C_q\log n=(2sA+4s+8)h$. ✓
- (iii): $j_0=\lceil(2A+1)s_0\rceil+1\le(2A+1)s_0+2$, so $s_0+j_0\le(2A+2)s_0+2\le2sA+2s+2\le(2sA+4s+8)h=C_q\log n$
  ($s_0\le s$, $h\ge1$). ✓
- (iv): $C_m=C_m(s_0)$ is increasing in $s_0$, and $C_m(s)=2s+1+\frac{sA+s/2+1}{\log2}$ (as $(s+2)/2=s/2+1$). By A.5(d),
  $s_0+m^\sharp_n\le C_m(s_0)\log n\le C_m(s)\log n=(2s+1)\log n+(sA+\frac s2+1)h\le(2s+1)h+(sA+\frac s2+1)h=(sA+\frac52s+2)h$,
  and $sA+\frac52s+2\le2sA+4s+8$. So $s_0+m^\sharp_n\le C_q\log n$. ✓
- Conclusion: for $J\subseteq[p]\setminus S_0$ with $\lvert J\rvert\le j_0$ or $\lvert J\rvert\le m^\sharp_n$, $T=S_0\cup J\subseteq[p]$ has
  $1\le s_0\le\lvert T\rvert=s_0+\lvert J\rvert\le C_q\log n\le\lceil C_q\log n\rceil$ and $\lvert T\rvert\le p$, so $1\le\lvert T\rvert\le q_n$. ✓ The case
  $s_0+m^\sharp_n>p$ is covered by the clip at $p$.

Against the signed text: same inputs (A.5(d), A3, $s_0\le s$, $n\ge3$), same conclusion $\lvert T\rvert\le q_n$, same window, no new
threshold. The signed text compares the unrounded bound with $C_q\log n$ and uses the number 3.16; the short text
compares the rounded $C_m\log n$. That is bookkeeping, not a change of route. The same script confirms each inequality
of the chain on the grid above with $s\in\{1,2,3,5\}$ (the two sizes use at most 45 % of $C_q\log n$).

### 3.3 The writer's list (iii) of doubtful places: all 11 checked

1 size check: correct (§3.2). 2 A.5(d): correct (§3.1). 3 A.4(e) and $T=S$: does not matter (AB-2). 4 A.6 parenthesis:
same content. 5 B.5(ii) at unit noise: correct (and AB-5). 6 proof of (i): sufficient. 7 vacant labels: no "B.5(v)",
"B.4" citation anywhere in S 386–731 (grep); the Plan says so (S 141–142). 8 (vii): fine. 9 §3 step numbers: resolvable
(AB-3). 10 "§5": right. 11 `PART_CD.md`: interface checked below.

### 3.4 Interface from the other side: every citation of Parts A–B in S 386–714

A.1 (S 445, 462: general $a$, the minimum formula): exists. A.2 (398, 420, 445, 693): exists. A.3(i), (ii) (621, 638):
exist. A.4 (419); A.4(b) (513, 536, 560); A.4(c) (516, 536, 560; needs $k\ge1$ and a floor, both supplied);
A.4(d) (538, 557, 696); A.4(e) (476: $D\le(n+1)^k$; 535: lower bound under the floor $g_0$; 556, 695: unconditional upper
bound): all exist and say what is used. A.5 ratio (695), A.5(a) (556), A.5(c) (548), A.5(d) (392, 439, 473, 502): exist.
A.6(1) (676, 706), (2) (680), (3) (667): exist. A.7 (701, 705): at S 690. B.5 (631–632), (o) (655, 704), (i)–(iv) and
(vi) as (E), (F$_\lambda$), (F$_w$), BM($c$), $s_0\le K$, $c>c_0(s,A)\ge L_*(s_0,A)$ (635–636), (vi) (642), (vii) (643),
$n_B(s,A,L)$ (654): exist and match; (iii) also gives $\varphi_0\in(0,\frac12]\subseteq(0,1]$ as the class needs.
Lemma B.3 in §5 (S 724): exists. No citation of a vacant number.

### 3.5 Boundary cases of T 849–862 that fall in this half

$p=s_0$: B.5(iii), (iv) hold with $J=\emptyset$ only; A.7 excluded by its hypothesis $s_0<p$ (S 705). $s_0=K$: A.5(d)
gives $m^\sharp_n=K$. $m^\sharp_n+s_0>p$: §3.2, clip at $p$. Constant predictor: outside $\mathcal E_1$ (S 271); extension by
zero in A.6 (S 240–241). $s_0$ changing with $n$: $M_E$, $C_q$, $n_B$ and the size check are in terms of $s$.
$J_n=\emptyset$ and rows $n<n_\beta$: B.5(vi) is conditional ("if A7′(b) holds at this $n$"). All covered.

## 4. Constants trace (this half)

| constant | where it enters S 122–385 | as signed |
|---|---|---|
| $j_0=\lceil(2A+1)s_0\rceil+1$ | B.5(iii) (S 335–336), size check (S 367) | yes |
| $C_*$, $c_0$, $C_{\rm sel}$ | B.5(vi): $c=C_\beta^2/16>c_0(s,A)\ge\max\{4C_*(s_0,A),32[s_0(A+1)+2]\}$ (S 339–340, 378) | yes |
| $C_q$ | $q_n$ (S 325); $n_B$ (S 326); size check (S 366–369) | yes |
| $n_{C_q+1}$ | the fixed $n$ of B.5, via $\lceil C_q\log n\rceil\le(C_q+1)\log n$ (S 327–328) | yes |
| $n_\beta$ | not in this half; B.5(vi) is stated at one $n$ | yes |
| $c_1=1/576$, $c_2=10^{-5}$ | S 254; B.2, B.3, B.5(o) | yes |
| $M_E=2s^2\bar\kappa/\varphi^2$, $\varphi_0=\varphi/2$, $g_0=c_\psi/8$, $c=C_\beta^2/16$ | S 325 | yes |
| $C_m$ | A.5(d) (S 226); used S 367–368, S 502–503 | yes (T 553) |

Dependence of $C_E$, $n_E$: this half feeds Part D only through $n_B(s,A,L)$, the bound $5n^Ae^{-c_2n/L^4}$ (so
$n_{A,L}$), the class constants $(M_E,\varphi_0,g_0,c)$, functions of $(s,\bar\kappa,\varphi,c_\psi,C_\beta)$, and $C_m$,
a function of $(s_0,A)$. So the dependence on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ alone is preserved, with $L$
entering only through $n_B$ and $n_{A,L}$, as in T 871–872. No constant, event or threshold of the half is new or changed.

## 5. Correspondence-table check (`write/PART_AB.md`, "## Deliverables")

- **Rows.** Every signed item of T 126–430 has a row (46 rows; checked one by one). Every signed line range is right.
  Every "new" range is right as a range of `PART_AB.md`; in `THM2_SHORT.md` it is that range + 118 (AB-4).
- **Kinds.** All true. "kept" rows are byte-identical (diff). The rows marked changed list exactly the changes the diff
  shows; I found no change that the table does not report. One row to complete: AB-5.
- **Exceptional events** (6 rows): complete for the half, each with the signed probability; none changed.
- **Thresholds** (11 rows): complete; no threshold became larger or changed its dependence; $n_B$, $n_{C_q+1}$ as signed.
- **Line counts:** signed 27 / 18 / 110 / 151, new 15 / 17 / 96 / 136: right.
- **Missing:** the Lean-declaration column (empty in all three tables) and the file `CORRESPONDENCE.md` itself (AB-4).
- **Against CP-A §4.2–§4.3 as signed by HQ:** B.1(iii) kept; (B.1) as signed (not for a general window); B.4 inlined;
  (v) into (vi); A.7 in Step 8; one size check; $c_1$, $c_2$, the windows and the degenerate-direction step kept. The one
  planned cut not made ("the Chernoff calculation written once") leaves the signed text in place, which is allowed.

## 6. What I could not check

- The Lean declarations for the rows (column empty; no build allowed).
- Citations of Theorem 2's lemma numbers from outside: I grepped only `Dept/t3`, `Dept/t5`, `Dept/short/t1`,
  `Dept/short/c2g` (one hit, "Lemma A.7", number preserved). Not checked: the tex appendix, the Lean comments, other
  departments' files, for "Lemma B.4" and "Lemma B.5(v)" (now vacant).
- Parts C–D beyond the citations of Parts A–B (F5's half), and the Laurent–Massart reference itself.
- The writer's remarks on line wrap and page estimates.
