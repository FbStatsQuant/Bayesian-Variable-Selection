/-!
# Conjugacy: closed forms of the posterior (paper eqs. HS, condpost, marglik; [P1] lem:slab, lem:IGint, prop:closed)

Planned: `postNum_univ_pos`, `postNum_univ_lt_top` (the posterior is well defined on non-exceptional data, n ≥ 2);
the marginal likelihood `m(S)` and the conditional laws `v | S, y ∼ IG(a₀ + n/2, b₀ + SSq_S/2)`,
`θ_S | S, v, y ∼ N(n H_S⁻¹ z_S, n v H_S⁻¹)`; the contrast identity T01(i).

Status: PLANNED (CP1 skeleton; no declarations yet). See `Lean/CP1.md` §3 for the dependency graph.
-/
