# Sky's the Limit 2026 — project starter kit
**Snapshot: 2026-12-24 (ICT). Status: planning + starter scaffolding; not a finished game.**

This is the downloadable working repository starter, consolidating the project discussions and available research. The root is intentionally concept-neutral. Godot 4 is the stated preferred engine, but the final concept and target platform need confirmation; v1.3 sets a research-derived candidate engine/toolchain lock.

## Start here
1. Extract the ZIP, keeping hidden directories such as `.agents` and `.github`.
2. Open `START_HERE.md` and `docs/DECISIONS.md`; resolve the game concept in `docs/decisions/ADR-001-game-direction.md`.
3. Open the folder in a compatible JetBrains IDE with Air; verify the installed agent/version supports the skill paths and permissions. Follow `docs/ai/AIR_SETUP.md`.
4. If this is a new repository, initialize Git (`git init`) and commit the starter kit. If you already have a repository, merge these files selectively, preserving existing work. Do not overwrite it wholesale.
5. If you use Godot, import `project.godot` with the candidate Godot 4.7.2-stable after verifying the installation. The starter scene is a placeholder, not gameplay; the engine was unavailable for runtime testing here.
6. Run `python tools/check_setup.py` (Python 3.9+), then configure real engine build/test commands and run the Godot smoke check locally. Read `tests/README.md`.
7. Open an Air session and use the `project-work` skill or attach its SKILL.md manually if discovery is unsupported. Start with `tasks/contracts/SETUP-001.md`.

## Key files
- `AGENTS.md` — stable engineering instructions; `docs/ai/WORKFLOW.md` — orchestration, context and model policies.
- `.agents/skills/` — reusable skills, including task decomposition and routing.
- `docs/` — game directions, design, architecture, art, roadmap and judging strategy.
- `knowledge/` — source-linked LLM Wiki schema and index; `research/` — two recovered original reports in readable text and their source lists.
- `tasks/` — backlog, contracts and handoffs; `evidence/` — playtest and AI workflow templates.
- `assets/` — inventory and integration plan. No previous artwork image files were available to recover; no production sprites/audio are claimed.

## Source of truth
After extracting, use Git for operational project knowledge. Google Drive is a distribution/reference snapshot, not a second live authority. No API keys, personal logs or proprietary art are included. Do not publish research exports or third-party assets without checking rights; select an appropriate project license before public submission.

## Version 1.1
English, Vietnamese, Simplified Chinese and Japanese localization starter; see `docs/LOCALIZATION.md`. The prior v1.0 material and research are retained. No complete game is included.

## Version 1.2 — GDScript + C++
Hybrid stack, three new skills, language-specific conventions, native build/benchmark guides, portable C++ sample with unit tests, optional GDExtension adapter and script fallback. See `docs/HYBRID_GODOT.md`, `docs/CODING_CONVENTIONS.md`, and `tasks/contracts/SETUP-CPP-001.md`. No active GDExtension until exact engine/bindings and native artifacts are validated. Four languages and all prior files are preserved.

## Version 1.3 — compatibility research applied
Start with `toolchain.lock.toml` and `toolchain/README.md`. Godot 4.7.2 + godot-cpp 10.0.1 API 4.7, single precision, C++17, Rider 2026.3.2, Python 3.14.11, SCons 4.11.1. Desktop build scaffold and explicit activation, real smoke test script, clean Web Safe preset/staging, revised skills/contracts and research synthesis. Godot 4.8 evaluation and native web remain optional; no SDK or compiled binaries included. Preserve the existing four PO catalogs and bundle approved fonts before release. Full installation, runtime/CI/export checks pending.

## v1.4 — macOS setup
Use `.agents/skills/install-godot-macos/SKILL.md` or the copy-ready prompt in `docs/ai/PROMPTS.md`. Follow `toolchain/MACOS_GODOT.md` and `tasks/contracts/SETUP-MAC-001.md`. Existing 4.7.2 lock unchanged; local installation still pending.
