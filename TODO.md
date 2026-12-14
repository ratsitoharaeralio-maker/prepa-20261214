# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe


| Champ                             | Valeur                                                        |
| --------------------------------- | ------------------------------------------------------------- |
| Étudiant 1 : nom, prénom        | RATSITOHARA Adael Eralio                                      |
| Étudiant 1 : numéro étudiant   | ETU004754                                                     |
| Étudiant 1 : user Git            | ratsitoharaeralio-maker                                       |
| Étudiant 2 : nom, prénom        | ASANDRATRINIAVO Mahatehotia Joyo Praise                       |
| Étudiant 2 : numéro étudiant   | ETU004725                                                     |
| Étudiant 2 : user Git            | joyo5                                                         |
| SGBD choisi (MySQL ou PostgreSQL) | MySQL                                                         |
| Lien du dépôt Git               | https://github.com/ratsitoharaeralio-maker/prepa-20261214.git |
| Date de dernière mise à jour    | 14-12-2026                                                    |

## Avancement global


| Partie                                     | Progression (cases cochées / total) |
| ------------------------------------------ | ------------------------------------ |
| 0. Préparation                            | 6 / 6                                |
| 1. Conception de la base                   | 8 / 8                                |
| 2. Jeu de données de test                 | 6 / 6                                |
| 3. Saisie des tournées                    | 5 / 5                                |
| 4. Requêtes : bénéfices et rentabilité | 6 / 7                                |
| 5. Pannes et disponibilité                | 0 / 5                                |
| 6. Salaire des livreurs                    | 0 / 7                                |
| 7. Application web (Flight MVC)            | 0 / 7                                |
| 8. Finalisation                            | 0 / 5                                |

---

## 0. Préparation


| ✔  | Tâche                                                                       | Qui      | Statut | Remarque                                                                                                                             |
| --- | ---------------------------------------------------------------------------- | -------- | ------ | ------------------------------------------------------------------------------------------------------------------------------------ |
| [x] | Dépôt Git créé et partagé avec l'enseignant                             | Eralio   | Fait   |                                                                                                                                      |
| [x] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée | Eralio   | Fait   | Flight 3.19.5 installé via`/opt/lampp/bin/php composer.phar install`                                                                |
| [x] | Structure MVC en place (`controllers`, `models`, `views`, `config`)          | Eralio   | Fait   | `app/controllers,models,views,config` + `public/index.php`                                                                           |
| [x] | Connexion à la base configurée et testée                                  | Eralio   | Fait   | base`coop_livraison` (utf8mb4) créée ; connexion PDO testée OK (config `app/config/config.php`, via `Flight::register('db',...)`) |
| [x] | Répartition des tâches entre les deux membres du binôme                   | Joyo     | Fait   | Voir section « Répartition des tâches » ci-dessous                                                                               |
| [x] | Lecture complète du sujet et liste des questions au besoin                  | Les deux | Fait   |                                                                                                                                      |

## Répartition des tâches

