--1
SELECT NOM, DNI
FROM ESPECTADORS
ORDER BY NOM, DNI;

-- 2
SELECT NOM
FROM ESPECTADORS
WHERE CIUTAT = 'Barcelona'
ORDER BY NOM;

-- 3
select nom, cognoms
from ESPECTADORS
where cognoms like 'M%'
order by nom, cognoms;

-- 4
SELECT NOM, COGNOMS, DNI
FROM ESPECTADORS
WHERE DNI IN (SELECT DNI_CLIENT
              FROM ENTRADES)
ORDER BY NOM, COGNOMS, DNI;

-- PRINT '--5--';
SELECT NOM, COGNOMS, DNI
FROM ESPECTADORS
WHERE CIUTAT != 'Barcelona'
ORDER BY NOM, COGNOMS, DNI;

--  6 dieeee
SELECT DISTINCT RECINTES.NOM
FROM RECINTES JOIN ESPECTACLES
ON RECINTES.CODI = ESPECTACLES.CODI_RECINTE
WHERE ESPECTACLES.INTERPRET = 'La Joventut de la Faràndula' OR ESPECTACLES.INTERPRET = 'El Tricicle'
ORDER BY RECINTES.NOM;

-- 7
SELECT CODI, NOM,TIPUS,TO_CHAR(DATA_INICIAL, 'DD/MM/YYYY') AS DATA_INICIAL
FROM ESPECTACLES
WHERE TO_CHAR(DATA_INICIAL, 'YYYY') = '2021'
ORDER BY CODI, NOM, TIPUS, DATA_INICIAL;

-- 8
select nom, codi, tipus 
from espectacles
where to_char(data_inicial, 'MM/YYYY') = '10/2021' or to_char(data_final, 'MM/YYYY') = '10/2021'
order by codi, nom, tipus;

-- 9
select nom, data_final - data_inicial + 1 as Dies
from espectacles
order by nom, Dies;

-- 10
select nom, cast(current_date - data_final as int) as dies
from ESPECTACLES
order by nom, dies;