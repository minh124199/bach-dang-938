# Game design — shared vertical slice
Status: proposed until ADR-001 accepted.

Core loop: attract screen → one clear instruction/goal → start → one compelling, readable gameplay loop → end/score or story result → immediate reset/replay. A single player must be able to demonstrate the game; optional cooperative play should not prevent judging. Prioritize fun and comprehension over content count. Suggested duration: 60–120 seconds for a booth slice; benchmark rather than treating duration as a rule.

Design pillars: Vietnamese visual identity, responsive controls, clear telegraphs, meaningful player choice, strong feedback, legible silhouettes, accessible controls and a satisfying end. Offline state and deterministic seeds where they improve testing. No runtime LLM dependency needed.

Selected concept: TBD. See `concepts/STORM_SALVAGE.md`, `concepts/BACH_DANG_938.md`, and `concepts/SKYWIRE_RELAY.md`. Freeze only a small set of shared interfaces and acceptance criteria after selection. No final mechanics, character roster or level count are asserted.

Acceptance candidates: first-time players can identify controls/objective; game never softlocks; losing or winning cleanly resets; UI readable at booth distance; input supported on target device; no persistent stale state; build reachable from clean checkout. Measure actual player comprehension, completion and replay rate.

## Localization
All player-facing UI and narrative must be localizable into English, Vietnamese, Simplified Chinese and Japanese; use `docs/LOCALIZATION.md`. Do not bake dialogue or labels into backgrounds.
