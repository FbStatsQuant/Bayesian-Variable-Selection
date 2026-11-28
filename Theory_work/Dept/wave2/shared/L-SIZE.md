# L-SIZE — size tail (shared lemma; owner Lead-D) — v1.0, 2026-11-28

Status: **DEFINITIVE v1.0 as an interface record (2026-11-28).** No new mathematics: each item cites a checked source (check records §1.3, §2.3, §3.3). E2(ii) was first line-checked by the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md` §9: VERIFIED). Interface errata O-E1, O-1a, the stale ranges and O-E2 were adopted by the Manager on 11-28. This file was not reviewed by the Lead-D council: Thm D does not consume it (L-SIZE-S is a companion; `X.md` §4 proves its own size tail).

Written by a Lead-D worker (Claude Sonnet 5.5) in worktree branch `dept/theory-w2-D`; structure reviewed by Lead-D. Cite as `L-SIZE-E@1.0`, `L-SIZE-1a@1.0`, `L-SIZE-S@1.0`.

**Authority.** Per Manager ruling 2026-11-28, this file is the authoritative L-SIZE interface; the frozen `wave1_plan/` package is not edited. Interface errata (Manager ADOPT 11-28): O-E1 (§1.1), O-1a (§2.1), stale Source line ranges (the two citation notes in §2.4 and §3.4), O-E2 check gap (§1.4, closed: E2(ii) VERIFIED).

**Consumers.**
- Thm S: L-SIZE-E and L-SIZE-1a.
- Thm D: L-SIZE-S. Thm D's proof route uses `Theory_work/Wave3/W3-DIST/lemmas/X.md`, which re-derives its own size tail (`X.md:138`, §4 "X4(a) — sizes above $m_n(t)$ (the instance of Lemma S needed)"). So L-SIZE-S is a **companion statement** there, not a premise. `W3-DIST/work/E_bridges/ASSEMBLY.md:125,205` names Lemma S only as an alternative input for (ii′) and as the fallback if (H-X′) is not proved (its cite `STATEMENT.md:310-316` is stale; the lemma is now at `:342-348`).

**Conventions.**
- Paths are relative to the repo root. File sha := `tr -d '\r' < FILE | sha256sum | cut -c1-16`, recomputed 2026-11-28 at HEAD f47c99eb.
- Check state is taken from registry claim line + checked sha (DEPS.tsv / MANIFEST / RECONCILIATION), never from a file's header status (headers are stale; RECONCILIATION rows T1, P1, D6 = HEADER STALE).
- "claim hash EQUAL" = `bvsreg.claim_hash(row)` recomputed read-only from the current files equals the `sha256` column of `Theory_work/INFRA/registry/claims.tsv` (span and premises unchanged since registration).
- $K:=\min\{p,\lfloor n/2\rfloor\}$, $w(k)=\tfrac12/\binom{2p-1}{k}$, $q_k=\binom pk w(k)$, $\Omega=\{S:|S|\le K\}$, $\varpi(S)=w(|S|)/W_K$ (`PROOF.md:9`; `W3-POST/STATEMENT.md` §0). §1 of the plan uses $K$ without defining it; this file pins it. Logs are natural.

---
## 1. L-SIZE-E (E1, E2) — Lean tier 1

### 1.1 Interface (authoritative: MASTER_PROOF_PLAN §1 row L-SIZE, l.57, with erratum O-E1 applied; Manager ADOPT 2026-11-28)

**L-SIZE-E** (E1, E2): the exact BB(1,p) tail E1(a),(b) ($R_m=\sum_{k=m+1}^{K}q_k/w(s_0)$, $K=\min\{p,\lfloor n/2\rfloor\}$) and $s_0\le m^\sharp_n(\omega)\le\min\{K,s_0+\lceil(\log\binom p{s_0}+\tfrac{s_0+1}2\log n+\omega)/\log2\rceil\}$ for $p\ge2$, $s_0\le K$, $s_0\ge1$, $\omega\ge0$ (for $p=1$: $s_0=K=m^\sharp_n(\omega)=1$, trivial). Deterministic.

(Frozen plan text, for the record: "the exact BB(1,p) tail and … for $s_0\le K$, $s_0\ge1$, $\omega\ge0$. Deterministic.")

### 1.2 Source statements (verbatim)

`Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:9–9`
```text
Throughout: $N=n-1$, $K=\min(p,\lfloor n/2\rfloor)$, $w(k)=\tfrac12/\binom{2p-1}{k}$, $\varpi(S)=w(|S|)/W_K$, $r_n=\sqrt{\log n/n}$, $m_n(\omega)=\lceil(s_0\log(2p)+(s_0+1)(\log n)/2+\omega)/\log 2\rceil$ (00_COMMON). We assume $p\ge2$ (for $p=1$ every statement below is trivial or void).
```

`Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:15–17`
```text
Put $q_k:=\binom pk w(k)$ ($0\le k\le p$) and, for every integer $m$ and $0\le s_0\le K$,
$$R_m:=\frac{\varpi(\{S\in\Omega:|S|>m\})}{\varpi(S_0)}=\sum_{k=m+1}^{K}\frac{q_k}{w(s_0)}\qquad(\text{empty sum}=0;\ W_K\text{ cancels}).$$
$R_m$ is a data-free number (it depends on $p$, $s_0$, $K$, $m$ only), and $R_m=0$ for $m\ge K$.
```

`Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:19–30`
```text
### Lemma E1 (exact tail; PROVED)
Let $\rho_i:=\dfrac{p-i}{2p-1-i}$ for $0\le i\le p-1$.

**(a)** $\rho_i=\tfrac12\Big(1-\dfrac{i-1}{2p-1-i}\Big)$, and for $s_0\le k\le p$: $\ q_k/w(s_0)=\binom p{s_0}\prod_{i=s_0}^{k-1}\rho_i$.

**(b)** For every integer $m\ge s_0$:
$$R_m\le\binom p{s_0}\,2^{-(m-s_0)}\,e^{-\gamma_m},\qquad \gamma_m:=\frac{m(m-1)-(s_0-1)(s_0-2)}{4(p-1)} .$$

**(c)** If $s_0\ge1$ and $s_0\le m\le K-1$:
$$R_m\ \ge\ \frac{q_{m+1}}{w(s_0)}\ \ge\ \binom p{s_0}\,2^{-(m+1-s_0)}\exp\Big\{-\frac{m(m-1)-(s_0-1)(s_0-2)}{4(p-m)}\Big\}.$$

