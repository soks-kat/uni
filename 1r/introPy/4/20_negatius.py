# -*- coding: utf-8 -*-
"""
Created on Mon Oct 14 12:33:00 2024

@author: marin
"""

#Number_list = [1, 2, 3, 4, 5]
#print(*Number_list, sep=" ")

l=[]
for i in range (1,13):
    l.append(int(input()))
    
print("Entrada:", *l, sep=" ")

i=0
for c in l:
    if c<0:
        l[i]=0
    i+=1

print("Sortida:", *l, sep=" ")