/-!
# L-DES: design events (`shared/L-DES.md` v1.0; W3-DIST B1, B2-core, B2)

Planned: the design events `E1`, `E2 q`, `Edes q`; (P) `P(Edes(q)ᶜ) ≤ 4p e^{-c₁n/L⁴} + e^{-c₂n/L⁴}` (B1 via
sub-Gaussian ⇒ sub-exponential Chernoff for `ζ_j² - 1`; B2-core via a 1/10-net on the unit sphere of a
`(1+q')`-dimensional coordinate subspace and a two-sided Bernstein bound, both PROVED here, no axiom);
(i) retained columns; (ii) sparse lower isometry; (iii) `λ_min(G_T) ≥ c_ψ/8`; (iv) (E; M_E), (C; M_C);
(v) (DG), (ND), (W) by interlacing; the window lemmas D-1.1 (`⌈C_q M log n⌉ ≤ (C_q M + 1) log n`) and `n_B`.

Status: PLANNED (CP1 skeleton; no declarations yet). See `Lean/CP1.md` §3 for the dependency graph.
-/
