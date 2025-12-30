# -*- coding: utf-8 -*-
"""
Created on Mon Sep 30 12:33:39 2024

@author: marin
"""

a=int(input())
b=int(input())
c=int(input())
d=int(input())


if a>b:
    a,b=b,a
if c>d:
    c,d=d,c

c,b=b,c
if a>b:
    a,b=b,a
if c>d:
    d,c=c,d
    
if b>c:
    b,c=c,b
print(a,b,c,d)
    