# Start here — choose, configure, ship

## Immediate priorities
- Confirm ONE final game direction: Bạch Đằng 938 action-adventure (latest explored creative direction) or Storm Salvage (earlier booth-first direction). Preserve other ideas as alternatives, not parallel projects.
- Verify candidate Godot 4.7.2 installation and confirm target device/export, judging eligibility, deadline, required JetBrains usage, and whether the chosen concept satisfies Category 3. Verify current rules at https://cloud9.devpost.com/rules.
- Open `docs/ai/AIR_SETUP.md`; set up Air, Git, baseline tests and agent skills. Do not create a custom orchestration platform.
- Use a 1–2 minute vertical slice first: attract/start, immediately readable objective, core gameplay, finish/score, restart. Prototype before adding art or content breadth.
- Capture evidence from day one; test with actual players before claiming improvements.

## Status and limitations
This archive is a fresh starter repository, not a backup of an existing repository or complete runnable game. It includes a minimal Godot scene and repository-native workflow files, two recovered Deep Research report texts, and new consolidation of accessible discussions. No Godot installation was available to run the scene. Prior generated art/images, prior detailed Bạch Đằng gameplay script, and additional Deep Research reports (Air workflow, Air skills/wiki, Laura/Lauren Tan, competitor or statistical analyses) were not available as recoverable files; see `research/MISSING_MATERIALS.md`. Design proposals are reconstructed starters, not verbatim missing outputs. The saved Google Doc is a separate editable reference in the Drive folder.

## v1.1 localization update
The bootstrap scene now includes a four-language selector with OS-language detection, English fallback and saved preference. Run `python tools/check_localization.py`. See `docs/LOCALIZATION.md` and `tasks/contracts/LOC-001.md`. The engine and release fonts still require testing.

## v1.2 hybrid stack
Read `docs/CODING_CONVENTIONS.md` and `docs/HYBRID_GODOT.md`. Start with GDScript; use C++ for approved performance-intensive modules. Run `python tools/check_native_core.py` with a C++ compiler. After target choice complete `tasks/contracts/SETUP-CPP-001.md` to pin toolchain and validate native binding/export. Do not enable the example descriptor before building real libraries.

## v1.3 next action
Read root `toolchain.lock.toml`, `toolchain/README.md`, `docs/NATIVE_BUILD.md`, and `docs/WEB_EXPORT.md`. Install exact versions, record verified hashes/commits, execute SETUP-CPP-001 in bounded worktrees. A fresh archive starts without any active native descriptor; explicitly build and activate after binaries exist. Do not overwrite the previous archive. Safe web staging is separate. Report real test logs before calling it compatible.

## v1.4 macOS installation
Before running the native setup, use the `install-godot-macos` skill and SETUP-MAC-001 if developing on a Mac. See `toolchain/MACOS_GODOT.md` for the exact Homebrew method and `docs/ai/PROMPTS.md` for the Air prompt.
