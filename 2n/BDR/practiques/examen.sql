-- 1
-- Nombre total de recintes diferents amb alguna zona capaç d'allotjar més de 20 persones. Atributs de sortida: num_recintes.
-- count(distinct rec.codi)
select count(distinct rec.codi)
from 
    RECINTES rec join ZONES_RECINTE z
    on rec.codi = z.CODI_RECINTE
where
    z.capacitat > 20
order BY
    1
;

-- 2
-- Nom dels espectacles que s'han representat a Barcelona i que han començat o acabat el mes de gener del 2022, amb els números d'entrades venudes respectius. Atributs de sortida: Nom de l'espectacle i número d'estrades.

select esp.nom, count(*) as num_entr
from ESPECTACLES esp join ENTRADES ent
    on esp.CODI = ent.CODI_ESPECTACLE
    join RECINTES rec
    on esp.CODI_RECINTE = rec.CODI
where
    rec.CIUTAT = 'Barcelona'
    AND
    (to_char(esp.DATA_INICIAL, 'MM/YYYY') = '01/2022'
    or to_char(esp.DATA_FINAL, 'MM/YYYY') = '01/2022')
group BY
    esp.codi,
    esp.nom
order BY
    1,2
;

-- 3
-- Espectadors que hagin adquirit més de 5 entrades per a algun espectacle. Atributs de sortida: DNI, nom, cognoms, codi de l'espectacle.

select pers.dni, pers.nom, pers.cognoms, ent.codi_espectacle
from 
    espectadors pers join entrades ent
    on pers.dni = ent.dni_client
group by
    pers.dni,
    pers.nom,
    pers.cognoms,
    ent.codi_espectacle
having
    count(*) > 5
order by
    1,2,3
;

-- 4
-- Espectacle i representació de què s'han venut més entrades. Atributs de sortida: nom de l'espectacle, data, hora.

select 
    esp.nom,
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
    rep.codi_espectacle,
    esp.nom,
    rep.data,
    rep.hora
having
    count(*) = (
        select 
            max(count(*))
        from
            representacions rep join entrades ent
                on ent.codi_espectacle = rep.codi_espectacle
                and ent.data = rep.data
                and ent.hora = rep.hora
        group by
            rep.codi_espectacle,
            rep.data,
            rep.hora
        )
;

-- 5
-- Percentatge de seients que no són de Pis. Es calcula dividint el nombre de seients que no són a la zona "Pis" en el nombre total de seients i multiplicant per 100. Atributs de sortida: percentatge.

--  / (select count(*) from seients) * 100
select count(*)/avg((select count(*) from seients)) * 100 as percentatge
from seients
where
    zona != 'Pis'
;

-- 6
-- Recintes als Pepe Pinto Pando o José Colorado Gris hagin visitat en algun moment (no necessàriament alhora). Atributs de sortida: Nom dels recintes.

select rec.nom
    from recintes rec
where
    rec.codi in (
        select rec.codi
        from 
            recintes rec join espectacles esp
            on rec.codi = esp.codi_recinte
            join entrades ent
            on esp.codi = ent.codi_espectacle
            join espectadors pers
            on pers.dni = ent.dni_client
        where
            (pers.nom = 'Pepe' and pers.cognoms = 'Pinto Pando')
            or
            (pers.nom = 'José' and pers.cognoms = 'Colorado Gris')
        )
order BY
    1
;

-- 7
-- Espectadors que mai van comprar seients a la Platea. Atributs de sortida: nom i cognoms.

select nom, cognoms
from
    espectadors
where
    dni in (
        select dni_client
        from entrades
        where zona != 'Platea'
)
order BY
    1, 2
;

-- 8

select pers.dni, pers.nom, pers.cognoms
from
    espectadors pers
where 
    pers.dni not in 
    (select pers.dni
    From     
        espectadors pers join entrades ent
        on pers.dni = ent.dni_client
    Where (pers.dni, ent.codi_recinte) not in 
        (Select pers.dni, ent.codi_recinte
        from
            espectadors pers join entrades ent
            on pers.dni = ent.dni_client
            join recintes rec
            on ent.codi_recinte = rec.codi
        where
            rec.nom = 'Victòria'
        ))
order by
    1,2,3
;

-- Espectadors (DNI, nom i cognoms) que han vist tots els espectacles del teatre Victòria. Atributs de sortida: DNI, Nom, Cognoms.

-- select pers.dni, pers.nom, pers.cognoms
-- from
--     espectadors pers join entrades ent
--     on pers.dni = ent.dni_client
--     join recintes rec
--     on ent.codi_recinte = rec.codi
-- where
--     rec.nom = 'Victòria'
-- group by
--     pers.dni,
--     pers.nom,
--     pers.cognoms
-- having 
--     count(distinct ent.codi_espectacle) = (
--         select count(*)
--         from 
--             recintes rec join espectacles esp
--             on rec.codi = esp.codi_recinte
--         where
--             rec.nom = 'Victòria'
--     )
-- order by
--     1,2,3
-- ;
