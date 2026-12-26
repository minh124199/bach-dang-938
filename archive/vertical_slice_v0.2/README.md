# Bạch Đằng 938 — Vertical Slice v0.2

A self-contained Godot 4.x project targeting desktop, using GDScript and the Compatibility renderer. This is a first implementation intended for testing, not a confirmed engine-tested build. All art needed by the scene is included. No dependency downloads, C++ compiler, or external art pack needed for this first slice.

## Run on Mac
1. Extract the ZIP. Open Godot 4.x, choose Import, select this folder's `project.godot`, and open the project.
2. Run with F6 (from `scenes/arena.tscn`) or F5 (main scene). Use Enter on the opening screen.
3. If the operating system intercepts function keys, use Fn+F1 to change language or the editor's Run button.

## Controls
| Key | Action |
|---|---|
| WASD or arrows | Move in two dimensions |
| J | Light sword attack |
| K | Heavy attack (better against shields) |
| L (hold) | Guard; press shortly before impact for a parry |
| Shift | Dodge (brief invulnerability) |
| Space | Jump |
| E | Signal tide near the flag when ready |
| F1 | Cycle English, Vietnamese, Simplified Chinese and Japanese |
| Esc | Pause / resume |
| R | Restart |
| Enter | Start / retry |

## Playable sequence (designed)
- Opening story panel introduces the river defense; Enter starts play.
- Clear the first swordsman and spearman; the eastern boundary opens.
- Move right to the second encounter. Wait six in-game seconds until the signal becomes available; approach the flag at the river edge and press E. The water moves, the stakes appear and ships change state. The signal damages enemies more near the river edge.
- Clear the remaining soldiers after the signal; the boss appears and the hero recovers some health.
- Defeat the boss to reach the victory screen. On death, Enter or R restarts.
- Crates break when struck and restore a small amount of health.

The combat, signal action and individual encounters are fictional gameplay abstractions. The intro and ending convey the historical significance of the battle, not a documentary reconstruction. All costume, heraldry, translated copy and narrative details require editorial/historical review.

## Architecture
- `scenes/arena.tscn`: single entry point.
- `scripts/arena.gd`: scene composition, input, movement, AI, combat, phase/tide progression, sound, camera, reset.
- `scripts/fighter.gd`: animation, HP, action timing, damage, shadow, enemy warning.
- `scripts/hud.gd`: drawn UI, game-state overlays, four-language draft dictionary; OS fonts are requested at runtime, no fonts are bundled.
- `assets/art/processed_v02`: hero movement and combat animations, parallax layers, props and effects.
- `assets/art/processed_v03`: additional hero moves and enemy/boss animation resources. Jump poses were re-anchored in this copy to avoid applying jump height twice.
- `assets/art/slice`: standalone opening illustration, horizontally mirrored sand texture and draft crate debris.
- `assets/audio`: four short original synthesized cues, no music or voice acting.

## Art replacement contract
Keep the filenames in `assets/art/processed_v02`, `processed_v03`, and `slice` stable. Animation files retain a 512×512 canvas and the approximate feet anchor (256,448). Actor size is configured in `_spawn` and `reset_game`; do not change animation dimensions without adjusting scale/anchor. For new frame counts edit the relevant `.tres` SpriteFrames resource and retune action timings in `arena.gd`. Do not overwrite original v0.2/v0.3 Drive archives. For text-free UI, adjust the draw functions in `hud.gd`; translation strings are separate from artwork.

## Validation
`python3 tests/validate_assets.py` checks literal resource paths and WAV headers. `tests/smoke.gd` is supplied to test the core phase/combat path once Godot is installed. On Mac, run from the project directory (adjust app path if needed):

```sh
/Applications/Godot.app/Contents/MacOS/Godot --headless --path . --editor --import
/Applications/Godot.app/Contents/MacOS/Godot --headless --path . --script res://tests/smoke.gd
```

The Python static checks were run; the engine and smoke test have NOT been run here. Use the first Godot import to detect parser/import errors; then run the smoke test and test keyboard combat interactively. Four language translations are drafts; verify glyph coverage on your Mac. There is no C++/GDExtension module, controller/touch support, native executable export, music, save system, or full campaign. Art still contains provisional animation frames and some parallax strips may show seams. Collision uses bounded belt-scroll positions and range tests, not physics hitbox nodes. The combat difficulty, balance, animation timings and actual frame rate are untested.

## v0.2 upgrade (supersedes v0.1 limitations above)
See `docs/UPGRADE_V02.md` for the actual changes, historical sources, gamepad mapping and playtest checklist. Enter/Start advances three opening screens and two in-game interludes. Standard gamepad: left stick/D-pad move, X light, Y heavy, A jump, B dodge, LB guard, RB tide, Start pause/resume/continue/retry, Back language. F2 mute. The project includes new swordsman keyframes, boss timing and two patterns, combat buffering/hit-stop/chaining, expanded localized story, four synthesized music loops and eight extra sound effects. The new boss art and remaining high-resolution enemies are not yet completed; controller/runtime testing remains pending. `python3 tests/validate_assets.py` now requires Pillow to inspect the PNGs.
