# Báo cáo chiến lược tham dự Cloud9 x JetBrains: Sky’s The Limit Hackathon 2026

## Tóm tắt điều hành

**Kết luận ưu tiên:** nếu mục tiêu chính của bạn là **tối đa hóa cơ hội nhận phần thưởng với nguồn lực solo hoặc nhóm 2–3 người**, tôi khuyến nghị ưu tiên **Category 3 – Event Mini Game**, đồng thời **bắt buộc nộp thêm Bonus Prize – Best AI-Powered Workflow Story**. Đây không phải là khẳng định rằng Category 3 có xác suất thắng cao hơn theo số liệu chính thức — Devpost hiện chưa công bố số submission theo từng category — mà là **phán đoán chiến lược** dựa trên: phần thưởng Category 3 ngang Category 1 và 2; yêu cầu kỹ thuật/data nhẹ hơn; không phụ thuộc GRID; scope MVP rõ; tiêu chí “complete playable loop + booth-ready” dễ chứng minh trong video dưới 3 phút; và mô hình chiến thắng năm trước cho thấy một mini-game đơn giản nhưng cực kỳ polished, replayable và event-ready đã thắng hạng mục tương ứng. **[BẰNG CHỨNG]** Tính đến **23/12/2026**, cuộc thi **đang mở**. Submission period chạy từ **17/11/2026 11:00 PST đến 12/01/2027 11:00 PST**. Với Việt Nam/ICT (UTC+7), deadline tương ứng khoảng **02:00 ngày 13/01/2027**; judging diễn ra 27/01–03/02/2027 PST và công bố winner khoảng 08/02/2027 PST. Trang Devpost hiện vẫn hiển thị “Join hackathon”, deadline 12/01/2027 và khoảng **5.173 participants**. **[BẰNG CHỨNG]** Việt Nam **không nằm trong danh sách quốc gia/vùng lãnh thổ bị loại trừ** của official rules. Hackathon mở cho cá nhân đủ tuổi thành niên tại nơi cư trú, team của các cá nhân đủ điều kiện và tổ chức hợp lệ; các khu vực bị nêu loại trừ gồm Brazil, Quebec, Russia, Crimea, Cuba, Iran, North Korea và các khu vực bị cấm bởi luật Mỹ hoặc luật địa phương. Do đó, **người cư trú tại Việt Nam đủ điều kiện theo danh sách địa lý được công bố**, với điều kiện bạn đáp ứng tuổi thành niên và không có hạn chế pháp lý cá nhân khác. **[PHÁN ĐOÁN]** Xếp hạng chiến lược cho một developer solo có khoảng 20 ngày còn lại:

| Ưu tiên | Category | Nhận định |
|---|---|---|
| **#1** | **Category 3 – Event Mini Game** | Tỷ lệ effort/reward tốt nhất; MVP dễ hoàn thiện; ít dependency; có thể thắng bằng polish + UX + demo |
| **#2** | **Category 1 – VAL/GC Tactical Scouting** | Rất mạnh nếu bạn giỏi data visualization/Valorant; khó hơn nhưng bài toán cụ thể và judge guidance rất rõ |
| **#3** | **Category 2 – LoL Macro/Draft** | Prize tốt nhưng scope dễ phình; cần kiến thức LoL/Fearless Draft/data để tạo lợi thế thực sự |
| **Luôn làm** | **AI Workflow Bonus** | Thêm một cơ hội giải $1.000 mà gần như không làm tăng đáng kể scope sản phẩm |

## Trạng thái, eligibility, deadline và luật giải thưởng

### Trạng thái và deadline đã xác minh

**[BẰNG CHỨNG]** Official Rules quy định registration/submission từ **17/11/2026 11:00 AM Pacific Time đến 12/01/2027 11:00 AM Pacific Time**; judging từ **27/01/2027 3:00 PM đến 03/02/2027 3:00 PM Pacific**; winner công bố khoảng **08/02/2027 12:00 PM Pacific**. | Mốc | Official time | Quy đổi ICT/Việt Nam |
|---|---:|---:|
| Submission mở | 17/11/2026 11:00 PST | 18/11/2026 02:00 |
| **Submission đóng** | **12/01/2027 11:00 PST** | **13/01/2027 02:00** |
| Judging bắt đầu | 27/01/2027 15:00 PST | 28/01/2027 06:00 |
| Judging kết thúc | 03/02/2027 15:00 PST | 04/02/2027 06:00 |
| Winner announcement | khoảng 08/02/2027 12:00 PST | khoảng 09/02/2027 03:00 |

