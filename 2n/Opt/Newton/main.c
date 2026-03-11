#include "main.h"
#include <stdio.h>

int main() {
    int status;
    double x_min;
    scanf("%lf", &x_min);
    status = newton(x_min);
    printf("status: %d\n", status);
}
