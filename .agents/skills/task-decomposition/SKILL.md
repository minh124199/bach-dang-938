---
name: task-decomposition
description: Split complex objectives into cohesive independently verifiable tasks to reduce context degradation and integration overhead.
---

# Understand and classify
Identify outcome, requirements, acceptance criteria, constraints, architecture, unknowns. Evaluate complexity, context needs, dependencies, coupling, risk and verification. Choose direct, sequential, parallel or research-first strategy. Do not split trivial work or tightly coupled state changes.
# Build executable contracts
Each task has ID, objective, base commit, dependencies, allowed write scope, inputs and reference paths, deliverables, acceptance checks, model tier, context estimate, escalation triggers and integration order. Freeze shared interfaces first; parallelize only disjoint compatible work. Identify an integration owner. If discovery invalidates scope, replan instead of silently expanding.
# Context and execution
Give each substantial task a fresh bounded session where supported, with minimal task packet. Use subagents for focused research where available. Route via model-routing. Use actual context indicator if exposed; otherwise estimate conservatively. Suggested initial thresholds: 40% monitor; 60% prepare checkpoint; 75% reassess and prefer a new session if substantial work remains. These are tunable, not provider guarantees. Reserve generation/tool-output capacity. Avoid repeated compaction.
# Checkpoint and integrate
At coherent boundary, persist changes safely, original acceptance criteria, actual repository state, test results, remaining work, blockers and next action. Next session reads contract and handoff and validates actual Git state. Verify each task independently then integration; require human approval for merge. Stop splitting when work is cohesive, bounded, independently verifiable and feasible within context budget. No automatic session/model controls are assumed; provide explicit prompts if not available.

For hybrid work freeze interface, data/ownership and fixtures before splitting core and script work; keep registration, descriptor and build configuration with one integration owner. Do not split tightly coupled API changes. Include native toolchain and export dependencies.
