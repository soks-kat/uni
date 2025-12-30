import time
def factorial(n):
    i=1
    fac=1
    while i<=n:
        fac*=i
        i+=1
    return fac

def sumatori(n):
    i=1
    suma=1
    while i<=n:
        suma+=i
        i+=1
    return suma

def Timer(name,n):
    t1=time.time()
    name(n)
    return time.time()-t1