Répartition proposée (responsable principal indiqué ; l'autre relit/teste). Les deux doivent pouvoir expliquer toutes les requêtes (partie 8).


| Bloc                                          | Responsable principal | Détail                                                                                                                                 |
| --------------------------------------------- | --------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| Base de données (conception)                 | Eralio                | MCD/MLD, règles de gestion, script`create_tables.sql`, tables tournées/pannes/paramètres                                             |
| Base de données (référentiels & distances) | Joyo                  | Tables de référence (motos, livreurs, dépôts, zones), distances dépôt-zone, relecture du schéma                                  |
| Jeu de données                               | Joyo                  | `insert_data.sql` (référentiels + cas de base) avec Eralio pour les cas particuliers (panne à cheval sur 2 mois, livrer sur 2 motos) |
| Saisie des tournées                          | Joyo                  | Formulaire + contrôles métier (moto fixe en cours de tournée, fin > début)                                                          |
| Requêtes SQL bénéfices/rentabilité        | Eralio                | Requêtes 1, 1.a, 1.b, 1.c, 2, 3 dans`requetes.sql` + pages associées                                                                  |
| Requêtes / page rentabilité                 | Joyo                  | Requête 4 (tournées les plus rentables par jour) + page associée                                                                     |
| Pannes & disponibilité                       | Eralio                | Saisie panne, requête motos disponibles, calcul taux de pannes (dont cas à cheval sur 2 mois)                                         |
| Salaire des livreurs                          | Joyo                  | Paramétrage versement min/pourcentages, calcul salaire journalier, historisation des paramètres                                       |
| Application web (MVC)                         | Les deux              | Eralio : routes, pages liste journalière/bénéfices/pannes. Joyo : pages rentabilité/salaire/paramétrage, navigation (menu)         |
| Finalisation & tests                          | Les deux              | Tests bout en bout, README, vérification des requêtes, dernier push                                                                   |

## 1. Conception de la base de données


| ✔  | Tâche                                                                                                 | Qui    | Statut   | Remarque |
| --- | ------------------------------------------------------------------------------------------------------ | ------ | -------- | -------- |
| [x] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) | Eralio | Fait | `docs/regles_gestion.md` |
| [x] | Modèle conceptuel de données (MCD) dessiné                                                          | Eralio | Fait | `docs/mcd.svg` |
| [x] | Modèle logique de données (MLD) rédigé                                                             | Eralio | Fait | `docs/mld.md` |
| [x] | Tables de référence : motos, livreurs, dépôts, zones de livraison                                  | Joyo   | Fait     | `create_tables.sql` |
| [x] | Distance en km définie par couple (dépôt de départ, zone de livraison)                             | Joyo   | Fait     | `create_tables.sql` |
| [x] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone                    | Eralio | Fait     | `create_tables.sql` (table `tournee` + dépendances) |
| [x] | Table des pannes de moto (date de début, date de fin)                                                 | Eralio | Fait     | `create_tables.sql` (table `panne`, date_fin NULL = en cours) |
| [x] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés)            | Joyo   | Fait     | `create_tables.sql` |

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test


| ✔  | Tâche                                                                           | Qui    | Statut   | Remarque |
| --- | -------------------------------------------------------------------------------- | ------ | -------- | -------- |
| [x] | Script`insert_data.sql` créé                                                   | Joyo   | Fait     | `insert_data.sql` |
| [x] | Au moins 4 motos et 4 livreurs                                                   | Joyo   | Fait     | `insert_data.sql` |
| [x] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances          | Joyo   | Fait     | `insert_data.sql` |
| [x] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour      | Eralio | Fait     | `insert_data.sql` (8 tournées, juin + juillet 2026, 2/jour) |
| [x] | Cas particuliers présents : un livreur sur deux motos à deux jours différents | Eralio | Fait     | `insert_data.sql` (Rakoto : moto 1 en juin/11-07, moto 2 le 15-07) |
| [x] | Pannes insérées, dont une qui chevauche deux mois                              | Eralio | Fait     | `insert_data.sql` (AB 9012 V : 28/06-05/07 + panne courte + panne en cours) |

## 3. Saisie des tournées


| ✔  | Tâche                                                                                                  | Qui  | Statut   | Remarque                                |
| --- | ------------------------------------------------------------------------------------------------------- | ---- | -------- | --------------------------------------- |
| [x] | Formulaire de saisie : date et heure de début                                                          | Joyo | Fait     | `app/views/tournee/create.php`           |
| [x] | Formulaire de saisie : date et heure de fin                                                             | Joyo | Fait     | `app/views/tournee/create.php`           |
| [x] | Formulaire de saisie : montant de la recette (frais de livraison encaissés)                            | Joyo | Fait     | `app/views/tournee/create.php`           |
| [x] | Formulaire de saisie : montant du carburant                                                             | Joyo | Fait     | `app/views/tournee/create.php`           |
| [x] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début | Joyo | Fait     | `app/Controllers/TourneeController.php` |

## 4. Requêtes : bénéfices et rentabilité


| ✔  | Tâche                                                                          | Qui    | Statut   | Remarque |
| --- | ------------------------------------------------------------------------------- | ------ | -------- | -------- |
| [x] | 1. Liste par jour des motos et du livreur correspondant                         | Eralio | Fait     | `requetes.sql` (requête 1) |
| [x] | 1.a Colonne « kilomètres effectués »                                        | Eralio | Fait     | `requetes.sql` (SUM(d.km) via distance) |
| [x] | 1.b Colonne « montant recette »                                               | Eralio | Fait     | `requetes.sql` (SUM(recette)) |
| [x] | 1.c Colonne « montant carburant »                                             | Eralio | Fait     | `requetes.sql` (SUM(carburant)) |
| [x] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant | Eralio | Fait     | `requetes.sql` (requête 2) |
| [x] | 3. Total du montant bénéfice par jour                                         | Eralio | Fait     | `requetes.sql` (requête 3) |
| [ ] | 4. Tournées les plus rentables par jour                                        | Joyo   | À faire |          |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité


