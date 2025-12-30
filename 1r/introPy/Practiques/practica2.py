from typing import override, overload
from typing import Self
import random

class Carta:
    def __init__(self, numero: int, pal: int):
        assert 0 <= numero <= 11, "Error: Valor del número de la carta incorrecte"
        assert 0 <= pal <= 3, "Error: Valor del pal de la carta incorrecte"
        self.pal: int = pal
        self.numero: int = numero

    def set_numero(self, numero: int):
        assert 0 <= numero <= 11, "Error: Valor del número de la carta incorrecte"
        self.numero = numero

    def set_pal(self, pal: int):
        assert 0 <= pal <= 3, "Error: Valor del pal de la carta incorrecte"
        self.pal = pal

    def get_numero(self):
        return self.numero

    def get_pal(self):
        return self.pal

    @override
    def __str__(self): 
        palname = ('Bastos', 'Copes', 'Espases', 'Oros')
        numeroname = ('As', '2', '3', '4', '5', '6', '7',
                      '8', '9', 'Sota', 'Cavall', 'Rei')
        return f"{numeroname[self.numero]} de {palname[self.pal]}"

    def __gt__(self, other: Self):
        return self.numero > other.numero


class Baralla:
    def __init__ (self):
        self.pila: list[Carta]=[]
        for pal in range(4):
            for num in range(12):
                carta=Carta(num,pal)
                # carta.set_numero(num)
                # carta.set_pal(pal)
                self.pila.append(carta)

    @override
    def __str__ (self):
        stri=""
        for c in self.pila:
            stri+=f"{c.__str__()}\n"
        return stri
            
    def get_pila(self):
        return self.pila

    def set_pila(self, list: list[Carta]):
        self.pila=list

    def barrejar(self):
        random.shuffle(self.pila)
    
    def pop_carta(self):
        if len(self.pila)==0:
            return
        return self.pila.pop()
    
    def quantitat_cartes(self):
        return len(self.pila)


class Jugador:
    def __init__(self, nom: str):
        self.nom: str = nom
        self.ma: list[Carta] = []
        self.rondes: list[Carta] = []

    def get_nom(self): return self.nom
    def get_rondes(self): return self.rondes
    def get_ma(self): return self.ma

    def set_nom(self, nom: str): self.nom = nom
    def set_rondes(self, rondes: list[Carta]): self.rondes = rondes
    def set_ma(self, ma: list[Carta]): self.ma = ma

    def str_cartes_ma(self) -> str:
        result: str = ""
        for i in range(0, len(self.ma)):
            result += "" + str(i+1) + "->" + str(self.ma[i]) + '\n'
        return result

    def afegir_carta_ma(self, carta: Carta | None):
        if carta != None:
            self.ma.append(carta)

    def afegir_carta_rondes(self, carta1: Carta | None, carta2: Carta | None):
        if carta1 != None and carta2 != None:
            self.rondes.append(carta1)
            self.rondes.append(carta2)

    def seleccionar_carta_ma(self, i: int): 
        assert i < len(self.ma), "Error: Selecció de carta incorrecta"
        return self.ma[i]

    def eliminar_carta_ma(self, carta: Carta):
        if carta in self.ma: self.ma.remove(carta)

    def quantitat_cartes_ma(self): return len(self.ma)

    def punts_cartes_rondes(self): 
        result = 0
        for carta in self.rondes:
            result += carta.get_numero()
        return result
    

class JugadorMaquina(Jugador):
    def seleccionar_carta_ma(self)-> Carta:
        min = self.ma[0]
        for carta in self.ma:
            if carta > min: min = carta
        return min


def Joc(nom1: str,nom2: str):
    random.seed(nom1+nom2)
    jugador: Jugador =Jugador(nom1)
    jugadorMaquina: JugadorMaquina = JugadorMaquina(nom2)
    baralla: Baralla =Baralla()
    baralla.barrejar()
    for i in range (3):
        carta1=baralla.pop_carta()
        carta2=baralla.pop_carta()
        jugador.afegir_carta_ma(carta1)
        jugadorMaquina.afegir_carta_ma(carta2)
    
    while jugador.quantitat_cartes_ma() != 0 and jugadorMaquina.quantitat_cartes_ma() != 0:
        print(jugador.str_cartes_ma())
        flag=True
        carta1: Carta = Carta(0,0)
        while flag:
            o=int(input()) - 1
            try:
                carta1=jugador.seleccionar_carta_ma(o)
                jugador.eliminar_carta_ma(carta1)
                flag=False
            except ValueError:
                print("Error: El valor ha de ser enter")
            except AssertionError as m:
                print(m)

        carta2=jugadorMaquina.seleccionar_carta_ma()
        
        print(f"{nom1} ha tirat {carta1}")
        print(f"{nom2} ha tirat {carta2}")

        if carta1.__gt__(carta2):
            jugador.afegir_carta_rondes(carta1, carta2)
        elif carta2.__gt__(carta1):
            jugadorMaquina.afegir_carta_rondes(carta1, carta2)

        if jugador.quantitat_cartes_ma() > 0 and jugadorMaquina.quantitat_cartes_ma() > 0:
            carta1=baralla.pop_carta()
            carta2=baralla.pop_carta()
            jugador.afegir_carta_ma(carta1)
            jugadorMaquina.afegir_carta_ma(carta2)
    return (jugador, jugadorMaquina)


if __name__ == "__main__":
    j1 = input()
    j2 = input()
    jocResult = Joc(j1, j2)
    jugador = jocResult[0]
    puntsJugador = jugador.punts_cartes_rondes()
    print(f"{jugador.nom} té {puntsJugador} punts")
    maquina = jocResult[1]
    puntsMaquina = maquina.punts_cartes_rondes()
    print(f"{maquina.nom} té {puntsMaquina} punts")
    if puntsMaquina == puntsJugador:
        print("Empat!")
    elif puntsMaquina > puntsJugador:
        print(f"El guanyador és {maquina.nom}")
    else: print(f"El guanyador és {jugador.nom}")
