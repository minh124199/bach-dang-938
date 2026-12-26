---
name: install-godot-macos
description: Install and verify the project's exact Godot 4.7.2 standard editor via Homebrew on macOS; use for first setup, repair, or version mismatch.
---

# Install locked Godot on macOS

Read `AGENTS.md`, `toolchain.lock.toml`, `toolchain/MACOS_GODOT.md` and `tasks/contracts/SETUP-MAC-001.md`. The lock is authoritative; do not upgrade to latest or install .NET. If the lock changes, stop and request review of the historical cask and checksum before running commands.

1. Confirm execution is on the user's actual Mac, not an agent's cloud/Linux container. Probe OS, architecture (including Rosetta), Homebrew, existing Godot, PATH, and existing local tap; record outputs. If no local shell is available, return the manual commands in the guide and mark installation pending.
2. Use read-only inspection first. If already on the exact official version, skip reinstall; verify path, pin status and matching templates. If another version exists, explain conflict and request explicit approval before uninstalling or replacing it. Never use `--zap`, `--force`, disable Gatekeeper, or delete project/preferences. Ask for approval for missing Homebrew/CLT installation, network downloads and any other package changes; the user's explicit authorization may cover stated non-destructive installs.
3. Install the reviewed historical cask in a local tap, not the rolling public cask; check the version, upstream URL and checksum before installation. Preserve any existing modified tap files. Verify the downloaded archive hash via Homebrew. Pin the local cask using a supported Homebrew command; if unavailable, document the limitation and avoid upgrading it. Do not run blanket upgrades.
4. Verify `godot --version`, actual executable path and app identity; install standard 4.7.2 export templates from official archive or editor UI, verify hash and template directory. A GUI/admin prompt requires the human; never collect passwords. If full hybrid setup was requested, follow the Python/SCons pins in `toolchain/README.md` and native contract rather than installing floating versions. Do not install optional tools unnecessarily.
5. Run static checks and actual headless import/smoke only on the local project after consent; record real outputs and remaining checks in `toolchain/VERIFICATION.md`. Keep native activation and exports in SETUP-CPP-001. Do not claim success from a download or a static check. On error, stop at the failing command and report a bounded remediation; no silent fallback to a newer engine.
