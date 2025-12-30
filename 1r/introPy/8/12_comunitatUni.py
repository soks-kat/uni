class Persona:
    def __init__(self, nom, cognoms, domicili):
        self.nom = nom
        self.cognoms = cognoms
        self.domicili = domicili

class PAS(Persona):
    def __init__(self, nom, cognoms, domicili, facultat, salari):
        super().__init__(nom, cognoms, domicili)
        self.facultat = facultat
        self.salari = salari

class Professorat(PAS):
    def __init__(self, nom, cognoms, domicili, facultat, salari, assignatures):
        super().__init__(nom, cognoms, domicili, facultat, salari)
        self.assignatures = assignatures

class Estudiant(Persona):
    def __init__(self, nom, cognoms, domicili, carrera, any_inici, taxa):
        super().__init__(nom, cognoms, domicili)
        self.carrera = carrera
        self.any_inici = any_inici
        self.taxa = taxa
