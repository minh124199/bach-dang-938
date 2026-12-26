# Asset rights and licensing record

Status: **unresolved**. This record documents available evidence; it does not grant a license or establish ownership. Confirm rights before distributing the game, publishing this repository, or distributing the archived reference material.

| Material | Source and evidence | Terms and outstanding evidence |
| --- | --- | --- |
| `assets/art/processed_v02/` and `assets/art/slice/` | Imported from `bach_dang_938_vertical_slice_v0.1`; see `archive/vertical_slice_v0.1/README.md`. | Creator, source material, generation tools (if any), and license are not documented in the package. Identify each underlying source and retain permission or applicable terms. |
| `assets/art/processed_v03/` | Imported from `bach_dang_938_art_v0.3`; `archive/art_v0.3/asset_manifest.json` maps exported images to source sheets and crop details. | Source sheets and processed images have no stated license. Identify their creator, any generation service and its applicable terms, and rights for underlying inputs. |
| `archive/art_v0.3/reference/`, `source_sheets/`, and `preview.png` | Supplied with the v0.3 art package. | Origin and permission to redistribute are not documented. Review separately from game assets. |
| `assets/audio/{swing,hit,block,tide}.wav` | The vertical slice README describes these as original synthesized cues. | Creator, synthesis tools, input samples, and permission to distribute are not documented. The README's description alone does not establish a license. |
| `archive/vertical_slice_v0.1/` code and documents | Imported from the vertical slice package. | Authorship and license are not stated. Confirm rights before redistribution or reuse. |
| Fonts and engine/dependencies | No font binaries were supplied with these packages. | Record exact versions, licenses and required notices when bundled; see `assets/ui/FONT_RELEASE.md`. |

## Evidence to collect

For each source or group, record the creator or rights holder, creation or acquisition date, source location, applicable license or written permission, permitted uses (including commercial use, modification and redistribution), attribution and notice requirements, and any restrictions. For generated material, also record the service and account, date, applicable terms and rights to any uploaded inputs. Keep copies of permission or terms and link them from the asset inventory; avoid storing private account information or secrets in the repository.

Once evidence is available, update `assets/ASSET_INVENTORY.csv` with the specific license or permission and its evidence location. Select a project license separately; no project-wide license is assigned by this record. Obtain legal advice if the rights or proposed release terms remain unclear.

The v0.2 slice in `archive/vertical_slice_v0.2/` also includes new artwork, sound effects, and four music loops. Its `docs/UPGRADE_V02.md` describes the audio as synthesized and includes a generator; creators, input rights, and permission to redistribute remain undocumented. Confirm the provenance and terms of these additions and their inputs before release.
