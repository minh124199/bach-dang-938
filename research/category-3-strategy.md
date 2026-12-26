# Category 3 Strategy: A Booth-First Game Designed to Stand Out

## Decision summary and assumptions

With roughly 20 calendar days remaining before the January 12, 2027, 11:00 a.m. PST submission deadline, I would **not** build another aim trainer, click-the-target reflex game, endless dodger, or precision stacker. Those mechanics are already heavily represented among visible Category 3 submissions, including *Cloud9 Flick Shot*, *SkyPulse C9*, *CloudStrike Arcade*, *Sky Scout Relay*, *Sky Stack*, *Skyline Stack*, *Sky Stackers*, and *Cloud Dash: Sky Relay*. That does not make those projects bad, but it makes differentiation on the equally weighted **Quality of the Idea** criterion harder. My recommendation is to build **Skywire Relay**, a short cooperative/asymmetric “booth switchboard” game in which two players jointly route a stream of airborne signals through a storm. It should also have a one-player mode so judges can evaluate it alone. The key differentiator is that the game is not mainly about clicking faster: it is about **communication, synchronization, readable tension, and social booth engagement**. That makes the activity itself a small event rather than merely a score challenge.

Assumptions for the rest of this report: you are a solo developer; you can dedicate most of the next ~20 days to the project; you are more comfortable shipping a browser game than a large native 3D game; you can use WebStorm or Rider plus Junie; and the primary objective is Category 3, with the AI workflow bonus as a secondary target. I am not assigning any probability of winning because there is no defensible way to estimate one from public information.

The official rules require Category 3 to be a mini-game playable at a Cloud9 booth or event. Rider is recommended, but any qualifying JetBrains tool is acceptable; GRID data is optional. The five Stage Two judging criteria—**Technological Implementation, Design, Potential Impact, Quality of the Idea, and Presentation—are equally weighted**. The winner receives $6,000, the runner-up receives $2,000, and an eligible project can additionally win the $1,000 Best AI-Powered Workflow Story prize. ## What the previous winner and current field reveal

The strongest evidence for what Cloud9 and JetBrains actually value is the previous edition. The 2025 event-game winner, **Junie’s Arcade**, was not a bare mechanics prototype. It bundled three short games, progressive difficulty, normalized tournament scoring, a leaderboard, achievement cards, QR sharing, event-oriented session management, and a documented JetBrains/Junie development workflow. JetBrains later reported that the winning event game was deployed at its GDC booth, where hundreds of attendees played it and many replayed it to improve their scores; attendees also competed against Cloud9 pros Zellsis and V1c. That post-event evidence matters more than guessing what a “fun mini-game” means. The product ultimately had to work as a **live activation**: strangers approach, immediately understand it, play quickly, compare scores, and make the booth more interesting to other people. The previous winner’s strength was therefore not only its three game mechanics; it offered an entire fan-engagement loop. The current field has already internalized that lesson. *Skyline Stack*, for example, explicitly designs for three audiences—player, crowd, and booth staff—and includes an attract mode, giant spectator-readable UI, 60-second rounds, offline event leaderboards, kiosk behavior, wake-lock, an operator panel, automatic resets, deterministic seeds, and extensive automated tests. *Isolate* goes further with a second-screen leaderboard, practice mode, controller support, reduced-motion accessibility, offline operation, staff controls, soak testing and a full attract → play → score → initials → leaderboard → reset loop. Several visible competitors also have substantial technical depth rather than being simple hackathon toys. *Jetloom 9* uses deterministic physics, exhaustive state-space search, Java/Kotlin tooling, browser verification, QR replays and accessibility testing. *SCOUTED* includes booth administration and soak testing, while *Orbit Again* brings spectators into gameplay through crowd buttons. This changes the strategic target. **“Playable and polished” is now table stakes.** To compete near the top, a project should plausibly demonstrate four layers at once: an instantly understandable game; a booth experience for players and spectators; evidence of production reliability; and a technically credible JetBrains workflow. That conclusion is an inference from the published judging rubric, the previous winner and the visible 2026 submissions. The crowded zones I would avoid are therefore:

