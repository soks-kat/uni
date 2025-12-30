def LlegirLlista (n):
    l=[]
    for i in range (60):
        l.append(0)
    for i in range (n):
        e=int(input())
        l[e+10]+=1
    return l

def MaximLlista (l):
    i=1
    index = 0
    max = l[0]
    while i < len(l):
        if l[i]>max:
            max=l[i]
            index=i
        i+=1
    return index

def MinimLlistaNoZero (l):
    i=0
    index = -1
    min=15

    while i < len(l):
        if l[i] != 0:
            if l[i]<min:
                min=l[i]
                index=i
        i+=1
    return index

n=14
l=LlegirLlista(n)

#ew=[-7, -3, -4, -3, -1, 0, 0, 0, 1, 3, 4, 3, 5, 4]
#l=[]
#for i in range (60):
#    l.append(0)
#for i in range (len(ew)):
#    e=ew[i]
#    l[e+10]+=1

print(f"Temperatura més repetida: {MaximLlista(l)-10}")
print(f"Temperatura menys repetida: {MinimLlistaNoZero(l)-10}")