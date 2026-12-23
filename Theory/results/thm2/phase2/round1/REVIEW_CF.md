Overall: the frozen text is verbatim, and I found no failing step in the proof of Theorem 2(a), (b) with Δ2, Corollary 1 or notes 3, 5, 7, 8, including the fixed-design core as written out and the route change; the five remarks are all minor (one unclassed note, scattered thresholds, two thin justifications, and two lists to complete).

# Theorem 2 + Corollary 1, phase 2, round 1: review by Council-Fable2 (CF)

Reviewed: `phase2/round1/MERGED.md` at dept/theory-t2 `0ad39c28`, against `phase1/PROPOSAL_FINAL.md`, the ledger at main, and the phase-2 scope in `phase1/round2/JUDGE_RULINGS.md`. For comparison: [PF], `L-FLOOR.md`, [T03R], [ER]. Not read: the drafts and the other reviews.

## What I checked, and how

1. **Frozen text.** §1 equals `PROPOSAL_FINAL.md` §1.1–§1.4 character for character, and the seven texts of §2 equal both `PROPOSAL_FINAL.md` §2.2 and the "Exact statement" cells of ledger rows L-01 … L-07 at main (all seven "passed"). Compared by script. No change to flag.
2. **Line check, by hand, of every lemma and step:** A.1–A.7, B.1–B.5 with (B.1), C.1–C.9, Theorem FD, Steps 1–8. I re-derived each displayed inequality and each numerical constant (list below).
3. **Numerical tests** (my own scripts, not in the repo):
   - Lemmas A.1 and A.4 on 300 random matrices, some exactly collinear: no violation.
   - Lemma A.5(a), (c) in exact rational arithmetic for $p\le39$, and A.5(d) for $n$ up to 5000 and $p$ up to 600: no violation.
   - Lemma A.7 against the exact posterior by enumeration on 60 small data sets: no violation.
   - The deterministic inequalities of the core on 40 random fixed designs ($n$ from 4000 to 40000, $p\le9$, $s_0\le3$, correlation up to 0.9, effects from 0.01 to 4.5): Lemma C.4(a)–(c), Lemma C.5 (3216 supersets), Lemma C.7(a), (b) and Lemma C.8(a) (5772 underfitting models). No violation.
4. **Route change.** Sound; details under "Route change" below.

Constants recomputed by hand, all correct:
- Lemma B.2: the exponents $1/512$, $1/576$, $1/8$, hence $c_1=1/576$.
- Lemma B.3: $EX^4\le128L^4$, the exponents $1/6400$ and $1/768$; the net bound $\beta\le\sqrt2/0.9$ and $0.737^2\ge\tfrac12$; $(\log2+2+2\log21)\,c_2=8.78\times10^{-5}\le1/6400$.
- Lemma B.5: the two window inequalities ($3.16(sA+2s+4)\ge2sA+2s+2$; the difference $sA+\tfrac72s+7$ against $2s+1$), and the chain to $c=C_\beta^2/16$.
- Lemma C.2: $E\Delta^2\le(2+6M)/N$, the bound $|F''|\le6N$ on $[\tfrac34,\tfrac54]$, $1.957N\le2N$ at $x=N/8$, and $C_T$.
- Lemma C.3: $C_A=8+3A$ and $C_*=2s_0+3[Aj_0+s_0+\log(j_0+1)+1]$ from the union bounds; total $5/n$.
- Lemma C.4(d): $n^3\le(n+1)^2(n-1)$. Lemma C.5: $\nu n/((n+1)N)=\tfrac12(1+\tfrac{0.02n+1}{n^2-1})$. Lemma C.7(b): $V_S/8$ and $n/5$. Lemma C.9: $\tfrac{j_0+1}2\ge s_0(A+\tfrac12)+1$.

## Result by item of the brief

