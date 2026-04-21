#include "func.h"

double f(const gsl_vector* v, void* params) { //Rosenbrock basic function
  double x[2];
  x[0] = gsl_vector_get(v, 0);
  x[1] = gsl_vector_get(v, 1);
  double p = *(double*)params; 
  
  double rosenbrock;
  rosenbrock = 100 * (x[0]*x[0]-x[1]) * (x[0]*x[0]-x[1]) + (x[0]-(1+p)) * (x[0]-(1+p));
  return rosenbrock;
}


