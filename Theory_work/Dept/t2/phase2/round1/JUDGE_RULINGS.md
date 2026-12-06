IMPORTANT: 0  NITPICK: 11

# Theorem 2 + Corollary 1, phase 2, round 1: judge rulings (Judge2)

No required fix: J2P items, none. The 12 council remarks are all correct and all nitpicks (N1 … N11 after merging two duplicates). The route change is accepted. No round 2 is needed.

**What I did.** I read `phase2/round1/MERGED.md` in full and re-derived every lemma and step by hand: A.1–A.7, B.1–B.5 with (B.1), C.1–C.9, Theorem FD, Steps 1–8, and the limit of §6.5. I found no failing step. I compared §1 and §2 with the signed file by script. I ran no numerical tests of my own; CF's are recorded in its review.

**No pause condition holds.** Round 1 of 4. No seat disputes that the statement is true or that the proof is correct.

## Remark table

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CF-1 | minor | NITPICK | N1 | Correct that §5 is silent on note 4. Ruled below: note 4 is not a lemma of the proof, so the safe-stop clause on lemmas does not apply to it; §5 must say so. |
| CA-4 | minor | NITPICK | N2 | Correct. §6.5 needs $0<C_\beta<\sqrt2$ and the one-line Taylor step. I re-derived the limit: $D_1=n$, $Q_\emptyset-Q_1=z_1^2/n$, $z_1^2/(n\log n)\to C_\beta^2/2$, log-odds over $\log n$ tends to $C_\beta^2/4-\tfrac12$. |
| CF-2 | minor | NITPICK | N3 | Correct. The conditions inside $n_0$ are spread over Part C. I collected them too; each depends only on $(s_0,A,M,\varphi_0,g_0,c)$, so the dependence of $n_{\rm FD}$ and $n_E$ is as signed. |
| CF-3 | minor | NITPICK | N4 | Correct on both points; both claims are true. $EX^4\le128L^4$ needs $a^2+\sigma^2=1$ (stated two lines above, not at the step); the last display of Lemma B.3 uses $c_2n/L^4\ge\Lambda\ge1$. |
| CF-4, CN-3 (a) | minor | NITPICK | N5 | Correct: A1 (i.i.d. rows) also enters Lemmas B.2 and B.3, and A3 enters B.5 (o), (i), (iv), (vi). §3 is a summary; the proof itself uses them where it should. |
| CF-5 | minor | NITPICK | N6 | Correct. None of the listed facts needs writing out; three used facts are missing from the list. |
| CA-1, CN-1 | minor | NITPICK | N7 | Correct. $R_m$ is undefined for $m\le-2$; Lemma C.2 is used only at $m=m^\sharp_n\ge1$. In A.5(d) "the integer $\tilde m$" must be the unclipped ceiling expression; the displayed conclusion is right either way because $R_K=0$. |
| CA-2 | minor | NITPICK | N8 | Correct: $n^{As_0}(n+1)^{s_0/2}$ is a cost factor from Lemma C.7(a), not a count of rivals. The display of Lemma C.9 uses the right multiplicity, $2^{s_0}-1$. |
| CA-3 | minor | NITPICK | N9 | Correct: A7′(b) can hold at a row before $n_\beta$, so $J_n=S_0$ is possible there. §6.3 is a summary; Steps 5–6 handle both cases. |
| CN-2 | minor | NITPICK | N10 | Correct: $\mathcal G_n$ does not exclude $y_c=0$, where $\ell$ is undefined. The proof of Theorem FD says "all bounds are for $Cy^r\ne0$"; the sentence belongs before (C.1). The event is null. |
| CN-3 (b) | minor | NITPICK | N11 | Correct: the strict inequalities meant are in Steps 6 and 8. |

Remarks ruled wrong: none.

