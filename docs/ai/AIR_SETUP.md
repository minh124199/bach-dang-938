# JetBrains Air installation and project setup checklist
1. Install a compatible JetBrains IDE and Air (see official overview). Confirm IDE version, plugin availability, account and local Godot integration. Do not assume prior conversation's version-specific claims are current.
2. Open extracted project root. Connect authorized agent providers/subscriptions. Confirm Junie/Codex availability, billing and permitted models; optional independent reviewer may be Claude if available.
3. Verify each agent reads applicable AGENTS.md, discovers `.agents/skills/`, and can use attached `SKILL.md` explicitly. Some agents use different skill paths or additional conventions. Test one simple no-write task. Do not assume `.junie/agents` or `Auto` exists in your installed version; consult current docs.
4. Configure human-selected presets: ARCHITECT (read-only/strong); DEVELOPER (balanced/workspace); FAST (economy/workspace); COMPLEX (strong/workspace); REVIEWER (read-only/strong when needed); QA (bounded workspace). Select actual model and reasoning settings based on account and benchmarks.
5. Use local worktrees for substantial changes. One owner per write scope; check base commit; review diff, tests and branch before merge. Small supervised fixes may use local mode. Cloud requires compatible environment/assets and explicit permission.
6. Enable only necessary MCP/IDE tools, verify inspections/build/debugging actually work with Godot/GDScript. Avoid granting blanket permissions. Do not commit tokens or raw private sessions.
7. Run setup lint and engine smoke checks, record command versions and results. Set actual test commands in tests/README.md. Establish CI and human playtest gates.
8. Try one task using task-decomposition, one context packet, a routing decision, and handoff. Record measurements in `BENCHMARKS.csv`; tune thresholds after evidence.

Reference links: https://www.jetbrains.com/help/air/air-in-ides-overview.html ; https://junie.jetbrains.com/docs/junie-in-air.html ; https://agentskills.io/specification . Current provider pricing and supported models need local verification. These are setup instructions, not an automatically installed/configured Air environment.

## Hybrid development
Verify GDScript plugin and C++ capable IDE indexing (e.g. CLion), run configurations and debugger with your actual setup. Configure native core test, Godot import/smoke and pinned SCons build separately. Use `gdscript-development`, `cpp-gdextension`, and `godot-performance`; do not assume native API activation or tool access. See `docs/NATIVE_BUILD.md`.

## v1.3 candidate IDE
Use Rider 2026.3.2 with bundled Air/Godot/GDScript support. Validate Godot editor path, LSP, DAP breakpoint, native indexing with SCons compilation database and debugger attach; CLion or an approved CMake wrapper if needed. Verify actual license/agent availability; no automatic downloads or model spending. Load root `toolchain.lock.toml` on build tasks. Divide platform validation using SETUP-CPP-001, use separate worktrees and one owner for shared config.

## macOS editor setup (v1.4)
Use `install-godot-macos` via the copy-ready prompt in `PROMPTS.md`. Confirm the Air terminal runs on the actual Mac and that local command permissions are available. If skill discovery is unsupported, attach its SKILL.md manually.
