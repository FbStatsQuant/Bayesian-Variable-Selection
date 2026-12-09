# Cor 2G — critical-path graph and orchestrator's audit notes (v0, 2026-12-08)

Source: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (P1, 961 lines) and `A4_cor2g_part2.tex` (P2, 731
lines), read in full by the orchestrator. Line numbers are tex lines. "→" means "is used by".
Status: orchestrator's own reading; wave-1 reports (`w1/`) refine the numbers.

## 1. Three tiers

| Tier | Meaning | Where | Lines now |
|---|---|---|---|
| ON-PATH | needed for Parts I and II of the corollary as stated in the paper (`04_main_results.tex` 257-319) | P1 11-960; P2 6-427 | 950 + 422 = 1372 |
| REMARK-PATH | proves a claim of the signed "Limits of Part II" / Remarks 1-5 (`COR2G.md` §A) or of the paper's remarks (`B2_result_remarks.tex` 126-200, R2 discussion); not needed for Parts I-II | P2 442-478 (L1, L2), 481-616 (Remarks 1-5: bridge, (SZ)), 619-725 (counterexample) | about 280 |
| OFF-PATH | no claim depends on it: cross-checks, second derivations, "reading" paragraphs, commentary, provenance | scattered (list in §4) | about 95 |

## 2. Graph, Part I

Assumptions: A9″, A10, A3, A4, A5, A6, (R1), (R2); for (ii): A7′^ϰ(a), A7′(b).

```
§0.1 reduction to unit variance (lem:B-scale a-d,f; (P0))            → everything below
§0.2 contrast coordinates (lem:B-score a,b,g): ℓ(S), (0.1), (0.2)    → §2.4-2.6, §3.3-3.5
§0.3 window q = ⌊(c_w+s) log n⌋                                      → every use of A4, A5, R2
§0.4 deterministic facts
   D1  → D5/D10, D11, (E3′), (S3), U2(i), §2.5, §2.6
   D2  → D11, §2.5, U2(iii)
   D3  → D11, §2.4 Step 3, §2.5, Lem 3.3(a), U2(iii)
   D4  → §2.5                      D6 → U3            D7 → §3.5(b)
   D5  → U2(iii) (lower half)      D8 → §2.8          D9 → §2.6
   D10 → §2.4 Step 1, Lem 3.2  (= upper half of D5 with a general floor)
   D11 → §2.4 Step 4, U1, Lem 3.5
§1.1 Lemma B (a) → SC(a);  (b),(c) → E3, (N1′), [P2: lemTail (3)];  nets → E3, SC(b)
§1.2 whitened blocks → E3(i), SC, PR
     Lemma E3: probability → (D) of the good events; (i) → PR, (F_λ); (ii) → lem:B-des (i),(iii),(iv)′,(v)
                 → (WF), (DG), (E), (C);  E_2(q) → §2.8 window inequality
§1.3 Lemma SC: (a) → (b),(c);  (c) → (b), §2.4 Step 2, Lem 3.3(a);  (b) → (S) in Lem 2.1, (G4′) in Lem 3.1
§1.4 Lemma PR → (N2′), (E5′), (S4), (S5)

§2.1 constants → c_H, M_0          §2.2 level t, sequences, n_I (a)-(f)
§2.3 good event E_t = (D) ∩ (N1′) ∩ (S)
     Lem 2.1 P(E_t^c) ≤ 9e^{-t}    → Prop 2.7, Lem 3.1
     Lem 2.2 (E0)-(E5′)            → §2.4-2.6, §2.8; (E1′),(N2′) → (S2)
§2.4 sizes > d_t: Steps 1-5 (fractional moment, SC(c))  ┐
§2.5 far models                                          ├→ Prop 2.7 → §2.8 (D8, E_2(q)) → Part I(i) ∎
§2.6 good models (D9)                                    ┘

§3.1 constants (j_*, C_*, c_0^ϰ, C_sel), sequences, power λ_n, n_II
§3.2 good event G_n = (D) ∩ (N1′) ∩ (S) at t = log n, ∩ (G4′)
     Lem 3.1: P ≤ 12/n; (S1) with (F_λ); (S2)-(S6)        → §3.3-3.5
§3.3 Lem 3.2 (one superset) → Lem 3.3 (a),(b),(c) (SC(c) at power λ_n)  → Lem 3.5, §3.5
     [Lem cor3.4: restates Lem 3.3 at j_1 = 0; §3.5 cites Lem 3.3 directly]
§3.4 U1 (= D11), U2 (sharp bound; D1, D5), U3 (signal; D6, S5) → Lem 3.5 (assembling) → §3.5
§3.5 (a), (b), PIP bound, HPM/MPM (D7)                   → Part I(ii) ∎
```

