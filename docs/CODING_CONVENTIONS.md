# Coding conventions — Godot hybrid stack
Status: project policy for new changes; existing code is not bulk reformatted. Godot 4.x + GDScript and C++ are the selected stack. Candidate versions are in toolchain.lock.toml; target platforms and installation verification remain pending. Read the relevant section only.

## Shared rules
- English identifiers, API names, commit messages and technical comments; player-facing text uses translation keys with en, vi, zh_CN, ja. Do not put locale-dependent rules in simulation code.
- One responsibility per script/class; prefer composition and explicit data/ownership. Avoid global mutable state, premature abstractions, reflection/string dispatch in hot paths, and unnecessary dependencies.
- Prefer descriptive names, explicit units (`delta_seconds`, `radius_px`, `duration_ms`), typed interfaces, guard clauses and documented invariants. Use comments for why, not what.
- Validate external/user-controlled inputs; distinguish expected errors from programming invariants. No silent failure, secret logging, or unchecked narrowing.
- UTF-8, LF, final newline, tabs at four-column width (Python remains four spaces); aim for 100 columns, exceptions for readability. Apply formatting only to touched code; no unrelated churn.
- Public API changes require an approved contract/ADR, migration and integration tests. Keep one writer per shared scene, resource, native registration file, or build config.

## GDScript
Follow the pinned Godot version's GDScript style guide; this project chooses explicit types at boundaries and local inference only where obvious.
- `snake_case` files, functions, variables and signals; `PascalCase` class names and named enums; `CONSTANT_CASE` constants and enum members. Prefix internal members/helpers with `_` (convention, not enforced privacy). Scene/node class-like names use PascalCase; action IDs and translation keys are stable identifiers.
- Use tabs, two blank lines between top-level functions in new scripts. Order: optional `@tool`, `class_name`, `extends`, doc comment, signals, enums, constants, exported fields, public fields, private fields, `@onready` fields, lifecycle callbacks, public then private methods. Follow existing file style for narrowly scoped edits.
- Type function arguments/return values (including `-> void`), exported fields and member variables; use typed collections where the pinned version supports them. Use `:=` only when the inferred type is clear; avoid Variant as a default. Check casts, nullable nodes and resource validity.
- Use `@export` Resources for tunable gameplay data, explicit signal connections and narrow node ownership. Avoid deep parent traversal, repeated `get_node`/resource loading per frame, uncontrolled autoload growth and hardcoded scene paths where a typed reference is clearer.
- Use `_physics_process(delta)` for fixed-step gameplay/physics, `_process(delta)` for presentation; preserve correct units, delta usage and seed policy. Disable processing when idle when helpful. Never rewrite physics/rendering already handled efficiently by Godot without evidence.
- `queue_free()` for deferred Node deletion; check object validity where lifetimes can change; do not mutate live scene tree from a background worker. Disconnect long-lived signal relationships when appropriate. Do not use timers or frame-order assumptions to conceal races.
- UI uses `tr("KEY")`, placeholders and the localization service. Verify all four catalogs and layout. Keep game state independent from localized strings.
- Test deterministic logic, state transitions, reset/restart, invalid inputs, boundary values and real scene integration. Use engine parser/import and smoke checks in addition to optional pinned gdtoolkit lint/format tools; do not suppress warnings globally.

### Example
```gdscript
class_name DamageCalculator
extends RefCounted

const MIN_DAMAGE: int = 0


func calculate_damage(base_damage: int, armor: int) -> int:
	return maxi(MIN_DAMAGE, base_damage - maxi(0, armor))
```

## C++ (project-owned GDExtension)
Use C++17 as a minimum for project-owned pure core code; use the standard required by the pinned godot-cpp release if higher. Do not impose flags that conflict with godot-cpp or the target SDK. Follow the checked-in `.clang-format` for our code, not vendored code.
- `snake_case` files/functions/variables, `PascalCase` types, `CONSTANT_CASE` constants, `enum class` with PascalCase enumerators; `_` prefix for internal helpers only (avoid reserved identifiers). Godot callbacks and binding methods retain exact API spelling. Braces for control flow; prefer `nullptr`, `const`, `constexpr`, scoped enums and explicit fixed-width types at serialized/native boundaries.
- `.hpp` interfaces and `.cpp` implementations; `#pragma once`, direct includes, standard headers, no `using namespace` in headers. `sky::core` for portable pure logic; adapter uses Godot bindings only at the boundary. Prefix registered class names with `Sky` to avoid collisions.
- RAII; value types and `std::unique_ptr` for C++ ownership; raw pointers/references are non-owning unless documented. Use `godot::Ref<T>` for reference-counted Godot objects; Node lifetime belongs to the scene tree. Use Godot creation/free conventions (`memnew`/`memdelete` only where appropriate); never delete Godot-owned objects with `delete`. Do not retain borrowed buffer pointers past call lifetime or across array mutation.
- Avoid unchecked indexing, signed/unsigned mixing, integer overflow, dangling references, allocation inside tight loops, gratuitous copies and exception propagation across GDExtension boundaries. Use explicit error/status contracts; do not assume exceptions or RTTI are enabled by the binding build.
- Default single-threaded. Worker code handles independent owned data; only documented thread-safe engine APIs off main thread. Join/cancel workers before reset/unload, synchronize shared state and publish scene changes on main thread.
- Compile with warnings enabled; treat new project-owned warnings as defects. For pure core run ASan/UBSan where supported. Use debugger/profiler and release-equivalent build for performance evidence. Do not enable `-ffast-math`, architecture-specific instructions or nondeterministic parallelism by default.
- Bind only the small, necessary public API through ClassDB, document null/empty/error behavior, ownership, limits, units and thread affinity. Use Godot-compatible types such as Packed arrays at boundary; avoid a script/native call per entity. Reuse buffers when safe; measure conversion and call overhead.

## Review and verification
Run `python tools/check_setup.py`, `python tools/check_localization.py`, and when changing native core `python tools/check_native_core.py`. Follow `tests/README.md` and `docs/NATIVE_BUILD.md` for engine imports, binding smoke, real exports, formatting and profiling. CI must never represent a pure C++ test as a Godot integration test. See `docs/HYBRID_GODOT.md` for migration gates and `docs/PERFORMANCE.md` for benchmark protocol.

References: [Godot GDScript style guide](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html), [GDExtension C++ example](https://docs.godotengine.org/en/stable/tutorials/scripting/cpp/gdextension_cpp_example.html), [thread-safe APIs](https://docs.godotengine.org/en/stable/tutorials/performance/thread_safe_apis.html). Recheck against the chosen engine version.

## Toolchain and build invariants (v1.3)
Use C++17, single precision, Godot 4.7 API with locked godot-cpp 10.0.1. Keep SCons authoritative; use exact versions in root lock. Do not statically reference optional native classes or narrow GDScript integers unchecked. Treat required-native, forced fallback and safe web as separate verification paths. Keep all user-facing text in existing PO catalogs; locale-specific fonts mandatory at release.
