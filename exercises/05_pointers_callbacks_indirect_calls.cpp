#include <cstdio>

using BinaryOp = int (*)(int, int);

volatile int callback_sink = 0;

int add(int left, int right) {
    return left + right;
}

int multiply(int left, int right) {
    return left * right;
}

int maximum(int left, int right) {
    return left > right ? left : right;
}

__attribute__((noinline)) int apply(BinaryOp operation, int left, int right) {
    return operation(left, right);
}

__attribute__((noinline)) int dispatch(int selector, int left, int right) {
    BinaryOp operations[] = {add, multiply, maximum};
    int index = selector % 3;

    if (index < 0) {
        index += 3;
    }

    return apply(operations[index], left, right);
}

int main() {
    int total = 0;

    for (int selector = 0; selector < 6; ++selector) {
        total += dispatch(selector, selector + 2, selector + 4);
    }

    callback_sink = total;
    std::printf("callback total=%d\n", total);
}
