# -*- coding: utf-8 -*-
"""
Created on Wed Oct 23 09:34:13 2024

@author: marin
"""
#Ex1
def LlegirNombre(minim,maxim):
    vot=int(input(f"Entra valor entre {minim} i {maxim}: "))
    if minim<= vot <=maxim:
        return vot
    print("Error: valor incorrecte")
    LlegirNombre(minim,maxim)

#Ex2
def Votar(lniu,lvot):
    niu=int(input())
    if niu in lniu:
        print("Error: Ja has votat")
        niu=int(input())
        Votar(lniu,lvot)
    else:
        vot=LlegirNombre(1,4)
        lniu.append(niu)
        lvot.append(vot)

#Ex3
def Escrutini(lvot):
    lcontar=[0,0,0,0]
    for i in range(len(lvot)):
        lcontar[lvot[i]-1]+=1
    return lcontar

#Ex4
def MaximIndex(list):
    max=list[0]
    for i in range(len(list)):
        if list[i]>max:
            max=list[i]
            index=i+1
    return index,max
#Ex5
lniu=[]
lvot=[]
destinació=["Londres","París","Roma","Eivissa"]

for i in range(3):    
    Votar(lniu,lvot)

index=(MaximIndex(Escrutini(lvot)))[0]
maxim=(MaximIndex(Escrutini(lvot)))[1]
print(f"La destinació escollida és {destinació[index+1]} amb {maxim} vots")
