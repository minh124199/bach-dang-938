# Localization catalogs
Four native Godot gettext catalogs: `en.po`, `vi.po`, `zh_CN.po` (Simplified Chinese), `ja.po`. English is fallback. Language names are self-identifying and never translated. `scripts/localization.gd` resolves the OS locale on first launch and saves explicit selection in `user://settings.cfg`; unknown locales use English. All Chinese locale variants currently map to Simplified Chinese; Traditional Chinese is not included.

Add stable uppercase semantic keys to every catalog together. Avoid concatenated phrases; preserve placeholder types and use `tr()` for dynamic strings. Use gettext plural handling when count-based prose is needed. Starter translations are AI-drafted; native speakers must review before release. UI strings beyond bootstrap are catalog seeds, not implemented game features. No story dialogue has been localized yet.

Run `python tools/check_localization.py`. The engine needs a real desktop/export smoke test; system fallback fonts are only a prototype. See `docs/LOCALIZATION.md`.
