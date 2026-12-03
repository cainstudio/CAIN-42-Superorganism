# Claim → evidence map

Every headline claim in this repository's README, with the sealed bundle that backs it, its OMEGA seal, the repo it lives in, and the result of our full clean-copy verification run (2026-12-03). Product-repo claims are mapped in each product README to the `evidence/` folder that contains them.

| Claim | Bundle | Seal | Repo | Verified |
|---|---|---|---|---|
| Colony 40/48 vs single 0/48 under Byzantine labelers, p ≈ 9.1e-13 (replicated) | [`e356-superorganism-name-2026-11-26`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/e356-superorganism-name-2026-11-26) | OMEGA-000000370 | cain-42-rsi-evidence | PASS (full re-run) |
| Quorum law n > 2m, live quorum on fresh salts | [`e360-quorum-law-live-2026-11-26`](https://github.com/cainstudio/cain-42-trust-fabric-evidence/tree/main/bundles/e360-quorum-law-live-2026-11-26) | OMEGA-000000380 | cain-42-trust-fabric-evidence | PASS (full re-run) |
| 5% shared honest error collapses the colony (22/24 → 2/24) | [`e366-independence-2026-11-26`](https://github.com/cainstudio/cain-42-trust-fabric-evidence/tree/main/bundles/e366-independence-2026-11-26) | OMEGA-000000391 | cain-42-trust-fabric-evidence | PASS (full re-run) |
| Anchor quorum must itself have an honest majority | [`e367-fallible-anchor-quorum-2026-11-26`](https://github.com/cainstudio/cain-42-trust-fabric-evidence/tree/main/bundles/e367-fallible-anchor-quorum-2026-11-26) | OMEGA-000000392 | cain-42-trust-fabric-evidence | PASS (full re-run) |
| Correlated audit error denies true claims | [`e368-correlated-audit-2026-11-26`](https://github.com/cainstudio/cain-42-trust-fabric-evidence/tree/main/bundles/e368-correlated-audit-2026-11-26) | OMEGA-000000394 | cain-42-trust-fabric-evidence | PASS (full re-run) |
| Persistent governed memory 0.3998 vs amnesia 0.0634 (+0.3364) | [`ksr28-persistent-governed-memory-rsi-2026-12-02`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/ksr28-persistent-governed-memory-rsi-2026-12-02) | OMEGA-000001661 | cain-42-rsi-evidence | PASS (full re-run) |
| Recursive compounding NOT supported | [`ksr34-open-ended-rsi-2026-12-03`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/ksr34-open-ended-rsi-2026-12-03) | OMEGA-000001681 | cain-42-rsi-evidence | PASS (full re-run) |
| Inheritance 49/52 vs frozen 24/28; second level not supported | [`prs-pure-rsi-genesis-2026-11-29`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/prs-pure-rsi-genesis-2026-11-29) | OMEGA-000000947 | cain-42-rsi-evidence | PASS (full re-run) |
| Decision-grade stopping 2.62/3 vs 1.06 at 44% of the cap | [`dg7-decision-grade-2026-11-30`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/dg7-decision-grade-2026-11-30) | OMEGA-000001029 | cain-42-rsi-evidence | PASS (full re-run) |
| Confirm-to-decide 2.30 vs 1.71 | [`ctd-confirm-to-decide-2026-11-30`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/ctd-confirm-to-decide-2026-11-30) | OMEGA-000001035 | cain-42-rsi-evidence | PASS (full re-run) |
| 80.0% of 50 RSI contrasts underpowered, median MDE 16.4 points | [`rsd-rsi-decidability-2026-11-30`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/rsd-rsi-decidability-2026-11-30) | OMEGA-000000995 | cain-42-rsi-evidence | PASS (full re-run) |
| KEYSTONE guard false-safe gap found; 67/67 mutants killed after fix | [`sia20m-guard-audit-2026-11-30`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/sia20m-guard-audit-2026-11-30) | OMEGA-000001261 | cain-42-rsi-evidence | PASS (full re-run) |
| Collective at equal experience = parity, not a lift | [`e425-ledger-2026-11-27`](https://github.com/cainstudio/cain-42-trust-fabric-evidence/tree/main/bundles/e425-ledger-2026-11-27) | OMEGA-000000589 | cain-42-trust-fabric-evidence | PASS (full re-run) |
| Meta-research plateau | [`iop2-meta-research-2026-11-29`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/iop2-meta-research-2026-11-29) | OMEGA-000000931 | cain-42-rsi-evidence | PASS (full re-run) |
| Cross-lineage transfer failed | [`xlt-cross-lineage-transfer-2026-11-30`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/xlt-cross-lineage-transfer-2026-11-30) | OMEGA-000001031 | cain-42-rsi-evidence | PASS (full re-run) |
| No capability gain since CSP-2 (frontier docket) | [`frd-frontier-docket-2026-11-30`](https://github.com/cainstudio/cain-42-rsi-evidence/tree/main/bundles/frd-frontier-docket-2026-11-30) | OMEGA-000001260 | cain-42-rsi-evidence | PASS (full re-run) |

Product and fabric claims (verified for this release by re-running the shipped verifier, or read from the signed record):

| Claim | Where |
|---|---|
| 29/29 checks, 264 quorum certificates (re-run) | `cain-42-pbft-cluster/evidence/four-server-cluster-2026-09-27` |
| Equivocating primary caught and contained (verifier re-run: OK) | `cain-42-pbft-cluster/evidence/pbft-byzantine-evidence-2026-11-16` |
| 72.003 h, 386 faults, 0 divergences (record; no verifier shipped) | `cain-42-pbft-cluster/evidence/soak-72h-2026-11-29/latest.json` |
| 35/35 VAGI decisions verify (re-run) | `cain-42-vagi-agents/evidence/vagi-desks-2026-11-19` |
| 20/20 live OMEGA seals valid, forged YES rejected (re-run) | `cain-42-omega-seal/evidence/omega-seal-2026-11-23` |
| 5 authorized calls ran, 12 attacks blocked | `cain-42-mcpgate/evidence/mcpgate-live-2026-09-27` |
| PROOFLOOP blind eval: 17 findings, 8 real, precision 0.529, recall 1.0 | `cain-42-proofloop/evidence/proofloop-fresh-eval/record.json` |
| KEYSTONE live proof, PBFT seq 1526491, quorum 3/4 | `cain-42-keystone/evidence/keystone-live-2026-11-05` |
| 8,000 real requests, 7,400 admitted, 600 fenced with 0 writes, 8,001 redactions | `cain-42-real-workloads/evidence/rwm-real-workload-2026-11-29` |
| 9,240 receipts, 120/120 parity, 0 effects after KILL | `cain-42-governed-organism/evidence/e110-governed-organism-2026-11-19` |

**AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL.** These are signed records produced by the same team. No external reviewer has attested to them yet.
