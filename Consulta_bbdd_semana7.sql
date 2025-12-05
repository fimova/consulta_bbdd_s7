ALTER SESSION SET NLS_DATE_FORMAT='DD/MM/RRRR';

-- Borrado de objetos

DROP TABLE bono_escolar CASCADE CONSTRAINTS;
DROP TABLE trabajador CASCADE CONSTRAINTS;
DROP TABLE asignacion_familiar CASCADE CONSTRAINTS;
DROP TABLE tickets_concierto CASCADE CONSTRAINTS;
DROP TABLE comisiones_ticket CASCADE CONSTRAINTS;
DROP TABLE bono_antiguedad CASCADE CONSTRAINTS;
DROP TABLE isapre CASCADE CONSTRAINTS;
DROP TABLE afp CASCADE CONSTRAINTS;
DROP TABLE comuna_ciudad CASCADE CONSTRAINTS;
DROP TABLE tipo_trabajador CASCADE CONSTRAINTS;
DROP TABLE estado_civil CASCADE CONSTRAINTS;
DROP TABLE est_civil CASCADE CONSTRAINTS;
DROP TABLE detalle_bonificaciones_trabajador CASCADE CONSTRAINTS;
DROP SEQUENCE seq_det_bonif;
DROP SEQUENCE seq_cat;
DROP SEQUENCE seq_com;
DROP SEQUENCE seq_porc_com_annos;
DROP SYNONYM trab;
DROP SYNONYM bonoant;
DROP SYNONYM tickets;
DROP SYNONYM trab_sin;
DROP SYNONYM escolar_sin;
DROP VIEW V_AUMENTOS_ESTUDIOS;
DROP INDEX IDX_TRABAJADOR_APM;
DROP INDEX IDX_TRAB_COD_ISAPRE;

-- Creación de objetos

CREATE SEQUENCE seq_cat;

CREATE SEQUENCE seq_com START WITH 80;

CREATE SEQUENCE seq_porc_com_annos;

CREATE SEQUENCE seq_det_bonif START WITH 100 INCREMENT BY 10;

CREATE TABLE afp (
    cod_afp         NUMBER(2)
        CONSTRAINT pk_afp PRIMARY KEY,
    nombre_afp      VARCHAR2(30) NOT NULL,
    porc_descto_afp NUMBER(2) NOT NULL
);

CREATE TABLE isapre (
    cod_isapre         NUMBER(2)
        CONSTRAINT pk_isapre PRIMARY KEY,
    nombre_isapre      VARCHAR2(30) NOT NULL,
    porc_descto_isapre NUMBER(2) NOT NULL
);

CREATE TABLE comuna_ciudad (
    id_ciudad     NUMBER(3) NOT NULL,
    nombre_ciudad VARCHAR2(30) NOT NULL,
    CONSTRAINT pk_ciudad PRIMARY KEY ( id_ciudad )
);

CREATE TABLE tipo_trabajador (
    id_categoria   NUMBER(1) NOT NULL,
    desc_categoria VARCHAR2(30) NOT NULL,
    CONSTRAINT pk_tipo_trab PRIMARY KEY ( id_categoria )
);

CREATE TABLE estado_civil (
    id_estcivil   NUMBER(1) NOT NULL,
    desc_estcivil VARCHAR2(25) NOT NULL,
    CONSTRAINT pk_estado_civil_ PRIMARY KEY ( id_estcivil )
);

CREATE TABLE bono_escolar (
    id_escolar NUMBER(2) NOT NULL,
    sigla      VARCHAR2(6) NOT NULL,
    descrip    VARCHAR2(50) NOT NULL,
    porc_bono  NUMBER(2),
    CONSTRAINT pk_escolaridad PRIMARY KEY ( id_escolar )
);

