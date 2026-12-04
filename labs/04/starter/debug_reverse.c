// Lab 04: find and fix the array indexing bugs in this program.
#include <stdio.h>
#define MAX_SIZE 100

int main(void) {
    int numbers[MAX_SIZE];
    int length;
    scanf("%d", &length);
    int i = 0;
    while (i <= length) {
        scanf("%d", &numbers[i]);
        i++;
    }
    i = length;
    while (i > 0) {
        printf("%d\n", numbers[i]);
        i--;
    }
    return 0;
}
