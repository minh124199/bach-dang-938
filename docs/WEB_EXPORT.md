# Judge-friendly Web Safe export
Recommended distribution baseline, not a rule requiring a browser submission. Keep a tested desktop booth build too. Compatibility renderer, standard matching Godot 4.7.2 export templates, no threads, no native extensions. Use a new staging directory so native descriptors, SDK, build outputs and stale `.godot` cache cannot leak in.

```
python tools/stage_web_safe.py ../sky-web-safe
godot --headless --path ../sky-web-safe --editor --import
godot --headless --path ../sky-web-safe --export-release "Web Safe" dist/web/index.html
```
Commands/preset are untested with actual engine. Open project export UI and confirm extensions and threading are off. Ensure bundled approved licensed fonts cover Latin/Vietnamese, Simplified Chinese and Japanese; system fonts are not sufficient on web. Host the `dist/web` output via HTTPS (localhost for development) and test Chromium + Firefox, audio unlock, persistence, menu text, reset, input and loading. Verify no missing classes, glyphs, clipping, errors or native binary dependencies. Do not publish until these gates pass.

Native web experiment: separate worktree, confirm the pinned Godot 4.7.2 Emscripten requirements (research suggests 6.0.13 based on 4.8 documentation; do not assume ABI match), lock emsdk full commit, build matching custom `dlink_enabled=yes` templates, wasm32 library, extensions_support=true, initially no threads. If threads are necessary, test COOP/COEP and cross-origin isolation on final host. Do not block safe delivery on this experiment. See [Godot web docs](https://docs.godotengine.org/en/latest/tutorials/export/exporting_for_web.html) and [compiling for web](https://docs.godotengine.org/en/4.8/engine_details/development/compiling/compiling_for_web.html).
