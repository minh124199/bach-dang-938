extends Node2D
## Bạch Đằng 938: keyboard and gamepad vertical slice.
const Fighter = preload("res://scripts/fighter.gd")
const HUD = preload("res://scripts/hud.gd")
const V2 = "res://assets/art/processed_v02/"
const V3 = "res://assets/art/processed_v03/"
const W: float = 1280.0
const H: float = 720.0
const WORLD_END: float = 2320.0
const SIGNAL_POS = Vector2(1510, 465)
var hero: Fighter
var enemies: Array[Fighter] = []
var world: Node2D
var hud: HUD
var hero_frames: SpriteFrames
var enemy_frames: Dictionary = {}
var art: Dictionary = {}
var phase: int = 0
var mode: String = "intro"
var camera_x: float = 0.0
var stage_time: float = 0.0
var tide_time: float = 0.0
var signaled: bool = false
var tide: float = 0.0
var defeated: int = 0
var strike_flash: float = 0.0
var locale: int = 0
var effects: Array[Dictionary] = []
var crates: Array[Dictionary] = []
var notice: String = ""
var notice_time: float = 0.0
var sound: AudioStreamPlayer
var music: AudioStreamPlayer
var audio_pool: Array[AudioStreamPlayer] = []
var audio_cache: Dictionary = {}
var music_key: String = ""
var muted: bool = false
var using_pad: bool = false
var buffered: String = ""
var buffer_left: float = 0.0
var combo_step: int = 0
var combo_hits: int = 0
var combo_left: float = 0.0
var hitstop: float = 0.0
var shake: float = 0.0
var story_page: int = 0
var boss_enraged: bool = false
var boss_pattern: int = 0
var boss_sweep: bool = false


func _ready() -> void:
	_setup_input()
	_load_art()
	world = Node2D.new()
	add_child(world)
	var layer = CanvasLayer.new()
	add_child(layer)
	hud = HUD.new()
	hud.game = self
	layer.add_child(hud)
	sound = AudioStreamPlayer.new()
	sound.volume_db = -13.0
	add_child(sound)
	for i in range(5):
		var voice = AudioStreamPlayer.new()
		voice.volume_db = -12.0
		add_child(voice)
		audio_pool.append(voice)
	music = AudioStreamPlayer.new()
	music.volume_db = -18.0
	add_child(music)
	reset_game()
	mode = "intro"
	world.visible = false

func _setup_input() -> void:
	var keys = {"left": [KEY_A, KEY_LEFT], "right": [KEY_D, KEY_RIGHT], "up": [KEY_W, KEY_UP], "down": [KEY_S, KEY_DOWN], "light": [KEY_J], "heavy": [KEY_K], "guard": [KEY_L], "dash": [KEY_SHIFT], "jump": [KEY_SPACE], "signal": [KEY_E], "start": [KEY_ENTER], "restart": [KEY_R], "pause": [KEY_ESCAPE], "language": [KEY_F1], "mute": [KEY_F2]}
	for action in keys:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for key in keys[action]:
			var event = InputEventKey.new()
			event.physical_keycode = key
			InputMap.action_add_event(action, event)

	for action in ["left", "right", "up", "down"]:
		InputMap.action_set_deadzone(action, 0.22)
	var buttons = {"light": JOY_BUTTON_X, "heavy": JOY_BUTTON_Y, "jump": JOY_BUTTON_A, "dash": JOY_BUTTON_B, "guard": JOY_BUTTON_LEFT_SHOULDER, "signal": JOY_BUTTON_RIGHT_SHOULDER, "start": JOY_BUTTON_START, "pause": JOY_BUTTON_START, "language": JOY_BUTTON_BACK, "left": JOY_BUTTON_DPAD_LEFT, "right": JOY_BUTTON_DPAD_RIGHT, "up": JOY_BUTTON_DPAD_UP, "down": JOY_BUTTON_DPAD_DOWN}
	for action in buttons:
		var event = InputEventJoypadButton.new()
		event.device = -1
		event.button_index = buttons[action]
		InputMap.action_add_event(action, event)
	for action in ["left", "right", "up", "down"]:
		var event = InputEventJoypadMotion.new()
		event.device = -1
		event.axis = JOY_AXIS_LEFT_X if action in ["left", "right"] else JOY_AXIS_LEFT_Y
		event.axis_value = -1.0 if action in ["left", "up"] else 1.0
		InputMap.action_add_event(action, event)

