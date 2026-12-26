# Vertical slice v0.2 — implementation and remaining work

## Artwork
Eight new swordsman poses were extracted from a 1774×887 RGBA source. All output frames have 512×512 canvases, fixed scale, approximate foot anchor (256,448). The actual standing subject is about 310 pixels tall, not 512 pixels of painted detail. Idle (1), movement (2), warning (1), strike/recovery (2), hurt (1), defeat (1). These are higher-detail keyframes, not a complete smooth animation set. Source retained in assets/art/upgrade_v04. No new high-resolution boss/spearman/shield animations: generated overview boards were rejected. Boss windup and sweep reuse v0.3 poses, with adjusted timing; the two attacks are mechanically distinct but not fully redrawn. Replace those sequences next, preserving anchor and resource paths.

## Combat design targets (not measured)
- 200 ms action buffer, 120 ms light and 300 ms heavy hit onset; 3-step light chain uses the same artwork with a higher-damage third hit.
- Light/heavy hit-stop 45/85 ms; parry 100 ms; brief screen shake and chain count. Late recovery dodge cancel. Existing range tests and guard logic remain.
- Boss alternates short strike and wider sweep, with telegraphs and punishable recovery. Faster windup and cooldown below half health. Balance, accessibility, and actual attack-to-pose synchronization need playtesting.
- Existing core combat is GDScript. Do not introduce C++ until profiling identifies a bottleneck.

## Narrative and historical sources
Five story screens before/between gameplay and a 939 legacy line at victory. Opening art is full resolution; the other illustrations are reused draft panel crops. No new claims of historical accuracy for clothing or flags. The final duel, signal timing, and combat mechanics are fictional. Do not portray the duel as a documented event. Draft text is separate from imagery and available in EN/VI/ZH/JA; native review needed.

- Vietnam National Authority of Tourism, “Ngo Dynasty (939–965)”: https://vietnamtourism.vn/en/index.php/about/items/1942 — Dương Đình Nghệ's death, the 938 battle, and 939 kingship and Cổ Loa.
- National Archives of Vietnam, “Ngô Quyền và trận thủy chiến trên sông Bạch Đằng qua tài liệu Mộc bản triều Nguyễn”: https://luutru.gov.vn/cong-bo-gioi-thieu-tai-lieu/ngo-quyen-va-tran-thuy-chien-tren-song-bach-dang-qua-tai-lieu-moc-ban-trieu-nguyen.htm — later chronicle account of submerged iron-tipped stakes and tide.
- Bruce A. Elleman, *The Making of the Modern Chinese Navy*, chapter 1 (Cambridge University Press, 2019): https://www.cambridge.org/core/books/abs/making-of-the-modern-chinese-navy/battle-of-bach-dang-river-938/CBD819494FA0D219D2F3597DA336F0F4 — overview of the battle.

## Audio
Four original synthesized pentatonic-style loops (intro, battle, boss, victory) using plucked-tone and drum-like synthesis, not authentic traditional instrument recordings. 8 new original synthesized cues plus 4 existing cues. Game selects music by phase; overlapping sound playback uses 5 voices. F2 toggles music mute and suppresses new SFX (existing ones finish). Python generator included for the new audio; NumPy required only to regenerate, not to play.

## Controller
Standard Godot joypad mapping; Xbox-style glyph text, not device-specific icons. Left stick/D-pad movement; X light; Y heavy; A jump; B dodge; LB guard; RB signal; Start advance/pause/resume/retry; Back cycle locale. 0.22 dead zone; auto-switch hints on keyboard/gamepad input. Keyboard remains supported. Test real Xbox/PlayStation controllers on Mac; mapping is not verified and no controller remapping screen is included.

## Acceptance tests (pending Godot runtime)
1. Import, run smoke script; no parser errors or missing resources.
2. Advance all 3 opening screens with Enter and Start; verify both interludes and victory/retry.
3. Test light/heavy, buffered chain, third-hit damage, dodge cancel, guard/parry and tide signal. Verify no unexpected input loss during hit-stop; no permanent freeze.
4. Test two boss patterns, half-health change, recovery and victory. Check warning area vs hit detection.
5. Verify gamepad movement, dead zone, each button, device switching, pause/retry and disconnect/reconnect.
6. Listen to phase transitions, loop seams and SFX mix; adjust levels and check mute.
7. Check four locales and font coverage, art anchors, animation timing and screen shake comfort.

Static file validation is not gameplay QA. Godot was unavailable in the build environment. No performance, input-latency or FPS claims are made.
