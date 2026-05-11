#include <array>
#include <cstdio>

struct Point {
    int x;
    int y;
};

struct Rectangle {
    Point origin;
    int width;
    int height;
};

volatile int memory_sink = 0;

__attribute__((noinline)) void translate(Point& point, int dx, int dy) {
    point.x += dx;
    point.y += dy;
}

__attribute__((noinline)) int rectangle_area(const Rectangle& rectangle) {
    return rectangle.width * rectangle.height;
}

__attribute__((noinline)) int weighted_sum(const int* values, int count) {
    int total = 0;

    for (int index = 0; index < count; ++index) {
        total += values[index] * (index + 1);
    }

    return total;
}

int main() {
    Rectangle rectangle{{3, 4}, 10, 6};
    translate(rectangle.origin, 2, -1);

    std::array<int, 5> values{1, 2, 3, 4, 5};
    int total = rectangle_area(rectangle) + weighted_sum(values.data(), values.size());

    memory_sink = total + rectangle.origin.x + rectangle.origin.y;
    std::printf("memory total=%d sink=%d\n", total, memory_sink);
}
