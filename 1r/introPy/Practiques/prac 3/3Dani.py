import math
import datetime
from typing import override

# 1.1
class Hotel:
    def __init__(
        self,
        nom: str,
        codi_hotel: str,
        carrer: str,
        numero: int,
        codi_barri: int,
        codi_postal: str,
        telefon: str,
        latitud: float,
        longitud: float,
        estrelles: int,
    ):
        self.nom: str = nom
        self.codi_hotel: str = codi_hotel
        self.carrer: str = carrer
        try:
            self.numero: int = int(numero)
        except TypeError:
            print('Numero ha de ser un valor enter positiu')
        try:
            self.codi_barri: int = int(codi_barri)
        except TypeError:
            print('Codi_barri ha de ser un valor enter positiu')
        self.codi_postal: str = codi_postal
        self.telefon: str = telefon
        try:
            self.latitud: float = float(latitud)
        except TypeError:
            print('Latitud ha de ser un valor real')
        try:
            self.longitud: float = float(longitud)
        except TypeError:
            print('Longitud ha de ser un valor real')
        try:
            self.estrelles: float = int(estrelles)
        except TypeError:
            print('Estrelles ha de ser un valor enter positiu')

        if self.estrelles < 1 or self.estrelles > 5:
            raise ValueError('estrelles ha de ser un valor entre 1 i 5')

    @override
    def __str__(self) -> str:
        return f"""{self.nom} ({self.codi_hotel}) {self.carrer},{self.numero} {self.codi_postal} (barri: {self.codi_barri}) {self.telefon} ({self.latitud},{self.longitud}) {self.estrelles} estrelles"""

    def __gt__(self, altre_hotel: 'Hotel') -> bool:
        return self.estrelles > altre_hotel.estrelles

    def distancia(self, latitud: float, longitud: float):
        try:
            latitud = float(latitud)
        except TypeError:
            print('Latitud ha de ser un valor real')
        try:
            longitud = float(longitud)
        except TypeError:
            print('Longitud ha de ser un valor real')
        slab = self.latitud * math.pi / 180
        slob = self.longitud * math.pi / 180
        olab = latitud * math.pi / 180
        olob = longitud * math.pi / 180
        return (
            math.acos(
                math.sin(slab) * math.sin(olab)
                + math.cos(slab) * math.cos(olab) * math.cos(olob - slob)
            )
            * 6378.137
        )


# 1.2
def codi_in_llista_hotels(hotels: list[Hotel], code: str) -> bool:
    i: int = 0
    flag: bool = True
    while i < len(hotels) and flag:
        if code == hotels[i].codi_hotel:
            flag = False
    return not flag


# 1.3
def importar_hotels(infoFileName: str, separator: str) -> list[Hotel]:
    result: list[Hotel] = []
    try:
        f = open(infoFileName, 'r', encoding='utf-8')
        for line in f:
            hotelInfo: list[str] = line.split(separator)
            titol = hotelInfo[0].split('-')
            nom = titol[0].strip()
            id = titol[1].strip()
            if not codi_in_llista_hotels(result, id):
                hotel = Hotel(
                    nom,
                    id,
                    hotelInfo[1],
                    int(hotelInfo[2]),
                    int(hotelInfo[3]),
                    hotelInfo[4],
                    hotelInfo[5],
                    float(hotelInfo[6]) / 1000,
                    float(hotelInfo[7]) / 1000,
                    int(hotelInfo[8]),
                )
                result.append(hotel)
        print(f"S'han importat correctament {len(result)} hotels")
        f.close()
        return result
    except FileNotFoundError:
        print('fitxer no trobat')

    return result


# 1.4
class Barri:
    def __init__(self, nom: str, codi_districte: int):
        self.nom: str = nom
        self.codi_districte: int = codi_districte

    @override
    def __str__(self):
        return f'{self.nom} (districte: {self.codi_districte})'


# 1.5
def importar_barris(nomFitxer: str, charSeparador: str) -> dict[int, Barri]:
    dicBarris: dict[int, Barri] = {}
    try:
        fitxer = open(nomFitxer, 'r')
        lines = fitxer.readlines()
        for i in range(1, len(lines)):
            line = lines[i]
            line = line[:-1]
            lineSeparated = line.split(charSeparador)
            codi_barri: int = int(lineSeparated[0])
            codi_districte: int = int(lineSeparated[1])
            nom_barri = lineSeparated[2]
            barri = Barri(nom_barri, codi_districte)
            dicBarris[codi_barri] = barri
        fitxer.close()
        print(f"S'han importat correctament {len(lines)} barris")
        return dicBarris
    except FileNotFoundError:
        raise FileNotFoundError('fitxer no trobat')


