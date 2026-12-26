#include "batch_metrics.hpp"

#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>

int main() {
	using sky::core::count_at_least;
	const std::array<std::int32_t, 6> values = { -5, 0, 2, 2, 7, 10 };
	const auto check = [](bool passed, const char *name) {
		if (!passed) {
			std::cerr << "FAIL: " << name << '\n';
			std::exit(EXIT_FAILURE);
		}
	};
	check(count_at_least(nullptr, 0, 0) == 0, "empty");
	check(count_at_least(values.data(), values.size(), 2) == 4, "inclusive threshold");
	check(count_at_least(values.data(), values.size(), 11) == 0, "none");
	check(count_at_least(values.data(), values.size(), -5) == 6, "all");
	const std::array<std::int32_t, 2> extremes = {
		std::numeric_limits<std::int32_t>::min(), std::numeric_limits<std::int32_t>::max()
	};
	check(count_at_least(extremes.data(), extremes.size(), 0) == 1, "integer extremes");
	std::cout << "PASS: 5 portable C++ core cases (no Godot integration).\n";
	return EXIT_SUCCESS;
}