**[KHUYẾN NGHỊ]** Không sử dụng 02:00 ngày 13/01 làm deadline nội bộ. Hãy coi **22:00 ICT ngày 11/01/2027** là freeze deadline và ngày 12/01 chỉ dành cho upload/video/Devpost QA.

### Việt Nam có đủ điều kiện hay không

**[BẰNG CHỨNG]** Rules cho phép cá nhân đủ tuổi thành niên theo nơi cư trú, teams và organizations; Việt Nam không xuất hiện trong danh sách loại trừ. Trang overview cũng mô tả eligibility là “all countries/territories, excluding standard exceptions.” **Kết luận:** **Có — Việt Nam được phép tham dự theo rules được công bố.** Đây là kết luận dựa trực tiếp vào danh sách eligibility/exclusions của Devpost. Rules vẫn bảo lưu điều kiện chung rằng người tham dự không được ở nơi luật Mỹ hoặc luật địa phương cấm tham gia/nhận thưởng. ### Prize structure

**[BẰNG CHỨNG]** Mỗi category có **1 Best winner $6.000 cash + 1 runner-up $2.000 cash**. Best winner còn nhận $100 Cloud9 Store card, JetBrains All Products Pack 1 năm, GRID Premium Media Package 1 năm, vé GDC và chuyến bay + khách sạn đến GDC cho **một người**. Bonus AI Workflow có $1.000 cash + $100 Cloud9 gift card + JetBrains subscription. Một project chỉ có thể thắng **một category prize**, nhưng có thể đồng thời thắng **một bonus prize**. | Giải | Cash | Thêm |
|---|---:|---|
| Best Category 1 | $6.000 | GDC + travel/hotel + GRID + JetBrains + $100 C9 |
| Runner-up Category 1 | $2.000 | JetBrains + $100 C9 |
| Best Category 2 | $6.000 | GDC + travel/hotel + GRID + JetBrains + $100 C9 |
| Runner-up Category 2 | $2.000 | JetBrains + $100 C9 |
| Best Category 3 | $6.000 | GDC + travel/hotel + GRID + JetBrains + $100 C9 |
| Runner-up Category 3 | $2.000 | JetBrains + $100 C9 |
| Bonus AI Workflow | $1.000 | JetBrains + $100 C9 |

Nếu là team, prize money được trả cho representative và việc chia tiền trong team do representative chịu trách nhiệm. GDC/travel chỉ dành cho một thành viên; winner tự chịu trách nhiệm xin visa Mỹ. Nếu không thể đi GDC, có thể mất phần GDC/travel nhưng vẫn có thể nhận các thành phần giải còn lại theo quyết định của Sponsor. ### Submission requirements bắt buộc

**[BẰNG CHỨNG]** Submission phải có project hoạt động, public GitHub/GitLab/Bitbucket repository, source code/assets/run instructions, open-source license, working demo hoặc build mà judge truy cập được, mô tả tính năng và cách dùng JetBrains, methodology write-up và public YouTube demo **không quá 3 phút**. Judges không bắt buộc phải chạy project và có thể chấm chỉ từ text/images/video, nên video thực tế là một phần cực kỳ quan trọng. Mọi material phải bằng tiếng Anh hoặc kèm bản dịch tiếng Anh. Project cũ chỉ hợp lệ nếu được **significantly updated sau khi submission period bắt đầu**; bugfix/documentation-only không đủ. Third-party APIs/data/assets phải có quyền sử dụng hợp lệ. ## So sánh toàn bộ category

