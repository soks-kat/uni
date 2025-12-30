def LlegirLlista (n):
    l=[]
    for i in range (n):
        e=int(input())
        l.append(e)
    return l

def MinimLlista (l,inii):
    i=inii
    index = i
    min = l[i]
    while i < len(l):
        if l[i]<min:
            min=l[i]
            index=i
        i+=1
    return index

def OrdenarLlista (l):
    for i in range (len(l)):
        coolValue=MinimLlista(l,i)
        l[i],l[coolValue]=l[coolValue],l[i]
    return l

l=LlegirLlista(8)
print(f"Llista ordenada: {OrdenarLlista(l)}")