# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 15:59:30 2024

@author: marin
"""

txt=input()
i=1
n=0
s=[]
e=[]

for c in txt:
    if c == '#':
        s.append(i)
        n+=1
    if c == " ":
        e.append(i)
    i+=1

i=0
b=len(s)-1
while i < b:
    if e[i] < s[i]:
        del e[i]
        i-=1
    i+=1

i=0
for i in range (0, n-1):
    print (txt[s[i]-1:e[i]-1])

print (txt[s[n-1]-1:])