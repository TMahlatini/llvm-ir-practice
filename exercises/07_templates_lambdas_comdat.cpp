#include <cstdio>
#include <utility>

template <typename T>
T clamp_value(T value, T low, T high) {
    if (value < low) {
        return low;
    }

    if (value > high) {
        return high;
    }

    return value;
}

template <typename T>
class Accumulator {
public:
    explicit Accumulator(T initial) : total_(initial) {}

    void add(T value) {
        total_ += value;
    }

    T total() const {
        return total_;
    }

private:
    T total_;
};

template <typename Function>
__attribute__((noinline)) int repeat(int count, Function function) {
    int total = 0;

    for (int index = 0; index < count; ++index) {
        total += function(index);
    }

    return total;
}

int main() {
    Accumulator<int> ints(0);
    Accumulator<double> doubles(0.5);

    for (int value = -2; value <= 12; value += 3) {
        ints.add(clamp_value(value, 0, 10));
        doubles.add(clamp_value(static_cast<double>(value) / 2.0, 0.0, 5.0));
    }

    int offset = 4;
    int lambda_total = repeat(5, [offset](int value) {
        return value * value + offset;
    });

    std::printf("template ints=%d doubles=%.2f lambda=%d\n",
                ints.total(),
                doubles.total(),
                lambda_total);
}