**(d)** (comparison with the locked bound) The locked proof of T02(i) bounds the same ratio by $4(2p)^{s_0}2^{-m}$ ([P1] `lem:prior`(c),(d)). For $m\ge s_0\ge 1$, (b) improves this by the factor at least $4\,s_0!\,e^{\gamma_m}$, since $\binom p{s_0}2^{s_0}\le(2p)^{s_0}/s_0!$.
```

`Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:44–47`
```text
### Definition (new size cutoff)
For $s_0\le K$ and real $\omega$:
$$m^\sharp_n(\omega):=\min\{m\in\mathbb Z:\ m\ge s_0,\ R_m\le n^{-(s_0+1)/2}e^{-\omega}\},\qquad m^\sharp_n:=m^\sharp_n(\tfrac12\log n).$$
The minimum exists and $m^\sharp_n(\omega)\le K$, because $R_K=0$. It is computable exactly (`scripts/tail_bound.py`).
```

`Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:49–57`
```text
### Lemma E2 (location of $m^\sharp_n$; PROVED)
Assume $s_0\le K$, $\omega\ge0$, and $s_0\ge1$ in (ii)–(iii) ($n\ge5$ if $s_0=0$ in (i)).

**(i)** $s_0\le m^\sharp_n(\omega)\le\min\{K,\ m_n(\omega)\}$.

**(ii)** $m^\sharp_n(\omega)\le\min\Big\{K,\ s_0+\Big\lceil\dfrac{\log\binom p{s_0}+\frac{s_0+1}2\log n+\omega}{\log2}\Big\rceil\Big\}$.

**(iii)** If $m^\sharp:=m^\sharp_n(\omega)\le K-1$, then
$$m^\sharp-s_0\ \ge\ \frac{\log\binom p{s_0}+\frac{s_0+1}2\log n+\omega}{\log2}-1-\frac{m^\sharp(m^\sharp-1)}{4(p-m^\sharp)\log2}.$$
```

### 1.3 Check record

| item | record |
|---|---|
| registry | No standalone claim for E1/E2. They are DEPS rows `E1` (`W3-T03ACC/DEPS.tsv:17`, PROOF.md:19–40), `MSHARP` (`:18`, 44–47), `E2i` (`:19`, 49–59) of the accepted claim `W3-T03ACC:T03S.1` (`claims.tsv:477`; also `T03S.2–5` `:478–481`) and `SOP:TH09` (`claims.tsv:11`), `SOP:TH128` (`:14`): PROVED-CHECKED, council R1 (astra 9.5, opus 9.4, MANIFEST 9714aea4…). |
| file sha | `PROOF.md` = **1497376391655759** = `W3-T03ACC/reviews/MANIFEST_R1.txt:26` = `sources/PINS.md:12` = RECONCILIATION T1: **equal** to the checked sha. |
| DEPS rows | `E1` sha 0e4d5a8af187e494 = checked_sha; `MSHARP` ba356bbb141db4d3 = checked_sha; `E2i` 639563b5541966dd = checked_sha (recomputed with `W3-T03ACC/deps_hash.py`: all OK; checked_by `reviews/LC_A_line_check_sol.md`). |
| line check (Sol, blind) | **VERIFIED**: E1(a),(b),(d), the $m^\sharp_n$ definition, E2(i) (`REPORT.md` §2 LC-A row; `LC_A_line_check_sol.md:21`). **Not checked**: E1(c), E2(ii), E2(iii), E3 (`LC_A_line_check_sol.md:22`, `:108`: "their mathematical proofs and conclusions were not checked"; DEPS row `E2i` ends at l.59, the proof of (ii) is l.60). E2(ii) was transcribed (restrictions $\omega\ge0$, $s_0\ge1$) in W3-POST by `W3-POST/reviews/R01_recheck_astra.md:29` and `R02_recheck_opus.md:81–83`; neither re-proved it. |
| line check (Sol, Lead-D, 2026-11-28) | **VERIFIED**: E2(ii) (`wave2/D/council/LINECHECK_sol.md` §9, source sha `1497376391655759`). E1(c) is not checked; it is outside the L-SIZE-E interface (O-E1). |
| header | `PROOF.md:3` "candidate pending cross-family review"; `:19` "PROVED": stale for items LC-A verified (RECONCILIATION T1). |

### 1.4 Fidelity

| interface item | source | match |
|---|---|---|
| $s_0\le K$ | E1 `:15` ("$0\le s_0\le K$"), E2 `:50` | yes |
| $s_0\ge1$, $\omega\ge0$ | E2 `:50` ("$\omega\ge0$, and $s_0\ge1$ in (ii)–(iii)") | yes |
| lower bound $s_0\le m^\sharp_n(\omega)$ | definition `:46` ($m\ge s_0$); E2(i) `:52` | yes |
| upper bound $\min\{K,\,s_0+\lceil(\log\binom p{s_0}+\tfrac{s_0+1}2\log n+\omega)/\log2\rceil\}$ | E2(ii) `:54` | identical symbol by symbol (same $K$, same ceiling, same $\tfrac{s_0+1}2\log n$, natural logs) |
| "exact BB(1,p) tail" | E1(a) `:22` ($q_k/w(s_0)=\binom p{s_0}\prod_{i=s_0}^{k-1}\rho_i$), E1(b) `:24–25` ($R_m\le\binom p{s_0}2^{-(m-s_0)}e^{-\gamma_m}$, $m\ge s_0$) with $R_m=\sum_{k=m+1}^K q_k/w(s_0)$ (`:16`) | the interface does not say which of E1(a)–(d); see O-E1 |
| deterministic | `:17` ("$R_m$ is a data-free number") | yes |
| (in source, not in interface) $p\ge2$ | `PROOF.md:9` ("We assume $p\ge2$"); E1(b) divides by $4(p-1)$; `W3-T03ACC/ERRATA.md` E2: for $p=1$, $s_0=K=m^\sharp_n=1$ | mismatch, harmless; see O-E1 |

$R_m$ summation limits: `PROOF.md:16` sums $k=m+1..K$ with no $\max(\cdot,0)$. For $m\ge s_0\ge0$ (the only range used in E1(b), E2) this equals $\sum_{k=\max(m+1,0)}^K$, the form in 1a/S. No effect on L-SIZE-E.

### Interface errata (L-SIZE-E)

**O-E1 (text). RESOLVED: Manager ADOPT 2026-11-28; applied in §1.1.** Interface omits $p\ge2$ and does not pin which part of E1 is meant.
- Old: `for $s_0\le K$, $s_0\ge1$, $\omega\ge0$. Deterministic.`
- New: `for $p\ge2$, $s_0\le K$, $s_0\ge1$, $\omega\ge0$ (for $p=1$: $s_0=K=m^\sharp_n(\omega)=1$, trivial). Deterministic.`
- Old: `the exact BB(1,p) tail and`
- New: `the exact BB(1,p) tail E1(a),(b) ($R_m=\sum_{k=m+1}^{K}q_k/w(s_0)$, $K=\min\{p,\lfloor n/2\rfloor\}$) and`

**O-E2 (check gap; the plan row says "Source (checked)"). Manager ADOPT 2026-11-28: E2(ii) and E1(c) are in the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md` item 9); verdict sent to Lead-S. CLOSED: E2(ii) VERIFIED (§9 of the line check); E1(c) unchecked and outside the interface.** E2(ii), the upper bound the interface states, has no cross-family line check, and neither has E1(c). Both are still labelled "PROVED" only by the author. Worker re-derivation (a read by this worker, **not** a check): put $x=(\log\binom p{s_0}+\tfrac{s_0+1}2\log n+\omega)/\log2\ge0$ and $m=s_0+\lceil x\rceil$. If $m\ge K$ the claim is $m^\sharp_n\le K$ (`:47`). Otherwise E1(b) gives $R_m\le\binom p{s_0}2^{-\lceil x\rceil}e^{-\gamma_m}\le\binom p{s_0}2^{-x}=n^{-(s_0+1)/2}e^{-\omega}$, using $\gamma_m\ge0$ (from $m(m-1)\ge s_0(s_0-1)\ge(s_0-1)(s_0-2)$, as in the proof of E1(d)); so $m$ is admissible and $m^\sharp_n(\omega)\le m$. It uses only E1(b) and the $\gamma_m\ge0$ step of E1(d), both VERIFIED by LC-A. Needed before Thm S cites E2(ii): one line-check of `PROOF.md:54,60` by a cross-family seat (Sol or Astra), or Thm S cites only E2(i) ($m^\sharp_n\le m_n(\omega)$, VERIFIED).

