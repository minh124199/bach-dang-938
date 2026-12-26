---
name: project-work
description: Execute a project objective through bounded, cost-aware, verified engineering work.
---

# Workflow
1. Read AGENTS.md, objective, selected ADR and relevant design requirements. Define measurable acceptance criteria and unknowns.
2. Use task-decomposition for substantial work; skip unnecessary decomposition. Freeze shared interfaces and identify dependencies.
3. Build minimal context using context-engineering; apply model-routing. If supported delegation is unavailable, output explicit Air session prompts.
4. Execute ready tasks with bounded scopes, fresh sessions or worktrees where appropriate; run deterministic checks. Do not grant yourself unavailable tools.
5. Review against original requirements and integrate in dependency order after human approval; playtest player-facing changes.
6. Use session-handoff and update-wiki to preserve state and verified durable findings. Capture actual evidence, then improve routing/size based on metrics.
Stop when acceptance criteria pass. Report blockers, failures and unexecuted checks; never invent outcomes or use orchestration just to demonstrate it.

Before implementation, choose GDScript or native C++ according to docs/HYBRID_GODOT.md; apply gdscript-development or cpp-gdextension, and godot-performance for migration. Include required toolchain/ABI and target export checks in task contract.

For setup/build/native work apply the locked toolchain and split the platform checks using SETUP-CPP-001. Never treat a research recommendation as a successful installation or runtime test. Native web is optional; safe web must remain extension-free.
