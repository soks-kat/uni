#include "newton.h"

int newton(double x_min) {
    struct Function {
        double (*f)(double x, void* params);
        double (*df)(double x, void* params);
        double (*ddf)(double x, void* params);
        void* params;
    };
    struct Function F;
    F.f = &f;
    F.df = &df;
    F.ddf = &ddf;
    F.params = NULL;

    // double x_min = 3; /* initial guess */
    // double x_lower = 0.0, x_upper = 6.0; /* initial interval, not used */
    // (exercise) make initial guess an input of the user, collected in
    // function main() and passed as argument to function newton()

    int status = 0;
    int iter = 0;
    int max_iter = 10;
    // double epsabs = 0.001;  /* not used */
    // double epsrel = 0; /* not used */

    printf("using Newton method\n");
    printf("%5s %6s %20s\n", "iter", "min", "f(min)");
    printf("%5d\t%.15f   %.15f\n", iter, x_min, F.f(x_min, F.params));

    do {
        iter++;
        double x_prev = x_min;
        x_min = x_min - F.df(x_min, F.params) / F.ddf(x_min, F.params);  // could be extracted to a function Newton_iteration();
        double func = F.f(x_min, F.params);

        if (fabs(x_prev - x_min) < 1e-12 || fabs(F.f(x_prev, F.params) - func) < 1e-12) {
            printf("Converged\n");
            return status;
        }
        // (exercise) compare consecutives values of x_min and raise a flag if difference is < 10^(-12)
        // and in that case print "Converged" and finish the iterations
        // (exercise) compare consecutive function values and raise a flag if difference is < 10^(-12),
        // and in that case also print "Converged" and finish the iterations
        // if(difference small)
        // printf("Converged:\n");
        // 
        if (F.ddf(x_min, F.params) < 0) {
            printf("The second derivative is negative.\nStopping execution.\n");
            return 1;
        }
        // (exercise) If the second derivative is negative, stop the iterations,
        // print an informative message and change status to 1

        printf("%5d\t%.15f   %.15f\n", iter, x_min, func);
        // (exercise) add the value of the function at every iteration to this printf
    } while(iter < max_iter);

    printf("Maximum iterations reached, failed to converge.\nStopping execution.\n");
    // (exercise) if maximum iterations are reached, print an informative message
    // and change status to 2
    status = 2;

    return status;
}
