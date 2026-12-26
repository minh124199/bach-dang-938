# Verification plan

## Setup structure check (Python 3.9+)
Run from root: `python tools/check_setup.py`. This validates required files, basic skill metadata and main scene path only; it does not validate Godot runtime or game behavior.

## Engine smoke check (after Godot 4.x installation)
From root (adjust executable name/path for your installation): `godot --headless --path . --editor --import --quit` then `godot --headless --path . --quit-after 60`. Inspect output and launch visually using the editor. Confirm CLI flags with your actual Godot version. Godot was unavailable in the packaging environment, so these commands have not been run. A placeholder scene is not a playable game.

## Gameplay checks (implement after concept selection)
Select appropriate test harness; add deterministic unit tests for logic, state transitions, input, reset, scoring and edge cases; integration checks for full scene loop and repeated sessions; human playtest for comprehension/game feel. Record exact commands, commit, environment, results and unexecuted checks. CI starter runs repository setup, localization and standalone native sample checks. Add engine tests after selecting the actual engine/version and runner.

## Localization checks
Run `python tools/check_localization.py` for static catalog coverage and key consistency. Runtime and export tests are listed in `docs/LOCALIZATION.md`; these have not been executed.

## Native verification
`python tools/check_native_core.py` compiles and executes portable core tests. Use `--sanitize` where supported. Separate engine binding and parity checks are required after activating GDExtension; see `docs/NATIVE_BUILD.md` and `tasks/contracts/SETUP-CPP-001.md`. CI includes portable native test only, not native extension loading or export. For performance evidence see `docs/PERFORMANCE.md`.

## v1.3 native and fallback smoke
After clean Godot import, run `godot --headless --path . --script res://tests/native_smoke.gd -- --require-native` with generated descriptor + real matching binary. With descriptor disabled and clean import, run with `--require-fallback`. Both return nonzero on failures; tests cover empty, inclusive threshold, all/none and int32 boundary behavior. No actual Godot run performed in packaging environment. See docs/NATIVE_BUILD.md and docs/WEB_EXPORT.md.
