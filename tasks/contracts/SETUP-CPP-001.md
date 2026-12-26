# SETUP-CPP-001 — Validate research-derived hybrid toolchain
Status: READY after SETUP-001 target decisions; candidate versions configured in v1.3, not runtime validated.
Dependencies: SETUP-001, approved dependency downloads, target OS/export matrix. Inputs: root toolchain.lock.toml, docs/NATIVE_BUILD.md, docs/WEB_EXPORT.md, toolchain/README.md, research/godot-toolchain-compatibility.md.
Scope: toolchain, native core/bridge, script facade, CI, test and export config only. No new gameplay. Single owner for build and registration files; separate Air worktrees for independent platform verification.

## Decomposition
- CPP-001A: pin verified full SHA/checksums and install exact tools; validate native and fallback on primary dev platform. Own shared config.
- CPP-001B: Windows x86_64 debug/release build and actual smoke/export.
- CPP-001C: Linux x86_64 debug/release build and actual smoke/export.
- CPP-001D: macOS arm64 (Intel if needed) build and smoke/export; mark unsupported if not verified.
- CPP-001E: safe web staging/import/export, Chromium/Firefox actual run and four-language glyph/UX check.
- CPP-001F: integrate CI, lock evidence, Rider LSP/DAP/native debugger and independent review after A–E. Optional native WASM experiment separately; do not block safe release.

## Acceptance (all unchecked until observed)
- [ ] Godot 4.7.2-stable and matching templates verified from official hashes; full source commit recorded.
- [ ] godot-cpp 10.0.1 full resolved commit begins 7d69bf2; pinned submodule, API 4.7, single precision, C++17; installed Python 3.14.11 and SCons 4.11.1.
- [ ] Exact compiler/SDK patch versions, runner image revisions, third-party licenses and archive hashes recorded.
- [ ] Portable core tests and sanitizer where available; debug/release native binaries on agreed targets.
- [ ] Generated descriptor names actual files, entry symbol and compatibility_minimum; native import/registration; `--require-native` parity and boundary cases pass; descriptor-disabled clean fallback `--require-fallback` passes.
- [ ] Rider 2026.3.2 / Air installed, GDScript LSP/DAP and native indexing/debugger tested. Compilation database or approved IDE wrapper works.
- [ ] Actual desktop exports run; unsupported targets explicitly recorded. Web Safe uses official templates, Compatibility, no threads/extensions, Chromium and Firefox pass on final host. Native WASM optional, not claimed until tested.
- [ ] All four locales switch/persist and load correctly; approved bundled fonts cover all glyphs and layout in exported game; PO key and placeholder checks pass.
- [ ] Baseline performance recorded before migration; end-to-end benchmark and parity evidence for any native optimization.
- [ ] CI checks and actual job outputs recorded; no floating dependency upgrades; offline verified installer/cache prepared before freeze. Review actual official hackathon rules.
Verification: `python tools/check_setup.py`; `python tools/check_toolchain.py`; `python tools/check_localization.py`; `python tools/check_native_core.py`; actual engine commands in docs/NATIVE_BUILD.md and docs/WEB_EXPORT.md. Save evidence in toolchain/VERIFICATION.md; no fabricated results.
