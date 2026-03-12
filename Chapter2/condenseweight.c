#include <stdio.h>

int main() {
    int height = 8, length = 12, width = 10, volume, weight;
    volume = height * length * width;
    printf("Weight: %d\n", ((volume + 165) / 166));
    return 0;
}