| Current pattern | Examples visible in Category 3 | Strategic implication |
|---|---|---|
| Aim / reaction targets | Flick Shot, SkyPulse, CloudStrike | Harder to appear novel unless the mechanic changes fundamentally. |
| Precision stacking | Sky Stack, Skyline Stack, Sky Stackers | Extremely readable booth mechanic, but already crowded. |
| Dodge / collect | Sky Scout Relay, Cloud Dash | Easy to implement, but less differentiated. |
| Tactical/reflex skill tests | SCOUTED, Isolate, Callout Rush | More distinctive, but several sophisticated examples already exist. |
| Sky/rocket spectacle | MindDiorama, Skyline Ops | Visually impressive field; competing through raw 3D scope is risky for one developer. |

The safest opportunity is therefore **social interaction**: something that is entertaining partly because two strangers or friends must coordinate. The past winner included tournament/community mechanics, while several current entries concentrate on solo mechanical performance. That leaves more conceptual room for a genuinely booth-native cooperative game. This is a competitive-landscape inference rather than an exhaustive census of every submitted project.

## Ten feasible concepts and comparative scorecard

Scores below are my design assessment on a 1–5 scale, **not official judge scores or predicted results**. “Tech / Design / Impact / Idea / Present.” correspond directly to the five official equally weighted criteria. Risk is reversed: **5 = low implementation risk**, 1 = high risk.

| Concept | Core mechanic | Tech | Design | Impact | Idea | Present. | Fun | Spectator | Replay | Access. | Offline | Risk |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **Skywire Relay** | Two players coordinate switches to route signals through storm gates | 5 | 5 | 5 | **5** | 5 | 5 | **5** | 5 | 4 | 5 | 4 |
| **Cloud Control** | 60-sec air-traffic puzzle: route nine aircraft through changing corridors | 5 | 5 | 4 | 5 | 5 | 4 | 5 | 5 | 4 | 5 | 3 |
| **Signal Jam** | Identify corrupted patterns in a rapidly changing network | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 5 | 5 | 5 | 5 |
| **Nine Second Coach** | Predict the safest play from a stylized abstract arena before time expires | 5 | 4 | 4 | 5 | 4 | 4 | 3 | 5 | 4 | 5 | 3 |
| **Storm Orchestra** | Keep a procedural beat alive by assigning storm pulses to instruments | 4 | 5 | 4 | 5 | 5 | 5 | 5 | 4 | 4 | 5 | 3 |
| **Skyline Dispatch** | Draw routes to deliver parcels while avoiding intersecting traffic | 4 | 5 | 4 | 4 | 5 | 4 | 5 | 5 | 5 | 5 | 4 |
| **Cloud Chef: Compile Rush** | Assemble fictional “code recipes” from visual tokens under time pressure | 4 | 5 | 4 | 4 | 5 | 4 | 4 | 5 | 5 | 5 | 5 |
| **Echo Nine** | Hear/see short signal patterns and reproduce them cooperatively | 4 | 4 | 4 | 4 | 5 | 4 | 4 | 5 | 5 | 5 | 5 |
| **Storm Salvage** | One player scans, one extracts valuable objects before a storm closes | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 4 | 5 | 3 |
| **Crowd Forecast** | Player predicts which of nine lanes will survive an evolving storm simulation | 5 | 4 | 4 | 5 | 5 | 4 | 5 | 5 | 5 | 5 | 4 |

A few are particularly attractive. **Cloud Control** would be beautiful on a large display and offers excellent spectator readability, but balance and pathfinding create schedule risk. **Storm Orchestra** could be extremely memorable and creates natural spectacle, but rhythm calibration and audio latency across booth hardware add risk. **Storm Salvage** offers asymmetric co-op depth but requires more UI teaching.

**Skywire Relay** wins the shortlist because its uniqueness comes from a social mechanic rather than expensive content. You can make it visually dramatic without creating hundreds of assets, and its core can be implemented and validated quickly enough to spend the final week on the dimensions judges will actually see: polish, booth reliability, testing, video and workflow evidence.

## Recommended concept: Skywire Relay

### The one-sentence pitch

**Skywire Relay is a 60-second cooperative booth game where two players operate a storm-battered airborne communications network, calling out and switching routes together to keep the signal alive and build the longest synchronized combo.**

