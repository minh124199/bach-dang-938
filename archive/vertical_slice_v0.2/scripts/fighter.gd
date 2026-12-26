extends Node2D
## Visual animation and combat state. World position is the foot anchor.

var sprite: AnimatedSprite2D
var hp: int = 100
var max_hp: int = 100
var facing: int = 1
var kind: String = "hero"
var state: String = "idle"
var remaining: float = 0.0
var elapsed: float = 0.0
var cooldown: float = 0.0
var invulnerable: float = 0.0
var hit_sent: bool = false
var dead: bool = false
var height_scale: float = 0.46
var move_dir: Vector2 = Vector2.RIGHT
var jump_height: float = 0.0
var warning_reach: float = 127.0

func setup(frames: SpriteFrames, role: String, health: int, art_scale: float) -> void:
	kind = role
	hp = health
	max_hp = health
	height_scale = art_scale
	sprite = AnimatedSprite2D.new()
	sprite.sprite_frames = frames
	sprite.scale = Vector2.ONE * art_scale
	sprite.position = Vector2(0, -192 * art_scale)
	add_child(sprite)
	play_anim("idle")

func play_anim(anim: String, restart: bool = false) -> void:
	if not sprite.sprite_frames.has_animation(anim):
		return
	if restart:
		sprite.stop()
	if sprite.animation != anim or not sprite.is_playing():
		sprite.play(anim)
		if sprite.sprite_frames.get_animation_loop(anim):
			sprite.speed_scale = 1.0

func begin(next_state: String, animation: String, duration: float) -> void:
	state = next_state
	remaining = duration
	elapsed = 0.0
	hit_sent = false
	play_anim(animation, true)
	if sprite.sprite_frames.has_animation(animation) and not sprite.sprite_frames.get_animation_loop(animation):
		var total: float = 0.0
		for i in range(sprite.sprite_frames.get_frame_count(animation)):
			total += sprite.sprite_frames.get_frame_duration(animation, i)
		sprite.speed_scale = total / maxf(0.01, sprite.sprite_frames.get_animation_speed(animation) * duration)
	else:
		sprite.speed_scale = 1.0

func tick(dt: float) -> void:
	cooldown = maxf(0.0, cooldown - dt)
	invulnerable = maxf(0.0, invulnerable - dt)
	if remaining > 0.0:
		remaining = maxf(0.0, remaining - dt)
		elapsed += dt
	z_index = int(position.y)
	sprite.flip_h = facing < 0
	sprite.position.y = -192 * height_scale - jump_height
	sprite.modulate = Color(1.0, 0.75, 0.68) if invulnerable > 0.0 and not dead and state == "hurt" else Color.WHITE
	queue_redraw()

func damage(amount: int, from_x: float) -> bool:
	if dead or invulnerable > 0.0:
		return false
	hp = maxi(0, hp - amount)
	jump_height = 0.0
	if hp == 0:
		dead = true
		begin("dead", "death" if kind == "hero" else "defeat", 1.0)
	else:
		invulnerable = 0.25
		position.x += 18.0 if position.x >= from_x else -18.0
		begin("hurt", "hurt", 0.28)
	return true

func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.28))
	draw_circle(Vector2.ZERO, 35.0 if kind != "boss" else 48.0, Color(0.16, 0.13, 0.10, 0.30))
	draw_set_transform(Vector2.ZERO)
	if kind != "hero" and not dead:
		var width: float = 92.0 if kind == "boss" else 58.0
		var y: float = -205.0 if kind == "boss" else -162.0
		draw_rect(Rect2(-width / 2 - 2, y - 2, width + 4, 9), Color("292620"))
		draw_rect(Rect2(-width / 2, y, width * float(hp) / max_hp, 5), Color("b84b35"))
	if state == "windup" and not dead:
		var radius: float = 64.0 if kind == "boss" else 45.0
		draw_arc(Vector2.ZERO, radius, 0, TAU, 40, Color("e8b747"), 3.0, true)
		var reach: float = warning_reach
		draw_rect(Rect2(0.0 if facing > 0 else -reach, -35, reach, 70), Color(0.85, 0.28, 0.13, 0.16))
