"""Static lock consistency; optional installed-version check (Python 3.11+)."""
import argparse, importlib.metadata, re, subprocess, sys, tomllib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
lock=tomllib.loads((ROOT/'toolchain.lock.toml').read_text())
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--installed',action='store_true')
parser.add_argument('--godot',default='godot')
args=parser.parse_args()
assert lock['godot']['version']==lock['godot']['export_templates']=='4.7.2-stable'
assert lock['godot_cpp']['api_version']=='4.7' and lock['godot']['precision']=='single'
assert lock['cpp']['standard']==17
assert (ROOT/'toolchain/requirements-build.txt').read_text().strip()=='scons=='+lock['scons']['version']
assert 'compatibility_minimum = "4.7"' in (ROOT/'native/sky_native.gdextension.example').read_text()
assert '"api_version": "4.7"' in (ROOT/'native/SConstruct').read_text()
assert 'PackedStringArray("4.7", "GL Compatibility")' in (ROOT/'project.godot').read_text()
assert 'renderer/rendering_method="gl_compatibility"' in (ROOT/'project.godot').read_text()
assert 'variant/extensions_support=false' in (ROOT/'export_presets.cfg').read_text()
assert 'variant/thread_support=false' in (ROOT/'export_presets.cfg').read_text()
print('PASS: research-derived lock/config consistency (not compatibility verification).')
if args.installed:
    assert sys.version.split()[0]==lock['python']['version'], 'Python version mismatch'
    assert importlib.metadata.version('scons')==lock['scons']['version'], 'SCons version mismatch'
    v=subprocess.check_output([args.godot,'--version'],text=True).strip()
    assert v.startswith('4.7.2.stable.') and lock['godot']['commit_prefix'] in v, f'Unexpected Godot build: {v}'
    print('PASS: installed Python, SCons and reported Godot version; still verify template/hash/SDK/ABI.')