| Item | Result |
|---|---|
| 1. Frozen text | Verbatim. Nothing goes back to phase 1 |
| 2. Correctness: (a), (b), Δ2, the $1-2C_Er_n$ bound, notes 3, 5, 7, 8, Corollary 1 | Correct. No failing step and no counterexample found |
| 2. The fixed-design core as written out (Part C) | Correct as written. Each use of (E), (F$_\lambda$), (F$_w$), BM($c$) and $p\le n^A$ is where the paragraph after Theorem FD says |
| 2. The route change | Sound (below) |
| 3. Completeness: lemma status | Every lemma the proof uses is proved in the file. One claim of the signed text has no class: note 4 (CF-1) |
| 3. Boundary cases | §6.3 covers them and I agree with each: $p=s_0$; $s_0=K$ (score ratios are used for sets outside $\Omega$, masses only inside); $s_0+m^\sharp_n>p$; $S=\emptyset$ in Lemmas C.4(c) and C.7(b); $J_n=\emptyset$; rows $n<n_\beta$ |
| 3. Constants and onsets as signed | $C_E=C^\circ+1$, $n_E=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$, $n^*$, $K_\varepsilon=C_E/\varepsilon$ and $n'_\varepsilon$ agree with the signed text and with its dependence list. The dependence of $n_{\rm FD}$ is right but has to be read off scattered sentences (CF-2) |
| 4. Elementary facts | None needs writing out. The list should gain three entries (CF-5) |

### Route change

