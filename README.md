# Lab 6 — Jointures, vues et sous-requêtes

> Base universitaire (étudiants, professeurs, cours, enseignements, inscriptions) pour pratiquer les jointures internes et externes, les vues et les sous-requêtes, puis l'optimisation.

---

## 1. Fiche technique

| Élément | Valeur |
|---|---|
| SGBD | MySQL 8.0 |
| Base(s) | `universite` |
| Client | `mysql` en ligne de commande |
| Objectif | Relier étudiants, cours et professeurs |

## 2. Organisation du dépôt

| Chemin | Rôle |
|---|---|
| `sql/base_universite.sql` | Base `universite` : tables et données de test |
| `sql/interrogations.sql` | Jointures, vues, sous-requêtes et index |

## 3. Procédure d'exécution

1. `mysql --user=root --password < sql/base_universite.sql`
2. `mysql --user=root --password universite < sql/interrogations.sql`

## 4. Résultats obtenus

| Test | Résultat |
|---|---|
| `LEFT JOIN` | Charlie Leroy apparaît avec 0 cours |
| `VUE_ETUDIANT_COURS` | nombre de cours par étudiant, ajouté avec `ALTER VIEW` |
| `VUE_NOTES_MOYENNES` | Alice 14.83, Bob 12.25, Dina 16.00, Elias 9.50 |
| Sous-requête corrélée | meilleure note de chaque cours |
| EXPLAIN | jointures sur les nouveaux index |

## 5. Conformité à l'énoncé

- [x] INNER JOIN et LEFT JOIN
- [x] Jointure à trois tables
- [x] Création et modification de vues
- [x] Sous-requêtes IN / NOT IN
- [x] Sous-requête corrélée
- [x] Index et EXPLAIN

## 6. Remarques

- Un `INNER JOIN` aurait fait disparaître Charlie, qui n'a aucun cours.
- Une vue est une requête nommée qu'on peut réutiliser comme une table.

---

Environnement de test : MySQL 8.0.
