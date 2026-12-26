"""Dependency-free static check for starter PO catalogs, keys and placeholders."""
from pathlib import Path
import ast
import re
import sys
ROOT = Path(__file__).resolve().parents[1]
LOCALES = ("en", "vi", "zh_CN", "ja")
def parse(path):
    items = {}; key = None; value = None; field = None
    def flush():
        if key is not None:
            if key in items: raise ValueError(f"duplicate msgid {key}")
            if value is None: raise ValueError(f"missing msgstr for {key}")
            items[key] = value
    for raw in path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#"): continue
        if line.startswith('msgid '):
            flush(); key = ast.literal_eval(line[6:]); value = None; field = 'id'
        elif line.startswith('msgstr '):
            value = ast.literal_eval(line[7:]); field = 'str'
        elif line.startswith('"'):
            if field == 'id': key += ast.literal_eval(line)
            elif field == 'str': value += ast.literal_eval(line)
            else: raise ValueError('orphan PO continuation')
        else: raise ValueError(f'unsupported starter PO syntax: {line}')
    flush(); return items
try:
    catalogs = {locale:parse(ROOT / 'localization' / f'{locale}.po') for locale in LOCALES}
    en = catalogs['en']; keys = set(en) - {''}; assert keys, 'empty catalog'
    settings = (ROOT/'project.godot').read_text(encoding='utf-8')
    for lc, data in catalogs.items():
        assert f'Language: {lc}\n' in data.get('', ''), f'{lc}: wrong PO language header'
        assert f'res://localization/{lc}.po' in settings, f'{lc}: not registered'
        assert set(data) - {''} == keys, f'{lc}: key mismatch'
        for key in keys:
            assert data[key].strip(), f'{lc}: empty {key}'
            assert re.findall(r'%(?:%|s|d|f)', en[key]) == re.findall(r'%(?:%|s|d|f)', data[key]), f'{lc}: placeholders differ in {key}'
    script = (ROOT/'scripts/bootstrap.gd').read_text(encoding='utf-8')
    scene = (ROOT/'scenes/bootstrap.tscn').read_text(encoding='utf-8')
    used = set(re.findall(r'"([A-Z][A-Z_]+)"', script + '\n' + scene))
    assert used <= keys, f'unknown UI keys {used - keys}'
    assert 'Localization="*res://scripts/localization.gd"' in settings
    print(f'PASS: {len(LOCALES)} locales × {len(keys)} matching non-empty keys; registrations, placeholders, bootstrap references. Static only.')
except (AssertionError, ValueError, OSError, SyntaxError) as err:
    print(f'FAIL: {err}');sys.exit(1)
