# Bayesian variable selection by sequential Monte Carlo (SMC-BVS)

A sequential Monte Carlo sampler over models for the Gaussian linear model with a g-prior slab and a Beta-Binomial
BB(1, p) prior on the model size; theory for the posterior and for the sampler; and a Lean 4 formalisation of the theorems.

The writing is split into **two papers** (an SMC paper and a projection paper). Theory, Lean, sampler and experiments
are **one shared base** for both.

| Folder | What |
|---|---|
| [`Theory/`](Theory/README.md) | statements, proofs and reviews, one folder per result |
| [`Lean/`](Lean/README.md) | the Lean 4 library, one for both papers |
| [`Sampler/`](Sampler/README.md) | the reference sampler (v3.1.1) and the large-p engine `smcbvs4` |
| [`Experiments/`](Experiments/README.md) | simulation studies and the scripts that make the paper's tables and figures |
| [`Manuscript/`](Manuscript/README.md) | the long draft both papers come from, and how they divide the results |
| [`Docs/`](Docs/README.md) | HQ, department files, methodology, literature, data locations |
| [`Tools/`](Tools/README.md) | path lookup, inventory, checks |
| [`Archive/`](Archive/README.md) | everything no longer in use, at its old path |

- **Full inventory:** [`INVENTORY.md`](INVENTORY.md).
- **Rules (binding):** [`POLICIES.md`](POLICIES.md). This repository is public: no paper PDFs, data, secrets or private e-mails.
- **Current state of the company:** [`Docs/HQ/OWLS_HANDOFF/HANDOFF_OWLS_2026-12.md`](Docs/HQ/OWLS_HANDOFF/HANDOFF_OWLS_2026-12.md) and [`Docs/HQ/HQ_DECISIONS.md`](Docs/HQ/HQ_DECISIONS.md).
- **An old path that no longer works?** `python3 Tools/where.py <old path>` prints the new one.