Official judging có hai stage. **Stage 1 là pass/fail**: project phải phù hợp theme và thực sự sử dụng JetBrains tools. Stage 2 chấm năm tiêu chí **đồng trọng số**: Technological Implementation, Design, Potential Impact, Quality of Idea và Presentation. | Category | Reward | Category-specific target | Competition evidence | Effort | Solo / team fit | Khả năng thắng thực tế |
|---|---|---|---|---|---|---|
| **Cat 1 – VAL/GC Tactical Scouting** | $6k / $2k | Heatmap utility, Operator tendencies, filters, evidence/sample size, actionable anti-strat | **[Bằng chứng]** Current category submission count chưa được công bố; gallery hiện bị ẩn. Năm trước 180 total submissions toàn event. | Cao | Solo mạnh về data: được; 2–3 người: tốt hơn | **[Giả định] Trung bình** — scope rõ nhưng data work đáng kể |
| **Cat 2 – LoL Macro/Draft** | $6k / $2k | Draft tendencies, Fearless Draft, macro context, recommendations | Current count chưa công bố. Năm trước draft tools xuất hiện dày trong gallery và một ML-heavy project thắng. | Cao–rất cao | Solo chỉ nên làm scope hẹp; 2–3 người phù hợp hơn | **[Giả định] Trung bình-thấp** nếu không có LoL expertise |
| **Cat 3 – Event Mini Game** | $6k / $2k | <3-min game loop, instant controls, replayability, booth reset, optional offline leaderboard | Current count chưa công bố. Năm trước Event Game winner là Junie’s Arcade; Cloud9 đã triển khai demo game này tại GDC. | Thấp–trung bình | **Rất tốt cho solo** | **[Giả định] Tốt nhất tương đối** nếu polish cao |
| **AI Workflow Bonus** | $1k | Showcase cụ thể việc JetBrains IDE/Junie/Air giúp build | Có 1 winner; không thay thế category chính | Thấp | Solo/team đều tốt | **[Giả định] Nên luôn tham gia** |

### Vì sao Category 3 là lựa chọn tốt nhất cho mục tiêu “claim reward”

Category 3 không yêu cầu GRID, không yêu cầu ML model chính xác, không phụ thuộc patch/game telemetry, và official guidance xác định success rất rõ: game phải có **start → play → ending/score**, reset sạch giữa người chơi, responsive trong repeated use, session lý tưởng dưới 3 phút và controls không cần tutorial. Leaderboard local/offline còn được nêu cụ thể là “massive plus”. **[PHÁN ĐOÁN]** Đây là một cấu trúc chấm cực có lợi cho một solo developer: bạn có thể dành phần lớn thời gian còn lại cho **feel, animation, sound, responsiveness, robustness và presentation** thay vì data plumbing. Vì tất cả ba category đều có $6k/$2k, bạn không bị giảm phần thưởng khi chọn scope đơn giản hơn. Ngược lại, Cat 1 yêu cầu tối thiểu một insight chiến thuật có dữ liệu và supporting evidence; Cat 2 cần chứng minh giá trị cho draft prep và lý tưởng phải xử lý Fearless Draft hoặc meaningful draft analytics. ## Mẫu hình từ winner năm trước

Cloud9 xác nhận mùa trước có **2.293 registrants và 180 project submissions**, và họ chọn bốn category winner dựa mạnh vào **design và usability cho Cloud9 staff**. Đây là tín hiệu rất quan trọng: làm nhiều feature không nhất thiết thắng; sản phẩm phải có utility rõ và dễ sử dụng. ### C9 StratOS — winner Assistant Coach

C9 StratOS biến nhiều GB raw GRID data thành summary và AI coaching reports theo map, dùng Next.js, Python, MongoDB, Gemini, GRID và JetBrains/Junie. Điểm nổi bật không phải “chatbot”, mà là pipeline biến raw telemetry thành một workflow cụ thể cho coach. **Pattern rút ra:** **raw data → derived signal → coach-ready insight**.

### Spector — winner Automated Scouting

Spector thắng với heatmap, map visualization, pick/ban analysis, agent stats, ability usage và đặc biệt là 2D round playback. Tác giả mô tả việc transform raw coordinates thành visual representation và tối ưu dữ liệu khổng lồ thành các artefact frontend dùng được. **Pattern rút ra:** visualization trực quan và “show, don’t tell” có giá trị lớn hơn một LLM report dài.

### Cloud9 Draft Assistant — winner Drafting

Winner này dùng Python/FastAPI/Streamlit, PyTorch/XGBoost và dữ liệu pro drafts để đưa ra top picks/bans kèm explanation; còn lọc theo role, synergy, counter, comfort và meta. **Pattern rút ra:** recommendation phải **specific + explainable**, không chỉ trả “win probability”.

### Junie’s Arcade — winner Event Game