func _input(event: InputEvent) -> void:
	if event is InputEventJoypadButton or (event is InputEventJoypadMotion and absf(event.axis_value) > 0.35):
		using_pad = true
	elif event is InputEventKey and event.pressed:
		using_pad = false

func _load_art() -> void:
	hero_frames = load(V2 + "resources/ngo_quyen.tres").duplicate() as SpriteFrames
	var extra = load(V3 + "resources/ngo_quyen.tres") as SpriteFrames
	for anim in extra.get_animation_names():
		if hero_frames.has_animation(anim):
			continue
		hero_frames.add_animation(anim)
		hero_frames.set_animation_speed(anim, extra.get_animation_speed(anim))
		hero_frames.set_animation_loop(anim, extra.get_animation_loop(anim))
		for i in range(extra.get_frame_count(anim)):
			hero_frames.add_frame(anim, extra.get_frame_texture(anim, i), extra.get_frame_duration(anim, i))
	for kind in ["swordsman", "spearman", "shield_bearer", "boss"]:
		var resource_name = "luu_hoang_thao" if kind == "boss" else kind
		enemy_frames[kind] = load(V3 + "resources/" + resource_name + ".tres")
	enemy_frames["swordsman"] = preload("res://assets/art/upgrade_v04/swordsman.tres")
	# Reuse existing boss keyframes, but give the warning and sweep distinct timing.
	var boss_art = (enemy_frames["boss"] as SpriteFrames).duplicate() as SpriteFrames
	boss_art.add_animation("windup")
	boss_art.set_animation_loop("windup", false)
	boss_art.set_animation_speed("windup", 1.0)
	boss_art.add_frame("windup", boss_art.get_frame_texture("attack", 0))
	boss_art.add_animation("sweep")
	boss_art.set_animation_loop("sweep", false)
	boss_art.set_animation_speed("sweep", 10.0)
	for i in range(boss_art.get_frame_count("attack")):
		boss_art.add_frame("sweep", boss_art.get_frame_texture("attack", i), 2.0 if i == 0 else 1.0)
	enemy_frames["boss"] = boss_art
	var files = {"sky": "environment/parallax/sky_sun_clouds.png", "mountains": "environment/parallax/mountains.png", "forest": "environment/parallax/forest_bamboo.png", "water": "environment/parallax/river_surface.png", "stakes": "environment/tide/exposed_stakes.png", "high": "environment/tide/high_tide.png", "low": "environment/tide/low_tide.png", "reeds": "environment/parallax/foreground_reeds_stakes.png", "edge": "environment/tiles/earth_grass_a.png", "ship": "props/ship_intact.png", "ship_broken": "props/ship_damaged.png", "ship_fire": "props/ship_burning.png", "crate": "props/crate.png", "flag": "props/flag.png", "impact": "effects/impact/impact_002.png", "splash": "effects/water_splash/water_splash_005.png"}
	for key in files:
		art[key] = load(V2 + files[key])
	art["opening"] = preload("res://assets/art/slice/opening.png")
	art["sand"] = preload("res://assets/art/slice/sand.png")
	art["debris"] = preload("res://assets/art/slice/crate_debris.png")
	art["strategy"] = preload("res://assets/art/upgrade_v04/strategy.png")
	art["prepare_stakes"] = preload("res://assets/art/upgrade_v04/prepare_stakes.png")
	art["fleet_arrives"] = preload("res://assets/art/upgrade_v04/fleet_arrives.png")
	art["battle"] = preload("res://assets/art/upgrade_v04/battle.png")
	art["victory"] = preload("res://assets/art/upgrade_v04/victory.png")

