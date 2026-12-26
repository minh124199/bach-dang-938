---
name: verify-gameplay
description: Verify game behavior with executable tests, deterministic simulations and explicit manual checks.
---

Read original acceptance criteria and current build instructions. Check start/end/reset, input, state transitions, score or encounter logic, error handling, seeded behavior where applicable, performance, readability and accessibility. Run existing tests/build; reproduce bugs and add regression tests within scope. Record commands, exact environment/commit, actual outcomes and failures. For visual/game feel checks request human playtest and mark pending until performed. Do not imply passing a smoke check proves gameplay quality.

For native work run portable core checks, engine binding integration and target exports separately; compare native and GDScript parity. Record what was not run.
