# -*- coding: utf-8 -*-
"""
Created on Tue Oct  8 18:32:49 2024

@author: marin
"""

months=('Gener', 'Febrer', 'Març', 'Abril', 'Maig', 'Juny', 'Juliol'
        , 'Agost', 'Setembre', 'Octubre', 'Novembre', 'Desembre')

t = input()
d = int(t[:2])
m = int(t[3:5])
y = int(t[6:])

if 0<m<13:
    print(f"{d} de {months[m-1]} de {y}")
else:
    print("Error: Mes incorrecte")