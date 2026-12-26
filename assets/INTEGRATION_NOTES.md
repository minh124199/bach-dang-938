# Bạch Đằng asset integration

Copied from `bach_dang_938_vertical_slice_v0.1` and `bach_dang_938_art_v0.3`.

- `art/processed_v02/`, `art/processed_v03/`, and `art/slice/` retain the paths expected by the vertical slice resources.
- `audio/` contains the prototype's four cues: swing, hit, block, and tide. The directory also keeps its existing README.
- The complete prototype project code and scene are in `archive/vertical_slice_v0.1/`; they are reference material and are not wired into the active bootstrap.
- Art package readme, manifest, preview, source sheets, and reference boards are in `archive/art_v0.3/`.
- Provenance and draft status are recorded in `ASSET_INVENTORY.csv`. Source packages did not document licensing terms, so confirm rights before release.
- The art and audio are not yet connected to the active game. The prototype HUD has its own inline four-language dictionary and is not part of this integration; active player-facing copy must use the project's four PO catalogs.

## Vertical slice v0.2

The complete v0.2 project is preserved at `archive/vertical_slice_v0.2/`, including its own assets, scripts, scene, generator and documentation. New assets absent from the main asset tree were also copied into `assets/`. Seven `processed_v03/characters/ngo_quyen/jump/` frames differ from the existing v0.3 art package; both versions are retained in their respective locations. The archive is a standalone prototype, not integrated into the bootstrap. Its inline translations, input handling and scene architecture require adaptation to project conventions before activation. See its `docs/UPGRADE_V02.md` for outstanding playtesting and historical review. Asset authorship and license terms remain unverified; extend `docs/ASSET_LICENSING.md` when evidence is available.
