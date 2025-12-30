# -*- coding: utf-8 -*-
"""
Created on Mon Oct 14 12:24:32 2024

@author: marin
"""
def parell():
    l=[]
    e=int(input())
    
    while e!=0:
        l.append(e)
        e=int(input())
    
    for e in l:
        if e%2==0:
            return "Hi ha nombre parell."
    return "No hi ha nombre parell."

print(parell())