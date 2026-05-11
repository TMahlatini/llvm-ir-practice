#include <cstdint>
#include <cstdio>

using Vec4i = int __attribute__((vector_size(16)));

volatile int vector_sink = 0;

__attribute__((noinline)) Vec4i add_vectors(Vec4i left, Vec4i right) {
    return left + right;
}

__attribute__((noinline)) Vec4i shuffle_even_lanes(Vec4i left, Vec4i right) {
    return __builtin_shufflevector(left, right, 0, 2, 4, 6);
}

__attribute__((noinline)) int bit_intrinsics(std::uint32_t value) {
    int popcount = __builtin_popcount(value);
    int leading_zeroes = __builtin_clz(value | 1);
    int trailing_zeroes = __builtin_ctz(value | 1);
    return popcount + leading_zeroes + trailing_zeroes;
}

int main() {
    Vec4i left = {1, 2, 3, 4};
    Vec4i right = {10, 20, 30, 40};
    Vec4i sum = add_vectors(left, right);
    Vec4i shuffled = shuffle_even_lanes(sum, right);

    int total = bit_intrinsics(0x00ff1000u);
    for (int lane = 0; lane < 4; ++lane) {
        total += shuffled[lane];
    }

    vector_sink = total;
    std::printf("vector total=%d\n", total);
}
