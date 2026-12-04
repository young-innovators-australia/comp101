// Lab 04: store data in an array of structs.
#include <stdio.h>
#define MAX_POINTS 10

struct point {
    int x;
    int y;
};

void print_points(int length, struct point points[MAX_POINTS]);

int main(void) {
    // TODO: read a length and all the points before calling print_points.
    return 0;
}

// This function is provided. Do not change it.
void print_points(int length, struct point points[MAX_POINTS]) {
    int i = 0;
    while (i < length) {
        printf("%d: (%d, %d)\n", i + 1, points[i].x, points[i].y);
        i++;
    }
}