Junie’s Arcade là nền tảng **3 mini-games**, session nhanh, leaderboard, tournament scoring và AI-assisted development bằng Junie/WebStorm. Creator nhấn mạnh “zero onboarding friction”, event-oriented UX, replayability và leaderboard. Cloud9 sau đó thực sự đem game thắng này tới GDC booth. **Pattern rút ra:** Event Game thắng vì nó giải bài toán **booth throughput + fun + competition + deployability**, không phải vì engine phức tạp.

Một bonus winner khác, Ascend, cũng tập trung vào session 30 giây–2 phút, one-button control, instant restart, leaderboard và responsive design. **Điểm quan trọng:** Cat 3 năm nay gần như mô tả chính xác những đặc tính của Junie’s Arcade và Ascend — fast, intuitive, repeated booth sessions, leaderboard/offline reliability. ## Ba ý tưởng dự án có khả năng cạnh tranh cao

### Ý tưởng ưu tiên — C9 Reflex Arena

**Category:** 3 – Event Mini Game

**Unique value proposition:** một “competitive reaction test” kéo dài 45–75 giây, nơi người chơi phải click/flick đúng mục tiêu, tránh decoys, xử lý pattern tăng tốc và nhận một **Reaction Profile** cuối game: median reaction time, accuracy, consistency, clutch score. Local leaderboard hoạt động hoàn toàn offline.

Thay vì clone aim trainer, game biến skill test thành **booth tournament**: “Bạn nhanh hơn bao nhiêu % so với top 10 hôm nay?” Đây phù hợp trực tiếp với official suggestion về gamer skill, aim/reaction và leaderboard offline. ```mermaid
flowchart LR
    A[Start / Nickname] --> B[Game Session 60s]
    B --> C[Target Generator]
    B --> D[Input + Timing Engine]
    C --> E[Scoring Engine]
    D --> E
    E --> F[Reaction Profile]
    F --> G[Local Leaderboard]
    G --> H[Reset to Attract Mode]
    G --> I[Optional Spectator Screen]
```

**Tech stack:** TypeScript + React + Phaser.js hoặc PixiJS; IndexedDB/local SQLite cho offline leaderboard; WebAudio; Vite; JetBrains WebStorm hoặc Rider; JetBrains Air/Junie để generate tests, profiling và refactor. Đây là stack đề xuất, không phải requirement của hackathon.

**MVP Gantt:**

```mermaid
gantt
    title C9 Reflex Arena
    dateFormat  YYYY-MM-DD
    section Core
    Game loop + scoring       :a1, 2026-12-23, 4d
    Reaction metrics          :a2, after a1, 2d
    section Product
    UI + animations + audio   :b1, 2026-12-28, 4d
    Offline leaderboard       :b2, 2027-01-01, 2d
    section Polish
    Booth reset + soak tests  :c1, 2027-01-03, 3d
    AI workflow documentation :c2, 2027-01-05, 3d
    Demo/video/submission     :c3, 2027-01-08, 4d
```

**Demo script 3 phút:** 0:00–0:15 vấn đề booth: game phải instant, fast, competitive; 0:15–0:30 Start screen + zero tutorial; 0:30–1:20 full shortened gameplay; 1:20–1:45 Reaction Profile; 1:45–2:05 leaderboard + offline mode; 2:05–2:25 reset và second-player flow; 2:25–2:45 JetBrains Air/Junie workflow; 2:45–2:58 one-line impact statement.

**Checklist → judging criteria:** Technological Implementation: timing engine + deterministic scoring + offline persistence + JetBrains evidence; Design: attract screen, single-action controls, ≤2-click start; Impact: booth throughput + competition; Idea: Reaction Profile thay vì generic aim score; Presentation: một complete loop trong video, không cắt giữa chừng. Các tiêu chí chấm chính thức đều đồng trọng số. **Backup:** nếu Phaser/Pixi gây performance issue, dùng pure Canvas 2D. Nếu local database phức tạp, dùng IndexedDB/localStorage. Nếu spectator screen không ổn, bỏ — leaderboard trên cùng máy vẫn đủ.

### Ý tưởng thay thế — Cloud9 Signal Rush

**Category:** 3

**Unique value proposition:** “esports cognition game” thay vì aim trainer. Trong 60–90 giây, màn hình liên tục đưa tín hiệu màu/hình/âm thanh; người chơi phải phân biệt **go / no-go / priority target**, tạo cảm giác giống xử lý thông tin dưới pressure.

