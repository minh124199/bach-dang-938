from pathlib import Path
import re, sys, wave
root = Path(__file__).resolve().parents[1]
missing = []
for path in list(root.rglob('*.tres')) + list(root.rglob('*.tscn')) + list(root.rglob('*.gd')) + [root/'project.godot']:
    for ref in re.findall(r'"res://([^"\n]+)"', path.read_text(encoding='utf-8')):
        if not (root/ref).exists():
            missing.append((str(path.relative_to(root)), ref))
for name in ['swing', 'hit', 'block', 'tide']:
    with wave.open(str(root/'assets/audio'/f'{name}.wav')) as f:
        assert f.getnframes() > 0
for version in ['processed_v02', 'processed_v03']:
    assert (root/'assets/art'/version/'resources/ngo_quyen.tres').exists()
for name in ['opening', 'sand', 'crate_debris']:
    assert (root/'assets/art/slice'/f'{name}.png').exists()
if missing:
    print('MISSING:', missing);sys.exit(1)
print('STATIC RESOURCE PATHS AND AUDIO HEADERS: PASS')
