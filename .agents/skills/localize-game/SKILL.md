---
name: localize-game
description: Maintain consistent English, Vietnamese, Simplified Chinese and Japanese localization for all player-facing game text.
---
Read docs/LOCALIZATION.md and localization/GLOSSARY.md. Use stable semantic keys and Godot gettext. Add or update the same keys in all four catalogs; preserve placeholders, context and complete phrases. Avoid baked-in text and do not concatenate translated fragments. Refresh UI live without resetting game state; use Localization autoload for saved preference. Verify CJK locale glyph variants, Vietnamese diacritics, text overflow and native-script language names. Run python tools/check_localization.py; run Godot/export smoke checks when available. Mark translations pending native review until reviewed. Do not invent historical terminology or claim fonts or runtime checks were verified when they were not.

Keep the four PO catalogs authoritative. Do not introduce parallel imported CSVs without approved migration. Verify bundled font licenses and glyph coverage for Latin/Vietnamese, SC and JP in actual browser exports; test clipping, wrapping and selector names.