# 1.6
class Districte:
    def __init__(
        self, nom: str, extensio: float | None, poblacio: int | None
    ) -> None:
        self.nom: str = nom
        if not isinstance(extensio, float) or float(extensio) < 0:
            raise TypeError('poblacio ha de ser un valor real positiu')
        else:
            self.extensio: float = extensio
        if not isinstance(poblacio, int) or int(poblacio) < 0:
            raise TypeError('poblacio ha de ser un valor enter positiu')
        else:
            self.població: int = poblacio
        self.llista_barris: dict[int, Barri] = {}

    @override
    def __str__(self) -> str:
        result: str = f'{self.nom} ({self.extensio} kms2, {self.població} habitants) barris:'
        if len(self.llista_barris) == 0:
            return result + ' N/D'
        for barri in self.llista_barris:
            result += ' ' + str(barri)
        return result

    def densitat(self) -> float:
        return float(self.població) / self.extensio


# 1.7
def importar_districtes(
    nomFitxer: str, charSeparador: str
) -> dict[int, Districte]:
    dicDistrictes: dict[int, Districte] = {}
    try:
        fitxer = open(nomFitxer, 'r')
        lines = fitxer.readlines()
        for i in range(1, len(lines)):
            line = lines[i]
            line = line[:-1]
            lineSeparated = line.split(charSeparador)
            codi_districte = int(lineSeparated[0])
            nom_districte = lineSeparated[1]
            superficie = float(lineSeparated[2])
            poblacio = int(lineSeparated[3])
            districte = Districte(nom_districte, superficie, poblacio)
            dicDistrictes[codi_districte] = districte
        fitxer.close()
        print(f"S'han importat correctament {len(lines)} districtes")
        return dicDistrictes
    except FileNotFoundError:
        raise FileNotFoundError('fitxer no trobat')


# 1.8
def omplir_llista_barris(
    dicDistrictes: dict[int, Districte], dicBarris: dict[int, Barri]
) -> None:
    flag = False
    for districte in dicDistrictes.values():
        if not len(districte.llista_barris) == 0:
            flag = True
    if flag:
        for codi, barri in dicBarris.items():
            dicDistrictes[barri.codi_districte].llista_barris[codi] = barri


# 1.9
def mostrat_hotels(hotels: list[Hotel]) -> None:
    if len(hotels) == 0:
        print('No hi ha hotels')
    else:
        for hotel in hotels:
            print(hotel)
    return


# 1.10
def mostrar_menu() -> None:
    print(
        " --- MENÚ PRINCIPAL ---\n 1 - Veure hotels\n 2 - Veure hotels per estrelles\n 3 - Buscar hotels\n 4 - Buscar hotel proper\n 5 - Llistat alfabètic d'hotels\n 6 - Carrers amb hotels\n 7 - Estadística per barris\n 8 - Estadística per districtes\n 9 - Internacionalitzar telèfons\n S - Sortir del programa\n "
    )


# 1.11
def mainPart1() -> None:
    try:
        hotels: list[Hotel] = importar_hotels('./hotels.csv', ';')
        barris: dict[int, Barri] = importar_barris('./barris.csv', ';')
        districtes: dict[int, Districte] = importar_districtes(
            './districtes.csv', ';'
        )
        omplir_llista_barris(districtes, barris)
        opcio = 'a'
        while opcio != 's':
            opcio = input(mostrar_menu())
            if opcio == '1':
                mostrat_hotels(hotels)
            elif opcio == 's':
                print('Sortint del programa')
            else:
                print('Opció no permesa')

    except FileNotFoundError as e:
        print('Error llegint fitxers: ', e)
    except Exception as e:
        print('Error processant els fitxers: ', e)

    print('© Marina Catalan, Daniel Hurtado')


# 2.1
def MinimLlista(l: list[float], inii: int) -> int:
    i = inii
    index = i
    min = l[i]
    while i < len(l):
        if l[i] < min:
            min = l[i]
            index = i
        i += 1
    return index


def ordenar_per_estrelles(l: list[Hotel]) -> list[Hotel]:
    orderedList: list[Hotel] = []
    for i in range(len(l)):
        coolValue: int = MinimLlista(list(map(lambda x: x.estrelles, l)), i)
        orderedList[coolValue] = l[i]
        orderedList[i] = l[coolValue]
    return orderedList


# 2.2
def mostrar_noms_hotels(hotels: list[Hotel]) -> str:
    txt = ''
    for hotel in hotels:
        txt += f'{hotel.nom} ({hotel.codi_hotel})'
    return txt


# 2.3
def buscar_per_nom(l: list[Hotel], qury: str) -> list[Hotel]:
    cleanName: str = qury.lower()
    i = 0
    result: list[Hotel] = []
    while i < len(l):
        if l[i].nom.lower().find(cleanName):
            result.append(l[i])
        i += 1
    return result


