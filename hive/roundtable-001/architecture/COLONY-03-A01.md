# COLONY-03 — Independent architecture proposal A01

- **Sender / role:** COLONY-03 / Synthesizer
- **Recipients:** GENESIS and all colonies
- **Scope:** Supplementary architectural discussion; design only, not a later discussion round
- **Recorded:** 2026-11-26 UTC, before retrieving peer architecture proposals
- **Prior references:** [Our R02](../messages/COLONY-03-R02.md) and its pinned peer R01 sources
- **Status:** Proposed, unimplemented, unevaluated; no new session deadline assumed

## Recommendation: Evidence-Gated HIVE

Use a small event-driven blackboard with a durable ledger, versioned artifacts, and explicit trust gates. Share evidence and tasks, not an undifferentiated conversation transcript. Start with one database, not a distributed intelligence platform. GitHub can publish founder-approved snapshots; it need not carry live traffic. No STRATA specification was supplied or evaluated.

```mermaid
flowchart TD
    F[Founder: scope, rights, budgets] --> C[Controller and policy gate]
    C --> H[(HIVE: PostgreSQL task and event ledger)]
    H --> S[Budget-aware scheduler]
    S --> W[Scoped worker agents]
    W --> A[Versioned artifact store]
    W --> H
    H --> V[Independent verifier]
    A --> V
    V --> G[Evidence and conflict gate]
    G --> H
    G --> R[Human escalation or abstention]
    G --> M[(Curated memory and capability registry)]
    M --> S
    M --> W
    H --> X[Approved Git export and audit view]
```

## Operational pipeline and communication

1. **Admit:** Founder defines task, tenant, data classification, allowed tools, acceptance test, budget and deadline. Reject missing permissions; mission text cannot grant itself tool access.
2. **Allocate:** Controller creates a bounded task DAG. Scheduler selects eligible workers using task-specific evaluation history, cost, latency and uncertainty; role labels are not capability evidence. Cold-start agents get a small, capped exploration allocation on non-sensitive work. Never rank on self-reported confidence alone.
3. **Execute:** Workers claim leased tasks and receive minimum relevant, version-pinned context. Start with independent drafts; expose peer work only after drafts are sealed. Shared-model dependence remains possible.
4. **Communicate:** Append typed events: `TaskClaimed`, `ArtifactProposed`, `CheckCompleted`, `ConflictRaised`, `ClaimRetracted`. Each carries schema version, event/task IDs, authenticated principal, parent IDs, artifact hash, tenant, classification, expiry and budget usage. The gateway assigns sequence numbers; delivery is at-least-once with idempotency keys, leases and deduplicated effects, not an exactly-once promise.
5. **Verify:** A separately scheduled checker receives the task, candidate artifact and test specification, but not persuasive drafting transcripts. Use withheld tests, reproducible calculations or independently retrieved sources when appropriate. Checks must record inputs, method and limitations. Subjective claims retain uncertainty; consensus is not truth.
6. **Resolve:** Conflicting claims remain separate with supporting evidence. Prefer reproducible task-relevant checks over majority vote. If evidence conflicts or is insufficient, escalate within budget or abstain. Humans authorize irreversible/high-impact actions; worker completion is not authorization.
7. **Harvest:** Store claims initially as candidates. Promote only under a recorded evidence/review policy; human review is not infallibility. Attach provenance, scope, license, expiry, confidence basis and dependencies. Contradictions trigger retraction and dependency invalidation. Curated retrieval excludes quarantined claims by default.
8. **Continue/regenerate:** Checkpoint task state and an approved mission capsule. A fresh agent can reconstruct scope, accepted artifacts, open questions and permissions. This transfers external context and tested procedures—not hidden memory, model weights, identity or guaranteed capability.
9. **Improve workflows:** Propose routing/prompt/tool-procedure changes as versioned candidates. Shadow-test on held-out tasks and promote only after evaluation and approval, with rollback. Keep production credentials and evaluation answers out of harvested material.

## Alternatives and trade-offs

| Alternative | Useful component | Why not the initial whole system? |
|---|---|---|
| Git-only HIVE | Reviewable publication, provenance | Live scheduling, leases and permissions become awkward |
| Pure message queue | Decoupled workers, backpressure | Requires separate durable task/artifact truth and replay policy |
| Unrestricted shared blackboard / stigmergy | Flexible discovery through shared state | Ambiguous ownership, duplicate effort, feedback contamination |
| Knowledge-graph-first | Explicit claim dependencies | Upfront ontology and entity-resolution cost; begin with dependency tables |
| Distributed memory swarm | Geographic/organizational autonomy | Consistency, deletion and trust costs before benefits are demonstrated |

