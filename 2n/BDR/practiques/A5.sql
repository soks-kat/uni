-- 01
-- Intèrprets que van fer algun espectacle l'any 2021, però que no n'han fet cap l'any 2022. Atributs de sortida: Nom de l'intèrpret. Ordenació: Nom.

select distinct esp.interpret
from
    espectacles esp
    join
    representacions rep
    on (esp.codi = rep.codi_espectacle)
where
    to_char(rep.data, 'YYYY') = '2021'
    and (
        esp.interpret not in (
select
    esp.interpret
from
    espectacles esp
    join
    representacions rep
    on (esp.codi = rep.codi_espectacle)
where
    to_char(rep.data, 'YYYY') = '2022'

        )
    )
order by 1
;

-- 02
-- Espectadors (DNI, nom i cognoms) que no han vist cap espectacle de El Tricicle. Atributs de sortida: DNI, Nom, Cognoms. Ordenació: DNI, Nom, Cognoms.

select
    esp.dni,
    esp.nom,
    esp.cognoms
from
    espectadors esp
where
    esp.dni not in (
select
    espc.dni
from
    espectadors espc
    join
    entrades ent
    on espc.dni = ent.DNI_CLIENT
    join
    espectacles espe
    on ent.codi_espectacle = espe.codi
where
    espe.interpret = 'El Tricicle'
    )
order by 1, 2, 3
;



-- 10
-- Representacions on no s'ha venut cap entrada. Mostra el codi de l'espectacle i la data i hora de la representació. NOTA: no us oblideu de mostrar la data i l'hora en els formats corresponents. Atributs de sortida: Codi, Data, Hora. Ordenació: Codi, Data, Hora.

select 
    rep.codi_espectacle as codi, 
    to_char(rep.data, 'DD/MM/YYYY') as data,
    to_char(rep.hora, 'HH24:MI:SS') as hora,
    count(*)
from
    representacions rep join entrades ent
    on rep.codi_espectacle = ent.codi_espectacle
    and rep.data = ent.data
    and rep.hora = ent.hora
group by
    rep.codi_espectacle,
    rep.data,
    rep.hora
-- having
--     count(*) = 0
-- order by
--     1,2,3
order by 4
;-- 

-- 03
-- Intèrprets que van actuar al teatre Municipal però no van actuar mai al teatre Romea. Atributs de sortida: Nom de lintèrpret. Ordenació: Intèrpret.

select distinct esp.interpret
from
    espectacles esp join recintes rec
    on esp.codi_recinte = rec.codi
where
    esp.interpret in (select esp.interpret
                      from
                          espectacles esp join recintes rec
                          on esp.codi_recinte = rec.codi
                      where 
                          rec.nom = 'Municipal'
                      )
    and esp.interpret not in (select esp.interpret
                              from
                                  espectacles esp join recintes rec
                                  on esp.codi_recinte = rec.codi
                              where
                                  rec.nom = 'Romea'
                              )
order by
    1
;

-- 04
-- Recintes on ha actuat El Tricicle però on mai va actuar la Lola Herrera. Atributs de sortida: Nom del recinte. Ordenació: Nom.
select
    r.nom
from
    recintes r
    join
    espectacles e
    on r.codi = e.codi_recinte
where
    e.interpret = 'El Tricicle'
minus
select
    r.nom
from
    recintes r
    join
    espectacles e
    on r.codi = e.codi_recinte
where
    e.interpret = 'Lola Herrera'

order by 1


    ;


-- 05
-- Seients que només s'han ocupat l'any 2021. Atributs de sortida: Codi del recinte, Zona, Fila, Número. Ordenació: Codi, Zona, Fila, Número.

(select s.codi_recinte, s.zona, s.fila, s.numero
from
    seients s join entrades ent
    on s.codi_recinte = ent.codi_recinte
    and s.zona = ent.zona
    and s.fila = ent.fila
    and s.numero = ent.numero
) minus (select s.codi_recinte, s.zona, s.fila, s.numero
        from
            seients s join entrades ent
            on s.codi_recinte = ent.codi_recinte
            and s.zona = ent.zona
            and s.fila = ent.fila
            and s.numero = ent.numero
        where
            to_char(ent.data, 'YYYY') != 2021
        )
order by
    1,2,3,4
;

-- 07
-- Seients lliures (zona, fila i número) per anar a veure Hamlet el dia 6 d'abril de 2022, ordenat per zona, fila i número. Atributs de sortida: Zona, Fila, Número. Ordenació: Zona, Fila, Número.



(
select
s.zona, s.fila, s.numero
from
seients s
where s.codi_recinte = (
select 
    distinct ent.codi_recinte
from
    entrades ent
    join
    espectacles esp
    on ent.codi_espectacle = esp.codi
where
    esp.nom = 'Hamlet'
    and to_char(ent.data, 'DD/MM/YYYY') = '06/04/2022'
)
)
minus
(select 
    ent.zona, ent.fila, ent.numero
from
    entrades ent
    join
    espectacles esp
    on ent.codi_espectacle = esp.codi
where
    esp.nom = 'Hamlet'
    and to_char(ent.data, 'DD/MM/YYYY') = '06/04/2022'
)
order by 1, 2, 3
;


