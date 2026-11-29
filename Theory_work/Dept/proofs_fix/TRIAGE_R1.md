# Triage — council R1 (package @ 94068ff0)

Seats (fresh, high): **Fable 5.2 9.2**, **Astra 6.2 9.0**, **Neon 8.8** (reported as gemini-4-neon-high). All three ≥ 8.5. No BLOCKING finding.
Findings: Fable 0/0/2, Astra 0/1/2, Neon 0/1/4 (BLOCKING/MAJOR/MINOR); 10 findings, 9 triage items (T1–T9) after merging duplicates and splitting two-part findings.

Lead recommendation: every item is local and real; none is a nitpick. Since a passed round allows only the status-line edit,
the Lead recommends applying the fixes below (co-drafted by the drafters, per amendment 2) and a short fix-only R2 with the
same seats. Alternative for the Manager: rule PASS now and hand items T1–T9 to the Writing team as transcription notes.

| # | Finding(s) | Sev. | Decision | Fix | Adviser (drafts) |
|---|---|---|---|---|---|
| T1 | R1-FABLE-1, R1-NEON-1 | MAJOR/MINOR | FIX | 05b l.5–7: delete "Items marked ``used as stated'' … without proof."; keep the first sentence. New fragment + apply_package entry + diff. | Astra |
| T2 | R1-ASTRA-1, R1-NEON-5(a) | MAJOR/MINOR | FIX | rem:B-csel: c₀(5,2) ≈ 775.55, C_sel(5,2) = 4√c₀(5,2) = 111.39…; state the p = n² cutoff exactly, √(8c₀(5,2)/2.5) = 49.817…, "so C_β ≥ 49.82 suffices (cutoff ≈ 49.8)"; same pattern for 111.4 (cutoff 111.394…, so 111.4 suffices). Mirror in PROOFS_FIXES F2. | Fable-2 |
| T3 | R1-ASTRA-2 | MINOR | FIX | lem:B-aux-det(c): require T ≠ ∅ (the uses take T nonempty). | Fable-2 |
| T4 | R1-ASTRA-3, R1-FABLE-2 | MINOR | FIX | apply_package.py: verify SHA-256 of each target file against c4255bef before writing anything (abort otherwise); docstring and PROOFS_FIXES "How to use" say so; recommend `patch` with paper_core.diff as the primary route. | Astra |
| T5 | R1-NEON-2(a) | MINOR | FIX | Proof of lem:B-unif: derive from the class-uniform Prop. B.11 (05c, F10 fragment) instead of lem:B-aux-fd, keeping the layering B.3 → B.4 and "Prop. B.11 serves Theorem 3.3" true. 2–3 lines. | Astra |
| T6 | R1-NEON-2(b) | MINOR | FIX | 05f l.105: "K_ε and N°_{ε/2} are existence constants." → "K_ε and N°_{ε/2} are those of Lemma~\ref{lem:B-unif} at level ε/2." (exact wording to match 05f's definitions). | Astra |
| T7 | R1-NEON-3 | MINOR | FIX | B.10 assembly (05h ≈ l.726): two sentences on joint Borel measurability (finite partition over retained-column sets R, continuity of the posterior kernel off {yr constant}) before conditioning on the design. | Fable-1 |
| T8 | R1-NEON-4 | MINOR | FIX | lem:B-aux-below Step 1: note r̂² < 1 a.s. (n ≥ 4, ε independent of X) or state Step 1 on {r̂² < 1}. | Fable-2 |
| T9 | R1-NEON-5(b) | MINOR | FIX | PROOFS_FIXES F1: list all Appendix-B statement/definition edits (F2 eq:B-csel, F10 threshold sentence, F12 R_m limit, F13 (W), C_X pointer); none is in Section 3. | Lead + Astra |

Declined: none. Deferred: none.
Status: awaiting Manager ruling.