```mermaid
flowchart TD
    A[Difficulty Seed] --> B[Signal Scheduler]
    B --> C[Visual/Audio Stimulus]
    C --> D[Player Response]
    D --> E{Correct?}
    E -->|Yes| F[Combo + Speed Bonus]
    E -->|No| G[Penalty]
    F --> H[Adaptive Difficulty]
    G --> H
    H --> B
    B --> I[Final Cognitive Score]
    I --> J[Offline Leaderboard]
```

Điểm khác biệt là adaptive difficulty: người giỏi sẽ được đẩy tốc độ lên nhanh hơn, giúp game vẫn thú vị cho cả casual lẫn hardcore.

```mermaid
gantt
    title Signal Rush
    dateFormat YYYY-MM-DD
    section Build
    Signal engine             :2026-12-23, 3d
    Scoring + difficulty      :2026-12-26, 3d
    UI/audio                  :2026-12-29, 4d
    Leaderboard               :2027-01-02, 2d
    Polish/testing            :2027-01-04, 4d
    Submission assets         :2027-01-08, 4d
```

**Demo:** show “no tutorial”, play one short round, purposely make one mistake, show adaptive speed, final score, leaderboard, instantaneous reset.

**Judging map:** strongest in Design, Quality of Idea và Presentation; implementation strength comes from deterministic scheduler, adaptive pacing and offline resilience.

**Backup:** nếu adaptive algorithm chưa ổn, dùng five fixed difficulty tiers; giá trị sản phẩm không bị phá.

### Ý tưởng data-heavy dự phòng — VAL Tactical Fingerprint

**Category:** 1 – VAL/GC

Nếu bạn có kinh nghiệm Python/data visualization và muốn tránh game dev, đây là lựa chọn thứ hai của tôi.

**Unique value proposition:** thay vì cố reconstruct chính xác nơi ability “land”, tool tạo **Opponent Tactical Fingerprint** từ cast position/time + weapon possession + round timing: “đối thủ thường kích hoạt utility ở khu vực nào, ở giây nào và sau đó Operator setup ở đâu?”. Official rules nói GRID có cast position/time nhưng không bảo đảm final landing location, và exact landing reconstruction không bắt buộc. ```mermaid
flowchart LR
    A[GRID Match Data] --> B[Python ETL]
    B --> C[Round/Event Features]
    C --> D[Spatial Binning]
    C --> E[Timing Buckets]
    C --> F[Weapon/Player Profiles]
    D --> G[Tactical Fingerprint DB]
    E --> G
    F --> G
    G --> H[Heatmaps + Filters]
    G --> I[Evidence Cards]
    H --> J[Anti-Strat Suggestions]
    I --> J
```

**Stack:** Python + Polars/Pandas; FastAPI; PostgreSQL/DuckDB; Next.js/React; Plotly/Deck.gl hoặc Canvas heatmaps; PyCharm + WebStorm + Junie/Air.

```mermaid
gantt
    title VAL Tactical Fingerprint
    dateFormat YYYY-MM-DD
    section Data
    GRID exploration + ETL    :2026-12-23, 4d
    Feature extraction        :2026-12-27, 4d
    section Product
    Heatmap UI + filters      :2026-12-31, 4d
    Evidence cards            :2027-01-04, 2d
    Anti-strat layer          :2027-01-06, 2d
    section Finish
    Testing + demo            :2027-01-08, 4d
```

**Demo script:** chọn opponent → chọn map → filter player/agent → heatmap utility → Operator timing/location → click “Evidence” cho sample size → tạo một anti-strat recommendation → kết thúc bằng “hours of VOD → 30-second answer”.

Đây bám sát exact judge guidance: Cat 1 phải chứng minh ít nhất một **useful data-backed tactical insight** và supporting evidence như sample size hoặc số rounds. **Backup:** nếu GRID ingestion quá chậm, dùng subset dữ liệu đã tải; nếu spatial mapping không chính xác, chuyển sang zone-based tactical map thay vì pixel-level coordinates; official rules không yêu cầu exact landing reconstruction. ## Kế hoạch thực thi ưu tiên đến deadline

