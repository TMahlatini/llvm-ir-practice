#include <cstdarg>
#include <cstdio>

extern "C" int c_multiply(int left, int right) {
    return left * right;
}

extern "C" __attribute__((noinline)) int sum_variadic(int count, ...) {
    va_list args;
    va_start(args, count);

    int total = 0;
    for (int index = 0; index < count; ++index) {
        total += va_arg(args, int);
    }

    va_end(args);
    return total;
}

extern "C" __attribute__((noinline)) int call_through_c_abi(int value) {
    return c_multiply(value, 3) + sum_variadic(4, value, 2, 4, 8);
}

int main() {
    int result = call_through_c_abi(7);
    std::printf("abi result=%d\n", result);
}
