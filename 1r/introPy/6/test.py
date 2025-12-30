
def ecriure_dades_estudiant (niu,nom, cog1, cog2, nota):
    # dades=open('C:\Users\marin\Programing py\6\fitxers\DadesEstudiants.txt','a')
    print(f"{niu} {nom:<13}{cog1:<13}{cog2:<13}{nota.split(".")[0]:>2}.{nota.split(".")[1]:<2}")

niu=1234567
nom="Kai"
cog1="Catalan"
cog2="Daniels"
nota="10.3"
ecriure_dades_estudiant(niu,nom, cog1, cog2, nota)