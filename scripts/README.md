# Gameplay scripts
No gameplay implementation exists in this kit. Create scoped GDScript or approved C# modules after concept, engine and contracts are accepted. Keep pure logic testable and state lifecycle explicit.

## Localization starter
`localization.gd` provides the autoload language preference service and `bootstrap.gd` connects the starter screen to its four-language selector. These are UI infrastructure only; the complete game is not implemented.

`native_metrics.gd` demonstrates an optional native facade with a GDScript fallback. It is not used by the bootstrap. See `docs/HYBRID_GODOT.md`.
