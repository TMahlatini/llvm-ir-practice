#include <cstdio>
#include <memory>

class Shape {
public:
    virtual ~Shape() = default;
    virtual int area() const = 0;
    virtual int perimeter() const = 0;
};

class Rectangle final : public Shape {
public:
    Rectangle(int width, int height) : width_(width), height_(height) {}

    int area() const override {
        return width_ * height_;
    }

    int perimeter() const override {
        return 2 * (width_ + height_);
    }

private:
    int width_;
    int height_;
};

class Square final : public Shape {
public:
    explicit Square(int side) : side_(side) {}

    int area() const override {
        return side_ * side_;
    }

    int perimeter() const override {
        return side_ * 4;
    }

private:
    int side_;
};

__attribute__((noinline)) int measure(const Shape& shape) {
    return shape.area() + shape.perimeter();
}

int main() {
    Rectangle rectangle(8, 5);
    Square square(6);

    std::unique_ptr<Shape> heap_shape = std::make_unique<Rectangle>(3, 7);
    int total = measure(rectangle) + measure(square) + measure(*heap_shape);

    std::printf("virtual total=%d\n", total);
}
