import math

def equacio(a,b,c):
    root=b**2-4*a*c
    if root<0:
        return 0, None, None
    if root>0:
        x1 = ( -b + math.sqrt(root) ) / (2 * a)
        x2 = ( -b - math.sqrt(root) ) / (2 * a)
        return 2, x1, x2
    x = -b / (2 * a)
    return 1, x, None

#if equacio(a,b,c)=!0
a=int(input())
b=int(input())
c=int(input())
print(equacio(a,b,c))
