# SETUP-MAC-001 — Install locked Godot editor on macOS
Status: READY for local execution; no installation performed during packaging.
Scope: standard Godot 4.7.2 editor via Homebrew, matching templates, local verification. No gameplay changes, engine upgrade, or native extension activation.
Inputs: `toolchain.lock.toml`, `toolchain/MACOS_GODOT.md`, `.agents/skills/install-godot-macos/SKILL.md`.

Acceptance (unchecked until observed):
- [ ] Actual macOS host, native architecture, Homebrew and existing installation inspected.
- [ ] Reviewed historical cask and SHA-256; standard 4.7.2 installed or existing exact version reused; update protection checked.
- [ ] Actual editor version/path and launch verified; matching standard templates installed and hash/provenance recorded.
- [ ] Static setup and lock checks, local Godot import and fallback smoke logs recorded or blockers explicitly noted.
- [ ] `toolchain/VERIFICATION.md` contains observed results and remaining checks; user data and project files preserved.

Route: one local Air agent, normal/economy model, deterministic shell commands, human approval for privileged/destructive changes. If execution is remote or shell access unavailable, provide manual instructions; do not claim installation. Follow SETUP-CPP-001 separately for native and export validation.
