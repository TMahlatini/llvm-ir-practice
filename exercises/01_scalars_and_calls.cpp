#include <cstdint>
#include <cstdio>

volatile int global_sink = 0;

extern "C" int add_i32(int left, int right) {
    return left + right;
}

__attribute__((noinline)) std::int64_t widen_mix(int value, std::uint8_t scale) {
    std::int64_t widened = value;
    std::int64_t scaled = static_cast<std::int64_t>(scale) * 17;
    return (widened << 2) + scaled;
}

__attribute__((noinline)) double arithmetic_chain(double x, double y) {
    double product = x * y;
    double quotient = product / 3.0;
    return quotient + 1.5;
}

int main() {
    int sum = add_i32(20, 22);
    std::int64_t mixed = widen_mix(sum, 3);
    double floating = arithmetic_chain(2.0, 9.0);

    global_sink = static_cast<int>(mixed + static_cast<int>(floating));
    std::printf("sum=%d mixed=%lld floating=%.2f sink=%d\n",
                sum,
                static_cast<long long>(mixed),
                floating,
                global_sink);
}
