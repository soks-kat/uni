-- 20
-- Representació amb més entrades venudes. Atributs de sortida: Codi d'espectacle, Data, Hora, Nom de l'intèrpret i Codi del recinte. Ordenació: Codi esp., Data, Hora

select 
    esp.codi as codi_espectacle,
    to_char(rep.data, 'DD/MM/YYYY') as data, 
    to_char(rep.hora, 'HH24:MI:SS') as hora,
    esp.INTERPRET,
    rec.codi
from
    representacions rep join entrades ent
    on rep.codi_espectacle = ent.codi_espectacle
    join espectacles esp
    on esp.codi = rep.codi_espectacle
    join RECINTES rec
    on esp.CODI_RECINTE = rec.codi
group BY
    esp.codi,
    esp.INTERPRET,
    rep.data,
    rep.hora,
    rec.codi
having
    count(*) = (select max(count(*))
                from 
                    REPRESENTACIONS rep join entrades ent
                    on rep.CODI_ESPECTACLE = ent.codi_espectacle
                group by
                    rep.codi_espectacle,
                    rep.data,
                    rep.hora
                )
order BY
    1,2,3
FETCH FIRST 1 ROW ONLY
-- limit 1
-- SELECT nom, cognoms
-- FROM Socis
-- WHERE data_alta = (SELECT MIN (data_alta)
-- FROM soci
-- WHERE codi = ANY
-- ( SELECT codi_soci
-- FROM Préstecs
-- WHERE data_devolució IS NULL);s);
;
-- select max(count(*))
--                 from 
--                     ESPECTACLES esp join entrades ent
--                     on esp.codi = ent.codi_espectacle
--                 group by
--                     rep.codi_espectacle,
--                     rep.data,
--                     rep.hora
-- ;

-- 11
-- Ciutat que no sigui Barcelona on es realitzen més espectacles. Atributs de sortida: Nom de la ciutat. Ordenació: Nom.

select rec.ciutat
from
    RECINTES rec join ESPECTACLES esp
    on esp.CODI_RECINTE = rec.CODI
where
    rec.CIUTAT != 'Barcelona'
group BY
    rec.CIUTAT
having 
    count(*) = (select max(count(*))
                from 
                    RECINTES rec join ESPECTACLES esp
                    on esp.CODI_RECINTE = rec.CODI
                where
                    rec.CIUTAT != 'Barcelona'
                group BY
                    rec.CIUTAT
                )
;

-- 05
-- Nom del recinte (o els recintes) amb una capacitat total més gran. Atributs de sortida: Nom del recinte. Ordenació: Nom. Nota: La capacitat d'un recinte no és el mateix que el nombre de seients (hi pot haver espectadors dempeus!)

select rec.nom
from 
    RECINTES rec join ZONES_RECINTE z
    on rec.codi = z.CODI_RECINTE
group BY
    rec.codi,
    rec.NOM
having
    count(*) = (select max(count(*))
                from 
                    RECINTES rec join ZONES_RECINTE z
                    on rec.codi = z.CODI_RECINTE
                group BY
                    rec.codi,
                    rec.NOM
                )
order by 1 desc
FETCH FIRST 1 ROW ONLY
;

-- 21 ----
-- Espectador que ha comprat més entrades del teatre La Farándula de Sabadell. També mostra el nombre d'entrades comprades. NOTA: hi pot haver més d'un espectador. Atributs de sortida: DNI, Nom, Cognoms, Número d'entrades comprades. Ordenació: DNI.

select
    pers.dni,
    pers.nom,
    pers.cognoms,
    count(*) as num_entrades
from
    recintes rec join espectacles esp
    on rec.codi = esp.CODI_RECINTE
    join entrades ent
    on esp.codi = ent.codi_espectacle
    join espectadors pers
    on ent.dni_client = pers.DNI
where
    rec.nom = 'La Faràndula'
group BY
    pers.dni,
    pers.nom,
    pers.cognoms
having
    count(*) = (select
                    max(count(*))
                from
                    recintes rec join espectacles esp
                    on rec.codi = esp.CODI_RECINTE
                    join entrades ent
                    on esp.codi = ent.codi_espectacle
                    join espectadors pers
                    on ent.dni_client = pers.DNI
                where
                    rec.nom = 'La Faràndula'
                group BY
                    pers.dni,
                    pers.nom,
                    pers.cognoms
                )
order BY
    pers.dni
;

