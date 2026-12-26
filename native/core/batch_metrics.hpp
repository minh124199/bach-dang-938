#pragma once

#include <cstddef>
#include <cstdint>

namespace sky::core {
// The caller owns a readable buffer of size elements for the duration of the call.
// Empty input may be null. Nonempty null input is a caller contract violation.
[[nodiscard]] std::size_t count_at_least(const std::int32_t *values, std::size_t size,
        std::int32_t threshold) noexcept;
} // namespace sky::core
