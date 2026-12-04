// Lab 04: read an array, then call the supplied function.
#include <stdio.h>
#define MAX_SIZE 100

void print_minmax(int length, int numbers[MAX_SIZE]);

int main(void) {
    // TODO: read a length, fill an array, then call print_minmax.
    return 0;
}

// This function is provided. Do not change it.
void print_minmax(int length, int numbers[MAX_SIZE]) {
    int minimum = numbers[0];
    int maximum = numbers[0];
    int i = 1;
    while (i < length) {
        if (numbers[i] < minimum) {
            minimum = numbers[i];
        }
        if (numbers[i] > maximum) {
            maximum = numbers[i];
        }
        i++;
    }
    printf("Minimum: %d\nMaximum: %d\n", minimum, maximum);
}
