#ifndef _BRENT_H_
#define _BRENT_H_

#include <gsl/gsl_errno.h>
#include <gsl/gsl_math.h>
#include <gsl/gsl_min.h>
#include <stdio.h>
#include "func.h"
int brentMinimizer(double initial);

#endif //_GOLDENSECTION_H_