CREATE TABLE trabajador (
    numrut           NUMBER(10) NOT NULL,
    dvrut            VARCHAR2(1) NOT NULL,
    appaterno        VARCHAR2(20) NOT NULL,
    apmaterno        VARCHAR2(20) NOT NULL,
    nombre           VARCHAR2(25) NOT NULL,
    direccion        VARCHAR2(35) NOT NULL,
    fonofijo         VARCHAR2(15) NOT NULL,
    fecnac           DATE,
    fecing           DATE NOT NULL,
    sueldo_base      NUMBER(7) NOT NULL,
    id_ciudad        NUMBER(3),
    id_categoria_t   NUMBER(1),
    id_escolaridad_t NUMBER(2) NOT NULL,
    cod_afp          NUMBER(2) NOT NULL,
    cod_isapre       NUMBER(2) NOT NULL,
    CONSTRAINT pk_trabajador PRIMARY KEY ( numrut ),
    CONSTRAINT fk_trabajador_ciudad FOREIGN KEY ( id_ciudad )
        REFERENCES comuna_ciudad ( id_ciudad ),
    CONSTRAINT fk_trabajador_afp FOREIGN KEY ( cod_afp )
        REFERENCES afp ( cod_afp ),
    CONSTRAINT fk_trabajador_isapre FOREIGN KEY ( cod_isapre )
        REFERENCES isapre ( cod_isapre ),
    CONSTRAINT fk_trabajador_escolaridad FOREIGN KEY ( id_escolaridad_t )
        REFERENCES bono_escolar ( id_escolar ),
    CONSTRAINT fk_trabajador_tipo_t FOREIGN KEY ( id_categoria_t )
        REFERENCES tipo_trabajador ( id_categoria )
);

CREATE TABLE asignacion_familiar (
    numrut_carga    NUMBER(10) NOT NULL
        CONSTRAINT pk_asg_familiar PRIMARY KEY,
    dvrut_carga     VARCHAR2(1) NOT NULL,
    appaterno_carga VARCHAR2(15) NOT NULL,
    apmaterno_carga VARCHAR2(15) NOT NULL,
    nombre_carga    VARCHAR2(25) NOT NULL,
    numrut_t        NUMBER(10) NOT NULL,
    CONSTRAINT fk_asgn_familiar_t FOREIGN KEY ( numrut_t )
        REFERENCES trabajador ( numrut )
);

CREATE TABLE detalle_bonificaciones_trabajador (
    num                   NUMBER(10)
        CONSTRAINT pk_det_bont PRIMARY KEY,
    rut                   VARCHAR2(20),
    nombre_trabajador     VARCHAR2(70),
    sueldo_base           VARCHAR2(15) NOT NULL,
    num_ticket            VARCHAR2(12) NOT NULL,
    direccion             VARCHAR2(50) NOT NULL,
    sistema_salud         VARCHAR2(30) NOT NULL,
    monto                 VARCHAR2(15) NOT NULL,
    bonif_x_ticket        VARCHAR2(15) NOT NULL,
    simulacion_x_ticket   VARCHAR2(15) NOT NULL,
    simulacion_antiguedad VARCHAR2(15) NOT NULL
);

CREATE TABLE tickets_concierto (
    nro_ticket   NUMBER(10) PRIMARY KEY,
    fecha_ticket DATE NOT NULL,
    monto_ticket NUMBER(15) NOT NULL,
    id_cliente   NUMBER(10) NOT NULL,
    numrut_t     NUMBER(10) NOT NULL,
    CONSTRAINT fk_ftrabajador FOREIGN KEY ( numrut_t )
        REFERENCES trabajador ( numrut )
);

CREATE TABLE bono_antiguedad (
    id              NUMBER(2)
        CONSTRAINT pk_annos_trabajados PRIMARY KEY,
    limite_inferior NUMBER(2) NOT NULL,
    limite_superior NUMBER(2) NOT NULL,
    porcentaje      NUMBER(3, 2) NOT NULL
);

CREATE TABLE comisiones_ticket (
    nro_ticket     NUMBER(10) NOT NULL PRIMARY KEY,
    valor_comision NUMBER(10) NOT NULL,
    CONSTRAINT fk_vta_ticket FOREIGN KEY ( nro_ticket )
        REFERENCES tickets_concierto ( nro_ticket )
);

CREATE TABLE est_civil (
    numrut_t        NUMBER(10) NOT NULL,
    id_estcivil_est NUMBER(1) NOT NULL,
    fecini_estcivil DATE NOT NULL,
    fecter_estcivil DATE,
    CONSTRAINT pk_est_civil PRIMARY KEY ( numrut_t,
                                          id_estcivil_est ),
    CONSTRAINT fk_est_civil_trab FOREIGN KEY ( numrut_t )
        REFERENCES trabajador ( numrut ),
    CONSTRAINT fk_civil_estciv FOREIGN KEY ( id_estcivil_est )
        REFERENCES estado_civil ( id_estcivil )
);



-- insercion de datos

