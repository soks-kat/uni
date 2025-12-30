import math
def circol(r) :
    pi=3.141592
    assert r>=0, "El radi no pot ser negatiu"
    assert r!=0,"El radi no pot ser zero"
    return pi*r**2, pi*2*r

try:
    r=float(input())
    print(f"Àrea: {circol(r)[0] } - Perímetre: {circol(r)[1] }")
except ValueError:
    print("ERROR: El radi ha de ser un valor numèric")
except AssertionError as cul:
    print("ERROR:", cul)