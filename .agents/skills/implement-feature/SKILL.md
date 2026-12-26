---
name: implement-feature
description: Implement a bounded approved feature and verify its acceptance criteria with minimal changes.
---

Read contract, relevant interfaces and tests. Check base commit and allowed scope. Reproduce known failures or establish baseline. Implement the smallest complete change, respecting existing conventions and deterministic behavior where required. Add regression tests, execute configured checks and inspect diff. Do not change unrelated modules or weaken tests. Report behavior, changed paths, commands/results, unexecuted checks, risks and manual playtest. Stop at scope expansion or repeated failure; checkpoint and escalate.

For Godot work apply gdscript-development or cpp-gdextension. Use godot-performance before native migration; keep localization and fallback contracts intact.