INSERT INTO AFP VALUES(1,'MODELO',9);
INSERT INTO AFP VALUES(2,'PLANVITAL',15);
INSERT INTO AFP VALUES(3,'CAPITAL',11);
INSERT INTO AFP VALUES(4,'CUPRUM',12);
INSERT INTO AFP VALUES(5,'PROVIDA',11);
INSERT INTO AFP VALUES(6,'HABITAT',15);

INSERT INTO ISAPRE VALUES(1,'FONASA',5);
INSERT INTO ISAPRE VALUES(2,'BANMEDICA',10);
INSERT INTO ISAPRE VALUES(3,'COLMENA',8);
INSERT INTO ISAPRE VALUES(4,'FUNDACION',12);
INSERT INTO ISAPRE VALUES(5,'CRUZ BLANCA',12);
INSERT INTO ISAPRE VALUES(6,'MAS VIDA',6);
INSERT INTO ISAPRE VALUES(7,'VIDA TRES',11);

INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Las Condes');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Providencia');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Santiago');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Nunoa');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Vitacura');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'La Reina');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'La Florida');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Maipu');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Lo Barnechea');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Macul');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'San Miguel');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Penalolen');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Puente Alto');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Recoleta');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Estacion Central');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'San Bernardo');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Independencia');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'La Cisterna');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Quilicura');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Quinta Normal');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Conchali');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'San Joaquin');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Huechuraba');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'El Bosque');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Cerrillos');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Cerro Navia');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'La Granja');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'La Pintana');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Lo Espejo');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Lo Prado');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Pedro Aguirre Cerda');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Pudahuel');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Renca');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'San Ramon');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Melipilla');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'San Pedro');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Alhue');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Maria Pinto');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Curacavi');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Talagante');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'El Monte');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Buin');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Paine');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Penaflor');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Isla de Maipo');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Colina');
INSERT INTO COMUNA_CIUDAD VALUES (seq_com.NEXTVAL,'Pirque');

INSERT INTO TIPO_TRABAJADOR VALUES (seq_cat.NEXTVAL,'VENDEDOR HONORARIOS');
INSERT INTO TIPO_TRABAJADOR VALUES (seq_cat.NEXTVAL,'PLANTA');
INSERT INTO TIPO_TRABAJADOR VALUES (seq_cat.NEXTVAL,'CAJERO');
INSERT INTO TIPO_TRABAJADOR VALUES (seq_cat.NEXTVAL,'CONTRATO PLAZO FIJO');

INSERT INTO estado_civil VALUES(1,'Soltero');
INSERT INTO estado_civil VALUES(2,'Casado');
INSERT INTO estado_civil VALUES(3,'Separado');
INSERT INTO estado_civil VALUES(4,'Divorciado');
INSERT INTO estado_civil VALUES(5,'Viudo');

INSERT INTO BONO_ESCOLAR VALUES(10,'BA','BASICA',1);
INSERT INTO BONO_ESCOLAR VALUES(20,'MCH','MEDIA CIENTIFICA HUMANISTA',2);
INSERT INTO BONO_ESCOLAR VALUES(30,'MTP','MEDIA TECNICO PROFESIONAL',3);
INSERT INTO BONO_ESCOLAR VALUES(40,'SCFT','SUPERIOR CENTRO DE FORMACION TECNICA',4);
INSERT INTO BONO_ESCOLAR VALUES(50,'SIP','SUPERIOR INSTITUTO PROFESIONAL',5);
INSERT INTO BONO_ESCOLAR VALUES(60,'SUO','SUPERIOR UNIVERSIDAD',6);

