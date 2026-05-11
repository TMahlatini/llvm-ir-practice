#include <cstdio>

volatile int branch_sink = 0;

__attribute__((noinline)) int classify(int value) {
    if (value < 0) {
        return -1;
    }

    if (value == 0) {
        return 0;
    }

    return value < 10 ? 1 : 2;
}

__attribute__((noinline)) int collatz_steps(int value) {
    int steps = 0;

    while (value > 1) {
        if ((value & 1) == 0) {
            value /= 2;
        } else {
            value = value * 3 + 1;
        }

        ++steps;
    }

    return steps;
}

__attribute__((noinline)) int switch_score(char grade) {
    switch (grade) {
    case 'A':
        return 100;
    case 'B':
        return 85;
    case 'C':
        return 70;
    case 'D':
        return 60;
    default:
        return 0;
    }
}

int main() {
    int total = 0;

    for (int value = -2; value <= 12; value += 2) {
        total += classify(value);
        total += collatz_steps(value + 13);
    }

    total += switch_score('B');
    branch_sink = total;

    std::printf("branch total=%d\n", total);
}
