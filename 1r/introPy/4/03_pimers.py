# -*- coding: utf-8 -*-
"""
Created on Wed Oct  9 10:57:25 2024

@author: marin
"""

max=int(input())
p=[]
n=[ _ for _ in range(2,max+1)]
multiples=[False for x in range(2,max+1)]

for i in range (0,len(n)):
    if multiples[i]:
        continue
    prime=True
    for j in range (0,len(p)):
        if n[i]%p[j]==0:
            prime=False
    if prime:
        p.append(n[i])
        for k in range (i+n[i],len(n),n[i]):
            multiples[k]=True
print (p)      
