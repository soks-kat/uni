/*Consulta 1. 
Codi i denominació dels grups formatius proposats a clients provinents de Barcelona. 
Atributs de sortida: Codi i denominació. Ordre: Codi, denominació.*/

SELECT GR.Codi, GR.Denominacio 
FROM GRUP_FORMATIU GR, POTSER_ENCAIXA PE, 
    SOLICITUD SL, CLIENT CL 
WHERE GR.Codi = PE.Codi_grup 
    AND (PE.Id_projecte = Sl.Id_projecte 
    AND PE.Num_pressupost = SL.Num_pressupost) 
    AND CL.CIF = SL.CIF_client 
    AND UPPER(CL.Localitat) = 'BARCELONA' 
ORDER BY 1, 2; 
 
 
/*Consulta 2.  
Tipus i marca dels dispositius d’empleats que treballen a un departament de Sant Cugat del Vallès. 
Atributs de sortida: Tipus i marca. 
Ordre: Tipus, marca.*/
 
SELECT DI.Tipus, DI.Marca 
FROM DEPARTAMENT DE, EMPLEAT EM, DISPOSITIU DI 
WHERE EM.Nom_departament = DE.Nom 
    AND EM.DNI = DI.DNI_empleat 
    AND UPPER(DE.Ciutat) = 'SANT CUGAT DEL VALLÈS' 
ORDER BY 1, 2;     
 
/*Consulta 3. 
Acció formativa amb més participants. 
Atributs de sortida: Codi del grup formatiu, nombre d'acció formativa i àrea professional. 
Ordre: Codi grup, nombre d'acció, àrea professional.*/
 
SELECT AF.Num_Accio, AF.Codi_grup, AF.Area_professional,  
    COUNT(DISTINCT MA.DNI_participant) AS N_PARTICIPANTS 
FROM ACCIO_FORMATIVA AF, MATRICULA MA 
WHERE AF.Codi_grup = MA.Codi_grup 
    AND AF.Num_accio = MA.Num_accio 
GROUP BY AF.Codi_grup, AF.Num_accio, AF.Area_professional 
HAVING COUNT(DISTINCT MA.DNI_participant) >= ALL( SELECT COUNT(DISTINCT MA.DNI_participant) 
                                                FROM ACCIO_FORMATIVA AF2, MATRICULA MA2 
                                                WHERE AF2.Codi_grup = MA2.Codi_grup 
                                                    AND AF2.Num_accio = MA2.Num_accio 
                                                GROUP BY AF.Codi_grup, AF.Num_accio) 
ORDER BY 1, 2; 
 
 
/*Consulta 4. 
Pressupostos aprovats que superen un preu de 1000. 
Atributs de sortida: Número de pressupost, nom del projecte, CIF del client, raó social del client i preu del pressupost. Ordre: preu de major a menor*/
 
SELECT PR.num_pressupost, P.nom, S.cif_client, C.rao_social, PR.preu 
FROM SOLICITUD S, CLIENT C, PRESSUPOST PR, PROJECTE P 
WHERE PR.aprovat = 1 
    AND S.cif_client = C.CIF 
    AND PR.num_pressupost = S.num_pressupost 
    AND PR.id_projecte = S.id_projecte 
    AND P.id = s.id_projecte 
    AND PR.preu > 1000 
ORDER BY PR.preu DESC;  
 
/*Consulta 5.  
Projectes ordenats pel major nombre de pressupostos aprovats abans del 31 de gener del 2022 (data en format DD/MM/YYYY). 
Atributs de sortida: ID del projecte, nom del projecte i número de pressupostos aprovats 
Ordre: número de pressupostos aprovats, ID del projecte*/
 
SELECT P.ID_PROJECTE, PROJ.NOM, COUNT(*) AS NUM_PRESS_APROVATS 
FROM PRESSUPOST P, PROJECTE PROJ 
WHERE PROJ.ID = P.ID_PROJECTE 
    AND P.APROVAT = 1 
    AND P.DATA <= TO_DATE('31/01/2022', 'DD/MM/YYYY') 
GROUP BY ID_PROJECTE, PROJ.NOM 
ORDER BY NUM_PRESS_APROVATS DESC, 1; 
 
  
/*Consulta 6. 
Docents que usen la plataforma “CAE” per dur a terme les accions formatives tant de nivell superior com de nivell bàsic (no necessàriament alhora). 
Atributs de sortida: Nom, cognoms i correu electrònic dels docents, àrea professional de l’acció formativa i URL de la plataforma 
Ordre: 1r cognom, 2n cognom, nom del docent*/
 
