# THM5 phase 1, revision 4: static-scan outcome (prose and evidence only)

Inputs: Engineering `_local/engineering/reports/THM5_DIAG_E1E2.md`, `_local/engineering/thm5_diag/` (E1, E2, no-re-run parts
of Addenda A and B), routed by HQ. Scope narrowed by HQ: PHASE1 edited only where E1 changes a statement; no
mathematics, lock or proof changes. STATEMENT.tex and PROOF_PLAN.md: no statement made false by E1; unchanged.

| change | file | reason |
|---|---|---|
| Use-B table cell: "fails at 903 for R ≥ 2 …; for the other fits the scan can refute it or leave it compatible" → "refuted on all 28 fits, at every R, by the static scan" | PHASE1.md (b) | E1: every truth lattice has truth additions with Δ₁ ≤ 0 (lattice_moves.csv; recomputed by the Lead) |
| New bullet "Outcome of the static scan" after the 903 bullet | PHASE1.md (b) | same; use A not refuted |
| Decision 3: added "Outcome (revision 4)": use A leads; pending: static extension (mass and records with 2–3 extra nulls) and the logged re-run; 1M input purge ~2026-12-14 | PHASE1.md decisions | E1 outcome; Engineering's purge date |
| Header: revision 4 | PHASE1.md | — |
| New section "Static scan and stored-record reads" (use-B refutation counts; use-A table; 903 mass caveat; E2 island reads; S1/S2 limits) | fable/PHASE1_EVIDENCE.md | details belong here per HQ |
| truth.json label | — | nothing in the package relied on the top-level label; EVIDENCE.md already states AR(1), ρ = 0.6 (rev of 5d6ce99a); Engineering's LABEL_AUDIT_20261201.md confirms the label is deliberate on permuted copies |
