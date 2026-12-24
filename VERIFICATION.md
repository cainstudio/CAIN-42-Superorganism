# CAIN-42 public evidence — verification run, 2026-12-03

Host: 8 cores, Python 3.14.4, `pip install cryptography`. Every bundle verifier ran in a **temporary clean copy** with `python3 -I`; the repositories were never modified. Runner: `verify_all.py` (in every evidence repo).

## Update, 24 December 2026

- `cain-42-rsi-evidence` is **not public now**. Its bundles, most of the 698 below, cannot be checked by an outsider. `audit_cain42.sh` reports the result as INCOMPLETE (exit code 3).
- `cain-42-trust-fabric-evidence` is public: 259 bundles. In quick mode 215 pass, 41 are partial (slow verifiers not run), 1 is blocked and **2 fail**. Both failures have a published reason (`gtx-governed-transfer`, `real-precision-repair`).
- `SHA256SUMS` listed an old hash for `README.md` since commit `fb99ce5`. It is refreshed, and the workflow now checks it.
- **Census Merkle root** (`evidence/rsi-census-2026-12-11`): each leaf is `sha256("<file name>:<file sha256>")`, sorted by file name. Other constructions give another root. The census verifier passes 16 of 16.

## Full audit (every bundle's own verifier)

- Sealed bundles: **698**
- **PASS: 692** · **FAIL: 6** (every failure is listed below with its reason)
- Files re-hashed against signed manifests: **9548**
- Bundles whose current Merkle root differs from the root at sealing: **53** (re-issued after sealing, e.g. a verifier fix; each still verifies against its own manifest unless listed below)
- Wall time: ~16 min on 8 cores, plus the slow verifiers below

## Quick audit (`python3 verify_all.py`, default)

698 bundles in **39 s**: 693 PASS, 5 FAIL with published explanations. Every file is hashed, every Merkle root is compared with its seal, and every verifier measured under 3 s (572 of them) is re-executed.

## Every failure and every slow verifier

| Bundle | Result | Note |
|---|---|---|
| `capa-capability-acquisition-2026-11-29` | PASS | re-run without time cap: exit 0 in 134s — CPA VERIFY: 204/204 checks, 0 failed, verdict CAPABILITY_ACQUISITION_AND_COMPOSITION_SUPPO |
| `e165-self-improver-breakthrough-2026-11-24` | FAIL | two candidate source diffs withheld (IP); verifier requires them |
| `e295-complete-version-space-2026-11-25` | FAIL | study WITHDRAWN before publication; not cited as evidence |
| `e464-evg-bounded-memory-2026-11-28` | PASS | re-run without time cap: exit 0 in 569s — VERDICT BOUNDED_MEMORY_EVICTION_SUPPORTED |
| `frj-research-judgment-2026-11-29` | FAIL | two files added after sealing; verifier requires exact sealed file set (31/32) |
| `gtx-governed-transfer-2026-11-29` | FAIL | verifier-output file regenerated after sealing (hash differs); verifier passes 36/36 |
| `rsi-kit-2-2026-11-30` | FAIL | reviewer kit, not a study; expects clawx-site/evidence layout |
| `rsi-reviewer-kit-2026-11-30` | FAIL | reviewer kit, not a study; expects clawx-site/evidence layout |
| `synth2-inheritance-budget-2026-11-29` | PASS | re-run without time cap: exit 0 in 476s — verifier passed |

## What this does and does not prove

It proves that the published records are internally consistent, that they are signed, and that every number a bundle's own verifier recomputes from its rows matches. It does **not** prove the experiments were designed well, and it does **not** re-execute the private engines. It is also not independent: the same team wrote the studies, the verifiers and this runner. **AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL.** External reviewers: https://cainstudio.online/review-rsi.html