func reset_game() -> void:
	for child in world.get_children():
		world.remove_child(child)
		child.queue_free()
	enemies.clear()
	effects.clear()
	crates = [{"pos": Vector2(460, 600), "broken": false}, {"pos": Vector2(1640, 600), "broken": false}]
	phase = 0
	mode = "play"
	camera_x = 0.0
	stage_time = 0.0
	tide_time = 0.0
	signaled = false
	tide = 0.0
	defeated = 0
	notice = ""
	notice_time = 0.0
	strike_flash = 0.0
	buffered = ""
	buffer_left = 0.0
	combo_step = 0
	combo_hits = 0
	combo_left = 0.0
	hitstop = 0.0
	shake = 0.0
	position = Vector2.ZERO
	story_page = 0
	boss_enraged = false
	boss_pattern = 0
	boss_sweep = false
	world.position = Vector2.ZERO
	hero = Fighter.new()
	hero.setup(hero_frames, "hero", 100, 0.48)
	hero.position = Vector2(210, 575)
	world.add_child(hero)
	_spawn("swordsman", Vector2(800, 520), 44)
	_spawn("spearman", Vector2(990, 610), 52)
	world.visible = true

func _spawn(kind: String, at: Vector2, health: int) -> void:
	var f = Fighter.new()
	f.setup(enemy_frames[kind], kind, health, 0.64 if kind == "boss" else 0.45)
	f.position = at
	f.facing = -1
	f.cooldown = 0.5
	world.add_child(f)
	enemies.append(f)

func _physics_process(dt: float) -> void:
	if Input.is_action_just_pressed("mute"):
		muted = not muted
		music.volume_db = -80.0 if muted else -18.0
	if Input.is_action_just_pressed("language"):
		locale = (locale + 1) % 4
	if Input.is_action_just_pressed("restart"):
		reset_game()
	if mode == "intro" and Input.is_action_just_pressed("start"):
		story_page += 1
		_play_sound("ui")
		if story_page >= 3:
			mode = "play"
	elif mode == "story" and Input.is_action_just_pressed("start"):
		mode = "play"
		_play_sound("ui")
	elif (mode == "win" or mode == "loss") and Input.is_action_just_pressed("start"):
		reset_game()
	elif Input.is_action_just_pressed("pause"):
		if mode == "play":
			mode = "pause"
		elif mode == "pause":
			mode = "play"
	world.visible = mode not in ["intro", "story"]
	_music_update()
	world.process_mode = Node.PROCESS_MODE_DISABLED if mode != "play" or hitstop > 0.0 else Node.PROCESS_MODE_INHERIT
	if mode == "play":
		for action in ["light", "heavy", "dash", "jump"]:
			if Input.is_action_just_pressed(action):
				buffered = action
				buffer_left = 0.20
		if hitstop > 0.0:
			hitstop = maxf(0.0, hitstop - dt)
			hud.queue_redraw()
			return
		buffer_left = maxf(0.0, buffer_left - dt)
		if buffer_left <= 0.0:
			buffered = ""
		combo_left = maxf(0.0, combo_left - dt)
		if combo_left <= 0.0:
			combo_hits = 0
			combo_step = 0
		shake = move_toward(shake, 0.0, dt * 42.0)
		position = Vector2(sin(stage_time * 95.0), cos(stage_time * 117.0)) * shake
		stage_time += dt
		notice_time = maxf(0.0, notice_time - dt)
		strike_flash = maxf(0.0, strike_flash - dt)
		if phase >= 2:
			tide_time += dt
		if signaled:
			tide = minf(1.0, tide + dt / 3.0)
		_update_hero(dt)
		if hitstop <= 0.0:
			for f in enemies:
				_update_enemy(f, dt)
				if hitstop > 0.0:
					break
		_update_phase()
		for i in range(effects.size() - 1, -1, -1):
			effects[i]["ttl"] -= dt
			if effects[i]["ttl"] <= 0.0:
				effects.remove_at(i)
		camera_x = lerpf(camera_x, clampf(hero.position.x - 490.0, 0, WORLD_END - W), minf(1.0, dt * 6.0))
		world.position.x = -camera_x
		if hero.dead and hero.remaining <= 0.0:
			mode = "loss"
	if mode != "play":
		position = Vector2.ZERO
	queue_redraw()
	hud.queue_redraw()

