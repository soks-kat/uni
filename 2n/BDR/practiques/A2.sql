-- 17
-- Entrades (nom de l’espectacle, data, hora, zona, fila i número) adquirides per clients de Barcelona per les representacions 
-- del mes de febrer del 2022 en el teatre Romea. Atributs de sortida: Nom de l'espectacle, Data, Hora, Zona, Fila, Número. 
-- Ordenació: Nom esp., Data, Hora, Zona, Fila, Número.

select espectacles.nom, to_char(entrades.data, 'DD/MM/YYYY') as data, to_char(entrades.hora, 'HH24:MI:SS') as hora, entrades.zona, entrades.fila, entrades.numero
from entrades join espectacles 
    on entrades.codi_espectacle = espectacles.codi
join recintes
    on espectacles.codi_recinte = recintes.codi
where entrades.dni_client in (select dni
                             from espectadors
                             where ciutat = 'Barcelona')
    and to_char(entrades.data, 'MM/YYYY') = '02/2022'
    and recintes.nom = 'Romea'
order by 1,2,3,4,5,6
;

-- 22
-- Per a totes les entrades venudes a espectadors que no són de Barcelona per a espectacles representats a Barcelona, 
-- recuperar les dades de l'espectacle, el recinte, la representació i el seient, a més del preu de l'entrada i 
-- les dades de l'espectador, tot ordenat per nom de recinte, nom d'espectacle i preu de lentrada. 

-- Atributs de sortida: Nom de l'espectacle, Nom del recinte, Data de la representació, Hora de la representació, Zona, Fila, 
-- Número del seient, Preu de l'entrada, Nom de l'espectador, Cognoms de l'espectador. Ordenació: Nom de recinte, Nom d´espectacle, 
-- Preu de l'entrada.

select 
    esp.nom, 
    r.nom, 
    to_char(r.horari, 'DD/MM/YYYY') as data, 
    to_char(r.horari, 'HH24:MI:SS') as hora, 
    ent.zona, 
    ent.fila,
    ent.numero,
    preu.preu,
    pers.nom,
    pers.cognoms

FROM
    RECINTES r join ESPECTACLES esp
    on r.codi = esp.CODI_RECINTE
    join ENTRADES ent
    on esp.codi = ent.CODI_ESPECTACLE
    join PREUS_ESPECTACLES preu
    on esp.codi = preu.CODI_ESPECTACLE
    join ESPECTADORS pers
    on ent.DNI_CLIENT = pers.DNI

where
    pers.ciutat != 'Barcelona'
    and r.ciutat = 'Barcelona'

order by
    r.nom, esp.nom, preu.preu
;

-- 09
-- Ciutats on ha actuat algun cop El Tricicle. S’ha de recuperar nom de la ciutat, nom de l’espectacle que s’hi ha representat i 
-- dates inicial i final de les representacions. 
-- Atributs de sortida: nom de la ciutat, nom de l'espectacle, data inicial, data final. 
-- Ordenació: Nom ciutat, Nom esp., Data ini., Data fi.

select 
    r.ciutat,
    esp.nom,
    to_char(esp.data_inicial, 'DD/MM/YYYY') as inici,
    to_char(esp.data_final, 'DD/MM/YYYY') as fi
FROM
    ESPECTACLES esp join RECINTES r
    on esp.CODI_RECINTE = r.CODI
where
    esp.INTERPRET = 'El Tricicle'
;

-- 04
-- Data (en format YYYY/MM/DD) i hora (en format HH24:MI:SS) de totes les representacions de 
-- l'espectacle La Extraña Pareja ordenades per data i hora. 
-- Atributs de sortida: Data, Hora. Ordenació: Data, Hora.

select
    to_char(rep.data, 'DD/MM/YYYY') as data,
    to_char(rep.hora, 'HH24/MI/SS') as hora
from 
    representacions rep join espectacles esp
    on rep.codi_espectacle = esp.codi
where
    esp.nom = 'La extraña pareja'
order BY
    data, hora
;

-- 18
-- Nom dels espectacles representats a Barcelona pels quals han comprat entrades espectadors que viuen fora de la ciutat.
-- Atributs de sortida: Nom de l'espectacle. Ordenació: Nom.

select esp.nom
from
    ESPECTACLES esp join RECINTES r
    on esp.CODI_RECINTE = r.CODI
    join ENTRADES ent
    on esp.codi = ent.CODI_ESPECTACLE
    join ESPECTADORS pers
    on ent.DNI_CLIENT = pers.DNI

where
    pers.CIUTAT != 'Barcelona'
    and r.CIUTAT = 'Barcelona'
order by esp.NOM
;

-- 06
-- Nom dels espectacles realitzats per La Juventud de la Farándula. Atributs de sortida: Nom de l'espectacle. Ordenació: Nom esp.

select nom
from ESPECTACLES
where INTERPRET = 'La Joventut de la Faràndula'
order by NOM
;

-- 02
-- Espectacles que comencen al desembre de l'any 2021 i acaben al gener de l'any 2022. 
-- Atributs de sortida: Codi, Nom, Tipus i Data inicial (en format 'DD/MM/YYYY'). Ordenació: Codi, Nom, Tipus i Data inicial.

select codi, nom, tipus, to_char(data_inicial, 'DD/MM/YYYY') as inici
from ESPECTACLES
WHERE
    to_char(data_inicial, 'MM/YYYY') = '12/2021'
    and to_char(DATA_FINAL, 'MM/YYYY') = '01/2022'