INSERT INTO TRABAJADOR VALUES (11649964,'0','GALVEZ','CASTRO','MARTA','CLOVIS MONTERO 0260 D/202','23417556','20121971','01071996',1515239,80,1,10,1,1);
INSERT INTO TRABAJADOR VALUES (12113369,'4','ROMERO','DIAZ','NANCY','TENIENTE RAMON JIMENEZ 4753','25631567','09011968','01081991',2710153,81,3,20,2,1);
INSERT INTO TRABAJADOR VALUES (12456905,'1','CANALES','BASTIAS','JORGE','GENERAL CONCHA PEDREGAL #885','27413395','21121957','01091983',2945675,81,3,20,2,1);
INSERT INTO TRABAJADOR VALUES (12466553,'2','VIDAL','PEREZ','TERESA','FCO. DE CAMARGO 14515 D/14','28122603','01081996','01081994',1202614,82,3,10,3,7);
INSERT INTO TRABAJADOR VALUES (11745244,'3','VENEGAS','SOTO','KARINA','ARICA 3850','27494190','01081988','01081994',1439042,83,3,60,4,7);
INSERT INTO TRABAJADOR VALUES (11999100,'4','CONTRERAS','CASTILLO','CLAUDIO','ISABEL RIQUELME 6075','27764142','24121966','01081994',364163,84,4,30,6,6);
INSERT INTO TRABAJADOR VALUES (12888868,'5','PAEZ','MACMILLAN','JOSE','FERNANDEZ CONCHA 500','22399493','25121964','01031991',1896155,85,3,30,5,7);
INSERT INTO TRABAJADOR VALUES (12811094,'6','MOLINA','GONZALEZ','PAULA','PJE.TIMBAL 1095 V/POMAIRE','25313830','26121978','01042017',1757577,86,3,60,3,5);
INSERT INTO TRABAJADOR VALUES (14255602,'7','MUNOZ','ROJAS','CARLOTA','TERCEIRA 7426 V/LIBERTAD','26490093','01052006','01081994',2658577,87,2,50,4,4);
INSERT INTO TRABAJADOR VALUES (11630572,'8','ARAVENA','HERBAGE','GUSTAVO','FERNANDO DE ARAGON 8420','25588481',NULL,'01072001',1957095,88,3,40,1,1);
INSERT INTO TRABAJADOR VALUES (11636534,'9','ADASME','ZUNIGA','LUIS','LITTLE ROCK 117 V/PDTE.KENNEDY','26483081','29121973','01061996',1614934,89,3,50,6,7);
INSERT INTO TRABAJADOR VALUES (12272880,'K','LAPAZ','SEPULVEDA','MARCO','GUARDIA MARINA. RIQUELME 561','26038967','30121989','01072016',1352596,92,3,40,5,1);
INSERT INTO TRABAJADOR VALUES (11846972,'5','OGAZ','VARAS','MARCO','OVALLE Nº5798 V/ OHIGGINS','27763209','31121959','01022017',253590,94,4,50,6,4);
INSERT INTO TRABAJADOR VALUES (14283083,'6','MONDACA','COLLAO','AUGUSTO','NUEVA COLON Nº1152','27357104','01011989','01092013',1144245,95,2,50,3,6);
INSERT INTO TRABAJADOR VALUES (14541837,'7','ALVAREZ','RIVERA','MARCO','HONDURAS B/8908 D/102 L.BRISAS','22875902','02011977','01101996',1541418,97,3,20,4,7);
INSERT INTO TRABAJADOR VALUES (12482036,'8','OLAVE','CASTILLO','ADRIAN','ELISA CORREA 188','22888897','03011956','01111986',1068086,98,3,20,1,1);
INSERT INTO TRABAJADOR VALUES (12468081,'9','SANCHEZ','GONZALEZ','PAOLA','AV.OSSA 01240 V/MI VInITA','25273328','04011987','01082012',1330355,99,3,60,4,1);
INSERT INTO TRABAJADOR VALUES (12260812,'0','RIOS','ZUNIGA','RAFAEL','LOS CASTAnOS 1427 VILLA C.C.U.','26410462','05011991','01032013',367056,106,4,50,4,3);
INSERT INTO TRABAJADOR VALUES (12899759,'1','CACERES','JIMENEZ','ERIKA','PJE.NAVARINO 15758 V/P.DE OnA','28593881','06011974','01121994',2281415,107,3,40,4,5);
INSERT INTO TRABAJADOR VALUES (12868553,'2','CHACON','AMAYA','PATRICIA','LO ERRAZURIZ 530 V/EL SENDERO','25577963','07011985','01012006',1723055,108,3,10,1,2);
INSERT INTO TRABAJADOR VALUES (12648200,'3','NARVAEZ','MUNOZ','LUIS','AMBRIOSO OHIGGINS  2010','27742268','08011993','01032017',1966613,80,3,60,2,1);
INSERT INTO TRABAJADOR VALUES (11670042,'5','GONGORA','DEVIA','VALESKA','PASAJE VENUS 2765','23244270','10011975','01091998',1635086,82,3,30,1,1);
INSERT INTO TRABAJADOR VALUES (12642309,'K','NAVARRO','SANTIBANEZ','JUAN','SANTA ELENA 300 V/LOS ALAMOS','25342599','11011986','02092011',1659230,83,3,30,6,7);

