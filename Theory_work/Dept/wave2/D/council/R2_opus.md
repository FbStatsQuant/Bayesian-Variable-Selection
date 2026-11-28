# Council D-R2 (FIX-ONLY) — Thm D — seat **opus**

- Seat model: Claude Opus 5.5 (`claude-opus-5-5`), same seat and thread as `R1_opus.md`.
- Date: 2026-11-28.
- Brief: `council/BRIEF_R2.md` at tip `c9a423b1`. Diff reviewed: `7bf0a57e` → `386c1992`, restricted to PROOF.md, STATUS.md and `shared/`.

LF-normalised sha256 prefixes at `386c1992` (`git show 386c1992:<f> | tr -d '\r' | sha256sum | cut -c1-16`):

| File | sha (16) |
|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` (v1.0) | `7d38229a78c76178` |
| `Theory_work/Dept/wave2/shared/L-SCALE.md` | `93dd8db9a5de10de` |
| `Theory_work/Dept/wave2/shared/L-HELL.md` | `d37295316eda3ac8` |
| `Theory_work/Dept/wave2/shared/L-DES.md` | `30c2ababb7e4b1a6` |
| `Theory_work/Dept/wave2/shared/L-SIZE.md` | `9a8d0fca8444e6b2` |

The diff touches only status lines, headers, citation IDs, remarks and Lean notes. No statement, bound, constant,
threshold or proof step changed. I checked every hunk.

## Adopted findings

### Item 1 — SOL-4 + OPUS-2 + NEON-1(3): DIST-1 used in its good-event form — **RESOLVED**
- `PROOF.md:107` (§2.4) now reads: "Thm D uses display (1.1) and the good event of its proof (`DIST12.md` §D.4, l.50–64;
  Lemma D-3.1(c))". The §1 consumes row (`:41`) already said this, so the two now agree.
- `PROOF.md:418` (§8, D-3.1 row): (c) is described as event algebra plus a union bound on the DIST-1 good event. It is
  tier 1 given L-DES and the good-event interface.
- `PROOF.md:419` (§8, assembly row) names the tier-3 DIST-1 good-event lemma and attaches the costs to the right
  events: $\mathcal T_{1,t}^c\mapsto e^{-t}$ (`DIST12.md:28–29`), $\mathcal I_t^c\mapsto2e^{-t}$ (`DIST12.md:40`),
  $G_t\cap\mathcal H_t^c\mapsto2e^{-t/2}$ (`DIST12.md:55`). It also gives the inclusion on
  $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$ (mass of $\mathrm{Bad}_t$ at most $e^{-t/2}$; `DIST12.md:56–61`,
  through Lemma D-3.1(c2)). This is the same set of costs as Lemma D-3.1(c3), `PROOF.md` §5. My R1 OPUS-2 text is
  matched in substance.

### Item 2 — SOL-5 + NEON-1(1,2): DIST-1 axiom row matches LEAN_PLAN §2 — **RESOLVED**
`PROOF.md:420`:
- H: G1(a) (Gaussian affinity). This matches `LEAN_PLAN.md:48` G1(a).
- T: class count plus Prop. R, derived in Lean from Cantelli, Hoeffding (Mathlib) and Sauer–Shelah; P5 removed; any
  fallback axiom goes to council review. This matches `LEAN_PLAN.md:35, 55–59`.
- X: G1(b) (F4), P1 (Cochran), P2 (χ² tails), P4 (real-shape Gamma/IG tails) and the locked [P1] T01 identities. This
  matches `LEAN_PLAN.md:48–52` (the P1, P2 and P4 rows each list Lemma X as a consumer) and `X.md:26–31` ((F1)–(F4), [P1]).

### Item 3 — NEON-2: L-DES Lean note — **RESOLVED**
- `L-DES.md` §6 now names a $\tfrac1{10}$-net on the unit sphere of $R\subseteq\mathbb R^{1+q'}$ with at most $21^{1+q'}$
  points. This matches `B2core.md:67–70` ($|\mathcal N_T|\le(1+2/\varepsilon)^r=21^r\le21^{1+q'}$, $\varepsilon=1/10$).
- It names two-sided sub-exponential Chernoff tails (`B2core.md:57–66`: lower tail $e^{-n/(6400K^4)}$, upper tail
  $e^{-n/(768K^4)}$), and says the upper tail controls $\|B_T|_R\|$ in the net step (l.72–75). Both are accurate.
- It says P3 covers only the tail input and the net argument is proved in Lean. This matches `LEAN_PLAN.md:51` ("P3
  Bernstein … with the net argument proved in Lean").
- The header tier note (`L-DES.md:4–5`) agrees: "Bernstein: axiom P3; the net argument is proved in Lean, §6". The old
  "$\tfrac14$-net … one-sided Bernstein … Take these as axiom P3" is gone.

### Item 4 — SOL-3: §6.2 range in $M$ — **RESOLVED**
`PROOF.md:370–373`: in terms of $M$, DIST-1's range $t\le n^{1/2}$ is $M\le C_\star^2\sqrt n/\log n$, because
$t=M\log n/C_\star^2$. The proof's $M\le\sqrt n/\log n$ is stricter and implies it. Both claims are correct.
$C_\star>1$ holds because $C=(C_X^2+C_X/2+1+C_T)^{1/2}>1$ (§2.1; $C_T>0$). The added sentence says the restriction also
gives $q_n\log(ep/q_n)\le c_2n/L^4$ through L-DES (P). That is also true: L-DES (P) and B2(e) require
$1\le M\le\sqrt n/\log n$, `L-DES.md` §3 (P), `B2.md:32–34`.

## Regression checks (@1.0 bumps, §12, T-18, L-SIZE O-E2)
- The @1.0 status and header bumps (PROOF, STATUS, L-SCALE, L-HELL, L-DES, L-SIZE) and the "Cite as …@1.0" changes
  (PROOF §1 rows, shared headers) are labels only. No content changed.
- T-18 row (`PROOF.md`, §10): status wording only.
- L-SIZE O-E2 closure (§1.3 new row, §1.4 heading, §3.4 table row, STATUS §5 heading) is consistent with
  `council/LINECHECK_sol.md:76–78` (§9, "L-SIZE-E, E2(ii) — VERIFIED"). E1(c) is correctly left unchecked and outside
  the interface.
- **No regression and no fatal error.**

## Non-blocking notes (cannot lower scores)
- **N1 (duplicate sentence).** `PROOF.md:475–476`. Old: "…the Sol line check is closed (§9). Every step is written here or
  cited at a checked sha. Every step is written here or cited at a checked sha." → New: "…the Sol line check is closed
  (§9). Every step is written here or cited at a checked sha."
- **N2 (stale status after this round).** `PROOF.md:3–4` says "Manager ruling PASS, no R2", and STATUS.md row 1 says the
  same in substance. Once D-R2 closes, record it, for example "Manager ruling PASS; FIX-ONLY re-score D-R2 (owner rule)".
- **N3 (stale text inside a closed erratum).** `L-SIZE.md:112`: the O-E2 heading now says CLOSED, but the body still
  says "E2(ii) … has no cross-family line check" and "Needed before Thm S cites E2(ii): one line-check …". Prefix these
  two sentences with "(Before closure:)" or strike them. This does not affect Thm D, which does not consume L-SIZE.
- **N4 (pin range).** `PROOF.md:107` cites `DIST12.md` l.50–64; the §1 row (`:41`) cites l.50–63. Both are fine, since l.64
  ends the D.4 proof. Unify if convenient.

## Scores (the proof as it now stands)
- **Correctness: 9.4.** The proof is unchanged from v0.2, which I verified at R1. The added remark and Lean rows are accurate.
- **Completeness/rigour: 9.2.** The R1 interface gap (OPUS-2) is closed, and the Lean annotations now match LEAN_PLAN §2.

SCORES: correctness 9.4, rigour 9.2; blocking: 0; items: R/R/R/R
