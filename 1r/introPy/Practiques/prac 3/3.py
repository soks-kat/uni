import math

#1
class Hotel:
    def __init__(self, nom: str, codi_hotel: str, carrer: str, numero: int, codi_barri: int, codi_postal: str, telefon: str, latitud: float, longitud: float, estrelles: int, ):
        self.nom=nom
        self.codi_hotel=codi_hotel
        self.carrer=carrer
        try:
            self.numero=int(numero)
        except TypeError:
            print("Numero ha de ser un valor enter positiu")
        try:
            self.codi_barri=int(codi_barri)
        except TypeError:
            print("Codi_barri ha de ser un valor enter positiu")
        self.codi_postal=codi_postal
        self.telefon=telefon
        try:
            self.latitud=float(latitud)
        except TypeError:
            print("Latitud ha de ser un valor real")
        try:
            self.longitud=float(longitud)
        except TypeError:
            print("Longitud ha de ser un valor real")
        try:
            self.estrelles=int(estrelles)
        except TypeError:
            print("Estrelles ha de ser un valor enter positiu")

        if self.estrelles<1 or self.estrelles>5:
            raise ValueError("estrelles ha de ser un valor entre 1 i 5")
    
    def __str__(self) -> str:
        f"{self.nom} ({self.codi_hotel}) {self.carrer},{self.numero} {self.codi_postal} (barri: {self.codi_barri}) {self.telefon} ({self.latitud},{self.longitud}) {self.estrelles} estrelles"

    def __gt__ (self, altre_hotel ):
        return self.estrelles>altre_hotel.estrelles
    
    def distancia(self, latitud, longitud):
        try:
            latitud=float(latitud)
        except TypeError:
            print("Latitud ha de ser un valor real")
        try:
            longitud=float(longitud)
        except TypeError:
            print("Longitud ha de ser un valor real")
        slab=self.latitud*math.pi/180
        slob=self.longitud*math.pi/180
        olab=latitud*math.pi/180
        olob=longitud*math.pi/180
        return math.acos(math.sin(slab)*math.sin(olab)
                         +math.cos(slab)*math.cos(olab)*math.cos(olob-slob)
                         )*6378.137
        
#2
def codi_in_llista_hotels(hotels:list[Hotel], code: str) -> bool:
    i: int = 0
    flag: bool = True
    while i < len(hotels) and flag:
        if code == hotels[i].codi_hotel: flag = False
    return not flag

#3
def importar_hotels(infoFileName: str, separator: str) -> list[Hotel]:
    result: list[Hotel] = []
    try:
        f = open(infoFileName, 'r', encoding="utf-8")
        for line in f:
            hotelInfo: list[str]  = line.split(separator)
            titol = hotelInfo[0].split('-')
            nom = titol[0]
            id  = titol[1]
            if  not codi_in_llista_hotels(result, id):
                hotel = Hotel(nom, id,hotelInfo[1], int(hotelInfo[2]), int(hotelInfo[3]), hotelInfo[4], hotelInfo[5], float(hotelInfo[6])/1000, float(hotelInfo[7])/1000, int(hotelInfo[8]))
                result.append(hotel)
        print(f"S'han importat correctament {len(result)} hotels")
        f.close()
        return result
    except FileNotFoundError:
        print("fitxer no trobat")

    return result

#4
class Barri:
    def __init__ (self, nom, codi_districte):
        self.nom=nom
        self.codi_districte=codi_districte

    def __str__(self):
        return f"{self.nom} (districte: {self.codi_districte})"

#5
def importar_barris(nomFitxer,charSeparador) -> dict[int, Barri]:
    dicBarris={}
    try:
        fitxer=open(nomFitxer,'r')
        lines=fitxer.readlines()
        for i in range (1, len(lines)):
            line=lines[i]
            line=line[:-1]
            lineSeparated=line.split(charSeparador)
            codi_barri=int(lineSeparated[0])
            codi_districte=int(lineSeparated[1])
            nom_barri=lineSeparated[2]
            barri=Barri(nom_barri,codi_districte)
            dicBarris[codi_barri] = barri
        fitxer.close()
        print (f"S'han importat correctament {len(lines)} barris")
        return dicBarris
    except FileNotFoundError:
        print("fitxer no trobat")

#6
class Districte:
    def __init__(self, nom:str, extensio:float | None, poblacio: int|None ) -> None:
        self.nom: str = nom
        if not isinstance(extensio, float) or float(extensio) < 0:
            raise TypeError("poblacio ha de ser un valor real positiu")
        else: self.extensio: float = extensio
        if not isinstance(poblacio, int) or int(poblacio) < 0:
            raise TypeError("poblacio ha de ser un valor enter positiu")
        else: self.població: int = poblacio
        self.llista_barris: dict[int, Barri] = {}

    def __str__(self) -> str:
        result: str = f"{self.nom} ({self.extensio} kms2, {self.població} habitants) barris:"
        if len(self.llista_barris) == 0:
            return result + " N/D"
        for barri in self.llista_barris:
            result += ' '+str(barri) 
        return result
    def densitat(self) -> float:
        return float(self.població) / self.extensio

