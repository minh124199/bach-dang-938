# Hybrid Godot architecture
Status: GDScript + C++ selected by user on 24 Dec 2026. GDExtension via godot-cpp is the implementation approach; candidate versions locked in v1.3; full commits, compiler/SDK details and export platforms still require verification.

## Responsibility and boundaries
GDScript owns scene composition, input, session state, combat orchestration, UI, localization, audio, animation and design iteration. Use the engine's existing native physics/navigation/rendering algorithms first. C++ owns measured CPU-bound algorithms that need native implementation: batched spatial queries, large simulations, procedural data generation, custom pathfinding or intensive numerical code. Do not port code simply because it is called each frame. C++ cannot fix GPU, I/O, draw-call or algorithmic bottlenecks automatically.

Call flow: scene/controller (.gd) → stable script-side service/facade → optional GDExtension adapter (Godot types, ClassDB) → portable C++ core (no Godot dependency). Return data, not hidden scene state. The GDScript layer owns the game lifecycle. Prefer coarse batch calls using packed arrays, avoid per-object calls and repeated conversion, and keep data ownership explicit. Provide script fallback for optional native paths, with the same observable results. A critical native-only path instead fails a release gate if its binary is absent; never silently lose required behavior.

## Migration gates
1. Implement a correct GDScript reference or engine-native approach first unless a known requirement justifies native code from the start. Define inputs, outputs, invariants, deterministic seed and error behavior.
2. Reproduce a representative workload, profile on actual target hardware and identify CPU hotspot. Establish baseline frame time, p95/p99, memory and workload. Optimize algorithm, allocation and engine API usage first.
3. Create an ADR/contract recording rationale, target benefit, export impact and ownership. Human approves native dependency and platform scope. Freeze API, then assign core/adapter/script work; shared contracts and registration/build edits have one owner.
4. Implement portable C++ core and unit tests; bind minimal interface; test parity with script reference on fixed fixtures, empty/invalid/large inputs and reset. Verify compiled class registration and call path in Godot. Use `ClassDB.class_exists`/`instantiate` or a verified facade for optional paths; do not reference missing native classes as static script types.
5. Benchmark full call path including marshaling, actual frame time and memory. Compare equivalent builds, workload and output. Keep native route only if agreed improvement outweighs build, export, debugging and maintenance cost. Retain fallback or revert if not justified.
6. Build/package compatible binaries for each required platform, architecture and export configuration; smoke-test each real export. No claim of web support until tested with the pinned toolchain and hosting setup.

## Repository ownership
`scripts/` GDScript and facade; `scenes/` and `assets/` content; `native/core/` portable algorithms; `native/bridge/` optional binding adapter; `native/tests/` portable unit tests; `native/godot-cpp/` future pinned dependency; `native/bin/` generated binaries. Keep a single owner of native API changes. Do not attach generated binding code or entire vendored SDK as agent context. Use exact engine headers and public docs on demand.

The sample `count_at_least` is a portable demonstration and test fixture, not a measured game hotspot. Its optional bridge is NOT activated in project.godot; the bootstrap and four locale catalogs remain independent of native code. See [build setup](NATIVE_BUILD.md), [conventions](CODING_CONVENTIONS.md), and [performance](PERFORMANCE.md).

## v1.3 update
The native sample can now be built using `native/SConstruct` and explicitly activated after both host binaries exist. See [native build](NATIVE_BUILD.md) and [web safe export](WEB_EXPORT.md). Native path must pass required-native smoke; fallback is tested separately and no static native class is referenced. Candidate Godot 4.7.2 and godot-cpp 10.0.1 API 4.7 are in the root lock. No runtime integration has yet passed.
