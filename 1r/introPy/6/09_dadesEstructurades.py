fn=input()
f=open(fn,"r")
#o=open("llistat_notes.txt","w")
sum=0
n=0

for l in f:
    fullLine=l
    # print(fullLine.split())
    #fullLine="5846978 Marta   Vidal        Pons          8.85"
    niu=fullLine[0:7]
    nota=fullLine.split()[-1]
    nota=float(nota)
    sum+=nota
    n+=1
    nota=str(nota)
    print(niu,f"{nota}\n")
m=sum/n
print(f"Nota mitjana classe: {m}")