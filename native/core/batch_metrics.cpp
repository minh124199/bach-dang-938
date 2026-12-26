#include "batch_metrics.hpp"

#include <cassert>

namespace sky::core {
std::size_t count_at_least(const std::int32_t *values, std::size_t size,
        std::int32_t threshold) noexcept {
	assert(values != nullptr || size == 0);
	std::size_t count = 0;
	for (std::size_t i = 0; i < size; ++i) {
		if (values[i] >= threshold) {
			++count;
		}
	}
	return count;
}
} // namespace sky::core