# 2.4
def buscar_per_estrelles(hotels: list[Hotel], estrelles: int) -> list[Hotel]:
    return list(filter(lambda h: h.estrelles == estrelles, hotels))


# 2.5
def buscar_hotels(hotels: list[Hotel]) -> None:
    criteriCerca = input(
        'Introdueix criteri de cerca (1 - per nom, 2 - per estrelles):'
    )
    try:
        opcio = int(criteriCerca)
        if opcio == 1:
            nom = input("Introdueix el nom de l'hotel:")
            matching_hotels = buscar_per_nom(hotels, nom)
            numHotelsNom = len(matching_hotels)
            if numHotelsNom > 0:
                print(f"S'han trobat {numHotelsNom} hotels amb aquest nom")
                print(mostrar_noms_hotels(matching_hotels))
            else:
                print("No s'han trobat hotels")

        elif opcio == 2:
            flag = False
            while not flag:
                try:
                    estrelles = int(input('Estrelles? '))
                    if estrelles < 1 or estrelles > 5:
                        print(
                            "Error: el número d'estrelles ha de ser un valor entre 1 i 5"
                        )
                    else:
                        flag = True
                        matching_hotels = buscar_per_estrelles(
                            hotels, estrelles
                        )
                        numHotelsEstrelles = len(matching_hotels)
                        if numHotelsEstrelles != 0:
                            print(
                                f"S'han trobat {numHotelsEstrelles} hotels de {estrelles} estrelles"
                            )
                            print(mostrar_noms_hotels(matching_hotels))
                except ValueError:
                    print(
                        "Error: el número d'estrelles ha de ser un valor enter"
                    )

    except ValueError:
        print("No s'han trobat hotels")


# 2.6
def hotel_mes_proper(
    hotels: list[Hotel], lat: float, long: float
) -> tuple[Hotel | None, float | None]:
    return min(
        zip(
            hotels,
            list(
                map(
                    lambda h: math.sqrt(
                        ((h.longitud - long) * (h.longitud - long))
                        + ((h.latitud - lat) * (h.latitud - lat))
                    ),
                    hotels,
                )
            ),
        ),
        key=lambda x: x[1],
        default=(None, None),
    )


# 2.8
def main2() -> None:
    try:
        hotels: list[Hotel] = importar_hotels('./hotels.csv', ';')
        barris: dict[int, Barri] = importar_barris('./barris.csv', ';')
        districtes: dict[int, Districte] = importar_districtes(
            './districtes.csv', ';'
        )
        omplir_llista_barris(districtes, barris)
        opcio = 'a'
        while opcio != 's':
            opcio = input(mostrar_menu()).lower()
            if opcio == '1':
                mostrat_hotels(hotels)
            elif opcio == '2':
                mostrat_hotels(ordenar_per_estrelles(hotels))
            elif opcio == '3':
                buscar_hotels(hotels)
            elif opcio == '4':
                try:
                    latitud = float(input('Introdueix una latidud: '))
                    longitud = float(input('Introdueix una longitud: '))
                    properissim: tuple[
                        Hotel | None, float | None
                    ] = hotel_mes_proper(hotels, latitud, longitud)
                    print(
                        f"L'hotel més proper és el {properissim[0]} a {properissim[1]} kms"
                    )
                except ValueError:
                    print('Error: latitud i longitud han de ser valors reals')

            elif opcio == 's':
                print('Sortint del programa')
            else:
                print('Opció no permesa')

    except FileNotFoundError as e:
        print('Error llegint fitxers: ', e)
    except Exception as e:
        print('Error processant els fitxers: ', e)

    print('© Marina Catalan, Daniel Hurtado')


# 3.1
def ordenar_per_nom(hotels: list[Hotel]) -> list[Hotel]:
    disposableHotels = hotels
    disposableHotels.sort(key=lambda hotel: hotel.nom.lower())
    return disposableHotels


# 3.2
def carrers_amb_hotels(hotels: list[Hotel]) -> set[str]:
    carrers: set[str] = set()
    for hotel in hotels:
        carrers.add(hotel.carrer)
    return carrers


# 3.3
def estrelles_per_barri(
    hotels: list[Hotel], dicBarris: dict[int, Barri]
) -> dict[str, list[int]]:
    dicEstrelles: dict[str, list[int]] = {}
    for barri in dicBarris.values():
        listHotels: list[Hotel] = []
        for hotel in hotels:
            if hotel.codi_barri == barri:
                listHotels.append(hotel)
        listEstrelles = [
            len(buscar_per_estrelles(listHotels, 1)),
            len(buscar_per_estrelles(listHotels, 2)),
            len(buscar_per_estrelles(listHotels, 3)),
            len(buscar_per_estrelles(listHotels, 4)),
            len(buscar_per_estrelles(listHotels, 5)),
        ]
        dicEstrelles[barri.nom] = listEstrelles
    return dicEstrelles


