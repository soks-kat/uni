from met import *

def f(x):
    return x**2

print(newton_cotes(f, 0, 2, 2))
print(error_newton_cotes(f, 0, 2, 2))

