n=int(input())
m=int(input())

def fact(u):
    fac=1
    for i in range (2,u+1):
        fac*=i
    return fac

print(f"El nombre d'equips que es poden formar és {fact(n)/(fact(m)*fact(n-m))}")