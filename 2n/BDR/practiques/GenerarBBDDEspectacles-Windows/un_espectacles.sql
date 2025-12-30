-----------------------------------------
--
-- un_ESPECTACLES.sq
--
-- BASE DE DADES RELACIONALS
-- 2021-2022
-- Enginyeria de Dades
--
-----------------------------------------
-- Carlos Alejandro Párraga, CarlosAlejandro.Parraga@uab.cat
--
-- Enric Martí Gòdia, enric.marti@uab.cat
--
-- Departament Ciències de la Computació
-- Escola d'Enginyeria
-- Universitat Autònoma de Barcelona
-- 
-----------------------------------------
-----------------------------------------
--
-- Aquest script:
--
--        1) Elimina les taules de la base de dades ESPECTACLES,
--        2) elimina les constraints,
--        3) elimina les tuples i 
--        3) elimina els sinònims. 

--
-- Si la base de dades ESPECTACLES no existeix, cal IGNORAR els missatges 
-- d'error que dóna quan s'executa. 
--












set termout on
prompt %
prompt %
prompt % Bases de Dades Relacionals
prompt % Enginyeria Informàtica. 2021-2022
prompt % Departament Ciències de la Computació
prompt % Escola d'Enginyeria (EE)
prompt % Universitat Autònoma de Barcelona (UAB)
prompt %
prompt %
prompt %       "ESPECTACLES"  
prompt %       (Base de dades per a Oracle)
prompt %
prompt %	Aquest script (un_ESPECTACLES.sq):
prompt %
prompt %            1) Elimina les taules de la base de dades ESPECTACLES,
prompt %            2) Elimina les constraints, i
prompt %            3) Elimina els registres. 
prompt %
prompt % 	Si la base de dades ESPECTACLES no existeix, cal IGNORAR 
prompt % 	els missatges d'error que dona. 
prompt %
set termout off


-- Indiquem l'eliminació de les taules
set termout on
prompt %
prompt _
prompt _		1. Eliminant les taules: ESPECTACLES, ESPECTADORS, RECINTES, ZONES_RECINTE, 
prompt _                                  PREUS_ESPECTACLES, SEIENTS, REPRESENTACIONS i ENTRADES
prompt _
set termout off


-- TAULA ESPECTACLES
DROP TABLE ESPECTACLES CASCADE CONSTRAINTS ; 

-- TAULA ESPECTADORS 
DROP TABLE ESPECTADORS CASCADE CONSTRAINTS ; 

-- TAULA RECINTES
DROP TABLE RECINTES CASCADE CONSTRAINTS ; 

-- TAULA ZONES_RECINTE
DROP TABLE ZONES_RECINTE CASCADE CONSTRAINTS ; 

-- TAULA PREUS_ESPECTACLES
DROP TABLE PREUS_ESPECTACLES CASCADE CONSTRAINTS ; 

-- TAULA SEIENTS 
DROP TABLE SEIENTS CASCADE CONSTRAINTS ; 

-- TAULA REPRESENTACIONS 
DROP TABLE REPRESENTACIONS CASCADE CONSTRAINTS ;

-- TAULA ENTRADES 
DROP TABLE ENTRADES CASCADE CONSTRAINTS ;

set termout on
prompt _
prompt _		2. Eliminant les restriccions -constraints-: Claus foranes
prompt _
set termout off

-- Elimina Referència ESPECTACLES --> RECINTES
DROP CONSTRAINT ESPECTACLES_FK1 ;

-- Elimina Referència ZONES_RECINTE--> RECINTES
DROP CONSTRAINT ZONES_RECINTE_FK1 ;

-- Elimina Referència PREUS_ESPECTACLES --> ESPECTACLES
DROP CONSTRAINT PREUS_ESPECTACLES_FK1 ;

-- Elimina Referència PREUS_ESPECTACLES --> ZONES_RECINTE
DROP CONSTRAINT PREUS_ESPECTACLES_FK2 ;

-- Elimina Referència SEIENTS --> ZONES_RECINTE
DROP CONSTRAINT SEIENTS_FK1 ;

-- Elimina Referència ENTRADES --> REPRESENTACIONS
DROP CONSTRAINT ENTRADES_FK1 ;

-- Elimina Referència ENTRADES --> SEIENTS 
DROP CONSTRAINT ENTRADES_FK2 ;

-- Elimina Referència ENTRADES --> ESPECTADORS
DROP CONSTRAINT ENTRADES_FK3 ;

--
-- Eliminant Sinomims 
--
drop public synonym ESPECTACLES; 
drop public synonym ESPECTADORS; 
drop public synonym RECINTES; 
drop public synonym ZONES_RECINTE; 
drop public synonym PREUS_ESPECTACLES; 
drop public synonym SEIENTS; 
drop public synonym REPRESENTACIONS; 
drop public synonym ENTRADES; 

set termout on
prompt %
prompt % Base de Dades ESPECTACLES eliminada! Un altre cop serà...
prompt %



