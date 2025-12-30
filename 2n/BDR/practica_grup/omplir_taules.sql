
-- has de matar els fills abans dels pares i has d'omplir els pares abans d'omplir els fills

delete from matricula; -- fill de accio formativa i participant
delete from ACCIO_FORMATIVA; -- fill de grup_formatiu, plataforma i docent
delete from participant; -- fill de client
delete from solicitud; -- fill de client i pressupost
delete from client;
delete from potser_encaixa; -- fill de grup formatiu i pressupost
delete from pressupost; -- fill de projecte
delete from projecte; 

delete from docent;
delete from bonificacio; -- fill de grup formatiu i institució
delete from institucio;
delete from grup_formatiu; -- fill de empleat
delete from dispositiu; --fill de empleat
delete from empleat; -- fill de departament
delete from departament;

delete from plataforma;
-- client
prompt insertant en client
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B22222222', 91919191, 'info@grupessentia.com', 'Sant Cugat del Vallès', 22, 'Grup Essentia', 'Servicios');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('A12345678', 915001234, 'contacto@innovatech.es', 'Madrid', 120, 'InnovaTech SA', 'Tecnología');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B87654321', 934112233, 'hola@atlasconstrucciones.com', 'Barcelona', 85, 'Construcciones Atlas SL', 'Construcción');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('Q2801234A', 914567890, 'info@ayto-valdemoro.es', 'Valdemoro', 450, 'Ayuntamiento de Valdemoro', 'Administración Pública');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B11223344', 955667788, 'rrhh@logisticasureste.com', 'Sevilla', 230, 'Logística Sureste SL', 'Logística');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B99887766', 981223344, 'info@retailnova.es', 'A Coruña', 60, 'Retail Nova SL', 'Comercio');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('Q0804321Z', 932345678, 'secretaria@universidadmediterranea.edu', 'Valencia', 900, 'Universidad Mediterránea', 'Educación');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B44332211', 961112233, 'contacto@turismosolplaya.com', 'Alicante', 150, 'Turismo Sol y Playa SA', 'Turismo');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B55667788', 967334455, 'admin@energiaverdeiberia.com', 'Castellón', 310, 'Energía Verde Iberia SL', 'Energía');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B66554433', 976778899, 'info@agrocampo.coop', 'Zaragoza', 70, 'AgroCampo Coop', 'Agroalimentario');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('Q3905678W', 942112233, 'info@serviciossalud-norte.es', 'Santander', 1200, 'Servicio de Salud del Norte', 'Sanidad');
insert into CLIENT (CIF, telefon, correu, localitat, num_treballadors, rao_social, sector)
values('B90909090', 960909090, 'ventas@telecomiberica.com', 'Murcia', 500, 'Telecom Ibérica SA', 'Telecomunicaciones');
commit;

-- PROJECTE
prompt omplint projecte
INSERT INTO PROJECTE (ID, NOM) VALUES (1, 'Definición KPI''s');
INSERT INTO PROJECTE (ID, NOM) VALUES (2, 'Evaluación Desempeño');
INSERT INTO PROJECTE (ID, NOM) VALUES (3, 'Capacitación Gerencial');
INSERT INTO PROJECTE (ID, NOM) VALUES (4, 'Diseño Organizacional');
INSERT INTO PROJECTE (ID, NOM) VALUES (5, 'Selección Personal');
INSERT INTO PROJECTE (ID, NOM) VALUES (6, 'Formación Desarrollo Liderazgo');
INSERT INTO PROJECTE (ID, NOM) VALUES (7, 'Estrategia Retención Talento');
INSERT INTO PROJECTE (ID, NOM) VALUES (8, 'Auditoría Cultura Corporativa');
INSERT INTO PROJECTE (ID, NOM) VALUES (9, 'Formación capacidades comunicativas');
INSERT INTO PROJECTE (ID, NOM) VALUES (10, 'Formación Contabilidad');
INSERT INTO PROJECTE (ID, NOM) VALUES (11, 'Selección Dependiente');
INSERT INTO PROJECTE (ID, NOM) VALUES (12, 'Selección Director Financiero');
INSERT INTO PROJECTE (ID, NOM) VALUES (13, 'Macroformación Dynamics 365');
INSERT INTO PROJECTE (ID, NOM) VALUES (14, 'Plan de Sucesión');
INSERT INTO PROJECTE (ID, NOM) VALUES (15, 'Team Building Granja');
INSERT INTO PROJECTE (ID, NOM) VALUES (16, 'Team Building');
INSERT INTO PROJECTE (ID, NOM) VALUES (17, 'Bienestar Empleados');
commit;

