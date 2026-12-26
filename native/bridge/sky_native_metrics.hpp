#pragma once

#include <godot_cpp/classes/ref_counted.hpp>
#include <godot_cpp/variant/packed_int32_array.hpp>
#include <cstdint>

namespace godot {
class SkyNativeMetrics : public RefCounted {
	GDCLASS(SkyNativeMetrics, RefCounted)

protected:
	static void _bind_methods();

public:
	// Synchronous, read-only batch. Returns a count; threshold is int32.
	std::int64_t count_at_least(const PackedInt32Array &values, std::int32_t threshold) const;
};
} // namespace godot
