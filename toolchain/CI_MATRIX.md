# CI build and export matrix
The automatic setup-check workflow checks portable structure/localization/core. Manual native-build candidate workflow builds the extension on Linux x86_64, Windows x86_64 and macOS arm64 using locked Python/SCons and research-pinned dependency. Check runner availability, exact compiler/version, action SHA references and output filenames before making it required. No CI execution here. Native matrix jobs must later install the matching verified Godot binary/templates and perform native/fallback smoke tests and actual export; record runner image versions. No native web job required.

| Job | Runner | Gate |
|---|---|---|
| Static and portable | ubuntu-24.04 | automated structure, lock, locales, C++ core |
| Native Linux | ubuntu-24.04 GCC14 x86_64 | debug + release, native/fallback import, export/run |
| Native Windows | windows-2022 MSVC v143 x86_64 | debug + release, native/fallback import, export/run |
| Native macOS | macos-15 Apple Clang arm64 | debug + release, native/fallback import, export/run or explicitly unsupported |
| Web Safe | ubuntu-24.04 | staged native-free official-template export, real Chromium/Firefox test |
| Native WASM | optional | exact Emscripten + custom engine templates; not a release blocker |

Use verified artifact hashes, pinned action commits (review them in GitHub before enabling), no secrets in logs. Browser tests require hosted artifacts and approved bundled fonts; preserve actual logs. Use separate jobs/worktrees to avoid shared build state. For production do not confuse runner labels with immutable image pins. See `VERIFICATION.md` and SETUP-CPP-001.
