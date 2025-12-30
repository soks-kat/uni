# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 18:32:49 2024

@author: marin
"""

dies=('dilluns', 'dimarts', 'dimecres', 'dijous', 'divendres', 'dissabte', 'diumenge')

d = int(input())

while d != 0:
    if 0<d<8:
        print(dies[d-1])
    else:
        print("Error: Dia incorrecte")
    d = int(input())