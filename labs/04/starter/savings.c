// Lab 04: analyse two arrays using reusable functions. Keep main unchanged.
#include <stdio.h>
#define MONTHS 12

int sum_values(int values[MONTHS]);
int months_met(int deposits[MONTHS], int spending[MONTHS], int goal);

int main(void) {
    int starting_balance;
    int goal;
    int deposits[MONTHS];
    int spending[MONTHS];
    scanf("%d %d", &starting_balance, &goal);
    int i = 0;
    while (i < MONTHS) {
        scanf("%d", &deposits[i]);
        i++;
    }
    i = 0;
    while (i < MONTHS) {
        scanf("%d", &spending[i]);
        i++;
    }
    int total_deposits = sum_values(deposits);
    int total_spending = sum_values(spending);
    printf("Deposits: %d\n", total_deposits);
    printf("Spending: %d\n", total_spending);
    printf("Balance: %d\n", starting_balance + total_deposits - total_spending);
    printf("Goal met: %d\n", months_met(deposits, spending, goal));
    return 0;
}

int sum_values(int values[MONTHS]) {
    // TODO: return the sum of the 12 array values without changing them.
    (void) values;
    return 0;
}

int months_met(int deposits[MONTHS], int spending[MONTHS], int goal) {
    // TODO: count months where deposits - spending is at least goal.
    (void) deposits;
    (void) spending;
    (void) goal;
    return 0;
}
