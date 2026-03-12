#include <stdio.h>

int main() {
    int amount, twenty, ten, five, one;
    printf("Enter an amount: ");
    scanf("%d", &amount);
    twenty = amount / 20;
    printf("$20 bills: %d\n", twenty);
    amount -= twenty * 20;
    ten = amount / 10;
    printf("$10 bills: %d\n", ten);
    amount -= ten * 10;
    five = amount / 5;
    printf("$5 bills %d\n", five);
    one = amount - five * 5;
    printf("$1 bills %d\n", one);

    return 0;
}
