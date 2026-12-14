-- Jeu de données de test — Coopérative de livraison à moto
-- À exécuter après create_tables.sql

USE coop_livraison;

-- Motos
INSERT INTO moto (immatriculation, marque_modele, actif) VALUES
  ('AB 1234 V', 'Honda PCX', 1),
  ('AB 5678 V', 'Yamaha NMAX', 1),
  ('AB 9012 V', 'Suzuki Burgman', 1),
  ('AB 3456 V', 'Honda Zoomer', 1);

-- Livreurs
INSERT INTO livreur (nom, prenom, telephone) VALUES
  ('Rakoto', 'Andria', '032 11 22 33 44'),
  ('Rabe', 'Hery', '033 12 23 34 45'),
  ('Rasoamanana', 'Tovo', '034 13 24 35 46'),
  ('Randrianasolo', 'Miora', '035 14 25 36 47');

-- Dépôts
INSERT INTO depot (nom, adresse) VALUES
  ('Dépôt Analakely', 'Analakely, Antananarivo'),
  ('Dépôt Ivandry', 'Ivandry, Antananarivo');

-- Zones de livraison
INSERT INTO zone_livraison (nom, description) VALUES
  ('Analakely', 'Centre-ville'),
  ('Ivandry', 'Quartier nord'),
  ('Antsirabe', 'Zone sud'),
  ('Mahajanga', 'Zone ouest');

-- Distances dépôt / zone (km)
INSERT INTO distance (id_depot, id_zone, km) VALUES
  (1, 1, 3.5),
  (1, 2, 8.0),
  (1, 3, 140.0),
  (1, 4, 320.0),
  (2, 1, 8.0),
  (2, 2, 2.5),
  (2, 3, 145.0),
  (2, 4, 315.0);

-- =========================
-- Tournées (Eralio) : juin et juillet 2026, 2 tournées par jour
-- Les IDs suivent l'ordre des insertions ci-dessus : moto 1-4, livreur 1-4, dépôt 1-2, zone 1-4
-- =========================
INSERT INTO tournee (id_moto, id_livreur, id_depot, id_zone, date_heure_debut, date_heure_fin, recette, carburant)
VALUES
  (1, 1, 1, 1, '2026-06-05 08:00:00', '2026-06-05 12:00:00', 85000.00, 12000.00),
  (2, 2, 1, 2, '2026-06-05 13:30:00', '2026-06-05 17:00:00', 62000.00, 9000.00),
  (3, 3, 1, 3, '2026-06-06 08:15:00', '2026-06-06 11:45:00', 54000.00, 8000.00),
  (4, 4, 1, 4, '2026-06-06 14:00:00', '2026-06-06 18:30:00', 71000.00, 11000.00),
  (2, 2, 2, 1, '2026-07-10 08:00:00', '2026-07-10 12:30:00', 78000.00, 10000.00),
  (3, 3, 2, 2, '2026-07-10 13:00:00', '2026-07-10 16:00:00', 48000.00, 7000.00),
  (4, 4, 2, 3, '2026-07-11 08:30:00', '2026-07-11 12:00:00', 66000.00, 9500.00),
  (1, 1, 2, 4, '2026-07-11 14:00:00', '2026-07-11 17:30:00', 59000.00, 8500.00);

-- =========================
-- Cas particulier (Eralio) : un livreur sur deux motos à deux jours différents
-- Rakoto (livreur 1) conduit la moto 1 les 05/06 et 11/07, puis la moto 2 le 15/07.
-- Le changement se fait entre deux tournées (jamais en cours de tournée).
-- =========================
INSERT INTO tournee (id_moto, id_livreur, id_depot, id_zone, date_heure_debut, date_heure_fin, recette, carburant)
VALUES
  (2, 1, 2, 1, '2026-07-15 08:00:00', '2026-07-15 12:00:00', 73000.00, 9800.00);

-- =========================
-- Pannes de moto (Eralio) : dont une qui chevauche deux mois
-- =========================
INSERT INTO panne (id_moto, date_debut, date_fin) VALUES
  -- AB 9012 V : du 28/06 au 05/07 -> chevauche juin et juillet
  (3, '2026-06-28', '2026-07-05'),
  -- AB 3456 V : panne courte sur juillet
  (4, '2026-07-02', '2026-07-04'),
  -- AB 1234 V : panne en cours (date_fin NULL)
  (1, '2026-07-20', NULL);
