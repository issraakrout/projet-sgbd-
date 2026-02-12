CREATE TABLE postes (
    codeposte VARCHAR2(10) PRIMARY KEY,
    libelle   VARCHAR2(30) NOT NULL,
    indice    NUMBER(2) NOT NULL
);

CREATE TABLE articles (
    refart      CHAR(4) PRIMARY KEY,
    designation VARCHAR2(40) NOT NULL,
    prixA       NUMBER(8,2) NOT NULL,
    prixV       NUMBER(8,2) NOT NULL,
    codetva     NUMBER(1) NOT NULL,
    categorie   VARCHAR2(15),
    qtestk      NUMBER(5) NOT NULL,
    supp        CHAR(1) DEFAULT 'N' CHECK (supp IN ('O','N')) 
);

CREATE TABLE clients (
    noclt       NUMBER(4) PRIMARY KEY,
    nomclt      VARCHAR2(30) NOT NULL,
    prenomclt   VARCHAR2(30),
    adrclt      VARCHAR2(80) NOT NULL,
    villeclt    VARCHAR2(30) NOT NULL,
    code_postal NUMBER(5) NOT NULL,
    telclt      NUMBER(8) NOT NULL,
    adrmail     VARCHAR2(60)
);

CREATE TABLE commandes (
    nocde   NUMBER(6) PRIMARY KEY,
    noclt   NUMBER(4) NOT NULL,
    datecde DATE DEFAULT SYSDATE NOT NULL,
    etatcde CHAR(2) DEFAULT 'EC' NOT NULL,
    CONSTRAINT fk_cmd_clt FOREIGN KEY(noclt) REFERENCES clients(noclt),
    CONSTRAINT ck_etat_cmd CHECK (etatcde IN ('EC','PR','LI','SO','AN','AL'))
);

CREATE TABLE ligcdes (
    nocde  NUMBER(6),
    refart CHAR(4),
    qtecde NUMBER(5) NOT NULL,
    PRIMARY KEY(nocde, refart),
    FOREIGN KEY(nocde) REFERENCES commandes(nocde),
    FOREIGN KEY(refart) REFERENCES articles(refart)
);

CREATE TABLE personnel (
    idpers      NUMBER(4) PRIMARY KEY,
    nompers     VARCHAR2(30) NOT NULL,
    prenompers  VARCHAR2(30) NOT NULL,
    adrpers     VARCHAR2(80) NOT NULL,
    villepers   VARCHAR2(30) NOT NULL,
    telpers     NUMBER(8) NOT NULL,
    d_embauche  DATE NOT NULL,
    login       VARCHAR2(30) UNIQUE NOT NULL,
    motP        VARCHAR2(60) NOT NULL,
    codeposte   VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_pers_poste FOREIGN KEY(codeposte) REFERENCES postes(codeposte)
);

CREATE TABLE LivraisonCom (
    nocde   NUMBER(6) NOT NULL,
    dateliv DATE NOT NULL,
    livreur NUMBER(4) NOT NULL,
    modepay VARCHAR2(20) NOT NULL,
    etatliv CHAR(2) NOT NULL,
    PRIMARY KEY(nocde, dateliv),
    FOREIGN KEY(nocde) REFERENCES commandes(nocde),
    FOREIGN KEY(livreur) REFERENCES personnel(idpers),
    CONSTRAINT ck_modepay CHECK (modepay IN ('avant_livraison','apres_livraison')),
    CONSTRAINT ck_etatliv CHECK (etatliv IN ('EC','LI','AL'))
);

CREATE TABLE HCommandesAnnulees (
    nocde          NUMBER(6),
    numclt         NUMBER(4),
    nbrart         NUMBER(5),
    montantc       NUMBER(10,2),
    datecde        DATE,
    dateAnnulation DATE DEFAULT SYSDATE,
    code_postal    NUMBER(5),
    AvantLiv       CHAR(1) CHECK (AvantLiv IN ('O','N'))
);

