-- Requêtes numérotées — Coopérative de livraison à moto (Antananarivo)
-- À exécuter sur la base coop_livraison (après create_tables.sql et insert_data.sql)

USE coop_livraison;

-- 1. Liste par jour des motos et du livreur correspondant
SELECT
    DATE(t.date_heure_debut) AS jour,
    m.immatriculation        AS moto,
    CONCAT(l.prenom, ' ', l.nom) AS livreur,
    SUM(d.km)                AS km_effectues,
    SUM(t.recette)           AS montant_recette,
    SUM(t.carburant)         AS montant_carburant
FROM tournee t
JOIN moto m      ON m.id_moto = t.id_moto
JOIN livreur l   ON l.id_livreur = t.id_livreur
JOIN distance d  ON d.id_depot = t.id_depot AND d.id_zone = t.id_zone
GROUP BY jour, m.immatriculation, livreur
ORDER BY jour, moto;

-- 2. Total du montant bénéfice par moto (bénéfice = recette - carburant)
SELECT
    m.immatriculation AS moto,
    SUM(t.recette - t.carburant) AS benefice_total
FROM tournee t
JOIN moto m ON m.id_moto = t.id_moto
GROUP BY m.immatriculation
ORDER BY benefice_total DESC;

-- 3. Total du montant bénéfice par jour (bénéfice = recette - carburant)
SELECT
    DATE(t.date_heure_debut) AS jour,
    SUM(t.recette - t.carburant) AS benefice_total
FROM tournee t
GROUP BY DATE(t.date_heure_debut)
ORDER BY jour;
