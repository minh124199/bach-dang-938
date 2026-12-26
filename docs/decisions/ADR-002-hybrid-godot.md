# ADR-002 — Hybrid GDScript and C++
Status: ACCEPTED language choice (user, 24 Dec 2026); implementation/toolchain details proposed.
Context: game needs quick iteration and potential native performance optimizations.
Decision: GDScript primary for scene/gameplay/UI; C++ via godot-cpp GDExtension for justified algorithms; engine built-ins first. Isolate portable native core and thin adapter; preserve optional GDScript fallback. No custom engine module initially.
Alternatives: GDScript-only (lower complexity but less native algorithm flexibility); custom engine module (higher build/export burden); indiscriminate native port (unmeasured complexity). GDExtension approach selected as project convention, not yet runtime validated.
Consequences: pin ABI/toolchain, test parity and platform exports; no active native dependency before SETUP-CPP-001. See docs/HYBRID_GODOT.md and docs/CODING_CONVENTIONS.md.