INSERT INTO EST_CIVIL VALUES (11649964,1,'01071996','31052016');
INSERT INTO EST_CIVIL VALUES (11649964,2,'01062016',NULL);
INSERT INTO EST_CIVIL VALUES (12113369,4,'01081991','05062018');
INSERT INTO EST_CIVIL VALUES (12113369,2,'06062018',NULL);
INSERT INTO EST_CIVIL VALUES (12456905,2,'01091983',NULL);
INSERT INTO EST_CIVIL VALUES (12466553,3,'01081996',NULL);
INSERT INTO EST_CIVIL VALUES (11745244,1,'01081988',NULL);
INSERT INTO EST_CIVIL VALUES (11999100,2,'01081994',NULL);
INSERT INTO EST_CIVIL VALUES (12888868,3,'01031991',NULL);
INSERT INTO EST_CIVIL VALUES (12811094,4,'01042018',NULL);
INSERT INTO EST_CIVIL VALUES (14255602,1,'01052006',NULL);
INSERT INTO EST_CIVIL VALUES (11630572,3,'01072001',NULL);
INSERT INTO EST_CIVIL VALUES (11636534,1,'01061996','02062018');
INSERT INTO EST_CIVIL VALUES (11636534,2,'03062018',NULL);
INSERT INTO EST_CIVIL VALUES (12272880,2,'01072016',NULL);
INSERT INTO EST_CIVIL VALUES (11846972,3,'01042018',NULL);
INSERT INTO EST_CIVIL VALUES (14283083,4,'01092013',NULL);
INSERT INTO EST_CIVIL VALUES (14541837,1,'01101996','15062018');
INSERT INTO EST_CIVIL VALUES (14541837,2,'16062018',NULL);
INSERT INTO EST_CIVIL VALUES (12482036,2,'01111986',NULL);
INSERT INTO EST_CIVIL VALUES (12468081,3,'01082012',NULL);
INSERT INTO EST_CIVIL VALUES (12260812,4,'01032013',NULL);
INSERT INTO EST_CIVIL VALUES (12899759,1,'01121994',NULL);
INSERT INTO EST_CIVIL VALUES (12868553,2,'01012006',NULL);
INSERT INTO EST_CIVIL VALUES (12648200,3,'01032017',NULL);
INSERT INTO EST_CIVIL VALUES (11670042,1,'01091998','06062018');
INSERT INTO EST_CIVIL VALUES (11670042,2,'07062018',NULL);
INSERT INTO EST_CIVIL VALUES (12642309,2,'02092011',NULL);

INSERT INTO ASIGNACION_FAMILIAR VALUES(20639521,'0','ARAVENA','RIQUELME','Jorge',11630572);
INSERT INTO ASIGNACION_FAMILIAR VALUES(19074837,'1','ARAVENA','RIQUELME','CESAR',11630572);
INSERT INTO ASIGNACION_FAMILIAR VALUES(22251882,'2','ARAVENA','DONOSO','CLAUDIO',11630572);
INSERT INTO ASIGNACION_FAMILIAR VALUES(17238830,'3','RIOS','CAVERO','Pedro',12260812);
INSERT INTO ASIGNACION_FAMILIAR VALUES(18777063,'4','RIOS','CAVERO','PABLO',12260812);
INSERT INTO ASIGNACION_FAMILIAR VALUES(22467572,'5','TRONCOSO','ROMERO','CLAUDIO',12113369);
INSERT INTO ASIGNACION_FAMILIAR VALUES(20487147,'9','SOTO','MUNOZ','MARTINA',14255602);

INSERT INTO BONO_ANTIGUEDAD VALUES(seq_porc_com_annos.NEXTVAL,2,8,0.05);
INSERT INTO BONO_ANTIGUEDAD VALUES(seq_porc_com_annos.NEXTVAL,10,15,0.06);
INSERT INTO BONO_ANTIGUEDAD VALUES(seq_porc_com_annos.NEXTVAL,16,19,0.08);
INSERT INTO BONO_ANTIGUEDAD VALUES(seq_porc_com_annos.NEXTVAL,20,30,0.10);


 

