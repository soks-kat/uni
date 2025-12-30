#include <math.h>
#include <stdio.h>

double f_double(double x){
    return x*x*x-x-40;
}
double df_double(double x){
    return 3*x*x-1;
}
double f2(double x){
    return x*x*x - x - 400;
}
double df2(double x){
    return 3*x*x - 1;
}
double n_double(double x0, double e, double (*f_double)(double), double (*df_double)(double)){
    double error = INFINITY;
    double x1;
    while (error > e) {
        x1 = x0 - f_double(x0)/df_double(x0);
        error = fabs(x0-x1);
        x0 = x1;
    }
    return x0;
}

float f_float(float x){
    return x*x*x-x-40;
}
float df_float(float x){
    return 3*x*x-1;
}
float n_float(float x0, float e, float (*f_float)(float), float (*df_float)(float)){
    float error = INFINITY;
    float x1;
    while (error > e) {
        x1 = x0 - f_float(x0)/df_float(x0);
        error = fabs(x0-x1);
        x0 = x1;
    }
    return x0;
}

double bisect(double a, double b, double error, double (*f)(double), double alpha){
    double e = INFINITY;
    double m;
    double prev_m;
    int i = 0;
    while (e>error) {
        prev_m = m;
        m = (a + b)/2.0;
        if (f(m)*f(a) < 0){
            b = m;
        }else{
            a = m;
        }
        e = fabs(a - b);

        double num = fabs(m - alpha);
        double denom = fabs(prev_m - alpha);

        printf("%d: ", i);
        printf("%5lf\t", num / denom);
        printf("%5lf\t", num / (denom*denom));
        printf("%5lf\n", num / (denom*denom*denom));
        i++;
    }
    return  (a + b)/2.0;
}

double n_conv(double x0, double e, double (*f_double)(double), double (*df_double)(double), double alpha){
    double error = INFINITY;
    double x1 = x0 - f_double(x0)/df_double(x0);
    int i = 0;
    while (error > e) {
        error = fabs(x0-x1);
        x0 = x1;
        x1= x0 - f_double(x0)/df_double(x0);

        double num = fabs(x1 - alpha);
        double denom = fabs(x0 - alpha);

        printf("%d: ", i);
        printf("%5lf\t", num / denom);
        printf("%5lf\t", num / (denom*denom));
        printf("%5lf\n", num / (denom*denom*denom));
        i++;

    }
    return x0;
}

int main(){
    printf("----(a)----\n");
    double r_double = pow(20.+1/9.*sqrt(32397.), 1/3.) + pow(20.-1/9.*sqrt(32397.), 1/3.);
    printf("Metodo 1 double: %.16g\n", r_double);
    printf("Comprovació: %.16g\n", f_double(r_double));
    float r_float = powf(20.+1/9.*sqrtf(32397.), 1/3.) + powf(20.-1/9.*sqrtf(32397.), 1/3.);
    printf("Metodo 1 simple: %.8g\n", r_float);
    printf("Comprovació: %.8g\n", f_float(r_float));
    printf("----(b)----\n");
    r_double = n_double(2., 1e-16, f_double, df_double);
    printf("Metodo newton doble: %.16g\n", r_double);
    printf("Comprovació: %.16g\n", f_double(r_double));
    r_float = n_float(2., 1e-8, f_float, df_float);
    printf("Metodo newton simple: %.8g\n", r_float);
    printf("Comprovació: %.8g\n", f_float(r_float));
    printf("----(c)----\n");
    double a = pow(200.0 + sqrt(3239997.0)/9.0, 1.0/3.0) + pow(200.0 - sqrt(3239997.0)/9.0, 1.0/3.0);
    printf("Metodo cardano: %.16g\n", a);
    printf("Comprovació: %.16g\n\n", f2(a));
    double r = bisect(2.0, 8.0, 1e-10, f2, a);
    printf("Metodo bisecció: %.16g\n", r);
    printf("Comprovació: %.16g\n\n", f2(r));
    printf("Ordre: 1");
    r = n_conv(2, 1e-10, f2, df2, a);
    printf("Metodo newton: %.16g\n", r);
    printf("Comprovació: %.16g\n", f2(r));
    printf("Ordre: 2");


    return 0;
}