CREATE SEQUENCE seq_noclt  
START WITH 100 
INCREMENT BY 1;

CREATE SEQUENCE seq_nocde  
START WITH 1000 
INCREMENT BY 1;

CREATE SEQUENCE seq_idpers 
START WITH 10 
INCREMENT BY 1;

CREATE INDEX idx_commandes_date 
ON commandes(datecde);

CREATE INDEX idx_commandes_etat 
ON commandes(etatcde);

CREATE INDEX idx_livraison_livreur 
ON LivraisonCom(livreur);

CREATE INDEX idx_livraison_date   
ON LivraisonCom(dateliv);

CREATE INDEX idx_articles_designation 
ON articles(designation);

CREATE INDEX idx_clients_nom 
ON clients(nomclt);

CREATE INDEX idx_livraison_livreur_date 
ON LivraisonCom(livreur, dateliv);

//Postes
INSERT INTO postes VALUES ('ADM','Administrateur',30);
INSERT INTO postes VALUES ('MAG','Magasinier',20);
INSERT INTO postes VALUES ('LIV','Livreur',15);

//Personnels
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Ben Ahmed','Issra','Campus ENICarthage','Carthage',71234567,TO_DATE('2024-09-01','YYYY-MM-DD'),'issra.ba','Issra2025','ADM');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Trabelsi','Sarra','Cité Ennasr 2','Ariana',54123456,TO_DATE('2023-06-15','YYYY-MM-DD'),'sarra.t','sarra123','MAG');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Jenhani','Talel','Rue de Marseille','Tunis',22334455,TO_DATE('2024-01-10','YYYY-MM-DD'),'talel.j','talel2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Mabrouk','Rami','La Marsa','Tunis',98112233,TO_DATE('2024-02-20','YYYY-MM-DD'),'rami.m','rami2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Chaabane','Ahmed','Sousse Centre','Sousse',73222555,TO_DATE('2023-11-11','YYYY-MM-DD'),'ahmed.c','ahmed2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Khelifi','Mariem','La Marsa Plage','Tunis',50123456,TO_DATE('2024-03-05','YYYY-MM-DD'),'mariem.k','mariem2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Gabsi','Youssef','Route de Gabès','Sfax',74445566,TO_DATE('2024-01-20','YYYY-MM-DD'),'youssef.g','youssef2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Hadj Ali','Syrine','Monastir','Monastir',73445566,TO_DATE('2023-12-01','YYYY-MM-DD'),'syrine.ha','syrine2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Ben Salah','Mohamed','Menzah 6','Ariana',22123456,TO_DATE('2024-04-01','YYYY-MM-DD'),'mohamed.bs','mohamed2025','LIV');
INSERT INTO personnel VALUES (seq_idpers.NEXTVAL,'Ferjani','Aymen','Sidi Bou Said','Carthage',99123456,TO_DATE('2023-10-10','YYYY-MM-DD'),'aymen.f','aymen2025','LIV');

//Clients
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Ben Ahmed','Issra','ENICarthage','Carthage',2016,71234567,'issra@enicarthage.tn');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Trabelsi','Sarra','Cité Olympique','Ariana',2035,54123456,'sarra.trabelsi@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Jenhani','Talel','Rue Habib Bourguiba','Tunis',1001,22334455,'talel.j@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Mabrouk','Rami','La Marsa','Tunis',2070,98112233,'rami.mabrouk@yahoo.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Chaabane','Ahmed','Sousse Centre','Sousse',4000,73222555,'ahmed.c@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Khelifi','Mariem','La Marsa','Tunis',2070,50123456,'mariem.khelifi@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Gabsi','Youssef','Route de Tunis','Sfax',3021,74445566,'youssef.gabsi@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Hadj Ali','Syrine','Avenue de la Liberté','Monastir',5000,73445566,'syrine.ha@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Ayari','Nesma','Le Bardo','Tunis',2000,98111222,'nesma.ayari@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Zouari','Omar','Nabeul Centre','Nabeul',8000,72111222,'omar.zouari@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Mejri','Firas','Hammamet','Nabeul',8050,22111222,'firas.mejri@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Bouaziz','Salma','Mourouj','Ben Arous',2074,54111222,'salma.bouaziz@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Chamtouri','Kais','Sahloul','Sousse',4054,73111222,'kais.c@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Jarraya','Amira','El Menzah','Tunis',1004,99111222,'amira.jarraya@gmail.com');
INSERT INTO clients VALUES (seq_noclt.NEXTVAL,'Daly','Bilel','Ezzahra','Ben Arous',2034,22111233,'bilel.daly@gmail.com');


