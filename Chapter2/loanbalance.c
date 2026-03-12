#include <stdio.h>

int main() {
    float amount, interest, monthly, month_interest;
    printf("Enter amount of loan: ");
    scanf("%f", &amount);
    printf("Enter interest rate: ");
    scanf("%f", &interest);
    printf("Enter monthly payment: ");
    scanf("%f", &monthly);
    month_interest = interest / 1200.0f;
    amount = (amount - monthly) + amount * month_interest;
    printf("Balance remaining after first payment: %f\n", amount);
    amount = (amount - monthly) + amount * month_interest;
    printf("Balance remaining after second payment: %f\n", amount);
    amount = (amount - monthly) + amount * month_interest;
    printf("Balance remaining after third payment: %f\n", amount);
    return 0;
}
