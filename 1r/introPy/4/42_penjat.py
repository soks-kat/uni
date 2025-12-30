# -*- coding: utf-8 -*-
"""
Created on Thu Oct 24 15:18:35 2024

@author: marin
"""

#_____
#|   |
#|   o
#|  /|\
#|  / \
#|_____

paraula="python"
print(f"La paraula oculta té {len(paraula)} lletres:")

dashes=[]
for i in range (len(paraula)):
    dashes.append("-")
print(*dashes, sep="")

j=10
while dashes != list(paraula) and j>0:
    lletra=input("Introdueix una lletra:")
    for i in range (len(paraula)):
        if lletra in paraula[i]:
            dashes[i]=lletra
            #j+=1
    print(*dashes, sep="", end="")
    print(f" Et queden {j-1} intents")
    j-=1

if  dashes != list(paraula):
    print(f"Ho sento, has perdut, la paraula era: {paraula}")
else:
    print("Enhorabona, l'has encertat!!!")