func _move(f: Fighter, direction: Vector2, speed: float, dt: float) -> void:
	f.position += direction * speed * dt
	var limit: float = 1110.0 if phase == 0 else WORLD_END - 65.0
	f.position.x = clampf(f.position.x, 65.0, limit if f == hero else WORLD_END - 50.0)
	f.position.y = clampf(f.position.y, 466.0, 650.0)

func _update_hero(dt: float) -> void:
	hero.tick(dt)
	if hero.dead:
		return
	var dir = Input.get_vector("left", "right", "up", "down")
	if Input.is_action_just_pressed("signal") and phase == 2 and not signaled:
		if hero.position.distance_to(SIGNAL_POS) <= 145.0 and tide_time >= 6.0:
			_trigger_tide()
		else:
			_set_notice("wait" if tide_time < 6.0 else "near")
	if hero.state == "light" or hero.state == "heavy":
		if not hero.hit_sent and hero.elapsed >= (0.12 if hero.state == "light" else 0.30):
			hero.hit_sent = true
			_player_strike(hero.state == "heavy")
		if hero.hit_sent and hero.remaining <= 0.19 and buffered == "light" and hero.state == "light":
			combo_step = (combo_step % 3) + 1
			combo_left = 1.4
			buffered = ""
			hero.begin("light", "light_attack", 0.42 if combo_step < 3 else 0.52)
			return
		if hero.remaining > 0.0 and not (hero.hit_sent and hero.remaining <= 0.12 and buffered == "dash" and hero.cooldown <= 0.0):
			return
	elif hero.state == "dash" and hero.remaining > 0.0:
		_move(hero, hero.move_dir, 485.0, dt)
		return
	elif hero.state == "jump" and hero.remaining > 0.0:
		_move(hero, hero.move_dir, 150.0, dt)
		hero.jump_height = sin(clampf(hero.elapsed / 0.75, 0.0, 1.0) * PI) * 55.0
		return
	elif hero.state == "jump":
		hero.jump_height = 0.0
		hero.begin("land", "land", 0.14)
		_play_sound("land")
		return
	elif hero.remaining > 0.0 and hero.state != "guard":
		return
	if absf(dir.x) > 0.1:
		hero.facing = 1 if dir.x > 0 else -1
	if buffered == "light":
		buffered = ""
		combo_step = 1
		combo_left = 1.4
		hero.begin("light", "light_attack", 0.46)
	elif buffered == "heavy":
		buffered = ""
		combo_step = 0
		hero.begin("heavy", "heavy_attack", 0.70)
	elif buffered == "dash" and hero.cooldown <= 0.0:
		buffered = ""
		_play_sound("dash")
		hero.move_dir = dir.normalized() if dir.length() > 0.1 else Vector2(hero.facing, 0)
		hero.invulnerable = 0.32
		hero.cooldown = 0.65
		hero.begin("dash", "dodge", 0.34)
	elif buffered == "jump":
		buffered = ""
		_play_sound("jump")
		hero.move_dir = dir
		hero.begin("jump", "jump", 0.75)
	elif Input.is_action_pressed("guard"):
		if hero.state != "guard":
			hero.begin("guard", "block", 0.25)
	else:
		hero.state = "move" if dir.length() > 0.1 else "idle"
		hero.remaining = 0.0
		hero.play_anim("run" if hero.state == "move" else "idle")
		_move(hero, dir * Vector2(1.0, 0.75), 245.0, dt)