-- pressupost
prompt insertant en pressupost
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(1, 1, 'Definición de KPI''s sobre la felicidad de los trabajadores en sus puestos de trabajo', 500, 160, 660, 1, to_date('07/07/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(1, 2, 'Definición de KPI''s sobre la felicidad de los trabajadores en sus puestos de trabajo', 400, 100, 500, 0, to_date('02/05/2023', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(1, 3, 'Definición de KPI''s sobre la felicidad de los trabajadores en sus puestos de trabajo', 300, 30, 330, 0, to_date('02/07/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(1, 4, 'Definición de KPI''s sobre la felicidad de los trabajadores en sus puestos de trabajo', 400, 300, 700, 1, to_date('30/04/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(2, 1, 'Evaluación del desempeño en situaciones de estrés de los empleados', 900, 200, 1100, 0, to_date('22/09/2022', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(2, 2, 'Evaluación del desempeño en situaciones de estrés de los empleados', 1000, 300, 1300, 0, to_date('22/02/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(2, 3, 'Evaluación del desempeño en situaciones de estrés de los empleados', 600, 400, 1000, 1, to_date('15/10/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(3, 1, 'Capacitación de la cúpula de gerencia en las nuevas formas de gestión', 900, 400, 1300, 0, to_date('12/02/2018', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(3, 2, 'Capacitación de la cúpula de gerencia en las nuevas formas de gestión', 1050, 150, 1200, 0, to_date('01/02/2019', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(3, 3, 'Capacitación de la cúpula de gerencia en las nuevas formas de gestión', 1000, 500, 1500, 1, to_date('05/01/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(4, 1, 'Capacitación de la cúpula de gerencia en las nuevas formas de gestión', 800, 200, 1000, 1, to_date('22/07/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(5, 1, 'Selección de profesional de desarrollo de aplicaciones web', 600, 100, 700, 1, to_date('10/03/2019', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(5, 2, 'Selección de profesional de desarrollo de aplicaciones web', 900, 100, 1000, 0, to_date('02/03/2019', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(5, 3, 'Selección de profesional de desarrollo de aplicaciones web', 600, 400, 1000, 0, to_date('10/06/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(6, 1, 'Formación sobre el desarrollo del liderazgo en estrategias de emergencia', 440, 110, 550, 0, to_date('12/12/2022', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(6, 2, 'Formación sobre el desarrollo del liderazgo en estrategias de emergencia', 400, 300, 700, 1, to_date('14/12/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(7, 1, 'Estrategia de retención de talento en industrias informáticas', 1400, 400, 1800, 1, to_date('19/10/2023', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(8, 1, 'Auditoría de la cultura corporativa y su estado e implementación', 2000, 600, 2600, 1, to_date('24/02/2023', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(9, 1, 'Formación a empleados de primera línia para mejorar sus capacidades comunicativas', 800, 300, 1100, 1, to_date('05/07/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(10, 1, 'Formación avanzada de excel sobre dirigida a contabilidad', 300, 300, 600, 1, to_date('29/07/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(11, 1, 'Selección de dependiente para tiendas de ropa de deporte', 950, 50, 1000, 0, to_date('09/07/2022', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(11, 2, 'Selección de dependiente para tiendas de ropa de deporte', 800, 300, 1100, 1, to_date('10/07/2022', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(12, 1, 'Selección de director financiero', 2000, 3000, 5000, 0, to_date('15/07/2022', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(12, 2, 'Selección de director financiero', 2500, 1500, 4000, 0, to_date('22/09/2022', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(12, 3, 'Selección de director financiero', 3000, 3000, 6000, 0, to_date('09/05/2023', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(12, 4, 'Selección de director financiero', 1500, 2900, 4400, 1, to_date('11/07/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(13, 1, 'Formación completa de Dynamics 365', 2000, 1500, 3500, 1, to_date('22/12/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(14, 1, 'Plan de Sucesión para empresa familiar', 880, 320, 1200, 1, to_date('15/01/2023', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(15, 1, 'Team building de un dia en una granja especializada en estas actividades', 7000, 3000, 10000, 1, to_date('05/02/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(16, 1, 'Team Building formación en futbol futurista', 7000, 2000, 9000, 1, to_date('07/02/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(17, 1, 'Formación y auditoria sobre el bienestar de los empleados y como mejorarlo', 2500, 1500, 4000, 0, to_date('02/01/2020', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(17, 2, 'Formación y auditoria sobre el bienestar de los empleados y como mejorarlo', 3000, 900, 3900, 0, to_date('11/11/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(17, 3, 'Formación y auditoria sobre el bienestar de los empleados y como mejorarlo', 1000, 500, 1500, 0, to_date('12/11/2021', 'DD/MM/YYYY'));
insert into PRESSUPOST (id_projecte, num_pressupost, descripcio, cost, marge, preu, aprovat, data)
values(17, 4, 'Formación y auditoria sobre el bienestar de los empleados y como mejorarlo', 2000, 1800, 3800, 1, to_date('17/03/202', 'DD/MM/YYYY'));
commit;

-- solicitud
prompt inserint a solicitud
insert into solicitud (id_projecte, num_pressupost, cif_client) values(1,1,'B22222222');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(1, 2, 'A12345678');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(1, 3, 'B87654321');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(1, 4, 'Q2801234A');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(2, 1, 'B11223344');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(2, 2, 'B99887766');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(2, 3, 'Q0804321Z');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(3, 1, 'B44332211');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(3, 2, 'B55667788');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(3, 3, 'B66554433');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(4, 1, 'Q3905678W');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(5, 1, 'B90909090');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(5, 2, 'B22222222');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(5, 3, 'A12345678');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(6, 1, 'B87654321');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(6, 2, 'Q2801234A');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(7, 1, 'B11223344');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(8, 1, 'B99887766');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(9, 1, 'Q0804321Z');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(10, 1, 'B44332211');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(11, 1, 'B55667788');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(11, 2, 'B66554433');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(12, 1, 'Q3905678W');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(12, 2, 'B90909090');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(12, 3, 'B22222222');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(12, 4, 'A12345678'); 
insert into solicitud (id_projecte, num_pressupost, cif_client) values(13, 1, 'B87654321');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(14, 1, 'Q2801234A');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(15, 1, 'B11223344');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(16, 1, 'B99887766');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(17, 1, 'Q0804321Z');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(17, 2, 'B44332211'); 
insert into solicitud (id_projecte, num_pressupost, cif_client) values(17, 3, 'B55667788');
insert into solicitud (id_projecte, num_pressupost, cif_client) values(17, 4, 'B66554433');

-- DOCENTS
prompt insertant en docents
INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('44556699B', 'Jose', 'Gonzalez', 'Bulgaria', 666888222, 'jgonzalez@formador.com', 'Matemáticas', 21);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('11223344C', 'Luisa', 'Garcia', 'Martinez', 665544433, 'lgarciam@formacion.com', 'Historia', 18);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('22334455D', 'Eduardo', 'Fernandez', 'Ruiz', 677889900, 'efernandezr@formacion.com', 'Biología', 25);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('33445566E', 'Patricia', 'Navarro', 'Hernandez', 688990011, 'pnavarrob@formacion.com', 'Física', 20);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('44556677F', 'Alberto', 'Santos', 'Gutierrez', 699001122, 'asantosg@formacion.com', 'Literatura', 22);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('55667788G', 'Susana', 'Perez', 'Diaz', 710122233, 'spdiaz@formacion.com', 'Geografía', 19);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('66778899H', 'Ricardo', 'Morales', 'Serrano', 721233344, 'rmoraless@formacion.com', 'Economía', 23);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('77889900I', 'Laura', 'Cabrera', 'Molina', 732344455, 'lcabrera@formacion.com', 'Química', 21);

INSERT INTO DOCENT (DNI, NOM, cognom_1, cognom_2, TELEFON, CORREU, ESPECIALITAT, SALARI_HORA)
VALUES ('88990011J', 'Manuel', 'Rodriguez', 'Rojas', 743455566, 'mrodriguezr@formacion.com', 'Informática', 24);
commit;

-- departament
insert into DEPARTAMENT (nom, ciutat, carrer, num_i_pis, telefon, descripcio)
values('Talento', 'Sant cugat del Vallès', 'c. Borrell', '4, 2do 3ra', 888555222, 'Departamento encargado de la búsqueda y gestión del capitral humano de nuestros clientes');
insert into DEPARTAMENT (nom, ciutat, carrer, num_i_pis, telefon, descripcio)
values('Formación', 'Sant cugat del Vallès', 'Rius i Taulet', '77, Oficina 12', 222555888, 'Departamento encargado de la formación y el aprendizaje el capitral humano de nuestros clientes');
insert into DEPARTAMENT (nom, ciutat, carrer, num_i_pis, telefon, descripcio)
values('Gestión', 'Cerdanyola del Vallès', 'Avinguda Catalunya', '12, 2do 1a', 444555666, 'Departamento encargado de la gestión que pueda conllevar el capital humanod e nuestros clientes');
insert into DEPARTAMENT (nom, ciutat, carrer, num_i_pis, telefon, descripcio)
values('Ventas', 'Barcelona', 'Carrer de la Llumeta', '73, 4to 1ra', 555666677, 'Departamento encargado de las ventas y las búsquedas de clientes');
insert into DEPARTAMENT (nom, ciutat, carrer, num_i_pis, telefon, descripcio)
values('Gerencia', 'Barcelona', 'Avinguda del Riu Sec', ' 210, 6to piso, Oficina B', 2223334444, 'Departamento encargado de la gerencia interna de la empres');
commit;

-- empleat
INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('12345678A','Laura', 'Cuesta', 'Mogollon', 'laura.cuesta@gmail.com', 999666333, TO_DATE('24/05/2002', 'DD/MM/YYYY'), TO_DATE('08/05/2020', 'DD/MM/YYYY'), 'Técnico de formación', 'Formación');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('23456789B', 'Juan', 'García', 'Martínez', 'juan.garcia@gmail.com', 888777555, TO_DATE('11/10/1990', 'DD/MM/YYYY'), TO_DATE('03/12/2018', 'DD/MM/YYYY'), 'Comercial', 'Ventas');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('34567890C', 'Carlos', 'López', 'Sánchez', 'carlos.lopez@gmail.com', 777888999, TO_DATE('08/12/1985', 'DD/MM/YYYY'), TO_DATE('06/10/2017', 'DD/MM/YYYY'), 'Jefe de Formación', 'Formación');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('45678901D', 'Elena', 'Ramírez', 'Pérez', 'elena.ramirez@gmail.com', 666555444, TO_DATE('04/01/1993', 'DD/MM/YYYY'), TO_DATE('09/05/2019', 'DD/MM/YYYY'), 'Coordinador de Proyectos', 'Gestión');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('56789012E', 'Roberto', 'Fernández', 'Rodríguez', 'roberto.fernandez@gmail.com', 555444333, TO_DATE('02/10/1988', 'DD/MM/YYYY'), TO_DATE('12/08/2016', 'DD/MM/YYYY'), 'Coordinador de proyectos', 'Gestión');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('67890123F', 'Ana', 'Sánchez', 'Gómez', 'ana.sanchez@gmail.com', 444333222, TO_DATE('07/08/1995', 'DD/MM/YYYY'), TO_DATE('11/03/2020', 'DD/MM/YYYY'), 'Técnico de formación', 'Formación');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('78901234G', 'Miguel', 'Gómez', 'Hernández', 'miguel.gomez@gmail.com', 333222111, TO_DATE('09/05/1980', 'DD/MM/YYYY'), TO_DATE('02/07/2015', 'DD/MM/YYYY'), 'Coordinador de Proyectos', 'Gestión');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('89012345H', 'María', 'Hernández', 'Ruiz', 'maria.hernandez@gmail.com', 222111000, TO_DATE('12/03/1997', 'DD/MM/YYYY'), TO_DATE('04/02/2021', 'DD/MM/YYYY'), 'Técnica de formación', 'Formación');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('90123456I', 'Pedro', 'Martínez', 'López', 'pedro.martinez@gmail.com', 111000999, TO_DATE('06/07/1983', 'DD/MM/YYYY'), TO_DATE('08/10/2014', 'DD/MM/YYYY'), 'Comercial', 'Ventas');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('01234567J','Sara','López','Fernández','sara.lopez@gmail.com',999000111, TO_DATE('03/09/1998','DD/MM/YYYY'), TO_DATE('07/04/2022','DD/MM/YYYY'), 'Analista de Proyectos','Gestión');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('12345678K','Javier','Fernández','García','javier.fernandez@gmail.com',111222333, TO_DATE('01/12/1987','DD/MM/YYYY'), TO_DATE('01/06/2013','DD/MM/YYYY'), 'Gerente','Gerencia');

INSERT INTO EMPLEAT (DNI, NOM, cognom_1, cognom_2, CORREU, TELEFON, DATA_NAIXEMENT, DATA_CONTRACTACIO, CARREC, NOM_DEPARTAMENT) 
VALUES ('49562791M','Laura','Gómez','Gómes','laura.gomez@gmail.com',616881534, TO_DATE('30/01/1999','DD/MM/YYYY'), TO_DATE('29/11/2021','DD/MM/YYYY'), 'Comercial','Ventas');

-- grup formatiu
prompt inserint a grup formatiu
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(10, 'Estudio KPI''s', 8, 'Del caos de datos al mapa de decisiones: en cinco sesiones construimos un cuadro de mando que el equipo entiende y usa.','12345678A');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(11, 'Nueva metodología de gestión y desarrollo', 5, 'Un sprint de gestión moderna: menos correos, más acuerdos visibles; rutinas de coordinación y seguimiento con herramientas reales.','45678901D');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(12, 'Selección de personal', 6, 'Cazatalentos con método: del perfil al veredicto, la entrevista por competencias deja de ser intuición.', '34567890C');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(13, 'Selección de personal', 7, 'Versión de iniciación: plantillas simples, práctica guiada y sesgos comunes bajo control.', '23456789B');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(14, 'Team Building', 5, 'Dinámicas de confianza sin “juegos por jugar”: retos con debrief que acaban en compromisos reales del equipo.','67890123F');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(15, 'Auditoria', 6, 'Radiografiamos procesos y sacamos quick wins en una semana: menos colas, menos retrabajo, más claridad.', '56789012E');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(16, 'Estudio de métricas', 9, 'Definimos qué medir, dónde mirarlo y qué hacer cuando el semáforo pasa a ámbar.', '89012345H');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(17, 'Gestión Administrativa en General', 9, 'Papeleo que fluye: estandarizamos formatos, simplificamos circuitos y fijamos tiempos objetivo sin perder control.', '90123456I');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(18, 'Gestión del Talento', 14, 'De la intuición al dato: mapa de talento, 9-box y planes de desarrollo que se cumplen.', '12345678K');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_EMPLEAT)
VALUES(19, 'Gestión del Talento', 7, 'Edición para equipos pequeños: herramientas ligeras y seguimiento mensual sin burocracia.', '49562791M');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_Empleat)
VALUES(20, 'Actividades de equipo', 12,  'Un día fuera para resolver dentro: cooperación, comunicación y un plan de hábitos para las próximas cuatro semanas.', '01234567J');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_Empleat)
VALUES(21, 'Gestión Administrativa en General', 5, 'Kit de supervivencia administrativa: prioridades claras, plantillas útiles y tableros visuales para no perder el hilo.', '01234567J');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_Empleat)
VALUES(22, 'Gestión del Talento Avanzada', 12, 'Para RR. HH. senior: entrevistas profundas, métricas de rotación y sucesión; decisiones difíciles basadas en evidencia.', '01234567J');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_Empleat)
VALUES(23, 'Métricas y Cuadros de Mando', 15, 'Del Excel a la historia: KPI bien definidos y dashboards que cuentan lo que importa al comité de dirección.', '12345678K');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_Empleat)
VALUES(24, 'Team Building Colaborativo', 20, 'Cohesión con propósito: roles claros, acuerdos de convivencia y un ritual de feedback quincenal que se mantiene en el tiempo.', '12345678K');
INSERT INTO GRUP_FORMATIU(CODI, DENOMINACIO, NUM_PARTICIPANTS, DESCRIPCIO, DNI_Empleat)
VALUES(25, 'Auditoría de Procesos', 10, 'Radiografiamos procesos y sacamos quick wins en una semana: menos colas, menos retrabajo, más claridad.', '12345678K');
commit;

-- potser encaixa
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(10, 1, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(11, 1, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(12, 1, 3);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(13, 1, 4);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(14, 2, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(15, 2, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(16, 2, 3);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(17, 3, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(18, 3, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(19, 3, 3);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(20, 4, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(21, 5, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(22, 5, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(23, 5, 3);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(24, 6, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(25, 6, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(10, 7, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(11, 8, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(12, 9, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(13, 10, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(14, 11, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(15, 11, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(16, 12, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(17, 12, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(18, 12, 3);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(19, 12, 4);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(20, 13, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(21, 14, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(22, 15, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(23, 16, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(24, 17, 1);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(25, 17, 2);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(10, 17, 3);
insert into potser_encaixa(codi_grup, id_projecte, num_pressupost)
values(11, 17, 4);
commit;

-- institució
prompt inserint a institució
insert into institucio(NIF, nom, correu, telefon)
values('A111111111', 'FUNDAE', 'we@fundae.es', 5552849031);
insert into institucio(NIF, nom, correu, telefon)
values('B222222222', 'FOAP', 'osl@foap.cat', 5557784462);
insert into institucio(NIF, nom, correu, telefon)
values('C333333333', 'CONSOCI', 'consoci@consoci.cat', 5556128950);
insert into institucio(NIF, nom, correu, telefon)
values('D444444444', 'GOV', 'correu@gov.es', 5559032274);
insert into institucio(NIF, nom, correu, telefon)
values('E555555555', 'WAWA', 'scug@wawa.yay', 5554716668);
insert into institucio(NIF, nom, correu, telefon)
values('F666666666', 'ENGUI', 'ewewe@engui.com', 5551204483);
insert into institucio(NIF, nom, correu, telefon)
values('G777777777', 'NOI', 'lisfl@noi.cat', 5557392844);
insert into institucio(NIF, nom, correu, telefon)
values('H888888888', 'UNAE', 'opfs@unae.es', 5556679012);
insert into institucio(NIF, nom, correu, telefon)
values('I999999999', 'EWWE', 'weew@ewwe.cat', 5558421930);
insert into institucio(NIF, nom, correu, telefon)
values('J000000000', 'ANAWA', 'anawa@anawa.cat', 555310559);

-- bonificació
prompt inserint a bonificació
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(10, 2208, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(11, 2070, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(12, 4140, 'B222222222');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(13, 2898, 'B222222222');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(14, 4142, 'C333333333');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(15, 8832, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(16, 4350, 'E555555555');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(17, 5678, 'E555555555');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(18, 5523, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(19, 6788, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(20, 6799, 'I999999999');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(21, 7023, 'I999999999');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(22, 3600, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(23, 5400, 'A111111111');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(24, 6000, 'C333333333');
insert into bonificacio (codi_grup, bonificacio, nif_institucio) values(25, 420, 'C333333333');
commit;

-- participant
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B22222222', '12345678A', 'Laura', 'Cuesta', 'Mogollon', 999666333, 'laura.cuesta@gmail.com', 'Ocupado', to_date('24/05/2002', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('A12345678', '23456789B', 'Carlos', 'García', 'Martínez', 666555444, 'carlos.martinez@gmail.com', 'Ocupado', to_date('06/10/1990', 'DD/MM/YYYY'), '7-Aux.admin', '2 - ESO o certificado de escolaridad, Formación Profesional Básica, Graduado Escolar, Certificado de escolaridad, Otros estudios equivalentes o en curso, Bachillerato elemental');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('A12345678', '34567890C', 'Ana', 'Fernández', 'López', 777888999, 'ana.lopez@gmail.com', 'Ocupado', to_date('03/12/1985', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('A12345678', '45678901D', 'Pablo', 'Moreno', 'González', 555666777, 'pablo.gonzalez@gmail.com', 'Ocupado', to_date('09/02/1992', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('A12345678', '56789012E', 'Elena', 'López', 'Sánchez', 666777888, 'elena.sanchez@gmail.com', 'Ocupado', to_date('07/08/1987', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('A12345678', '67890123F', 'Javier', 'Rodríguez', 'Hernández', 444555666, 'javier.her@gmail.com', 'Ocupado', to_date('05/08/1994', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('A12345678', '78901234G', 'María', 'Navarro', 'Fernández', 333444555, 'maria.fernandez@gmail.com', 'Ocupado', to_date('12/03/1989', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B87654321', '89012345H', 'Antonio', 'Giménez', 'Ruiz', 222333444, 'antonio.ruiz@gmail.com', 'Ocupado', to_date('08/05/1991', 'DD/MM/YYYY'), '6 - Subalternos', '3 - 1ª Etapa Educación secundaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B87654321', '90123456I', 'Sandra', 'Hernández', 'Díaz', 888999000, 'sandra.diaz@gmail.com', 'Ocupado', to_date('02/09/1986', 'DD/MM/YYYY'), '6 - Subalternos', '3 - 1ª Etapa Educación secundaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B87654321', '01234567J', 'Alejandro', 'Rojas', 'Sanz', 999000111, 'alejandro.sanz@gmail.com', 'Ocupado', to_date('10/02/1993', 'DD/MM/YYYY'), '6 - Subalternos', '3 - 1ª Etapa Educación secundaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B87654321', '12345678K', 'Laura', 'Gómez', 'Martínez', 111222333, 'laura.martinez@gmail.com', 'Ocupado', to_date('11/10/1988', 'DD/MM/YYYY'), '6 - Subalternos', '3 - 1ª Etapa Educación secundaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('Q2801234A', '23456789L', 'Eva', 'Sánchez', 'Gómez', 666555444, 'eva.gomez@gmail.com', 'Ocupado', to_date('07/11/1992', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('Q2801234A', '34567890M', 'José', 'Fernández', 'López', 777888999, 'jose.lopez@gmail.com', 'Ocupado', to_date('02/04/1985', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B11223344', '45678901N', 'Luis', 'Moreno', 'González', 555666777, 'luis.gonzalez@gmail.com', 'Ocupado', to_date('10/02/1990', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B11223344', '56789012O', 'Marta', 'López', 'Sánchez', 666777888, 'marta.sanchez@gmail.com', 'Ocupado', to_date('09/09/1987', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B11223344', '67890123P', 'Juan', 'Rodríguez', 'Hernández', 444555666, 'juan.hernandez@gmail.com', 'Ocupado', to_date('03/07/1994', 'DD/MM/YYYY'), '2 - Ingenieros técnicos, Peritos y Ayudantes titulados', '6 - Ingeniero Superior, Arquitecto, Licenciado, Máster, Doctor');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B99887766', '78901234Q', 'Elena', 'Navarro', 'Fernández', 333444555, 'elena.fernandez@gmail.com', 'Ocupado', to_date('11/03/1989', 'DD/MM/YYYY'), '2 - Ingenieros técnicos, Peritos y Ayudantes titulados', '4 - Arquitecto Técnico o Ingniero Técnico, Diplomado de otras escuelas universitarias y equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B99887766', '89012345R', 'Carlos', 'Giménez', 'Ruiz', 222333444, 'carlos.ruiz@gmail.com', 'Ocupado', to_date('08/05/1991', 'DD/MM/YYYY'), '2 - Ingenieros técnicos, Peritos y Ayudantes titulados', '4 - Arquitecto Técnico o Ingniero Técnico, Diplomado de otras escuelas universitarias y equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B99887766', '90123456S', 'Sofía', 'Hernández', 'Díaz', 888999000, 'sofia.diaz@gmail.com', 'Ocupado', to_date('02/12/1986', 'DD/MM/YYYY'), '5 - Oficiales administrativos', '4 - Arquitecto Técnico o Ingniero Técnico, Diplomado de otras escuelas universitarias y equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B99887766', '01234567T', 'Adrián', 'Rojas', 'Sanz', 999000111, 'adrian.sanz@gmail.com', 'Ocupado', to_date('10/01/1993', 'DD/MM/YYYY'), '5 - Oficiales administrativos', '2 - Educación primaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('Q0804321Z', '12345678U', 'Isabel', 'Gómez', 'Martínez', 111222333, 'isabel.martinez@gmail.com', 'Ocupado', to_date('11/05/2006', 'DD/MM/YYYY'), '10 - Trabajadores mayores de 18 años no cualificados', '2 - Educación primaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '23456789V', 'Lucía', 'Sánchez', 'Gómez', 666555444, 'lucia.gomez@gmail.com', 'Ocupado', to_date('01/02/1992', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '34567890W', 'Marcos', 'Fernández', 'López', 777888999, 'marcos.lopez@gmail.com', 'Ocupado', to_date('02/05/1985', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '45678901X', 'Sara', 'Moreno', 'González', 555666777, 'sara.gonzalez@gmail.com', 'Ocupado', to_date('03/02/1990', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '56789012Y', 'Daniel', 'López', 'Sánchez', 666777888, 'daniel.sanchez@gmail.com', 'Ocupado', to_date('04/05/1987', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '67890123Z', 'Clara', 'Rodríguez', 'Hernández', 444555666, 'clara.hernandez@gmail.com', 'Ocupado', to_date('05/10/1994', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '78901234A', 'Jorge', 'Navarro', 'Fernández', 333444555, 'jorge.fernandez@gmail.com', 'Ocupado', to_date('06/03/1989', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '89012345B', 'Carmen', 'Giménez', 'Ruiz', 222333444, 'carmen.ruiz@gmail.com', 'Ocupado', to_date('07/05/1991', 'DD/MM/YYYY'), '4 - Ayudantes no titulados', '2 - 1ª Etapa Educación secundaria');
insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
values('B44332211', '90123456C', 'Miguel', 'Hernández', 'Díaz', 888999000, 'miguel.diaz@gmail.com', 'Ocupado', to_date('08/12/1986', 'DD/MM/YYYY'), '4 - Ayudantes no titulados', '2 - 1ª Etapa Educación secundaria');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B36987452', '01234567D', 'Laura', 'Rojas', 'Sanz', 999000111, 'laura.sanz@gmail.com', 'Ocupado', to_date('09/03/1993', 'DD/MM/YYYY'), '4 - Ayudantes no titulados', '2 - 1ª Etapa Educación secundaria');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B36987452', '12345678E', 'Pablo', 'Gómez', 'Martínez', 111222333, 'pablo.martinez@gmail.com', 'Ocupado', to_date('10/05/1988', 'DD/MM/YYYY'), '4 - Ayudantes no titulados', '2 - 1ª Etapa Educación secundaria');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B58741263', '23456789F', 'Marta', 'Gómez', 'Sánchez', 666555444, 'marta.sanchez@gmail.com', 'Ocupado', to_date('11/04/1992', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B58741263', '34567890G', 'David', 'Fernández', 'López', 777888999, 'david.lopez@gmail.com', 'Ocupado', to_date('12/05/1985', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B58741263', '45678901H', 'Sofía', 'Moreno', 'González', 555666777, 'sofia.gonzalez@gmail.com', 'Ocupado', to_date('01/02/1990', 'DD/MM/YYYY'), '7-Aux.admin', '3 - FP I o Enseñanza Técnico profesional equiv., Bachillerato Superior, BUP y equiv., FP II o equiv.');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B65423198', '56789012I', 'Carlos', 'López', 'Sánchez', 666777888, 'carlos.sanchez@gmail.com', 'Ocupado', to_date('02/05/1987', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B65423198', '67890123J', 'Lucía', 'Rodríguez', 'Hernández', 444555666, 'lucia.hernandez@gmail.com', 'Ocupado', to_date('03/10/1994', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciado');
-- insert into PARTICIPANT (cif_client, dni, nom, cognom_1, cognom_2, telefon, correu, situacio_laboral, data_naixement, grup_cotitzacio, nivell_estudis)
-- values('B65423198', '78901234K', 'Pablo', 'Navarro', 'Fernández', 333444555, 'pablo.fernandez@gmail.com', 'Ocupado', to_date('04/03/1989', 'DD/MM/YYYY'), '1 - Ingenieros y Licenciados', '5 - Arquitecto e Ingeniero Superior o Licenciad');
commit;

prompt inserint a plataforma
insert into plataforma (nom, url, contrasenya)
values('XESS', 'https://cv.uab.cat/protected/index.jsp', 'xefhlh');
insert into plataforma (nom, url, contrasenya)
values('CAE', 'matc.ad', 'cakhfsk');
commit;

-- accio formativa
INSERT INTO ACCIO_FORMATIVA(CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent)
VALUES(10, 119,'Superior','Estudio Interno KPI''s','Administración y auditoria','Estudiar y determinar las metricas que tiene el cliente en un momento determinado, informar y dar mejoras a situaciones que así lo determinen.','Presencial','definición de KPI; fichas de indicador; fuentes de datos; cuadro de mando; ciclo de revisión',TO_DATE('08/08/2020', 'DD/MM/YYYY'), TO_DATE('08/05/2021', 'DD/MM/YYYY'),'Lunes, Martes, Miércoles',TO_DATE('08:00:00', 'HH24:MI:SS'),'XESS', '44556699B');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(11,120,'Superior','Nuevas formas de gestión y desarrollo basadas en las nuevas tecnologías', 'Recursos Humanos','Entender, mejorar y evolucionar la gestión del capital humano con las nuevas corrientes de gestión y las tecnologías más avanzadas.', 'Presencial','tendencias de management; herramientas colaborativas; automatización de tareas; OKR y seguimiento; casos prácticos', TO_DATE('02/02/2020','DD/MM/YYYY'),TO_DATE('02/10/2020','DD/MM/YYYY'), 'Lunes, Miércoles, Viernes',TO_DATE('09:30:00','HH24:MI:SS'),'XESS', '44556699B');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(12,121,'Superior','Seleccion de personal', 'Recursos Humanos','Seleccionar al candidato adequado para el puesto descrito', 'Presencial','perfil de puesto; entrevista por competencias; pruebas situacionales; scorecards de evaluación; informe al hiring manager', TO_DATE('04/04/2019','DD/MM/YYYY'),TO_DATE('05/05/2019','DD/MM/YYYY'), 'Lunes, Jueves',TO_DATE('12:00:00','HH24:MI:SS'),'CAE', '44556699B');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(13,122,'Básico','Seleccion de personal', 'Recursos Humanos','Seleccionar al candidato adequado para el puesto descrito', 'Teleformación','perfil de puesto; entrevista estructurada; técnica STAR; sesgos frecuentes; checklist', TO_DATE('15/07/2020','DD/MM/YYYY'),TO_DATE('05/01/2021','DD/MM/YYYY'), 'Lunes, Martes, Miércoles',TO_DATE('09:00:00','HH24:MI:SS'),'CAE', '44556699B');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(14,123,'Superior','Team Building enfocado a necesidades', 'Desarrollo de equipos','Enfocar unas actividades a las necesidades que presentan los distintos equipos que van a formar parte', 'Presencial','dinámicas de confianza; retos cooperativos; roles de equipo; feedback; plan de acción', TO_DATE('08/03/2021','DD/MM/YYYY'),TO_DATE('27/05/2021','DD/MM/YYYY'), 'Lunes, Miércoles, Viernes',TO_DATE('14:00:00','HH24:MI:SS'),'XESS', '44556699B');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(15,124,'Superior','Auditoria Global', 'Administración y auditoria','Auditar todo un cliente', 'Presencial','mapa AS-IS; identificación de desperdicios; priorización de riesgos; diseño TO-BE; quick wins', TO_DATE('30/10/2023','DD/MM/YYYY'),TO_DATE('09/03/2024','DD/MM/YYYY'), 'Lunes, Jueves',TO_DATE('18:00:00','HH24:MI:SS'),'XESS', '44556699B');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(21,125,'Básico','Infomática Básica', 'Oficina e Informatica','Presencial', 'Presencial','Word/Excel/PowerPoint; gestión de archivos; correo y calendario; seguridad básica; prácticas guiadas', TO_DATE('08/09/2020','DD/MM/YYYY'),TO_DATE('22/05/2021','DD/MM/YYYY'), 'Lunes, Miércoles',TO_DATE('17:00:00','HH24:MI:SS'), 'CAE', '11223344C');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO, AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(21,126,'Básico','IA prompting para gestión empresarial', 'Oficina e Informatica','Presencial', 'Presencial','fundamentos de IA generativa; ingeniería de prompts; automatización de redacción y análisis; límites éticos; casos reales', TO_DATE('05/02/2020','DD/MM/YYYY'),TO_DATE('15/10/2020','DD/MM/YYYY'), 'Martes, Jueves',TO_DATE('12:00:00','HH24:MI:SS'), 'CAE', '11223344C');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(18,127,'Básico','Inglés coloquial', 'Recursos Humanos','-', 'Presencial','presentaciones personales; small talk en el trabajo; llamadas básicas; correos sencillos; simulaciones', TO_DATE('10/04/2019','DD/MM/YYYY'),TO_DATE('10/05/2019','DD/MM/YYYY'), 'Martes, Jueves, Sábados',TO_DATE('17:00:00','HH24:MI:SS'),'XESS', '33445566E');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(19,128,'Superior','Inglés de negocios', 'Recursos Humanos','-', 'Presencial','reuniones y presentaciones; negociación básica; llamadas y videollamadas; correos formales; vocabulario sectorial', TO_DATE('15/08/2020','DD/MM/YYYY'),TO_DATE('05/02/2021','DD/MM/YYYY'), 'Lunes, Miércoles, Viernes',TO_DATE('14:00:00','HH24:MI:SS'),'XESS', '33445566E');

INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
(20,129,'Superior','Team building', 'Recursos Humanos','-', 'Presencial','dinámicas de confianza; retos cooperativos; roles de equipo; feedback; plan de acción', TO_DATE('10/10/2023','DD/MM/YYYY'),TO_DATE('10/10/2023','DD/MM/YYYY'), 'Sábado',TO_DATE('10:00:00','HH24:MI:SS'),'XESS', '33445566E');
commit;

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
-- (22,200,'Superior','Selección por competencias', 'Recursos Humanos','Aplicar entrevistas y pruebas de competencias para mejorar el encaje al puesto.', 'Presencial','perfil de puesto; entrevista por competencias; pruebas situacionales; scorecards de evaluación; informe al hiring manager', TO_DATE('03/02/2025','DD/MM/YYYY'),TO_DATE('03/03/2025','DD/MM/YYYY'), 'Lunes, Miércoles',TO_DATE('09:00:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
-- (22,201,'Intermedio','Onboarding 2.0', 'Recursos Humanos','Diseñar un plan de acogida efectivo y medible.', 'Teleformación','mapa de experiencia; plan 30-60-90; mentorización; kit de bienvenida; indicadores de integración', TO_DATE('10/03/2025','DD/MM/YYYY'),TO_DATE('07/04/2025','DD/MM/YYYY'), 'Martes, Jueves',TO_DATE('17:00:00','HH24:MI:SS'),'CAE');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLataforma, DNI_Docent) VALUES
-- (22,202,'Básico','Introducción a People Analytics', 'Recursos Humanos','Comprender métricas básicas de RR.HH. y su visualización.', 'Mixta','métricas básicas; fuentes de datos; limpieza y calidad; visualización; ética y privacidad', TO_DATE('15/04/2025','DD/MM/YYYY'),TO_DATE('10/05/2025','DD/MM/YYYY'), 'Sábados',TO_DATE('10:00:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (23,200,'Intermedio','Definición de KPI operativos', 'Administración y auditoria','Establecer indicadores y metas para procesos clave.', 'Presencial','cadena de valor; diseño SMART; fichas de indicador; metas y alertas; ciclos de revisión', TO_DATE('05/02/2025','DD/MM/YYYY'),TO_DATE('28/02/2025','DD/MM/YYYY'), 'Miércoles, Viernes',TO_DATE('08:00:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (23,201,'Superior','Power BI Dashboards', 'Analítica de Negocio','Construir paneles ejecutivos y segmentaciones.', 'Mixta','modelado de datos; medidas DAX; segmentaciones; visualizaciones clave; publicación y compartir', TO_DATE('05/03/2025','DD/MM/YYYY'),TO_DATE('30/03/2025','DD/MM/YYYY'), 'Lunes, Jueves',TO_DATE('16:00:00','HH24:MI:SS'),'CAE');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (23,202,'Intermedio','Seguimiento OKR', 'Desarrollo Directivo','Alinear objetivos y resultados clave con métricas.', 'Teleformación','formulación de objetivos; KR medibles; cadencias; check-ins; scoring y retrospectivas', TO_DATE('02/04/2025','DD/MM/YYYY'),TO_DATE('25/04/2025','DD/MM/YYYY'), 'Martes',TO_DATE('18:00:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (24,200,'Básico','Cohesión de equipos outdoor', 'Desarrollo de equipos','Fortalecer la colaboración mediante dinámicas experienciales.', 'Presencial','icebreakers; retos cooperativos; roles de equipo; feedback rápido; cierre y compromisos', TO_DATE('20/02/2025','DD/MM/YYYY'),TO_DATE('20/02/2025','DD/MM/YYYY'), 'Viernes',TO_DATE('10:00:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (24,201,'Intermedio','Resolución de conflictos', 'Desarrollo de equipos','Aplicar técnicas de mediación y comunicación asertiva.', 'Mixta','mapa del conflicto; comunicación no violenta; mediación; acuerdos sostenibles; seguimiento', TO_DATE('12/03/2025','DD/MM/YYYY'),TO_DATE('26/03/2025','DD/MM/YYYY'), 'Miércoles',TO_DATE('15:00:00','HH24:MI:SS'),'CAE');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (25,200,'Superior','Mapeo y rediseño de procesos', 'Calidad y Mejora','Documentar AS-IS y proponer TO-BE con quick wins.', 'Presencial','AS-IS y VSM; análisis de desperdicio; TO-BE; priorización; plan de implantación', TO_DATE('10/02/2025','DD/MM/YYYY'),TO_DATE('28/02/2025','DD/MM/YYYY'), 'Lunes, Jueves',TO_DATE('09:30:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA (CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA) VALUES
-- (25,202,'Intermedio','Mejora Continua: Lean Basics', 'Calidad y Mejora','Introducir 5S, VSM y Kaizen en operaciones.', 'Teleformación','5S; Kaizen; flujo y Takt; estándar de trabajo; A3 de mejora', TO_DATE('04/03/2025','DD/MM/YYYY'),TO_DATE('25/03/2025','DD/MM/YYYY'), 'Martes',TO_DATE('18:30:00','HH24:MI:SS'),'XESS');

-- INSERT INTO ACCIO_FORMATIVA(CODI_GRUP, NUM_ACCIO, NIVELL_FORMACIO, DENOMINACIO,  AREA_PROFESSIONAL, OBJECTIUS, MODALITAT, CONTINGUTS, DATA_INICIAL, DATA_FINAL, DIES_SETMANA, HORA, NOM_PLATAFORMA)  VALUES
-- (21,201,'Intermedio','Automatización administrativa con IA', 'Recursos Humanos','Optimizar tareas administrativas con herramientas de IA.', 'Mixta','generación de documentos; clasificación de correos; asistentes; flujos automatizados; límites legales y éticos', TO_DATE('17/02/2025','DD/MM/YYYY'),TO_DATE('10/03/2025','DD/MM/YYYY'), 'Lunes',TO_DATE('17:00:00','HH24:MI:SS'),'CAE');

-- matricula
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('12345678A', 1, 'Estudio Interno KPI''s', 2022, 4, 500, 10, 119);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('23456789B', 2, 'Nuevas formas de gestión y desarrollo basadas en las nuevas tecnologías', 2023, 5, 400, 11, 120);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('34567890C', 3, 'Seleccion de personal', 2024, 6, 300, 12, 121);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('45678901D', 4, 'Seleccion de personal', 2025, 7, 400, 13, 122);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('56789012E', 5, 'Team Building enfocado a necesidades', 2020, 8, 900, 14, 123);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('67890123F', 6, 'Auditoria Global', 2021, 9, 1000, 15, 124);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('78901234G', 7, 'Infomática Básica', 2022, 4, 600, 21, 125);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('89012345H', 8, 'IA prompting para gestión empresarial', 2023, 5, 900, 21, 126);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('90123456I', 9, 'Inglés coloquial', 2024, 6, 1050, 18, 127);
insert into matricula(dni_participant, num_matricula, diploma, any_inscripcio, qualificacio, costos_addicionals, codi_grup, num_accio)
values('01234567J', 10, 'Inglés de negocios', 2025, 7, 1000, 19, 128);
commit;

-- DISPOSITIUS

prompt inserint a dispositiu
INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (1, 'Ordenador', 16, 'Lenovo', 'Ordenador', 500, 'i7', '12345678A');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (2, 'Ordenador', 4, 'HP', 'Ordenador', 250, 'i3', '34567890C');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (3, 'Ordenador', 8, 'Dell', 'Ordenador', 500, 'i5', '67890123F');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (4, 'Ordenador', 16, 'Acer', 'Ordenador', 1000, 'i7', '89012345H');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (5, 'Ordenador', 32, 'Asus', 'Ordenador', 250, 'i9', '12345678K');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (6, 'Ordenador', 4, 'Lenovo', 'Ordenador', 500, 'i3', '01234567J');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (7, 'Ordenador', 8, 'HP', 'Ordenador', 1000, 'i5', '45678901D');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (8, 'Ordenador', 16, 'Dell', 'Ordenador', 250, 'i7', '56789012E');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (9, 'Ordenador', 32, 'Acer', 'Ordenador', 500, 'i9', '78901234G');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (10, 'Ordenador', 4, 'Asus', 'Ordenador', 1000, 'i3', '23456789B');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (11, 'Ordenador', 8, 'Lenovo', 'Ordenador', 250, 'i5', '49562791M');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (12, 'Ordenador', 16, 'HP', 'Ordenador', 500, 'i7', '90123456I');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (13, 'Teléfono', 4, 'Samsung', 'Teléfono', 250, '-', '12345678A');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (14, 'Teléfono', 4, 'Samsung', 'Teléfono', 64, 'i5', '23456789B');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (15, 'Teléfono', 8, 'Apple', 'Teléfono', 128, 'i5', '34567890C');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (16, 'Teléfono', 4, 'Google', 'Teléfono', 64, 'i5', '90123456I');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (17, 'Teléfono', 8, 'OnePlus', 'Teléfono', 128, 'i5', '12345678K');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (18, 'Teléfono', 4, 'Xiaomi', 'Teléfono', 64, 'i5', '49562791M');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (26, 'Pantalla de Sobremesa', 4, 'Dell', 'Pantalla', NULL, NULL, '12345678A');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (27, 'Pantalla de Sobremesa', 8, 'HP', 'Pantalla', NULL, NULL, '34567890C');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (28, 'Pantalla de Sobremesa', 4, 'Samsung', 'Pantalla', NULL, NULL, '45678901D');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (29, 'Pantalla de Sobremesa', 8, 'Acer', 'Pantalla', NULL, NULL, '56789012E');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (30, 'Pantalla de Sobremesa', 4, 'LG', 'Pantalla', NULL, NULL, '67890123F');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (31, 'Pantalla de Sobremesa', 8, 'ASUS', 'Pantalla', NULL, NULL, '78901234G');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (32, 'Pantalla de Sobremesa', 4, 'BenQ', 'Pantalla', NULL, NULL, '89012345H');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (33, 'Pantalla de Sobremesa', 8, 'ViewSonic', 'Pantalla', NULL, NULL, '01234567J');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (34, 'Pantalla de Sobremesa', 4, 'Dell', 'Pantalla', NULL, NULL, '12345678K');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (35, 'Pantalla de Sobremesa', 8, 'HP', 'Pantalla', NULL, NULL, '49562791M');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (36, 'Pantalla de Sobremesa', 4, 'Samsung', 'Pantalla', NULL, NULL, '01234567J');

INSERT INTO DISPOSitiu (ID, TIPUS, RAM, MARCA, MODEL, MEMORIA, CPU, DNI_EMPLEAT)
VALUES (37, 'Pantalla de Sobremesa', 8, 'Acer', 'Pantalla', NULL, NULL, '12345678K');
commit;
