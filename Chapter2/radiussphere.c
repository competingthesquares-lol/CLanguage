#include <stdio.h>
#define PI 3.141592653589793f

int main(){
    float r;
    printf("Radius:");
    scanf("%f", &r);
    printf("Area:%f\n ", (4.0f/3.0f)*PI*r*r*r);
    return 0;
}