SELECT * FROM personnel;
SELECT * FROM postes;
SELECT * FROM clients;
SELECT * FROM articles;

//Articles
INSERT INTO articles VALUES ('A001','iPhone 15 Pro',950.00,1499.00,2,'Mobile',30,'N');
INSERT INTO articles VALUES ('A002','MacBook Air M3',1300.00,1990.00,2,'PC',15,'N');
INSERT INTO articles VALUES ('A003','AirPods Pro 2',180.00,299.00,2,'Audio',50,'N');
INSERT INTO articles VALUES ('A004','Samsung Galaxy S24 Ultra',900.00,1399.00,2,'Mobile',20,'N');
INSERT INTO articles VALUES ('A005','PlayStation 5 Slim',450.00,699.00,2,'Gaming',25,'N');
INSERT INTO articles VALUES ('A006','Dell XPS 15',1400.00,2190.00,2,'PC',10,'N');
INSERT INTO articles VALUES ('A007','Sony WH-1000XM5',280.00,449.00,2,'Audio',40,'N');
INSERT INTO articles VALUES ('A008','iPad Pro 2024',1100.00,1690.00,2,'Tablette',12,'N');
INSERT INTO articles VALUES ('A009','Nintendo Switch OLED',280.00,449.00,2,'Gaming',30,'N');
INSERT INTO articles VALUES ('A010','GoPro Hero 13',380.00,599.00,2,'Camera',18,'N');
INSERT INTO articles VALUES ('A011','Apple Watch Ultra 2',750.00,1099.00,2,'Montre',22,'N');
INSERT INTO articles VALUES ('A012','Bose QuietComfort Ultra',320.00,499.00,2,'Audio',35,'N');


//Commande 1000 – Issra Ben Ahmed (client 100) – 3 articles
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 100, 'EC');
INSERT INTO ligcdes VALUES (1000, 'A001', 1);  //iPhone 15 Pro
INSERT INTO ligcdes VALUES (1000, 'A003', 2);  //2 AirPods
INSERT INTO ligcdes VALUES (1000, 'A008', 1);  //iPad Pro

//Commande 1001 – Sarra Trabelsi (101)
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 101, 'PR');
INSERT INTO ligcdes VALUES (1001, 'A005', 1);  //PS5

//Commande 1002 – Talel Jenhani (102)
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 102, 'EC');
INSERT INTO ligcdes VALUES (1002, 'A002', 1);  //MacBook Air
INSERT INTO ligcdes VALUES (1002, 'A007', 1);  //Casque Sony

//Commande 1003 – Rami Mabrouk (103) – grosse commande
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 103, 'EC');
INSERT INTO ligcdes VALUES (1003, 'A004', 2);  //2 Samsung S24
INSERT INTO ligcdes VALUES (1003, 'A009', 1);  //Switch
INSERT INTO ligcdes VALUES (1003, 'A011', 1);  //Apple Watch

//Commande 1004 – Ahmed Chaabane (104) – déjà livrée
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 104, 'LI');
INSERT INTO ligcdes VALUES (1004, 'A006', 1);  //Dell XPS

