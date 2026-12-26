# Architecture (proposed)
Godot 4.7.2-stable with Compatibility renderer is the v1.3 candidate baseline; verify installation and target support. Use GDScript as the primary gameplay language and C++ via godot-cpp GDExtension for justified CPU-bound algorithms. See `docs/HYBRID_GODOT.md` and `docs/CODING_CONVENTIONS.md`; do not introduce C# or an unnecessary web framework without approval. Phaser was previously considered for browser-first delivery; Godot was later preferred for the evolving action-game direction. Validate HTML5 export constraints or native judging access before finalizing.

Suggested modular scene architecture: Bootstrap/Attract → SessionController → Gameplay scene → Result → Reset. Keep input mapping, gameplay state, scoring/result, audio, UI, hazard/encounter configuration and persistence separate where useful. Keep state changes explicit. Game logic should be testable without visual rendering wherever possible. Avoid premature ECS, network services or custom orchestration.

Interfaces: define one session lifecycle contract (start, pause if needed, finish, reset), input actions, event signals, score/result schema and deterministic seed policy. Scene owners should not edit overlapping `.tscn` or `.tres` resources concurrently. Freeze interfaces before parallel work; use one integration owner.

Recommended structure: `scenes/`, `scripts/`, `assets/`, `tests/`, `docs/`, `knowledge/`, `tasks/`, `evidence/`, `.agents/skills/`. The included `project.godot` and bootstrap scene are a minimal, untested placeholder and not a gameplay implementation. Set project name, version, renderer and resolution after choosing the concept. Install the Godot version and export templates on the actual machine.

Testing: seed pure logic; verify reset, scoring, edge cases, input, animation transitions, performance and repeated sessions; add a real Godot test harness or supported testing addon after engine choice. CI in this kit validates setup, localization and the standalone native C++ sample; full Godot/GDExtension integration is still pending. Do not call a smoke test a gameplay test.

## Localization
Godot native gettext translations + Localization autoload, persistent `user://settings.cfg`, live translation updates. See `docs/LOCALIZATION.md`; game logic must remain language-independent.

## Native boundary
Keep gameplay in GDScript, portable algorithms in `native/core/`, thin bindings in `native/bridge/`. Optional native calls go through a script-side facade with equivalent fallback. Profile first, test parity and target exports; no active descriptor before toolchain and library validation. See `docs/NATIVE_BUILD.md`.
