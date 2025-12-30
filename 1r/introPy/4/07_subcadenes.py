# -*- coding: utf-8 -*-
"""
Created on Wed Oct  9 09:16:15 2024

@author: marin
"""

txt=input()

a=int(input())
b=int(input())
while a<0 or a>len(txt)-1 or b == a or b<0 or b>len(txt)-1:
    a=int(input())
    b=int(input())

#b=int(input())
#while b<0 or b>len(txt)-1 or b ==a:
#    b=int(input())

if b<a:
    a,b=b,a

print (txt[a:b+1])

print (txt[a:b+1:2])

print (txt[:a+1])

print (txt[b:])