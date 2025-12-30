#include <stdio.h>
#include <math.h>

#define SIZE 5

void lu(double A[SIZE][SIZE], double L[SIZE][SIZE], double U[SIZE][SIZE], int n) {
    for (int i=0; i<n; i++) {
        for (int k=i; k<n; k++) {
            double sum = 0;
            for (int j=0; j<i; j++)
                sum += (L[i][j] * U[j][k]);
            U[i][k] = A[i][k] - sum;
        }

        for (int k=i; k<n; k++) {
            if (i == k)
                L[i][i] = 1;
            else {
                double sum = 0;
                for (int j=0; j<i; j++)
                    sum += (L[k][j] * U[j][i]);
                L[k][i] = (A[k][i] - sum) / U[i][i];
            }
        }
    }
}

double det(double U[SIZE][SIZE], int n) {
    double mul = 1;
    for (int i=0; i<n; i++) {
        mul *= U[i][i];
    }
    return mul;
}

void jacobi(double A[SIZE][SIZE], double b[SIZE], double x[SIZE], int n, double error) {
    double xk[SIZE] = {0};
    int no = 0;
    double e = INFINITY;

    while (e > error) {
        for (int i=0; i<n; i++) {
            double sum = 0;
            for (int j=0; j<n; j++) {
                if (j != i)
                    sum += A[i][j] * x[j];
            }
            xk[i] = (b[i] - sum) / A[i][i];
        }

        e = 0;
        for (int i=0; i<n; i++) {
            double ne = fabs(xk[i] - x[i]);
            if (e < ne) {
                e = ne;
            }
            x[i] = xk[i];
        }
        no++;
    }
    printf("Iteracións: %d\nx = [%g %g %g]\n", no + 1, x[0], x[1], x[2]);
}

void gaussSeidel(double A[SIZE][SIZE], double b[SIZE], double x[SIZE], int n, double error) {
    int no = 0;
    double e = INFINITY;

    while (e > error) {
        e = 0;

        for (int i=0; i<n; i++) {
            double sum = 0;
            for (int j=0; j<n; j++) {
                if (j != i)
                    sum += A[i][j] * x[j];
            }

            double xk = (b[i] - sum) / A[i][i];
            e = fmax(e, fabs(xk - x[i]));
            x[i] = xk;
        }
        no++;
    }
    printf("Iteracións: %d\nx = [%g %g %g]\n", no + 1, x[0], x[1], x[2]);
}

void printMat(double M[SIZE][SIZE], int n) {
    for (int i=0; i<n; i++) {
        for (int j = 0; j < n; j++)
            printf(" %g", M[i][j]);
        printf("\n");
    }
}

int main() {
    printf("====Problema 1====\n");

    double A[SIZE][SIZE] = { {1,2,3,4},{1,4,9,16},{1,8,27,64},{1,16,81,256} };
    double B[SIZE][SIZE] = { {1,1,0,0,0},{1,2,1,0,0},{0,1,3,1,0},{0,0,1,4,1},{0,0,0,1,5} };
    double LA[SIZE][SIZE] = {0}, UA[SIZE][SIZE] = {0};

    int n = 4;
    lu(A, LA, UA, n);

    printf("-----Matriu A-----\n");
    printf("Det(A) = %g\n", det(UA, 4));
    printf("L:\n");
    printMat(LA, n);

    printf("U:\n");
    printMat(UA, n);

    n = 5;
    double LB[SIZE][SIZE] = {0}, UB[SIZE][SIZE] = {0};
    lu(B, LB, UB, n);

    printf("\n-----Matriu B-----\n");
    printf("Det(B) = %g\n", det(UB, 4));
    printf("L:\n");
    printMat(LB, n);

    printf("U:\n");
    printMat(UB, n);

    printf("\n====Problema 2====\n");
    printf("Mètode de Jacobi:\n");
    double C[SIZE][SIZE] = { {10,-1,2,0},{-1,11,-1,3},{2,-1,10,-1},{0,3,-1,8} };
    double b[SIZE] = {6,25,-11,15};
    double x[SIZE] = {0};
    jacobi(C, b, x, 4, 1e-5);

    printf("\nMètode de Gauss-Seidel:\n");
    gaussSeidel(C, b, x, 4, 1e-5);
    return 0;
}