### 1.5 Lean tier
Tier 1 (full proof; elementary real analysis, no axiom), as in the plan.

---
## 2. L-SIZE-1a (Lemma 1a / 1a′) — Lean tier 3

### 2.1 Interface (authoritative: MASTER_PROOF_PLAN §1 row L-SIZE, l.57, with erratum O-1a applied; Manager ADOPT 2026-11-28)

**L-SIZE-1a** (Lemma 1a / 1a′). Fix $n\ge3$ and a design with centred columns of squared norm $n-1$, $p\ge2$. Assume G and $\|\mu\|^2\le nM$. In 1a take $T=S_0\in\Omega$ and assume the source floor $\lambda_{\min}(X_{S_0}^\top X_{S_0}/(n-1))\ge\varphi_0^2$ for nonempty $S_0$. In 1a′ take any design-fixed $T\in\Omega$ admitting $\vartheta$ with $X_T\vartheta=\mu$ and $\|\vartheta\|^2\le nM'$. In each branch put $h=|T|$, $q_k=\binom pk w(k)$, $R_m^T=\sum_{k=\max(m+1,0)}^K q_k/w(h)$ and $m_n^T(\omega)=\min\{m\in\mathbb Z:m\ge h,\ R_m^T\le n^{-(h+1)/2}e^{-\omega}\}$. The normalisation is $\pi(|S|>m)=R_m^T(n+1)^{h/2}\sqrt n\,\Theta^T_{n,m}$, with $\Theta^T_{n,m}=0$ when $R_m^T=0$. Apply the explicit $\sup_m P_\varepsilon(\Theta^T_{n,m}>L)$ bound of [W3P] Lemma 1a with $C_\Lambda$ in 1a, or of `L1a_size_tail.md:10–19` with $C'_\Lambda=1/\sqrt2+1/2+(M+M')/(2\sigma_*^2)$ in 1a′. In both bounds take $L>c_\sharp^2$ as in [W3P] l.46–47. Thus, if $(\sigma_*^2,M,\varphi_0^2)$ (1a) resp. $(\sigma_*^2,M,M')$ (1a′) do not depend on $n$, then for deterministic $\omega_n$, $\pi(|S|>m_n^T(\omega_n))=O_P(e^{-\omega_n})$ (uniformly over designs and $T$ with these constants); here $(1+1/n)^{h/2}$ is bounded since $h\le K\le n/2$. For $T=S_0$, $m_n^T=m_n^\sharp$. Consumer: Thm S.

### 2.2 Source statements (verbatim)

`Theory_work/Wave3/W3-POST/STATEMENT.md:36–39`
```text
Size cutoff (data-free — a fixed function of (n, p, s₀), not computable from data since s₀ is unknown [R02-F6]): q_k := C(p, k)w(k) for 0 ≤ k ≤ K (q_k := 0 otherwise [C2A-F4]), R_m := Σ_{k=max(m+1,0)}^{K} q_k / w(s₀), and
m♯_n(ω) := min{m ∈ ℤ : m ≥ s₀, R_m ≤ n^{−(s₀+1)/2}e^{−ω}} (defined for s₀ ≤ K, real ω), m♯_n := m♯_n(½ log n)
([T03R] §1, lines 15-17, 44-47). For s₀ ≤ K: s₀ ≤ m♯_n(ω) ≤ K; and for s₀ ≥ 1, ω ≥ 0 [R01-1]:
m♯_n(ω) ≤ min{K, s₀ + ⌈(log C(p, s₀) + ((s₀+1)/2) log n + ω)/log 2⌉} ([T03R] E2(ii), lines 50-54).
```