INSERT INTO TICKETS_CONCIERTO  VALUES(1,'21/04' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE))   ,134560,1000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(2,'13/04' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,125000,2000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(3,'21/04' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,138560,1000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(4,'21/04' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,157893,2000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(5,'05/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,160000,3000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(6,'16/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,1258000,3000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(7,'16/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,158000,3000, 12642309);
INSERT INTO TICKETS_CONCIERTO  VALUES(8,'16/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,18000,3000, 11670042);
INSERT INTO TICKETS_CONCIERTO  VALUES(9,'17/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,28000,3000, 12648200);
INSERT INTO TICKETS_CONCIERTO  VALUES(10,'25/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,234560,1000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(11,'26/05' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,257893,2000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(12,'01/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,14560,1000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(13,'01/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,257893,2000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(14,'05/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,260000,3000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(15,'16/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,358000,3000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(16,'16/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,155000,3000, 12642309);
INSERT INTO TICKETS_CONCIERTO  VALUES(17,'16/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,125800,3000, 11670042);
INSERT INTO TICKETS_CONCIERTO  VALUES(18,'17/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,155800,3000, 12648200);
INSERT INTO TICKETS_CONCIERTO  VALUES(19,'21/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,234560,1000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(20,'21/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,145793,2000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(21,'21/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,34560,1000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(22,'22/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,45793,2000, 12113369);
INSERT INTO TICKETS_CONCIERTO  VALUES(23,'22/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,160000,3000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(24,'23/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,75800,3000, 12456905);
INSERT INTO TICKETS_CONCIERTO  VALUES(25,'23/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,35800,3000, 12642309);
INSERT INTO TICKETS_CONCIERTO  VALUES(26,'16/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,55800,3000, 11670042);
INSERT INTO TICKETS_CONCIERTO  VALUES(27,'23/06' ||TO_CHAR(EXTRACT(YEAR FROM SYSDATE)) ,55800,3000, 12648200); 



INSERT INTO  COMISIONES_TICKET   VALUES(1, 540);
INSERT INTO  COMISIONES_TICKET   VALUES(2,786);
INSERT INTO  COMISIONES_TICKET   VALUES(3,618);
INSERT INTO  COMISIONES_TICKET   VALUES(4,7868);
INSERT INTO  COMISIONES_TICKET   VALUES(5,8500);
INSERT INTO  COMISIONES_TICKET   VALUES(6,9370);
INSERT INTO  COMISIONES_TICKET   VALUES(7,8370);
INSERT INTO  COMISIONES_TICKET   VALUES(8,3700);
INSERT INTO  COMISIONES_TICKET   VALUES(9,8700);
INSERT INTO  COMISIONES_TICKET   VALUES(10, 184);
INSERT INTO  COMISIONES_TICKET   VALUES(11,6868);
INSERT INTO  COMISIONES_TICKET   VALUES(12,514);
INSERT INTO  COMISIONES_TICKET   VALUES(13,6864);
INSERT INTO  COMISIONES_TICKET   VALUES(14,9000);
INSERT INTO  COMISIONES_TICKET   VALUES(15,730);
INSERT INTO  COMISIONES_TICKET   VALUES(16,9300);
INSERT INTO  COMISIONES_TICKET   VALUES(17,430);
INSERT INTO  COMISIONES_TICKET   VALUES(18,7300);
INSERT INTO  COMISIONES_TICKET   VALUES(19, 1514);
INSERT INTO  COMISIONES_TICKET   VALUES(20,6464);
INSERT INTO  COMISIONES_TICKET   VALUES(21,514);
INSERT INTO  COMISIONES_TICKET   VALUES(22,6864);
INSERT INTO  COMISIONES_TICKET   VALUES(23,9000);
INSERT INTO  COMISIONES_TICKET   VALUES(24,6370);
INSERT INTO  COMISIONES_TICKET   VALUES(25,9970);
INSERT INTO  COMISIONES_TICKET   VALUES(26,18370);
INSERT INTO  COMISIONES_TICKET   VALUES(27,4370);

COMMIT;

/* GENERACION DE ESTADISTICAS DE LAS TABLAS EN LA LA BASE DE DATOS NECESARIAS
PARA GENERAR PLANES DE EJECUCIÓN Y TRABAJAR CON ÍNDICES */
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"AFP"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"ISAPRE"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"COMUNA_CIUDAD"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"TIPO_TRABAJADOR"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"ESTADO_CIVIL"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"BONO_ESCOLAR"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"TRABAJADOR"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"ASIGNACION_FAMILIAR"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"DETALLE_BONIFICACIONES_TRABAJADOR"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"TICKETS_CONCIERTO"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"BONO_ANTIGUEDAD"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"COMISIONES_TICKET"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_TABLE_STATS (ownname => '"PRY2205_S7"',tabname => '"EST_CIVIL"',estimate_percent => 100);
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_AFP');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_ISAPRE');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_CIUDAD');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_TIPO_TRAB');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_ESTADO_CIVIL_');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_ESCOLARIDAD');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_TRABAJADOR');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_ASG_FAMILIAR');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_DET_BONT');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_ANNOS_TRABAJADOS');
EXEC DBMS_STATS.GATHER_INDEX_STATS (ownname => 'PRY2205_S7', indname => 'PK_EST_CIVIL');

-- ============
-- ***CASOS***
-- ============

-- CASO 1: bonificación trabajadores
-- objetivo: determinar los montos simulados por concepto de tickets vendidos y compararlos con la bonificación por antigüedad, según los req
-- Si no hay ticket, debe mostrar el mensaje No hay info (NVL)
-- Si el monto del ticket es inferior o igual a $50.000, no se aplica bonificación
-- Si el monto del ticket es mayor a $50.000 y hasta $100.000, se aplica una bonificación simulada del 5% sobre el monto 
-- Si el monto del ticket es mayor a $100.000, se aplica una bonificación del 7%
-- La simulación ticket se obtiene sumando el sueldo base más la bonificación por ticket.

-- Reglas para la simulación de antigüedad (bono_antiguedad):
-- sueldo base(tabla trabajador) x por el porcentaje (tabla bono antiguedad)
-- comparando los años laborales de cada trabajador con el límite inferior y superior.
-- calcular la antigüedad laboral del empleado comparando fecha actual y la fecha de ingreso (fecing), usando la función: MONTHS_BETWEEN.
-- NO usar CASE con datos fijos, sino que un NonEquiJoin

-- Se deberá considerar en esta simulación a todos los trabajadores
-- aunque no hayan vendido tickets, pero que sí tengan un descuento asociado a su plan de salud superior al 4%
-- y que tengan menos de 50 años.
-- Para mejorar el acceso y la seguridad de las tablas debes utilizar sinónimos privados de las siguientes tablas: TRABAJADOR, BONO_ANTIGUEDAD, TICKETS_CONCIERTO.
-- crear informe final y posteriormente insertar esa información en la tabla DETALLE_BONIFICACIONES_TRABAJADOR (INSERT usando secuencia SEQ_DET_BONIF) incluyendo la información de los trabajadores.

-- 1) CREACIÓN DE SINONIMOS por seguridad
CREATE SYNONYM trab FOR trabajador;
CREATE SYNONYM bonoant FOR bono_antiguedad;
CREATE SYNONYM tickets FOR tickets_concierto;

-- 2) creando la consulta
-- partí por el trabajador y los requisitos para considerar(con where)
-- luego los tickets 
-- luego los joins
-- luego la simulación de bonos
-- luego bono antiguedad
-- una vez que la consulta está completa se agrega el insert y la adapto para que sea tal como las columnas de la tabla original + formateado

INSERT INTO detalle_bonificaciones_trabajador (
num,
rut,
nombre_trabajador,
sueldo_base,
num_ticket,
direccion,
sistema_salud,
monto,
bonif_x_ticket,
simulacion_x_ticket,
simulacion_antiguedad
)
SELECT
SEQ_DET_BONIF.NEXTVAL AS NUM,

TO_CHAR(trab.numrut) || '-' || trab.dvrut AS RUT,
INITCAP(trab.nombre || ' ' || trab.appaterno || ' ' || trab.apmaterno) AS NOMBRE_TRABAJADOR,
TO_CHAR(trab.sueldo_base, '$999G999G999') AS SUELDO_BASE,

NVL(TO_CHAR(tickets.nro_ticket), 'No hay info') AS NRO_TICKET,

UPPER(isapre.nombre_isapre) AS SISTEMA_SALUD,
INITCAP(trab.direccion) AS DIRECCION,

TO_CHAR(NVL(tickets.monto_ticket, 0), '$999G999G999') AS MONTO,

-- bonificación por ticket
TO_CHAR(NVL(CASE 
WHEN tickets.monto_ticket IS NULL THEN 0
WHEN tickets.monto_ticket <= 50000 THEN 0
WHEN tickets.monto_ticket <= 100000 THEN tickets.monto_ticket*0.05
ELSE tickets.monto_ticket*0.07
END, 0), '$999G999G999') AS BONIF_X_TICKET,

-- simulación con tickets
TO_CHAR(trab.sueldo_base + NVL(
CASE 
WHEN tickets.monto_ticket IS NULL THEN 0
WHEN tickets.monto_ticket <= 50000 THEN 0
WHEN tickets.monto_ticket <= 100000 THEN tickets.monto_ticket*0.05
ELSE tickets.monto_ticket*0.07
END,0), '999G999G999') AS SIMULACION_X_TICKET,

-- bonificación por antiguedad (y más adelante el non equi join junto a los otros join)
TO_CHAR(trab.sueldo_base * (1 + NVL(b.porcentaje, 0)), '$999G999G999') AS SIMULACION_ANTIGUEDAD

FROM trab
JOIN isapre ON trab.cod_isapre=isapre.cod_isapre
LEFT JOIN tickets ON trab.numrut=tickets.numrut_t --para incluir trab que no vendieron tickets pero cumplen requisitos
LEFT JOIN bono_antiguedad b ON ROUND(MONTHS_BETWEEN(SYSDATE, trab.fecing) / 12) BETWEEN b.limite_inferior AND b.limite_superior --nonequi join
WHERE
isapre.porc_descto_isapre > 4 AND ROUND(MONTHS_BETWEEN(SYSDATE, trab.fecnac) / 12) < 50; -- % isapre y edad

commit;

-- select para revisar el reporte
SELECT * FROM detalle_bonificaciones_trabajador
ORDER BY monto DESC, nombre_trabajador ASC;

-- CASO 2: VISTAS
-- consulta compleja a partir de los datos de los trabajadores y sus respectivos niveles de estudios
-- simulación de aumento salarial considerando el porcentaje que se encuentra en la tabla de parámetros BONO_ESCOLAR

--1) se crean los sinonimos para este caso
CREATE SYNONYM trab_sin FOR trab;
CREATE SYNONYM escolar_sin FOR bono_escolar;

--2)comienzo la consulta con SELECT agregando los parametros solicitados que puedo sacar de trab_sin
-- luego el aumento y la simulación
CREATE OR REPLACE VIEW V_AUMENTOS_ESTUDIOS AS
SELECT
TO_CHAR(trab_sin.numrut, '99G999G999') || '-' || trab_sin.dvrut AS RUT_TRABAJADOR,
INITCAP(trab_sin.nombre || ' ' || trab_sin.appaterno || ' ' || trab_sin.apmaterno) AS TRABAJADOR,
escolar_sin.descrip AS DESCRIP,
LPAD(escolar_sin.porc_bono, 7, '0') AS PCT_ESTUDIOS,
trab_sin.sueldo_base AS SUELDO_ACTUAL,

-- aumento segun estudios
ROUND(trab_sin.sueldo_base * (escolar_sin.porc_bono / 100)) AS AUMENTO,

-- simulación sueldo
TO_CHAR(ROUND(trab_sin.sueldo_base + trab_sin.sueldo_base * (escolar_sin.porc_bono / 100)), '$999G999G999') AS SUELDO_AUMENTADO

FROM trab_sin
JOIN escolar_sin  ON trab_sin.id_escolaridad_t = escolar_sin.id_escolar
WHERE 
      trab_sin.id_categoria_t = 3
   OR (
        SELECT COUNT(*) 
        FROM asignacion_familiar af
        WHERE af.numrut_t = trab_sin.numrut --subconsulta
      ) IN (1,2); 
      
-- se revisa con SELECT
SELECT * FROM V_AUMENTOS_ESTUDIOS ORDER BY 4,1 ;

-- *** INDICES ***

--consulta ajustada del caso
SELECT numrut, fecnac, t.nombre, appaterno, t.apmaterno 
FROM trabajador t 
JOIN isapre i 
ON (i.cod_isapre=t.cod_isapre) 
WHERE UPPER(t.apmaterno)='CASTILLO' ORDER BY 3;

--provoca un full scan, es decir que se está escaneando toda la tabla

--indice FUNCTION BASED ya que había una función UPPER que causaba que fuera más lento
--el upper en la consulta hace que oracle busque en cada fila y los pase a mayúsculas
--para optimizarlo se puede hacer un indice para que vaya directo al indice a buscarlo en vez de cada fila
CREATE INDEX IDX_TRABAJADOR_APM ON trabajador(UPPER(apmaterno));

--indice b-tree, en esta bbdd la tabla grande y que más se usa para hacer consultas(desde lo que he hecho yo misma) es trabajador
--por lo tanto al unir con isapre aquí, trabajador al tener mas registros puede hacer el join mas lento
--para optimizar aun más la consulta entonces se puede hacer otro indice
CREATE INDEX IDX_TRAB_COD_ISAPRE ON trabajador(cod_isapre);

--ahora el optimizador, que primero lee FROM, luego irá a WHERE (filtro) y podrá unir (JOIN) con isapre, de manera más rápida



