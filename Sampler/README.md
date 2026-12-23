# Sampler

| Folder | What | Status |
|---|---|---|
| `core/` | SMC-BVS v3.1.1, the reference sampler (R and C++). The method is frozen at tag `method-v3.1.1-listpip`; this copy adds visit logging, off by default, which does not change the output | frozen |
| [`engine_v4/`](engine_v4/README.md) | `smcbvs4`, the C++ engine for p up to 10^6, at tag `p1m-freeze-F2`; with the competitor wrappers and the Slurm driver | live |
| [`tests/`](tests/README.md) | regression tests of the core | live |

- Method description: [`../Docs/Methodology/METHODOLOGY_v3.md`](../Docs/Methodology/METHODOLOGY_v3.md).
- Engine tests: `Sampler/engine_v4/tests/run_tests.sh --quick`, with `TMPDIR` set to a folder outside `/tmp`.
- Before December 2026 these folders were `Scripts/SMC_BVS/{core,engine_v4,tests}`; tags and branches still use those names.
- Older samplers (v2.1, v2.2.1) are in `Archive/Scripts`.
