def buscar(fn, nia):
    f=open(fn,'r')
    found=False
    lines=f.readlines()
    i=0
    while not found and i<len(lines):
        l=lines[i]
        niu=l.split()[0]
        if niu==nia:
            found=True
        i+=1
    if not found:
        return "None"
    return l

fn=input()
nia=input()
if buscar(fn, nia) == "None":
    print("La informació de l'estudiant demanat no es troba al fitxer")
else:
    print(buscar(fn, nia))