f = open("fitxer.txt","w")
f.write("Hola\nBenvinguts al curs\nEspero que us agradi\n")
f.close()

f = open("fitxer.txt","r")
print(f.read())
f.close()

i=1
f = open("fitxer.txt","r")
for l in f:
    print(i,l)
    i+=1
f.close()

f = open("fitxer.txt","r")
for i in range (3):
    print(f.readline()[:-1])
f.close()