func _player_strike(heavy: bool) -> void:
	var reach: float = 175.0 if heavy else 135.0
	var damage: int = 32 if heavy else (28 if combo_step == 3 else 22)
	var hit = false
	for f in enemies:
		var delta = f.position - hero.position
		if not f.dead and absf(delta.y) < 68 and absf(delta.x) <= reach and delta.x * hero.facing >= -24:
			var amount = damage
			if f.kind == "shield_bearer" and not heavy and f.state != "attack":
				amount = 8
			if f.damage(amount, hero.position.x):
				hit = true
				combo_hits += 1
				combo_left = 1.4
				_add_effect("impact", f.position - Vector2(0, 75), 0.28)
				if f.dead:
					defeated += 1
	for crate in crates:
		var delta: Vector2 = crate["pos"] - hero.position
		if not crate["broken"] and absf(delta.y) < 65 and absf(delta.x) <= reach and delta.x * hero.facing >= -24:
			crate["broken"] = true
			_play_sound("break")
			hero.hp = mini(hero.max_hp, hero.hp + 12)
			_add_effect("impact", crate["pos"] - Vector2(0, 35), 0.25)
			hit = true
	if hit:
		hitstop = 0.085 if heavy or combo_step == 3 else 0.045
		shake = 7.0 if heavy else 3.0
	_play_sound("hit" if hit else "swing")

func _update_enemy(f: Fighter, dt: float) -> void:
	f.tick(dt)
	if f.dead or hero.dead:
		return
	var d = hero.position - f.position
	var reach: float = 150.0 if f.kind == "boss" or f.kind == "spearman" else 112.0
	if f.kind == "boss":
		if not boss_enraged and f.hp <= f.max_hp / 2.0:
			boss_enraged = true
			_set_notice("enraged")
			_play_sound("warning")
		if boss_sweep and f.state in ["windup", "attack"]:
			reach = 205.0
	if f.state == "windup":
		if f.remaining <= 0.0:
			f.begin("attack", "sweep" if f.kind == "boss" and boss_sweep else "attack", 0.44 if f.kind != "boss" else (0.62 if boss_sweep else 0.48))
		return
	if f.state == "attack":
		if not f.hit_sent and f.elapsed >= (0.22 if f.kind == "boss" and boss_sweep else 0.15):
			f.hit_sent = true
			if f.kind == "boss" and boss_sweep:
				_add_effect("impact", f.position + Vector2(f.facing * 110, -55), 0.32)
				shake = maxf(shake, 4.0)
			if absf(d.x) <= reach + 15 and absf(d.y) < (90.0 if f.kind == "boss" and boss_sweep else 58.0) and d.x * f.facing >= -20 and hero.jump_height < 28:
				_enemy_strike(f)
		if f.remaining > 0.0:
			return
		f.cooldown = 0.65 if f.kind == "boss" and boss_enraged else (1.0 if f.kind == "boss" else 1.25)
		f.begin("recover", "idle", 0.50 if f.kind == "boss" else 0.18)
		return
	elif f.remaining > 0.0:
		return
	if absf(d.x) > 5.0:
		f.facing = 1 if d.x > 0.0 else -1
	if absf(d.x) <= reach - 15 and absf(d.y) < 38 and f.cooldown <= 0.0:
		if f.kind == "boss":
			boss_pattern += 1
			boss_sweep = boss_pattern % 2 == 0
			f.warning_reach = 220.0 if boss_sweep else 165.0
			_play_sound("warning")
		if f.kind != "boss":
			f.warning_reach = reach + 15.0
		f.begin("windup", "windup" if f.sprite.sprite_frames.has_animation("windup") else "idle", 0.48 if f.kind != "boss" else (0.52 if boss_enraged else 0.75))
	elif absf(d.x) > reach - 28 or absf(d.y) > 30:
		f.state = "move"
		f.play_anim("move")
		_move(f, d.normalized() * Vector2(1.0, 0.72), 95.0 if f.kind == "boss" else 82.0, dt)
	else:
		f.state = "idle"
		f.play_anim("idle")
	# Light separation prevents complete stacking of live enemies.
	for other in enemies:
		if other != f and not other.dead:
			var separation = f.position - other.position
			if separation.length() > 0.01 and separation.length() < 42.0:
				_move(f, separation.normalized(), 32.0, dt)

