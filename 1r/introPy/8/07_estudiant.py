class Estudiant:
    def __init__ (self, niu,Nom,Cognoms,Nota):
        self.niu=niu
        self.Nom=Nom
        self.Cognoms=Cognoms
        self.Nota=Nota
    
    def __str__(self) -> str:
        return f"{self.niu} {self.Nom} {self.Cognoms} {self.Nota}"

class Assignatura:
    def __init__ (self, CodiAssignatura,NomAssignatura,LlistaEstudiants):
        self.CodiAssignatura=CodiAssignatura
        self.NomAssignatura=NomAssignatura
        self.LlistaEstudiants=LlistaEstudiants
    
    def __str__(self) -> str:
        stri=''
        for i in range(len(LlistaEstudiants)):
            stri=f"{stri}\n{LlistaEstudiants[i]}"
        return stri
    
    def existeix (self, niu):
        for estudiant in LlistaEstudiants:
           if estudiant.niu == niu:
                return True
        return False

    def addEstudiant (self, estudiant):
        LlistaEstudiants.append(estudiant)
    
CodiAssignatura=int(input("codi"))
NomAssignatura=input("nom assignatura")
LlistaEstudiants=[]
assignatura=Assignatura(CodiAssignatura,NomAssignatura,LlistaEstudiants)

resposta="s"
while resposta.lower()=="s":
    niu=int(input("niu"))
    jaExisteix=False
    if assignatura.existeix(niu):
        print("Error: Estudiant existent")
        jaExisteix=True

    if not jaExisteix:
        Nom=input("nom")
        Cognoms=input("cognoms")

        flag=True
        while flag:
            flag=False
            try:
                Nota=float(input("nota"))
            except ValueError:
                print("Error: tipus d'entrada incorrecte")
                flag=True

        assignatura.addEstudiant(Estudiant(niu,Nom,Cognoms,Nota)
)

    resposta=input("vols continuar?")

print(assignatura)