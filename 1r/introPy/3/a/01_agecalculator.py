# -*- coding: utf-8 -*-
"""
Created on Wed Sep 18 09:39:54 2024

@author: marin
"""

cd = 18
cm = 9
cy = 2024

bd = int(input("Dia: "))
bm = int(input("Mes: "))
by = int(input("Any: "))

if bm > cm:
    age = 2023 - by
else:
    if bm == cm:
        if bd > cd:
            age = 2023 - by
        else:
            age = 2024 - by
    else:
        age = 2024 -by
        
if age<18:
    print ("Tens", age, "anys i ets menor d'edat.")
else:
    print ("Tens", age, "anys i ets major d'edat.")