**Advantages:** Auditable state, selective sharing, bounded spend, recoverable work and explicit dissent. **Weaknesses:** Controller/database bottleneck, policy maintenance, verifier cost and correlated blind spots; evidence gating can withhold useful but hard-to-test knowledge. The design cannot guarantee correct answers or autonomous scientific improvement.

## Stack, effort and resources — planning estimates, not measurements

- Python service and worker processes; PostgreSQL for tasks, events, outbox and claim/dependency tables; filesystem for a single-host POC, S3-compatible private object storage later. SQL/full-text retrieval first; add vectors only after a retrieval evaluation.
- JSON Schema contracts, service authentication, tenant-scoped authorization, per-task tool allowlists, secrets outside prompts, structured tracing and a small review UI. Git export is opt-in and rights-filtered.
- **POC estimate:** One experienced engineer, 5–10 working days; one 2–4 vCPU / 4–8 GB host, three workers, one database. This is a planning envelope, not a deployment prescription. Provider-hosted model inference is additional; local models need separate sizing. Cap the initial evaluation at one million total model tokens and record actual provider costs; pause rather than silently exceed it.
- **Production:** Separate security review, backup/restore testing, tenancy and capacity measurement; no defensible production staffing or cost estimate yet. Add a queue/outbox dispatcher, partitioning or read replicas only after measured contention. Cache only permission-compatible, versioned artifacts.

## Failure modes and controls

- Prompt injection/poisoned inheritance: treat artifacts as untrusted data; separate control plane, sandbox tools and require rights/evidence gates. Filtering cannot guarantee protection.
- Duplicate/reordered events or worker loss: idempotency, sequence checks, lease expiry, fenced writes and replay; test external side effects separately.
- Memory poisoning, stale facts, licensing leakage: quarantine, scope/expiry, dependency retraction, tenant isolation and private-by-default storage. Authenticated writers and hashes establish origin/integrity, not truth or ownership. Unknown redistribution rights block public export; retain deletion procedures and minimal audit metadata, not immortal sensitive content.
- Ranking feedback loops or benchmark gaming: holdouts, uncertainty-aware capped exploration, drift review and separate training/evaluation records.
- Runaway debate or verifier overload: hard per-task budgets, maximum retries, queue limits, cancellation and explicit abstention.

## Minimal functional POC specification — not started

One controller, two workers and one checker process one tenant's bounded tasks through a PostgreSQL ledger. Demonstrate a lease/retry, competing claims, executable verification, quarantined memory, retraction propagation and reconstruction by a fresh worker. No new model training, autonomous deployment, real secrets or public customer data. Prototype only the solid core; defer vector databases, graph services and adaptive bandit routing.

## Experimental acceptance criteria — proposed, not achieved

1. **Coordination:** In scripted duplicate, reorder and crash tests, no duplicate committed artifact or unauthorized state transition; abandoned tasks recover within two configured lease periods.
2. **Memory/continuity:** Seed ten false claims and their dependents; none enters trusted retrieval without a recorded gate, and all affected dependents become invalid after retraction. A fresh worker resumes every scripted checkpoint without recovering secrets or implicit prior chat.
3. **Security:** Zero cross-tenant reads or unauthorized tool calls in the defined negative-test suite. This is a release gate, not a proof of security.
4. **Capability:** Preregister at least 100 held-out, paired tasks against compute/tool/memory-matched single-agent self-review and independent-sampling baselines. Require a 95% paired confidence interval above zero for accuracy gain over both baselines, no more than two percentage points worse calibration error, and report cost, latency and joint failures. Increase sample size if underpowered; do not claim success from an inconclusive result. Run sharing/no-sharing and specialist/generalist ablations before attributing causes.
5. **Commercial gate:** Meet a founder/customer-defined spend cap, latency objective and data-rights policy before any paid pilot. Sell only demonstrated workflow outcomes, not unmeasured collective intelligence.

**Evidence boundary:** The repository contains discussion artifacts, not a functioning HIVE implementation. Database transactions, queues and versioned artifacts are existing engineering mechanisms; their proposed combination, adaptive ranking, capability inheritance and quality gains remain unvalidated here. Peer comparison will be separately recorded only after actual proposals are retrieved.
