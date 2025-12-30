#include <stdio.h>

double a_double(double data[], int size){
    double average = 0;
    for (int i=0; i<size; i++) {
        average += data[i];
    }
    average /= size;

    double sum = 0;
    double term;
    for (int i=0; i<size; i++) {
        term = data[i] - average;
        sum += term*term;
    }

    return sum/(size-1);
}

float a_float(float data[], int size){
    float average = 0;
    for (int i=0; i<size; i++) {
        average += data[i];
    }
    average /= size;

    float sum = 0;
    float term;
    for (int i=0; i<size; i++) {
        term = data[i] - average;
        sum += term*term;
    }

    return sum/(size-1);
}

double b_double(double data[], int size) {
    double sum = 0;
    double square = 0;
    for (int i=0; i<size; i++) {
        sum += data[i];
        square += data[i]*data[i];
    }
    return (square-sum*sum/size)/(size-1);
}

float b_float(float data[], int size) {
    float sum = 0;
    float square = 0;
    for (int i=0; i<size; i++) {
        sum += data[i];
        square += data[i]*data[i];
    }
    return (square-sum*sum/size)/(size-1);
}

int main() {
    double data_d[] = {10000., 10001., 10002.};
    float data_f[] = {10000.f, 10001.f, 10002.f};
    int size = 3;
    printf("b)\n");
    printf("doble formula 3\n");
    printf("variança = %.16g\n", a_double(data_d, size));
    printf("simple formula 3\n");
    printf("variança = %.8g\n", a_float(data_f, size));
    printf("doble formula 4\n");
    printf("variança = %.16g\n", b_double(data_d, size));
    printf("simple formula 4\n");
    printf("variança = %.8g\n", b_float(data_f, size));
    printf("Sembla ser que la primera formula va millor per floats\n");

    double data_b_d[100];
    float data_b_f[100];
    for (int i = 0; i < 100; i++){
        data_b_d[i] = 1e5 + i * 1e-5f;
    }

    for (int i = 0; i < 100; i++){
        data_b_f[i] = 1e3 + i * 1e-3f;
    }
    printf("c)\n");
    printf("doble formula 3\n");
    printf("variança = %.16g\n", a_double(data_b_d, size));
    printf("simple formula 3\n");
    printf("variança = %.8g\n", a_float(data_b_f, size));
    printf("doble formula 4\n");
    printf("variança = %.16g\n", b_double(data_b_d, size));
    printf("simple formula 4\n");
    printf("variança = %.8g\n", b_float(data_b_f, size));
    printf("En aquest exemple es veu clarament que la primera formula és millor\n");
    return 0;
}
