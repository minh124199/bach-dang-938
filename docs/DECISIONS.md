# Decision log and conversation reconstruction

| Item | Status | Rationale / context |
|---|---|---|
| Category 3 / Event Mini Game | Strategic preference | Earlier research recommended this category plus AI Workflow Story; verify official eligibility. |
| C9 Reflex Arena | Archived research recommendation | Initial Vietnamese strategy report; later research cautioned generic reflex mechanics are crowded. |
| Skywire Relay | Archived research recommendation | Booth-first cooperative/asymmetric idea from recovered Category 3 report. |
| Storm Salvage | Earlier working concept | Distinctive short storm-themed game, later Vietnamese/Đông Hồ art direction. Detailed prior specification is unavailable. |
| Bạch Đằng 938 | Latest explored concept, not locked | User proposed historical storytelling and an Absolum-like game; prior video unsatisfactory due to gameplay/story. |
| Godot | Stated preference | User said “I think we should use godot”; candidate version in v1.3 lock; export/installation pending; hybrid language choice recorded below. |
| JetBrains Air | Proposed engineering control center | Native presets, isolated sessions/worktrees, skills, IDE tools, supported subagents. |
| Task decomposition + context engineering | User-requested optimization | Bounded tasks, fresh contexts, minimal retrieval, structured handoffs instead of continual compaction. |
| Cost-aware model routing | User-requested optimization | Use least expensive sufficiently capable route; test and escalate; prefer native delegation. |
| LLM Wiki | User-requested research direction | Karpathy-inspired Git-based source/compiled wiki/schema; verify provenance. |
| Laura Tan AI workflow | Research requested; unresolved attribution | Earlier discussion also used Lauren Tan/pstack terminology, not verified in the accessible source material; do not attribute practices until identified. |
| Final concept, detailed mechanics, asset set | OPEN | Choose with human approval before implementation; do not mix concepts or create unsupported history. |

The recovered original reports reflect recommendations at their publication dates, not all current decisions. New proposal files are synthesized from available discussion, not verbatim prior outputs. Use ADRs for decisions going forward.

## Localization (user requested 24 December 2026)
Four languages required: English, Vietnamese, Chinese, Japanese. Simplified Chinese is the chosen initial script; Traditional Chinese is not included unless explicitly requested. Bootstrap implementation added in kit v1.1; final release testing pending.

## Hybrid language stack (user requested 24 December 2026)
Use GDScript + C++. GDExtension via godot-cpp is the proposed integration mechanism, with measured migration and portable core. See `docs/decisions/ADR-002-hybrid-godot.md`. Research-derived toolchain configured in v1.3; activation and export verification pending.

## v1.3 toolchain update
Research-derived candidate baseline adopted in `toolchain.lock.toml` (Godot 4.7.2 + godot-cpp 10.0.1 API 4.7, Rider 2026.3.2). See [ADR-003](decisions/ADR-003-toolchain.md). Actual platform, full dependency commits/checksums, install and smoke verification still pending. Earlier exact-version-TBD statements are superseded by this candidate, not by measured compatibility.
