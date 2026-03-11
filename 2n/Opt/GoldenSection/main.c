#include "main.h"

int main() {
    int status;
    double x_min;
    scanf("%lf", &x_min);
    status = goldenSection(x_min);
    printf("status: %s\n", gsl_strerror(status));
}