(SELECT D.NOM, D.COGNOM_1, D.COGNOM_2, D.CORREU, AF.AREA_PROFESSIONAL, P.URL 
FROM DOCENT D, ACCIO_FORMATIVA AF, PLATAFORMA P 
WHERE P.NOM = AF.NOM_PLATAFORMA 
    AND UPPER(P.NOM) = 'CAE' 
    AND UPPER(AF.NIVELL_FORMACIO) = 'SUPERIOR' 
    AND D.DNI = AF.DNI_DOCENT) 
UNION  
(SELECT D.NOM, D.COGNOM_1, D.COGNOM_2, D.CORREU, AF.AREA_PROFESSIONAL, P.URL 
FROM DOCENT D, ACCIO_FORMATIVA AF, PLATAFORMA P 
WHERE P.NOM = AF.NOM_PLATAFORMA 
    AND UPPER(P.NOM) = 'CAE' 
    AND UPPER(AF.NIVELL_FORMACIO) = 'BÁSICO' 
    AND D.DNI = AF.DNI_DOCENT) 
ORDER BY 2,3,1; 
 
 
 
 
  
/*Consulta 7. 
Grups formatius que estan bonificats i que tenen més de 10 participants. 
Atributs de sortida: denominació del grup formatiu, número de participants 
Ordre: número de participants.*/
 
(SELECT GR.DENOMINACIO, GR.NUM_PARTICIPANTS, GR.DNI_EMPLEAT 
FROM GRUP_FORMATIU GR, BONIFICACIO B 
WHERE B.CODI_GRUP = GR.CODI) 
MINUS 
(SELECT GR.DENOMINACIO, GR.NUM_PARTICIPANTS, GR.DNI_EMPLEAT 
FROM GRUP_FORMATIU GR, BONIFICACIO B 
WHERE B.CODI_GRUP = GR.CODI 
    AND GR.NUM_PARTICIPANTS <= 10) 
ORDER BY 2; 
 
 
 
/*Consulta 8. 
DNI i nom dels participants que tenen una qualificació de la matricula superior 
a 5. Atributs de sortida: DNI i nom. Ordre: Nom*/
 
SELECT DISTINCT P.DNI, P.NOM 
FROM PARTICIPANT P, MATRICULA M 
WHERE P.DNI = M.DNI_PARTICIPANT AND M.QUALIFICACIO >= 5 
ORDER BY P.NOM; 
 
 
 
  
/*Consulta 9. 
Descripció i preu dels pressupostos el preu dels quals és superior al preu mitjà 
de tots els pressupostos registrats a la base de dades.  
Atributs de sortida: Id del projecte, num_pressupost i el preu. Ordre: Preu.*/
 
SELECT P.ID_PROJECTE, P.NUM_PRESSUPOST, P.PREU 
FROM PRESSUPOST P 
WHERE P.PREU > (SELECT AVG(PREU) 
                    FROM PRESSUPOST) 
ORDER BY P.PREU; 
 
 
/*Consulta 10. 
Nom del departament que té el nombre més gran d’empleats assignats. 
Atributs de sortida: Nom del departament i nombre d’empleats. Ordre: Nom.*/
 
SELECT TOTAL_E.NOM_DEPARTAMENT, TOTAL_E.NUM_EMPLEATS 
FROM (SELECT E.NOM_DEPARTAMENT, COUNT(E.DNI) AS NUM_EMPLEATS 
    FROM EMPLEAT E 
    GROUP BY E.NOM_DEPARTAMENT) TOTAL_E 
ORDER BY 1; 
 
 
 
 
  
/*Consulta 11. 
Codi i denominació dels grups formatius que tinguin registrades més d’una acció formativa. 
Atributs de sortida: codi, denominació i nombre d’accions. Ordre: codi, denominació.*/
 
SELECT GF.CODI, GF.DENOMINACIO, COUNT(AF.NUM_ACCIO) AS TOTAL_AC 
FROM GRUP_FORMATIU GF, ACCIO_FORMATIVA AF 
WHERE GF.CODI = AF.CODI_GRUP 
GROUP BY GF.CODI, GF.DENOMINACIO 
HAVING COUNT(AF.NUM_ACCIO) > 1 
ORDER BY 1,2; 
 
 
 
