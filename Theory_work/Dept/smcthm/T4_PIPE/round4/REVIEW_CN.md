Overall: Fix J3-1 and the authorised unification edit in check 8 are accurately applied with no other changes to the text, and a fresh end-to-end review confirms that the final unified proof of Theorem 4 is mathematically complete, accurate across all boundary cases, and faithful to the `v3.1.1` engine, with no `[important]` or `[minor]` remarks.

No remarks (`CN4`: 0 `[important]`, 0 `[minor]`).

### Verification summary
- **J3-1 and unification edit (§4, check 8):** Verified via line-by-line diff against `round3/DRAFT_A.md` that only the Round-4 change table and check 8 changed. In check 8, every claim holds across all boundary cases: for $p=1$ ($n\ge3 \implies K=1$), $\Omega=\{\emptyset,\{1\}\}$ so $o_1(S,1)=\pi(\{1\})=\mathrm{PIP}_1$ for every $S\in\Omega$, making $h_1$ constant and $U_T(h_1)=0$; the phrasing "can add noise", "adds none when $h_j$ is constant", "must not be counted as $4N$ independent observations", "need not be independent", and "paths can share ancestors" handles $p=1$, $N=1$, and $N\ge2$ accurately.
- **Prior fixes (J1-1..J1-10, J2-1..J2-4):** All remain intact with zero regressions.
- **Full-draft check:** Re-verified boundary cases ($N=1$, $T=1$, $R=1$, $L=0$, $p=1$, $M_n=1$, ties in HPM and at $\mathrm{PIP}_j=1/2$, dependent islands, time-guarded completion) across §§1–6; all statements, proofs, sharpness claims, code citations, and literature citations hold as written.
