# -*- coding: utf-8 -*-
"""
Created on Mon Oct 14 12:15:35 2024

@author: marin
"""

vocals="aeiouAEIOU"
v=0
txt=input()

for c in txt:
    if c in vocals:
       v+=1 

print(f"El string \"{txt}\" té {v} vocals. ")