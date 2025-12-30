# -*- coding: utf-8 -*-
"""
Created on Mon Oct 14 12:33:00 2024

@author: marin
"""

txt=input()
txt=list(txt)

i=0
for c in txt:
    if 97<=ord(c)<=122:
        txt[i]=chr(ord(c)-32)
    i+=1

print(*txt, sep="")