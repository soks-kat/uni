n_elements=int(input())
l=[]

for i in range (n_elements):
    e=int(input())
    l.append(e)

print(l)
print("1-Afegir element al final la llista\n2-Afegir element en una posició de la llista\n3-Eliminar el darrer element de la llista\n4-Eliminar l'element d'una posició de la llista\n5-Eliminar la primera aparició d'un valor a la llista\n6-Sortir")

def llista(o, l):    
    if o<1 or o>6:
        return f"Error: Opció no disponible\n{l}"
    if o==1:
        e=int(input())
        l.append(e)
        return l
    if o==2:
        e=int(input())
        p=int(input())
        if p<0 or p>len(l):
            return "Error: Posició no vàlida"
        l.insert(p,e)
        return l
    if o==3:
        if len(l)==0:
            return f"Error: Llista buida\n{l}"
        del l[len(l)-1]
        return l
    if o==4:
        p=int(input())
        if p<0 or p>len(l):
            return f"Error: Posició no vàlida\n{l}"
        del l[p]
        return l
    if o==5:
        e=int(input())
        if e not in l:
            return "Error: Valor inexistent a la llista\n{l}"
            #return l
        del l[l.index(e)]
        return l
    if o==6:
        return


o=int(input())
while o != 6:
    print(llista(o, l))
    o=int(input())
print (l)
