extends Node2D
## Text stays separate from artwork; all visible game copy has four draft locales.
var game
var font: Font
const INK = Color("292620")
const PAPER = Color("f5dfb3")
const GOLD = Color("dca52d")
const RED = Color("a63829")
const TEAL = Color("3d766d")
const LANGS = ["EN", "VI", "中文", "日本語"]
const COPY = {
	"intro1": ["938 CE — The Southern Han fleet approaches the Bạch Đằng River.", "Năm 938 — Thủy quân Nam Hán tiến vào sông Bạch Đằng.", "公元938年，南汉水军逼近白藤江。", "938年、南漢の水軍が白藤江に迫る。"],
	"intro2": ["Ngô Quyền prepares a defense that relies on the changing tide.", "Ngô Quyền chuẩn bị trận địa dựa vào con nước thủy triều.", "吴权利用潮汐布置防御。", "呉権は潮の満ち引きを利用して防衛を準備する。"],
	"begin": ["ENTER · Begin", "ENTER · Bắt đầu", "ENTER · 开始", "ENTER · 開始"],
	"hero": ["NGÔ QUYỀN", "NGÔ QUYỀN", "吴权", "呉権"],
	"phase0": ["I  /  Defend the riverbank", "I  /  Bảo vệ bờ sông", "I  /  守卫江岸", "I  /  河岸を守れ"],
	"phase1": ["II  /  Advance to the signal flag →", "II  /  Tiến tới cờ hiệu →", "II  /  前往信号旗 →", "II  /  合図の旗へ進め →"],
	"phase2": ["II  /  Signal the retreating tide", "II  /  Phát hiệu lệnh khi triều rút", "II  /  发出退潮信号", "II  /  引き潮の合図を送れ"],
	"phase2b": ["II  /  Defeat the remaining soldiers", "II  /  Đánh bại quân địch còn lại", "II  /  击败剩余敌兵", "II  /  残りの敵兵を倒せ"],
	"phase3": ["III  /  Defeat the fleet commander", "III  /  Đánh bại chủ tướng", "III  /  击败水军主将", "III  /  敵の指揮官を倒せ"],
	"tide_label": ["TIDE", "THỦY TRIỀU", "潮汐", "潮汐"],
	"high": ["High tide", "Triều cao", "涨潮", "満潮"],
	"ready": ["Signal ready · E", "Sẵn sàng · E", "可发信号 · E", "合図可能 · E"],
	"falling": ["Receding", "Triều đang rút", "退潮中", "引き潮"],
	"low": ["Stakes exposed", "Cọc đã lộ", "木桩露出", "杭が露出"],
	"controls": ["WASD / arrows  Move   J  Sword   K  Heavy   L  Guard   Shift  Dodge   Space  Jump   E  Signal", "WASD / mũi tên  Di chuyển   J  Chém   K  Mạnh   L  Đỡ   Shift  Né   Space  Nhảy   E  Hiệu lệnh", "WASD / 方向键 移动   J 轻击   K 重击   L 防御   Shift 闪避   Space 跳跃   E 信号", "WASD / 矢印 移動   J 攻撃   K 強攻撃   L 防御   Shift 回避   Space ジャンプ   E 合図"],
	"advance": ["The bank is clear. Advance east.", "Bờ sông đã an toàn. Tiến về phía đông.", "江岸已清理。向东前进。", "河岸を確保した。東へ進め。"],
	"signal": ["Wait for the tide, then signal near the flag.", "Đợi nước rút, rồi phát hiệu lệnh gần cờ.", "等待潮汐变化，在旗帜附近发出信号。", "潮を待ち、旗の近くで合図を送れ。"],
	"wait": ["The tide is not ready yet.", "Chưa đến lúc nước rút.", "时机未到。", "まだ潮が引いていない。"],
	"near": ["Move closer to the signal flag.", "Tiến lại gần cờ hiệu.", "靠近信号旗。", "合図の旗に近づけ。"],
	"tide": ["The water falls — the stakes emerge!", "Nước rút — bãi cọc lộ ra!", "潮水退去，木桩露出！", "潮が引き、杭が姿を現す！"],
	"parry": ["Perfect parry!", "Đỡ đòn hoàn hảo!", "完美格挡！", "ジャストパリィ！"],
	"boss": ["Lưu Hoằng Tháo approaches. Health partially restored.", "Lưu Hoằng Tháo xuất hiện. Hồi một phần sinh lực.", "刘弘操登场。部分生命恢复。", "劉弘操が現れた。体力が一部回復した。"],
	"boss_name": ["LƯU HOẰNG THÁO", "LƯU HOẰNG THÁO", "刘弘操", "劉弘操"],
	"win": ["VICTORY AT BẠCH ĐẰNG", "CHIẾN THẮNG BẠCH ĐẰNG", "白藤江大捷", "白藤江の勝利"],
	"win2": ["The victory of 938 opened a new era of Vietnamese independence.", "Chiến thắng năm 938 mở ra thời kỳ độc lập mới của dân tộc Việt Nam.", "938年的胜利开启了越南独立的新时期。", "938年の勝利はベトナム独立の新時代を開いた。"],
	"loss": ["THE DEFENSE HAS FALLEN", "TRẬN ĐỊA THẤT THỦ", "防线失守", "防衛線が崩れた"],
	"loss2": ["Try again. Watch enemy windups and guard before the strike.", "Thử lại. Quan sát đòn báo trước và đỡ đúng lúc.", "再试一次。观察敌人的预备动作并及时防御。", "再挑戦。敵の予備動作を見て防御しよう。"],
	"paused": ["PAUSED", "TẠM DỪNG", "已暂停", "一時停止"],
	"resume": ["ESC · Resume", "ESC · Tiếp tục", "ESC · 继续", "ESC · 再開"],
	"retry": ["ENTER / R · Retry", "ENTER / R · Chơi lại", "ENTER / R · 重试", "ENTER / R · リトライ"],
	"story_1a": ["937 — Dương Đình Nghệ was killed by Kiều Công Tiễn.", "Năm 937 — Kiều Công Tiễn sát hại Dương Đình Nghệ.", "937年，矫公羡杀害杨廷艺。", "937年、矯公羨が楊廷芸を殺害した。"],
	"story_1b": ["Ngô Quyền opposed him; Southern Han sought to intervene.", "Ngô Quyền tiến quân chống Kiều Công Tiễn; Nam Hán tìm cách can thiệp.", "吴权起兵讨伐，南汉企图干预。", "呉権は討伐に立ち、南漢は介入を図った。"],
	"story_2a": ["Chronicles describe iron-tipped stakes hidden beneath the river.", "Sử sách ghi lại những cọc gỗ bịt sắt được đặt ngầm dưới sông.", "史书记载江底设有包铁木桩。", "史書には川底に鉄の先端を持つ杭が設けられたとある。"],
	"story_2b": ["The defense depended on the changing tide.", "Thế trận dựa vào sự lên xuống của thủy triều.", "防御依赖潮汐变化。", "防衛は潮の満ち引きにかかっていた。"],
	"story_3a": ["The Southern Han fleet entered the river.", "Thủy quân Nam Hán tiến vào sông.", "南汉水军驶入江中。", "南漢の水軍が川に進入した。"],
	"story_3b": ["Gameplay: reach the signal flag and wait for the right moment.", "Trong game: đến cờ hiệu và chờ thời cơ.", "游戏：前往信号旗，等待时机。", "ゲーム：合図の旗へ進み、機を待て。"],
	"story_4a": ["The tide fell and the Southern Han fleet was defeated.", "Triều rút, thủy quân Nam Hán thất bại.", "潮水退去，南汉水军战败。", "潮が引き、南漢水軍は敗れた。"],
	"story_4b": ["The final duel is fictional, not a documented historical event.", "Trận đấu cuối là hư cấu, không phải sự kiện được sử sách ghi nhận.", "最终决斗是虚构，并非史实。", "最後の一騎打ちは創作であり、史実ではない。"],
	"legacy": ["In 939, Ngô Quyền became king and established his capital at Cổ Loa.", "Năm 939, Ngô Quyền xưng vương, đóng đô ở Cổ Loa.", "939年，吴权称王，定都古螺。", "939年、呉権は王となり古螺に都を置いた。"],
	"enraged": ["The commander changes tactics!", "Chủ tướng đổi chiến thuật!", "主将改变战术！", "指揮官が戦術を変えた！"],
	"pad_controls": ["LS/D-pad Move   X Light   Y Heavy   LB Guard   B Dodge   A Jump   RB Signal", "LS/D-pad Di chuyển   X Chém   Y Mạnh   LB Đỡ   B Né   A Nhảy   RB Hiệu lệnh", "摇杆/方向键 移动   X 轻击   Y 重击   LB 防御   B 闪避   A 跳跃   RB 信号", "スティック/十字 移動   X 攻撃   Y 強攻撃   LB 防御   B 回避   A ジャンプ   RB 合図"],
	"continue": ["Continue", "Tiếp tục", "继续", "続ける"],
	"combo": ["HITS", "ĐÒN", "连击", "ヒット"],
	"fiction": ["Historical fiction · Gameplay events are dramatized", "Hư cấu lịch sử · Các tình tiết chơi được cách điệu", "历史虚构 · 游戏情节经过改编", "歴史フィクション · ゲーム内の展開は脚色です"]
}

