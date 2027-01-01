USE universite;

SELECT e.nom,c.titre
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id=i.etudiant_id
INNER JOIN COURS c ON i.cours_id=c.id;

SELECT e.nom,c.titre
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id=i.etudiant_id
LEFT JOIN COURS c ON i.cours_id=c.id;

SELECT e.nom
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id=i.etudiant_id
LEFT JOIN COURS c ON i.cours_id=c.id
WHERE c.id IS NULL;

SELECT
	e.nom AS etudiant
	,c.titre AS cours
	,p.nom AS professeur
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id=i.etudiant_id
JOIN COURS c ON i.cours_id=c.id
JOIN ENSEIGNEMENT ens ON c.id=ens.cours_id
JOIN PROFESSEUR p ON ens.professeur_id=p.id;

SELECT e.nom,c.titre
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id=i.etudiant_id
JOIN COURS c ON i.cours_id=c.id
WHERE c.credits > 4;

CREATE VIEW VUE_ETUDIANT_COURS AS
SELECT
	e.id
	,e.nom
	,COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id=i.etudiant_id
GROUP BY e.id,e.nom;

SELECT * FROM VUE_ETUDIANT_COURS WHERE nombre_cours > 1;

CREATE VIEW VUE_NOTES_MOYENNES AS
SELECT
	e.nom
	,AVG(i.note) AS moyenne
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id=i.etudiant_id
GROUP BY e.nom;

SELECT * FROM VUE_NOTES_MOYENNES;

ALTER VIEW VUE_ETUDIANT_COURS AS
SELECT
	e.id
	,e.nom
	,e.email
	,COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id=i.etudiant_id
GROUP BY e.id,e.nom,e.email;

SELECT * FROM VUE_ETUDIANT_COURS;

SELECT nom
FROM ETUDIANT
WHERE id IN (
	SELECT etudiant_id
	FROM INSCRIPTION
	WHERE note > (
		SELECT AVG(note)
		FROM INSCRIPTION
	)
);

SELECT nom
FROM ETUDIANT
WHERE id IN (
	SELECT etudiant_id
	FROM INSCRIPTION
	WHERE cours_id=(
		SELECT id
		FROM COURS
		WHERE code='DB101'
	)
);

SELECT nom
FROM ETUDIANT
WHERE id NOT IN (
	SELECT etudiant_id
	FROM INSCRIPTION
	WHERE cours_id=(
		SELECT id
		FROM COURS
		WHERE code='DB101'
	)
);

SELECT e.nom,c.titre,i.note
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id=i.etudiant_id
JOIN COURS c ON i.cours_id=c.id
WHERE i.note=(
	SELECT MAX(note)
	FROM INSCRIPTION
	WHERE cours_id=c.id
);

SELECT
	e.nom
	,(SELECT COUNT(*) FROM INSCRIPTION WHERE etudiant_id=e.id) AS nombre_cours
FROM ETUDIANT e;

SELECT
	e.nom
	,COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id=i.etudiant_id
GROUP BY e.id,e.nom;

CREATE INDEX idx_inscription_etudiant ON INSCRIPTION(etudiant_id);
CREATE INDEX idx_inscription_cours ON INSCRIPTION(cours_id);
CREATE INDEX idx_cours_code ON COURS(code);

EXPLAIN SELECT e.nom,c.titre
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id=i.etudiant_id
JOIN COURS c ON i.cours_id=c.id;