func _enemy_strike(f: Fighter) -> void:
	if hero.invulnerable > 0.0:
		return
	var front = (f.position.x - hero.position.x) * hero.facing >= -12.0
	if hero.state == "guard" and front:
		if hero.elapsed < 0.23:
			hero.begin("parry", "parry", 0.35)
			hero.invulnerable = 0.3
			if f.damage(18, hero.position.x) and f.dead:
				defeated += 1
			_set_notice("parry")
			hitstop = 0.10
			shake = 5.0
			_play_sound("parry")
		else:
			hero.hp = maxi(1, hero.hp - 2)
		_add_effect("impact", hero.position - Vector2(0, 85), 0.24)
		_play_sound("block")
	elif hero.damage((22 if boss_sweep else 17) if f.kind == "boss" else 9, f.position.x):
		strike_flash = 0.12
		shake = 6.0
		combo_hits = 0
		combo_step = 0
		combo_left = 0.0
		_play_sound("hit")

func _all_defeated() -> bool:
	for f in enemies:
		if not f.dead:
			return false
	return true

func _update_phase() -> void:
	if phase == 0 and _all_defeated():
		phase = 1
		_set_notice("advance")
	elif phase == 1 and hero.position.x >= 1230.0:
		phase = 2
		tide_time = 0.0
		_spawn("shield_bearer", Vector2(1780, 510), 64)
		_spawn("spearman", Vector2(1970, 560), 52)
		_spawn("swordsman", Vector2(2110, 620), 44)
		_set_notice("signal")
		mode = "story"
		story_page = 3
	elif phase == 2 and signaled and tide >= 1.0 and _all_defeated():
		phase = 3
		hero.hp = mini(100, hero.hp + 28)
		_spawn("boss", Vector2(2110, 560), 180)
		_set_notice("boss")
		mode = "story"
		story_page = 4
	elif phase == 3 and _all_defeated():
		# Keep the last defeat animation visible before the ending.
		if enemies.back().remaining <= 0.0 and not hero.dead:
			mode = "win"

func _trigger_tide() -> void:
	signaled = true
	_set_notice("tide")
	_play_sound("tide")
	for f in enemies:
		if not f.dead:
			f.invulnerable = 0.0
			var damage: int = 40 if f.position.y < 545.0 else 18
			if f.damage(damage, f.position.x + 10) and f.dead:
				defeated += 1
			_add_effect("splash", f.position, 0.7)

func _set_notice(key: String) -> void:
	notice = key
	notice_time = 3.0

func _add_effect(kind: String, at: Vector2, life: float) -> void:
	effects.append({"kind": kind, "pos": at, "ttl": life, "life": life})

func _play_sound(kind: String) -> void:
	if muted:
		return
	if not audio_cache.has(kind):
		audio_cache[kind] = load("res://assets/audio/" + kind + ".wav")
	for voice in audio_pool:
		if not voice.playing:
			voice.stream = audio_cache[kind]
			voice.play()
			return
	audio_pool[0].stream = audio_cache[kind]
	audio_pool[0].play()

func _music_update() -> void:
	var key = "intro" if mode in ["intro", "story"] else ("victory" if mode == "win" else ("boss" if phase == 3 else "battle"))
	if key == music_key:
		return
	music_key = key
	var track = load("res://assets/audio/" + "music_" + key + ".wav") as AudioStreamWAV
	track = track.duplicate() as AudioStreamWAV
	track.loop_mode = AudioStreamWAV.LOOP_FORWARD
	track.loop_begin = 0
	track.loop_end = int(track.get_length() * track.mix_rate)
	music.stream = track
	music.play()