-- 26
-- Recaptació més gran per a una representació. Atributs de sortida: Recaptació.

SELECT rep.codi_espectacle, rep.data, rep.hora,
       SUM(preus.preu) AS preu_total
from 
    representacions rep join PREUS_ESPECTACLES preus
    on rep.codi_espectacle = preus.codi_espectacle
    join entrades ent
    on rep.codi_espectacle = ent.codi_espectacle
    and rep.data = ent.data
    and rep.hora = ent.hora
   and ent.zona = preus.zona
group by
    rep.codi_espectacle,
    rep.data,
    rep.hora,
    preus.preu,
    preus.CODI_RECINTE,
    preus.zona
order BY
    preu_total
    desc
FETCH FIRST 1 ROW ONLY
;

-- 04
-- Nom dels espectacles que s'han representat al mateix recinte que L'auca del senyor Esteve. NOTA: L'auca del senyor Esteve no ha de figurar a la llista. Atributs de sortida: Nom de l'espectacle. Ordenació: Nom.

select esp.nom
from
    espectacles esp join recintes rec 
    on esp.codi_recinte = rec.codi
where 
    esp.nom != 'L''auca del senyor Esteve'
    and rec.codi = (select rec.codi
                    from 
                        espectacles esp join recintes rec 
                        on esp.codi_recinte = rec.codi
                    where esp.nom = 'L''auca del senyor Esteve'
                    )
order by 1
;

-- 18
-- Seient (zona, fila i número) més venut del teatre Victòria. Mostra també el nombre d'entrades venudes. NOTA: Hi pot haver més d'un seient. Atributs de sortida: Zona, Fila, Número del seient, Número d'entrades venudes. Ordenació: Zona, Fila, Número seient.

select s.zona, s.fila, s.numero, count(*) as num_entrades_venudes
from
    seients s join entrades ent
    on s.codi_recinte = ent.codi_recinte
    and s.zona = ent.zona
    and s.fila = ent.fila
    and s.numero = ent.numero
    join recintes rec
    on s.codi_recinte = rec.codi
where
    rec.nom = 'Victòria'
group by
    s.codi_recinte,
    s.zona,
    s.fila,
    s.numero
having
    count(*) = (
                select max(count(*))
                from
                    seients s join entrades ent
                    on s.codi_recinte = ent.codi_recinte
                    and s.zona = ent.zona
                    and s.fila = ent.fila
                    and s.numero = ent.numero
                    join recintes rec
                    on s.codi_recinte = rec.codi
                where
                    rec.nom = 'Victòria'
                group by
                    s.codi_recinte,
                    s.zona,
                    s.fila,
                    s.numero
                )
order BY
    1, 2, 3
;

-- 09
-- Nom de l'intèrpret que ha fet més representacions. També mostra el nombre de representacions. NOTA: hi pot haver més d'un intèrpret. Atributs de sortida: nom de l'intèrpret, nombre de representacions. Ordenació: Nom.

select esp.interpret, count(*) as num_rep
from 
    espectacles esp join representacions rep
    on esp.codi = rep.codi_espectacle
group by
    esp.interpret
having
    count(*) = (select max(count(*))
                from 
                    espectacles esp join representacions rep
                    on esp.codi = rep.codi_espectacle
                group by
                    esp.interpret
                )
;

-- 07
-- Codi i nom del recinte que ha venut més entrades a l'any 2021. També mostra el nombre d'entrades venudes. NOTA: hi pot haver més d'un recinte. Atributs de sortida: Nom del recinte, Codi del recinte, Nombre d'entrades venudes. Ordenació: Codi.

select rec.codi, rec.nom, count(*) as num_entrades
from 
    recintes rec join espectacles esp
    on rec.codi = esp.codi_recinte
    join entrades ent
    on esp.codi = ent.codi_espectacle
where to_char(ent.data, 'YYYY') = '2021'
group by
    rec.codi,
    rec.nom
order by num_entrades desc
fetch first 1 row only
;

-- 15
-- Nom de l'espectacle teatral amb més espectadors. Mostra també el nombre d'espectadors. Atributs de sortida: Nom, Nombre d'espectadors. Ordenació: Nom.

select esp.nom, count(*) as num_espectadors
from
    espectacles esp join entrades ent
    on esp.codi = ent.codi_espectacle
where 
    esp.tipus = 'Teatre'
group by
    esp.nom, esp.codi
