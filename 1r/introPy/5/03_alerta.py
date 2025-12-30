import time

def Alerta(n):
    if n>0:
        print (f"Alerta: Queden {n} segons")
    else:
        print("Alerta: S'ha acabat el temps")
    return 0

t=int(input())
while t>=0:
    Alerta(t)
    t-=1 
    if t>0:
        time.sleep(1)