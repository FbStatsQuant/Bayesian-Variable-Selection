stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=49851, output_tokens=27787, output_tokens_details=OutputTokensDetails(thinking_tokens=25989), server_tool_use=None, service_tier='batch', speed='standard')

# Accuracy check of advisor brief v13 against LOCK v1.1

**Result: one FIX; everything else checked matches the lock or the quotes in the source comments.**

## Finding

**F1 — FIX.** `sections/assumptions_backing.tex:108-109` (generated copy `sections/backing/A9p.tex:9-10`).

The text reads: "In related work, misspecified noise can make Bayesian linear regression overfit in high dimension, as \citet{GrunwaldVanOmmen2017} show empirically for their models and priors."

The words "in high dimension" go beyond the lock. Cor M1 note (3) (lock l.396-399) says Grünwald and van Ommen "show inconsistency empirically, for their models and priors", that this is "an analogy", and that it is "not a result about this posterior or about many candidates". Attributing a high-dimensional finding to them reintroduces the link to the many-candidates setting that G-b removed. It also clashes with the brief's own source comment ("related work only … no longer the reason for A9′").

Replacement wording:

> "In related work, misspecified noise can make Bayesian linear regression overfit, as \citet{GrunwaldVanOmmen2017} show empirically for their models and priors."

Edit `assumptions_backing.tex` and regenerate `backing/A9p.tex`.

## Checked, nothing relevant found

- **Assumptions A1–A10 and the pseudo-true objects** (`theory_assumptions.tex`): same mathematical content as lock §0–§1, including $j_0$, the anchored A7′(a), $n_\beta$ in A7′(b), A8(a)/(b) with the $K=|\mathcal C|$ sentence, and A9′.
- **Theorems 1–3 and Corollaries 1–2** (`theory_results.tex`): quantifiers, constant lists (with $\bar\kappa$), hypotheses and conclusions agree with Thm D, Thm S, Cor S1, Thm M and Cor M1.
- **New A6 statement and backing:** the $R^2$ bound, "$\sigma_*$ may tend to zero", "weaker than bounded effects" with $\bar\kappa=s^2\bar b^2$ under A2, and the noise-variance floor $1/(1+\bar\kappa)$ all follow from the lock.
- **A9′ backing, other sentences:** "A1 for the candidate data", no joint Gaussianity required, and the Cramér equivalence under A1 with nonsingular $\operatorname{Var}(x_{\mathcal C})$ all match the lock.
- **Plain text for Theorem 3 and Corollary 2** (`misspec_discussion.tex:12-17`): the limit may differ from the true conditional law; A6 is inherited with the same $\bar\kappa$. Both match Thm M (G-b) and the Cor M1 parenthetical.
- **"Candidates chosen without the data"** (l.21-22): consistent with A8 ("fixed set"), A9′ ("fixed before the data are seen") and the data-split remark.
- **A7′(a) examples:**
  - AR(1): $\varphi^2=(1-\rho)/(1+\rho)$ is correct (minimum of the Toeplitz symbol, plus interlacing); $\rho=0.6$ gives $0.25$, consistent with the Design paragraph.
  - Factor model: the bound by the smallest idiosyncratic share is correct. "However strong the factors" is accurate only because $\varphi^2$ is stated as that share.
- **Nishii / Sin & White / Lv & Liu sentence:** supported by the quotes in the comment (strong consistency, quasi-true = smallest KL-best submodel, i.i.d. versus dependent data, fixed dimension, SIC for strictly nested models).
- **One-million-predictor section:** the text agrees with Table `tab:scale` and the source comments.
  - Exact recovery at SNR 3, 2 and 1.5; one predictor found at SNR 1.
  - Times 2.20–3.11 h, quoted as "2.2 to 3.1".
  - Maximum 496 processor-hours.
  - Score gap $744.34-697.98=46.36$, quoted as $46.4$.
- **Simulation prose:** internally consistent.
  - 8 settings × 100 = 800 data sets.
  - ASI leads by 1–4 in each of the eight settings, compatible with the 15 versus 1 discordant pairs (net 14).
  - Exact McNemar $p\approx0.0005<0.001$.
  - Lasso figures 52.3 and 35.8 match the comment.
- **Could not be checked:** the macros `\briefsmcexact`, `\briefasiexact`, `\briefdagger` and the two `\input` tables are not in the supplied files.

## Not counted

`assumptions_backing.tex:58-59` (comment only): it attributes the Yang–Wainwright–Jordan sentence to "the lock's 'Why it is fair'". The lock file's A6 has no such paragraph and does not mention that paper; the provenance is presumably the paper fragment `LOCK_03_A6_fair`. The printed sentence itself is not contradicted by anything supplied.

BRIEF VERDICT=FIX FINDINGS=1