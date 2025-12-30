# -*- coding: utf-8 -*-
"""
Created on Wed Oct 16 09:45:14 2024

@author: marin
"""

txt=input()
txt=txt.lower()
vowels="aeiou"
numA=0
numE=0
numI=0
numO=0
numU=0


for c in txt:
    if c not in vowels:
        continue
    if c == 'a':
        numA+=1
    if c == 'e':
        numE+=1
    if c == 'i':
        numI+=1
    if c == 'o':
        numO+=1
    if c == 'u':
        numU+=1

print(f"A: {numA} - E: {numE} - I: {numI} - O: {numO} - U: {numU}")