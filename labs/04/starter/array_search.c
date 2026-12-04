// Lab 04: search an array using two functions. Keep main unchanged.
#include <stdio.h>
#define MAX_SIZE 100

int count_matches(int length, int numbers[MAX_SIZE], int target);
int first_index(int length, int numbers[MAX_SIZE], int target);

int main(void) {
    int length;
    int numbers[MAX_SIZE];
    int target;
    scanf("%d", &length);
    int i = 0;
    while (i < length) {
        scanf("%d", &numbers[i]);
        i++;
    }
    scanf("%d", &target);
    printf("Occurrences: %d\n", count_matches(length, numbers, target));
    printf("First index: %d\n", first_index(length, numbers, target));
    return 0;
}

int count_matches(int length, int numbers[MAX_SIZE], int target) {
    // TODO: count all occurrences of target. Do not change the array.
    (void) length;
    (void) numbers;
    (void) target;
    return 0;
}

int first_index(int length, int numbers[MAX_SIZE], int target) {
    // TODO: return the first matching index, or -1 if absent.
    (void) length;
    (void) numbers;
    (void) target;
    return -1;
}