`Theory_work/Wave3/W3-POST/STATEMENT.md:43–50`
```text
**Lemma 1a (= T02(i♯), [T03R] lines 79-85; status "T02(i♯), T02(ii♯): PROVED; SF/XF VERIFIED",
`Theory_work/State_of_Project/sections/04_theory.tex:771`).** Assume p ≥ 2 [C1B-F3], G, ‖μ‖² ≤ nM, λ_min(X_{S₀}ᵀX_{S₀}/(n−1)) ≥ φ₀²
and s₀ ≤ K. For every integer m define Θ♯_{n,m} ≥ 0 by π(|S| > m) = R_m (n + 1)^{s₀/2}√n · Θ♯_{n,m} (Θ♯ := 0 if R_m = 0).
Then for every L > c♯² (c♯ a constant depending on (σ*², M) only):
  sup_m P(Θ♯_{n,m} > L) ≤ (8 + 24M/σ*²)/(n − 1) + L^{−1/2} + C_Λ / log(√L / c♯),
with C_Λ = 1/√2 + 1/2 + 1{s₀ ≥ 1}(1 + 1/(2φ₀²))(M + σ*²)/(2σ*²). Hence for every deterministic ω_n,
π(|S| > m♯_n(ω_n)) ≤ (1 + 1/n)^{s₀/2}e^{−ω_n}Θ♯ = O_P(e^{−ω_n}). Non-asymptotic; uses neither p ≤ n^A nor any condition
on models other than S₀.
```

`Theory_work/Wave3/W3-POST/STATEMENT.md:52–59`
```text
**Lemma 1a′ (design-free form; NEW in this ticket — `lemmas/L1a_size_tail.md`, status there).** Replace the eigenvalue
condition on S₀ by a coefficient bound: suppose there are T ∈ Ω and θ ∈ ℝ^T with X_Tθ = μ, ‖μ‖² ≤ nM and ‖θ‖² ≤ nM′.
Then the conclusion of Lemma 1a holds with s₀ replaced by t := |T| in R_m, m♯_n and the normalisation, and with
C_Λ replaced by C′_Λ := 1/√2 + 1/2 + (M + M′)/(2σ*²). In particular, with T = S₀ and |θ*_j| ≤ θ_hi:
**models above m♯_n carry posterior mass O_P(n^{−1/2}) for every standardised design X with ‖Xθ*‖² ≤ nM** — no
eigenvalue condition; automatic for fixed s₀ (M = s₀²θ_hi², since |x_jᵀx_k| ≤ n − 1) — uniformly over such X for fixed
(σ*², M, M′), and for any s₀ ≤ K (s₀ may grow as long as (E) holds, which for growing s₀ is a real condition) [R02-F1]. (Compare BLIND_fable Lemma A,
`Theory_work/Wave2/SR/BLIND_fable.md:92-93`.)
```

`Theory_work/Wave3/W3-POST/lemmas/L1a_size_tail.md:9–19`
```text
## Statement
Fix n ≥ 3 and a standardised design X (any p ≥ 2). Assume G and that there are T ∈ Ω and θ ∈ ℝ^T with
**X_Tθ = μ**, **‖μ‖² ≤ nM** and **‖θ‖² ≤ nM′**. Put t := |T|, R^T_m := Σ_{k=max(m+1,0)}^K q_k / w(t) [C2A-F4],
m^T_n(ω) := min{m ≥ t : R^T_m ≤ n^{−(t+1)/2}e^{−ω}}. Define Θ^T_{n,m} ≥ 0 by
π(|S| > m) = R^T_m (n+1)^{t/2}√n Θ^T_{n,m} (Θ^T := 0 if R^T_m = 0). Then for every L > c♯² (c♯ := κ²/(c_IG σ*²) of
[T03R] line 77, depending on (σ*², M) only):

  sup_m P(Θ^T_{n,m} > L) ≤ (8 + 24M/σ*²)/(n − 1) + L^{−1/2} + C′_Λ / log(√L/c♯),  C′_Λ := 1/√2 + 1/2 + (M + M′)/(2σ*²),

and π(|S| > m^T_n(ω)) ≤ (1 + 1/n)^{t/2}e^{−ω}Θ^T_{n,m^T_n(ω)}. The right side of the display depends on X only through
(M, M′): the bound is uniform over all designs and all T satisfying the hypothesis with these constants.
```

`Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:74–85`
```text
## 2. Theorem T02(i♯): sharpened size tail with explicit constants (PROVED; candidate)

Constants (as in [P1] §1 and `lem:den`): $b_-=b_0\sigma_*^2/2$, $b_+=b_0(2(\sigma_*^2+M)+1)$, $\kappa=(b_+/b_-)^{0.51}$, $\mathcal B_n=\{b_-\le b_0s_y^2\le b_+\}$, $c_{\rm IG}=\min_{v\in[\sigma_*^2,2\sigma_*^2]}\mathrm{IG}(v;0.51,b_+)$, $C_\Lambda=\frac1{\sqrt2}+\frac12+\mathbf 1\{s_0\ge1\}\frac{(1+\frac1{2\varphi_0^2})(M+\sigma_*^2)}{2\sigma_*^2}$, and
$$c^\sharp:=\kappa^2/(c_{\rm IG}\sigma_*^2).$$

**Theorem T02(i♯).** Assume G and R, and let $n$ be such that $s_0\le K$. For every integer $m$ define $\Theta^\sharp_{n,m}\ge0$ by
$$\Pi(|S|>m\mid y)=R_m\,(n+1)^{s_0/2}\sqrt n\;\Theta^\sharp_{n,m}\quad\text{if }R_m>0,\qquad\Theta^\sharp_{n,m}:=0\ \text{ if }R_m=0 .$$
Then for every $L>c^{\sharp2}$,
$$\sup_m P_0(\Theta^\sharp_{n,m}>L)\ \le\ \frac{8+24M/\sigma_*^2}{n-1}+\frac1{\sqrt L}+\frac{C_\Lambda}{\log(\sqrt L/c^\sharp)} .$$
Consequently $\lim_{L\to\infty}\limsup_n\sup_mP_0(\Theta^\sharp_{n,m}>L)=0$, and for every deterministic real sequence $\omega_n$,
$$\Pi(|S|>m^\sharp_n(\omega_n)\mid y)\le(1+\tfrac1n)^{s_0/2}e^{-\omega_n}\,\Theta^\sharp_{n,m^\sharp_n(\omega_n)}=O_{P_0}(e^{-\omega_n}).$$
(When $R_m=0$, $\{S\in\Omega:|S|>m\}=\emptyset$ because $\varpi>0$ on $\Omega$, so $\Pi(|S|>m\mid y)=0$ and the definition is consistent.) The inequality is non-asymptotic: it holds at every $n$ with $s_0\le K$.
```

