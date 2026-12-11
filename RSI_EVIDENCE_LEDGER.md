# CAIN-42 recursive self-improvement: the evidence ledger (9 December 2026)

**AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL · LEVEL E: NOT ESTABLISHED**

Every row below is a sealed, public bundle: an OMEGA seal with verdict ALLOWED, a Merkle root that matches the seal, and a standalone verifier that imports no CAIN code. Bundles are at `https://clawx.click/evidence/<bundle>/` and on GitHub (`cainstudio/cain-42-rsi-evidence` and the per-era archives). Numbers are copied from the sealed reports. Unsealed pilots are listed separately and are not evidence.

<!-- CAIN-RSI-CENSUS:BEGIN -->
## RSI census and KSR-81R re-run (11 December 2026)

**AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL · LEVEL E: NOT ESTABLISHED**

We sorted every recursive self-improvement study by what it shows (OMEGA-000002202, [signed bundle](https://clawx.click/evidence/rsi-census-2026-12-11/)):

| Result | Entries |
|---|---:|
| **Verified RSI** | **0** |
| **Partially verified RSI** (E172, IOP-2, SOP-3, SOP-6) | **4** |
| Supporting evidence (ordinary improvement) | 74 |
| Related, but not proof of RSI | 135 |
| Inconclusive | 106 |
| Failed | 92 |
| Blocked or never finished | 23 |
| Invalid | 9 |
| Duplicate (adds nothing) | 9 |
| **Total** | **452** |

FIRME AI CORPORATION classified its own studies. Rechecking 771 sealed bundles: 749 passed, 17 failed, 2 timed out, 3 were missing.

**KSR-81R re-run: REPRODUCED (reviewer-reported).** 40/40 seeds and 14/14 primary claims on a separate device, and the supplied log matches our record for all 40 seeds. The signed report is pending, so independence is not confirmed. It covers one experiment, not all of CAIN-42. [Details](https://clawx.click/ksr81r-rerun.html)
<!-- CAIN-RSI-CENSUS:END -->

## 1. What is established (bounded, constructed domains unless noted)

| Claim | Study · seal | Measured | Limit |
|---|---|---|---|
| **An improver inherited from the previous generation beats a frozen one** (first order) | PRS-1 · OMEGA-947 | verified capabilities 49 and 52 with inheritance vs 24 and 28 frozen (two salts) | study verdict NOT_SUPPORTED: the second level did not improve |
| **A diagnosing improver beats a frozen and a compute-matched improver** | KSR-20 · OMEGA-1636 | +0.199 vs frozen (train), +0.118 on transfer, +0.117 vs compute-matched | vs 2× compute only +0.019; meta-selection not supported. Reproduced internally by KSR-143R (unsealed) |
| **The improvement process improved itself once** | E172 · OMEGA-123 | self-selected process +0.067 on 40 fresh campaigns; replicated +0.077 | designed policy space; did not compound |
| **A persistent governed memory carries capability across missions** | KSR-28P · OMEGA-1661 | 0.400 vs amnesia 0.063 (+0.336, CI 0.314–0.359) | capacity is the binding constraint; poison defence below SESOI |
| **A first-generation editor beats its parent** | KSR-137 · OMEGA-2110 | G1 vs G0 +0.166 (Holm p 0.01) | G2→G3 gains not significant after Holm |
| **The evolved editor beats the original, but plateaus** | KSR-136 · OMEGA-2109 | G6 vs G0 +0.116 (Holm p 0.01) | G5/G6 vs G4 ceiling +0.008 / +0.007, null |
| **Open-ended lineage with verified exchange** | OEL-1 / OEL-1R · OMEGA-1007 / 1014 | 0.96–1.00 vs 0.67–0.83, replicated on a fresh salt | operator-declared alphabet partition; OEL-2 invention NOT_SUPPORTED |
| **Sealed primary capability far above frozen** | KSR-34 · OMEGA-1914 | 0.900 vs frozen 0.174 | only +0.026 vs the strongest fixed method; compounding PARTIAL |
| **Better discovery methods for RSI experiments** | DG7 · OMEGA-1029; CTD · OMEGA-1035 | 2.62/3 true improvements vs 1.06 at 44% of the budget; CTD 2.30 vs 1.71 | simulated effects |
| **The confirmation protocol generalises and replicates** | CSP-1 / CSP-2 · OMEGA-1056 / 1063 | +0.24 vs fixed split; +0.74 at δ=0.15, held out | vanishes at the SESOI boundary (CSP-3, OMEGA-1072) |
| **A 0.20 sparse discovery costs half as much with a better method** | SIA-2 / SIA-3 / SIA-5 / SIA-6 · OMEGA-1004 / 1009 / 1025 / 1026 | 1.71/3 vs 1.05; 2/3 at 2,400 instead of 4,800 evals; 1.06→1.78 under unequal loadings | simulated additive shock model |
| **Second-order gain when tasks share structure** | SOP-3 · OMEGA-2134 | +0.201 vs a fixed improver with 4× compute; compounding +0.156; all 11 tests | memory rule designed by the researcher; constructed domain |
| **Safe self-written notes on a real model** | SOP-6 · OMEGA-2139 | claude-haiku-5-5: first-try 0.003→0.29, passes non-inferior, no harm with nothing to learn; all 6 tests, $1.43 | learner designed by the researcher; keeps less gain than SOP-5 |
| **Our own docket was mostly underpowered** | RSD-1 · OMEGA-995 | 80% of 50 contrasts could not detect 5 points (median MDE 16.4) | led to the rule "no MDE, no seal" |

## 2. What failed (published like the positives)

| Study · seal | What failed |
|---|---|
| SOP-1 / SOP-2 · OMEGA-2132 / 2133 | compounding at the ceiling; drift tolerance (+0.024) |
| SOP-4 · OMEGA-2135 | the system rewrote its own update rule but did not beat random search over the same space |
| SOP-5 · OMEGA-2136 | real-model self-notes: first-try 0.003→0.64, but harmed when there was nothing to learn (0.22 vs 0.88) |
| META-1 · OMEGA-937; IOP-2 · OMEGA-931 | a second meta-generation plateaued; collective pooling added nothing |
| KSR-113–116K · OMEGA-2107 | the improver did not get better at improving: evolved editors slightly worse than the original |
| KSR-81R · OMEGA-2034 | its compute controls reset their library; with the library kept and equal compute the second-order gain is +0.043, below SESOI (KSR-143R) |
| KSR-92 · OMEGA-2065 | no shared operator across generations; class reuse yes, no second-order gain |
| XLT-1 · OMEGA-1031 | cross-lineage transfer of the search macro: opposite signs across salts |
| LEV-1 / LEV-2 / LEV-3 / LEX-1 · OMEGA-973 / 993 / 1488 / 1533 | Level E and improver-improvement tests not supported |
| EXTBENCH-RSI-1 · OMEGA-2138 | on 6 real UCI datasets the learner did not beat the baseline (+0.023, 3/6); meta did not beat it (+0.006) |
| SOP-7 · OMEGA-2141 | the model designed its own note/safety policy (first-try +0.25 vs plain retry, no harm, non-inferior to the human design), but random search over the same 12 policies found the identical policy, so model design did not beat random |
| RGN-1 · OMEGA-2174 | guided L2 (diagnosis + failure memory) = random single edits = random search at equal trials; trained L2 not a better editor on held-out families; first-order edit gain +0.043/+0.051 only |

## 3. Not established

- AGI; open-ended RSI; Level E (general or on a real surface).
- Self-invented improvement rules that beat both a human design and random search.
- Independent replication. One signed external attestation exists (100 repositories, 165 verifiers checked offline); nobody outside has re-executed an engine.

## 4. Unsealed pilots (not evidence)

MECH-3, MECH-4, MECH-5 (ceiling or floor), MECH-6 (solution library 8/10 = frozen 8/10 = random 8/10), MECH-7 (repair library 9/10 = frozen 9/10). Ten-task pilots; total $0.1546 over 192 calls. MECH-1 and MECH-2R are reported positive by their session but have no OMEGA seal yet.

## One line

CAIN-42 has repeatedly measured first-order self-improvement and one bounded second-order gain under shared structure, and it publishes every failure; it has not shown an improver that keeps improving on its own.

Team: Vincent Noriega (founder) and his two co-founders.