//Commande 1005 – Mariem Khelifi (105)
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 105, 'EC');
INSERT INTO ligcdes VALUES (1005, 'A003', 3);  //3 AirPods

//Commande 1006 – Youssef Gabsi (106)
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 106, 'PR');
INSERT INTO ligcdes VALUES (1006, 'A010', 1);  //GoPro
INSERT INTO ligcdes VALUES (1006, 'A012', 2);  //2 Bose

//Commande 1007 – Syrine Hadj Ali (107)
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 107, 'EC');
INSERT INTO ligcdes VALUES (1007, 'A001', 1);
INSERT INTO ligcdes VALUES (1007, 'A011', 1);

//Commande 1008 – Nesma Ayari (108) – petite commande
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 108, 'SO');
INSERT INTO ligcdes VALUES (1008, 'A003', 1);

//Commande 1009 – Omar Zouari (109) – on l’annulera plus tard
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 109, 'EC');
INSERT INTO ligcdes VALUES (1009, 'A005', 1);  //PS5
INSERT INTO ligcdes VALUES (1009, 'A009', 1);  //Switch
 
 
******* /*
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 100, 'EC');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 101, 'PR');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 102, 'EC');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 103, 'EC');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 104, 'LI');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 105, 'EC');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 106, 'PR');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 107, 'EC');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 108, 'SO');
INSERT INTO commandes (nocde, noclt, etatcde) VALUES (seq_nocde.NEXTVAL, 109, 'EC');
*******

SELECT * FROM commandes;

******* 
INSERT INTO ligcdes VALUES (1000, 'A001', 1);  
INSERT INTO ligcdes VALUES (1000, 'A003', 2);  
INSERT INTO ligcdes VALUES (1000, 'A008', 1);  
INSERT INTO ligcdes VALUES (1001, 'A005', 1);  
INSERT INTO ligcdes VALUES (1002, 'A002', 1);  
INSERT INTO ligcdes VALUES (1002, 'A007', 1);  
INSERT INTO ligcdes VALUES (1003, 'A004', 2);  
INSERT INTO ligcdes VALUES (1003, 'A009', 1);  
INSERT INTO ligcdes VALUES (1003, 'A011', 1);  
INSERT INTO ligcdes VALUES (1004, 'A006', 1);  
INSERT INTO ligcdes VALUES (1005, 'A003', 3);  
INSERT INTO ligcdes VALUES (1006, 'A010', 1); 
INSERT INTO ligcdes VALUES (1006, 'A012', 2);  
INSERT INTO ligcdes VALUES (1007, 'A001', 1);
INSERT INTO ligcdes VALUES (1007, 'A011', 1);
INSERT INTO ligcdes VALUES (1008, 'A003', 1);
INSERT INTO ligcdes VALUES (1009, 'A005', 1);  
INSERT INTO ligcdes VALUES (1009, 'A009', 1); 
****** 

SELECT * FROM ligcdes;

****** */ 
//package de messages d erreurs
CREATE OR REPLACE PACKAGE MSG_ERREURS AS
    err_prix               CONSTANT NUMBER := -20001;
    err_article_double      CONSTANT NUMBER := -20002;
    err_client_double       CONSTANT NUMBER := -20003;
    err_tel_format          CONSTANT NUMBER := -20004;
    err_liv_max             CONSTANT NUMBER := -20005;
    err_horaire_liv         CONSTANT NUMBER := -20006;
    err_etat_cmd            CONSTANT NUMBER := -20007;
    err_liv_seulement_pr    CONSTANT NUMBER := -20008;
END MSG_ERREURS;
/

-- 1. Prix de vente > prix d’achat
CREATE OR REPLACE TRIGGER trg_prix_sup_achat
BEFORE INSERT OR UPDATE 
ON articles
FOR EACH ROW
BEGIN
    IF :NEW.prixV <= :NEW.prixA THEN
        RAISE_APPLICATION_ERROR(MSG_ERREURS.err_prix,
            'Le prix de vente doit être strictement supérieur au prix d’achat');
    END IF;
