<div align="center">

# CAIN-42

### An AGI–RSI superorganism on a Byzantine trust fabric

**It doesn't read prompts. It gates actions.**

`AGENT PROPOSES → CAIN DECIDES → MCPGATE ENFORCES → WORKER EXECUTES → INDEPENDENT AGENT VERIFIES → CLAWX PRESERVES`

[cainstudio.online](https://cainstudio.online) · [mcpgate.online](https://mcpgate.online) · [clawx.click — evidence registry](https://clawx.click/evidence/) · [Hugging Face Space](https://huggingface.co/spaces/vicentenoriega/CAIN-42)

**AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL**

*FIRME AI CORPORATION — Vincent Noriega (founder) and his two co-founders*

</div>

---

## What CAIN-42 is

CAIN-42 is a **governed collective intelligence running on a Byzantine trust fabric**. Every agent in a trust domain can see what every other agent is doing through **one governed shared memory**: every action, every record and every result. Writes are verified, uncertainty stays visible, and **memory never grants authority**.

Most AI security products sit on the **conversational channel**. They read prompts, filter text and score outputs. Autonomous agents don't cause damage by talking. They cause it by **acting**: calling an MCP tool, running a shell command, writing to a database, moving money, deploying code. CAIN-42 governs that **execution channel**, at the exact boundary where a machine's intent turns into a real-world effect.

| Typical AI guardrail | CAIN-42 |
|---|---|
| Reads the prompt and guesses intent | Ignores the prompt. Evaluates the **proposed action**: identity, authority, scope, parameters, blast radius |
| Allow-by-default, block on a match | **Default-deny.** `NO AUTHORIZATION → NO EXECUTION`. `UNKNOWN` and `ERROR` never become `ALLOW` |
| One vendor's server decides | Decisions and evidence are co-signed by an independent **PBFT validator quorum** (N = 3f+1, Q = 2f+1) |
| Logs you have to trust | **Signed, hash-chained receipts** (Ed25519, RFC 8785 canonical JSON, RFC 6962 Merkle roots) that you verify offline |
| A model judges a model | Trust state is **evidence-derived, never LLM-opinion-derived** |
| Permission is granted once | **Authority is a lease, not a permission.** Single-use JIT capabilities, revocation epochs, signed time-boxed lifts |

## The trust fabric

```
               ┌──────────────────────── one governed shared memory ────────────────────────┐
               │   Ed25519-signed · SHA-256 hash-chained · tenant-scoped · nonce-unique      │
               │   grants_authority = false · executable = false (memory is evidence only)  │
               └──────────▲───────────────────────────▲───────────────────────────▲─────────┘
                          │ verified writes           │ verified writes           │
   agent ── proposes ──►  CAIN decision kernel ──►  MCPGate default-deny boundary ──►  worker
                          │ 16-stage causal context    │ single-use JIT capability   │ effect
                          ▼                            ▼                             ▼
                 OMEGA SEAL receipt          PBFT quorum (3-of-4) co-signs     ClawX evidence registry
                 (numbered, single-use)      the decision / evidence root      (offline-verifiable bundles)
```

**The seven moats** (canonical architecture):

| # | Moat | Core question |
|---|---|---|
| 1 | Trust State | Who do we trust right now? |
| 2 | Security-Context Continuity | Does authority survive every boundary? |
| 3 | Trust Graph | How is everything connected? |
| 4 | Execution Provenance & Attestation | Can we prove what actually happened? |
| 5 | Predictive Trust & Blast Radius | What could happen before we let it happen? |
| 6 | Adversarial Trust Engine | Can CAIN break its own trust guarantees? |
| 7 | Autonomous Trust Control Loop | Can verified experience change future trust? |

Core primitives:

- **PBFT consensus.** Vendor-operated multi-region validator clusters (4 replicas, f = 1, quorum 3). A quorum *notarizes* evidence. Consensus can't make an unauthorized action authorized.
- **OMEGA SEAL.** Every gateway decision gets a numbered, single-use Ed25519 receipt. The default is NO; YES comes only after every check passes. 700+ publication seals are recorded in the [seal index](https://clawx.click/evidence/omega-publication-seals/).
- **MCPGate.** A default-deny enforcement interceptor for MCP tool calls. Each executed call needs a single-use JIT capability. Replay, revocation and quorum-gated tenant-wide reads are all enforced.
- **Governed shared memory.** Signed and hash-chained, with tenant isolation, verified admission, signed read grants, revocation, tombstones, compaction certificates and live PBFT anchoring of the ledger head.

## The superorganism: what has actually been measured

The research line asks whether many agents that share one governed memory can run **bounded, preregistered, sealed experiments in recursive self-improvement**. Each claim below links to a signed bundle with a standalone verifier that imports no CAIN code.

| Result | What was measured | Seal |
|---|---|---|
| **Quorum law of the collective** | Colony 40/48 vs single 0/48 under Byzantine labelers (p ≈ 9e-13), replicated. A majority tolerates m liars iff n > 2m (E356, E359, E360) | OMEGA-370 / 378 / 380 |
| **Independence at every layer** | 5% correlated error in data, audit or anchor collapses the colony with zero colluders (E366, E367, E368) | OMEGA-391 / 392 / 394 |
| **Governed memory across missions** | 4 missions in fresh OS processes; persistent capacity-64 memory 0.400 vs amnesia 0.063, +0.336 CI [0.314, 0.359] (KSR-28P) | OMEGA-1661 |
| **The improvement procedure improves (once)** | Inheritance 49/52 vs frozen 24/28, replicated (PRS-1); the second level was **not** supported | OMEGA-947 |
| **A better discovery method** | Precision-targeted stopping finds 2.62/3 true improvements vs 1.06 at 44% of the cap (DG7); CTD 2.30 vs 1.71 (confirm-to-decide) | OMEGA-1029 / 1035 |
| **Decidability of our own docket** | 80.0% of 50 matched RSI contrasts were underpowered (median MDE 16.4 points). That's why **no MDE, no seal** is now a rule (RSD-1) | OMEGA-995 |
| **Audit of our own safety gate** | Mutation testing found the KEYSTONE fix-safety gate certified pathlib file deletes. It was fixed: 67/67 mutants killed (SIA-20M) | OMEGA-1261 |

**Negatives are published like positives.** Collective advantage at equal total experience: parity, not a lift (E425-L). Second-order RSI plateaus (IOP-2, ORG-1, META-1). Cross-lineage transfer failed (XLT-1). The real-data transfer of a constructed gain failed (SIA-11R). Recursive compounding was not supported (KSR-34). The frontier docket (FRD-1) says plainly that no capability gain has been measured since CSP-2.

## Repositories

| Repo | Contents |
|---|---|
| [`cain-42-rsi-evidence`](https://github.com/cainstudio/cain-42-rsi-evidence) | 439 sealed RSI / organism / research bundles |
| [`cain-42-trust-fabric-evidence`](https://github.com/cainstudio/cain-42-trust-fabric-evidence) | 259 sealed bundles: PBFT anchoring, OMEGA seals, governed memory, revocation, receipts, quorum laws |
| [`cain-42-verifier-kits`](https://github.com/cainstudio/cain-42-verifier-kits) | OMEGA seal index + verifier, clean-copy reviewer kits, external-review attestation schema |
| [`cain-42-websites`](https://github.com/cainstudio/cain-42-websites) | Static snapshot of cainstudio.online, mcpgate.online and clawx.click |
| [`cain-42-huggingface-space`](https://github.com/cainstudio/cain-42-huggingface-space) | The public Hugging Face Space |

## Verify it yourself (5 minutes)

```bash
git clone https://github.com/cainstudio/cain-42-trust-fabric-evidence
cd cain-42-trust-fabric-evidence/bundles/<bundle>
python3 -I verify_*_offline.py .      # stdlib (+ cryptography); imports no CAIN code
```

Every bundle has a signed manifest, per-file SHA-256 hashes and a Merkle root. The root is bound to its OMEGA seal in [`cain-42-verifier-kits/omega-publication-seals`](https://github.com/cainstudio/cain-42-verifier-kits). Tamper suites in the bundles show that re-signed semantic edits are rejected. External reviewers are invited: see the [review call](https://cainstudio.online/review-rsi.html).

## What is public, and what is not

**Public:** signed evidence, recorded outputs, preregistrations, seals, Merkle roots, standalone verifiers and the websites.
**Not public:** the CAIN-42 engine, the decision kernel, MCPGate internals and the research organisms' source. That is the IP of FIRME AI CORPORATION. Public verification is therefore **record-level**: the verifiers check signatures, hashes and every recomputable number, but they don't re-run the engines.

## Honest status

- **AGI: NOT ESTABLISHED · RSI: EXPERIMENTAL.** The intelligence results are early and bounded, mostly on constructed microcosms and some real benchmarks (e.g. CLADDER).
- "Superorganism" refers to *governed collective correctness under Byzantine error*, conditional on independent members and an independent audit quorum. It does not mean general research superiority.
- Validators are vendor-operated in one administrative domain. PBFT safety incidents (2026-11-15, 2026-11-23) were found by our own soaks, disclosed and fixed.
- No third-party audit, no SOC 2, no certification, **0 external attestations** so far. Evidence keys are self-generated (integrity, not identity).

---

*© 2026 FIRME AI CORPORATION. Evidence is published for verification. The CAIN-42 implementation is proprietary.*
