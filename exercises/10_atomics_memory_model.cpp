#include <atomic>
#include <cstdio>

std::atomic<int> ready{0};
std::atomic<int> shared_value{0};

__attribute__((noinline)) void publish(int value) {
    shared_value.store(value, std::memory_order_relaxed);
    ready.store(1, std::memory_order_release);
}

__attribute__((noinline)) int consume() {
    if (ready.load(std::memory_order_acquire) == 0) {
        return -1;
    }

    return shared_value.load(std::memory_order_relaxed);
}

__attribute__((noinline)) int increment_if_even() {
    int expected = shared_value.load(std::memory_order_relaxed);

    while ((expected & 1) == 0) {
        if (shared_value.compare_exchange_weak(expected,
                                               expected + 1,
                                               std::memory_order_acq_rel,
                                               std::memory_order_relaxed)) {
            return expected + 1;
        }
    }

    return expected;
}

int main() {
    publish(40);
    int observed = consume();
    int updated = increment_if_even();

    std::printf("atomic observed=%d updated=%d\n", observed, updated);
}
