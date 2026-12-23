# Commit 2b (R1): Theorem 1's fixed-design lemma by three tests. Integration report

Lead theorist (Fable 5.2), 2026-12-09. Base: HEAD 0d81dcd0 (manuscript at commit 2a, f76f57b3; `A1_thm1.tex` unchanged
since 7c63018d, checked). Files edited: `Manuscript/jrssb_draft/appendix/A1_thm1.tex` (the four blocks of
`draft/R1_core.tex`, re-anchored by content) and one row of `A0b_notation.tex`. Not committed.

## 1. Gates

- `lock_check.py`: **PASS** (protected labels identical, incl. `lem:B-aux-ridge`, `A1:eq:consts`, `A1:sec:const`,
  `T1s:null`, `app:thm1`; check 5: $C_\star\ge1$, $M_{0\star}\ge16$, $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$ stated, no
  definition of $C_\star$/$C_X$ mentions $L$).
- `build_check.sh`: **0 errors, 0 undefined, 0 multiply defined**, 0 bibtex warnings.
- LF endings; no "it can be shown".
- One splice slip found and fixed before the final run: a fragment of a draft comment had entered Step 0 as text
  (the anchor string also occurs in the comment line of BLOCK C). The same check was made for the other anchors.

## 2. Length

| | commit 2a (HEAD) | commit 2b |
|---|---|---|
| paper | 186 pp | **184 pp** |
| `A1_thm1.tex` | 560 lines, 40,529 bytes | 429 lines, 31,307 bytes (−23%) |
| §A.2 (pp from the build) | 63–72 | 63–70 |
| fixed-design subsection | 63–68 | 63–66, of which about 0.65 pp is the kept `def:B-fd` and `lem:B-aux-ridge` |

When R3 removes `def:B-fd` and Pod 1's merge frees `lem:B-aux-ridge`, another 38 lines (about 0.65 pp) go.

## 3. Old → new step map

