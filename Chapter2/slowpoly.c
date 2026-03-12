#include <stdio.h>

int main() {
    float x;
    printf("Enter x: ");
    scanf("%f", &x);
    printf("3x^5+2x^4-5x^3-x^2+7x-6: %f\n", 3.0f*x*x*x*x*x+2.0f*x*x*x*x-5.0f*x*x*x-x*x+7.0f*x-6.0f);
    return 0;
}