The problem/impact argument is specific: many booth games put one person at the controller while everyone else watches; Skywire Relay turns each session into a **small social interaction**, lets two visitors participate simultaneously, and gives spectators a readable shared challenge. This aligns well with the rubric’s requirement to make a credible case for a real audience rather than simply demonstrating technology. ### Exact gameplay

The screen contains a central animated “Skywire” traveling left-to-right through a sequence of gates. Every gate has **two properties**, such as altitude and signal frequency.

Player A is the **Pilot**. They have two large controls:

`LOW ↕ HIGH`

Player B is the **Engineer**. They have:

`CYAN ↔ MAGENTA`

A gate might visibly show:

**HIGH + CYAN**

Both players must set their state correctly before the signal reaches the gate.

The first ten seconds use obvious combinations. Then the game begins introducing modifiers:

**Crosswind:** Pilot controls temporarily invert.

**Static Burst:** Engineer sees the required frequency before the Pilot does.

**Blind Cloud:** requirement appears on Player A’s side only, forcing them to call it out.

**Echo Gate:** repeat the previous configuration.

**Split Gate:** two valid combinations appear, so the pair must decide rapidly which one to take.

**Overdrive:** three gates arrive quickly; a successful sequence produces a huge audiovisual combo payoff.

The crucial design choice is that the **information itself becomes asymmetric**, not merely the controls. At easy difficulty both players see everything. At higher combos, one player gets information the other needs. Communication therefore naturally emerges from the game instead of being imposed by instructions.

Solo mode maps all four actions to WASD or arrows and is available from the attract screen as **Solo Test Flight**. This matters because Devpost judges may test the project alone, and the rules explicitly say judges may choose not to test it at all and may rely only on the description, screenshots and video. ### Scoring and progression

A gate cleared correctly gives **100 points**.

Speed bonus: up to **+40** depending on how early both states were correct.

Synchronized bonus: **+50** when Pilot and Engineer make their final required change within approximately 250 ms of one another.

Combo multiplier begins at ×1 and rises to ×5.

A mistake does not instantly end the run. Instead it breaks the combo and removes one of three **Signal Integrity** segments. This is important for a public booth: a newcomer should not lose after five seconds.

Three damaged gates trigger a short “Emergency Restore” sequence rather than an abrupt failure. Completing it restores one segment but costs time. That produces comeback moments spectators can understand.

At roughly 15, 30 and 45 seconds, the background rises through distinct atmospheric layers. At 50 seconds the game enters **Cloud Nine Overdrive**, with larger text, intensified procedural audio and rapid alternating gates. The run ends exactly at 60 seconds.

The results screen should emphasize more than total score:

**18,420 — SKYLINK ELITE**

34 / 38 gates  
Longest sync streak: 12  
Team synchronization: 87%  
Fastest call: 312 ms  
Top 8 today: #3

That creates multiple reasons to replay: improve raw score, synchronization, longest streak or leaderboard position.

### Booth flow

The entire loop should be:

**Attract → “Grab a partner” / Solo → 5-second visual tutorial → 3-2-1 → 60-second run → result celebration → initials → leaderboard → automatic reset.**

The attract screen should run an autonomous demonstration rather than show static instructions. Large animated hands labelled **PILOT** and **ENGINEER** change controls before a sample gate reaches the center. Someone walking past should understand the mechanic without reading a paragraph.

Previous strong entries explicitly treat booth staff, spectators and players as separate user groups, with attract screens, kiosk resets and offline leaderboards. Skywire Relay should adopt that production thinking while using an original mechanic.

For spectators, the primary gate requirement, current combo and Signal Integrity should be readable from several meters away. Avoid small HUD telemetry during gameplay. Put detailed stats only on the result screen.

For booth staff, provide an inconspicuous operator shortcut with:

event name  
45 / 60 / 75-second session option  
volume  
clear daily scores  
export CSV  
reset game  
demo mode  
input diagnostics  
second-screen leaderboard URL

None of those features is individually novel—current strong competitors already use booth/operator tooling—but their presence makes the product convincingly deployable. ### Art direction

Do not imitate Riot environments, champions, UI or ability iconography. The rules specifically require original names, artwork, assets and presentation when projects draw inspiration from Riot titles. Use an **original retro-futurist atmospheric-control aesthetic**:

