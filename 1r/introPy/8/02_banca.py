class CompteCorrent:
    def __init__(self,titular,diners):
        self.titular=titular
        self.diners=diners

    def rendiment(self, temps):
        return 0
class CompteRemunerat(CompteCorrent):
    def __init__(self,titular,diners,interes):
        super().__init__(titular, diners)
        self.interes=interes

    def rendiment(self,temps):
        return self.diners * ( (1 + self.interes/100)**temps - 1 )

class CompteFixe(CompteRemunerat):
    def __init__(self,titular,diners,interes,temps):
        super().__init__(titular, diners, interes)
        self.temps=temps

    def rendiment(self,temps):
        return self.diners * (self.interes/100 * temps)