## 3. Graph, Part II

```
G_n, H_n, (K)
Lem Ref (G_n satisfies A1-A6, A7′)  ┐
Lem Meas (losses are functions of H_n, same in both experiments) ├→ Prop Transfer (i),(ii) ┐
thm:dist, thm:select applied to G_n ┘                                                      ├→ Part II ∎
Prop Family: (a) (FG) ⇒ (K); (b) (FG-0) ⊂ (FG); (c) (FG-H) ⊂ (FG); (d) (FJ) ⇒ (K)          ┘
 (a): Step 1 Lem Kernel + display (A4.1)
      Step 2 Gamma bounds (A4.2) → (A4.3) → Lem Dens
      Step 3 Lem Low (uses (A4.2))
      Step 4 Lem Hoef → Lem Tail (also Lemma B(b))
      Step 5 clip cases → (K)
 (d): Step 1 (k = 0), Steps 2a-2e (Fourier), Step 3 = Lem Low, Step 4 (Lem Hoef), Step 5
```

## 4. OFF-PATH tangents (cut; nothing depends on them)

| Where | Lines | What |
|---|---|---|
| P1 21-25 | 5 | "Where the two assumptions on the residual enter" (keep one clause at the two uses) |
| P1 353-360 | 8 | Remark SC items (3), (4), (5); items (1), (2) are used and go inline |
| P1 390 | 1 | comment after Lemma PR |
| P1 394-396, 635-637 | 6 | provenance sentences with `\Aimp` |
| P1 532, 540-541, 606, 619-620 | 7 | commentary in §2.4, §2.7, §2.8 |
| P1 737-738 | 2 | alternative form of (F_λ) |
| P1 820-822 | 3 | "Where the rate comes from" |
| P1 824-827 | 4 | Lemma cor3.4 (not used; §3.5 cites Lemma 3.3 at j_1 = 0) |
| P1 878-880, 882-892 | 14 | "where C_sel enters"; "Variant (a cross-check, not used by the proof)" |
| P1 919-922 | 4 | "where the enlarged floor is needed" |
| P2 111, 225, 285, 294, 302, 307-308 | 8 | commentary and "This uses ..." sentences |
| P2 429-439 | 11 | "Why a bounded density is not enough" (t_3 example) — check whether any text claims it |
| P2 538-550 | 13 | "registered form" paragraph and "second derivation (a cross-check, not the proof)" of (SZ) |
| P2 727-731 | 5 | "Reading" paragraph of the counterexample |

## 5. In-route audit items (orchestrator's list; savings are estimates in tex lines)

