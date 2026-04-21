#include "BFGS.h"

int BFGS() {
  // Function and derivative:  
  gsl_multimin_function_fdf F;
  F.n = 8; //dimension (number of variables) 
  F.f = &f; //function to optimize
  F.df = &df; //gradient of function
  F.fdf = &fdf; //call to function and gradient together. Not recommended.
  double p = 2;
  F.params = &p; //parameters of the function to optimitze

  // Set starting point f1:
  
  //initialize minimizer:
  const gsl_multimin_fdfminimizer_type* T;
  T = gsl_multimin_fdfminimizer_vector_bfgs;
  gsl_multimin_fdfminimizer* s = NULL;
  s = gsl_multimin_fdfminimizer_alloc(T, F.n);
  gsl_multimin_fdfminimizer_set(s, &F, x, ss, tol); 
    // where ss is the initial step-size for line search, and 
    // tol is a final tolerance for the line search (see manual)
  
  // Iterations control:
  // ...
  double epsabs = // ... ;
  printf("using %s method\n", gsl_multimin_fdfminimizer_name(s));
  
  do {
    // ...
    status = gsl_multimin_test_gradient(s->gradient, epsabs);  
    // ... 
  } while(status == GSL_CONTINUE && iter < max_iter);
  //...  
  gsl_multimin_fdfminimizer_free(s);
  return status;
}

/*
### Definition of the types "gsl_multimin_function_f" and "gsl_multimin_function_fdf":
See manual: https://www.gnu.org/software/gsl/doc/html/multimin.html
The first for algorithms without derivatives.
The second for algorithms with derivatives, where we have to provide pointers
to both the function and the gradient.
*/

/* 
- Please print epsabs and tol used after the name of the method.
- You can use bfgs or bfgs2. You may print some comment at the end 
  if you have tried other methods (see manual).
