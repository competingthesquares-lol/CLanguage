#include <stdio.h>

int main() {
    float initprice;
    printf("Initial Price: ");
    scanf("%f", &initprice);
    printf("With Taxes Added: %f\n", 1.05f*initprice);
    return 0;
}