END;
/

-- 2. Article unique dans une commande
CREATE OR REPLACE TRIGGER trg_article_unique_cmd
BEFORE INSERT ON ligcdes
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM ligcdes
    WHERE nocde = :NEW.nocde AND refart = :NEW.refart;
    
    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(MSG_ERREURS.err_article_double,
            'Le même article ne peut pas être ajouté plusieurs fois dans une même commande');
    END IF;
END;
/

-- 3. Client unique (nom + téléphone)
CREATE OR REPLACE TRIGGER trg_client_unique
BEFORE INSERT OR UPDATE ON clients
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM clients
    WHERE UPPER(nomclt) = UPPER(:NEW.nomclt)
      AND telclt = :NEW.telclt;
      
    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(MSG_ERREURS.err_client_double,
            'Un client avec le même nom et numéro de téléphone existe déjà');
    END IF;
END;
/

-- 4. Téléphone 8 chiffres exacts (clients + personnel)
CREATE OR REPLACE TRIGGER trg_tel_8_chiffres
BEFORE INSERT OR UPDATE OF telclt ON clients
FOR EACH ROW
BEGIN
    IF NOT REGEXP_LIKE(:NEW.telclt, '^[0-9]{8}$') THEN
        RAISE_APPLICATION_ERROR(MSG_ERREURS.err_tel_format,
            'Le numéro de téléphone du client doit contenir exactement 8 chiffres');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_tel_pers_8_chiffres
BEFORE INSERT OR UPDATE OF telpers ON personnel
FOR EACH ROW
BEGIN
    IF NOT REGEXP_LIKE(:NEW.telpers, '^[0-9]{8}$') THEN
        RAISE_APPLICATION_ERROR(MSG_ERREURS.err_tel_format,
            'Le numéro de téléphone du personnel doit contenir exactement 8 chiffres');
    END IF;
END;
/

-- 5. Max 15 livraisons par jour / livreur / ville (code postal du client) 
CREATE OR REPLACE TRIGGER trg_max_15_liv
BEFORE INSERT ON LivraisonCom
FOR EACH ROW
DECLARE
    v_nb NUMBER;
    v_cp clients.code_postal%TYPE;
BEGIN
    -- Récupérer le code postal du client de la commande insérée
    SELECT code_postal
    INTO v_cp
    FROM clients
    WHERE noclt = (
        SELECT noclt 
        FROM commandes 
        WHERE nocde = :NEW.nocde
    );
    -- Compter les livraisons du même livreur, le même jour et dans la même ville
    SELECT COUNT(*)
    INTO v_nb
    FROM LivraisonCom l
    WHERE l.livreur = :NEW.livreur
      AND TRUNC(l.dateliv) = TRUNC(:NEW.dateliv)
      AND (
          SELECT code_postal
          FROM clients
          WHERE noclt = (
              SELECT noclt 
              FROM commandes 
              WHERE nocde = l.nocde
          )
      ) = v_cp;
    -- Vérification du nombre maximal de livraisons
    IF v_nb >= 15 THEN
        RAISE_APPLICATION_ERROR(
            MSG_ERREURS.err_liv_max,
            'Le livreur ne peut pas dépasser 15 livraisons par jour dans la même ville'
        );
    END IF;
END;
/

-- 6. Modification livraison seulement avant 9h ou avant 14h
CREATE OR REPLACE TRIGGER trg_horaire_modif_liv
BEFORE UPDATE OF dateliv ON LivraisonCom
FOR EACH ROW
DECLARE
    v_heure NUMBER := TO_NUMBER(TO_CHAR(SYSDATE, 'HH24'));
