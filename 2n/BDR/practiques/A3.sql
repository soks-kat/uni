-- 1
-- Nombre de representacions de l'espectacle d'Òpera Otelo. Atributs de sortida: Nombre de representacions. Ordenació: Nombre.

SELECT COUNT(*) as NOM_REPRESENTACIONS
FROM
    representacions rep join espectacles esp
    on rep.codi_espectacle = esp.codi
WHERE
    esp.nom = 'Otelo'
    and esp.tipus = 'Opera'
order by
    NOM_REPRESENTACIONS
;

-- 2
-- Intèrprets que han actuat en més d'una ciutat. Atributs de sortida: Nom de lintèrpret. Ordenació: Nom.

select esp.INTERPRET as interpret
from 
    ESPECTACLES esp join RECINTES rec
    on esp.CODI_RECINTE = rec.CODI
group BY
    esp.INTERPRET
HAVING COUNT(DISTINCT rec.CIUTAT) > 1
order by interpret
;

-- 3
-- Nom, adreça i ciutat dels recintes que únicament han realitzat un únic espectacle. Atributs de sortida: Nom, Adreça, Ciutat. Ordenació: Nom, Adreça, Ciutat.

SELECT rec.nom, rec.adreça, rec.ciutat
from
    RECINTES rec JOIN ESPECTACLES esp
    on rec.CODI = esp.CODI_RECINTE
group BY
    rec.codi,
    rec.nom,
    rec.ADREÇA,
    rec.CIUTAT
    HAVING count(*) = 1
order BY
    rec.nom, rec.ADREÇA, rec.CIUTAT
;

-- 4
-- Nom dels espectacles que s'han representat al Vallès (Sabadell i Sant Cugat del Vallès) i que han començat o acabat el mes de gener de 2022, amb els números d'entrades venudes respectius. Atributs de sortida: Nom dels espectacles, Número d'entrades venudes. Ordenació: Nom, Número.

select esp.nom, count(*) as num_entr
from ESPECTACLES esp join ENTRADES ent
    on esp.CODI = ent.CODI_ESPECTACLE
    join RECINTES rec
    on esp.CODI_RECINTE = rec.CODI
where
    (rec.CIUTAT = 'Sabadell'
    or rec.CIUTAT = 'Sant Cugat del Vallès')
    AND
    (to_char(esp.DATA_INICIAL, 'MM/YYYY') = '01/2022'
    or to_char(esp.DATA_FINAL, 'MM/YYYY') = '01/2022')
group BY
    esp.codi,
    esp.nom
order BY
    1,2
;

-- 5
-- DNI, nom i cognoms dels espectadors que han comprat només una entrada per anar a veure La extraña pareja. Atributs de sortida: DNI, Nom, Cognoms. Ordenació: DNI, Nom, Cognoms.

select pers.dni, pers.nom, pers.cognoms
from ESPECTADORS pers join ENTRADES ent
    on pers.dni = ent.DNI_CLIENT
    join ESPECTACLES esp
    on esp.CODI = ent.CODI_ESPECTACLE
where
    esp.nom = 'La extraña pareja'
group by
    pers.dni,
    pers.nom,
    pers.cognoms
HAVING
    count(*) = 1
order by
    1,2,3
;

-- 6 ---------------
-- Nombre d'espectacles diferents representats a Girona durant l'any 2021. Atributs de sortida: Nombre d'espectacles diferents.
--count(unique esp.codi)
-- TODO: fix
select count(unique esp.codi) as num_espectacle
from 
    espectacles esp 
    -- join representacions rep
    -- on esp.codi = rep.codi_espectacle
    join recintes rec
    on esp.CODI_RECINTE = rec.codi
where
    -- cast(to_char(esp.DATA_INICIAL, 'YYYYMMDD') as int) > '20210000'
    (TO_char(esp.DATA_INICIAL, 'YYYY') = '2021'
    or TO_char(esp.DATA_FINAL, 'YYYY') = '2021'
    or 
        (esp.DATA_INICIAL < TO_DATE('2021', 'YYYY') 
        AND esp.DATA_FINAL > TO_DATE('2021', 'YYYY')))
    AND
    rec.CIUTAT = 'Girona'
-- group BY
--     esp.CODI
ORDER BY
    1
;

-- 7
-- Nombre d'espectadors que ha tingut el teatre La Faràndula per a cada espectacle, ordenats de més a menys espectadors. Atributs de sortida: Nom de l'espectacle, Nombre d'espectadors. Ordenació: Número (descendent).
select 
    esp.nom,
    count(*)as num_espect
from
    espectacles esp join entrades ent
    on esp.codi = ent.codi_espectacle
    join recintes r
    on esp.codi_recinte = r.codi
where
    r.nom = 'La Faràndula'
group by 
    esp.CODI, 
    esp.NOM
order by
    num_espect desc
;

-- 8
-- Nom dels espectacles amb un preu màxim de les entrades superior a 18€. Atributs de sortida: Nom de l'espectacle. Ordenació: Nom.
select esp.nom
FROM
    espectacles esp join preus_espectacles preus
    on esp.codi = preus.codi_espectacle
group by 
    esp.CODI,
    esp.NOM
having 
    max(preus.PREU) > 18
order BY
    1
;

-- 9
-- Capacitat total dels teatres Romea i Victòria combinats. Atributs de sortida: Capacitat. Nota: La capacitat d'un teatre no és el mateix que el nombre de seients (hi pot haver espectadors dempeus!)

select sum(capacitat) as capacitat_total
from 
    RECINTES r join ZONES_RECINTE z
    on r.CODI = z.CODI_RECINTE
where 
    r.nom in ('Romea', 'Victòria')
-- group by
--     r.CODI,
--     r.NOM
;

-- 10
-- Espectadors que han adquirit una sola entrada d'un espectacle, ordenats per cognoms i codi. Atributs de sortida: DNI, Nom, Cognoms, Codi de l'espectacle. Ordenació: Cognoms, Codi.

select pers.dni, pers.nom, pers.cognoms, esp.codi as codi_espectacle
from espectadors pers join entrades ent
    on pers.dni = ent.dni_client
    join espectacles esp
    on esp.codi = ent.codi_espectacle
group by
    pers.dni,
    pers.nom,
    pers.cognoms,
    esp.codi
having
    count(*) = 1
order by
    3,4
;