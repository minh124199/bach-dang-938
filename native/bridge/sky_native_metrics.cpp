#include "sky_native_metrics.hpp"
#include "batch_metrics.hpp"

#include <godot_cpp/core/class_db.hpp>

namespace godot {
void SkyNativeMetrics::_bind_methods() {
	ClassDB::bind_method(D_METHOD("count_at_least", "values", "threshold"),
			&SkyNativeMetrics::count_at_least);
}

std::int64_t SkyNativeMetrics::count_at_least(const PackedInt32Array &values,
		std::int32_t threshold) const {
	// Borrow only during this synchronous call. Never retain or mutate the buffer.
	return static_cast<std::int64_t>(sky::core::count_at_least(values.ptr(),
			static_cast<std::size_t>(values.size()), threshold));
}
} // namespace godot