| ✔  | Tâche                                                                                       | Qui      | Statut   | Remarque |
| --- | -------------------------------------------------------------------------------------------- | -------- | -------- | -------- |
| [ ] | Saisie d'une période de panne pour une moto                                                 | Eralio   | À faire |          |
| [ ] | 1. Motos disponibles à une date donnée (non en panne à cette date)                        | Eralio   | À faire |          |
| [ ] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) | Eralio   | À faire |          |
| [ ] | Cas testé : panne à cheval sur deux mois                                                   | Eralio   | À faire |          |
| [ ] | Résultats vérifiés à la main sur un exemple                                              | Les deux | À faire |          |

## 6. Salaire des livreurs


| ✔  | Tâche                                                                                        | Qui      | Statut   | Remarque               |
| --- | --------------------------------------------------------------------------------------------- | -------- | -------- | ---------------------- |
| [ ] | Saisie du versement minimum par moto                                                          | Joyo     | À faire |                        |
| [ ] | Versement du jour = total des recettes de la moto pour la journée                            | Joyo     | À faire |                        |
| [ ] | Règle : 25 % du versement si versement ≥ minimum                                            | Joyo     | À faire |                        |
| [ ] | Règle : 8 % du versement si versement < minimum                                              | Joyo     | À faire |                        |
| [ ] | Pourcentages (25 % et 8 %) modifiables depuis l'application                                   | Joyo     | À faire |                        |
| [ ] | Affichage du salaire journalier de chaque livreur                                             | Joyo     | À faire |                        |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés | Les deux | À faire | Vérification croisée |

## 7. Application web (Flight MVC)


| ✔  | Tâche                                                              | Qui    | Statut   | Remarque |
| --- | ------------------------------------------------------------------- | ------ | -------- | -------- |
| [ ] | Routes définies et documentées                                    | Eralio | À faire |          |
| [ ] | Page liste journalière motos / livreurs (requête 1)               | Eralio | À faire |          |
| [ ] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) | Eralio | À faire |          |
| [ ] | Page des tournées les plus rentables par jour (requête 4)         | Joyo   | À faire |          |
| [ ] | Pages pannes : saisie, motos disponibles, taux de pannes            | Eralio | À faire |          |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages    | Joyo   | À faire |          |
| [ ] | Navigation entre les pages (menu)                                   | Joyo   | À faire |          |

## 8. Finalisation


| ✔  | Tâche                                                                                       | Qui      | Statut   | Remarque |
| --- | -------------------------------------------------------------------------------------------- | -------- | -------- | -------- |
| [ ] | Application testée de bout en bout avec le jeu de données                                  | Les deux | À faire |          |
| [ ] | Dépôt propre :`create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` | Les deux | À faire |          |
| [ ] | `README.md` : installation, identifiants de test, répartition du travail                    | Joyo     | À faire |          |
| [ ] | Dernier commit poussé avant l'heure limite                                                  | Les deux | À faire |          |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes                   | Les deux | À faire |          |

---

## Journal de bord


| Date       | Travail réalisé                                                         | Difficultés rencontrées | Prochaine étape                         |
| ---------- | ------------------------------------------------------------------------- | ------------------------- | ---------------------------------------- |
| 14-12-2026 | Setup projet (Flight MVC, DB, config) + répartition des tâches définie | —                        | Conception de la base (MCD/MLD + script) |
| 14-12-2026 | Tables de référence créées dans `create_tables.sql`                       | —                         | Distance dépôt/zone, paramètres salaire   |
| 14-12-2026 | Table `distance` (dépôt/zone) créée dans `create_tables.sql`              | —                         | Paramètres du salaire historisés          |
| 14-12-2026 | Paramètres du salaire historisés créés dans `create_tables.sql`            | —                         | Tables tournées/pannes (Eralio)           |