Tôi sẽ lập plan dưới đây cho **C9 Reflex Arena**, vì đây là phương án tôi khuyến nghị mạnh nhất.

```mermaid
gantt
    title Kế hoạch 23/12/2026 → submission
    dateFormat YYYY-MM-DD
    section Must-have
    Scope lock + repo + JetBrains setup :2026-12-23, 1d
    Playable loop                       :2026-12-24, 3d
    Scoring + result screen             :2026-12-27, 2d
    Leaderboard offline                 :2026-12-29, 2d
    section Quality
    Art/audio/motion                    :2026-12-31, 3d
    Booth UX + reset                    :2027-01-03, 2d
    Soak/performance testing            :2027-01-05, 2d
    section Submission
    AI_SHOWCASE + README                :2027-01-07, 2d
    Video script + capture              :2027-01-09, 2d
    Devpost draft                       :2027-01-11, 1d
    Final QA + early submission         :2027-01-12, 1d
```

### Solo developer

**23–26/12:** chỉ build vertical slice. Trong ngày đầu phải có repo public/private tạm thời, license placeholder, JetBrains IDE, `.idea/.junie/.air` evidence và issue board. Đến cuối 26/12 phải chơi được game từ start đến score.

**27–31/12:** scoring, leaderboard, audio, animations. Không thêm mode mới trước khi main loop “feels good”.

**01–05/01:** booth-hardening: keyboard/mouse/touch, 100 consecutive resets, offline mode, fullscreen, handling refresh/crash, instant return to attract screen.

**06–08/01:** polish + AI Workflow Story. Ghi lại cụ thể 3–5 lần Junie/Air giúp bạn: refactor timing loop, generate test cases, investigate frame drops, build persistence abstraction, review code. Bonus judging tập trung vào việc bạn thể hiện rõ và đầy đủ cách dùng JetBrains/Junie/Air. **09–10/01:** quay video. Video phải ưu tiên gameplay, không ưu tiên slide. Rules nói judge có thể không chạy app, vì vậy video phải tự chứng minh sản phẩm. **11/01:** freeze code, tạo final release, test link trên thiết bị khác/ẩn danh/incognito.

**12/01:** chỉ QA Devpost submission, không làm feature mới.

### Team 2–3 người

Chia theo workstream: người A game/core logic + performance; người B UI/animation/audio + leaderboard; người C DevOps/testing/demo/submission/AI Workflow story. Nếu chỉ 2 người, người B kiêm submission.

Điều quan trọng nhất là **không chia thành ba feature độc lập**. Tất cả cùng phục vụ một vertical loop duy nhất.

## Checklist cuối cùng để tối đa hóa điểm

Trước khi nộp, repo phải public, có root-level open-source license, README chạy được từ máy sạch, working demo/build judge truy cập được, methodology write-up, JetBrains tooling explanation và public YouTube video ≤3 phút. Đối với Category 3, hãy test đúng những gì official page nhấn mạnh: game hoàn thành vòng **start → play → end/score**, session ngắn, controls dễ hiểu không cần tutorial, reset sạch, hoạt động ổn định trong repeated booth use; leaderboard local/offline là một điểm cộng được nêu cụ thể. Đối với judging criteria, hãy tự đặt năm câu hỏi trước khi submit: implementation có thực sự non-trivial và chứng minh JetBrains use không; sản phẩm có “complete/coherent” hay chỉ là prototype; audience/problem có cụ thể không; concept có khác generic clone không; và video có cho thấy end-to-end flow + problem + audience + value trong dưới ba phút không. Đây chính là năm criteria official, với trọng số bằng nhau. **Khuyến nghị cuối cùng:** xây **C9 Reflex Arena**, giữ scope cực hẹp nhưng polish cực cao, thiết kế ngay từ đầu cho **offline booth reliability**, tạo một leaderboard gây cạnh tranh, quay video chứng minh toàn bộ loop trong 90 giây đầu, rồi nộp **AI Workflow Story** như một đường giải thưởng bổ sung. Đây là chiến lược có trade-off tốt nhất giữa reward, effort, deadline và khả năng tạo ra một sản phẩm hoàn chỉnh trước 12/01/2027; tuy nhiên, do current project gallery chưa được công bố, không có cơ sở chính thức để tuyên bố category nào có ít đối thủ nhất hoặc đưa ra xác suất thắng bằng số.