Theorem FD bounds both losses in expectation at each $n$, uniformly over the class; Step 4 then needs only independence, Fubini and Markov.
- For $Z^{\rm(i)}$ this is the argument of [ER] case (i) written out, and I checked it line by line.
- For $Z^{\rm(iv)}$ it is new. It is correct: with $\mathcal U_j=\{S\in\Omega:|S|\le m^\sharp_n,\ j\notin S\}$, (C.5) needs only $\theta^{*2}_j$, because Lemma C.8(a) gives $\Delta_S\ge N\varphi_0^2\|\theta^*_{J(S)}\|^2\ge N\varphi_0^2\theta^{*2}_j$ whatever the other coordinates are. Lemmas C.2, C.3, C.6, C.7 and C.9 use no beta-min.
- The transfer in Step 4 is right: $g_n$ is extended by zero off $\mathcal A_n$, the pair $(X,\theta^*)$ is a function of $X^r$ alone, and the class is taken at the support size $s_0(n)$ with constants maximised over $s_0'\le s$.
- The statement is not touched: (a) asks only that a pair $(K_\varepsilon,n'_\varepsilon)$ exist with the stated dependence, and $K_\varepsilon=C_E/\varepsilon$ with the onset of note 7 is such a pair. Excluded data sets are inside the upper tail because $K_\varepsilon r_n<1$.

## Remarks

**CF-1. §1.4 note 4, §5, §6.5, P2-5: note 4 has no class in the lemma status.** [minor]
- *Problem.* §5 says "Inputs from another theorem: none. Literature citations: none", which is true of the proof of the theorem. But the signed text carries note 4, a mathematical claim whose proof is "the paper's Lemma `lem:B-aux-below`" with a check record from before this protocol. §6.5 checks it by a limit computation and says itself that this is not a proof. So one claim of the frozen text is neither proved in the file, nor an input from another theorem, nor a verified citation.
- *Why it matters.* The phase-2 safe stop asks for one of those three classes for every lemma. The note is declared "a remark outside the theorem", so the theorem does not depend on it; the status table should still say what it is.
- *Fix.* Either add a row to §5 ("Note 4: outside the theorem; not used in §4; proof in the paper's lemma, record as named in the note; not checked under this protocol"), or write the proof in the file. I checked the computation of §6.5 and it is right ($D_1=n$, $Q_\emptyset-Q_1=z_1^2/n$, limit $C_\beta^2/4-\tfrac12$), so the second option is the half page that P2-5 estimates. I recommend the second: it removes the last pointer outside the file.

**CF-2. Part C: the conditions that define $n_0$ are scattered.** [minor]
- *Problem.* "$n_0$ is enlarged finitely many times" is used with conditions introduced by "once …" in about ten places. The claim that $n_{\rm FD}$, hence $n_E$, depends only on $(s_0,A,M,\varphi_0,g_0,c)$ is in the signed statement through $n_E$, and at present it can only be checked by collecting them.
- *Fix.* One display before the proof of Theorem FD. I collected them and each depends only on those constants:
  1. $n\ge16$ (Lemma C.2);
  2. $N\ge4\log n$ and $3\sqrt{\log n/N}\le1$ (Lemmas C.3, C.4(a));
  3. $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\tfrac12$, which gives $\delta_n\le\tfrac12$ for every $p\le n^A$ (Lemma C.4(b));
  4. $N\varphi_0^2\ge1$ (Lemma C.4(c)); $\delta''_n\le1$ (Lemma C.7(b)); $\rho_n\le1$ (Theorem FD);
  5. $e^{2\epsilon_n}\le4$ and $q_n\le\tfrac12$, with $\epsilon_n$ replaced by its bound in $(s_0,A)$ and $n$ (Lemma C.6(b));
  6. $n\ge c/(c-L_*)$ and $n/5\ge(s_0(A+1)+2)\log n$ (Theorem FD).

**CF-3. Lemma B.3, "One direction" and "Union bound": two justifications are thinner than the claims.** [minor]
- *Problem 1.* "$a^2,\sigma^2\le1$ and $L\ge1$" does not give $EX^4\le128L^4$: from those alone one gets $8(a^4+16L^4\sigma^4)\le8+128L^4$. The bound is true because $a^2+\sigma^2=1$: $a^4+16L^4\sigma^4\le16L^4(a^2+\sigma^2)$. The constant 128 enters the lower-tail exponent, so the reason should be the right one.
- *Problem 2.* The last display replaces $\log2$ by $(\log2)\,c_2n/L^4$. That uses $c_2n/L^4\ge\Lambda\ge1$, which is not said.
- *Fix.* Write "$a^4+16L^4\sigma^4\le16L^4(a^2+\sigma^2)=16L^4$" and add "as $c_2n/L^4\ge\Lambda\ge1$".

**CF-4. §3, "Where each assumption enters": the list is incomplete.** [minor]
- *Problem.* A1 is listed for Steps 1, 3, 4 and Part C. It is also used in Part B: Lemmas B.2 and B.3 need the rows to be independent and identically distributed (the Chernoff bounds over $i$). A3 is listed for Lemma B.5 without items; it enters (o), (i), (iv) and (vi).
- *Why it matters.* Phase 1 was passed on a use map that had these entries; the phase-2 summary should not have fewer.
- *Fix.* "A1 in Lemmas B.2, B.3 (i.i.d. rows), Steps 1, 3, 4 and Part C".

**CF-5. §8, elementary facts.** [minor]
- None needs writing out. Add three that are used and not listed: $\binom p{q'}\le(ep/q')^{q'}$ (Lemma B.3); the mean and variance of $\chi^2_N$ (scale event of Lemma C.2); monotone convergence (Lemma B.1(iv)).
- "A volume bound for a $\tfrac1{10}$-separated subset of a unit sphere" is in fact proved in the text (disjoint balls of radius $\tfrac1{20}$ inside the ball of radius $\tfrac{21}{20}$); the entry can say so.

## Observation (no change asked)

The proof gives more for part (a) than the file records. In the bound for $Z^{\rm(iv)}$ the superset term, the only term of order $r_n$, does not appear: every term is $O(n^{-1/2})$. So Theorem FD yields $E_eZ^{\rm(iv)}\le Cn^{-1/2}$, and Step 4 then gives $E^*\{1-\Pi(S\supseteq J_n\mid D_n)\}\le Cn^{-1/2}+P(\mathcal A_n^c)$. P2-1 mentions the expectation bound as a by-product at rate $r_n$; the rate is in fact $n^{-1/2}$. This is O-2 and O-3 of phase 1 together, now with a written proof. It is outside the signed statement and outside this phase; adopting it would be a statement change through phase 1. I record it because the owner may want it.
