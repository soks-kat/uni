#include <stdio.h>
double inc_d(int no) {
    double sum=0;
    for (int k=1; k<no; k++){
        sum += 1./(k*k);
    }
    return sum;
}

double dec_d(int no) {
    double sum=0;
    for (int k=no; k>=1; k--){
        sum += 1./(k*k);
    }
    return sum;
}

double inc_a_d(int no) {
    double sum=0;
    for (int k=1; k<no; k++){
        sum += (2. * ((k%2)*2 - 1))/(k*k);
    }
    return sum;
}

double dec_a_d(int no) {
    double sum=0;
    for (int k=no; k>=1; k--){
        sum += (2. * ((k%2)*2 - 1))/(k*k);
    }
    return sum;
}


float inc_f(int no) {
    float sum=0;
    for (int k=1; k<no; k++){
        sum += 1./(k*k);
    }
    return sum;
}

float dec_f(int no) {
    float sum=0;
    for (int k=no; k>=1; k--){
        sum += 1./(k*k);
    }
    return sum;
}

float inc_a_f(int no) {
    float sum=0;
    for (int k=1; k<no; k++){
        sum += (2. * ((k%2)*2 - 1))/(k*k);
    }
    return sum;
}

float dec_a_f(int no) {
    float sum=0;
    for (int k=no; k>=1; k--){
        sum += (2. * ((k%2)*2 - 1))/(k*k);
    }
    return sum;
}

int main() {
    printf("simple\n");
    printf("creixent %.8g\n", inc_f(20000));
    printf("decreixent %.8g\n", dec_f(20000));
    printf("metode alternatiu\n");
    printf("creixent %.8g\n", inc_a_f(20000));
    printf("decreixent %.8g\n", dec_a_f(20000));
    printf("\ndoble\n");
    printf("creixent %.16g\n", inc_d(20000));
    printf("decreixent %.16g\n", dec_d(20000));
    printf("metode alternatiu\n");
    printf("creixent %.16g\n", inc_a_d(20000));
    printf("decreixent %.16g\n", dec_a_d(20000));

    return 0;
}