#7
def importar_districtes (nomFitxer, charSeparador) -> dict[int, Districte]:
    dicDistrictes={}
    try:
        fitxer=open(nomFitxer,'r')
        lines=fitxer.readlines()
        for i in range (1, len(lines)):
            line=lines[i]
            line=line[:-1]
            lineSeparated=line.split(charSeparador)
            codi_districte=int(lineSeparated[0])
            nom_districte=lineSeparated[1]
            superficie=float(lineSeparated[2])
            poblacio=int(lineSeparated[3])
            districte=Districte(nom_districte,superficie,poblacio)
            dicDistrictes[codi_districte] = districte
        fitxer.close()
        print (f"S'han importat correctament {len(lines)} districtes")
        return dicDistrictes
    except FileNotFoundError:
        print("fitxer no trobat")

#8
def omplir_llista_barris(dicDistrictes,dicBarris) -> None:
    flag=False
    for districte in dicDistrictes.value():
        if not len(districte.llista_barris)==0:
            flag=True
    if flag:
        for barri in dicBarris:
            dicDistrictes[barri[1].codi_districte].llista_barris[barri[0]]=barri[1]
  
#9
def mostrat_hotels( hotels: list[Hotel]) -> None:
    if len(hotels) == 0:
        print("No hi ha hotels")
    else: 
        for hotel in hotels: print(hotel)
    return

# 10.old
def mostrar_menu1() -> None:
    print(
        '\n --- MENÚ PRINCIPAL --- \n 1 - Veure hotels \n S - Sortir del programa'
    )

#10
def mostrar_menu2() -> None:
    print('\n --- MENÚ PRINCIPAL --- \n 1 - Veure hotels \n 2 - Veure hotels per estrelles  \n 3 - Buscar hotels  \n 4 - Buscar hotel proper  \n S - Sortir del programa')

#9
def mostrar_menu3() -> None:
    print('\n --- MENÚ PRINCIPAL --- \n 1 - Veure hotels \n 2 - Veure hotels per estrelles  \n 3 - Buscar hotels  \n 4 - Buscar hotel proper  \n 5 - Llistat alfabètic d\'hotels\n 6 - Carrers amb hotels\n 7 - Estadística per barris\n 8 - Estadística per districtes\n 9 - Internacionalitzar telèfons \n S - Sortir del programa')

# 11
def main1() -> None:
    try:
        hotels: list[Hotel] = importar_hotels('./hotels.csv', ';')
        barris: dict[int, Barri]  = importar_barris('./barris.csv', ';')
        districtes: dict[int, Districte] = importar_districtes(
            './districtes.csv', ';'
        )
        omplir_llista_barris(districtes, barris)
        opcio = 'a'
        while opcio != 's':
            opcio = input(mostrar_menu1()) 
            if opcio == '1':
                mostrat_hotels(hotels)
            elif opcio == 's':
                print("Sortint del programa")
            else:
                print("Opció no permesa")

    except FileNotFoundError as e:
        print('Error llegint fitxers: ', e)
    except Exception as e:
        print('Error processant els fitxers: ', e)

    print('© Marina Catalan, Daniel Hurtado')

#8
def main2() -> None:
    try:
        hotels: list[Hotel] = importar_hotels('./hotels.csv', ';')
        barris: dict[int, Barri]  = importar_barris('./barris.csv', ';')
        districtes: dict[int, Districte] = importar_districtes(
            './districtes.csv', ';'
        )
        omplir_llista_barris(districtes, barris)
        opcio = 'a'
        while opcio != 's':
            opcio = input(mostrar_menu2()) 
            if opcio == '1':
                mostrat_hotels(hotels)
            elif opcio== '2':
                mostrat_hotels(ordenar_per_estrelles(hotels))
            elif opcio == '3':
                buscar_hotels(hotels)
            elif opcio == '4':
                fail=True
                while fail:
                    try:
                        latitud=float(input("Introdueix una latidud: "))
                        longitud=float(input("Introdueix una longitud: "))
                        fail=False
                    except ValueError:
                        print("Error: latitud i longitud han de ser valors reals")
                        fail=True
                print(f"L'hotel més proper és el {hotel_mes_proper(latitud,longitud)[0]} a {hotel_mes_proper(latitud,longitud)[1]}")
 
            elif opcio == 's':
                print("Sortint del programa")
            else:
                print("Opció no permesa")

    except FileNotFoundError as e:
        print('Error llegint fitxers: ', e)
    except Exception as e:
        print('Error processant els fitxers: ', e)

    print('© Marina Catalan, Daniel Hurtado')

