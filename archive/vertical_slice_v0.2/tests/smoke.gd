extends SceneTree
## Run with: godot --headless --path . --script res://tests/smoke.gd
func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var scene = load("res://scenes/arena.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	scene.set_physics_process(false)
	assert(scene.hero_frames.has_animation("idle"))
	assert(scene.hero_frames.has_animation("jump"))
	assert(scene.enemies.size() == 2)
	assert(scene.enemy_frames["swordsman"].has_animation("windup"))
	assert(scene.enemy_frames["swordsman"].get_frame_count("attack") == 2)
	assert(scene.enemy_frames["boss"].has_animation("sweep"))
	var has_pad = false
	for event in InputMap.action_get_events("light"):
		if event is InputEventJoypadButton:
			has_pad = true
	assert(has_pad)
	assert(scene.hero.hp == 100)
	# Check actual attack range and state transition, without needing a keyboard.
	var target = scene.enemies[0]
	scene.hero.position = target.position - Vector2(80, 0)
	scene.hero.facing = 1
	scene._player_strike(true)
	assert(target.hp == 12)
	for f in scene.enemies:
		f.invulnerable = 0
		f.damage(1000, scene.hero.position.x)
	scene._update_phase()
	assert(scene.phase == 1)
	scene.hero.position.x = 1240
	scene._update_phase()
	assert(scene.phase == 2 and scene.enemies.size() == 5 and scene.mode == "story")
	scene.mode = "play"
	scene._trigger_tide()
	assert(scene.signaled)
	for f in scene.enemies:
		f.invulnerable = 0
		f.damage(1000, scene.hero.position.x)
	scene.tide = 1
	scene._update_phase()
	assert(scene.phase == 3 and scene.enemies.back().kind == "boss" and scene.mode == "story")
	scene.mode = "play"
	var boss = scene.enemies.back()
	boss.damage(1000, scene.hero.position.x)
	boss.remaining = 0
	scene._update_phase()
	assert(scene.mode == "win")
	scene.reset_game()
	assert(scene.phase == 0 and scene.hero.hp == 100 and not scene.signaled)
	print("BACH DANG SMOKE: PASS")
	quit(0)
