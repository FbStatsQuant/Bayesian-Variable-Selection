# Council R1 — Thm D proof (Lead-D, Wave 2) — seat **opus**

- Seat model: Claude Opus 5.5 (`claude-opus-5-5`), fresh seat (no repository reading before the brief).
- Date: 2026-11-28.
- Brief: `council/BRIEF_R1.md` @ `8ea7943f`; files under review @ `7bf0a57e` (branch `dept/theory-w2-D`).

LF-normalised sha256 prefixes (`tr -d '\r' | sha256sum | cut -c1-16`), recomputed by this seat:

| File | sha (16) | Role |
|---|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` (v0.2) | `63ca702a37856b38` | under review (matches brief) |
| `Theory_work/Dept/wave2/shared/L-SCALE.md` | `bcb377dc117fc1ce` | under review |
| `Theory_work/Dept/wave2/shared/L-HELL.md` | `d95b488724553c31` | under review |
| `Theory_work/Dept/wave2/shared/L-DES.md` | `a659a5853caa5b4a` | under review |
| `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` | `e25401a7558f4fc6` | frozen statement (read l.17–98, 184–198) |
| `W3-DIST/STATEMENT.md` | `dd90dc79c3187892` | cited source (= PROOF §1 pin) |
| `W3-DIST/lemmas/DIST12.md` | `111c31af7990b881` | cited source (= pin) |
| `W3-DIST/work/E_bridges/ASSEMBLY.md` | `e2bb6ed765be030f` | cited source (= pin) |
| `W3-DIST/lemmas/X.md` | `15d23ee7a05e96a1` | cited source (= pin) |
| `W3-DIST/work/E_bridges/B0.md`, `B1.md`, `B2.md`, `B2core.md` | `e60274f7fb68242a`, `9c06b7ffabb109ce`, `5c1328b5bad99922`, `77eaa30c4d7ba5ef` | cited sources (= pins) |
| `W3-DIST/work/B_transfer/H.md`, `T.md` | `1ca0d39c24eebd49`, `193cdc8145e724e8` | cited sources (= pins) |

All cited-source shas equal the pins in PROOF.md §1 and the shared-lemma source tables.

## Summary verdict

The proof is correct and delivers exactly the locked Thm D. I re-derived every KEY step and found no mathematical error
and no gap. All findings are NON-BLOCKING nitpicks (one optional simplification with a Lean-modularity benefit).

What I checked line by line:

- **D-1.** Crosswalk A1–A6 ↔ [DIST] (A1)–(A5) (`STATEMENT.md:173–180`, sampling l.136–138): correct, including $L=K$
  and the two symbol clashes. Lemma D-1.1: $\lceil C_qM\log n\rceil\le(C_qM+1)\log n$ for $n\ge3$ is right, the window
  $c=C_qM+1$ is exactly [LS] note 2, and the singleton case ($1\le c\log n$) is covered. Lemma D-1.2 is right
  ($g'(u)>0$ for $u>e^2$, $g(8)\approx1.36\ge1$). Constants: $e^{-c_\star t}=n^{-M/(2C_\star^2)}=n^{-2c_HM}$ with
  $c_H=1/(4C_\star^2)$; $t\ge M_{0\star}\log n$ from $M_0\ge C_\star^2M_{0\star}$; $t\le M\log n\le\sqrt n$. The
  dependence claim holds: DIST-1's $c,C,C',M_0$ depend on $(s,A,\sigma^2,M,M',\kappa_0)$ (`DIST12.md:65–72`;
  `X.md:33–40`), evaluated at $\sigma^2=1$, $\kappa_0=\tfrac12$, $M_E=2s^2\bar b^2$, $M_C=2s\bar b^2$, so $c_H,M_0$ depend
  only on $(s,A,\bar b)$ — a fortiori on $(s,A,L,c_\psi,\bar b)$. $L$ enters only $n_B,n_R$ (thresholds), as allowed by
  [LS] §0 threshold convention. $M=0$ when $s=0$ is harmless for Lemma X (its constants use $B=M+M'\ge0$ only through
  $\Lambda\ge 8B/\sigma^2$ and $\bar b=0.04(M+\sigma^2)>0$, `X.md:35`).
- **D-2.** Clipping: B2(d) (`B2.md:28–31`) gives $m_n(M\log n)+s\le\lceil C_qM\log n\rceil$, monotone in $t$, hence
  $\min\{p,s_0+m_n(t)\}\le q_n(M)$; the clipped form is used everywhere (incl. the three Lemma X places, `X.md:84,123–128`).
  Intercept: (H-id) at `H.md:37–39`, (D.3) at `DIST12.md:43–48`, $\mathcal I_t$ at l.40 with cost $2e^{-t}$ — correctly
  transcribed. $d_1$ (deterministic, raw sparsity, `DIST12.md:25`) and $q_n$ are kept apart, and nothing needs an order
  between them. Correct.
- **D-3.** $\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c$ by B1(b) (`B1.md:14–15`); $P^*(y\text{ const})=0$ (affine line,
  $n\ge2$; `B0.md:118–119`). Lemma D-3.1(c): $\mathcal G^c=G_t^c\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$
  is a correct identity; the costs $e^{-t},2e^{-t},2e^{-t/2}$ are those of `DIST12.md:28–29,40,55`; $3e^{-t}\le e^{-t/2}$
  for $t\ge16$ (l.21, 63). (c2): with $C_\star\ge C(s_0^{\rm r})$ and $C'_\star\ge33$, $\mathrm{Bad}_t$ (master constants) is
  inside the proof bad set, which is inside $\mathrm{Bad}_X$ on $\mathcal T_{1,t}\cap\mathcal I_t$ (`DIST12.md:56–61`). Correct.
- **§6 assembly.** Step 4: on $\mathcal E_{\rm des}(q_n)$, $\mathcal D_n$, (E; $M_E$), (C; $M_C$) (`B1.md:13–19`, units
  $\sigma_*^2=1$ after L-SCALE) and (ND; $c_D,m_n(t)$) (B2(c)–(d)) hold; L-DES (P) gives $5n^Ae^{-c_2n/L^4}$ for
  $n\ge n_B$ and $1\le M\le\sqrt n/\log n$. Step 5: $\mathfrak E_n\subseteq\mathcal G^c\cup\mathcal E_{\rm des}^c\cup\mathcal N$,
  $G_t^c\subseteq\mathcal E_{\rm des}^c$, so $P^*(\mathfrak E_n)\le3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}$. ($\alpha$):
  $n^{c_HM}\ge n^{c_H}\ge6$. ($\beta$): $n^{-c_HM}\ge e^{-c_H\sqrt n}\ge10n^Ae^{-c_2n/L^4}$. Every hypothesis of DIST-1
  (incl. $n\ge2s$ for $s_0\le K$, `DIST12.md:53–54`, and $n\ge n_T$ inside $n_{0\star}$, l.26, 51, 65) is met at every
  $n\ge n_0(M)$. Correct.
- **Completeness.** Exactly the locked statement, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$, per $n$ and
  law-uniform (R-a/R-b match `ASSEMBLY.md:33–44`), with $n_0(M)$ depending on $M$ only through $n_{C_qM+1}$ and $n_M$, as
  [LS] note 2 says. Only A1–A6 are used (A6 only via (E)/(C); no beta-min, no fixed eigenvalue floor).
- **Shared lemmas.** L-SCALE items 1–6 follow from R′(a′) and B0 as stated; items 4 and 6 transport $\mathrm{Bad}_t$ (its
  $s_0$ is design-measurable, unchanged). L-HELL's general-target extension is correct (only Claim 1, Tonelli and the
  pointwise bound use the target; none uses linearity); Thm D uses only $f^\dagger=f^*$. L-DES (P), (i)–(v) match
  B1/B2-core/B2 (`STATEMENT.md:391–408`, `B2.md:16–34`); the B2(d) bracket recheck is fine.
- **Citation fidelity.** Every pin I opened says what PROOF.md says it says (one imprecise pin: OPUS-3).

## Findings

### OPUS-1 — NON-BLOCKING, NITPICK (optional simplification; Lean modularity)
**Where.** `PROOF.md:230–241` (§5, enlarged exceptional set $\{p_{\rm ret}<p\}\cup\mathcal N$), `:248–289`
(Lemma D-3.1(c)), `:336–351` (Step 5 joint union bound).

**Point.** The "$\{2\le p_{\rm ret}<p\}$ not paid by (1.1)" gap that v0.2 closes (RESPONSE_v02 row 1) is created by
choosing to read $\Pi$ as 1 on $\{p_{\rm ret}<p\}$ (the [DIST]:152 reader convention). The locked [LS] §0 only counts
$\{p_{\rm ret}<2\}\cup\{y\text{ constant}\}$ as failures. Under that convention, $\Pi$ on $\{2\le p_{\rm ret}<p\}\setminus\mathcal N$ is the actual posterior.
So a black-box use of display (1.1) works, with one extra design term. The v0.2 argument is **correct**. It is
heavier than it needs to be, though, and it makes Thm D depend on the *internal* good-event decomposition of
`DIST12.md` D.4 ($G_t,\mathcal T_{1,t},\mathcal I_t,\mathcal H_t$ and their individual costs), not only on the statement
(1.1). That is worse for Lean, where DIST-1 enters as a tier-3 axiom.

**Optional replacement (if the Manager wants the leaner route).** Define $\mathfrak E_n$ with the [LS] convention ($\Pi$ read
as 1 only on $\mathcal D_n^c\cup\mathcal N$). Then replace Lemma D-3.1(c) and the Step 5 inclusion/"counted once"
paragraphs by:
> *Step 5 (collect).* On $\mathcal D_n\setminus\mathcal N$ the posterior is defined, and Step 3 gives
> $\mathfrak E_n\cap(\mathcal D_n\setminus\mathcal N)\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\}\cap\mathcal D_n$. Hence,
> by (1.1), Step 4, Lemma D-3.1(a)–(b) and L-DES (P),
> $P^*(\mathfrak E_n)\le3e^{-c_\star t}+P^*(\mathcal E_{\rm des}(q_n)^c)+P^*(\mathcal E_1^c)+P^*(\mathcal N)\le3n^{-2c_HM}+10n^Ae^{-c_2n/L^4}.$

Also in §3.3 change "$10N^A\exp(-c_2N/L^4+c\sqrt N)\le1$" → "$20N^A\exp(-c_2N/L^4+c\sqrt N)\le1$", and in ($\beta$)
"$10n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}$ … Hence $5n^A\ldots$" → "$20n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}$ … Hence
$10n^Ae^{-c_2n/L^4}\le\tfrac12n^{-c_HM}$". (If one reads (1.1)'s left side as already counting $\mathcal D_n^c$ as a failure,
[DIST]:31–32, the extra $P^*(\mathcal E_1^c)$ is not even needed.) Constants $c_H,M_0$ are unchanged. Only $n_R$ moves.
If v0.2 is kept as is, apply OPUS-2 instead. **No change is required for PASS.**

### OPUS-2 — NON-BLOCKING, NITPICK (Lean annotation accuracy)
**Where.** `PROOF.md:416` (§8, row "§6 Steps 1–5").
**Point.** As written, Steps 1–5 use more than "DIST-1". They use the D.4 good event and its four costs (Lemma D-3.1(c)).
The Lean axiom for DIST-1 must therefore be stated in that good-event form, not as display (1.1).
**Fix (only if OPUS-1 is not adopted).** Old: "given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1" → New:
"given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 in its good-event form (`DIST12.md:50–63`: $G_t$,
$\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$ with costs $e^{-t},2e^{-t},2e^{-t/2}$ and the inclusion on their
intersection), taken as one tier-3 axiom".

### OPUS-3 — NON-BLOCKING, NITPICK (citation)
**Where.** `PROOF.md:320–321`: "while (1.1) uses the actual posterior mass ([DIST]:31,150–152)".
**Point.** `STATEMENT.md:150–152` is the *reader-level* convention. Its last sentence puts every $r<p$ data set into the
proofs' exceptional set, which is the opposite emphasis. The actual-mass reading of (1.1) on $\mathcal D_n$ comes from
[DIST]:31–32 ($\mathcal D_n$ and its complement in the remainder) and from the proof (`DIST12.md:51,61`).
**Fix.** "([DIST]:31,150–152)" → "([DIST]:31–32; `DIST12.md:51,61`)".

### OPUS-4 — NON-BLOCKING, NITPICK (redundancy)
**Where.** `PROOF.md:318–321` (Step 3, the display $\mathfrak E_n\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\}$ "read under
the convention of §5").
**Point.** Step 5 proves its own inclusion directly from (c2) and the first half of Step 3. The convention-read display is
never used, and it invites the misreading that (1.1) is applied to it.
**Fix.** Delete from "Therefore $$\mathfrak E_n\subseteq\ldots$$" through "…with the right side read under the convention of
§5." and keep the last two sentences. Alternatively, label it "(orientation; not used)".

### OPUS-5 — NON-BLOCKING, NITPICK (sharper dependence, optional)
**Where.** `PROOF.md:154–161` (§3.3).
**Point.** $c_\star,C_\star,M_{0\star}$ depend only on $(s,A,\bar b)$. $c_D$, and hence $c_\psi$, enters only $n_{0\star}$
(`DIST12.md:72`: "c_D and κ₀ enter only n₀"; `X.md:38–40`: $M_0=\max\{16,(A+1)s,\log C_5\}$, with no $c_D$). So $c_H,M_0$
depend on $(s,A,\bar b)$ alone. The text's "functions of $(s,A,\bar b,c_\psi)$" is true but not sharp.
**Fix (optional).** After "All are functions of $(s,A,\bar b,c_\psi)$ only." add "($c_\psi$ enters only $n_{0\star}$, through
$c_D$; `DIST12.md:72`)".

## OUT-OF-SCOPE
None.

## Scores
- **Correctness: 9.3.** Every step is true, and the KEY steps D-1, D-2, D-3 and §6 check out against the cited lines.
- **Completeness/rigour: 9.0.** It proves exactly the locked statement with the right quantifier order and only A1–A6.
  Thresholds and constants are explicit. Small deductions for the heavier-than-needed exceptional-set machinery and the
  §8 interface statement (OPUS-1/2).
- **Lean modularity:** good. Each step has a tier and an axiom list. The only gap is OPUS-2.
- **PROMISING:** N/A — complete.

SCORES: correctness 9.3, rigour 9.0; blocking: 0; PROMISING: N/A
