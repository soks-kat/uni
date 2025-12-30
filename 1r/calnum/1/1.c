#include <stdio.h>
# include <math.h>

double f_a_double(double x){
    if ( x != 0 ){
        return (1 - cos(x))/(x*x);
    }else{
        return 1./2;
    }
}

float f_a_float(float x){
    if ( x != 0 ){
        return (1 - cosf(x))/(x*x);
    }else{
        return 1./2;
    }
}

double f_b_double(double x){
    if ( x != 0 ){
        double sinx = sin(x/2.);
        return sinx *sinx * 2./(x*x);
    }else{
        return 1./2;
    }
}

float f_b_float(float x){
    if ( x != 0 ){
        float sinx = sinf(x/2.f);
        return sinx *sinx * 2.f/(x*x);
    }else{
        return 1./2;
    }
}

int main(){
    double x0_double = 1.2e-5;
    float x0_float = (float)x0_double;

    printf("a)\n");
    printf("Precision doble: %.16g\n", f_a_double(x0_double));
    printf("Precision float: %.8g\n", f_a_float(x0_float));
    printf("En el de presisió simple hi ha un error de cancel·lació degut a insuficients decimals i dona un 0\n\n");
    
    printf("b)\n");
    printf("Precision doble: %.16g\n", f_b_double(x0_double));
    printf("Precision float: %.8g\n", f_b_float(x0_float));
    
    printf("\nc)\n");
    printf("cos(x) cuan x s'apropa a 0 s'apropa a 1 pr tant amb poca presició es crea cancel·lació però amb reorganització s'elimina aquest error\n");

    return 0;
}
