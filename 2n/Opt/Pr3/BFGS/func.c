#include "func.h"

//Function x[0]^2 (test) 
double f(const gsl_vector* v, void* params) { 
  double x[8];
  for(int i=0; i<8; i++){
    x[i] = gsl_vector_get(v, i);
  }
  double p = *(double*)params; 
  
  double fvalue = x[0]*x[0];
  return fvalue;
}

void df(const gsl_vector* v, void* params, gsl_vector* g){
  double x[8];
  for(int i=0; i<8; i++){
    x[i] = gsl_vector_get(v, i);
  }
  double p = *(double*)params; 
  
  gsl_vector_set(g, 0, 2*x[0]);
  for(int j=1; j<8; j++){
    gsl_vector_set(g, j, 0);
  }
}

#if 0
void fdf(const gsl_vector* v, void* params, double* f0, gsl_vector *df0){
  *f0 = f(v, params);
  df(v, params, df0);
}
#endif

