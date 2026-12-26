# macOS: Godot 4.7.2 via Homebrew

Scope: standard universal editor, Apple Silicon or Intel. Version lock: `toolchain.lock.toml`. The historical Homebrew cask below was inspected on 25 December 2026; commands still need execution on the target Mac. No admin credentials are needed by the agent itself. Ask the human to complete system prompts. Run stages separately; stop on errors.

## 1. Inspect, then install prerequisites only if missing

```sh
sw_vers
uname -m
sysctl -in sysctl.proc_translated 2>/dev/null || true
command -v brew || true
command -v godot || true
xcode-select -p
```

On Apple Silicon prefer native ARM64 Terminal/Homebrew (`/opt/homebrew`); Intel normally uses `/usr/local`. If missing, run `xcode-select --install` with user approval and follow the GUI. Install Homebrew if missing using the official instructions at https://brew.sh/; follow its printed shellenv setup. Do not run a second installation under Rosetta. Afterward:

```sh
brew --version
brew list --cask --versions
brew tap
command -v godot && godot --version
```

If Godot already reports the exact official version from the lock, reuse it (record the installation source and upgrade protection). If an incompatible Godot app or cask exists, stop and get explicit approval for replacement or a separate installation. Do not uninstall or overwrite blindly; never use `--zap` or `--force`.

## 2. Install from a reviewed, fixed historical cask

Use a local tap `local/godot`. If already present, skip `brew tap-new` and inspect its existing cask first; do not overwrite unrelated or modified files. Do not run `brew install --cask godot` (rolling version).

```sh
brew tap-new local/godot
```

```sh
tap_dir="$(brew --repo local/godot)"
mkdir -p "$tap_dir/Casks"
# For a new tap only; if the target file exists, inspect it and stop on mismatch.
test ! -e "$tap_dir/Casks/godot.rb" && curl -fL --retry 2 \
  'https://raw.githubusercontent.com/Homebrew/homebrew-cask/6299e82503fec4b0797ed8bd648715709b571222/Casks/g/godot.rb' \
  -o "$tap_dir/Casks/godot.rb"
cat "$tap_dir/Casks/godot.rb"
```

Review the complete Ruby cask before running it. It must declare version `4.7.2`, use the official `godotengine/godot` GitHub release, install `Godot.app` and link `godot`. Expected macOS universal ZIP SHA-256 from the historical cask:

```
c58a24e31d720be9d62f60cb5627c4e695fb72f21b0cfe1bc9ccaa9a3b3ba63e
```

Compare independently with official release checksums where available. Stop on discrepancy, unexpected executable instructions, download failure, or version mismatch; never bypass checksum verification. A checksum from the cask is not by itself an independently verified upstream checksum.

```sh
brew info --cask local/godot/godot
brew install --cask local/godot/godot
```

Check `brew help pin`; when it supports casks, run:

```sh
brew pin --cask local/godot/godot
brew list --pinned
```

If pin is unsupported or fails, record that fact, retain the fixed local cask, avoid blanket upgrades, and verify Godot after future Brew maintenance. Do not modify the public tap. If local tap install is unsupported by the installed Brew, report the blocker; offer the official archived editor as a human-approved alternative, not a silent change.

## 3. Verify actual version and path

```sh
command -v godot
godot --version
brew list --cask --versions
```

Expected prefix `4.7.2.stable.official.ed1daf0bf`; compare to the root lock and confirm the executable resolves to the intended app. Default app binary: `/Applications/Godot.app/Contents/MacOS/Godot`. If using a different path, record it explicitly. If the CLI is unavailable, test the installed app binary directly, then fix PATH without overwriting shell configuration. Stop on mismatch. Confirm the editor can launch normally; do not disable Gatekeeper.

## 4. Matching templates and project check

In Godot: Editor > Manage Export Templates > Download and Install, or download the Standard 4.7.2 template archive from https://godotengine.org/download/archive/4.7.2-stable/ and use Install from File. Verify the upstream checksum where available and record the observed SHA-256; if unavailable, label provenance pending. Check `~/Library/Application Support/Godot/export_templates/4.7.2.stable/` (or the actual configured data path) for template files. Do not mistake editor installation for template installation.

From the project root, run `python3 tools/check_setup.py` and, with Python 3.11+, `python3 tools/check_toolchain.py` (static only). Follow `tests/README.md` for actual headless import and fallback smoke; capture exit codes and output. For full native setup, use the exact Python 3.14.11 and SCons 4.11.1 environment from `toolchain/README.md`; only then run `python tools/check_toolchain.py --installed --godot "$(command -v godot)"`. Record exact Apple Clang and SDK (`clang --version`, `xcrun --show-sdk-version`); do not blindly install rolling Python/SCons. Git, CMake, Ninja, Rider and other tools are separate, scoped tasks; install only when needed. Do not activate GDExtension as part of editor installation.

Record evidence in `toolchain/VERIFICATION.md`; mark missing tests and unresolved issues. No claim of native, web, or desktop export compatibility until tested.

References: https://godotengine.org/download/archive/4.7.2-stable/ ; https://docs.brew.sh/Manpage ; https://brew.sh/ ; historical cask URL above.