having
    count(*) = (select max(count(*))
                from
                    espectacles esp join entrades ent
                    on esp.codi = ent.codi_espectacle
                where 
                    esp.tipus = 'Teatre'
                group by
                    esp.nom, esp.codi
                )
order by nom
;

-- 17
-- Codi, nom i ciutat del recinte que ha tingut més representacions. Mostra també el nombre de representacions. Atributs de sortida: Codi, Nom, Ciutat, Nombre de representacions. Ordenació: Codi.

select rec.codi, rec.nom, rec.ciutat, count(*) as num_representacions
from 
    recintes rec join espectacles esp
    on rec.codi = esp.codi_recinte
    join representacions rep
    on esp.codi = rep.codi_espectacle
group by
    rec.codi,
    rec.nom,
    rec.ciutat
having
    count(*) = (select max(count(*))
                from
                    recintes rec join espectacles esp
                    on rec.codi = esp.codi_recinte
                    join representacions rep
                    on esp.codi = rep.codi_espectacle
                group by
                    rec.codi,
                    rec.nom,
                    rec.ciutat
                )
;

-- 29
-- Preu mitjà dels espectacles per nombre de representacions. Es calcula dividint la suma de tots els preus en el nombre total de representacions diferents a la base de dades. Atributs de sortida: Preu mitjà.

select sum(avg(preu))/count(count(*))
from
    representacions rep join preus_espectacles preus
    on rep.codi_espectacle = preus.codi_espectacle
    -- (SELECT DISTINCT codi_espectacle, preu
    -- FROM preus_espectacles)
group by
    rep.codi_espectacle,
    rep.hora,
    rep.data
;
SELECT AVG(avg_price) AS avg_price_all_representacions
FROM (
  SELECT
    rep.codi_espectacle,
    rep.data,
    rep.hora,
    AVG(p.preu) AS avg_price
  FROM representacions rep
  JOIN (
    SELECT DISTINCT codi_espectacle, zona, preu
    FROM preus_espectacles
  ) p
    ON rep.codi_espectacle = p.codi_espectacle
  GROUP BY rep.codi_espectacle, rep.data, rep.hora
)
;

-- 01
-- Espectacle amb la zona de recinte més cara. Atributs de sortida: Codi, Nom de l'espectacle, Zona. Ordenació: Codi.

select esp.codi, esp.nom, zon.zona
from 
    espectacles esp join recintes rec
    on esp.codi_recinte = rec.codi
    join zones_recinte zon
    on zon.codi_recinte = rec.codi
    join preus_espectacles preus
    on zon.codi_recinte = preus.codi_recinte
    and zon.zona = preus.zona
where
    preus.preu = (select max(preu) from preus_espectacles)
order by
    1
;

-- 02
-- Nom del recinte i zona amb més capacitat. Atributs de sortida: Nom del recinte, Zona, Capacitat. Ordenació: Nom, Zona, Capacitat. Nota: La capacitat d'un recinte no és el mateix que el nombre de seients (hi pot haver espectadors dempeus!)

select rec.nom, zon.zona, zon.capacitat
from
    recintes rec join zones_recinte zon
    on rec.codi = zon.codi_recinte
where
    zon.capacitat = (select max(capacitat) from zones_recinte)
order by
    1, 2, 3
;

-- 14
-- Nom, ciutat i capacitat del recinte amb menys capacitat. Atributs de sortida: Nom, Ciutat, Capacitat. Ordenació: Nom. Nota: La capacitat d'un recinte no és el mateix que el nombre de seients (hi pot haver espectadors dempeus!)

select rec.nom, rec.ciutat, sum(z.capacitat) as cap_total
from 
    RECINTES rec join ZONES_RECINTE z
    on rec.codi = z.CODI_RECINTE
group BY
    rec.codi,
    rec.NOM,
    rec.ciutat
having
    sum(z.capatat) = (
        select min(sum(z.capacitat))
        from 
            RECINTES rec join ZONES_RECINTE z
            on rec.codi = z.CODI_RECINTE
        group BY
            rec.codi,
            rec.NOM
        )
order BY
    1
;

-- 27
-- Representació amb la major recaptació. Mostra el codi de l'espectacle, el dia i l'hora de la representació, l'intèrpret, el nom del recinte i el total recaptat. Atributs de sortida: Codi d'espectacle, dia, hora, intèrpret, nom del recinte, recaptació.

