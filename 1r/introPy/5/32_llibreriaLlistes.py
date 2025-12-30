def LlegirLlista (n):
    l=[]
    for i in range (n):
        e=int(input())
        l.append(e)
    return l

def InicialitzarLlista (n,e):
    l=[]
    for i in range (n):
        l.append(e)
    return l

def MitjanaLlista (l):
    s=0
    for e in l:
        s+=e
    m=s/len(l)
    return m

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

def MinimLlista (l):
    i=1
    index = 0
    min = l[0]
    while i < len(l):
        if l[i]<min:
            min=l[i]
            index=i
        i+=1
    return index

def MinimLlistaNoZero (l):
    i=0
    index = 0

    nonZero=False
    for e in l:
        if e != 0:
            min = e
            nonZero=True
            break
    if not nonZero:
        return -1

    while i < len(l):
        if l[i] != 0:
            if l[i]<min:
                min=l[i]
                index=i
        i+=1
    return index

