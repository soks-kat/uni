def codificar_fitxer(fn, num):
    inpu=open(fn,'r')
    txt=inpu.read()
    outpu=open(f"{fn.split('.')[0]}_2.txt",'w')
    ntxt=""
    for c in txt:
        ntxt+=(chr(ord(c)+num))
    outpu.write(ntxt) 