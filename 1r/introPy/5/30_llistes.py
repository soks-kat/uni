def LlegirrLlista (n):
    l=[]
    for i in range (n):        
        e=int(input())
        l.append(e)
    return l

def SumarLlistes (l1,l2):
    for i in range (len(l1)):
        l1[i]+=l2[i]
    return l1

n=int(input())
l1=LlegirrLlista (n)
l2=LlegirrLlista (n)
print(SumarLlistes (l1,l2))