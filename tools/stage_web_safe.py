"""Stage a clean, native-free Web Safe project into a NEW directory; no export/install."""
import argparse, shutil
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('destination',type=Path)
a=p.parse_args(); out=a.destination.resolve()
if out.exists(): p.error('Destination must not exist; no overwrite.')
if out.is_relative_to(ROOT): p.error('Stage outside the repository to prevent recursive copies.')
# Explicit runtime tree allowlist. Reject native descriptors and binaries anywhere in staged content.
out.mkdir(parents=True)
for name in ['project.godot','export_presets.cfg']:
    shutil.copy2(ROOT/name,out/name)
for name in ['scripts','scenes','assets','localization']:
    shutil.copytree(ROOT/name,out/name,ignore=shutil.ignore_patterns('*.gdextension','*.gdextension.*','*.dll','*.so','*.dylib','*.wasm','.godot','__pycache__'))
(out/'dist/web').mkdir(parents=True)
print(f'Staged at {out}; run Godot import and Web Safe export with matching official templates. Verify browser and fonts; no runtime checks run.')