BEGIN
    IF TRUNC(:NEW.dateliv) = TRUNC(SYSDATE) THEN
        IF (v_heure >= 9 AND v_heure < 14) OR v_heure >= 14 THEN
            RAISE_APPLICATION_ERROR(MSG_ERREURS.err_horaire_liv,
                'Modification autorisée uniquement avant 9h ou avant 14h pour les livraisons du jour');
        END IF;
    END IF;
END;
/

-- 7. Livraison seulement si commande est 'PR'
CREATE OR REPLACE TRIGGER trg_liv_seulement_pr
BEFORE INSERT ON LivraisonCom
FOR EACH ROW
DECLARE
    v_etat commandes.etatcde%TYPE;
BEGIN
    SELECT etatcde INTO v_etat
    FROM commandes
    WHERE nocde = :NEW.nocde;
    
    IF v_etat != 'PR' THEN
        RAISE_APPLICATION_ERROR(MSG_ERREURS.err_liv_seulement_pr,
            'Livraison impossible : la commande doit être en état PR (Prête)');
    END IF;
END;
/

-- 8. Archivage lors de l’annulation d’une commande
CREATE OR REPLACE TRIGGER trg_archive_annulation
BEFORE DELETE ON commandes
FOR EACH ROW
WHEN (OLD.etatcde = 'AN')
DECLARE
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO HCommandesAnnulees
    VALUES (
        :OLD.nocde,
        :OLD.noclt,
        -- nombre de lignes de commande
        (SELECT COUNT(*) FROM ligcdes WHERE nocde = :OLD.nocde),
        -- somme des montants sans JOIN
        (SELECT SUM(qtecde * 
                     (SELECT prixV FROM articles WHERE refart = l.refart))
         FROM ligcdes l
         WHERE l.nocde = :OLD.nocde),
        :OLD.datecde,
        SYSDATE,
        -- code postal du client
        (SELECT code_postal FROM clients WHERE noclt = :OLD.noclt),
        'O'
    );
    COMMIT;
END;
/

****************************************************************************************************************************************************************
****************************************************************************************************************************************************************
****************************************************************************************************************************************************************

