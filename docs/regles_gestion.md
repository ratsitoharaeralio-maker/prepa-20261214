# Règles de gestion — Coopérative de livraison à moto (Antananarivo)

## Acteurs / référentiels
- **Moto** : véhicule utilisé pour les livraisons (identifiée par son immatriculation). Une moto peut être affectée à différents livreurs selon les jours.
- **Livreur** : personne effectuant les tournées de livraison.
- **Dépôt** : point de départ d'une tournée (lieu où la marchandise est récupérée).
- **Zone de livraison** : zone géographique desservie (ex. Analakely, Ivandry).

## Distances
- La **distance (km)** est définie pour chaque **couple (dépôt de départ, zone de livraison)**.
- Une tournée part d'un dépôt et livre dans une zone : la distance parcourue de la tournée est la distance du couple (dépôt, zone).

## Tournées
- Une **tournée** est réalisée par **un seul livreur** avec **une seule moto**, depuis **un dépôt** vers **une zone de livraison**.
- Une tournée enregistre : date/heure de début, date/heure de fin, montant de la recette (frais de livraison encaissés), montant du carburant.
- **Un livreur peut changer de moto d'un jour à l'autre**, mais **jamais en cours de tournée** (une tournée = 1 livreur + 1 moto).
- La **date/heure de fin** doit être **postérieure** à la date/heure de début.
- Un même livreur/moto peut effectuer **plusieurs tournées par jour**.
- Le couple (dépôt, zone) d'une tournée doit correspondre à une distance connue.

## Bénéfice
- **Bénéfice d'une tournée** = `recette - carburant`.
- Les bénéfices peuvent être agrégés par moto et par jour.

## Pannes
- Une **panne** concerne **une moto** et possède une date de début et une date de fin (la fin peut être vide si la panne est en cours).
- Une moto est **disponible** à une date donnée si elle n'a aucune panne couvrant cette date.
- Une panne peut **chevaucher deux mois** (ou plus) : le calcul du taux de panne doit répartir les jours de panne sur chaque mois concerné.
- **Taux de panne (par moto, par mois)** = (nombre de jours de panne dans le mois / 25 jours de travail) × 100.

## Salaire des livreurs
- Le **versement du jour** (pour une moto) = total des recettes des tournées de cette moto sur la journée.
- Un **versement minimum par moto** (seuil) est paramétré.
- Règle de calcul du salaire journalier du livreur (pour une moto/journée) :
  - si `versement du jour >= versement minimum` : salaire = **25 %** du versement du jour ;
  - si `versement du jour < versement minimum` : salaire = **8 %** du versement du jour.
- Les **pourcentages (25 % et 8 %) et le versement minimum** sont **modifiables** depuis l'application et **historisés** (conservation de la date d'application / des valeurs utilisées) afin que **les anciens salaires restent inchangés** après modification des paramètres.
