def escriure_dades_estudiant(niu,nom, cog1, cog2, nota):
    dades=open('DadesEstudiants.txt','a')
    dades.write(f"{niu} {nom:<13.12s}{cog1:<13.12s}{cog2:<13.12s}{str(nota).split('.')[0]:>2.2s}.{str(nota).split('.')[1]:<2.2s}\n")

niu=input()
while niu!='0':
    nom=input()
    cog1=input()
    cog2=input()
    nota=float(input())
    escriure_dades_estudiant(niu,nom, cog1, cog2, nota)
    niu=input()