func _ready() -> void:
	var sys = SystemFont.new()
	sys.font_names = PackedStringArray(["Noto Sans", "Arial", "PingFang SC", "Hiragino Sans", "Microsoft YaHei", "Yu Gothic", "DejaVu Sans"])
	font = sys

func t(key: String) -> String:
	return COPY[key][game.locale] if COPY.has(key) else key

func label(txt: String, at: Vector2, size: int, color: Color, max_width: float = 1200) -> void:
	var actual = size
	while actual > 12 and font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, actual).x > max_width:
		actual -= 1
	draw_string(font, at, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, actual, color)

func middle(txt: String, y: float, size: int, color: Color, max_width: float = 1180) -> void:
	var actual = size
	while actual > 12 and font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, actual).x > max_width:
		actual -= 1
	var width = font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, actual).x
	draw_string(font, Vector2((1280 - width) / 2, y), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, actual, color)

func panel(r: Rect2, fill: Color) -> void:
	draw_rect(r, INK)
	draw_rect(r.grow(-2), GOLD)
	draw_rect(r.grow(-5), fill)
	for p in [r.position + Vector2(7, 7), Vector2(r.end.x - 7, r.position.y + 7), Vector2(r.position.x + 7, r.end.y - 7), r.end - Vector2(7, 7)]:
		draw_circle(p, 3, GOLD)