| # | Where | Item | Action | Saving | Risk |
|---|---|---|---|---|---|
| O1 | P1 128-130, 157-163 | (D5) is a two-line corollary of (D1); (D10) is its upper half with a general floor | one item, with proof | 6 | low |
| O2 | P1 117, 124, 130, 155-156 | open `\todo` in (D1), (D3), (D5), (D9) | 1-3 line proofs in place (see §6) | −8 (adds) | low |
| O3 | P1 480-519 vs 699-766 | (S2), (S3) are (E1′), (N2′), (E3′) at t = log n (δ̃_n = ε_2 at t = log n); (S4) is (E5′) with another error sequence | Lemma 3.1 cites Lemma 2.2 for these items | 12-18 | low-medium |
| O4 | P1 525-552 vs 770-815 | the fractional-moment computation is done twice (fixed power λ at level t; power λ_n at level log n) with two bookkeeping styles | one lemma with a general power; needs thresholds/sequences restated, named constants unchanged | 15-25 | medium |
| O5 | P1 343-349 | Laurent-Massart arithmetic re-derived inside SC(b) | pointer to the proof of `lem:B-aux-chi`(a) if it contains the same optimisation | 5 | low |
| O6 | P1 725-738, 760-765 | (F_λ), (S6) are `lem:B-floor`(iii),(vi) with the window j_0^ϰ | cite, IF the shared lemma is stated with the window as a parameter (request through the manager) | 18 | shared item |
| O7 | P1 566-594, 608-620 | far/good models and the Hellinger assembly re-run the deterministic steps of the Thm 1 core | cite, IF the shared core exposes them on an abstract event (request through the manager) | 25-40 | shared item |
| O8 | P1 834-867 | (U2) sharp bound re-runs the deterministic step of the fixed-design selection argument | same as O7, for the Thm 2 core | 15-25 | shared item |
| O9 | P1 38-48 | "Symbols": five letters change meaning | rename (v, t, q, e, U) once; paragraph shrinks | 5 | low |
| O10 | P1 417-453, 659-689 | threshold prose | one table: condition → where used | 10 | low |
| O11 | P2 36-79 | Lemma Meas is over-explicit | state what Prop Transfer needs; keep the three facts | 18-22 | low |
| O12 | P2 254-269 | Hoeffding's lemma and inequality proved in-house | exact citation (Hoeffding 1963) | 14 | none |
| O13 | P2 188-198 | Gamma bounds (A4.2) proved in-house | exact citation if constants follow (Robbins 1955) | 9 | low |
| O14 | P2 380-386, 407-415 | Plancherel-type bound and Fourier inversion proved by Gaussian smoothing | exact citations | 12 | low |
| O15 | P2 417-427 | (FJ) Steps 3-5 repeat (FG) Steps 3-5 | already pointers; tighten | 3 | none |

## 6. TODO closures already settled by the orchestrator (to be cross-checked by W1-A)

- (D1): with the singular values σ_i of X_{c,S}, M_S has eigenvalues nσ_i²/((n+1)σ_i²+1) on col(X_{c,S}), which is
  at most n/(n+1) and equals (n/(n+1))·(1 − 1/((n+1)σ_i²+1)) ≥ (n/(n+1))(1 − 1/((n+1)g)) when σ_i² ≥ g.
- (D3): Σ_k C(p,k)/C(2p−1,k) = C(2p,p)/C(2p−1,p) = 2 (hockey-stick identity), so Σ_S w(|S|) = 1. Used in §2.5.
- (D5): from (D1), M_T ⪯ (n/(n+1))P_T and M_S ⪰ (n/(n+1))(1−η_n)P_S give the upper bound; the lower bound is symmetric.
- (D9): P(χ²_r ≥ 2d log 2 + 4x) ≤ e^{−x} for r ≤ d is Chernoff with E e^{χ²_r/4} = 2^{r/2}. Gamma tails: standard
  sub-gamma bounds (exact citation to be fixed by W1-A).
- `lem:B-des`(iii) gives λ_min(G_T) ≥ c_ψ/4 ≥ g_0 = c_ψ/8: the "reconcile" marker at P1 267 needs no change.
- The constant at ϰ = 1: ϑ = 1/2, j_* = ⌈(A+½)s_0/ϑ⌉+1 = 26 at (s_0, A) = (5, 2), and
  C_* = 2s_0 + 3[A j_* + s_0 + log(j_*+1) + 1] = 10 + 3(52 + 5 + log 27 + 1) = 184 + 3 log 27 = 193.887...

## 7. Open question for HQ (rule interpretation)
Frozen for sure: assumptions, statements, rates, and every constant the statement or a remark names or another
result quotes: c_H, M_0 (so the whole chain of §2.1 up to C_⋆, M_{0⋆}), C_sel, c_0^ϰ, C_*, j_*, r_{n,ϰ}, and the
dependence of χ (γ) in Part II. Thresholds (n_I, n_II, n_0(M), "all large n") are existential in the statement,
and the vanishing sequences (ε_i, ω_n, ...) feed only the thresholds. Items O3 and O4 restate some of these.
Does "constants as signed" cover them? Default if no answer: keep them too, and drop O4.
