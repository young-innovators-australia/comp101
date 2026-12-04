// Lab 04: traverse an array inside a function.
#include <stdio.h>

void print_digits(int count);

int main(void) {
    int count;
    scanf("%d", &count);
    print_digits(count);
    return 0;
}

void print_digits(int count) {
    int digits[10] = {3, 1, 4, 1, 5, 9, 2, 6, 5, 3};
    // TODO: print count digits, with a decimal point after the first digit.
    // Keep main unchanged. Use the digits array and a while loop.
    (void) count;
    (void) digits;
}
