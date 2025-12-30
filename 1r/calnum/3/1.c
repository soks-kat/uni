#include <math.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

#define pi 3.14159265359
#define max_n 64

double f(double x){
    return 1/(1+25*x*x);
}

double xj(int j, int n){
    return -1 + (double)j*2/n;
}

double yj(int j, int n){
    return cosf((double)(2*j + 1)/(n + 1)*pi/2);
}

double xk(int k){
    return -0.979 + 0.011*k;
}


double pn(double dif[max_n][max_n], double (*xk)(int j, int n), double x, int n){
    double sum = 0;
    double element;
    for(int i=0; i<=n; i++){
        element = dif[i][i];
        for (int j=0; j<i; j++){
            element *= (x - xk(j, n));
        }
        sum += element;
    }
    return sum;
}


int main(int argc, char *argv[]){
    int n = 4;
    n = atoi(argv[1]);
    double difequi[max_n][max_n];
    double difcheby[max_n][max_n];
    // for (int i=0; i<=n; i++){
    //     for(int j=0; j<=n; j++){
    //         if (i==0){
    //             difequi[i][j] = f(xj(j, n));
    //             difcheby[i][j] = f(yj(j, n));
    //         }else if (n-i>j){
    //             difequi[i][j] = (difequi[i-1][j]-difequi[i-1][j+1])/(xj(j+1, n)-xj(j, n));
    //             difcheby[i][j] = (difcheby[i-1][j]-difcheby[i-1][j+1])/(yj(j+1, n)-yj(j, n));
    //         } else {
    //
    //             difequi[i][j] = 0;
    //             difcheby[i][j] = 0;
    //         }
    //         if(n-i>=j){
    //         }
    //     }
    // }
    for (int i = 0; i < n; i++) {
        double x =xj(i, n);
        difequi[i][0] = f(x);
        difcheby[i][0] = f(x);
    }
    for (int i = 0; i < n; i++) {
        for (int j = 1; j < n; j++) {
            if (j <= i) {
                difequi[i][j] = (difequi[i][j-1]-difequi[i-1][j-1])/(xj(i, n)-xj(i-j, n));
                difcheby[i][j] = (difcheby[i][j-1]-difcheby[i-1][j-1])/(yj(i, n)-yj(i-j, n));
            }
            else {
                difequi[i][j]=0;
                difcheby[i][j]=0;
            }
        }
    }

    FILE *fpt = fopen("points.csv", "w+");
    double maxequi = 0;
    double maxcheby = 0;
    for (int i=0; i<=180; i++){
        double point = xk(i);
        double fx = f(point);
        double equi = pn(difequi, xj, point, n);
        double cheby = pn(difcheby, yj, point, n);

        if (maxequi < fabs(equi-fx)){
            maxequi = fabs(equi-fx);
        }
        if (maxcheby < fabs(cheby-fx)){
            maxcheby = fabs(cheby-fx);
        }
        fprintf(fpt, "%g, %g, %g, %g\n", point, fx, equi, cheby);
    }
    printf("Error eqidistants: %g\nError Chebychev: %g\n", maxequi, maxcheby);

    return 0;
}