func bar(r: Rect2, fraction: float, fill: Color) -> void:
	draw_rect(r, INK)
	draw_rect(r.grow(-2), GOLD)
	var inner = r.grow(-4)
	draw_rect(inner, Color("4e4537"))
	inner.size.x *= clampf(fraction, 0, 1)
	draw_rect(inner, fill)

func _draw() -> void:
	if game == null or font == null or game.hero == null:
		return
	if game.mode in ["intro", "story"]:
		panel(Rect2(32, 22, 415, 83), RED)
		label("BẠCH ĐẰNG 938", Vector2(49, 70), 39, PAPER, 380)
		label(t("fiction"), Vector2(42, 126), 15, INK, 700)
		panel(Rect2(96, 558, 1088, 135), PAPER)
		var page: int = game.story_page
		middle(t("intro1" if page == 0 else "story_%da" % page), 596, 25, INK)
		middle(t("intro2" if page == 0 else "story_%db" % page), 630, 23, INK)
		middle(("START" if game.using_pad else "ENTER") + " · " + t("continue") + "     " + ("BACK" if game.using_pad else "F1") + " · " + LANGS[game.locale], 668, 21, RED)
		return
	panel(Rect2(22, 16, 348, 93), Color("f0d3a0"))
	label(t("hero"), Vector2(36, 44), 21, INK, 270)
	bar(Rect2(36, 54, 320, 23), float(game.hero.hp) / game.hero.max_hp, RED)
	label("%d / %d" % [game.hero.hp, game.hero.max_hp], Vector2(40, 97), 16, INK)
	panel(Rect2(397, 16, 486, 66), INK)
	var objective = "phase%d" % game.phase
	if game.phase == 2 and game.signaled:
		objective = "phase2b"
	middle(t(objective), 55, 22, PAPER, 466)
	panel(Rect2(915, 16, 343, 93), Color("f0d3a0"))
	label(t("tide_label"), Vector2(929, 42), 19, INK)
	var tide_label = "low" if game.tide >= 1 else ("falling" if game.signaled else ("ready" if game.phase == 2 and game.tide_time >= 6 else "high"))
	var ratio = 1.0 - game.tide if game.signaled else (clampf(game.tide_time / 6.0, 0, 1) if game.phase == 2 else 1.0)
	bar(Rect2(929, 51, 315, 17), ratio, TEAL)
	label(t(tide_label).replace(" · E", " · RB") if game.using_pad else t(tide_label), Vector2(929, 94), 17, INK, 310)
	if game.phase == 3 and not game.enemies.is_empty():
		var boss = game.enemies.back()
		middle(t("boss_name"), 123, 19, INK)
		bar(Rect2(425, 132, 430, 16), float(boss.hp) / boss.max_hp, RED)
	if game.notice_time > 0.0:
		panel(Rect2(230, 172, 820, 47), PAPER)
		middle(t(game.notice), 203, 21, INK, 790)
	panel(Rect2(12, 685, 1256, 30), INK)
	label(t("pad_controls" if game.using_pad else "controls"), Vector2(23, 706), 15, PAPER, 1065)
	label(("BACK · " + LANGS[game.locale] + " | START") if game.using_pad else ("F1 · " + LANGS[game.locale] + " | F2 | ESC"), Vector2(1090, 706), 14, GOLD, 170)
	if game.combo_hits >= 2:
		label("%d %s" % [game.combo_hits, t("combo")], Vector2(42, 150), 28, RED)
	if game.strike_flash > 0:
		draw_rect(Rect2(0, 0, 1280, 720), Color(0.8, 0.12, 0.06, game.strike_flash * 0.55))
	if game.mode in ["win", "loss", "pause"]:
		draw_rect(Rect2(0, 0, 1280, 720), Color(0.12, 0.10, 0.08, 0.72))
		panel(Rect2(180, 230, 920, 245), PAPER)
		middle(t("win" if game.mode == "win" else ("loss" if game.mode == "loss" else "paused")), 294, 35, RED, 890)
		if game.mode != "pause":
			middle(t("win2" if game.mode == "win" else "loss2"), 348, 21, INK, 880)
			if game.mode == "win":
				middle(t("legacy"), 382, 19, INK, 880)
			middle(("START · " + t("continue")) if game.using_pad else t("retry"), 430, 23, RED)
		else:
			middle(("START · " + t("continue")) if game.using_pad else t("resume"), 393, 25, RED)
