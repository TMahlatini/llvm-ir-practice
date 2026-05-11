#include <cstdio>
#include <stdexcept>

volatile int cleanup_sink = 0;

class ScopeCounter {
public:
    explicit ScopeCounter(int value) : value_(value) {
        cleanup_sink += value_;
    }

    ~ScopeCounter() {
        cleanup_sink -= value_;
    }

    int value() const {
        return value_;
    }

private:
    int value_;
};

__attribute__((noinline)) int risky_divide(int numerator, int denominator) {
    ScopeCounter counter(numerator);

    if (denominator == 0) {
        throw std::runtime_error("division by zero");
    }

    return counter.value() / denominator;
}

__attribute__((noinline)) int guarded_call(int numerator, int denominator) {
    try {
        return risky_divide(numerator, denominator);
    } catch (const std::runtime_error& error) {
        std::printf("caught: %s\n", error.what());
        return -1;
    }
}

int main() {
    int ok = guarded_call(84, 7);
    int failed = guarded_call(10, 0);

    std::printf("exceptions ok=%d failed=%d sink=%d\n", ok, failed, cleanup_sink);
}
