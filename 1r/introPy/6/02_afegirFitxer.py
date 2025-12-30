f = open("fitxer.txt","w")
f.write("Hola\nBenvinguts al curs\nIntroducció al Python\n")
f.close()

f = open("fitxer.txt","a")
f.write("Espero que us agradi\n")
f.close()

f = open("fitxer.txt","r")
print(f.read())
f.close()