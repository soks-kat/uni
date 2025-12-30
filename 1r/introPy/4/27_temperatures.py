# -*- coding: utf-8 -*-
"""
Created on Wed Oct 16 09:14:10 2024

@author: marin
"""

l=[]

for i in range (1,13):
    t=int(input())
    l.append(t)

maxi=-100
mini=100

s=0
for c in l:
    if c > maxi:
        maxi=c
    if c < mini:
        mini=c
    s+=c

print(f"Mes amb temperatura mínima: {l.index(mini)+1}")

print(f"Mes amb temperatura màxima: {l.index(maxi)+1}")

mitjana=s/12
print(f"Temperatura mitjana: {mitjana}")

def missatge(c,i):
    if c < mitjana:
        return f"El mes {i} ha tingut temperatura inferior a la mitjana anual."
    if c > mitjana:
        return f"El mes {i} ha tingut temperatura superior a la mitjana anual."
    return f"El mes {i} ha tingut temperatura igual a la mitjana anual."

i=1
for c in l:
    print(missatge(c,i))
    i+=1