### 2.3 Check record

| item | record |
|---|---|
| Lemma 1a | `claims.tsv:342` `W3-POST:Lemma-1a` v1.0.1, `W3-POST/STATEMENT.md:43–50`, **PROVED-CHECKED**; council C3 (astra 8.8, opus 8.7, MANIFEST 420c1cb0…; R3 MANIFEST 0d951a6c…); status_source `W3-POST/CHECKPOINT_1.md:9`. Claim hash bf8f857c15f6f05f: **EQUAL** (recomputed). |
| Lemma 1a′ | `claims.tsv:343` `W3-POST:Lemma-1a'` v1.0.1, `W3-POST/lemmas/L1a_size_tail.md:9–19`, **PROVED-CHECKED**; same council; status_source `CHECKPOINT_1.md:12`. Claim hash cdd93620523557b4: **EQUAL**. X3 re-check W3-AUDIT track A_X (council XR2 ACCEPT, MANIFEST 5db04d3a): VERIFIED WITH AMENDMENTS (applied) (`claims.tsv:343` notes). |
| file shas | `W3-POST/STATEMENT.md` **48d0db53bdb1adaa** = `W3-POST/reviews/MANIFEST_C3r3.txt:5` = RECONCILIATION C5: **equal**. (`MANIFEST_C3r.txt:5` has the older f55fa26a…, changed by T4-R1; claim hash still EQUAL, so the cited span is unchanged.) `L1a_size_tail.md` **1b5ec5750e0e1db5** = `MANIFEST_C3r.txt:7` = `MANIFEST_C3r3.txt:7` = RECONCILIATION P1: **equal**. |
| underlying proof of 1a | T02(i♯), `PROOF.md:74–101` = DEPS row `T02is` (`W3-T03ACC/DEPS.tsv:21`) sha 076465257285ef40 = checked_sha, and `DENp` (`:20`, l.89–91) 6a68acebc0bbc14f = checked_sha; LC-A VERIFIED (blind Sol). |
| headers | `L1a_size_tail.md:3` "PROVED (by this seat, unchecked)": stale (RECONCILIATION P1). |

### 2.4 Fidelity

