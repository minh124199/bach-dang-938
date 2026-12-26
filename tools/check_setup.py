"""Small dependency-free check for the starter kit, not a game test."""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
REQUIRED = ["README.md", "START_HERE.md", "AGENTS.md", "project.godot", "scenes/bootstrap.tscn", "docs/DECISIONS.md", "docs/GAME_DESIGN.md", "docs/ARCHITECTURE.md", "docs/ai/WORKFLOW.md", "knowledge/SCHEMA.md", "knowledge/INDEX.md", "tasks/contracts/TEMPLATE.md", "tasks/handoffs/TEMPLATE.md", "AI_SHOWCASE.md", "docs/LOCALIZATION.md", "scripts/localization.gd", "scripts/bootstrap.gd", "tools/check_localization.py", "docs/CODING_CONVENTIONS.md", "docs/HYBRID_GODOT.md", "docs/NATIVE_BUILD.md", "docs/PERFORMANCE.md", "native/TOOLCHAIN.md", "native/core/batch_metrics.hpp", "native/core/batch_metrics.cpp", "native/tests/test_batch_metrics.cpp", "native/bridge/register_types.cpp", "native/sky_native.gdextension.example", "scripts/native_metrics.gd", "tools/check_native_core.py", ".clang-format", ".editorconfig"]
REQUIRED += ["toolchain.lock.toml", "toolchain/README.md", "toolchain/requirements-build.txt", "toolchain/VERIFICATION.md", "toolchain/CI_MATRIX.md", "native/SConstruct", "tools/native_setup.py", "tools/check_toolchain.py", "tools/stage_web_safe.py", "tests/native_smoke.gd", "export_presets.cfg", "docs/WEB_EXPORT.md", "docs/decisions/ADR-003-toolchain.md", "research/godot-toolchain-compatibility.md", "assets/ui/FONT_RELEASE.md"]
REQUIRED += ["toolchain/MACOS_GODOT.md", "tasks/contracts/SETUP-MAC-001.md"]
SKILLS = ["install-godot-macos", "project-work", "task-decomposition", "context-engineering", "model-routing", "implement-feature", "verify-gameplay", "review-code", "session-handoff", "update-wiki", "workflow-optimization", "localize-game", "gdscript-development", "cpp-gdextension", "godot-performance"]
errors = [f"Missing: {p}" for p in REQUIRED if not (ROOT / p).is_file()]
for name in SKILLS:
    p = ROOT / ".agents" / "skills" / name / "SKILL.md"
    if not p.is_file():
        errors.append(f"Missing skill: {name}")
        continue
    t = p.read_text(encoding="utf-8")
    if not re.match(r"^---\nname: " + re.escape(name) + r"\ndescription: .+\n---\n", t):
        errors.append(f"Skill metadata mismatch: {name}")
if (ROOT / "project.godot").is_file():
    t = (ROOT / "project.godot").read_text(encoding="utf-8")
    m = re.search(r'run/main_scene="res://([^"]+)"', t)
    if not m or not (ROOT / m.group(1)).is_file():
        errors.append("Godot main scene path missing")
if errors:
    print("\n".join(errors))
    sys.exit(1)
print(f"PASS: {len(REQUIRED)} required files, {len(SKILLS)} skill metadata checks, main scene path. Setup structure only; Godot runtime not verified.")