func _strip(key: String, y: float, h: float, scroll: float) -> void:
	var tex: Texture2D = art[key]
	var width: float = h * float(tex.get_width()) / tex.get_height()
	var x: float = -fposmod(camera_x * scroll, width)
	while x < W:
		draw_texture_rect(tex, Rect2(x, y, width + 1.0, h), false)
		x += width

func _prop(key: String, x: float, bottom: float, h: float) -> void:
	var tex: Texture2D = art[key]
	var width = h * float(tex.get_width()) / tex.get_height()
	draw_texture_rect(tex, Rect2(x - camera_x - width / 2.0, bottom - h, width, h), false)

func _draw() -> void:
	if art.is_empty():
		return
	if mode in ["intro", "story"]:
		draw_rect(Rect2(0, 0, W, H), Color("e8cea0"))
		var pages = ["opening", "strategy", "prepare_stakes", "fleet_arrives", "battle"]
		var tex: Texture2D = art[pages[clampi(story_page, 0, 4)]]
		if story_page == 0:
			draw_texture_rect(tex, Rect2(0, 0, W, H), false)
		else:
			var size = tex.get_size() * minf(1000.0 / tex.get_width(), 425.0 / tex.get_height())
			draw_texture_rect(tex, Rect2(Vector2((W - size.x) / 2, 122), size), false)
		return
	draw_rect(Rect2(0, 0, W, H), Color("e8cea0"))
	_strip("sky", 42, 139, 0.10)
	_strip("mountains", 160, 135, 0.19)
	_strip("forest", 220, 144, 0.35)
	draw_rect(Rect2(0, 334, W, 118), Color("3d766d"))
	_strip("water", 335, 88, 0.48)
	var ship_key = "ship_fire" if tide > 0.8 else ("ship_broken" if tide > 0.3 else "ship")
	_prop(ship_key, 1190, 401 + tide * 19, 160)
	_prop(ship_key, 1750, 414 + tide * 18, 184)
	_prop("ship" if not signaled else "ship_broken", 2200, 396, 140)
	_strip("stakes", 385, 82, 0.7)
	# Foreground water masks the stake tips at high tide; moving down exposes them.
	_strip("high", 365 + 61 * tide, 86 - 40 * tide, 0.7)
	draw_rect(Rect2(0, 449, W, 271), Color("c6a36a"))
	var x = -fposmod(camera_x, 512.0)
	while x < W:
		draw_texture_rect(art["sand"], Rect2(x, 449, 513, 271), false)
		x += 512.0
	_strip("edge", 681, 49, 1.0)
	for crate in crates:
		var p: Vector2 = crate["pos"]
		_prop("debris" if crate["broken"] else "crate", p.x, p.y, 29 if crate["broken"] else 65)
	if phase >= 1:
		_prop("flag", SIGNAL_POS.x, SIGNAL_POS.y, 105)
		var p = SIGNAL_POS - Vector2(camera_x, 0)
		draw_arc(p, 34, 0, TAU, 36, Color("e5b34a") if tide_time >= 6 and not signaled else Color("786a48"), 3, true)
	if phase == 0:
		var gx = 1110.0 - camera_x
		draw_line(Vector2(gx, 455), Vector2(gx, 668), Color(0.55, 0.24, 0.17, 0.8), 5)
	for fx in effects:
		var p: Vector2 = fx["pos"] - Vector2(camera_x, 0)
		var size: float = 95.0 if fx["kind"] == "impact" else 130.0
		var a: float = fx["ttl"] / fx["life"]
		draw_texture_rect(art[fx["kind"]], Rect2(p - Vector2(size / 2, size / 2), Vector2(size, size)), false, Color(1, 1, 1, a))
