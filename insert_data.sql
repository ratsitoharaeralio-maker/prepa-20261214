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