SELECT 
    rep.codi_espectacle, 
    to_char(rep.data, 'DD/MM/YYYY') as dia,
    to_char(rep.hora, 'HH24:MI:SS') as hora,
    esp.interpret,
    rec.nom as nom_recinte,
    SUM(preus.preu) AS total_recaptat
from 
    representacions rep
    join entrades ent
        on rep.codi_espectacle = ent.codi_espectacle
        and rep.data = ent.data
        and rep.hora = ent.hora
    join preus_espectacles preus
        on preus.codi_espectacle = rep.codi_espectacle
        and preus.codi_recinte = ent.codi_recinte
        and preus.zona = ent.zona
    join espectacles esp
        on esp.codi = rep.codi_espectacle
    join recintes rec
        on rec.codi = esp.codi_recinte
group by
    rep.codi_espectacle,
    rep.data,
    rep.hora,
    -- preus.preu
    esp.interpret,
    rec.nom
having 
    sum(preus.preu) = (
        select max(sum(preus.preu))
        from 
            representacions rep
            join entrades ent
                on rep.codi_espectacle = ent.codi_espectacle
                and rep.data = ent.data
                and rep.hora = ent.hora
            join preus_espectacles preus
                on preus.codi_espectacle = rep.codi_espectacle
                and preus.codi_recinte = ent.codi_recinte
                and preus.zona = ent.zona
        group by
            rep.codi_espectacle,
            rep.data,
            rep.hora
        )
order BY
    1,2,3,4,5,6
;

        select max(sum(preus.preu))
        from 
            representacions rep
            join entrades ent
                on rep.codi_espectacle = ent.codi_espectacle
                and rep.data = ent.data
                and rep.hora = ent.hora
            join preus_espectacles preus
                on preus.codi_espectacle = rep.codi_espectacle
                and preus.codi_recinte = ent.codi_recinte
                and preus.zona = ent.zona
        group by
            rep.codi_espectacle,
            rep.data,
            rep.hora
            ;

-- 19
-- Codi i nom del recinte on s'han fet més representacions. També mostra el nombre de representacions. NOTA: hi pot haver més d'un recinte. Atributs de sortida: Codi, Nom del recinte, Nombre de representacions. Ordenació: Codi.

select rec.codi, rec.nom, count(*) as num_representacions
from 
    espectacles esp join representacions rep
    on esp.codi = rep.codi_espectacle
    join recintes rec
    on rec.codi = esp.codi_recinte
group by
    rec.codi,
    rec.nom    
having
    count(*) = (select max(count(*))
                from 
                    espectacles esp join representacions rep
                    on esp.codi = rep.codi_espectacle
                    join recintes rec
                    on rec.codi = esp.codi_recinte
                group by
                    rec.codi    
                )
order BY
    1
;

-- 28
-- Nom, tipus d'espectacle, data i hora de la representació amb més espectadors. Atributs de sortida: nom, tipus d'espectacle, data, hora. Ordenació: Nom.

select
    esp.nom,
    esp.tipus,
    to_char(rep.data, 'DD/MM/YYYY') as data,
    to_char(rep.hora, 'HH24:MI:SS') as hora
from
    espectacles esp join representacions rep
        on esp.codi = rep.codi_espectacle
    join entrades ent
        on ent.codi_espectacle = rep.codi_espectacle
        and ent.data = rep.data
        and ent.hora = rep.hora
group by
    esp.codi,
    esp.nom,
    esp.tipus,
    rep.data,
    rep.hora
having
    count(*) = (
        select max(count(*))
        from
            espectacles esp join representacions rep
                on esp.codi = rep.codi_espectacle
            join entrades ent
                on ent.codi_espectacle = rep.codi_espectacle
                and ent.data = rep.data
                and ent.hora = rep.hora
        group by
            esp.codi,
            esp.nom,
            rep.data,
            rep.hora
        )
order by
    1
;


-- 12
-- Nom i tipus d'espectacle amb més espectadors. Atributs de sortida: nom, tipus d'espectacle. Ordenació: Nom.

select
    esp.nom,
    esp.tipus
from
    espectacles esp
    join entrades ent
        on ent.codi_espectacle = esp.codi
group by
    esp.codi,
    esp.nom,
    esp.tipus
having
    count(*) = (
        select max(count(*))
        from
            espectacles esp
            join entrades ent
                on ent.codi_espectacle = esp.codi
        group by
            esp.codi,
            esp.nom,
            esp.tipus
        )
order by
    1
;
