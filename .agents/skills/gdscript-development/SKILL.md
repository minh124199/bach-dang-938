---
name: gdscript-development
description: Implement and review typed Godot GDScript gameplay, scenes and UI using project conventions and verified engine APIs.
---
# Scope and context
Read task contract, relevant sections of docs/CODING_CONVENTIONS.md and docs/HYBRID_GODOT.md, exact Godot version and relevant existing scripts/scenes/tests. Prefer Godot built-in nodes, Resources, signals and engine APIs. Do not invent engine APIs or load the whole project.
# Implementation
Use typed parameters/returns and fields, explicit units, snake_case, lifecycle-safe node references and deterministic state. Keep gameplay separate from presentation and localization. Use tr keys for player-facing text and localize-game for all four locales. Keep fixed-step behavior in physics callbacks where appropriate. Avoid expensive per-frame work unless measured; never introduce C++ without routing through godot-performance. Do not edit shared scene resources outside contract.
# Verification
Run appropriate parser/import, engine tests, reset/edge cases and localization checker; add regression tests. Use pinned gdtoolkit only if configured. Report exact commands, engine version, errors, unexecuted checks and manual playtest. Do not claim engine correctness from static structure checks. Checkpoint when scope or context expands.

Use the locked Godot 4.7.2 API baseline, Compatibility renderer, and explicit ClassDB discovery/instantiate for optional native code. Do not type or preload missing extension classes. Verify the safe-web fallback and all four locales before release; system fonts do not prove web coverage.
