#include <math.h>
#include <stdio.h>
double f_double(double x) {
    return x*x*x - x - 400.0;
}
double df_double(double x) {
    return 3.0 * x*x - 1.0;
}
double x_double(double xk, double bk) {
    return xk - bk*f_double(xk);
}
double b_double(double bk, double xk) {
    return bk*(2-df_double(xk)*bk);
}

double iterate_double(double (*f_double)(double),double (*df_double)(double) ,double xk, double error, int max) {
    double ek = INFINITY;
    double prev_ek = 1.0;
    double prev_xk = xk;
    double bk = 1.0 / df_double(xk);
    int i = 0;
    while (ek>=error && i<max) {
        prev_ek = ek;
        prev_xk = xk;

        xk = x_double(xk, bk);
        bk = b_double(bk, xk);

        ek = fabs(xk - prev_xk);
        printf("%d: ", i);
        printf("%5lf\t", ek / prev_ek);
        printf("%5lf\t", ek / (prev_ek*prev_ek));
        printf("%5lf\n", ek / (prev_ek*prev_ek*prev_ek));
        i++;
    }
    return xk;
}

int main()
{
    double x = iterate_double(f_double, df_double, 7.0, 1e-15, 1000);
    printf("f(%.15g) = %.15g\n", x, f_double(x));
}
