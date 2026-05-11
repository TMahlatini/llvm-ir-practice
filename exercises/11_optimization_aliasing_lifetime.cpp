#include <cstring>
#include <memory>
#include <cstdio>

struct Buffer {
    int values[8];
};

__attribute__((noinline)) void fill_bytes(Buffer& buffer, int byte) {
    std::memset(&buffer, byte, sizeof(buffer));
}

__attribute__((noinline)) void copy_buffer(Buffer& destination, const Buffer& source) {
    std::memcpy(&destination, &source, sizeof(Buffer));
}

__attribute__((noinline)) int dot_product(const int* __restrict left,
                                          const int* __restrict right,
                                          int count) {
    int total = 0;

    for (int index = 0; index < count; ++index) {
        total += left[index] * right[index];
    }

    return total;
}

__attribute__((noinline)) int heap_lifetime(int seed) {
    auto buffer = std::make_unique<Buffer>();

    for (int index = 0; index < 8; ++index) {
        buffer->values[index] = seed + index;
    }

    return buffer->values[0] + buffer->values[7];
}

int main() {
    Buffer left{};
    Buffer right{};

    fill_bytes(left, 1);
    copy_buffer(right, left);

    int total = dot_product(left.values, right.values, 8);
    total += heap_lifetime(5);

    std::printf("optimization total=%d\n", total);
}
