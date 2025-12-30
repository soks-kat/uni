class Equip:
    def __init__(self, nom, ciutat, punts, pressupost) -> None:
        self.nom=nom
        self.ciutat=ciutat
        self.punts=punts
        self.pressupost=pressupost
    
    def __str__(self) -> str:
        return f"Equip: {self.nom} {self.ciutat} {self.punts} {self.pressupost}"

    def __lt__(self,other):

        return self.punts<other.punts
    def __gt____(self,other):
        return self.punts>other.punts

    def __le__(self,other):
        return self.punts<=other.punts

    def __ge__(self,other):
        return self.punts>=other.punts

    def __ne__(self,other):
        return self.punts!=other.punts

    def __eq__(self,other):
        return self.punts==other.punts