**Ruling on CF-1 (note 4).** The signed text calls note 4 "a remark outside the theorem" and names its proof (the paper's Lemma `lem:B-aux-below`) and its check record; the owner signed it in that form. No step of §4 uses it. The safe-stop clause "every lemma is proved, an input from another theorem, or a verified citation" is about the lemmas the proof uses, so it does not reach note 4. Note 4 remains the one mathematical claim of the signed text whose full proof is not in this file. Its support here is the earlier record and the computation of §6.5, which all three seats and I re-derived. Moving the proof into the file is half a page and would cost one fix-check round; I do not require it.

## Edits for the final phase-2 file

None touches §1 or §2. None changes a step, so none needs a council round.

- **N1.** §5 gains a row: "Note 4 (the $\sqrt2$ example) | **not a lemma of the proof**: a remark outside the theorem, as the signed text says; no step of §4 uses it | the paper's Lemma `lem:B-aux-below`, record as named in note 4 (before this protocol); §6.5 re-derives the limit from Lemma A.2". The last line of §5 gains: "One claim of the signed text lies outside the proof: note 4 (row above)."
- **N2.** §6.5: write "$0<C_\beta<\sqrt2$", and add: "with $u_n:=z_1^2/[n(2b_0+N)]=O_P(\log n/n)$, $\nu u_n/\log n\to C_\beta^2/4$ and $\nu u_n^2/\log n\to0$ in probability, so $-\nu\log(1-u_n)/\log n\to C_\beta^2/4$".
- **N3.** One display before the proof of Theorem FD listing the conditions that define $n_0$: $n\ge16$; $N\ge4\log n$ and $3\sqrt{\log n/N}\le1$; $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\tfrac12$; $N\varphi_0^2\ge1$; $\delta''_n\le1$; $\rho_n\le1$; $e^{2\epsilon_n}\le4$ and $q_n\le\tfrac12$ with $\epsilon_n$ replaced by its bound in $(s_0,A)$ and $n$; $n\ge c/(c-L_*)$; $n/5\ge(s_0(A+1)+2)\log n$.
- **N4.** Lemma B.3: "$a^4+16L^4\sigma^4\le16L^4(a^2+\sigma^2)=16L^4$" in place of "$a^2,\sigma^2\le1$ and $L\ge1$"; add "as $c_2n/L^4\ge\Lambda\ge1$" at the last display.
- **N5.** §3: "A1 in Lemmas B.2, B.3 (i.i.d. rows), Steps 1, 3, 4 and Part C"; "A3 in Lemma B.5 (o), (i), (iv), (vi), Part C (union bounds) and Step 7".
- **N6.** §8: add $\binom p{q'}\le(ep/q')^{q'}$, the mean and variance of $\chi^2_N$, and monotone convergence; say that the separated-set bound is proved in the text.
- **N7.** Lemma C.2: "for every integer $m$ with $0\le m\le K$". Lemma A.5(d), proof: "Let $\tilde m:=s_0+\lceil\cdot\rceil$ (not clipped at $K$). If $\tilde m\le K$, then … $R_{\tilde m}\le n^{-(s_0+2)/2}$; if $\tilde m>K$, use $R_K=0$."
- **N8.** After Lemma C.9: "This is where $j_0$ comes from: the factor $n^{-(j_0+1)/2}$ of the tail absorbs the prior and determinant cost $(2p)^{s_0}(n+1)^{s_0/2}$ of Lemma C.7(a)."
- **N9.** §6.3: "(a) applies to $J_n\subseteq S_0$"; "$Z^{\rm(iv)}=0$ when $Cy^r\ne0$".
- **N10.** Before (C.1): "Throughout Part C we work off the $P_e$-null event $\{Cy^r=0\}$, so $s_y>0$ and $b>0$."
- **N11.** Step 5, last sentence: "in the events used in Steps 6 and 8".

## The route change

**ACCEPT.** The proof replaces the diagonal argument (L-RAND (U) on the sequence form of the fixed-design theorem) by Theorem FD, a bound in expectation at each $n$, uniform over the class, followed by Fubini and Markov.

- It is correct. For the exact-selection loss it is [PF] Step 6 with Prop. ER written out. For the inclusion loss it is new, and I checked it: Lemmas C.2, C.3, C.6 and C.9 use no beta-min, and (C.5) uses only $\theta^{*2}_j$ for the one $j\in J^{\rm samp}$ that the rival misses, through Lemma C.8(a).
- The transfer is correct: $g_n$ is zero off $\mathcal A_n$, $(X,\theta^*)$ is a function of $X^r$ alone, the noise is independent of $X^r$, and the class is taken at the support size $s_0(n)$ with constants maximised over $s_0'\le s$.
- The signed statement is untouched. It asks only that $K_\varepsilon$, $n'_\varepsilon$ exist with the stated dependence; $K_\varepsilon=C_E/\varepsilon$ with the onset of note 7 is such a pair, now for (a) as well.
- It settles item 3 of the phase-2 scope: with L-RAND (U) and the sequence form gone, every lemma the proof uses is proved in the file, and no earlier check record has to be ruled on.
- The by-product $E^*\{1-\Pi(S\supseteq J_n\mid D_n)\}\le C_Er_n$ is not added to the statement. Note 6 ("not claimed: an expectation bound in (a)") stays true as a description of what is claimed.

## Phase-2 safe stop

| Condition (protocol, "Safe stop", phase 2) | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Holds.** No issue was approved. |
| Every step is complete | **Holds.** I checked every step of §4; the three seats report the same. |
| Every lemma is proved, an input from another theorem, or a verified citation | **Holds.** All lemmas used are proved in the file; inputs: none; citations: none. Note 4 is outside the proof (ruling above). |
| The statement is unchanged from phase 1 | **Holds.** §1.1–§1.4 equal `phase1/PROPOSAL_FINAL.md` §1.1–§1.4 character for character, and the seven texts of §2 equal both its §2.2 and ledger rows L-01 … L-07 at main `f9e1a3c5` (all "passed"). Compared by script. |
| The Haiku ledger check is clean | Open; it comes after this ruling. |
| The owner signs | Open. |

The phase-2 scope set in `phase1/round2/JUDGE_RULINGS.md` is covered: the unchanged parts and Δ0, Δ1, Δ3 (§6.1, §6.2); Δ2 in full (Theorem FD, Steps 4 and 6, notes 3, 5, 7, 8); the class of every lemma (§5).

N1 … N11 should be in the file that goes to the Haiku check and to the owner. No ledger row changes.

## For the owner only (outside the signed statement)

1. **Part (a) holds in expectation, at the rate $n^{-1/2}$** (CF's observation; I confirm it). In the bound for the inclusion loss in the proof of Theorem FD, the superset term, the only term of order $r_n$, does not appear: the size tail is $C_Tn^{-1/2}$, the bad event costs $5/n$, and the two underfitting terms are $O(n^{-2})$ and $O((\log n)^{(j_0+1)/2}/n)$. So the written proof gives $E^*\{1-\Pi(S\supseteq J_n\mid D_n)\}\le Cn^{-1/2}+5n^Ae^{-c_2n/L^4}$ for $n\ge\max\{n_{C_q+1},n_E\}$, with no new assumption. The signed (a) says $O_P(\sqrt{\log n/n})$. Adopting the stronger form is a statement change: it goes back through phase 1 (statement text only; no ledger row changes), then a short phase-2 check of the constant. I make no claim that $n^{-1/2}$ is sharp for (a).
2. **Note 4** is the one claim of the signed text proved outside this file (ruling on CF-1).