| Before (7c63018d / f76f57b3) | Now |
|---|---|
| "Fixed designs" paragraph | pointer to the frame, Section `A0r:sec` |
| `def:B-fd`: (E), (C), (ND), cutoff $m_n(t)$ | **kept verbatim** (one phrase: "The size cutoff is"), with a sentence that the section does not use (C), (ND), $m_n(t)$; `lem:B-des`(iv), (v) still names them. Goes with R3 |
| `lem:B-aux-ridge` | **kept, statement and proof verbatim** (cited by `A4_cor2g_part1.tex` 20, 82, 91); the section no longer uses it. Goes when Pod 1 is on main |
| constants $C_{X,1},\dots,C_{X,8}$, $C_X$, $M_X$, $n_X$, `eq:B-aux-sandwich` | $H$, $C_X^\circ$, $C_{X,8}$, $M_X$, $C'_w$, $C_m$ (`eq:B-aux-CX`); $n_X$ by four conditions (`eq:B-aux-nX`); $C_X$ any number $\ge C_X^\circ$ |
| `lem:B-aux-core`: hypotheses (E; $\mathsf B$), (C; $\mathsf B'$), (ND; $c_D,m_n(t)$) | hypotheses (E; $\mathsf B$), (F; $g_0,q$) with $s_0\le\min(q,K)$, $q\le C_wt$, ($q\ge p$ or $2^{-q}\le e^{-8t}$). **Conclusion, $\mathcal U_t$, $j_t$, range of $t$: unchanged** |
| Step 1 (ridge sandwich), Step 2 ((G1)–(G3), (2a)–(2c)) | Step 1: data event $\{y_c\in\mathcal G\}=\mathcal H_{2t}(\bar d)$ (`A0r:noise`); `A1:eq:WT`: $d_T\ge n/2$, $\lvert W_T-d_T\rvert\le10ud_T$ |
| Step 3 (models above $m_n(t)$, mixture density) | Step 2: `A0r:test`(b); case (a), $\lvert S\rvert>q$, has zero mass for $q\ge p$ and prior weight at most $2^{-q}\le e^{-8t}$ for $q<p$ |
| Step 4 (fractional moment, Jensen, (ND)) | Step 3 (c): Gaussian ball bound at the floor on $S$ |
| Step 5 (models that lose signal), Step 6 (conditional laws) | Step 3 (b) variance test, (d) mean test |
| Step 7 | Step 4: $\mathsf D_n\le e^{4t}$, Markov, $3e^{-2t}+5e^{-7t/2}\le2e^{-t/2}$ |
| `A1:sec:const`: $C_\star^2=C_X^2+C_X/2+1+C_T$; $(\mathsf B,\mathsf B',c_D)$ | $C_\star^2=C_X^2+C_X/2+1$ with $C_X=C_X^\circ(A)$ (ruling (II)); $C_w=C_qC_\star^2+1$; $n_{0\star}=n_X$ at this $C_w$. Boxed display and threshold display untouched |
| "Dependence" | $C_X$ on $A$; $M_X$ on $(s,A,\mathsf B,g_0)$; $n_X$ on $(s,A,g_0,C_w)$; no $L$ |
| proof Step 0, last sentences | + the window: $q_n(M)\le C_wt$; $2^{-q_n(M)}\le e^{-8t}$ if $q_n(M)<p$ |
| Step 2 (D2) (E), (C); (D3) (W), (ND) | (D2) (E) by (iv); (D3) (F; $g_0,q_n(M)$) by (iii), and $s_0\le\min\{q_n(M),K\}$ |
| Step 4 "Support" through $m_n(t)$ | $\lvert\operatorname{supp}u\rvert\le\min\{p,2s+j_t\}\le q_n(M)$ directly |
| Steps 1, 3, 5; (D1), (D4); complements; Cor 2(i); conventions | unchanged |

## 4. Labels

| Label | Change | Consumers |
|---|---|---|
| `eq:B-aux-sandwich` | removed | none left (was cited in the old proof only) |
| `A1:eq:WT` | added | the new proof |
| `eq:B-aux-CX`, `eq:B-aux-nX` | reused for the new constants and onset | this section; `A1:sec:const` |
| `def:B-fd`, `eq:B-mnt` | kept | `A0b` (2 rows + 1), `A0e` proof of `lem:B-des` (cutoff paragraph); `lem:B-des`(iv), (v), (W) by name |
| `lem:B-aux-ridge` | kept verbatim | `A4_cor2g_part1.tex` 20, 82, 91 (main); none on Pod 1's branch |
| `lem:B-aux-core`, `T1s:sec-core`, `A1:eq:consts`, `A1:sec:const`, `A1:eq:arith`, `T1s:null`, `A1:eq:noise` | kept | as before (`B_assumptions` 209–210, Cor 3, `A0b`) |

`A0b_notation.tex`: the row of $m_n(t)$ now reads "size cutoff named in Lemma `lem:B-des`(v)". No other row was
stale (the rows of the old proof's own constants were already removed in commit 1; the frame's symbols were added in 2a).

## 5. Statement side

Theorem 1, Cor 2(i), the assumptions, the remarks and `B_assumptions.tex` are untouched (lock check 1). The forms
quoted by `B_assumptions.tex` 209–213 hold: $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$, $C_\star\ge1$, $M_{0\star}=M_X\ge16$.
$n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ as printed; $n_0^{\rm A}$ contains the new $n_X$, which is in the constants
only and free of $t$ and $M$ (remark 2 on Theorem 1 stays true). HQ invariants: (a) forms and inequalities kept, zero
edits to `B_assumptions.tex`; (b) $C_X$, $C_\star$, $c_H$, $C_1$ are functions of $A$ alone, no $L$; (c) no numerical
value of $C_\star$, $c_H$, $M_0$, $C_1$ printed; (d) no Lean statement touched.

## 6. Final Lean note for R1 (from `draft/R1_NOTES.md` §5; R2 goes first)

- **Statements.** The six locked headers (`thm_th_dist`, `thm_th_dist_window`, the two density forms; Theorem 2's two)
  stay byte-identical; their witnesses are existential.
- **Entry points kept with their types.** `lemmaX` (`Dist/LemmaX.lean`) and `dist1_good` (`Dist/Dist1.lean`) are not
  deleted, moved or re-signed. The Lean implementation will add **sibling lemmas** beside them and switch `ThmD/Proof.lean` to the new entry point:
  1. `gamma_lower`: $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ (shared with R2);
  2. `evidence_lower` = `A0r:test`(a), for every contrast vector (shared with R2);
  3. `testing_ineq` = `A0r:test`(b): `P1.thmTa` and `P1.lemNum` with the indicator of a draw event inside the integral
     and a data event in the expectation (`postProb` is Bayes' formula by definition);
  4. `noise_event_2t` = `A0r:noise` at level $2t$ (shared with R2 at level $\log n$);
  5. `resid_window` = `A1:eq:WT`;
  6. `test_var`, 7. `test_size` (density bound times ball volume; the one new computation), 8. `test_mean`;
  9. `lemmaX_tests`: `lemmaX` with (`∑ θ*² ≤ nM′`, `NDAvg … (mcut …)`) replaced by (`FW (Xmat (DX X)) q g₀`,
     `q ≤ C_w t`, `p ≤ q ∨ 2^{-q} ≤ e^{-8t}`, `s₀ ≤ min q K`), same conclusion on `badX … C 32 t`;
  10. `dist1_good_tests`: `dist1_good` with the same replacement in the interface of the design set; choose the
      explicit $C_X$ ($C_\star$) and $M_X$ before quantifying over $C_w\ge1$, then $n_X(C_w)$, so that the theorem can
      take $C_w=C_qC_\star^2+1$;
  11. `ThmD/Proof.lean`: $G=\mathcal E^+_{\rm des}(q_n(M))$; `FW` from `FW_of_Edes` (exists); the two window facts of Step 0.
- **Witnesses.** The paper uses the clean $C_X=C_X^\circ(A)$. Lean **may keep its old `C` and `M0`** (the lemma holds for
  any $C_X\ge C_X^\circ$, and $C_X^\circ\le210A+426$ is far below Lean's `Par.C`; $M_X$ only needs
  $\max\{16,(A+1)\bar s,\frac12\log C_{X,8}\}$); it **must re-derive `n0`** from the four conditions of `eq:B-aux-nX` at
  its own $C_w$ (`draft/CSTAR.md`).
- **Calls the new proof is intended to bypass:** `Dist/LemmaX/{Moment, Far, FarAux, Good, CondLaw, SizeTail, SizeAux}`, parts of
  `Core`, `Noise` (N3), `Constants`, the assembly in `LemmaX.lean`, and `NDAvg`/`ND_of_Edes`/`W_of_Edes`/`mcut` for this
  proof. Which of these are deletable and which must stay for Cor 2G, Cor 2, Theorem 3 or open `lean/*` branches is in
  `LEAN_DELTA_INV.md` (v2, in progress); this note deletes nothing. The paper still states (C), (ND), (W) in
  `lem:B-des` until R3, so their Lean counterparts stay proved.
- Rough size: 1,000–2,000 new lines; items 3 and 7 dominate.

## 7. Open after 2b

R3 (with Pod 1's coordination): `lem:B-des`(v) → (DG) only, (iv)'s (C) and the cutoff paragraph of `A0e` go, then
`def:B-fd`, `eq:B-mnt` and three rows of `A0b`; `lem:B-aux-ridge` after Pod 1 is on main.
