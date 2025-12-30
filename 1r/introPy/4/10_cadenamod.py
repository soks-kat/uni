# -*- coding: utf-8 -*-
"""
Created on Wed Oct  9 09:56:38 2024

@author: marin
"""

txt = input()

n = int(input())
while 0<n<=len(txt):
    c=input()
    txt=txt[:n]+c+txt[n+1:]
    n = int(input())

print (txt)