| interface hypothesis / item | source | match |
|---|---|---|
| $n\ge3$, centred columns with squared norm $n-1$, $p\ge2$ | `W3-POST/STATEMENT.md` §0 ("$n\ge3$", standardised $X$), `:44` ("$p\ge2$"); `L1a_size_tail.md:10` | yes |
| G, $\|\mu\|^2\le nM$ | `:44` | yes |
| 1a: $T=S_0\in\Omega$ | `:44` "$s_0\le K$" | yes |
| 1a: floor $\lambda_{\min}(X_{S_0}^\top X_{S_0}/(n-1))\ge\varphi_0^2$, nonempty $S_0$ | `:44` (stated for all $S_0$; for $S_0=\emptyset$ vacuous, and $C_\Lambda$ carries $\mathbf 1\{s_0\ge1\}$, `:48`) | yes |
| 1a′: $T\in\Omega$, $X_T\vartheta=\mu$, $\|\vartheta\|^2\le nM'$ | `L1a_size_tail.md:10–11` | yes (source: $T$ non-random given $X$; $T=\emptyset$ allowed, forces $\mu=0$) |
| $h=|T|$, $q_k=\binom pk w(k)$, $R_m^T=\sum_{k=\max(m+1,0)}^{K}q_k/w(h)$, cap $K$ | `L1a_size_tail.md:11` and `W3-POST/STATEMENT.md:36` (with "$q_k:=0$ otherwise [C2A-F4]") | yes. `PROOF.md:16` (the checked proof) has no $\max(\cdot,0)$: differs only for $m\le-2$, where the W3-POST form is the registered one. |
| $m_n^T(\omega)=\min\{m\in\mathbb Z:m\ge h,\ R_m^T\le n^{-(h+1)/2}e^{-\omega}\}$ | `L1a_size_tail.md:12`; `STATEMENT.md:37` ($T=S_0$) | yes; $T=S_0$ gives $m_n^\sharp$ (`PROOF.md:46`) |
| $\pi(|S|>m)=R_m^T(n+1)^{h/2}\sqrt n\,\Theta^T_{n,m}$, $\Theta^T=0$ if $R_m^T=0$ | `:45`; `L1a_size_tail.md:12–13` | yes |
| bound $\sup_mP_\varepsilon(\Theta^T_{n,m}>L)\le\frac{8+24M/\sigma_*^2}{n-1}+L^{-1/2}+\frac{C_\Lambda}{\log(\sqrt L/c_\sharp)}$ | `:47` (1a); `L1a_size_tail.md:16` (1a′) | yes, same three terms and the same first-term constants in both |
| $C_\Lambda=\frac1{\sqrt2}+\frac12+\mathbf 1\{s_0\ge1\}(1+\frac1{2\varphi_0^2})\frac{M+\sigma_*^2}{2\sigma_*^2}$ (1a) | `:48` (= `PROOF.md:76`) | yes (interface refers to it by name) |
| $C'_\Lambda=\frac1{\sqrt2}+\frac12+\frac{M+M'}{2\sigma_*^2}$ (1a′) | `L1a_size_tail.md:16`; `STATEMENT.md:55` | yes, identical |
| $L>c_\sharp^2$, $c_\sharp=\kappa^2/(c_{\rm IG}\sigma_*^2)$ | `:46`; `PROOF.md:77`; `L1a_size_tail.md:13–14` | yes; $c_\sharp$ depends on $(\sigma_*^2,M)$ only (not on $M'$, $\varphi_0$, $n$, $p$, $T$) |
| $\pi(|S|>m_n^T(\omega_n))=O_P(e^{-\omega_n})$ for deterministic $\omega_n$ | `:48–49`; `L1a_size_tail.md:18` (bound $\le(1+1/n)^{h/2}e^{-\omega}\Theta^T$) | yes. $(1+1/n)^{h/2}\le e^{1/4}$ for $h\le K\le n/2$ (interface's remark is correct; source only says bounded for fixed $s_0$). |
| $P_\varepsilon$ | $P$ / $P_0$ in source (probability over $\varepsilon$, design fixed) | yes |

Normalisations checked: cap $K=\min\{p,\lfloor n/2\rfloor\}$ in $R_m^T$ (`L1a_size_tail.md:11`, "$\sum^K$") = interface; $\log0$ convention does not occur in 1a/1a′ ($\Theta^T:=0$ when $R_m^T=0$ instead); $c_B$ does not occur here; $C_S$ does not occur here.

### Interface errata (L-SIZE-1a)

**O-1a (missing hypothesis, editorial). RESOLVED: Manager ADOPT 2026-11-28; applied in §2.1.** The interface concludes $O_P(e^{-\omega_n})$ but does not say that $(\sigma_*^2,M,M',\varphi_0^2)$ are fixed constants along the sequence $n\to\infty$; the bound's constants $c_\sharp$, $C_\Lambda$, $C'_\Lambda$ depend on them (in the source this is implicit in "regime R1" / "uniform ... for fixed $(\sigma_*^2,M,M')$", `W3-POST/STATEMENT.md:57–58`).
- Old: `Thus for deterministic $\omega_n$, $\pi(|S|>m_n^T(\omega_n))=O_P(e^{-\omega_n})$;`
- New: `Thus, if $(\sigma_*^2,M,\varphi_0^2)$ (1a) resp. $(\sigma_*^2,M,M')$ (1a′) do not depend on $n$, then for deterministic $\omega_n$, $\pi(|S|>m_n^T(\omega_n))=O_P(e^{-\omega_n})$ (uniformly over designs and $T$ with these constants);`

Citation note (plan Source column, not the interface; stale-range erratum, Manager ADOPT 2026-11-28): "[W3P] Lemma 1a (l.40–55)" should read Lemma 1a `STATEMENT.md:43–50`, 1a′ paragraph `:52–59` (registry span for 1a is 43–50).

### 2.5 Lean tier
Tier 3 (plan): the deterministic assembly is formalisable; the $\chi^2$ / Markov facts used in the proof of T02(i♯) (via [P1] `lem:chi`, `lem:num`) enter as probability axioms.

---
## 3. L-SIZE-S (Lemma S) — Lean tier 3

### 3.1 Interface (verbatim from MASTER_PROOF_PLAN §1, row L-SIZE, l.57)

**L-SIZE-S** (Lemma S). Fix $n\ge3$ and $X$ with centred columns of squared norm $n-1$, $p\ge2$. Under G′ let $y^{\rm r}=\alpha^*\mathbf1+f+\varepsilon$, with fixed $f\in\mathbb R^n$, $\varepsilon\sim N_n(0,\sigma_*^2I_n)$, $\sigma_*^2>0$, $\mu=(I-\mathbf1\mathbf1^\top/n)f$ and $\|\mu\|^2\le nM$. Take a design-measurable reference $T\in\Omega,\vartheta\in\mathbb R^T$ satisfying $B_T(\vartheta):=\|\mu-X_T\vartheta\|^2+(\|X_T\vartheta\|^2+\|\vartheta\|^2)/n\le B$. Use $R_m^T$ as defined above and the coded posterior at $b=b_0s_y^2$, $b_0=0.01$. Under G′ the centred Gaussian response has $s_y>0$ almost surely. For each $t>0$, with $P_\varepsilon$-probability at least $1-5e^{-t}-4e^{-c_Bn}$, one has $\pi(|S|>m)\le e^{-t}$ simultaneously for all integers $m$ satisfying $\log R_m^T+\tfrac12\log D_T+\tfrac12\log n+C_S(1+\sqrt t+t/\sqrt n)\le-2t$, taking $\log0=-\infty$. Here $C_S$ depends only on $(\sigma_*^2,M,B)$, and $c_B=\min\{1/150,\sigma_*^2/(288M)\}$ for $M>0$, with $c_B=1/150$ for $M=0$. The exact-reference condition $X_T\vartheta=\mu$ belongs to 1a′; Lemma S allows approximation error and charges it in $B_T$. Consumer: Thm D.

### 3.2 Source statements (verbatim)

`Theory_work/Wave3/W3-DIST/STATEMENT.md:342–348`
```text
**Lemma S (size tail with an exponential tail; reference-adaptive; no p ≤ n^A) [BT3].** Fixed design with p ≥ 2,
noise G, ‖μ‖² ≤ nM. Let T ∈ Ω and ϑ ∈ ℝ^T be design-measurable with B_T(ϑ) := ‖μ − X_Tϑ‖² + (‖X_Tϑ‖² + ‖ϑ‖²)/n ≤ B.
There are C, c, n₀ depending on (σ*², M, B, κ₀) such that for n ≥ n₀, 1 ≤ t ≤ n^{1−κ₀} and every integer m with
  log R^T_m + ½ log D_T + ½ log n + C[1 + √t + t/√n] ≤ −2t   (R^T_m := Σ_{k=max(m+1,0)}^{K} q_k/w(|T|), the sum stopping at the cap K [L5-02]):
  P_ε[ π(|S| > m) > e^{−t} ] ≤ Ce^{−t} + Ce^{−cn}.
With T = S₀, ϑ = θ* (B = M + M′), R_m ≤ 2(2p)^{s₀}2^{−m} and D_{S₀} ≤ (n+1)^{s₀}, m = m_n(t) qualifies for t ≥ log n.
(Strengthens the tail of [W3P] Lemma 1a′ / [P2] Claim B, whose failure probability is of order 1/log L.)
```

`Theory_work/Wave3/W3-DIST/work/C_size/S.md:16–44`
```text
## Setting
Fixed n ≥ 3 and a design X with sample-centred columns, ‖x_j‖² = N := n − 1, p ≥ 2 (no other condition). Truth **G′**:
y^r = α*1 + f + ε, f ∈ ℝⁿ arbitrary, ε ~ N_n(0, σ*²I), μ := Cf ∈ 1^⊥ with ‖μ‖² ≤ nM (M ≥ 0). (Strict sparsity, μ = Xθ*, is the
special case f = X^rβ*.) Contrast coordinates: U ∈ ℝ^{n×N}, UᵀU = I, UUᵀ = C; y_c = Uᵀy^r, ε_c := Uᵀε ~ N_N(0, σ*²I),
E′ := ‖ε_c‖²/σ*² ~ χ²_N; X_c = UᵀX. Since Uᵀ1 = 0 and Uᵀ = UᵀC: y_c = Uᵀμ + ε_c. f₀(x) := N_N(x; Uᵀμ, σ*²I) is the
density of y_c, f₀ > 0 everywhere. All other notation (G_S, H_S, D_S, Q^c_S, K, Ω, w, q_k, ν, b = b₀s_y², b₀ = 0.01) as in
API_CARDS "Common definitions" and [P1] §1 (`PROOF_v3.tex:40-58`): ϖ(S) = w(|S|)/W_K, W_K = Σ_{k≤K}C(p,k)w(k), m^c_b(S), I_b(E),
Z^c_b, Π_b. The posterior π(·) = π(· | y) on Ω is Π_b with b = b₀s_y² ([P1] `thm:T01i`, `PROOF_v3.tex:173-209`; deterministic,
valid for every input with s_y > 0, which holds a.s. under G′ because Cy^r = μ + Cε has a non-degenerate law on 1^⊥).

Constants from [P1] §1 (`PROOF_v3.tex:58`) and [T03R] (`branch_snapshots/W1-T03R/PROOF.md:76`):
b₋ := b₀σ*²/2, b₊ := b₀(2(σ*² + M) + 1), κ := (b₊/b₋)^{0.51}, 𝓑_n := {b₋ ≤ b₀s_y² ≤ b₊} = {σ*²/2 ≤ s_y² ≤ 2(σ*² + M) + 1},
c_IG := min_{v∈[σ*², 2σ*²]} IG(v; 0.51, b₊) ≥ b₊^{0.51}(2σ*²)^{−1.51}e^{−b₊/σ*²}/Γ(0.51) > 0 (bound: on [σ*², 2σ*²], v^{−1.51} ≥ (2σ*²)^{−1.51}
and e^{−b₊/v} ≥ e^{−b₊/σ*²}), c♯ := κ²/(c_IG σ*²). All depend only on (σ*², M) (b₀ = 0.01 fixed).

Reference: T ∈ Ω and ϑ ∈ ℝ^T, design-measurable (non-random given X), with
  B_T(ϑ) := ‖μ − X_Tϑ‖² + (‖X_Tϑ‖² + ‖ϑ‖²)/n ≤ B,   R^T_m := Σ_{k=max(m+1,0)}^{K} q_k / w(|T|)  (m ∈ ℤ).

## Statement (Lemma S)
Put c_B := min{1/150, σ*²/(288M)} (c_B := 1/150 if M = 0),
  C₁ := max{½ + B/(2σ*²), 2 + √(2B)/σ*},  C_S := max{5, C₁ + max(0, log c♯)}.
For every n ≥ 3, every real t > 0 and every integer m with
  log R^T_m + ½ log D_T + ½ log n + C_S[1 + √t + t/√n] ≤ −2t      (S-hyp)
(automatically true if R^T_m = 0, with log 0 := −∞):
  P_ε[ π(|S| > m) > e^{−t} ] ≤ 5e^{−t} + 4e^{−c_B n}.
Moreover the bad events are nested in m: the set of m satisfying (S-hyp) is an up-set {m ≥ m*}, and on the
complement of the single event used for m* (probability ≥ 1 − 5e^{−t} − 4e^{−c_Bn}) one has π(|S| > m) ≤ e^{−t} for
**all** m satisfying (S-hyp) simultaneously.
The constants depend only on (σ*², M, B). This implies the STATEMENT form (C := C_S, c := c_B, n₀ := 3, any κ₀).
```

### 3.3 Check record

| item | record |
|---|---|
| registry | `claims.tsv:493` `W3-DIST:S` v1.0.2, `W3-DIST/STATEMENT.md:342–348`, **PROVED-CHECKED**; council R2 (astra 9.3, opus 9.2; MANIFEST 9719c817…, re-frozen R2r3 `16a67d87…`); status_source `W3-DIST/CHECKPOINT_6.md:33`. Claim hash 10ea967301845baf: **EQUAL** (recomputed). depends_on `SOP:TH09@stmt`. |
| file shas | `W3-DIST/STATEMENT.md` **dd90dc79c3187892** = `W3-DIST/reviews/MANIFEST_R2r3.txt:32` (RECONCILIATION C1): **equal**. `work/C_size/S.md` **956fdbb925c113a5** = `DEPS.tsv` row `S` checked_sha = `MANIFEST_R2r3.txt:64` = RECONCILIATION D6: **equal**. |
| DEPS | `W3-DIST/DEPS.tsv` row S: checked_by `reviews/L5_astra_SV.md` (gpt-6-astra, cross-family line check: Lemma S, Cor S.1, S.2 VERIFIED); amendments A-5..A-7 applied after that check, re-checked by `reviews/D1_sol_diff.md` (Sol): VERIFIED; state OK. |
| header | `S.md:3` "DRAFT (by this seat, unchecked)": stale (RECONCILIATION D6). |

### 3.4 Fidelity

| interface hypothesis / item | source | match |
|---|---|---|
| $n\ge3$, centred columns of squared norm $n-1$, $p\ge2$ | `S.md:17` | yes |
| truth G′: $y^{\rm r}=\alpha^*\mathbf 1+f+\varepsilon$, $f\in\mathbb R^n$ fixed, $\varepsilon\sim N_n(0,\sigma_*^2I)$, $\sigma_*^2>0$, $\mu=(I-\mathbf 1\mathbf 1^\top/n)f$, $\|\mu\|^2\le nM$ | `S.md:17–18` | yes. G′ is defined only in `S.md`; the registered statement `STATEMENT.md:343` says "noise G" ($\mu=X\theta^*$), a special case. The interface text is self-contained. |
| reference $T\in\Omega,\vartheta$ design-measurable, $B_T(\vartheta)=\|\mu-X_T\vartheta\|^2+(\|X_T\vartheta\|^2+\|\vartheta\|^2)/n\le B$ | `S.md:31–32` | yes |
| $R_m^T$ with sum from $\max(m+1,0)$ to the cap $K$, $/w(|T|)$ | `S.md:32` | yes (cap $K$ as in `STATEMENT.md:345`, [L5-02]) |
| coded posterior at $b=b_0s_y^2$, $b_0=0.01$ | `S.md:21–24` | yes |
| $s_y>0$ a.s. under G′ | `S.md:23–24` | yes |
| for each $t>0$: probability $\ge1-5e^{-t}-4e^{-c_Bn}$ | `S.md:37,40,42` | yes; holds for every $n\ge3$ and every real $t>0$ (no $n_0$, no $t\le n^{1-\kappa_0}$; `S.md:12–14`) |
| $\pi(|S|>m)\le e^{-t}$ simultaneously for all integers $m$ with $\log R_m^T+\tfrac12\log D_T+\tfrac12\log n+C_S(1+\sqrt t+t/\sqrt n)\le-2t$ | `S.md:38,41–43` (up-set $\{m\ge m^*\}$, one event) | yes; $D_T$ is $D_S$ of L-SCORE(1) at $S=T$ ($D_\emptyset=1$) |
| $\log0=-\infty$ | `S.md:39` ("automatically true if $R^T_m=0$, with $\log0:=-\infty$") | yes |
| $c_B=\min\{1/150,\sigma_*^2/(288M)\}$ ($M>0$), $1/150$ ($M=0$) | `S.md:35` | identical |
| $C_S$ depends only on $(\sigma_*^2,M,B)$ | `S.md:36,44`: $C_1=\max\{\tfrac12+\tfrac B{2\sigma_*^2},\,2+\sqrt{2B}/\sigma_*\}$, $C_S=\max\{5,\,C_1+\max(0,\log c_\sharp)\}$, $c_\sharp=\kappa^2/(c_{\rm IG}\sigma_*^2)$ depends on $(\sigma_*^2,M)$ (`S.md:26–29`) | yes (the interface does not print the formula; this file does) |
| exact-reference condition $X_T\vartheta=\mu$ belongs to 1a′, not S | `S.md:18,31–32` ($B_T$ charges the error) | yes |

**Strength vs the registered claim.** The interface is the explicit form of `S.md:34–44`. The registered claim (`STATEMENT.md:342–348`, claim 493) states the weaker existential form (constants $C,c,n_0$ depending on $(\sigma_*^2,M,B,\kappa_0)$, $n\ge n_0$, $1\le t\le n^{1-\kappa_0}$, failure $Ce^{-t}+Ce^{-cn}$); `S.md:44` says the explicit form implies it. The explicit constants and the simultaneity in $m$ are therefore checked through DEPS row S (file sha), not through claim 493's span.

No mismatch in hypotheses or constants.

Citation note (plan Source column, not the interface; stale-range erratum, Manager ADOPT 2026-11-28): "[DIST] Lemma S (l.342–354)" should read `STATEMENT.md:342–348` (`:350–353` is Lemma V).

### 3.5 Lean tier
Tier 3 (plan): Laurent–Massart ($\chi^2$ tails) and Gaussian tail facts enter as probability axioms (`S.md:46–`); the deterministic algebra is formalisable.

---
## 4. Consumes table

| ID@version | source file:lines | sha | check status (registry line) | exact statement used |
|---|---|---|---|---|
| L-SIZE-E@1.0 (exact tail) | `Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:15–17,19–30` | 1497376391655759 (= MANIFEST_R1:26) | `claims.tsv:477` (T03S.1), `:11` (TH09): PROVED-CHECKED; DEPS `E1` OK; LC-A VERIFIED for E1(a),(b),(d) only; **E1(c) unchecked** | E1(a) l.22, E1(b) l.24–25 |
| L-SIZE-E@1.0 (cutoff) | same, `:44–47` | same | DEPS `MSHARP` OK, LC-A VERIFIED | $m^\sharp_n(\omega)=\min\{m\ge s_0:R_m\le n^{-(s_0+1)/2}e^{-\omega}\}$ |
| L-SIZE-E@1.0 (location, lower/(i)) | same, `:49–52` | same | DEPS `E2i` OK; LC-A VERIFIED | $s_0\le m^\sharp_n(\omega)\le\min\{K,m_n(\omega)\}$ |
| L-SIZE-E@1.0 (location, (ii)) | same, `:54` (proof `:60`) | same | VERIFIED by the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md` §9; O-E2 closed) | $m^\sharp_n(\omega)\le\min\{K,s_0+\lceil(\log\binom p{s_0}+\tfrac{s_0+1}2\log n+\omega)/\log2\rceil\}$, $s_0,\omega$ as in E2 |
| L-SIZE-1a@1.0 (Lemma 1a) | `Theory_work/Wave3/W3-POST/STATEMENT.md:43–50` | 48d0db53bdb1adaa (= MANIFEST_C3r3:5) | `claims.tsv:342` W3-POST:Lemma-1a@1.0.1: PROVED-CHECKED, C3; claim hash EQUAL | `:44–49` as quoted in 2.2 |
| L-SIZE-1a@1.0 (Lemma 1a′) | `Theory_work/Wave3/W3-POST/lemmas/L1a_size_tail.md:9–19` | 1b5ec5750e0e1db5 (= MANIFEST_C3r3:7) | `claims.tsv:343` W3-POST:Lemma-1a'@1.0.1: PROVED-CHECKED, C3; claim hash EQUAL | `:10–18` as quoted in 2.2 |
| L-SIZE-1a@1.0 (proof route of 1a) | `Theory_work/Wave3/W3-T03ACC/sources/W1-T03R/PROOF.md:74–101` | 1497376391655759 | DEPS `T02is`, `DENp` OK; LC-A VERIFIED | T02(i♯) bound and constants `:76–85` |
| L-SIZE-S@1.0 (explicit form) | `Theory_work/Wave3/W3-DIST/work/C_size/S.md:16–44` | 956fdbb925c113a5 (= MANIFEST_R2r3:64) | DEPS row S OK (Astra L5 + Sol D1); `claims.tsv:493` W3-DIST:S@1.0.2 PROVED-CHECKED, R2 | `:31–44` (reference, $c_B$, $C_S$, S-hyp, probability, simultaneity) |
| L-SIZE-S@1.0 (registered form) | `Theory_work/Wave3/W3-DIST/STATEMENT.md:342–348` | dd90dc79c3187892 (= MANIFEST_R2r3:32) | `claims.tsv:493`; claim hash EQUAL | existential-constant form; implied by the explicit form (`S.md:44`) |
