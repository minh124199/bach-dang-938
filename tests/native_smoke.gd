extends SceneTree
## godot --headless --path . --script res://tests/native_smoke.gd -- --require-native
const Metrics = preload("res://scripts/native_metrics.gd")

func _initialize() -> void:
	var fallback := Metrics.new(false)
	var candidate := Metrics.new(true)
	var args := OS.get_cmdline_user_args()
	if ("--require-native" in args and not candidate.is_native_available()) or ("--require-fallback" in args and candidate.is_native_available()):
		push_error("Unexpected backend availability")
		quit(1)
		return
	var data := PackedInt32Array([-5, 0, 2, 2, 7, 10])
	var thresholds: Array[int] = [-2147483649, -5, 2, 11, 2147483648]
	var expected: Array[int] = [6, 6, 4, 0, 0]
	for i in thresholds.size():
		if fallback.count_at_least(data, thresholds[i]) != expected[i] or candidate.count_at_least(data, thresholds[i]) != expected[i]:
			push_error("Parity failure at threshold %s" % thresholds[i])
			quit(1)
			return
	if candidate.count_at_least(PackedInt32Array(), 0) != 0 or fallback.count_at_least(PackedInt32Array(), 0) != 0:
		push_error("Empty input failure")
		quit(1)
		return
	print("PASS: native/fallback parity; native active = ", candidate.is_native_available())
	quit(0)