dark midnight-to-sky gradients  
thin luminous flight paths  
large geometric storm fronts  
procedural cloud layers  
abstract diamond/hexagonal signal gates  
glowing waveform particles  
bold condensed typography  
white/cyan/magenta interface accents  
no character art required

Every game asset can be procedural SVG/Canvas geometry. That reduces licensing problems, download size and art-production time.

Sound should be procedural Web Audio: short switch clicks, soft warning pulses, rising combo harmonics and a distinctive “sync” chord. Avoid copyrighted music; the submission rules also prohibit copyrighted music/material in the demo unless you have permission. ### Technical architecture

For a solo developer, I would use:

**TypeScript + HTML5 Canvas/WebGL + Web Audio + WebStorm + Junie + Vite + Vitest + Playwright.**

Do not choose a full 3D engine merely because Rider is recommended. The rule says Rider is recommended, not mandatory, and the scoring criterion asks whether JetBrains tools were used thoroughly and skillfully—not whether a particular engine was chosen. Use this architecture:

`core/`
pure deterministic game simulation  
gate generator  
scoring  
difficulty progression  
seeded RNG  
state machine

`render/`
Canvas renderer  
particles  
background  
HUD

`input/`
keyboard  
gamepad  
touch  
operator shortcuts

`audio/`
procedural Web Audio

`booth/`
leaderboard  
idle reset  
attract demo  
operator panel  
CSV export

`tests/`
unit tests  
seed replay tests  
end-to-end booth loop  
long soak simulation

A seeded deterministic core is worth the effort because it gives you several judging assets simultaneously: reproducible demos, fair head-to-head challenges, reliable automated tests, compact replay data and a strong technical story. Current sophisticated entries already use deterministic simulation and automated testing to demonstrate production readiness, so “it runs on my laptop” will not be particularly persuasive. The build should run without a backend and cache itself as a PWA so a booth laptop remains functional without Internet. Several strong current entrants explicitly emphasize offline operation because convention Wi-Fi is not something an event game should depend on. ### MVP versus stretch features

**MVP, which should be locked by roughly day 8:** complete 60-second two-player loop; solo mode; four input actions; five gate types; scoring and combo; procedural audio; one background progression; local leaderboard; attract mode; offline build; keyboard/touch/gamepad; automatic reset; deterministic tests.

Everything after that should be treated as optional.

Best stretch features, in priority order:

1. second-screen live leaderboard;
2. “Beat Team X” deterministic challenge;
3. QR result card containing score and replay seed;
4. daily seeded challenge;
5. accessibility options including reduced motion, high contrast and alternate symbols;
6. booth telemetry CSV;
7. a spectator **Storm Button** that may be pressed only once per run to trigger a five-second double-score challenge;
8. a generated replay GIF or share card.

I would **not** add online accounts, generative AI inside the gameplay, global matchmaking, a complex backend or GRID integration unless the MVP is exceptionally stable. GRID is optional for Category 3. The game already has a strong concept, and unnecessary integrations create failure modes without obviously improving the official judging categories.

## Execution plan, testing targets and submission story

The deadline is January 12, 2027 at 11:00 a.m. PST. The rules also require a public open-source repository, working demo or judge-accessible build, methodology write-up and a public YouTube demonstration video under three minutes; judges are not required to watch after three minutes. A sensible daily plan from December 23 is:

