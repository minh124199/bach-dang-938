class_name NativeMetrics
extends RefCounted
## Optional adapter demonstration. No native class is required to parse this script.

const NATIVE_CLASS: StringName = &"SkyNativeMetrics"
const MIN_INT32: int = -2147483648
const MAX_INT32: int = 2147483647

var _native: Object


func _init(use_native: bool = true) -> void:
	if use_native and ClassDB.class_exists(NATIVE_CLASS) and ClassDB.can_instantiate(NATIVE_CLASS):
		_native = ClassDB.instantiate(NATIVE_CLASS)


func count_at_least(values: PackedInt32Array, threshold: int) -> int:
	# GDScript int is wider than int32; avoid narrowing at the boundary.
	if threshold < MIN_INT32:
		return values.size()
	if threshold > MAX_INT32:
		return 0
	if is_instance_valid(_native):
		return int(_native.call(&"count_at_least", values, threshold))
	var count: int = 0
	for value in values:
		if value >= threshold:
			count += 1
	return count

func is_native_available() -> bool:
	return is_instance_valid(_native)