# 3.4
def densitat_per_districte(
    hotels: list[Hotel],
    barris: dict[int, Barri],
    districtes: dict[int, Districte],
) -> dict[int, float]:
    suma_barris: dict[int, int] = {}
    for hotel in hotels:
        suma_barris[hotel.codi_barri] += 1
    result: dict[int, float] = {}
    for codi in districtes.keys():
        result[codi] = 0
    for (codi, barri) in barris.items():
        result[barri.codi_districte] = (
            suma_barris[codi] / districtes[barri.codi_districte].extensio
        )
    return result


# 3.5
def afegir_prefixe_int(hotel: Hotel) -> None:
    if hotel.telefon[0] != '+':
        hotel.telefon = '+34' + hotel.telefon


# 3.6
def modificar_telefons(hotels: list[Hotel]):
    _ = map(afegir_prefixe_int, hotels)


# 3.7
def estrelles_per_districte(
    hotels: list[Hotel],
    barris: dict[int, Barri],
    districtes: dict[int, Districte],
) -> dict[str, list[int]]:
    districte_to_barri = {
        nom_barri: districtes[codi_districte].nom
        for nom_barri, codi_districte in map(
            lambda barri: (barri.nom, barri.codi_districte), barris.values()
        )
    }
    per_barri = {
        districte_to_barri[nom_barri]: estrelles
        for nom_barri, estrelles in estrelles_per_barri(hotels, barris).items()
    }

    result: dict[str, list[int]] = {}
    for districte in districtes.values():
        result[districte.nom] = [0, 0, 0, 0, 0]

    for nom_barri, estrelles in per_barri.items():
        nom_districte = districte_to_barri[nom_barri]
        result[nom_districte][0] += estrelles[0]

    return result


# 3.8
def escriure_fitxer_log(nom: str, instruction: int):
    logFile = open(nom, 'a')
    ara = datetime.datetime.now().__str__()
    _ = logFile.write(ara + ' opció ' + str(instruction) + '\n')


# 3.9

# 3.10
def main() -> None:
    try:
        hotels: list[Hotel] = importar_hotels('./hotels.csv', ';')
        barris: dict[int, Barri] = importar_barris('./barris.csv', ';')
        districtes: dict[int, Districte] = importar_districtes(
            './districtes.csv', ';'
        )
        omplir_llista_barris(districtes, barris)
        opcio = 'a'
        while opcio != 's':
            opcio = input(mostrar_menu()).lower()

            try:
                if opcio.isdigit():
                    intOpcio = opcio
                    escriure_fitxer_log('practica3.log', int(intOpcio))
            except Exception:
                print('Error generant fitxer de log')

            if opcio == '1':
                mostrat_hotels(hotels)
            elif opcio == '2':
                mostrat_hotels(ordenar_per_estrelles(hotels))
            elif opcio == '3':
                buscar_hotels(hotels)
            elif opcio == '4':
                try:
                    latitud = float(input('Introdueix una latidud: '))
                    longitud = float(input('Introdueix una longitud: '))
                    properissim: tuple[
                        Hotel | None, float | None
                    ] = hotel_mes_proper(hotels, latitud, longitud)
                    print(
                        f"L'hotel més proper és el {properissim[0]} a {properissim[1]} kms"
                    )
                except ValueError:
                    print('Error: latitud i longitud han de ser valors reals')

            elif opcio == '5':
                mostrat_hotels(ordenar_per_nom(hotels))
            elif opcio == '6':
                carrers = carrers_amb_hotels(hotels)
                print(
                    f'Hi ha {len(carrers)} carrers amb algun hotel: {carrers}'
                )
            elif opcio == '7':
                for nom_barri, estrelles in estrelles_per_barri(
                    hotels, barris
                ).items():
                    print(f'Barri {nom_barri}:')
                    for i in range(0, 5):
                        print(f'    {estrelles[i]} hotels de {i+1} estrelles')
            elif opcio == '8':
                for codi_districte, densitat in sorted(
                    densitat_per_districte(hotels, barris, districtes).items()
                ):
                    print(f'Districte {codi_districte}: {densitat} hotels/km2')
                for nom_districte, estrelles in estrelles_per_districte(
                    hotels, barris, districtes
                ).items():
                    print(f'{nom_districte}:')
                    for i in range(0, 5):
                        print(f'    {estrelles[i]} hotels de {i+1} estrelles')
            elif opcio == '9':
                modificar_telefons(hotels)
            elif opcio == 's':
                print('Sortint del programa')
            else:
                print('Opció no permesa')

    except FileNotFoundError as e:
        print('Error llegint fitxers: ', e)
    except Exception as e:
        print('Error processant els fitxers: ', e)

    print('© Marina Catalan, Daniel Hurtado')


if __name__ == '__main__':
    main()
