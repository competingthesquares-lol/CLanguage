#include <stdio.h>

int main() {
    int height, length, width;
    height = 8;
    length = 12;
    width = 10;
    int volume = height * width * length;
    int weight = (volume + 165) / 166;
    printf("Weight: %d\n", weight);
    return 0;
}
