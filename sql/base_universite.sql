CREATE DATABASE universite CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE universite;

CREATE TABLE ETUDIANT (
	id    INT PRIMARY KEY AUTO_INCREMENT
	,nom   VARCHAR(100) NOT NULL
	,email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE PROFESSEUR (
	id          INT PRIMARY KEY AUTO_INCREMENT
	,nom         VARCHAR(100) NOT NULL
	,email       VARCHAR(100) UNIQUE NOT NULL
	,departement VARCHAR(50) NOT NULL
);

CREATE TABLE COURS (
	id      INT PRIMARY KEY AUTO_INCREMENT
	,titre   VARCHAR(100) NOT NULL
	,code    VARCHAR(10) UNIQUE NOT NULL
	,credits INT NOT NULL
);

CREATE TABLE ENSEIGNEMENT (
	cours_id      INT
	,professeur_id INT
	,annee         INT
	,PRIMARY KEY (cours_id,professeur_id)
	,FOREIGN KEY (cours_id) REFERENCES COURS(id)
	,FOREIGN KEY (professeur_id) REFERENCES PROFESSEUR(id)
);

CREATE TABLE INSCRIPTION (
	etudiant_id INT
	,cours_id    INT
	,note        DECIMAL(3,1)
	,PRIMARY KEY (etudiant_id,cours_id)
	,FOREIGN KEY (etudiant_id) REFERENCES ETUDIANT(id)
	,FOREIGN KEY (cours_id) REFERENCES COURS(id)
);

INSERT INTO ETUDIANT (nom,email) VALUES
	('Alice Martin', 'alice@univ.fr')
	,('Bob Dupont',   'bob@univ.fr')
	,('Charlie Leroy','charlie@univ.fr')
	,('Dina Haddad',  'dina@univ.fr')
	,('Elias Morel',  'elias@univ.fr');

INSERT INTO PROFESSEUR (nom,email,departement) VALUES
	('Prof. Smith','smith@univ.fr','Informatique')
	,('Prof. Jones','jones@univ.fr','Mathématiques')
	,('Prof. Garcia','garcia@univ.fr','Physique');

INSERT INTO COURS (titre,code,credits) VALUES
	('Bases de Données',       'DB101',  5)
	,('Algèbre Linéaire',       'MATH201',4)
	,('Programmation Python',   'INF102', 6)
	,('Probabilités',           'MATH202',3);

INSERT INTO ENSEIGNEMENT (cours_id,professeur_id,annee) VALUES
	(1,1,2025),(3,1,2025),(2,2,2025),(4,2,2025);

INSERT INTO INSCRIPTION (etudiant_id,cours_id,note) VALUES
	(1,1,15.5),(1,2,12.0),(1,3,17.0)
	,(2,1,11.0),(2,3,13.5)
	,(4,1,18.0),(4,2,14.0)
	,(5,2, 9.5);
