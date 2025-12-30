def menu_seleccio():
    print("----- MENÚ -----\n")
    print("1.-Àrea quadrat")
    print("2.-Àrea rectangle")
    print("3.-Àrea triangle")
    print("4.-Sortir\n")
    print("Tria una de les opcions: ")


def area_quadrat(costat):
     if costat>0:
          area=costat*costat
          return 0,area
     else:
          return 1,None


def area_rectangle(base,altura):
     if (base>0)and(altura>0):
          area=base*altura
          return 0,area
     else:
          return 1,None


def area_triangle(base,altura):
     if (base>0)and(altura>0):
          area=base*altura/2
          return 0,area
     else:
          return 1,None

menu_seleccio()
o=int(input())
while o!=4:
    if o==1:
        costat=float(input())
        if area_quadrat(costat)[0]==0:
            print ("Àrea:",area_quadrat(costat)[1])
        else:
             print ("Error: Dimensions incorrectes")
        
    elif o==2:
        base=float(input())
        altura=float(input())
        if area_rectangle(base,altura)[0]==0:
            print ("Àrea:",area_rectangle(base,altura)[1])
        else:
             print ("Error: Dimensions incorrectes")
    
    elif o==3:
        base=float(input())
        altura=float(input())
        if area_triangle(base,altura)[0]==0:
            print ("Àrea:",area_triangle(base,altura)[1])
        else:
             print ("Error: Dimensions incorrectes")
    elif o>4:
         print ("Error: Opció incorrecta")
    
    menu_seleccio()
    o=int(input())
