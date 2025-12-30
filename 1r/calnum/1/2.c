#include <stdio.h>
#include <math.h>

void a_double(double a, double b, double c){
    printf("double\n");
    printf("x = %.16g\n", (-b+sqrt(b*b-4*a*c))/(2*a));
    printf("x = %.16g\n", (-b-sqrt(b*b-4*a*c))/(2*a));
}

void a_float(float a, float b, float c){
    printf("simple\n");
    printf("x = %.8g\n", (-b+sqrtf(b*b-4*a*c))/(2*a));
    printf("x = %.8g\n", (-b-sqrtf(b*b-4*a*c))/(2*a));
}

void c_double(double a, double b, double c){
    printf("double\n");
    printf("x = %.16g\n", (2*c)/(-b-sqrt(b*b-4*a*c)));
    printf("x = %.16g\n", (-b-sqrt(b*b-4*a*c))/(2*a));
}

void c_float(float a, float b, float c){
    printf("simple\n");
    printf("x = %.8g\n", (2*c)/(-b-sqrt(b*b-4*a*c)));
    printf("x = %.8g\n", (-b-sqrt(b*b-4*a*c))/(2*a));
}
int main(){
    printf("b)\n");
    double a = 3;
    double b = 10000000000;
    double c = -2;
    a_double(a, b, c);
    float d = (float)a;
    float e = (float)b;
    float f = (float)c;
    a_float(d, e, f);
    printf("c)\n");
    c_double(a, b, c);
    c_float(d, e, f);
    return 0;
}
