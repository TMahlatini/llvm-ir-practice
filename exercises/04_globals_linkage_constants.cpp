#include <cstdio>

extern "C" int exported_counter = 7;

namespace {
constexpr int table_size = 4;
const int lookup_table[table_size] = {3, 5, 8, 13};
int internal_counter = 11;
thread_local int thread_counter = 19;
}

__attribute__((weak)) int weak_extension_point(int value) {
    return value + 1;
}

extern "C" __attribute__((noinline)) int read_global_state(int index) {
    int clamped = index % table_size;
    if (clamped < 0) {
        clamped += table_size;
    }

    internal_counter += lookup_table[clamped];
    thread_counter += clamped;
    exported_counter += weak_extension_point(clamped);

    return exported_counter + internal_counter + thread_counter;
}

int main() {
    int total = 0;

    for (int index = -3; index <= 3; ++index) {
        total += read_global_state(index);
    }

    std::printf("global total=%d exported=%d\n", total, exported_counter);
}