(select codi_recinte, zona, fila, numero
from seients
where
    codi_recinte in (
        select rec.codi
        from
            entrades ent join espectacles esp
            on ent.codi_espectacle = esp.codi
            join recintes rec
            on rec.codi = esp.codi_recinte
        where
            esp.nom = 'Hamlet'
            and to_char(ent.data, 'DD/MM/YYYY') = '06/04/2022'
        )
) minus (select s.codi_recinte, s.zona, s.fila, s.numero
        from entrades ent join seients s
            on s.codi_recinte = ent.codi_recinte
            and s.zona = ent.zona
            and s.fila = ent.fila
            and s.numero = ent.numero
            and esp.nom = 'Hamlet'
            and to_char(ent.data, 'DD/MM/YYYY') = '06/04/2022'
        -- where
        --     codi_recinte not in (select codi_recinte from entrades)
        --     or zona not in (select zona from entrades)
        --     or fila not in (select fila from entrades)
        --     or numero not in (select numero from entrades)
        )
;

select zona, fila, numero
        from seients
        where
            codi_recinte not in (select codi_recinte from entrades)
            -- or zona not in (select zona from entrades)
            -- or fila not in (select fila from entrades)
            -- or numero not in (select numero from entrades)
            ;
select zona from seients;

-- 09
-- Quantitat total de seients que mai han estat ocupats. Atributs de sortida: Quantitat de seients.
select count(*)
from ( select
    codi_recinte, zona, fila, numero
from seients
minus
select 
    distinct codi_recinte, zona, fila, numero
from entrades)
;


-- 11
-- Recintes que han tingut alguna representació sense públic. Atributs de sortida: Nom del recinte. Ordenació: Nom.

select
    distinct r.nom
from
(
(
select
    codi_espectacle,
    data,
    hora
from representacions
)
minus
(select
    rep.codi_espectacle,
    rep.data,
    rep.hora
from
    representacions rep
    join
    entrades en
    on rep.codi_espectacle = en.codi_espectacle
    and rep.data = en.data
    and rep.hora = en.hora
)
) a
join
espectacles esp
on esp.codi = a.codi_espectacle
join
recintes r
on esp.codi_recinte = r.codi
;

-- 14
-- Espectadors que han comprat entrades de 15 euros i també de 21 euros (no necessàriament pel mateix dia ni pel mateix espectacle). Atributs de sortida: Nom, Cognoms de l'espectador. Ordenació: Nom, Cognoms.

select * from
(
select
    distinct esp.nom, esp.cognoms
from 
    espectadors esp
    join
    entrades ent
    on esp.dni = ent.dni_client
    join
    preus_espectacles pe
    on pe.codi_espectacle = ent.codi_espectacle
    and pe.codi_recinte = ent.codi_recinte
    and pe.zona = ent.zona
where
    pe.preu = 15

intersect

select
    distinct esp.nom, esp.cognoms
from 
    espectadors esp
    join
    entrades ent
    on esp.dni = ent.dni_client
    join
    preus_espectacles pe
    on pe.codi_espectacle = ent.codi_espectacle
    and pe.codi_recinte = ent.codi_recinte
    and pe.zona = ent.zona
where
    pe.preu = 21
)
order by 1, 2

;

-- 15
-- Recintes que han venut més de 30 entrades a l'any 2021, però menys de 15 a l'any 2022. Atributs de sortida: Nom del recinte, Ordenació, Nom.

select
    r.nom
from
    recintes r
    join
    entrades en
    on r.codi = en.codi_recinte
where
    to_char(en.data, 'YYYY') = '2021'
group by
    r.codi, r.nom
having
    count(*) > 30

intersect

select
    r.nom
from
    recintes r
    join
    entrades en
    on r.codi = en.codi_recinte
where
    to_char(en.data, 'YYYY') = '2022'
group by
    r.codi, r.nom
having
    count(*) < 15 

order by 1
;


-- 16
-- Els recintes tenen zones amb diferents capacitats. Cal fer una llista de recintes que inclouen zones amb capacitat tant de 5 com de 20 persones, a més de recintes que inclouen zones amb capacitat tant de 10 com de 30 persones. Atributs de sortida: Nom del recinte. Ordenació: Nom. Nota: La capacitat d'un recinte no és el mateix que el nombre de seients (hi pot haver espectadors dempeus!)

(
select
    r.nom
from
    recintes r
    join
    zones_recinte zr
    on r.codi = zr.codi_recinte
where
    zr.capacitat = 5
    -- or zr.capacitat = 30
group by
    r.codi, r.nom
intersect
select
    r.nom
from
    recintes r
    join
    zones_recinte zr
    on r.codi = zr.codi_recinte
where
    zr.capacitat = 20
group by
    r.codi, r.nom
)
union
(
select
    r.nom
from
    recintes r
    join
    zones_recinte zr
    on r.codi = zr.codi_recinte
where
    zr.capacitat = 10
    -- or zr.capacitat = 30
group by
    r.codi, r.nom
intersect
select
    r.nom
from
    recintes r
    join
    zones_recinte zr
    on r.codi = zr.codi_recinte
where
    zr.capacitat = 30
group by
    r.codi, r.nom
)
order by 1
;

-- 21
-- Zona, fila i número dels seients que s'han ocupat sempre en totes les representacions de l'espectacle Els Pastorets. Atributs de sortida: Zona, Fila, Número. Ordenació: Zona, Fila, Número.

(
select
    s.zona, s.fila, s.numero
from
    seients s
where
    s.codi_recinte = 104

minus

select
    en.zona, en.fila, en.numero
from
    entrades en
    join
    espectacles es
    on en.codi_recinte = es.codi_recinte
where
    es.nom = 'Els Pastorets'
)
    

