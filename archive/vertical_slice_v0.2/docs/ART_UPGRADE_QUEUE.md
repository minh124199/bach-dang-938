# Art upgrade queue

## Integrated in this build
- Opening: new standalone 1672×941 illustration replaces the tiny composite-derived opening crop; no baked-in text. Intro title and subtitles drawn by the game.
- HUD: custom modular, scalable drawn panels, bars and labels replace tiny baked composite UI. Four draft languages use separate text.
- Ground: original print grain sampled and horizontally mirrored into a 512×271 strip; the horizontal sand join is exact by construction. Other parallax strips still need seam validation.
- Jump: frames re-anchored on the same foot baseline; actual jump height applied by code. This is a processing improvement, not new character artwork.
- Crates: existing low-resolution debris crop used for the destroyed state; replace when available.

## Highest priority next replacements
1. Enemy swordsman/spearman/shield bearer/boss: dedicated sheets for each, consistent costume, colors, scale and weapon silhouette. Replace files in `processed_v03/characters/nam_han/<kind>/` and update SpriteFrames as necessary. Prioritize attack telegraph, recovery and readable hit states.
2. Tide: clean repeating water surface and independent wooden stake foreground; eliminate bright alpha fringes and tile seams. Preserve the current sprite slots for intact/damaged/burning ships, high water and exposed stakes.
3. Hero: clean swordless reaction poses, separate weapon trails, refine light/heavy timing; special attack and victory poses remain missing from this build.
4. High-res story illustrations for strategy, fleet arrival, battle and victory. Add as standalone text-free textures, with localized subtitles. Current build uses one standalone opening and a text ending.
5. Historical review: costumes and symbols, place names and story beats; no generated concept sheet is evidence of accuracy.

Acceptance: transparent source where appropriate, no neighboring frame contamination, stable anchor and scale, no clipping, check on light/dark backgrounds, validate at intended on-screen size and then in engine.