order BY
    codi, nom, tipus, inici
;

-- 08 ----
-- Codi dels espectacles, dia de la representació i DNI dels clients amb les entrades reservades per al mes de març del 2022 
-- en algun dels recintes amb codi 101, 103 o 105, ordenats per codi d’espectacle i dia de representació. 
-- Si un client té reservada més d’una entrada per al mateix expectacle només ha de sortir un cop. 
-- Atributs de sortida: Codi de l'espectacle, Data de la representació, DNI del client. Ordenació: Codi, Nom, DNI.

select 
    esp.codi, 
    to_char(rep.data, 'DD/MM/YYYY') as data,
    pers.dni
from
    ESPECTACLES esp join REPRESENTACIONS rep
    on esp.CODI = rep.CODI_ESPECTACLE
    join ENTRADES ent
    on esp.codi = ent.CODI_ESPECTACLE
    join ESPECTADORS pers
    on ent.DNI_CLIENT = pers.DNI
    join RECINTES rec
    on esp.CODI_RECINTE = rec.codi
where
    to_char(rep.DATA, 'MM/YYYY') = '03/2022'
    and rec.codi in (101, 103, 105)
    -- and esp.codi in (select
    --                     distinct
    --                     concat(cast(esp.codi as varchar), cast(pers.dni as varchar))
    --                 from
    --                     ESPECTACLES esp join REPRESENTACIONS rep
    --                     on esp.CODI = rep.CODI_ESPECTACLE
    --                     join ENTRADES ent
    --                     on esp.codi = ent.CODI_ESPECTACLE
    --                     join ESPECTADORS pers
    --                     on ent.DNI_CLIENT = pers.DNI
    --                 )
group BY
    esp.codi, rep.data, pers.dni
order BY
    1
;

                    select
                        -- distinct
                        cast(esp.codi as varchar), 
                        cast(pers.dni as varchar)
                    from
                        ESPECTACLES esp join REPRESENTACIONS rep
                        on esp.CODI = rep.CODI_ESPECTACLE
                        join ENTRADES ent
                        on esp.codi = ent.CODI_ESPECTACLE
                        join ESPECTADORS pers
                        on ent.DNI_CLIENT = pers.DNI
                        ;
-- 1
-- 20
-- Espectacles dels intèrprets 'Dagoll Dagom' i 'El Tricicle'. Atributs de sortida: Codi, Nom, Tipus, Data Inicial (en format 'DD/MM/YYYY'). Ordenació: Codi, Nom, Tipus, Data Inicial.
 
select codi, nom, tipus, to_char(data_inicial, 'DD/MM/YYYY') as data
from espectacles
WHERE
    INTERPRET in ('Dagoll Dagom', 'El Tricicle')
order BY
    1,2,3,4
;

-- 3
-- 21
-- Espectacles que han rebut espectadors de Tarragona, Cerdanyola o Sabadell a l'any 2022. Atributs de sortida: Nom de l'espectacle. Ordenació: Nom.

select unique esp.nom
from 
    espectacles esp join entrades ent
    on esp.codi = ent.codi_espectacle
    join espectadors pers
    on ent.dni_client = pers.dni
where
    pers.CIUTAT in ('Tarragona', 'Cerdanyola', 'Sabadell')
    and to_char(ent.data, 'YYYY') = '2022'
order by 1
;

-- 4 ------
-- 23
-- Diferència entre el preu màxim i el preu mínim de totes les entrades dels espectacles de teatre. Atributs de sortida: Diferència.
select max(preu)-min(preu) as diferencia
from
    PREUS_ESPECTACLES
order by 
    1
;

-- 5
-- 10
-- Nom, cognoms i adreça dels espectadors que han adquirit alguna entrada per la representació del dia 20 de novembre del 2021 a les 21h de West Side Story, ordenats per cognoms i adreça. Atributs de sortida: Nom, Cognoms, Adreça. Ordenació: Cognoms, Adreça.

select
    unique
    pers.nom,
    pers.COGNOMS,
    pers.ADREÇA
from 
    entrades ent join espectadors pers
    on ent.dni_client = pers.dni
    join espectacles esp
    on ent.codi_espectacle = esp.codi
where
    to_char(ent.data, 'DD/MM/YYYY') = '20/11/2021'
    and to_char(ent.hora,'HH24') = '21'
    -- and to_char(ent.hora,'HH AM') = '09 PM'
    and esp.nom = 'West Side Story'
order BY
    2,3
;

-- 13
-- Nom i tipus de tots els espectacles el seu nom comenci per la lletra 'E' i tingui alguna representació en durant l'any 2022. Atributs de sortida: Nom de l'espectacle, Tipus. Ordenació: Nom.

select distinct esp.nom, esp.tipus
from 
    espectacles esp join representacions rep
    on esp.codi = rep.codi_espectacle
where
    esp.nom like 'E%'
    and to_char(rep.data, 'YYYY') = '2022'
order BY
    1
;

-- 19
-- Espectacles que entre els preus inclouen seients de 15 euros o de 21 euros. Atributs de sortida: Nom de lespectacle. Ordenació: Nom.

select distinct esp.nom
from
    ESPECTACLES esp join PREUS_ESPECTACLES preus
    on esp.codi = preus.codi_espectacle
where
    preus.preu in (15, 21)
order by nom
;