#10
def main3() -> None:
    try:
        hotels: list[Hotel] = importar_hotels('./hotels.csv', ';')
        barris: dict[int, Barri]  = importar_barris('./barris.csv', ';')
        districtes: dict[int, Districte] = importar_districtes(
            './districtes.csv', ';'
        )
        omplir_llista_barris(districtes, barris)
        opcio = 'a'
        while opcio != 's':
            opcio = input(mostrar_menu3()) 
            if opcio == '1':
                mostrat_hotels(hotels)
            elif opcio== '2':
                mostrat_hotels(ordenar_per_estrelles(hotels))
            elif opcio == '3':
                buscar_hotels(hotels)
            elif opcio == '4':
                fail=True
                while fail:
                    try:
                        latitud=float(input("Introdueix una latidud: "))
                        longitud=float(input("Introdueix una longitud: "))
                        fail=False
                    except ValueError:
                        print("Error: latitud i longitud han de ser valors reals")
                        fail=True
                hotelProper=hotel_mes_proper(hotels,latitud,longitud)
                print(f"L'hotel més proper és el {hotelProper} a {hotelProper}")
            elif opcio == '5':
                mostrat_hotels(ordenar_per_nom(hotels))
            elif opcio == '6':
                carrers_amb_hotels(hotels,)
            elif opcio == 's':
                print("Sortint del programa")
            else:
                print("Opció no permesa")

    except FileNotFoundError as e:
        print('Error llegint fitxers: ', e)
    except Exception as e:
        print('Error processant els fitxers: ', e)

    print('© Marina Catalan, Daniel Hurtado')
#1
def MinimLlista (l :list[int],inii :int) -> int:
    i=inii
    index = i
    min = l[i]
    while i < len(l):
        if l[i]<min:
            min=l[i]
            index=i
        i+=1
    return index

def ordenar_per_estrelles (l :list[Hotel]) -> list[Hotel]:
    orderedList=[]
    for i in range (len(l)):
        coolValue: int = MinimLlista(list(map(lambda x: x.estrelles, l)), i)
        orderedList[coolValue]=l[i]
        orderedList[i]=l[coolValue]
    return orderedList

#2
def mostrar_noms_hotels(hotels :list[Hotel]) -> str:
    txt=""
    for hotel in hotels:
        txt+=f"{hotel.nom} ({hotel.codi_hotel})"
    return txt

#3
def buscar_per_nom(l: list[Hotel], qury: str) -> list[Hotel]:
    cleanName: str = qury.lower()
    i = 0
    result: list[Hotel] = []
    while i < len(l):
        if l[i].nom.lower().find(cleanName):
            result.append(l[i])
        i += 1
    return result

#4
def buscar_per_estrelles(hotels :list[Hotel], estrelles :int) -> list[Hotel]:
    return list(filter(lambda h: h.estrelles==estrelles, hotels))

#5
def buscar_hotels(hotels: list[Hotel]) -> None:
    criteriCerca=input("Introdueix criteri de cerca (1 - per nom, 2 - per estrelles):")
    if criteriCerca==1:
        nom=input("Nom? ")
        numHotelsNom=len(buscar_per_nom(hotels, nom))
        if numHotelsNom!=0:
            print(f"S'han trobat {numHotelsNom} hotels amb aquest nom")
            print(mostrar_noms_hotels(hotels))
        else:
            print("No s'han trobat hotels")

    elif criteriCerca==2:
        flag=False
        while not flag:
            try:
                estrelles=int(input("Estrelles? "))
                flag=True
            except ValueError:
                print("Error: el número d'estrelles ha de ser un valor enter")

            if estrelles<1 or estrelles>5:
                print("Error: el número d'estrelles ha de ser un valor entre 1 i 5")
                flag=False

        numHotelsEstrelles=buscar_per_estrelles(hotels, estrelles)
        if numHotelsEstrelles!=0:
            print(f"S'han trobat {numHotelsEstrelles} hotels de {estrelles} estrelles")
            print(mostrar_noms_hotels(hotels))
        else:
            print("No s'han trobat hotels")

    else:
        print("Error: criteri de cerca no vàlid")

#6
def hotel_mes_proper( hotels: list[Hotel], lat: float, long: float) -> tuple[Hotel, float] | None: return min( zip( hotels, list( map( lambda h: math.sqrt( ((h.longitud - long) * (h.longitud - long)) + ((h.latitud - lat) * (h.latitud - lat))), hotels,)),), key=lambda x: x[1], default=None,)


#1
def ordenar_per_nom (hotels: list[Hotel]) -> list[Hotel]:
    return hotels.sort(key=lambda hotel: hotel.nom.lower())

#2
def carrers_amb_hotels(hotels: list[Hotel]) -> set[str]:
    carrers=set()
    for hotel in hotels:
        carrers.add(hotel.carrer)
    return carrers

#3
def estrelles_per_barri(hotels: list[Hotel], dicBarris: dict) -> dict:
    dicEstrelles={}
    for barri in dicBarris:
        listHotels=[]
        for hotel in hotels:
            if hotel.codi_barri==dicBarris:
                listHotels.append(hotel)
        listEstrelles=[len(buscar_per_estrelles(listHotels, 1)),len(buscar_per_estrelles(listHotels, 2)),len(buscar_per_estrelles(listHotels, 3)),len(buscar_per_estrelles(listHotels, 4)),len(buscar_per_estrelles(listHotels, 5)),]
        dicEstrelles[barri.nom]=listEstrelles

