Overall: All five approved round-1 fixes (J1-1 to J1-5) are fixed verbatim, rows L-34 to L-42 match the ledger at main `94038817` verbatim, the code lines of row L-40 (N5-f) are confirmed at `method-v3.1.1-listpip`, and no theorem-breaking issue remains.

## Fix-check table

| J1 item | Status | One-line reason (location) |
|---|---|---|
| J1-1 | FIXED | Old N5-d deleted; definition rows N5-d1 (L-37) and N5-d2 (L-38) inserted with required conformance text (§3.2 L412–453); shipped vs. augmented methods defined (§1 L91–101); required label printed verbatim with C2(ii) (§2.2 L232) and SP-1 (§2.4 L288); RG-5 moved to §7 with all six additions (L878–927); pending-status wording deleted (§6.1 L817–822); use maps updated (§3.1, §4.6–§4.8). |
| J1-2 | FIXED | Fixed candidate list $\mathcal C_H$ specified in N5-d1 and §2.2 (L192–199, L413–421); PathSearch cap $K=\min(p,\lfloor n/2\rfloor)$ and $K(K+1)/2$ bound stated with $K\ge\min(p,k'_{\rm fix})$ (§2.4 L290–296, L311–312; §3.2 L434–441); total Frisch–Waugh ranking $\tau_j(F)$ replaces $|t|$-statistic everywhere with totality proved (§2.4 L293–305); prefixes $1,\dots,k$ and exact (I1) eligibility stated (§2.4 L295–296; §3.2 L440; §7 L887–892, L922–923). |
| J1-3 | FIXED | Check (H) (§2.2 L191–196) and split Theorem C2 (i), (i′), (ii) with tested-candidate quantifier $\hat S\in\mathcal C_H$ and converse (§2.2 L212–230) match the ruling verbatim; label attached to (ii) only (L232–233); notes re-attached as ruled (L235–249); §4.6 and the use map (§3.1 L364–365, §4.5 L692–694, §4.6 L696–716) reflect the split cleanly. |
| J1-4 | FIXED | Launch convention carries both added sentences verbatim (§1 L104–106); Corollary S display and $K_\varepsilon r_n$ tail (§2.4 L275–279) and T(1) large-sample reading (§2.1 L172–173) match the ruling verbatim; T(2) large-sample reading (§2.1 L176–177) and §4.6 (L712) are in error-event form; remaining "probability tending to one" lines are pure data-law statements. |
| J1-5 | FIXED | §0(a) (L66–67), Theorem C2 note (i) (§2.2 L236–243), the last row of the §4.5 reconciliation table (L687), and the post-counterexample paragraph in §5 (L800–805) match the ruling verbatim; constant stays $\sqrt{2u}+\sqrt2$. |

## Ledger texts (L-34 to L-42)

**CONFIRMED VERBATIM.** Checked programmatically against `Theory_work/LEDGER.md` on main `94038817`: for every row L-34 through L-42, both the *Exact statement* and the *Test* text in `round2/MERGED.md` (§3.2 L373–472, §3.3 L476–507) match the ledger verbatim (modulo Markdown table pipe escaping `\|`).

## Row L-40 (N5-f) code lines

**CONFIRMED** (at `dept/theory-t5` `d14f7faa`, verified zero diff from tag `method-v3.1.1-listpip` on `Scripts/SMC_BVS/core`):
- `cpp/v3_core.cpp:456, 476`: the final local search (`E.local_search(led.hpmS, o.ell, o.tier, false)`) and LS0 when enabled (`E.local_search(m.S, ls0_cap, o.tier, true, -1, PH_LS0)`).
- `cpp/v3_engine.h:394–399`: loops over every $j\in\{0,\dots,p-1\}$; for $j\notin C$, skips an addition only when `(int)C.S.size() >= K`, and otherwise forms $Q=C\cup\{j\}$ and passes it to `consider(Q)` (`:389–393`), which evaluates `Q` via `eval(q, ME_LOCAL)` and tracks the maximum `F` in `best`.
- `cpp/v3_engine.h:407–415`: sets `A.termination = "no_improvement"` and `A.returned = C.S` only in the `else` branch of `if (have && best.F > C.F)`, so no scanned neighbour (in particular no feasible addition $C\cup\{j\}$ when $|C|<K$) has `F > C.F` (and when $|C|=K$ there are no feasible additions, so (H2) holds vacuously).
- `cpp/v3_engine.h:97`: `q.F = D.logprior[k] + lm`, i.e., $\log\varpi(|S|)+\log m(S)=\log\gamma(S)$, so under (I1) $F(C\cup\{j\})\le F(C)\iff\gamma(C\cup\{j\})\le\gamma(C)$.

## Remarks

None. (0 `[important]`, 0 `[minor]`.)