-- 3. PACKAGE GESTION COMMANDES (force 'EC' à l'ajout
CREATE OR REPLACE PACKAGE Gestion_Commandes AS
    PROCEDURE Ajouter_Commande(p_noclt NUMBER);
    PROCEDURE Modifier_Etat(p_nocde NUMBER, p_nouvel_etat VARCHAR2);
    PROCEDURE Annuler_Commande(p_nocde NUMBER);
    FUNCTION  Chercher_Commande(p_nocde NUMBER) RETURN SYS_REFCURSOR;
END Gestion_Commandes;
/

CREATE OR REPLACE PACKAGE BODY Gestion_Commandes AS
    PROCEDURE Ajouter_Commande(p_noclt NUMBER) IS
    BEGIN
        INSERT INTO commandes(nocde, noclt, etatcde)
        VALUES(seq_nocde.NEXTVAL, p_noclt, 'EC');
    EXCEPTION WHEN OTHERS THEN RAISE;
    END Ajouter_Commande;

    PROCEDURE Modifier_Etat(p_nocde NUMBER, p_nouvel_etat VARCHAR2) IS
        v_etat_actuel commandes.etatcde%TYPE;
    BEGIN
        SELECT etatcde INTO v_etat_actuel FROM commandes WHERE nocde = p_nocde;
        IF (v_etat_actuel='EC' AND p_nouvel_etat NOT IN ('PR','AN','SO')) OR
           (v_etat_actuel='PR' AND p_nouvel_etat NOT IN ('LI','AN')) OR
           (v_etat_actuel='LI') THEN
            RAISE_APPLICATION_ERROR(MSG_ERREURS.err_etat_cmd,'Transition d''état non autorisée');
        END IF;

        UPDATE commandes SET etatcde = p_nouvel_etat WHERE nocde = p_nocde;
    END Modifier_Etat;

    PROCEDURE Annuler_Commande(p_nocde NUMBER) IS
    BEGIN
        UPDATE commandes SET etatcde = 'AN' WHERE nocde = p_nocde;
    END Annuler_Commande;

    FUNCTION Chercher_Commande(p_nocde NUMBER) RETURN SYS_REFCURSOR IS
        cur SYS_REFCURSOR;
    BEGIN
        OPEN cur FOR SELECT * FROM commandes WHERE nocde = p_nocde;
        RETURN cur;
    END Chercher_Commande;

END Gestion_Commandes;
/
-- 4. PACKAGE GESTION LIVRAISONS 
CREATE OR REPLACE PACKAGE Gestion_Livraisons AS
    PROCEDURE Ajouter_Livraison(
        p_nocde     NUMBER,
        p_dateliv   DATE,
        p_livreur   NUMBER,
        p_modepay   VARCHAR2
    );   
    PROCEDURE Modifier_Livraison(
        p_nocde         NUMBER,
        p_ancienne_date DATE,
        p_nouvelle_date DATE
    );
    PROCEDURE Supprimer_Livraison(p_nocde NUMBER);    
    FUNCTION Chercher_Livraison(
        p_nocde     NUMBER   DEFAULT NULL,
        p_livreur   NUMBER   DEFAULT NULL,
        p_ville     VARCHAR2 DEFAULT NULL,
        p_date      DATE     DEFAULT NULL
    ) RETURN SYS_REFCURSOR;  
END Gestion_Livraisons;
/

CREATE OR REPLACE PACKAGE BODY Gestion_Livraisons AS

    PROCEDURE Ajouter_Livraison(
        p_nocde     NUMBER,
        p_dateliv   DATE,
        p_livreur   NUMBER,
        p_modepay   VARCHAR2
    ) IS
    BEGIN
        INSERT INTO LivraisonCom (nocde, dateliv, livreur, modepay, etatliv)
        VALUES (p_nocde, p_dateliv, p_livreur, p_modepay, 'EC');
        
        UPDATE commandes SET etatcde = 'LI' WHERE nocde = p_nocde;
        COMMIT;
    END Ajouter_Livraison;

    PROCEDURE Modifier_Livraison(
        p_nocde         NUMBER,
        p_ancienne_date DATE,
        p_nouvelle_date DATE
    ) IS
    BEGIN
        UPDATE LivraisonCom 
        SET dateliv = p_nouvelle_date
        WHERE nocde = p_nocde AND dateliv = p_ancienne_date;
        COMMIT;
    END Modifier_Livraison;

    PROCEDURE Supprimer_Livraison(p_nocde NUMBER) IS
    BEGIN
        DELETE FROM LivraisonCom WHERE nocde = p_nocde;
        UPDATE commandes SET etatcde = 'AN' WHERE nocde = p_nocde;
        COMMIT;
    END Supprimer_Livraison;

    -- FONCTION CHERCHER – 100 % conforme au sujet
   FUNCTION Chercher_Livraison(
    p_nocde     NUMBER   DEFAULT NULL,
    p_livreur   NUMBER   DEFAULT NULL,
    p_ville     VARCHAR2 DEFAULT NULL,
    p_date      DATE     DEFAULT NULL
) RETURN SYS_REFCURSOR IS
    cur SYS_REFCURSOR;
BEGIN
    OPEN cur FOR
        SELECT  l.nocde,l.dateliv,l.livreur,p.nompers||' '||p.prenompers AS nom_livreur,
                l.modepay,l.etatliv,cl.villeclt,cl.code_postal
        FROM    LivraisonCom l,commandes c,clients cl,personnel p
        WHERE   l.nocde = c.nocde
          AND   c.noclt = cl.noclt
          AND   l.livreur = p.idpers
          AND   (p_nocde   IS NULL OR l.nocde   = p_nocde)
          AND   (p_livreur IS NULL OR l.livreur = p_livreur)
          AND   (p_ville   IS NULL OR UPPER(cl.villeclt) LIKE '%'||UPPER(p_ville)||'%')
          AND   (p_date    IS NULL OR TRUNC(l.dateliv) = TRUNC(p_date))
        ORDER BY l.dateliv DESC;

    RETURN cur;
END Chercher_Livraison;

END Gestion_Livraisons;

-- 5. PACKAGE GESTION_ARTICLES – 
-- ========================================================

CREATE OR REPLACE PACKAGE Gestion_Articles AS
    PROCEDURE Ajouter_Article(
        p_refart     CHAR,
        p_designation VARCHAR2,
        p_prixA      NUMBER,
        p_prixV      NUMBER,
        p_codetva    NUMBER,
        p_categorie  VARCHAR2,
        p_qtestk     NUMBER
    );
    
    PROCEDURE Modifier_Article(
        p_refart     CHAR,
        p_designation VARCHAR2,
        p_prixA      NUMBER,
        p_prixV      NUMBER,
        p_codetva    NUMBER,
        p_categorie  VARCHAR2
    );
    
    PROCEDURE Supprimer_Article(p_refart CHAR);
    
    FUNCTION Chercher_Article(
        p_refart CHAR DEFAULT NULL,
        p_designation VARCHAR2 DEFAULT NULL,
        p_categorie VARCHAR2 DEFAULT NULL
    ) RETURN SYS_REFCURSOR;
END Gestion_Articles;
/

CREATE OR REPLACE PACKAGE BODY Gestion_Articles AS

    PROCEDURE Ajouter_Article(
        p_refart     CHAR,
        p_designation VARCHAR2,
        p_prixA      NUMBER,
        p_prixV      NUMBER,
        p_codetva    NUMBER,
        p_categorie  VARCHAR2,
        p_qtestk     NUMBER
    ) IS
    BEGIN
        INSERT INTO articles (refart, designation, prixA, prixV, codetva, categorie, qtestk, supp)
        VALUES (p_refart, p_designation, p_prixA, p_prixV, p_codetva, p_categorie, p_qtestk, 'N');
        COMMIT;
    END Ajouter_Article;

    PROCEDURE Modifier_Article(
        p_refart     CHAR,
        p_designation VARCHAR2,
        p_prixA      NUMBER,
        p_prixV      NUMBER,
        p_codetva    NUMBER,
        p_categorie  VARCHAR2
    ) IS
    BEGIN
        UPDATE articles
        SET    designation = p_designation,
               prixA       = p_prixA,
               prixV       = p_prixV,
               codetva     = p_codetva,
               categorie   = p_categorie
        WHERE  refart = p_refart
          AND  supp   = 'N';
          
        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20010, 'Article introuvable ou déjà supprimé logiquement');
        END IF;
        COMMIT;
    END Modifier_Article;

    PROCEDURE Supprimer_Article(p_refart CHAR) IS
    BEGIN
        UPDATE articles
        SET supp = 'O'
        WHERE refart = p_refart;
        
        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20011, 'Article introuvable');
        END IF;
        COMMIT;
    END Supprimer_Article;

    FUNCTION Chercher_Article(
        p_refart CHAR DEFAULT NULL,
        p_designation VARCHAR2 DEFAULT NULL,
        p_categorie VARCHAR2 DEFAULT NULL
    ) RETURN SYS_REFCURSOR IS
        cur SYS_REFCURSOR;
    BEGIN
        OPEN cur FOR
            SELECT refart, designation, prixA, prixV, categorie, qtestk
            FROM articles
            WHERE supp = 'N'
              AND (p_refart IS NULL OR refart = p_refart)
              AND (p_designation IS NULL OR designation LIKE '%'||p_designation||'%')
              AND (p_categorie IS NULL OR categorie = p_categorie);
        RETURN cur;
    END Chercher_Article;

END Gestion_Articles;
/