| Day | Deliverable |
|---|---|
| **Dec 23** | Freeze one-page game spec. Draw gameplay on paper/Figma. Define game states, scoring and input map. Create public repo, license, `.idea`, `.junie/guidelines.md`, task board. |
| **Dec 24** | Implement deterministic core: gate data model, seeded generator, state machine, timer. Add unit tests before visuals. |
| **Dec 25** | Build bare playable screen with keyboard controls. No particles, no menu, no leaderboard. Confirm core loop is fun. |
| **Dec 26** | Implement two-player asymmetric information and five gate/modifier types. First external playtest with 3–5 people. |
| **Dec 27** | Rewrite confusing rules discovered in playtest. Implement combo, integrity and recovery mechanic. |
| **Dec 28** | Add progression curve and Cloud Nine Overdrive. Run simulated thousands of sessions against state invariants. |
| **Dec 29** | Add final art language: atmospheric layers, gate animation, feedback, screen shake/reduced-motion toggle. |
| **Dec 30** | Procedural audio, adaptive combo audio, result celebration. |
| **Dec 31** | Attract mode, tutorial, result screen, initials and local daily/all-time leaderboard. **MVP feature freeze.** |
| **Jan 1** | Touch and gamepad support. Test 16:9, laptop, tablet and large-screen dimensions. |
| **Jan 2** | Booth mode: idle reset, fullscreen, wake behavior, operator panel and CSV export. |
| **Jan 3** | Offline/PWA build and second-screen leaderboard. Disconnect network physically and test repeated sessions. |
| **Jan 4** | Structured playtest of at least 10 new players. Do not explain the controls unless they fail to learn. Record confusion points. |
| **Jan 5** | Balance using collected measurements. Simplify instead of adding features. |
| **Jan 6** | Automated browser test covering attract → tutorial → full game → results → initials → leaderboard → idle reset. |
| **Jan 7** | Long soak test / bot playback. Fix memory, reset, input and leaderboard bugs. |
| **Jan 8** | Accessibility pass: keyboard-only, symbols + colors, reduced motion, large UI, sound-independent cues. |
| **Jan 9** | Create AI workflow document from actual commit/prompt evidence. Capture Rider/WebStorm/Junie screenshots. |
| **Jan 10** | Record final gameplay and technical evidence. Edit the <3-minute submission video. |
| **Jan 11** | Finish Devpost text, methodology, README, setup instructions and repository cleanup. Test the project from a completely clean machine/browser profile. |
| **Jan 12** | Submission verification only. Do not introduce new gameplay features. Confirm all links, video visibility, open-source license, bonus link and working build. |

The most important playtesting target is **first-contact comprehension**. Ask a participant to approach the attract screen without explanation. Measure whether they can begin and successfully clear their first gate. A booth game that needs its developer standing beside it is not deployment-ready.

Recommended measurable targets are design goals rather than claims about industry standards:

| Metric | Target before submission |
|---|---:|
| New players who start without verbal explanation | ≥ 90% |
| New players who clear first gate | ≥ 85% |
| Time from “walk up” to meaningful action | < 10 sec |
| Full gameplay session | 60 sec |
| Handoff from score screen to next player | < 15 sec |
| Participants choosing immediate replay | ≥ 35% in your local playtest |
| Sessions completed without bug/reset intervention | ≥ 99% in automated/controlled soak testing |
| Offline session loop | 100 consecutive runs without Internet |
| Input methods | keyboard + touch + gamepad |
| Critical accessibility failures in your own checklist | 0 |
| Automated deterministic simulations | 1,000+ successful runs |
| Entire fresh install/test procedure | < 2 min for a judge |

Do not invent successful test numbers in the submission. Report the actual measurements you obtain.

### The three-minute demo

Because judges may evaluate primarily from your video and are explicitly not required to watch beyond three minutes, the pitch should be treated as part of the product, not as documentation. **0:00–0:12 — Hook**

Show two players laughing/calling a gate while a large combo hits.

Voiceover:

“Most event games give one person the controller. Skywire Relay turns two people in the Cloud9 booth line into a team in under ten seconds.”

**0:12–0:30 — Explain in one visual**

Show Pilot side and Engineer side.

“Pilot controls altitude. Engineer controls signal frequency. Match both before the signal reaches each gate.”

Show one successful gate.

Then:

“At higher levels, only one player receives part of the information, so communication becomes the mechanic.”

That sentence is your concept differentiator.

**0:30–1:05 — Real gameplay**

Show an uninterrupted 30–35-second sequence containing:

normal gate  
blind/asymmetric gate  
sync bonus  
mistake  
recovery  
Overdrive

Do not montage so aggressively that judges cannot verify that the game actually works.

**1:05–1:28 — Booth product**

Show:

attract mode  
instant tutorial  
leaderboard  
automatic reset  
second-screen display  
touch/gamepad  
offline icon/operator panel

Say:

“It is designed for three users: the player, the crowd and the event operator.”

That framing is especially persuasive because sophisticated current booth entries explicitly design for those three roles. **1:28–1:55 — Engineering evidence**

