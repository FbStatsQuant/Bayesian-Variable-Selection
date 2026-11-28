# XFIX_R1_fable — adviser Fable's text and cross-check for the R1 ADOPT items (2026-11-28)

Targets: PROOF.md v0.2 (`63ca702a37856b38`) and `shared/L-DES.md`. Inputs: `TRIAGE_R1.md`, `R1_*.md`,
`FIX_R1_lead.md` (F1–F4), `XFIX_R1_astra.md`. Only the four adopted items are touched. Each OLD below is an exact
substring of PROOF.md v0.2 and occurs once.

| Item | Verdict |
|---|---|
| F4 (SOL-3), my remit | AMEND: final text below |
| F1, sentence at PROOF.md:106 | AGREE |
| F1, §8 D-3.1 row | AGREE |
| F1, §8 assembly row | AMEND the Lead's draft; AGREE with Astra's NEW plus one clause (final text below) |
| F2 (§8 DIST-1 row) | AGREE |
| F3 (L-DES §6 Lean note) | AGREE |

---

## (a) F4 — §6.2 remark (SOL-3). Final text

The Lead's draft is correct. I amend it for one reason: SOL-3's content is that the exact DIST-1 condition, written
in $M$, is $M\le C_\star^2\sqrt n/\log n$. The remark should print that, so that "stricter" can be read off. The
strictness is real: $C_\star^2\ge C^2\ge1+C_T>1$ by the formula in §2.1. I also name the inequality of L-DES (P) in
place of "entropy estimate", which L-DES does not use as a name.

OLD (PROOF.md:369–370):

```
This is DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$: $t=M\log n/C_\star^2\le M\log n\le\sqrt n$ (Step 2). It is
also what makes ($\beta$) of Step 5 work.
```

NEW:

```
In terms of $M$, DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$ is $M\le C_\star^2\sqrt n/\log n$, because
$t=M\log n/C_\star^2$. The restriction $M\le\sqrt n/\log n$ is stricter, since $C_\star>1$ (§2.1), and it implies that
range: $t\le M\log n\le\sqrt n$ (Step 2). It is also what gives $q_n\log(ep/q_n)\le c_2n/L^4$ through L-DES (P) in
Step 4, and what makes ($\beta$) of Step 5 work.
```

The rest of the paragraph ("A smaller $\kappa_0$ would widen the range of $t$ …") stays. It is a statement about
DIST-1's range of $t$ and is still correct after this edit.

Checked against the proof: Step 2 (l.311–313) uses the implication; Step 4 (l.323–326) uses $1\le M\le\sqrt n/\log n$
for L-DES (P); Step 5 ($\beta$) (l.353–354) uses $M\log n\le\sqrt n$. No other line of PROOF.md calls the level
restriction DIST-1's range. The quoted note (2) of §0 says "the range of [DIST] Theorem A", which is correct and locked.

---

## (b) F1–F3

### F1, §8 assembly row — AMEND the Lead's draft

**The math point.** The Lead's draft lists four events ($G_t$, $\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$) "with
costs $e^{-t}$, $2e^{-t}$, $2e^{-t/2}$". Read as an interface, that assigns $2e^{-t/2}$ to $\mathcal H_t^c$. That is
not what `DIST12.md:55` proves and it is false for the $\mathcal H_t$ of Lemma D-3.1(c), which is taken to fail on
$G_t^c\cup\mathcal N$, so $P^*(\mathcal H_t^c)\ge P^*(G_t^c)$. The source bound is conditional on the design and holds
on $G_t$ only: $P^*(G_t\cap\mathcal H_t^c)\le2e^{-t/2}$. $G_t$ itself carries no cost in the interface; its
complement is paid by the design event (Step 4). A Lean axiom copied from the draft row would be unprovable.

Astra's NEW (`XFIX_R1_astra.md`) fixes exactly this, and its three costs and the posterior bound match
PROOF.md:266–283 and `DIST12.md:28–29, 40, 51–55, 60–64`. I agree with it and add one clause: the range of $(n,t)$.
Without it the row reads as unconditional, and the range is a hypothesis of the lemma.

OLD (PROOF.md:416):

```
| §6 Steps 1–5 | assembly | 1 | given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 |
```

NEW (Astra's text, with "At each $(n,t)$ in the range of that lemma," inserted and the file name in backticks):

```
| §6 Steps 1–5 | assembly | 1 | Given L-SCALE (tier 1), L-DES (tier 3, P3) and the tier-3 DIST-1 good-event lemma (`DIST12.md` §D.4, Lemma D-3.1(c)). At each $(n,t)$ in the range of that lemma, the failure probabilities for $\mathcal T_{1,t}^c$, $\mathcal I_t^c$ and $G_t\cap\mathcal H_t^c$ are at most $e^{-t}$, $2e^{-t}$ and $2e^{-t/2}$, respectively. On $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$, the ordinary posterior gives $\mathrm{Bad}_t$ mass at most $e^{-t/2}$. |
```

This is the same interface as Sol's wording in SOL-4: an event $\mathcal G\subseteq G_t$, the posterior bound on
$\mathcal G$, and $P^*(G_t\setminus\mathcal G)\le e^{-t}+2e^{-t}+2e^{-t/2}\le3e^{-t/2}$.

### F1, sentence at PROOF.md:106 — AGREE

"Display (1.1) and the good event of its proof" is accurate: Step 2 uses the range and constants of (1.1), and
Lemma D-3.1(c) uses the good event. Cosmetic only: the span is written `l.50–64` here and `DIST12.md:50–63` in §1, §5
and Step 5. Either is right; use one.

### F1, §8 D-3.1 row — AGREE

(a) is tier 1 given L-DES. (b) is the tier-2 null-set argument. (c) is event algebra plus one union bound, given
L-DES and the good-event lemma; its use of (R-b)/(R-c) is a set inclusion ($\mathrm{Bad}_t$ shrinks as $C,C'$ grow).
The Gaussian tail behind $\mathcal I_t$ sits inside the DIST-1 interface, so it does not raise the tier of (c).

### F2 — AGREE

Checked against `LEAN_PLAN.md:48–52, 55–59` and `X.md:27–31`. H needs G1(a). Lemma X needs G1(b) for (F4)
(`X.md:30, 108`), P4 for the real-shape Gamma tails (F1) (`X.md:27, 166`), and P1, P2, both of which list Lemma X as a
consumer. P5 is removed, and Prop. R is derived in Lean from Cantelli, Hoeffding and Sauer–Shelah. The row says this.

### F3 — AGREE

Checked against `B2core.md`. $R$ is the range of a $(1+q')\times(1+q')$ matrix (l.36), so "$R\subseteq\mathbb R^{1+q'}$"
is right. The net has $\varepsilon=1/10$ and at most $21^r\le21^{1+q'}$ points (l.67–70). Both tails are used: the
lower tail at l.57–59 and the upper tail at l.60–63, and the upper one bounds $\|B_T|_R\|$ at l.72–74 before the lower
bound is extended to the sphere (l.75–76). `LEAN_PLAN.md:51` gives P3 as Bernstein only, with the net proved in Lean.

---

## Not touched

No declined item is added (OPUS-1, OPUS-3–5, SOL-1, SOL-2, NEON-3, NEON-4). The bound, constants, thresholds and every
proof step of v0.2 are unchanged by F1–F4.
