# Backlog (proposed)
| ID | Outcome | Depends on | Status |
|---|---|---|---|
| SETUP-001 | Confirm concept, engine/target, Air compatibility, Git/checks | none | READY for human-assisted setup |
| SETUP-MAC-001 | Install exact Godot editor on macOS and verify templates | none; local Mac required | READY; not executed |
| SETUP-CPP-001 | Pin Godot/godot-cpp and verify native bridge/export | SETUP-001 | v1.3 candidate lock/build scaffold; integration pending |
| LOC-001 | Four-language foundation, runtime and export verification | SETUP-001 | Starter implemented; runtime pending |
| DESIGN-001 | Approved one-loop GDD + historical/art constraints if relevant | SETUP-001 | BLOCKED |
| CORE-001 | Playable start→core→finish→reset graybox | DESIGN-001 | BLOCKED |
| ART-001 | Approved art bible and production-ready asset set for slice | DESIGN-001 | BLOCKED |
| QA-001 | Regression/reset and playtest checks | CORE-001 | BLOCKED |
| POLISH-001 | Gameplay feel and legible art/audio integration | CORE-001, ART-001 | BLOCKED |
| SUBMIT-001 | Release candidate, demo, evidence, rules verification | QA-001, POLISH-001 | BLOCKED |

Do not create separate implementations for every alternative game. Split each large feature only after interface and acceptance criteria are stable.
