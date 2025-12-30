def devision(n,d):
    if d==0:
        return "Error: Divisió per zero"
    q=0
    if n>=0 and d>0:
        while n>0:
            n=n-d
            q+=1
        if n<0:
            n+=d
            q-=1
        return f"Quocient: {q} i Residu: {n}"
    
    if n<0 and d>0:
        while n<0:
            n=n+d
            q-=1
        if n>0:
            n-=d
            q+=1
        return f"Quocient: {q} i Residu: {n}"
    
    if n<0 and d<0:
        while n<0:
            n=n-d
            q+=1
        if n>0:
            n+=d
            q-=1
        return f"Quocient: {q} i Residu: {n}"
    
    if n>0 and d<0:
        while n>0:
            n=n+d
            q-=1
        if n<0:
            n-=d
            q+=1
        return f"Quocient: {q} i Residu: {n}"
    
n=int(input())
d=int(input())
print(devision(n,d))