Show WebStorm/Rider project, deterministic tests, Playwright booth test, offline mode and source structure.

“Every run is driven by a deterministic TypeScript simulation, separated from rendering and input. The same core powers gameplay, test bots and reproducible challenge seeds.”

Show tests passing—not a terminal full of unreadable text.

**1:55–2:22 — JetBrains/AI workflow**

Show Junie task, resulting diff, IDE inspection/test failure, iteration and final passing result.

Do not say only “AI helped me code faster.” The bonus is specifically evaluated on how clearly and completely you demonstrate your use of JetBrains IDEs, Junie or Air. **2:22–2:45 — Evidence of impact**

Show actual playtest footage or a compact chart:

14 new players  
median time-to-first-gate  
replay rate  
zero-intervention sessions

Use only measurements you really collected.

**2:45–2:57 — Close**

Show Overdrive, result card and crowd-readable leaderboard.

“Two controls. One shared signal. Sixty seconds to reach Cloud Nine.”

End with project name, repo and playable URL.

Do not consume the final seconds with sponsor-logo animation. The rules state that judges are not required to watch past three minutes. ### JetBrains and AI workflow story

The bonus category should be developed **during** the project rather than reconstructed the night before. The official bonus requirement permits a dedicated repository file such as `AI_SHOWCASE.md`, and judging focuses on clarity and completeness of how JetBrains IDEs, Junie or Air were used to build the project. Create a `.junie/guidelines.md` file on day one containing the actual product constraints:

`60-second booth session`  
`offline first`  
`original IP only`  
`deterministic core`  
`no gameplay backend`  
`keyboard/touch/gamepad`  
`npm test && npm run build must pass`

Then make AI tasks discrete and evidence-based:

“Implement seeded gate generator from specification and write failing tests first.”

“Review scoring for exploit paths.”

“Run accessibility review of the result screen.”

“Investigate this playtest symptom: first-time players confuse frequency state with gate color.”

“Build a 500-session headless soak test.”

“Review operator reset logic for stale player state.”

Preserve the prompts, resulting commits and mistakes. A strong AI story contains **failures and corrections**, not just claims of productivity. Current projects such as *Skyline Stack* explicitly preserve Junie session transcripts, use agent-written regression tests after discovered bugs, and document review/fix loops; that is substantially more convincing evidence than screenshots of autocomplete. A particularly strong bonus narrative would be:

> **Human discovers the usability problem → Junie helps formulate/test alternatives → IDE inspections/tests reject a bad implementation → human playtest validates the revised mechanic.**

That demonstrates AI as part of an engineering feedback loop rather than a code generator.

The rules encourage committing `.idea`, `.junie` or `.air` material as evidence, require all source/assets/instructions in the public repository, and require an open-source license visible in the repository. The final repository should therefore visibly contain something like:

```text
README.md
LICENSE
METHODOLOGY.md
AI_SHOWCASE.md
PLAYTEST_REPORT.md
BOOTH_OPERATIONS.md
.junie/
  guidelines.md
  sessions/
.idea/
src/
tests/
playwright/
```

`PLAYTEST_REPORT.md` is particularly valuable. It converts vague statements such as “easy to learn” into evidence:

“Version 0.4: 4/7 players tried clicking the gate rather than using controls.”

“Change: animated input preview introduced during attract mode.”

“Version 0.5: 9/10 players completed the first gate without instruction.”

Again, those numbers should be your actual results, not predetermined outcomes.

The strongest strategic principle is therefore **not to out-scope the existing entries**. Some current projects already have elaborate 3D arenas, state-space solvers, huge technical test suites and feature-rich kiosks. A solo developer with twenty days is more likely to create a compelling submission by owning a clear whitespace: **a game whose fun comes from two people coordinating in public**, then proving that the experience is polished, accessible, offline-ready, testable and genuinely built through a rigorous JetBrains workflow.

That gives Skywire Relay a concise judge-facing story across all five official criteria: non-trivial deterministic engineering for **Technological Implementation**; a full attract-to-reset booth loop for **Design**; simultaneous participation and social engagement for **Potential Impact**; asymmetric cooperative communication for **Quality of the Idea**; and a visually obvious 60-second challenge that can be demonstrated convincingly in under three minutes for **Presentation**.