# MLD — Coopérative de livraison à moto (Antananarivo)

SGBD cible : **MySQL** (InnoDB, utf8mb4).  
Convention : clés primaires `id_*` auto-incrémentées, clés étrangères nommées `id_*`.

## Modèle logique (relations)

- **moto**(<u>id_moto</u>, immatriculation, marque_modele, actif)
  - UNIQUE(immatriculation)

- **livreur**(<u>id_livreur</u>, nom, prenom, telephone)

- **depot**(<u>id_depot</u>, nom, adresse)

- **zone_livraison**(<u>id_zone</u>, nom, description)

- **distance**(<u>id_distance</u>, #id_depot, #id_zone, km)
  - UNIQUE(id_depot, id_zone) — la distance est définie par couple (dépôt de départ, zone de livraison)
  - FK id_depot → depot(id_depot)
  - FK id_zone → zone_livraison(id_zone)

- **tournee**(<u>id_tournee</u>, #id_moto, #id_livreur, #id_depot, #id_zone, date_heure_debut, date_heure_fin, recette, carburant)
  - FK id_moto → moto(id_moto)
  - FK id_livreur → livreur(id_livreur)
  - FK id_depot → depot(id_depot)
  - FK id_zone → zone_livraison(id_zone)
  - FK (id_depot, id_zone) → distance(id_depot, id_zone) — garantit un couple dépôt/zone connu
  - CONTRAINTE : date_heure_fin > date_heure_debut
  - Règle métier (contrôle applicatif) : un livreur ne change pas de moto en cours de tournée ; une tournée = 1 livreur + 1 moto. Un livreur peut changer de moto d'un jour à l'autre (tournées différentes).

- **panne**(<u>id_panne</u>, #id_moto, date_debut, date_fin)
  - FK id_moto → moto(id_moto)
  - date_fin NULL = panne en cours
  - CONTRAINTE : date_fin IS NULL OR date_fin >= date_debut
  - Une panne peut chevaucher deux mois (le taux est calculé en répartissant les jours par mois).

- **parametre_salaire**(<u>id_parametre</u>, date_application, versement_minimum, pct_si_min_atteint, pct_si_min_non_atteint)
  - date_application = date/heure à partir de laquelle le paramètre s'applique (historisation)
  - pct_si_min_atteint = pourcentage appliqué si versement >= versement_minimum (ex. 25.00)
  - pct_si_min_non_atteint = pourcentage appliqué si versement < versement_minimum (ex. 8.00)
  - Règle métier : les pourcentages et le versement minimum sont modifiables ; l'historique permet de conserver les anciens salaires inchangés (on applique le paramètre valide à la date de la tournée/journée).

## Notes de dérivation
- **Kilomètres d'une tournée** = `distance.km` du couple (`tournee.id_depot`, `tournee.id_zone`).
- **Bénéfice d'une tournée** = `tournee.recette - tournee.carburant`.
- **Versement du jour (par moto, par jour)** = `SUM(recette)` des tournées de la moto ce jour-là.
- **Salaire journalier d'un livreur** = somme, sur les motos qu'il a conduites ce jour-là, de `(versement_jour_moto * pourcentage_applicable / 100)`, le pourcentage étant celui du paramètre en vigueur à cette date.

## Schéma
- MCD : `docs/mcd.svg`
- Règles de gestion : `docs/regles_gestion.md`
